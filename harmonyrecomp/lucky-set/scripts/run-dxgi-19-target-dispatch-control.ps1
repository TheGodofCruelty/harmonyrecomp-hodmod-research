# TEST EXECUTION, not a build. Run from the game root in 64-bit PowerShell.
# Close the game and HoD Tools; work offline with an independently backed-up,
# disposable save. This executes a game-named TEST HOST, not the game.
# It loads the real proxy, test-only chain and real Windows DXGI. Loading and
# factory calls can have external side effects; Research is NOT an OS sandbox.
# The chain starts with NULL slots, is incomplete and is NEVER installable.
# Do not use it with the game, HoD Tools, or other real DXGI clients.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$sourceHost = Join-Path $research 'dxgi-19-target-host-build-aa4358b69b014b3a9f69efe597f2d7f9\harmonyrecomp.exe'
$sourceChain = Join-Path $research 'dxgi-19-target-thunk-build-5d341edc8ede42ec876287f570d56afa\dxgi.chain.dll'
$rootProxy = Join-Path $root 'dxgi.dll'
$rootGame = Join-Path $root 'harmonyrecomp.exe'
$rootRex = Join-Path $root 'rexruntime.dll'
$rootChain = Join-Path $root 'dxgi.chain.dll'
$system = Join-Path ([Environment]::GetFolderPath('System')) 'dxgi.dll'
$expectedHost = 'E7065636B7802CA0443FA056575B7D57FF6B27FE3A92E3AAB43ECD7DAF0E8AE2'
$expectedChain = '3AC3838F9E4CE01BAA826F76F78CB47903CA50F3AF561C9022A3BC097D1ADC33'
$expectedProxy = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
$expectedGame = '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
$expectedRex = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'
$expectedSystem = 'D6E1AEB795EAF1161C8709B12D36AFD2707723CB0AAADE3AEB55EAEE3E53F466'
$names = @(
    'ApplyCompatResolutionQuirking', 'CompatString', 'CompatValue', 'DXGIDumpJournal',
    'PIXBeginCapture', 'PIXEndCapture', 'PIXGetCaptureState', 'SetAppCompatStringPointer',
    'UpdateHMDEmulationStatus', 'CreateDXGIFactory', 'CreateDXGIFactory1', 'CreateDXGIFactory2',
    'DXGID3D10CreateDevice', 'DXGID3D10CreateLayeredDevice', 'DXGID3D10GetLayeredDeviceSize',
    'DXGID3D10RegisterLayers', 'DXGIDeclareAdapterRemovalSupport',
    'DXGIGetDebugInterface1', 'DXGIReportAdapterConfiguration'
)
$id = [guid]::NewGuid().ToString('N')
$dir = Join-Path $research ('dxgi-19-target-dispatch-run-' + $id)
$report = Join-Path $research ('dxgi-19-target-dispatch-run-' + $id + '.txt')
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
$runtimePassed = $false
$afterPassed = $true
$before = @{}
$inputs = @(
    @('Proxy', $rootProxy, $expectedProxy), @('Game', $rootGame, $expectedGame),
    @('RexRuntime', $rootRex, $expectedRex), @('SystemDXGI', $system, $expectedSystem),
    @('SourceHost', $sourceHost, $expectedHost), @('SourceChain', $sourceChain, $expectedChain)
)
try {
    New-Item -ItemType Directory -Path $research -Force | Out-Null
    Note '19-TARGET DISPATCH CONTROL: executes a game-named TEST HOST, not the game.'
    Note 'The host loads the copied proxy and incomplete test chain plus real system DXGI; external side effects are possible.'
    Note 'Research is not an OS sandbox. Never install or use the NULL-initialized chain with a real DXGI client.'
    Note 'Checks 19 names and slots, but calls only CreateDXGIFactory1. No game, loader, soul-effect or .hodmod integration is tested.'
    Note 'Process attach can execute before host preflight. This does not establish safe initialization, concurrency or game compatibility.'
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
    foreach ($entry in $inputs) {
        $actual = Hash-File $entry[1]
        $before[$entry[0]] = $actual
        Note "$($entry[0]) SHA-256 before: $actual"
        if ($actual -ne $entry[2]) { throw "$($entry[0]) differs from the reviewed input; stopping." }
    }
    if (Test-Path -LiteralPath $dir) { throw 'Run directory already exists; refusing to reuse it.' }
    New-Item -ItemType Directory -Path $dir -ErrorAction Stop | Out-Null
    $hostCopy = Join-Path $dir 'harmonyrecomp.exe'
    $proxyCopy = Join-Path $dir 'dxgi.dll'
    $chainCopy = Join-Path $dir 'dxgi.chain.dll'
    Copy-Item -LiteralPath $sourceHost -Destination $hostCopy -ErrorAction Stop
    Copy-Item -LiteralPath $rootProxy -Destination $proxyCopy -ErrorAction Stop
    Copy-Item -LiteralPath $sourceChain -Destination $chainCopy -ErrorAction Stop
    $items = @(Get-ChildItem -LiteralPath $dir -Force)
    if ($items.Count -ne 3 -or @($items | Where-Object { $_.PSIsContainer -or $_.Name -cnotin @('harmonyrecomp.exe', 'dxgi.dll', 'dxgi.chain.dll') }).Count -ne 0) {
        throw 'Unexpected run-directory entries; refusing execution.'
    }
    Check-Hash $hostCopy $expectedHost
    Check-Hash $proxyCopy $expectedProxy
    Check-Hash $chainCopy $expectedChain
    Note 'Fresh directory contains only the three checked copies immediately before execution; checks are not atomic.'
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $hostCopy
    $psi.WorkingDirectory = $dir
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.StandardOutputEncoding = [Text.Encoding]::UTF8
    $psi.StandardErrorEncoding = [Text.Encoding]::UTF8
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
    $markers = @(
        'PASS: checked 19 proxy entries, chain thunks and NULL target slots; omitted name has NULL proxy slot.',
        'PASS: 19 system names resolved; owning paths reported, not assumed to be system DXGI.',
        'PASS: rejected wrong count and NULL, configured 19 targets, rejected repeat; checked all slots.',
        'Direct system-name CreateDXGIFactory1:', 'Chain CreateDXGIFactory1:', 'Proxy CreateDXGIFactory1:',
        'CONTROL PASSED: configured single-threaded test only; no loader or game compatibility established.'
    )
    $markersOk = $true; $lastIndex = -1
    foreach ($marker in $markers) {
        $matches = @(for ($i = 0; $i -lt $outLines.Count; $i++) { if ($outLines[$i] -ceq $marker) { $i } })
        if ($matches.Count -ne 1 -or $matches[0] -le $lastIndex) { $markersOk = $false }
        if ($matches.Count -eq 1) { $lastIndex = $matches[0] }
    }
    $resolved = New-Object 'System.Collections.Generic.List[string]'
    for ($i = 0; $i -lt $outLines.Count; $i++) {
        if ($outLines[$i] -ceq 'Resolved target name:') {
            if ($i + 1 -ge $outLines.Count) { throw 'Truncated resolved-name output.' }
            $resolved.Add($outLines[$i + 1])
        }
    }
    $namesMatch = ($resolved.Count -eq $names.Count)
    if ($namesMatch) {
        for ($i = 0; $i -lt $names.Count; $i++) { if ($resolved[$i] -cne $names[$i]) { $namesMatch = $false; break } }
    }
    $released = @($outLines | Where-Object { $_ -ceq 'PASS: non-null factory interface released.' }).Count
    $failMarkers = @($outLines | Where-Object { $_ -ceq 'TEST FAILED:' }).Count
    Note "Output checks: ordered markers=$markersOk; resolved names=$($resolved.Count); expected name order=$namesMatch; factory releases=$released; failure markers=$failMarkers."
    if ($timedOut -or $p.ExitCode -ne 0 -or -not $outClosed -or -not $errClosed -or -not $markersOk -or -not $namesMatch -or $released -ne 3 -or $failMarkers -ne 0) {
        throw 'Control did not satisfy all runtime output checks; inspect raw output.'
    }
    $runtimePassed = $true
    Note 'Runtime output checks passed; selected files will now be checked after execution.'
} catch {
    Note ('CONTROL INCOMPLETE OR FAILED: ' + $_.Exception.Message)
} finally {
    if ($null -ne $p) {
        if ($started) {
            try {
                if (-not $p.HasExited) {
                    Note 'Cleanup: attempting to stop the test-host process only.'
                    $p.Kill()
                    if (-not $p.WaitForExit(5000)) { $afterPassed = $false; Note 'Cleanup warning: test host did not exit.' }
                }
            } catch { $afterPassed = $false; Note ('Cleanup warning: ' + $_.Exception.Message) }
        }
        $p.Dispose()
    }
    foreach ($entry in $inputs) {
        try {
            $after = Hash-File $entry[1]
            Note "$($entry[0]) SHA-256 after: $after"
            if ($before.ContainsKey($entry[0])) {
                $unchanged = ($after -eq $before[$entry[0]])
                Note "$($entry[0]) unchanged: $unchanged"
                if (-not $unchanged) { $afterPassed = $false }
            } else { $afterPassed = $false; Note "$($entry[0]) was not checked before execution." }
        } catch { $afterPassed = $false; Note ("$($entry[0]) after-check failed: " + $_.Exception.Message) }
    }
    $chainExists = Test-Path -LiteralPath $rootChain
    Note "Game-root chain exists after: $chainExists"
    if ($chainExists) { $afterPassed = $false }
    if (Test-Path -LiteralPath $dir -PathType Container) {
        try {
            Note '--- Run-directory entries after execution ---'
            foreach ($item in @(Get-ChildItem -LiteralPath $dir -Force | Sort-Object Name)) {
                Note ("{0} ; directory={1}" -f $item.Name, $item.PSIsContainer)
            }
            Check-Hash $hostCopy $expectedHost
            Check-Hash $proxyCopy $expectedProxy
            Check-Hash $chainCopy $expectedChain
        } catch { $afterPassed = $false; Note ('Run-directory after-check failed: ' + $_.Exception.Message) }
    } else { $afterPassed = $false }
    if ($runtimePassed -and $afterPassed) {
        Note 'RUNNER CHECKS PASSED: this isolated single-threaded Factory1 control only.'
    } else {
        Note 'RUNNER CHECKS NOT PASSED: review failure, timeout and after-check details above.'
    }
    Note 'Passing does not verify the other 18 APIs, omitted-name behavior, production initialization, game compatibility, soul effects or package activation.'
    try {
        [IO.File]::WriteAllText($report, (($lines -join "`r`n") + "`r`n"), [Text.UTF8Encoding]::new($false))
        Write-Host "`nReport: $report"
    } catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
