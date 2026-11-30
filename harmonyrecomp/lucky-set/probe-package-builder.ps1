param(
    [switch]$Inspect,
    [string]$LoaderData = '.\HoD Editor\HoD Editor Files\tools\modloader\loader_data'
)

$ErrorActionPreference = 'Stop'
$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)

# This is an intentionally invalid GAME DATA probe, not an armor mod.
# Never start the game with it enabled. Its marker bytes are not valid item fields.
if (-not $Inspect) {
    Add-Type -AssemblyName System.IO.Compression
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $manifest = @'
{
  "format": "hodmod",
  "format_version": 1,
  "id": "lucky-builder-probe",
  "version": 1,
  "title": "Lucky Builder Probe - DO NOT PLAY",
  "summary": "Non-playable diagnostic for package recipe output. Do not launch the game while enabled.",
  "author": "Lucky Set research",
  "online": "local-only",
  "warning": "Invalid diagnostic item data. Do not start the game while this probe is enabled.",
  "needs": ["packages"],
  "touches": ["guard-index-250-probe"],
  "packages": [
    {
      "id": "lucky-probe",
      "title": "Builder probe - do not play",
      "built_package": 19,
      "max_package": 63,
      "make": {
        "data/item/guardset_dlc19.dat": {
          "kind": "table-row",
          "params": {
            "magic": "GURD",
            "version": 1,
            "size": 78,
            "first": 250,
            "last": 65746,
            "rows": [
              {
                "blank": true,
                "set": [
                  [0, "u32", 287454020],
                  [4, "u32", 1432778632],
                  [8, "u32", 131072],
                  [58, "u16", 99],
                  [70, "u32", 1234]
                ],
                "text_ids": [8]
              }
            ]
          }
        },
        "data/text/textres19_en.txrc": {
          "kind": "text-bank",
          "params": {
            "lang": "en",
            "groups": 4,
            "strings": [
              [2, {"text": "Lucky Probe Name"}],
              [3, {"text": "Lucky Probe Description"}]
            ]
          }
        }
      }
    }
  ]
}
'@
    # Fail locally on malformed JSON. Loader compatibility is a separate test.
    $null = $manifest | ConvertFrom-Json
    $destination = Join-Path $research ('lucky-builder-probe-{0}.hodmod' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
    $file = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::ReadWrite)
    try {
        $zip = [System.IO.Compression.ZipArchive]::new($file, [System.IO.Compression.ZipArchiveMode]::Create, $true)
        try {
            $entry = $zip.CreateEntry('hodmod.json')
            $writer = [System.IO.StreamWriter]::new($entry.Open(), [System.Text.UTF8Encoding]::new($false))
            try { $writer.Write($manifest) } finally { $writer.Dispose() }
        } finally { $zip.Dispose() }
    } finally { $file.Dispose() }
    Write-Host "Created: $destination"
    Write-Host 'DIAGNOSTIC ONLY: import/build if possible, but DO NOT start the game with the probe enabled.'
    Write-Host 'After the loader builds it, run this script again with -Inspect.'
    return
}

