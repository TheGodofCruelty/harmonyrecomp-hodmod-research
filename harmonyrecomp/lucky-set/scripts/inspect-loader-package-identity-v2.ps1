# READ-ONLY INPUT AUDIT; writes one uniquely named report in the existing Research folder.
# Does not launch the game/loader, load plugins, extract packages or modify installation files.
$ErrorActionPreference = 'Stop'
$location = Get-Location
if ($location.Provider.Name -ne 'FileSystem') { throw 'Run from the existing Research filesystem folder.' }
$research = $location.ProviderPath
if ((Split-Path -Leaf $research) -cne 'Research') { throw 'Run from the existing Research folder.' }
$root = Split-Path -Parent $research
if (-not $root) { throw 'Cannot resolve the game root as the parent of Research.' }
$loaderDir = Join-Path $root 'HoD Editor\HoD Editor Files\tools\modloader'
$state = Join-Path $loaderDir 'loader_data\hodmods.json'
$report = Join-Path $research ('loader-package-identity-' + [guid]::NewGuid().ToString('N') + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Hash-Bytes([byte[]] $bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '') }
    finally { $sha.Dispose() }
}
function Read-Limited([string] $path, [long] $limit) {
    $fs = [IO.File]::Open($path, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::ReadWrite -bor [IO.FileShare]::Delete)
    try {
        if ($fs.Length -gt $limit) { throw "File exceeds $limit bytes." }
        $ms = New-Object IO.MemoryStream
        try {
            $buffer = New-Object byte[] 8192
            while (($n = $fs.Read($buffer, 0, $buffer.Length)) -gt 0) {
                if (($ms.Length + $n) -gt $limit) { throw "Read exceeds $limit bytes." }
                $ms.Write($buffer, 0, $n)
            }
            return ,$ms.ToArray()
        } finally { $ms.Dispose() }
    } finally { $fs.Dispose() }
}
function Get-ExactProperty($obj, [string] $name) {
    if ($null -eq $obj) { return $null }
    foreach ($p in $obj.PSObject.Properties) { if ($p.Name -ceq $name) { return $p } }
    return $null
}
function Safe-Text($value) {
    if ($null -eq $value) { return '<absent>' }
    $s = [string]$value
    $s = [regex]::Replace($s, '[\x00-\x1f\x7f]', '?')
    if ($s.Length -gt 120) { return $s.Substring(0, 120) + '...' }
    return $s
}
function Sha-File([string] $path) { return (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash }
Note 'READ-ONLY INPUT AUDIT. Writes only this report; does not start or load the game, loader or plugins.'
Note 'Candidate observations are not permission to execute native code and do not prove active package identity or runtime state.'
Note 'JSON parser is observational, not a strict duplicate-key/security validator; hashes and directory scans are not atomic.'
Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
Note "Research: $research"
Note "Game root: $root"
Note "Loader candidate directory: $loaderDir"
Note "State candidate: $state"
if ($PSCommandPath) { try { Note "Script SHA-256: $(Sha-File $PSCommandPath)" } catch { Note "Script hash unavailable: $($_.Exception.Message)" } }
try {
    $running = @(Get-Process -Name 'harmonyrecomp', 'hodtools', 'HoD Tools' -ErrorAction SilentlyContinue)
    if ($running.Count -gt 0) {
        foreach ($p in $running) { Note "Selected process observed: $($p.ProcessName) PID $($p.Id)" }
        throw 'Close the game and HoD Tools and repeat the audit for a less ambiguous snapshot.'
    }
    Note 'No selected process names observed; not a comprehensive process or offline-state check.'
    foreach ($item in @(
        @{ Name='game'; Path=(Join-Path $root 'harmonyrecomp.exe') },
        @{ Name='proxy'; Path=(Join-Path $root 'dxgi.dll') },
        @{ Name='tools launcher'; Path=(Join-Path $root 'HoD Editor\HoD Tools.exe') },
        @{ Name='tools backend'; Path=(Join-Path $root 'HoD Editor\HoD Editor Files\tools\hodtools.exe') }
    )) {
        try { Note "$($item.Name) path: $($item.Path); SHA-256: $(Sha-File $item.Path)" }
        catch { Note "$($item.Name) unavailable: $($_.Exception.Message)" }
    }
    $chain = Join-Path $root 'dxgi.chain.dll'
    Note "Game-root chain candidate exists at snapshot: $(Test-Path -LiteralPath $chain)"
    if (-not (Test-Path -LiteralPath $loaderDir -PathType Container)) { throw 'Historical loader directory not found; no alternate paths guessed.' }
    Note '--- Loader state candidate ---'
    try {
        $bytes = Read-Limited $state 1048576
        $hash = Hash-Bytes $bytes
        Note "State bytes: $($bytes.Length); SHA-256 of bytes read: $hash"
        $text = [Text.Encoding]::UTF8.GetString($bytes).TrimStart([char]0xFEFF)
        $stateObject = ConvertFrom-Json -InputObject $text -ErrorAction Stop
        foreach ($id in @('lucky-armor-nathan-test', 'policy-code-retry-e35951580be5', 'policy-memory-d670acbcdb55')) {
            $prop = Get-ExactProperty $stateObject $id
            if ($null -eq $prop) { Note "State entry $id : absent"; continue }
            $enabled = Get-ExactProperty $prop.Value 'enabled'
            $order = Get-ExactProperty $prop.Value 'order'
            $enabledText = if ($null -eq $enabled) { '<absent>' } else { (Safe-Text $enabled.Value) + ' (' + $(if ($null -eq $enabled.Value) { 'null' } else { $enabled.Value.GetType().Name }) + ')' }
            $orderText = if ($null -eq $order) { '<absent>' } else { Safe-Text $order.Value }
            Note "State entry $id : enabled=$enabledText; order=$orderText"
        }
        try { Note "State SHA-256 after read: $(Sha-File $state)" } catch { Note "State after-read hash unavailable: $($_.Exception.Message)" }
    } catch { Note "State unavailable or not parsed: $($_.Exception.Message)" }
    Note '--- Bounded package candidate scan ---'
    Note 'Scan root is the historical modloader directory only; depth <= 5, <= 2048 directories, <= 128 .hodmod files; reparse-point subdirectories skipped.'
    Note 'Every matching archive is reported; only an exact single root hodmod.json is inspected, without extracting files.'
    # ZipArchive and ZipArchiveMode are defined in System.IO.Compression.
    Add-Type -AssemblyName System.IO.Compression -ErrorAction Stop
    if (-not ('System.IO.Compression.ZipArchive' -as [type]) -or -not ('System.IO.Compression.ZipArchiveMode' -as [type])) { throw 'Required ZIP types are unavailable after loading System.IO.Compression.' }
    Note "ZIP assembly: $([IO.Compression.ZipArchive].Assembly.FullName)"
    $queue = New-Object 'System.Collections.Generic.Queue[object]'
    $queue.Enqueue([pscustomobject]@{ Path=$loaderDir; Depth=0 })
    $dirCount=0; $fileCount=0; $skipped=0; $packageInspected=0; $packageIncomplete=0; $truncated=$false
    while ($queue.Count -gt 0) {
        if ($dirCount -ge 2048 -or $fileCount -ge 128) { $truncated=$true; break }
        $entry = $queue.Dequeue(); $dirCount++
        try {
            foreach ($file in [IO.Directory]::EnumerateFiles($entry.Path, '*.hodmod')) {
                if ($fileCount -ge 128) { $truncated=$true; break }
                $fileCount++
                Note "Candidate package: $file"
                try {
                    $item = Get-Item -LiteralPath $file -Force -ErrorAction Stop
                    if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { $packageIncomplete++; Note '  Skipped reparse-point file.'; continue }
                    if ($item.Length -gt 67108864) { $packageIncomplete++; Note "  Skipped archive over 64 MiB: $($item.Length) bytes."; continue }
                    $hashBefore = Sha-File $file
                    Note "  File size: $($item.Length); SHA-256 before manifest read: $hashBefore"
                    $fs = [IO.File]::Open($file, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::ReadWrite -bor [IO.FileShare]::Delete)
                    try {
                        $zip = New-Object IO.Compression.ZipArchive($fs, [IO.Compression.ZipArchiveMode]::Read, $true)
                        try {
                            if ($zip.Entries.Count -gt 64) { throw 'Archive has more than 64 entries; manifest not read.' }
                            $matches = @($zip.Entries | Where-Object { $_.FullName -ceq 'hodmod.json' })
                            if ($matches.Count -ne 1) { throw "Expected one exact root hodmod.json; found $($matches.Count)." }
                            $manifest = $matches[0]
                            if ($manifest.Length -gt 262144) { throw 'Manifest exceeds 256 KiB.' }
                            $stream = $manifest.Open(); $mem = New-Object IO.MemoryStream
                            try {
                                $buffer = New-Object byte[] 8192
                                while (($n = $stream.Read($buffer,0,$buffer.Length)) -gt 0) {
                                    if (($mem.Length + $n) -gt 262144) { throw 'Decompressed manifest exceeds 256 KiB.' }
                                    $mem.Write($buffer,0,$n)
                                }
                                $manifestBytes = $mem.ToArray()
                            } finally { $stream.Dispose(); $mem.Dispose() }
                            Note "  Manifest bytes: $($manifestBytes.Length); SHA-256: $(Hash-Bytes $manifestBytes)"
                            $jsonText = [Text.Encoding]::UTF8.GetString($manifestBytes).TrimStart([char]0xFEFF)
                            $manifestObject = ConvertFrom-Json -InputObject $jsonText -ErrorAction Stop
                            foreach ($key in @('format','format_version','id','version','title')) {
                                $value = Get-ExactProperty $manifestObject $key
                                if ($null -eq $value) { Note "  Manifest $key : <absent>" }
                                else { Note "  Manifest $key : $(Safe-Text $value.Value)" }
                            }
                        } finally { $zip.Dispose() }
                    } finally { $fs.Dispose() }
                    $hashAfter = Sha-File $file
                    Note "  Package SHA-256 after manifest read: $hashAfter; matches before: $($hashAfter -eq $hashBefore)"
                    if ($hashAfter -eq $hashBefore) { $packageInspected++ } else { $packageIncomplete++; Note '  Package changed during inspection; result is incomplete.' }
                } catch { $packageIncomplete++; Note "  Package inspection incomplete: $($_.Exception.Message)" }
            }
        } catch { $skipped++; Note "Directory file enumeration failed: $($entry.Path) : $($_.Exception.Message)" }
        if ($entry.Depth -lt 5) {
            try {
                foreach ($sub in [IO.Directory]::EnumerateDirectories($entry.Path)) {
                    try {
                        $info = Get-Item -LiteralPath $sub -Force -ErrorAction Stop
                        if (($info.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { $skipped++; continue }
                        if (($queue.Count + $dirCount) -ge 2048) { $truncated=$true; break }
                        $queue.Enqueue([pscustomobject]@{ Path=$sub; Depth=($entry.Depth + 1) })
                    } catch { $skipped++; Note "Subdirectory unavailable: $sub : $($_.Exception.Message)" }
                }
            } catch { $skipped++; Note "Directory enumeration failed: $($entry.Path) : $($_.Exception.Message)" }
        } else { Note "Depth limit reached at: $($entry.Path)" }
    }
    Note "Scan summary: directories=$dirCount; package candidates=$fileCount; package inspections with matching hashes=$packageInspected; package inspections incomplete=$packageIncomplete; directory skips/errors=$skipped; cap reached=$truncated; depth-limit directories are not searched further."
} catch { Note "AUDIT INCOMPLETE: $($_.Exception.Message)" }
Note 'A matching ID and stable read hashes do not establish which package the loader used, install success, runtime activation, or native plugin authorization.'
try {
    $out = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    try {
        $writer = New-Object IO.StreamWriter($out, (New-Object Text.UTF8Encoding($false)))
        try { foreach ($line in $lines) { $writer.WriteLine($line) } } finally { $writer.Dispose() }
    } finally { $out.Dispose() }
    Write-Host "Report: $report"
} catch { Write-Host "Could not save report: $($_.Exception.Message)"; exit 1 }
