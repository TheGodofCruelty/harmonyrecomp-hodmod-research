$ErrorActionPreference = 'Stop'

$root = (Get-Location).Path
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'

foreach ($path in @($include, $library, $clang, $vsDevCmd)) {
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Required path not found: $path"
    }
}

$research = Join-Path $root 'Research'
$probeDir = Join-Path $research ('rex-clang-link-check-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $probeDir -Force | Out-Null

$source = @'
#include <filesystem>
#include <string_view>
#include <utility>
#include <rex/runtime.h>

// Compile and link only; the build script does not run this program.
int main(int argc, char**) {
    if (argc == 1) return 0;

    rex::Runtime runtime(std::filesystem::path("."));
    rex::RuntimeConfig config;
    config.tool_mode = true;

    auto setupStatus = runtime.Setup(std::move(config));
    auto loadStatus = runtime.LoadXexImage(std::string_view("unused"));
    auto* base = runtime.virtual_membase();
    runtime.Shutdown();
    return static_cast<int>(setupStatus != 0 || loadStatus != 0 || base == nullptr);
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII

# The tested DLL CRT setting plus targeted libcmt exclusion produced a clean link.
# This is a build-only probe; clean linkage does not establish runtime safety.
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
