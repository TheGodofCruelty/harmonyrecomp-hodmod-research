# BUILD ONLY. From the game root in 64-bit PowerShell.
# The compiled test host MUST NOT be run against the actual game or real DXGI.
# No generated host, proxy or chain is loaded or executed by this builder.
# A separate reviewed runner is required; a Research folder is not OS isolation.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$work = Join-Path $research ('dxgi-20-export-host-build-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$report = Join-Path $work 'build-report.txt'
$proxy = Join-Path $root 'dxgi.dll'
$game = Join-Path $root 'harmonyrecomp.exe'
$rex = Join-Path $root 'rexruntime.dll'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$mock = Join-Path $research 'dxgi-20-export-mock-build-9afa915a234b49ffb1499c77dee7a0d7\dxgi.chain.dll'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$expectedProxy = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$expectedGame = '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
$expectedRex = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'
$expectedMock = 'CC5C3BD3C8C071A065CD8FBF0695EBA3150D822906D18AFFB7023FB57727FEDC'
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Save-Text([string] $p, [string] $s) { [IO.File]::WriteAllText($p, $s, [Text.UTF8Encoding]::new($false)) }
function Hash([string] $p) {
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing file: $p" }
    return (Get-FileHash -LiteralPath $p -Algorithm SHA256 -ErrorAction Stop).Hash
}
function Arg-Path([string] $p) { return ('"' + $p.Replace('\', '/') + '"') }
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
    foreach ($log in @($stdout, $stderr)) {
        Note "--- $([IO.Path]::GetFileName($log)) ---"
        if (Test-Path -LiteralPath $log -PathType Leaf) { Note ([IO.File]::ReadAllText($log)) }
    }
    if ($p.ExitCode -ne 0) { throw "Build step failed: $name" }
}
$before = @{}
try {
    Note 'BUILD ONLY: compiler and linker run; the host, proxy, chain, loader and game are not executed.'
    Note 'MOCK IS NOT DXGI. Never install it or call it from the game or a real DXGI client.'
    Note 'The future host loads a copy of the real proxy; initialization can have side effects.'
    Note 'Research directories do not prevent external reads, writes, or other side effects.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Game root: $root"
    Note "Work directory: $work"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) { throw 'Requires 64-bit Windows and 64-bit PowerShell.' }
    if (Test-Path -LiteralPath $rootChain) { throw 'Game-root dxgi.chain.dll exists; stop and review its owner.' }
    foreach ($entry in @(@('Proxy', $proxy, $expectedProxy), @('Game', $game, $expectedGame), @('RexRuntime', $rex, $expectedRex), @('Mock', $mock, $expectedMock))) {
        $actual = Hash $entry[1]
        $before[$entry[0]] = $actual
        Note "$($entry[0]) disk SHA-256 before: $actual"
        if ($actual -ne $entry[2]) { throw "$($entry[0]) differs from the audited input; stopping." }
    }
    Note "Compiler path: $clang"
    Note "Compiler SHA-256: $(Hash $clang)"
    $source = @'
/* Sandbox test host, NOT a DXGI client. The copied proxy's DllMain executes.
   All target/path/stub checks happen before any artificial mock function call.
   This is not OS isolation, real ABI testing, or a loader/game/mod test. */
typedef __WCHAR_TYPE__ W;
typedef void *HANDLE;
typedef unsigned long DWORD;
typedef int BOOL;
typedef unsigned long long U64;
typedef unsigned char U8;
#define IMPORT __declspec(dllimport)
IMPORT DWORD __stdcall GetModuleFileNameW(HANDLE, W *, DWORD);
IMPORT HANDLE __stdcall LoadLibraryW(const W *);
IMPORT HANDLE __stdcall GetModuleHandleW(const W *);
IMPORT void * __stdcall GetProcAddress(HANDLE, const char *);
IMPORT HANDLE __stdcall GetStdHandle(DWORD);
IMPORT BOOL __stdcall WriteFile(HANDLE, const void *, DWORD, DWORD *, void *);
IMPORT BOOL __stdcall SetCurrentDirectoryW(const W *);
IMPORT W * __stdcall GetEnvironmentStringsW(void);
IMPORT BOOL __stdcall FreeEnvironmentStringsW(W *);
IMPORT BOOL __stdcall SetEnvironmentVariableW(const W *, const W *);
IMPORT void __stdcall ExitProcess(DWORD);
typedef unsigned int (*MockFunction)(void);
struct Test { const char *name; unsigned int proxyRva, slotRva, mockRva; };
static const struct Test tests[20] = {
 {"ApplyCompatResolutionQuirking",0x1010,0xD2800,0x1000},
 {"CompatString",0x1030,0xD2808,0x1010},
 {"CompatValue",0x1050,0xD2810,0x1020},
 {"DXGIDumpJournal",0x1190,0xD2860,0x1030},
 {"PIXBeginCapture",0x11F0,0xD2878,0x1040},
 {"PIXEndCapture",0x1210,0xD2880,0x1050},
 {"PIXGetCaptureState",0x1230,0xD2888,0x1060},
 {"SetAppCompatStringPointer",0x1250,0xD2890,0x1070},
 {"UpdateHMDEmulationStatus",0x1270,0xD2898,0x1080},
 {"CreateDXGIFactory",0x1070,0xD2818,0x1090},
 {"CreateDXGIFactory1",0x1090,0xD2820,0x10A0},
 {"CreateDXGIFactory2",0x10B0,0xD2828,0x10B0},
 {"DXGID3D10CreateDevice",0x10D0,0xD2830,0x10C0},
 {"DXGID3D10CreateLayeredDevice",0x10F0,0xD2838,0x10D0},
 {"DXGID3D10GetLayeredDeviceSize",0x1110,0xD2840,0x10E0},
 {"DXGID3D10RegisterLayers",0x1130,0xD2848,0x10F0},
 {"DXGIDeclareAdapterRemovalSupport",0x1150,0xD2850,0x1100},
 {"DXGIDisableVBlankVirtualization",0x1170,0xD2858,0x1110},
 {"DXGIGetDebugInterface1",0x11B0,0xD2868,0x1120},
 {"DXGIReportAdapterConfiguration",0x11D0,0xD2870,0x1130}
};
static void line(const char *s) {
 DWORD n=0, written=0; while(s[n]) ++n;
 WriteFile(GetStdHandle((DWORD)-11),s,n,&written,0);
 WriteFile(GetStdHandle((DWORD)-11),"\r\n",2,&written,0);
}
static void fail(const char *why, const char *name) {
 line("PREFLIGHT/TEST FAILED:"); line(why); if(name) line(name); ExitProcess(2);
}
static W lower(W c) { return c>=L'A' && c<=L'Z' ? c+(L'a'-L'A') : c; }
static int same(const W *a,const W *b) {
 while(*a && *b && lower(*a)==lower(*b)) { ++a; ++b; } return *a==*b;
}
static void append(W *dst,const W *src) { while(*dst) ++dst; while((*dst++=*src++)!=0) {} }
static unsigned int read32(const U8 *p) {
 return (unsigned int)p[0] | ((unsigned int)p[1]<<8) | ((unsigned int)p[2]<<16) | ((unsigned int)p[3]<<24);
}
static U64 read64(const U8 *p) { return (U64)read32(p) | ((U64)read32(p+4)<<32); }
static void clearHodVariables(void) {
 W *block=GetEnvironmentStringsW(), *p;
 if(!block) fail("GetEnvironmentStringsW failed",0);
 p=block;
 while(*p) {
  W *end=p; while(*end) ++end;
  if(end-p>=5 && lower(p[0])==L'h' && lower(p[1])==L'o' && lower(p[2])==L'd' && p[3]==L'_') {
   W *eq=p; while(*eq && *eq!=L'=') ++eq;
   if(*eq==L'=') { *eq=0; if(!SetEnvironmentVariableW(p,0)) fail("Cannot clear HOD_ variable",0); *eq=L'='; }
  }
  p=end+1;
 }
 FreeEnvironmentStringsW(block);
}
void mainCRTStartup(void) {
 static W directory[32768], proxyPath[32768], chainPath[32768], actual[32768];
 static MockFunction direct[20], viaProxy[20];
 DWORD n,i; HANDLE proxy,chain; U8 *pb,*cb;
 n=GetModuleFileNameW(0,directory,32768);
 if(!n || n>=32750) fail("Cannot obtain host path",0);
 i=n; while(i && directory[i-1]!=L'\\' && directory[i-1]!=L'/') --i;
 if(!i) fail("Host directory missing",0);
 directory[i]=0;
 { const volatile W *src=directory; volatile W *a=proxyPath,*b=chainPath;
   for(n=0;n<=i;++n) { a[n]=src[n]; b[n]=src[n]; } }
 append(proxyPath,L"dxgi.dll"); append(chainPath,L"dxgi.chain.dll");
 if(!SetCurrentDirectoryW(directory)) fail("Cannot set test directory",0);
 clearHodVariables();
 line("Loading copied real proxy; its initialization may have side effects.");
 proxy=LoadLibraryW(proxyPath);
 if(!proxy) fail("Copied proxy load failed",0);
 n=GetModuleFileNameW(proxy,actual,32768);
 if(!n || n>=32768 || !same(actual,proxyPath)) fail("Proxy path mismatch",0);
 chain=GetModuleHandleW(L"dxgi.chain.dll");
 if(!chain || chain==proxy) fail("Expected chain module not found",0);
 n=GetModuleFileNameW(chain,actual,32768);
 if(!n || n>=32768 || !same(actual,chainPath)) fail("Chain path mismatch",0);
 pb=(U8 *)proxy; cb=(U8 *)chain;
 /* Fixed offsets only for the exact files checked by the future runner.
    Preflight all entries before invoking ANY synthetic function. */
 for(i=0;i<20;++i) {
  const struct Test *t=&tests[i];
  U8 *entry=pb+t->proxyRva, *target=cb+t->mockRva;
  void *dn=GetProcAddress(chain,t->name), *dord=GetProcAddress(chain,(const char *)(U64)(i+1));
  void *pn=GetProcAddress(proxy,t->name), *pord=GetProcAddress(proxy,(const char *)(U64)(i+1));
  unsigned int disp=t->slotRva-(t->proxyRva+7);
  unsigned int fallback=0x1000u-(t->proxyRva+19);
  if(dn!=(void *)target || dord!=(void *)target || pn!=(void *)entry || pord!=(void *)entry)
   fail("Unexpected name or ordinal address; no mock calls made",t->name);
  if(entry[0]!=0x48 || entry[1]!=0x8B || entry[2]!=0x05 || read32(entry+3)!=disp ||
     entry[7]!=0x48 || entry[8]!=0x85 || entry[9]!=0xC0 || entry[10]!=0x74 ||
     entry[11]!=0x02 || entry[12]!=0xFF || entry[13]!=0xE0 || entry[14]!=0xE9 ||
     read32(entry+15)!=fallback)
   fail("Proxy entry bytes differ; no mock calls made",t->name);
  if(read64(pb+t->slotRva)!=(U64)target) fail("Proxy slot target differs; no mock calls made",t->name);
  if(target[0]!=0xB8 || read32(target+1)!=(0x484F4400u+i+1) || target[5]!=0xC3)
   fail("Mock instruction bytes differ from mov eax, sentinel; ret; no mock calls made",t->name);
  direct[i]=(MockFunction)dn; viaProxy[i]=(MockFunction)pn;
 }
 line("PREFLIGHT PASSED: all 20 name/ordinal addresses, entry bytes, slots and mock instruction bytes match.");
 for(i=0;i<20;++i) {
  unsigned int expected=0x484F4400u+i+1;
  if(direct[i]()!=expected) fail("Direct synthetic sentinel mismatch",tests[i].name);
  if(viaProxy[i]()!=expected) fail("Proxy synthetic sentinel mismatch",tests[i].name);
  line("PASS direct and proxy synthetic sentinel:"); line(tests[i].name);
 }
 line("ALL 20 SYNTHETIC DISPATCH TESTS PASSED; no real DXGI ABI or game compatibility established.");
 ExitProcess(0);
}
'@
    $sourcePath = Join-Path $work 'dispatch-host.c'
    $objectPath = Join-Path $work 'dispatch-host.obj'
    $exePath = Join-Path $work 'harmonyrecomp.exe'
    Save-Text $sourcePath $source
    Invoke-Build ("-x c -O2 -fno-builtin -c $(Arg-Path $sourcePath) -o $(Arg-Path $objectPath)") 'compile-host'
    Invoke-Build ("-nostartfiles -nostdlib -fuse-ld=lld-link -Wl,/entry:mainCRTStartup -Wl,/subsystem:console -Wl,/nodefaultlib $(Arg-Path $objectPath) -lkernel32 -o $(Arg-Path $exePath)") 'link-host'
    foreach ($p in @($sourcePath, $objectPath, $exePath)) { Note ("SHA-256 {0}: {1}" -f [IO.Path]::GetFileName($p), (Hash $p)) }
    Note 'BUILD SUCCEEDED. The generated game-named file is a test host, not the game; nothing was executed.'
    Note 'Do not run it directly. A separate reviewed runner must create and verify fresh isolated copies.'
} catch {
    Note ('BUILD FAILED: ' + $_.Exception.Message)
} finally {
    foreach ($entry in @(@('Proxy', $proxy), @('Game', $game), @('RexRuntime', $rex), @('Mock', $mock))) {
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
