param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$sourceDir = Join-Path (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath 'default'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) { throw "Missing source directory: $sourceDir" }
$anchor = Join-Path $sourceDir 'harmonyrecomp_recomp.17.cpp'
$expected = '8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD'
if (-not (Test-Path -LiteralPath $anchor -PathType Leaf)) { throw "Missing anchor: $anchor" }
$anchorHash = (Get-FileHash -LiteralPath $anchor -Algorithm SHA256).Hash
if ($anchorHash -ne $expected) { throw "Anchor hash mismatch: $anchorHash; no report created." }
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-menu-index-provenance-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$warnings = 0
$definitionCount = 0
$definitionCap = 12000
$hits = 0
$contextCount = 0
$contextCap = 60
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE MENU +348 INDEX PROVENANCE')
    $writer.WriteLine('Writes only this uniquely named report under Research; no game process, Rex, build, mods, saves or assets are launched or changed.')
    $writer.WriteLine('Local paths may contain personal information. Static source does not establish live execution, item identity, object identity, or source-to-binary correspondence.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default; other modules, non-numbered sources and indirect calls are excluded.')
    $writer.WriteLine('Lists direct PPC-comment stores at displacement 348 and addi address formations with immediate 348. Matches can be unrelated objects or arithmetic.')
    $writer.WriteLine('Indexed stores, aliases, bulk initialization, split arithmetic, non-PPC-code accesses and transitive calls can be missed. No result proves preservation or initialization.')
    $writer.WriteLine('Prints the complete known caller definition subject to a cap; match contexts are capped and may cross function boundaries.')
    $writer.WriteLine("Source directory: $sourceDir; numbered source files: $($files.Count); context cap: $contextCap; definition cap: $definitionCap")

    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($file.Name -eq 'harmonyrecomp_recomp.17.cpp' -and $after -ne $expected)) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or after preflight; after=$after")
        }
        $current = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($current -eq 'sub_823E8500') {
                    $definitionCount++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: no closing line for $current in $($file.Name).")
                    } else {
                        $last = [Math]::Min($end, $i + $definitionCap - 1)
                        $writer.WriteLine("--- DEFINITION $current default/$($file.Name):$($i + 1)-$($end + 1) ---")
                        for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at cap.') }
                    }
                }
            }
            $isStore = $lines[$i] -match '^\s*//\s*(stw|stwu|std|stdu|sth|sthu|stb|stbu|stfs|stfsu|stfd|stfdu)\s+[rf]\d+,\s*348\(r\d+\)'
            $isAddress = $lines[$i] -match '^\s*//\s*addi\s+r\d+,\s*r\d+,\s*348\s*$'
            if ($isStore -or $isAddress) {
                $hits++
                $kind = if ($isStore) { 'STORE' } else { 'ADDI' }
                $writer.WriteLine("MATCH $kind default/$($file.Name):$($i + 1) function=$current : $($lines[$i].Trim())")
                if ($contextCount -lt $contextCap) {
                    $contextCount++
                    $lo = [Math]::Max(0, $i - 35)
                    $hi = [Math]::Min($lines.Length - 1, $i + 20)
                    $writer.WriteLine("--- MATCH CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("sub_823E8500 definitions: $definitionCount; candidate matches: $hits; contexts printed: $contextCount")
    if ($definitionCount -ne 1) { $warnings++; $writer.WriteLine('WARNING: expected exactly one known caller definition in scan scope.') }
    if ($hits -gt $contextCount) { $warnings++; $writer.WriteLine('WARNING: context cap reached; all matching locations are listed.') }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Candidate matches require manual object-provenance analysis; no live slot identity is established.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Read-only static source trace. Share the complete report for analysis.'
