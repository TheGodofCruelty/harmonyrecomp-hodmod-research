$ErrorActionPreference = 'Stop'

# Run from the game root. This derives a NEW build-only script under Research.
# It does not build or execute the probe or initialize Rex.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$original = Join-Path $research 'probe-rex-main-soma-logging-derived-1dd72ea52f9a4c32a12db1c7b3440d36.ps1'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) {
    throw "Inspected logging-derived builder not found: $original"
}

$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Source builder full SHA-256: $hash"
# Only this prefix was visible in the user's earlier, truncated table output.
# A prefix check is not an independently verified full-file hash.
if (-not $hash.StartsWith('5E1955A448950C', [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Source hash prefix does not match the inspected listing; no file was written.'
}

function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No file was written." }
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
$text = Replace-Once $text "'rex-main-soma-logging-'" "'rex-main-soma-relative-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-main-soma-logging-probe'" "-Value 'rex-main-soma-relative-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-main-soma-logging-probe"' 'marker != "rex-main-soma-relative-probe"' 'marker validation'

$oldCandidate = '        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";'
$newCandidate = @'
        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";
        constexpr auto loadCandidate = "data\\player_dll\\dllSoma.dll";
'@
$text = Replace-Once $text $oldCandidate $newCandidate 'candidate declaration'
$oldOutput = @'
        std::cout << "Requesting LoadUserModule(call_entry=false): " << candidate << '\n';
'@
$newOutput = @'
        std::cout << "Requesting LoadUserModule(call_entry=false): " << loadCandidate << '\n';
'@
$text = Replace-Once $text $oldOutput $newOutput 'load output'
$text = Replace-Once $text 'kernel->LoadUserModule(candidate, false)' 'kernel->LoadUserModule(loadCandidate, false)' 'module load'

$destination = Join-Path $research ('probe-rex-main-soma-relative-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [System.Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'constexpr auto candidate', 'constexpr auto loadCandidate', 'ResolvePath\(', 'Requesting LoadUserModule', 'kernel->LoadUserModule\(', 'rex-main-soma-relative' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'No build or probe execution was performed. Do not run the generated script yet.'
