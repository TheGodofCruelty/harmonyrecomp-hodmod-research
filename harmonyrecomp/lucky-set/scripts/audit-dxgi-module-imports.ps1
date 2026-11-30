# READ-ONLY PE audit of one selected DLL. Run from the HarmonyRecomp game root.
# Reads rexruntime.dll or game-root dxgi.dll as data; does not load or execute either DLL.
# Writes one uniquely named report directly under .\Research\.
# Handles x64 PE32+, ordinary imports, and RVA-based delay imports.
# Unsupported or malformed structures are reported as incomplete, not absent.
param(
    [ValidateSet('RexRuntime', 'Proxy')]
    [string]$Target = 'RexRuntime'
)
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$report = Join-Path $research ('dxgi-module-import-audit-' + $Target.ToLowerInvariant() + '-' + [guid]::NewGuid().ToString('N') + '.txt')
if ($Target -ieq 'RexRuntime') {
    $exe = Join-Path $root 'rexruntime.dll'
    $expectedHash = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'
} else {
    $exe = Join-Path $root 'dxgi.dll'
    $expectedHash = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
}
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $text) { $lines.Add($text); Write-Host $text }
function Check-Range([uint64] $offset, [uint64] $length) {
    $size = [uint64]$script:bytes.LongLength
    if ($offset -gt $size -or $length -gt ($size - $offset)) {
        throw "File range out of bounds: offset=$offset length=$length size=$size"
    }
}
function U16([uint64] $offset) {
    Check-Range $offset 2
    [BitConverter]::ToUInt16($script:bytes, [int]$offset)
}
function U32([uint64] $offset) {
    Check-Range $offset 4
    [BitConverter]::ToUInt32($script:bytes, [int]$offset)
}
function Add-Rva([uint32] $rva, [uint64] $delta) {
    $result = [uint64]$rva + $delta
    if ($result -gt [uint32]::MaxValue) { throw 'RVA overflow' }
    [uint32]$result
}
function Rva-Offset([uint32] $rva, [uint64] $length) {
    $r = [uint64]$rva
    if ($r -lt $script:headersSize) {
        if ($length -gt ($script:headersSize - $r)) { throw "RVA crosses header boundary: $rva" }
        Check-Range $r $length
        return $r
    }
    $matches = @($script:sections | Where-Object { $r -ge $_.VA -and ($r - $_.VA) -lt $_.RawSize })
    if ($matches.Count -ne 1) { throw "RVA $rva has $($matches.Count) matching file-backed sections" }
    $section = $matches[0]
    $delta = $r - $section.VA
    if ($length -gt ($section.RawSize - $delta)) { throw "RVA crosses section boundary: $rva" }
    $offset = $section.RawPtr + $delta
    Check-Range $offset $length
    return $offset
}
function Rva-String([uint32] $rva) {
    $chars = New-Object 'System.Collections.Generic.List[byte]'
    for ($i = 0; $i -lt 4096; $i++) {
        $off = Rva-Offset (Add-Rva $rva $i) 1
        $b = $script:bytes[[int]$off]
        if ($b -eq 0) { return [Text.Encoding]::ASCII.GetString($chars.ToArray()) }
        if ($b -lt 32 -or $b -gt 126) { throw "Non-printable or non-ASCII import string at RVA $rva" }
        $chars.Add($b)
    }
    throw "Unterminated or overlong import string at RVA $rva"
}
function Print-DxgiThunks([uint32] $table, [string] $source) {
    if ($table -eq 0) { throw 'DXGI import descriptor has no usable lookup table' }
    Note ('  DXGI lookup table: {0}; RVA 0x{1:X8}' -f $source, $table)
    for ($i = 0; $i -lt 65536; $i++) {
        $thunkRva = Add-Rva $table ([uint64]$i * 8)
        $off = Rva-Offset $thunkRva 8
        $lo = U32 $off
        $hi = U32 ($off + 4)
        if ($lo -eq 0 -and $hi -eq 0) { Note "  DXGI entries: $i"; return }
        if (([uint64]$hi -band [uint64]2147483648) -ne 0) {
            if ($hi -ne [uint32]2147483648 -or ([uint64]$lo -band [uint64]4294901760) -ne 0) {
                throw "Invalid ordinal thunk at index $i"
            }
            Note ('    ordinal {0}' -f ($lo -band 65535))
        } else {
            if ($hi -ne 0 -or $lo -eq 0) {
                throw "Invalid name thunk at index $i; fallback IAT may be bound or unsupported"
            }
            $hintOffset = Rva-Offset $lo 2
            $hint = U16 $hintOffset
            $name = Rva-String (Add-Rva $lo 2)
            if (-not $name) { throw "Empty import name at index $i" }
            Note ('    name {0}; hint {1}' -f $name, $hint)
        }
    }
    throw 'DXGI thunk table exceeded 65536 entries without a terminator'
}
function Inspect-Directory([string] $kind, [int] $index, [int] $width) {
    Note "`n=== $kind imports ==="
    if ($script:directoryCount -le $index) {
        Note 'Data directory entry is not declared in the optional header.'
        return
    }
    $relative = 112 + ($index * 8)
    if (($relative + 8) -gt $script:optionalSize) { throw 'Declared directory entry exceeds optional header' }
    $dirRva = U32 ($script:opt + $relative)
    $dirSize = U32 ($script:opt + $relative + 4)
    Note ('Directory RVA: 0x{0:X8}; declared size: {1}' -f $dirRva, $dirSize)
    if ($dirRva -eq 0 -and $dirSize -eq 0) { Note 'Directory is absent.'; return }
    if ($dirRva -eq 0 -or $dirSize -lt $width) { throw 'Invalid import directory RVA or size' }
    if ($dirSize -gt 1048576) { throw 'Import directory exceeds 1 MiB audit limit' }
    $terminated = $false
    $moduleCount = 0
    $dxgiCount = 0
    for ($pos = 0; ($pos + $width) -le $dirSize; $pos += $width) {
        if ($moduleCount -ge 4096) { throw 'More than 4096 import descriptors' }
        $d = Rva-Offset (Add-Rva $dirRva $pos) $width
        $fields = @()
        for ($j = 0; $j -lt ($width / 4); $j++) { $fields += U32 ($d + ($j * 4)) }
        if (@($fields | Where-Object { $_ -ne 0 }).Count -eq 0) { $terminated = $true; break }
        $moduleCount++
        if ($kind -eq 'Ordinary') {
            $nameRva = $fields[3]
            $lookup = $fields[0]
            $source = 'OriginalFirstThunk (import name table)'
            if ($lookup -eq 0) { $lookup = $fields[4]; $source = 'FirstThunk fallback (IAT; may be bound)' }
        } else {
            if (($fields[0] -band 1) -eq 0) { throw 'Legacy VA-based delay descriptor is unsupported; audit incomplete' }
            if (($fields[0] -band 4294967294) -ne 0) { throw 'Unknown delay descriptor attributes; audit incomplete' }
            $nameRva = $fields[1]
            $lookup = $fields[4]
            $source = 'delay import name table'
            if ($lookup -eq 0) { $lookup = $fields[3]; $source = 'delay IAT fallback (may be bound)' }
        }
        if ($nameRva -eq 0) { throw 'Import descriptor has no module name RVA' }
        $module = Rva-String $nameRva
        if (-not $module) { throw 'Import descriptor has an empty module name' }
        Note "  Module: $module"
        if ($module -ieq 'dxgi.dll') {
            $dxgiCount++
            Print-DxgiThunks $lookup $source
        }
    }
    if (-not $terminated) { throw 'No null descriptor within the declared import directory size or audit limit' }
    Note "Descriptor count: $moduleCount; dxgi.dll descriptors: $dxgiCount"
    if ($dxgiCount -eq 0) { Note "No literal dxgi.dll descriptor in the successfully parsed $kind directory." }
}
$parsedHash = $null
try {
    Note 'READ-ONLY DLL IMPORT AUDIT; no game, audited DLL or graphics code is executed.'
    Note 'Enumerates ordinary and delay-import module descriptors; lists names or ordinals for literal dxgi.dll only.'
    Note 'Does not inspect other modules, API-set aliases, dynamic LoadLibrary/GetProcAddress calls, or runtime use.'
    Note 'Static declaration, export presence, and successful forwarding are different observations.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Selected DLL path: $exe"
    if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'Selected DLL not found in the current game root' }
    $item = Get-Item -LiteralPath $exe
    if ($item.Length -gt 536870912) { throw 'Selected DLL exceeds the 512 MiB audit limit' }
    $script:bytes = [IO.File]::ReadAllBytes($item.FullName)
    $sha = [Security.Cryptography.SHA256]::Create()
    try { $parsedHash = ([BitConverter]::ToString($sha.ComputeHash($script:bytes))).Replace('-', '') }
    finally { $sha.Dispose() }
    Note "Bytes parsed: $($script:bytes.LongLength)"
    Note "SHA-256 of parsed bytes: $parsedHash"
    Note "Matches running-session snapshot disk hash: $($parsedHash -eq $expectedHash)"
    if ($parsedHash -ne $expectedHash) { Note 'WARNING: DLL differs from the running-session snapshot disk hash; results apply only to these parsed bytes.' }
    if ((U16 0) -ne 0x5A4D) { throw 'Missing MZ signature' }
    $pe = [uint64](U32 0x3c)
    if ((U32 $pe) -ne 0x4550) { throw 'Missing PE signature' }
    $coff = $pe + 4
    $machine = U16 $coff
    $sectionCount = U16 ($coff + 2)
    $script:optionalSize = U16 ($coff + 16)
    $script:opt = $coff + 20
    Check-Range $script:opt $script:optionalSize
    if ($machine -ne 0x8664 -or $script:optionalSize -lt 112 -or (U16 $script:opt) -ne 0x20B) {
        throw 'Only x64 PE32+ with a complete optional header is supported'
    }
    if ($sectionCount -eq 0 -or $sectionCount -gt 96) { throw 'Unreasonable PE section count' }
    $script:headersSize = [uint64](U32 ($script:opt + 60))
    $script:directoryCount = U32 ($script:opt + 108)
    Note ('Machine: 0x{0:X4} (x64); PE32+; sections: {1}; data directories declared: {2}' -f $machine, $sectionCount, $script:directoryCount)
    $sectionOffset = $script:opt + $script:optionalSize
    Check-Range $sectionOffset ([uint64]$sectionCount * 40)
    $script:sections = @()
    for ($i = 0; $i -lt $sectionCount; $i++) {
        $s = $sectionOffset + ([uint64]$i * 40)
        $script:sections += [pscustomobject]@{
            VA = [uint64](U32 ($s + 12)); RawSize = [uint64](U32 ($s + 16)); RawPtr = [uint64](U32 ($s + 20))
        }
    }
    $complete = $true
    try { Inspect-Directory 'Ordinary' 1 20 }
    catch { $complete = $false; Note ('ORDINARY IMPORT AUDIT INCOMPLETE: ' + $_.Exception.Message) }
    try { Inspect-Directory 'Delay-load' 13 32 }
    catch { $complete = $false; Note ('DELAY IMPORT AUDIT INCOMPLETE: ' + $_.Exception.Message) }
    if ($complete) { Note "`nAUDIT COMPLETE within stated scope." }
    else { Note "`nAUDIT INCOMPLETE: do not infer missing imports from incomplete sections." }
} catch {
    Note ('AUDIT FAILED: ' + $_.Exception.Message)
} finally {
    if ($null -ne $parsedHash) {
        try {
            $after = (Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash
            Note "Current selected DLL SHA-256 after audit: $after"
            Note "Current file matches parsed bytes: $($after -eq $parsedHash)"
            if ($after -ne $parsedHash) { Note 'WARNING: file changed during or after reading; review before relying on this audit.' }
        } catch { Note ('After-check failed: ' + $_.Exception.Message) }
    }
    try {
        [IO.File]::WriteAllText($report, (($lines -join "`r`n") + "`r`n"), [Text.UTF8Encoding]::new($false))
        Write-Host "`nReport: $report"
    } catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
