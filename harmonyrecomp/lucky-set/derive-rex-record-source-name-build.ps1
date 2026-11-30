$ErrorActionPreference = 'Stop'

# Generate only: do not compile, initialize Rex, load modules or run a probe.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$source = Join-Path $research 'probe-rex-menu-slot-map-derived-f0b4fcd6332c48139a0cfdbdee2aff5e.ps1'
$expected = 'B530A1F30996EFFF3D254A7027566F67E3125B32884263AA4F04DB7B20A07FA4'

if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
    throw "Source builder not found: $source"
}
$path = (Resolve-Path -LiteralPath $source).ProviderPath
$before = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
if ($before -ne $expected) {
    throw "Source builder hash mismatch: $before; no output written."
}
$text = [IO.File]::ReadAllText($path)
$after = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
if ($after -ne $before) { throw 'Source builder changed during read; no output written.' }
Write-Host "Source builder SHA-256 before and after: $after"

function Replace-Once([string]$value, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($value, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected one $label anchor; found $count. No output written." }
    return $value.Replace($old, $new)
}

$text = Replace-Once $text "'rex-menu-slot-map-'" "'rex-record-source-name-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-menu-slot-map-probe'" "-Value 'rex-record-source-name-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-menu-slot-map-probe"' 'marker != "rex-record-source-name-probe"' 'marker validation'
$text = Replace-Once $text 'constexpr std::uint32_t table = 0x821D3C80;' 'constexpr std::uint32_t table = 0x821E9280;' 'guest address'
$text = Replace-Once $text 'Candidate menu-slot-map word index ' 'Candidate record-source-name word index ' 'word label'
if ([regex]::Matches($text, [regex]::Escape('i < 15')).Count -ne 1) {
    throw 'Expected exactly one 15-word loop. No output written.'
}

$destination = Join-Path $research ('probe-rex-record-source-name-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }

Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-record-source-name', 'GetExecutableModule\(', 'mainImage->processor_module', '0x821E9280', 'i < 15', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'If later built and run: 15 guarded four-byte reads at guest 0x821E9280-0x821E92BB, subject to image and readability checks.'
Write-Host 'This bounded region is not proof of a string, its terminator, resource identity or live file resolution.'
Write-Host 'Generate-only: no build, Rex initialization, module loading or probe execution was performed.'
Write-Host 'Do not build or run the generated script yet; share this output for review.'
