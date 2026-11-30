# BUILD ONLY: creates a factory-only chain and separate test host under Research.
# No test host, DXGI DLL or game is loaded or executed by this script.
# The chain lacks most DXGI exports and requires explicit test-host configuration.
# NEVER install or use it in the game root or for a normal game session.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$rootProxy = Join-Path $root 'dxgi.dll'
$rootGame = Join-Path $root 'harmonyrecomp.exe'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$linker = Join-Path $root '.setup\toolchain\llvm\bin\lld-link.exe'
$systemDxgi = Join-Path ([Environment]::GetFolderPath('System')) 'dxgi.dll'
$expectedProxy = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$expectedSystem = 'D6E1AEB795EAF1161C8709B12D36AFD2707723CB0AAADE3AEB55EAEE3E53F466'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$work = Join-Path $research ('dxgi-system-factory-build-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$report = Join-Path $work 'build-report.txt'
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Save-Text([string] $p, [string] $s) {
    [IO.File]::WriteAllText($p, $s, [Text.UTF8Encoding]::new($false))
}
function Hash([string] $p) {
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing file: $p" }
    return (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash
}
function Arg-Path([string] $p) { return ('"' + $p.Replace('\', '/') + '"') }
function Invoke-Build([string] $tool, [string] $argsText, [string] $name) {
    $rsp = Join-Path $work ($name + '.rsp')
    $stdout = Join-Path $work ($name + '.stdout.txt')
    $stderr = Join-Path $work ($name + '.stderr.txt')
    Save-Text $rsp $argsText
    Note "`n=== $name ==="
    $p = Start-Process -FilePath $tool -ArgumentList ('@"' + $rsp + '"') `
        -WorkingDirectory $work -NoNewWindow -Wait -PassThru `
        -RedirectStandardOutput $stdout -RedirectStandardError $stderr
    Note "Exit code: $($p.ExitCode)"
    foreach ($f in @($stdout, $stderr)) {
        Note "--- $([IO.Path]::GetFileName($f)) ---"
        if (Test-Path -LiteralPath $f -PathType Leaf) { Note ([IO.File]::ReadAllText($f)) }
    }
    if ($p.ExitCode -ne 0) { throw "Build step failed: $name" }
}
$proxyBefore = $null
$gameBefore = $null
try {
    Note 'BUILD ONLY: no host, generated DLL, proxy, system DXGI or game is executed.'
    Note 'The factory-only chain is NOT a complete DXGI implementation. NEVER install it.'
    Note 'The host must explicitly configure its three target addresses before factory calls.'
    Note "Work directory: $work"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) {
        throw 'This control requires 64-bit Windows and 64-bit PowerShell.'
    }
    if (Test-Path -LiteralPath $rootChain) { throw 'Game-root dxgi.chain.dll exists; stop and review its owner.' }
    $proxyBefore = Hash $rootProxy
    $gameBefore = Hash $rootGame
    $systemBefore = Hash $systemDxgi
    Note "Game-root proxy SHA-256 before: $proxyBefore"
    Note "Game-root executable SHA-256 before: $gameBefore"
    Note "System DXGI path: $systemDxgi"
    Note "System DXGI SHA-256: $systemBefore"
    if ($proxyBefore -ne $expectedProxy) { throw 'Game-root proxy differs from the reviewed inventory.' }
    if ($systemBefore -ne $expectedSystem) { throw 'System DXGI differs from the reviewed inventory; inspect it before continuing.' }
    Note "Compiler SHA-256: $(Hash $clang)"
    Note "Linker SHA-256: $(Hash $linker)"
    $proxyCopy = Join-Path $work 'dxgi.dll'
    Copy-Item -LiteralPath $rootProxy -Destination $proxyCopy
    if ((Hash $proxyCopy) -ne $expectedProxy) { throw 'Copied proxy hash mismatch.' }

    $chainC = @'
/* TEST ONLY: three configured factories, no DllMain, runtime loader or hooks.
   Configuration and counters are intentionally single-threaded for this host.
   Target addresses are supplied by the host AFTER validating Windows DXGI. */
typedef long (__stdcall *Factory)(const void *, void **);
typedef long (__stdcall *Factory2)(unsigned int, const void *, void **);
static Factory targets[2];
static Factory2 target2;
static unsigned int hits[3];
int ProbeConfigure(void *a, void *b, void *c) {
    if (!a || !b || !c || targets[0] || targets[1] || target2) return 0;
    targets[0] = (Factory)a; targets[1] = (Factory)b; target2 = (Factory2)c;
    return 1;
}
unsigned int ProbeHits(unsigned int index) { return index < 3 ? hits[index] : 0xffffffffu; }
long CreateDXGIFactory(const void *iid, void **out) {
    ++hits[0];
    if (!targets[0]) return (long)0x8000ffffu;
    return targets[0](iid, out);
}
long CreateDXGIFactory1(const void *iid, void **out) {
    ++hits[1];
    if (!targets[1]) return (long)0x8000ffffu;
    return targets[1](iid, out);
}
long CreateDXGIFactory2(unsigned int flags, const void *iid, void **out) {
    ++hits[2];
    if (!target2) return (long)0x8000ffffu;
    return target2(flags, iid, out);
}
'@
    $chainDef = @'
LIBRARY dxgi.chain
EXPORTS
    CreateDXGIFactory @10
    CreateDXGIFactory1 @11
    CreateDXGIFactory2 @12
    ProbeConfigure @21
    ProbeHits @22
'@
    $hostC = @'
/* This is a TEST HOST, not the game. Loading the copied proxy and system DLL
   executes their initialization. A separate directory is NOT OS isolation.
   Each compiled host tests only one factory generation in its own process. */
#if !defined(FACTORY_INDEX) || FACTORY_INDEX < 0 || FACTORY_INDEX > 2
#error FACTORY_INDEX must select 0, 1 or 2
#endif
typedef __WCHAR_TYPE__ W;
typedef void *HANDLE;
typedef unsigned long DWORD;
typedef int BOOL;
#define IMPORT __declspec(dllimport)
IMPORT DWORD __stdcall GetModuleFileNameW(HANDLE, W *, DWORD);
IMPORT DWORD __stdcall GetSystemDirectoryW(W *, DWORD);
IMPORT HANDLE __stdcall LoadLibraryW(const W *);
IMPORT HANDLE __stdcall GetModuleHandleW(const W *);
IMPORT void * __stdcall GetProcAddress(HANDLE, const char *);
IMPORT HANDLE __stdcall GetStdHandle(DWORD);
IMPORT BOOL __stdcall WriteFile(HANDLE, const void *, DWORD, DWORD *, void *);
IMPORT DWORD __stdcall GetLastError(void);
IMPORT BOOL __stdcall SetCurrentDirectoryW(const W *);
IMPORT W * __stdcall GetEnvironmentStringsW(void);
IMPORT BOOL __stdcall FreeEnvironmentStringsW(W *);
IMPORT BOOL __stdcall SetEnvironmentVariableW(const W *, const W *);
IMPORT void __stdcall ExitProcess(DWORD);
typedef long (__stdcall *Factory)(const void *, void **);
typedef long (__stdcall *Factory2)(unsigned int, const void *, void **);
typedef unsigned long (__stdcall *Release)(void *);
typedef int (__stdcall *Configure)(void *, void *, void *);
typedef unsigned int (__stdcall *Hits)(unsigned int);
typedef struct { unsigned int a; unsigned short b, c; unsigned char d[8]; } Guid;
static const Guid iidFactory = { 0x7b7166ecu, 0x21c7, 0x44ae,
    {0xb2,0x1a,0xc9,0xae,0x32,0x1a,0xe3,0x69} };
static void line(const char *s) {
    DWORD n = 0, written = 0; while (s[n]) ++n;
    WriteFile(GetStdHandle((DWORD)-11), s, n, &written, 0);
    WriteFile(GetStdHandle((DWORD)-11), "\r\n", 2, &written, 0);
}
static void hex(DWORD x) {
    static const char chars[] = "0123456789ABCDEF";
    char b[11]; int i; b[0] = '0'; b[1] = 'x'; b[10] = 0;
    for (i = 9; i >= 2; --i) { b[i] = chars[x & 15]; x >>= 4; }
    line(b);
}
static void die(const char *s) { DWORD e = GetLastError(); line(s); hex(e); ExitProcess(1); }
static W lower(W c) { return c >= L'A' && c <= L'Z' ? c + (L'a' - L'A') : c; }
static int same(const W *a, const W *b) {
    while (*a && *b && lower(*a) == lower(*b)) { ++a; ++b; }
    return *a == *b;
}
static void append(W *d, const W *s) { while (*d) ++d; while ((*d++ = *s++) != 0) {} }
static void clearHodVariables(void) {
    W *block = GetEnvironmentStringsW(), *p;
    if (!block) die("GetEnvironmentStringsW failed; error:");
    p = block;
    while (*p) {
        W *end = p; while (*end) ++end;
        if (end - p >= 5 && lower(p[0]) == L'h' && lower(p[1]) == L'o' &&
            lower(p[2]) == L'd' && p[3] == L'_') {
            W *eq = p; while (*eq && *eq != L'=') ++eq;
            if (*eq == L'=') {
                *eq = 0;
                if (!SetEnvironmentVariableW(p, 0)) die("Cannot clear HOD_ variable; error:");
                *eq = L'=';
            }
        }
        p = end + 1;
    }
    FreeEnvironmentStringsW(block);
}
static void verifyPath(HANDLE mod, const W *expected, W *actual) {
    DWORD n = GetModuleFileNameW(mod, actual, 32768);
    if (!n || n >= 32768 || !same(actual, expected)) {
        line("Module path mismatch or unavailable; no factory calls made."); ExitProcess(2);
    }
}
static void invoke(void *proc, unsigned int index, const char *label) {
    void *out = 0; long hr; void **vtable;
    line(label);
    if (index == 2) hr = ((Factory2)proc)(0, &iidFactory, &out);
    else hr = ((Factory)proc)(&iidFactory, &out);
    line("HRESULT:"); hex((DWORD)hr);
    if (hr < 0 || !out) { line("FAIL: factory call did not produce an interface."); ExitProcess(3); }
    vtable = *(void ***)out;
    if (!vtable || !vtable[2]) { line("FAIL: interface has no Release entry."); ExitProcess(3); }
    ((Release)vtable[2])(out);
    line("PASS: non-null IDXGIFactory returned and released.");
}
void mainCRTStartup(void) {
    static W dir[32768], proxyPath[32768], chainPath[32768], systemPath[32768], actual[32768];
    static const char *names[3] = { "CreateDXGIFactory", "CreateDXGIFactory1", "CreateDXGIFactory2" };
    DWORD n, i, j; HANDLE proxy, chain, system; void *direct[3], *viaChain[3], *viaProxy[3];
    Configure configure; Hits hits;
    n = GetModuleFileNameW(0, dir, 32768);
    if (!n || n >= 32740) die("Cannot obtain host path; error:");
    i = n; while (i && dir[i - 1] != L'\\' && dir[i - 1] != L'/') --i;
    if (!i) die("Host directory missing; error:");
    dir[i] = 0;
    {
        const volatile W *s = dir; volatile W *a = proxyPath, *b = chainPath;
        for (n = 0; n <= i; ++n) { a[n] = s[n]; b[n] = s[n]; }
    }
    append(proxyPath, L"dxgi.dll"); append(chainPath, L"dxgi.chain.dll");
    n = GetSystemDirectoryW(systemPath, 32768);
    if (!n || n >= 32740) die("Cannot obtain Windows system directory; error:");
    if (systemPath[n - 1] != L'\\') append(systemPath, L"\\");
    append(systemPath, L"dxgi.dll");
    if (!SetCurrentDirectoryW(dir)) die("Cannot set host directory; error:");
    clearHodVariables();
    line("Loading copied REAL proxy; initialization may have side effects.");
    proxy = LoadLibraryW(proxyPath);
    if (!proxy) die("Copied proxy load failed; error:");
    verifyPath(proxy, proxyPath, actual);
    chain = GetModuleHandleW(L"dxgi.chain.dll");
    if (!chain) die("Test chain not loaded by proxy; error:");
    verifyPath(chain, chainPath, actual);
    line("Loading DXGI using the absolute Windows system-directory path.");
    system = LoadLibraryW(systemPath);
    if (!system) die("System DXGI load failed; error:");
    verifyPath(system, systemPath, actual);
    if (system == proxy || system == chain) {
        line("System module handle aliases proxy or chain; no factory calls made."); ExitProcess(2);
    }
    configure = (Configure)GetProcAddress(chain, "ProbeConfigure");
    hits = (Hits)GetProcAddress(chain, "ProbeHits");
    if (!configure || !hits) { line("Missing chain control exports."); ExitProcess(2); }
    for (j = 0; j < 3; ++j) {
        direct[j] = GetProcAddress(system, names[j]);
        viaChain[j] = GetProcAddress(chain, names[j]);
        viaProxy[j] = GetProcAddress(proxy, names[j]);
        if (!direct[j] || !viaChain[j] || !viaProxy[j] ||
            viaProxy[j] != GetProcAddress(proxy, (const char *)(__UINTPTR_TYPE__)(10 + j))) {
            line("Missing factory or proxy name/ordinal mismatch; no factory calls made."); ExitProcess(2);
        }
        if (hits(j) != 0) { line("Unexpected pre-configuration factory call."); ExitProcess(2); }
    }
    if (!configure(direct[0], direct[1], direct[2])) {
        line("Chain configuration failed; no factory calls made."); ExitProcess(2);
    }
    line("PASS: distinct, path-checked system module supplied three targets to test chain.");
    j = FACTORY_INDEX;
    line("=== Selected factory name ==="); line(names[j]);
    invoke(direct[j], j, "Direct system factory:");
    if (hits(j) != 0) { line("FAIL: direct system call changed chain counter."); ExitProcess(4); }
    invoke(viaChain[j], j, "Factory through configured test chain:");
    if (hits(j) != 1) { line("FAIL: direct chain counter mismatch."); ExitProcess(4); }
    invoke(viaProxy[j], j, "Factory through copied proxy and test chain:");
    if (hits(j) != 2) { line("FAIL: proxy-to-chain counter mismatch."); ExitProcess(4); }
    line("PASS: proxy call reached this chain wrapper exactly once.");
    line("TEST HOST ONLY: other DXGI exports, real game and runtime loader not tested.");
    ExitProcess(0);
}
'@
    $chainSource = Join-Path $work 'system-factory-chain.c'
    $def = Join-Path $work 'system-factory-chain.def'
    $hostSource = Join-Path $work 'system-factory-host.c'
    $chainObj = Join-Path $work 'system-factory-chain.obj'
    $chainDll = Join-Path $work 'dxgi.chain.dll'
    Save-Text $chainSource $chainC
    Save-Text $def $chainDef
    Save-Text $hostSource $hostC
    Invoke-Build $clang ("-x c -O2 -fno-builtin -c $(Arg-Path $chainSource) -o $(Arg-Path $chainObj)") 'compile-chain'
    Invoke-Build $linker ("/dll /noentry /nodefaultlib /machine:x64 /def:$(Arg-Path $def) /out:$(Arg-Path $chainDll) /implib:$(Arg-Path (Join-Path $work 'system-factory-chain.lib')) $(Arg-Path $chainObj)") 'link-chain'
    $hostOutputs = @()
    foreach ($index in 0..2) {
        $hostObj = Join-Path $work "system-factory-host-$index.obj"
        $hostExe = Join-Path $work "system-factory-host-$index.exe"
        Invoke-Build $clang ("-x c -O2 -fno-builtin -DFACTORY_INDEX=$index -c $(Arg-Path $hostSource) -o $(Arg-Path $hostObj)") "compile-host-$index"
        Invoke-Build $clang ("-nostartfiles -nostdlib -fuse-ld=lld-link -Wl,/entry:mainCRTStartup -Wl,/subsystem:console -Wl,/nodefaultlib $(Arg-Path $hostObj) -lkernel32 -o $(Arg-Path $hostExe)") "link-host-$index"
        $hostOutputs += $hostObj, $hostExe
    }
    foreach ($p in (@($chainSource, $def, $hostSource, $chainObj, $chainDll, $proxyCopy) + $hostOutputs)) {
        Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($p), (Hash $p))
    }
    Note 'BUILD SUCCEEDED. No generated binary was executed. Await review and a separate runner.'
} catch {
    Note ('BUILD FAILED: ' + $_.Exception.Message)
} finally {
    try {
        $after = Hash $rootProxy
        Note "Game-root proxy SHA-256 after: $after"
        if ($null -ne $proxyBefore) { Note "Game-root proxy unchanged: $($after -eq $proxyBefore)" }
    } catch { Note ('Proxy after-check failed: ' + $_.Exception.Message) }
    try {
        $after = Hash $rootGame
        Note "Game-root executable SHA-256 after: $after"
        if ($null -ne $gameBefore) { Note "Game-root executable unchanged: $($after -eq $gameBefore)" }
    } catch { Note ('Executable after-check failed: ' + $_.Exception.Message) }
    Note "Game-root chain exists after: $(Test-Path -LiteralPath $rootChain)"
    try { Save-Text $report (($lines -join "`r`n") + "`r`n"); Write-Host "`nReport: $report" }
    catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
