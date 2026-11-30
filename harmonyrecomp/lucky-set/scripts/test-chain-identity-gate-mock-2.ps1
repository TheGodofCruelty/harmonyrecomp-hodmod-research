# Synthetic identity-gate control only. Run from the existing Research folder.
# Inputs are created in memory. No real state, packages, game files or DLLs are read.
$ErrorActionPreference = 'Stop'
$location = Get-Location
if ($location.Provider.Name -ne 'FileSystem') { throw 'Run from the existing Research filesystem folder.' }
$research = $location.ProviderPath
if ((Split-Path -Leaf $research) -cne 'Research') { throw 'Run from the existing Research folder.' }
$root = Split-Path -Parent $research
if (-not $root) { throw 'Cannot resolve the game root as the parent of Research.' }
$report = Join-Path $research ('chain-identity-gate-mock-' + [guid]::NewGuid().ToString('N') + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
$script:failures = 0
$script:checks = 0
function Note([string] $message) { $lines.Add($message); Write-Host $message }
function Digest([byte[]] $bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '') }
    finally { $sha.Dispose() }
}
function Bytes([string] $text) { return ,([Text.Encoding]::UTF8.GetBytes($text)) }
function New-Fixture {
    $packageBytes = Bytes 'synthetic package payload version one'
    $pluginBytes = Bytes 'synthetic plugin payload version one - not executable'
    $packageHash = Digest $packageBytes
    $pluginHash = Digest $pluginBytes
    $id = 'synthetic-mod'
    $session = 'synthetic-session-001'
    return [pscustomobject]@{
        Supported = $true; Fresh = $true; Session = $session
        Registrations = @([pscustomobject]@{ Id=$id; Version=1; Api=1; PackageHash=$packageHash; PluginHash=$pluginHash })
        Packages = @([pscustomobject]@{ Id=$id; Version=1; Bytes=$packageBytes })
        Plugins = @([pscustomobject]@{ Id=$id; Bytes=$pluginBytes })
        States = @([pscustomobject]@{ Id=$id; Enabled=$true; Session=$session })
        Consents = @([pscustomobject]@{ Id=$id; Version=1; Api=1; PackageHash=$packageHash; PluginHash=$pluginHash; Session=$session; Granted=$true })
    }
}
# This consumes already-structured synthetic records, NOT JSON, ZIPs, paths or loader APIs.
# Supported/Fresh are supplied fixture assertions, not proof of real provenance.
function Decision($f, [string] $id) {
    if ($id -cnotmatch '^[a-z0-9][a-z0-9-]{0,39}$') { return 'BAD_ID' }
    if (($f.Supported -isnot [bool]) -or ($f.Fresh -isnot [bool]) -or
        (-not $f.Supported) -or (-not $f.Fresh) -or
        ($f.Session -isnot [string]) -or ($f.Session -cnotmatch '^synthetic-session-[0-9]{3}$')) { return 'SOURCE_OR_SESSION' }
    $regs = @($f.Registrations | Where-Object { $_.Id -ceq $id })
    if ($regs.Count -ne 1) { return 'REGISTRATION_COUNT' }
    $r = $regs[0]
    if (($r.Version -isnot [int]) -or ($r.Version -ne 1) -or
        ($r.Api -isnot [int]) -or ($r.Api -ne 1) -or
        ($r.PackageHash -isnot [string]) -or ($r.PackageHash -cnotmatch '^[0-9A-F]{64}$') -or
        ($r.PluginHash -isnot [string]) -or ($r.PluginHash -cnotmatch '^[0-9A-F]{64}$')) { return 'BAD_REGISTRATION' }
    $states = @($f.States | Where-Object { $_.Id -ceq $id })
    if ($states.Count -ne 1) { return 'STATE_COUNT' }
    $state = $states[0]
    if (($state.Enabled -isnot [bool]) -or (-not $state.Enabled) -or
        ($state.Session -isnot [string]) -or ($state.Session -cne $f.Session)) { return 'STATE_DENIED' }
    $packages = @($f.Packages | Where-Object { $_.Id -ceq $id })
    if ($packages.Count -ne 1) { return 'PACKAGE_COUNT' }
    $p = $packages[0]
    if (($p.Version -isnot [int]) -or ($p.Version -ne $r.Version) -or ($p.Bytes -isnot [byte[]])) { return 'PACKAGE_IDENTITY' }
    if ((Digest $p.Bytes) -cne $r.PackageHash) { return 'PACKAGE_HASH' }
    $plugins = @($f.Plugins | Where-Object { $_.Id -ceq $id })
    if ($plugins.Count -ne 1) { return 'PLUGIN_COUNT' }
    if ($plugins[0].Bytes -isnot [byte[]]) { return 'PLUGIN_IDENTITY' }
    if ((Digest $plugins[0].Bytes) -cne $r.PluginHash) { return 'PLUGIN_HASH' }
    $consents = @($f.Consents | Where-Object { $_.Id -ceq $id })
    if ($consents.Count -ne 1) { return 'CONSENT_COUNT' }
    $c = $consents[0]
    if (($c.Granted -isnot [bool]) -or (-not $c.Granted) -or
        ($c.Version -isnot [int]) -or ($c.Version -ne $r.Version) -or
        ($c.Api -isnot [int]) -or ($c.Api -ne $r.Api) -or
        ($c.PackageHash -isnot [string]) -or ($c.PackageHash -cne $r.PackageHash) -or
        ($c.PluginHash -isnot [string]) -or ($c.PluginHash -cne $r.PluginHash) -or
        ($c.Session -isnot [string]) -or ($c.Session -cne $f.Session)) { return 'CONSENT_DENIED' }
    return 'ALLOW'
}
function Check([string] $name, [string] $actual, [string] $expected) {
    $script:checks++
    if ($actual -ceq $expected) { Note "PASS $name : $actual" }
    else { $script:failures++; Note "FAIL $name : expected=$expected; actual=$actual" }
}
function Case([string] $name, [string] $expected, [scriptblock] $change) {
    $f = New-Fixture
    & $change $f
    Check $name (Decision $f 'synthetic-mod') $expected
}
try {
    Note 'SYNTHETIC IN-MEMORY IDENTITY CONTROL: no package archives, JSON parsing, native code loading or game integration.'
    Note 'This runs PowerShell code as the current user; Research is not a security sandbox.'
    Note 'No real loader state, mods, game files, chain, process memory or saves are accessed.'
    Note 'Synthetic source/freshness assertions are assumed inputs, not independently validated authority.'
    Note 'Tests are single-threaded; rechecks and any future use are not atomic.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Research: $research"
    Note "Game root derived but not inspected: $root"
    if ($PSCommandPath) { Note "Script SHA-256: $((Get-FileHash -LiteralPath $PSCommandPath -Algorithm SHA256).Hash)" }
    Case 'matching identity and consent' 'ALLOW' { param($f) }
    Case 'unsupported source' 'SOURCE_OR_SESSION' { param($f) $f.Supported = $false }
    Case 'stale source' 'SOURCE_OR_SESSION' { param($f) $f.Fresh = $false }
    Case 'malformed freshness flag' 'SOURCE_OR_SESSION' { param($f) $f.Fresh = 'true' }
    Case 'missing registration' 'REGISTRATION_COUNT' { param($f) $f.Registrations = @() }
    Case 'duplicate registration' 'REGISTRATION_COUNT' { param($f) $f.Registrations += $f.Registrations[0] }
    Case 'unknown API version' 'BAD_REGISTRATION' { param($f) $f.Registrations[0].Api = 2 }
    Case 'invalid registration hash' 'BAD_REGISTRATION' { param($f) $f.Registrations[0].PluginHash = 'not-a-hash' }
    Case 'missing state' 'STATE_COUNT' { param($f) $f.States = @() }
    Case 'duplicate state records' 'STATE_COUNT' { param($f) $f.States += $f.States[0] }
    Case 'disabled state' 'STATE_DENIED' { param($f) $f.States[0].Enabled = $false }
    Case 'absent enabled value' 'STATE_DENIED' { param($f) $f.States[0].Enabled = $null }
    Case 'mistyped enabled value' 'STATE_DENIED' { param($f) $f.States[0].Enabled = 'true' }
    Case 'state from another session' 'STATE_DENIED' { param($f) $f.States[0].Session = 'synthetic-session-002' }
    Case 'missing package' 'PACKAGE_COUNT' { param($f) $f.Packages = @() }
    Case 'duplicate package ID' 'PACKAGE_COUNT' { param($f) $f.Packages += $f.Packages[0] }
    Case 'package version mismatch' 'PACKAGE_IDENTITY' { param($f) $f.Packages[0].Version = 2 }
    Case 'changed package bytes' 'PACKAGE_HASH' { param($f) $f.Packages[0].Bytes = Bytes 'different package bytes' }
    Case 'missing plugin' 'PLUGIN_COUNT' { param($f) $f.Plugins = @() }
    Case 'duplicate plugin ID' 'PLUGIN_COUNT' { param($f) $f.Plugins += $f.Plugins[0] }
    Case 'changed plugin bytes' 'PLUGIN_HASH' { param($f) $f.Plugins[0].Bytes = Bytes 'different plugin bytes' }
    Case 'missing consent' 'CONSENT_COUNT' { param($f) $f.Consents = @() }
    Case 'duplicate consent' 'CONSENT_COUNT' { param($f) $f.Consents += $f.Consents[0] }
    Case 'revoked consent' 'CONSENT_DENIED' { param($f) $f.Consents[0].Granted = $false }
    Case 'mistyped consent' 'CONSENT_DENIED' { param($f) $f.Consents[0].Granted = 'true' }
    Case 'consent for different plugin bytes' 'CONSENT_DENIED' { param($f) $f.Consents[0].PluginHash = 'A' * 64 }
    Case 'consent for different package bytes' 'CONSENT_DENIED' { param($f) $f.Consents[0].PackageHash = 'B' * 64 }
    Case 'consent for different session' 'CONSENT_DENIED' { param($f) $f.Consents[0].Session = 'synthetic-session-002' }
    $f = New-Fixture
    Check 'pre-recheck valid fixture' (Decision $f 'synthetic-mod') 'ALLOW'
    $f.Plugins[0].Bytes = Bytes 'changed between checks'
    Check 'recheck detects changed plugin bytes' (Decision $f 'synthetic-mod') 'PLUGIN_HASH'
    $f = New-Fixture
    Check 'pre-recheck enabled fixture' (Decision $f 'synthetic-mod') 'ALLOW'
    $f.States[0].Enabled = $false
    Check 'recheck detects disabled state' (Decision $f 'synthetic-mod') 'STATE_DENIED'
    $f = New-Fixture
    Check 'invalid ID is rejected' (Decision $f 'Synthetic-Mod') 'BAD_ID'
    Note "Checks: $script:checks; failures: $script:failures"
    if ($script:failures -eq 0) { Note 'ALL SYNTHETIC IDENTITY CONTROLS PASSED.' }
    else { Note 'SYNTHETIC IDENTITY CONTROL FAILED.' }
} catch {
    $script:failures++
    Note "TEST INCOMPLETE: $($_.Exception.Message)"
    Note "At: $($_.InvocationInfo.PositionMessage)"
}
Note 'No DLL is loaded or simulated callback invoked. ALLOW is only a test decision, not authorization.'
Note 'Does not test JSON duplicate keys, ZIP/manifests, paths, real loader state, provenance, real freshness, atomicity or chain coexistence.'
try {
    $stream = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
    try {
        $writer = New-Object IO.StreamWriter($stream, (New-Object Text.UTF8Encoding($false)))
        try { foreach ($line in $lines) { $writer.WriteLine($line) } }
        finally { $writer.Dispose() }
    } finally { $stream.Dispose() }
    Write-Host "Report: $report"
} catch { throw "Could not write new report: $($_.Exception.Message)" }
if ($script:failures -ne 0) { throw 'Synthetic identity control failed or was incomplete; inspect the report.' }
