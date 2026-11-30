# Read-only generated-source scan. Run from the game root.
# Produces one uniquely named report directly in Research. No process access,
# game-file modification, build, executable launch, or mod creation.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
[void][IO.Directory]::CreateDirectory($research)
$report = Join-Path $research ('selector10-count-readers-' + [DateTime]::UtcNow.ToString('yyyyMMdd-HHmmss-fff') + '-' + [guid]::NewGuid().ToString('N') + '.txt')
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$expected14 = '73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C'
$defPattern = '^\s*DEFINE_REX_FUNC\s*\(\s*([A-Za-z_][A-Za-z0-9_]*)\s*\)'
$loadPattern = '\bREX_LOAD_U32\s*\(\s*ctx\.r([0-9]|[12][0-9]|3[01])\.u32\s*\+\s*304\s*\)'
$callPattern = '\b(sub_823A83F8|sub_8239CA60)\s*\(\s*ctx\s*,\s*base\s*\)\s*;'
$fullTargets = @('sub_823A83F8', 'sub_8239CA60')
$neighbors = @(296, 297, 300, 308, 312, 316, 320)
$contextRadius = 20
$callRadius = 20
$readerCap = 250
$callCap = 80
$bodyLimit = 12000
$log = [Collections.Generic.List[string]]::new()
$readers = [Collections.Generic.List[object]]::new()
$definitions = [Collections.Generic.Dictionary[string,int]]::new([StringComparer]::Ordinal)
foreach ($target in $fullTargets) { $definitions[$target] = 0 }
$log.Add('READ-ONLY CROSS-FILE SELECTOR-10 COUNT READER CANDIDATES')
$log.Add('UTC: ' + [DateTime]::UtcNow.ToString('o'))
$log.Add('Game root: ' + $root)
$log.Add('Source directory: ' + $sourceDir)
$log.Add('Scope: numbered harmonyrecomp_recomp.N.cpp files in generated/default only.')
$log.Add('Find literal REX_LOAD_U32(ctx.rN.u32 + 304) accesses and rank by literal nearby offsets within the inferred function.')
$log.Add('Print inferred full bodies and bounded direct textual calls for sub_823A83F8 and sub_8239CA60.')
$log.Add('Priority is a text heuristic, not pointer, register-lifetime, type, control-flow or object identity analysis.')
$log.Add('A neighboring offset or same register in one function does not prove the same pointer or a link to the count writer.')
$log.Add('Some U32 loads represent floats or stack slots. Comments and unreachable code may match.')
$log.Add('Misses aliases, computed and hexadecimal offsets, indexed addressing, other macro forms, indirect calls, DLL/modules, and live state.')
$log.Add('Inferred bodies stop at the next DEFINE_REX_FUNC. Contexts can cross function boundaries.')
$log.Add('Source hashes do not establish executable correspondence, actual execution or soul-drop behavior.')
$log.Add('Paths may contain personal information.')
$log.Add('')
$skipped = 0
$globalError = $false
$missing = [Collections.Generic.List[string]]::new()
$matched14 = $false
$calls = 0
$callsPrinted = 0

