# Read-only static trace of the candidate selector-10 counter and its direct callers.
# Run from the game root. Writes only a report under Research; no game launch,
# process access, source edits, compilation, linking, or package construction.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
[void][IO.Directory]::CreateDirectory($research)
$reportName = 'selector10-counter-trace-report-' + [DateTime]::UtcNow.ToString('yyyyMMdd-HHmmss-fff') + '-' + [guid]::NewGuid().ToString('N') + '.txt'
$report = Join-Path $research $reportName
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$expected15 = '1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD'
$target = 'sub_823AAD18'
$definitionPattern = '^\s*DEFINE_REX_FUNC\s*\(\s*sub_823AAD18\s*\)'
$anyDefinitionPattern = '^\s*DEFINE_REX_FUNC\s*\(\s*([A-Za-z_][A-Za-z0-9_]*)\s*\)'
$callPattern = '\bsub_823AAD18\s*\(\s*ctx\s*,\s*base\s*\)\s*;'
$context = 48
$cap = 100
$functionLimit = 12000
$log = [Collections.Generic.List[string]]::new()
$log.Add('READ-ONLY SELECTOR-10 COUNTER AND DIRECT CALLERS')
$log.Add('UTC: ' + [DateTime]::UtcNow.ToString('o'))
$log.Add('Game root: ' + $root)
$log.Add('Source directory: ' + $sourceDir)
$log.Add('Target: ' + $target + '; source-file definitions and direct textual calls only.')
$log.Add('Scope: numbered harmonyrecomp_recomp.N.cpp files in generated/default only.')
$log.Add('Definition and enclosing-function boundaries are inferred from DEFINE_REX_FUNC lines.')
$log.Add('Call contexts may cross boundaries; text matches may include comments or unreachable code.')
$log.Add('No indirect calls, module/DLL sources, other names, live execution, build, or game launch.')
$log.Add('Source on disk is not proof of running executable bytes or of soul-drop behavior.')
$log.Add('Paths may contain personal information.')
$log.Add('')
$skipped = 0
$totalCalls = 0
$printed = 0
$targetDefs = 0
$bodyPrinted = 0
$expectedSourceSeen = $false

