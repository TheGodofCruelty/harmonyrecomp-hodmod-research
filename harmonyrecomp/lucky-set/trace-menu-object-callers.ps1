param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$default = Join-Path (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath 'default'
if (-not (Test-Path -LiteralPath $default -PathType Container)) { throw "Missing default generated-source directory: $default" }
$source17 = Join-Path $default 'harmonyrecomp_recomp.17.cpp'
$expected17 = '8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD'
if (-not (Test-Path -LiteralPath $source17 -PathType Leaf)) { throw "Missing required source: $source17" }
if ((Get-FileHash -LiteralPath $source17 -Algorithm SHA256).Hash -ne $expected17) {
    throw 'Source 17 fingerprint differs from the previously inspected file; no report created.'
}
$files = @(Get-ChildItem -LiteralPath $default -File | Where-Object {
    $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$'
} | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources found in $default" }

$targets = @('sub_823E7FC8', 'sub_823E8100', 'sub_823E8500', 'sub_823EBCC8')
$pattern = '(?i)\b(sub_823E7FC8|sub_823E8100|sub_823E8500|sub_823EBCC8)\b'
$direct = '(?i)^\s*(sub_823E7FC8|sub_823E8100|sub_823E8500|sub_823EBCC8)\s*\(ctx,\s*base\);'
$counts = @{}
$printed = @{}
foreach ($t in $targets) {
    $counts[$t] = @{ Call = 0; Other = 0; Definition = 0 }
    $printed[$t] = @{ Call = 0; Other = 0 }
}
$contextCap = 20
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('menu-object-callers-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE EQUIPMENT-MENU OBJECT CALLERS')
    $writer.WriteLine('Reads numbered default generated C++ files only and writes this report only; no process memory, injection, build, launch, game, assets or saves are touched.')
    $writer.WriteLine('Paths may contain personal information. Direct calls, textual references, matching offsets and source code do not prove live execution or object identity.')
    $writer.WriteLine('Does not resolve indirect dispatch, split numeric addresses, other modules or runtime equipment state. Printed contexts can cross function boundaries.')
    $writer.WriteLine("Source directory: $default")
    $writer.WriteLine("Numbered source count: $($files.Count); targets: $($targets -join ', ')")
    $writer.WriteLine("Full contexts capped at $contextCap per target and reference category; all matching lines are listed.")
    if ($files.Count -ne 66) {
        $warnings++
        $writer.WriteLine('WARNING: source count differs from the earlier 66-file scan; coverage may differ.')
    }
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        if ($file.Name -ieq 'harmonyrecomp_recomp.17.cpp' -and $before -ne $expected17) {
            throw 'Source 17 changed since the precheck; this report is incomplete.'
        }
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        if ($before -ne $after) { throw "Source changed during reading: $($file.FullName); this report is incomplete." }
        $writer.WriteLine("`n=== SOURCE $($file.Name); SHA-256 before/after: $before ===")
        $current = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') { $current = $Matches[1] }
            if ($line -match $pattern) {
                $target = $Matches[1].ToUpperInvariant().Replace('SUB_', 'sub_')
                if ($line -match '^\s*DEFINE_REX_FUNC\(') {
                    $kind = 'Definition'
                } elseif ($line -match $direct) {
                    $kind = 'Call'
                } else {
                    $kind = 'Other'
                }
                $counts[$target][$kind]++
                $writer.WriteLine("$kind $target $($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($kind -ne 'Definition' -and $printed[$target][$kind] -lt $contextCap) {
                    $printed[$target][$kind]++
                    $lo = [Math]::Max(0, $i - 50)
                    $hi = [Math]::Min($lines.Length - 1, $i + 25)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($t in $targets) {
        $writer.WriteLine("$t : definitions=$($counts[$t].Definition), direct calls=$($counts[$t].Call), other text references=$($counts[$t].Other); contexts printed: calls=$($printed[$t].Call), other=$($printed[$t].Other)")
        foreach ($kind in @('Call', 'Other')) {
            if ($counts[$t][$kind] -gt $printed[$t][$kind]) {
                $warnings++
                $writer.WriteLine("WARNING: $t $kind contexts capped; match lines are still listed.")
            }
        }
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
