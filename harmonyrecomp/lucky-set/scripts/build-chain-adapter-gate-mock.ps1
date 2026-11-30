# BUILD ONLY: synthetic adapter/gate control. Run from the existing Research folder.
# Compiler/linker execute; generated code does not. No game memory or real plugin is accessed.
# This is not an installable framework, DXGI chain, .hodmod, or security sandbox.
$ErrorActionPreference = 'Stop'
$location = Get-Location
if ($location.Provider.Name -ne 'FileSystem') { throw 'Use the existing Research folder on the filesystem.' }
$research = $location.ProviderPath
if ((Split-Path -Leaf $research) -cne 'Research') { throw 'Run from the existing Research folder.' }
$root = Split-Path -Parent $research
if (-not $root) { throw 'Cannot resolve the game root as the parent of Research.' }
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$linker = Join-Path $root '.setup\toolchain\llvm\bin\lld-link.exe'
$game = Join-Path $root 'harmonyrecomp.exe'
$proxy = Join-Path $root 'dxgi.dll'
$rex = Join-Path $root 'rexruntime.dll'
$chain = Join-Path $root 'dxgi.chain.dll'
Write-Host "Research: $research"
Write-Host "Game root: $root"
if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) { throw 'Requires 64-bit Windows and 64-bit PowerShell; no build folder created.' }
foreach ($required in @($game, $proxy, $rex, $clang, $linker)) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) { throw "Missing input: $required. No build folder created." }
}
$work = Join-Path $research ('chain-adapter-gate-build-' + [guid]::NewGuid().ToString('N'))
if (Test-Path -LiteralPath $work) { throw 'Build folder already exists; refusing to reuse it.' }
New-Item -ItemType Directory -Path $work -ErrorAction Stop | Out-Null
$report = Join-Path $work 'build-report.txt'
$lines = New-Object 'System.Collections.Generic.List[string]'
$before = @{}
$failed = $false
$built = $false
$reportSaved = $false
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Hash-File([string] $p) { (Get-FileHash -LiteralPath $p -Algorithm SHA256 -ErrorAction Stop).Hash }
function Save-Text([string] $p, [string] $s) { [IO.File]::WriteAllText($p, $s, [Text.UTF8Encoding]::new($false)) }
function Arg-Path([string] $p) { '"' + $p.Replace('\', '/') + '"' }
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
$inputs = @(
    [pscustomobject]@{ Name='game'; Path=$game },
    [pscustomobject]@{ Name='proxy'; Path=$proxy },
    [pscustomobject]@{ Name='rex'; Path=$rex },
    [pscustomobject]@{ Name='compiler'; Path=$clang },
    [pscustomobject]@{ Name='linker'; Path=$linker }
)
try {
    Note 'BUILD ONLY. Compiler and linker execute; generated test executable does not.'
    Note 'No game, loader, proxy, chain, generated test binary or plugin is launched or loaded.'
    Note 'All IDs, target ranges, expected bytes, conflict claims and callbacks are synthetic.'
    Note 'No real loader state, mod package, game memory, patching or save is accessed.'
    Note 'This is not an installable framework, game test, production API or security sandbox.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Research: $research"
    Note "Game root: $root"
    Note "Build directory: $work"
    if ($PSCommandPath) { Note "Builder SHA-256: $(Hash-File $PSCommandPath)" }
    foreach ($e in $inputs) {
        $h = Hash-File $e.Path; $before[$e.Name] = $h
        Note "$($e.Name) path: $($e.Path)"
        Note "$($e.Name) SHA-256 before: $h"
    }
    Note 'Only the named inputs are fingerprinted; the loader executable and other files are not checked.'
    $chainBefore = Test-Path -LiteralPath $chain
    Note "Game-root dxgi.chain.dll exists before: $chainBefore"
    if ($chainBefore) { throw 'A game-root chain exists; stop and review before continuing.' }
    $mockSource = @'
/* Synthetic single-threaded adapter exercise. No plugin DLL, actual game module,
   real memory target, patch, loader state, hash calculation or game I/O is used. */
typedef unsigned int u32;
typedef unsigned char u8;
typedef unsigned long DWORD;
typedef void *Handle;
typedef int BOOL;
#define IMP __declspec(dllimport)
IMP Handle __stdcall GetStdHandle(DWORD);
IMP BOOL __stdcall WriteFile(Handle, const void *, DWORD, DWORD *, void *);
IMP void __stdcall ExitProcess(DWORD);
static void line(const char *s) {
    DWORD n=0,written=0; while(s[n]) ++n;
    WriteFile(GetStdHandle((DWORD)-11),s,n,&written,0);
    WriteFile(GetStdHandle((DWORD)-11),"\r\n",2,&written,0);
}
static void expect(int ok,const char *message) {
    if(!ok) { line("FAIL:"); line(message); ExitProcess(1); }
    line(message);
}
/* Numeric build tags are fictional, not cryptographic module fingerprints. */
struct Adapter { u32 build, offset, size; u8 expected[3]; };
static const struct Adapter adapters[] = {
    { 101u, 2u, 3u, { 0x31,0x42,0x53 } },
    { 202u, 5u, 2u, { 0x77,0x88,0x00 } }
};
struct Claim { u32 present, offset, size; };
struct Fixture { u32 build, size, calls; u8 bytes[8]; struct Claim other; };
enum Decision { ALLOW, UNKNOWN_BUILD, BAD_RANGE, BYTE_MISMATCH, CONFLICT };
static const struct Adapter *select_adapter(u32 build) {
    u32 i, matches=0; const struct Adapter *found=0;
    for(i=0;i<2u;++i) if(adapters[i].build==build) { found=&adapters[i]; ++matches; }
    return matches==1u ? found : 0;
}
/* Subtraction after offset check avoids overflow in bounds validation. */
static int valid_range(u32 offset,u32 size,u32 total) {
    return size!=0u && offset<=total && size<=total-offset;
}
static enum Decision check(const struct Fixture *f) {
    const struct Adapter *a=select_adapter(f->build); u32 i, end, other_end;
    if(!a) return UNKNOWN_BUILD;
    if(f->size>8u || a->size>3u || !valid_range(a->offset,a->size,f->size)) return BAD_RANGE;
    for(i=0;i<a->size;++i) if(f->bytes[a->offset+i]!=a->expected[i]) return BYTE_MISMATCH;
    if(f->other.present) {
        if(!valid_range(f->other.offset,f->other.size,f->size)) return BAD_RANGE;
        end=a->offset+a->size; other_end=f->other.offset+f->other.size;
        if(a->offset<other_end && f->other.offset<end) return CONFLICT;
    }
    return ALLOW;
}
/* Recheck the same synthetic state immediately before a local counter callback.
   This is not atomic and does not implement real locking or a patch transaction. */
static enum Decision start(struct Fixture *f) {
    enum Decision d=check(f);
    if(d==ALLOW) ++f->calls;
    return d;
}
static void reset(struct Fixture *f) {
    static const u8 initial[8]={0x10,0x20,0x31,0x42,0x53,0x77,0x88,0x90};
    u32 i; f->build=101u; f->size=8u; f->calls=0u;
    f->other.present=0u; f->other.offset=0u; f->other.size=0u;
    for(i=0;i<8u;++i) f->bytes[i]=initial[i];
}
void mainCRTStartup(void) {
    struct Fixture f; enum Decision d;
    reset(&f);
    expect(select_adapter(101u)!=0 && select_adapter(202u)!=0 && select_adapter(999u)==0,
           "PASS synthetic adapter selection");
    expect(check(&f)==ALLOW && start(&f)==ALLOW && f.calls==1u,
           "PASS build 101 expected bytes allow callback");
    reset(&f); f.build=202u;
    expect(check(&f)==ALLOW && start(&f)==ALLOW && f.calls==1u,
           "PASS build 202 expected bytes allow callback");
    reset(&f); f.build=999u;
    expect(check(&f)==UNKNOWN_BUILD && start(&f)==UNKNOWN_BUILD && f.calls==0u,
           "PASS unknown build denied before callback");
    reset(&f); f.bytes[3]^=1u;
    expect(check(&f)==BYTE_MISMATCH && start(&f)==BYTE_MISMATCH && f.calls==0u,
           "PASS mismatched target bytes denied before callback");
    reset(&f); f.other.present=1u; f.other.offset=3u; f.other.size=2u;
    expect(check(&f)==CONFLICT && start(&f)==CONFLICT && f.calls==0u,
           "PASS overlapping synthetic claim denied before callback");
    reset(&f); f.other.present=1u; f.other.offset=5u; f.other.size=2u;
    expect(check(&f)==ALLOW && start(&f)==ALLOW && f.calls==1u,
           "PASS adjacent nonoverlapping claim allowed");
    reset(&f); f.size=4u;
    expect(check(&f)==BAD_RANGE && start(&f)==BAD_RANGE && f.calls==0u,
           "PASS truncated target range denied before callback");
    reset(&f); f.other.present=1u; f.other.offset=0xFFFFFFFFu; f.other.size=2u;
    expect(check(&f)==BAD_RANGE && start(&f)==BAD_RANGE && f.calls==0u,
           "PASS invalid overflowing claim denied before callback");
    reset(&f); d=check(&f); f.bytes[4]^=1u;
    expect(d==ALLOW && start(&f)==BYTE_MISMATCH && f.calls==0u,
           "PASS changed bytes rejected at callback recheck");
    reset(&f); d=check(&f); f.other.present=1u; f.other.offset=2u; f.other.size=1u;
    expect(d==ALLOW && start(&f)==CONFLICT && f.calls==0u,
           "PASS new conflict rejected at callback recheck");
    line("ALL SYNTHETIC ADAPTER GATE CONTROLS PASSED. No game integration tested.");
    ExitProcess(0);
}
'@
    $source = Join-Path $work 'mock-adapter-gate.c'
    $obj = Join-Path $work 'mock-adapter-gate.obj'
    $exe = Join-Path $work 'mock-adapter-gate.exe'
    Save-Text $source $mockSource
    Invoke-Build $clang ("-x c -O2 -fno-builtin -c $(Arg-Path $source) -o $(Arg-Path $obj)") 'compile-adapter-gate'
    Invoke-Build $clang ("-nostartfiles -nostdlib -fuse-ld=lld-link -Wl,/entry:mainCRTStartup -Wl,/subsystem:console -Wl,/nodefaultlib $(Arg-Path $obj) -lkernel32 -o $(Arg-Path $exe)") 'link-adapter-gate'
    foreach ($p in @($source, $obj, $exe)) { Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($p), (Hash-File $p)) }
    $built = $true
    Note 'Compile and link completed. No generated code was run.'
    Note 'Do not run the executable directly or install it; a separate reviewed runner is required.'
} catch {
    $failed = $true
    Note ('BUILD INCOMPLETE OR FAILED: ' + $_.Exception.Message)
} finally {
    foreach ($e in $inputs) {
        try {
            $h = Hash-File $e.Path
            Note "$($e.Name) SHA-256 after: $h"
            if ($before.ContainsKey($e.Name)) {
                $same = $h -eq $before[$e.Name]
                Note "$($e.Name) unchanged: $same"
                if (-not $same) { $failed = $true }
            } else { $failed = $true; Note "$($e.Name) not checked before build." }
        } catch { $failed = $true; Note ("$($e.Name) after-check failed: " + $_.Exception.Message) }
    }
    $chainAfter = Test-Path -LiteralPath $chain
    Note "Game-root dxgi.chain.dll exists after: $chainAfter"
    if ($chainAfter) { $failed = $true }
    if ($built -and -not $failed) { Note 'BUILD CHECKS PASSED: compile/link only; runtime checks have not run.' }
    else { Note 'BUILD CHECKS NOT PASSED: review errors and after-checks.' }
    try {
        Save-Text $report (($lines -join "`r`n") + "`r`n")
        $reportSaved = $true
        Write-Host "`nReport: $report"
    } catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
if (-not $built -or $failed -or -not $reportSaved) { exit 1 }
