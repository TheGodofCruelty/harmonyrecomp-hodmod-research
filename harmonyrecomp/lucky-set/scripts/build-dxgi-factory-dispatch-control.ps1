# Build-only DXGI factory-dispatch control. Run from the game root.
# DOES NOT execute the host, copied proxy, dummy chain, or game.
# The dummy chain is NOT a DXGI implementation. NEVER install it in the game root.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$prior = Join-Path $research 'dxgi-game-name-control-767bb134089a4a61ba71819f7ed9a0c3\with-chain'
$rootProxy = Join-Path $root 'dxgi.dll'
$priorProxy = Join-Path $prior 'dxgi.dll'
$priorChain = Join-Path $prior 'dxgi.chain.dll'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$expectedProxy = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$expectedChain = '848D578B00EA39333146E9CCB5B5B3AAF0D620BC59E959A9FAB9A64814295630'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$work = Join-Path $research ('dxgi-factory-dispatch-build-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$report = Join-Path $work 'build-report.txt'
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Save-Text([string] $path, [string] $text) {
    [IO.File]::WriteAllText($path, $text, [Text.UTF8Encoding]::new($false))
}
function Hash([string] $path) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing input: $path" }
    return (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
}
function Arg-Path([string] $p) { return ('"' + $p.Replace('\', '/') + '"') }
function Invoke-Build([string] $argsText, [string] $name) {
    $rsp = Join-Path $work ($name + '.rsp')
    $out = Join-Path $work ($name + '.stdout.txt')
    $err = Join-Path $work ($name + '.stderr.txt')
    Save-Text $rsp $argsText
    Note "`n=== $name ==="
    $p = Start-Process -FilePath $clang -ArgumentList ('@"' + $rsp + '"') `
        -WorkingDirectory $work -NoNewWindow -Wait -PassThru `
        -RedirectStandardOutput $out -RedirectStandardError $err
    Note "Exit code: $($p.ExitCode)"
    foreach ($log in @($out, $err)) {
        Note "--- $([IO.Path]::GetFileName($log)) ---"
        if (Test-Path -LiteralPath $log) { Note ([IO.File]::ReadAllText($log)) }
    }
    if ($p.ExitCode -ne 0) { throw "Build step $name failed." }
}
try {
    Note 'BUILD ONLY: no host, DLL, proxy, or game is executed.'
    Note 'The dummy chain is NOT a working DXGI implementation; never install it.'
    Note "Work directory: $work"
    if ((Hash $rootProxy) -ne $expectedProxy) { throw 'Game-root proxy hash mismatch.' }
    if ((Hash $priorProxy) -ne $expectedProxy) { throw 'Prior sandbox proxy hash mismatch.' }
    if ((Hash $priorChain) -ne $expectedChain) { throw 'Prior dummy chain hash mismatch.' }
    Note "Game-root proxy SHA-256 before: $expectedProxy"
    Note "Prior proxy SHA-256: $expectedProxy"
    Note "Prior dummy chain SHA-256: $expectedChain"
    Note "Compiler SHA-256: $(Hash $clang)"
    $copyProxy = Join-Path $work 'dxgi.dll'
    $copyChain = Join-Path $work 'dxgi.chain.dll'
    Copy-Item -LiteralPath $priorProxy -Destination $copyProxy
    Copy-Item -LiteralPath $priorChain -Destination $copyChain
    if ((Hash $copyProxy) -ne $expectedProxy -or (Hash $copyChain) -ne $expectedChain) {
        throw 'Copied proxy or chain hash mismatch.'
    }
    $source = @'
/* Sandbox-only test host; loading the copied proxy executes initialization.
   This host is not OS isolation and must be reviewed before execution.
   The dummy factory ignores the IID, clears *out, and returns E_NOTIMPL.
   A zero IID is used so an unintended real DXGI factory is not requested. */
typedef __WCHAR_TYPE__ W;
typedef void *HANDLE;
typedef unsigned long DWORD;
typedef int BOOL;
#define IMPORT __declspec(dllimport)
IMPORT DWORD __stdcall GetModuleFileNameW(HANDLE, W *, DWORD);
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
typedef long (*Factory)(const void *, void **);
typedef unsigned int (*Ping)(void);
static void line(const char *s) {
    DWORD n = 0, written = 0; while (s[n]) ++n;
    WriteFile(GetStdHandle((DWORD)-11), s, n, &written, 0);
    WriteFile(GetStdHandle((DWORD)-11), "\r\n", 2, &written, 0);
}
static void number(DWORD x) {
    char b[16]; int i = 15; b[i--] = 0;
    do { b[i--] = (char)('0' + x % 10); x /= 10; } while (x && i >= 0);
    line(b + i + 1);
}
static void die(const char *s) { DWORD e = GetLastError(); line(s); number(e); ExitProcess(1); }
static W lower(W c) { return c >= L'A' && c <= L'Z' ? c + (L'a' - L'A') : c; }
static int same(const W *a, const W *b) {
    while (*a && *b && lower(*a) == lower(*b)) { ++a; ++b; }
    return *a == *b;
}
static void append(W *dst, const W *src) { while (*dst) ++dst; while ((*dst++ = *src++) != 0) {} }
static void clearHodVariables(void) {
    W *block = GetEnvironmentStringsW(), *p;
    if (!block) die("GetEnvironmentStringsW failed; Win32 error:");
    p = block;
    while (*p) {
        W *end = p; while (*end) ++end;
        if (end - p >= 5 && lower(p[0]) == L'h' && lower(p[1]) == L'o' &&
            lower(p[2]) == L'd' && p[3] == L'_') {
            W *eq = p; while (*eq && *eq != L'=') ++eq;
            if (*eq == L'=') {
                *eq = 0;
                if (!SetEnvironmentVariableW(p, 0)) die("Could not clear HOD_ variable; Win32 error:");
                *eq = L'=';
            }
        }
        p = end + 1;
    }
    FreeEnvironmentStringsW(block);
}
void mainCRTStartup(void) {
    static W directory[32768], proxyPath[32768], chainPath[32768], actual[32768];
    static const unsigned int zeroIid[4] = {0, 0, 0, 0};
    DWORD n, i; HANDLE proxy, chain; Ping ping; Factory direct, viaName, viaOrdinal, missing;
    void *out, *sentinel = &out; long result;
    n = GetModuleFileNameW(0, directory, 32768);
    if (!n || n >= 32750) die("Cannot obtain host path; Win32 error:");
    i = n; while (i && directory[i - 1] != L'\\' && directory[i - 1] != L'/') --i;
    if (!i) die("Host directory missing; Win32 error:");
    directory[i] = 0;
    /* Avoid optimizer-generated memcpy in this intentionally CRT-free host. */
    {
        const volatile W *src = directory;
        volatile W *a = proxyPath, *b = chainPath;
        for (n = 0; n <= i; ++n) { a[n] = src[n]; b[n] = src[n]; }
    }
    append(proxyPath, L"dxgi.dll"); append(chainPath, L"dxgi.chain.dll");
    if (!SetCurrentDirectoryW(directory)) die("Cannot set sandbox directory; Win32 error:");
    clearHodVariables();
    line("Loading copied REAL proxy; initialization may have side effects.");
    proxy = LoadLibraryW(proxyPath);
    if (!proxy) die("Copied proxy load failed; Win32 error:");
    chain = GetModuleHandleW(L"dxgi.chain.dll");
    if (!chain) die("Chain not observed immediately; Win32 error:");
    n = GetModuleFileNameW(chain, actual, 32768);
    if (!n || n >= 32768 || !same(actual, chainPath)) {
        line("Chain path mismatch or unavailable; no factory calls made."); ExitProcess(2);
    }
    ping = (Ping)GetProcAddress(chain, "ProbePing");
    if (!ping || ping() != 0x484F4450u) { line("Dummy marker check failed."); ExitProcess(2); }
    direct = (Factory)GetProcAddress(chain, "CreateDXGIFactory");
    viaName = (Factory)GetProcAddress(proxy, "CreateDXGIFactory");
    viaOrdinal = (Factory)GetProcAddress(proxy, (const char *)10);
    missing = (Factory)GetProcAddress(proxy, "CreateDXGIFactory1");
    if (!direct || !viaName || !viaOrdinal || !missing || viaName != viaOrdinal) {
        line("Required exports missing or proxy name/ordinal 10 differ; no factory calls made."); ExitProcess(2);
    }
    if (GetProcAddress(chain, "CreateDXGIFactory1")) {
        line("Unexpected dummy CreateDXGIFactory1; no factory calls made."); ExitProcess(2);
    }
    out = sentinel; result = direct(zeroIid, &out);
    if ((unsigned long)result != 0x80004001UL || out != 0) {
        line("FAIL: direct dummy factory did not return E_NOTIMPL and clear output."); ExitProcess(3);
    }
    line("PASS: direct dummy factory returned E_NOTIMPL and cleared output.");
    out = sentinel; result = viaName(zeroIid, &out);
    if ((unsigned long)result != 0x80004001UL || out != 0) {
        line("FAIL: proxy factory did not exhibit the dummy's sentinel behavior."); ExitProcess(4);
    }
    line("PASS: proxy factory by name exhibited the dummy's sentinel behavior.");
    out = sentinel; result = viaOrdinal(zeroIid, &out);
    if ((unsigned long)result != 0x80004001UL || out != 0) {
        line("FAIL: proxy factory ordinal 10 did not exhibit dummy behavior."); ExitProcess(5);
    }
    line("PASS: proxy factory by ordinal 10 exhibited the dummy's sentinel behavior.");
    out = sentinel; result = missing(zeroIid, &out);
    if ((unsigned long)result != 0x80004001UL || out != sentinel) {
        line("FAIL: missing chain factory did not exhibit the expected proxy stub behavior."); ExitProcess(6);
    }
    line("PASS: missing chain Factory1 returned E_NOTIMPL without changing output.");
    line("SANDBOX ONLY: no real DXGI forwarding, game compatibility, hooks or mods tested.");
    ExitProcess(0);
}
'@
    $sourcePath = Join-Path $work 'factory-dispatch-host.c'
    $objPath = Join-Path $work 'factory-dispatch-host.obj'
    $exePath = Join-Path $work 'harmonyrecomp.exe'
    Save-Text $sourcePath $source
    Invoke-Build ("-x c -O2 -c $(Arg-Path $sourcePath) -o $(Arg-Path $objPath)") 'compile-host'
    Invoke-Build ("-nostartfiles -nostdlib -fuse-ld=lld-link -Wl,/entry:mainCRTStartup -Wl,/subsystem:console -Wl,/nodefaultlib $(Arg-Path $objPath) -lkernel32 -o $(Arg-Path $exePath)") 'link-host'
    foreach ($path in @($sourcePath, $objPath, $exePath, $copyProxy, $copyChain)) {
        Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($path), (Hash $path))
    }
    Note 'BUILD SUCCEEDED. Nothing was executed. Review before preparing any separate run.'
} catch {
    Note ('BUILD FAILED: ' + $_.Exception.Message)
} finally {
    try { Note "Game-root proxy SHA-256 after: $(Hash $rootProxy)" }
    catch { Note ('Could not hash game-root proxy after build: ' + $_.Exception.Message) }
    try { Save-Text $report (($lines -join "`r`n") + "`r`n"); Write-Host "`nReport: $report" }
    catch { Write-Host ('Could not save report: ' + $_.Exception.Message) }
}
