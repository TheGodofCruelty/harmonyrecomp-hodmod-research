# BUILD ONLY: synthetic registration + adapter-gate control; run from Research.
# Do not run the resulting EXE or DLLs directly or install them. A separately
# reviewed runner is required. This is not a game mod, chain or security sandbox.
$ErrorActionPreference = 'Stop'
$location = Get-Location
if ($location.Provider.Name -ne 'FileSystem') { throw 'Run from the existing Research filesystem folder.' }
$research = $location.ProviderPath
if ((Split-Path -Leaf $research) -cne 'Research') { throw 'Run from the existing Research folder.' }
$root = Split-Path -Parent $research
if (-not $root) { throw 'Cannot resolve game root as parent of Research.' }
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
if (Test-Path -LiteralPath $chain) { throw 'Game-root dxgi.chain.dll exists; review it before continuing. No build folder created.' }
$work = Join-Path $research ('chain-combined-gate-build-' + [guid]::NewGuid().ToString('N'))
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
    Note 'BUILD ONLY. Compiler and linker execute; generated host and fixtures do not.'
    Note 'No game, loader, proxy, chain, generated binary or plugin is launched or loaded.'
    Note 'All registration states, consent, build IDs, byte buffers, claims and callbacks are synthetic.'
    Note 'No real loader state, .hodmod, game memory, patching or save is accessed.'
    Note 'Not an installable framework, production ABI, game test or security sandbox.'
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
    Note 'Only named inputs are fingerprinted; the loader executable and other files are not checked.'
    $chainBefore = Test-Path -LiteralPath $chain
    Note "Game-root dxgi.chain.dll exists before: $chainBefore"
    if ($chainBefore) { throw 'A game-root chain appeared; stop and review before continuing.' }
    $api = @'
/* Test-only ABI; not a production plugin interface. */
typedef unsigned int u32;
typedef struct MockPluginV1 {
    u32 struct_size;
    u32 abi_version;
    const char *id;
    u32 (*on_start)(void);
} MockPluginV1;
typedef const MockPluginV1 *(*MockQuery)(void);
typedef u32 (*MockCallCount)(void);
'@
    $plugin = @'
#include "mock-api.h"
static u32 calls;
static u32 on_start(void) { ++calls; return 0x4D4F434Bu; }
static const MockPluginV1 descriptor = { sizeof(MockPluginV1), @ABI@u, "@ID@", on_start };
__declspec(dllexport) const MockPluginV1 *MockPlugin_Query(void) { return &descriptor; }
__declspec(dllexport) u32 MockPlugin_CallCount(void) { return calls; }
'@
    $mockHost = @'
/* Single-threaded synthetic control. Native load/query can execute code BEFORE
   ABI and ID validation. No actual game, loader, mods, hooks, or patching. */
