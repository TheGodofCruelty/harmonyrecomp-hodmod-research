$ErrorActionPreference = 'Stop'

# Run from the game root. This script BUILDS the diagnostic but never runs it.
$root = (Get-Location).Path
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'

foreach ($path in @($include, $library, $clang, $registryObject, $vsDevCmd)) {
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Required path not found: $path"
    }
}

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-registry-setup-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
foreach ($dir in @($probeDir, $sandbox, (Join-Path $sandbox 'game'), (Join-Path $sandbox 'user'), (Join-Path $sandbox 'update'), (Join-Path $sandbox 'cache'))) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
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

void RegisterRecompiledModules(rex::system::KernelState*);

int main() {
    // Flush progress messages immediately, even if initialization fails.
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        // The working directory must be the empty, per-probe sandbox.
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

        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Constructing standalone runtime; no XEX or DLL module will be loaded.\n";
        rex::Runtime runtime(game, user, update, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        std::cout << "Calling Runtime::Setup in tool mode...\n";
        const auto status = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(status) << std::dec << '\n';
        // Treat any nonzero status conservatively as an inconclusive setup.
        if (status != 0) return 11;

        auto* kernel = runtime.kernel_state();
        if (!kernel) {
            std::cerr << "Setup returned zero, but kernel_state is null.\n";
            runtime.Shutdown();
            return 12;
        }
        constexpr auto path = "data/player_dll/dllsoma.dll";
        const auto before = kernel->FindRecompiledModule(path);
        std::cout << "Soma registry entry before explicit registration: "
                  << (before ? "present" : "absent") << '\n';
        std::cout << "Calling RegisterRecompiledModules...\n";
        RegisterRecompiledModules(kernel);
        const auto after = kernel->FindRecompiledModule(path);
        std::cout << "Soma registry entry after explicit registration: "
                  << (after ? "present" : "absent") << '\n';
        if (after) {
            std::cout << "pe_name: " << after->pe_name << '\n';
            std::cout << "guest_path: " << after->guest_path << '\n';
            std::cout << "shared_lib_name: " << after->shared_lib_name << '\n';
        }
        std::cout << "Calling Runtime::Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return after ? 0 : 13;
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
Write-Host 'The probe executable was not run.'
if ($buildExitCode -ne 0) { throw "Registry setup diagnostic build failed with exit code $buildExitCode." }
