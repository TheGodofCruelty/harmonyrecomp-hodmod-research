param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-object-factory-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$targets = @('sub_824457B8', 'sub_82656568')
$definitions = @{}
$calls = @{}
$shown = @{}
foreach ($target in $targets) { $definitions[$target] = 0; $calls[$target] = 0; $shown[$target] = 0 }
$maxDefinitionLines = 8000
$maxContextsPerTarget = 12
$radius = 30

try {
    $writer.WriteLine('READ-ONLY BOOT OBJECT FACTORY TRACE')
    $writer.WriteLine('Only this timestamped Research report is written. Game files, saves, packages, archives and settings are not modified.')
    $writer.WriteLine('Source paths can reveal your Windows username. Generated code is static evidence, not runtime observation.')
    $writer.WriteLine('Prior scan: sub_824457B8 stores an indirect-call result at r31+2340 after calling sub_82656568.')
    $writer.WriteLine('Same field offset does not prove object identity. The factory result, vtable slot +332 and movement behavior remain unresolved.')
    $writer.WriteLine('Full definitions are bounded; direct caller contexts may cross function boundaries. Indirect calls and nonstandard source forms may be missed.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                foreach ($target in $targets) {
                    if ($current -ieq $target) {
                        $definitions[$target]++
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                        if ($end -ge $lines.Length) {
                            $writer.WriteLine("WARNING: $target definition does not close in $($file.Name).")
                            $end = $lines.Length - 1
                        }
                        $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                        $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                        for ($j = $i; $j -le $last; $j++) {
                            $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                        }
                        if ($last -lt $end) { $writer.WriteLine("WARNING: Definition capped at $maxDefinitionLines lines.") }
                    }
                }
            }
            foreach ($target in $targets) {
                if ($line -match ('\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)')) {
                    $calls[$target]++
                    if ($shown[$target] -lt $maxContextsPerTarget) {
                        $shown[$target]++
                        $lo = [Math]::Max(0, $i - $radius)
                        $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                        $writer.WriteLine("`n=== DIRECT CALL $target in $current $($file.Name):$($i + 1) ===")
                        for ($j = $lo; $j -le $hi; $j++) {
                            $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                        }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("${target}: definitions=$($definitions[$target]); direct calls=$($calls[$target]); contexts printed=$($shown[$target]); cap=$maxContextsPerTarget")
        if ($definitions[$target] -ne 1) { $writer.WriteLine('WARNING: Expected one definition; verify source layout and build.') }
        if ($calls[$target] -gt $maxContextsPerTarget) { $writer.WriteLine('WARNING: Direct caller contexts were capped.') }
    }
    $writer.WriteLine('Trace registers and branches manually. This report alone does not prove the vtable target or any speed formula.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'
