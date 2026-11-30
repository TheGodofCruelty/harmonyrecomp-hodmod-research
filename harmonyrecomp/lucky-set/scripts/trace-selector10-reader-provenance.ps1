# Read-only static trace. Run from the game root.
# Writes one unique report directly in Research. Does not access the process,
# modify source/game files, compile, launch, or construct a mod.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
[void][IO.Directory]::CreateDirectory($research)
$report = Join-Path $research ('selector10-reader-provenance-' + [DateTime]::UtcNow.ToString('yyyyMMdd-HHmmss-fff') + '-' + [guid]::NewGuid().ToString('N') + '.txt')
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$expected = @{
    'harmonyrecomp_recomp.14.cpp' = '73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C'
    'harmonyrecomp_recomp.15.cpp' = '1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD'
}
$defPattern = '^\s*DEFINE_REX_FUNC\s*\(\s*([A-Za-z_][A-Za-z0-9_]*)\s*\)'
$callPattern = '\b(sub_823AA6D8|sub_823A83A0|sub_823A8CD0)\s*\(\s*ctx\s*,\s*base\s*\)\s*;'
$refPattern = '(?i)(?:\bsub_823AA6D8\b|\bsub_823A8CD0\b|\b0x823AA6D8\b|\b0x823A8CD0\b)'
$bodyTargets = @('sub_823AA6D8', 'sub_823A83A0', 'sub_823AAC68')
$defCounts = @{}
$bodyCounts = @{}
foreach ($t in $bodyTargets) { $defCounts[$t] = 0; $bodyCounts[$t] = 0 }
$contextRadius = 48
$callCap = 100
$referenceCap = 100
$bodyLimit = 12000
$log = [Collections.Generic.List[string]]::new()
$log.Add('READ-ONLY SELECTOR-10 CANDIDATE READER AND PROVENANCE TRACE')
$log.Add('UTC: ' + [DateTime]::UtcNow.ToString('o'))
$log.Add('Game root: ' + $root)
$log.Add('Source directory: ' + $sourceDir)
$log.Add('Scope: numbered harmonyrecomp_recomp.N.cpp plus harmonyrecomp_register.cpp if present, in generated/default only.')
$log.Add('Print inferred bodies for sub_823AA6D8, sub_823A83A0 and sub_823AAC68.')
$log.Add('Scan textual direct calls to reader, candidate constructor factory and count writer; scan bounded symbol/address references.')
$log.Add('Registration references and guest addresses do NOT establish a vtable slot, indirect target, pointer identity, or execution.')
$log.Add('Function boundaries are inferred from DEFINE_REX_FUNC; call contexts can cross boundaries.')
$log.Add('Matches may include comments and unreachable code. Aliases, computed addresses, indirect calls and other modules may be missed.')
$log.Add('Disk hashes do not prove source-to-executable correspondence, live state, or soul-drop behavior.')
$log.Add('Paths may contain personal information.')
$log.Add('')
$missing = [Collections.Generic.List[string]]::new()
$skipped = 0
$globalError = $false
$calls = 0
$callsPrinted = 0
$refs = 0
$refsPrinted = 0
$hashMatched = @{}
$registrationPresent = $false

