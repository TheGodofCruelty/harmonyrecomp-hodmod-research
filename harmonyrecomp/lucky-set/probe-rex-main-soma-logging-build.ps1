$ErrorActionPreference = 'Stop'

# Run from the game root. The original builder must be saved under Research.
# This writes a new derived builder and runs it to BUILD ONLY. It does not
# initialize Rex or execute the resulting probe.
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$original = Join-Path $research 'probe-rex-main-soma-build.ps1'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) {
    throw "Original builder not found: $original"
}

function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No builder was written." }
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Original builder SHA-256: $hash"
$text = Replace-Once $text "'rex-main-soma-'" "'rex-main-soma-logging-'" 'folder name'
$text = Replace-Once $text "-Value 'rex-main-soma-probe'" "-Value 'rex-main-soma-logging-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-main-soma-probe"' 'marker != "rex-main-soma-logging-probe"' 'marker validation'
$text = Replace-Once $text '#include <rex/runtime.h>' "#include <rex/runtime.h>`r`n#include <rex/logging.h>" 'logging header'

$init = @'
        // The file is confined to the selected sandbox working directory.
        // Header declarations do not guarantee that every loader error is logged.
        const auto logPath = (sandbox / "rex-runtime-debug.log").string();
        std::cout << "Requesting debug log: " << logPath << '\n';
        rex::InitLogging(logPath.c_str(), spdlog::level::debug);
        struct LoggingGuard {
            ~LoggingGuard() noexcept {
                try { rex::ShutdownLogging(); } catch (...) {}
            }
        } loggingGuard;
        std::cout << "InitLogging returned.\n";
        rex::Runtime runtime(game, user, game, cache);
'@
$text = Replace-Once $text '        rex::Runtime runtime(game, user, game, cache);' $init 'runtime initialization'

$vfsCheck = @'
        // Measure VFS state after the main XEX load; do not explicitly open it.
        auto* vfs = runtime.file_system();
        std::cout << "Post-main VFS: " << (vfs ? "present" : "null") << '\n';
        auto* entry = vfs ? vfs->ResolvePath(candidate) : nullptr;
        std::cout << "Post-main Soma resolution: " << (entry ? "entry" : "null") << '\n';
        if (entry) {
            std::cout << "Post-main entry name: " << entry->name() << '\n'
                      << "Post-main entry path: " << entry->path() << '\n'
                      << "Post-main entry size: " << entry->size() << '\n';
        }
        std::cout << "Requesting LoadUserModule(call_entry=false): " << candidate << '\n';
'@
$loadAnchor = @'
        std::cout << "Requesting LoadUserModule(call_entry=false): " << candidate << '\n';
'@
$text = Replace-Once $text $loadAnchor $vfsCheck 'Soma load output'

$derived = Join-Path $research ('probe-rex-main-soma-logging-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
[System.IO.File]::WriteAllText($derived, $text, [System.Text.UTF8Encoding]::new($false))
Write-Host "Derived build-only script: $derived"
Write-Host '=== Building the logging variant; the probe will NOT be run ==='
& $derived
