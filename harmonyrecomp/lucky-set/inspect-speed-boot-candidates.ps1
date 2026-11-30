param(
    [string]$GuardFile = '.\assets\data\player\guardset.dat',
    [string]$DlcRoot = '.\.setup\package\src\assets\dlc'
)

$ErrorActionPreference = 'Stop'
$expectedBaseHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$recordSize = 78
$gameRoot = (Get-Location).ProviderPath

function Read-U16BE([byte[]]$Bytes, [int]$Offset) {
    return ([int]$Bytes[$Offset] * 256) + [int]$Bytes[$Offset + 1]
}
function Read-U32BE([byte[]]$Bytes, [int]$Offset) {
    return [uint32](([uint64]$Bytes[$Offset] * 16777216) +
        ([uint64]$Bytes[$Offset + 1] * 65536) +
        ([uint64]$Bytes[$Offset + 2] * 256) + [uint64]$Bytes[$Offset + 3])
}
function Hex-Row([byte[]]$Bytes, [int]$Offset) {
    return (($Bytes[$Offset..($Offset + 77)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}

$basePath = (Resolve-Path -LiteralPath $GuardFile -ErrorAction Stop).ProviderPath
$baseItem = Get-Item -LiteralPath $basePath
if ($baseItem.PSIsContainer) { throw "GuardFile is not a file: $basePath" }
$baseHash = (Get-FileHash -LiteralPath $basePath -Algorithm SHA256).Hash

$inputs = [System.Collections.Generic.List[object]]::new()
$inputs.Add([pscustomobject]@{ Kind = 'BASE'; Path = $basePath })
$scanErrors = @()
if (Test-Path -LiteralPath $DlcRoot -PathType Container) {
    $dlcFiles = @(Get-ChildItem -LiteralPath $DlcRoot -Recurse -File -Filter 'guardset_dlc*.dat' -ErrorAction SilentlyContinue -ErrorVariable +scanErrors | Sort-Object FullName)
    foreach ($file in $dlcFiles) {
        $inputs.Add([pscustomobject]@{ Kind = 'OFFICIAL SOURCE DLC'; Path = $file.FullName })
    }
} else {
    $dlcFiles = @()
}

$rows = [System.Collections.Generic.List[object]]::new()
$tableInfo = [System.Collections.Generic.List[string]]::new()
foreach ($inputFile in $inputs) {
    try {
        $item = Get-Item -LiteralPath $inputFile.Path
        if ($item.Length -lt 20 -or $item.Length -gt 1048576) {
            throw "Unexpected file size: $($item.Length)"
        }
        [byte[]]$bytes = [IO.File]::ReadAllBytes($inputFile.Path)
        if ([Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') { throw 'Missing GURD signature' }
        $version = Read-U32BE $bytes 4
        $count = Read-U32BE $bytes 8
        $first = Read-U32BE $bytes 12
        $expectedLength = [uint64]20 + ([uint64]$count * $recordSize)
        if ($version -ne 1 -or $count -gt 10000 -or $expectedLength -ne $bytes.Length) {
            throw "Unexpected layout: version=$version count=$count bytes=$($bytes.Length) expected=$expectedLength"
        }
        $hash = (Get-FileHash -LiteralPath $inputFile.Path -Algorithm SHA256).Hash
        $tableInfo.Add(('{0}: {1} | SHA-256={2} | first={3} count={4} bytes={5}' -f $inputFile.Kind, $inputFile.Path, $hash, $first, $count, $bytes.Length))
        for ($ordinal = 0; $ordinal -lt $count; $ordinal++) {
            # 20-byte runtime-row interpretation, supported for the prototype;
            # individual stat field meanings, other than LCK, remain hypotheses.
            $p = 20 + ($ordinal * $recordSize)
            $str = Read-U16BE $bytes ($p + 46)
            $con = Read-U16BE $bytes ($p + 48)
            $intelligence = Read-U16BE $bytes ($p + 50)
            $mnd = Read-U16BE $bytes ($p + 52)
            $lck = Read-U16BE $bytes ($p + 54)
            $hp = Read-U16BE $bytes ($p + 56)
            $mp = Read-U16BE $bytes ($p + 58)
            $def = Read-U16BE $bytes ($p + 60)
            $score = 0
            if ($str -eq 1) { $score++ }
            if ($con -eq 0) { $score++ }
            if ($intelligence -eq 1) { $score++ }
            if ($mnd -eq 0) { $score++ }
            if ($lck -eq 0) { $score++ }
            if ($hp -eq 5) { $score++ }
            if ($mp -eq 5) { $score++ }
            if ($def -eq 5) { $score++ }
            $rows.Add([pscustomobject]@{
                Source = $inputFile.Kind
                Path = $inputFile.Path
                Ordinal = $ordinal
                GlobalIndexCandidate = ([uint64]$first + [uint64]$ordinal)
                Offset = $p
                NameWord = (Read-U32BE $bytes $p)
                DescriptionWord = (Read-U32BE $bytes ($p + 4))
                CategoryWord = (Read-U16BE $bytes ($p + 12))
                Mask = (Read-U32BE $bytes ($p + 16))
                STR = $str; CON = $con; INT = $intelligence; MND = $mnd
                LCK = $lck; HP = $hp; MP = $mp; DEF = $def
                Score = $score
                Hex = (Hex-Row $bytes $p)
            })
        }
    } catch {
        $tableInfo.Add(('ERROR [{0}] {1}: {2}' -f $inputFile.Kind, $inputFile.Path, $_.Exception.Message))
        if ($inputFile.Kind -eq 'BASE') { throw }
    }
}

$outputDir = Join-Path $gameRoot 'Research'
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('speed-boot-candidates-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY SPEED BOOT CANDIDATE REPORT')
    $writer.WriteLine('Inputs: base guard table and loose official source DLC guard tables only.')
    $writer.WriteLine('No game files, saves, archives, packages, or mod settings are changed.')
    $writer.WriteLine('Paths in this report may include your Windows username.')
    $writer.WriteLine(('Base SHA-256 matches recorded clean hash: {0}' -f ($baseHash -eq $expectedBaseHash)))
    if ($baseHash -ne $expectedBaseHash) {
        $writer.WriteLine('WARNING: base differs from recorded clean hash. Results describe the current file, not necessarily vanilla. Do not restore or modify files based on this report alone.')
    }
    $writer.WriteLine('Runtime row interpretation: file offset 20 + ordinal * 78; candidate global index = first + ordinal.')
    $writer.WriteLine('A global index is not necessarily the item ID used in movement code. Name/description words are not decoded.')
    $writer.WriteLine('Category values, stat offsets, and the row interpretation must not be treated as universal or individually confirmed.')
    $writer.WriteLine('In the tested Three 7s row, +54 is confirmed LCK; other stat labels below are hypotheses based on comparisons.')
    $writer.WriteLine('Stat words are unsigned raw big-endian values; negative bonuses or other encodings may not match the ranking.')
    $writer.WriteLine('Sonic screenshot fingerprint: STR +1, CON 0, INT +1, MND 0, LCK 0, HP +5, MP +5, DEF +5.')
    $writer.WriteLine('Score is the number of these eight hypothesized words that match; a score of 8 does not identify an item or prove speed.')
    $writer.WriteLine('No category filter is applied. A zero/partial match does not exclude an item or an alternate layout.')
    $writer.WriteLine('Reported speed tiers: default 1.0; Mercury 1.2; Retro 1.4; Winged/Fuma 1.5; Sonic 1.6. Not independently verified here.')
    $writer.WriteLine('This is not a runtime capture, a movement-code trace, or an exhaustive scan of mod packages or archives.')
    $writer.WriteLine('')
    $writer.WriteLine('=== INPUT TABLES ===')
    foreach ($line in $tableInfo) { $writer.WriteLine($line) }
    if ($dlcFiles.Count -eq 0) { $writer.WriteLine("No official source DLC tables found under: $DlcRoot") }
    foreach ($err in $scanErrors) { $writer.WriteLine(('DLC enumeration error: {0}' -f $err.ToString())) }
    $writer.WriteLine(('Rows successfully scanned: {0}' -f $rows.Count))
    $writer.WriteLine('')
    $writer.WriteLine('=== TOP SONIC STAT CANDIDATES (up to 30; includes ties only if within limit) ===')
    $ranked = @($rows | Sort-Object -Property @{ Expression = 'Score'; Descending = $true }, @{ Expression = 'GlobalIndexCandidate'; Descending = $false }, @{ Expression = 'Path'; Descending = $false } | Select-Object -First 30)
    foreach ($row in $ranked) {
        $writer.WriteLine(('[{0}/8] {1} index?={2} ordinal={3} file+0x{4:X} category=0x{5:X4} mask=0x{6:X8}' -f $row.Score, $row.Source, $row.GlobalIndexCandidate, $row.Ordinal, $row.Offset, $row.CategoryWord, $row.Mask))
        $writer.WriteLine(('  Source: {0}' -f $row.Path))
        $writer.WriteLine(('  STR={0} CON={1} INT={2} MND={3} LCK={4} HP={5} MP={6} DEF={7}' -f $row.STR, $row.CON, $row.INT, $row.MND, $row.LCK, $row.HP, $row.MP, $row.DEF))
        $writer.WriteLine(('  name-word=0x{0:X8} description-word=0x{1:X8}' -f $row.NameWord, $row.DescriptionWord))
        $writer.WriteLine(('  row: {0}' -f $row.Hex))
    }
    $writer.WriteLine('')
    $writer.WriteLine('=== ALL VALID ROWS (raw bytes for subsequent comparison) ===')
    foreach ($row in $rows) {
        $writer.WriteLine(('{0} | {1} | index?={2} ordinal={3} offset=0x{4:X} category=0x{5:X4} mask=0x{6:X8} score={7}/8' -f $row.Source, $row.Path, $row.GlobalIndexCandidate, $row.Ordinal, $row.Offset, $row.CategoryWord, $row.Mask, $row.Score))
        $writer.WriteLine(('  {0}' -f $row.Hex))
    }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Base matches recorded clean hash: $($baseHash -eq $expectedBaseHash)"
Write-Host "Rows scanned: $($rows.Count); official source DLC tables found: $($dlcFiles.Count)"
Write-Host 'Please upload the report. No game files or saves were modified.'
