param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)
$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory not found: $SourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourcePath" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-effect-selector-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$definitions = 0
$callSites = 0
$printedSites = 0
$siteLimit = 100
$oversized = 0
try {
    $writer.WriteLine('READ-ONLY ARMOR EFFECT SELECTOR AND CALLER TRACE')
    $writer.WriteLine('Only this report is written. Game files, saves, archives, packages and settings are not modified.')
    $writer.WriteLine('Source paths can reveal your Windows username. This is static analysis, not runtime evidence.')
    $writer.WriteLine('Extracts selector helper sub_8246E5F0 and +/-30 lines around direct calls to sub_8245E2B0.')
    $writer.WriteLine('The 78-byte lookup, effect selector, accumulator field and movement semantics still require verification.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') { continue }
            $name = $Matches[1]
            $start = $i
            $end = $i + 1
            while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end - $start) -lt 20000) { $end++ }
            if ($end -ge $lines.Length -or ($end - $start) -ge 20000) {
                $oversized++
                continue
            }
            if ($name -ieq 'sub_8246E5F0') {
                $definitions++
                $writer.WriteLine("`n=== SELECTOR DEFINITION $name $($file.Name):$($start + 1)-$($end + 1) ===")
                for ($j = $start; $j -le $end; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
            }
            for ($j = $start; $j -le $end; $j++) {
                if ($lines[$j] -notmatch '\bsub_8245E2B0\s*\(\s*ctx\s*,\s*base\s*\)') { continue }
                $callSites++
                if ($printedSites -ge $siteLimit) { continue }
                $printedSites++
                $lo = [Math]::Max($start, $j - 30)
                $hi = [Math]::Min($end, $j + 30)
                $writer.WriteLine("`n=== ACCUMULATOR CALL $name $($file.Name):$($j + 1) (context $($lo + 1)-$($hi + 1)) ===")
                for ($k = $lo; $k -le $hi; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
            }
            $i = $end
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Selector definitions found: $definitions")
    $writer.WriteLine("Direct accumulator call sites: $callSites; printed: $printedSites; cap: $siteLimit")
    $writer.WriteLine("Incomplete or oversized function scans: $oversized")
    if ($definitions -eq 0) { $writer.WriteLine('WARNING: selector definition not found; check the source build and directory.') }
    if ($callSites -eq 0) { $writer.WriteLine('WARNING: no direct callers found; indirect calls or other forms are not covered.') }
    if ($callSites -gt $siteLimit) { $writer.WriteLine('WARNING: caller output capped; not all caller contexts are included.') }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Selector definitions: $definitions; caller sites: $callSites; printed: $printedSites; incomplete/oversized: $oversized"
Write-Host 'Upload the report. Only the Research report was written.'
