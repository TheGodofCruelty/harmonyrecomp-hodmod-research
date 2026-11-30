$ErrorActionPreference = 'Stop'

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

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-registry-link-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $probeDir -Force | Out-Null

$source = @'
#include <iostream>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/kernel_state.h>

void RegisterRecompiledModules(rex::system::KernelState*);

// This function exists to force references into the link. main() does not call it.
int RegistryLinkCheck(rex::Runtime& runtime) {
    rex::RuntimeConfig config;
    config.tool_mode = true;
    auto status = runtime.Setup(std::move(config));
    if (status != 0) return 1;
    auto* kernel = runtime.kernel_state();
    if (!kernel) return 2;
    RegisterRecompiledModules(kernel);
    const auto result = kernel->FindRecompiledModule("data/player_dll/dllsoma.dll");
    runtime.Shutdown();
    return result ? 0 : 3;
}

int main() {
    // The volatile pointer keeps RegistryLinkCheck referenced without calling it.
    auto* volatile link_reference = &RegistryLinkCheck;
    (void)link_reference;
    std::cout << "Build-only link check; runtime was not initialized.\n";
    return 0;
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
if ($buildExitCode -ne 0) { throw "Registry link check failed with exit code $buildExitCode." }
