# Read-only selector helper caller audit. Run from the game root.
# Writes a report only under Research. Does not build, launch, change game files,
# or inspect live memory, mods, DLL sources, indirect calls, or other table readers.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
[void][IO.Directory]::CreateDirectory($research)
$report = Join-Path $research ('soul-selector-helper-callers-' + [guid]::NewGuid().ToString('N') + '.txt')
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$expected21 = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
$log = [Collections.Generic.List[string]]::new()
$log.Add('READ-ONLY SELECTOR HELPER CALLER AUDIT')
$log.Add('UTC: ' + [DateTime]::UtcNow.ToString('o'))
$log.Add('Game root: ' + $root)
$log.Add('Source directory: ' + $sourceDir)
$log.Add('Scope: numbered harmonyrecomp_recomp.N.cpp files in generated/default only.')
$log.Add('Textual direct sub_8246E5F0(ctx, base) calls, not semantic or indirect-call analysis.')
$log.Add('Function names are inferred from the nearest preceding DEFINE_REX_FUNC; context can cross function boundaries.')
$log.Add('No game launch, build, source modification, mod or DLC inspection, or live-process read.')
$log.Add('Paths may contain personal information. Static source is not proof of native or runtime behavior.')
$log.Add('')
$total = 0
$printed = 0
$skipped = 0
$cap = 250
$context = 12
try {
    if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) { throw 'Generated default source directory not found.' }
    $files = @(Get-ChildItem -LiteralPath $sourceDir -File -ErrorAction Stop |
        Where-Object { $_.Name -cmatch '^harmonyrecomp_recomp\.[0-9]+\.cpp$' } |
        Sort-Object Name)
    $log.Add('Numbered source files discovered: ' + $files.Count)
    if ($files.Count -eq 0 -or $files.Count -gt 128) { throw 'Unexpected source-file count; scan not attempted.' }
    foreach ($file in $files) {
        $log.Add('')
        $log.Add('=== ' + $file.Name + ' ===')
        try {
            if ($file.Length -gt 33554432) { throw 'File exceeds the 32 MiB read limit.' }
            $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
            $lines = [IO.File]::ReadAllLines($file.FullName)
            $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
            $log.Add('SHA-256 before: ' + $before)
            $log.Add('SHA-256 after:  ' + $after)
            if ($before -ne $after) { throw 'File changed during scan; this file is skipped.' }
            if ($file.Name -ceq 'harmonyrecomp_recomp.21.cpp') {
                $log.Add('Dispatcher source matches captured compile-control hash: ' + ($before -eq $expected21))
            }
            $function = '(no preceding DEFINE_REX_FUNC found)'
            $fileCount = 0
            for ($i = 0; $i -lt $lines.Length; $i++) {
                if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\s*\(\s*([A-Za-z_][A-Za-z0-9_]*)\s*\)') { $function = $Matches[1] }
                if ($lines[$i] -notmatch '\bsub_8246E5F0\s*\(\s*ctx\s*,\s*base\s*\)\s*;') { continue }
                $fileCount++
                $total++
                if ($printed -ge $cap) { continue }
                $printed++
                $start = [Math]::Max(0, $i - $context)
                $end = [Math]::Min($lines.Length - 1, $i + $context)
                $log.Add(('--- Call {0}; inferred function {1}; line {2}; context {3}-{4} ---' -f $printed, $function, ($i + 1), ($start + 1), ($end + 1)))
                for ($j = $start; $j -le $end; $j++) { $log.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) }
            }
            $log.Add('Direct textual calls in this file: ' + $fileCount)
        } catch {
            $skipped++
            $log.Add('SKIPPED/ERROR: ' + $_.Exception.Message)
        }
    }
    $log.Add('')
    $log.Add('=== SUMMARY ===')
    $log.Add('Files skipped or with errors: ' + $skipped)
    $log.Add('Textual direct calls in successfully scanned files: ' + $total)
    $log.Add('Call contexts printed: ' + $printed + '; global context cap: ' + $cap)
    if ($total -gt $printed) { $log.Add('TRUNCATED: some call contexts were not printed; counts still include scanned matches.') }
    $log.Add('These counts do not include indirect calls, other helper names, direct +14 reads, other generated modules, DLLs, or live execution.')
} catch { $log.Add('AUDIT ERROR: ' + $_.Exception.Message) }
finally {
    [IO.File]::WriteAllLines($report, [string[]]$log, [Text.UTF8Encoding]::new($false))
    Write-Host ('Report: ' + $report)
    Write-Host ('Report SHA-256: ' + (Get-FileHash -LiteralPath $report -Algorithm SHA256).Hash)
    Write-Host 'Audit finished. Review the report for skipped files, context limits, and scope.'
}
