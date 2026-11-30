param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) {
    throw "Generated source directory is not a folder: $root"
}
$modules = @(Get-ChildItem -LiteralPath $root -Directory | Where-Object { $_.Name -like 'dll_*' } | Sort-Object Name)
if ($modules.Count -eq 0) { throw "No dll_* module directories found in: $root" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-dll-readers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)

try {
    $writer.WriteLine('READ-ONLY GENERATED DLL MODULE BOOT READER SEARCH')
    $writer.WriteLine('Writes only this timestamped Research report. No game files, saves, mods, packages or settings are modified.')
    $writer.WriteLine('Paths may reveal the Windows username. Static heuristic only; no runtime observation or vtable identity is established.')
    $writer.WriteLine('Search scope: numbered harmonyrecomp_recomp.N.cpp files directly within generated/dll_* folders, not default or arbitrary nested files.')
    $writer.WriteLine('Finds PPC lfs/lfsu loads at +28 from r4 or registers copied from r4 at any point in the function.')
    $writer.WriteLine('Aliases are never invalidated: register reuse, branches and calls can make them stale. Indexed, interprocedural, integer, and other float access forms are missed.')
    $writer.WriteLine('Earlier virtual calls might modify the buffer. The actual module, virtual target, candidate row and speed formula remain unverified.')
    $writer.WriteLine("Generated root: $root")
    $writer.WriteLine("DLL module directories: $($modules.Count)")
    $writer.WriteLine("`n=== MODULE INVENTORY ===")
    foreach ($module in $modules) { $writer.WriteLine($module.Name) }

    $results = [Collections.Generic.List[object]]::new()
    $fileCount = 0
    $functionCount = 0
    $perModule = @{}
    foreach ($module in $modules) {
        $files = @(Get-ChildItem -LiteralPath $module.FullName -File -Filter 'harmonyrecomp_recomp.*.cpp' |
            Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
        foreach ($file in $files) {
            $fileCount++
            $lines = [IO.File]::ReadAllLines($file.FullName)
            $function = $null
            $aliases = @{}
            $functionStart = 0
            for ($i = 0; $i -lt $lines.Length; $i++) {
                $line = $lines[$i]
                if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                    $function = $Matches[1]
                    $functionStart = $i
                    $functionCount++
                    $aliases = @{ r4 = $true }
                }
                if ($null -ne $function) {
                    if ($line -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') {
                        $aliases[$Matches[1]] = $true
                    }
                    if ($line -match '^\s*//\s*lfsu?\s+f\d+,\s*28\((r\d+)\)\s*$') {
                        $reg = $Matches[1]
                        if ($aliases.ContainsKey($reg)) {
                            if (-not $perModule.ContainsKey($module.Name)) { $perModule[$module.Name] = 0 }
                            $perModule[$module.Name]++
                            $results.Add([pscustomobject]@{
                                Module = $module.Name; File = $file.FullName; Name = $file.Name
                                Function = $function; Start = $functionStart; Index = $i; Register = $reg
                                Instruction = $line.Trim()
                            })
                        }
                    }
                    if ($line -match '^\}\s*$') { $function = $null }
                }
            }
        }
    }
    $writer.WriteLine("`n=== TOTALS BY MATCHING MODULE ===")
    $writer.WriteLine("Numbered files: $fileCount; detected functions: $functionCount; matching load instructions: $($results.Count)")
    foreach ($key in @($perModule.Keys | Sort-Object)) { $writer.WriteLine(('{0}: {1}' -f $key, $perModule[$key])) }
    if ($results.Count -eq 0) { $writer.WriteLine('No matches with this narrow heuristic; this is not proof that DLL modules do not read the field.') }

    $cap = 150
    $shown = 0
    $writer.WriteLine("`n=== CANDIDATE LOAD CONTEXTS (first $cap in module/file order; not ranked) ===")
    $cachedFile = ''
    $cachedLines = @()
    foreach ($result in $results) {
        if ($shown -ge $cap) { break }
        if ($cachedFile -ne $result.File) {
            $cachedFile = $result.File
            $cachedLines = [IO.File]::ReadAllLines($cachedFile)
        }
        $shown++
        $writer.WriteLine("`n--- $($result.Module)/$($result.Name):$($result.Index + 1) function=$($result.Function) entry=$($result.Start + 1) alias=$($result.Register) ---")
        $lo = [Math]::Max($result.Start, $result.Index - 12)
        $hi = [Math]::Min($cachedLines.Length - 1, $result.Index + 16)
        for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $cachedLines[$j])) }
    }
    $writer.WriteLine("`nContexts printed: $shown of $($results.Count).")
    if ($results.Count -gt $cap) { $writer.WriteLine('WARNING: Candidate contexts were capped; earlier file order does not imply higher confidence.') }

    $writer.WriteLine("`n=== REGISTRY / EXPORT CLUES ===")
    $registry = Join-Path $root 'default\module_registry.cpp'
    if (Test-Path -LiteralPath $registry -PathType Leaf) {
        $lines = [IO.File]::ReadAllLines($registry)
        $writer.WriteLine("default/module_registry.cpp: $($lines.Length) lines; first 180 lines follow")
        $end = [Math]::Min($lines.Length, 180)
        for ($i = 0; $i -lt $end; $i++) { $writer.WriteLine(('{0}: {1}' -f ($i + 1), $lines[$i])) }
        if ($lines.Length -gt $end) { $writer.WriteLine('WARNING: Registry listing capped at 180 lines.') }
    } else { $writer.WriteLine('default/module_registry.cpp not found.') }
    $writer.WriteLine('Module-specific export/ordinal text matches in init and register files, first 100 lines total:')
    $clueCount = 0
    $clueShown = 0
    foreach ($module in $modules) {
        foreach ($name in @('harmonyrecomp_init.cpp', 'harmonyrecomp_register.cpp')) {
            $path = Join-Path $module.FullName $name
            if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { continue }
            $lines = [IO.File]::ReadAllLines($path)
            for ($i = 0; $i -lt $lines.Length; $i++) {
                if ($lines[$i] -match '(?i)export|ordinal|XexGetProcedureAddress') {
                    $clueCount++
                    if ($clueShown -lt 100) {
                        $writer.WriteLine(('{0}/{1}:{2}: {3}' -f $module.Name, $name, ($i + 1), $lines[$i]))
                        $clueShown++
                    }
                }
            }
        }
    }
    $writer.WriteLine("Registration clue lines: $clueCount; printed: $clueShown; cap: 100.")
    if ($clueCount -gt $clueShown) { $writer.WriteLine('WARNING: Registration clue lines capped.') }
    $writer.WriteLine('Absence of matching text does not prove export data is absent. Inspect implementations and module mapping separately.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'
