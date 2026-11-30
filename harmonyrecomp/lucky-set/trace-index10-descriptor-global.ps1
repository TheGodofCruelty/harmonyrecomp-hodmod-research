param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required default source directory is missing: $defaultDir"
}
# These identify the files used by the recent initializer and classifier reports.
# They do not prove that the source corresponds to the running native binaries.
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
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('index10-descriptor-global-' + [guid]::NewGuid().ToString('N') + '.txt')
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$hits = 0
$printed = 0
$warnings = 0
$limit = 80
try {
    $writer.WriteLine('READ-ONLY TRACE: CANDIDATE INDEX-10 DESCRIPTOR GLOBAL INITIALIZATION')
    $writer.WriteLine('Only a new report under Research is written. No game, source, SDK, save, mod or settings files are modified.')
    $writer.WriteLine('Scope: numbered default generated C++ files only. Paths may expose personal information.')
    $writer.WriteLine('Candidate global: guest 0x8291D994 (lis -32110 plus signed displacement -9836).')
    $writer.WriteLine('Finds PPC-comment stw/stwu at -9836, addi with -9836, ori with 55700/0xD994, and literal 0x8291D994.')
    $writer.WriteLine('All are heuristic: register provenance and actual global identity are unverified. Computed aliases, different encodings, other modules and unnumbered files can be missed.')
    $writer.WriteLine('Contexts can cross branches or function boundaries and may not identify an asset. No soul/item identity, runtime behavior or patch safety is proven.')
    $writer.WriteLine("Root: $root; numbered default files: $($files.Count); context cap: $limit")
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
            }
            if ($null -ne $current -and (
                $line -match '^\s*//\s*(?:stw|stwu)\s+r\d+,\s*-9836\(r\d+\)' -or
                $line -match '^\s*//\s*addi\s+r\d+,\s*r\d+,\s*-9836\b' -or
                $line -match '^\s*//\s*ori\s+r\d+,\s*r\d+,\s*(?:55700|0xD994)\b' -or
                $line -match '^\s*//.*\b0x8291D994\b'
            )) {
                $hits++
                $writer.WriteLine("CANDIDATE default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($printed -lt $limit) {
                    $printed++
                    $lo = [Math]::Max($functionStart, $i - 45)
                    $hi = [Math]::Min($lines.Length - 1, $i + 90)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    if ($hits -gt $printed) {
        $warnings++
        $writer.WriteLine('WARNING: context cap reached; candidate summaries remain listed.')
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Candidate instructions: $hits; contexts printed: $printed; warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Candidate instructions: $hits; contexts printed: $printed; warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
