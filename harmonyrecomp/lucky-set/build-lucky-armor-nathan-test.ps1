param(
    [switch]$Inspect,
    [string]$PackageDir = '',
    [string]$OriginalBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-prototype.ps1')
)

$ErrorActionPreference = 'Stop'

# Keep the original prototype unchanged. This wrapper derives a temporary builder
# from the original, verifies all expected source snippets, and runs it. Both
# scripts must be in the same folder unless -OriginalBuilder is supplied.
if (-not (Test-Path -LiteralPath $OriginalBuilder -PathType Leaf)) {
    throw "Original builder not found: $OriginalBuilder. Place build-lucky-armor-prototype.ps1 next to this script, or provide -OriginalBuilder."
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

# For a one-row table, recipe +20 maps to runtime row +16 / file +0x24.
# Check the cloned source mask before setting the added Nathan bit.
$builder = Replace-Checked $builder '[8, "u32", 153], [58, "u16", 7]' '[8, "u32", 153], [20, "u32", 2047], [58, "u16", 7]'
$builder = Replace-Checked $builder '[8, "u32", 0], [58, "u16", 99]' '[8, "u32", 0], [20, "u32", 4095], [58, "u16", 99]'

# Independently constructed expected bytes used by -Inspect.
$builder = Replace-Checked $builder '$expected[74] = 0; $expected[75] = 99' '$expected[36] = 0; $expected[37] = 0; $expected[38] = 15; $expected[39] = 255
$expected[74] = 0; $expected[75] = 99'

# Separate mod identity and filenames. Never enable it alongside the original
# prototype or either probe: all target the same candidate index 250.
$builder = Replace-Checked $builder '"id": "lucky-armor-prototype"' '"id": "lucky-armor-nathan-test"' 2
$builder = Replace-Checked $builder 'Lucky Armor - Experimental Prototype' 'Lucky Armor - Nathan Eligibility Test'
$builder = Replace-Checked $builder 'Lucky Armor experimental package' 'Lucky Armor Nathan test package'
$builder = Replace-Checked $builder '"conflicts": ["lucky-clone-builder-probe", "lucky-builder-probe"]' '"conflicts": ["lucky-armor-prototype", "lucky-clone-builder-probe", "lucky-builder-probe"]'
$builder = Replace-Checked $builder 'lucky-armor-prototype-{0}.hodmod' 'lucky-armor-nathan-test-{0}.hodmod'
$builder = Replace-Checked $builder 'lucky-armor-prototype-inspect-{0}.txt' 'lucky-armor-nathan-test-inspect-{0}.txt'
$builder = Replace-Checked $builder 'Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation' 'Lucky Armor Nathan test: static output inspection; NOT runtime or save-safety validation'
$builder = Replace-Checked $builder 'The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.' 'Expected mask: 00 00 0F FF at file +0x24. This differs from the earlier prototype by one bit. Table bytes alone cannot prove active package identity.'
$builder = Replace-Checked $builder 'EXPERIMENTAL. Disable both old probes, import this package and apply/install without starting the game.' 'EXPERIMENTAL. Disable the original prototype and both probes; import this test and apply/install without starting the game.'

$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$tempBuilder = Join-Path $research ('.lucky-nathan-derived-{0}.ps1' -f [guid]::NewGuid().ToString('N'))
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
