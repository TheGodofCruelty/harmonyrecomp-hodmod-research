# READ-ONLY live DXGI Factory1 dispatch snapshot. Run from the game root.
# Start the game separately through HoD Tools. No game code is called or injected.
# Only query/read process rights are requested; one unique Research report is written.
# Known offsets apply ONLY to the previously audited disk hashes. Reads can race.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$report = Join-Path $research ('dxgi-factory1-dispatch-snapshot-' + [guid]::NewGuid().ToString('N') + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $text) { $lines.Add($text); Write-Host $text }
function Same-Path([string] $a, [string] $b) {
    if ([string]::IsNullOrWhiteSpace($a) -or [string]::IsNullOrWhiteSpace($b)) { return $false }
    return [string]::Equals([IO.Path]::GetFullPath($a), [IO.Path]::GetFullPath($b), [StringComparison]::OrdinalIgnoreCase)
}
function Hash-File([string] $path, [string] $label) {
    try {
        $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash
        Note ("${label}: $path ; disk SHA-256: $hash")
        return $hash
    } catch {
        Note ("${label}: hash unavailable: " + $_.Exception.Message)
        return $null
    }
}
function Get-ModuleSnapshot($process) {
    $process.Refresh()
    return @($process.Modules | ForEach-Object {
        [pscustomobject]@{ Name = [string]$_.ModuleName; Path = [string]$_.FileName; Base = [uint64]$_.BaseAddress.ToInt64(); Size = [uint64]$_.ModuleMemorySize }
    })
}
function Show-Owners([object[]] $modules, [uint64] $target, [string] $label) {
    if ($target -eq 0) { Note "${label}: null pointer; no owner lookup."; return }
    $owners = @($modules | Where-Object { $target -ge $_.Base -and ($target - $_.Base) -lt $_.Size })
    Note "${label}: target-containing modules in snapshot: $($owners.Count)"
    foreach ($owner in $owners) {
        Note ('  {0} ; base 0x{1:X16} ; size 0x{2:X} ; target RVA 0x{3:X}' -f $owner.Path, $owner.Base, $owner.Size, ($target - $owner.Base))
    }
    if ($owners.Count -eq 0) { Note '  Unclassified: not contained in an enumerated module; private, stale, unlisted or otherwise unknown.' }
}
$handle = [IntPtr]::Zero
$rexPath = $null
$proxyPath = $null
$rexHash = $null
$proxyHash = $null
try {
    Note 'READ-ONLY LIVE DXGI FACTORY1 DISPATCH SLOT SNAPSHOT'
    Note 'OpenProcess uses query/read rights; no target memory is written and no target function is called.'
    Note 'Add-Type compiles a local helper in PowerShell, not in the game. No DLL or chain is installed.'
    Note 'Disk hashes do not verify loaded image bytes. Module and memory observations are not atomic.'
    Note 'Containment does not identify a function, prove a call occurred, or establish behavior or compatibility.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Current directory: $root"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) {
        throw 'Requires 64-bit Windows and 64-bit PowerShell.'
    }
    $gamePath = Join-Path $root 'harmonyrecomp.exe'
    $rexPath = Join-Path $root 'rexruntime.dll'
    $proxyPath = Join-Path $root 'dxgi.dll'
    $rexHash = Hash-File $rexPath 'RexRuntime before'
    $proxyHash = Hash-File $proxyPath 'Game-root proxy before'
    if ($rexHash -ne '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD' -or
        $proxyHash -ne '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F') {
        throw 'An audited disk hash is unavailable or changed; stopping before process-memory reads.'
    }
    Note 'Both selected disk hashes match the earlier audit; loaded bytes are checked only at the reported locations.'
    $candidates = @(Get-Process -Name 'harmonyrecomp' -ErrorAction SilentlyContinue)
    $games = New-Object 'System.Collections.Generic.List[object]'
    foreach ($p in $candidates) {
        try {
            $path = [string]$p.MainModule.FileName
            Note "Candidate PID $($p.Id): $path"
            if (Same-Path $path $gamePath) { $games.Add($p) }
        } catch { Note "Candidate PID $($p.Id): executable path unavailable: $($_.Exception.Message)" }
    }
    if ($games.Count -ne 1) { throw "Expected exactly one accessible process at the game-root path; found $($games.Count)." }
    $game = $games[0]
    $started = $game.StartTime
    Note "Selected PID: $($game.Id); start time: $($started.ToString('o'))"
    $modules = @(Get-ModuleSnapshot $game)
    Note "Initial loaded-module snapshot entries: $($modules.Count)"
    $proxyMatches = @($modules | Where-Object { Same-Path $_.Path $proxyPath })
    $rexMatches = @($modules | Where-Object { Same-Path $_.Path $rexPath })
    if ($proxyMatches.Count -ne 1 -or $rexMatches.Count -ne 1) {
        throw "Expected exactly one game-root proxy and RexRuntime module; proxy=$($proxyMatches.Count); RexRuntime=$($rexMatches.Count)."
    }
    $proxy = $proxyMatches[0]
    $rex = $rexMatches[0]
    foreach ($m in @($modules | Where-Object { $_.Name -ieq 'dxgi.dll' -or $_.Name -ieq 'dxgi.chain.dll' -or (Same-Path $_.Path $rexPath) })) {
        Note ('Module: {0} ; base 0x{1:X16} ; size 0x{2:X}' -f $m.Path, $m.Base, $m.Size)
    }
    if (-not ('HarmonyFactory1SlotReadOnly20261130' -as [type])) {
        Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class HarmonyFactory1SlotReadOnly20261130 {
    [DllImport("kernel32.dll", SetLastError = true)]
    public static extern IntPtr OpenProcess(uint access, bool inherit, int processId);
    [DllImport("kernel32.dll", SetLastError = true)]
    [return: MarshalAs(UnmanagedType.Bool)]
    public static extern bool ReadProcessMemory(IntPtr process, IntPtr address, byte[] buffer, UIntPtr size, out UIntPtr read);
    [DllImport("kernel32.dll", SetLastError = true)]
    [return: MarshalAs(UnmanagedType.Bool)]
    public static extern bool CloseHandle(IntPtr handle);
}
'@
    }
    $handle = [HarmonyFactory1SlotReadOnly20261130]::OpenProcess(0x410, $false, $game.Id)
    if ($handle -eq [IntPtr]::Zero) { throw "OpenProcess(query/read) failed; Win32 error $([Runtime.InteropServices.Marshal]::GetLastWin32Error())." }
    function Read-Image($module, [uint64] $rva, [int] $length) {
        if ($length -lt 1 -or $length -gt 65536 -or $rva -gt $module.Size -or [uint64]$length -gt ($module.Size - $rva)) {
            throw "Image read outside module $($module.Path): RVA=$rva length=$length size=$($module.Size)."
        }
        if ($module.Base -gt ([uint64][long]::MaxValue - $rva)) { throw 'Address overflow.' }
        $address = [IntPtr]::new([long]($module.Base + $rva))
        $buffer = New-Object byte[] $length
        $read = [UIntPtr]::Zero
        $ok = [HarmonyFactory1SlotReadOnly20261130]::ReadProcessMemory($handle, $address, $buffer, [UIntPtr]::new([uint64]$length), [ref]$read)
        if (-not $ok -or $read.ToUInt64() -ne [uint64]$length) {
            throw "ReadProcessMemory failed/short: $($module.Path), RVA 0x$($rva.ToString('X')), read=$($read.ToUInt64()), Win32 error=$([Runtime.InteropServices.Marshal]::GetLastWin32Error())."
        }
        return ,$buffer
    }
    function Read-U16($module, [uint64] $rva) { $b = Read-Image $module $rva 2; return [BitConverter]::ToUInt16($b, 0) }
    function Read-U32($module, [uint64] $rva) { $b = Read-Image $module $rva 4; return [BitConverter]::ToUInt32($b, 0) }
    function Read-U64($module, [uint64] $rva) { $b = Read-Image $module $rva 8; return [BitConverter]::ToUInt64($b, 0) }
    function Check-Image($module, [string] $label) {
        if ((Read-U16 $module 0) -ne 0x5A4D) { throw "$label live MZ signature missing." }
        $pe = [uint64](Read-U32 $module 0x3c)
        if ($pe -gt 1048576 -or (Read-U32 $module $pe) -ne 0x4550) { throw "$label live PE signature invalid." }
        $coff = $pe + 4
        $opt = $coff + 20
        $optSize = Read-U16 $module ($coff + 16)
        if ((Read-U16 $module $coff) -ne 0x8664 -or $optSize -lt 60 -or (Read-U16 $module $opt) -ne 0x20B) { throw "$label is not supported x64 PE32+." }
        $imageSize = [uint64](Read-U32 $module ($opt + 56))
        if ($imageSize -ne $module.Size) { throw "$label live PE SizeOfImage ($imageSize) differs from enumerated size ($($module.Size))." }
        Note ("${label}: live MZ/PE, x64, PE32+ and SizeOfImage checked; this is not a whole-image identity check.")
    }
    Check-Image $proxy 'Proxy'
    Check-Image $rex 'RexRuntime'
    $entryRva = [uint64]0x1090
    $slotRva = [uint64]0xD2820
    $iatRva = [uint64]0xA957B0
    $expectedEntry = '48-8B-05-89-17-0D-00-48-85-C0-74-02-FF-E0-E9-5D-FF-FF-FF'
    $expectedFallback = 'B8-01-40-00-80-C3'
    $entry1 = [BitConverter]::ToString((Read-Image $proxy $entryRva 19))
    Note ("Live proxy Factory1 entry at RVA 0x1090: $entry1")
    Note ("Matches previously disassembled disk entry: $($entry1 -ceq $expectedEntry)")
    if ($entry1 -cne $expectedEntry) { throw 'Entry bytes differ; stopping before interpreting the candidate dispatch slot.' }
    $fallback1 = [BitConverter]::ToString((Read-Image $proxy 0x1000 6))
    Note ("Live proxy fallback at RVA 0x1000: $fallback1 ; matches recorded E_NOTIMPL stub: $($fallback1 -ceq $expectedFallback)")
    $iat1 = Read-U64 $rex $iatRva
    $slot1 = Read-U64 $proxy $slotRva
    Note ('Previously observed RexRuntime IAT RVA 0x{0:X}, first read: 0x{1:X16}; equals current proxy entry address: {2}' -f $iatRva, $iat1, ($iat1 -eq ($proxy.Base + $entryRva)))
    Note 'The known IAT RVA is not rediscovered from the live import table in this snapshot.'
    Note ('Proxy dispatch slot RVA 0x{0:X} (address 0x{1:X16}), first read: 0x{2:X16}' -f $slotRva, ($proxy.Base + $slotRva), $slot1)
    Show-Owners $modules $slot1 'Initial module snapshot, first slot target'
    $iat2 = Read-U64 $rex $iatRva
    $slot2 = Read-U64 $proxy $slotRva
    $entry2 = [BitConverter]::ToString((Read-Image $proxy $entryRva 19))
    $fallback2 = [BitConverter]::ToString((Read-Image $proxy 0x1000 6))
    Note ('Second RexRuntime IAT read: 0x{0:X16}; matches first: {1}' -f $iat2, ($iat2 -eq $iat1))
    Note ('Second slot read: 0x{0:X16}; matches first: {1}' -f $slot2, ($slot2 -eq $slot1))
    Note "Second entry read matches first: $($entry2 -ceq $entry1); second fallback read matches first: $($fallback2 -ceq $fallback1)"
    if ($slot2 -ne $slot1) { Show-Owners $modules $slot2 'Initial module snapshot, second slot target' }
    $fresh = @(Get-ModuleSnapshot $game)
    $proxyFresh = @($fresh | Where-Object { (Same-Path $_.Path $proxyPath) -and $_.Base -eq $proxy.Base -and $_.Size -eq $proxy.Size })
    $rexFresh = @($fresh | Where-Object { (Same-Path $_.Path $rexPath) -and $_.Base -eq $rex.Base -and $_.Size -eq $rex.Size })
    Note "Later module snapshot: entries=$($fresh.Count); matching proxy path/base/size=$($proxyFresh.Count); matching RexRuntime path/base/size=$($rexFresh.Count)"
    Show-Owners $fresh $slot1 'Later module snapshot, first slot target'
    if ($slot2 -ne $slot1) { Show-Owners $fresh $slot2 'Later module snapshot, second slot target' }
    $game.Refresh()
    Note "Later observed start time matches initial: $($game.StartTime -eq $started)"
    if ($iat1 -ne ($proxy.Base + $entryRva) -or $iat2 -ne $iat1 -or $slot2 -ne $slot1 -or
        $entry2 -cne $entry1 -or $fallback2 -cne $fallback1 -or $fallback1 -cne $expectedFallback -or
        $proxyFresh.Count -ne 1 -or $rexFresh.Count -ne 1) {
        Note 'CAUTION: one or more observations differed; do not treat this as a stable snapshot.'
    }
    Note 'SNAPSHOT FINISHED within scope; inspect all observations and cautions.'
    Note 'A nonzero slot is a sampled pointer, not proof of invocation, original loader, destination behavior, or game-chain compatibility.'
} catch {
    Note ('SNAPSHOT INCOMPLETE: ' + $_.Exception.Message)
} finally {
    if ($handle -ne [IntPtr]::Zero) { [void][HarmonyFactory1SlotReadOnly20261130]::CloseHandle($handle) }
    if ($null -ne $rexPath) {
        $rexAfter = Hash-File $rexPath 'RexRuntime after'
        Note "RexRuntime disk hash matches before: $($null -ne $rexHash -and $rexAfter -eq $rexHash)"
    }
    if ($null -ne $proxyPath) {
        $proxyAfter = Hash-File $proxyPath 'Game-root proxy after'
        Note "Proxy disk hash matches before: $($null -ne $proxyHash -and $proxyAfter -eq $proxyHash)"
    }
    try {
        [IO.File]::WriteAllText($report, (($lines -join "`r`n") + "`r`n"), [Text.UTF8Encoding]::new($false))
        Write-Host "`nReport: $report"
    } catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
