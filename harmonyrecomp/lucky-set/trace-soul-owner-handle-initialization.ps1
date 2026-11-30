param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) { throw "Missing directory: $defaultDir" }
$expected = @{
    'harmonyrecomp_recomp.20.cpp' = 'C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
    'harmonyrecomp_recomp.34.cpp' = 'DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F'
    'harmonyrecomp_recomp.35.cpp' = '264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Hash mismatch for ${name}: $hash; no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }
$targets = @('sub_82459E30', 'sub_825BEAE8')
$definitions = @{}
$calls = @{}
foreach ($name in $targets) { $definitions[$name] = 0; $calls[$name] = 0 }
$maxDefinitionLines = 8000
$maxContextsPerTarget = 25
$maxStoreContexts = 40
$storeCount = 0
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-owner-handle-init-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE OWNER HANDLE INITIALIZATION')
    $writer.WriteLine('Only this report is written under Research. No game, save, mod, source, SDK or settings files are modified; no process is launched.')
    $writer.WriteLine('Source paths may reveal personal information. Static code does not establish execution, runtime identity, dispatch or source-to-binary correspondence.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default; other modules and source formats are not scanned.')
    $writer.WriteLine('Extracts selected definitions, direct generated-C++ call statements and heuristic PPC-comment stw/stwu +172 stores. Other call/store forms and indexed or computed writes may be missed.')
    $writer.WriteLine('Store displacement +172 is not unique to the registry; contexts can cross branches or functions. Analyze register and object provenance before drawing conclusions.')
    $writer.WriteLine("Source directory: $defaultDir; numbered files: $($files.Count)")
    $writer.WriteLine("Caps: $maxDefinitionLines lines per definition, $maxContextsPerTarget call contexts per target, $maxStoreContexts store contexts. All matching calls and stores are listed.")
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
                        $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                        $writer.WriteLine("--- DEFINITION $currentFunction default/$($file.Name):$($i + 1)-$($end + 1) ---")
                        for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at line cap.') }
                    }
                }
            }
            if ($lines[$i] -match '^\s*(sub_82459E30|sub_825BEAE8)\(ctx,\s*base\);') {
                $target = $Matches[1]
                $calls[$target]++
                $writer.WriteLine("CALL $target default/$($file.Name):$($i + 1) function=$currentFunction")
                if ($calls[$target] -le $maxContextsPerTarget) {
                    $first = [Math]::Max(0, $i - 35); $last = [Math]::Min($lines.Length - 1, $i + 15)
                    $writer.WriteLine("--- CALL CONTEXT $($first + 1)-$($last + 1) ---")
                    for ($j = $first; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '^\s*//\s+stw(?:u)?\s+r\d+\s*,\s*172\s*\(\s*r\d+\s*\)') {
                $storeCount++
                $writer.WriteLine(('STORE +172 default/{0}:{1} function={2} {3}' -f $file.Name, ($i + 1), $currentFunction, $lines[$i].Trim()))
                if ($storeCount -le $maxStoreContexts) {
                    $first = [Math]::Max(0, $i - 30); $last = [Math]::Min($lines.Length - 1, $i + 15)
                    $writer.WriteLine("--- STORE CONTEXT $($first + 1)-$($last + 1) ---")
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
        if ($calls[$name] -gt $maxContextsPerTarget) { $warnings++; $writer.WriteLine("WARNING: call contexts capped for $name; all calls are listed.") }
    }
    $writer.WriteLine("PPC-comment +172 stores: $storeCount")
    if ($storeCount -gt $maxStoreContexts) { $warnings++; $writer.WriteLine('WARNING: +172 store contexts capped; all stores are listed.') }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Matching offsets or apparent handle relationships do not establish the live registry, receiver, vtable, or soul-drop behavior.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
