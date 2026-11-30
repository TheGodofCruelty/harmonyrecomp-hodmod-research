# Preparation only: does not run the test host, proxy, dummy DLL or game.
# The fake harmonyrecomp.exe is a copy of our test host, NOT the game.
# NEVER install the dummy dxgi.chain.dll into the game directory.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$source = Join-Path $research 'dxgi-chain-sandbox-fa74c4688ab3445e83e660bc2ce6e552'
$expected = @{
    'sandbox-host.exe' = '7234A15C879B1D217FF9A9D94548895224B56AA5B4B3FF1ABE3944C9EF74A4E0'
    'dxgi.dll' = '0B9A38BD641563F2D3D7BE47B20D28D5FEA610C0F0BAAA893B27DC9899E3180F'
    'dxgi.chain.dll' = '848D578B00EA39333146E9CCB5B5B3AAF0D620BC59E959A9FAB9A64814295630'
}
function Check-Hash([string] $path, [string] $wanted) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing file: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $wanted) { throw "Hash mismatch: $path ($hash)" }
    return $hash
}
foreach ($name in $expected.Keys) {
    [void](Check-Hash (Join-Path $source $name) $expected[$name])
}
$rootProxy = Join-Path $root 'dxgi.dll'
$rootBefore = Check-Hash $rootProxy $expected['dxgi.dll']
$work = Join-Path $research ('dxgi-game-name-control-' + [guid]::NewGuid().ToString('N'))
[void](New-Item -ItemType Directory -Path $work)
$lines = New-Object System.Collections.Generic.List[string]
function Note([string] $line) { $lines.Add($line); Write-Host $line }
try {
    Note 'PREPARATION ONLY: no host, proxy, DLL or game is executed.'
    Note 'harmonyrecomp.exe in each folder is a renamed test host, not the game.'
    Note 'The dummy chain is NOT a working DXGI implementation; never install it.'
    Note "Control directory: $work"
    Note "Source sandbox: $source"
    Note "Game-root proxy before: $rootBefore"
    foreach ($scenario in @('with-chain', 'without-chain')) {
        $dir = Join-Path $work $scenario
        [void](New-Item -ItemType Directory -Path $dir)
        Copy-Item -LiteralPath (Join-Path $source 'sandbox-host.exe') -Destination (Join-Path $dir 'harmonyrecomp.exe')
        Copy-Item -LiteralPath (Join-Path $source 'dxgi.dll') -Destination (Join-Path $dir 'dxgi.dll')
        if ($scenario -eq 'with-chain') {
            Copy-Item -LiteralPath (Join-Path $source 'dxgi.chain.dll') -Destination (Join-Path $dir 'dxgi.chain.dll')
        }
        Note "`n[$scenario]"
        foreach ($item in @(@('harmonyrecomp.exe', 'sandbox-host.exe'), @('dxgi.dll', 'dxgi.dll'))) {
            $hash = Check-Hash (Join-Path $dir $item[0]) $expected[$item[1]]
            Note "$($item[0]) SHA-256: $hash"
        }
        if ($scenario -eq 'with-chain') {
            $hash = Check-Hash (Join-Path $dir 'dxgi.chain.dll') $expected['dxgi.chain.dll']
            Note "dxgi.chain.dll SHA-256: $hash"
        } else {
            if (Test-Path -LiteralPath (Join-Path $dir 'dxgi.chain.dll')) { throw 'Unexpected chain in negative-control folder.' }
            Note 'dxgi.chain.dll: absent'
        }
    }
    Note "`nGame-root proxy after: $(Check-Hash $rootProxy $expected['dxgi.dll'])"
    Note 'PREPARATION SUCCEEDED. Await separate execution review.'
} catch {
    Note ("PREPARATION FAILED: " + $_.Exception.Message)
    throw
} finally {
    [IO.File]::WriteAllText((Join-Path $work 'preparation-report.txt'), (($lines -join "`r`n") + "`r`n"), [Text.UTF8Encoding]::new($false))
    Write-Host "`nReport: $(Join-Path $work 'preparation-report.txt')"
}
