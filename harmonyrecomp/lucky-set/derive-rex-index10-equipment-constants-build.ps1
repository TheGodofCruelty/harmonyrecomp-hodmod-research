$ErrorActionPreference = 'Stop'

# Generate only. This does not build, initialize Rex, load modules, or run a probe.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$source = Join-Path $research 'probe-rex-index10-name-derived-d61aea51763a4543ab46f55b7893389c.ps1'
$expected = '41B52E87F7E323AD1310D5910B82BBE2056FF26DF6F97ADF1341A72AED910899'
if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw "Source builder not found: $source" }
$before = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($before -ne $expected) { throw "Source builder hash mismatch: $before; no output written." }
$text = [IO.File]::ReadAllText($source)
$after = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($after -ne $before) { throw 'Source builder changed during read; no output written.' }
Write-Host "Source builder SHA-256: $before"

function Replace-Once([string]$value, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($value, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected one $label anchor; found $count. No output written." }
    return $value.Replace($old, $new)
}

$text = Replace-Once $text "'rex-index10-name-'" "'rex-index10-equipment-constants-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-index10-name-probe'" "-Value 'rex-index10-equipment-constants-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-index10-name-probe"' 'marker != "rex-index10-equipment-constants-probe"' 'marker validation'
$text = Replace-Once $text 'constexpr std::uint32_t table = 0x821E9960;' 'constexpr std::uint32_t table = 0x82102FDC;' 'fixed-addend address'
$text = Replace-Once $text 'i < 16' 'i < 1' 'fixed-addend word count'
$text = Replace-Once $text 'Name-region word index ' 'Fixed-addend word index ' 'fixed-addend label'
$text = Replace-Once $text 'const std::uint32_t constants[] = {0x821CA130, 0x821CA134, 0x821CA138, 0x821CA13C};' 'const std::uint32_t constants[] = {0x821030C4};' 'magnitude-gate address'
$text = Replace-Once $text 'Auxiliary word guest address: 0x' 'Magnitude-gate word guest address: 0x' 'magnitude-gate label'

$destination = Join-Path $research ('probe-rex-index10-equipment-constants-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-index10-equipment-constants', 'GetExecutableModule\(', 'mainImage->processor_module', '0x82102FDC', 'i < 1', '0x821030C4', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'Target if later built and run: two four-byte guest-image words, fixed addend 0x82102FDC and magnitude-gate comparison 0x821030C4.'
Write-Host 'Generate-only: no build, Rex initialization, module loading, or probe execution was performed.'
Write-Host 'Do not build or run the generated script yet; share this output for review.'
