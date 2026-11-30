param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Missing default generated source directory: $defaultDir"
}

# Guard the two previously identified source files before creating a report.
$expected = @{
    'harmonyrecomp_recomp.20.cpp' = 'C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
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

$definitions = @('sub_824457B8', 'sub_8245C990', 'sub_8245CD58', 'sub_8245ABE8', 'sub_8245AD10', 'sub_8245B008')
$callTargets = @('sub_8245C990', 'sub_8245CD58', 'sub_8245ABE8', 'sub_8245AD10', 'sub_8245B008')
$defCounts = @{}; $callCounts = @{}; $contextCounts = @{}
foreach ($name in $definitions) { $defCounts[$name] = 0 }
foreach ($name in $callTargets) { $callCounts[$name] = 0; $contextCounts[$name] = 0 }
$maxDefinitionLines = 8000
$maxContextsPerTarget = 20
$beforeLines = 65
$afterLines = 35
$warnings = 0

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-332-receiver-provenance-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE +332 RECEIVER PROVENANCE')
    $writer.WriteLine('Only this new report is written under Research. No game, save, mod, source, SDK, or settings files are modified; no process is launched.')
    $writer.WriteLine('Paths may reveal personal information. Source code is static evidence; it does not prove execution or match to a native binary.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp files directly under generated/default. Other modules and source formats are not scanned.')
    $writer.WriteLine('Includes bounded definitions and generated C++ direct-call statements for selected functions; indirect calls and other call forms may be missed.')
    $writer.WriteLine('Caller contexts can cross branches or function boundaries. Register values, object identity, aliases, reachability and runtime dispatch require manual analysis.')
    $writer.WriteLine('Factory return stored at +2340 and dispatcher receiver at +2340 may be different objects. Matching displacements are not proof of identity.')
    $writer.WriteLine('A reduced probe observed a candidate Soma table word; this trace does not verify the live receiver, vtable, module or soul-drop formula.')
    $writer.WriteLine("Source directory: $defaultDir; numbered files: $($files.Count)")
    $writer.WriteLine("Definitions: $($definitions -join ', '); maximum lines per definition: $maxDefinitionLines")
    $writer.WriteLine("Call targets: $($callTargets -join ', '); context cap per target: $maxContextsPerTarget")

    foreach ($file in $files) {
        $beforeHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $afterHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $beforeHash ===")
        if ($beforeHash -ne $afterHash -or ($expected.ContainsKey($file.Name) -and $afterHash -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed while scanning or since preflight; after=$afterHash; provenance uncertain.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($defCounts.ContainsKey($current)) {
                    $defCounts[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current in $($file.Name).")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("`n--- DEFINITION $current default/$($file.Name):$($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*(sub_8245(?:C990|CD58|ABE8|AD10|B008))\s*\(\s*ctx\s*,\s*base\s*\)\s*;') {
                $target = $Matches[1].ToUpperInvariant().Replace('SUB_', 'sub_')
                $callCounts[$target]++
                $writer.WriteLine("CALL $target default/$($file.Name):$($i + 1) function=$current")
                if ($contextCounts[$target] -lt $maxContextsPerTarget) {
                    $contextCounts[$target]++
                    $lo = [Math]::Max($functionStart, $i - $beforeLines)
                    $hi = [Math]::Min($lines.Length - 1, $i + $afterLines)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1); inspect control flow and function boundaries ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($name in $definitions) {
        $writer.WriteLine("$name definitions: $($defCounts[$name])")
        if ($defCounts[$name] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $name in scanned files.") }
    }
    foreach ($name in $callTargets) {
        $writer.WriteLine("$name direct-call statements: $($callCounts[$name]); contexts printed: $($contextCounts[$name])")
        if ($callCounts[$name] -gt $contextCounts[$name]) { $warnings++; $writer.WriteLine('WARNING: context cap reached; all call summaries are listed.') }
        if ($callCounts[$name] -eq 0) { $writer.WriteLine('NOTE: no matching direct-call statements; other call forms or modules may exist.') }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('No runtime object identity, target resolution or soul behavior is established by this report alone.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
