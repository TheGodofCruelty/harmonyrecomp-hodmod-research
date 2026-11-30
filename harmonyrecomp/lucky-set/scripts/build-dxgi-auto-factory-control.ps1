# BUILD ONLY. Generates an incomplete, factory-only test chain and three test
# hosts under Research. Does not load or run the generated DLLs, host or game.
# NEVER install this chain in the game root or use it for a normal game session.
# Lazy loading from a wrapper is NOT safe if the caller holds the loader lock.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$rootProxy = Join-Path $root 'dxgi.dll'
$rootGame = Join-Path $root 'harmonyrecomp.exe'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$systemDxgi = Join-Path ([Environment]::GetFolderPath('System')) 'dxgi.dll'
$expectedProxy = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$expectedGame = '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
$expectedSystem = 'D6E1AEB795EAF1161C8709B12D36AFD2707723CB0AAADE3AEB55EAEE3E53F466'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$work = Join-Path $research ('dxgi-auto-factory-build-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$report = Join-Path $work 'build-report.txt'
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Save-Text([string] $p, [string] $s) {
    [IO.File]::WriteAllText($p, $s, [Text.UTF8Encoding]::new($false))
}
function Hash([string] $p) {
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing file: $p" }
    (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash
}
function Arg-Path([string] $p) { '"' + $p.Replace('\', '/') + '"' }
function Invoke-Build([string] $argsText, [string] $name) {
    $rsp = Join-Path $work ($name + '.rsp')
    $stdout = Join-Path $work ($name + '.stdout.txt')
    $stderr = Join-Path $work ($name + '.stderr.txt')
    Save-Text $rsp $argsText
    Note "`n=== $name ==="
    $p = Start-Process -FilePath $clang -ArgumentList ('@"' + $rsp + '"') `
        -WorkingDirectory $work -NoNewWindow -Wait -PassThru `
        -RedirectStandardOutput $stdout -RedirectStandardError $stderr
    Note "Exit code: $($p.ExitCode)"
    foreach ($f in @($stdout, $stderr)) {
        Note "--- $([IO.Path]::GetFileName($f)) ---"
        if (Test-Path -LiteralPath $f -PathType Leaf) { Note ([IO.File]::ReadAllText($f)) }
    }
    if ($p.ExitCode -ne 0) { throw "Build step failed: $name" }
}
$proxyBefore = $null; $gameBefore = $null; $systemBefore = $null
try {
    Note 'BUILD ONLY: no generated DLL, host, proxy, system DXGI or game is executed.'
    Note 'Incomplete factory-only test chain: NEVER install. Lazy initialization is not loader-lock safe.'
    Note 'The host will not supply DXGI function addresses; execution requires a separate reviewed runner.'
    Note "Work directory: $work"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) {
        throw 'Requires 64-bit Windows and 64-bit PowerShell.'
    }
    if (Test-Path -LiteralPath $rootChain) { throw 'Game-root dxgi.chain.dll exists; stop and review its owner.' }
    $proxyBefore = Hash $rootProxy; $gameBefore = Hash $rootGame; $systemBefore = Hash $systemDxgi
    Note "Game-root proxy SHA-256 before: $proxyBefore"
    Note "Game-root executable SHA-256 before: $gameBefore"
    Note "System DXGI path: $systemDxgi"
    Note "System DXGI SHA-256 before: $systemBefore"
    if ($proxyBefore -ne $expectedProxy -or $gameBefore -ne $expectedGame -or $systemBefore -ne $expectedSystem) {
        throw 'A reviewed input differs; inspect the installation before continuing.'
    }
    Note "Compiler SHA-256: $(Hash $clang)"
    Note "Linker SHA-256: $(Hash (Join-Path $root '.setup\toolchain\llvm\bin\lld-link.exe'))"
    $proxyCopy = Join-Path $work 'dxgi.dll'
    Copy-Item -LiteralPath $rootProxy -Destination $proxyCopy
    if ((Hash $proxyCopy) -ne $expectedProxy) { throw 'Copied proxy hash mismatch.' }

    $chainC = @'
/* TEST ONLY. No entry point. All three wrappers lazily initialize on first use.
   InitOnce serializes initialization; callback failure permits a later retry.
   This can deadlock if a wrapper is called under loader lock or recursively.
   Not a complete forwarder; no mod runtime, hooks, or game integration. */
typedef __WCHAR_TYPE__ W;
typedef void *HANDLE;
typedef unsigned long DWORD;
typedef int BOOL;
#define IMPORT __declspec(dllimport)
#define E_FAIL ((long)0x80004005u)
IMPORT DWORD __stdcall GetSystemDirectoryW(W *, DWORD);
IMPORT DWORD __stdcall GetModuleFileNameW(HANDLE, W *, DWORD);
IMPORT BOOL __stdcall GetModuleHandleExW(DWORD, const W *, HANDLE *);
IMPORT HANDLE __stdcall LoadLibraryW(const W *);
IMPORT BOOL __stdcall FreeLibrary(HANDLE);
IMPORT void * __stdcall GetProcAddress(HANDLE, const char *);
IMPORT BOOL __stdcall InitOnceExecuteOnce(void **, BOOL (__stdcall *)(void **, void *, void **), void *, void **);
typedef long (__stdcall *Factory)(const void *, void **);
typedef long (__stdcall *Factory2)(unsigned int, const void *, void **);
long CreateDXGIFactory(const void *, void **);
static void *once;
static HANDLE systemModule;
static void *target[3];
static unsigned int attempts, hits[3];
static W lower(W c) { return c >= L'A' && c <= L'Z' ? c + (L'a' - L'A') : c; }
static int same(const W *a, const W *b) {
    while (*a && *b && lower(*a) == lower(*b)) { ++a; ++b; }
    return *a == *b;
}
static BOOL __stdcall initialize(void **o, void *arg, void **context) {
    static const char *names[3] = { "CreateDXGIFactory", "CreateDXGIFactory1", "CreateDXGIFactory2" };
    static const W suffix[] = L"dxgi.dll";
    static W path[32768], actual[32768];
    DWORD n, k; HANDLE mod, self = 0; void *found[3];
    (void)o; (void)arg; (void)context;
    __atomic_fetch_add(&attempts, 1u, __ATOMIC_RELAXED);
    n = GetSystemDirectoryW(path, 32768);
    if (!n || n >= 32756) return 0;
    if (path[n - 1] != L'\\') path[n++] = L'\\';
    for (k = 0; k < sizeof(suffix) / sizeof(suffix[0]); ++k) path[n + k] = suffix[k];
    mod = LoadLibraryW(path);
    if (!mod) return 0;
    n = GetModuleFileNameW(mod, actual, 32768);
    if (!n || n >= 32768 || !same(path, actual) ||
        !GetModuleHandleExW(6, (const W *)(__UINTPTR_TYPE__)&CreateDXGIFactory, &self) || mod == self) {
        FreeLibrary(mod); return 0;
    }
    for (k = 0; k < 3; ++k) {
        found[k] = GetProcAddress(mod, names[k]);
        if (!found[k]) { FreeLibrary(mod); return 0; }
    }
    for (k = 0; k < 3; ++k) target[k] = found[k];
    systemModule = mod; /* retain the library until process exit */
    return 1;
}
static int ready(void) { return InitOnceExecuteOnce(&once, initialize, 0, 0) != 0; }
unsigned int ProbeHits(unsigned int i) { return i < 3 ? __atomic_load_n(&hits[i], __ATOMIC_RELAXED) : 0xffffffffu; }
unsigned int ProbeAttempts(void) { return __atomic_load_n(&attempts, __ATOMIC_RELAXED); }
HANDLE ProbeSystem(void) { return systemModule; }
void *ProbeTarget(unsigned int i) { return i < 3 ? target[i] : 0; }
long CreateDXGIFactory(const void *iid, void **out) {
    __atomic_fetch_add(&hits[0], 1u, __ATOMIC_RELAXED);
    if (!ready()) return E_FAIL;
    return ((Factory)target[0])(iid, out);
}
long CreateDXGIFactory1(const void *iid, void **out) {
    __atomic_fetch_add(&hits[1], 1u, __ATOMIC_RELAXED);
    if (!ready()) return E_FAIL;
    return ((Factory)target[1])(iid, out);
}
long CreateDXGIFactory2(unsigned int flags, const void *iid, void **out) {
    __atomic_fetch_add(&hits[2], 1u, __ATOMIC_RELAXED);
    if (!ready()) return E_FAIL;
    return ((Factory2)target[2])(flags, iid, out);
}
'@
    $defText = @'
LIBRARY dxgi.chain
EXPORTS
    CreateDXGIFactory @10
    CreateDXGIFactory1 @11
    CreateDXGIFactory2 @12
    ProbeHits @21
    ProbeAttempts @22
    ProbeSystem @23
    ProbeTarget @24
'@
    $hostC = @'
/* Test host only. The proxy and DXGI initialization may have outside effects.
   First factory call is via proxy; host never configures chain target addresses. */
#if !defined(FACTORY_INDEX) || FACTORY_INDEX < 0 || FACTORY_INDEX > 2
#error FACTORY_INDEX must be 0, 1 or 2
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
IMPORT BOOL __stdcall SetCurrentDirectoryW(const W *);
IMPORT void __stdcall ExitProcess(DWORD);
typedef long (__stdcall *Factory)(const void *, void **);
typedef long (__stdcall *Factory2)(unsigned int, const void *, void **);
typedef unsigned long (__stdcall *Release)(void *);
typedef unsigned int (__stdcall *Hits)(unsigned int);
typedef unsigned int (__stdcall *Attempts)(void);
typedef HANDLE (__stdcall *System)(void);
typedef void * (__stdcall *Target)(unsigned int);
typedef struct { unsigned int a; unsigned short b, c; unsigned char d[8]; } Guid;
static const Guid iidFactory = {0x7b7166ecu, 0x21c7, 0x44ae, {0xb2,0x1a,0xc9,0xae,0x32,0x1a,0xe3,0x69}};
static void line(const char *s) {
    DWORD n = 0, w = 0; while (s[n]) ++n;
    WriteFile(GetStdHandle((DWORD)-11), s, n, &w, 0);
    WriteFile(GetStdHandle((DWORD)-11), "\r\n", 2, &w, 0);
}
static void hex(DWORD x) {
    static const char chars[] = "0123456789ABCDEF"; char b[11]; int i;
    b[0] = '0'; b[1] = 'x'; b[10] = 0;
    for (i = 9; i >= 2; --i) { b[i] = chars[x & 15]; x >>= 4; } line(b);
}
static void fail(const char *s) { line(s); ExitProcess(1); }
static W lower(W c) { return c >= L'A' && c <= L'Z' ? c + (L'a' - L'A') : c; }
static int same(const W *a, const W *b) {
    while (*a && *b && lower(*a) == lower(*b)) { ++a; ++b; } return *a == *b;
}
static void append(W *d, const W *s) { while (*d) ++d; while ((*d++ = *s++) != 0) {} }
static void verify(HANDLE h, const W *expected, W *actual) {
    DWORD n = GetModuleFileNameW(h, actual, 32768);
    if (!n || n >= 32768 || !same(actual, expected)) fail("FAIL: module path mismatch or unavailable.");
}
static void invoke(void *proc, unsigned int index, const char *label) {
    void *out = 0; void **vtable; long hr;
    line(label);
    hr = index == 2 ? ((Factory2)proc)(0, &iidFactory, &out) : ((Factory)proc)(&iidFactory, &out);
    line("HRESULT:"); hex((DWORD)hr);
    if (hr < 0 || !out) fail("FAIL: factory did not return an interface.");
    vtable = *(void ***)out;
    if (!vtable || !vtable[2]) fail("FAIL: interface has no Release entry.");
    ((Release)vtable[2])(out);
    line("PASS: non-null IDXGIFactory released.");
}
void mainCRTStartup(void) {
    static W dir[32768], proxyPath[32768], chainPath[32768], sysPath[32768], actual[32768];
    static const char *names[3] = {"CreateDXGIFactory", "CreateDXGIFactory1", "CreateDXGIFactory2"};
    DWORD n, i, j = FACTORY_INDEX; HANDLE proxy, chain, system; void *viaProxy, *viaChain, *direct;
    Hits hits; Attempts attempts; System systemProbe; Target target;
    n = GetModuleFileNameW(0, dir, 32768);
    if (!n || n >= 32740) fail("FAIL: cannot obtain host path.");
    i = n; while (i && dir[i - 1] != L'\\' && dir[i - 1] != L'/') --i;
    if (!i) fail("FAIL: no host directory."); dir[i] = 0;
    {
        const volatile W *s = dir; volatile W *a = proxyPath, *b = chainPath;
        for (n = 0; n <= i; ++n) { a[n] = s[n]; b[n] = s[n]; }
    }
    append(proxyPath, L"dxgi.dll"); append(chainPath, L"dxgi.chain.dll");
    n = GetSystemDirectoryW(sysPath, 32768);
    if (!n || n >= 32740) fail("FAIL: cannot obtain system directory.");
    if (sysPath[n - 1] != L'\\') append(sysPath, L"\\"); append(sysPath, L"dxgi.dll");
    if (!SetCurrentDirectoryW(dir)) fail("FAIL: cannot set test directory.");
    line("Loading copied proxy; DLL initialization occurs before path verification.");
    proxy = LoadLibraryW(proxyPath);
    if (!proxy) fail("FAIL: proxy load failed."); verify(proxy, proxyPath, actual);
    chain = GetModuleHandleW(L"dxgi.chain.dll");
    if (!chain || chain == proxy) fail("FAIL: chain absent or aliases proxy."); verify(chain, chainPath, actual);
    hits = (Hits)GetProcAddress(chain, "ProbeHits");
    attempts = (Attempts)GetProcAddress(chain, "ProbeAttempts");
    systemProbe = (System)GetProcAddress(chain, "ProbeSystem");
    target = (Target)GetProcAddress(chain, "ProbeTarget");
    if (!hits || !attempts || !systemProbe || !target) fail("FAIL: missing probe exports.");
    for (i = 0; i < 3; ++i) {
        if (hits(i) || target(i)) fail("FAIL: unexpected pre-call chain state.");
    }
    if (attempts() || systemProbe()) fail("FAIL: chain initialized before the test call.");
    viaProxy = GetProcAddress(proxy, names[j]); viaChain = GetProcAddress(chain, names[j]);
    if (!viaProxy || !viaChain || viaProxy != GetProcAddress(proxy, (const char *)(__UINTPTR_TYPE__)(10 + j)))
        fail("FAIL: factory export or proxy ordinal mismatch.");
    line("PASS: no chain initialization before first call. Host supplies no addresses.");
    line("Selected factory:"); line(names[j]);
    invoke(viaProxy, j, "First call via proxy and lazy chain:");
    if (hits(j) != 1 || attempts() != 1) fail("FAIL: first-call wrapper or initialization count mismatch.");
    system = systemProbe();
    if (!system || system == proxy || system == chain) fail("FAIL: missing or aliased system module.");
    verify(system, sysPath, actual);
    for (i = 0; i < 3; ++i) {
        void *p = GetProcAddress(system, names[i]);
        if (!p || target(i) != p) fail("FAIL: chain target differs from system name lookup.");
        if (i != j && hits(i)) fail("FAIL: unexpected other factory wrapper hit.");
    }
    line("PASS: chain-selected system path and all name-resolved addresses checked after initialization.");
    direct = GetProcAddress(system, names[j]);
    invoke(viaChain, j, "Second call directly through chain:");
    if (hits(j) != 2 || attempts() != 1) fail("FAIL: chain count or repeated initialization.");
    invoke(direct, j, "Third call directly through resolved system export:");
    if (hits(j) != 2 || attempts() != 1) fail("FAIL: direct system call changed chain state.");
    line("PASS: one initialization, two wrapper calls, direct system call did not hit wrapper.");
    line("TEST HOST ONLY: no game, failure injection, concurrency or other DXGI exports tested.");
    ExitProcess(0);
}
'@
    $chainSource = Join-Path $work 'auto-factory-chain.c'
    $def = Join-Path $work 'auto-factory-chain.def'
    $hostSource = Join-Path $work 'auto-factory-host.c'
    $chainObj = Join-Path $work 'auto-factory-chain.obj'
    $chainDll = Join-Path $work 'dxgi.chain.dll'
    Save-Text $chainSource $chainC; Save-Text $def $defText; Save-Text $hostSource $hostC
    Invoke-Build "-x c -O2 -fno-builtin -c $(Arg-Path $chainSource) -o $(Arg-Path $chainObj)" 'compile-chain'
    $defArg = '"-Wl,/def:' + $def.Replace('\', '/') + '"'
    Invoke-Build "-shared -nostdlib -fuse-ld=lld-link -Wl,/noentry -Wl,/nodefaultlib $defArg $(Arg-Path $chainObj) -lkernel32 -o $(Arg-Path $chainDll)" 'link-chain'
    $hostOutputs = @()
    foreach ($index in 0..2) {
        $hostObj = Join-Path $work "auto-factory-host-$index.obj"
        $hostExe = Join-Path $work "auto-factory-host-$index.exe"
        Invoke-Build "-x c -O2 -fno-builtin -DFACTORY_INDEX=$index -c $(Arg-Path $hostSource) -o $(Arg-Path $hostObj)" "compile-host-$index"
        Invoke-Build "-nostartfiles -nostdlib -fuse-ld=lld-link -Wl,/entry:mainCRTStartup -Wl,/subsystem:console -Wl,/nodefaultlib $(Arg-Path $hostObj) -lkernel32 -o $(Arg-Path $hostExe)" "link-host-$index"
        $hostOutputs += $hostObj, $hostExe
    }
    foreach ($p in (@($chainSource, $def, $hostSource, $chainObj, $chainDll, $proxyCopy) + $hostOutputs)) {
        Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($p), (Hash $p))
    }
    Note 'BUILD SUCCEEDED. No generated binary executed; await review and a separate runner.'
} catch {
    Note ('BUILD FAILED: ' + $_.Exception.Message)
} finally {
    foreach ($entry in @(@('Game-root proxy', $rootProxy, $proxyBefore), @('Game-root executable', $rootGame, $gameBefore), @('System DXGI', $systemDxgi, $systemBefore))) {
        try {
            $after = Hash $entry[1]
            Note "$($entry[0]) SHA-256 after: $after"
            if ($null -ne $entry[2]) { Note "$($entry[0]) unchanged: $($after -eq $entry[2])" }
        } catch { Note ("$($entry[0]) after-check failed: " + $_.Exception.Message) }
    }
    Note "Game-root chain exists after: $(Test-Path -LiteralPath $rootChain)"
    try { Save-Text $report (($lines -join "`r`n") + "`r`n"); Write-Host "`nReport: $report" }
    catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
