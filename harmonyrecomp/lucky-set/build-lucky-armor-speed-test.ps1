param(
    [switch]$Inspect,
    [string]$PackageDir = '',
    [string]$OriginalBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-prototype.ps1')
)

$ErrorActionPreference = 'Stop'

# Derive from the original without modifying it. Keep this file and the original
# builder together, or supply -OriginalBuilder. Run from the game root.
if (-not (Test-Path -LiteralPath $OriginalBuilder -PathType Leaf)) {
    throw "Original builder not found: $OriginalBuilder. Place build-lucky-armor-prototype.ps1 beside this script or supply -OriginalBuilder."
}
if (-not $Inspect -and $PackageDir) { throw '-PackageDir is only used with -Inspect.' }
if ($Inspect -and -not $PackageDir) { throw 'Supply -PackageDir for the exact generated HoDGameMod_NN folder.' }

$builder = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $OriginalBuilder).ProviderPath)
function Replace-Checked([string]$InputText, [string]$Old, [string]$New, [int]$Count = 1) {
    $found = [regex]::Matches($InputText, [regex]::Escape($Old)).Count
    if ($found -ne $Count) {
        throw "Original builder does not match the expected version: found $found occurrences instead of $Count for: $Old. No derived builder was run."
    }
    return $InputText.Replace($Old, $New)
}

# Single-row layout: recipe +18 => runtime row +14 / file +0x22;
# recipe +48 => runtime row +44 / file +0x40; recipe +20 is the mask.
# Match the source values before requesting the edits. 60 is a hypothesis,
# not a proven percentage or a claim that the candidate row is Sonic Boots.
$builder = Replace-Checked $builder '[8, "u32", 153], [58, "u16", 7]' '[8, "u32", 153], [18, "u16", 0], [20, "u32", 2047], [48, "u16", 0], [58, "u16", 7]'
$builder = Replace-Checked $builder '[8, "u32", 0], [58, "u16", 99]' '[8, "u32", 0], [18, "u16", 1], [20, "u32", 4095], [48, "u16", 60], [58, "u16", 99]'

# The original inspector constructs the expected table independently of the
# recipe. Update its full 98-byte expectation, including the Nathan mask.
$expectedEdits = @'
$expected[34] = 0; $expected[35] = 1
$expected[36] = 0; $expected[37] = 0; $expected[38] = 15; $expected[39] = 255
$expected[64] = 0; $expected[65] = 60
$expected[74] = 0; $expected[75] = 99
'@
$builder = Replace-Checked $builder '$expected[74] = 0; $expected[75] = 99' $expectedEdits.TrimEnd()

# This variant and earlier tests target the same item index. Activate only one.
$builder = Replace-Checked $builder '"id": "lucky-armor-prototype"' '"id": "lucky-armor-speed-test"' 2
$builder = Replace-Checked $builder 'Lucky Armor - Experimental Prototype' 'Lucky Armor - Speed Effect Test'
$builder = Replace-Checked $builder 'Lucky Armor experimental package' 'Lucky Armor speed effect test package'
$builder = Replace-Checked $builder '"conflicts": ["lucky-clone-builder-probe", "lucky-builder-probe"]' '"conflicts": ["lucky-armor-prototype", "lucky-armor-nathan-test", "lucky-clone-builder-probe", "lucky-builder-probe"]'
$builder = Replace-Checked $builder 'lucky-armor-prototype-{0}.hodmod' 'lucky-armor-speed-test-{0}.hodmod'
$builder = Replace-Checked $builder 'lucky-armor-prototype-inspect-{0}.txt' 'lucky-armor-speed-test-inspect-{0}.txt'
$builder = Replace-Checked $builder 'Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation' 'Lucky Armor speed test: static output inspection; NOT runtime or save-safety validation'
$builder = Replace-Checked $builder 'The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.' 'Expected file +0x22: 00 01; +0x24: 00 00 0F FF; +0x40: 00 3C. Byte match does not prove active package identity or speed behavior.'
$builder = Replace-Checked $builder 'EXPERIMENTAL. Disable both old probes, import this package and apply/install without starting the game.' 'EXPERIMENTAL. Disable the Nathan test, original prototype and both probes. Import and apply this test without starting the game.'

$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$tempBuilder = Join-Path $research ('.lucky-speed-derived-{0}.ps1' -f [guid]::NewGuid().ToString('N'))
try {
    [IO.File]::WriteAllText($tempBuilder, $builder, [Text.UTF8Encoding]::new($false))
    if ($Inspect) {
        & $tempBuilder -Inspect -PackageDir $PackageDir
    } else {
        & $tempBuilder
    }
} finally {
    if (Test-Path -LiteralPath $tempBuilder -PathType Leaf) {
        Remove-Item -LiteralPath $tempBuilder -Force
    }
}
