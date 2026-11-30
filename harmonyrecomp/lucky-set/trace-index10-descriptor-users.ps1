param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required default source directory is missing: $defaultDir"
}
$expected = @{
    'harmonyrecomp_recomp.16.cpp' = '54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Source hash differs from prior trace: $name ($hash); no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }
$targets = @('sub_8246BB68', 'sub_8246CF38', 'sub_8246CDB8', 'sub_8246ECD8')
$definitions = @{}
foreach ($target in $targets) { $definitions[$target] = 0 }
$maxDefinitionLines = 8000
$maxContexts = 120
$hits = 0
$printed = 0
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('index10-descriptor-users-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY TRACE: CANDIDATE INDEX-10 DESCRIPTOR USERS AND HELPERS')
    $writer.WriteLine('Only this new report is written under Research. Game, saves, mods, SDK, and source files are not modified.')
    $writer.WriteLine('Scope: numbered default generated C++ only. Paths may expose personal information.')
    $writer.WriteLine('Full definitions, subject to line cap: ' + ($targets -join ', '))
    $writer.WriteLine('Heuristic contexts: PPC-comment lwz/lwzu -9836(base), and addi -26208 or ori 39328/0x99A0 (candidate vtable-address formation).')
    $writer.WriteLine('Displacement matches do NOT prove the base register or pointer identity. Computed aliases, other encodings, indirect calls and other modules can be missed.')
    $writer.WriteLine('Contexts can cross branches or function boundaries. No asset identity, runtime dispatch, gameplay effect or safe patch is proven.')
    $writer.WriteLine("Root: $root; files: $($files.Count); context cap: $maxContexts; definition cap: $maxDefinitionLines")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source hash changed during scan or since preflight; after=$after.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($definitions.ContainsKey($current)) {
                    $definitions[$current]++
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
            if ($null -ne $current -and (
                $line -match '^\s*//\s*lwzu?\s+r\d+,\s*-9836\(r\d+\)' -or
                $line -match '^\s*//\s*addi\s+r\d+,\s*r\d+,\s*-26208\b' -or
                $line -match '^\s*//\s*ori\s+r\d+,\s*r\d+,\s*(?:39328|0x99A0)\b'
            )) {
                $hits++
                $writer.WriteLine("CANDIDATE default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($printed -lt $maxContexts) {
                    $printed++
                    $lo = [Math]::Max($functionStart, $i - 28)
                    $hi = [Math]::Min($lines.Length - 1, $i + 50)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitions[$target])")
        if ($definitions[$target] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $target in scanned files.")
        }
    }
    if ($hits -gt $printed) {
        $warnings++
        $writer.WriteLine('WARNING: context cap reached; all candidate summaries are listed.')
    }
    $writer.WriteLine("Candidate instructions: $hits; contexts printed: $printed; warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Candidate instructions: $hits; contexts printed: $printed; warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
