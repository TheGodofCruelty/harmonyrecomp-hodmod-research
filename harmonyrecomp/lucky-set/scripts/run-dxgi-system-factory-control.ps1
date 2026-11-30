# TEST ONLY: runs one selected factory-forwarding host from the reviewed build.
# This runs the copied real proxy, test chain, system DXGI and graphics code.
# The fresh directory is NOT an OS security sandbox; initialization can have
# side effects outside it. The chain is incomplete: NEVER install it in the game.
# Close the game and Mod Loader; work offline with an independently backed-up,
# disposable save. Review each report before running another factory variant.
param(
    [ValidateSet('0', '1', '2')]
    [int]$FactoryIndex = 0
)
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$build = Join-Path $research 'dxgi-system-factory-build-4ef11ab11eeb49fbac87d75deb206bbc'
$rootProxy = Join-Path $root 'dxgi.dll'
$rootGame = Join-Path $root 'harmonyrecomp.exe'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$systemDxgi = Join-Path ([Environment]::GetFolderPath('System')) 'dxgi.dll'
$proxyHash = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$gameHash = '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
$systemHash = 'D6E1AEB795EAF1161C8709B12D36AFD2707723CB0AAADE3AEB55EAEE3E53F466'
$chainHash = '51FB8F4A571F06CC3228EC1FA8B2C2AAF609E232178357C5277163D94FCFFC34'
$hostHashes = @(
    'B9E4C60DB6003DDDEC37CD3D556AB5560C56E746DABF01C171445EFE12A4B3CC',
    '85C5487836FC1A43231032FF3621676F1652EE96F9955177654E90BDA5FF4A23',
    '63A370F34950B9DEDBDE9ECC45DF0653116C9B714DC7557EDDA7429288CC88BB'
)
$factoryNames = @('CreateDXGIFactory', 'CreateDXGIFactory1', 'CreateDXGIFactory2')
$sourceHostName = "system-factory-host-$FactoryIndex.exe"
$runId = [guid]::NewGuid().ToString('N')
$dir = Join-Path $research ("dxgi-system-factory-run-$FactoryIndex-" + $runId)
$report = Join-Path $research ("dxgi-system-factory-run-$FactoryIndex-" + $runId + '.txt')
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
$systemBefore = $null
try {
    New-Item -ItemType Directory -Path $research -Force | Out-Null
    Note 'SYSTEM FACTORY CONTROL: this is a game-named TEST HOST, not the game.'
    Note 'This executes the copied real proxy, test chain and system DXGI, including initialization and graphics code.'
    Note 'This directory is NOT an OS security sandbox. The incomplete chain must NEVER be installed.'
    Note "Selected factory: $($factoryNames[$FactoryIndex]) (index $FactoryIndex); one variant only."
    Note "Source build directory: $build"
    Note "Fresh run directory: $dir"
    Note "Windows system DXGI path: $systemDxgi"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) {
        throw 'This control requires 64-bit Windows and 64-bit PowerShell.'
    }
    if (Get-Process -Name 'harmonyrecomp' -ErrorAction SilentlyContinue) {
        throw 'A harmonyrecomp process is running. Close it and retry.'
    }
    if (Test-Path -LiteralPath $rootChain) { throw 'Game-root dxgi.chain.dll exists; stop and review its owner.' }
    $rootProxyBefore = Hash $rootProxy
    $rootGameBefore = Hash $rootGame
    $systemBefore = Hash $systemDxgi
    Note "Game-root proxy SHA-256 before: $rootProxyBefore"
    Note "Game-root executable SHA-256 before: $rootGameBefore"
    Note "System DXGI SHA-256 before: $systemBefore"
    if ($rootProxyBefore -ne $proxyHash) { throw 'Game-root proxy differs from the reviewed build.' }
    if ($rootGameBefore -ne $gameHash) { throw 'Game-root executable differs from the reviewed build.' }
    if ($systemBefore -ne $systemHash) { throw 'System DXGI differs from the reviewed inventory.' }
    Check-Hash (Join-Path $build $sourceHostName) $hostHashes[$FactoryIndex]
    Check-Hash (Join-Path $build 'dxgi.dll') $proxyHash
    Check-Hash (Join-Path $build 'dxgi.chain.dll') $chainHash
    if (Test-Path -LiteralPath $dir) { throw 'Run directory already exists; refusing to reuse it.' }
    New-Item -ItemType Directory -Path $dir | Out-Null
    $testHost = Join-Path $dir 'harmonyrecomp.exe'
    Copy-Item -LiteralPath (Join-Path $build $sourceHostName) -Destination $testHost
    Copy-Item -LiteralPath (Join-Path $build 'dxgi.dll') -Destination (Join-Path $dir 'dxgi.dll')
    Copy-Item -LiteralPath (Join-Path $build 'dxgi.chain.dll') -Destination (Join-Path $dir 'dxgi.chain.dll')
    $items = @(Get-ChildItem -LiteralPath $dir -Force)
    if ($items.Count -ne 3 -or @($items | Where-Object { $_.PSIsContainer -or $_.Name -cnotin @('harmonyrecomp.exe', 'dxgi.dll', 'dxgi.chain.dll') }).Count -ne 0) {
        throw 'Run directory contains unexpected entries; refusing execution.'
    }
    Check-Hash $testHost $hostHashes[$FactoryIndex]
    Check-Hash (Join-Path $dir 'dxgi.dll') $proxyHash
    Check-Hash (Join-Path $dir 'dxgi.chain.dll') $chainHash
    Note 'The fresh directory contains only the three checked inputs before execution.'
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $testHost
    $psi.WorkingDirectory = $dir
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $hodNames = @($psi.EnvironmentVariables.Keys | Where-Object { $_ -like 'HOD_*' })
    foreach ($name in $hodNames) { $psi.EnvironmentVariables.Remove($name) }
    Note "Removed $($hodNames.Count) inherited HOD_ environment variables from the test host."
    Note 'Starting the single test host. Timeout: 20 seconds.'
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
    Note 'Review the exit code and individual observations; no other factory variant or game was tested.'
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
    try {
        $after = Hash $systemDxgi
        Note "System DXGI SHA-256 after: $after"
        if ($null -ne $systemBefore) { Note "System DXGI unchanged: $($after -eq $systemBefore)" }
    } catch { Note ('System DXGI after-check failed: ' + $_.Exception.Message) }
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