try {
    if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) { throw 'Generated default source directory not found.' }
    $files = @(Get-ChildItem -LiteralPath $sourceDir -File -ErrorAction Stop |
        Where-Object { $_.Name -cmatch '^harmonyrecomp_recomp\.[0-9]+\.cpp$' } |
        Sort-Object Name)
    $log.Add('Numbered files discovered: ' + $files.Count)
    $missing = @()
    for ($n = 0; $n -lt 66; $n++) {
        $name = 'harmonyrecomp_recomp.' + $n + '.cpp'
        if (@($files | Where-Object { $_.Name -ceq $name }).Count -ne 1) { $missing += $name }
    }
    $log.Add('Expected .0 through .65 missing or duplicated: ' + $missing.Count)
    foreach ($name in $missing) { $log.Add('MISSING OR DUPLICATE: ' + $name) }
    if ($files.Count -eq 0 -or $files.Count -gt 128) { throw 'Unexpected number of source files; scan not attempted.' }

    foreach ($file in $files) {
        $log.Add('')
        $log.Add('=== ' + $file.Name + ' ===')
        try {
            if ($file.Length -gt 33554432) { throw 'File exceeds the 32 MiB read limit.' }
            $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
            $bytes = [IO.File]::ReadAllBytes($file.FullName)
            $hasher = [Security.Cryptography.SHA256]::Create()
            try { $memoryHash = [BitConverter]::ToString($hasher.ComputeHash($bytes)).Replace('-', '') }
            finally { $hasher.Dispose() }
            $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
            $log.Add('SHA-256 before: ' + $before)
            $log.Add('SHA-256 read bytes: ' + $memoryHash)
            $log.Add('SHA-256 after: ' + $after)
            if ($before -ne $memoryHash -or $after -ne $memoryHash) { throw 'Hash mismatch during read; file skipped.' }
            if ($file.Name -ceq 'harmonyrecomp_recomp.15.cpp') {
                $expectedSourceSeen = $true
                $matchesExpected = ($memoryHash -eq $expected15)
                $log.Add('Matches .15.cpp hash from selector-helper audit: ' + $matchesExpected)
                if (-not $matchesExpected) { throw 'Target source differs from prior audit; file skipped.' }
            }
            $text = [Text.Encoding]::UTF8.GetString($bytes)
            $lines = [regex]::Split($text, '\r\n|\n|\r')
            $fileCalls = 0
            $currentFunction = '(no preceding DEFINE_REX_FUNC found)'
            for ($i = 0; $i -lt $lines.Length; $i++) {
                if ($lines[$i] -match $anyDefinitionPattern) { $currentFunction = $Matches[1] }
                if ($lines[$i] -match $definitionPattern) {
                    $targetDefs++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch $anyDefinitionPattern) { $end++ }
                    $length = $end - $i
                    $log.Add(('--- Target definition {0}, inferred lines {1}-{2}, length {3} ---' -f $targetDefs, ($i + 1), $end, $length))
                    if ($length -gt $functionLimit) {
                        $log.Add('TARGET BODY NOT PRINTED: inferred body exceeds limit of ' + $functionLimit + ' lines.')
                    } else {
                        for ($j = $i; $j -lt $end; $j++) { $log.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        $bodyPrinted++
                    }
                }
                if ($lines[$i] -notmatch $callPattern) { continue }
                $fileCalls++
                $totalCalls++
                if ($printed -ge $cap) { continue }
                $printed++
                $start = [Math]::Max(0, $i - $context)
                $end = [Math]::Min($lines.Length - 1, $i + $context)
                $log.Add(('--- Textual direct call {0}, inferred function {1}, line {2}, context {3}-{4} ---' -f $printed, $currentFunction, ($i + 1), ($start + 1), ($end + 1)))
                for ($j = $start; $j -le $end; $j++) { $log.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) }
            }
            $log.Add('Direct textual calls in this file: ' + $fileCalls)
        } catch {
            $skipped++
            $log.Add('SKIPPED/ERROR: ' + $_.Exception.Message)
        }
    }
    $log.Add('')
    $log.Add('=== SUMMARY ===')
    $log.Add('Expected .15.cpp seen: ' + $expectedSourceSeen)
    $log.Add('Files skipped or with errors: ' + $skipped)
    $log.Add('Target definitions found: ' + $targetDefs)
    $log.Add('Target inferred bodies printed: ' + $bodyPrinted)
    $log.Add('Direct textual calls in scanned files: ' + $totalCalls)
    $log.Add('Call contexts printed: ' + $printed + '; cap: ' + $cap)
    if ($totalCalls -gt $printed) { $log.Add('TRUNCATED: some call contexts were not printed.') }
    if ($missing.Count -gt 0 -or $skipped -gt 0 -or $targetDefs -ne 1 -or $bodyPrinted -ne 1 -or -not $expectedSourceSeen) {
        $log.Add('INCOMPLETE OR AMBIGUOUS: review missing files, hashes, errors and definition counts.')
    }
    $log.Add('A zero direct-call count does not exclude registration, indirect dispatch, other source modules, or execution.')
} catch {
    $log.Add('AUDIT ERROR: ' + $_.Exception.Message)
} finally {
    [IO.File]::WriteAllLines($report, [string[]]$log, [Text.UTF8Encoding]::new($false))
    Write-Host ('Report: ' + $report)
    Write-Host ('Report SHA-256: ' + (Get-FileHash -LiteralPath $report -Algorithm SHA256).Hash)
    Write-Host 'Static trace finished. Review its scope, hashes, errors, definition count and context cap.'
}
