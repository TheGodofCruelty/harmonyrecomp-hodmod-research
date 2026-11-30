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
        throw "Unexpected guardset.dat SHA-256: $actualHash. No mod written. Disable overlays and check loader state."
    }
    if ($bytes.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') {
        throw 'Unexpected table format. No mod written.'
    }

    # Three 7s ordinal 140: same price as the previous shop test, plus
    # one unclassified 16-bit word changed from 4 to the Surcoat value 2.
    # The word's meaning is unknown; this does not establish a shop flag.
    $row = 0x10 + 140 * 0x4E
    $price = $row + 0x46
    $field = $row + 0x4C
    if ($bytes[$price] -ne 0 -or $bytes[$price + 1] -ne 0 -or
        $bytes[$price + 2] -ne 0 -or $bytes[$price + 3] -ne 0 -or
        $bytes[$field] -ne 0 -or $bytes[$field + 1] -ne 4) {
        throw 'Expected original Three 7s price or candidate field not found. No mod written.'
    }
    $bytes[$price + 2] = 0x04
    $bytes[$price + 3] = 0xD2
    $bytes[$field + 1] = 0x02
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'three7s-shop-field-test'
    version = 1
    title = 'Temporary Three 7s Shop Field Test'
    summary = 'Experimental whole-file overlay testing an unknown armor field and price.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental test. Back up saves manually, play offline, and disable after testing.'
    overlays = @(
        [ordered]@{
            id = 'three7s-shop-field'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
$outputDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir 'three7s-shop-field-test.hodmod'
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
Write-Host 'Input guardset.dat was read only; this test has not been loader-tested.'
Write-Host 'Back up saves and play offline. Compare the complete Chest shop under the same conditions.'
Write-Host 'Whole-file overlay: disable other test overlays; armor mods including Nathan may conflict.'
Write-Host 'Disable this test after use and check the installed guardset.dat hash again.'
