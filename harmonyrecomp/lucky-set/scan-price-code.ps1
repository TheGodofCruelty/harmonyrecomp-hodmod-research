$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$researchDir = Join-Path $root 'Research'

if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source directory not found: $sourceDir"
}

$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in: $sourceDir" }
New-Item -ItemType Directory -Path $researchDir -Force | Out-Null
$reportPath = Join-Path $researchDir ('price-code-candidates-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))

# The price test changed the word at +0x48. +0x46 is included because
# the field width and how the game addresses the record are not verified.
# An offset in code is not proof that it refers to a guard record.
$interesting = @(20, 58, 60, 62, 64, 68, 70, 72, 76)
$candidates = [System.Collections.Generic.List[object]]::new()
$totalFunctions = 0

function Save-Candidate {
    param($current, $result)
    if ($null -eq $current -or $current.Loads.Count -eq 0) { return }
    $priceLoads = @($current.Loads | Where-Object { $_.Offset -eq 70 -or $_.Offset -eq 72 })
    if ($priceLoads.Count -eq 0) { return }

    $bestScore = 0
    foreach ($base in @($priceLoads | ForEach-Object { $_.Base } | Sort-Object -Unique)) {
        $sameBase = @($current.Loads | Where-Object { $_.Base -eq $base })
        $offsets = @($sameBase | ForEach-Object { $_.Offset } | Sort-Object -Unique)
        $score = 0
        if ($offsets -contains 72) { $score += 2 }
        if ($offsets -contains 70) { $score += 1 }
        if ($offsets -contains 76) { $score += 3 }
        foreach ($statOffset in @(58, 60, 62, 64)) {
            if ($offsets -contains $statOffset) { $score += 1 }
        }
        if ($current.HasStride78) { $score += 2 }
        if ($score -gt $bestScore) { $bestScore = $score }
    }
    $result.Add([pscustomobject]@{
        File = $current.File; Function = $current.Function; Line = $current.Line
        Score = $bestScore; HasStride78 = $current.HasStride78
        Loads = @($current.Loads)
    })
}

foreach ($file in $files) {
    Write-Host "Scanning $($file.Name)..."
    $reader = [System.IO.StreamReader]::new($file.FullName)
    $lineNumber = 0
    $current = $null
    try {
        while ($null -ne ($line = $reader.ReadLine())) {
            $lineNumber++
            if ($line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)') {
                Save-Candidate $current $candidates
                $totalFunctions++
                $current = [pscustomobject]@{
                    File = $file.Name; Function = $Matches[1]; Line = $lineNumber
                    HasStride78 = $false
                    Loads = [System.Collections.Generic.List[object]]::new()
                }
                continue
            }
            if ($null -eq $current) { continue }
            if ($line -match '^\s*//\s*mulli\s+r\d+,\s*r\d+,\s*(?:78|0x4[eE])\b') {
                $current.HasStride78 = $true
            }
            if ($line -match '^\s*//\s*(?:lhz|lha|lwz|lbz)\s+r\d+,\s*(-?\d+)\(r(\d+)\)') {
                $offset = [int]$Matches[1]
                $base = [int]$Matches[2]
                if ($offset -in $interesting) {
                    $current.Loads.Add([pscustomobject]@{
                        Offset = $offset; Base = $base; Line = $lineNumber; Text = $line.Trim()
                    })
                }
            }
        }
        Save-Candidate $current $candidates
    }
    finally { $reader.Dispose() }
}

$sorted = @($candidates | Sort-Object @{Expression='Score';Descending=$true}, File, Line)
$report = [System.Collections.Generic.List[string]]::new()
$report.Add('Read-only generated code heuristic search')
$report.Add('A price-offset load is only a lead, not proof of armor or shop code.')
$report.Add('Search covers immediate decimal load offsets in original PPC comments only.')
$report.Add('Register reuse can produce false positives; adjusted addresses, different offsets,')
$report.Add('registers and separate functions can produce false negatives.')
$report.Add("Source directory: $sourceDir")
$report.Add("Files: $($files.Count); functions: $totalFunctions; candidates: $($sorted.Count)")
$report.Add('Showing at most 100 candidates ranked by a simple same-base-offset heuristic.')
$report.Add('')
foreach ($candidate in ($sorted | Select-Object -First 100)) {
    $report.Add(('{0} {1}:{2} score={3} stride78={4}' -f $candidate.Function, $candidate.File, $candidate.Line, $candidate.Score, $candidate.HasStride78))
    foreach ($load in ($candidate.Loads | Select-Object -First 30)) {
        $report.Add(('  line {0}: {1}' -f $load.Line, $load.Text))
    }
    if ($candidate.Loads.Count -gt 30) { $report.Add('  ... additional loads omitted') }
    $report.Add('')
}
[System.IO.File]::WriteAllLines($reportPath, $report, [System.Text.Encoding]::UTF8)
Write-Host "Saved report: $reportPath"
Write-Host "Total candidate functions: $($sorted.Count)"
