# Read-only follow-up to loader-backend-static-clues-811c3bd9816843f69e5635fed8da53d1.txt.
# This reads selected byte windows in hodtools.exe. It never executes the backend.
$ErrorActionPreference = 'Stop'
$location = Get-Location
if ($location.Provider.Name -ne 'FileSystem' -or (Split-Path -Leaf $location.ProviderPath) -cne 'Research') {
    throw 'Run from the existing Research folder.'
}
$research = $location.ProviderPath
$root = Split-Path -Parent $research
if (-not $root) { throw 'Cannot derive game root from Research.' }
$backend = Join-Path $root 'HoD Editor\HoD Editor Files\tools\hodtools.exe'
$report = Join-Path $research ('loader-backend-state-context-' + [guid]::NewGuid().ToString('N') + '.txt')
$expected = '2BCE4ACA5A15CC7AEF432CFED73C69476BFC2792DF1FF21A0A1CBE47064F0764'
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string]$message) { $lines.Add($message); Write-Host $message }
function Get-StreamHash([IO.Stream]$stream) {
    $stream.Position = 0
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($stream)) -replace '-', '') }
    finally { $sha.Dispose() }
}
$stream = $null
$success = $false
$hashBefore = $null
try {
    Note 'READ-ONLY BACKEND CONTEXT: opens hodtools.exe as data; writes only this new Research report.'
    Note 'No game, loader, DLL, package, loader-state or save contents are intentionally opened or executed.'
    Note 'ASCII sequences are raw disk strings, not reconstructed source, bytecode interpretation or proof of control flow.'
    Note 'Nearby strings may belong to unrelated structures; missing strings do not prove absence. Offsets are file offsets, not addresses.'
    Note 'The report may contain paths or other strings embedded in the backend; review it before sharing.'
    Note 'Hash checks are snapshots and do not authenticate the file or establish runtime behavior.'
    Note ('UTC: ' + [DateTime]::UtcNow.ToString('o'))
    Note ('Research: ' + $research)
    Note ('Backend path: ' + $backend)
    if ($PSCommandPath) {
        Note ('Script SHA-256: ' + (Get-FileHash -LiteralPath $PSCommandPath -Algorithm SHA256 -ErrorAction Stop).Hash)
    }
    $running = @(Get-Process -Name 'harmonyrecomp', 'hodtools', 'HoD Tools' -ErrorAction SilentlyContinue)
    if ($running.Count -gt 0) {
        foreach ($process in $running) { Note ('Selected process observed: {0} PID {1}' -f $process.ProcessName, $process.Id) }
        throw 'Close the game and HoD Tools before this inventory.'
    }
    Note 'No selected process names observed; this is not a comprehensive process check.'
    $item = Get-Item -LiteralPath $backend -Force -ErrorAction Stop
    if ($item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) {
        throw 'Backend is not a regular non-reparse file.'
    }
    # Existing other readers are allowed; the open requests read access and allows only other reads.
    $stream = [IO.File]::Open($backend, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::Read)
    Note ('Opened backend bytes: ' + $stream.Length)
    $hashBefore = Get-StreamHash $stream
    Note ('Backend SHA-256 before: ' + $hashBefore)
    if ($hashBefore -cne $expected) { throw 'Backend differs from the earlier report; recorded offsets will not be read.' }
    $targets = @(
        [pscustomobject]@{ Label = 'State-file reference'; Offset = [long]0x3E8CDAB; Term = 'hodmods.json' }
        [pscustomobject]@{ Label = 'State and package candidate'; Offset = [long]0x3FCCF6E; Term = 'hodmods.json' }
        [pscustomobject]@{ Label = 'Saved state description'; Offset = [long]0x4047544; Term = 'hodmods.json' }
        [pscustomobject]@{ Label = 'Manifest validation reference'; Offset = [long]0x3ED9494; Term = 'hodmod.json' }
    )
    foreach ($target in $targets) {
        $start = [Math]::Max([long]0, $target.Offset - 4096)
        $end = [Math]::Min([long]$stream.Length, $target.Offset + 4096)
        $length = [int]($end - $start)
        if ($length -le 0 -or ($target.Offset + $target.Term.Length) -gt $end) {
            throw ('Recorded offset is outside the backend: ' + $target.Label)
        }
        $buffer = New-Object byte[] $length
        $stream.Position = $start
        $read = 0
        while ($read -lt $length) {
            $n = $stream.Read($buffer, $read, $length - $read)
            if ($n -le 0) { throw ('Short read in window: ' + $target.Label) }
            $read += $n
        }
        $text = [Text.Encoding]::GetEncoding(28591).GetString($buffer)
        $relative = [int]($target.Offset - $start)
        if ($text.Substring($relative, $target.Term.Length) -cne $target.Term) {
            throw ('Recorded text did not match at the expected offset: ' + $target.Label)
        }
        Note ('--- {0}; hit=0x{1:X}; window=[0x{2:X},0x{3:X}); bytes={4} ---' -f $target.Label, $target.Offset, $start, $end, $length)
        Note 'Printable ASCII runs of at least four bytes, in file order; maximum 250 runs and 300 characters per run.'
        $matches = [regex]::Matches($text, '[\x20-\x7E]{4,}')
        $shown = 0
        foreach ($match in $matches) {
            if ($shown -ge 250) { break }
            $value = $match.Value
            if ($value.Length -gt 300) { $value = $value.Substring(0, 300) + ' [run truncated]' }
            Note ('  0x{0:X}: {1}' -f ($start + $match.Index), $value)
            $shown++
        }
        Note ('Runs shown: {0}; runs in this window: {1}' -f $shown, $matches.Count)
    }
    $success = $true
} catch {
    Note ('INCOMPLETE: ' + $_.Exception.Message)
} finally {
    if ($stream) {
        try {
            $hashAfter = Get-StreamHash $stream
            Note ('Backend SHA-256 after: ' + $hashAfter)
            if ($hashBefore -and $hashAfter -cne $hashBefore) {
                Note 'WARNING: backend hash changed; results are unreliable.'
                $success = $false
            }
        } catch {
            Note ('Backend after-hash failed: ' + $_.Exception.Message)
            $success = $false
        }
        $stream.Dispose()
    }
}
if ($success) { Note 'CONTEXT INVENTORY COMPLETE: leads only; no loader behavior or package identity established.' }
else { Note 'CONTEXT INVENTORY INCOMPLETE: inspect the error above.' }
try {
    $out = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    try {
        $writer = New-Object IO.StreamWriter($out, (New-Object Text.UTF8Encoding($false)))
        try { foreach ($line in $lines) { $writer.WriteLine($line) } } finally { $writer.Dispose() }
    } finally { $out.Dispose() }
    Write-Host ('Report: ' + $report)
} catch {
    Write-Host ('Could not save report: ' + $_.Exception.Message)
    exit 1
}
if (-not $success) { exit 1 }
