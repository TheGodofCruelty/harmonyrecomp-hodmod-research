$ErrorActionPreference = 'Stop'

# Run from the game root. This script copies assets and builds only.
# It does not run the executable or initialize the runtime.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$runtimeDll = Join-Path $root 'rexruntime.dll'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $registryObject, $vsDevCmd, $runtimeDll)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}
$runtimeHash = (Get-FileHash -LiteralPath $runtimeDll -Algorithm SHA256).Hash
if ($runtimeHash -ne '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD') {
    throw "Unexpected game-root rexruntime.dll SHA-256: $runtimeHash"
}
Write-Host "Game-root runtime SHA-256: $runtimeHash (actual loaded path must be checked at run time)"

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-index10-name-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$game = Join-Path $sandbox 'game'
$guestDir = Join-Path $game 'data\player_dll'
foreach ($dir in @($guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}
Set-Content -LiteralPath (Join-Path $sandbox 'probe-sandbox.marker') -Value 'rex-index10-name-probe' -Encoding ASCII

$copies = @(
    @{ Source = (Join-Path $root 'assets\default.xex'); Target = (Join-Path $game 'default.xex'); Hash = '0D625B8143E6F25ACA7FA483FBD4B649CD01BCD446BB26B78A0EE25B46E66DD8' },
    @{ Source = (Join-Path $root 'assets\default.xexp'); Target = (Join-Path $game 'default.xexp'); Hash = '4228A979F7FF7542F56B337E6606E7B4D2FF6BD228CE480034A54CF7DBD0BD27' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dll'); Target = (Join-Path $guestDir 'dllSoma.dll'); Hash = '2C552BA776432DFB2D23A8A2E0ADD9792D9F62F4093257235153669D895D9AF0' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dllp'); Target = (Join-Path $guestDir 'dllSoma.dllp'); Hash = '01179CC9DDF658FF1EC818554EC62A108537F946B015C79AB368CA072481DD56' },
    @{ Source = (Join-Path $root 'harmonyrecomp_dllSoma.dll'); Target = (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll'); Hash = '379F787D4C9570A2D4B2DF65F2239FE1CFE75EBAC1D2F76D6BA721A967B275C0' }
)
foreach ($copy in $copies) {
    if (-not (Test-Path -LiteralPath $copy.Source -PathType Leaf)) {
        throw "Required source file not found: $($copy.Source)"
    }
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    if ($sourceHash -ne $copy.Hash) {
        throw "Unexpected SHA-256 for $($copy.Source): $sourceHash"
    }
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Target
    $targetHash = (Get-FileHash -LiteralPath $copy.Target -Algorithm SHA256).Hash
    if ($targetHash -ne $copy.Hash) { throw "Copy hash mismatch: $($copy.Target)" }
    Write-Host "Verified SHA-256 $targetHash : $($copy.Target)"
}

$source = @'
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <cstdint>
#include <cstdlib>
#include <exception>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/module.h>
#include <rex/system/xmemory.h>
#include <iomanip>
#include <rex/logging.h>
#include <rex/system/kernel_state.h>
#include <rex/system/user_module.h>

void RegisterRecompiledModules(rex::system::KernelState*);

static void ReportModulePath(const wchar_t* name, const char* label) {
    HMODULE module = GetModuleHandleW(name);
    if (!module) {
        std::cout << label << ": not found by this module name\n";
        return;
    }
    wchar_t path[32768] = {};
    const DWORD length = GetModuleFileNameW(module, path, 32768);
    if (length == 0 || length >= 32768) {
        std::cout << label << ": loaded, but path lookup failed or was truncated\n";
        return;
    }
    std::cout << label << ": " << std::filesystem::path(path) << '\n';
}

// All addresses below are GUEST addresses except the explicit host pointer.
// Checks are snapshots, not a guarantee against concurrent mapping changes.
static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor, std::uint32_t slot) {
    // Guest address supplied by the bounded caller below.
    const std::uint64_t end = std::uint64_t(slot) + 4; // exclusive
    auto* memory = runtime.memory();
    if (!processor || !memory) {
        std::cerr << "Slot skipped: processor or memory is null.\n";
        return false;
    }
    const std::uint64_t base = processor->base_address();
    const std::uint64_t imageSize = processor->image_size();
    const std::uint64_t imageEnd = base + imageSize;
    std::cout << "Processor image: base=0x" << std::hex << base
              << " size=0x" << imageSize << " end(exclusive)=0x" << imageEnd
              << "; candidate=0x" << slot << std::dec << '\n';
    if (!imageSize || imageEnd > 0x100000000ULL || std::uint64_t(slot) < base || end > imageEnd) {
        std::cerr << "Slot skipped: four-byte range is outside processor image.\n";
        return false;
    }

    std::uintptr_t firstHost = 0;
    for (std::uint32_t i = 0; i < 4; ++i) {
        const std::uint32_t guest = slot + i;
        auto* heap = memory->LookupHeap(guest);
        if (!heap || guest < heap->heap_base() ||
            std::uint64_t(guest) - heap->heap_base() >= heap->heap_size()) {
            std::cerr << "Slot skipped: guest byte lacks a valid heap.\n";
            return false;
        }
        rex::memory::HeapAllocationInfo info{};
        if (!heap->QueryRegionInfo(guest, &info)) {
            std::cerr << "Slot skipped: guest region query failed.\n";
            return false;
        }
        std::cout << "Guest 0x" << std::hex << guest << " state=0x" << info.state
                  << " protect=0x" << info.protect << std::dec << '\n';
        if (!(info.state & rex::memory::kMemoryAllocationCommit) ||
            !(info.protect & rex::memory::kMemoryProtectRead)) {
            std::cerr << "Slot skipped: guest byte not committed and readable.\n";
            return false;
        }
        // Translate each byte independently; do not assume a region-size query
        // proves that an unaligned four-byte span is fully committed.
        const auto host = reinterpret_cast<std::uintptr_t>(memory->TranslateVirtual(guest));
        if (!host || (i && (firstHost > UINTPTR_MAX - i || host != firstHost + i))) {
            std::cerr << "Slot skipped: host translation null, overflowed, or noncontiguous.\n";
            return false;
        }
        if (!i) firstHost = host;
        MEMORY_BASIC_INFORMATION mbi{};
        if (VirtualQuery(reinterpret_cast<const void*>(host), &mbi, sizeof(mbi)) != sizeof(mbi)) {
            std::cerr << "Slot skipped: VirtualQuery failed, error=" << GetLastError() << '\n';
            return false;
        }
        const auto regionBase = reinterpret_cast<std::uintptr_t>(mbi.BaseAddress);
        const DWORD p = mbi.Protect;
        const DWORD kind = p & 0xFFu;
        const bool readable = kind == PAGE_READONLY || kind == PAGE_READWRITE ||
            kind == PAGE_WRITECOPY || kind == PAGE_EXECUTE_READ ||
            kind == PAGE_EXECUTE_READWRITE || kind == PAGE_EXECUTE_WRITECOPY;
        std::cout << "Host byte " << i << ": state=0x" << std::hex << mbi.State
                  << " protect=0x" << p << std::dec << '\n';
        if (host < regionBase || host - regionBase >= mbi.RegionSize ||
            mbi.State != MEM_COMMIT || (p & PAGE_GUARD) || !readable) {
            std::cerr << "Slot skipped: host mapping not committed and readable.\n";
            return false;
        }
    }

    unsigned char bytes[4]{};
    SIZE_T read = 0;
    if (!ReadProcessMemory(GetCurrentProcess(), reinterpret_cast<const void*>(firstHost),
                           bytes, sizeof(bytes), &read) || read != sizeof(bytes)) {
        std::cerr << "Slot read failed or was partial; bytes=" << read
                  << " error=" << GetLastError() << '\n';
        return false;
    }
    const std::uint32_t value = (std::uint32_t(bytes[0]) << 24) |
        (std::uint32_t(bytes[1]) << 16) | (std::uint32_t(bytes[2]) << 8) |
        std::uint32_t(bytes[3]);
    std::cout << "Slot raw bytes:" << std::hex << std::uppercase << std::setfill('0');
    for (const auto byte : bytes) std::cout << ' ' << std::setw(2) << unsigned(byte);
    std::cout << "; big-endian u32=0x" << std::setw(8) << value
              << std::dec << std::setfill(' ') << '\n';
    std::cout << "Value is an unverified guest word, not a proven call target.\n";
    return true;
}

int wmain() {
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto cache = sandbox / "cache";
        const auto player = game / "data" / "player_dll";
        std::string marker;
        std::ifstream markerFile(sandbox / "probe-sandbox.marker");
        std::getline(markerFile, marker);
        if (marker != "rex-index10-name-probe" ||
            !std::filesystem::is_directory(user) || !std::filesystem::is_directory(cache) ||
            !std::filesystem::is_regular_file(game / "default.xex") ||
            !std::filesystem::is_regular_file(game / "default.xexp") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dll") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dllp")) {
            std::cerr << "Run only from the prepared main-Soma sandbox with all required files.\n";
            return 10;
        }
        if (_putenv_s("REX_XEX_APPLY_PATCHES", "1") != 0) {
            std::cerr << "Could not set the process-local patch variable.\n";
            return 11;
        }
        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced tool mode; no PPCImageInfo or game function mappings.\n";
        std::cout << "Patching requested; application is unverified.\n";
        ReportModulePath(L"rexruntime.dll", "Loaded rexruntime.dll");
        ReportModulePath(L"harmonyrecomp_dllSoma.dll", "Native Soma before load");

        // Both game and update roots refer to the isolated copied assets.
        // The file is confined to the selected sandbox working directory.
        // Header declarations do not guarantee that every loader error is logged.
        const auto logPath = (sandbox / "rex-runtime-debug.log").string();
        std::cout << "Requesting debug log: " << logPath << '\n';
        rex::InitLogging(logPath.c_str(), spdlog::level::debug);
        struct LoggingGuard {
            ~LoggingGuard() noexcept {
                try { rex::ShutdownLogging(); } catch (...) {}
            }
        } loggingGuard;
        std::cout << "InitLogging returned.\n";
        rex::Runtime runtime(game, user, game, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto setupStatus = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(setupStatus) << std::dec << '\n';
        if (setupStatus != 0) return 12;
        auto* kernel = runtime.kernel_state();
        if (!kernel) {
            std::cerr << "Kernel state is null.\n";
            runtime.Shutdown();
            return 13;
        }
        RegisterRecompiledModules(kernel);
        const auto registry = kernel->FindRecompiledModule("data/player_dll/dllsoma.dll");
        std::cout << "Exact Soma registry entry: " << (registry ? "present" : "absent") << '\n';
        if (!registry) {
            runtime.Shutdown();
            return 14;
        }
        {
            auto executable = kernel->GetExecutableModule();
            std::cout << "Executable before main load: " << (executable ? "present" : "absent") << '\n';
        }
        std::cout << "Requesting LoadXexImage(game:\\default.xex)...\n";
        const auto mainStatus = runtime.LoadXexImage("game:\\default.xex");
        std::cout << "LoadXexImage status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(mainStatus) << std::dec << '\n';
        bool hasExecutable = false;
        {
            auto executable = kernel->GetExecutableModule();
            hasExecutable = static_cast<bool>(executable);
            std::cout << "Executable after main load: " << (hasExecutable ? "present" : "absent") << '\n';
        }
        if (mainStatus != 0 || !hasExecutable) {
            std::cerr << "Main load failed or executable reference absent; skipping Soma.\n";
            runtime.Shutdown();
            return 15;
        }

        // Candidate path as in the earlier probe. false does not guarantee
        // absence of other guest/native/runtime code execution or side effects.
        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";
        constexpr auto loadCandidate = "game:\\data\\player_dll\\dllSoma.dll";
        // Measure VFS state after the main XEX load; do not explicitly open it.
        auto* vfs = runtime.file_system();
        std::cout << "Post-main VFS: " << (vfs ? "present" : "null") << '\n';
        auto* entry = vfs ? vfs->ResolvePath(candidate) : nullptr;
        std::cout << "Post-main Soma resolution: " << (entry ? "entry" : "null") << '\n';
        if (entry) {
            std::cout << "Post-main entry name: " << entry->name() << '\n'
                      << "Post-main entry path: " << entry->path() << '\n'
                      << "Post-main entry size: " << entry->size() << '\n';
        }
        std::cout << "Requesting LoadUserModule(call_entry=false): " << loadCandidate << '\n';
        bool loaded = false;
        bool inspected = false;
        {
            auto module = kernel->LoadUserModule(loadCandidate, false);
            std::cout << "LoadUserModule returned: " << (module ? "non-null" : "null") << '\n';
            ReportModulePath(L"harmonyrecomp_dllSoma.dll", "Native Soma after load");
            if (module) {
                loaded = true;
                std::cout << "Module name: " << module->name() << '\n';
                std::cout << "Module path: " << module->path() << '\n';
                std::cout << "Processor-module pointer: "
                          << (module->processor_module() ? "non-null" : "null") << '\n';
                // The addresses below are in the main executable, not Soma.
                // Retain the reference until the bounded reads are complete.
                auto mainImage = kernel->GetExecutableModule();
                if (!mainImage || !mainImage->processor_module()) {
                    std::cerr << "Main executable or processor module unavailable; no read.\n";
                    inspected = false;
                } else {
                    auto* mainProcessor = mainImage->processor_module();
                    inspected = true;
                    constexpr std::uint32_t table = 0x821E9960;
                    for (std::uint32_t i = 0; i < 16; ++i) {
                        std::cout << "Name-region word index " << i << '\n';
                        if (!InspectCandidate(runtime, mainProcessor, table + 4 * i)) {
                            inspected = false;
                            break;
                        }
                    }
                    const std::uint32_t constants[] = {0x821CA130, 0x821CA134, 0x821CA138, 0x821CA13C};
                    for (const auto address : constants) {
                        if (!inspected) break;
                        std::cout << "Auxiliary word guest address: 0x"
                                  << std::hex << address << std::dec << '\n';
                        if (!InspectCandidate(runtime, mainProcessor, address)) inspected = false;
                    }
                }
            }
            // Release our reference before runtime shutdown; no explicit unload.
        }
        std::cout << "No explicit launch or unload requested. Calling Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return !loaded ? 16 : (inspected ? 0 : 17);
    } catch (const std::exception& e) {
        std::cerr << "C++ exception: " << e.what() << '\n';
        return 20;
    } catch (...) {
        std::cerr << "Unknown C++ exception.\n";
        return 21;
    }
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII
$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$registryObject" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host "Sandbox folder: $sandbox"
Write-Host '=== Compile and link output ==='
Push-Location -LiteralPath $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was NOT run. Do not run it yet.'
if ($buildExitCode -ne 0) { throw "Main-Soma probe build failed with exit code $buildExitCode." }
