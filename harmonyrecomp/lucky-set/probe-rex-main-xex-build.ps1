$ErrorActionPreference = 'Stop'

# Run from the game root. This script only copies assets and builds the probe.
# It does NOT execute the probe, initialize the runtime, or load an XEX.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$mainXex = Join-Path $root 'assets\default.xex'
$mainPatch = Join-Path $root 'assets\default.xexp'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $registryObject, $vsDevCmd, $mainXex, $mainPatch)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}

$research = Join-Path $root 'Research'
$probeDir = Join-Path $research ('rex-main-xex-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$game = Join-Path $sandbox 'game'
foreach ($dir in @($game, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}
Set-Content -LiteralPath (Join-Path $sandbox 'probe-sandbox.marker') -Value 'rex-main-xex-probe' -Encoding ASCII

foreach ($copy in @(
    @{ Source = $mainXex; Target = (Join-Path $game 'default.xex') },
    @{ Source = $mainPatch; Target = (Join-Path $game 'default.xexp') }
)) {
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Target
    $targetHash = (Get-FileHash -LiteralPath $copy.Target -Algorithm SHA256).Hash
    if ($sourceHash -ne $targetHash) { throw "Copy hash mismatch: $($copy.Target)" }
    Write-Host "Verified SHA-256 $targetHash : $($copy.Target)"
}

$source = @'
#include <cstdint>
#include <cstdlib>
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
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto cache = sandbox / "cache";
        if (!std::filesystem::is_regular_file(sandbox / "probe-sandbox.marker") ||
            !std::filesystem::is_directory(game) ||
            !std::filesystem::is_directory(user) ||
            !std::filesystem::is_directory(cache) ||
            !std::filesystem::is_regular_file(game / "default.xex") ||
            !std::filesystem::is_regular_file(game / "default.xexp")) {
            std::cerr << "Run only from the prepared sandbox with both XEX files present.\n";
            return 10;
        }

        // This is local to this process. Requesting patching is not proof it occurred.
        if (_putenv_s("REX_XEX_APPLY_PATCHES", "1") != 0) {
            std::cerr << "Could not set process-local patch environment variable.\n";
            return 11;
        }
        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced tool-mode setup; no PPCImageInfo or game function mappings.\n";
        std::cout << "Patch requested: REX_XEX_APPLY_PATCHES=1; application unverified.\n";
        // Match the observed installation's same game/update root, using a copy.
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
            std::cout << "Executable before load: " << (executable ? "present" : "absent") << '\n';
        }
        std::cout << "Requesting LoadXexImage(game:\\default.xex)...\n";
        const auto loadStatus = runtime.LoadXexImage("game:\\default.xex");
        std::cout << "LoadXexImage status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(loadStatus) << std::dec << '\n';
        bool hasExecutable = false;
        {
            auto executable = kernel->GetExecutableModule();
            hasExecutable = static_cast<bool>(executable);
            std::cout << "Executable after load: " << (hasExecutable ? "present" : "absent") << '\n';
        }
        std::cout << "No explicit launch or Soma load requested. Calling Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return (loadStatus == 0 && hasExecutable) ? 0 : 15;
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
if ($buildExitCode -ne 0) { throw "Main-XEX probe build failed with exit code $buildExitCode." }
