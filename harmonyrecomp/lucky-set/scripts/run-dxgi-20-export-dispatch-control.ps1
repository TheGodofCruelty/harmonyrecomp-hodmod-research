# TEST EXECUTION, not a build. Run from the game root in 64-bit PowerShell.
# Close the game and HoD Tools; work offline with an independently backed-up,
# disposable save. The game-named EXE below is a TEST HOST, not the game.
# Executes the copied real proxy and 20-export synthetic mock. Proxy initialization
# can have side effects outside Research. A directory is NOT an OS sandbox.
# The mock has fake signatures and is NOT DXGI. NEVER install it or use it with
# the game, HoD Tools, another real DXGI caller, or a normal mod.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$sourceHost = Join-Path $research 'dxgi-20-export-host-build-c0eef48fede7417db8a8aa46523185d5\harmonyrecomp.exe'
$sourceMock = Join-Path $research 'dxgi-20-export-mock-build-9afa915a234b49ffb1499c77dee7a0d7\dxgi.chain.dll'
$rootProxy = Join-Path $root 'dxgi.dll'
$rootGame = Join-Path $root 'harmonyrecomp.exe'
$rootRex = Join-Path $root 'rexruntime.dll'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$expectedHost = 'B6C951590B63D386FBA0FABF962BB696918EDCB040C7C236F0DD66F46B2B3ED6'
$expectedMock = 'CC5C3BD3C8C071A065CD8FBF0695EBA3150D822906D18AFFB7023FB57727FEDC'
$expectedProxy = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$expectedGame = '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
$expectedRex = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'
$names = @(
    'ApplyCompatResolutionQuirking', 'CompatString', 'CompatValue', 'DXGIDumpJournal',
    'PIXBeginCapture', 'PIXEndCapture', 'PIXGetCaptureState', 'SetAppCompatStringPointer',
    'UpdateHMDEmulationStatus', 'CreateDXGIFactory', 'CreateDXGIFactory1', 'CreateDXGIFactory2',
    'DXGID3D10CreateDevice', 'DXGID3D10CreateLayeredDevice', 'DXGID3D10GetLayeredDeviceSize',
    'DXGID3D10RegisterLayers', 'DXGIDeclareAdapterRemovalSupport', 'DXGIDisableVBlankVirtualization',
    'DXGIGetDebugInterface1', 'DXGIReportAdapterConfiguration'
)
$id = [guid]::NewGuid().ToString('N')
$dir = Join-Path $research ('dxgi-20-export-dispatch-run-' + $id)
$report = Join-Path $research ('dxgi-20-export-dispatch-run-' + $id + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $s) { $lines.Add($s); Write-Host $s }
function Hash-File([string] $path) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing file: $path" }
    return (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash
}
function Check-Hash([string] $path, [string] $expected) {
    $actual = Hash-File $path
    Note "SHA-256: $path ; $actual"
    if ($actual -ne $expected) { throw "Hash mismatch: $path ; expected $expected" }
}
$p = $null
$started = $false
$timedOut = $false
$before = @{}
try {
    New-Item -ItemType Directory -Path $research -Force | Out-Null
    Note 'SYNTHETIC 20-EXPORT DISPATCH TEST: executes a game-named TEST HOST, not the game.'
    Note 'The host loads a copied real proxy and a mock chain; proxy initialization can have external side effects.'
    Note 'Research is not an OS sandbox. Do not install or use this fake-signature mock with a real DXGI caller.'
    Note 'No real DXGI API, graphics behavior, actual game, loader compatibility, .hodmod integration, or loader-lock safety is tested.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Game root: $root"
    Note "Fresh run directory: $dir"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) { throw 'Requires 64-bit Windows and 64-bit PowerShell.' }
    $running = @(Get-Process -Name 'harmonyrecomp', 'hodtools', 'HoD Tools' -ErrorAction SilentlyContinue)
    if ($running.Count -ne 0) {
        foreach ($proc in $running) { Note "Matching process running: $($proc.ProcessName) PID $($proc.Id)" }
        throw 'Close the game and HoD Tools before running the control.'
    }
    Note 'No selected process names found; this is not a comprehensive process or offline-state check.'
    if (Test-Path -LiteralPath $rootChain) { throw 'A game-root dxgi.chain.dll exists; stop and review its owner.' }
    foreach ($entry in @(@('Proxy', $rootProxy, $expectedProxy), @('Game', $rootGame, $expectedGame), @('RexRuntime', $rootRex, $expectedRex), @('Source host', $sourceHost, $expectedHost), @('Source mock', $sourceMock, $expectedMock))) {
        $actual = Hash-File $entry[1]
        $before[$entry[0]] = $actual
        Note "$($entry[0]) SHA-256 before: $actual"
        if ($actual -ne $entry[2]) { throw "$($entry[0]) hash differs from the reviewed input; stopping." }
    }
    if (Test-Path -LiteralPath $dir) { throw 'Run directory already exists; refusing to reuse it.' }
    New-Item -ItemType Directory -Path $dir -ErrorAction Stop | Out-Null
    $hostCopy = Join-Path $dir 'harmonyrecomp.exe'
    $proxyCopy = Join-Path $dir 'dxgi.dll'
    $mockCopy = Join-Path $dir 'dxgi.chain.dll'
    Copy-Item -LiteralPath $sourceHost -Destination $hostCopy -ErrorAction Stop
    Copy-Item -LiteralPath $rootProxy -Destination $proxyCopy -ErrorAction Stop
    Copy-Item -LiteralPath $sourceMock -Destination $mockCopy -ErrorAction Stop
    $items = @(Get-ChildItem -LiteralPath $dir -Force)
    if ($items.Count -ne 3 -or @($items | Where-Object { $_.PSIsContainer -or $_.Name -cnotin @('harmonyrecomp.exe', 'dxgi.dll', 'dxgi.chain.dll') }).Count -ne 0) {
        throw 'Unexpected run-directory entries; refusing execution.'
    }
    Check-Hash $hostCopy $expectedHost
    Check-Hash $proxyCopy $expectedProxy
    Check-Hash $mockCopy $expectedMock
    Note 'Fresh directory contains only the three checked copies immediately before execution; checks are not atomic.'
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $hostCopy
    $psi.WorkingDirectory = $dir
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $hodNames = @($psi.EnvironmentVariables.Keys | Where-Object { $_ -like 'HOD_*' })
    foreach ($name in $hodNames) { $psi.EnvironmentVariables.Remove($name) }
    Note "Removed $($hodNames.Count) inherited HOD_ variables from the host environment."
    Note 'Starting the test host once; timeout 20 seconds. Proxy process-attach occurs before host preflight completes.'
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
    $outClosed = $outTask.Wait(2000)
    $errClosed = $errTask.Wait(2000)
    $stdout = if ($outClosed) { $outTask.Result } else { '[stdout did not close within 2 seconds]' }
    $stderr = if ($errClosed) { $errTask.Result } else { '[stderr did not close within 2 seconds]' }
    Note '--- stdout ---'
    Note $stdout
    Note '--- stderr ---'
    Note $stderr
    $outLines = @($stdout -split '\r?\n' | Where-Object { $_ -ne '' })
    $preflight = @($outLines | Where-Object { $_ -ceq 'PREFLIGHT PASSED: all 20 name/ordinal addresses, entry bytes, slots and mock instruction bytes match.' }).Count
    $end = @($outLines | Where-Object { $_ -ceq 'ALL 20 SYNTHETIC DISPATCH TESTS PASSED; no real DXGI ABI or game compatibility established.' }).Count
    $passNames = New-Object 'System.Collections.Generic.List[string]'
    for ($i = 0; $i -lt $outLines.Count; $i++) {
        if ($outLines[$i] -ceq 'PASS direct and proxy synthetic sentinel:') {
            if ($i + 1 -ge $outLines.Count) { throw 'Truncated PASS output.' }
            $passNames.Add($outLines[$i + 1])
        }
    }
    $namesMatch = ($passNames.Count -eq $names.Count)
    if ($namesMatch) {
        for ($i = 0; $i -lt $names.Count; $i++) { if ($passNames[$i] -cne $names[$i]) { $namesMatch = $false; break } }
    }
    Note "Output checks: preflight marker count=$preflight; per-export count=$($passNames.Count); expected order=$namesMatch; final marker count=$end."
    if ($timedOut -or $p.ExitCode -ne 0 -or -not $outClosed -or -not $errClosed -or $preflight -ne 1 -or $end -ne 1 -or -not $namesMatch) {
        throw 'Control did not satisfy all runner checks; inspect raw output.'
    }
    Note 'RUNNER CHECKS PASSED for this synthetic dispatch control only.'
    Note 'Ordinal resolution was compared by address; synthetic calls were made through named addresses. This is not a real DXGI ABI or game test.'
} catch {
    Note ('CONTROL INCOMPLETE OR FAILED: ' + $_.Exception.Message)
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
    foreach ($entry in @(@('Proxy', $rootProxy), @('Game', $rootGame), @('RexRuntime', $rootRex), @('Source host', $sourceHost), @('Source mock', $sourceMock))) {
        try {
            $after = Hash-File $entry[1]
            Note "$($entry[0]) SHA-256 after: $after"
            if ($before.ContainsKey($entry[0])) { Note "$($entry[0]) unchanged: $($after -eq $before[$entry[0]])" }
        } catch { Note ("$($entry[0]) after-check failed: " + $_.Exception.Message) }
    }
    Note "Game-root chain exists after: $(Test-Path -LiteralPath $rootChain)"
    if (Test-Path -LiteralPath $dir -PathType Container) {
        try {
            Note '--- Run-directory entries after execution ---'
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
