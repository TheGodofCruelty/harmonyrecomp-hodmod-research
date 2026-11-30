param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$specs = @(
    @{
        RelativePath = 'default\harmonyrecomp_recomp.1.cpp'
        ExpectedHash = 'C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128'
        Targets = @('sub_82242F18', 'sub_82243248')
    },
    @{
        RelativePath = 'default\harmonyrecomp_recomp.20.cpp'
        ExpectedHash = 'C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81'
        Targets = @('sub_82452ED0')
    }
)

# Fail before creating a report if either source no longer matches the earlier trace.
foreach ($spec in $specs) {
    $path = Join-Path $root $spec.RelativePath
    $actual = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    Write-Host "Source SHA-256 $actual : $path"
    if ($actual -ne $spec.ExpectedHash) {
        throw "Source hash changed; no report created: $path"
    }
}

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soma-index-10-14-functions-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$counts = @{}
foreach ($spec in $specs) { foreach ($target in $spec.Targets) { $counts[$target] = 0 } }
$warnings = 0
$maxLines = 12000
try {
    $writer.WriteLine('READ-ONLY TRACE: COMPLETE INDEX-10 AND INDEX-14 CALLERS AND WRAPPER')
    $writer.WriteLine('Writes only this new report under Research. No game, save, mod, source or SDK files are modified.')
    $writer.WriteLine('Local paths may reveal personal information. This is static source, not observed execution.')
    $writer.WriteLine('The wrapper may return a constant instead of dispatching +340. Receiver identity and live dispatch remain unproven.')
    $writer.WriteLine('No item identity, drop formula, patch safety, or source-to-native-binary equivalence is established.')
    $writer.WriteLine("Generated root: $root; maximum lines per definition: $maxLines")

    foreach ($spec in $specs) {
        $path = Join-Path $root $spec.RelativePath
        $before = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($path)
        $after = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE $($spec.RelativePath) ===")
        $writer.WriteLine("Expected SHA-256: $($spec.ExpectedHash)")
        $writer.WriteLine("Before read: $before; after read: $after")
        if ($before -ne $spec.ExpectedHash -or $after -ne $spec.ExpectedHash) {
            $warnings++
            $writer.WriteLine('WARNING: source changed since preflight or during read; contexts are not verified.')
        }
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') { continue }
            $name = $Matches[1]
            if ($spec.Targets -notcontains $name) { continue }
            $counts[$name]++
            $end = $i + 1
            while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
            if ($end -ge $lines.Length) {
                $warnings++
                $writer.WriteLine("WARNING: no function-closing line found for $name")
                $end = $lines.Length - 1
            }
            $last = [Math]::Min($end, $i + $maxLines - 1)
            $writer.WriteLine("`n=== DEFINITION $name lines $($i + 1)-$($end + 1) ===")
            for ($j = $i; $j -le $last; $j++) {
                $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
            }
            if ($last -lt $end) {
                $warnings++
                $writer.WriteLine("WARNING: definition truncated at $maxLines lines.")
            }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($name in @('sub_82242F18', 'sub_82243248', 'sub_82452ED0')) {
        $writer.WriteLine("$name definitions: $($counts[$name])")
        if ($counts[$name] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected exactly one definition of $name in the specified file.")
        }
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
$reportHash = (Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $reportHash"
Write-Host "Warnings: $warnings"
Write-Host 'Static source extraction only. Share the report for analysis.'
