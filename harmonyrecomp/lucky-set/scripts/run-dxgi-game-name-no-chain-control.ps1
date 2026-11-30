# Runs the sandbox TEST HOST named harmonyrecomp.exe, not the actual game.
# This executes the REAL copied DXGI proxy and may have side effects.
# Run only after review, with game and Mod Loader closed, offline, and a
# separately backed-up disposable save available. This is not an OS sandbox.
# The dummy dxgi.chain.dll is not a DXGI implementation: never install it.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$control = Join-Path $research 'dxgi-game-name-control-767bb134089a4a61ba71819f7ed9a0c3'
$dir = Join-Path $control 'without-chain'
$hostPath = Join-Path $dir 'harmonyrecomp.exe'
$copyProxy = Join-Path $dir 'dxgi.dll'
$rootProxy = Join-Path $root 'dxgi.dll'
$rootGame = Join-Path $root 'harmonyrecomp.exe'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$hostHash = '7234A15C879B1D217FF9A9D94548895224B56AA5B4B3FF1ABE3944C9EF74A4E0'
$proxyHash = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$report = Join-Path $research ('dxgi-game-name-no-chain-' + [guid]::NewGuid().ToString('N') + '.txt')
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
    Note 'NO-CHAIN CONTROL: the game-named executable is a test host, not the game.'
    Note 'This run executes the copied REAL proxy. It is not an OS security sandbox.'
    Note "Control directory: $dir"
    if (Get-Process -Name 'harmonyrecomp' -ErrorAction SilentlyContinue) {
        throw 'A harmonyrecomp process is already running. Close the game and retry.'
    }
    if (Test-Path -LiteralPath $rootChain) { throw 'A game-root dxgi.chain.dll exists; stop and review its owner.' }
    if (-not (Test-Path -LiteralPath $dir -PathType Container)) { throw "Missing control directory: $dir" }
    $items = @(Get-ChildItem -LiteralPath $dir -Force)
    if ($items.Count -ne 2 -or @($items | Where-Object { $_.Name -notin @('harmonyrecomp.exe', 'dxgi.dll') -or $_.PSIsContainer }).Count -ne 0) {
        throw 'No-chain directory contains unexpected entries; stop and review before execution.'
    }
    if ((Hash $hostPath) -ne $hostHash) { throw 'Test host hash mismatch.' }
    if ((Hash $copyProxy) -ne $proxyHash) { throw 'Copied proxy hash mismatch.' }
    if ((Hash $rootProxy) -ne $proxyHash) { throw 'Game-root proxy hash mismatch.' }
    $gameBefore = Hash $rootGame
    Note "Test host SHA-256: $hostHash"
    Note "Copied and game-root proxy SHA-256 before: $proxyHash"
    Note "Game-root executable SHA-256 before: $gameBefore"
    Note 'No-chain control directory has only the checked host and proxy.'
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
    Note 'Expected no-chain observation: host reports that the chain was not observed; this alone is not a proxy failure.'
    Note 'Review output and any timeout or crash separately. No with-chain test has been run by this script.'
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
