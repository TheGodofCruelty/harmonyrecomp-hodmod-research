$ErrorActionPreference = 'Stop'

# Generate only: do not build, launch, initialize Rex, or load modules.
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

$text = Replace-Once $text "'rex-index10-name-'" "'rex-equipment-slot-map-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-index10-name-probe'" "-Value 'rex-equipment-slot-map-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-index10-name-probe"' 'marker != "rex-equipment-slot-map-probe"' 'marker validation'
$text = Replace-Once $text 'constexpr std::uint32_t table = 0x821E9960;' 'constexpr std::uint32_t table = 0x821CA4F0;' 'guest table address'
$text = Replace-Once $text 'i < 16' 'i < 15' 'table word count'
$text = Replace-Once $text 'Name-region word index ' 'Equipment slot-map word index ' 'table label'

# Remove the original unrelated auxiliary-word loop, preserving the 15-word loop.
$pattern = '(?m)^[ \t]*const std::uint32_t constants\[\] = \{0x821CA130, 0x821CA134, 0x821CA138, 0x821CA13C\};\r?\n[ \t]*for \(const auto address : constants\) \{\r?\n[ \t]*if \(!inspected\) break;\r?\n[ \t]*std::cout << "Auxiliary word guest address: 0x"\r?\n[ \t]*<< std::hex << address << std::dec << ''\\n'';\r?\n[ \t]*if \(!InspectCandidate\(runtime, mainProcessor, address\)\) inspected = false;\r?\n[ \t]*\}\r?\n'
$matches = [regex]::Matches($text, $pattern)
if ($matches.Count -ne 1) { throw "Expected one auxiliary loop; found $($matches.Count). No output written." }
$text = ([regex]::new($pattern)).Replace($text, '', 1)

$destination = Join-Path $research ('probe-rex-equipment-slot-map-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-equipment-slot-map', 'GetExecutableModule\(', 'mainImage->processor_module', '0x821CA4F0', 'i < 15', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'If later built and run: inspect 15 four-byte main-image guest words at 0x821CA4F0-0x821CA52B inclusive, subject to image and readability checks.'
Write-Host 'Generate-only: no build, Rex initialization, module loading, or probe execution was performed.'
Write-Host 'Do not build or run the generated script yet; share this output for review.'
