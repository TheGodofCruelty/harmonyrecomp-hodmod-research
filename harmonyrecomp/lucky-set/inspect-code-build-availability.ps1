param(
    [string]$GameRoot = (Get-Location).ProviderPath
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GameRoot).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Game root not found: $GameRoot" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$outPath = Join-Path $outDir ('code-build-availability-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($outPath, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write), [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY CODE BUILD AVAILABILITY INVENTORY')
    $writer.WriteLine('Only this report is written. No build tools run and no game files, saves, packages or settings are changed.')
    $writer.WriteLine('Paths may reveal your Windows username. Findings do not prove build support or source/executable correspondence.')
    $writer.WriteLine("Game root: $root")
    $relativeDirs = @('.', '.setup', '.setup/package', '.setup/package/src', '.setup/package/build', '.setup/build', 'build', 'src')
    foreach ($relative in $relativeDirs) {
        $dir = Join-Path $root $relative
        $writer.WriteLine("`n=== DIRECTORY $relative ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) { $writer.WriteLine('(not present)'); continue }
        try {
            $entries = @(Get-ChildItem -LiteralPath $dir -Force -ErrorAction Stop | Sort-Object Name)
            $writer.WriteLine("Entries: $($entries.Count); showing at most 200, no recursive listing")
            foreach ($entry in ($entries | Select-Object -First 200)) {
                if ($entry.PSIsContainer) { $writer.WriteLine(('DIR  {0}' -f $entry.Name)) }
                else { $writer.WriteLine(('FILE {0} ({1} bytes)' -f $entry.Name, $entry.Length)) }
            }
        } catch { $writer.WriteLine("WARNING: directory listing failed: $($_.Exception.Message)") }
    }
    $writer.WriteLine("`n=== SELECTED FILES AND SHA-256 ===")
    $paths = @('harmonyrecomp.exe', '.setup/package/src/generated/default/harmonyrecomp_recomp.21.cpp', '.setup/package/CMakeLists.txt', '.setup/package/CMakePresets.json', '.setup/package/build/CMakeCache.txt', '.setup/build/CMakeCache.txt', 'CMakeLists.txt', 'CMakePresets.json', 'build/CMakeCache.txt')
    foreach ($relative in $paths) {
        $path = Join-Path $root $relative
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { $writer.WriteLine("$relative : not present"); continue }
        try {
            $item = Get-Item -LiteralPath $path -ErrorAction Stop
            $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash
            $writer.WriteLine(('{0} : size={1} SHA256={2}' -f $relative, $item.Length, $hash))
            if ($relative -match 'CMakeCache\.txt$') {
                $writer.WriteLine('  Selected cache entries (paths may be personal):')
                foreach ($line in (Get-Content -LiteralPath $path -ErrorAction Stop | Where-Object { $_ -match '^(CMAKE_HOME_DIRECTORY|CMAKE_BUILD_TYPE|CMAKE_GENERATOR|CMAKE_CXX_COMPILER):' })) {
                    $writer.WriteLine("  $line")
                }
            }
        } catch { $writer.WriteLine("$relative : WARNING: $($_.Exception.Message)") }
    }
    $writer.WriteLine("`n=== LIMITATIONS ===")
    $writer.WriteLine('Only selected directories and files were checked. Missing entries do not establish that build files or other installation copies are absent.')
    $writer.WriteLine('No attempt was made to check loader version, compiler availability, dependencies, source history, or whether rebuilding is supported.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $outPath"
Write-Host 'Upload the report. Only the Research report was written.'
