param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) {
    throw "Generated source root is not a directory: $root"
}

$modules = @('default', 'dllsoma')
$files = [Collections.Generic.List[object]]::new()
foreach ($module in $modules) {
    $directory = Join-Path $root $module
    if (-not (Test-Path -LiteralPath $directory -PathType Container)) {
        throw "Required module source directory is missing: $directory"
    }
    $found = @(Get-ChildItem -LiteralPath $directory -File -Filter 'harmonyrecomp_recomp.*.cpp' |
        Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
        Sort-Object Name)
    if ($found.Count -eq 0) { throw "No numbered generated sources in: $directory" }
    foreach ($file in $found) {
        $files.Add([pscustomobject]@{ Module = $module; File = $file })
    }
}

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soma-vtable-340-callers-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$maxContexts = 200
$loads = 0
$candidates = 0
$printed = 0
$perModule = @{}

try {
    $writer.WriteLine('READ-ONLY HEURISTIC SEARCH: CANDIDATE VTABLE +340 CALLS')
    $writer.WriteLine('Writes only this new report under Research. No game, save, mod, SDK, or source files are modified.')
    $writer.WriteLine('Local paths may reveal personal information. Generated C++ is static evidence, not observed execution.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly in default and dllsoma only.')
    $writer.WriteLine('Pattern: PPC comment lwz rD,340(rB), followed within 16 PPC-comment instructions by mtctr rD then bctrl or bctr, before function end.')
    $writer.WriteLine('Matching register names are not dataflow proof: clobbers, branches, other objects and unrelated +340 fields can produce false positives.')
    $writer.WriteLine('Other instruction shapes, larger separations, register transfers, unscanned modules or generated files can be missed.')
    $writer.WriteLine('No receiver type, table identity, index, execution, drop formula or binary/source equivalence is proven. Inspect context manually.')
    $writer.WriteLine("Generated root: $root; numbered files: $($files.Count); context cap: $maxContexts")

    foreach ($entry in $files) {
        $file = $entry.File
        $module = $entry.Module
        if (-not $perModule.ContainsKey($module)) { $perModule[$module] = @{ Files = 0; Loads = 0; Candidates = 0 } }
        $perModule[$module].Files++
        $hash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE $module/$($file.Name) SHA-256 $hash ===")
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $function = $null
        $start = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $function = $Matches[1]
                $start = $i
            }
            if ($null -ne $function -and $line -match '^\s*//\s*lwz\s+(r\d+),\s*340\((r\d+)\)\s*$') {
                $dest = $Matches[1]
                $base = $Matches[2]
                $loads++
                $perModule[$module].Loads++
                $mtctr = $false
                $isCandidate = $false
                $ppcCount = 0
                for ($j = $i + 1; $j -lt $lines.Length; $j++) {
                    if ($lines[$j] -match '^\}\s*$' -or $lines[$j] -match '^\s*DEFINE_REX_FUNC\(') { break }
                    if ($lines[$j] -match '^\s*//\s*(.*)$') {
                        $instruction = $Matches[1].Trim()
                        $ppcCount++
                        if ($ppcCount -gt 16) { break }
                        if ($instruction -match ('^mtctr\s+' + [regex]::Escape($dest) + '\s*$')) { $mtctr = $true; continue }
                        if ($mtctr -and $instruction -match '^bctrl?\s*$') { $isCandidate = $true; break }
                    }
                }
                if ($isCandidate) {
                    $candidates++
                    $perModule[$module].Candidates++
                    $writer.WriteLine("CANDIDATE $module/$($file.Name):$($i + 1) function=$function dest=$dest base=$base")
                    if ($printed -lt $maxContexts) {
                        $printed++
                        $lo = [Math]::Max($start, $i - 80)
                        $hi = [Math]::Min($lines.Length - 1, $i + 65)
                        $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1); may cross branches/function end ---")
                        for ($k = $lo; $k -le $hi; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $function = $null }
        }
    }
    $writer.WriteLine("`n=== TOTALS ===")
    foreach ($module in $modules) {
        $stats = $perModule[$module]
        $writer.WriteLine("${module}: files=$($stats.Files) +340-loads=$($stats.Loads) candidate-dispatches=$($stats.Candidates)")
    }
    $writer.WriteLine("Total +340 loads=$loads; candidate dispatches=$candidates; contexts printed=$printed; context cap=$maxContexts")
    if ($candidates -gt $printed) { $writer.WriteLine('WARNING: Some candidate contexts were omitted due to the cap; all candidate summaries are listed.') }
    if ($candidates -eq 0) { $writer.WriteLine('No matches for this narrow pattern; this does not prove absence of callers.') }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Candidate dispatches: $candidates; contexts printed: $printed of $candidates"
Write-Host 'Static heuristic only; upload the report for manual analysis.'
