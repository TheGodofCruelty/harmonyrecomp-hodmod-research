param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-effect-subbuffer-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$target = 'sub_8245B008'
$definitionCount = 0
$callCount = 0
$printed = 0
$incomplete = 0
$maxDefinitionLines = 16000
$maxCallContexts = 40
$radius = 35

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT SUB-BUFFER CONSUMER TRACE')
    $writer.WriteLine('Only this new timestamped report is written. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Source paths can reveal your Windows username. This is static analysis, not runtime evidence.')
    $writer.WriteLine('In sub_8245AD10, r31 is the input buffer and r4=r31+96 when calling sub_8245B008.')
    $writer.WriteLine('If prior buffer provenance and selector-1 path hold, the candidate field is input r4+28 to sub_8245B008.')
    $writer.WriteLine('Extracts a bounded full definition and bounded direct caller contexts; contexts can cross function boundaries.')
    $writer.WriteLine('Direct calls may miss indirect calls. No automatic alias, branch reachability, movement or runtime verification is performed.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        $inFunction = $false
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($inFunction) { $incomplete++ }
                $current = $Matches[1]
                $inFunction = $true
                if ($current -ieq $target) {
                    $definitionCount++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $writer.WriteLine("WARNING: Definition in $($file.Name) did not close in this file.")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($k = $i; $k -le $last; $k++) {
                        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                    }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: Definition truncated after $maxDefinitionLines lines.") }
                }
            }
            if ($line -match '\bsub_8245B008\s*\(\s*ctx\s*,\s*base\s*\)') {
                $callCount++
                if ($printed -lt $maxCallContexts) {
                    $printed++
                    $lo = [Math]::Max(0, $i - $radius)
                    $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                    $writer.WriteLine("`n=== DIRECT CALL in $current $($file.Name):$($i + 1) (lines $($lo + 1)-$($hi + 1)) ===")
                    for ($k = $lo; $k -le $hi; $k++) {
                        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                    }
                }
            }
            if ($inFunction -and $line -match '^\}\s*$') {
                $current = '<outside detected function>'
                $inFunction = $false
            }
        }
        if ($inFunction) { $incomplete++ }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Definitions: $definitionCount; direct calls: $callCount; contexts printed: $printed; cap: $maxCallContexts")
    if ($definitionCount -ne 1) { $writer.WriteLine('WARNING: Expected one definition; verify source layout/build.') }
    if ($callCount -gt $maxCallContexts) { $writer.WriteLine('WARNING: Caller contexts were capped.') }
    $writer.WriteLine("Possibly incomplete/unclosed detected functions: $incomplete")
    $writer.WriteLine('Trace all registers and branches manually; this report does not establish speed or a multiplier.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'