#include "mock-api.h"
typedef __WCHAR_TYPE__ W;
typedef unsigned char u8;
typedef void *Handle;
typedef unsigned long DWORD;
typedef int BOOL;
#define IMP __declspec(dllimport)
IMP DWORD __stdcall GetModuleFileNameW(Handle, W *, DWORD);
IMP Handle __stdcall GetModuleHandleW(const W *);
IMP Handle __stdcall LoadLibraryW(const W *);
IMP void * __stdcall GetProcAddress(Handle, const char *);
IMP BOOL __stdcall FreeLibrary(Handle);
IMP Handle __stdcall GetStdHandle(DWORD);
IMP BOOL __stdcall WriteFile(Handle, const void *, DWORD, DWORD *, void *);
IMP void __stdcall ExitProcess(DWORD);
static W directory[32768], path[32768];
static u32 loads, callbacks;
static void line(const char *s) {
    DWORD n=0,w=0; while(s[n]) ++n;
    WriteFile(GetStdHandle((DWORD)-11),s,n,&w,0);
    WriteFile(GetStdHandle((DWORD)-11),"\r\n",2,&w,0);
}
static void fail(const char *s) { line("FAIL:"); line(s); ExitProcess(1); }
static int eq(const char *a,const char *b) {
    u32 i; if(!a || !b) return 0;
    for(i=0;i<128u;++i) { if(a[i]!=b[i]) return 0; if(!a[i]) return 1; }
    return 0;
}
static void path_for(const W *name) {
    u32 i=0,j=0;
    while(directory[i]) { if(i>=32700u) fail("directory too long"); path[i]=directory[i]; ++i; }
    while(name[j]) { if(i+j>=32767u) fail("fixture path too long"); path[i+j]=name[j]; ++j; }
    path[i+j]=0;
}
struct Registration { const char *id; const W *file; int state, consent; };
static int duplicate(const struct Registration *r,u32 n,u32 index) {
    u32 i; for(i=0;i<n;++i) if(i!=index && eq(r[i].id,r[index].id)) return 1;
    return 0;
}
struct Adapter { u32 build, offset, size; u8 expected[3]; };
static const struct Adapter adapters[] = {
    {101u,2u,3u,{0x31,0x42,0x53}}, {202u,5u,2u,{0x77,0x88,0}}
};
struct Fixture { u32 build,size; u8 bytes[8]; u32 has_claim,claim_offset,claim_size; };
enum Gate { OK, UNKNOWN_BUILD, BAD_RANGE, BAD_BYTES, CONFLICT };
static int valid_range(u32 offset,u32 size,u32 total) {
    return size!=0u && offset<=total && size<=total-offset;
}
static enum Gate check(const struct Fixture *f) {
    const struct Adapter *a=0; u32 i,matches=0,end,other_end;
    for(i=0;i<2u;++i) if(adapters[i].build==f->build) { a=&adapters[i]; ++matches; }
    if(matches!=1u) return UNKNOWN_BUILD;
    if(f->size>8u || a->size>3u || !valid_range(a->offset,a->size,f->size)) return BAD_RANGE;
    for(i=0;i<a->size;++i) if(f->bytes[a->offset+i]!=a->expected[i]) return BAD_BYTES;
    if(f->has_claim) {
        if(!valid_range(f->claim_offset,f->claim_size,f->size)) return BAD_RANGE;
        end=a->offset+a->size; other_end=f->claim_offset+f->claim_size;
        if(a->offset<other_end && f->claim_offset<end) return CONFLICT;
    }
    return OK;
}
static void reset(struct Fixture *f) {
    static const u8 initial[8]={0x10,0x20,0x31,0x42,0x53,0x77,0x88,0x90};
    u32 i; f->build=101u; f->size=8u; f->has_claim=0u;
    f->claim_offset=0u; f->claim_size=0u;
    for(i=0;i<8u;++i) f->bytes[i]=initial[i];
}
enum Result { ACCEPT, SKIP_REGISTRATION, SKIP_GATE, REJECT_ABI_ID, REJECT_RECHECK, ERROR };
/* mutate=1/2 simulates a byte/conflict change AFTER query but BEFORE recheck.
   Rechecking and callback are not atomic. Query itself is native code execution. */
