$ErrorActionPreference = 'Stop'

# Generate only. This does not compile a builder or initialize or run Rex.
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$original = Join-Path $research 'probe-rex-soma-slot-derived-02a79b9f7d384a9289b19978a0f2bdf5.ps1'
$expected = 'BE6023AB2A619A46617C4BEDA1A7AEABC340F17A222193CBDC177DDF5992063B'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) { throw "Source builder not found: $original" }
$before = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
if ($before -ne $expected) { throw "Source builder hash mismatch: $before; no output written." }
$text = [IO.File]::ReadAllText($original)
$after = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
if ($after -ne $before) { throw 'Source builder changed during read; no output written.' }
Write-Host "Source builder SHA-256: $before"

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
    if ($actual -ne $header.Hash) { throw "Header hash mismatch; no output written: $path" }
}

function Replace-Once([string]$source, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($source, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected one $label anchor, found $count; no output written." }
    return $source.Replace($old, $new)
}

$text = Replace-Once $text "'rex-soma-slot-'" "'rex-drop-constants-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-soma-slot-probe'" "-Value 'rex-drop-constants-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-soma-slot-probe"' 'marker != "rex-drop-constants-probe"' 'marker validation'
$text = Replace-Once $text 'static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor) {' 'static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor, std::uint32_t slot) {' 'inspection signature'
$text = Replace-Once $text '    constexpr std::uint32_t slot = 0x83092F9C;' '    // Guest address supplied by the bounded caller below.' 'fixed address'
$text = Replace-Once $text '    constexpr std::uint64_t end = std::uint64_t(slot) + 4;' '    const std::uint64_t end = std::uint64_t(slot) + 4;' 'range end'

$old = '                inspected = InspectCandidate(runtime, module->processor_module());'
$new = @'
                // The addresses below are in the main executable, not Soma.
                // Retain the reference until the bounded reads are complete.
                auto mainImage = kernel->GetExecutableModule();
                if (!mainImage || !mainImage->processor_module()) {
                    std::cerr << "Main executable or processor module unavailable; no read.\n";
                    inspected = false;
                } else {
                    auto* mainProcessor = mainImage->processor_module();
                    inspected = true;
                    constexpr std::uint32_t table = 0x821D4878;
                    for (std::uint32_t i = 0; i <= 16; ++i) {
                        std::cout << "Identifier boundary index " << i << '\n';
                        if (!InspectCandidate(runtime, mainProcessor, table + 4 * i)) {
                            inspected = false;
                            break;
                        }
                    }
                    const std::uint32_t constants[] = {0x821D8700, 0x821C67C8};
                    for (const auto address : constants) {
                        if (!inspected) break;
                        std::cout << "Threshold constant guest address: 0x"
                                  << std::hex << address << std::dec << '\n';
                        if (!InspectCandidate(runtime, mainProcessor, address)) inspected = false;
                    }
                }
'@
$text = Replace-Once $text $old $new 'inspection call'

$destination = Join-Path $research ('probe-rex-drop-constants-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-drop-constants', 'GetExecutableModule\(', 'mainImage->processor_module', '0x821D4878', 'i <= 16', '0x821D8700', '0x821C67C8', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'Generate-only: no build, Rex initialization, or probe execution was performed.'
Write-Host 'Do not build or execute the generated script yet; share this output for review.'
