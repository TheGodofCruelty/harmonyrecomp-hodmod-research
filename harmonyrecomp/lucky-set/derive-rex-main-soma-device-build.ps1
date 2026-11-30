$ErrorActionPreference = 'Stop'

# Run from the game root. Generate a NEW build-only script under Research.
# This script does not compile, run the probe, or initialize Rex.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$original = Join-Path $research 'probe-rex-main-soma-relative-derived-8548ac4809f14a8399c80ff837442437.ps1'
$expected = '9BD6A83DFEC0BFD947F0CD357F858398BAEA4BECD2A4E621A454AC30C825BF27'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) {
    throw "Relative-path builder not found: $original"
}
$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Source builder SHA-256: $hash"
if ($hash -ne $expected) { throw 'Source hash mismatch; no file was written.' }

function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No file was written." }
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
$text = Replace-Once $text "'rex-main-soma-relative-'" "'rex-main-soma-device-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-main-soma-relative-probe'" "-Value 'rex-main-soma-device-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-main-soma-relative-probe"' 'marker != "rex-main-soma-device-probe"' 'marker validation'
$text = Replace-Once $text '        constexpr auto loadCandidate = "data\\player_dll\\dllSoma.dll";' '        constexpr auto loadCandidate = "game:\\data\\player_dll\\dllSoma.dll";' 'loader path'

$destination = Join-Path $research ('probe-rex-main-soma-device-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [System.Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'constexpr auto candidate', 'constexpr auto loadCandidate', 'ResolvePath\(', 'Requesting LoadUserModule', 'kernel->LoadUserModule\(', 'rex-main-soma-device' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'No build or probe execution was performed. Do not run the generated script yet.'
