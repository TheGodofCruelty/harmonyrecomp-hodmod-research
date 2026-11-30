param(
    [string]$Source = (Join-Path (Get-Location).ProviderPath '.setup\package\src\generated\default'),
    [int]$MaxCallersPerTarget = 20
)
$ErrorActionPreference = 'Stop'
if ($MaxCallersPerTarget -lt 1 -or $MaxCallersPerTarget -gt 100) { throw 'MaxCallersPerTarget must be 1..100.' }
if (-not (Test-Path -LiteralPath $Source -PathType Container)) { throw "Generated source directory not found: $Source" }
$files = @(Get-ChildItem -LiteralPath $Source -File -Filter 'harmonyrecomp_recomp.*.cpp' | Sort-Object Name)
if ($files.Count -eq 0) { throw "No generated C++ source files found in: $Source" }
$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$report = Join-Path $research ('armor-text-id-callers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$out = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $out.WriteLine('Read-only armor text-ID investigation; static code is not proof of runtime behavior.')
    $out.WriteLine("Source: $Source")
    $out.WriteLine(('Files: {0}; maximum displayed caller contexts per target: {1}' -f $files.Count, $MaxCallersPerTarget))
    $out.WriteLine('Call-site contexts may omit surrounding control flow. Indirect calls are not included.')
    $defs = @('sub_823C8C40', 'sub_8246D8E8', 'sub_8246D740')
    $targets = @('sub_823C8D50', 'sub_823C90C0')
    $defCounts = @{}; $callCounts = @{}
    foreach ($name in $defs) { $defCounts[$name] = 0 }
    foreach ($name in $targets) { $callCounts[$name] = 0 }
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        for ($i = 0; $i -lt $lines.Length; $i++) {
            foreach ($name in $defs) {
                if ($lines[$i] -match ('^\s*DEFINE_REX_FUNC\(' + [regex]::Escape($name) + '\)\s*\{')) {
                    $defCounts[$name]++
                    $out.WriteLine("`n=== Definition $name : $($file.Name):$($i + 1) ===")
                    $end = $i; $cap = [Math]::Min($lines.Length - 1, $i + 4000)
                    while ($end -lt $cap -and ($end -eq $i -or $lines[$end] -notmatch '^\}')) { $end++ }
                    for ($j = $i; $j -le $end; $j++) { $out.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($lines[$end] -notmatch '^\}') { $out.WriteLine('WARNING: definition incomplete or exceeded 4000 lines.') }
                }
            }
            foreach ($name in $targets) {
                if ($lines[$i] -match ('\b' + [regex]::Escape($name) + '\s*\(ctx,\s*base\)\s*;')) {
                    $callCounts[$name]++
                    if ($callCounts[$name] -le $MaxCallersPerTarget) {
                        $out.WriteLine("`n=== Direct caller $name : $($file.Name):$($i + 1) ===")
                        $start = [Math]::Max(0, $i - 20); $end = [Math]::Min($lines.Length - 1, $i + 24)
                        for ($j = $start; $j -le $end; $j++) { $out.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    }
                }
            }
        }
    }
    $out.WriteLine("`n=== Counts ===")
    foreach ($name in $defs) { $out.WriteLine(('Definitions {0}: {1}' -f $name, $defCounts[$name])) }
    foreach ($name in $targets) { $out.WriteLine(('Direct calls {0}: {1}; contexts shown: {2}' -f $name, $callCounts[$name], [Math]::Min($callCounts[$name], $MaxCallersPerTarget))) }
} finally { $out.Dispose() }
Write-Host "Report saved: $report"
Write-Host 'No game files or saves were modified. Review the report for local paths before sharing.'
