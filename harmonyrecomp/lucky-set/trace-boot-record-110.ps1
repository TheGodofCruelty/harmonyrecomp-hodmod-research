param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) { throw "Not a directory: $sourcePath" }
$files = @(Get-ChildItem -LiteralPath $sourcePath -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources in $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-record-110-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$targets = @('sub_82479998', 'sub_8245CD58')
$definitionCounts = @{}; $callCounts = @{}; $printedCounts = @{}
foreach ($target in $targets) { $definitionCounts[$target] = 0; $callCounts[$target] = 0; $printedCounts[$target] = 0 }
$definitionCap = 15000; $callerCap = 12; $radius = 30
try {
    $writer.WriteLine('READ-ONLY ALTERNATE BUFFER RECORD-110 TRACE')
    $writer.WriteLine('Writes only this report. No game files, saves, packages or settings are modified.')
    $writer.WriteLine('Paths may reveal your Windows username. Static generated code is not runtime evidence.')
    $writer.WriteLine('Extracts the direct caller of sub_8245F690 and the object lookup helper used at its record-110 call site.')
    $writer.WriteLine('Also prints bounded direct-caller contexts for both functions; indirect calls are not detected.')
    $writer.WriteLine('Record type 110, pointer identity, virtual targets and speed semantics are not established.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($current -in $targets) {
                    $target = $current
                    $definitionCounts[$target]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $writer.WriteLine("WARNING: $target definition not closed in $($file.Name).")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $definitionCap - 1)
                    $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($k = $i; $k -le $last; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: Definition capped at $definitionCap lines.") }
                }
            }
            foreach ($target in $targets) {
                $pattern = '\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)'
                if ($line -match $pattern) {
                    $callCounts[$target]++
                    if ($printedCounts[$target] -lt $callerCap) {
                        $printedCounts[$target]++
                        $lo = [Math]::Max(0, $i - $radius); $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                        $writer.WriteLine("`n=== DIRECT CALL $target in $current $($file.Name):$($i + 1) ===")
                        for ($k = $lo; $k -le $hi; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine(('{0}: definitions={1}; direct calls={2}; contexts printed={3}; cap={4}' -f $target, $definitionCounts[$target], $callCounts[$target], $printedCounts[$target], $callerCap))
        if ($definitionCounts[$target] -ne 1) { $writer.WriteLine('WARNING: Expected exactly one definition; verify source scope and build.') }
        if ($callCounts[$target] -gt $callerCap) { $writer.WriteLine('WARNING: Direct-call contexts capped.') }
    }
    $writer.WriteLine('Caller contexts can cross function boundaries. Indirect calls and nonstandard definitions are missed.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Please upload the report. No game files or saves were modified.'
