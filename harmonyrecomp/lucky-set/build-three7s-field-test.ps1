param(
    [Parameter(Mandatory = $true)]
    [string]$GuardFile
)

$ErrorActionPreference = 'Stop'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$inputPath = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
[byte[]]$bytes = [System.IO.File]::ReadAllBytes($inputPath)
$sha = [System.Security.Cryptography.SHA256]::Create()
try {
    $actualHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
    if ($actualHash -ne $expectedHash) { throw "Unexpected guardset.dat SHA-256: $actualHash. No mod written." }
    if ($bytes.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') {
        throw 'Unexpected table format. No mod written.'
    }
    # Record ordinal 140, field +0x3A: change big-endian 7 to 27 in the in-memory copy only.
    $offset = 0x10 + 140 * 0x4E + 0x3A
    if ($bytes[$offset] -ne 0 -or $bytes[$offset + 1] -ne 7) {
        throw 'Expected field value 0007 not found. No mod written.'
    }
    $bytes[$offset + 1] = 27
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'three7s-field-test'
    version = 1
    title = 'Temporary Three 7s Field Test'
    summary = 'Experimental single-field equipment test. Disable after observing the stat preview.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental test. Back up your save manually and play offline. Disable the mod after testing.'
    overlays = @(
        [ordered]@{
            id = 'guard-field-test'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
$output = Join-Path (Get-Location).ProviderPath 'three7s-field-test.hodmod'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$stream = [System.IO.File]::Open($output, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::ReadWrite)
$complete = $false
try {
    $zip = [System.IO.Compression.ZipArchive]::new($stream, [System.IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        $entry = $zip.CreateEntry('hodmod.json')
        $entryStream = $entry.Open()
        try {
            $jsonBytes = [System.Text.UTF8Encoding]::new($false).GetBytes($json)
            $entryStream.Write($jsonBytes, 0, $jsonBytes.Length)
        } finally { $entryStream.Dispose() }
        $entry = $zip.CreateEntry('files/guardset.dat')
        $entryStream = $entry.Open()
        try { $entryStream.Write($bytes, 0, $bytes.Length) }
        finally { $entryStream.Dispose() }
    } finally { $zip.Dispose() }
    $complete = $true
} finally {
    $stream.Dispose()
    if (-not $complete) { Remove-Item -LiteralPath $output -Force -ErrorAction SilentlyContinue }
}
Write-Host "Created: $output"
Write-Host 'Original guardset.dat was read only. This mod has not been loader-tested.'
Write-Host 'Back up your save; enable only this test mod and compare the Three 7s stat preview offline.'
