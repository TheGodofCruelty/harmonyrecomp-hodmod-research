$ErrorActionPreference = 'Stop'

# Run from the game root. Generate a NEW build-only script under Research.
# This script does not compile, run a probe, or initialize Rex.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$original = Join-Path $research 'probe-rex-main-soma-device-derived-af7fc36385134560ad008d252907c97b.ps1'
$expected = '23F7E4FD1CAD58CC5BD75196D4C7B365819A425B7877828B6712A5915473C5AF'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) {
    throw "Device-path builder not found: $original"
}
$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Source builder SHA-256: $hash"
if ($hash -ne $expected) { throw 'Source hash mismatch; no file was written.' }

function Require-Once([string]$text, [string]$anchor, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($anchor)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No file was written." }
}
function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    Require-Once $text $old $label
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
# Preserve the tested device-prefixed loader path and independent VFS control.
Require-Once $text '        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";' 'VFS candidate'
Require-Once $text '        constexpr auto loadCandidate = "game:\\data\\player_dll\\dllSoma.dll";' 'device loader candidate'
Require-Once $text 'kernel->LoadUserModule(loadCandidate, false)' 'Soma load call'

$text = Replace-Once $text "'rex-main-soma-device-'" "'rex-main-soma-wide-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-main-soma-device-probe'" "-Value 'rex-main-soma-wide-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-main-soma-device-probe"' 'marker != "rex-main-soma-wide-probe"' 'marker validation'
$text = Replace-Once $text 'int main() {' 'int wmain() {' 'C++ entry point'

$destination = Join-Path $research ('probe-rex-main-soma-wide-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [System.Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'int wmain\(', 'constexpr auto candidate', 'constexpr auto loadCandidate', 'kernel->LoadUserModule\(', 'rex-main-soma-wide', 'clang.*std=' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'No build or probe execution was performed. Do not run the generated script yet.'
