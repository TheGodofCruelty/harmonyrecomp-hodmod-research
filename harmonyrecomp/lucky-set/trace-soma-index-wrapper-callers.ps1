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
        throw "Required module directory is missing: $directory"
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
$output = Join-Path $outDir ('soma-index-wrapper-callers-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$maxContexts = 200
$totalHits = 0
$printed = 0
$changedFiles = 0

try {
    $writer.WriteLine('READ-ONLY TRACE: DIRECT PPC CALLS OR TAIL BRANCHES TO sub_82452ED0')
    $writer.WriteLine('Writes only this new report under Research; no game, save, source, package, SDK, or settings files are modified.')
    $writer.WriteLine('Source paths can reveal personal information. Generated source is static evidence, not observed execution.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default and generated/dllsoma.')
    $writer.WriteLine('Matches PPC comment instructions bl or b to 0x82452ED0 inside DEFINE_REX_FUNC bodies; case-insensitive.')
    $writer.WriteLine('Does not find indirect calls, other branch forms, other modules or unnumbered files. Contexts may cross branches and function boundaries.')
    $writer.WriteLine('A preceding r4 assignment may be clobbered or not reach the call. Manually trace control flow, register values and receiver identity.')
    $writer.WriteLine('An index, matching vtable offset, or source hash alone does not prove dispatch to Soma, game execution or a drop formula.')
    $writer.WriteLine("Generated root: $root; numbered files: $($files.Count); context cap: $maxContexts")

    foreach ($entry in $files) {
        $file = $entry.File
        $beforeHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $afterHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE $($entry.Module)/$($file.Name) SHA-256 $beforeHash ===")
        if ($beforeHash -ne $afterHash) {
            $changedFiles++
            $writer.WriteLine("WARNING: file hash changed while scanning: after=$afterHash; context provenance uncertain.")
        }
        $function = $null
        $start = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $function = $Matches[1]
                $start = $i
            }
            if ($null -ne $function -and $line -match '^\s*//\s*(bl|b)\s+0x82452ed0(?:\s|$)') {
                $opcode = $Matches[1]
                $totalHits++
                $writer.WriteLine("CANDIDATE $($entry.Module)/$($file.Name):$($i + 1) function=$function opcode=$opcode")
                if ($printed -lt $maxContexts) {
                    $printed++
                    $lo = [Math]::Max($start, $i - 100)
                    $hi = [Math]::Min($lines.Length - 1, $i + 80)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1); inspect branches and function boundaries ---")
                    for ($k = $lo; $k -le $hi; $k++) {
                        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                    }
                }
            }
            if ($line -match '^\}\s*$') { $function = $null }
        }
    }
    $writer.WriteLine("`n=== TOTALS ===")
    $writer.WriteLine("Numbered files=$($files.Count); direct-branch candidates=$totalHits; contexts printed=$printed; changed source files=$changedFiles")
    if ($totalHits -gt $printed) { $writer.WriteLine('WARNING: context cap reached; all candidate summaries are listed.') }
    if ($totalHits -eq 0) { $writer.WriteLine('No matches for this limited pattern; this does not prove the wrapper has no callers.') }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Direct-branch candidates: $totalHits; contexts printed: $printed; source files changed during read: $changedFiles"
Write-Host 'Static source trace only; upload the report for manual analysis.'
