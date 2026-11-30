param(
    [switch]$Inspect,
    [string]$PackageDir = '',
    [string]$OriginalBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-prototype.ps1')
)

$ErrorActionPreference = 'Stop'

# Run from the game root. Keep this script beside the original armor builder.
# Neither the source builder nor the base game table is modified.
if (-not (Test-Path -LiteralPath $OriginalBuilder -PathType Leaf)) {
    throw "Required armor builder not found: $OriginalBuilder"
}
if (-not $Inspect -and $PackageDir) { throw '-PackageDir is only used with -Inspect.' }
if ($Inspect -and -not $PackageDir) { throw 'Supply -PackageDir for the exact generated HoDGameMod_NN folder.' }
$originalPath = (Resolve-Path -LiteralPath $OriginalBuilder).ProviderPath
$builder = [IO.File]::ReadAllText($originalPath)

function Replace-Checked([string]$InputText, [string]$Old, [string]$New, [int]$Count = 1) {
    $found = [regex]::Matches($InputText, [regex]::Escape($Old)).Count
    if ($found -ne $Count) {
        throw "Original builder differs from expected: found $found occurrences instead of $Count for: $Old. No derived builder was run."
    }
    return $InputText.Replace($Old, $New)
}

# Separate candidate index 251: index conflicts, package registration and save
# limits remain unverified. Category 4 is based on the candidate Sonic Boots row,
# not a runtime-confirmed slot mapping. The clone retains Three 7s' other stats.
$builder = Replace-Checked $builder '0,0,0,1,0,0,0,250' '0,0,0,1,0,0,0,251'
$builder = Replace-Checked $builder '"first": 250, "last": 65746' '"first": 251, "last": 65746'
$builder = Replace-Checked $builder '[8, "u32", 153], [58, "u16", 7]' '[8, "u32", 153], [16, "u16", 2], [18, "u16", 0], [20, "u32", 2047], [48, "u16", 0], [58, "u16", 7]'
$builder = Replace-Checked $builder '[8, "u32", 0], [58, "u16", 99]' '[8, "u32", 0], [16, "u16", 4], [18, "u16", 1], [20, "u32", 4095], [48, "u16", 120], [58, "u16", 99]'

# Independent full-table expectation: file offsets are relative to the
# generated single-row table (20-byte runtime-row interpretation).
$expectedEdits = @'
$expected[32] = 0; $expected[33] = 4
$expected[34] = 0; $expected[35] = 1
$expected[36] = 0; $expected[37] = 0; $expected[38] = 15; $expected[39] = 255
$expected[64] = 0; $expected[65] = 120
$expected[74] = 0; $expected[75] = 99
'@
$builder = Replace-Checked $builder '$expected[74] = 0; $expected[75] = 99' $expectedEdits.TrimEnd()

# Keep a distinct identity and index from the armor. The probes remain
# conflicting; the armor may be enabled separately after both outputs are checked.
$builder = Replace-Checked $builder '"id": "lucky-armor-prototype"' '"id": "lucky-boots-test"' 2
$builder = Replace-Checked $builder 'Lucky Armor - Experimental Prototype' 'Lucky Boots - Experimental Test'
$builder = Replace-Checked $builder 'Lucky Armor experimental package' 'Lucky Boots experimental package'
$builder = Replace-Checked $builder 'Experimental new chest item. English only. Offline disposable-save testing only; runtime and save safety are unknown.' 'Experimental new boots. English only. Offline disposable-save testing only; slot, runtime behavior and save safety are unknown.'
$builder = Replace-Checked $builder 'lucky-armor-index-250' 'lucky-boots-index-251'
$builder = Replace-Checked $builder '"text": "Lucky Armor"' '"text": "Lucky Boots"'
$builder = Replace-Checked $builder '"text": "Experimental armor that increases luck."' '"text": "Experimental boots that increase luck and movement speed."'
$builder = Replace-Checked $builder 'lucky-armor-prototype-{0}.hodmod' 'lucky-boots-test-{0}.hodmod'
$builder = Replace-Checked $builder 'lucky-armor-prototype-inspect-{0}.txt' 'lucky-boots-test-inspect-{0}.txt'
$builder = Replace-Checked $builder 'Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation' 'Lucky Boots test: static output inspection; NOT runtime or save-safety validation'
$builder = Replace-Checked $builder 'The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.' 'Expected index 251; file +0x20=00 04 category, +0x22=00 01 selector, +0x24=00 00 0F FF mask, +0x40=00 78 magnitude, +0x4A=00 63 LCK. Category, index safety and speed formula are unverified.'
$builder = Replace-Checked $builder 'Manifest requests group 2 index 0: Lucky Armor' 'Manifest requests group 2 index 0: Lucky Boots'
$builder = Replace-Checked $builder 'Manifest requests group 3 index 0: Experimental armor that increases luck.' 'Manifest requests group 3 index 0: Experimental boots that increase luck and movement speed.'
$builder = Replace-Checked $builder 'EXPERIMENTAL. Disable both old probes, import this package and apply/install without starting the game.' 'EXPERIMENTAL. Disable both old probes, import and apply this package without starting the game. Check index 251 conflicts.'

$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$tempBuilder = Join-Path $research ('.lucky-boots-derived-{0}.ps1' -f [guid]::NewGuid().ToString('N'))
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
