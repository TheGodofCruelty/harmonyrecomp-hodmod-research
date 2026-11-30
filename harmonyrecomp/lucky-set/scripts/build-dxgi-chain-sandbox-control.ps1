# Build-only DXGI chain-loading control. Run from the game root.
# NEVER put the dummy DLL in the game root: it is not a DXGI implementation.
# This script DOES NOT run either the generated host or the proxy.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$proxy = Join-Path $root 'dxgi.dll'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$linker = Join-Path $root '.setup\toolchain\llvm\bin\lld-link.exe'
$expected = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
foreach ($p in @($proxy, $clang, $linker)) {
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing input: $p" }
}
$before = (Get-FileHash -LiteralPath $proxy -Algorithm SHA256).Hash
if ($before -ne $expected) { throw "Proxy hash changed: $before. Stop and review before building." }
New-Item -ItemType Directory -Path $research -Force | Out-Null
$work = Join-Path $research ('dxgi-chain-sandbox-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$report = Join-Path $work 'build-report.txt'
$lines = New-Object System.Collections.Generic.List[string]
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Save-Text([string] $path, [string] $text) {
    [IO.File]::WriteAllText($path, $text, [Text.UTF8Encoding]::new($false))
}
function Arg-Path([string] $p) { return ('"' + $p.Replace('\', '/') + '"') }
function Invoke-Build([string] $exe, [string] $argsText, [string] $name) {
    $rsp = Join-Path $work ($name + '.rsp')
    $out = Join-Path $work ($name + '.stdout.txt')
    $err = Join-Path $work ($name + '.stderr.txt')
    Save-Text $rsp $argsText
    Note ("`n=== $name ===")
    $p = Start-Process -FilePath $exe -ArgumentList ('@"' + $rsp + '"') `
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
    Note 'BUILD ONLY: no game, generated host or DLL is executed.'
    Note 'Dummy chain is NOT a functioning DXGI implementation; never install it.'
    Note "Work directory: $work"
    Note "Original proxy SHA-256: $before"
    Note "Compiler SHA-256: $((Get-FileHash -LiteralPath $clang -Algorithm SHA256).Hash)"
    Note "Linker SHA-256: $((Get-FileHash -LiteralPath $linker -Algorithm SHA256).Hash)"
    Copy-Item -LiteralPath $proxy -Destination (Join-Path $work 'dxgi.dll')
    if ((Get-FileHash -LiteralPath (Join-Path $work 'dxgi.dll') -Algorithm SHA256).Hash -ne $expected) { throw 'Copied proxy hash mismatch.' }
    $chainC = @'
/* Sandbox-only. No DllMain, no hooks, and deliberately NOT a DXGI forwarder. */
unsigned int ProbePing(void) { return 0x484F4450u; }
long CreateDXGIFactory(const void *iid, void **out) {
    (void)iid;
    if (out) *out = 0;
    return (long)0x80004001u; /* E_NOTIMPL */
}
'@
    $chainDef = @'
LIBRARY dxgi.chain
EXPORTS
    CreateDXGIFactory @10
    ProbePing @21
'@
    $hostC = @'
/* Isolated host: loading the real proxy can run its initialization and have side effects. */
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
    DWORD n, i; HANDLE proxy, chain; unsigned int (*ping)(void);
    n = GetModuleFileNameW(0, directory, 32768);
    if (!n || n >= 32750) die("Could not obtain sandbox host path; Win32 error:");
    i = n; while (i && directory[i - 1] != L'\\' && directory[i - 1] != L'/') --i;
    if (!i) die("Sandbox host directory missing; Win32 error:");
    directory[i] = 0;
    /* Volatile accesses prevent -O2 from replacing these copies with CRT memcpy.
       This host is deliberately linked without the C runtime. */
    {
        const volatile W *src = directory;
        volatile W *proxyDst = proxyPath, *chainDst = chainPath;
        for (n = 0; n <= i; ++n) { proxyDst[n] = src[n]; chainDst[n] = src[n]; }
    }
    append(proxyPath, L"dxgi.dll"); append(chainPath, L"dxgi.chain.dll");
    if (!SetCurrentDirectoryW(directory)) die("Could not set sandbox directory; Win32 error:");
    clearHodVariables();
    line("Sandbox host: loading copied proxy. This executes proxy initialization.");
    proxy = LoadLibraryW(proxyPath);
    if (!proxy) die("Copied proxy LoadLibraryW failed; Win32 error:");
    line("Copied proxy loaded. Checking whether it loaded the dummy chain.");
    chain = GetModuleHandleW(L"dxgi.chain.dll");
    if (!chain) die("Chain not observed immediately; Win32 error:");
    n = GetModuleFileNameW(chain, actual, 32768);
    if (!n || n >= 32768 || !same(actual, chainPath)) die("Chain path mismatch or unavailable; Win32 error:");
    ping = (unsigned int (*)(void))GetProcAddress(chain, "ProbePing");
    if (!ping) die("ProbePing not found; Win32 error:");
    if (ping() != 0x484F4450u) { line("ProbePing returned an unexpected value."); ExitProcess(2); }
    line("PASS: proxy loaded the sandbox chain and ProbePing returned the expected value.");
    line("This does NOT test DXGI forwarding, the game, hooks, or .hodmod activation.");
    ExitProcess(0);
}
'@
    $chainSource = Join-Path $work 'chain-probe.c'
    $def = Join-Path $work 'chain-probe.def'
    $hostSource = Join-Path $work 'sandbox-host.c'
    Save-Text $chainSource $chainC
    Save-Text $def $chainDef
    Save-Text $hostSource $hostC
    $chainObj = Join-Path $work 'chain-probe.obj'
    $hostObj = Join-Path $work 'sandbox-host.obj'
    $chainDll = Join-Path $work 'dxgi.chain.dll'
    $hostExe = Join-Path $work 'sandbox-host.exe'
    Invoke-Build $clang ("-x c -O2 -c $(Arg-Path $chainSource) -o $(Arg-Path $chainObj)") 'compile-chain'
    Invoke-Build $linker ("/dll /noentry /nodefaultlib /machine:x64 /def:$(Arg-Path $def) /out:$(Arg-Path $chainDll) /implib:$(Arg-Path (Join-Path $work 'chain-probe.lib')) $(Arg-Path $chainObj)") 'link-chain'
    Invoke-Build $clang ("-x c -O2 -c $(Arg-Path $hostSource) -o $(Arg-Path $hostObj)") 'compile-host'
    Invoke-Build $clang ("-nostartfiles -nostdlib -fuse-ld=lld-link -Wl,/entry:mainCRTStartup -Wl,/subsystem:console -Wl,/nodefaultlib $(Arg-Path $hostObj) -lkernel32 -o $(Arg-Path $hostExe)") 'link-host'
    foreach ($p in @($chainSource, $def, $hostSource, $chainDll, $hostExe, (Join-Path $work 'dxgi.dll'))) {
        if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Expected output missing: $p" }
        Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($p), (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash)
    }
    Note 'BUILD SUCCEEDED. Nothing was launched. Await review before running sandbox-host.exe.'
} catch {
    Note ("BUILD FAILED: " + $_.Exception.Message)
} finally {
    try { Note "Original proxy SHA-256 after: $((Get-FileHash -LiteralPath $proxy -Algorithm SHA256).Hash)" }
    catch { Note 'Could not hash original proxy after build.' }
    Save-Text $report (($lines -join "`r`n") + "`r`n")
    Write-Host "`nReport: $report"
}
