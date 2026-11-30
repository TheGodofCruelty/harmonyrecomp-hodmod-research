# SYNTHETIC COMBINED GATE EXECUTION: no game or loader integration.
# Run from existing Research in 64-bit Windows PowerShell; close game and HoD Tools.
# Executes one checked native test EXE and loads three synthetic DLL fixtures; Research is not an OS security sandbox.
# No real loader state, mod, game code, game memory, patch, chain, or save is accessed.
$ErrorActionPreference = 'Stop'
$location = Get-Location
if ($location.Provider.Name -ne 'FileSystem') { throw 'Run from the existing Research folder on the filesystem.' }
$research = $location.ProviderPath
if ((Split-Path -Leaf $research) -cne 'Research') { throw 'Run from the existing Research folder.' }
$root = Split-Path -Parent $research
if (-not $root) { throw 'Cannot resolve game root as the parent of Research.' }
$build = Join-Path $research 'chain-combined-gate-build-35f260f7cb0b47da8fdce35802e321c2'
$game = Join-Path $root 'harmonyrecomp.exe'
$proxy = Join-Path $root 'dxgi.dll'
$rex = Join-Path $root 'rexruntime.dll'
$chain = Join-Path $root 'dxgi.chain.dll'
$id = [guid]::NewGuid().ToString('N')
$runDir = Join-Path $research ('chain-combined-gate-run-' + $id)
# If preflight fails before a run folder exists, this is a single-file report.
$report = Join-Path $research ('chain-combined-gate-run-' + $id + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
$before = @{}
$copies = @{}
$process = $null
$started = $false
$timedOut = $false
$runtimePassed = $false
$afterPassed = $true
$reportSaved = $false
$entries = @(
    [pscustomobject]@{ Name='game'; Path=$game; Expected='93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'; Copy=$false },
    [pscustomobject]@{ Name='proxy'; Path=$proxy; Expected='0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'; Copy=$false },
    [pscustomobject]@{ Name='rex'; Path=$rex; Expected='5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'; Copy=$false },
    [pscustomobject]@{ Name='mock-combined-host.exe'; Path=(Join-Path $build 'mock-combined-host.exe'); Expected='3BE7B3AD20C3888DB048D14BEBFDBB03A92A40F70A770340053A90EC2D335087'; Copy=$true },
    [pscustomobject]@{ Name='mock-plugin-good.dll'; Path=(Join-Path $build 'mock-plugin-good.dll'); Expected='753C91CBE549AD45142F3222D087DCDB005798660579A734788AAC47F354BA4D'; Copy=$true },
    [pscustomobject]@{ Name='mock-plugin-bad-abi.dll'; Path=(Join-Path $build 'mock-plugin-bad-abi.dll'); Expected='D2EABB8E1CCADCA0BFF3D49F177E839F96282D03D48B6E96E6383EB421185B32'; Copy=$true },
    [pscustomobject]@{ Name='mock-plugin-bad-id.dll'; Path=(Join-Path $build 'mock-plugin-bad-id.dll'); Expected='FC93ED930EC9DF0F16EE66704918E516DC5ACED27A926CFB971500D8598DEBBB'; Copy=$true }
)
function Note([string] $text) { $lines.Add($text); Write-Host $text }
function Hash-File([string] $path) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing file: $path" }
    return (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash
}
try {
    Note 'SYNTHETIC COMBINED TEST: executes one copied native host and loads synthetic fixture DLLs, not the game.'
    Note 'Research is not an OS security sandbox; host, fixtures and dependencies run as the current user; DLL initialization and query can run before ABI/ID checks.'
    Note 'No real loader state, mod package, game code or memory, proxy, chain, patches or saves are used by this test.'
    Note 'Build IDs, byte buffers, claims and callbacks are synthetic; rechecks are not atomic.'
    Note 'Only the selected game, proxy and Rex files are fingerprinted; the loader executable is not checked.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Research: $research"
    Note "Game root: $root"
    Note "Source build: $build"
    Note "Fresh run directory: $runDir"
    if ($PSCommandPath) { Note "Runner SHA-256: $(Hash-File $PSCommandPath)" }
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) { throw 'Requires 64-bit Windows and 64-bit PowerShell.' }
    $running = @(Get-Process -Name 'harmonyrecomp', 'hodtools', 'HoD Tools' -ErrorAction SilentlyContinue)
    if ($running.Count -ne 0) {
        foreach ($item in $running) { Note "Matching process running: $($item.ProcessName) PID $($item.Id)" }
        throw 'Close the game and HoD Tools before running the test.'
    }
    Note 'No selected process names found; this is not a comprehensive process or offline-state check.'
    if (Test-Path -LiteralPath $chain) { throw 'A game-root dxgi.chain.dll exists; stop and review it before proceeding.' }
    Note 'Game-root dxgi.chain.dll absent before execution.'
    foreach ($entry in $entries) {
        $actual = Hash-File $entry.Path
        $before[$entry.Name] = $actual
        Note "$($entry.Name) SHA-256 before: $actual"
        if ($actual -ne $entry.Expected) { throw "$($entry.Name) differs from the reviewed build/input; refusing execution." }
    }
    if (Test-Path -LiteralPath $runDir) { throw 'Run directory already exists; refusing to reuse it.' }
    New-Item -ItemType Directory -Path $runDir -ErrorAction Stop | Out-Null
    $report = Join-Path $runDir 'run-report.txt'
    foreach ($entry in $entries) {
        if ($entry.Copy) {
            $destination = Join-Path $runDir $entry.Name
            Copy-Item -LiteralPath $entry.Path -Destination $destination -ErrorAction Stop
            $copies[$entry.Name] = $destination
            $actual = Hash-File $destination
            Note "Copy $($entry.Name) SHA-256 before: $actual"
            if ($actual -ne $entry.Expected) { throw "Copied $($entry.Name) hash mismatch; refusing execution." }
        }
    }
    $expectedNames = @($entries | Where-Object { $_.Copy } | ForEach-Object { $_.Name })
    $items = @(Get-ChildItem -LiteralPath $runDir -Force)
    if ($items.Count -ne 4 -or @($items | Where-Object { $_.PSIsContainer -or $_.Name -cnotin $expectedNames }).Count -ne 0) {
        throw 'Unexpected run-directory entries; refusing execution.'
    }
    Note 'Fresh directory contains only the four checked test binaries immediately before execution; checks are not atomic.'
    $startInfo = New-Object System.Diagnostics.ProcessStartInfo
    $startInfo.FileName = $copies['mock-combined-host.exe']
    $startInfo.WorkingDirectory = $runDir
    $startInfo.UseShellExecute = $false
    $startInfo.CreateNoWindow = $true
    $startInfo.RedirectStandardOutput = $true
    $startInfo.RedirectStandardError = $true
    $startInfo.StandardOutputEncoding = [Text.Encoding]::UTF8
    $startInfo.StandardErrorEncoding = [Text.Encoding]::UTF8
    $hodNames = @($startInfo.EnvironmentVariables.Keys | Where-Object { $_ -like 'HOD_*' })
    foreach ($name in $hodNames) { $startInfo.EnvironmentVariables.Remove($name) }
    Note "Removed $($hodNames.Count) inherited HOD_ environment variables."
    Note 'Starting the synthetic combined test once; timeout 20 seconds.'
    $process = New-Object System.Diagnostics.Process
    $process.StartInfo = $startInfo
    if (-not $process.Start()) { throw 'Could not start the synthetic test process.' }
    $started = $true
    $stdoutTask = $process.StandardOutput.ReadToEndAsync()
    $stderrTask = $process.StandardError.ReadToEndAsync()
    if (-not $process.WaitForExit(20000)) {
        $timedOut = $true
        Note 'TIMEOUT: attempting to stop the synthetic test process only.'
        $process.Kill()
        if (-not $process.WaitForExit(5000)) { throw 'Synthetic host did not exit after termination attempt.' }
    }
    $process.WaitForExit()
    $stdoutClosed = $stdoutTask.Wait(2000)
    $stderrClosed = $stderrTask.Wait(2000)
    $stdout = if ($stdoutClosed) { $stdoutTask.Result } else { '[stdout did not close within 2 seconds]' }
    $stderr = if ($stderrClosed) { $stderrTask.Result } else { '[stderr did not close within 2 seconds]' }
    Note "Timed out: $timedOut"
    Note "Exit code: $($process.ExitCode)"
    Note '--- stdout ---'
    Note $stdout
    Note '--- stderr ---'
    Note $stderr
    $expectedLines = @(
        'PASS duplicate rejected before load',
        'PASS duplicate peer rejected before load',
        'PASS OFF rejected before load',
        'PASS unknown state rejected before load',
        'PASS no consent rejected before load',
        'PASS unknown build rejected before load',
        'PASS bad target bytes rejected before load',
        'PASS overlap rejected before load',
        'PASS truncated target rejected before load',
        'PASS invalid claim rejected before load',
        'PASS bad ABI loaded then rejected without callback',
        'PASS bad ID loaded then rejected without callback',
        'PASS changed bytes rejected after load before callback',
        'PASS new overlap rejected after load before callback',
        'PASS build 101 accepted and callback called once',
        'PASS build 202 accepted and callback called once',
        'PASS adjacent claim accepted and callback called once',
        'ALL COMBINED SYNTHETIC CONTROLS PASSED. No game integration tested.'
    )
    $actualLines = @($stdout -split '\r?\n' | Where-Object { $_ -ne '' })
    $linesMatch = ($actualLines.Count -eq $expectedLines.Count)
    if ($linesMatch) {
        for ($i = 0; $i -lt $expectedLines.Count; $i++) {
            if ($actualLines[$i] -cne $expectedLines[$i]) { $linesMatch = $false; break }
        }
    }
    $stderrEmpty = [string]::IsNullOrWhiteSpace($stderr)
    Note "Output checks: expected ordered lines=$linesMatch; stderr empty=$stderrEmpty; stdout closed=$stdoutClosed; stderr closed=$stderrClosed."
    if ($timedOut -or $process.ExitCode -ne 0 -or -not $stdoutClosed -or -not $stderrClosed -or -not $linesMatch -or -not $stderrEmpty) {
        throw 'Synthetic test did not satisfy all runtime output checks; inspect the raw output.'
    }
    $runtimePassed = $true
    Note 'Runtime output checks passed; checking selected inputs and copies after execution.'
} catch {
    Note ('TEST INCOMPLETE OR FAILED: ' + $_.Exception.Message)
} finally {
    if ($null -ne $process) {
        if ($started) {
            try {
                if (-not $process.HasExited) {
                    Note 'Cleanup: attempting to stop the synthetic test process only.'
                    $process.Kill()
                    if (-not $process.WaitForExit(5000)) { $afterPassed = $false; Note 'Cleanup warning: synthetic test process did not exit.' }
                }
            } catch { $afterPassed = $false; Note ('Cleanup warning: ' + $_.Exception.Message) }
        }
        $process.Dispose()
    }
    foreach ($entry in $entries) {
        try {
            $actual = Hash-File $entry.Path
            Note "$($entry.Name) SHA-256 after: $actual"
            if ($before.ContainsKey($entry.Name)) {
                $same = $actual -eq $before[$entry.Name]
                Note "$($entry.Name) unchanged: $same"
                if (-not $same) { $afterPassed = $false }
            } else { $afterPassed = $false; Note "$($entry.Name) was not checked before execution." }
        } catch { $afterPassed = $false; Note ("$($entry.Name) after-check failed: " + $_.Exception.Message) }
    }
    $chainExists = Test-Path -LiteralPath $chain
    Note "Game-root dxgi.chain.dll exists after: $chainExists"
    if ($chainExists) { $afterPassed = $false }
    if (Test-Path -LiteralPath $runDir -PathType Container) {
        try {
            Note '--- Run-directory entries after execution, before report write ---'
            $items = @(Get-ChildItem -LiteralPath $runDir -Force | Sort-Object Name)
            foreach ($item in $items) { Note ("{0} ; directory={1}" -f $item.Name, $item.PSIsContainer) }
            $expectedNames = @($entries | Where-Object { $_.Copy } | ForEach-Object { $_.Name })
            if ($items.Count -ne 4 -or @($items | Where-Object { $_.PSIsContainer -or $_.Name -cnotin $expectedNames }).Count -ne 0) {
                $afterPassed = $false; Note 'Unexpected run-directory entries or incomplete copies.'
            }
            foreach ($entry in $entries) {
                if ($entry.Copy) {
                    $copyPath = Join-Path $runDir $entry.Name
                    $actual = Hash-File $copyPath
                    Note "Copy $($entry.Name) SHA-256 after: $actual"
                    if ($actual -ne $entry.Expected) { $afterPassed = $false; Note "Copy $($entry.Name) mismatch after execution." }
                }
            }
        } catch { $afterPassed = $false; Note ('Run-directory after-check failed: ' + $_.Exception.Message) }
    } else { $afterPassed = $false }
    if ($runtimePassed -and $afterPassed) {
        Note 'RUNNER CHECKS PASSED: synthetic single-threaded fixture test only.'
    } else {
        Note 'RUNNER CHECKS NOT PASSED: review failure, timeout and after-check details above.'
    }
    Note 'This does not prove real build detection, game-memory checks, conflict discovery, atomicity, production safety, game compatibility or soul-drop behavior.'
    try {
        [IO.File]::WriteAllText($report, (($lines -join "`r`n") + "`r`n"), [Text.UTF8Encoding]::new($false))
        $reportSaved = $true
        Write-Host "`nReport: $report"
    } catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
if (-not $runtimePassed -or -not $afterPassed -or -not $reportSaved) { exit 1 }
