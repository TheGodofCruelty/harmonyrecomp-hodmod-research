param()

$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$base = Join-Path $root 'assets\data\player\guardset.dat'
$research = Join-Path $root 'Research'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$rowStart = 20 + 82 * 78
$magnitudeOffset = $rowStart + 44
$lckOffset = $rowStart + 54

if (-not (Test-Path -LiteralPath $base -PathType Leaf)) {
    throw "Base table not found: $base. Run from the game root."
}
[byte[]]$original = [IO.File]::ReadAllBytes($base)
if ($original.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($original, 0, 4) -cne 'GURD') {
    throw 'Unexpected base table format. No packages created.'
}
$sha = [Security.Cryptography.SHA256]::Create()
function Get-BytesHash([byte[]]$Bytes) {
    return ([BitConverter]::ToString($sha.ComputeHash($Bytes))).Replace('-', '')
}
function Check-Bytes([int]$Offset, [byte[]]$Expected, [string]$Label) {
    for ($i = 0; $i -lt $Expected.Length; $i++) {
        if ($original[$Offset + $i] -ne $Expected[$i]) {
            throw "Unexpected $Label at file offset 0x$('{0:X}' -f ($Offset + $i)). No packages created."
        }
    }
}
function Assert-BytesEqual([byte[]]$Actual, [byte[]]$Expected, [string]$Label) {
    if ($Actual.Length -ne $Expected.Length) { throw "$Label length mismatch." }
    for ($i = 0; $i -lt $Expected.Length; $i++) {
        if ($Actual[$i] -ne $Expected[$i]) { throw ("{0} mismatch at 0x{1:X}." -f $Label, $i) }
    }
}

$created = [Collections.Generic.List[string]]::new()
$complete = $false
try {
    $originalHash = Get-BytesHash $original
    if ($originalHash -ne $expectedHash) { throw "Base table hash mismatch: $originalHash. No packages created." }
    Check-Bytes $rowStart ([byte[]](0,0,0,91,0,0,0,91)) 'name/description words'
    Check-Bytes ($rowStart + 12) ([byte[]](0,5,0,10,0,0,0,1)) 'category, selector and mask'
    Check-Bytes $magnitudeOffset ([byte[]](0,1)) 'magnitude'
    Check-Bytes $lckOffset ([byte[]](0,0)) 'LCK'

    [byte[]]$zero = $original.Clone()
    [byte[]]$one = $original.Clone()
    $zero[$magnitudeOffset + 1] = 0
    $zero[$lckOffset + 1] = 20
    $one[$lckOffset + 1] = 20
    $differences = 0
    for ($i = 0; $i -lt $original.Length; $i++) {
        if ($zero[$i] -ne $one[$i]) {
            $differences++
            if ($i -ne $magnitudeOffset + 1) { throw ("Unexpected variant difference at 0x{0:X}." -f $i) }
        }
    }
    if ($differences -ne 1) { throw "Expected one difference between variants; found $differences." }

    [void](New-Item -ItemType Directory -Path $research -Force)
    Add-Type -AssemblyName System.IO.Compression
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $results = [Collections.Generic.List[object]]::new()
    foreach ($value in @(0, 1)) {
        [byte[]]$overlay = if ($value -eq 0) { $zero } else { $one }
        $overlayHash = Get-BytesHash $overlay
        $id = "soul-eater-gate-$value-lck-marker-test"
        $manifest = [ordered]@{
            format = 'hodmod'
            format_version = 1
            id = $id
            version = 1
            title = "Temporary Soul Eater Gate $value LCK Marker Test"
            summary = "Experimental Soul Eater magnitude $value; +20 LCK activation marker. Use only one gate test."
            needs = @('file-overlay')
            online = 'local-only'
            backup = @('saves')
            warning = 'Experimental. Back up saves manually, test offline with a disposable save, and disable after testing.'
            overlays = @(
                [ordered]@{
                    id = 'soul-eater-gate-test'
                    target = 'data/player/guardset.dat'
                    file = 'files/guardset.dat'
                    expect_sha256 = $expectedHash.ToLowerInvariant()
                    sha256 = $overlayHash.ToLowerInvariant()
                }
            )
        }
        $json = ConvertTo-Json -InputObject $manifest -Depth 8
        [byte[]]$jsonBytes = [Text.UTF8Encoding]::new($false).GetBytes($json)
        $output = Join-Path $research ("$id-{0}.hodmod" -f [guid]::NewGuid().ToString('N'))
        $stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite)
        $created.Add($output)
        try {
            $zip = [IO.Compression.ZipArchive]::new($stream, [IO.Compression.ZipArchiveMode]::Create, $true)
            try {
                foreach ($entryData in @(
                    @{ Name = 'hodmod.json'; Bytes = $jsonBytes },
                    @{ Name = 'files/guardset.dat'; Bytes = $overlay }
                )) {
                    $entry = $zip.CreateEntry($entryData.Name)
                    $entryStream = $entry.Open()
                    try { $entryStream.Write($entryData.Bytes, 0, $entryData.Bytes.Length) }
                    finally { $entryStream.Dispose() }
                }
            } finally { $zip.Dispose() }
        } finally { $stream.Dispose() }

        # Reopen the actual archive and check both entries byte-for-byte.
        $archive = [IO.Compression.ZipFile]::OpenRead($output)
        try {
            if ($archive.Entries.Count -ne 2) { throw "Unexpected archive entries: $output" }
            foreach ($entryData in @(
                @{ Name = 'hodmod.json'; Bytes = $jsonBytes },
                @{ Name = 'files/guardset.dat'; Bytes = $overlay }
            )) {
                $matches = @($archive.Entries | Where-Object { $_.FullName -ceq $entryData.Name })
                if ($matches.Count -ne 1) { throw "Missing or duplicated archive entry: $($entryData.Name)" }
                $entryStream = $matches[0].Open()
                $buffer = [IO.MemoryStream]::new()
                try {
                    $entryStream.CopyTo($buffer)
                    [byte[]]$actual = $buffer.ToArray()
                    Assert-BytesEqual $actual $entryData.Bytes "Archive entry $($entryData.Name)"
                } finally { $buffer.Dispose(); $entryStream.Dispose() }
            }
        } finally { $archive.Dispose() }
        $results.Add([pscustomobject]@{
            Magnitude = $value
            Path = $output
            OverlayHash = $overlayHash
            PackageHash = (Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash
        })
    }
    $complete = $true
} finally {
    $sha.Dispose()
    if (-not $complete) {
        foreach ($path in $created) { Remove-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue }
    }
}

Write-Host "Original table SHA-256: $originalHash"
foreach ($result in $results) {
    Write-Host "`nMagnitude $($result.Magnitude) package: $($result.Path)"
    Write-Host "Package SHA-256: $($result.PackageHash)"
    Write-Host "Overlay SHA-256: $($result.OverlayHash)"
    Write-Host "Verified archive entries: hodmod.json and files/guardset.dat"
}
Write-Host ("`nMatched tables differ at exactly file offset 0x{0:X}: magnitude 0 versus 1." -f ($magnitudeOffset + 1))
Write-Host ("Both retain selector 10 and set row 82 LCK 0 -> 20 at file offset 0x{0:X}." -f ($lckOffset + 1))
Write-Host 'Packages were created only; no import, loader setting, game file, or save was changed.'
Write-Host 'Test offline with a backed-up disposable save. Enable only one test and disable other guardset overlays.'
Write-Host 'The shared LCK marker verifies a visible row effect, not the exact active magnitude or true drop rates.'
