# V2: retain child process handle and capture output asynchronously; not yet validated in Windows.
# Isolated fixture control for the exact observer inspection body, not loader authorization.
$ErrorActionPreference = 'Stop'
$loc = Get-Location
if ($loc.Provider.Name -ne 'FileSystem' -or (Split-Path -Leaf $loc.ProviderPath) -cne 'Research') {
    throw 'Run from the existing Research folder.'
}
$research = $loc.ProviderPath
$observer = Join-Path $research 'observe-loader-package-candidates.ps1'
$expectedObserver = 'DCCE62B73CC2F813C04A25F818390D7BB98665EA01F146212A2577212624B3B3'
if (-not (Test-Path -LiteralPath $observer -PathType Leaf)) { throw 'Required observer script not found in Research.' }
$observerBefore = (Get-FileHash -LiteralPath $observer -Algorithm SHA256).Hash
if ($observerBefore -cne $expectedObserver) { throw "Observer hash mismatch: $observerBefore. Nothing was run." }
$running = @(Get-Process -Name 'harmonyrecomp', 'hodtools', 'HoD Tools' -ErrorAction SilentlyContinue)
if ($running.Count -gt 0) { throw 'Close the game and HoD Tools, then retry.' }
Add-Type -AssemblyName System.IO.Compression -ErrorAction Stop
$engine = (Get-Process -Id $PID).Path
if (-not $engine -or -not (Test-Path -LiteralPath $engine -PathType Leaf)) { throw 'Cannot identify the current PowerShell executable.' }
$outDir = Join-Path $research ('package-observer-fixtures-' + [guid]::NewGuid().ToString('N'))
[void](New-Item -ItemType Directory -Path $outDir -ErrorAction Stop)
$summaryPath = Join-Path $outDir 'fixture-report.txt'
$lines = New-Object 'System.Collections.Generic.List[string]'
$passed = 0
$failed = 0
function Note([string]$s) { $script:lines.Add($s); Write-Host $s }
function Check([string]$name, [bool]$condition) {
    if ($condition) { $script:passed++; Note ('PASS ' + $name) }
    else { $script:failed++; Note ('FAIL ' + $name) }
}
function Write-Zip([string]$path, [object[]]$entries) {
    $fs = [IO.File]::Open($path, [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None)
    try {
        $zip = New-Object IO.Compression.ZipArchive($fs, [IO.Compression.ZipArchiveMode]::Create, $true)
        try {
            foreach ($item in $entries) {
                $entry = $zip.CreateEntry([string]$item.Name)
                $stream = $entry.Open()
                try {
                    $bytes = (New-Object Text.UTF8Encoding($false)).GetBytes([string]$item.Text)
                    $stream.Write($bytes, 0, $bytes.Length)
                } finally { $stream.Dispose() }
            }
        } finally { $zip.Dispose() }
    } finally { $fs.Dispose() }
}
function Add-Manifest([string]$path, [string]$json) {
    Write-Zip $path @(@{ Name='hodmod.json'; Text=$json })
}
function Run-Case([string]$name, [int]$expectedExit, [string[]]$expectedText) {
    $caseDir = Join-Path $script:outDir $name
    $stdout = Join-Path $caseDir 'observer-stdout.txt'
    $stderr = Join-Path $caseDir 'observer-stderr.txt'
    $argLine = '-NoProfile -NonInteractive -File "{0}" -CaseDir "{1}"' -f $script:harness, $caseDir
    # Keep the native process handle alive before waiting, as in the previously
    # successful companion control. Drain both pipes concurrently.
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $script:engine
    $psi.Arguments = $argLine
    $psi.WorkingDirectory = $caseDir
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $proc = New-Object System.Diagnostics.Process
    $proc.StartInfo = $psi
    $started = $false
    $code = $null
    $timedOut = $false
    try {
        if (-not $proc.Start()) { throw 'Unable to start fixture child PowerShell.' }
        $started = $true
        $childHandle = $proc.Handle
        if ($childHandle -eq [IntPtr]::Zero) { throw 'Unable to retain fixture child process handle.' }
        $outTask = $proc.StandardOutput.ReadToEndAsync()
        $errTask = $proc.StandardError.ReadToEndAsync()
        $timedOut = -not $proc.WaitForExit(30000)
        if ($timedOut) {
            Note ($name + ': child timed out; requesting termination.')
            try { $proc.Kill() } catch { Note ('Termination request failed: ' + $_.Exception.Message) }
            if (-not $proc.WaitForExit(5000)) { throw 'Child did not exit within 5 seconds after timeout.' }
        }
        if (-not $outTask.Wait(5000) -or -not $errTask.Wait(5000)) { throw 'Child output pipes did not close; result incomplete.' }
        [IO.File]::WriteAllText($stdout, $outTask.Result, (New-Object Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText($stderr, $errTask.Result, (New-Object Text.UTF8Encoding($false)))
        $code = $proc.ExitCode
    } finally {
        if ($started) {
            try {
                if (-not $proc.HasExited) {
                    Note ($name + ': child still running during cleanup; requesting termination.')
                    $proc.Kill()
                    if (-not $proc.WaitForExit(5000)) { Note ($name + ': child did not exit within cleanup timeout.') }
                }
            } catch { Note ('Child cleanup error: ' + $_.Exception.Message) }
        }
        $proc.Dispose()
    }
    if ($timedOut) { Check ($name + ': child completed within 30 seconds') $false; return }
    Check ($name + ': expected child exit ' + $expectedExit + ', actual ' + $code) ($null -ne $code -and $code -eq $expectedExit)
    $report = Join-Path $caseDir 'observer-report.txt'
    if (-not (Test-Path -LiteralPath $report -PathType Leaf)) {
        Check ($name + ': observer report exists') $false
        return
    }
    Check ($name + ': observer report exists') $true
    $text = [IO.File]::ReadAllText($report)
    foreach ($expected in $expectedText) { Check ($name + ': ' + $expected) ($text.Contains($expected)) }
    Check ($name + ': no loader selection or authorization claimed') ($text.Contains('Loader-selected identity: UNKNOWN. Native-plugin authorization: NOT IMPLEMENTED; no plugin loading performed.'))
}
Note 'V2: retained child process handle and asynchronous output capture.'
Note 'ISOLATED PACKAGE OBSERVER FIXTURES; not a game, loader, native plugin, or authorization test.'
Note 'Synthetic .hodmod-shaped ZIP files and reports are created only inside this new Research output folder.'
Note 'Each child runs the unchanged inspection/reporting body of the hash-checked observer with a fixture-only setup preamble.'
Note 'The original location/path setup is NOT exercised. Child report script hashes identify the generated harness, not the original observer.'
Note 'No real package, loader state, save, game executable or plugin is read, modified, installed or launched.'
Note ('UTC: ' + [DateTime]::UtcNow.ToString('o'))
Note ('Output: ' + $outDir)
Note ('Observer SHA-256 before: ' + $observerBefore)
Note ('Control script SHA-256: ' + (Get-FileHash -LiteralPath $PSCommandPath -Algorithm SHA256).Hash)
try {
    $source = [IO.File]::ReadAllText($observer)
    $marker = '$lines = New-Object ''System.Collections.Generic.List[string]'''
    $at = $source.IndexOf($marker, [StringComparison]::Ordinal)
    if ($at -lt 0 -or $source.IndexOf($marker, $at + $marker.Length, [StringComparison]::Ordinal) -ge 0) { throw 'Unique observer-body marker not found.' }
    $body = $source.Substring($at)
    $preamble = @'
param([Parameter(Mandatory=$true)][string]$CaseDir)
$ErrorActionPreference = 'Stop'
$research = $CaseDir
$root = $CaseDir
$directories = @((Join-Path $CaseDir 'fixture-a'), (Join-Path $CaseDir 'fixture-b'))
$report = Join-Path $CaseDir 'observer-report.txt'
'@
    $harness = Join-Path $outDir 'fixture-observer.ps1'
    $generated = $preamble + [Environment]::NewLine + $body
    [IO.File]::WriteAllText($harness, $generated, (New-Object Text.UTF8Encoding($false)))
    $saved = [IO.File]::ReadAllText($harness)
    if (-not $saved.EndsWith($body, [StringComparison]::Ordinal)) { throw 'Generated observer body verification failed.' }
    Note ('Generated harness SHA-256: ' + (Get-FileHash -LiteralPath $harness -Algorithm SHA256).Hash)
    Note 'The generated harness ends with the exact source text starting at the unique observer-body marker.'
    $cases = @('single', 'duplicate', 'malformed-json', 'corrupt-zip', 'missing-directory', 'missing-manifest', 'manifest-collision')
    foreach ($case in $cases) {
        $dir = Join-Path $outDir $case
        [void](New-Item -ItemType Directory -Path $dir)
        [void](New-Item -ItemType Directory -Path (Join-Path $dir 'fixture-a'))
        if ($case -ne 'missing-directory') { [void](New-Item -ItemType Directory -Path (Join-Path $dir 'fixture-b')) }
    }
    $valid = '{"id":"fixture-alpha"}'
    foreach ($case in @('single','duplicate','malformed-json','corrupt-zip','missing-directory')) {
        Add-Manifest (Join-Path (Join-Path (Join-Path $outDir $case) 'fixture-a') 'alpha.hodmod') $valid
    }
    Add-Manifest (Join-Path (Join-Path (Join-Path $outDir 'duplicate') 'fixture-b') 'second.hodmod') $valid
    Add-Manifest (Join-Path (Join-Path (Join-Path $outDir 'malformed-json') 'fixture-b') 'bad.hodmod') '{"id":'
    [IO.File]::WriteAllText((Join-Path (Join-Path (Join-Path $outDir 'corrupt-zip') 'fixture-b') 'bad.hodmod'), 'not a zip', (New-Object Text.UTF8Encoding($false)))
    Write-Zip (Join-Path (Join-Path (Join-Path $outDir 'missing-manifest') 'fixture-a') 'missing.hodmod') @(@{ Name='other.json'; Text='{}' })
    Write-Zip (Join-Path (Join-Path (Join-Path $outDir 'manifest-collision') 'fixture-a') 'collision.hodmod') @(@{ Name='hodmod.json'; Text=$valid }, @{ Name='HODMOD.JSON'; Text=$valid })
    Run-Case 'single' 0 @('ID=fixture-alpha; count=1; SINGLE OBSERVED CANDIDATE ONLY', 'Candidates encountered: 1; inspections with matching hashes: 1; bounded inventory complete: True')
    Run-Case 'duplicate' 0 @('ID=fixture-alpha; count=2; AMBIGUOUS: multiple observed candidates', 'Candidates encountered: 2; inspections with matching hashes: 2; bounded inventory complete: True')
    Run-Case 'malformed-json' 1 @('INSPECTION INCOMPLETE:', 'ID=fixture-alpha; count=1; SINGLE OBSERVED CANDIDATE ONLY', 'Candidates encountered: 2; inspections with matching hashes: 1; bounded inventory complete: False')
    Run-Case 'corrupt-zip' 1 @('INSPECTION INCOMPLETE:', 'Candidates encountered: 2; inspections with matching hashes: 1; bounded inventory complete: False')
    Run-Case 'missing-directory' 1 @('DIRECTORY INCOMPLETE:', 'Candidates encountered: 1; inspections with matching hashes: 1; bounded inventory complete: False')
    Run-Case 'missing-manifest' 1 @('INSPECTION INCOMPLETE:', 'Candidates encountered: 1; inspections with matching hashes: 0; bounded inventory complete: False')
    Run-Case 'manifest-collision' 1 @('INSPECTION INCOMPLETE:', 'Candidates encountered: 1; inspections with matching hashes: 0; bounded inventory complete: False')
    $observerAfter = (Get-FileHash -LiteralPath $observer -Algorithm SHA256).Hash
    Note ('Observer SHA-256 after: ' + $observerAfter)
    Check 'Observer file hash unchanged' ($observerAfter -ceq $observerBefore)
} catch {
    $failed++
    Note ('CONTROL ERROR: ' + $_.Exception.ToString())
}
Note ('Checks passed: {0}; checks failed: {1}' -f $passed, $failed)
if ($failed -eq 0) { Note 'ALL REPORTED FIXTURE CHECKS PASSED.' } else { Note 'FIXTURE CONTROL FAILED OR INCOMPLETE.' }
Note 'These results do not prove installed loader behavior, global uniqueness, atomicity, session freshness, native safety or plugin authorization.'
try {
    $reportStream = [IO.File]::Open($summaryPath, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    try {
        $writer = New-Object IO.StreamWriter($reportStream, (New-Object Text.UTF8Encoding($false)))
        try { foreach ($line in $lines) { $writer.WriteLine($line) } } finally { $writer.Dispose() }
    } finally { $reportStream.Dispose() }
    Write-Host ('Report: ' + $summaryPath)
} catch { Write-Host ('Could not write fixture report: ' + $_.Exception.Message); exit 1 }
if ($failed -gt 0) { exit 1 }
