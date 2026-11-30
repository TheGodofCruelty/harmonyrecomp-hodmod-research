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
$output = Join-Path $outDir ('boot-alternate-buffer-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$definitions = 0; $calls = 0; $printed = 0; $cap = 30; $radius = 35; $maxLines = 12000
try {
    $writer.WriteLine('READ-ONLY ALTERNATE BOOT EFFECT BUFFER TRACE')
    $writer.WriteLine('Writes only this new report. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Paths may reveal your Windows username. Static code is not runtime evidence.')
    $writer.WriteLine('Extracts sub_8245F690, another caller of sub_8245B008, plus bounded direct caller contexts.')
    $writer.WriteLine('Investigate buffer construction and +28 provenance; similarity of offsets does not prove the same values or behavior.')
    $writer.WriteLine('Caller contexts can cross function boundaries; indirect calls and nonstandard definitions are missed.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($current -ieq 'sub_8245F690') {
                    $definitions++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) { $writer.WriteLine('WARNING: Definition not closed in file.'); $end = $lines.Length - 1 }
                    $last = [Math]::Min($end, $i + $maxLines - 1)
                    $writer.WriteLine("`n=== DEFINITION $current $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($k = $i; $k -le $last; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: Definition capped at $maxLines lines.") }
                }
            }
            if ($line -match '\bsub_8245F690\s*\(\s*ctx\s*,\s*base\s*\)') {
                $calls++
                if ($printed -lt $cap) {
                    $printed++
                    $lo = [Math]::Max(0, $i - $radius); $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                    $writer.WriteLine("`n=== DIRECT CALL in $current $($file.Name):$($i + 1) ===")
                    for ($k = $lo; $k -le $hi; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Definitions: $definitions; direct calls: $calls; contexts printed: $printed; cap: $cap")
    if ($definitions -ne 1) { $writer.WriteLine('WARNING: Expected exactly one definition; verify build and scope.') }
    if ($calls -gt $cap) { $writer.WriteLine('WARNING: Direct-call contexts capped.') }
    $writer.WriteLine('Trace branches and registers manually; buffer identity, virtual target and speed formula remain unproven.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
