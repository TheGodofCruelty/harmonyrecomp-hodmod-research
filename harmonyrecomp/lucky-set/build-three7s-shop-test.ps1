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
    if ($actualHash -ne $expectedHash) {
        throw "Unexpected guardset.dat SHA-256: $actualHash. No mod written. Disable test overlays and check loader state."
    }
    if ($bytes.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') {
        throw 'Unexpected table format. No mod written.'
    }

    # Three 7s, ordinal 140: original candidate price bytes +0x46..+0x49
    # are 00 00 00 00. Set only +0x48..+0x49 to 04 D2 (1234).
    # The width and shop-eligibility rules are still unverified.
    $offset = 0x10 + 140 * 0x4E + 0x46
    if ($bytes[$offset] -ne 0 -or $bytes[$offset + 1] -ne 0 -or
        $bytes[$offset + 2] -ne 0 -or $bytes[$offset + 3] -ne 0) {
        throw 'Expected Three 7s candidate price bytes 00 00 00 00 not found. No mod written.'
    }
    $bytes[$offset + 2] = 0x04
    $bytes[$offset + 3] = 0xD2
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'three7s-shop-test'
    version = 1
    title = 'Temporary Three 7s Shop Test'
    summary = 'Experimental whole-file armor overlay; tests whether a price makes Three 7s appear in the shop.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental test. Back up saves manually, play offline, and disable after testing.'
    overlays = @(
        [ordered]@{
            id = 'three7s-shop-price'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
$output = Join-Path (Get-Location).ProviderPath 'three7s-shop-test.hodmod'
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
Write-Host 'Input guardset.dat was read only. This mod has not been loader-tested.'
Write-Host 'Back up saves and play offline. Compare the full Chest shop list before and after enabling.'
Write-Host 'Whole-file overlay: disable other test overlays; it may conflict with other armor mods.'
Write-Host 'Disable this test after use and check the installed guardset.dat hash again.'
