param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Effect', 'Control')]
    [string]$Variant,
    [switch]$Inspect,
    [string]$PackageDir = '',
    [string]$OriginalBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-prototype.ps1')
)

$ErrorActionPreference = 'Stop'

# Run from the game root; keep this script beside the original prototype.
# Both variants use index 250. Enable only ONE index-250 mod at a time.
# This does not alter the source builder, the base table, or working boots.
if (-not (Test-Path -LiteralPath $OriginalBuilder -PathType Leaf)) {
    throw "Original builder not found: $OriginalBuilder"
}
if (-not $Inspect -and $PackageDir) { throw '-PackageDir is only used with -Inspect.' }
if ($Inspect -and -not $PackageDir) { throw 'Supply -PackageDir for the exact generated HoDGameMod_NN folder.' }
$builder = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $OriginalBuilder).ProviderPath)

function Replace-Checked([string]$InputText, [string]$Old, [string]$New, [int]$Count = 1) {
    $found = [regex]::Matches($InputText, [regex]::Escape($Old)).Count
    if ($found -ne $Count) {
        throw "Original builder differs from expected: found $found occurrences instead of $Count for: $Old. No derived builder was run."
    }
    return $InputText.Replace($Old, $New)
}

$selector = if ($Variant -eq 'Effect') { 6 } else { 0 }
$id = if ($Variant -eq 'Effect') { 'mp-selector-6-test' } else { 'mp-selector-0-control' }
$title = if ($Variant -eq 'Effect') { 'MP Selector 6 Test' } else { 'MP Selector 0 Control' }
$itemName = if ($Variant -eq 'Effect') { 'MP Test Effect' } else { 'MP Test Control' }

# The only row difference between the two generated variants is selector +18
# in recipe coordinates (runtime row +14, generated file +0x22). Both set
# magnitude 3, matching the candidate Bishamon row, and use the same clone,
# equip mask, +99 LCK, category, price, and all other stats.
$builder = Replace-Checked $builder '[8, "u32", 153], [58, "u16", 7]' '[8, "u32", 153], [18, "u16", 0], [20, "u32", 2047], [48, "u16", 0], [58, "u16", 7]'
$builder = Replace-Checked $builder '[8, "u32", 0], [58, "u16", 99]' (('[8, "u32", 0], [18, "u16", {0}], [20, "u32", 4095], [48, "u16", 3], [58, "u16", 99]' -f $selector))

# Independent full-table expectation used by the existing inspector.
$expectedEdits = @'
$expected[34] = 0; $expected[35] = SELECTOR_VALUE
$expected[36] = 0; $expected[37] = 0; $expected[38] = 15; $expected[39] = 255
$expected[64] = 0; $expected[65] = 3
$expected[74] = 0; $expected[75] = 99
'@
$expectedEdits = $expectedEdits.Replace('SELECTOR_VALUE', [string]$selector).TrimEnd()
$builder = Replace-Checked $builder '$expected[74] = 0; $expected[75] = 99' $expectedEdits

$builder = Replace-Checked $builder '"id": "lucky-armor-prototype"' ('"id": "' + $id + '"') 2
$builder = Replace-Checked $builder 'Lucky Armor - Experimental Prototype' $title
$builder = Replace-Checked $builder 'Lucky Armor experimental package' ($title + ' package')
$builder = Replace-Checked $builder 'Experimental new chest item. English only. Offline disposable-save testing only; runtime and save safety are unknown.' 'Matched selector experiment. English only. Offline disposable-save testing only; runtime and save safety are unknown.'
$builder = Replace-Checked $builder '"conflicts": ["lucky-clone-builder-probe", "lucky-builder-probe"]' '"conflicts": ["lucky-armor-prototype", "lucky-armor-nathan-test", "lucky-armor-speed-test", "lucky-armor-speed-100-test", "mp-selector-6-test", "mp-selector-0-control", "lucky-clone-builder-probe", "lucky-builder-probe"]'
# Remove this variant's own ID from its conflict list.
$builder = $builder.Replace(('"' + $id + '", '), '')
$builder = $builder.Replace((', "' + $id + '"'), '')
$builder = Replace-Checked $builder '"text": "Lucky Armor"' ('"text": "' + $itemName + '"')
$builder = Replace-Checked $builder '"text": "Experimental armor that increases luck."' '"text": "Experimental MP recovery comparison."'
$builder = Replace-Checked $builder 'lucky-armor-prototype-{0}.hodmod' ($id + '-{0}.hodmod')
$builder = Replace-Checked $builder 'lucky-armor-prototype-inspect-{0}.txt' ($id + '-inspect-{0}.txt')
$builder = Replace-Checked $builder 'Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation' ($title + ': static output inspection; NOT runtime or save-safety validation')
$builder = Replace-Checked $builder 'The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.' (('Expected file +0x22 selector: {0:X4}; +0x24 mask: 00000FFF; +0x40 magnitude: 0003. Matched variants should differ only at selector byte +0x23.' -f $selector))
$builder = Replace-Checked $builder 'Manifest requests group 2 index 0: Lucky Armor' ('Manifest requests group 2 index 0: ' + $itemName)
$builder = Replace-Checked $builder 'Manifest requests group 3 index 0: Experimental armor that increases luck.' 'Manifest requests group 3 index 0: Experimental MP recovery comparison.'
$builder = Replace-Checked $builder 'EXPERIMENTAL. Disable both old probes, import this package and apply/install without starting the game.' 'EXPERIMENTAL. Enable only ONE index-250 variant; import and apply without starting the game.'

$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$tempBuilder = Join-Path $research ('.mp-selector-derived-{0}.ps1' -f [guid]::NewGuid().ToString('N'))
try {
    [IO.File]::WriteAllText($tempBuilder, $builder, [Text.UTF8Encoding]::new($false))
    if ($Inspect) { & $tempBuilder -Inspect -PackageDir $PackageDir }
    else { & $tempBuilder }
} finally {
    if (Test-Path -LiteralPath $tempBuilder -PathType Leaf) {
        Remove-Item -LiteralPath $tempBuilder -Force
    }
}
