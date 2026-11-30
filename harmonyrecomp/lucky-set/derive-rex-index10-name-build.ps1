$ErrorActionPreference = 'Stop'

# Generate only: do not compile, initialize Rex, load modules, or run a probe.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$source = Join-Path $research 'probe-rex-drop-constants-derived-038ebdae082a4bc1afb75b9e9872088b.ps1'
$expected = '856D4BBFDC07581E5384B90972D00C7DAE52872A6FF7A4312CFCD80919F9A61A'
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

$text = Replace-Once $text "'rex-drop-constants-'" "'rex-index10-name-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-drop-constants-probe'" "-Value 'rex-index10-name-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-drop-constants-probe"' 'marker != "rex-index10-name-probe"' 'marker validation'
$text = Replace-Once $text 'constexpr std::uint32_t table = 0x821D4878;' 'constexpr std::uint32_t table = 0x821E9960;' 'guest region start'
$text = Replace-Once $text 'i <= 16' 'i < 16' 'region word count'
$text = Replace-Once $text 'Identifier boundary index ' 'Name-region word index ' 'region output label'
$text = Replace-Once $text 'const std::uint32_t constants[] = {0x821D8700, 0x821C67C8};' 'const std::uint32_t constants[] = {0x821CA130, 0x821CA134, 0x821CA138, 0x821CA13C};' 'auxiliary words'
$text = Replace-Once $text 'Threshold constant guest address: 0x' 'Auxiliary word guest address: 0x' 'auxiliary output label'

$destination = Join-Path $research ('probe-rex-index10-name-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-index10-name', 'GetExecutableModule\(', 'mainImage->processor_module', '0x821E9960', 'i < 16', '0x821CA130', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'Target: 16 four-byte words at 0x821E9960-0x821E999F and four at 0x821CA130-0x821CA13F, if later built and run.'
Write-Host 'Generate-only: no build, Rex initialization, module loading, or probe execution was performed.'
Write-Host 'Do not build or execute the generated script yet; share this output for review.'
