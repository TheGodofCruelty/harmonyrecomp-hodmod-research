param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required default source directory is missing: $defaultDir"
}
$expected = @{
    'harmonyrecomp_recomp.1.cpp' = 'C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $expected[$name]) {
        throw "Source hash differs from the prior report: $name; no report created."
    }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$definitions = @{ 'sub_82247990' = 0; 'sub_8246EA48' = 0 }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('drop-identifiers-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$maxDefinitionLines = 12000
$maxContexts = 100
$hits = 0
$printed = 0
$warnings = 0
try {
    $writer.WriteLine('READ-ONLY TRACE: THRESHOLD CALLER AND CANDIDATE RESULT IDENTIFIERS')
    $writer.WriteLine('Writes only this report under Research; no game, save, package, source, SDK, or settings files are modified.')
    $writer.WriteLine('Static generated source only. Local paths may reveal personal information. No live execution or source/native equivalence is established.')
    $writer.WriteLine('Scope: numbered default harmonyrecomp_recomp.N.cpp files, not other modules or unnumbered files.')
    $writer.WriteLine('Extracts sub_82247990 and sub_8246EA48. Finds PPC comments containing selected literal 62360/62364 or signed -3176/-3172 offsets, also hexadecimal F398/F39C.')
    $writer.WriteLine('Heuristic literal hits can be unrelated to these objects; contexts may cross branches or function boundaries. Computed offsets and other encodings can be missed.')
    $writer.WriteLine('Neither item nor soul identity, field ownership, control flow, result semantics, patch location or runtime behavior is proved by a match.')
    $writer.WriteLine("Root: $root; files: $($files.Count); definition cap: $maxDefinitionLines; context cap: $maxContexts")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source hash changed during scan or since preflight; after=$after. Provenance uncertain.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($definitions.ContainsKey($current)) {
                    $definitions[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("--- DEFINITION $current lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*//\s+\w+\s+[^\r\n]*(?<![\w-])(?:62360|62364|-3176|-3172|0xF398|0xF39C)(?![\w])') {
                $hits++
                $writer.WriteLine("CANDIDATE default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($printed -lt $maxContexts) {
                    $printed++
                    $lo = [Math]::Max($functionStart, $i - 35)
                    $hi = [Math]::Min($lines.Length - 1, $i + 35)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($name in @('sub_82247990', 'sub_8246EA48')) {
        $writer.WriteLine("$name definitions: $($definitions[$name])")
        if ($definitions[$name] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $name in scanned files.")
        }
    }
    $writer.WriteLine("Literal candidates: $hits; contexts printed: $printed")
    if ($hits -gt $printed) {
        $warnings++
        $writer.WriteLine('WARNING: context cap reached; all candidate summaries are listed.')
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Literal candidates: $hits; contexts printed: $printed; warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
