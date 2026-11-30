# Executes the TEST HOST named harmonyrecomp.exe, not the real game.
# The copied real proxy runs initialization; this is NOT an OS security sandbox.
# Close game and Mod Loader, work offline, and use an independently backed-up
# disposable save. Do not install the dummy chain: it cannot forward DXGI.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$dir = Join-Path $research 'dxgi-game-name-control-767bb134089a4a61ba71819f7ed9a0c3\with-chain'
$hostPath = Join-Path $dir 'harmonyrecomp.exe'
$copyProxy = Join-Path $dir 'dxgi.dll'
$copyChain = Join-Path $dir 'dxgi.chain.dll'
$rootProxy = Join-Path $root 'dxgi.dll'
$rootGame = Join-Path $root 'harmonyrecomp.exe'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$hostHash = '7234A15C879B1D217FF9A9D94548895224B56AA5B4B3FF1ABE3944C9EF74A4E0'
$proxyHash = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$chainHash = '848D578B00EA39333146E9CCB5B5B3AAF0D620BC59E959A9FAB9A64814295630'
$report = Join-Path $research ('dxgi-game-name-with-chain-' + [guid]::NewGuid().ToString('N') + '.txt')
$lines = New-Object System.Collections.Generic.List[string]
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Hash([string] $path) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing file: $path" }
    return (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
}
$p = $null
$started = $false
$timedOut = $false
try {
    Note 'WITH-CHAIN CONTROL: the game-named executable is a test host, not the game.'
    Note 'This runs the copied REAL proxy and dummy DLL; it is not an OS security sandbox.'
    Note 'Dummy chain does not forward DXGI. NEVER install it in the game root.'
    Note "Control directory: $dir"
    if (Get-Process -Name 'harmonyrecomp' -ErrorAction SilentlyContinue) {
        throw 'A harmonyrecomp process is already running. Close it and retry.'
    }
    if (Test-Path -LiteralPath $rootChain) { throw 'A game-root dxgi.chain.dll exists; stop and review its owner.' }
    if (-not (Test-Path -LiteralPath $dir -PathType Container)) { throw "Missing control directory: $dir" }
    $items = @(Get-ChildItem -LiteralPath $dir -Force)
    if ($items.Count -ne 3 -or @($items | Where-Object { $_.Name -notin @('harmonyrecomp.exe', 'dxgi.dll', 'dxgi.chain.dll') -or $_.PSIsContainer }).Count -ne 0) {
        throw 'With-chain directory contains unexpected entries; stop and review before execution.'
    }
    if ((Hash $hostPath) -ne $hostHash) { throw 'Test host hash mismatch.' }
    if ((Hash $copyProxy) -ne $proxyHash) { throw 'Copied proxy hash mismatch.' }
    if ((Hash $copyChain) -ne $chainHash) { throw 'Dummy chain hash mismatch.' }
    if ((Hash $rootProxy) -ne $proxyHash) { throw 'Game-root proxy hash mismatch.' }
    $gameBefore = Hash $rootGame
    Note "Test host SHA-256: $hostHash"
    Note "Copied and game-root proxy SHA-256 before: $proxyHash"
    Note "Dummy chain SHA-256: $chainHash"
    Note "Game-root executable SHA-256 before: $gameBefore"
    Note 'With-chain directory has only the checked host, proxy and dummy chain.'
    Note 'Starting the test host. Timeout: 20 seconds.'
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $hostPath
    $psi.WorkingDirectory = $dir
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $p = New-Object System.Diagnostics.Process
    $p.StartInfo = $psi
    if (-not $p.Start()) { throw 'Could not start test host.' }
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
    Note 'Review output, exit code, timeout and crashes separately; this is not a game test.'
    Note 'A marker pass does not test DXGI forwarding, game compatibility, hooks or mod activation.'
} catch {
    Note ("CONTROL ERROR: " + $_.Exception.Message)
} finally {
    if ($null -ne $p) {
        if ($started) {
            try {
                if (-not $p.HasExited) {
                    Note 'Cleanup: attempting to stop the test-host process only.'
                    $p.Kill()
                    [void]$p.WaitForExit(5000)
                }
            } catch { Note ("Cleanup warning: " + $_.Exception.Message) }
        }
        $p.Dispose()
    }
    try { Note "Game-root proxy SHA-256 after: $(Hash $rootProxy)" } catch { Note ("Proxy after-check failed: " + $_.Exception.Message) }
    try { Note "Game-root executable SHA-256 after: $(Hash $rootGame)" } catch { Note ("Executable after-check failed: " + $_.Exception.Message) }
    Note "Game-root chain exists after: $(Test-Path -LiteralPath $rootChain)"
    try {
        [IO.File]::WriteAllText($report, (($lines -join "`r`n") + "`r`n"), [Text.UTF8Encoding]::new($false))
        Write-Host "`nReport: $report"
    } catch { Write-Host ("Could not write report: " + $_.Exception.Message) }
}
