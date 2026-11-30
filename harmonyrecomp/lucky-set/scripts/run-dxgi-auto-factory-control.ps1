# TEST ONLY: runs one host from the reviewed lazy factory-chain build.
# Executes the copied real proxy, test chain, system DXGI and graphics code.
# Research isolation is NOT an OS security sandbox; outside side effects are possible.
# The factory-only chain is incomplete: NEVER install it in the game root.
# Close game and Mod Loader, work offline, and use an independently backed-up
# disposable save. Review each report before testing another variant.
param(
    [ValidateSet('0', '1', '2')]
    [int]$FactoryIndex = 0
)
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$build = Join-Path $research 'dxgi-auto-factory-build-6f36811450bc42b9a59d6e79f1e5fde8'
$rootProxy = Join-Path $root 'dxgi.dll'
$rootGame = Join-Path $root 'harmonyrecomp.exe'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$systemDxgi = Join-Path ([Environment]::GetFolderPath('System')) 'dxgi.dll'
$proxyHash = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$gameHash = '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
$systemHash = 'D6E1AEB795EAF1161C8709B12D36AFD2707723CB0AAADE3AEB55EAEE3E53F466'
$chainHash = 'DCD62D3A568B29F467C7952D9AC10F115E39A96053122CF43EBF5DE876AF8214'
$hostHashes = @(
    '8266B4C105F4C4D5B3B775474AB88AE950268582B397553F61E983BBF69B9F30',
    '85D21D090786C8B60521F57F33FDC8105F2F031E89C561DFE557B9A48DAA7565',
    '4A54FEB641CC3C9A54AB5B7844C3CA93A0BF57FF3AFED4A2A0606DE31AEB1998'
)
$factoryNames = @('CreateDXGIFactory', 'CreateDXGIFactory1', 'CreateDXGIFactory2')
$sourceHostName = "auto-factory-host-$FactoryIndex.exe"
$runId = [guid]::NewGuid().ToString('N')
$dir = Join-Path $research ("dxgi-auto-factory-run-$FactoryIndex-" + $runId)
$report = Join-Path $research ("dxgi-auto-factory-run-$FactoryIndex-" + $runId + '.txt')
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
    Note 'AUTO FACTORY CONTROL: game-named TEST HOST, not the real game.'
    Note 'Executes the copied real proxy, test chain, system DXGI and graphics code.'
    Note 'This is NOT an OS security sandbox. Incomplete test chain: NEVER install.'
    Note 'Lazy initialization is not safe under loader lock or recursive entry.'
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
    if ($rootProxyBefore -ne $proxyHash -or $rootGameBefore -ne $gameHash -or $systemBefore -ne $systemHash) {
        throw 'A reviewed game-root or system input differs; stop and investigate.'
    }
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
    Note 'Fresh directory contains only the three checked inputs before execution.'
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
    foreach ($entry in @(@('Game-root proxy', $rootProxy, $rootProxyBefore), @('Game-root executable', $rootGame, $rootGameBefore), @('System DXGI', $systemDxgi, $systemBefore))) {
        try {
            $after = Hash $entry[1]
            Note "$($entry[0]) SHA-256 after: $after"
            if ($null -ne $entry[2]) { Note "$($entry[0]) unchanged: $($after -eq $entry[2])" }
        } catch { Note ("$($entry[0]) after-check failed: " + $_.Exception.Message) }
    }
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
