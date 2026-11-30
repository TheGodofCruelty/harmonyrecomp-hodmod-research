param(
    [string]$GameRoot = (Get-Location).ProviderPath
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GameRoot).ProviderPath
$src = Join-Path $root '.setup\package\src'
if (-not (Test-Path -LiteralPath $src -PathType Container)) {
    throw "Source directory not found: $src"
}
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$outFile = Join-Path $outDir ('source-build-config-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$w = [IO.StreamWriter]::new([IO.File]::Open($outFile, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write), [Text.UTF8Encoding]::new($false))
try {
    $w.WriteLine('READ-ONLY SOURCE BUILD CONFIGURATION INVENTORY')
    $w.WriteLine('Only this report is written. No build, configuration or game modification is performed.')
    $w.WriteLine('Review before sharing: presets, cache entries and paths can contain personal information or secrets.')
    $w.WriteLine("Game root: $root")
    foreach ($rel in @('CMakePresets.json', 'CMakeLists.txt', 'sdk-pin.txt')) {
        $path = Join-Path $src $rel
        $w.WriteLine("`n=== SOURCE FILE: $rel ===")
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { $w.WriteLine('(not found)'); continue }
        $item = Get-Item -LiteralPath $path
        $w.WriteLine(('Bytes: {0}; SHA-256: {1}' -f $item.Length, (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash))
        if ($item.Length -gt 262144) { $w.WriteLine('(file exceeds 256 KiB; contents omitted)'); continue }
        $w.WriteLine([IO.File]::ReadAllText($path))
    }
    $readme = Join-Path $src 'README.md'
    $w.WriteLine("`n=== README BUILD-RELATED CONTEXT ===")
    if (Test-Path -LiteralPath $readme -PathType Leaf) {
        $lines = @(Get-Content -LiteralPath $readme)
        $selected = New-Object 'System.Collections.Generic.HashSet[int]'
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match '(?i)\b(cmake|build|compile|toolchain|preset|visual studio|ninja)\b') {
                for ($j = [Math]::Max(0, $i - 3); $j -le [Math]::Min($lines.Count - 1, $i + 6); $j++) { [void]$selected.Add($j) }
            }
        }
        foreach ($i in @($selected | Sort-Object | Select-Object -First 500)) { $w.WriteLine(('{0}: {1}' -f ($i + 1), $lines[$i])) }
        if ($selected.Count -gt 500) { $w.WriteLine('(context capped at 500 lines)') }
    } else { $w.WriteLine('(not found)') }
    foreach ($rel in @('.setup\package\src\out', '.setup\toolchain', '.setup\package\sdk')) {
        $dir = Join-Path $root $rel
        $w.WriteLine("`n=== DIRECTORY: $rel (immediate entries only) ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) { $w.WriteLine('(not found)'); continue }
        $entries = @(Get-ChildItem -LiteralPath $dir -Force | Sort-Object Name)
        $w.WriteLine(('Entries: {0}; showing up to 100' -f $entries.Count))
        foreach ($item in ($entries | Select-Object -First 100)) {
            $kind = if ($item.PSIsContainer) { 'DIR ' } else { 'FILE' }
            $w.WriteLine(('{0} {1}' -f $kind, $item.Name))
            if ($rel -eq '.setup\package\src\out' -and $item.PSIsContainer) {
                $cache = Join-Path $item.FullName 'CMakeCache.txt'
                if (Test-Path -LiteralPath $cache -PathType Leaf) {
                    $w.WriteLine(('  CMakeCache.txt SHA-256: {0}' -f (Get-FileHash -LiteralPath $cache -Algorithm SHA256).Hash))
                    foreach ($line in (Get-Content -LiteralPath $cache | Where-Object { $_ -match '^(CMAKE_HOME_DIRECTORY|CMAKE_BUILD_TYPE|CMAKE_GENERATOR|CMAKE_CXX_COMPILER|CMAKE_MAKE_PROGRAM):' })) { $w.WriteLine("  $line") }
                }
            }
        }
    }
    $w.WriteLine("`n=== TOOLS RESOLVED FROM CURRENT POWERSHELL PATH ===")
    foreach ($name in @('cmake.exe', 'ninja.exe', 'cl.exe', 'clang++.exe', 'g++.exe')) {
        $cmd = Get-Command $name -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd) { $w.WriteLine(('{0}: {1}' -f $name, $cmd.Source)) } else { $w.WriteLine("${name}: not found on PATH") }
    }
    $w.WriteLine("`nLimitations: only listed directories and immediate out caches were inspected; toolchain tools may exist outside PATH. No source/executable correspondence or supported build method is established.")
} finally { $w.Dispose() }
Write-Host "Report saved: $outFile"
Write-Host 'Review it for private information before sharing. No build was run.'
