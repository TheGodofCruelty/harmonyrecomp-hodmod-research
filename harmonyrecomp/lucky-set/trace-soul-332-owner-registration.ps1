param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Missing default generated source directory: $defaultDir"
}

$expected = @{
    'harmonyrecomp_recomp.20.cpp' = 'C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Hash mismatch for ${name}: $hash; no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$targets = @('sub_825BEAE8', 'sub_825BD588', 'sub_8245DF78')
$counts = @{}
foreach ($target in $targets) { $counts[$target] = 0 }
$maxDefinitionLines = 8000
$maxStoreDefinitions = 40
$storeDefinitions = 0
$storeCount = 0
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-332-owner-registration-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE +332 OWNER REGISTRATION')
    $writer.WriteLine('Only this unique report is written under Research. No game, save, mod, source, SDK or settings files are modified; no process is launched.')
    $writer.WriteLine('Local paths can reveal personal information. Static source is not proof of runtime identity, dispatch, module selection, binary correspondence or soul behavior.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Other modules and file formats are not scanned.')
    $writer.WriteLine('Prints selected helper definitions and definitions containing PPC-comment stw/stwu at displacement +2504. Such stores may concern unrelated objects; indexed/computed writes and other forms are missed.')
    $writer.WriteLine("Definitions capped at $maxDefinitionLines lines; at most $maxStoreDefinitions store-bearing definitions are printed. Every matching store is summarized even after the cap.")
    $writer.WriteLine("Source directory: $defaultDir; numbered files: $($files.Count)")
    $writer.WriteLine("Selected definitions: $($targets -join ', ')")

    foreach ($file in $files) {
        $beforeHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $afterHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $beforeHash ===")
        if ($beforeHash -ne $afterHash -or ($expected.ContainsKey($file.Name) -and $afterHash -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or after preflight; after=$afterHash; provenance uncertain.")
        }
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') { continue }
            $function = $Matches[1]
            $end = $i + 1
            while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
            if ($end -ge $lines.Length) {
                $warnings++
                $writer.WriteLine("WARNING: missing function closing line in $($file.Name) for $function; remaining file skipped.")
                break
            }
            $selected = $counts.ContainsKey($function)
            if ($selected) { $counts[$function]++ }
            $storeLines = @()
            for ($j = $i; $j -le $end; $j++) {
                if ($lines[$j] -match '^\s*//\s+stw(?:u)?\s+r\d+\s*,\s*2504\s*\(\s*r\d+\s*\)') {
                    $storeCount++
                    $storeLines += $j
                    $writer.WriteLine(('STORE +2504 default/{0}:{1} function={2} {3}' -f $file.Name, ($j + 1), $function, $lines[$j].Trim()))
                }
            }
            $printStore = $false
            if ($storeLines.Count -gt 0) {
                $storeDefinitions++
                $printStore = $storeDefinitions -le $maxStoreDefinitions
            }
            if ($selected -or $printStore) {
                $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                $writer.WriteLine("--- DEFINITION $function default/$($file.Name):$($i + 1)-$($end + 1) ---")
                for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at line cap.') }
            }
            $i = $end
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($counts[$target])")
        if ($counts[$target] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $target in scan scope.") }
    }
    $writer.WriteLine("PPC-comment +2504 stores: $storeCount; store-bearing definitions: $storeDefinitions; definition cap: $maxStoreDefinitions")
    if ($storeDefinitions -gt $maxStoreDefinitions) { $warnings++; $writer.WriteLine('WARNING: store-bearing definition cap reached; store summaries remain listed.') }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Matching displacements and apparent handle relationships require manual provenance and control-flow analysis; no live receiver or vtable was observed.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'
