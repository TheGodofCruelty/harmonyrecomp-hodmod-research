$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir. Run from the game directory."
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated C++ source files found in $sourceDir" }
$targets = @('sub_8246D4A8', 'sub_823C98B0', 'sub_8246E588')
$counts = @{}
foreach ($name in $targets) { $counts[$name] = 0 }
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('armor-descriptor-eligibility-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Read-only static trace: descriptor construction and item eligibility helpers')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Definitions only; runtime registration, character eligibility, text resolution and save safety are not observed.')
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $active = $false
        $current = ''
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $name = $Matches[1]
                if ($targets -contains $name) {
                    $active = $true
                    $current = $name
                    $counts[$name]++
                    $writer.WriteLine("`n=== Definition $name : $($file.Name):$($i + 1) ===")
                }
            }
            if ($active) {
                $writer.WriteLine("$($i + 1): $line")
                if ($line -match '^\}') { $active = $false }
            }
        }
        if ($active) { $writer.WriteLine("WARNING: $current did not end before EOF") }
    }
    $writer.WriteLine("`nFiles scanned: $($files.Count)")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host 'Upload the report. This reads generated code only and does not require starting the game.'
