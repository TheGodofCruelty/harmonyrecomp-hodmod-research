param(
    [switch]$Inspect,
    [string]$ContentRoot = 'C:\Users\TheGodofCruelty\Documents\harmonyrecomp'
)

$ErrorActionPreference = 'Stop'
$base = Join-Path (Get-Location).ProviderPath 'assets\data\player\guardset.dat'
$research = Join-Path (Get-Location).ProviderPath 'Research'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
if (-not (Test-Path -LiteralPath $base -PathType Leaf)) { throw "Base table not found: $base. Run from the game directory." }
$actualHash = (Get-FileHash -LiteralPath $base -Algorithm SHA256).Hash
if ($actualHash -ne $expectedHash) { throw "Base table hash mismatch: $actualHash. No package was made; disable overlays and investigate." }
[byte[]]$source = [IO.File]::ReadAllBytes($base)
$sourceOffset = 16 + 140 * 78
if ($source.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($source, 0, 4) -ne 'GURD') { throw 'Unexpected base table size or magic.' }
function Hex([byte[]]$Data, [int]$Start, [int]$Count) {
    return (($Data[$Start..($Start + $Count - 1)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}
if ((Hex $source ($sourceOffset + 4) 8) -ne '00 00 00 99 00 00 00 99' -or
    (Hex $source ($sourceOffset + 58) 2) -ne '00 07' -or
    (Hex $source ($sourceOffset + 70) 4) -ne '00 00 00 00') {
    throw 'Source row fields did not match the expected Three 7s data.'
}
[void](New-Item -ItemType Directory -Path $research -Force)

# Expected byte sequence is calculated independently of the loader output.
# 16-byte recipe header + cloned 78-byte recipe row + explicit four-byte last.
[byte[]]$expected = New-Object byte[] 98
[byte[]]$header = 0x47,0x55,0x52,0x44, 0,0,0,1, 0,0,0,1, 0,0,0,250
[Array]::Copy($header, 0, $expected, 0, 16)
[Array]::Copy($source, $sourceOffset, $expected, 16, 78)
# Candidate header continuation and package-local name/description indices: zero.
[Array]::Clear($expected, 16, 12)
$expected[16 + 58] = 0; $expected[16 + 59] = 99
$expected[16 + 70] = 0; $expected[16 + 71] = 0
$expected[16 + 72] = 4; $expected[16 + 73] = 210
$expected[94] = 0; $expected[95] = 1; $expected[96] = 0; $expected[97] = 210

if (-not $Inspect) {
    Add-Type -AssemblyName System.IO.Compression
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    # Name/description groups are hypotheses; this package is not safe to play.
    $manifest = @'
{
  "format": "hodmod",
  "format_version": 1,
  "id": "lucky-clone-builder-probe",
  "version": 1,
  "title": "Lucky Clone Probe - DO NOT PLAY",
  "summary": "Non-playable clone and text-layout diagnostic; do not start the game while enabled.",
  "author": "Lucky Set research",
  "online": "local-only",
  "warning": "Experimental data. Do not launch while this probe is enabled.",
  "needs": ["packages"],
  "touches": ["guard-index-250-probe"],
  "packages": [{
    "id": "lucky-clone-probe",
    "title": "Clone probe - do not play",
    "built_package": 19,
    "max_package": 63,
    "make": {
      "data/item/guardset_dlc19.dat": {
        "kind": "table-row",
        "params": {
          "from": "data/player/guardset.dat",
          "from_sha256": "E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050",
          "magic": "GURD", "version": 1, "size": 78, "first": 250, "last": 65746,
          "rows": [{
            "row": 140,
            "check": [[4, "u32", 153], [8, "u32", 153], [58, "u16", 7], [70, "u32", 0]],
            "set": [[0, "u32", 0], [4, "u32", 0], [8, "u32", 0], [58, "u16", 99], [70, "u32", 1234]]
          }]
        }
      },
      "data/text/textres19_en.txrc": {
        "kind": "text-bank",
        "params": {
          "lang": "en", "groups": 4,
          "strings": [[2, {"text": "Lucky Armor Probe"}], [3, {"text": "Experimental clone probe."}]]
        }
      }
    }
  }]
}
'@
    $null = $manifest | ConvertFrom-Json
    $destination = Join-Path $research ('lucky-clone-probe-{0}.hodmod' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
    $file = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite)
    try {
        $zip = [IO.Compression.ZipArchive]::new($file, [IO.Compression.ZipArchiveMode]::Create, $true)
        try {
            $entry = $zip.CreateEntry('hodmod.json')
            $writer = [IO.StreamWriter]::new($entry.Open(), [Text.UTF8Encoding]::new($false))
            try { $writer.Write($manifest) } finally { $writer.Dispose() }
        } finally { $zip.Dispose() }
    } finally { $file.Dispose() }
    Write-Host "Created: $destination"
    Write-Host 'DO NOT PLAY. Disable the earlier probe, import this package, enable it, and apply/install without starting the game.'
    Write-Host 'Then run this script with -Inspect. Disable and apply the probe before normal play.'
    return
}

if (-not (Test-Path -LiteralPath $ContentRoot -PathType Container)) { throw "Content root not found: $ContentRoot" }
$resolved = (Resolve-Path -LiteralPath $ContentRoot).ProviderPath
$output = Join-Path $research ('lucky-clone-output-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$out = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $out.WriteLine('Lucky clone probe: read-only comparison; do not launch the game with the probe enabled')
    $out.WriteLine("Content root: $resolved")
    $out.WriteLine("Base SHA-256: $actualHash")
    $out.WriteLine('Expected: cloned source recipe row 140 with requested overrides; one-row GURD first=250.')
    $out.WriteLine('A matching table confirms bytes only, not registration, text lookup, shop behavior or save safety.')
    $errors = @()
    $candidates = @(Get-ChildItem -LiteralPath $resolved -Recurse -File -Filter 'guardset*.dat' -ErrorAction SilentlyContinue -ErrorVariable +errors)
    $out.WriteLine(('Guard table candidates: {0}; enumeration errors: {1}' -f $candidates.Count, $errors.Count))
    foreach ($err in $errors) { $out.WriteLine(('SCAN ERROR: {0}' -f $err.ToString())) }
    $found = 0
    foreach ($candidate in $candidates) {
        if ($candidate.Length -ne 98) { continue }
        try {
            [byte[]]$data = [IO.File]::ReadAllBytes($candidate.FullName)
            if ((Hex $data 0 16) -ne (Hex $expected 0 16)) { continue }
            $found++
            $out.WriteLine('')
            $out.WriteLine(('Candidate: {0}' -f $candidate.FullName))
            $out.WriteLine(('SHA-256: {0}' -f (Get-FileHash -LiteralPath $candidate.FullName -Algorithm SHA256).Hash))
            $differences = New-Object 'System.Collections.Generic.List[string]'
            for ($i = 0; $i -lt 98; $i++) {
                if ($data[$i] -ne $expected[$i]) { $differences.Add(('{0:X2}: expected {1:X2}, found {2:X2}' -f $i,$expected[$i],$data[$i])) }
            }
            $out.WriteLine(('Exact expected clone bytes: {0}; differing bytes: {1}' -f ($differences.Count -eq 0), $differences.Count))
            foreach ($difference in @($differences | Select-Object -First 24)) { $out.WriteLine("  $difference") }
            if ($differences.Count -gt 24) { $out.WriteLine('  Further differences omitted.') }
            for ($i = 0; $i -lt $data.Length; $i += 16) {
                $out.WriteLine(('{0:X4}: {1}' -f $i, (Hex $data $i ([Math]::Min(16, $data.Length - $i)))))
            }
            $dataDir = Split-Path -Parent (Split-Path -Parent $candidate.FullName)
            $textDir = Join-Path $dataDir 'text'
            if (Test-Path -LiteralPath $textDir -PathType Container) {
                foreach ($bank in @(Get-ChildItem -LiteralPath $textDir -File -Filter 'textres*_en.txrc')) {
                    $out.WriteLine(('English bank: {0}; bytes={1}; SHA-256={2}' -f $bank.FullName,$bank.Length,(Get-FileHash -LiteralPath $bank.FullName -Algorithm SHA256).Hash))
                }
            } else { $out.WriteLine('No sibling text directory.') }
        } catch { $out.WriteLine(('FILE ERROR: {0}: {1}' -f $candidate.FullName,$_.ToString())) }
    }
    $out.WriteLine('')
    $out.WriteLine(('First=250 one-row GURD candidates: {0}' -f $found))
    if ($found -eq 0) { $out.WriteLine('No candidate found. Check loader status and whether installation was applied; do not launch.') }
} finally { $out.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Upload the report; disable this diagnostic and apply before normal play.'