try {
    if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) { throw 'Generated default source directory not found.' }
    $files = @(Get-ChildItem -LiteralPath $sourceDir -File | Where-Object { $_.Name -cmatch '^harmonyrecomp_recomp\.[0-9]+\.cpp$' } | Sort-Object Name)
    $log.Add('Numbered files discovered: ' + $files.Count)
    for ($n = 0; $n -lt 66; $n++) {
        $name = 'harmonyrecomp_recomp.' + $n + '.cpp'
        if (@($files | Where-Object { $_.Name -ceq $name }).Count -ne 1) { $missing.Add($name) }
    }
    $log.Add('Expected .0 through .65 missing or duplicated: ' + $missing.Count)
    foreach ($name in $missing) { $log.Add('MISSING OR DUPLICATE: ' + $name) }
    if ($files.Count -eq 0 -or $files.Count -gt 128) { throw 'Unexpected source-file count; scan not attempted.' }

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
            if ($file.Name -ceq 'harmonyrecomp_recomp.14.cpp') {
                $matched14 = ($readHash -eq $expected14)
                $log.Add('Matches .14.cpp hash in count-field trace: ' + $matched14)
                if (-not $matched14) { throw 'Source .14.cpp differs from the prior trace; file skipped.' }
            }
            $lines = [regex]::Split([Text.Encoding]::UTF8.GetString($bytes), '\r\n|\n|\r')
            $functions = [Collections.Generic.List[object]]::new()
            $fileCalls = 0
            for ($i = 0; $i -lt $lines.Length; $i++) {
                if ($lines[$i] -match $defPattern) {
                    $functions.Add([pscustomobject]@{ Name = $Matches[1]; Start = $i })
                }
                if ($lines[$i] -match $callPattern) {
                    $called = $Matches[1]
                    $fileCalls++
                    $calls++
                    if ($callsPrinted -lt $callCap) {
                        $callsPrinted++
                        $caller = if ($functions.Count -gt 0) { $functions[$functions.Count - 1].Name } else { '(no preceding DEFINE_REX_FUNC)' }
                        $start = [Math]::Max(0, $i - $callRadius)
                        $end = [Math]::Min($lines.Length - 1, $i + $callRadius)
                        $log.Add(('--- Target direct textual call {0}; target={1}; inferred caller={2}; line={3}; context={4}-{5} ---' -f $callsPrinted, $called, $caller, ($i + 1), ($start + 1), ($end + 1)))
                        for ($j = $start; $j -le $end; $j++) { $log.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    }
                }
            }
            $fileReaders = 0
            for ($f = 0; $f -lt $functions.Count; $f++) {
                $func = $functions[$f]
                $start = [int]$func.Start
                $end = if ($f + 1 -lt $functions.Count) { [int]$functions[$f + 1].Start - 1 } else { $lines.Length - 1 }
                $length = $end - $start + 1
                if ($fullTargets -ccontains $func.Name) {
                    $definitions[$func.Name]++
                    $log.Add(('--- Target body {0}; inferred lines {1}-{2}; length={3} ---' -f $func.Name, ($start + 1), ($end + 1), $length))
                    if ($length -gt $bodyLimit) { $log.Add('BODY OMITTED: exceeds limit of ' + $bodyLimit + ' lines.') }
                    else { for ($j = $start; $j -le $end; $j++) { $log.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) } }
                }
                $funcHits = [Collections.Generic.List[object]]::new()
                for ($i = $start; $i -le $end; $i++) {
                    if ($lines[$i] -match $loadPattern) {
                        $funcHits.Add([pscustomobject]@{ Index = $i; Register = $Matches[1] })
                    }
                }
                if ($funcHits.Count -eq 0) { continue }
                # Match neighbor accesses in the entire inferred function, grouped by
                # literal register only; register reuse and aliases are not resolved.
                $neighborPattern = '\bREX_(?:LOAD|STORE)_U(?:8|16|32|64)\s*\(\s*ctx\.r([0-9]|[12][0-9]|3[01])\.u32\s*\+\s*(296|297|300|308|312|316|320)\s*(?:,|\))'
                $byRegister = @{}
                for ($i = $start; $i -le $end; $i++) {
                    if ($lines[$i] -match $neighborPattern) {
                        $reg = $Matches[1]
                        $offset = [int]$Matches[2]
                        if (-not $byRegister.ContainsKey($reg)) { $byRegister[$reg] = [Collections.Generic.HashSet[int]]::new() }
                        [void]$byRegister[$reg].Add($offset)
                    }
                }
                foreach ($hit in $funcHits) {
                    $fileReaders++
                    $reg = $hit.Register
                    $seen = @()
                    if ($byRegister.ContainsKey($reg)) { $seen = @($byRegister[$reg] | Sort-Object) }
                    $score = 0
                    if ($seen -contains 300) { $score += 4 }
                    if ($seen -contains 308) { $score += 4 }
                    if ($seen -contains 296) { $score += 2 }
                    if ($seen -contains 297) { $score += 2 }
                    foreach ($offset in @(312, 316, 320)) { if ($seen -contains $offset) { $score++ } }
                    $from = [Math]::Max($start, $hit.Index - $contextRadius)
                    $to = [Math]::Min($end, $hit.Index + $contextRadius)
                    $context = [Collections.Generic.List[string]]::new()
                    for ($j = $from; $j -le $to; $j++) { $context.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    $readers.Add([pscustomobject]@{
                        File = $file.Name; Function = $func.Name; Line = $hit.Index + 1
                        Register = $reg; Score = $score; Neighbors = ($seen -join ',')
                        ContextStart = $from + 1; ContextEnd = $to + 1; Context = $context.ToArray()
                    })
                }
            }
            $log.Add(('File totals: literal +304 U32 loads in inferred functions={0}; target textual calls={1}' -f $fileReaders, $fileCalls))
        } catch {
            $skipped++
            $log.Add('SKIPPED/ERROR: ' + $_.Exception.Message)
        }
    }
    $log.Add('')
    $log.Add('=== RANKED CANDIDATE U32 LOADS ===')
    $log.Add('Score: +4 each for same-register literal +300/+308, +2 each for +296/+297, +1 each for +312/+316/+320; in the same inferred function only.')
    $log.Add('Ranking is an incomplete triage aid. Lower-ranked and unscanned patterns may be the real reader.')
    $ordered = @($readers | Sort-Object @{ Expression = { $_.Score }; Descending = $true }, File, Line)
    $shown = 0
    foreach ($hit in $ordered) {
        if ($shown -ge $readerCap) { break }
        $shown++
        $log.Add(('--- Candidate {0}: {1}:{2}; function={3}; base=r{4}; score={5}; same-literal-register neighbor offsets=[{6}]; context={7}-{8} ---' -f $shown, $hit.File, $hit.Line, $hit.Function, $hit.Register, $hit.Score, $hit.Neighbors, $hit.ContextStart, $hit.ContextEnd))
        foreach ($line in $hit.Context) { $log.Add($line) }
    }
    $log.Add(('Candidate contexts printed: {0} of {1}; cap={2}' -f $shown, $readers.Count, $readerCap))
    if ($shown -lt $readers.Count) { $log.Add('TRUNCATED: remaining reader contexts not printed.') }
} catch {
    $globalError = $true
    $log.Add('AUDIT ERROR: ' + $_.Exception.Message)
} finally {
    $log.Add('')
    $log.Add('=== SUMMARY ===')
    $log.Add('Global error: ' + $globalError)
    $log.Add('Expected files missing or duplicated: ' + $missing.Count)
    $log.Add('Files skipped or with errors: ' + $skipped)
    $log.Add('Expected .14.cpp matched prior trace: ' + $matched14)
    foreach ($target in $fullTargets) { $log.Add(('Target definitions found for {0}: {1}' -f $target, $definitions[$target])) }
    $log.Add(('Target textual direct calls found: {0}; contexts printed: {1}; cap={2}' -f $calls, $callsPrinted, $callCap))
    if ($calls -gt $callsPrinted) { $log.Add('TRUNCATED: some call contexts were not printed.') }
    $log.Add(('Literal +304 U32 loads in inferred functions: {0}' -f $readers.Count))
    if ($globalError -or $missing.Count -gt 0 -or $skipped -gt 0 -or -not $matched14) { $log.Add('INCOMPLETE: inspect errors, file coverage and hashes.') }
    $log.Add('No matching access, score or direct call establishes the same object, runtime execution, or soul-drop behavior.')
    $stream = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    try {
        $writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
        try { foreach ($entry in $log) { $writer.WriteLine($entry) } }
        finally { $writer.Dispose() }
    } finally { $stream.Dispose() }
    Write-Host ('Report: ' + $report)
    Write-Host ('Report SHA-256: ' + (Get-FileHash -LiteralPath $report -Algorithm SHA256).Hash)
    Write-Host 'Static scan finished. Review errors, coverage, caps and scope in the report.'
}
