param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Not a directory: $root" }
$files = @(Get-ChildItem -LiteralPath $root -Recurse -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object FullName)
if ($files.Count -eq 0) { throw "No numbered generated source files found under $root" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-object-field-{0}.txt' -f [guid]::NewGuid().ToString('N'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read), [Text.UTF8Encoding]::new($false))
$targets = @('sub_8245ABE8', 'sub_8245AD10', 'sub_824626F0')
$definitionCounts = @{}
foreach ($target in $targets) { $definitionCounts[$target] = 0 }
$hitCount = 0
$contextCount = 0
$maxContexts = 120
$maxDefinitionLines = 7000
try {
    $writer.WriteLine('READ-ONLY CANDIDATE SOUL OBJECT FIELD TRACE')
    $writer.WriteLine('Only this new Research report is written. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Paths may disclose your Windows username. Static candidates are not runtime proof.')
    $writer.WriteLine('Prior report: sub_824626F0 loads float +84 from r30 then stores it to +2652 from r31. Pointer identity, dispatch target and soul relevance remain unproven.')
    $writer.WriteLine('Definitions of sub_8245ABE8, sub_8245AD10 and sub_824626F0 are included to inspect provenance and indirect dispatch.')
    $writer.WriteLine('Search: PPC comment instructions with displacement 2652 and any base register; numbered generated C++ files under all existing modules.')
    $writer.WriteLine('This misses indexed loads, computed bases, other displacements and other source file types. Matches may concern unrelated object types.')
    $writer.WriteLine("Generated root: $root")
    $writer.WriteLine("Numbered files found: $($files.Count)")
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $function = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $function = $Matches[1]
                if ($targets -contains $function) {
                    $definitionCounts[$function]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $writer.WriteLine("WARNING: unclosed definition $function in $($file.FullName)")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("`n=== DEFINITION $function $($file.FullName):$($i + 1)-$($end + 1) ===")
                    for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.") }
                }
            }
            if ($line -match '^\s*//\s*[a-zA-Z0-9_.]+\s+[^\r\n]*\b2652\(r\d+\)') {
                $hitCount++
                $writer.WriteLine("`nHIT $hitCount $($file.FullName):$($i + 1) $function $($line.Trim())")
                if ($contextCount -lt $maxContexts) {
                    $contextCount++
                    $lo = [Math]::Max(0, $i - 30)
                    $hi = [Math]::Min($lines.Length - 1, $i + 30)
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $function = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitionCounts[$target])")
        if ($definitionCounts[$target] -ne 1) { $writer.WriteLine("WARNING: expected one definition of $target; check module/source layout.") }
    }
    $writer.WriteLine("Numbered files scanned: $($files.Count); +2652 instruction hits: $hitCount; contexts printed: $contextCount")
    if ($hitCount -gt $contextCount) { $writer.WriteLine("WARNING: contexts capped at $maxContexts; all matching instruction summaries are printed.") }
    $writer.WriteLine('A matching displacement does not prove object identity, virtual dispatch, soul-drop behavior, or runtime reachability.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Numbered files scanned: $($files.Count); +2652 instruction hits: $hitCount; contexts printed: $contextCount"
Write-Host 'Upload the report. Only the new Research report was written.'