static enum Result apply(const struct Registration *r,u32 n,u32 index,struct Fixture *f,int mutate) {
    Handle m; MockQuery query; MockCallCount count; const MockPluginV1 *p; enum Result result;
    if(duplicate(r,n,index) || r[index].state!=1 || r[index].consent!=1) return SKIP_REGISTRATION;
    if(check(f)!=OK) return SKIP_GATE;
    path_for(r[index].file); ++loads; m=LoadLibraryW(path);
    if(!m) return ERROR;
    query=(MockQuery)GetProcAddress(m,"MockPlugin_Query");
    count=(MockCallCount)GetProcAddress(m,"MockPlugin_CallCount");
    if(!query || !count) { FreeLibrary(m); return ERROR; }
    p=query();
    if(count()!=0u) { FreeLibrary(m); return ERROR; }
    if(!p || p->struct_size!=sizeof(MockPluginV1) || p->abi_version!=1u ||
       !eq(p->id,r[index].id) || !p->on_start) result=REJECT_ABI_ID;
    else {
        if(mutate==1) f->bytes[3]^=1u;
        if(mutate==2) { f->has_claim=1u; f->claim_offset=3u; f->claim_size=1u; }
        if(check(f)!=OK) result=REJECT_RECHECK;
        else {
            ++callbacks;
            if(p->on_start()!=0x4D4F434Bu || count()!=1u) { FreeLibrary(m); return ERROR; }
            result=ACCEPT;
        }
    }
    if(result!=ACCEPT && count()!=0u) { FreeLibrary(m); return ERROR; }
    if(!FreeLibrary(m)) return ERROR;
    return result;
}
static void test(const struct Registration *r,u32 n,u32 index,struct Fixture *f,int mutate,
                 enum Result want,u32 want_loads,u32 want_calls,const char *msg) {
    enum Result got; loads=0; callbacks=0;
    if(GetModuleHandleW(r[index].file)!=0) fail("fixture unexpectedly already loaded");
    got=apply(r,n,index,f,mutate);
    if(got!=want || loads!=want_loads || callbacks!=want_calls || GetModuleHandleW(r[index].file)!=0) fail(msg);
    line(msg);
}
void mainCRTStartup(void) {
    DWORD n,i; struct Fixture f;
    static const W good[]=L"mock-plugin-good.dll";
    static const W badabi[]=L"mock-plugin-bad-abi.dll";
    static const W badid[]=L"mock-plugin-bad-id.dll";
    static const struct Registration dup[]={{"mock.plugin",good,1,1},{"mock.plugin",good,1,1}};
    static const struct Registration off[]={{"mock.plugin",good,0,1}};
    static const struct Registration unknown[]={{"mock.plugin",good,-1,1}};
    static const struct Registration no_consent[]={{"mock.plugin",good,1,0}};
    static const struct Registration abi[]={{"mock.plugin",badabi,1,1}};
    static const struct Registration id[]={{"mock.plugin",badid,1,1}};
    static const struct Registration on[]={{"mock.plugin",good,1,1}};
    n=GetModuleFileNameW(0,directory,32768);
    if(!n || n>=32700u) fail("cannot identify host directory");
    i=n; while(i && directory[i-1]!=L'\\' && directory[i-1]!=L'/') --i;
    if(!i) fail("host path has no directory");
    directory[i]=0;
    reset(&f); test(dup,2,0,&f,0,SKIP_REGISTRATION,0,0,"PASS duplicate rejected before load");
    reset(&f); test(dup,2,1,&f,0,SKIP_REGISTRATION,0,0,"PASS duplicate peer rejected before load");
    reset(&f); test(off,1,0,&f,0,SKIP_REGISTRATION,0,0,"PASS OFF rejected before load");
    reset(&f); test(unknown,1,0,&f,0,SKIP_REGISTRATION,0,0,"PASS unknown state rejected before load");
    reset(&f); test(no_consent,1,0,&f,0,SKIP_REGISTRATION,0,0,"PASS no consent rejected before load");
    reset(&f); f.build=999u; test(on,1,0,&f,0,SKIP_GATE,0,0,"PASS unknown build rejected before load");
    reset(&f); f.bytes[3]^=1u; test(on,1,0,&f,0,SKIP_GATE,0,0,"PASS bad target bytes rejected before load");
    reset(&f); f.has_claim=1u; f.claim_offset=3u; f.claim_size=2u;
    test(on,1,0,&f,0,SKIP_GATE,0,0,"PASS overlap rejected before load");
    reset(&f); f.size=4u; test(on,1,0,&f,0,SKIP_GATE,0,0,"PASS truncated target rejected before load");
    reset(&f); f.has_claim=1u; f.claim_offset=0xFFFFFFFFu; f.claim_size=2u;
    test(on,1,0,&f,0,SKIP_GATE,0,0,"PASS invalid claim rejected before load");
    reset(&f); test(abi,1,0,&f,0,REJECT_ABI_ID,1,0,"PASS bad ABI loaded then rejected without callback");
    reset(&f); test(id,1,0,&f,0,REJECT_ABI_ID,1,0,"PASS bad ID loaded then rejected without callback");
    reset(&f); test(on,1,0,&f,1,REJECT_RECHECK,1,0,"PASS changed bytes rejected after load before callback");
    reset(&f); test(on,1,0,&f,2,REJECT_RECHECK,1,0,"PASS new overlap rejected after load before callback");
    reset(&f); test(on,1,0,&f,0,ACCEPT,1,1,"PASS build 101 accepted and callback called once");
    reset(&f); f.build=202u; test(on,1,0,&f,0,ACCEPT,1,1,"PASS build 202 accepted and callback called once");
    reset(&f); f.has_claim=1u; f.claim_offset=5u; f.claim_size=2u;
    test(on,1,0,&f,0,ACCEPT,1,1,"PASS adjacent claim accepted and callback called once");
    line("ALL COMBINED SYNTHETIC CONTROLS PASSED. No game integration tested.");
    ExitProcess(0);
}
'@
    $apiPath = Join-Path $work 'mock-api.h'
    $hostPath = Join-Path $work 'mock-combined-host.c'
    Save-Text $apiPath $api
    Save-Text $hostPath $mockHost
    $fixtures = @(
        [pscustomobject]@{ Name='good'; Abi='1'; Id='mock.plugin' },
        [pscustomobject]@{ Name='bad-abi'; Abi='2'; Id='mock.plugin' },
        [pscustomobject]@{ Name='bad-id'; Abi='1'; Id='other.plugin' }
    )
    foreach ($f in $fixtures) {
        $source = Join-Path $work ('mock-plugin-' + $f.Name + '.c')
        $obj = Join-Path $work ('mock-plugin-' + $f.Name + '.obj')
        $dll = Join-Path $work ('mock-plugin-' + $f.Name + '.dll')
        $lib = Join-Path $work ('mock-plugin-' + $f.Name + '.lib')
        Save-Text $source ($plugin.Replace('@ABI@', $f.Abi).Replace('@ID@', $f.Id))
        Invoke-Build $clang ("-x c -O2 -fno-builtin -c $(Arg-Path $source) -o $(Arg-Path $obj)") ('compile-' + $f.Name)
        Invoke-Build $linker ("/dll /noentry /nodefaultlib /machine:x64 /out:$(Arg-Path $dll) /implib:$(Arg-Path $lib) $(Arg-Path $obj)") ('link-' + $f.Name)
        foreach ($p in @($source,$obj,$dll,$lib)) { Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($p), (Hash-File $p)) }
    }
    $hostObj = Join-Path $work 'mock-combined-host.obj'
    $hostExe = Join-Path $work 'mock-combined-host.exe'
    Invoke-Build $clang ("-x c -O2 -fno-builtin -c $(Arg-Path $hostPath) -o $(Arg-Path $hostObj)") 'compile-host'
    Invoke-Build $clang ("-nostartfiles -nostdlib -fuse-ld=lld-link -Wl,/entry:mainCRTStartup -Wl,/subsystem:console -Wl,/nodefaultlib $(Arg-Path $hostObj) -lkernel32 -o $(Arg-Path $hostExe)") 'link-host'
    foreach ($p in @($apiPath,$hostPath,$hostObj,$hostExe)) { Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($p), (Hash-File $p)) }
    $built = $true
    Note 'Compile and link completed. No generated code was run.'
    Note 'Do not run or install these artifacts; a separate reviewed runner is required.'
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
