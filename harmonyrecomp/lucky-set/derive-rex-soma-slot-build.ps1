$ErrorActionPreference = 'Stop'

# Run from the game root. Generate a separate build-only builder in Research.
# This derivation does not compile, initialize Rex, or execute a probe.
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$original = Join-Path $research 'probe-rex-main-soma-wide-derived-afd7effa9631434b9a9b8ac6613b0933.ps1'
$expected = '263A7F0340CA7900168FF3D32C043F4437FA20758877E78AA3E5E8B783CA8360'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) { throw "Source builder not found: $original" }
$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Source builder SHA-256: $hash"
if ($hash -ne $expected) { throw 'Source builder hash mismatch; no file was written.' }

# Check the exact headers inspected in the user's transcript. This does not
# establish binary/header ABI compatibility or verify every dependency.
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
$text = Replace-Once $text "'rex-main-soma-wide-'" "'rex-soma-slot-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-main-soma-wide-probe'" "-Value 'rex-soma-slot-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-main-soma-wide-probe"' 'marker != "rex-soma-slot-probe"' 'marker validation'
$includes = @'
#include <rex/runtime.h>
#include <rex/system/module.h>
#include <rex/system/xmemory.h>
#include <iomanip>
'@
$text = Replace-Once $text '#include <rex/runtime.h>' $includes 'probe includes'

$inspection = @'
// All addresses below are GUEST addresses except the explicit host pointer.
// Checks are snapshots, not a guarantee against concurrent mapping changes.
static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor) {
    constexpr std::uint32_t slot = 0x83092F9C;
    constexpr std::uint64_t end = std::uint64_t(slot) + 4; // exclusive
    auto* memory = runtime.memory();
    if (!processor || !memory) {
        std::cerr << "Slot skipped: processor or memory is null.\n";
        return false;
    }
    const std::uint64_t base = processor->base_address();
    const std::uint64_t imageSize = processor->image_size();
    const std::uint64_t imageEnd = base + imageSize;
    std::cout << "Processor image: base=0x" << std::hex << base
              << " size=0x" << imageSize << " end(exclusive)=0x" << imageEnd
              << "; candidate=0x" << slot << std::dec << '\n';
    if (!imageSize || imageEnd > 0x100000000ULL || std::uint64_t(slot) < base || end > imageEnd) {
        std::cerr << "Slot skipped: four-byte range is outside processor image.\n";
        return false;
    }

    std::uintptr_t firstHost = 0;
    for (std::uint32_t i = 0; i < 4; ++i) {
        const std::uint32_t guest = slot + i;
        auto* heap = memory->LookupHeap(guest);
        if (!heap || guest < heap->heap_base() ||
            std::uint64_t(guest) - heap->heap_base() >= heap->heap_size()) {
            std::cerr << "Slot skipped: guest byte lacks a valid heap.\n";
            return false;
        }
        rex::memory::HeapAllocationInfo info{};
        if (!heap->QueryRegionInfo(guest, &info)) {
            std::cerr << "Slot skipped: guest region query failed.\n";
            return false;
        }
        std::cout << "Guest 0x" << std::hex << guest << " state=0x" << info.state
                  << " protect=0x" << info.protect << std::dec << '\n';
        if (!(info.state & rex::memory::kMemoryAllocationCommit) ||
            !(info.protect & rex::memory::kMemoryProtectRead)) {
            std::cerr << "Slot skipped: guest byte not committed and readable.\n";
            return false;
        }
        // Translate each byte independently; do not assume a region-size query
        // proves that an unaligned four-byte span is fully committed.
        const auto host = reinterpret_cast<std::uintptr_t>(memory->TranslateVirtual(guest));
        if (!host || (i && (firstHost > UINTPTR_MAX - i || host != firstHost + i))) {
            std::cerr << "Slot skipped: host translation null, overflowed, or noncontiguous.\n";
            return false;
        }
        if (!i) firstHost = host;
        MEMORY_BASIC_INFORMATION mbi{};
        if (VirtualQuery(reinterpret_cast<const void*>(host), &mbi, sizeof(mbi)) != sizeof(mbi)) {
            std::cerr << "Slot skipped: VirtualQuery failed, error=" << GetLastError() << '\n';
            return false;
        }
        const auto regionBase = reinterpret_cast<std::uintptr_t>(mbi.BaseAddress);
        const DWORD p = mbi.Protect;
        const DWORD kind = p & 0xFFu;
        const bool readable = kind == PAGE_READONLY || kind == PAGE_READWRITE ||
            kind == PAGE_WRITECOPY || kind == PAGE_EXECUTE_READ ||
            kind == PAGE_EXECUTE_READWRITE || kind == PAGE_EXECUTE_WRITECOPY;
        std::cout << "Host byte " << i << ": state=0x" << std::hex << mbi.State
                  << " protect=0x" << p << std::dec << '\n';
        if (host < regionBase || host - regionBase >= mbi.RegionSize ||
            mbi.State != MEM_COMMIT || (p & PAGE_GUARD) || !readable) {
            std::cerr << "Slot skipped: host mapping not committed and readable.\n";
            return false;
        }
    }

    unsigned char bytes[4]{};
    SIZE_T read = 0;
    if (!ReadProcessMemory(GetCurrentProcess(), reinterpret_cast<const void*>(firstHost),
                           bytes, sizeof(bytes), &read) || read != sizeof(bytes)) {
        std::cerr << "Slot read failed or was partial; bytes=" << read
                  << " error=" << GetLastError() << '\n';
        return false;
    }
    const std::uint32_t value = (std::uint32_t(bytes[0]) << 24) |
        (std::uint32_t(bytes[1]) << 16) | (std::uint32_t(bytes[2]) << 8) |
        std::uint32_t(bytes[3]);
    std::cout << "Slot raw bytes:" << std::hex << std::uppercase << std::setfill('0');
    for (const auto byte : bytes) std::cout << ' ' << std::setw(2) << unsigned(byte);
    std::cout << "; big-endian u32=0x" << std::setw(8) << value
              << std::dec << std::setfill(' ') << '\n';
    std::cout << "Value is an unverified guest word, not a proven call target.\n";
    return true;
}

int wmain() {
'@
$text = Replace-Once $text 'int wmain() {' $inspection 'wide entry point and inspection'
$text = Replace-Once $text '        bool loaded = false;' "        bool loaded = false;`r`n        bool inspected = false;" 'inspection status'
$old = @'
                          << (module->processor_module() ? "non-null" : "null") << '\n';
'@
$new = @'
                          << (module->processor_module() ? "non-null" : "null") << '\n';
                inspected = InspectCandidate(runtime, module->processor_module());
'@
$text = Replace-Once $text $old $new 'inspection call'
$text = Replace-Once $text '        return loaded ? 0 : 16;' '        return !loaded ? 16 : (inspected ? 0 : 17);' 'probe return status'

$destination = Join-Path $research ('probe-rex-soma-slot-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [System.Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-soma-slot', 'int wmain\(', '0x83092F9C', 'QueryRegionInfo\(', 'VirtualQuery\(', 'ReadProcessMemory\(', 'InspectCandidate\(', 'LoadUserModule\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'No build or probe execution was performed. Do not run the generated script yet.'
