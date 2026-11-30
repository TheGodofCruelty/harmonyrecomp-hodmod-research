$ErrorActionPreference = 'Stop'

# Run from the game root. Generate a separate build-only builder in Research.
# This script does not compile, initialize Rex, or execute any probe.
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$original = Join-Path $research 'probe-rex-soma-slot-derived-02a79b9f7d384a9289b19978a0f2bdf5.ps1'
$expected = 'BE6023AB2A619A46617C4BEDA1A7AEABC340F17A222193CBDC177DDF5992063B'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) {
    throw "Source builder not found: $original"
}
$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Source builder SHA-256: $hash"
if ($hash -ne $expected) { throw 'Source builder hash mismatch; no file was written.' }

$headers = @(
    @{ Path = 'rex\system\xmemory.h'; Hash = '20367797CE4FDA5D56DB313E90E7969C6A178838BCE7877CE0202A56977E3A3D' },
    @{ Path = 'rex\memory\utils.h'; Hash = 'DF4E2331FD7631D6FC6FBEC68F7444B9F7B9C298C0B79671015F805ADF1359A5' },
    @{ Path = 'rex\system\user_module.h'; Hash = '5CD8B09A4F08AE946D22758F5436467BACE47EA2EECF7DEE69D4C28FE0B33CDA' },
    @{ Path = 'rex\system\xmodule.h'; Hash = '67EA80DC7EAC97D971888F215C7A7591EE4E5A8F9517BF7CC2BBD75E3B997C33' }
)
foreach ($header in $headers) {
    $path = Join-Path (Join-Path $root '.setup\package\sdk\include') $header.Path
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Required header not found: $path" }
    $actual = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    Write-Host "Header SHA-256 $actual : $path"
    if ($actual -ne $header.Hash) { throw "Header hash mismatch; no file was written: $path" }
}

function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No file was written." }
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
$text = Replace-Once $text "'rex-soma-slot-'" "'rex-soma-vtable-range-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-soma-slot-probe'" "-Value 'rex-soma-vtable-range-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-soma-slot-probe"' 'marker != "rex-soma-vtable-range-probe"' 'marker validation'
$text = Replace-Once $text 'static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor) {' 'static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor, std::uint32_t slot) {' 'inspection signature'
$text = Replace-Once $text '    constexpr std::uint32_t slot = 0x83092F9C;' '    // Slot is supplied by the bounded loop below.' 'fixed slot declaration'
$text = Replace-Once $text '    constexpr std::uint64_t end = std::uint64_t(slot) + 4;' '    const std::uint64_t end = std::uint64_t(slot) + 4;' 'runtime slot range end'

$old = '                inspected = InspectCandidate(runtime, module->processor_module());'
$new = @'
                // Candidate factory vtable only; not proof of a live receiver.
                constexpr std::uint32_t table = 0x83092E50;
                inspected = true;
                for (std::uint32_t offset = 328; offset <= 400; offset += 4) {
                    std::cout << "Candidate vtable byte offset: " << offset << '\n';
                    if (!InspectCandidate(runtime, module->processor_module(), table + offset)) {
                        inspected = false;
                        break; // Fail closed; do not read later entries.
                    }
                }
'@
$text = Replace-Once $text $old $new 'inspection call'

$destination = Join-Path $research ('probe-rex-soma-vtable-range-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [System.Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-soma-vtable-range', 'InspectCandidate\(', '0x83092E50', 'offset = 328', 'offset <= 400', 'ReadProcessMemory\(', 'int wmain\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'No build or probe execution was performed. Do not run the generated script yet.'
