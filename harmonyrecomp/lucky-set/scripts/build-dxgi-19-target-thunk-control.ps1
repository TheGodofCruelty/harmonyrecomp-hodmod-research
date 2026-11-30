# BUILD ONLY: x64 test thunks with externally supplied targets, not a DXGI implementation.
# Never install, run directly, or use with the game, HoD Tools, or a real DXGI client.
# The slots start NULL: calling ANY thunk before successful test-host configuration
# can crash. Configuration is single-threaded and is NOT a production design.
# From the game root in 64-bit PowerShell. Outputs are only under ./Research/.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$work = Join-Path $research ('dxgi-19-target-thunk-build-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$report = Join-Path $work 'build-report.txt'
$proxy = Join-Path $root 'dxgi.dll'
$game = Join-Path $root 'harmonyrecomp.exe'
$rex = Join-Path $root 'rexruntime.dll'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$system = Join-Path ([Environment]::GetFolderPath('System')) 'dxgi.dll'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$linker = Join-Path $root '.setup\toolchain\llvm\bin\lld-link.exe'
$expectedProxy = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$expectedGame = '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
$expectedRex = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'
$expectedSystem = 'D6E1AEB795EAF1161C8709B12D36AFD2707723CB0AAADE3AEB55EAEE3E53F466'
# Ordinals are the proxy's, NOT necessarily the system DLL's.
$exports = @(
    [pscustomobject]@{Name='ApplyCompatResolutionQuirking'; Ordinal=1},
    [pscustomobject]@{Name='CompatString'; Ordinal=2},
    [pscustomobject]@{Name='CompatValue'; Ordinal=3},
    [pscustomobject]@{Name='DXGIDumpJournal'; Ordinal=4},
    [pscustomobject]@{Name='PIXBeginCapture'; Ordinal=5},
    [pscustomobject]@{Name='PIXEndCapture'; Ordinal=6},
    [pscustomobject]@{Name='PIXGetCaptureState'; Ordinal=7},
    [pscustomobject]@{Name='SetAppCompatStringPointer'; Ordinal=8},
    [pscustomobject]@{Name='UpdateHMDEmulationStatus'; Ordinal=9},
    [pscustomobject]@{Name='CreateDXGIFactory'; Ordinal=10},
    [pscustomobject]@{Name='CreateDXGIFactory1'; Ordinal=11},
    [pscustomobject]@{Name='CreateDXGIFactory2'; Ordinal=12},
    [pscustomobject]@{Name='DXGID3D10CreateDevice'; Ordinal=13},
    [pscustomobject]@{Name='DXGID3D10CreateLayeredDevice'; Ordinal=14},
    [pscustomobject]@{Name='DXGID3D10GetLayeredDeviceSize'; Ordinal=15},
    [pscustomobject]@{Name='DXGID3D10RegisterLayers'; Ordinal=16},
    [pscustomobject]@{Name='DXGIDeclareAdapterRemovalSupport'; Ordinal=17},
    [pscustomobject]@{Name='DXGIGetDebugInterface1'; Ordinal=19},
    [pscustomobject]@{Name='DXGIReportAdapterConfiguration'; Ordinal=20}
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
# Bounds-checked PE reader. It reads bytes only, never loads the output DLL.
function Check-Range([uint64] $o, [uint64] $n) {
    $size = [uint64]$script:peBytes.LongLength
    if ($o -gt $size -or $n -gt ($size - $o)) { throw "File range out of bounds: $o + $n" }
}
function U16([uint64] $o) { Check-Range $o 2; return [BitConverter]::ToUInt16($script:peBytes, [int]$o) }
function U32([uint64] $o) { Check-Range $o 4; return [BitConverter]::ToUInt32($script:peBytes, [int]$o) }
function File-Offset([uint32] $rva, [uint64] $length) {
    $r = [uint64]$rva
    if ($r -lt $script:headerSize) {
        if ($length -gt ($script:headerSize - $r)) { throw 'RVA crosses headers.' }
        Check-Range $r $length; return $r
    }
    $matches = @($script:sections | Where-Object { $r -ge $_.VA -and ($r - $_.VA) -lt $_.RawSize })
    if ($matches.Count -ne 1) { throw "RVA $rva has $($matches.Count) file-backed section matches." }
    $s = $matches[0]; $delta = $r - $s.VA
    if ($length -gt ($s.RawSize - $delta)) { throw 'RVA crosses file-backed section.' }
    $o = $s.RawPtr + $delta; Check-Range $o $length; return $o
}
function Rva-String([uint32] $rva) {
    $chars = New-Object 'System.Collections.Generic.List[byte]'
    for ($i = 0; $i -lt 512; $i++) {
        $next = [uint64]$rva + [uint64]$i
        if ($next -gt [uint32]::MaxValue) { throw 'String RVA overflow.' }
        $b = $script:peBytes[[int](File-Offset ([uint32]$next) 1)]
        if ($b -eq 0) { return [Text.Encoding]::ASCII.GetString($chars.ToArray()) }
        if ($b -lt 32 -or $b -gt 126) { throw 'Non-printable export name.' }
        $chars.Add($b)
    }
    throw 'Unterminated export name.'
}
function Inspect-Image([string] $path) {
    $item = Get-Item -LiteralPath $path -ErrorAction Stop
    if ($item.Length -gt 16777216) { throw 'Image exceeds 16 MiB.' }
    $script:peBytes = [IO.File]::ReadAllBytes($item.FullName)
    $sha = [Security.Cryptography.SHA256]::Create()
    try { $parsedHash = ([BitConverter]::ToString($sha.ComputeHash($script:peBytes))).Replace('-', '') }
    finally { $sha.Dispose() }
    if ((U16 0) -ne 0x5A4D) { throw 'MZ signature missing.' }
    $pe = [uint64](U32 0x3C)
    if ($pe -gt 1048576 -or (U32 $pe) -ne 0x4550) { throw 'Invalid PE signature.' }
    $coff = $pe + 4; $count = U16 ($coff + 2); $optSize = U16 ($coff + 16)
    if ((U16 $coff) -ne 0x8664 -or $count -eq 0 -or $count -gt 96 -or ((U16 ($coff + 18)) -band 0x2000) -eq 0) { throw 'Expected x64 DLL.' }
    $opt = $coff + 20; Check-Range $opt $optSize
    if ($optSize -lt 128 -or (U16 $opt) -ne 0x20B -or (U32 ($opt + 108)) -lt 2) { throw 'Expected PE32+ with export and import directories.' }
    $entry = U32 ($opt + 16); $er = U32 ($opt + 112); $es = U32 ($opt + 116)
    $ir = U32 ($opt + 120); $is = U32 ($opt + 124)
    if ($entry -ne 0 -or $ir -ne 0 -or $is -ne 0) { throw 'Expected no entry point and no ordinary import directory.' }
    if ($er -eq 0 -or $es -lt 40) { throw 'Export directory missing.' }
    $script:headerSize = [uint64](U32 ($opt + 60)); $script:sections = @()
    $sectionOffset = $opt + $optSize; Check-Range $sectionOffset ([uint64]$count * 40)
    for ($i = 0; $i -lt $count; $i++) {
        $s = $sectionOffset + [uint64]$i * 40
        $script:sections += [pscustomobject]@{
            VA=[uint64](U32 ($s + 12)); VirtualSize=[uint64](U32 ($s + 8));
            RawSize=[uint64](U32 ($s + 16)); RawPtr=[uint64](U32 ($s + 20)); Flags=(U32 ($s + 36))
        }
    }
    $e = File-Offset $er 40
    $base = U32 ($e + 16); $funcCount = U32 ($e + 20); $nameCount = U32 ($e + 24)
    if ($base -ne 1 -or $funcCount -ne 21 -or $nameCount -ne 20) { throw "Expected base 1, 21 slots and 20 names; got $base / $funcCount / $nameCount." }
    $fo = File-Offset (U32 ($e + 28)) ([uint64]$funcCount * 4)
    $no = File-Offset (U32 ($e + 32)) ([uint64]$nameCount * 4)
    $oo = File-Offset (U32 ($e + 36)) ([uint64]$nameCount * 2)
    if ((U32 ($fo + 17 * 4)) -ne 0) { throw 'Ordinal 18 must be an empty export slot.' }
    $expected = New-Object 'System.Collections.Generic.Dictionary[string,int]' ([StringComparer]::Ordinal)
    foreach ($x in $exports) { $expected.Add($x.Name, [int]$x.Ordinal) }
    $expected.Add('ProbeConfigure', 21)
    $seen = New-Object 'System.Collections.Generic.Dictionary[string,uint32]' ([StringComparer]::Ordinal)
    $indices = @{}
    for ($i = 0; $i -lt $nameCount; $i++) {
        $name = Rva-String (U32 ($no + [uint64]$i * 4))
        $idx = [int](U16 ($oo + [uint64]$i * 2))
        if ($idx -ge $funcCount -or $indices.ContainsKey($idx) -or $seen.ContainsKey($name) -or -not $expected.ContainsKey($name)) { throw "Unexpected or duplicate export: $name" }
        $ordinal = [int]$base + $idx
        if ($ordinal -ne $expected[$name]) { throw "Wrong ordinal for $name : $ordinal" }
        $target = U32 ($fo + [uint64]$idx * 4)
        if ($target -eq 0 -or ([uint64]$target -ge [uint64]$er -and [uint64]$target -lt ([uint64]$er + [uint64]$es))) { throw "Empty or forwarded target: $name" }
        $null = File-Offset $target 1
        $indices[$idx] = $true; $seen.Add($name, $target)
    }
    $targets = @{}; $slotBase = $null
    for ($i = 0; $i -lt $exports.Count; $i++) {
        $x = $exports[$i]; $rva = $seen[$x.Name]
        if ($targets.ContainsKey($rva)) { throw "Duplicate thunk RVA: $($x.Name)" }
        $targets[$rva] = $true; $o = File-Offset $rva 6
        if ($script:peBytes[[int]$o] -ne 0xFF -or $script:peBytes[[int]($o + 1)] -ne 0x25) { throw "Expected x64 RIP-relative indirect jump: $($x.Name)" }
        $disp = [BitConverter]::ToInt32($script:peBytes, [int]($o + 2))
        $slot = [int64]$rva + 6 + [int64]$disp
        if ($slot -lt 0 -or $slot -gt ([uint32]::MaxValue - 8)) { throw 'Slot RVA outside supported range.' }
        if ($null -eq $slotBase) { $slotBase = $slot }
        if ($slot -ne ($slotBase + 8 * $i)) { throw "Unexpected slot sequence: $($x.Name)" }
        $slotSections = @($script:sections | Where-Object {
            $span = [Math]::Max($_.VirtualSize, $_.RawSize)
            $slot -ge $_.VA -and ($slot + 8) -le ($_.VA + $span) -and (([uint64]$_.Flags -band [uint64]2147483648) -ne 0)
        })
        if ($slotSections.Count -ne 1) { throw "Slot does not lie wholly in one writable section: $($x.Name)" }
        Note ('  ordinal {0,2}: {1}; thunk RVA 0x{2:X}; writable slot RVA 0x{3:X}' -f $x.Ordinal, $x.Name, $rva, $slot)
    }
    if ($targets.ContainsKey($seen['ProbeConfigure'])) { throw 'Configuration function aliases a thunk.' }
    if ((Hash $path) -ne $parsedHash) { throw 'Image changed during inspection.' }
    Note "Parsed SHA-256: $parsedHash"
    Note 'PASS: 19 expected thunk exports, ordinal 18 hole, and ProbeConfigure @21.'
    Note 'PASS: 19 distinct FF 25 RIP-relative jump entries reference consecutive writable slots.'
    Note 'Inspection does not prove configuration behavior, initial memory contents, caller ABI, or runtime correctness.'
}
$before = @{}
try {
    Note 'BUILD ONLY: compiler/linker execute; no generated DLL, proxy, system DXGI, loader or game is loaded or run.'
    Note 'TEST-ONLY, HOST-CONFIGURED THUNKS. NULL target calls can crash. NEVER install or use with the game.'
    Note 'The missing proxy ordinal 18 is intentionally not exported; its actual runtime behavior is not tested here.'
    Note 'No real DXGI target is selected here. No game, ABI, initialization, concurrency, mod, or compatibility test.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Game root: $root"
    Note "Work directory: $work"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) { throw 'Requires 64-bit Windows and 64-bit PowerShell.' }
    if (Test-Path -LiteralPath $rootChain) { throw 'Game-root dxgi.chain.dll exists; stop and review its owner.' }
    foreach ($x in @(@('Proxy',$proxy,$expectedProxy), @('Game',$game,$expectedGame), @('RexRuntime',$rex,$expectedRex), @('SystemDXGI',$system,$expectedSystem))) {
        $value = Hash $x[1]; $before[$x[0]] = $value
        Note "$($x[0]) SHA-256 before: $value"
        if ($value -ne $x[2]) { throw "$($x[0]) differs from the reviewed input; stop and review." }
    }
    Note "Compiler SHA-256: $(Hash $clang)"
    Note "Linker SHA-256: $(Hash $linker)"
    $asm = New-Object 'System.Collections.Generic.List[string]'
    $def = New-Object 'System.Collections.Generic.List[string]'
    $c = New-Object 'System.Collections.Generic.List[string]'
    $asm.Add('.text'); $def.Add('LIBRARY dxgi.chain'); $def.Add('EXPORTS')
    $c.Add('/* TEST ONLY. No concurrent calls/configuration; no automatic init. */')
    $c.Add('void *g_slots[19] = {0};')
    $c.Add('static int configured = 0;')
    $c.Add('int ProbeConfigure(void *const *p, unsigned int count) {')
    $c.Add('    if (configured || !p || count != 19) return 0;')
    for ($i = 0; $i -lt $exports.Count; $i++) { $c.Add("    if (!p[$i]) return 0;") }
    for ($i = 0; $i -lt $exports.Count; $i++) { $c.Add("    g_slots[$i] = p[$i];") }
    $c.Add('    configured = 1; return 1;')
    $c.Add('}')
    for ($i = 0; $i -lt $exports.Count; $i++) {
        $name = $exports[$i].Name; $ordinal = $exports[$i].Ordinal; $offset = 8 * $i
        $asm.Add(".globl $name"); $asm.Add("$($name):")
        $asm.Add("    jmpq *g_slots+$offset(%rip)")
        $def.Add("    $name @$ordinal")
    }
    $def.Add('    ProbeConfigure @21')
    $asmPath = Join-Path $work 'thunks.s'; $cPath = Join-Path $work 'configure.c'; $defPath = Join-Path $work 'thunks.def'
    $asmObj = Join-Path $work 'thunks.obj'; $cObj = Join-Path $work 'configure.obj'
    $dll = Join-Path $work 'dxgi.chain.dll'; $lib = Join-Path $work 'thunks.lib'
    Save-Text $asmPath (($asm -join "`n") + "`n")
    Save-Text $cPath (($c -join "`n") + "`n")
    Save-Text $defPath (($def -join "`n") + "`n")
    Invoke-Build $clang ("-x assembler -c $(Arg-Path $asmPath) -o $(Arg-Path $asmObj)") 'compile-thunks'
    Invoke-Build $clang ("-x c -O2 -fno-builtin -c $(Arg-Path $cPath) -o $(Arg-Path $cObj)") 'compile-configure'
    Invoke-Build $linker ("/dll /noentry /nodefaultlib /machine:x64 /def:$(Arg-Path $defPath) /out:$(Arg-Path $dll) /implib:$(Arg-Path $lib) $(Arg-Path $asmObj) $(Arg-Path $cObj)") 'link-thunks'
    foreach ($p in @($asmPath,$cPath,$defPath,$asmObj,$cObj,$dll,$lib)) { Note ('SHA-256 {0}: {1}' -f [IO.Path]::GetFileName($p), (Hash $p)) }
    Note "`n=== Offline PE inspection ==="
    Inspect-Image $dll
    Note 'BUILD AND OFFLINE INSPECTION SUCCEEDED. No output binary was executed.'
    Note 'Do not run the generated DLL. A separately reviewed host and runner are required.'
} catch {
    Note ('BUILD OR INSPECTION FAILED: ' + $_.Exception.Message)
} finally {
    foreach ($x in @(@('Proxy',$proxy), @('Game',$game), @('RexRuntime',$rex), @('SystemDXGI',$system))) {
        try {
            $after = Hash $x[1]; Note "$($x[0]) SHA-256 after: $after"
            if ($before.ContainsKey($x[0])) { Note "$($x[0]) unchanged: $($after -eq $before[$x[0]])" }
        } catch { Note ("$($x[0]) after-check failed: " + $_.Exception.Message) }
    }
    Note "Game-root chain exists after: $(Test-Path -LiteralPath $rootChain)"
    try { Save-Text $report (($lines -join "`r`n") + "`r`n"); Write-Host "`nReport: $report" }
    catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
