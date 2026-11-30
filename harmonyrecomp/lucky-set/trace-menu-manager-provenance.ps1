param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$default = Join-Path (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath 'default'
if (-not (Test-Path -LiteralPath $default -PathType Container)) {
    throw "Missing default generated-source directory: $default"
}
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

$targets = @('sub_82416FC8', 'sub_82417900', 'sub_82417A60')
$targetPattern = '(?i)\b(sub_(?:82416FC8|82417900|82417A60))\b'
$stats = @{}
foreach ($target in $targets) {
    $stats[$target] = @{ Definitions = 0; Calls = 0; Other = 0; PrintedCalls = 0; PrintedOther = 0 }
}
$contextCap = 12
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('menu-manager-provenance-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE MENU MANAGER PROVENANCE')
    $writer.WriteLine('Reads numbered default generated C++ files and writes only this report; no process memory, injection, build, launch, game, assets or saves are touched.')
    $writer.WriteLine('Paths may contain personal information. Matches and source control flow do not prove live execution, object identity, manager reachability or equipment-slot behavior.')
    $writer.WriteLine('The scan does not resolve indirect dispatch, split numeric addresses, other modules or runtime state. Contexts may cross function boundaries.')
    $writer.WriteLine("Source directory: $default; numbered source count: $($files.Count)")
    $writer.WriteLine("Targets: $($targets -join ', '); complete definitions plus direct-call and other-reference contexts capped at $contextCap per target per category. All matching lines are listed.")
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
            if ($line -match $targetPattern) {
                $target = $Matches[1]
                $entry = $stats[$target]
                if ($line -match '^\s*DEFINE_REX_FUNC\((sub_(?:82416FC8|82417900|82417A60))\)\s*\{') {
                    $entry.Definitions++
                    $writer.WriteLine("Definition $target $($file.Name):$($i + 1) function=$current : $($line.Trim())")
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) { throw "Unterminated $target definition in $($file.FullName); report incomplete." }
                    $writer.WriteLine("--- COMPLETE DEFINITION lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $end; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                } else {
                    if ($line -match '^\s*sub_(?:82416FC8|82417900|82417A60)\s*\(ctx,\s*base\);') {
                        $kind = 'Direct call or tail-call'
                        $entry.Calls++
                        $include = $entry.PrintedCalls -lt $contextCap
                        if ($include) { $entry.PrintedCalls++ }
                    } else {
                        $kind = 'Other textual reference'
                        $entry.Other++
                        $include = $entry.PrintedOther -lt $contextCap
                        if ($include) { $entry.PrintedOther++ }
                    }
                    $writer.WriteLine("$kind $target $($file.Name):$($i + 1) function=$current : $($line.Trim())")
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
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $entry = $stats[$target]
        if ($entry.Definitions -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $target; found $($entry.Definitions).")
        }
        if ($entry.Calls -gt $entry.PrintedCalls -or $entry.Other -gt $entry.PrintedOther) {
            $warnings++
            $writer.WriteLine("WARNING: some $target contexts were capped; all matching lines are still listed.")
        }
        $writer.WriteLine("$target : definitions=$($entry.Definitions); direct calls or tail-calls=$($entry.Calls) (contexts=$($entry.PrintedCalls)); other references=$($entry.Other) (contexts=$($entry.PrintedOther))")
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('END OF COMPLETE SCAN. An interrupted or failed report without this marker is incomplete.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Share the complete report and console output. Source paths in the report may contain personal information.'
