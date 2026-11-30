param()

$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$base = Join-Path $root 'assets\data\player\guardset.dat'
$research = Join-Path $root 'Research'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$ordinal = 82
$rowStart = 20 + $ordinal * 78
$lckOffset = $rowStart + 54

if (-not (Test-Path -LiteralPath $base -PathType Leaf)) {
    throw "Base table not found: $base. Run from the game root."
}
[byte[]]$original = [IO.File]::ReadAllBytes($base)
$sha = [Security.Cryptography.SHA256]::Create()
try {
    $originalHash = ([BitConverter]::ToString($sha.ComputeHash($original))).Replace('-', '')
    if ($originalHash -ne $expectedHash) { throw "Base table hash mismatch: $originalHash. No mod created." }
    if ($original.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($original, 0, 4) -ne 'GURD') {
        throw 'Unexpected base table format. No mod created.'
    }
    function Check-Bytes([int]$Offset, [byte[]]$Expected, [string]$Label) {
        for ($i = 0; $i -lt $Expected.Length; $i++) {
            if ($original[$Offset + $i] -ne $Expected[$i]) {
                throw "Unexpected $Label at offset 0x$('{0:X}' -f ($Offset + $i)). No mod created."
            }
        }
    }
    # Fingerprint only; row identity remains unproven until the preview test.
    Check-Bytes $rowStart ([byte[]](0,0,0,91,0,0,0,91)) 'name/description words'
    Check-Bytes ($rowStart + 12) ([byte[]](0,5,0,10,0,0,0,1)) 'category, selector and mask'
    Check-Bytes ($rowStart + 44) ([byte[]](0,1)) 'magnitude'
    Check-Bytes $lckOffset ([byte[]](0,0)) 'candidate LCK'
    [byte[]]$modified = $original.Clone()
    $modified[$lckOffset + 1] = 20
    $differences = 0
    for ($i = 0; $i -lt $original.Length; $i++) {
        if ($original[$i] -ne $modified[$i]) { $differences++ }
    }
    if ($differences -ne 1) { throw "Expected one changed byte, found $differences. No mod created." }
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($modified))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'soul-eater-row-identification-test'
    version = 1
    title = 'Temporary Soul Eater Row Identification Test'
    summary = 'Candidate row 82 only: temporary +20 LCK preview test. Identity is unconfirmed.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental. Back up saves manually, test offline, and disable after the preview. Do not use a valuable save.'
    overlays = @(
        [ordered]@{
            id = 'candidate-soul-eater-row-test'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
[void](New-Item -ItemType Directory -Path $research -Force)
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$output = Join-Path $research ('soul-eater-row-82-test-{0}.hodmod' -f [guid]::NewGuid().ToString('N'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite)
$complete = $false
try {
    $zip = [IO.Compression.ZipArchive]::new($stream, [IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        $entry = $zip.CreateEntry('hodmod.json')
        $entryStream = $entry.Open()
        try {
            $jsonBytes = [Text.UTF8Encoding]::new($false).GetBytes($json)
            $entryStream.Write($jsonBytes, 0, $jsonBytes.Length)
        } finally { $entryStream.Dispose() }
        $entry = $zip.CreateEntry('files/guardset.dat')
        $entryStream = $entry.Open()
        try { $entryStream.Write($modified, 0, $modified.Length) }
        finally { $entryStream.Dispose() }
    } finally { $zip.Dispose() }
    $complete = $true
} finally {
    $stream.Dispose()
    if (-not $complete) { Remove-Item -LiteralPath $output -Force -ErrorAction SilentlyContinue }
}
Write-Host "Created: $output"
Write-Host "Original SHA-256: $originalHash"
Write-Host "Overlay SHA-256:  $modifiedHash"
Write-Host ("Changed exactly one byte at file offset 0x{0:X}, candidate LCK 0 -> 20." -f ($lckOffset + 1))
Write-Host 'No original files or loader settings were changed. Row identity and loader behavior remain unverified.'
Write-Host 'Back up saves; test offline with conflicting guardset overlays disabled; inspect Soma Soul Eater Ring preview only.'