function Read-U32BE([byte[]]$Data, [int]$Offset) {
    if ($Offset -lt 0 -or $Offset + 4 -gt $Data.Length) { throw 'Out-of-bounds u32 read.' }
    return [uint32](([uint64]$Data[$Offset] * 16777216) + ([uint64]$Data[$Offset + 1] * 65536) + ([uint64]$Data[$Offset + 2] * 256) + [uint64]$Data[$Offset + 3])
}
function Get-Hex([byte[]]$Data, [int]$Offset, [int]$Count) {
    if ($Offset -lt 0 -or $Count -lt 1 -or $Offset + $Count -gt $Data.Length) { return '[out of bounds]' }
    return (($Data[$Offset..($Offset + $Count - 1)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}

$resolved = (Resolve-Path -LiteralPath $LoaderData).ProviderPath
$report = Join-Path $research ('lucky-builder-output-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [System.IO.File]::Open($report, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write)
$writer = [System.IO.StreamWriter]::new($stream, [System.Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Lucky builder probe: read-only inspection of generated files')
    $writer.WriteLine(('Loader data: {0}' -f $resolved))
    $writer.WriteLine('Search: guardset_dlc*.dat containing 11 22 33 44 55 66 77 88.')
    $writer.WriteLine('A missing match can mean the loader has not generated output, or writes it elsewhere.')
    $writer.WriteLine('This cannot establish item text lookup or in-game safety.')
    $writer.WriteLine('')
    $matches = 0
    $candidates = @(Get-ChildItem -LiteralPath $resolved -Recurse -File -Filter 'guardset_dlc*.dat' -ErrorAction SilentlyContinue)
    foreach ($candidate in $candidates) {
        # Ignore huge/unexpected files rather than read them into memory.
        if ($candidate.Length -lt 24 -or $candidate.Length -gt 1048576) { continue }
        $data = [System.IO.File]::ReadAllBytes($candidate.FullName)
        $markerAt = -1
        for ($i = 0; $i -le $data.Length - 8; $i++) {
            if ($data[$i] -eq 0x11 -and $data[$i+1] -eq 0x22 -and $data[$i+2] -eq 0x33 -and $data[$i+3] -eq 0x44 -and
                $data[$i+4] -eq 0x55 -and $data[$i+5] -eq 0x66 -and $data[$i+6] -eq 0x77 -and $data[$i+7] -eq 0x88) {
                $markerAt = $i
                break
            }
        }
        if ($markerAt -lt 0) { continue }
        $matches++
        $writer.WriteLine(('=== {0} ===' -f $candidate.FullName))
        $writer.WriteLine(('SHA-256: {0}' -f (Get-FileHash -LiteralPath $candidate.FullName -Algorithm SHA256).Hash))
        $writer.WriteLine(('Length={0}; marker offset=0x{1:X}; first=0x{2:X}' -f $data.Length, $markerAt, (Read-U32BE $data 12)))
        $writer.WriteLine(('Magic={0}; version={1}; count={2}' -f [Text.Encoding]::ASCII.GetString($data, 0, 4), (Read-U32BE $data 4), (Read-U32BE $data 8)))
        $writer.WriteLine(('At recipe row +8:  {0}' -f (Get-Hex $data ($markerAt + 8) 4)))
        $writer.WriteLine(('At recipe row +58: {0}' -f (Get-Hex $data ($markerAt + 58) 2)))
        $writer.WriteLine(('At recipe row +70: {0}' -f (Get-Hex $data ($markerAt + 70) 4)))
        $writer.WriteLine(('Final 4 bytes:     {0}' -f (Get-Hex $data ($data.Length - 4) 4)))
        if ($data.Length -le 512) {
            for ($offset = 0; $offset -lt $data.Length; $offset += 16) {
                $writer.WriteLine(('{0:X4}: {1}' -f $offset, (Get-Hex $data $offset ([Math]::Min(16, $data.Length - $offset)))))
            }
        }
        $textDir = Join-Path (Split-Path -Parent (Split-Path -Parent $candidate.FullName)) 'text'
        if (Test-Path -LiteralPath $textDir -PathType Container) {
            $banks = @(Get-ChildItem -LiteralPath $textDir -File -Filter 'textres*_en.txrc')
            foreach ($bank in $banks) {
                $writer.WriteLine(('Nearby English text bank: {0}; bytes={1}; SHA-256={2}' -f $bank.FullName, $bank.Length, (Get-FileHash -LiteralPath $bank.FullName -Algorithm SHA256).Hash))
            }
            if ($banks.Count -eq 0) { $writer.WriteLine('No English text bank beside this table.') }
        } else { $writer.WriteLine('No sibling data/text folder beside this table.') }
        $writer.WriteLine('')
    }
    $writer.WriteLine(('Guard table candidates scanned: {0}; probe marker matches: {1}' -f $candidates.Count, $matches))
    $guard = Join-Path (Get-Location).ProviderPath 'assets\data\player\guardset.dat'
    if (Test-Path -LiteralPath $guard -PathType Leaf) {
        $writer.WriteLine(('Current base guardset SHA-256: {0}' -f (Get-FileHash -LiteralPath $guard -Algorithm SHA256).Hash))
    }
} finally { $writer.Dispose() }
Write-Host "Report saved: $report"
Write-Host 'Upload the report. If there is no match, also share the loader status/error; do not start the game.'
