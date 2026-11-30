param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$sourceDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Missing generated source directory: $sourceDir"
}

# Hashes identify source versions from the user's previous reports; they do not
# establish that the installed executable was built from these sources.
$expected = @{
    'harmonyrecomp_recomp.16.cpp' = '54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8'
    'harmonyrecomp_recomp.17.cpp' = '8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
    'harmonyrecomp_recomp.22.cpp' = 'BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47'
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

$targets = @('sub_823EBCC8', 'sub_82476DE0', 'sub_823C8BE8', 'sub_823C9448')
$callerTargets = @('sub_823EBCC8', 'sub_82476DE0')
$definitions = @{}
$calls = @{}
$contexts = @{}
foreach ($target in $targets) { $definitions[$target] = 0 }
foreach ($target in $callerTargets) { $calls[$target] = 0; $contexts[$target] = 0 }
$definitionCap = 8000
$contextCap = 25
$warnings = 0

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-equipment-id-provenance-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: EQUIPMENT ITEM AND SLOT PROVENANCE')
    $writer.WriteLine('Only this unique report is written under Research. No process is launched; no game, save, mod, source, SDK or settings files are modified.')
    $writer.WriteLine('Local paths may reveal personal information. Generated source is not proof of live execution, source-to-binary correspondence, item identity or virtual dispatch.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Indirect calls, transitive callees, other modules and non-numbered files are not scanned.')
    $writer.WriteLine('Definitions are capped; direct-call contexts can cross function boundaries and require manual control-flow and register analysis. Contexts are capped per caller target.')
    $writer.WriteLine('These are candidate equipment assignment paths; the trace does not identify the Soul Eater Ring runtime ID or prove +104 preservation.')
    $writer.WriteLine("Source directory: $sourceDir; numbered files: $($files.Count)")
    $writer.WriteLine("Definitions: $($targets -join ', '); definition cap: $definitionCap lines")
    $writer.WriteLine("Direct caller targets: $($callerTargets -join ', '); context cap: $contextCap each")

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
                        $last = [Math]::Min($end, $i + $definitionCap - 1)
                        $writer.WriteLine("--- DEFINITION $current default/$($file.Name):$($i + 1)-$($end + 1) ---")
                        for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at line cap.') }
                    }
                }
            }
            if ($lines[$i] -match '^\s*(sub_823EBCC8|sub_82476DE0)\(ctx,\s*base\);') {
                $target = $Matches[1]
                $calls[$target]++
                $writer.WriteLine("CALL $target default/$($file.Name):$($i + 1) function=$current")
                if ($contexts[$target] -lt $contextCap) {
                    $contexts[$target]++
                    $lo = [Math]::Max(0, $i - 60)
                    $hi = [Math]::Min($lines.Length - 1, $i + 20)
                    $writer.WriteLine("--- CALL CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitions[$target])")
        if ($definitions[$target] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $target in scan scope.") }
    }
    foreach ($target in $callerTargets) {
        $writer.WriteLine("$target direct calls: $($calls[$target]); contexts printed: $($contexts[$target])")
        if ($calls[$target] -gt $contexts[$target]) { $warnings++; $writer.WriteLine("WARNING: context cap reached for $target; all matching call locations listed.") }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Static evidence only; indirect calls and runtime data require separate investigation.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Read-only static source trace. Share the complete report for analysis.'
