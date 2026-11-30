param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Not a directory: $root" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-effect-readers-{0}.txt' -f [guid]::NewGuid().ToString('N'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write), [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY SELECTOR-10 CANDIDATE SUB-BUFFER READER SEARCH')
    $writer.WriteLine('Only this report is written. No game files, saves, packages, archives or settings are changed.')
    $writer.WriteLine('Source paths may expose your Windows username. This is static heuristic evidence, not runtime verification.')
    $writer.WriteLine('Selector 10 candidate: accumulator +180, potentially sub-buffer +84. A virtual call receives that sub-buffer in r4 if the prior pointer provenance holds.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp files in generated/default and generated/dllsoma only.')
    $writer.WriteLine('Finds PPC lfs, lfsu or lwz at +84 from r4 or a register previously copied from r4 in the same function.')
    $writer.WriteLine('Aliases are not invalidated; register reuse, calls, and unrelated objects produce false positives. Indexed loads, indirect aliases and other modules can be missed.')
    $writer.WriteLine('A match does not prove pointer identity, virtual target, soul-drop behavior, or runtime reachability.')
    $writer.WriteLine("Generated root: $root")
    $totalFiles = 0
    $totalHits = 0
    foreach ($name in @('default', 'dllsoma')) {
        $dir = Join-Path $root $name
        $writer.WriteLine("`n=== MODULE $name ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) {
            $writer.WriteLine('WARNING: module directory missing; not scanned.')
            continue
        }
        $files = @(Get-ChildItem -LiteralPath $dir -File -Filter 'harmonyrecomp_recomp.*.cpp' | Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
        $totalFiles += $files.Count
        $hits = [Collections.Generic.List[object]]::new()
        $functionCount = 0
        foreach ($file in $files) {
            $lines = [IO.File]::ReadAllLines($file.FullName)
            $function = $null
            $aliases = @{}
            $start = 0
            for ($i = 0; $i -lt $lines.Length; $i++) {
                $line = $lines[$i]
                if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                    $function = $Matches[1]
                    $start = $i
                    $aliases = @{ r4 = $true }
                    $functionCount++
                }
                if ($null -eq $function) { continue }
                if ($line -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') { $aliases[$Matches[1]] = $true }
                if ($line -match '^\s*//\s*(lfsu?|lwz)\s+(?:f|r)\d+,\s*84\((r\d+)\)\s*$') {
                    $op = $Matches[1]
                    $reg = $Matches[2]
                    if ($aliases.ContainsKey($reg)) {
                        $hits.Add([pscustomobject]@{ File = $file.FullName; FileName = $file.Name; Function = $function; Start = $start; Index = $i; Register = $reg; Op = $op; Instruction = $line.Trim() })
                    }
                }
                if ($line -match '^\}\s*$') { $function = $null }
            }
        }
        $totalHits += $hits.Count
        $writer.WriteLine("Numbered files: $($files.Count); detected functions: $functionCount; candidate load instructions: $($hits.Count)")
        if ($files.Count -eq 0) { $writer.WriteLine('WARNING: no numbered files scanned in this module.') }
        $writer.WriteLine('Candidate summaries, first 500 in file order:')
        $summaries = @($hits | Select-Object -First 500)
        foreach ($hit in $summaries) {
            $writer.WriteLine(('{0}:{1} {2} entry={3} alias={4} {5}' -f $hit.FileName, ($hit.Index + 1), $hit.Function, ($hit.Start + 1), $hit.Register, $hit.Instruction))
        }
        if ($hits.Count -gt $summaries.Count) { $writer.WriteLine("WARNING: summaries capped at $($summaries.Count) of $($hits.Count).") }
        $writer.WriteLine('Contexts: first 30 float loads and first 10 word loads, in file order; not ranked.')
        $selected = @(@($hits | Where-Object { $_.Op -ne 'lwz' } | Select-Object -First 30) + @($hits | Where-Object { $_.Op -eq 'lwz' } | Select-Object -First 10))
        $cachedPath = ''
        $context = @()
        foreach ($hit in $selected) {
            if ($cachedPath -ne $hit.File) { $cachedPath = $hit.File; $context = [IO.File]::ReadAllLines($cachedPath) }
            $writer.WriteLine("`n--- $name/$($hit.FileName):$($hit.Index + 1) $($hit.Function) ---")
            $lo = [Math]::Max($hit.Start, $hit.Index - 25)
            $hi = [Math]::Min($context.Length - 1, $hit.Index + 30)
            for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $context[$j])) }
        }
        if ($hits.Count -gt $selected.Count) { $writer.WriteLine("WARNING: contexts limited to $($selected.Count) of $($hits.Count) hits.") }
    }
    $writer.WriteLine("`n=== TOTALS ===")
    $writer.WriteLine("Numbered files scanned: $totalFiles; candidate instructions: $totalHits")
    if ($totalFiles -eq 0) { $writer.WriteLine('WARNING: no numbered sources scanned; no negative inference is possible.') }
    $writer.WriteLine('Virtual dispatch target, source/build equivalence and object identity are not established.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Numbered files scanned: $totalFiles; candidate instructions: $totalHits"
Write-Host 'Upload the report. Only the new Research report was written.'
