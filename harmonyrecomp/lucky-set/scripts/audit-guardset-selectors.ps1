# Read-only candidate selector audit. Run from the game-root PowerShell directory.
# Reads the loose base table and source DLC tables; writes only a fresh report under Research.
# It does not inspect loaded memory, enabled mods, all DLC locations, archives, or game code.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
[void][IO.Directory]::CreateDirectory($research)
$report = Join-Path $research ('guardset-selector-audit-' + [guid]::NewGuid().ToString('N') + '.txt')
$baseFile = Join-Path $root 'assets\data\player\guardset.dat'
$dlcRoot = Join-Path $root '.setup\package\src\assets\dlc'
$log = [Collections.Generic.List[string]]::new()

function Read-U32BE([byte[]]$bytes, [int]$offset) {
    if ($offset -lt 0 -or $offset + 4 -gt $bytes.Length) { throw 'u32 read out of range' }
    return [uint64]$bytes[$offset] * 16777216 + [uint64]$bytes[$offset+1] * 65536 + [uint64]$bytes[$offset+2] * 256 + [uint64]$bytes[$offset+3]
}
function Read-U16BE([byte[]]$bytes, [int]$offset) {
    if ($offset -lt 0 -or $offset + 2 -gt $bytes.Length) { throw 'u16 read out of range' }
    return [int]$bytes[$offset] * 256 + [int]$bytes[$offset+1]
}
function Hash-Bytes([byte[]]$bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return [BitConverter]::ToString($sha.ComputeHash($bytes)).Replace('-', '') }
    finally { $sha.Dispose() }
}
function Inspect-Table([string]$path, [string]$kind) {
    $log.Add('')
    $log.Add(('=== {0}: {1} ===' -f $kind, $path))
    try {
        $item = Get-Item -LiteralPath $path -ErrorAction Stop
        if ($item.PSIsContainer -or $item.Length -gt 16777216) { throw 'Not a file or larger than 16 MiB; skipped.' }
        $before = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
        [byte[]]$bytes = [IO.File]::ReadAllBytes($path)
        $memoryHash = Hash-Bytes $bytes
        $after = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
        $log.Add(('Bytes={0}; SHA-256 before={1}; memory={2}; after={3}' -f $bytes.Length, $before, $memoryHash, $after))
        if ($before -ne $memoryHash -or $memoryHash -ne $after) { throw 'File changed during reading; no rows interpreted.' }
        if ($bytes.Length -lt 20 -or [Text.Encoding]::ASCII.GetString($bytes, 0, 4) -cne 'GURD') { throw 'Not a minimum-length GURD file.' }
        $version = Read-U32BE $bytes 4
        $count = Read-U32BE $bytes 8
        $first = Read-U32BE $bytes 12
        $expected = [uint64]20 + [uint64]78 * $count
        $log.Add(('Version={0}; count={1}; first={2}; expected bytes={3}; matches={4}' -f $version, $count, $first, $expected, ($expected -eq $bytes.Length)))
        if ($version -ne 1 -or $count -gt 5000 -or $expected -ne $bytes.Length) { throw 'Unexpected or oversized layout; no rows interpreted.' }
        $histogram = @{}
        $details = [Collections.Generic.List[string]]::new()
        for ($i = 0; $i -lt $count; $i++) {
            $pos = 20 + 78 * $i
            $selector = Read-U16BE $bytes ($pos + 14)
            $magnitude = Read-U16BE $bytes ($pos + 44)
            if ($magnitude -ge 32768) { $magnitude -= 65536 }
            if (-not $histogram.ContainsKey($selector)) { $histogram[$selector] = 0 }
            $histogram[$selector]++
            if ($selector -ne 0) {
                $details.Add(('{0} | {1} | 0x{2:X} | {3} | {4}' -f $i, ([uint64]$first + $i), $pos, $selector, $magnitude))
            }
        }
        $log.Add('Selector histogram: selector | row count')
        foreach ($key in @($histogram.Keys | Sort-Object)) { $log.Add(('{0} | {1}' -f $key, $histogram[$key])) }
        $log.Add('Nonzero selector rows: ordinal | candidate global index | file row offset | selector | signed +44')
        if ($details.Count -eq 0) { $log.Add('(none)') }
        else { foreach ($detail in $details) { $log.Add($detail) } }
    } catch { $log.Add('SKIPPED/ERROR: ' + $_.Exception.Message) }
}

$log.Add('READ-ONLY GUARDSET SELECTOR AUDIT')
$log.Add('UTC: ' + [DateTime]::UtcNow.ToString('o'))
$log.Add('Game root: ' + $root)
$log.Add('Only loose base and source DLC paths below are inspected; source DLC copies are not proof of installed or loaded DLC.')
$log.Add('Rows use candidate file offset 20 + 78 * ordinal; +14 is BE u16 selector, +44 is BE signed i16.')
$log.Add('This is a candidate interpretation, not proof of loaded pointers, effects, free selectors, compatibility, or runtime behavior.')
$log.Add('No live-process read, mod inventory, overlay inspection, archive inspection, build, or game launch.')
try {
    Inspect-Table $baseFile 'Loose base'
    if (Test-Path -LiteralPath $dlcRoot -PathType Container) {
        try {
            $files = @(Get-ChildItem -LiteralPath $dlcRoot -Recurse -File -Filter 'guardset_dlc*.dat' -ErrorAction Stop | Sort-Object FullName)
            $log.Add('')
            $log.Add(('Source DLC tables found: {0}' -f $files.Count))
            if ($files.Count -gt 64) { $log.Add('More than 64 source DLC files; DLC row audit skipped.') }
            else { foreach ($file in $files) { Inspect-Table $file.FullName 'Source DLC copy' } }
        } catch { $log.Add('Source DLC enumeration failed or incomplete: ' + $_.Exception.Message) }
    } else { $log.Add('Source DLC directory not found: ' + $dlcRoot) }
} catch { $log.Add('AUDIT ERROR: ' + $_.Exception.Message) }
finally {
    [IO.File]::WriteAllLines($report, [string[]]$log, [Text.UTF8Encoding]::new($false))
    Write-Host ('Report: ' + $report)
    Write-Host ('Report SHA-256: ' + (Get-FileHash -LiteralPath $report -Algorithm SHA256).Hash)
    Write-Host 'Read-only audit finished. Skipped files and limitations are listed in the report.'
}
