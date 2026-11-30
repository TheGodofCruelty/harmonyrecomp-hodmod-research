param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required source directory is missing: $defaultDir"
}
$source13 = Join-Path $defaultDir 'harmonyrecomp_recomp.13.cpp'
$expected13 = 'E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC'
if (-not (Test-Path -LiteralPath $source13 -PathType Leaf)) { throw "Missing source: $source13" }
if ((Get-FileHash -LiteralPath $source13 -Algorithm SHA256).Hash -ne $expected13) {
    throw 'Handler source hash differs from the prior report; no report created.'
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$targets = @('sub_82373940', 'sub_825BEAE8', 'sub_823781F8')
$counts = @{}
foreach ($target in $targets) { $counts[$target] = 0 }
$hits = @{'82373940' = 0; '825beae8' = 0; '823781f8' = 0}
$printed = @{'82373940' = 0; '825beae8' = 0; '823781f8' = 0}
$maxDefinitionLines = 12000
$maxContextsPerTarget = 12
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('drop-object-initializer-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY TRACE: CANDIDATE RESULT OBJECT INITIALIZER AND HANDLE HELPERS')
    $writer.WriteLine('Writes only this new report under Research; no game, save, mod, source, SDK or settings files are modified.')
    $writer.WriteLine('Static generated source only. Local paths may reveal personal information. No runtime behavior, binary equivalence, item/soul identity or patch safety is proven.')
    $writer.WriteLine('Scope: numbered default generated C++ files only. Indirect calls, other modules and unnumbered files are omitted.')
    $writer.WriteLine('Definitions: ' + ($targets -join ', '))
    $writer.WriteLine('Direct caller scan uses PPC comment bl/b; contexts are capped and can cross branches or function boundaries.')
    $writer.WriteLine("Root: $root; files: $($files.Count); definition cap: $maxDefinitionLines; contexts per target: $maxContextsPerTarget")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($file.Name -eq 'harmonyrecomp_recomp.13.cpp' -and $after -ne $expected13)) {
            $warnings++
            $writer.WriteLine("WARNING: source hash changed during scan or after preflight; after=$after. Provenance uncertain.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($counts.ContainsKey($current)) {
                    $counts[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("--- DEFINITION $current lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*//\s+b(?:l)?\s+0x(82373940|825beae8|823781f8)\s*$') {
                $address = $Matches[1].ToLowerInvariant()
                $hits[$address]++
                $writer.WriteLine("CALL default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($printed[$address] -lt $maxContextsPerTarget) {
                    $printed[$address]++
                    $lo = [Math]::Max($functionStart, $i - 24)
                    $hi = [Math]::Min($lines.Length - 1, $i + 24)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($counts[$target])")
        if ($counts[$target] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $target in the scanned files.")
        }
    }
    foreach ($address in @('82373940', '825beae8', '823781f8')) {
        $writer.WriteLine("0x${address}: direct caller hits $($hits[$address]); contexts printed $($printed[$address])")
        if ($hits[$address] -gt $printed[$address]) {
            $warnings++
            $writer.WriteLine("WARNING: caller context cap reached for 0x$address; all hit summaries are listed.")
        }
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
