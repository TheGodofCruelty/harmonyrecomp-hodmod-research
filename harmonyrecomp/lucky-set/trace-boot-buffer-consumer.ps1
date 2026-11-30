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
$output = Join-Path $outDir ('boot-buffer-consumer-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))

# Limit report growth while clearly reporting skipped lines and caller sites.
$targets = @('sub_8245ABE8', 'sub_8245AD10', 'sub_8245D9A0')
$definitionCounts = @{}
$callCounts = @{}
$callPrinted = @{}
foreach ($target in $targets) {
    $definitionCounts[$target] = 0
    $callCounts[$target] = 0
    $callPrinted[$target] = 0
}
$maxDefinitionLines = 16000
$maxCallsPerTarget = 60
$contextRadius = 45
$incomplete = 0

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT BUFFER CONSUMER TRACE')
    $writer.WriteLine('Only this new timestamped report is written. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Paths can reveal the Windows username. Generated code is static evidence, not runtime measurements.')
    $writer.WriteLine('In sub_8245ABE8, dispatcher argument r9 is stack+80 and the same buffer is passed as r4 to sub_8245AD10.')
    $writer.WriteLine('If the selector-1 path executes, its candidate buffer field is +124 (caller stack+204). Object and movement semantics remain unverified.')
    $writer.WriteLine('Full bounded definitions plus direct caller contexts are included; contexts can cross function boundaries.')
    $writer.WriteLine('Direct calls can miss indirect calls; no pointer liveness, dataflow or runtime behavior is automatically proved.')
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
                foreach ($target in $targets) {
                    if ($current -ieq $target) {
                        $definitionCounts[$target]++
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                        if ($end -ge $lines.Length) {
                            $writer.WriteLine("WARNING: definition $target in $($file.Name) does not close within this file.")
                            $end = $lines.Length - 1
                        }
                        $lastPrinted = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                        $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                        for ($k = $i; $k -le $lastPrinted; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
                        if ($lastPrinted -lt $end) {
                            $writer.WriteLine("WARNING: Definition truncated after $maxDefinitionLines lines; remaining lines not printed.")
                        }
                    }
                }
            }
            foreach ($target in $targets) {
                $pattern = '\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)'
                if ($line -match $pattern) {
                    $callCounts[$target]++
                    if ($callPrinted[$target] -lt $maxCallsPerTarget) {
                        $callPrinted[$target]++
                        $lo = [Math]::Max(0, $i - $contextRadius)
                        $hi = [Math]::Min($lines.Length - 1, $i + $contextRadius)
                        $writer.WriteLine("`n=== DIRECT CALL to $target in $current $($file.Name):$($i + 1) (lines $($lo + 1)-$($hi + 1)) ===")
                        for ($k = $lo; $k -le $hi; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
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
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitionCounts[$target]); direct calls: $($callCounts[$target]); caller contexts printed: $($callPrinted[$target])")
        if ($definitionCounts[$target] -ne 1) { $writer.WriteLine("WARNING: Expected one definition for $target; verify source layout/build.") }
        if ($callCounts[$target] -gt $maxCallsPerTarget) { $writer.WriteLine("WARNING: Caller contexts capped for $target.") }
    }
    $writer.WriteLine("Possibly incomplete/unclosed detected functions: $incomplete")
    $writer.WriteLine('Follow buffer provenance and arithmetic manually; matches and negative results do not establish movement semantics.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'
