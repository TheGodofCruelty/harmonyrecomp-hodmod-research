# Build-only retry for the code capability diagnostic. NEVER enable the output.
# Run from the game root with Windows PowerShell 5.1 or newer.
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$source = Join-Path $research 'loader-policy-diagnostics-d670acbcdb554d78a4888a004b6ccb5e\policy-code-capability.hodmod'
$expectedSourceHash = '56BF4E5FAF1111BC0809D05EC0BC7AE52742598E77B955A69EAA43E1FAD46420'
if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw "Original code diagnostic not found: $source" }
$sourceHash = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($sourceHash -ne $expectedSourceHash) { throw "Original code diagnostic hash mismatch. Expected $expectedSourceHash; found $sourceHash. No output built." }

function Read-Manifest([string]$path) {
    $stream = [System.IO.File]::OpenRead($path)
    try {
        $zip = New-Object System.IO.Compression.ZipArchive($stream, [System.IO.Compression.ZipArchiveMode]::Read, $true)
        try {
            if ($zip.Entries.Count -ne 1 -or $zip.Entries[0].FullName -cne 'hodmod.json') {
                throw 'Expected exactly one hodmod.json entry at the ZIP root.'
            }
            $entryStream = $zip.Entries[0].Open()
            try {
                $reader = [System.IO.StreamReader]::new($entryStream, [System.Text.UTF8Encoding]::new($false, $true), $true)
                try { return $reader.ReadToEnd() } finally { $reader.Dispose() }
            } finally { $entryStream.Dispose() }
        } finally { $zip.Dispose() }
    } finally { $stream.Dispose() }
}

$originalJson = Read-Manifest $source
$manifest = $originalJson | ConvertFrom-Json
if ($manifest.format -cne 'hodmod' -or $manifest.format_version -ne 1 -or
    $manifest.id -cne 'policy-code-d670acbcdb55' -or
    @($manifest.needs).Count -ne 1 -or $manifest.needs[0] -cne 'code-patch' -or
    @($manifest.groups).Count -ne 1 -or $manifest.groups[0].id -cne 'diagnostic' -or
    $manifest.groups[0].when -cne 'early' -or @($manifest.groups[0].writes).Count -ne 1) {
    throw 'Original manifest structure differs from the expected diagnostic. No output built.'
}
$write = $manifest.groups[0].writes[0]
if ($write.id -cne 'placeholder' -or $write.target.kind -cne 'host-rva' -or
    $write.target.rva.'wrexxial-v0.6.0' -cne '0x1000' -or
    $write.expect -cne 'FF' -or $write.write -cne 'FF') {
    throw 'Original write differs from the expected placeholder. No output built.'
}

$run = [Guid]::NewGuid().ToString('N')
$work = Join-Path $research ('loader-policy-code-retry-' + $run)
$report = Join-Path $work 'build-report.txt'
if (Test-Path -LiteralPath $work) { throw "Unexpected existing work directory: $work" }
[void][System.IO.Directory]::CreateDirectory($work)
$package = Join-Path $work 'policy-code-capability-retry.hodmod'
$manifest.id = 'policy-code-retry-' + $run.Substring(0, 12)
$manifest.title = 'Policy diagnostic - code retry'
$manifest.summary = 'Diagnostic only. Never enable or use in the game.'
$manifest.warning = 'Placeholder code write. NEVER enable, install or apply this mod.'
$write.write = 'FE'
$json = ConvertTo-Json -InputObject $manifest -Depth 32
$utf8 = New-Object System.Text.UTF8Encoding($false)

$stream = [System.IO.File]::Open($package, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::ReadWrite, [System.IO.FileShare]::None)
try {
    $zip = New-Object System.IO.Compression.ZipArchive($stream, [System.IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        $entry = $zip.CreateEntry('hodmod.json')
        $entryStream = $entry.Open()
        try {
            $bytes = $utf8.GetBytes($json)
            $entryStream.Write($bytes, 0, $bytes.Length)
        } finally { $entryStream.Dispose() }
    } finally { $zip.Dispose() }
} finally { $stream.Dispose() }

# Inspect the saved archive without loading it into the loader or game.
$savedJson = Read-Manifest $package
if ($savedJson -cne $json) { throw "Saved manifest differs from generated manifest; do not use $package" }
$saved = $savedJson | ConvertFrom-Json
if ($saved.id -cne $manifest.id -or $saved.groups[0].writes[0].expect -cne 'FF' -or
    $saved.groups[0].writes[0].write -cne 'FE') {
    throw "Saved manifest verification failed; do not use $package"
}
$afterHash = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($afterHash -ne $sourceHash) { throw 'Original package hash changed during build; do not use output.' }
$outputHash = (Get-FileHash -LiteralPath $package -Algorithm SHA256).Hash
$lines = @(
    'BUILD ONLY: No game or loader launched; no package imported, enabled, installed or applied.'
    'DANGER: Output contains a DIFFERENT replacement byte at a placeholder host RVA. NEVER enable, install or apply it.'
    'This is not a valid game patch. Even a loader listing does not prove policy or native DLL activation.'
    ('UTC: ' + [DateTime]::UtcNow.ToString('o'))
    ('Game root: ' + $root)
    ('Source: ' + $source)
    ('Source SHA256 before: ' + $sourceHash)
    ('Source SHA256 after:  ' + $afterHash)
    ('Package: ' + $package)
    ('Package SHA256: ' + $outputHash)
    'Saved ZIP re-opened: exactly one root hodmod.json; saved JSON matches generated JSON.'
    'Saved manifest:'
    $savedJson
    'No installed files were intentionally changed; only the original package was hash-checked.'
    'Parser behavior and exact cause of the prior validation error remain unverified.'
)
[System.IO.File]::WriteAllLines($report, [string[]]$lines, $utf8)
Write-Host ('Build-only report: ' + $report)
Write-Host ('Diagnostic package: ' + $package)
Write-Host 'NEVER enable, install or apply it. Send the report before importing.'
