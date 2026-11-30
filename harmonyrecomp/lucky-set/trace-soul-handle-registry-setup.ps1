param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) { throw "Missing directory: $defaultDir" }
$expected = @{
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
    'harmonyrecomp_recomp.34.cpp' = 'DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F'
    'harmonyrecomp_recomp.35.cpp' = '264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $actual = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($actual -ne $expected[$name]) { throw "Hash mismatch for ${name}: $actual; no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }
$targets = @('sub_8245A400', 'sub_825BB4B8', 'sub_825BDFE0')
$definitions = @{}
$calls = @{}
foreach ($name in $targets) { $definitions[$name] = 0; $calls[$name] = 0 }
$definitionCap = 8000
$contextCap = 10
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-handle-registry-setup-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE REGISTRY SETUP AND EQUIPMENT HELPER')
    $writer.WriteLine('Only this unique report is written under Research. No game, save, mod, source, SDK or settings files are modified; no process is launched.')
    $writer.WriteLine('Source paths may reveal personal information. Static code does not prove runtime identity, factory selection, vtable dispatch or source-to-binary correspondence.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Other modules and file formats are not scanned.')
    $writer.WriteLine('Extracts selected full definitions and direct generated-C++ call statements with bounded contexts. Indirect calls, other forms and transitive callees are not followed.')
    $writer.WriteLine('The two registry setup functions are candidates from +172 store matches; matching offsets alone do not identify the registry.')
    $writer.WriteLine("Source directory: $defaultDir; numbered files: $($files.Count)")
    $writer.WriteLine("Targets: $($targets -join ', '); definition cap: $definitionCap lines; direct-call contexts per target: $contextCap")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or after preflight; after=$after; provenance uncertain.")
        }
        $currentFunction = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $currentFunction = $Matches[1]
                if ($definitions.ContainsKey($currentFunction)) {
                    $definitions[$currentFunction]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $currentFunction in $($file.Name).")
                    } else {
                        $last = [Math]::Min($end, $i + $definitionCap - 1)
                        $writer.WriteLine("--- DEFINITION $currentFunction default/$($file.Name):$($i + 1)-$($end + 1) ---")
                        for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at line cap.') }
                    }
                }
            }
            if ($lines[$i] -match '^\s*(sub_8245A400|sub_825BB4B8|sub_825BDFE0)\(ctx,\s*base\);') {
                $target = $Matches[1]
                $calls[$target]++
                $writer.WriteLine("CALL $target default/$($file.Name):$($i + 1) function=$currentFunction")
                if ($calls[$target] -le $contextCap) {
                    $first = [Math]::Max(0, $i - 35)
                    $last = [Math]::Min($lines.Length - 1, $i + 15)
                    $writer.WriteLine("--- CALL CONTEXT $($first + 1)-$($last + 1) ---")
                    for ($j = $first; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '^\}\s*$') { $currentFunction = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($name in $targets) {
        $writer.WriteLine("$name definitions: $($definitions[$name]); direct calls: $($calls[$name])")
        if ($definitions[$name] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $name in scan scope.") }
        if ($calls[$name] -gt $contextCap) { $warnings++; $writer.WriteLine("WARNING: call contexts capped for $name; all detected calls are listed.") }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Contexts can cross function boundaries. No conclusion about live handle lifetimes or dispatch follows from this scan alone.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
