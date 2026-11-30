param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory not found: $SourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('composite-equipment-effects-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$definitionCount = 0
$callCount = 0
$printedCalls = 0
$callLimit = 100
$incomplete = 0
try {
    $writer.WriteLine('READ-ONLY COMPOSITE EQUIPMENT EFFECT TRACE')
    $writer.WriteLine('Only this report is written. No game files, saves, packages or settings are changed.')
    $writer.WriteLine('Paths may reveal your Windows username. Static code does not establish runtime behavior.')
    $writer.WriteLine('Target: sub_8245ECE8 definition and bounded direct-call contexts in numbered default sources.')
    $writer.WriteLine('Selector 24/25 and arguments 6/18 are leads, not proof of two effects or rare-drop behavior.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(sub_8245ECE8\)\s*\{') {
                $definitionCount++
                $end = $i + 1
                while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end - $i) -lt 20000) { $end++ }
                if ($end -ge $lines.Length -or ($end - $i) -ge 20000) {
                    $incomplete++
                    $writer.WriteLine("`nWARNING: incomplete or oversized helper definition in $($file.Name):$($i + 1)")
                } else {
                    $writer.WriteLine("`n=== HELPER sub_8245ECE8 $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($j = $i; $j -le $end; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '\bsub_8245ECE8\s*\(\s*ctx\s*,\s*base\s*\)') {
                $callCount++
                if ($printedCalls -ge $callLimit) { continue }
                $printedCalls++
                $lo = [Math]::Max(0, $i - 65)
                $hi = [Math]::Min($lines.Length - 1, $i + 20)
                $writer.WriteLine("`n=== DIRECT CALL $($file.Name):$($i + 1) context $($lo + 1)-$($hi + 1) ===")
                for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
            }
        }
    }
    $writer.WriteLine("`n=== SUMMARY AND LIMITATIONS ===")
    $writer.WriteLine("Helper definitions: $definitionCount; incomplete/oversized: $incomplete")
    $writer.WriteLine("Direct calls: $callCount; printed: $printedCalls; cap: $callLimit")
    $writer.WriteLine('Only numbered default sources and this exact direct-call spelling were scanned. Indirect calls, other modules, data-driven dispatch and runtime state are not covered.')
    if ($definitionCount -ne 1) { $writer.WriteLine('WARNING: expected exactly one helper definition; check source build and directory.') }
    if ($callCount -eq 0) { $writer.WriteLine('WARNING: no direct calls found; check source build and directory.') }
    if ($callCount -gt $callLimit) { $writer.WriteLine('WARNING: direct-call output capped.') }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Helper definitions: $definitionCount; direct calls: $callCount; printed: $printedCalls; incomplete: $incomplete"
Write-Host 'Upload the report. Only the Research report was written.'
