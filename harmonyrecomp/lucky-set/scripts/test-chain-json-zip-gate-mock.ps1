# Isolated synthetic JSON/ZIP/identity control. Run from the existing Research folder.
$ErrorActionPreference = 'Stop'
$loc = Get-Location
if ($loc.Provider.Name -ne 'FileSystem' -or (Split-Path -Leaf $loc.ProviderPath) -cne 'Research') {
    throw 'Run this script from the existing Research folder.'
}
$report = Join-Path $loc.ProviderPath ('chain-json-zip-gate-mock-' + [guid]::NewGuid().ToString('N') + '.txt')
$log = New-Object 'System.Collections.Generic.List[string]'
$script:checks = 0
$script:failures = 0
function Note([string]$s) { $log.Add($s); Write-Host $s }
function HashBytes([byte[]]$b) {
    $h = [System.Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($h.ComputeHash($b))).Replace('-', '') }
    finally { $h.Dispose() }
}
function Utf8([string]$s) { return ,([Text.Encoding]::UTF8.GetBytes($s)) }
function New-Entry([string]$name, [byte[]]$bytes) { return [pscustomobject]@{ Name=$name; Bytes=$bytes } }
function New-Zip($entries) {
    $mem = [IO.MemoryStream]::new()
    try {
        $zip = [IO.Compression.ZipArchive]::new($mem, [IO.Compression.ZipArchiveMode]::Create, $true)
        try {
            foreach ($item in $entries) {
                $entry = $zip.CreateEntry($item.Name)
                $stream = $entry.Open()
                try { $stream.Write($item.Bytes, 0, $item.Bytes.Length) }
                finally { $stream.Dispose() }
            }
        } finally { $zip.Dispose() }
        return ,($mem.ToArray())
    } finally { $mem.Dispose() }
}
# A deliberately restrictive JSON scanner. It validates grammar and duplicate keys
# before ConvertFrom-Json is used. Property names must be unescaped ASCII identifiers.
# This is a test subset, not the real loader's JSON parser.
function Skip-JSpace {
    while ($script:JPos -lt $script:JText.Length) {
        $c = $script:JText[$script:JPos]
        if ($c -eq ' ' -or $c -eq "`t" -or $c -eq "`r" -or $c -eq "`n") { $script:JPos++ }
        else { break }
    }
}
function Read-JString {
    $remaining = $script:JText.Substring($script:JPos)
    $match = [regex]::Match($remaining, '^"(?:[^"\\\x00-\x1F]|\\["\\/bfnrt]|\\u[0-9a-fA-F]{4})*"')
    if (-not $match.Success) { throw 'JSON_INVALID' }
    $script:JPos += $match.Length
    return $match.Value
}
function Read-JValue([int]$depth) {
    if ($depth -gt 16) { throw 'JSON_DEPTH' }
    Skip-JSpace
    if ($script:JPos -ge $script:JText.Length) { throw 'JSON_INVALID' }
    $ch = $script:JText[$script:JPos]
    if ($ch -eq '{') {
        $script:JPos++
        $keys = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
        Skip-JSpace
        if ($script:JPos -lt $script:JText.Length -and $script:JText[$script:JPos] -eq '}') { $script:JPos++; return }
        while ($true) {
            Skip-JSpace
            $keyToken = Read-JString
            if ($keyToken -cnotmatch '^"[A-Za-z0-9_-]+"$') { throw 'JSON_KEY_SUBSET' }
            $key = $keyToken.Substring(1, $keyToken.Length - 2)
            if (-not $keys.Add($key)) { throw 'JSON_DUPLICATE_KEY' }
            Skip-JSpace
            if ($script:JPos -ge $script:JText.Length -or $script:JText[$script:JPos] -ne ':') { throw 'JSON_INVALID' }
            $script:JPos++
            Read-JValue ($depth + 1)
            Skip-JSpace
            if ($script:JPos -ge $script:JText.Length) { throw 'JSON_INVALID' }
            $next = $script:JText[$script:JPos]; $script:JPos++
            if ($next -eq '}') { return }
            if ($next -ne ',') { throw 'JSON_INVALID' }
        }
    }
    if ($ch -eq '[') {
        $script:JPos++
        Skip-JSpace
        if ($script:JPos -lt $script:JText.Length -and $script:JText[$script:JPos] -eq ']') { $script:JPos++; return }
        while ($true) {
            Read-JValue ($depth + 1)
            Skip-JSpace
            if ($script:JPos -ge $script:JText.Length) { throw 'JSON_INVALID' }
            $next = $script:JText[$script:JPos]; $script:JPos++
            if ($next -eq ']') { return }
            if ($next -ne ',') { throw 'JSON_INVALID' }
        }
    }
    if ($ch -eq '"') { $null = Read-JString; return }
    $remaining = $script:JText.Substring($script:JPos)
    $match = [regex]::Match($remaining, '^(?:true|false|null|-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?)')
    if (-not $match.Success) { throw 'JSON_INVALID' }
    $script:JPos += $match.Length
}
function Read-StrictJson([byte[]]$bytes) {
    if ($bytes.Length -gt 4096) { throw 'JSON_SIZE' }
    try { $script:JText = [Text.UTF8Encoding]::new($false, $true).GetString($bytes) }
    catch { throw 'JSON_INVALID_UTF8' }
    $script:JPos = 0
    Read-JValue 0
    Skip-JSpace
    if ($script:JPos -ne $script:JText.Length) { throw 'JSON_INVALID' }
    try { $value = ConvertFrom-Json -InputObject $script:JText -ErrorAction Stop }
    catch { throw 'JSON_CONVERSION' }
    return $value
}
function Read-ZipEntries([byte[]]$bytes) {
    if ($bytes.Length -gt 65536) { throw 'ZIP_SIZE' }
    $memory = [IO.MemoryStream]::new($bytes, $false)
    try {
        try { $zip = [IO.Compression.ZipArchive]::new($memory, [IO.Compression.ZipArchiveMode]::Read, $true) }
        catch { throw 'ZIP_INVALID' }
        try {
            try { $count = $zip.Entries.Count } catch { throw 'ZIP_INVALID' }
            if ($count -gt 8) { throw 'ZIP_ENTRY_COUNT' }
            $seen = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
            $found = [Collections.Generic.Dictionary[string,byte[]]]::new([StringComparer]::Ordinal)
            $total = 0
            foreach ($entry in $zip.Entries) {
                $name = $entry.FullName
                if ($name -cne 'hodmod.json' -and $name -cnotmatch '^files/[A-Za-z0-9_.-]+(?:/[A-Za-z0-9_.-]+)*$') { throw 'ZIP_PATH' }
                foreach ($part in ($name -split '/')) { if ($part -eq '.' -or $part -eq '..') { throw 'ZIP_PATH' } }
                if (-not $seen.Add($name)) { throw 'ZIP_DUPLICATE_PATH' }
                if ($entry.Length -gt 4096) { throw 'ZIP_ENTRY_SIZE' }
                $total += $entry.Length
                if ($total -gt 8192) { throw 'ZIP_TOTAL_SIZE' }
                $inputStream = $entry.Open()
                $outStream = [IO.MemoryStream]::new()
                try {
                    $buffer = New-Object byte[] 1024
                    while (($n = $inputStream.Read($buffer, 0, $buffer.Length)) -gt 0) {
                        if (($outStream.Length + $n) -gt 4096) { throw 'ZIP_ENTRY_SIZE' }
                        $outStream.Write($buffer, 0, $n)
                    }
                    if ($outStream.Length -ne $entry.Length) { throw 'ZIP_INVALID' }
                    $found[$name] = $outStream.ToArray()
                } finally { $outStream.Dispose(); $inputStream.Dispose() }
            }
            if (-not $found.ContainsKey('hodmod.json') -or -not $found.ContainsKey('files/payload.bin')) { throw 'ZIP_REQUIRED' }
            return ,$found
        } finally { $zip.Dispose() }
    } finally { $memory.Dispose() }
}
function New-Fixture {
    $manifest = '{"format":"hodmod","format_version":1,"id":"synthetic-mod","version":1}'
    $state = '{"session":"synthetic-session-001","mods":[{"id":"synthetic-mod","enabled":true}]}'
    return [pscustomobject]@{
        Entries=@((New-Entry 'hodmod.json' (Utf8 $manifest)), (New-Entry 'files/payload.bin' (Utf8 'inert synthetic payload')))
        State=$state; OverrideZip=$null; Zip=$null; Registration=$null; Consent=$null
    }
}
function Prepare-Fixture($f) {
    if ($null -ne $f.OverrideZip) { $f.Zip = $f.OverrideZip }
    else { $f.Zip = New-Zip $f.Entries }
    $packageHash = HashBytes $f.Zip
    $payloadHash = HashBytes (Utf8 'inert synthetic payload')
    $f.Registration = [pscustomobject]@{ Id='synthetic-mod'; Version=1; Api=1; PackageHash=$packageHash; PluginHash=$payloadHash }
    $f.Consent = [pscustomobject]@{ Id='synthetic-mod'; Version=1; Api=1; PackageHash=$packageHash; PluginHash=$payloadHash; Session='synthetic-session-001'; Granted=$true }
}
function Decide-Fixture($f) {
    $r = $f.Registration
    if ((HashBytes $f.Zip) -cne $r.PackageHash) { throw 'PACKAGE_HASH' }
    $entries = Read-ZipEntries $f.Zip
    $manifest = Read-StrictJson $entries['hodmod.json']
    $state = Read-StrictJson (Utf8 $f.State)
    if ($manifest.format -cne 'hodmod' -or ($manifest.format_version -isnot [int] -and $manifest.format_version -isnot [long]) -or $manifest.format_version -ne 1 -or
        $manifest.id -isnot [string] -or $manifest.id -cnotmatch '^[a-z0-9][a-z0-9-]{0,39}$' -or
        $manifest.id -cne $r.Id -or ($manifest.version -isnot [int] -and $manifest.version -isnot [long]) -or $manifest.version -ne $r.Version -or $r.Api -ne 1) { throw 'MANIFEST_IDENTITY' }
    if ($state.session -isnot [string] -or $state.session -cne 'synthetic-session-001' -or $state.mods -isnot [array]) { throw 'STATE_FORMAT' }
    $mods = @($state.mods | Where-Object { $_.id -ceq $r.Id })
    if ($mods.Count -ne 1) { throw 'STATE_COUNT' }
    if ($mods[0].enabled -isnot [bool] -or -not $mods[0].enabled) { throw 'STATE_DENIED' }
    if ((HashBytes $entries['files/payload.bin']) -cne $r.PluginHash) { throw 'PLUGIN_HASH' }
    $c = $f.Consent
    if ($c.Granted -isnot [bool] -or -not $c.Granted -or $c.Id -cne $r.Id -or $c.Version -ne $r.Version -or
        $c.Api -ne $r.Api -or $c.PackageHash -cne $r.PackageHash -or $c.PluginHash -cne $r.PluginHash -or
        $c.Session -cne $state.session) { throw 'CONSENT_DENIED' }
    return 'ALLOW'
}
function Case([string]$name, [string]$expected, [scriptblock]$setup, [scriptblock]$after) {
    $script:checks++
    try {
        $f = New-Fixture
        & $setup $f | Out-Null
        Prepare-Fixture $f
        & $after $f | Out-Null
        $actual = Decide-Fixture $f
    } catch { $actual = $_.Exception.Message }
    if ($actual -ceq $expected) { Note "PASS $name : $actual" }
    else { $script:failures++; Note "FAIL $name : expected=$expected; actual=$actual" }
}
try {
    Note 'SYNTHETIC JSON/ZIP IDENTITY CONTROL: in-memory fixtures only; no installed mod, game, loader, save or plugin read.'
    Note 'No native plugin or game is loaded. The PowerShell process loads standard .NET compression assemblies.'
    Note 'This restrictive experimental parser is not the installed loader parser and does not establish loader authority.'
    Note 'Fixture hashes and consent are synthetic assumptions; no real source, freshness, session or atomicity is verified.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Research: $($loc.ProviderPath)"
    if ($PSCommandPath) { Note "Script SHA-256: $((Get-FileHash -LiteralPath $PSCommandPath -Algorithm SHA256).Hash)" }
    Add-Type -AssemblyName System.IO.Compression
    $noop = { param($f) }
    Case 'valid fixture' 'ALLOW' $noop $noop
    Case 'disabled state' 'STATE_DENIED' { param($f) $f.State = '{"session":"synthetic-session-001","mods":[{"id":"synthetic-mod","enabled":false}]}' } $noop
    Case 'missing enabled' 'STATE_DENIED' { param($f) $f.State = '{"session":"synthetic-session-001","mods":[{"id":"synthetic-mod"}]}' } $noop
    Case 'string enabled' 'STATE_DENIED' { param($f) $f.State = '{"session":"synthetic-session-001","mods":[{"id":"synthetic-mod","enabled":"true"}]}' } $noop
    Case 'wrong session' 'STATE_FORMAT' { param($f) $f.State = '{"session":"synthetic-session-002","mods":[]}' } $noop
    Case 'duplicate state ids' 'STATE_COUNT' { param($f) $f.State = '{"session":"synthetic-session-001","mods":[{"id":"synthetic-mod","enabled":true},{"id":"synthetic-mod","enabled":true}]}' } $noop
    Case 'duplicate state keys' 'JSON_DUPLICATE_KEY' { param($f) $f.State = '{"session":"synthetic-session-001","mods":[],"mods":[]}' } $noop
    Case 'case-colliding nested keys' 'JSON_DUPLICATE_KEY' { param($f) $f.State = '{"session":"synthetic-session-001","mods":[{"id":"synthetic-mod","enabled":true,"Enabled":false}]}' } $noop
    Case 'escaped property name refused' 'JSON_KEY_SUBSET' { param($f) $f.State = '{"session":"synthetic-session-001","mo\u0064s":[]}' } $noop
    Case 'malformed JSON' 'JSON_INVALID' { param($f) $f.State = '{"session":"synthetic-session-001","mods":[],}' } $noop
    Case 'trailing JSON' 'JSON_INVALID' { param($f) $f.State = '{"session":"synthetic-session-001","mods":[]} false' } $noop
    Case 'oversized state' 'JSON_SIZE' { param($f) $f.State = ' ' * 4097 } $noop
    Case 'manifest duplicate key' 'JSON_DUPLICATE_KEY' { param($f) $f.Entries[0].Bytes = Utf8 '{"format":"hodmod","id":"a","id":"synthetic-mod"}' } $noop
    Case 'manifest wrong id' 'MANIFEST_IDENTITY' { param($f) $f.Entries[0].Bytes = Utf8 '{"format":"hodmod","format_version":1,"id":"other-mod","version":1}' } $noop
    Case 'manifest wrong format version' 'MANIFEST_IDENTITY' { param($f) $f.Entries[0].Bytes = Utf8 '{"format":"hodmod","format_version":2,"id":"synthetic-mod","version":1}' } $noop
    Case 'manifest missing version' 'MANIFEST_IDENTITY' { param($f) $f.Entries[0].Bytes = Utf8 '{"format":"hodmod","format_version":1,"id":"synthetic-mod"}' } $noop
    Case 'bad UTF8 manifest' 'JSON_INVALID_UTF8' { param($f) $f.Entries[0].Bytes = [byte[]](0xFF,0xFE) } $noop
    Case 'archive path traversal' 'ZIP_PATH' { param($f) $f.Entries += (New-Entry 'files/../escape.bin' (Utf8 'x')) } $noop
    Case 'archive absolute path' 'ZIP_PATH' { param($f) $f.Entries += (New-Entry '/files/x.bin' (Utf8 'x')) } $noop
    Case 'archive backslash path' 'ZIP_PATH' { param($f) $f.Entries += (New-Entry 'files\x.bin' (Utf8 'x')) } $noop
    Case 'duplicate archive path' 'ZIP_DUPLICATE_PATH' { param($f) $f.Entries += (New-Entry 'files/payload.bin' (Utf8 'x')) } $noop
    Case 'case-colliding archive path' 'ZIP_DUPLICATE_PATH' { param($f) $f.Entries += (New-Entry 'files/PAYLOAD.bin' (Utf8 'x')) } $noop
    Case 'missing manifest entry' 'ZIP_REQUIRED' { param($f) $f.Entries = @($f.Entries[1]) } $noop
    Case 'payload case mismatch' 'ZIP_REQUIRED' { param($f) $f.Entries[1].Name = 'files/PAYLOAD.bin' } $noop
    Case 'too many archive entries' 'ZIP_ENTRY_COUNT' { param($f) 1..7 | ForEach-Object { $f.Entries += (New-Entry "files/extra$_.bin" (Utf8 'x')) } } $noop
    Case 'oversized archive entry' 'ZIP_ENTRY_SIZE' { param($f) $f.Entries += (New-Entry 'files/large.bin' ([byte[]]::new(4097))) } $noop
    Case 'oversized archive total' 'ZIP_TOTAL_SIZE' { param($f) 1..3 | ForEach-Object { $f.Entries += (New-Entry "files/large$_.bin" ([byte[]]::new(3000))) } } $noop
    Case 'oversized archive bytes' 'ZIP_SIZE' { param($f) $f.OverrideZip = [byte[]]::new(65537) } $noop
    Case 'invalid archive' 'ZIP_INVALID' { param($f) $f.OverrideZip = Utf8 'not a zip archive' } $noop
    Case 'package hash mismatch' 'PACKAGE_HASH' $noop { param($f) $f.Registration.PackageHash = 'A' * 64 }
    Case 'payload hash mismatch' 'PLUGIN_HASH' { param($f) $f.Entries[1].Bytes = Utf8 'changed inert payload' } $noop
    Case 'revoked consent' 'CONSENT_DENIED' $noop { param($f) $f.Consent.Granted = $false }
    Case 'consent hash mismatch' 'CONSENT_DENIED' $noop { param($f) $f.Consent.PluginHash = 'A' * 64 }
    Case 'consent session mismatch' 'CONSENT_DENIED' $noop { param($f) $f.Consent.Session = 'synthetic-session-002' }
    Note "Checks: $script:checks; failures: $script:failures"
    if ($script:checks -ne 34) { $script:failures++; Note 'INCOMPLETE: expected 34 checks.' }
    elseif ($script:failures -eq 0) { Note 'ALL SYNTHETIC JSON/ZIP IDENTITY CONTROLS PASSED.' }
} catch {
    $script:failures++
    Note "TEST INCOMPLETE: $($_.Exception.Message)"
    Note "At: $($_.InvocationInfo.PositionMessage)"
}
Note 'ALLOW is a synthetic decision only; no actual mod activation, package validity or native integration is established.'
try {
    $stream = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    try {
        $writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
        try { foreach ($line in $log) { $writer.WriteLine($line) } }
        finally { $writer.Dispose() }
    } finally { $stream.Dispose() }
    Write-Host "Report: $report"
} catch { throw "Could not write report: $($_.Exception.Message)" }
if ($script:failures -ne 0) { throw 'Synthetic JSON/ZIP control failed or was incomplete; send the report.' }
