$ErrorActionPreference = 'Stop'

# Run from the game root. Copies hash-checked guest assets and builds only.
# It does not run the executable or initialize the runtime.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$runtimeDll = Join-Path $root 'rexruntime.dll'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $vsDevCmd, $runtimeDll)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}
$runtimeHash = (Get-FileHash -LiteralPath $runtimeDll -Algorithm SHA256).Hash
if ($runtimeHash -ne '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD') {
    throw "Unexpected game-root rexruntime.dll SHA-256: $runtimeHash"
}
Write-Host "Game-root runtime SHA-256: $runtimeHash (actual loaded path must be checked at run time)"

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-vfs-path-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$game = Join-Path $sandbox 'game'
$guestDir = Join-Path $game 'data\player_dll'
foreach ($dir in @($guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}
Set-Content -LiteralPath (Join-Path $sandbox 'probe-sandbox.marker') -Value 'rex-vfs-path-probe' -Encoding ASCII

$copies = @(
    @{ Source = (Join-Path $root 'assets\default.xex'); Target = (Join-Path $game 'default.xex'); Hash = '0D625B8143E6F25ACA7FA483FBD4B649CD01BCD446BB26B78A0EE25B46E66DD8' },
    @{ Source = (Join-Path $root 'assets\default.xexp'); Target = (Join-Path $game 'default.xexp'); Hash = '4228A979F7FF7542F56B337E6606E7B4D2FF6BD228CE480034A54CF7DBD0BD27' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dll'); Target = (Join-Path $guestDir 'dllSoma.dll'); Hash = '2C552BA776432DFB2D23A8A2E0ADD9792D9F62F4093257235153669D895D9AF0' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dllp'); Target = (Join-Path $guestDir 'dllSoma.dllp'); Hash = '01179CC9DDF658FF1EC818554EC62A108537F946B015C79AB368CA072481DD56' }
)
foreach ($copy in $copies) {
    if (-not (Test-Path -LiteralPath $copy.Source -PathType Leaf)) {
        throw "Required source file not found: $($copy.Source)"
    }
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    if ($sourceHash -ne $copy.Hash) { throw "Unexpected SHA-256 for $($copy.Source): $sourceHash" }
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
#include <rex/filesystem/vfs.h>

static void ReportRuntimePath() {
    HMODULE module = GetModuleHandleW(L"rexruntime.dll");
    if (!module) {
        std::cout << "rexruntime.dll: not found by tested module name\n";
        return;
    }
    wchar_t path[32768] = {};
    const DWORD length = GetModuleFileNameW(module, path, 32768);
    if (length == 0 || length >= 32768) {
        std::cout << "rexruntime.dll: loaded; path lookup failed or truncated\n";
        return;
    }
    std::cout << "Loaded rexruntime.dll: " << std::filesystem::path(path) << '\n';
}

static void CheckPath(rex::filesystem::VirtualFileSystem* vfs, const char* path) {
    std::cout << "Resolving: " << path << '\n';
    auto* entry = vfs->ResolvePath(path);
    if (!entry) {
        std::cout << "  Result: null\n";
        return;
    }
    std::cout << "  Result: entry\n"
              << "  Entry name: " << entry->name() << '\n'
              << "  Entry path: " << entry->path() << '\n'
              << "  Entry absolute_path: " << entry->absolute_path() << '\n'
              << "  Entry size: " << entry->size() << '\n'
              << "  Entry attributes: 0x" << std::hex << std::uppercase
              << entry->attributes() << std::dec << '\n';
}

int main() {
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
        if (marker != "rex-vfs-path-probe" ||
            !std::filesystem::is_directory(user) || !std::filesystem::is_directory(cache) ||
            !std::filesystem::is_regular_file(game / "default.xex") ||
            !std::filesystem::is_regular_file(game / "default.xexp") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dll") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dllp")) {
            std::cerr << "Run only from the prepared VFS sandbox with all required files.\n";
            return 10;
        }
        if (_putenv_s("REX_XEX_APPLY_PATCHES", "1") != 0) {
            std::cerr << "Could not set the process-local patch variable.\n";
            return 11;
        }
        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced tool-mode setup; game and update roots use sandbox/game.\n";
        std::cout << "No module registration, XEX load, Soma load, open, or explicit launch requested.\n";
        ReportRuntimePath();
        rex::Runtime runtime(game, user, game, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto status = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(status) << std::dec << '\n';
        if (status != 0) return 12;
        auto* vfs = runtime.file_system();
        if (!vfs) {
            std::cerr << "Runtime VFS pointer is null.\n";
            runtime.Shutdown();
            return 13;
        }
        // Controls and variants only. Entry paths are VFS-reported values,
        // not necessarily native Windows host paths. Never open or mutate entries.
        CheckPath(vfs, "game:\\default.xex");
        CheckPath(vfs, "game:/data/player_dll/dllSoma.dll");
        CheckPath(vfs, "game:\\data\\player_dll\\dllSoma.dll");
        CheckPath(vfs, "d:\\data\\player_dll\\dllSoma.dll");
        CheckPath(vfs, "game:/data/player_dll/__rex_vfs_absent_control__.dll");
        std::cout << "Calling Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        // Resolution outcomes are measurements, not pass/fail assertions.
        return 0;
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
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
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
if ($buildExitCode -ne 0) { throw "VFS path probe build failed with exit code $buildExitCode." }
