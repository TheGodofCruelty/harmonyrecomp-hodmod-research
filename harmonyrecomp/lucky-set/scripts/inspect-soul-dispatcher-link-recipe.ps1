# Read the existing host executable's Ninja link recipe; never invoke Ninja.
# Run from the game root. Output and report are under .\Research only.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
[void][IO.Directory]::CreateDirectory($research)
$out = Join-Path $research ('soul-ability-link-recipe-' + [guid]::NewGuid().ToString('N') + '.txt')
$build = Join-Path $root '.setup\package\src\out\build\win-amd64-release'
$ninja = Join-Path $build 'build.ninja'
$rules = Join-Path $build 'CMakeFiles\rules.ninja'
$cache = Join-Path $build 'CMakeCache.txt'
$report = [Collections.Generic.List[string]]::new()
$report.Add('READ-ONLY SOUL ABILITY EXECUTABLE LINK RECIPE')
$report.Add('No Ninja invocation, compilation, linking, game launch, or intentional installation changes.')
$report.Add('Paths and environment variables can contain personal information.')
$report.Add('UTC: ' + [DateTime]::UtcNow.ToString('o'))
$report.Add('Game root: ' + $root)
$report.Add('Build directory: ' + $build)
$report.Add('')

function Add-Fingerprint([string]$Name, [string]$Path) {
    if (Test-Path -LiteralPath $Path -PathType Leaf) {
        $item = Get-Item -LiteralPath $Path
        $report.Add(('{0}: {1} bytes; SHA-256 {2}; {3}' -f $Name, $item.Length, (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash, $Path))
    } else {
        $report.Add(('{0}: NOT FOUND; {1}' -f $Name, $Path))
    }
}

try {
    $report.Add('=== INPUT FINGERPRINTS ===')
    Add-Fingerprint 'build.ninja' $ninja
    Add-Fingerprint 'rules.ninja' $rules
    Add-Fingerprint 'CMakeCache.txt' $cache
    Add-Fingerprint 'Installed executable' (Join-Path $root 'harmonyrecomp.exe')
    Add-Fingerprint 'Existing release executable' (Join-Path $build 'harmonyrecomp.exe')
    Add-Fingerprint 'Existing dispatcher object' (Join-Path $build 'CMakeFiles\harmonyrecomp.dir\generated\default\harmonyrecomp_recomp.21.cpp.obj')
    Add-Fingerprint 'Clang++' (Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe')
    Add-Fingerprint 'lld-link' (Join-Path $root '.setup\toolchain\llvm\bin\lld-link.exe')
    $report.Add('')

    $ruleNames = [Collections.Generic.List[string]]::new()
    $report.Add('=== COMPLETE HARMONYRECOMP.EXE LINK BLOCKS FROM build.ninja ===')
    if (Test-Path -LiteralPath $ninja -PathType Leaf) {
        $lines = [IO.File]::ReadAllLines($ninja)
        $count = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            # Handle optional extra outputs between harmonyrecomp.exe and the colon.
            if ($lines[$i] -match '(?i)^build\s+(?:\./)?harmonyrecomp\.exe(?:\s+[^:]*)?:\s*(\S+)') {
                $count++
                $name = $Matches[1]
                if (-not $ruleNames.Contains($name)) { $ruleNames.Add($name) }
                $report.Add('--- BEGIN LINK BLOCK ---')
                for ($j = $i; $j -lt $lines.Length -and $lines[$j].Trim().Length -gt 0; $j++) {
                    $report.Add($lines[$j])
                }
                $report.Add('--- END LINK BLOCK ---')
            }
        }
        $report.Add('Link blocks found: ' + $count)
    } else { $report.Add('build.ninja NOT FOUND') }
    $report.Add('')

    $report.Add('=== CORRESPONDING RULE DEFINITIONS FROM rules.ninja ===')
    if ((Test-Path -LiteralPath $rules -PathType Leaf) -and $ruleNames.Count -gt 0) {
        $lines = [IO.File]::ReadAllLines($rules)
        foreach ($name in $ruleNames) {
            $found = 0
            $pattern = '^rule\s+' + [regex]::Escape($name) + '\s*$'
            for ($i = 0; $i -lt $lines.Length; $i++) {
                if ($lines[$i] -match $pattern) {
                    $found++
                    $report.Add('--- BEGIN RULE ' + $name + ' ---')
                    for ($j = $i; $j -lt $lines.Length -and $lines[$j].Trim().Length -gt 0; $j++) {
                        $report.Add($lines[$j])
                    }
                    $report.Add('--- END RULE ---')
                }
            }
            $report.Add(('Rule {0}: {1} definition(s)' -f $name, $found))
        }
    } else { $report.Add('No matching rule name or rules file unavailable.') }
    $report.Add('')

    $report.Add('=== SELECTED CMAKE CACHE ENTRIES ===')
    if (Test-Path -LiteralPath $cache -PathType Leaf) {
        foreach ($line in [IO.File]::ReadAllLines($cache)) {
            if ($line -match '^(CMAKE_(CXX_COMPILER|LINKER|MAKE_PROGRAM|BUILD_TYPE|HOME_DIRECTORY|PREFIX_PATH|EXE_LINKER_FLAGS|CXX_STANDARD_LIBRARIES|MT|RC).*|REXSDK.*|rexglue_DIR):') {
                $report.Add($line)
            }
        }
    } else { $report.Add('CMakeCache.txt NOT FOUND') }
    $report.Add('')
    $report.Add('=== CURRENT SHELL LIBRARY ENVIRONMENT (not proof of original build environment) ===')
    foreach ($name in @('LIB', 'LIBPATH', 'INCLUDE', 'VCToolsInstallDir', 'WindowsSdkDir', 'WindowsSDKVersion')) {
        $value = [Environment]::GetEnvironmentVariable($name, 'Process')
        if ([string]::IsNullOrEmpty($value)) { $value = '(unset)' }
        $report.Add(('{0}={1}' -f $name, $value))
    }
} catch {
    $report.Add('')
    $report.Add('INSPECTION ERROR: ' + ($_ | Out-String).Trim())
} finally {
    [IO.File]::WriteAllLines($out, [string[]]$report, [Text.UTF8Encoding]::new($false))
    Write-Host ('Report: ' + $out)
    Write-Host ('Report SHA-256: ' + (Get-FileHash -LiteralPath $out -Algorithm SHA256).Hash)
    Write-Host 'Read-only inspection finished. No compiler, linker, Ninja, or game was launched.'
}
