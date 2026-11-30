# BUILD ONLY. Run from the HarmonyRecomp game root in 64-bit PowerShell.
# TEST MOCK ONLY: every export uses an artificial no-argument integer signature.
# These are NOT DXGI functions. NEVER put this DLL in the game root or use it
# with the game, loader, a real DXGI caller, or normal mods. No game/proxy/DLL
# is loaded or run by this script. Runtime dispatch needs a separate review.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$work = Join-Path $research ('dxgi-20-export-mock-build-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$report = Join-Path $work 'build-report.txt'
$proxyPath = Join-Path $root 'dxgi.dll'
$gamePath = Join-Path $root 'harmonyrecomp.exe'
$rexPath = Join-Path $root 'rexruntime.dll'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$linker = Join-Path $root '.setup\toolchain\llvm\bin\lld-link.exe'
$expectedProxy = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$expectedGame = '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
$expectedRex = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'
$names = @(
    'ApplyCompatResolutionQuirking', 'CompatString', 'CompatValue', 'DXGIDumpJournal',
    'PIXBeginCapture', 'PIXEndCapture', 'PIXGetCaptureState', 'SetAppCompatStringPointer',
    'UpdateHMDEmulationStatus', 'CreateDXGIFactory', 'CreateDXGIFactory1', 'CreateDXGIFactory2',
    'DXGID3D10CreateDevice', 'DXGID3D10CreateLayeredDevice', 'DXGID3D10GetLayeredDeviceSize',
    'DXGID3D10RegisterLayers', 'DXGIDeclareAdapterRemovalSupport', 'DXGIDisableVBlankVirtualization',
    'DXGIGetDebugInterface1', 'DXGIReportAdapterConfiguration'
)
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Save-Text([string] $p, [string] $s) { [IO.File]::WriteAllText($p, $s, [Text.UTF8Encoding]::new($false)) }
function Hash([string] $p) {
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing file: $p" }
    return (Get-FileHash -LiteralPath $p -Algorithm SHA256 -ErrorAction Stop).Hash
}
function Arg-Path([string] $p) { return ('"' + $p.Replace('\', '/') + '"') }
function Invoke-Build([string] $exe, [string] $argsText, [string] $name) {
    $rsp = Join-Path $work ($name + '.rsp')
    $stdout = Join-Path $work ($name + '.stdout.txt')
    $stderr = Join-Path $work ($name + '.stderr.txt')
    Save-Text $rsp $argsText
    Note "`n=== $name ==="
    $p = Start-Process -FilePath $exe -ArgumentList ('@"' + $rsp + '"') `
        -WorkingDirectory $work -NoNewWindow -Wait -PassThru `
        -RedirectStandardOutput $stdout -RedirectStandardError $stderr
    Note "Exit code: $($p.ExitCode)"
    foreach ($log in @($stdout, $stderr)) {
        Note "--- $([IO.Path]::GetFileName($log)) ---"
        if (Test-Path -LiteralPath $log -PathType Leaf) { Note ([IO.File]::ReadAllText($log)) }
    }
    if ($p.ExitCode -ne 0) { throw "Build step failed: $name" }
}
# PE inspection reads bytes only. Bounds and x64 format are checked; no DLL load.
function Check-Range([uint64] $offset, [uint64] $length) {
    $size = [uint64]$script:bytes.LongLength
    if ($offset -gt $size -or $length -gt ($size - $offset)) { throw "PE file range out of bounds: $offset + $length" }
}
function U16([uint64] $offset) { Check-Range $offset 2; return [BitConverter]::ToUInt16($script:bytes, [int]$offset) }
function U32([uint64] $offset) { Check-Range $offset 4; return [BitConverter]::ToUInt32($script:bytes, [int]$offset) }
function Rva-Offset([uint32] $rva, [uint64] $length) {
    $r = [uint64]$rva
    if ($r -lt $script:headersSize) {
        if ($length -gt ($script:headersSize - $r)) { throw "RVA crosses PE headers: $rva" }
        Check-Range $r $length
        return $r
    }
    $found = @($script:sections | Where-Object { $r -ge $_.VA -and ($r - $_.VA) -lt $_.RawSize })
    if ($found.Count -ne 1) { throw "RVA $rva has $($found.Count) file-backed section matches." }
    $section = $found[0]; $delta = $r - $section.VA
    if ($length -gt ($section.RawSize - $delta)) { throw "RVA range crosses section boundary: $rva" }
    $offset = $section.RawPtr + $delta
    Check-Range $offset $length
    return $offset
}
function Rva-String([uint32] $rva) {
    $chars = New-Object 'System.Collections.Generic.List[byte]'
    for ($i = 0; $i -lt 512; $i++) {
        $next = [uint64]$rva + [uint64]$i
        if ($next -gt [uint32]::MaxValue) { throw 'String RVA overflow.' }
        $off = Rva-Offset ([uint32]$next) 1
        $b = $script:bytes[[int]$off]
        if ($b -eq 0) { return [Text.Encoding]::ASCII.GetString($chars.ToArray()) }
        if ($b -lt 32 -or $b -gt 126) { throw "Non-printable export string at RVA $rva." }
        $chars.Add($b)
    }
    throw "Unterminated PE export string at RVA $rva."
}
function Inspect-Mock([string] $path) {
    $item = Get-Item -LiteralPath $path -ErrorAction Stop
    if ($item.Length -gt 16777216) { throw 'Mock exceeds 16 MiB; refusing inspection.' }
    $script:bytes = [IO.File]::ReadAllBytes($item.FullName)
    $sha = [Security.Cryptography.SHA256]::Create()
    try { $parsedHash = ([BitConverter]::ToString($sha.ComputeHash($script:bytes))).Replace('-', '') }
    finally { $sha.Dispose() }
    if ((U16 0) -ne 0x5A4D) { throw 'Mock MZ signature missing.' }
    $pe = [uint64](U32 0x3c)
    if ($pe -gt 1048576 -or (U32 $pe) -ne 0x4550) { throw 'Mock PE signature invalid.' }
    $coff = $pe + 4
    $machine = U16 $coff; $count = U16 ($coff + 2); $optSize = U16 ($coff + 16)
    if ($machine -ne 0x8664 -or $count -eq 0 -or $count -gt 96) { throw 'Mock is not a supported x64 image.' }
    if (((U16 ($coff + 18)) -band 0x2000) -eq 0) { throw 'Mock is not marked as a DLL.' }
    $opt = $coff + 20
    Check-Range $opt $optSize
    if ($optSize -lt 128 -or (U16 $opt) -ne 0x20B -or (U32 ($opt + 108)) -lt 2) { throw 'Mock is not supported PE32+.' }
    $entry = U32 ($opt + 16)
    $exportRva = U32 ($opt + 112); $exportSize = U32 ($opt + 116)
    $importRva = U32 ($opt + 120); $importSize = U32 ($opt + 124)
    if ($entry -ne 0) { throw ('Expected no DLL entry point; found RVA 0x{0:X}.' -f $entry) }
    if ($importRva -ne 0 -or $importSize -ne 0) { throw 'Expected no ordinary import directory.' }
    if ($exportRva -eq 0 -or $exportSize -lt 40) { throw 'Mock export directory missing.' }
    $script:headersSize = [uint64](U32 ($opt + 60)); $script:sections = @()
    $sectionOffset = $opt + $optSize
    Check-Range $sectionOffset ([uint64]$count * 40)
    for ($i = 0; $i -lt $count; $i++) {
        $s = $sectionOffset + [uint64]$i * 40
        $script:sections += [pscustomobject]@{
            VA = [uint64](U32 ($s + 12)); RawSize = [uint64](U32 ($s + 16)); RawPtr = [uint64](U32 ($s + 20))
        }
    }
    $e = Rva-Offset $exportRva 40
    $base = U32 ($e + 16); $functions = U32 ($e + 20); $nameCount = U32 ($e + 24)
    Note "Mock parsed SHA-256: $parsedHash"
    Note ('PE x64 DLL; entry RVA 0x{0:X}; ordinary import RVA 0x{1:X}, size {2}' -f $entry, $importRva, $importSize)
    Note "Export ordinal base: $base; function slots: $functions; named exports: $nameCount"
    if ($base -ne 1 -or $functions -ne 20 -or $nameCount -ne 20) { throw 'Expected exactly 20 consecutive named export slots starting at ordinal 1.' }
    $fo = Rva-Offset (U32 ($e + 28)) ([uint64]$functions * 4)
    $no = Rva-Offset (U32 ($e + 32)) ([uint64]$nameCount * 4)
    $oo = Rva-Offset (U32 ($e + 36)) ([uint64]$nameCount * 2)
    $byName = New-Object 'System.Collections.Generic.Dictionary[string,object]' ([StringComparer]::Ordinal)
    $seenIndices = @{}; $seenTargets = @{}
    for ($i = 0; $i -lt $nameCount; $i++) {
        $name = Rva-String (U32 ($no + [uint64]$i * 4))
        $index = [int](U16 ($oo + [uint64]$i * 2))
        if ($index -ge $functions -or $seenIndices.ContainsKey($index) -or $byName.ContainsKey($name)) { throw 'Duplicate or invalid export name/ordinal index.' }
        $target = U32 ($fo + [uint64]$index * 4)
        if ($target -eq 0) { throw "Empty export: $name" }
        if ([uint64]$target -ge [uint64]$exportRva -and [uint64]$target -lt ([uint64]$exportRva + [uint64]$exportSize)) { throw "Unexpected PE forwarder: $name" }
        $null = Rva-Offset $target 1
        if ($seenTargets.ContainsKey($target)) { throw "Two exports have the same target RVA: $name" }
        $seenIndices[$index] = $true; $seenTargets[$target] = $true
        $byName.Add($name, [pscustomobject]@{ Ordinal = [uint64]$base + [uint64]$index; Target = $target })
    }
    for ($i = 0; $i -lt $names.Count; $i++) {
        $name = $names[$i]; $expectedOrdinal = $i + 1
        if (-not $byName.ContainsKey($name)) { throw "Missing expected case-sensitive export: $name" }
        $record = $byName[$name]
        if ($record.Ordinal -ne $expectedOrdinal) { throw "Wrong ordinal for $name : $($record.Ordinal), expected $expectedOrdinal." }
        Note ('  ordinal {0,2}: {1}; RVA 0x{2:X8}; source sentinel 0x{3:X8}' -f $record.Ordinal, $name, $record.Target, (0x484F4400 + $expectedOrdinal))
    }
    if ((Hash $path) -ne $parsedHash) { throw 'Mock file changed during inspection.' }
    Note 'PASS: PE export metadata has the expected 20 case-sensitive name/ordinal pairs and distinct non-forwarded file-backed targets.'
    Note 'Source sentinels are expectations only: machine code and runtime behavior were not validated.'
}
$before = @{}
try {
    Note 'BUILD ONLY: compiler and linker run; no generated binary, proxy, game, system DXGI or loader is loaded or executed.'
    Note 'DANGER: mock exports are not DXGI-compatible, even though their names and ordinals resemble DXGI.'
    Note 'No loader/game test, real forwarding, signature/ABI verification, or .hodmod integration is performed.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Game root: $root"
    Note "Work directory: $work"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) { throw 'Requires 64-bit Windows and 64-bit PowerShell.' }
    if (Test-Path -LiteralPath $rootChain) { throw 'Game-root dxgi.chain.dll already exists; stop and review its owner.' }
    foreach ($entry in @(@('Proxy', $proxyPath, $expectedProxy), @('Game', $gamePath, $expectedGame), @('RexRuntime', $rexPath, $expectedRex))) {
        $actual = Hash $entry[1]
        $before[$entry[0]] = $actual
        Note "$($entry[0]) disk SHA-256 before: $actual"
        if ($actual -ne $entry[2]) { throw "$($entry[0]) hash differs from the audited version; stopping." }
    }
    Note "Compiler path: $clang"
    Note "Compiler SHA-256: $(Hash $clang)"
    Note "Linker path: $linker"
    Note "Linker SHA-256: $(Hash $linker)"
    $source = Join-Path $work 'mock-chain.c'
    $def = Join-Path $work 'mock-chain.def'
    $object = Join-Path $work 'mock-chain.obj'
    $dll = Join-Path $work 'dxgi.chain.dll'
    $lib = Join-Path $work 'mock-chain.lib'
    $cLines = New-Object 'System.Collections.Generic.List[string]'
    $dLines = New-Object 'System.Collections.Generic.List[string]'
    $cLines.Add('/* SYNTHETIC TEST MOCK ONLY: these signatures are NOT DXGI. */')
    $dLines.Add('LIBRARY dxgi.chain'); $dLines.Add('EXPORTS')
    for ($i = 0; $i -lt $names.Count; $i++) {
        $ordinal = $i + 1; $name = $names[$i]
        $sentinel = '{0:X8}' -f (0x484F4400 + $ordinal)
        $cLines.Add("unsigned int $name(void) { return 0x${sentinel}u; }")
        $dLines.Add("    $name @$ordinal")
    }
    Save-Text $source (($cLines -join "`n") + "`n")
    Save-Text $def (($dLines -join "`n") + "`n")
    Invoke-Build $clang ("-x c -O2 -fno-builtin -c $(Arg-Path $source) -o $(Arg-Path $object)") 'compile-mock'
    Invoke-Build $linker ("/dll /noentry /nodefaultlib /machine:x64 /def:$(Arg-Path $def) /out:$(Arg-Path $dll) /implib:$(Arg-Path $lib) $(Arg-Path $object)") 'link-mock'
    foreach ($path in @($source, $def, $object, $dll, $lib)) { Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($path), (Hash $path)) }
    Note "`n=== Offline generated mock PE inspection ==="
    Inspect-Mock $dll
    Note 'BUILD AND METADATA INSPECTION SUCCEEDED. No mock binary or game code was executed.'
    Note 'Keep the mock in Research; a separate, reviewed test host/runner would be needed for dispatch tests.'
} catch {
    Note ('BUILD OR INSPECTION FAILED: ' + $_.Exception.Message)
} finally {
    foreach ($entry in @(@('Proxy', $proxyPath), @('Game', $gamePath), @('RexRuntime', $rexPath))) {
        try {
            $after = Hash $entry[1]
            Note "$($entry[0]) disk SHA-256 after: $after"
            if ($before.ContainsKey($entry[0])) { Note "$($entry[0]) unchanged: $($after -eq $before[$entry[0]])" }
        } catch { Note ("$($entry[0]) after-check failed: " + $_.Exception.Message) }
    }
    Note "Game-root chain exists after: $(Test-Path -LiteralPath $rootChain)"
    try { Save-Text $report (($lines -join "`r`n") + "`r`n"); Write-Host "`nReport: $report" }
    catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
