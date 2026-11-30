param(
    [switch]$Inspect,
    [string]$PackageDir = ''
)

$ErrorActionPreference = 'Stop'
$gameRoot = (Get-Location).ProviderPath
$research = Join-Path $gameRoot 'Research'
$base = Join-Path $gameRoot 'assets\data\player\guardset.dat'
$expectedBaseHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$oldCloneBankHash = 'C74DC83C1600ECD54B60E870C77EAFCE5D1729364C75F30AC0CA9C63A6B401DB'

function Hex([byte[]]$Data, [int]$Start, [int]$Count) {
    if ($Count -le 0) { return '' }
    return (($Data[$Start..($Start + $Count - 1)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}

if (-not (Test-Path -LiteralPath $base -PathType Leaf)) {
    throw "Base guard table not found: $base. Run from the game directory."
}
$actualHash = (Get-FileHash -LiteralPath $base -Algorithm SHA256).Hash
if ($actualHash -ne $expectedBaseHash) {
    throw "Base guard table hash mismatch: $actualHash. No output created; disable overlays and investigate."
}
[byte[]]$source = [IO.File]::ReadAllBytes($base)
if ($source.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($source, 0, 4) -ne 'GURD') {
    throw 'Unexpected base table size or magic.'
}
$sourceOffset = 16 + 140 * 78
if ((Hex $source ($sourceOffset + 4) 8) -ne '00 00 00 99 00 00 00 99' -or
    (Hex $source ($sourceOffset + 58) 2) -ne '00 07' -or
    (Hex $source ($sourceOffset + 70) 4) -ne '00 00 00 00') {
    throw 'Source row does not match the expected Three 7s bytes.'
}

# Independent expected output: recipe header + clone with edits + explicit last word.
[byte[]]$expected = New-Object byte[] 98
[byte[]]$header = 0x47,0x55,0x52,0x44,0,0,0,1,0,0,0,1,0,0,0,250
[Array]::Copy($header, 0, $expected, 0, 16)
[Array]::Copy($source, $sourceOffset, $expected, 16, 78)
[Array]::Clear($expected, 16, 12)
$expected[74] = 0; $expected[75] = 99
$expected[86] = 0; $expected[87] = 0; $expected[88] = 4; $expected[89] = 210
$expected[94] = 0; $expected[95] = 1; $expected[96] = 0; $expected[97] = 210

[void](New-Item -ItemType Directory -Path $research -Force)
if (-not $Inspect) {
    if ($PackageDir) { throw '-PackageDir is only used with -Inspect.' }
    Add-Type -AssemblyName System.IO.Compression
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    # English only. These strings, row identity, and availability are experimental.
    $manifest = @'
{
  "format": "hodmod",
  "format_version": 1,
  "id": "lucky-armor-prototype",
  "version": 1,
  "title": "Lucky Armor - Experimental Prototype",
  "summary": "Experimental new chest item. English only. Offline disposable-save testing only; runtime and save safety are unknown.",
  "author": "Lucky Set research",
  "online": "local-only",
  "backup": ["saves"],
  "warning": "Experimental. Back up saves separately. Do not launch until generated output has been inspected; never use a valuable save.",
  "needs": ["packages"],
  "touches": ["lucky-armor-index-250"],
  "conflicts": ["lucky-clone-builder-probe", "lucky-builder-probe"],
  "packages": [{
    "id": "lucky-armor-prototype",
    "title": "Lucky Armor experimental package",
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
          "strings": [[2, {"text": "Lucky Armor"}], [3, {"text": "Experimental armor that increases luck."}]]
        }
      }
    }
  }]
}
'@
    $null = $manifest | ConvertFrom-Json
    $destination = Join-Path $research ('lucky-armor-prototype-{0}.hodmod' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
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
    Write-Host ("Archive SHA-256: {0}" -f (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)
    Write-Host 'EXPERIMENTAL. Disable both old probes, import this package and apply/install without starting the game.'
    Write-Host 'Then inspect the exact generated HoDGameMod_NN folder; do not launch until reviewed.'
    Write-Host 'The manifest backup option is not a substitute for an independent save backup.'
    return
}

if (-not $PackageDir) {
    throw 'Supply -PackageDir pointing to the exact generated HoDGameMod_NN folder after installation.'
}
if (-not (Test-Path -LiteralPath $PackageDir -PathType Container)) { throw "Package folder not found: $PackageDir" }
$resolved = (Resolve-Path -LiteralPath $PackageDir).ProviderPath
$folder = Split-Path -Leaf $resolved
if ($folder -notmatch '^HoDGameMod_(\d{1,2})$') {
    throw "Expected an exact HoDGameMod_NN package folder, got: $resolved"
}
$number = [int]$Matches[1]
if ($number -lt 1 -or $number -gt 63) { throw "Unexpected package number: $number" }
$suffix = $number.ToString('00')
$table = Join-Path $resolved "data\item\guardset_dlc$suffix.dat"
$bank = Join-Path $resolved "data\text\textres${suffix}_en.txrc"
$output = Join-Path $research ('lucky-armor-prototype-inspect-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$out = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $out.WriteLine('Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation')
    $out.WriteLine("Selected package folder: $resolved")
    $out.WriteLine("Package number inferred from folder and filenames: $number")
    $out.WriteLine("Clean base SHA-256: $actualHash")
    $out.WriteLine('Selection is manual: files could be stale or from another mod. Verify active loader entry separately.')
    $out.WriteLine('The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.')
    $out.WriteLine('')
    if (-not (Test-Path -LiteralPath $table -PathType Leaf)) {
        $out.WriteLine("MISSING table: $table")
    } else {
        [byte[]]$data = [IO.File]::ReadAllBytes($table)
        $out.WriteLine("Table: $table")
        $out.WriteLine(('Table bytes: {0}; SHA-256: {1}' -f $data.Length,(Get-FileHash -LiteralPath $table -Algorithm SHA256).Hash))
        $diff = 0
        $common = [Math]::Min($data.Length, $expected.Length)
        for ($i = 0; $i -lt $common; $i++) {
            if ($data[$i] -ne $expected[$i]) {
                $diff++
                if ($diff -le 24) { $out.WriteLine(('  DIFFERENCE +0x{0:X}: expected {1:X2}, got {2:X2}' -f $i,$expected[$i],$data[$i])) }
            }
        }
        $same = ($data.Length -eq $expected.Length -and $diff -eq 0)
        $out.WriteLine(('Exact expected table: {0}; differing common bytes: {1}; expected length: {2}' -f $same,$diff,$expected.Length))
        for ($i = 0; $i -lt [Math]::Min($data.Length, 128); $i += 16) {
            $out.WriteLine(('{0:X4}: {1}' -f $i,(Hex $data $i ([Math]::Min(16, $data.Length - $i)))))
        }
    }
    $out.WriteLine('')
    if (-not (Test-Path -LiteralPath $bank -PathType Leaf)) {
        $out.WriteLine("MISSING English bank: $bank")
    } else {
        $bankInfo = Get-Item -LiteralPath $bank
        $bankHash = (Get-FileHash -LiteralPath $bank -Algorithm SHA256).Hash
        $out.WriteLine("English bank: $bank")
        $out.WriteLine(('Bank bytes: {0}; SHA-256: {1}' -f $bankInfo.Length,$bankHash))
        $out.WriteLine(('Matches earlier clone-probe bank hash: {0}' -f ($bankHash -eq $oldCloneBankHash)))
        if ($bankInfo.Length -le 1048576) {
            [byte[]]$b = [IO.File]::ReadAllBytes($bank)
            $magic = if ($b.Length -ge 4) { [Text.Encoding]::ASCII.GetString($b, 0, 4) } else { '<short>' }
            $out.WriteLine("Bank magic: $magic")
            $out.WriteLine('Hex prefix (up to 128 bytes); this does not decode or validate strings:')
            for ($i = 0; $i -lt [Math]::Min($b.Length, 128); $i += 16) {
                $out.WriteLine(('{0:X4}: {1}' -f $i,(Hex $b $i ([Math]::Min(16, $b.Length - $i)))))
            }
        } else { $out.WriteLine('Bank too large to dump; prefix omitted.') }
    }
    $out.WriteLine('')
    $out.WriteLine('Manifest requests group 2 index 0: Lucky Armor')
    $out.WriteLine('Manifest requests group 3 index 0: Experimental armor that increases luck.')
    $out.WriteLine('The bank was not decoded. Hash, existence and magic do not prove requested strings or runtime resolution.')
    $out.WriteLine('English only; no other language banks are included.')
    $out.WriteLine('No check here proves package registration, conflict absence, shop behavior, character masks, or save safety.')
} finally { $out.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Upload the report and identify the enabled loader entry. Do not launch yet.'
