# Read-only loader backend clue inventory. No game, loader or plugin is launched.
$ErrorActionPreference = 'Stop'
$loc = Get-Location
if ($loc.Provider.Name -ne 'FileSystem' -or (Split-Path -Leaf $loc.ProviderPath) -cne 'Research') { throw 'Run from the existing Research folder.' }
$research = $loc.ProviderPath
$root = Split-Path -Parent $research
if (-not $root) { throw 'Cannot derive game root from Research.' }
$tools = Join-Path $root 'HoD Editor\HoD Editor Files\tools'
$loader = Join-Path $tools 'modloader\loader_data'
$report = Join-Path $research ('loader-backend-static-clues-' + [guid]::NewGuid().ToString('N') + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string]$text) { $lines.Add($text); Write-Host $text }
function Sha([string]$path) { (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash }
function Safe([string]$text) { return [regex]::Replace($text, '[^\x20-\x7e]', '.') }
function Inventory([string]$path, [string]$label) {
    Note "--- $label ---"
    Note "Directory: $path"
    try {
        $di = Get-Item -LiteralPath $path -Force -ErrorAction Stop
        if (-not $di.PSIsContainer) { throw 'Not a directory.' }
        if (($di.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Directory is a reparse point; skipped.' }
        $count = 0
        foreach ($itemPath in [IO.Directory]::EnumerateFileSystemEntries($path)) {
            if ($count -ge 100) { Note 'Inventory truncated at 100 entries; remaining entries not enumerated.'; break }
            $count++
            try {
                $item = Get-Item -LiteralPath $itemPath -Force -ErrorAction Stop
                $kind = if ($item.PSIsContainer) { 'DIR' } else { 'FILE' }
                $size = if ($item.PSIsContainer) { '-' } else { [string]$item.Length }
                $rp = (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)
                Note ("  {0} name={1}; bytes={2}; modified_utc={3}; reparse={4}" -f $kind, (Safe $item.Name), $size, $item.LastWriteTimeUtc.ToString('o'), $rp)
            } catch { Note ('  Entry metadata unavailable: ' + (Safe $_.Exception.Message)) }
        }
        Note "Entries reported: $count (enumeration order, not sorted). No child contents read."
    } catch { Note ('Inventory unavailable: ' + (Safe $_.Exception.Message)) }
}
function Scan-Binary([string]$label, [string]$path) {
    Note "--- $label ---"
    Note "Path: $path"
    try {
        $item = Get-Item -LiteralPath $path -Force -ErrorAction Stop
        if ($item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'Not a regular non-reparse file.' }
        if ($item.Length -gt 268435456) { throw "File exceeds 256 MiB scan limit: $($item.Length) bytes." }
        Note "Size before: $($item.Length)"
        $before = Sha $path
        Note "SHA-256 before scan: $before"
        $terms = @('hodmods.json','hodmod.json','loader_data','modloader','hodmods','.hodmod','harmonyrecomp.exe','dxgi.chain.dll','PyInstaller','_MEIPASS')
        $patterns = New-Object 'System.Collections.Generic.List[object]'
        foreach ($term in $terms) {
            $patterns.Add([pscustomobject]@{ Term=$term; Encoding='ASCII'; Needle=$term; Count=0; Last=[long]-1 })
            $wide = ($term.ToCharArray() | ForEach-Object { [string]$_ + [char]0 }) -join ''
            $patterns.Add([pscustomobject]@{ Term=$term; Encoding='UTF16LE-ASCII'; Needle=$wide; Count=0; Last=[long]-1 })
        }
        $latin = [Text.Encoding]::GetEncoding(28591)
        $fs = [IO.File]::Open($path, [IO.FileMode]::Open, [IO.FileAccess]::Read, ([IO.FileShare]::ReadWrite -bor [IO.FileShare]::Delete))
        try {
            $buffer = New-Object byte[] (4 * 1024 * 1024)
            [byte[]]$tail = @()
            [long]$readTotal = 0
            while (($n = $fs.Read($buffer, 0, $buffer.Length)) -gt 0) {
                if (($readTotal + $n) -gt 268435456) { throw 'File grew past 256 MiB during scan.' }
                $window = New-Object byte[] ($tail.Length + $n)
                if ($tail.Length) { [Array]::Copy($tail, 0, $window, 0, $tail.Length) }
                [Array]::Copy($buffer, 0, $window, $tail.Length, $n)
                $text = $latin.GetString($window)
                [long]$windowStart = $readTotal - $tail.Length
                foreach ($p in $patterns) {
                    if ($p.Count -ge 4) { continue }
                    $start = 0
                    while ($start -lt $text.Length -and $p.Count -lt 4) {
                        $i = $text.IndexOf($p.Needle, $start, [StringComparison]::OrdinalIgnoreCase)
                        if ($i -lt 0) { break }
                        [long]$offset = $windowStart + $i
                        if ($offset -gt $p.Last) {
                            $left = [Math]::Max(0, $i - 48)
                            $end = [Math]::Min($text.Length, $i + $p.Needle.Length + 48)
                            $context = $text.Substring($left, $end - $left)
                            if ($p.Encoding -eq 'UTF16LE-ASCII') { $context = $context.Replace([string][char]0, '') }
                            Note ("  HIT term={0}; encoding={1}; file_offset=0x{2:X}; context={3}" -f $p.Term, $p.Encoding, $offset, (Safe $context))
                            $p.Count++; $p.Last = $offset
                        }
                        $start = $i + 1
                    }
                }
                $readTotal += $n
                $keep = [Math]::Min(256, $window.Length)
                $tail = New-Object byte[] $keep
                [Array]::Copy($window, $window.Length - $keep, $tail, 0, $keep)
            }
            Note "Bytes scanned: $readTotal"
        } finally { $fs.Dispose() }
        foreach ($p in $patterns) { Note ("  Summary term={0}; encoding={1}; reported={2}{3}" -f $p.Term, $p.Encoding, $p.Count, $(if ($p.Count -ge 4) { ' (cap reached; further matches not counted)' } else { '' })) }
        $after = Sha $path
        Note "SHA-256 after scan: $after; matches before: $($before -ceq $after)"
        if ($before -cne $after) { Note 'WARNING: file changed during scan; offsets and results are unreliable.' }
    } catch { Note ('Binary scan incomplete: ' + (Safe $_.Exception.Message)) }
}
try {
    Note 'STATIC READ-ONLY LOADER BACKEND CLUE INVENTORY. Writes only this new Research report.'
    Note 'Reads two installed executable files as bytes; lists direct metadata only in loader_data and built. Does not execute them, load DLLs, or read save contents.'
    Note 'Report can contain installation paths, filenames and short executable string excerpts; review before sharing.'
    Note 'Binary substring hits are leads only, not proof of executed paths, selected packages, loader authority, or activation. Packed/compressed content can hide strings; no hit does not imply absence.'
    Note 'Offsets are byte offsets in disk files, not memory addresses. Matching hashes are non-atomic snapshots; immediate directory enumeration is capped and unsorted.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Research: $research"
    Note "Game root: $root"
    if ($PSCommandPath) { Note "Script SHA-256: $(Sha $PSCommandPath)" }
    $running = @(Get-Process -Name 'harmonyrecomp', 'hodtools', 'HoD Tools' -ErrorAction SilentlyContinue)
    if ($running.Count -gt 0) {
        foreach ($p in $running) { Note "Selected process observed: $($p.ProcessName) PID $($p.Id)" }
        throw 'Close the game and HoD Tools before this static inventory.'
    }
    Note 'No selected process names observed; not a comprehensive process check.'
    Inventory $loader 'Loader data immediate metadata'
    Inventory (Join-Path $loader 'built') 'Built output root immediate metadata'
    Scan-Binary 'Tools backend' (Join-Path $tools 'hodtools.exe')
    Scan-Binary 'Tools launcher' (Join-Path $root 'HoD Editor\HoD Tools.exe')
} catch { Note ('INVENTORY INCOMPLETE: ' + (Safe $_.Exception.Message)) }
Note 'No package-selection, game-session association or native-plugin authorization is established by this report.'
try {
    $out = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    try {
        $writer = New-Object IO.StreamWriter($out, (New-Object Text.UTF8Encoding($false)))
        try { foreach ($line in $lines) { $writer.WriteLine($line) } } finally { $writer.Dispose() }
    } finally { $out.Dispose() }
    Write-Host "Report: $report"
} catch { Write-Host "Could not save report: $($_.Exception.Message)"; exit 1 }
