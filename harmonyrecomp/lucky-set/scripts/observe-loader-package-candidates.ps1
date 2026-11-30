# Read-only candidate inventory; writes a single uniquely named Research report.
# This does not identify a loader-selected package or authorize or load native code.
$ErrorActionPreference = 'Stop'
$location = Get-Location
if ($location.Provider.Name -ne 'FileSystem' -or (Split-Path -Leaf $location.ProviderPath) -cne 'Research') {
    throw 'Run from the existing Research folder.'
}
$research = $location.ProviderPath
$root = Split-Path -Parent $research
if (-not $root) { throw 'Cannot derive game root from Research.' }
$loader = Join-Path $root 'HoD Editor\HoD Editor Files\tools\modloader'
$directories = @(
    (Join-Path $loader 'mods'),
    (Join-Path $loader 'loader_data\hodmods')
)
$report = Join-Path $research ('loader-package-candidates-' + [guid]::NewGuid().ToString('N') + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
$candidates = New-Object 'System.Collections.Generic.List[object]'
function Note([string]$message) { $lines.Add($message); Write-Host $message }
function Safe-Text([string]$text) {
    return [regex]::Replace($text, '[\x00-\x1f\x7f]', '?')
}
function Hash-Stream([IO.Stream]$stream) {
    $stream.Position = 0
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($stream))).Replace('-', '') }
    finally { $sha.Dispose() }
}
$complete = $true
$seen = 0
Note 'READ-ONLY PACKAGE CANDIDATE INVENTORY. Writes only this new Research report.'
Note 'No game, tools, package payload, plugin or DLL is executed. No package is extracted or modified.'
Note 'Only immediate .hodmod files in two historical directories are examined; no recursion or save data.'
Note 'IDs are provisional: ConvertFrom-Json is not a strict duplicate-key or loader-policy validator.'
Note 'A single observed candidate is not a verified unique or loader-selected identity. Authorization is always out of scope.'
Note 'Files, directory lists and hashes are snapshots; they do not establish launch state, freshness or session binding.'
Note ('UTC: ' + [DateTime]::UtcNow.ToString('o'))
Note ('Research: ' + (Safe-Text $research))
Note ('Game root: ' + (Safe-Text $root))
try {
    if ($PSCommandPath) { Note ('Script SHA-256: ' + (Get-FileHash -LiteralPath $PSCommandPath -Algorithm SHA256).Hash) }
    $running = @(Get-Process -Name 'harmonyrecomp', 'hodtools', 'HoD Tools' -ErrorAction SilentlyContinue)
    if ($running.Count -gt 0) {
        foreach ($p in $running) { Note ('Selected process observed: {0} PID {1}' -f $p.ProcessName, $p.Id) }
        throw 'Close the game and HoD Tools, then retry.'
    }
    Note 'No selected process names observed; this is not a comprehensive process check.'
    Add-Type -AssemblyName System.IO.Compression -ErrorAction Stop
    if (-not ('System.IO.Compression.ZipArchive' -as [type])) { throw 'ZipArchive is unavailable.' }
    foreach ($dir in $directories) {
        Note ('--- Directory: ' + (Safe-Text $dir) + ' ---')
        try {
            $di = Get-Item -LiteralPath $dir -Force -ErrorAction Stop
            if (-not $di.PSIsContainer -or (($di.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) {
                throw 'Directory missing, not a directory, or itself a reparse point.'
            }
            # This is a bounded, nonrecursive enumeration; it is not a loader source-of-truth check.
            foreach ($path in [IO.Directory]::EnumerateFiles($dir, '*.hodmod', [IO.SearchOption]::TopDirectoryOnly)) {
                $seen++
                if ($seen -gt 128) {
                    $complete = $false
                    Note 'Package limit of 128 reached; directory inventory is incomplete.'
                    break
                }
                Note ('Candidate: ' + (Safe-Text $path))
                $fs = $null
                try {
                    $item = Get-Item -LiteralPath $path -Force -ErrorAction Stop
                    if ($item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) {
                        throw 'Candidate is not a regular non-reparse file.'
                    }
                    $fs = [IO.File]::Open($path, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::Read)
                    if ($fs.Length -gt 67108864) { throw 'Package exceeds the observer limit of 64 MiB.' }
                    $size = $fs.Length
                    $before = Hash-Stream $fs
                    $fs.Position = 0
                    $zip = New-Object IO.Compression.ZipArchive($fs, [IO.Compression.ZipArchiveMode]::Read, $true)
                    try {
                        if ($zip.Entries.Count -gt 256) { throw 'Archive exceeds the observer limit of 256 entries.' }
                        $matches = @($zip.Entries | Where-Object { $_.FullName -ieq 'hodmod.json' })
                        if ($matches.Count -ne 1 -or $matches[0].FullName -cne 'hodmod.json') {
                            throw 'Expected exactly one case-exact root hodmod.json and no case-colliding root manifest.'
                        }
                        $entry = $matches[0]
                        if ($entry.Length -gt 262144) { throw 'Manifest exceeds the observer limit of 256 KiB.' }
                        $inputStream = $entry.Open()
                        $memory = New-Object IO.MemoryStream
                        try {
                            $buffer = New-Object byte[] 8192
                            while (($n = $inputStream.Read($buffer, 0, $buffer.Length)) -gt 0) {
                                if (($memory.Length + $n) -gt 262144) { throw 'Decompressed manifest exceeds 256 KiB.' }
                                $memory.Write($buffer, 0, $n)
                            }
                            $bytes = $memory.ToArray()
                        } finally { $inputStream.Dispose(); $memory.Dispose() }
                    } finally { $zip.Dispose() }
                    $utf8 = New-Object System.Text.UTF8Encoding($false, $true)
                    $text = $utf8.GetString($bytes).TrimStart([char]0xFEFF)
                    $manifest = ConvertFrom-Json -InputObject $text -ErrorAction Stop
                    if ($null -eq $manifest -or $manifest -is [array] -or $manifest -isnot [pscustomobject]) {
                        throw 'Manifest root is not an object.'
                    }
                    $idProps = @($manifest.PSObject.Properties | Where-Object { $_.Name -ceq 'id' })
                    if ($idProps.Count -ne 1 -or $idProps[0].Value -isnot [string]) { throw 'Manifest lacks a string id.' }
                    $id = $idProps[0].Value
                    if ($id -cnotmatch '^[a-z0-9][a-z0-9-]{0,39}$') { throw 'Manifest ID is outside the conservative ASCII subset.' }
                    $after = Hash-Stream $fs
                    if ($before -cne $after) { throw 'Package hash changed during inspection.' }
                    Note ('  Size: {0}; SHA-256 before/after: {1} / {2}' -f $size, $before, $after)
                    Note ('  Provisional manifest ID: ' + $id)
                    $candidates.Add([pscustomobject]@{ ID=$id; Path=$path; Hash=$after })
                } catch {
                    $complete = $false
                    Note ('  INSPECTION INCOMPLETE: ' + (Safe-Text $_.Exception.Message))
                } finally {
                    if ($fs) { $fs.Dispose() }
                }
            }
        } catch {
            $complete = $false
            Note ('DIRECTORY INCOMPLETE: ' + (Safe-Text $_.Exception.Message))
        }
    }
} catch {
    $complete = $false
    Note ('INVENTORY INCOMPLETE: ' + (Safe-Text $_.Exception.Message))
}
Note '--- Provisional ID groups ---'
if ($candidates.Count -eq 0) { Note 'No successfully inspected candidate IDs.' }
foreach ($group in @($candidates | Group-Object -Property ID)) {
    $status = if ($group.Count -gt 1) { 'AMBIGUOUS: multiple observed candidates' } else { 'SINGLE OBSERVED CANDIDATE ONLY' }
    Note ('ID={0}; count={1}; {2}' -f $group.Name, $group.Count, $status)
    foreach ($candidate in $group.Group) {
        Note ('  SHA-256={0}; path={1}' -f $candidate.Hash, (Safe-Text $candidate.Path))
    }
}
Note ('Candidates encountered: {0}; inspections with matching hashes: {1}; bounded inventory complete: {2}' -f $seen, $candidates.Count, $complete)
Note 'Even a complete bounded inventory is not global: unsearched paths, non-atomic changes and duplicate JSON keys remain possible.'
Note 'Loader-selected identity: UNKNOWN. Native-plugin authorization: NOT IMPLEMENTED; no plugin loading performed.'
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
if (-not $complete) { exit 1 }
