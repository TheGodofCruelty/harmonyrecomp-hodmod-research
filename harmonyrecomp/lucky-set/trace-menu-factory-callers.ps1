param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$default = Join-Path (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath 'default'
if (-not (Test-Path -LiteralPath $default -PathType Container)) { throw "Missing default generated-source directory: $default" }
$source18 = Join-Path $default 'harmonyrecomp_recomp.18.cpp'
$expected18 = '6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6'
if (-not (Test-Path -LiteralPath $source18 -PathType Leaf)) { throw "Missing required source: $source18" }
if ((Get-FileHash -LiteralPath $source18 -Algorithm SHA256).Hash -ne $expected18) {
    throw 'Source 18 fingerprint differs from the previously inspected file; no report created.'
}
$files = @(Get-ChildItem -LiteralPath $default -File | Where-Object {
    $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$'
} | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources found in $default" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('menu-factory-callers-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$definitions = 0
$calls = 0
$other = 0
$printedCalls = 0
$printedOther = 0
$warnings = 0
$contextCap = 25
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE MENU FACTORY AND CALLERS')
    $writer.WriteLine('Reads numbered default generated C++ files and writes only this report; no process memory, injection, build, launch, game, assets or saves are touched.')
    $writer.WriteLine('Paths may contain personal information. Static matches do not prove live execution, object identity or slot behavior.')
    $writer.WriteLine('Does not resolve indirect dispatch, split numeric addresses, other modules or runtime state. Contexts can cross function boundaries.')
    $writer.WriteLine("Source directory: $default; numbered source count: $($files.Count); target: sub_82417E48")
    $writer.WriteLine("Full call and other-reference contexts capped at $contextCap each; all matching lines are listed.")
    if ($files.Count -ne 66) {
        $warnings++
        $writer.WriteLine('WARNING: source count differs from the prior 66-file scan; coverage may differ.')
    }
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        if ($file.Name -ieq 'harmonyrecomp_recomp.18.cpp' -and $before -ne $expected18) {
            throw 'Source 18 changed since the precheck; this report is incomplete.'
        }
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        if ($before -ne $after) { throw "Source changed during reading: $($file.FullName); this report is incomplete." }
        $writer.WriteLine("`n=== SOURCE $($file.Name); SHA-256 before/after: $before ===")
        $current = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') { $current = $Matches[1] }
            if ($line -match '(?i)\bsub_82417E48\b') {
                if ($line -match '^\s*DEFINE_REX_FUNC\(sub_82417E48\)\s*\{') {
                    $definitions++
                    $writer.WriteLine("Definition $($file.Name):$($i + 1) function=$current : $($line.Trim())")
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) { throw "Unterminated target definition in $($file.FullName); report incomplete." }
                    $writer.WriteLine("--- COMPLETE DEFINITION lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $end; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                } else {
                    if ($line -match '^\s*sub_82417E48\s*\(ctx,\s*base\);') {
                        $kind = 'Call'
                        $calls++
                        $include = $printedCalls -lt $contextCap
                        if ($include) { $printedCalls++ }
                    } else {
                        $kind = 'Other'
                        $other++
                        $include = $printedOther -lt $contextCap
                        if ($include) { $printedOther++ }
                    }
                    $writer.WriteLine("$kind $($file.Name):$($i + 1) function=$current : $($line.Trim())")
                    if ($include) {
                        $lo = [Math]::Max(0, $i - 60)
                        $hi = [Math]::Min($lines.Length - 1, $i + 40)
                        $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                        for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    if ($definitions -ne 1) {
        $warnings++
        $writer.WriteLine("WARNING: expected one target definition; found $definitions.")
    }
    if ($calls -gt $printedCalls -or $other -gt $printedOther) {
        $warnings++
        $writer.WriteLine('WARNING: some contexts were capped; all matching lines are still listed.')
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Definitions: $definitions; direct calls: $calls (contexts $printedCalls); other references: $other (contexts $printedOther); warnings: $warnings")
    $writer.WriteLine('END OF COMPLETE SCAN. An interrupted or failed report without this marker is incomplete.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Share the complete report and console output. Source paths in the report may contain personal information.'
