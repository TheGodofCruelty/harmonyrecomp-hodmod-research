param(
    [string]$GuardFile = '.\assets\data\player\guardset.dat',
    [string]$DlcRoot = '.\.setup\package\src\assets\dlc',
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$outDir = Join-Path $root 'Research'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
function U16([byte[]]$b, [int]$p) { return ([int]$b[$p] * 256 + [int]$b[$p + 1]) }
function U32([byte[]]$b, [int]$p) {
    return [uint32](([uint64]$b[$p] * 16777216) + ([uint64]$b[$p + 1] * 65536) + ([uint64]$b[$p + 2] * 256) + $b[$p + 3])
}
$base = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
if (-not (Test-Path -LiteralPath $base -PathType Leaf)) { throw 'Base guard file not found.' }
$hash = (Get-FileHash -LiteralPath $base -Algorithm SHA256).Hash
$inputs = [System.Collections.Generic.List[object]]::new()
$inputs.Add([pscustomobject]@{ Kind='BASE'; Path=$base })
$enumErrors = @()
if (Test-Path -LiteralPath $DlcRoot -PathType Container) {
    $dlc = @(Get-ChildItem -LiteralPath $DlcRoot -Filter 'guardset_dlc*.dat' -File -Recurse -ErrorAction SilentlyContinue -ErrorVariable +enumErrors | Sort-Object FullName)
    foreach ($f in $dlc) { $inputs.Add([pscustomobject]@{ Kind='DLC'; Path=$f.FullName }) }
} else { $dlc = @() }
$rows = [System.Collections.Generic.List[object]]::new()
$diagnostics = [System.Collections.Generic.List[string]]::new()
foreach ($inputFile in $inputs) {
    try {
        $f = Get-Item -LiteralPath $inputFile.Path
        if ($f.Length -lt 20 -or $f.Length -gt 1048576) { throw 'Unexpected file size' }
        [byte[]]$b = [IO.File]::ReadAllBytes($inputFile.Path)
        if ([Text.Encoding]::ASCII.GetString($b,0,4) -ne 'GURD') { throw 'Not a GURD file' }
        $version = U32 $b 4; $count = U32 $b 8; $first = U32 $b 12
        if ($version -ne 1 -or $count -gt 10000 -or (20 + [uint64]$count * 78) -ne $b.Length) { throw 'Unexpected layout' }
        $diagnostics.Add(('{0}: {1} first={2} count={3} SHA256={4}' -f $inputFile.Kind,$inputFile.Path,$first,$count,(Get-FileHash -LiteralPath $inputFile.Path -Algorithm SHA256).Hash))
        for ($i=0; $i -lt $count; $i++) {
            $p = 20 + $i * 78
            $v = U16 $b ($p + 44)
            if ($v -in @(20,40,50,60,100)) {
                $rows.Add([pscustomobject]@{ Source=$inputFile.Kind; Path=$inputFile.Path; Index=([uint64]$first+$i); Ordinal=$i; Offset=$p; Category=(U16 $b ($p+12)); Value=$v; Word46=(U16 $b ($p+46)); Word48=(U16 $b ($p+48)); Word50=(U16 $b ($p+50)); Word52=(U16 $b ($p+52)); Word54=(U16 $b ($p+54)); Word56=(U16 $b ($p+56)); Word58=(U16 $b ($p+58)); Word60=(U16 $b ($p+60)); Hex=(($b[$p..($p+77)] | ForEach-Object { $_.ToString('X2') }) -join ' ') })
            }
        }
    } catch {
        $diagnostics.Add(('ERROR {0}: {1}' -f $inputFile.Path,$_.Exception.Message))
        if ($inputFile.Kind -eq 'BASE') { throw }
    }
}
$srcFiles = @()
if (Test-Path -LiteralPath $SourceDir -PathType Container) {
    $srcFiles = @(Get-ChildItem -LiteralPath $SourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File | Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
}
$candidates = [System.Collections.Generic.List[object]]::new()
$incomplete = 0; $totalFunctions = 0
foreach ($file in $srcFiles) {
    $lines = [IO.File]::ReadAllLines($file.FullName)
    for ($i=0; $i -lt $lines.Length; $i++) {
        if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') { continue }
        $name = $Matches[1]; $start = $i; $end = $i+1; $totalFunctions++
        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end-$start) -lt 10000) { $end++ }
        if ($end -ge $lines.Length -or ($end-$start) -ge 10000) { $incomplete++; continue }
        $body = $lines[$start..$end] -join "`n"
        # Heuristic only: absolute loads and different pointer representations can be unrelated or missed.
        $load = [regex]::Matches($body, '(?im)^\s*//\s*(?:lhz|lha|lwz)\s+r\d+\s*,\s*(?:44|0x2c)\s*\(r\d+\)')
        if ($load.Count -gt 0) {
            $helper = $body -match '\bsub_8246D8E8\s*\(\s*ctx\s*,\s*base\s*\)'
            $stride = $body -match '(?im)//\s*li\s+r\d+\s*,\s*78\b'
            if ($helper -or $stride) {
                $score = 0; if ($helper) { $score += 2 }; if ($stride) { $score++ }
                $candidates.Add([pscustomobject]@{ Name=$name; File=$file.Name; Start=($start+1); End=($end+1); Score=$score; Helper=$helper; Stride=$stride; Lines=$lines[$start..$end] })
            }
        }
        $i=$end
    }
}
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-speed-word-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream,[Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY BOOT SPEED-WORD HYPOTHESIS REPORT')
    $writer.WriteLine('No game files, saves, archives, packages or mod settings are modified. Paths may reveal the Windows username.')
    $writer.WriteLine(('Base matches recorded clean SHA256: {0}' -f ($hash -eq $expectedHash)))
    $writer.WriteLine('Candidate +44 is a 16-bit big-endian word under the 20-byte runtime-row interpretation. It is NOT a proven speed field.')
    $writer.WriteLine('Values 20,40,50,60,100 are hypotheses from reported percentage increases, not verified multipliers. Names, IDs, stat labels and meaning of category are not established by this scan.')
    $writer.WriteLine('Nonmatching items, other encodings, mod packages and archives are not covered. Correlation is not proof; other effects may share values.')
    $writer.WriteLine("`n=== INPUTS ===")
    foreach ($line in $diagnostics) { $writer.WriteLine($line) }
    foreach ($err in $enumErrors) { $writer.WriteLine(('DLC enumeration error: {0}' -f $err)) }
    if ($dlc.Count -eq 0) { $writer.WriteLine('WARNING: no DLC tables found') }
    $writer.WriteLine("`n=== ROWS WITH CANDIDATE WORD 20/40/50/60/100 ===")
    foreach ($r in ($rows | Sort-Object Value,Index,Path)) {
        $writer.WriteLine(('+44={0} {1} index?={2} ordinal={3} file+0x{4:X} category=0x{5:X4} source={6}' -f $r.Value,$r.Source,$r.Index,$r.Ordinal,$r.Offset,$r.Category,$r.Path))
        $writer.WriteLine(('  raw words +46..+60: {0},{1},{2},{3},{4},{5},{6},{7}' -f $r.Word46,$r.Word48,$r.Word50,$r.Word52,$r.Word54,$r.Word56,$r.Word58,$r.Word60))
        $writer.WriteLine(('  {0}' -f $r.Hex))
    }
    $writer.WriteLine("`n=== GENERATED CODE HEURISTIC ===")
    $writer.WriteLine(('Source files: {0}; functions seen: {1}; incomplete or oversized: {2}; candidate functions: {3}' -f $srcFiles.Count,$totalFunctions,$incomplete,$candidates.Count))
    $writer.WriteLine('Search: a PPC lhz/lha/lwz at decimal displacement 44 (or 0x2c), plus direct armor lookup helper OR immediate stride 78 in same function. Includes false positives and misses indirect, indexed and differently expressed accesses. Row offset and pointer origin may differ.')
    if ($srcFiles.Count -eq 0) { $writer.WriteLine('WARNING: No numbered generated source files found; code search not performed.') }
    foreach ($c in ($candidates | Sort-Object -Property @{Expression='Score';Descending=$true},Name | Select-Object -First 30)) {
        $writer.WriteLine(('=== {0} {1}:{2}-{3} score={4} helper={5} stride={6} ===' -f $c.Name,$c.File,$c.Start,$c.End,$c.Score,$c.Helper,$c.Stride))
        for ($j=0; $j -lt $c.Lines.Count; $j++) { $writer.WriteLine(('{0}: {1}' -f ($c.Start+$j),$c.Lines[$j])) }
    }
    if ($candidates.Count -gt 30) { $writer.WriteLine('WARNING: candidate output capped at 30; count above includes all matches.') }
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Matching rows: $($rows.Count); generated source files: $($srcFiles.Count); code candidates: $($candidates.Count)"
Write-Host 'Upload the report. Only the Research report was written.'
