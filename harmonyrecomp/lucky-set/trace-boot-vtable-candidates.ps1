param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-vtable-candidates-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$candidates = [System.Collections.Generic.List[object]]::new()
$stores = [System.Collections.Generic.List[object]]::new()
$slotCalls = [System.Collections.Generic.List[object]]::new()
$functionCount = 0
$unclosed = 0
$maxRanked = 300
$maxDefinitions = 15
$maxDefinitionLines = 1800
$maxContexts = 20
$radius = 18

function Add-Context {
    param($List, [string[]]$Lines, [int]$Index, [string]$FileName, [string]$FunctionName)
    $lo = [Math]::Max(0, $Index - $radius)
    $hi = [Math]::Min($Lines.Length - 1, $Index + $radius)
    $context = [System.Collections.Generic.List[string]]::new()
    for ($j = $lo; $j -le $hi; $j++) {
        $context.Add(('{0}: {1}' -f ($j + 1), $Lines[$j]))
    }
    $List.Add([pscustomobject]@{
        File = $FileName; Function = $FunctionName; Line = $Index + 1
        Text = ($context -join "`n")
    })
}

function Inspect-Function {
    param([string[]]$Lines, [int]$Start, [int]$End, [string]$Name, [string]$FileName)
    # Heuristic only: aliases can be overwritten or created late. No liveness analysis.
    $aliases = @{'r4' = $true}
    for ($j = $Start; $j -le $End; $j++) {
        if ($Lines[$j] -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') {
            $aliases[$Matches[1].ToLowerInvariant()] = $true
        }
    }
    $loads = [System.Collections.Generic.List[string]]::new()
    $offsets = @{}
    $direct = $false
    for ($j = $Start; $j -le $End; $j++) {
        if ($Lines[$j] -match '^\s*//\s*(lfs|lfd|lwz|lha|lhz|lbz)\s+[^,]+,\s*(0|4|8|12|16|20|24|28)\((r\d+)\)') {
            $displacement = [int]$Matches[2]
            $base = $Matches[3].ToLowerInvariant()
            if ($aliases.ContainsKey($base)) {
                $offsets[$displacement] = $true
                $loads.Add(('{0}: {1}' -f ($j + 1), $Lines[$j].Trim()))
                if ($displacement -eq 28 -and $base -eq 'r4') { $direct = $true }
            }
        }
    }
    if (-not $offsets.ContainsKey(28)) { return }
    # More neighboring offsets are useful for ranking, but do not prove type identity.
    $score = $offsets.Count * 10
    if ($direct) { $score += 5 }
    $last = [Math]::Min($End, $Start + $maxDefinitionLines - 1)
    $body = [System.Collections.Generic.List[string]]::new()
    for ($j = $Start; $j -le $last; $j++) {
        $body.Add(('{0}: {1}' -f ($j + 1), $Lines[$j]))
    }
    $candidates.Add([pscustomobject]@{
        Score = $score; Name = $Name; File = $FileName; Start = $Start + 1; End = $End + 1
        Offsets = (($offsets.Keys | Sort-Object) -join ',')
        Aliases = (($aliases.Keys | Sort-Object) -join ',')
        Loads = ($loads -join '; ')
        Definition = ($body -join "`n")
        Truncated = ($last -lt $End)
    })
}

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT VIRTUAL TARGET CANDIDATE SEARCH')
    $writer.WriteLine('Only this new report is written; game files, saves, settings and mod packages are not changed.')
    $writer.WriteLine('Static heuristic only: no virtual table target, pointer identity, register liveness, control flow or runtime behavior is proven.')
    $writer.WriteLine('In sub_8245B008, object = *(input r3+2340); vtable slot +332 is invoked with r4 = sub-buffer.')
    $writer.WriteLine('The candidate effect is at sub-buffer +28 if the prior selector-1 pointer chain executes.')
    $writer.WriteLine('Searches for +28 loads from r4 or a register ever copied from r4 within a function; neighboring reads increase rank.')
    $writer.WriteLine('Aliases may be stale, and dynamic/indexed accesses, interprocedural aliases and nonstandard code may be missed.')
    $writer.WriteLine('Separately searches PPC comment stores at +2340 and indirect-call-like loads from +332; identical offsets can be unrelated.')
    $writer.WriteLine('Source paths can reveal your Windows username. Functions/contexts are capped; totals are reported.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $start = -1
        $name = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($start -ge 0) { $unclosed++ }
                $start = $i
                $name = $Matches[1]
                $functionCount++
            }
            if ($line -match '^\s*//\s*(stw|stwu|std|sth|stb)\s+[^,]+,\s*2340\(r\d+\)') {
                if ($stores.Count -lt $maxContexts) { Add-Context $stores $lines $i $file.Name $name }
                $storeCount++
            }
            if ($line -match '^\s*//\s*lwz\s+r\d+,\s*332\(r\d+\)') {
                if ($slotCalls.Count -lt $maxContexts) { Add-Context $slotCalls $lines $i $file.Name $name }
                $slotCount++
            }
            if ($start -ge 0 -and $line -match '^\}\s*$') {
                Inspect-Function $lines $start $i $name $file.Name
                $start = -1
                $name = '<outside detected function>'
            }
        }
        if ($start -ge 0) { $unclosed++ }
    }

    $ranked = @($candidates | Sort-Object -Property @{Expression='Score'; Descending=$true}, @{Expression='Name'; Descending=$false})
    $writer.WriteLine("`n=== RANKED +28 READER CANDIDATES ===")
    $writer.WriteLine("Candidate functions: $($ranked.Count); listing cap: $maxRanked. Scores are heuristics, NOT confidence or proof.")
    $listed = 0
    foreach ($candidate in $ranked) {
        if ($listed -ge $maxRanked) { break }
        $listed++
        $writer.WriteLine(('{0}. score={1} {2} {3}:{4}-{5} offsets=[{6}] potential-aliases=[{7}]' -f $listed, $candidate.Score, $candidate.Name, $candidate.File, $candidate.Start, $candidate.End, $candidate.Offsets, $candidate.Aliases))
        $writer.WriteLine('    ' + $candidate.Loads)
    }
    $writer.WriteLine("`n=== TOP CANDIDATE DEFINITIONS ===")
    $shown = 0
    foreach ($candidate in $ranked) {
        if ($shown -ge $maxDefinitions) { break }
        $shown++
        $writer.WriteLine("`n--- $($candidate.Name) $($candidate.File):$($candidate.Start)-$($candidate.End), heuristic score $($candidate.Score) ---")
        $writer.WriteLine($candidate.Definition)
        if ($candidate.Truncated) { $writer.WriteLine("WARNING: Definition capped at $maxDefinitionLines lines.") }
    }
    $writer.WriteLine("`n=== STORES AT +2340: first $maxContexts contexts ===")
    foreach ($entry in $stores) {
        $writer.WriteLine("`n--- $($entry.Function) $($entry.File):$($entry.Line) ---")
        $writer.WriteLine($entry.Text)
    }
    $writer.WriteLine("`n=== LOADS AT +332: first $maxContexts contexts ===")
    foreach ($entry in $slotCalls) {
        $writer.WriteLine("`n--- $($entry.Function) $($entry.File):$($entry.Line) ---")
        $writer.WriteLine($entry.Text)
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Functions: $functionCount; potentially unclosed functions: $unclosed; +28 candidate functions: $($ranked.Count)")
    $writer.WriteLine("+2340 store matches: $storeCount; contexts printed: $($stores.Count); +332 load matches: $slotCount; contexts printed: $($slotCalls.Count)")
    $writer.WriteLine("Ranked entries printed: $listed; full/partial definitions printed: $shown")
    if ($ranked.Count -gt $maxRanked -or $storeCount -gt $maxContexts -or $slotCount -gt $maxContexts) {
        $writer.WriteLine('WARNING: Some output sections were capped; counts include all matching lines/functions.')
    }
    $writer.WriteLine('A matching field layout does not prove a virtual method target. Trace object construction and vtable or observe runtime dispatch.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'
