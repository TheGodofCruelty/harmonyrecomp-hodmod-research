# BUILD ONLY from the Research directory in 64-bit Windows PowerShell.
# Synthetic fixtures only. This is NOT a chain, a loader extension or a mod.
# Compiles and links under a fresh build folder within Research; never runs generated code.
# Do not run the host or install the DLLs. A separate reviewed runner is required.
$ErrorActionPreference = 'Stop'
$location = Get-Location
if ($location.Provider.Name -ne 'FileSystem') { throw 'The current location must be the Research folder on the filesystem.' }
$research = $location.ProviderPath
if ((Split-Path -Leaf $research) -ne 'Research') { throw 'Run this builder from the existing Research folder.' }
$root = Split-Path -Parent $research
if (-not $root) { throw 'Cannot resolve the game root as the parent of Research.' }
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$linker = Join-Path $root '.setup\toolchain\llvm\bin\lld-link.exe'
$game = Join-Path $root 'harmonyrecomp.exe'
$proxy = Join-Path $root 'dxgi.dll'
$rex = Join-Path $root 'rexruntime.dll'
$chain = Join-Path $root 'dxgi.chain.dll'
# Validate inputs before creating anything, including a build directory.
Write-Host "Research directory: $research"
Write-Host "Game root (parent of Research): $root"
foreach ($required in @($game, $proxy, $rex, $clang, $linker)) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) {
        throw "Required input not found: $required. No build directory was created."
    }
}
$work = Join-Path $research ('chain-plugin-mock-build-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$report = Join-Path $work 'build-report.txt'
$lines = New-Object 'System.Collections.Generic.List[string]'
$before = @{}
$failed = $false
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Save-Text([string] $p, [string] $s) { [IO.File]::WriteAllText($p, $s, [Text.UTF8Encoding]::new($false)) }
function Hash([string] $p) {
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing file: $p" }
    (Get-FileHash -LiteralPath $p -Algorithm SHA256 -ErrorAction Stop).Hash
}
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
try {
    Note 'BUILD ONLY. Compiler and linker execute; generated host and plugins do not.'
    Note 'No game, loader, proxy, chain or generated binary is launched or loaded.'
    Note 'Fixtures are hard-coded and synthetic; no real loader state or .hodmod is read.'
    Note 'This is not a DXGI chain, production plugin API, game test or security sandbox.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Working root: $root"
    Note "Build directory: $work"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) { throw 'Requires 64-bit Windows and 64-bit PowerShell.' }
    foreach ($e in @(@('game', $game), @('proxy', $proxy), @('rex', $rex))) {
        $h = Hash $e[1]; $before[$e[0]] = $h; Note "$($e[0]) SHA-256 before: $h"
    }
    Note "Game-root dxgi.chain.dll exists before: $(Test-Path -LiteralPath $chain)"
    Note 'Only the selected game, proxy and Rex files are fingerprinted. The loader executable path is not checked.'
    Note "Compiler: $clang"
    Note "Compiler SHA-256: $(Hash $clang)"
    Note "Linker: $linker"
    Note "Linker SHA-256: $(Hash $linker)"
    if ($PSCommandPath) { Note "Builder SHA-256: $(Hash $PSCommandPath)" }
    $api = @'
/* Test-only ABI: no stability, safety or production compatibility promise. */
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
    $pluginTemplate = @'
#include "mock-api.h"
static u32 calls;
static u32 on_start(void) { ++calls; return 0x4D4F434Bu; }
static const MockPluginV1 descriptor = { sizeof(MockPluginV1), @ABI@u, "@ID@", on_start };
__declspec(dllexport) const MockPluginV1 *MockPlugin_Query(void) { return &descriptor; }
__declspec(dllexport) u32 MockPlugin_CallCount(void) { return calls; }
'@
    $mockHostSource = @'
/* Synthetic single-threaded test program. Only predeclared fixture names are used.
   Loading native code can run initializers BEFORE query or version validation.
   No real loader state, consent store, game code, hooking or DXGI is involved. */
#include "mock-api.h"
typedef __WCHAR_TYPE__ W;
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
    DWORD n=0, written=0; while(s[n]) ++n;
    WriteFile(GetStdHandle((DWORD)-11),s,n,&written,0);
    WriteFile(GetStdHandle((DWORD)-11),"\r\n",2,&written,0);
}
static void fail(const char *s) { line("FAIL:"); line(s); ExitProcess(1); }
static int equal(const char *a,const char *b) {
    u32 i; if(!a || !b) return 0;
    for(i=0;i<128;++i) { if(a[i]!=b[i]) return 0; if(!a[i]) return 1; }
    return 0;
}
static void path_for(const W *name) {
    u32 i=0,j=0;
    while(directory[i]) { if(i>=32700) fail("directory too long"); path[i]=directory[i]; ++i; }
    while(name[j]) { if(i+j>=32767) fail("fixture path too long"); path[i+j]=name[j]; ++j; }
    path[i+j]=0;
}
/* Duplicate registrations are rejected as a group, before any DLL load. */
struct Registration { const char *id; const W *file; int state; int consent; };
static int duplicate(const struct Registration *r,u32 n,u32 index) {
    u32 i; for(i=0;i<n;++i) if(i!=index && equal(r[i].id,r[index].id)) return 1;
    return 0;
}
/* 0 skipped; 1 loaded and accepted; 2 loaded and rejected; -1 fixture error. */
static int apply(const struct Registration *r,u32 n,u32 index) {
    Handle module; MockQuery query; MockCallCount get_calls; const MockPluginV1 *p;
    int accepted=0; u32 before_calls;
    if(duplicate(r,n,index) || r[index].state!=1 || r[index].consent!=1) return 0;
    path_for(r[index].file);
    ++loads; module=LoadLibraryW(path);
    if(!module) return -1;
    query=(MockQuery)GetProcAddress(module,"MockPlugin_Query");
    get_calls=(MockCallCount)GetProcAddress(module,"MockPlugin_CallCount");
    if(!query || !get_calls) { FreeLibrary(module); return -1; }
    p=query(); before_calls=get_calls();
    if(before_calls!=0) { FreeLibrary(module); return -1; }
    if(p && p->struct_size==sizeof(MockPluginV1) && p->abi_version==1 &&
       equal(p->id,r[index].id) && p->on_start) {
        ++callbacks;
        if(p->on_start()!=0x4D4F434Bu || get_calls()!=1) { FreeLibrary(module); return -1; }
        accepted=1;
    } else if(get_calls()!=0) { FreeLibrary(module); return -1; }
    if(!FreeLibrary(module)) return -1;
    return accepted ? 1 : 2;
}
static void expect(int condition,const char *message) { if(!condition) fail(message); line(message); }
void mainCRTStartup(void) {
    DWORD n,i;
    static const W good[]=L"mock-plugin-good.dll";
    static const W badabi[]=L"mock-plugin-bad-abi.dll";
    static const W badid[]=L"mock-plugin-bad-id.dll";
    static const struct Registration duplicate_fixture[] = {
        {"mock.plugin",good,1,1},{"mock.plugin",good,1,1}
    };
    static const struct Registration off[] = {{"mock.plugin",good,0,1}};
    static const struct Registration unknown[] = {{"mock.plugin",good,-1,1}};
    static const struct Registration no_consent[] = {{"mock.plugin",good,1,0}};
    static const struct Registration incompatible[] = {{"mock.plugin",badabi,1,1}};
    static const struct Registration wrong_id[] = {{"mock.plugin",badid,1,1}};
    static const struct Registration on[] = {{"mock.plugin",good,1,1}};
    n=GetModuleFileNameW(0,directory,32768);
    if(!n || n>=32700) fail("cannot identify test host directory");
    i=n; while(i && directory[i-1]!=L'\\' && directory[i-1]!=L'/') --i;
    if(!i) fail("host path has no directory");
    directory[i]=0;
    expect(GetModuleHandleW(good)==0 && GetModuleHandleW(badabi)==0 && GetModuleHandleW(badid)==0,
           "PASS fixtures not already loaded");
    expect(apply(duplicate_fixture,2,0)==0 && apply(duplicate_fixture,2,1)==0 && loads==0,
           "PASS duplicate registrations skipped before loading");
    expect(apply(off,1,0)==0 && loads==0 && GetModuleHandleW(good)==0,
           "PASS OFF fixture skipped before loading");
    expect(apply(unknown,1,0)==0 && loads==0 && GetModuleHandleW(good)==0,
           "PASS unknown fixture state skipped before loading");
    expect(apply(no_consent,1,0)==0 && loads==0 && GetModuleHandleW(good)==0,
           "PASS missing fixture consent skipped before loading");
    expect(apply(incompatible,1,0)==2 && loads==1 && callbacks==0 && GetModuleHandleW(badabi)==0,
           "PASS incompatible ABI loaded then rejected without callback");
    expect(apply(wrong_id,1,0)==2 && loads==2 && callbacks==0 && GetModuleHandleW(badid)==0,
           "PASS mismatched ID loaded then rejected without callback");
    expect(apply(on,1,0)==1 && loads==3 && callbacks==1 && GetModuleHandleW(good)==0,
           "PASS enabled and consented fixture registered, called once, unloaded");
    line("ALL SYNTHETIC PLUGIN CONTROLS PASSED. Not a game or loader integration test.");
    ExitProcess(0);
}
'@
    $apiPath = Join-Path $work 'mock-api.h'
    $hostPath = Join-Path $work 'mock-host.c'
    Save-Text $apiPath $api
    Save-Text $hostPath $mockHostSource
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
        Save-Text $source ($pluginTemplate.Replace('@ABI@', $f.Abi).Replace('@ID@', $f.Id))
        Invoke-Build $clang ("-x c -O2 -fno-builtin -c $(Arg-Path $source) -o $(Arg-Path $obj)") ('compile-' + $f.Name)
        Invoke-Build $linker ("/dll /noentry /nodefaultlib /machine:x64 /out:$(Arg-Path $dll) /implib:$(Arg-Path $lib) $(Arg-Path $obj)") ('link-' + $f.Name)
        foreach ($p in @($source,$obj,$dll,$lib)) { Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($p), (Hash $p)) }
    }
    $hostObj = Join-Path $work 'mock-host.obj'
    $hostExe = Join-Path $work 'mock-plugin-host.exe'
    Invoke-Build $clang ("-x c -O2 -fno-builtin -c $(Arg-Path $hostPath) -o $(Arg-Path $hostObj)") 'compile-host'
    Invoke-Build $clang ("-nostartfiles -nostdlib -fuse-ld=lld-link -Wl,/entry:mainCRTStartup -Wl,/subsystem:console -Wl,/nodefaultlib $(Arg-Path $hostObj) -lkernel32 -o $(Arg-Path $hostExe)") 'link-host'
    foreach ($p in @($apiPath,$hostPath,$hostObj,$hostExe)) { Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($p), (Hash $p)) }
    Note 'BUILD SUCCEEDED. No generated code was run. No runtime or loader compatibility has been established.'
    Note 'Keep these test artifacts out of the game installation. Do not run the host directly.'
} catch {
    $failed = $true
    Note ('BUILD FAILED: ' + $_.Exception.Message)
} finally {
    foreach ($e in @(@('game', $game), @('proxy', $proxy), @('rex', $rex))) {
        try {
            $h = Hash $e[1]; Note "$($e[0]) SHA-256 after: $h"
            if ($before.ContainsKey($e[0])) {
                $same = $h -eq $before[$e[0]]
                Note "$($e[0]) unchanged: $same"
                if (-not $same) { $failed = $true; Note 'ERROR: selected input changed during build.' }
            }
        } catch { $failed = $true; Note ("$($e[0]) after-check failed: " + $_.Exception.Message) }
    }
    Note "Game-root dxgi.chain.dll exists after: $(Test-Path -LiteralPath $chain)"
    try { Save-Text $report (($lines -join "`r`n") + "`r`n"); Write-Host "`nReport: $report" }
    catch { $failed = $true; Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
if ($failed) { exit 1 }
