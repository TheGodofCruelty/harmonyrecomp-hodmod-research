# Read-only static trace. Run from the game root.
# Creates one uniquely named report directly in Research; does not access the
# running process, modify game files, compile, link, launch or create a mod.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
[void][IO.Directory]::CreateDirectory($research)
$report = Join-Path $research ('selector10-count-field-trace-' + [DateTime]::UtcNow.ToString('yyyyMMdd-HHmmss-fff') + '-' + [guid]::NewGuid().ToString('N') + '.txt')
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$expected14 = '73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C'
$definitionPattern = '^\s*DEFINE_REX_FUNC\s*\(\s*([A-Za-z_][A-Za-z0-9_]*)\s*\)'
$callPattern = '\bsub_823A8CD0\s*\(\s*ctx\s*,\s*base\s*\)\s*;'
# Only literal decimal +304 as the first memory-macro argument. Not alias analysis.
$fieldPattern = '\bREX_(LOAD|STORE)_U(8|16|32|64)\s*\(\s*ctx\.r([0-9]|[12][0-9]|3[01])\.u32\s*\+\s*304\s*(?:,|\))'
$callerContext = 32
$fieldContext = 14
$callerCap = 100
$fieldContextCap = 100
$fieldListCap = 2000
$bodyLimit = 12000
$log = [Collections.Generic.List[string]]::new()
$log.Add('READ-ONLY SELECTOR-10 COUNT WRITER AND CANDIDATE +304 ACCESSES')
$log.Add('UTC: ' + [DateTime]::UtcNow.ToString('o'))
$log.Add('Game root: ' + $root)
$log.Add('Source directory: ' + $sourceDir)
$log.Add('Scope: numbered harmonyrecomp_recomp.N.cpp files in generated/default only.')
$log.Add('Writer: sub_823A8CD0. Print its inferred full body and bounded textual direct-call contexts.')
$log.Add('Field heuristic: REX_LOAD/STORE_U8/U16/U32/U64(ctx.rN.u32 + 304, ...).')
$log.Add('Counts are per textual macro access, not proven reads/writes of the writer object.')
$log.Add('Print a capped .14.cpp match list and contexts nearest the writer first; count other files only.')
$log.Add('Inferred function boundaries use DEFINE_REX_FUNC; call contexts may cross boundaries.')
$log.Add('Misses aliases, computed and hex offsets, indexed addressing, different macro forms, indirect calls, other modules and live state.')
$log.Add('Source hashes do not prove executable correspondence, object identity, execution, or soul-drop behavior.')
$log.Add('Paths may contain personal information.')
$log.Add('')
$skipped = 0
$totalCalls = 0
$printedCalls = 0
$totalLoads = 0
$totalStores = 0
$writerDefinitions = 0
$writerBodies = 0
$source14Seen = $false
$source14Matched = $false
$globalError = $false
$missing = @()

