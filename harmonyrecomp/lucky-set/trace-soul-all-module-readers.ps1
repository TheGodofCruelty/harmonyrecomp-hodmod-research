param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Not a directory: $root" }
$files = @(Get-ChildItem -LiteralPath $root -Recurse -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object FullName)
if ($files.Count -eq 0) { throw "No numbered generated sources found under: $root" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-all-module-readers-{0}.txt' -f [guid]::NewGuid().ToString('N'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write), [Text.UTF8Encoding]::new($false))
$counts = @{}
$hits = 0
$printed = 0
$maxContexts = 150
$functions = 0
try {
    $writer.WriteLine('READ-ONLY ALL-MODULE CANDIDATE SOUL SUB-BUFFER READER SCAN')
    $writer.WriteLine('Writes only this report. No game files, saves, packages, archives or settings are changed.')
    $writer.WriteLine('Paths may reveal your Windows username. Static matches are not runtime proof.')
    $writer.WriteLine('Candidate: if earlier pointer provenance holds, virtual slot +332 receives sub-buffer in r4 with selector-10 field at +84.')
    $writer.WriteLine('Scans all numbered harmonyrecomp_recomp.N.cpp files recursively. Finds PPC lfs/lfsu/lwz at +84 from entry r4 or simple mr copies.')
    $writer.WriteLine('Aliases are NOT invalidated: unrelated pointers, register reuse and calls can produce false positives. Computed/indexed offsets, other aliases and non-numbered files can be missed.')
    $writer.WriteLine('Matches do not identify the virtual target, buffer identity, reachability or soul-drop behavior.')
    $writer.WriteLine("Generated root: $root")
    $writer.WriteLine("Numbered files: $($files.Count)")
    foreach ($file in $files) {
        $module = $file.DirectoryName.Substring($root.Length).TrimStart([char[]]@('\','/'))
        if (-not $counts.ContainsKey($module)) { $counts[$module] = [pscustomobject]@{ Files=0; Hits=0 } }
        $counts[$module].Files++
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
            if ($line -match '^\s*//\s*mr\s+(r\d+),\s*(r\d+)\s*$') {
                $dest = $Matches[1]; $source = $Matches[2]
                if ($aliases.ContainsKey($source)) { $aliases[$dest] = $true }
            }
            if ($line -match '^\s*//\s*(lfsu?|lwz)\s+(?:f|r)\d+,\s*84\((r\d+)\)\s*$') {
                $op = $Matches[1]; $reg = $Matches[2]
                if ($aliases.ContainsKey($reg)) {
                    $hits++; $counts[$module].Hits++
                    $writer.WriteLine(("HIT {0}: {1}\{2}:{3} {4} entry={5} base={6} {7}" -f $hits, $module, $file.Name, ($i+1), $function, ($start+1), $reg, $line.Trim()))
                    if ($printed -lt $maxContexts) {
                        $printed++
                        $lo = [Math]::Max($start, $i - 20)
                        $hi = [Math]::Min($lines.Length - 1, $i + 30)
                        for ($j = $lo; $j -le $hi; $j++) {
                            if ($j -gt $i -and $lines[$j] -match '^\}\s*$') { break }
                            $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                        }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $function = $null }
        }
    }
    $writer.WriteLine("`n=== MODULE COUNTS ===")
    foreach ($name in @($counts.Keys | Sort-Object)) {
        $writer.WriteLine(('{0}: files={1}; hits={2}' -f $name, $counts[$name].Files, $counts[$name].Hits))
    }
    $writer.WriteLine("`nTOTAL files=$($files.Count); functions=$functions; hits=$hits; contexts=$printed; context cap=$maxContexts")
    if ($hits -gt $printed) { $writer.WriteLine('WARNING: contexts capped; all hit summaries still listed.') }
    $writer.WriteLine('No negative inference for unscanned files or unrecognized access patterns; virtual target unresolved.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Numbered files: $($files.Count); candidate hits: $hits; contexts: $printed"
Write-Host 'Only the new Research report was written.'
