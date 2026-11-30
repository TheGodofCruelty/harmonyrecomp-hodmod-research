param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$source = Join-Path (Join-Path (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath 'default') 'harmonyrecomp_recomp.17.cpp'
$expected = '8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD'
if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw "Missing source file: $source" }
$before = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($before -ne $expected) { throw "Source hash mismatch: $before; no report created." }
$lines = [IO.File]::ReadAllLines($source)
$after = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($after -ne $expected) { throw "Source changed during read: $after; no report created." }

$targets = @('sub_823E7FC8', 'sub_823E8100', 'sub_823EBDE0')
$definitions = @{}
$calls = @{}
$contexts = @{}
foreach ($target in $targets) { $definitions[$target] = 0; $calls[$target] = 0; $contexts[$target] = 0 }
$definitionCap = 12000
$contextCap = 25
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-menu-index-targets-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: TARGETED CANDIDATE MENU +348 WRITERS')
    $writer.WriteLine('Only this uniquely named report is written under Research. No process, build, game, mod, save or asset is launched or changed.')
    $writer.WriteLine('Source paths may reveal personal information. Matching displacement, nearby addresses or direct calls do not prove object identity or live execution.')
    $writer.WriteLine('Scope: only generated/default/harmonyrecomp_recomp.17.cpp. Other files and modules, indirect calls, aliases and transitive callees are excluded.')
    $writer.WriteLine('Definitions and direct-call contexts are capped; contexts may cross function boundaries and require control-flow and register analysis.')
    $writer.WriteLine('This report cannot establish live slot identity, Soul Eater runtime ID, +104 preservation, +332 dispatch or drop behavior.')
    $writer.WriteLine("Source: $source; SHA-256 before and after read: $before")
    $writer.WriteLine("Definition and direct-call targets: $($targets -join ', '); definition cap: $definitionCap; call context cap per target: $contextCap")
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
                    $writer.WriteLine("WARNING: no closing line found for $current.")
                } else {
                    $last = [Math]::Min($end, $i + $definitionCap - 1)
                    $writer.WriteLine("`n--- DEFINITION $current lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at cap.') }
                }
            }
        }
        if ($lines[$i] -match '^\s*(sub_823E7FC8|sub_823E8100|sub_823EBDE0)\(ctx,\s*base\);') {
            $target = $Matches[1]
            $calls[$target]++
            $writer.WriteLine("CALL $target source line $($i + 1) function=$current")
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
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitions[$target]); direct calls in file 17: $($calls[$target]); contexts printed: $($contexts[$target])")
        if ($definitions[$target] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $target in this file.") }
        if ($calls[$target] -gt $contexts[$target]) { $warnings++; $writer.WriteLine("WARNING: context cap reached for $target; all matching calls in this file are listed.") }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Static candidates only. No conclusions about live execution or object identity follow from the scan alone.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Read-only static source trace. Share the complete report for analysis.'
