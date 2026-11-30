param(
    [switch]$Inspect,
    [string]$PackageDir = '',
    [string]$SpeedBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-speed-test.ps1'),
    [string]$OriginalBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-prototype.ps1')
)

$ErrorActionPreference = 'Stop'

# Keep all three scripts together, or provide explicit paths for both builders.
# Run from the game root. The base table and existing builders are never edited.
foreach ($path in @($SpeedBuilder, $OriginalBuilder)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required builder not found: $path"
    }
}
if (-not $Inspect -and $PackageDir) { throw '-PackageDir is only used with -Inspect.' }
if ($Inspect -and -not $PackageDir) { throw 'Supply -PackageDir for the exact generated HoDGameMod_NN folder.' }

$speedPath = (Resolve-Path -LiteralPath $SpeedBuilder).ProviderPath
$originalPath = (Resolve-Path -LiteralPath $OriginalBuilder).ProviderPath
$builder = [IO.File]::ReadAllText($speedPath)
function Replace-Checked([string]$InputText, [string]$Old, [string]$New, [int]$Count = 1) {
    $found = [regex]::Matches($InputText, [regex]::Escape($Old)).Count
    if ($found -ne $Count) {
        throw "Speed builder does not match the expected version: found $found occurrences instead of $Count for: $Old. No derived builder was run."
    }
    return $InputText.Replace($Old, $New)
}

# Change the one recipe value and the independently constructed expected bytes.
# The meaning of 100 and any resulting movement multiplier remain unverified.
$builder = Replace-Checked $builder '[48, "u16", 60], [58, "u16", 99]' '[48, "u16", 100], [58, "u16", 99]'
$builder = Replace-Checked $builder '$expected[64] = 0; $expected[65] = 60' '$expected[64] = 0; $expected[65] = 100'
$builder = Replace-Checked $builder 'Expected file +0x22: 00 01; +0x24: 00 00 0F FF; +0x40: 00 3C.' 'Expected file +0x22: 00 01; +0x24: 00 00 0F FF; +0x40: 00 64.'

# Distinct loader identity, archive, title and report. All test variants target
# the same item index: enable exactly one of them, regardless of conflict checks.
$builder = Replace-Checked $builder '"id": "lucky-armor-speed-test"' '"id": "lucky-armor-speed-100-test"'
$builder = Replace-Checked $builder 'Lucky Armor - Speed Effect Test' 'Lucky Armor - Speed 100 Test'
$builder = Replace-Checked $builder 'Lucky Armor speed effect test package' 'Lucky Armor speed 100 test package'
$builder = Replace-Checked $builder '"conflicts": ["lucky-armor-prototype", "lucky-armor-nathan-test", "lucky-clone-builder-probe", "lucky-builder-probe"]' '"conflicts": ["lucky-armor-prototype", "lucky-armor-nathan-test", "lucky-armor-speed-test", "lucky-clone-builder-probe", "lucky-builder-probe"]'
$builder = Replace-Checked $builder 'lucky-armor-speed-test-{0}.hodmod' 'lucky-armor-speed-100-test-{0}.hodmod'
$builder = Replace-Checked $builder 'lucky-armor-speed-test-inspect-{0}.txt' 'lucky-armor-speed-100-test-inspect-{0}.txt'
$builder = Replace-Checked $builder 'Lucky Armor speed test: static output inspection; NOT runtime or save-safety validation' 'Lucky Armor speed 100 test: static output inspection; NOT runtime or save-safety validation'
$builder = Replace-Checked $builder 'EXPERIMENTAL. Disable the Nathan test, original prototype and both probes. Import and apply this test without starting the game.' 'EXPERIMENTAL. Disable the speed-60 test, Nathan test, original prototype and both probes. Import and apply this test without starting the game.'

$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$tempBuilder = Join-Path $research ('.lucky-speed-100-wrapper-{0}.ps1' -f [guid]::NewGuid().ToString('N'))
try {
    [IO.File]::WriteAllText($tempBuilder, $builder, [Text.UTF8Encoding]::new($false))
    if ($Inspect) {
        & $tempBuilder -Inspect -PackageDir $PackageDir -OriginalBuilder $originalPath
    } else {
        & $tempBuilder -OriginalBuilder $originalPath
    }
} finally {
    if (Test-Path -LiteralPath $tempBuilder -PathType Leaf) {
        Remove-Item -LiteralPath $tempBuilder -Force
    }
}
