param(
    [string]$GuardFile = '.\assets\data\player\guardset.dat',
    [string]$DlcRoot = '.\.setup\package\src\assets\dlc'
)

$ErrorActionPreference = 'Stop'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$guardPath = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
$dlcPath = (Resolve-Path -LiteralPath $DlcRoot).ProviderPath
$baseHash = (Get-FileHash -LiteralPath $guardPath -Algorithm SHA256).Hash
if ($baseHash -ne $expectedHash) {
    throw "Base guardset.dat hash differs: $baseHash. Disable test overlays and verify restoration before proceeding. No report written."
}

function Read-U32BE([byte[]]$Data, [int]$Offset) {
    if ($Offset -lt 0 -or $Offset + 4 -gt $Data.Length) { throw 'Out-of-bounds u32 read.' }
    return [uint32](([uint64]$Data[$Offset] * 16777216) + ([uint64]$Data[$Offset + 1] * 65536) + ([uint64]$Data[$Offset + 2] * 256) + [uint64]$Data[$Offset + 3])
}
function Hex-Range([byte[]]$Data, [int]$Offset, [int]$Count) {
    if ($Offset -lt 0 -or $Count -lt 1 -or $Offset + $Count -gt $Data.Length) { return '[out of bounds]' }
    return (($Data[$Offset..($Offset + $Count - 1)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}
function Inspect-Table([string]$Path, [int[]]$Rows, [System.IO.StreamWriter]$Out) {
    [byte[]]$data = [System.IO.File]::ReadAllBytes($Path)
    $Out.WriteLine("=== $Path ===")
    $Out.WriteLine(('SHA-256: {0}' -f (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash))
    if ($data.Length -lt 20 -or [Text.Encoding]::ASCII.GetString($data, 0, 4) -ne 'GURD') {
        $Out.WriteLine('Not a valid minimum-length GURD file; skipped.')
        $Out.WriteLine('')
        return
    }
    $version = Read-U32BE $data 4
    $count = Read-U32BE $data 8
    $first = Read-U32BE $data 12
    $expectedLength = [uint64]20 + ([uint64]$count * 78)
    $Out.WriteLine(('Version={0}; count={1}; first={2}; bytes={3}; expected 20+count*78={4}; matches={5}' -f $version, $count, $first, $data.Length, $expectedLength, ($data.Length -eq $expectedLength)))
    $Out.WriteLine(('First 20 bytes: {0}' -f (Hex-Range $data 0 20)))
    $Out.WriteLine(('Final 4 bytes:  {0}' -f (Hex-Range $data ($data.Length - 4) 4)))
    if ($version -ne 1 -or $count -eq 0 -or $count -gt 10000 -or $expectedLength -ne $data.Length) {
        $Out.WriteLine('Unexpected layout; row details skipped.')
        $Out.WriteLine('')
        return
    }
    foreach ($row in $Rows) {
        if ($row -lt 0 -or [uint64]$row -ge $count) { continue }
        $p16 = 16 + $row * 78
        $p20 = 20 + $row * 78
        $Out.WriteLine(('Row ordinal {0}; global-index candidate {1}; offsets 16-based=0x{2:X}, 20-based=0x{3:X}' -f $row, ([uint64]$first + $row), $p16, $p20))
        $Out.WriteLine(('  16-based first 8:  {0}' -f (Hex-Range $data $p16 8)))
        $Out.WriteLine(('  20-based first 8:  {0}' -f (Hex-Range $data $p20 8)))
        $Out.WriteLine(('  20-based +12..19:  {0}' -f (Hex-Range $data ($p20 + 12) 8)))
        $Out.WriteLine(('  20-based +52..61:  {0}' -f (Hex-Range $data ($p20 + 52) 10)))
        $Out.WriteLine(('  20-based +66..77:  {0}' -f (Hex-Range $data ($p20 + 66) 12)))
    }
    $Out.WriteLine('')
}

$dlcFiles = @(Get-ChildItem -LiteralPath $dlcPath -Recurse -File -Filter 'guardset_dlc*.dat' | Sort-Object FullName)
if ($dlcFiles.Count -eq 0) { throw "No official source DLC guard tables found under $dlcPath. No report written." }
$outputDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('lucky-package-layout-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [System.IO.File]::Open($output, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write)
$writer = [System.IO.StreamWriter]::new($stream, [System.Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Read-only Lucky Set GURD package layout comparison')
    $writer.WriteLine('Both 16-byte/trailer and 20-byte interpretations fit these lengths; row and global-index labels are candidates.')
    $writer.WriteLine('Does not determine text mapping, runtime load behavior, purchase behavior, or safe index ranges.')
    $writer.WriteLine('')
    Inspect-Table $guardPath @(139, 140, 141, 194, 195, 196) $writer
    foreach ($file in $dlcFiles) {
        Inspect-Table $file.FullName @(0, 1, 2) $writer
    }
    $writer.WriteLine(('DLC armor files found: {0}' -f $dlcFiles.Count))
} finally {
    $writer.Dispose()
}
Write-Host "Read-only report saved: $output"
Write-Host 'No game files were modified. Upload the report for the first new-item prototype.'
