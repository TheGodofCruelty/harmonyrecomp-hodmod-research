# Inspect the existing proxy log as data. Never starts the game or tools.
$ErrorActionPreference = 'Stop'
$loc = Get-Location
if ($loc.Provider.Name -ne 'FileSystem' -or (Split-Path -Leaf $loc.ProviderPath) -cne 'Research') {
    throw 'Run from the existing Research folder.'
}
$research = $loc.ProviderPath
$root = Split-Path -Parent $research
if (-not $root) { throw 'Cannot derive game root from Research.' }
$report = Join-Path $research ('loader-proxy-log-' + [guid]::NewGuid().ToString('N') + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
$complete = $true
function Note([string]$s) { $script:lines.Add($s); Write-Host $s }
function StreamHash([IO.Stream]$stream) {
    $stream.Position = 0
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($stream)) -replace '-', '') }
    finally { $sha.Dispose() }
}
function CheckDirectory([string]$path) {
    $item = Get-Item -LiteralPath $path -Force -ErrorAction Stop
    if (-not $item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) {
        throw ('Not a non-reparse directory: ' + $path)
    }
}
Note 'READ-ONLY EXISTING PROXY LOG INSPECTION; no game or tools execution.'
Note 'Reads only game-root hodmods\hodproxy.log; no paths in the log are followed.'
Note 'Does not intentionally read package, loader state, table, replacement asset or save contents.'
Note 'Writes only this new Research report. Report may include sensitive absolute paths; review before sharing.'
Note 'Log may be missing, stale, incomplete or overwritten. No package identity, session PID or authorization is established.'
Note 'File hashes and process checks are snapshots, not atomic or comprehensive; filesystem races remain possible.'
Note ('UTC: ' + [DateTime]::UtcNow.ToString('o'))
Note ('Research: ' + $research)
try {
    if ($PSCommandPath) { Note ('Script SHA-256: ' + (Get-FileHash -LiteralPath $PSCommandPath -Algorithm SHA256 -ErrorAction Stop).Hash) }
    $running = @(Get-Process -Name 'harmonyrecomp', 'hodtools', 'HoD Tools', 'HoDToolsHost' -ErrorAction SilentlyContinue)
    if ($running.Count -gt 0) {
        foreach ($p in $running) { Note ('Selected process: {0} PID {1}' -f $p.ProcessName, $p.Id) }
        throw 'Close the game and HoD Tools before this inspection.'
    }
    Note 'No selected process names observed; this is not a comprehensive process check.'
    CheckDirectory $root
    $folder = Join-Path $root 'hodmods'
    $log = Join-Path $folder 'hodproxy.log'
    Note ('Log path: ' + $log)
    if (-not (Test-Path -LiteralPath $folder)) {
        Note 'LOG DIRECTORY ABSENT: no log inspected; absence does not establish launch or mod status.'
    } else {
        CheckDirectory $folder
        if (-not (Test-Path -LiteralPath $log)) {
            Note 'LOG ABSENT: no log inspected; absence does not establish launch or mod status.'
        } else {
            $item = Get-Item -LiteralPath $log -Force -ErrorAction Stop
            if ($item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) {
                throw 'Log is not a non-reparse regular file.'
            }
            Note ('Log modified UTC: ' + $item.LastWriteTimeUtc.ToString('o'))
            $stream = [IO.File]::Open($log, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::Read)
            try {
                if ($stream.Length -gt 1048576) { throw 'Log exceeds the 1 MiB read limit.' }
                $length = [int]$stream.Length
                Note ('Log bytes: ' + $length)
                $before = StreamHash $stream
                $stream.Position = 0
                $bytes = New-Object byte[] $length
                $read = 0
                while ($read -lt $length) {
                    $n = $stream.Read($bytes, $read, $length - $read)
                    if ($n -le 0) { throw 'Short log read.' }
                    $read += $n
                }
                $after = StreamHash $stream
                Note ('Log SHA-256 before: ' + $before)
                Note ('Log SHA-256 after:  ' + $after)
                if ($before -cne $after) { throw 'Log hashes differ; contents are unreliable.' }
                $utf8 = New-Object System.Text.UTF8Encoding($false, $true)
                $text = $utf8.GetString($bytes).TrimStart([char]0xFEFF)
                $logLines = @($text -split '\r?\n')
                Note ('Split lines: ' + $logLines.Count)
                Note '--- BEGIN EXISTING LOG TEXT (maximum 256 lines; 512 characters each) ---'
                $limit = [Math]::Min($logLines.Count, 256)
                for ($i = 0; $i -lt $limit; $i++) {
                    $value = $logLines[$i]
                    if ($value.Length -gt 512) {
                        $value = $value.Substring(0, 512) + ' [line truncated]'
                        $complete = $false
                    }
                    Note ('  {0,4}: {1}' -f ($i + 1), $value)
                }
                if ($logLines.Count -gt $limit) {
                    Note 'CAP: additional log lines omitted.'
                    $complete = $false
                }
                Note '--- END EXISTING LOG TEXT ---'
            } finally { $stream.Dispose() }
        }
    }
} catch {
    $complete = $false
    Note ('INSPECTION INCOMPLETE: ' + $_.Exception.Message)
}
if ($complete) { Note 'BOUNDED INSPECTION COMPLETE; a missing or uninformative log is not proof of absence.' }
else { Note 'BOUNDED INSPECTION INCOMPLETE; see errors or caps above.' }
Note 'No selected package, per-launch binding, proxy table consumption or native-plugin authorization established.'
try {
    $output = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    try {
        $writer = New-Object IO.StreamWriter($output, (New-Object Text.UTF8Encoding($false)))
        try { foreach ($line in $lines) { $writer.WriteLine($line) } } finally { $writer.Dispose() }
    } finally { $output.Dispose() }
    Write-Host ('Report: ' + $report)
} catch {
    Write-Host ('Could not save report: ' + $_.Exception.Message)
    exit 1
}
if (-not $complete) { exit 1 }
