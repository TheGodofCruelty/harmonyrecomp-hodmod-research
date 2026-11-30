param(
    [string]$ContentRoot = 'C:\Users\TheGodofCruelty\Documents\harmonyrecomp',
    [string]$DlcRoot = '.\.setup\package\src\assets\dlc',
    [int]$Index = 250
)

$ErrorActionPreference = 'Stop'
if ($Index -lt 0 -or $Index -gt 65535) { throw 'Index must be between 0 and 65535.' }

function Read-U32BE([byte[]]$Data, [int]$Offset) {
    if ($Offset -lt 0 -or $Offset + 4 -gt $Data.Length) { throw 'u32 outside file' }
    return [uint32](([uint64]$Data[$Offset] * 16777216) + ([uint64]$Data[$Offset+1] * 65536) + ([uint64]$Data[$Offset+2] * 256) + [uint64]$Data[$Offset+3])
}
function Hex([byte[]]$Data, [int]$Offset, [int]$Count) {
    if ($Count -le 0 -or $Offset -lt 0 -or $Offset + $Count -gt $Data.Length) { return '[out of bounds]' }
    return (($Data[$Offset..($Offset+$Count-1)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}
function Dump-Bank([string]$Path, [System.IO.StreamWriter]$Out) {
    $item = Get-Item -LiteralPath $Path
    $Out.WriteLine(('English bank: {0}; bytes={1}' -f $item.FullName, $item.Length))
    if ($item.Length -gt 1048576) { $Out.WriteLine('  Bank over 1 MiB; skipped.'); return }
    [byte[]]$data = [IO.File]::ReadAllBytes($item.FullName)
    $Out.WriteLine(('  SHA-256: {0}' -f (Get-FileHash -LiteralPath $item.FullName -Algorithm SHA256).Hash))
    $limit = [Math]::Min($data.Length, 512)
    $Out.WriteLine(('  Hex prefix: {0} of {1} bytes (complete if equal)' -f $limit, $data.Length))
    for ($i = 0; $i -lt $limit; $i += 16) {
        $Out.WriteLine(('  {0:X4}: {1}' -f $i, (Hex $data $i ([Math]::Min(16, $limit-$i)))))
    }
}

$roots = @(
    [pscustomobject]@{ Label = 'Official source DLC'; Path = $DlcRoot },
    [pscustomobject]@{ Label = 'Configured content (may contain stale/disabled packages)'; Path = $ContentRoot }
)
$outputDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('lucky-index-text-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$out = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $out.WriteLine('Lucky Set: loose armor ranges and package text comparison')
    $out.WriteLine(('Candidate index: {0}' -f $Index))
    $out.WriteLine('Read-only: examines matching loose guard tables and sibling English text banks only.')
    $out.WriteLine('Does not inspect archives, overlays, loader activation, runtime registration or save capacity.')
    $out.WriteLine('Content may include stale or disabled generated packages. A probe match is expected if still present.')
    $out.WriteLine('File paths may contain your Windows username.')
    $out.WriteLine('')
    foreach ($root in $roots) {
        $out.WriteLine(('=== {0} ===' -f $root.Label))
        if (-not (Test-Path -LiteralPath $root.Path -PathType Container)) {
            $out.WriteLine(('MISSING ROOT: {0}' -f $root.Path)); $out.WriteLine(''); continue
        }
        $resolved = (Resolve-Path -LiteralPath $root.Path).ProviderPath
        $out.WriteLine(('Root: {0}' -f $resolved))
        $scanErrors = @()
        $files = @(Get-ChildItem -LiteralPath $resolved -Recurse -File -Filter 'guardset*.dat' -ErrorAction SilentlyContinue -ErrorVariable +scanErrors | Sort-Object FullName)
        $out.WriteLine(('Matching loose guard tables: {0}; enumeration errors: {1}' -f $files.Count, $scanErrors.Count))
        foreach ($err in $scanErrors) { $out.WriteLine(('  SCAN ERROR: {0}' -f $err.ToString())) }
        foreach ($file in $files) {
            $out.WriteLine(('--- {0} ---' -f $file.FullName))
            try {
                if ($file.Length -lt 20 -or $file.Length -gt 1048576) { $out.WriteLine(('Skipped unexpected length {0}' -f $file.Length)); continue }
                [byte[]]$data = [IO.File]::ReadAllBytes($file.FullName)
                if ([Text.Encoding]::ASCII.GetString($data, 0, 4) -ne 'GURD') { $out.WriteLine('Not GURD; skipped.'); continue }
                $version = Read-U32BE $data 4
                $count = Read-U32BE $data 8
                $first = Read-U32BE $data 12
                $expected = [uint64]20 + [uint64]$count * 78
                $last = if ($count -gt 0) { [uint64]$first + [uint64]$count - 1 } else { 'none' }
                $contains = $count -gt 0 -and [uint64]$Index -ge $first -and [uint64]$Index -le $last
                $isProbe = $data.Length -ge 24 -and (Hex $data 16 8) -eq '11 22 33 44 55 66 77 88'
                $out.WriteLine(('SHA-256: {0}' -f (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash))
                $out.WriteLine(('Version={0}; first={1}; count={2}; last={3}; bytes={4}; expected={5}; length-match={6}; includes-index={7}; probe-marker={8}' -f $version,$first,$count,$last,$data.Length,$expected,($data.Length -eq $expected),$contains,$isProbe))
                if ($version -eq 1 -and $count -le 10000 -and $expected -eq $data.Length) {
                    $rows = [Math]::Min([int]$count, 5)
                    for ($n = 0; $n -lt $rows; $n++) {
                        $p = 20 + $n * 78
                        $out.WriteLine(('  candidate row {0} index={1} +0..15: {2}' -f $n,([uint64]$first+$n),(Hex $data $p 16)))
                    }
                    if ($count -gt $rows) { $out.WriteLine(('  Remaining rows omitted: {0}' -f ($count-$rows))) }
                } else { $out.WriteLine('  Unexpected layout; row details skipped.') }
                $dataDir = Split-Path -Parent (Split-Path -Parent $file.FullName)
                $textDir = Join-Path $dataDir 'text'
                if (Test-Path -LiteralPath $textDir -PathType Container) {
                    $banks = @(Get-ChildItem -LiteralPath $textDir -File -Filter 'textres*_en.txrc' -ErrorAction Stop)
                    if ($banks.Count -eq 0) { $out.WriteLine('No sibling English bank found.') }
                    foreach ($bank in $banks) { Dump-Bank $bank.FullName $out }
                } else { $out.WriteLine('No sibling data/text directory.') }
            } catch { $out.WriteLine(('FILE ERROR: {0}' -f $_.ToString())) }
            $out.WriteLine('')
        }
    }
    $base = Join-Path (Get-Location).ProviderPath 'assets\data\player\guardset.dat'
    if (Test-Path -LiteralPath $base -PathType Leaf) {
        $out.WriteLine(('Base guardset SHA-256: {0}' -f (Get-FileHash -LiteralPath $base -Algorithm SHA256).Hash))
    } else { $out.WriteLine(('Base guardset not found at {0}' -f $base)) }
} finally { $out.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Do not launch with the diagnostic probe enabled.'
