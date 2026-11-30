param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required source directory is missing: $defaultDir"
}
$expected = @{
    'harmonyrecomp_recomp.0.cpp'  = '910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5'
    'harmonyrecomp_recomp.1.cpp'  = 'C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128'
    'harmonyrecomp_recomp.13.cpp' = 'E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $expected[$name]) {
        throw "Source hash differs from the prior report: $name; no report created."
    }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$targets = @('sub_82240CB0', 'sub_82377E78', 'sub_82223348', 'sub_8246D8E8')
$counts = @{}
foreach ($target in $targets) { $counts[$target] = 0 }
$maxDefinitionLines = 12000
$maxCallerContexts = 25
$callHits = 0
$printed = 0
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('drop-result-handler-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY TRACE: CANDIDATE RESULT HANDLER AND LOOKUPS')
    $writer.WriteLine('Only this new report is written under Research. Game, saves, mods, source, SDK and settings are not modified.')
    $writer.WriteLine('Static generated source only. Local paths may reveal personal information. No live behavior, binary equivalence, identity, or patch safety is proven.')
    $writer.WriteLine('Scope: numbered default generated C++ files; indirect calls, unnumbered sources and other modules are omitted.')
    $writer.WriteLine('Definitions: ' + ($targets -join ', '))
    $writer.WriteLine('Caller scan: PPC comment direct bl/b to 0x82377e78; context may cross function boundaries and is capped.')
    $writer.WriteLine("Root: $root; files: $($files.Count); definition cap: $maxDefinitionLines; caller context cap: $maxCallerContexts")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: hash changed during scan or after preflight; after=$after. Provenance uncertain.")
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
                    for ($j = $i; $j -le $last; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*//\s+b(?:l)?\s+0x82377e78\s*$') {
                $callHits++
                $writer.WriteLine("CALL default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($printed -lt $maxCallerContexts) {
                    $printed++
                    $lo = [Math]::Max($functionStart, $i - 20)
                    $hi = [Math]::Min($lines.Length - 1, $i + 20)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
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
    $writer.WriteLine("Direct caller hits: $callHits; contexts printed: $printed")
    if ($callHits -gt $printed) {
        $warnings++
        $writer.WriteLine('WARNING: caller context cap reached; all hit summaries are listed.')
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Direct caller hits: $callHits; contexts printed: $printed; warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
