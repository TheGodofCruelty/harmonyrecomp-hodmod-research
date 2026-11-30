$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourceDir" }
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
$output = Join-Path $outputDir ('buy-filter-table-trace-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$targets = @('sub_82435418', 'sub_8246D8E8', 'sub_823C98B0', 'sub_823C8C40')
$counts = @{}; foreach ($name in $targets) { $counts[$name] = 0 }
$callerCount = 0; $storeCount = 0; $limit = 30
$writer = [IO.StreamWriter]::new($output, $false, [Text.UTF8Encoding]::new($true))
try {
    $writer.WriteLine('Read-only candidate buy filter and table pointer trace')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Direct calls and exact displacement stores only; indirect and alternate addressing may be missed.')
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '(unknown)'; $active = $false
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $current = $Matches[1]
                if ($targets -contains $current) {
                    $active = $true; $counts[$current]++
                    $writer.WriteLine("`n=== Definition $current : $($file.Name):$($i + 1) ===")
                }
            }
            if ($active) {
                $writer.WriteLine("$($i + 1): $line")
                if ($line -match '^}') { $active = $false }
                continue
            }
            $kind = $null
            if ($line -match '\bsub_82435418\s*\(\s*ctx\s*,\s*base\s*\)\s*;') {
                $callerCount++; if ($callerCount -le $limit) { $kind = 'Buy-filter direct call' }
            } elseif ($line -match '//\s*stw\s+r\d+,\s*-9852\(r\d+\)') {
                $storeCount++; if ($storeCount -le $limit) { $kind = 'Candidate global store (base unverified)' }
            }
            if ($null -ne $kind) {
                $writer.WriteLine("`n=== $kind in $current : $($file.Name):$($i + 1) ===")
                $start = [Math]::Max(0, $i - 35); $end = [Math]::Min($lines.Length - 1, $i + 35)
                for ($j = $start; $j -le $end; $j++) { $writer.WriteLine("$($j + 1): $($lines[$j])") }
            }
        }
        if ($active) { $writer.WriteLine("WARNING: definition $current did not end before EOF") }
    }
    $writer.WriteLine("`nFiles scanned: $($files.Count)")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
    $writer.WriteLine("Buy-filter direct calls: $callerCount; included up to $limit")
    $writer.WriteLine("Candidate displacement stores: $storeCount; included up to $limit")
} finally { $writer.Dispose() }
Write-Host "Report saved to: $output"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host "Direct calls: $callerCount; candidate stores: $storeCount"
