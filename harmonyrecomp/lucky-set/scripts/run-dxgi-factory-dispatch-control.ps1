# Executes ONLY the previously built TEST HOST named harmonyrecomp.exe, not the game.
# The copied real proxy executes initialization. A separate directory is NOT
# an OS security sandbox; it cannot prevent all external reads, writes or effects.
# Close the game and Mod Loader, work offline, and use an independently backed-up
# disposable save. The dummy chain is NOT a DXGI implementation. NEVER install it.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$build = Join-Path $research 'dxgi-factory-dispatch-build-95aadcd264de440ab56bdd296d210e7c'
$rootProxy = Join-Path $root 'dxgi.dll'
$rootGame = Join-Path $root 'harmonyrecomp.exe'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$hostHash = '95EF2CDF0AAC0F19E70F50B13226392C22660AA17AB4D6579A5F3347305FB292'
$proxyHash = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$chainHash = '848D578B00EA39333146E9CCB5B5B3AAF0D620BC59E959A9FAB9A64814295630'
$runId = [guid]::NewGuid().ToString('N')
$dir = Join-Path $research ('dxgi-factory-dispatch-run-' + $runId)
$report = Join-Path $research ('dxgi-factory-dispatch-run-' + $runId + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Hash([string] $path) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing file: $path" }
    return (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
}
function Check-Hash([string] $path, [string] $expected) {
    $actual = Hash $path
    if ($actual -ne $expected) { throw "Hash mismatch: $path ; actual: $actual ; expected: $expected" }
    Note ("Verified SHA-256 {0}: {1}" -f $path, $actual)
}
$p = $null
$started = $false
$timedOut = $false
$rootProxyBefore = $null
$rootGameBefore = $null
try {
    New-Item -ItemType Directory -Path $research -Force | Out-Null
    Note 'FACTORY-DISPATCH CONTROL: the game-named executable is a TEST HOST, not the game.'
    Note 'This executes the copied real proxy and dummy chain, including proxy initialization.'
    Note 'This directory is NOT an OS security sandbox. Dummy chain must NEVER be installed.'
    Note "Source build directory: $build"
    Note "Fresh run directory: $dir"
    if (Get-Process -Name 'harmonyrecomp' -ErrorAction SilentlyContinue) {
        throw 'A harmonyrecomp process is running. Close it and retry.'
    }
    if (Test-Path -LiteralPath $rootChain) { throw 'Game-root dxgi.chain.dll exists; stop and review its owner.' }
    $rootProxyBefore = Hash $rootProxy
    $rootGameBefore = Hash $rootGame
    Note "Game-root proxy SHA-256 before: $rootProxyBefore"
    Note "Game-root executable SHA-256 before: $rootGameBefore"
    if ($rootProxyBefore -ne $proxyHash) { throw 'Game-root proxy hash differs from the reviewed version.' }
    Check-Hash (Join-Path $build 'harmonyrecomp.exe') $hostHash
    Check-Hash (Join-Path $build 'dxgi.dll') $proxyHash
    Check-Hash (Join-Path $build 'dxgi.chain.dll') $chainHash
    if (Test-Path -LiteralPath $dir) { throw 'Run directory already exists; refusing to reuse it.' }
    New-Item -ItemType Directory -Path $dir | Out-Null
    foreach ($name in @('harmonyrecomp.exe', 'dxgi.dll', 'dxgi.chain.dll')) {
        Copy-Item -LiteralPath (Join-Path $build $name) -Destination (Join-Path $dir $name)
    }
    $items = @(Get-ChildItem -LiteralPath $dir -Force)
    if ($items.Count -ne 3 -or @($items | Where-Object { $_.PSIsContainer -or $_.Name -cnotin @('harmonyrecomp.exe', 'dxgi.dll', 'dxgi.chain.dll') }).Count -ne 0) {
        throw 'Run directory contains unexpected entries; refusing execution.'
    }
    $testHost = Join-Path $dir 'harmonyrecomp.exe'
    Check-Hash $testHost $hostHash
    Check-Hash (Join-Path $dir 'dxgi.dll') $proxyHash
    Check-Hash (Join-Path $dir 'dxgi.chain.dll') $chainHash
    Note 'The fresh directory contains only the three checked inputs before execution.'
    Note 'Starting the isolated test host. Timeout: 20 seconds.'
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $testHost
    $psi.WorkingDirectory = $dir
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $p = New-Object System.Diagnostics.Process
    $p.StartInfo = $psi
    if (-not $p.Start()) { throw 'Could not start the test host.' }
    $started = $true
    $outTask = $p.StandardOutput.ReadToEndAsync()
    $errTask = $p.StandardError.ReadToEndAsync()
    if (-not $p.WaitForExit(20000)) {
        $timedOut = $true
        Note 'TIMEOUT: attempting to stop the test-host process only.'
        $p.Kill()
        if (-not $p.WaitForExit(5000)) { throw 'Test host did not exit after termination attempt.' }
    }
    $p.WaitForExit()
    Note "Timed out: $timedOut"
    Note "Exit code: $($p.ExitCode)"
    Note '--- stdout ---'
    if ($outTask.Wait(2000)) { Note $outTask.Result } else { Note '[stdout did not close within 2 seconds]' }
    Note '--- stderr ---'
    if ($errTask.Wait(2000)) { Note $errTask.Result } else { Note '[stderr did not close within 2 seconds]' }
    Note 'Interpret the exit code and each host observation separately. This is not a game or real DXGI forwarding test.'
} catch {
    Note ('CONTROL ERROR: ' + $_.Exception.Message)
} finally {
    if ($null -ne $p) {
        if ($started) {
            try {
                if (-not $p.HasExited) {
                    Note 'Cleanup: attempting to stop the test-host process only.'
                    $p.Kill()
                    [void]$p.WaitForExit(5000)
                }
            } catch { Note ('Cleanup warning: ' + $_.Exception.Message) }
        }
        $p.Dispose()
    }
    try {
        $after = Hash $rootProxy
        Note "Game-root proxy SHA-256 after: $after"
        if ($null -ne $rootProxyBefore) { Note "Game-root proxy unchanged: $($after -eq $rootProxyBefore)" }
    } catch { Note ('Proxy after-check failed: ' + $_.Exception.Message) }
    try {
        $after = Hash $rootGame
        Note "Game-root executable SHA-256 after: $after"
        if ($null -ne $rootGameBefore) { Note "Game-root executable unchanged: $($after -eq $rootGameBefore)" }
    } catch { Note ('Executable after-check failed: ' + $_.Exception.Message) }
    Note "Game-root chain exists after: $(Test-Path -LiteralPath $rootChain)"
    if (Test-Path -LiteralPath $dir -PathType Container) {
        try {
            Note '--- Run directory entries after execution ---'
            foreach ($item in @(Get-ChildItem -LiteralPath $dir -Force | Sort-Object Name)) {
                Note ("{0} ; directory={1}" -f $item.Name, $item.PSIsContainer)
            }
        } catch { Note ('Run-directory after-check failed: ' + $_.Exception.Message) }
    }
    try {
        [IO.File]::WriteAllText($report, (($lines -join "`r`n") + "`r`n"), [Text.UTF8Encoding]::new($false))
        Write-Host "`nReport: $report"
    } catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
