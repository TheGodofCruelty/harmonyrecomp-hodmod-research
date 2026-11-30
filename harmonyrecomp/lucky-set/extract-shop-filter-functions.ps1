$ErrorActionPreference = 'Stop'

$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
$targets = @(
    'sub_823CA840'
    'sub_823C96C8'
    'sub_823C8D50'
    'sub_824380B8'
    'sub_8243B540'
    'sub_8243B5A0'
)

if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated source files found in: $sourceDir" }
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
$output = Join-Path $outputDir ('shop-filter-functions-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$found = @{}
$writer = [System.IO.StreamWriter]::new($output, $false, [System.Text.Encoding]::UTF8)
try {
    $writer.WriteLine('Read-only candidate shop-filter function definitions')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Function purpose and runtime paths are not yet confirmed.')
    $writer.WriteLine('')

    foreach ($file in $files) {
        $lineNumber = 0
        $active = $false
        $activeName = $null
        foreach ($line in [System.IO.File]::ReadLines($file.FullName)) {
            $lineNumber++
            if (-not $active -and $line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $name = $Matches[1]
                if ($targets -contains $name) {
                    $active = $true
                    $activeName = $name
                    if (-not $found.ContainsKey($name)) { $found[$name] = 0 }
                    $found[$name]++
                    $writer.WriteLine("=== $name : $($file.Name):$lineNumber ===")
                }
            }
            if ($active) {
                $writer.WriteLine("${lineNumber}: $line")
                if ($line -match '^\}') {
                    $writer.WriteLine('')
                    $active = $false
                    $activeName = $null
                }
            }
        }
        if ($active) { $writer.WriteLine("[WARNING: $activeName did not end before EOF in $($file.Name).]") }
    }
    $writer.WriteLine("Files scanned: $($files.Count)")
    foreach ($name in $targets) {
        $count = if ($found.ContainsKey($name)) { $found[$name] } else { 0 }
        $writer.WriteLine("$name definitions found: $count")
    }
}
finally { $writer.Dispose() }

Write-Host "Report saved to: $output"
foreach ($name in $targets) {
    $count = if ($found.ContainsKey($name)) { $found[$name] } else { 0 }
    Write-Host "${name}: $count definition(s)"
}
