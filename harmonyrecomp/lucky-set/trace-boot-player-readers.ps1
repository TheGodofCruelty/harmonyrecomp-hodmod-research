param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Not a directory: $root" }
$names = @('dllalucard', 'dllaxearmor', 'dllcharlotte', 'dlljonathan', 'dllshanoa', 'dllsoma', 'dllsimon', 'dllfuma', 'dlljulius', 'dllrichter', 'dllmaria', 'dllyoko', 'dllnathan')
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-player-readers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read), [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY PLAYER MODULE BOOT READER SEARCH')
    $writer.WriteLine('Writes only this new Research report; no game files, saves, mods, packages, archives or settings are modified.')
    $writer.WriteLine('Paths may reveal a Windows username. This is static heuristic evidence, not runtime verification.')
    $writer.WriteLine('Scope: explicitly named player directories directly under generated; numbered harmonyrecomp_recomp.N.cpp files only.')
    $writer.WriteLine('Searches PPC lfs, lfsu and lwz at +28 from r4 or a register previously copied from r4 via mr in the same function.')
    $writer.WriteLine('Aliases are not invalidated: register reuse, calls and branches can produce false positives. Indexed access, other instructions and interprocedural aliases can be missed.')
    $writer.WriteLine('A +28 read, even a float read, does not establish object type, vtable target, pointer identity, movement or speed formula. Earlier virtual calls might modify the buffer.')
    $writer.WriteLine("Generated root: $root")
    $writer.WriteLine('Requested modules: ' + ($names -join ', '))
    $totalFiles = 0
    $totalFunctions = 0
    $totalHits = 0
    $totalPrinted = 0
    $modulesFound = 0
    foreach ($name in $names) {
        $dir = Join-Path $root $name
        $writer.WriteLine("`n=== MODULE $name ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) {
            $writer.WriteLine('Directory missing; not scanned. Dynamic mod modules may not be represented here.')
            continue
        }
        $modulesFound++
        $files = @(Get-ChildItem -LiteralPath $dir -File -Filter 'harmonyrecomp_recomp.*.cpp' | Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
        $hits = [Collections.Generic.List[object]]::new()
        $functions = 0
        foreach ($file in $files) {
            $totalFiles++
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
                    $functions++
                }
                if ($null -eq $function) { continue }
                if ($line -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') { $aliases[$Matches[1]] = $true }
                if ($line -match '^\s*//\s*(lfsu?|lwz)\s+(?:f|r)\d+,\s*28\((r\d+)\)\s*$') {
                    $op = $Matches[1]
                    $reg = $Matches[2]
                    if ($aliases.ContainsKey($reg)) {
                        $hits.Add([pscustomobject]@{ File = $file.FullName; FileName = $file.Name; Function = $function; Start = $start; Index = $i; Register = $reg; Op = $op; Instruction = $line.Trim() })
                    }
                }
                if ($line -match '^\}\s*$') { $function = $null }
            }
        }
        $totalFunctions += $functions
        $totalHits += $hits.Count
        $writer.WriteLine("Numbered files: $($files.Count); detected functions: $functions; candidate load instructions: $($hits.Count)")
        $writer.WriteLine('All candidate summaries, in file order (up to 500):')
        $summaryCount = 0
        foreach ($hit in $hits) {
            if ($summaryCount -ge 500) { break }
            $writer.WriteLine(('{0}:{1} {2} entry={3} alias={4} {5}' -f $hit.FileName, ($hit.Index + 1), $hit.Function, ($hit.Start + 1), $hit.Register, $hit.Instruction))
            $summaryCount++
        }
        if ($hits.Count -gt $summaryCount) { $writer.WriteLine("WARNING: Summary capped at $summaryCount of $($hits.Count) hits.") }
        $writer.WriteLine('Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):')
        $selected = @(@($hits | Where-Object { $_.Op -ne 'lwz' } | Select-Object -First 30) + @($hits | Where-Object { $_.Op -eq 'lwz' } | Select-Object -First 10))
        $cache = ''
        $contextLines = @()
        foreach ($hit in $selected) {
            if ($cache -ne $hit.File) { $cache = $hit.File; $contextLines = [IO.File]::ReadAllLines($cache) }
            $writer.WriteLine("`n--- $name/$($hit.FileName):$($hit.Index + 1) $($hit.Function) ---")
            $lo = [Math]::Max($hit.Start, $hit.Index - 20)
            $hi = [Math]::Min($contextLines.Length - 1, $hit.Index + 25)
            for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $contextLines[$j])) }
            $totalPrinted++
        }
        if ($hits.Count -gt $selected.Count) { $writer.WriteLine("WARNING: Contexts limited: $($selected.Count) of $($hits.Count) hits shown in this module.") }
    }
    $writer.WriteLine("`n=== TOTALS ===")
    $writer.WriteLine("Modules present: $modulesFound of $($names.Count); numbered files: $totalFiles; detected functions: $totalFunctions; candidate instructions: $totalHits; contexts printed: $totalPrinted")
    if ($totalFiles -eq 0) { $writer.WriteLine('WARNING: No numbered source files scanned; negative results are not meaningful.') }
    $writer.WriteLine('No automatic vtable or module-to-object mapping performed. Missing or patched modules remain unverified.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'
