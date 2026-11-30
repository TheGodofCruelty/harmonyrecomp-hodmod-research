# BUILD ONLY: from the game root in 64-bit PowerShell.
# Compiles a test host under ./Research/. Does not run the host or load the
# proxy, chain, Windows DXGI, loader or game. NEVER install the test chain.
# Do not run this host directly; any execution requires a separately reviewed
# runner, fresh checked copies, offline conditions and a disposable backed-up save.
# The test chain starts with NULL slots and is not a production forwarder.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$work = Join-Path $research ('dxgi-19-target-host-build-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
$report = Join-Path $work 'build-report.txt'
$proxy = Join-Path $root 'dxgi.dll'
$game = Join-Path $root 'harmonyrecomp.exe'
$rex = Join-Path $root 'rexruntime.dll'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$system = Join-Path ([Environment]::GetFolderPath('System')) 'dxgi.dll'
$chain = Join-Path $research 'dxgi-19-target-thunk-build-5d341edc8ede42ec876287f570d56afa\dxgi.chain.dll'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$linker = Join-Path $root '.setup\toolchain\llvm\bin\lld-link.exe'
$expectedProxy = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$expectedGame = '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
$expectedRex = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'
$expectedSystem = 'D6E1AEB795EAF1161C8709B12D36AFD2707723CB0AAADE3AEB55EAEE3E53F466'
$expectedChain = '3AC3838F9E4CE01BAA826F76F78CB47903CA50F3AF561C9022A3BC097D1ADC33'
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
    foreach ($f in @($stdout, $stderr)) {
        Note "--- $([IO.Path]::GetFileName($f)) ---"
        if (Test-Path -LiteralPath $f -PathType Leaf) { Note ([IO.File]::ReadAllText($f)) }
    }
    if ($p.ExitCode -ne 0) { throw "Build step failed: $name" }
}
$before = @{}
try {
    Note 'BUILD ONLY: compiler and linker run; generated host, proxy, chain, system DXGI, loader and game are not loaded or run.'
    Note 'The chain is test-only, incomplete and initially NULL; never install or call it from the game.'
    Note 'Future execution would load copied proxy/chain and real DXGI and may have external side effects; Research is not an OS sandbox.'
    Note 'This is not a test of startup initialization, concurrency, native mod activation, soul effects or game compatibility.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Game root: $root"
    Note "Work directory: $work"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) { throw 'Requires 64-bit Windows and 64-bit PowerShell.' }
    if (Test-Path -LiteralPath $rootChain) { throw 'A game-root dxgi.chain.dll exists; stop and review its owner.' }
    foreach ($entry in @(@('Proxy',$proxy,$expectedProxy), @('Game',$game,$expectedGame), @('RexRuntime',$rex,$expectedRex), @('SystemDXGI',$system,$expectedSystem), @('TestChain',$chain,$expectedChain))) {
        $actual = Hash $entry[1]; $before[$entry[0]] = $actual
        Note "$($entry[0]) SHA-256 before: $actual"
        if ($actual -ne $entry[2]) { throw "$($entry[0]) differs from the reviewed input; stopping." }
    }
    Note "Compiler SHA-256: $(Hash $clang)"
    Note "Linker SHA-256: $(Hash $linker)"
    $source = @'
/* FUTURE TEST HOST, not the game. Never run directly. The runner must check
   hashes and provide only checked copies in a fresh directory. Process attach
   happens before path/slot checks. This control configures after attach and
   therefore does not solve production startup, reentrancy or concurrency. */
