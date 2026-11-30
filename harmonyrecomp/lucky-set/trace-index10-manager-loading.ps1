param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Missing default generated source directory: $defaultDir"
}
$expected = @{
    'harmonyrecomp_recomp.16.cpp' = '54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8'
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
$targets = @('sub_823C85A0', 'sub_8246CFB8', 'sub_8246D160', 'sub_8246D8E8', 'sub_8259C750')
$counts = @{}
foreach ($target in $targets) { $counts[$target] = 0 }
$maxDefinitionLines = 8000
$maxCallerContexts = 16
$callerHits = 0
$callerContexts = 0
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('index10-manager-loading-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY TRACE: CANDIDATE INDEX-10 MANAGER LOADING')
    $writer.WriteLine('Only this new report is written under Research. No game, save, mod, source, SDK, or settings files are modified.')
    $writer.WriteLine('Static source only: numbered default generated C++ files. Local paths may expose personal information.')
    $writer.WriteLine('Definitions, subject to line cap: ' + ($targets -join ', '))
    $writer.WriteLine('Caller search is limited to PPC comment bl/b 0x823C85A0; indirect calls, other encodings, modules and unnumbered files may be missed.')
    $writer.WriteLine('Contexts may cross branches or function boundaries. Guest addresses are not file offsets. No file name, item/soul identity, runtime behavior or patch safety is proven.')
    $writer.WriteLine("Root: $root; files: $($files.Count); definition cap: $maxDefinitionLines; caller context cap: $maxCallerContexts")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or since preflight; after=$after. Provenance uncertain.")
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
            if ($null -ne $current -and $line -match '^\s*//\s+b(?:l)?\s+0x823c85a0\s*$') {
                $callerHits++
                $writer.WriteLine("CALL default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($callerContexts -lt $maxCallerContexts) {
                    $callerContexts++
                    $lo = [Math]::Max($functionStart, $i - 35)
                    $hi = [Math]::Min($lines.Length - 1, $i + 25)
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
            $writer.WriteLine("WARNING: expected one definition of $target in scanned files.")
        }
    }
    $writer.WriteLine("0x823C85A0 direct calls: $callerHits; contexts printed: $callerContexts")
    if ($callerHits -gt $callerContexts) {
        $warnings++
        $writer.WriteLine('WARNING: caller context cap reached; all hit summaries are listed.')
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
