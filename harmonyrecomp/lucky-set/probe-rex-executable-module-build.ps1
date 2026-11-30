$ErrorActionPreference = 'Stop'

# Run from the game root. Builds the diagnostic but does NOT run it.
# A later execution initializes a runtime in a separate sandbox; it does not
# intentionally load default.xex, Soma, or any other guest module.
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

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-executable-module-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$guestDir = Join-Path $sandbox 'game\data\player_dll'
foreach ($dir in @($probeDir, $guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'update'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}

# Match the earlier reduced probe's isolated asset layout and capitalization.
$copies = @(
    @{ Source = $guestDll; Target = (Join-Path $guestDir 'dllSoma.dll') },
    @{ Source = $guestPatch; Target = (Join-Path $guestDir 'dllSoma.dllp') },
    @{ Source = $nativeDll; Target = (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll') }
)
foreach ($copy in $copies) {
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Target
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    $targetHash = (Get-FileHash -LiteralPath $copy.Target -Algorithm SHA256).Hash
    if ($sourceHash -ne $targetHash) { throw "Copy hash mismatch: $($copy.Target)" }
    Write-Host "Verified SHA-256 $targetHash : $($copy.Target)"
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
        // Execute only with the dedicated sandbox as the working directory.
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
        std::cout << "Reduced setup: no default.xex and no module load.\n";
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

        // Release the returned reference before shutting down the runtime.
        {
            auto executable = kernel->GetExecutableModule();
            std::cout << "Executable module after reduced setup: "
                      << (executable ? "present" : "absent") << '\n';
        }
        std::cout << "No module load was requested. Calling Runtime::Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return registry ? 0 : 14;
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
if ($buildExitCode -ne 0) { throw "Executable-module probe build failed with exit code $buildExitCode." }