typedef __WCHAR_TYPE__ W;
typedef void *HANDLE;
typedef unsigned long DWORD;
typedef int BOOL;
typedef unsigned long long U64;
typedef unsigned char U8;
#define IMPORT __declspec(dllimport)
IMPORT DWORD __stdcall GetModuleFileNameW(HANDLE,W *,DWORD);
IMPORT DWORD __stdcall GetSystemDirectoryW(W *,DWORD);
IMPORT HANDLE __stdcall LoadLibraryW(const W *);
IMPORT HANDLE __stdcall GetModuleHandleW(const W *);
IMPORT BOOL __stdcall GetModuleHandleExW(DWORD,const W *,HANDLE *);
IMPORT void * __stdcall GetProcAddress(HANDLE,const char *);
IMPORT HANDLE __stdcall GetStdHandle(DWORD);
IMPORT BOOL __stdcall WriteFile(HANDLE,const void *,DWORD,DWORD *,void *);
IMPORT BOOL __stdcall SetCurrentDirectoryW(const W *);
IMPORT int __stdcall WideCharToMultiByte(unsigned int,DWORD,const W *,int,char *,int,const char *,BOOL *);
IMPORT void __stdcall ExitProcess(DWORD);
typedef int (*Configure)(void *const *,unsigned int);
typedef long (*Factory)(const void *,void **);
typedef unsigned long (*Release)(void *);
typedef struct { unsigned int a; unsigned short b,c; unsigned char d[8]; } Guid;
static const Guid iidFactory={0x7b7166ecu,0x21c7,0x44ae,{0xb2,0x1a,0xc9,0xae,0x32,0x1a,0xe3,0x69}};
struct Entry { const char *name; unsigned int ordinal,proxyRva,proxySlot; };
static const struct Entry entries[19]={
 {"ApplyCompatResolutionQuirking",1,0x1010,0xD2800},
 {"CompatString",2,0x1030,0xD2808},
 {"CompatValue",3,0x1050,0xD2810},
 {"DXGIDumpJournal",4,0x1190,0xD2860},
 {"PIXBeginCapture",5,0x11F0,0xD2878},
 {"PIXEndCapture",6,0x1210,0xD2880},
 {"PIXGetCaptureState",7,0x1230,0xD2888},
 {"SetAppCompatStringPointer",8,0x1250,0xD2890},
 {"UpdateHMDEmulationStatus",9,0x1270,0xD2898},
 {"CreateDXGIFactory",10,0x1070,0xD2818},
 {"CreateDXGIFactory1",11,0x1090,0xD2820},
 {"CreateDXGIFactory2",12,0x10B0,0xD2828},
 {"DXGID3D10CreateDevice",13,0x10D0,0xD2830},
 {"DXGID3D10CreateLayeredDevice",14,0x10F0,0xD2838},
 {"DXGID3D10GetLayeredDeviceSize",15,0x1110,0xD2840},
 {"DXGID3D10RegisterLayers",16,0x1130,0xD2848},
 {"DXGIDeclareAdapterRemovalSupport",17,0x1150,0xD2850},
 {"DXGIGetDebugInterface1",19,0x11B0,0xD2868},
 {"DXGIReportAdapterConfiguration",20,0x11D0,0xD2870}
};
static void line(const char *s) {
 DWORD n=0,w=0; while(s[n]) ++n;
 WriteFile(GetStdHandle((DWORD)-11),s,n,&w,0);
 WriteFile(GetStdHandle((DWORD)-11),"\r\n",2,&w,0);
}
static void fail(const char *why,const char *name) {
 line("TEST FAILED:"); line(why); if(name) line(name); ExitProcess(2);
}
static void number(U64 x) {
 static const char h[]="0123456789ABCDEF"; char b[19]; int i;
 b[0]='0'; b[1]='x'; b[18]=0;
 for(i=17;i>=2;--i) { b[i]=h[x&15]; x>>=4; } line(b);
}
static void wide(const W *s) {
 static char b[131072];
 if(!WideCharToMultiByte(65001,0,s,-1,b,(int)sizeof(b),0,0)) fail("Cannot encode module path",0);
 line(b);
}
static W lower(W c) { return c>=L'A' && c<=L'Z' ? c+(L'a'-L'A') : c; }
static int same(const W *a,const W *b) {
 while(*a && *b && lower(*a)==lower(*b)) { ++a; ++b; } return *a==*b;
}
static void append(W *d,const W *s) { while(*d) ++d; while((*d++=*s++)!=0) {} }
static unsigned int read32(const U8 *p) {
 return (unsigned int)p[0] | ((unsigned int)p[1]<<8) | ((unsigned int)p[2]<<16) | ((unsigned int)p[3]<<24);
}
static U64 read64(const U8 *p) { return (U64)read32(p) | ((U64)read32(p+4)<<32); }
static void verifyPath(HANDLE h,const W *expected,W *actual) {
 DWORD n=GetModuleFileNameW(h,actual,32768);
 if(!n || n>=32768 || !same(actual,expected)) fail("Module path mismatch or unavailable",0);
}
static HANDLE ownerOf(void *p,W *path) {
 HANDLE h=0; DWORD n;
 /* FROM_ADDRESS | UNCHANGED_REFCOUNT: report provenance, don't add a ref. */
 if(!GetModuleHandleExW(6,(const W *)(U64)p,&h) || !h) fail("No owning module for resolved address",0);
 n=GetModuleFileNameW(h,path,32768);
 if(!n || n>=32768) fail("Cannot read owning module path",0);
 return h;
}
static void checkProxyEntry(U8 *pb,unsigned int rva,unsigned int slot) {
 U8 *p=pb+rva; unsigned int disp=slot-(rva+7), fallback=0x1000u-(rva+19);
 if(p[0]!=0x48 || p[1]!=0x8B || p[2]!=0x05 || read32(p+3)!=disp ||
    p[7]!=0x48 || p[8]!=0x85 || p[9]!=0xC0 || p[10]!=0x74 || p[11]!=0x02 ||
    p[12]!=0xFF || p[13]!=0xE0 || p[14]!=0xE9 || read32(p+15)!=fallback)
  fail("Unexpected proxy entry bytes",0);
}
static void callFactory(void *p,const char *label) {
 void *out=0; void **vt; long hr;
 line(label); hr=((Factory)p)(&iidFactory,&out);
 line("HRESULT (low 32 bits):"); number((unsigned int)hr);
 if(hr<0 || !out) fail("Factory1 did not return an interface",0);
 vt=*(void ***)out;
 if(!vt || !vt[2]) fail("Factory interface lacks Release",0);
 ((Release)vt[2])(out); line("PASS: non-null factory interface released.");
}
void mainCRTStartup(void) {
 static W dir[32768],proxyPath[32768],chainPath[32768],sysPath[32768],actual[32768];
 static void *targets[19];
 DWORD n,i; HANDLE proxy,chain,system,self,owner; U8 *pb,*cb; Configure configure; void *p;
 n=GetModuleFileNameW(0,dir,32768);
 if(!n || n>=32740) fail("Cannot obtain host path",0);
 i=n; while(i && dir[i-1]!=L'\\' && dir[i-1]!=L'/') --i;
 if(!i) fail("Host directory missing",0); dir[i]=0;
 { const volatile W *s=dir; volatile W *a=proxyPath,*b=chainPath;
   for(n=0;n<=i;++n) { a[n]=s[n]; b[n]=s[n]; } }
 append(proxyPath,L"dxgi.dll"); append(chainPath,L"dxgi.chain.dll");
 n=GetSystemDirectoryW(sysPath,32768);
 if(!n || n>=32740) fail("Cannot obtain Windows system directory",0);
 if(sysPath[n-1]!=L'\\') append(sysPath,L"\\"); append(sysPath,L"dxgi.dll");
 if(!SetCurrentDirectoryW(dir)) fail("Cannot set test directory",0);
 self=GetModuleHandleW(0); if(!self) fail("Cannot identify test host",0);
 line("Loading copied proxy: process attach may have side effects before preflight.");
 proxy=LoadLibraryW(proxyPath); if(!proxy) fail("Proxy load failed",0);
 verifyPath(proxy,proxyPath,actual);
 chain=GetModuleHandleW(L"dxgi.chain.dll");
 if(!chain || chain==proxy || chain==self) fail("Test chain missing or aliased",0);
 verifyPath(chain,chainPath,actual); pb=(U8 *)proxy; cb=(U8 *)chain;
 p=GetProcAddress(chain,"ProbeConfigure");
 if(!p || p!=GetProcAddress(chain,(const char *)(U64)21) || ownerOf(p,actual)!=chain)
  fail("ProbeConfigure missing, ordinal mismatch or wrong owner",0);
 configure=(Configure)p;
 for(i=0;i<19;++i) {
  const struct Entry *e=&entries[i]; U8 *t=cb+0x1000+6*i;
  unsigned int disp=0x3000+8*i-(0x1000+6*i+6);
  if(GetProcAddress(chain,e->name)!=(void *)t || GetProcAddress(chain,(const char *)(U64)e->ordinal)!=(void *)t ||
     GetProcAddress(proxy,e->name)!=(void *)(pb+e->proxyRva) ||
     GetProcAddress(proxy,(const char *)(U64)e->ordinal)!=(void *)(pb+e->proxyRva))
   fail("Name or ordinal address differs",e->name);
  checkProxyEntry(pb,e->proxyRva,e->proxySlot);
  if(read64(pb+e->proxySlot)!=(U64)t) fail("Proxy slot does not point to the expected thunk",e->name);
  if(t[0]!=0xFF || t[1]!=0x25 || read32(t+2)!=disp) fail("Thunk bytes or target slot differ",e->name);
  if(read64(cb+0x3000+8*i)!=0) fail("A thunk slot was not initially NULL",e->name);
 }
 /* Do not probe sparse chain ordinal 18 by ordinal or call its proxy fallback. */
 if(GetProcAddress(chain,"DXGIDisableVBlankVirtualization")) fail("Omitted chain name unexpectedly present",0);
 if(GetProcAddress(proxy,"DXGIDisableVBlankVirtualization")!=(void *)(pb+0x1170)) fail("Unexpected missing-name proxy entry",0);
 checkProxyEntry(pb,0x1170,0xD2858);
 if(read64(pb+0xD2858)!=0) fail("Missing-name proxy slot unexpectedly set",0);
 line("PASS: checked 19 proxy entries, chain thunks and NULL target slots; omitted name has NULL proxy slot.");
 line("Loading system DXGI by absolute path after proxy attach.");
 system=LoadLibraryW(sysPath);
 if(!system || system==proxy || system==chain || system==self) fail("System DXGI missing or aliased",0);
 verifyPath(system,sysPath,actual);
 if(GetProcAddress(system,"DXGIDisableVBlankVirtualization")) fail("Recorded missing system name is now present",0);
 for(i=0;i<19;++i) {
  targets[i]=GetProcAddress(system,entries[i].name);
  if(!targets[i]) fail("System name lookup failed",entries[i].name);
  owner=ownerOf(targets[i],actual);
  if(owner==proxy || owner==chain || owner==self) fail("Resolved address aliases a test module",entries[i].name);
  line("Resolved target name:"); line(entries[i].name);
  line("Resolved target address:"); number((U64)targets[i]);
  line("Owning module path:"); wide(actual);
 }
 line("PASS: 19 system names resolved; owning paths reported, not assumed to be system DXGI.");
 if(configure(targets,18)!=0) fail("Wrong-count configuration was accepted",0);
 for(i=0;i<19;++i) if(read64(cb+0x3000+8*i)!=0) fail("Wrong-count attempt changed a slot",0);
 p=targets[10]; targets[10]=0;
 if(configure(targets,19)!=0) fail("NULL-target configuration was accepted",0);
 targets[10]=p;
 for(i=0;i<19;++i) if(read64(cb+0x3000+8*i)!=0) fail("NULL-target attempt changed a slot",0);
 if(configure(targets,19)!=1) fail("Valid configuration failed",0);
 for(i=0;i<19;++i) if(read64(cb+0x3000+8*i)!=(U64)targets[i]) fail("Configured slot differs",entries[i].name);
 if(configure(targets,19)!=0) fail("Repeated configuration was accepted",0);
 for(i=0;i<19;++i) if(read64(cb+0x3000+8*i)!=(U64)targets[i]) fail("Repeat changed a configured slot",entries[i].name);
 line("PASS: rejected wrong count and NULL, configured 19 targets, rejected repeat; checked all slots.");
 p=GetProcAddress(proxy,"CreateDXGIFactory1");
 callFactory(targets[10],"Direct system-name CreateDXGIFactory1:");
 callFactory(GetProcAddress(chain,"CreateDXGIFactory1"),"Chain CreateDXGIFactory1:");
 callFactory(p,"Proxy CreateDXGIFactory1:");
 line("CONTROL PASSED: configured single-threaded test only; no loader or game compatibility established.");
 ExitProcess(0);
}
'@
    $sourcePath = Join-Path $work 'dispatch-host.c'
    $objectPath = Join-Path $work 'dispatch-host.obj'
    $exePath = Join-Path $work 'harmonyrecomp.exe'
    Save-Text $sourcePath $source
    Invoke-Build ("-x c -O2 -fno-builtin -c $(Arg-Path $sourcePath) -o $(Arg-Path $objectPath)") 'compile-host'
    Invoke-Build ("-nostartfiles -nostdlib -fuse-ld=lld-link -Wl,/entry:mainCRTStartup -Wl,/subsystem:console -Wl,/nodefaultlib $(Arg-Path $objectPath) -lkernel32 -o $(Arg-Path $exePath)") 'link-host'
    foreach ($p in @($sourcePath,$objectPath,$exePath)) { Note ('SHA-256 {0}: {1}' -f [IO.Path]::GetFileName($p),(Hash $p)) }
    Note 'BUILD SUCCEEDED. The generated game-named file is a test host, not the game; it was not executed.'
    Note 'Do not run the host directly or install the test chain. A separately reviewed runner is required.'
} catch {
    Note ('BUILD FAILED: ' + $_.Exception.Message)
} finally {
    foreach ($entry in @(@('Proxy',$proxy), @('Game',$game), @('RexRuntime',$rex), @('SystemDXGI',$system), @('TestChain',$chain))) {
        try {
            $after = Hash $entry[1]; Note "$($entry[0]) SHA-256 after: $after"
            if ($before.ContainsKey($entry[0])) { Note "$($entry[0]) unchanged: $($after -eq $before[$entry[0]])" }
        } catch { Note ("$($entry[0]) after-check failed: " + $_.Exception.Message) }
    }
    Note "Game-root chain exists after: $(Test-Path -LiteralPath $rootChain)"
    try { Save-Text $report (($lines -join "`r`n") + "`r`n"); Write-Host "`nReport: $report" }
    catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
