$ErrorActionPreference = 'Stop'
$root = Join-Path (Get-Location).Path '.setup\package\src\generated'
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Generated source directory not found: $root. Run from the game directory." }
$outDir = Join-Path (Get-Location).Path 'Research'
New-Item -ItemType Directory -Path $outDir -Force | Out-Null
$out = Join-Path $outDir ('player-module-mapping-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff') + '.txt')
$modules = @('dllalucard','dllaxearmor','dllcharlotte','dlljonathan','dllshanoa','dllsoma','dllsimon','dllfuma','dlljulius','dllrichter','dllmaria','dllyoko','dllnathan')
$writer = [System.IO.StreamWriter]::new($out, $false, [System.Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY PLAYER MODULE MAPPING INVENTORY')
    $writer.WriteLine('Writes only this report. No game assets, saves, packages or settings are modified.')
    $writer.WriteLine('Paths may reveal your Windows username. Static clues are not runtime vtable or module identity proof.')
    $writer.WriteLine('Only files directly in each named module folder are inventoried; nested files are not scanned.')
    $writer.WriteLine("Generated root: $root")
    foreach ($module in $modules) {
        $dir = Join-Path $root $module
        $writer.WriteLine("`n=== MODULE $module ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) { $writer.WriteLine('Directory missing; not scanned.'); continue }
        $files = @(Get-ChildItem -LiteralPath $dir -File | Sort-Object Name)
        $writer.WriteLine("Direct files: $($files.Count)")
        foreach ($f in $files) { $writer.WriteLine(('{0} ({1} bytes)' -f $f.Name, $f.Length)) }
        $metadata = @($files | Where-Object { $_.Name -notmatch '^harmonyrecomp_recomp\.\d+\.cpp$' -and $_.Extension -match '^\.(cpp|h|hpp|c|txt|map|json|toml|def)$' })
        foreach ($f in $metadata) {
            $writer.WriteLine("`n--- Metadata: $($f.Name) ---")
            if ($f.Length -gt 10485760) { $writer.WriteLine('Skipped: file exceeds 10 MiB.'); continue }
            $lines = @(Get-Content -LiteralPath $f.FullName)
            $writer.WriteLine("Lines: $($lines.Count); first 100 lines:")
            for ($i = 0; $i -lt [Math]::Min(100, $lines.Count); $i++) { $writer.WriteLine(('{0}: {1}' -f ($i + 1), $lines[$i])) }
            if ($lines.Count -gt 100) {
                $hits = 0
                for ($i = 100; $i -lt $lines.Count; $i++) {
                    if ($lines[$i] -match '(?i)ordinal|export|function.*map|guest.*address|entry.?point') {
                        $hits++
                        if ($hits -le 60) { $writer.WriteLine(('MATCH {0}: {1}' -f ($i + 1), $lines[$i])) }
                    }
                }
                $writer.WriteLine("Additional matching lines: $hits; printed at most 60.")
            }
        }
        if ($metadata.Count -eq 0) { $writer.WriteLine('No selected text metadata files found directly in this directory.') }
    }
    $registry = Join-Path $root 'default\module_registry.cpp'
    $writer.WriteLine("`n=== REGISTRY PLAYER REFERENCES ===")
    if (Test-Path -LiteralPath $registry -PathType Leaf) {
        $lines = @(Get-Content -LiteralPath $registry)
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match '(?i)dll(alucard|axearmor|charlotte|jonathan|shanoa|soma|simon|fuma|julius|richter|maria|yoko|nathan)') {
                for ($j = [Math]::Max(0, $i - 1); $j -le [Math]::Min($lines.Count - 1, $i + 2); $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
            }
        }
    } else { $writer.WriteLine('Registry file missing.') }
    $writer.WriteLine("`n=== LIMITATIONS ===")
    $writer.WriteLine('Does not parse XEX binaries, dump game memory, resolve exports, prove slot +332, or establish a speed formula.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $out"