try {
    if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) { throw 'Generated default source directory not found.' }
    $files = @(Get-ChildItem -LiteralPath $sourceDir -File | Where-Object {
        $_.Name -cmatch '^harmonyrecomp_recomp\.[0-9]+\.cpp$' -or $_.Name -ceq 'harmonyrecomp_register.cpp'
    } | Sort-Object Name)
    $numbered = @($files | Where-Object { $_.Name -cmatch '^harmonyrecomp_recomp\.[0-9]+\.cpp$' })
    $registrationPresent = @($files | Where-Object { $_.Name -ceq 'harmonyrecomp_register.cpp' }).Count -eq 1
    $log.Add('Numbered files discovered: ' + $numbered.Count)
    $log.Add('Registration source present: ' + $registrationPresent)
    for ($n = 0; $n -lt 66; $n++) {
        $name = 'harmonyrecomp_recomp.' + $n + '.cpp'
        if (@($numbered | Where-Object { $_.Name -ceq $name }).Count -ne 1) { $missing.Add($name) }
    }
    $log.Add('Expected .0 through .65 missing or duplicated: ' + $missing.Count)
    foreach ($name in $missing) { $log.Add('MISSING OR DUPLICATE: ' + $name) }
    if ($numbered.Count -eq 0 -or $numbered.Count -gt 128) { throw 'Unexpected numbered-source count; scan not attempted.' }

    foreach ($file in $files) {
        $log.Add('')
        $log.Add('=== ' + $file.Name + ' ===')
        try {
            if ($file.Length -gt 33554432) { throw 'File exceeds 32 MiB read limit.' }
            $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
            $bytes = [IO.File]::ReadAllBytes($file.FullName)
            $sha = [Security.Cryptography.SHA256]::Create()
            try { $readHash = [BitConverter]::ToString($sha.ComputeHash($bytes)).Replace('-', '') }
            finally { $sha.Dispose() }
            $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
            $log.Add('SHA-256 before: ' + $before)
            $log.Add('SHA-256 read bytes: ' + $readHash)
            $log.Add('SHA-256 after: ' + $after)
            if ($before -ne $readHash -or $after -ne $readHash) { throw 'Hash mismatch during read; file skipped.' }
            if ($expected.ContainsKey($file.Name)) {
                $hashMatched[$file.Name] = ($readHash -eq $expected[$file.Name])
                $log.Add('Matches prior trace source hash: ' + $hashMatched[$file.Name])
                if (-not $hashMatched[$file.Name]) { throw 'Source differs from prior trace; file skipped.' }
            }
            $lines = [regex]::Split([Text.Encoding]::UTF8.GetString($bytes), '\r\n|\n|\r')
            $currentFunction = '(no preceding DEFINE_REX_FUNC)'
            $fileCalls = 0
            $fileRefs = 0
            for ($i = 0; $i -lt $lines.Length; $i++) {
                if ($lines[$i] -match $defPattern) {
                    $currentFunction = $Matches[1]
                    if ($bodyTargets -ccontains $currentFunction) {
                        $target = $currentFunction
                        $defCounts[$target]++
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch $defPattern) { $end++ }
                        $length = $end - $i
                        $log.Add(('--- Body {0}; inferred lines {1}-{2}; length={3} ---' -f $target, ($i + 1), $end, $length))
                        if ($length -gt $bodyLimit) { $log.Add('BODY OMITTED: exceeds limit of ' + $bodyLimit + ' lines.') }
                        else {
                            for ($j = $i; $j -lt $end; $j++) { $log.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                            $bodyCounts[$target]++
                        }
                    }
                }
                if ($lines[$i] -match $callPattern) {
                    $called = $Matches[1]
                    $fileCalls++
                    $calls++
                    if ($callsPrinted -lt $callCap) {
                        $callsPrinted++
                        $start = [Math]::Max(0, $i - $contextRadius)
                        $end = [Math]::Min($lines.Length - 1, $i + $contextRadius)
                        $log.Add(('--- Direct textual call {0}; target={1}; inferred caller={2}; line={3}; context={4}-{5} ---' -f $callsPrinted, $called, $currentFunction, ($i + 1), ($start + 1), ($end + 1)))
                        for ($j = $start; $j -le $end; $j++) { $log.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    }
                }
                if ($lines[$i] -match $refPattern) {
                    $fileRefs++
                    $refs++
                    if ($refsPrinted -lt $referenceCap) {
                        $refsPrinted++
                        $log.Add(('REFERENCE {0}; inferred function={1}; line {2}: {3}' -f $refsPrinted, $currentFunction, ($i + 1), $lines[$i]))
                    }
                }
            }
            $log.Add(('File totals: direct calls={0}; symbol/address reference lines={1}' -f $fileCalls, $fileRefs))
        } catch {
            $skipped++
            $log.Add('SKIPPED/ERROR: ' + $_.Exception.Message)
        }
    }
} catch {
    $globalError = $true
    $log.Add('AUDIT ERROR: ' + $_.Exception.Message)
} finally {
    $log.Add('')
    $log.Add('=== SUMMARY ===')
    $log.Add('Global error: ' + $globalError)
    $log.Add('Expected numbered files missing or duplicated: ' + $missing.Count)
    $log.Add('Files skipped or with errors: ' + $skipped)
    $log.Add('Registration source present: ' + $registrationPresent)
    foreach ($name in @('harmonyrecomp_recomp.14.cpp', 'harmonyrecomp_recomp.15.cpp')) {
        $matched = $hashMatched.ContainsKey($name) -and $hashMatched[$name]
        $log.Add(('Prior source hash matched for {0}: {1}' -f $name, $matched))
    }
    foreach ($t in $bodyTargets) { $log.Add(('Target {0}: definitions={1}; bodies printed={2}' -f $t, $defCounts[$t], $bodyCounts[$t])) }
    $log.Add(('Direct textual calls: {0}; contexts printed={1}; cap={2}' -f $calls, $callsPrinted, $callCap))
    $log.Add(('Reference lines: {0}; printed={1}; cap={2}' -f $refs, $refsPrinted, $referenceCap))
    if ($calls -gt $callsPrinted -or $refs -gt $refsPrinted) { $log.Add('TRUNCATED: review caps and unprinted matches.') }
    if ($globalError -or $missing.Count -gt 0 -or $skipped -gt 0 -or -not $hashMatched['harmonyrecomp_recomp.14.cpp'] -or -not $hashMatched['harmonyrecomp_recomp.15.cpp']) { $log.Add('INCOMPLETE: inspect missing files, hashes and errors.') }
    foreach ($t in $bodyTargets) { if ($defCounts[$t] -ne 1 -or $bodyCounts[$t] -ne 1) { $log.Add('INCOMPLETE OR AMBIGUOUS BODY: ' + $t) } }
    $log.Add('Identical offsets or text references do not prove object identity, live execution or actual drop behavior.')
    $stream = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    try {
        $writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
        try { foreach ($entry in $log) { $writer.WriteLine($entry) } }
        finally { $writer.Dispose() }
    } finally { $stream.Dispose() }
    Write-Host ('Report: ' + $report)
    Write-Host ('Report SHA-256: ' + (Get-FileHash -LiteralPath $report -Algorithm SHA256).Hash)
    Write-Host 'Static trace finished. Review coverage, hashes, caps and scope in the report.'
}
