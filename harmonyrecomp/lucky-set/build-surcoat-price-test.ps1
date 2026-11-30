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
        throw "Unexpected guardset.dat SHA-256: $actualHash. No mod written."
    }
    if ($bytes.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') {
        throw 'Unexpected table format. No mod written.'
    }

    # Candidate Surcoat: ordinal 195; +0x46..+0x49 = 00 00 18 38 (6200).
    # Change only the final two bytes to 04 D2 (1234), preserving the upper word.
    # This tests the number whether the field is a u16 at +0x48 or u32 at +0x46;
    # it does not establish the field's width or the item's shop eligibility rules.
    $offset = 0x10 + 195 * 0x4E + 0x46
    if ($bytes[$offset] -ne 0 -or $bytes[$offset + 1] -ne 0 -or
        $bytes[$offset + 2] -ne 0x18 -or $bytes[$offset + 3] -ne 0x38) {
        throw 'Expected candidate price bytes 00 00 18 38 not found. No mod written.'
    }
    $bytes[$offset + 2] = 0x04
    $bytes[$offset + 3] = 0xD2
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'surcoat-price-test'
    version = 1
    title = 'Temporary Surcoat Shop Price Test'
    summary = 'Experimental whole-file armor overlay; checks the Surcoat shop price. Disable after testing.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental test. Back up saves manually, play offline and disable after testing.'
    overlays = @(
        [ordered]@{
            id = 'surcoat-price-test'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
$output = Join-Path (Get-Location).ProviderPath 'surcoat-price-test.hodmod'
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
Write-Host 'Back up saves, play offline, and compare Surcoat in the Chest shop: 6200 -> 1234.'
Write-Host 'This whole-file overlay conflicts with other guardset overlays; disable it after testing.'
