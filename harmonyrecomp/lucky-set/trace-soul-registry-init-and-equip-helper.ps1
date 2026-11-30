param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$sourceDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) { throw "Missing directory: $sourceDir" }
$expected = @{
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
    'harmonyrecomp_recomp.34.cpp' = 'DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F'
    'harmonyrecomp_recomp.35.cpp' = '264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $sourceDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Hash mismatch for ${name}: $hash; no report created." }
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }
$targets = @('sub_825BE978', 'sub_8245A7D0')
$definitions = @{}
$calls = @{}
foreach ($target in $targets) { $definitions[$target] = 0; $calls[$target] = 0 }
$cap = 8000
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-registry-init-equip-helper-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: REGISTRY INIT AND EQUIPMENT SUB-HELPER')
    $writer.WriteLine('Only this unique report is written under Research. No game, save, mod, source, SDK or settings files are modified; no process is launched.')
    $writer.WriteLine('Source paths may reveal personal information. Static source does not prove live execution, handle lifetime, dispatch or correspondence to the running binary.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Other modules and file formats are not scanned.')
    $writer.WriteLine('Full target definitions and matching direct generated-C++ call statements are printed. Calls have no surrounding context. Indirect calls and transitive callees are not followed.')
    $writer.WriteLine('Inspect indexed stores, aliases, pointer provenance and callee behavior manually; the script does not prove preservation of equipment +104.')
    $writer.WriteLine("Source directory: $sourceDir; numbered files: $($files.Count)")
    $writer.WriteLine("Targets: $($targets -join ', '); definition cap: $cap lines")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or after preflight; after=$after; provenance uncertain.")
        }
        $current = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($definitions.ContainsKey($current)) {
                    $definitions[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current in $($file.Name).")
                    } else {
                        $last = [Math]::Min($end, $i + $cap - 1)
                        $writer.WriteLine("--- DEFINITION $current default/$($file.Name):$($i + 1)-$($end + 1) ---")
                        for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at line cap.') }
                    }
                }
            }
            if ($lines[$i] -match '^\s*(sub_825BE978|sub_8245A7D0)\(ctx,\s*base\);') {
                $target = $Matches[1]
                $calls[$target]++
                $writer.WriteLine("CALL $target default/$($file.Name):$($i + 1) function=$current")
            }
            if ($lines[$i] -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitions[$target]); direct calls: $($calls[$target])")
        if ($definitions[$target] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $target in scan scope.") }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('No conclusion about runtime identity, table values, aliases or indirect/transitive behavior follows from this report alone.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
