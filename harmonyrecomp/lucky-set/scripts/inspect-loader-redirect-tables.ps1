# Read-only redirect-table inventory. Does not start the game or tools.
$ErrorActionPreference = 'Stop'
$loc = Get-Location
if ($loc.Provider.Name -ne 'FileSystem' -or (Split-Path -Leaf $loc.ProviderPath) -cne 'Research') {
    throw 'Run from the existing Research folder.'
}
$research = $loc.ProviderPath
$root = Split-Path -Parent $research
$report = Join-Path $research ('loader-redirect-tables-' + [guid]::NewGuid().ToString('N') + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
$complete = $true
function Note([string]$s) { $script:lines.Add($s); Write-Host $s }
function StreamHash([IO.Stream]$s) {
    $s.Position = 0
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($s)) -replace '-', '') }
    finally { $sha.Dispose() }
}
function CheckDirectory([string]$path) {
    $item = Get-Item -LiteralPath $path -Force -ErrorAction Stop
    if (-not $item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) {
        throw ('Not a non-reparse directory: ' + $path)
    }
    return $item
}
Note 'READ-ONLY LOADER REDIRECT-TABLE INVENTORY; not a game or loader execution.'
Note 'Reads only bounded redirects.txt files in immediate lowercase 16-hex build directories; no replacement paths are followed.'
Note 'No package, save, game asset, loader state, DLL or proxy log is intentionally opened. Writes only this Research report.'
Note 'Report includes raw table text and absolute paths: review for private information before sharing.'
Note 'On-disk artifacts may be stale, unused or absent; they do not prove a selected package, a launch, consumption or authorization.'
Note 'Snapshots are not atomic; reparse and selected process checks do not eliminate races or cover every possible process.'
Note ('UTC: ' + [DateTime]::UtcNow.ToString('o'))
Note ('Research: ' + $research)
try {
    if ($PSCommandPath) { Note ('Script SHA-256: ' + (Get-FileHash -LiteralPath $PSCommandPath -Algorithm SHA256).Hash) }
    $running = @(Get-Process -Name 'harmonyrecomp', 'hodtools', 'HoD Tools', 'HoDToolsHost' -ErrorAction SilentlyContinue)
    if ($running.Count -gt 0) {
        foreach ($p in $running) { Note ('Selected process: {0} PID {1}' -f $p.ProcessName, $p.Id) }
        throw 'Close the game and HoD Tools before this inventory.'
    }
    Note 'No selected process names observed; this is not a comprehensive process check.'
    $dir = $root
    [void](CheckDirectory $dir)
    foreach ($part in @('HoD Editor', 'HoD Editor Files', 'tools', 'modloader', 'loader_data')) {
        $dir = Join-Path $dir $part
        [void](CheckDirectory $dir)
    }
    $built = Join-Path $dir 'built'
    Note ('Built root: ' + $built)
    if (-not (Test-Path -LiteralPath $built)) {
        Note 'BUILT ROOT NOT PRESENT: no table inspected; absence does not prove no active mod.'
    } else {
        [void](CheckDirectory $built)
        $items = @(Get-ChildItem -LiteralPath $built -Force -ErrorAction Stop | Select-Object -First 129)
        if ($items.Count -gt 128) {
            $complete = $false
            Note 'CAP: more than 128 immediate entries; only first 128 considered, inventory incomplete.'
            $items = @($items | Select-Object -First 128)
        }
        Note ('Immediate entries considered: ' + $items.Count)
        $candidates = 0
        foreach ($item in $items) {
            Note ('Entry: name={0}; directory={1}; reparse={2}; modified_utc={3}' -f $item.Name, $item.PSIsContainer, (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0), $item.LastWriteTimeUtc.ToString('o'))
            if (-not $item.PSIsContainer -or $item.Name -cnotmatch '^[0-9a-f]{16}$') { continue }
            $candidates++
            try {
                [void](CheckDirectory $item.FullName)
                $table = Join-Path $item.FullName 'redirects.txt'
                if (-not (Test-Path -LiteralPath $table)) {
                    Note ('TABLE ABSENT: ' + $table)
                    continue
                }
                $file = Get-Item -LiteralPath $table -Force -ErrorAction Stop
                if ($file.PSIsContainer -or (($file.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) {
                    throw 'Table is not a non-reparse regular file.'
                }
                $stream = [IO.File]::Open($table, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::Read)
                try {
                    if ($stream.Length -gt 1048576) { throw 'Table exceeds the 1 MiB inspection limit.' }
                    $length = [int]$stream.Length
                    $before = StreamHash $stream
                    $stream.Position = 0
                    $bytes = New-Object byte[] $length
                    $read = 0
                    while ($read -lt $length) {
                        $n = $stream.Read($bytes, $read, $length - $read)
                        if ($n -le 0) { throw 'Short table read.' }
                        $read += $n
                    }
                    $after = StreamHash $stream
                    Note ('--- TABLE: {0}; bytes={1}; modified_utc={2} ---' -f $table, $length, $file.LastWriteTimeUtc.ToString('o'))
                    Note ('SHA-256 before: ' + $before)
                    Note ('SHA-256 after:  ' + $after)
                    if ($before -cne $after) { throw 'Table hashes differ; snapshot is unreliable.' }
                    $utf8 = New-Object System.Text.UTF8Encoding($false, $true)
                    $text = $utf8.GetString($bytes).TrimStart([char]0xFEFF)
                    $tableLines = @($text -split '\r?\n')
                    Note ('Table lines: ' + $tableLines.Count)
                    $limit = [Math]::Min($tableLines.Count, 256)
                    for ($i = 0; $i -lt $limit; $i++) {
                        $value = $tableLines[$i]
                        if ($value.Length -gt 512) {
                            $value = $value.Substring(0, 512) + ' [line truncated]'
                            $complete = $false
                        }
                        Note ('  {0,4}: {1}' -f ($i + 1), $value)
                    }
                    if ($tableLines.Count -gt $limit) {
                        Note 'CAP: additional table lines not shown.'
                        $complete = $false
                    }
                } finally { $stream.Dispose() }
            } catch {
                $complete = $false
                Note ('TABLE INSPECTION INCOMPLETE for ' + $item.FullName + ': ' + $_.Exception.Message)
            }
        }
        Note ('Hash-named candidate directories considered: ' + $candidates)
        if ($candidates -eq 0) { Note 'No matching build directory observed in the considered entries.' }
    }
} catch {
    $complete = $false
    Note ('INVENTORY INCOMPLETE: ' + $_.Exception.Message)
}
if ($complete) { Note 'BOUNDED INVENTORY COMPLETE; missing tables and unsearched locations remain unknown.' }
else { Note 'BOUNDED INVENTORY INCOMPLETE; see errors or caps above.' }
Note 'No selected package, per-launch binding, proxy consumption or native-plugin authorization established.'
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