try {
    if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) { throw 'Generated default source directory not found.' }
    $files = @(Get-ChildItem -LiteralPath $sourceDir -File | Where-Object { $_.Name -cmatch '^harmonyrecomp_recomp\.[0-9]+\.cpp$' } | Sort-Object Name)
    $log.Add('Numbered files discovered: ' + $files.Count)
    for ($n = 0; $n -lt 66; $n++) {
        $name = 'harmonyrecomp_recomp.' + $n + '.cpp'
        if (@($files | Where-Object { $_.Name -ceq $name }).Count -ne 1) { $missing += $name }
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
            $hasher = [Security.Cryptography.SHA256]::Create()
            try { $readHash = [BitConverter]::ToString($hasher.ComputeHash($bytes)).Replace('-', '') }
            finally { $hasher.Dispose() }
            $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
            $log.Add('SHA-256 before: ' + $before)
            $log.Add('SHA-256 read bytes: ' + $readHash)
            $log.Add('SHA-256 after: ' + $after)
            if ($before -ne $readHash -or $after -ne $readHash) { throw 'Hash mismatch during read; file skipped.' }
            $is14 = ($file.Name -ceq 'harmonyrecomp_recomp.14.cpp')
            if ($is14) {
                $source14Seen = $true
                $source14Matched = ($readHash -eq $expected14)
                $log.Add('Matches .14.cpp hash in counter trace: ' + $source14Matched)
                if (-not $source14Matched) { throw 'Writer source differs from the counter trace; file skipped.' }
            }
            $lines = [regex]::Split([Text.Encoding]::UTF8.GetString($bytes), '\r\n|\n|\r')
            $function = '(no preceding DEFINE_REX_FUNC found)'
            $fileCalls = 0
            $fileLoads = 0
            $fileStores = 0
            $writerLine = -1
            $hits14 = [Collections.Generic.List[object]]::new()
            for ($i = 0; $i -lt $lines.Length; $i++) {
                $line = $lines[$i]
                if ($line -match $definitionPattern) {
                    $function = $Matches[1]
                    if ($function -ceq 'sub_823A8CD0') {
                        $writerDefinitions++
                        if ($is14 -and $writerLine -lt 0) { $writerLine = $i }
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch $definitionPattern) { $end++ }
                        $length = $end - $i
                        $log.Add(('--- Writer definition {0}; inferred lines {1}-{2}; length {3} ---' -f $writerDefinitions, ($i + 1), $end, $length))
                        if ($length -gt $bodyLimit) { $log.Add('BODY OMITTED: inferred body exceeds limit of ' + $bodyLimit + ' lines.') }
                        else {
                            for ($j = $i; $j -lt $end; $j++) { $log.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                            $writerBodies++
                        }
                    }
                }
                if ($line -match $callPattern) {
                    $fileCalls++
                    $totalCalls++
                    if ($printedCalls -lt $callerCap) {
                        $printedCalls++
                        $start = [Math]::Max(0, $i - $callerContext)
                        $end = [Math]::Min($lines.Length - 1, $i + $callerContext)
                        $log.Add(('--- Writer textual call {0}; inferred function {1}; line {2}; context {3}-{4} ---' -f $printedCalls, $function, ($i + 1), ($start + 1), ($end + 1)))
                        for ($j = $start; $j -le $end; $j++) { $log.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    }
                }
                if ($line -match $fieldPattern) {
                    $kind = $Matches[1]
                    $width = $Matches[2]
                    $register = $Matches[3]
                    if ($kind -eq 'LOAD') { $fileLoads++ } else { $fileStores++ }
                    if ($is14) {
                        $hits14.Add([pscustomobject]@{ Index = $i; Function = $function; Kind = $kind; Width = $width; Register = $register })
                    }
                }
            }
            $totalLoads += $fileLoads
            $totalStores += $fileStores
            $log.Add(('File totals: direct calls={0}; literal +304 loads={1}; literal +304 stores={2}' -f $fileCalls, $fileLoads, $fileStores))
            if ($is14) {
                $log.Add('--- .14.cpp literal +304 access index (not proven to share an object) ---')
                $listed = 0
                foreach ($hit in $hits14) {
                    if ($listed -ge $fieldListCap) { break }
                    $listed++
                    $log.Add(('line {0}; function={1}; {2}_U{3}; base=r{4}: {5}' -f ($hit.Index + 1), $hit.Function, $hit.Kind, $hit.Width, $hit.Register, $lines[$hit.Index].Trim()))
                }
                $log.Add(('Index entries printed: {0} of {1}; cap={2}' -f $listed, $hits14.Count, $fieldListCap))
                if ($listed -lt $hits14.Count) { $log.Add('TRUNCATED: not all .14.cpp index entries printed.') }
                if ($writerLine -lt 0) {
                    $log.Add('NO WRITER DEFINITION IN .14.cpp: priority ordering unavailable; using source order.')
                    $ordered = @($hits14)
                } else {
                    $ordered = @($hits14 | Sort-Object @{ Expression = { [Math]::Abs([int]$_.Index - $writerLine) } }, @{ Expression = { $_.Index } })
                }
                $shown = 0
                foreach ($hit in $ordered) {
                    if ($shown -ge $fieldContextCap) { break }
                    $shown++
                    $start = [Math]::Max(0, $hit.Index - $fieldContext)
                    $end = [Math]::Min($lines.Length - 1, $hit.Index + $fieldContext)
                    $log.Add(('--- .14.cpp candidate {0}; line {1}; function={2}; {3}_U{4}; base=r{5}; context {6}-{7} ---' -f $shown, ($hit.Index + 1), $hit.Function, $hit.Kind, $hit.Width, $hit.Register, ($start + 1), ($end + 1)))
                    for ($j = $start; $j -le $end; $j++) { $log.Add(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
                $log.Add(('Candidate contexts printed: {0} of {1}; cap={2}' -f $shown, $hits14.Count, $fieldContextCap))
                if ($shown -lt $hits14.Count) { $log.Add('TRUNCATED: other .14.cpp candidates have no printed context.') }
            }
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
    $log.Add('Expected files missing or duplicated: ' + $missing.Count)
    $log.Add('Files skipped or with errors: ' + $skipped)
    $log.Add('Expected .14.cpp seen: ' + $source14Seen + '; prior hash matched: ' + $source14Matched)
    $log.Add('Writer definitions found: ' + $writerDefinitions + '; bodies printed: ' + $writerBodies)
    $log.Add('Textual direct calls found: ' + $totalCalls + '; contexts printed: ' + $printedCalls + '; cap: ' + $callerCap)
    if ($totalCalls -gt $printedCalls) { $log.Add('TRUNCATED: not all caller contexts printed.') }
    $log.Add('Literal +304 macro accesses across scanned files: loads=' + $totalLoads + '; stores=' + $totalStores)
    if ($globalError -or $missing.Count -gt 0 -or $skipped -gt 0 -or -not $source14Matched -or $writerDefinitions -ne 1 -or $writerBodies -ne 1) {
        $log.Add('INCOMPLETE OR AMBIGUOUS: review errors, missing files, hashes and definition counts.')
    }
    $log.Add('Matching displacement, proximity, register or function name does not establish the same object or a soul-drop connection.')
    $stream = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    try {
        $writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
        try { foreach ($entry in $log) { $writer.WriteLine($entry) } }
        finally { $writer.Dispose() }
    } finally { $stream.Dispose() }
    Write-Host ('Report: ' + $report)
    Write-Host ('Report SHA-256: ' + (Get-FileHash -LiteralPath $report -Algorithm SHA256).Hash)
    Write-Host 'Static trace finished. Review errors, hashes, limits and scope in the report.'
}
