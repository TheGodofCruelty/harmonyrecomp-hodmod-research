param(
    [Parameter(Mandatory = $true)]
    [string]$GuardFile
)

$ErrorActionPreference = 'Stop'
$inputPath = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
[byte[]]$data = [System.IO.File]::ReadAllBytes($inputPath)

function Read-U32BE([byte[]]$bytes, [int]$offset) {
    return [uint32](([uint64]$bytes[$offset] * 16777216) +
        ([uint64]$bytes[$offset + 1] * 65536) +
        ([uint64]$bytes[$offset + 2] * 256) + $bytes[$offset + 3])
}

if ($data.Length -lt 20 -or [System.Text.Encoding]::ASCII.GetString($data, 0, 4) -ne 'GURD') {
    throw 'The input is not a valid-looking GURD file.'
}
$version = Read-U32BE $data 4
$count = Read-U32BE $data 8
$first = Read-U32BE $data 12
$recordSize = 78
if ($count -gt 10000 -or (16 + [long]$count * $recordSize + 4) -ne $data.Length) {
    throw "Unexpected table length/count: $($data.Length) bytes, $count rows. No report written."
}

$patterns = @(
    @{ Name = 'Three 7s'; Need = @{ 7 = 4 }; Evidence = 'DEF/HP/MP/LCK: four +7 values' },
    @{ Name = 'Sonic Boots'; Need = @{ 5 = 3; 1 = 2 }; Evidence = 'DEF/HP/MP +5; STR/INT +1' },
    @{ Name = 'Ebisu Raiment'; Need = @{ 10 = 3; 5 = 1; 1 = 1 }; Evidence = 'three resistances +10; LCK +5; DEF +1' },
    @{ Name = 'Thief Ring'; Need = @{ 10 = 1 }; Evidence = 'LCK +10 (broad filter)' }
)
$rows = @()
for ($ordinal = 0; $ordinal -lt $count; $ordinal++) {
    $start = 16 + $ordinal * $recordSize
    $values = @{}
    $parts = for ($offset = 0; $offset -lt $recordSize; $offset += 2) {
        $value = ([int]$data[$start + $offset] * 256) + $data[$start + $offset + 1]
        if (-not $values.ContainsKey($value)) { $values[$value] = 0 }
        $values[$value]++
        '{0:X2}:{1:X4}' -f $offset, $value
    }
    $rows += [pscustomobject]@{
        Ordinal = $ordinal
        FileOffset = $start
        WordAt4 = Read-U32BE $data ($start + 4)
        Values = $values
        Words = $parts -join ' '
    }
}

$report = [System.Collections.Generic.List[string]]::new()
$report.Add('READ-ONLY GUARDSET CANDIDATE SCAN')
$report.Add("Input: $inputPath")
$report.Add("SHA-256: $((Get-FileHash -LiteralPath $inputPath -Algorithm SHA256).Hash)")
$report.Add(('Version: {0}; count: {1}; header first: {2}; record size: {3}' -f $version, $count, $first, $recordSize))
$report.Add('All offsets are hexadecimal. Words are aligned big-endian 16-bit values.')
$report.Add('Matches are hypotheses only: unrelated fields can produce false positives.')
$report.Add('A missing match does not disprove an item: field encoding may differ.')
$report.Add('Ordinal, header first + ordinal, and the word at +04 are not verified item IDs.')
$report.Add('')
foreach ($pattern in $patterns) {
    $matches = @($rows | Where-Object {
        $row = $_
        $ok = $true
        foreach ($entry in $pattern.Need.GetEnumerator()) {
            if (-not $row.Values.ContainsKey([int]$entry.Key) -or $row.Values[[int]$entry.Key] -lt $entry.Value) {
                $ok = $false
                break
            }
        }
        $ok
    })
    $report.Add(('=== {0}: {1} candidates ===' -f $pattern.Name, $matches.Count))
    $report.Add(('Pattern: {0}' -f $pattern.Evidence))
    foreach ($row in $matches) {
        $report.Add(('Ordinal {0}; file offset 0x{1:X}; word +04 = 0x{2:X8}' -f $row.Ordinal, $row.FileOffset, $row.WordAt4))
        $report.Add(('  {0}' -f $row.Words))
    }
    $report.Add('')
}

$outputPath = Join-Path (Get-Location).ProviderPath 'guard-candidates.txt'
if (Test-Path -LiteralPath $outputPath) {
    throw "Output already exists: $outputPath. Move or rename it before running again."
}
$stream = [System.IO.File]::Open($outputPath, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write)
try {
    $writer = [System.IO.StreamWriter]::new($stream, [System.Text.UTF8Encoding]::new($false))
    try { foreach ($line in $report) { $writer.WriteLine($line) } }
    finally { $writer.Dispose() }
}
finally { $stream.Dispose() }
Write-Host "Report saved to: $outputPath"
