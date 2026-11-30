# Read-only DXGI export inventory. Run from the HarmonyRecomp game root.
# Reads PE bytes only: does not load either DLL, launch the game, or alter game files.
# The single uniquely named report is written directly under .\Research\.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$report = Join-Path $research ('dxgi-export-inventory-' + [guid]::NewGuid().ToString('N') + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $text) { $lines.Add($text); Write-Host $text }
function Check-Range([uint64] $offset, [uint64] $length) {
    $size = [uint64]$script:bytes.LongLength
    if ($offset -gt $size -or $length -gt ($size - $offset)) { throw "PE file range out of bounds: offset=$offset length=$length size=$size" }
}
function U16([uint64] $offset) {
    Check-Range $offset 2
    return [BitConverter]::ToUInt16($script:bytes, [int]$offset)
}
function U32([uint64] $offset) {
    Check-Range $offset 4
    return [BitConverter]::ToUInt32($script:bytes, [int]$offset)
}
function Rva-Offset([uint32] $rva, [uint64] $length) {
    $r = [uint64]$rva
    if ($r -lt $script:headersSize) {
        if ($length -gt ($script:headersSize - $r)) { throw "RVA crosses header boundary: $rva" }
        Check-Range $r $length
        return $r
    }
    $found = @($script:sections | Where-Object {
        $r -ge $_.VA -and ($r - $_.VA) -lt $_.RawSize
    })
    if ($found.Count -ne 1) { throw "RVA $rva has $($found.Count) matching file-backed sections" }
    $section = $found[0]
    $delta = $r - $section.VA
    if ($length -gt ($section.RawSize - $delta)) { throw "RVA range crosses section boundary: $rva" }
    $offset = $section.RawPtr + $delta
    Check-Range $offset $length
    return $offset
}
function Rva-String([uint32] $rva) {
    $chars = New-Object 'System.Collections.Generic.List[byte]'
    for ($i = 0; $i -lt 4096; $i++) {
        $next = [uint64]$rva + [uint64]$i
        if ($next -gt [uint32]::MaxValue) { throw 'String RVA overflow' }
        $off = Rva-Offset ([uint32]$next) 1
        $b = $script:bytes[[int]$off]
        if ($b -eq 0) { return [Text.Encoding]::ASCII.GetString($chars.ToArray()) }
        if ($b -gt 127) { throw "Non-ASCII PE export string at RVA $rva" }
        $chars.Add($b)
    }
    throw "Unterminated or overlong PE export string at RVA $rva"
}
function Inspect-Pe([string] $path) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing file: $path" }
    $item = Get-Item -LiteralPath $path
    if ($item.Length -gt 268435456) { throw "Input exceeds 256 MiB: $path" }
    $script:bytes = [IO.File]::ReadAllBytes($item.FullName)
    $sha = [Security.Cryptography.SHA256]::Create()
    try { $hash = ([BitConverter]::ToString($sha.ComputeHash($script:bytes))).Replace('-', '') }
    finally { $sha.Dispose() }
    if ((U16 0) -ne 0x5A4D) { throw "Not an MZ PE file: $path" }
    $pe = [uint64](U32 0x3c)
    if ((U32 $pe) -ne 0x00004550) { throw "Missing PE signature: $path" }
    $coff = $pe + 4
    $machine = U16 $coff
    $sectionCount = U16 ($coff + 2)
    $optionalSize = U16 ($coff + 16)
    if ($sectionCount -eq 0 -or $sectionCount -gt 96) { throw 'Unreasonable PE section count' }
    $opt = $coff + 20
    Check-Range $opt $optionalSize
    if ($optionalSize -lt 120 -or (U16 $opt) -ne 0x20B) { throw 'Expected PE32+ optional header with export directory' }
    if ($machine -ne 0x8664) { throw ('Expected x64 PE; machine is 0x{0:X4}' -f $machine) }
    $script:headersSize = [uint64](U32 ($opt + 60))
    if ((U32 ($opt + 108)) -lt 1) { throw 'PE has no export data directory' }
    $exportRva = U32 ($opt + 112)
    $exportSize = U32 ($opt + 116)
    if ($exportRva -eq 0 -or $exportSize -lt 40) { throw 'PE has no valid export directory' }
    $sectionOffset = $opt + $optionalSize
    Check-Range $sectionOffset ([uint64]$sectionCount * 40)
    $script:sections = @()
    for ($i = 0; $i -lt $sectionCount; $i++) {
        $s = $sectionOffset + [uint64]$i * 40
        $script:sections += [pscustomobject]@{
            VA = [uint64](U32 ($s + 12)); RawSize = [uint64](U32 ($s + 16)); RawPtr = [uint64](U32 ($s + 20))
        }
    }
    $e = Rva-Offset $exportRva 40
    $base = U32 ($e + 16)
    $functionCount = U32 ($e + 20)
    $nameCount = U32 ($e + 24)
    $functionTable = U32 ($e + 28)
    $nameTable = U32 ($e + 32)
    $ordinalTable = U32 ($e + 36)
    if ($functionCount -gt 65536 -or $nameCount -gt 65536) { throw 'Unreasonable PE export count' }
    $fo = if ($functionCount) { Rva-Offset $functionTable ([uint64]$functionCount * 4) } else { 0 }
    $no = if ($nameCount) { Rva-Offset $nameTable ([uint64]$nameCount * 4) } else { 0 }
    $oo = if ($nameCount) { Rva-Offset $ordinalTable ([uint64]$nameCount * 2) } else { 0 }
    $namesByIndex = @{}
    $byName = New-Object 'System.Collections.Generic.Dictionary[string,object]' ([StringComparer]::Ordinal)
    for ($i = 0; $i -lt $nameCount; $i++) {
        $name = Rva-String (U32 ($no + [uint64]$i * 4))
        $index = [int](U16 ($oo + [uint64]$i * 2))
        if ($index -ge $functionCount) { throw "Name ordinal index outside function table: $name" }
        if ($byName.ContainsKey($name)) { throw "Duplicate export name: $name" }
        if (-not $namesByIndex.ContainsKey($index)) { $namesByIndex[$index] = New-Object 'System.Collections.Generic.List[string]' }
        $namesByIndex[$index].Add($name)
        $byName.Add($name, [uint64]$base + [uint64]$index)
    }
    $records = New-Object 'System.Collections.Generic.List[object]'
    for ($i = 0; $i -lt $functionCount; $i++) {
        $target = U32 ($fo + [uint64]$i * 4)
        $names = if ($namesByIndex.ContainsKey($i)) { @($namesByIndex[$i].ToArray()) } else { @() }
        $forwarder = ''
        if ($target -ne 0 -and [uint64]$target -ge [uint64]$exportRva -and [uint64]$target -lt ([uint64]$exportRva + [uint64]$exportSize)) {
            $forwarder = Rva-String $target
        }
        $records.Add([pscustomobject]@{ Ordinal = [uint64]$base + [uint64]$i; Names = $names; Target = $target; Forwarder = $forwarder })
    }
    return [pscustomobject]@{ Path = $item.FullName; Size = $script:bytes.LongLength; Hash = $hash; Machine = $machine; Base = $base; Functions = $functionCount; NameCount = $nameCount; Records = $records; ByName = $byName }
}
function Print-Pe($pe) {
    Note "Path read: $($pe.Path)"
    Note "Bytes: $($pe.Size)"
    Note "SHA-256 of bytes parsed: $($pe.Hash)"
    Note ('Machine: 0x{0:X4} (x64); PE32+' -f $pe.Machine)
    Note "Ordinal base: $($pe.Base); function slots: $($pe.Functions); names: $($pe.NameCount)"
    foreach ($r in $pe.Records) {
        $label = if ($r.Names.Count) { $r.Names -join ', ' } else { '<unnamed>' }
        $kind = if ($r.Target -eq 0) { 'EMPTY SLOT' } elseif ($r.Forwarder) { 'PE forwarder: ' + $r.Forwarder } else { 'code/data RVA (dispatch not determined)' }
        Note ('  ordinal {0}: {1}; RVA 0x{2:X8}; {3}' -f $r.Ordinal, $label, $r.Target, $kind)
    }
}
try {
    Note 'READ-ONLY PE EXPORT INVENTORY; neither DLL is loaded or executed.'
    Note 'This compares export metadata, not signatures, actual calls or runtime forwarding.'
    Note "Game root: $root"
    Note "64-bit Windows: $([Environment]::Is64BitOperatingSystem); 64-bit PowerShell: $([Environment]::Is64BitProcess)"
    if (-not [Environment]::Is64BitOperatingSystem) { throw 'This inventory requires 64-bit Windows.' }
    $systemDir = if ([Environment]::Is64BitProcess) { Join-Path $env:WINDIR 'System32' } else { Join-Path $env:WINDIR 'Sysnative' }
    $proxyPath = Join-Path $root 'dxgi.dll'
    $systemPath = Join-Path $systemDir 'dxgi.dll'
    Note "`n=== Game-root proxy ==="
    $proxy = Inspect-Pe $proxyPath
    Print-Pe $proxy
    $expected = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
    if ($proxy.Hash -ne $expected) { throw "Proxy hash differs from the previously inspected version: $($proxy.Hash). Review before comparison." }
    Note "`n=== 64-bit Windows DXGI ==="
    $system = Inspect-Pe $systemPath
    Print-Pe $system
    Note "`n=== Exact name comparison (ordinal values are reported, not assumed equivalent) ==="
    foreach ($name in @($proxy.ByName.Keys | Sort-Object -CaseSensitive)) {
        if ($system.ByName.ContainsKey($name)) {
            $p = $proxy.ByName[$name]; $s = $system.ByName[$name]
            $status = if ($p -eq $s) { 'same ordinal' } else { 'DIFFERENT ordinals' }
            Note ("  {0}: proxy={1}; system={2}; {3}" -f $name, $p, $s, $status)
        } else { Note "  ${name}: proxy only" }
    }
    foreach ($name in @($system.ByName.Keys | Sort-Object -CaseSensitive)) {
        if (-not $proxy.ByName.ContainsKey($name)) { Note "  ${name}: system only" }
    }
    Note "`nINVENTORY COMPLETE. No runtime forwarding or compatibility conclusion follows from matching exports."
} catch {
    Note ("INVENTORY FAILED: " + $_.Exception.Message)
    throw
} finally {
    [IO.File]::WriteAllText($report, (($lines -join "`r`n") + "`r`n"), [Text.UTF8Encoding]::new($false))
    Write-Host "`nReport: $report"
}
