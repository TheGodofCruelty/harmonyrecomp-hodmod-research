$ErrorActionPreference = 'Stop'

# Generate only. Does not compile, initialize Rex, load modules or run the probe.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$source = Join-Path $research 'probe-rex-equipment-slot-map-derived-c49739834bd444909e1f93195f0ccf69.ps1'
$expected = '692916D1C68922368732BABD0452B1E2941916A7A6DF457FA512FF03C8B027AD'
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

$text = Replace-Once $text "'rex-equipment-slot-map-'" "'rex-menu-slot-map-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-equipment-slot-map-probe'" "-Value 'rex-menu-slot-map-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-equipment-slot-map-probe"' 'marker != "rex-menu-slot-map-probe"' 'marker validation'
$text = Replace-Once $text 'constexpr std::uint32_t table = 0x821CA4F0;' 'constexpr std::uint32_t table = 0x821D3C80;' 'guest address'
$text = Replace-Once $text 'Equipment slot-map word index ' 'Candidate menu-slot-map word index ' 'word label'
if ([regex]::Matches($text, [regex]::Escape('i < 15')).Count -ne 1) {
    throw 'Expected exactly one 15-word loop. No output written.'
}

$destination = Join-Path $research ('probe-rex-menu-slot-map-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-menu-slot-map', 'GetExecutableModule\(', 'mainImage->processor_module', '0x821D3C80', 'i < 15', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'If later built and run: bounded reads of 15 words at main-image guest 0x821D3C80-0x821D3CBB, subject to image and readability checks.'
Write-Host 'The 15-word range is a research bound, not proof of the table length or caller index range.'
Write-Host 'Generate-only: no build, Rex initialization, module loading or probe execution was performed.'
Write-Host 'Do not build or run the generated script yet; share this output for review.'
