$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir. Run from the game directory."
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourceDir" }
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('armor-text-lookup-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$targets = @('sub_8246D740', 'sub_8246D4A8')
$counts = @{}; foreach ($name in $targets) { $counts[$name] = 0 }
$targetDefs = New-Object 'System.Collections.Generic.List[object]'
$candidates = New-Object 'System.Collections.Generic.List[object]'
$maxFunctionLines = 10000
$incomplete = 0
foreach ($file in $files) {
    $lines = [IO.File]::ReadAllLines($file.FullName)
    for ($i = 0; $i -lt $lines.Length; $i++) {
        if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') { continue }
        $name = $Matches[1]
        $start = $i
        $end = $i + 1
        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end - $start) -lt $maxFunctionLines) { $end++ }
        if ($end -ge $lines.Length -or ($end - $start) -ge $maxFunctionLines) {
            $incomplete++
            continue
        }
        $body = $lines[$start..$end] -join "`n"
        $entry = [pscustomobject]@{ Name = $name; File = $file.Name; Start = $start + 1; Lines = $lines[$start..$end]; Score = 0; Reasons = '' }
        if ($targets -contains $name) {
            $counts[$name]++
            $targetDefs.Add($entry)
        } elseif ($body -match '\bsub_8246D8E8\s*\(\s*ctx\s*,\s*base\s*\)\s*;' -and
                  $body -match '//\s*li\s+r6\s*,\s*78\b') {
            $score = 0; $reasons = New-Object 'System.Collections.Generic.List[string]'
            if ($body -match '//\s*oris\s+r\d+\s*,\s*r\d+\s*,\s*3\b') { $score += 4; $reasons.Add('oris-immediate-3') }
            if ($body -match '//\s*lwz\s+r\d+\s*,\s*4\(r3\)') { $score += 2; $reasons.Add('word-at-return-pointer-plus-4') }
            if ($body -match '//\s*oris\s+r\d+\s*,\s*r\d+\s*,\s*2\b') { $score += 1; $reasons.Add('oris-immediate-2') }
            $entry.Score = $score; $entry.Reasons = ($reasons -join ', ')
            $candidates.Add($entry)
        }
        $i = $end
    }
}
$writer = [IO.StreamWriter]::new($output, $false, [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Read-only armor text and package lookup trace')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Heuristic search: direct sub_8246D8E8 calls and an immediate stride 78 in the same function.')
    $writer.WriteLine('Ranked hints are not proof of armor description, text groups, or runtime behavior. Indirect calls and other coding patterns are missed.')
    $writer.WriteLine("Files scanned: $($files.Count); incomplete or oversized function definitions: $incomplete")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
    $writer.WriteLine("Stride-78 candidate functions: $($candidates.Count); up to 12 included below")
    foreach ($entry in $targetDefs) {
        $writer.WriteLine("`n=== Target $($entry.Name) : $($entry.File):$($entry.Start) ===")
        for ($j = 0; $j -lt $entry.Lines.Count; $j++) { $writer.WriteLine(('{0}: {1}' -f ($entry.Start + $j), $entry.Lines[$j])) }
    }
    foreach ($entry in @($candidates | Sort-Object -Property @{Expression='Score';Descending=$true}, @{Expression='Name';Descending=$false} | Select-Object -First 12)) {
        $writer.WriteLine("`n=== Candidate $($entry.Name) : $($entry.File):$($entry.Start); score=$($entry.Score); hints=$($entry.Reasons) ===")
        for ($j = 0; $j -lt $entry.Lines.Count; $j++) { $writer.WriteLine(('{0}: {1}' -f ($entry.Start + $j), $entry.Lines[$j])) }
    }
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Files scanned: $($files.Count); stride-78 candidates: $($candidates.Count); incomplete definitions: $incomplete"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host 'Read-only source scan. No game or content files were modified.'
