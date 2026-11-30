$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
$definitions = @('sub_8246E588', 'sub_8243CA28', 'sub_82459238', 'sub_82225108')
$calls = @('sub_823CA840', 'sub_824380B8', 'sub_8243B5A0')

if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated source files found in: $sourceDir" }
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
$output = Join-Path $outputDir ('shop-side-trace-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$seen = @{}
$callCount = @{}
$shown = @{}
$maxPerTarget = 30
$writer = [System.IO.StreamWriter]::new($output, $false, [System.Text.Encoding]::UTF8)
try {
    $writer.WriteLine('Read-only shop-side helper definitions and direct caller contexts')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Call sites are heuristic; indirect calls are not included.')
    $writer.WriteLine('')
    foreach ($file in $files) {
        $lines = [System.IO.File]::ReadAllLines($file.FullName)
        $currentFunction = '(unknown)'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $currentFunction = $Matches[1]
                if ($definitions -contains $currentFunction) {
                    if (-not $seen.ContainsKey($currentFunction)) { $seen[$currentFunction] = 0 }
                    $seen[$currentFunction]++
                    $writer.WriteLine("=== Definition $currentFunction : $($file.Name):$($i + 1) ===")
                    $end = [Math]::Min($lines.Length, $i + 6000)
                    $closed = $false
                    for ($j = $i; $j -lt $end; $j++) {
                        $writer.WriteLine("$($j + 1): $($lines[$j])")
                        if ($j -gt $i -and $lines[$j] -match '^\}') { $closed = $true; break }
                    }
                    if (-not $closed) { $writer.WriteLine('[Definition truncated at 6000 lines or EOF.]') }
                    $writer.WriteLine('')
                }
            }
            foreach ($target in $calls) {
                $pattern = '\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)\s*;'
                if ($lines[$i] -notmatch $pattern) { continue }
                if (-not $callCount.ContainsKey($target)) { $callCount[$target] = 0; $shown[$target] = 0 }
                $callCount[$target]++
                if ($shown[$target] -ge $maxPerTarget) { continue }
                $shown[$target]++
                $writer.WriteLine("=== Call $target in $currentFunction : $($file.Name):$($i + 1) ===")
                $first = [Math]::Max(0, $i - 25)
                $last = [Math]::Min($lines.Length - 1, $i + 45)
                for ($j = $first; $j -le $last; $j++) {
                    $writer.WriteLine("$($j + 1): $($lines[$j])")
                }
                $writer.WriteLine('')
            }
        }
    }
    $writer.WriteLine("Files scanned: $($files.Count)")
    foreach ($name in $definitions) {
        $count = if ($seen.ContainsKey($name)) { $seen[$name] } else { 0 }
        $writer.WriteLine("$name definitions found: $count")
    }
    foreach ($name in $calls) {
        $count = if ($callCount.ContainsKey($name)) { $callCount[$name] } else { 0 }
        $n = if ($shown.ContainsKey($name)) { $shown[$name] } else { 0 }
        $writer.WriteLine("$name direct calls found: $count; contexts included: $n")
    }
}
finally { $writer.Dispose() }
Write-Host "Report saved to: $output"
foreach ($name in $definitions) {
    $count = if ($seen.ContainsKey($name)) { $seen[$name] } else { 0 }
    Write-Host "${name}: $count definition(s)"
}
foreach ($name in $calls) {
    $count = if ($callCount.ContainsKey($name)) { $callCount[$name] } else { 0 }
    Write-Host "${name}: $count direct call(s)"
}
