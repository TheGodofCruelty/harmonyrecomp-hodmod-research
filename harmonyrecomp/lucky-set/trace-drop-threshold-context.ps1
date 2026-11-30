param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required default source directory is missing: $defaultDir"
}
$reference = Join-Path $defaultDir 'harmonyrecomp_recomp.1.cpp'
$expected = 'C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128'
if ((Get-FileHash -LiteralPath $reference -Algorithm SHA256).Hash -ne $expected) {
    throw 'Index-10/14 source hash differs from the prior report; no report created.'
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$helpers = @('sub_822300F0', 'sub_82239560', 'sub_823C98B0', 'sub_8246EC70')
$definitions = @{}
foreach ($name in $helpers) { $definitions[$name] = 0 }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('drop-threshold-context-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$maxDefinitionLines = 6000
$maxContexts = 60
$hits = 0
$printed = 0
$warnings = 0
try {
    $writer.WriteLine('READ-ONLY TRACE: INDEX-10/14 THRESHOLD CONTEXT')
    $writer.WriteLine('Writes only this new report under Research. No game, save, source, package, SDK or settings files are modified.')
    $writer.WriteLine('Static generated source only: no runtime behavior, receiver type, formula, or source/binary equivalence is proven.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Local paths may reveal personal information.')
    $writer.WriteLine('Extracts four helper definitions and searches PPC comment bl/b instructions for calls to the two threshold consumers.')
    $writer.WriteLine('Indirect calls, alternate branches, unnumbered files and other modules are missed. Contexts can cross branches or function boundaries.')
    $writer.WriteLine("Root: $root; files: $($files.Count); definition cap: $maxDefinitionLines; caller context cap: $maxContexts")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($file.Name -eq 'harmonyrecomp_recomp.1.cpp' -and $after -ne $expected)) {
            $warnings++
            $writer.WriteLine("WARNING: source hash changed during scan or since preflight; after=$after. Context provenance uncertain.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($helpers -contains $current) {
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
                    for ($j = $i; $j -le $last; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*//\s*(bl|b)\s+0x(82242f18|82243248)(?:\s|$)') {
                $opcode = $Matches[1]
                $target = $Matches[2].ToUpperInvariant()
                $hits++
                $writer.WriteLine("CANDIDATE default/$($file.Name):$($i + 1) function=$current opcode=$opcode target=0x$target")
                if ($printed -lt $maxContexts) {
                    $printed++
                    $lo = [Math]::Max($functionStart, $i - 50)
                    $hi = [Math]::Min($lines.Length - 1, $i + 50)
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
    foreach ($name in $helpers) {
        $writer.WriteLine("$name definitions: $($definitions[$name])")
        if ($definitions[$name] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $name in scanned files.")
        }
    }
    $writer.WriteLine("Direct-branch candidates: $hits; contexts printed: $printed")
    if ($hits -gt $printed) {
        $warnings++
        $writer.WriteLine('WARNING: context cap reached; all candidate summaries are listed.')
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Direct-branch candidates: $hits; contexts printed: $printed; warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
