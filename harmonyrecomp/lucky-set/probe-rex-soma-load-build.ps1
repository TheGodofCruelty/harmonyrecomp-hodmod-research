$ErrorActionPreference = 'Stop'

# Run from the game root. This script builds the probe but DOES NOT run it.
# The executable, if run later, attempts module loading and may have side effects.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$guestDll = Join-Path $root 'assets\data\player_dll\dllSoma.dll'
$guestPatch = Join-Path $root 'assets\data\player_dll\dllSoma.dllp'
$nativeDll = Join-Path $root 'harmonyrecomp_dllSoma.dll'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $registryObject, $vsDevCmd, $guestDll, $guestPatch, $nativeDll)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-soma-load-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$guestDir = Join-Path $sandbox 'game\data\player_dll'
foreach ($dir in @($probeDir, $guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'update'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}

# Preserve the exact on-disk names; Windows existence checks do not establish Linux behavior.
Copy-Item -LiteralPath $guestDll -Destination (Join-Path $guestDir 'dllSoma.dll')
Copy-Item -LiteralPath $guestPatch -Destination (Join-Path $guestDir 'dllSoma.dllp')
Copy-Item -LiteralPath $nativeDll -Destination (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll')

# Verify each copied file matches its source at the time of this check.
foreach ($pair in @(
    @($guestDll, (Join-Path $guestDir 'dllSoma.dll')),
    @($guestPatch, (Join-Path $guestDir 'dllSoma.dllp')),
    @($nativeDll, (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll'))
)) {
    $originalHash = (Get-FileHash -LiteralPath $pair[0] -Algorithm SHA256).Hash
    $copyHash = (Get-FileHash -LiteralPath $pair[1] -Algorithm SHA256).Hash
    if ($originalHash -ne $copyHash) { throw "Copy hash mismatch: $($pair[1])" }
    Write-Host "Verified SHA-256 $copyHash : $($pair[1])"
}

$source = @'
#include <cstdint>
#include <exception>
#include <filesystem>
#include <iomanip>
#include <iostream>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/kernel_state.h>
#include <rex/system/user_module.h>

void RegisterRecompiledModules(rex::system::KernelState*);

int main() {
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        // Run only from the dedicated sandbox, never from the game root.
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto update = sandbox / "update";
        const auto cache = sandbox / "cache";
        for (const auto& dir : {game, user, update, cache}) {
            if (!std::filesystem::is_directory(dir)) {
                std::cerr << "Missing sandbox directory: " << dir << '\n';
                return 10;
            }
        }
        if (!std::filesystem::is_regular_file(game / "data" / "player_dll" / "dllSoma.dll")) {
            std::cerr << "Sandbox Soma guest DLL is missing.\n";
            return 11;
        }

        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced diagnostic: tool mode, no main PPCImageConfig or default.xex.\n";
        rex::Runtime runtime(game, user, update, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto status = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(status) << std::dec << '\n';
        if (status != 0) return 12;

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

        // This is a candidate VFS path, not yet a verified loader convention.
        // false avoids requesting the guest DLL entry point, but does not rule
        // out other guest, native-library, runtime, or process side effects.
        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";
        std::cout << "Attempting LoadUserModule with call_entry=false: " << candidate << '\n';
        bool loaded = false;
        {
            auto module = kernel->LoadUserModule(candidate, false);
            if (!module) {
                std::cerr << "LoadUserModule returned null.\n";
            } else {
                loaded = true;
                std::cout << "Module name: " << module->name() << '\n';
                std::cout << "Module path: " << module->path() << '\n';
                std::cout << "Processor-module pointer: "
                          << (module->processor_module() ? "non-null" : "null") << '\n';
                std::cout << "Requesting unload with call_entry=false...\n";
                kernel->UnloadUserModule(module, false);
                std::cout << "UnloadUserModule returned.\n";
            }
        }
        std::cout << "Calling Runtime::Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return loaded ? 0 : 15;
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
Push-Location $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was NOT run. Do not run it yet.'
if ($buildExitCode -ne 0) { throw "Soma load probe build failed with exit code $buildExitCode." }
