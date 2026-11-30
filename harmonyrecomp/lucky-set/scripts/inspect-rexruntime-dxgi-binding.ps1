# READ-ONLY live RexRuntime import binding snapshot. Run from the game root.
# Start the game separately through HoD Tools; this script does not launch it.
# Uses OpenProcess with PROCESS_QUERY_INFORMATION | PROCESS_VM_READ and
# ReadProcessMemory. It does not write/inject into the game or call its imports.
# Writes one unique report in .\Research\. Module and memory observations race.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$report = Join-Path $research ('rexruntime-dxgi-binding-' + [guid]::NewGuid().ToString('N') + '.txt')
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
$handle = [IntPtr]::Zero
try {
    Note 'READ-ONLY LIVE REXRUNTIME DXGI IMPORT BINDING SNAPSHOT'
    Note 'Reads another process using query/read access. No target code is called, injected, or written.'
    Note 'Add-Type compiles a local helper in this PowerShell process; it is not injected into the game.'
    Note 'The game may exit or change during inspection; module paths, IAT and hashes are not an atomic snapshot.'
    Note 'Disk hashes do not verify loaded bytes. Address containment does not prove calls, behavior or absence of hooks.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Current directory: $root"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) {
        throw 'Requires 64-bit Windows and 64-bit PowerShell.'
    }
    $gamePath = Join-Path $root 'harmonyrecomp.exe'
    $rexPath = Join-Path $root 'rexruntime.dll'
    $proxyPath = Join-Path $root 'dxgi.dll'
    $expectedRex = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'
    $expectedProxy = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
    $rexHash = Hash-File $rexPath 'RexRuntime before'
    $proxyHash = Hash-File $proxyPath 'Game-root proxy before'
    if ($rexHash -ne $expectedRex -or $proxyHash -ne $expectedProxy) {
        throw 'A disk hash is unavailable or differs from the audited snapshot; stopping before process-memory inspection.'
    }
    Note 'Selected disk hashes match the previous module-import audits; loaded memory is not hash-verified.'
    $candidates = @(Get-Process -Name 'harmonyrecomp' -ErrorAction SilentlyContinue)
    $games = New-Object 'System.Collections.Generic.List[object]'
    foreach ($p in $candidates) {
        try {
            $path = [string]$p.MainModule.FileName
            Note "Candidate PID $($p.Id): $path"
            if (Same-Path $path $gamePath) { $games.Add($p) }
        } catch { Note "Candidate PID $($p.Id): executable path unavailable: $($_.Exception.Message)" }
    }
    if ($games.Count -ne 1) { throw "Expected exactly one accessible game process at the game-root path; found $($games.Count)." }
    $game = $games[0]
    Note "Selected PID: $($game.Id); start time: $($game.StartTime.ToString('o'))"
    $modules = @($game.Modules | ForEach-Object {
        [pscustomobject]@{ Name = [string]$_.ModuleName; Path = [string]$_.FileName; Base = [uint64]$_.BaseAddress.ToInt64(); Size = [uint64]$_.ModuleMemorySize }
    })
    Note "Initial loaded-module snapshot entries: $($modules.Count)"
    $rexMatches = @($modules | Where-Object { (Same-Path $_.Path $rexPath) })
    if ($rexMatches.Count -ne 1) { throw "Expected exactly one RexRuntime module at the game-root path; found $($rexMatches.Count)." }
    $rex = $rexMatches[0]
    Note ('RexRuntime module: {0} ; base 0x{1:X16} ; size 0x{2:X}' -f $rex.Path, $rex.Base, $rex.Size)
    foreach ($m in @($modules | Where-Object { $_.Name -ieq 'dxgi.dll' -or $_.Name -ieq 'dxgi.chain.dll' })) {
        Note ('DXGI-named module: {0} ; base 0x{1:X16} ; size 0x{2:X}' -f $m.Path, $m.Base, $m.Size)
    }
    if (-not ('HarmonyIatReadOnly20261130' -as [type])) {
        Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class HarmonyIatReadOnly20261130 {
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
    $handle = [HarmonyIatReadOnly20261130]::OpenProcess(0x410, $false, $game.Id)
    if ($handle -eq [IntPtr]::Zero) { throw "OpenProcess(query/read) failed with Win32 error $([Runtime.InteropServices.Marshal]::GetLastWin32Error())." }
    function Read-Image([uint64] $rva, [int] $length) {
        if ($length -lt 1 -or $length -gt 65536 -or $rva -gt $rex.Size -or [uint64]$length -gt ($rex.Size - $rva)) {
            throw "Image read outside RexRuntime module: RVA=$rva length=$length size=$($rex.Size)."
        }
        if ($rex.Base -gt ([uint64][long]::MaxValue - $rva)) { throw 'Address overflow.' }
        $address = [IntPtr]::new([long]($rex.Base + $rva))
        $buffer = New-Object byte[] $length
        $read = [UIntPtr]::Zero
        $ok = [HarmonyIatReadOnly20261130]::ReadProcessMemory($handle, $address, $buffer, [UIntPtr]::new([uint64]$length), [ref]$read)
        if (-not $ok -or $read.ToUInt64() -ne [uint64]$length) {
            throw "ReadProcessMemory failed/short at RVA 0x$($rva.ToString('X')): read=$($read.ToUInt64()); Win32 error=$([Runtime.InteropServices.Marshal]::GetLastWin32Error())."
        }
        return ,$buffer
    }
    function Read-U16([uint64] $rva) { $b = Read-Image $rva 2; return [BitConverter]::ToUInt16($b, 0) }
    function Read-U32([uint64] $rva) { $b = Read-Image $rva 4; return [BitConverter]::ToUInt32($b, 0) }
    function Read-U64([uint64] $rva) { $b = Read-Image $rva 8; return [BitConverter]::ToUInt64($b, 0) }
    function Read-Ascii([uint64] $rva) {
        $chars = New-Object 'System.Collections.Generic.List[byte]'
        for ($i = 0; $i -lt 256; $i++) {
            $b = Read-Image ($rva + [uint64]$i) 1
            if ($b[0] -eq 0) { return [Text.Encoding]::ASCII.GetString($chars.ToArray()) }
            if ($b[0] -lt 32 -or $b[0] -gt 126) { throw "Non-ASCII image string at RVA $rva." }
            $chars.Add($b[0])
        }
        throw "Unterminated image string at RVA $rva."
    }
    if ((Read-U16 0) -ne 0x5A4D) { throw 'Live RexRuntime MZ signature missing.' }
    $pe = [uint64](Read-U32 0x3c)
    if ($pe -gt 1048576 -or (Read-U32 $pe) -ne 0x4550) { throw 'Live RexRuntime PE signature invalid.' }
    $coff = $pe + 4
    $optSize = Read-U16 ($coff + 16)
    $opt = $coff + 20
    if ((Read-U16 $coff) -ne 0x8664 -or $optSize -lt 128 -or (Read-U16 $opt) -ne 0x20B) { throw 'Live module is not supported x64 PE32+.' }
    $imageSize = [uint64](Read-U32 ($opt + 56))
    if ($imageSize -ne $rex.Size) { throw "Live PE SizeOfImage ($imageSize) differs from enumerated module size ($($rex.Size)); stopping." }
    if ((Read-U32 ($opt + 108)) -lt 2) { throw 'Ordinary import data directory not declared.' }
    $dir = [uint64](Read-U32 ($opt + 120))
    $dirSize = [uint64](Read-U32 ($opt + 124))
    if ($dir -eq 0 -or $dirSize -lt 20 -or $dirSize -gt 1048576 -or $dir -gt $rex.Size -or $dirSize -gt ($rex.Size - $dir)) { throw 'Live ordinary import directory is absent, unsupported or out of bounds.' }
    Note ('Live ordinary import directory: RVA 0x{0:X} ; size {1}' -f $dir, $dirSize)
    $found = New-Object 'System.Collections.Generic.List[object]'
    $terminated = $false
    for ($pos = [uint64]0; ($pos + 20) -le $dirSize; $pos += 20) {
        if ($pos -ge 81920) { throw 'Descriptor cap reached.' }
        $d = $dir + $pos
        $original = [uint64](Read-U32 $d)
        $stamp = Read-U32 ($d + 4)
        $forwarder = Read-U32 ($d + 8)
        $nameRva = [uint64](Read-U32 ($d + 12))
        $first = [uint64](Read-U32 ($d + 16))
        if ($original -eq 0 -and $stamp -eq 0 -and $forwarder -eq 0 -and $nameRva -eq 0 -and $first -eq 0) { $terminated = $true; break }
        if ($nameRva -eq 0) { throw 'Import descriptor lacks a module name.' }
        $name = Read-Ascii $nameRva
        if ($name -ine 'dxgi.dll') { continue }
        Note ('Found dxgi.dll ordinary descriptor: INT RVA 0x{0:X}; IAT RVA 0x{1:X}' -f $original, $first)
        if ($original -eq 0 -or $first -eq 0) { throw 'Missing original lookup table or IAT; refusing to interpret a resolved IAT as names.' }
        $thunksTerminated = $false
        for ($i = 0; $i -lt 4096; $i++) {
            $delta = [uint64]$i * 8
            $entry = Read-U64 ($original + $delta)
            if ($entry -eq 0) { $thunksTerminated = $true; break }
            if (($entry -band [uint64]9223372036854775808) -ne 0) { continue }
            if ($entry -gt [uint32]::MaxValue) { throw 'Unsupported or malformed live import-name entry.' }
            $symbol = Read-Ascii ($entry + 2)
            if ($symbol -ceq 'CreateDXGIFactory1') {
                $iatRva = $first + $delta
                $target = Read-U64 $iatRva
                $found.Add([pscustomobject]@{ IatRva = $iatRva; Target = $target })
            }
        }
        if (-not $thunksTerminated) { throw 'DXGI import lookup table did not terminate within the audit limit.' }
    }
    if (-not $terminated) { throw 'Ordinary import descriptor table did not terminate within the directory.' }
    if ($found.Count -ne 1) { throw "Expected exactly one named CreateDXGIFactory1 import; found $($found.Count)." }
    $binding = $found[0]
    Note ('CreateDXGIFactory1 IAT slot: RVA 0x{0:X} ; address 0x{1:X16}' -f $binding.IatRva, ($rex.Base + $binding.IatRva))
    Note ('Observed IAT target: 0x{0:X16}' -f $binding.Target)
    $owners = @($modules | Where-Object { $binding.Target -ge $_.Base -and ($binding.Target - $_.Base) -lt $_.Size })
    Note "Initial snapshot modules containing target: $($owners.Count)"
    foreach ($owner in $owners) {
        Note ('  Target-containing module: {0} ; base 0x{1:X16} ; target RVA 0x{2:X}' -f $owner.Path, $owner.Base, ($binding.Target - $owner.Base))
    }
    if ($owners.Count -eq 0) { Note 'No enumerated module contains the target; it may be private memory, stale, inaccessible or otherwise unclassified.' }
    $again = Read-U64 $binding.IatRva
    Note ('Second IAT read: 0x{0:X16}; matches first: {1}' -f $again, ($again -eq $binding.Target))
    $game.Refresh()
    $fresh = @(($game.Modules) | ForEach-Object {
        [pscustomobject]@{ Path = [string]$_.FileName; Base = [uint64]$_.BaseAddress.ToInt64(); Size = [uint64]$_.ModuleMemorySize }
    })
    $rexFresh = @($fresh | Where-Object { (Same-Path $_.Path $rexPath) -and $_.Base -eq $rex.Base -and $_.Size -eq $rex.Size })
    $freshOwners = @($fresh | Where-Object { $binding.Target -ge $_.Base -and ($binding.Target - $_.Base) -lt $_.Size })
    Note "Later module snapshot: matching RexRuntime path/base/size count=$($rexFresh.Count); modules containing first target=$($freshOwners.Count)"
    foreach ($owner in $freshOwners) { Note ('  Later target-containing module: {0} ; base 0x{1:X16}' -f $owner.Path, $owner.Base) }
    Note 'SNAPSHOT FINISHED within scope; review both reads and both module snapshots for changes.'
    Note 'This does not trace calls, follow instructions or forwarding, identify the original loader, or prove game-chain compatibility.'
} catch {
    Note ('SNAPSHOT INCOMPLETE: ' + $_.Exception.Message)
} finally {
    if ($handle -ne [IntPtr]::Zero) { [void][HarmonyIatReadOnly20261130]::CloseHandle($handle) }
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
