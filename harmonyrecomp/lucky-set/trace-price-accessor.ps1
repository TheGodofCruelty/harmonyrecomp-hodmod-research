$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$researchDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source directory not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' | Sort-Object Name)
if ($files.Count -eq 0) { throw "No generated source files found: $sourceDir" }
New-Item -ItemType Directory -Path $researchDir -Force | Out-Null
$reportPath = Join-Path $researchDir ('price-accessor-trace-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$report = [System.Collections.Generic.List[string]]::new()
$report.Add('Read-only trace: suspected price accessor and helper')
$report.Add('Direct calls only. Indirect calls and runtime paths are not established.')
$report.Add("Source: $sourceDir")
$report.Add("Files scanned: $($files.Count)")
$report.Add('')
$definitionHits = 0
$callHits = 0
$maxCalls = 40
foreach ($file in $files) {
    Write-Host "Scanning $($file.Name)..."
    $lines = [System.IO.File]::ReadAllLines($file.FullName)
    $currentFunction = '(unknown)'
    for ($i = 0; $i -lt $lines.Length; $i++) {
        $line = $lines[$i]
        if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)') {
            $currentFunction = $Matches[1]
            if ($currentFunction -in @('sub_823C9ED8', 'sub_8246D8E8')) {
                $definitionHits++
                $report.Add("=== Definition $currentFunction $($file.Name):$($i + 1) ===")
                $j = $i
                $limit = [Math]::Min($lines.Length, $i + 5000)
                while ($j -lt $limit) {
                    $report.Add(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    if ($j -gt $i -and $lines[$j] -match '^}\s*$') { break }
                    $j++
                }
                if ($j -ge $limit) { $report.Add('[Definition truncated at 5000 lines or end of file.]') }
                $report.Add('')
            }
        }
        # Match generated direct C++ calls, not the definition or PPC comments.
        if ($line -match '^\s*sub_823C9ED8\s*\(\s*ctx\s*,\s*base\s*\)\s*;') {
            $callHits++
            if ($callHits -le $maxCalls) {
                $report.Add("=== Direct call $callHits in $currentFunction $($file.Name):$($i + 1) ===")
                $first = [Math]::Max(0, $i - 20)
                $last = [Math]::Min($lines.Length - 1, $i + 25)
                for ($k = $first; $k -le $last; $k++) {
                    $report.Add(('{0}: {1}' -f ($k + 1), $lines[$k]))
                }
                $report.Add('')
            }
        }
    }
}
$report.Add("Definitions found: $definitionHits (expected 2 if both exist in numbered sources).")
$report.Add("Direct call sites found: $callHits; contexts included: $([Math]::Min($callHits, $maxCalls)).")
if ($callHits -gt $maxCalls) { $report.Add('Call contexts truncated; additional call sites were counted but not shown.') }
[System.IO.File]::WriteAllLines($reportPath, $report, [System.Text.Encoding]::UTF8)
Write-Host "Saved report: $reportPath"
Write-Host "Definitions: $definitionHits; direct calls: $callHits"
