param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory not found: $SourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-accumulator-readers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))

# Caps bound report size, not scan coverage. Earlier source files can fill a cap.
$limits = @{ Definition = 1; Caller = 80; Direct = 180; Alias = 120 }
$counts = @{ Definition = 0; Caller = 0; Direct = 0; Alias = 0 }
$printed = @{ Definition = 0; Caller = 0; Direct = 0; Alias = 0 }
$functionName = '<outside detected function>'
$inFunction = $false
$unclosed = 0

function Write-Context {
    param([string]$Title, [string[]]$Lines, [int]$At, [int]$Radius, [string]$FileName)
    $lo = [Math]::Max(0, $At - $Radius)
    $hi = [Math]::Min($Lines.Length - 1, $At + $Radius)
    $writer.WriteLine("`n=== $Title $FileName`:$($At + 1) (lines $($lo + 1)-$($hi + 1)) ===")
    for ($k = $lo; $k -le $hi; $k++) {
        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $Lines[$k]))
    }
}

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT ACCUMULATOR READER TRACE')
    $writer.WriteLine('Only this new timestamped report is written. Game files, saves, packages, archives and settings are not modified.')
    $writer.WriteLine('Paths can reveal your Windows username. Generated code is static evidence, not a runtime measurement.')
    $writer.WriteLine('Prior selector-1 branch: argument 5 of sub_8245E2B0 is copied to r28; r11=r28+96; selector branch accesses r11+28 (total +124).')
    $writer.WriteLine('Searches direct PPC comment loads at displacement 124 and nearby +96 alias / +28 load patterns, plus callers of sub_8245DF78.')
    $writer.WriteLine('Same displacement does NOT prove object identity; aliases may be stale or unrelated. Other offsets, indirect/indexed accesses, long-distance aliases, nonstandard comments and dynamic calls can be missed.')
    $writer.WriteLine('Contexts may cross function boundaries. Results are capped per section and ordered by source file; all matching lines are counted.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $functionName = '<outside detected function>'
        $inFunction = $false
        # For an alias, only a matching addi within the current detected function
        # and previous 160 source lines is considered. No register liveness is inferred.
        $aliasAt = @{}
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($inFunction) { $unclosed++ }
                $functionName = $Matches[1]
                $inFunction = $true
                $aliasAt = @{}
                if ($functionName -ieq 'sub_8245DF78') {
                    $counts.Definition++
                    if ($printed.Definition -lt $limits.Definition) {
                        $printed.Definition++
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}') { $end++ }
                        if ($end -ge $lines.Length) { $end = $lines.Length - 1 }
                        $writer.WriteLine("`n=== DISPATCHER DEFINITION $functionName $($file.Name):$($i + 1)-$($end + 1) ===")
                        for ($k = $i; $k -le $end; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
                    }
                }
            }
            if ($line -match '\bsub_8245DF78\s*\(\s*ctx\s*,\s*base\s*\)') {
                $counts.Caller++
                if ($printed.Caller -lt $limits.Caller) {
                    $printed.Caller++
                    Write-Context "DISPATCHER CALL in $functionName" $lines $i 60 $file.Name
                }
            }
            if ($line -match '^\s*//\s+addi\s+(r\d+)\s*,\s*r\d+\s*,\s*(?:96|0x60)\s*$') {
                $aliasAt[$Matches[1].ToLowerInvariant()] = $i
            }
            # PPC comments are matched, not their companion C++ load lines, to avoid duplicates.
            if ($line -match '^\s*//\s+(?:lfs|lfsu|lfd|lfdu|lwz|lwzu|lhz|lha|lbz)\s+[^,]+,\s*(?:124|0x7c)\s*\(\s*r\d+\s*\)') {
                $counts.Direct++
                if ($printed.Direct -lt $limits.Direct) {
                    $printed.Direct++
                    Write-Context "DIRECT +124 LOAD CANDIDATE in $functionName" $lines $i 22 $file.Name
                }
            }
            if ($line -match '^\s*//\s+(?:lfs|lfsu|lfd|lfdu|lwz|lwzu|lhz|lha|lbz)\s+[^,]+,\s*(?:28|0x1c)\s*\(\s*(r\d+)\s*\)') {
                $baseReg = $Matches[1].ToLowerInvariant()
                if ($aliasAt.ContainsKey($baseReg) -and ($i - $aliasAt[$baseReg]) -le 160) {
                    $counts.Alias++
                    if ($printed.Alias -lt $limits.Alias) {
                        $printed.Alias++
                        $radius = [Math]::Max(22, $i - $aliasAt[$baseReg] + 4)
                        Write-Context "POSSIBLE +96/+28 ALIAS in $functionName; addi line $($aliasAt[$baseReg] + 1)" $lines $i $radius $file.Name
                    }
                }
            }
            if ($inFunction -and $line -match '^\}\s*$') {
                $inFunction = $false
                $functionName = '<outside detected function>'
                $aliasAt = @{}
            }
        }
        if ($inFunction) { $unclosed++ }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($kind in @('Definition', 'Caller', 'Direct', 'Alias')) {
        $writer.WriteLine("$kind matches: $($counts[$kind]); printed: $($printed[$kind]); cap: $($limits[$kind])")
        if ($counts[$kind] -gt $limits[$kind]) {
            $writer.WriteLine("WARNING: $kind output capped; later matches were counted but their contexts were not printed.")
        }
    }
    $writer.WriteLine("Possibly incomplete/unclosed detected functions: $unclosed")
    if ($counts.Definition -eq 0) { $writer.WriteLine('WARNING: dispatcher definition not found; verify generated source build and directory.') }
    if ($counts.Caller -eq 0) { $writer.WriteLine('WARNING: no direct dispatcher calls found; indirect calls are not covered.') }
    $writer.WriteLine('Negative results do not rule out consumers. Verify pointer provenance, call arguments and any scaling before drawing conclusions.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Dispatcher definitions: $($counts.Definition); callers: $($counts.Caller); direct +124 loads: $($counts.Direct); possible aliases: $($counts.Alias)"
Write-Host 'Upload the report. Only the Research report was written.'
