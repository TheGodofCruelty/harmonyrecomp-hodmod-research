# Lucky Set

## Latest design direction

The user wants one Lucky Set and three ring variants, distributing different special effects across the items rather than requiring multiple special effects on each item:

- **Lucky Glasses (head):** item percentage display like Gambler Glasses, and +99 LCK.
- **Lucky Armor (chest):** MP recovery and +99 LCK.
- **Lucky Boots (legs):** movement speed target **2.2**, using effect magnitude **120**, and +99 LCK. This supersedes the earlier 2.0 target; confirm actual in-game speed and how the magnitude maps to it.
- **Lucky Raiment (cape):** increased jump height and +99 LCK; the earlier target was double jump height if possible. The effect still needs investigation.
- **Lucky Masters Ring:** mastery gain speed.
- **Lucky Soul Eaters Ring:** the soul discovery stat/effect from Soul Eaters Ring.
- **Lucky Thief's Ring:** rare discovery.

The earlier requirement was +99 LCK on each item, including rings; the latest ring list does not explicitly repeat LCK. Retain +99 LCK as the working assumption for all three rings, pending confirmation. Apart from the Lucky Boots magnitude of 120, exact special-effect magnitudes are unspecified; the user proposes high values rather than stacking the same effect on multiple pieces. Verify each effect's identity, magnitude behavior, limits, transferability and stacking independently; a higher value is not automatically equivalent to stacking. Percentage display and discovery bonuses are distinct until proven otherwise.

This layout supersedes the earlier goal of placing rare-item discovery on every piece and the proposal to combine several special effects on the same item. Composite-effect code investigation can be deferred, but a one-effect-per-item layout does not guarantee that every effect can be transferred or implemented without code changes.

## Earlier user requirements and investigation context

"first, I want equipment that can be worn by each character that has 99 luck on it on each item, it should be called the Lucky Set"

- Head: Lucky glasses (99 luck and the ability to see drop percentages like the gambler glasses)
- Chest: Lucky Armor (99 luck)
- Boots: Lucky Boots (99 luck and 2.0 walk speed, 0.4 faster than sonic boots)
- Cape: Lucky Raiment (99 luck, increase jump height by x2 if possible, and rare-item discovery modifier like Ebisu Raiment, boosted if possible). The user would also welcome increased MP recovery like Bishamon Raiment if it can coexist with the other effects.
- Accessory: Lucky Ring (99 luck, rare-item discovery like Thief Ring and mastery gain like Master Ring; boost both effects if possible). The user describes the rare-item modifier as separate from luck; verify actual mechanics and stacking. Exact desired boost multipliers are unspecified.
- The user also wants a possible Soma-specific ring version with luck and soul discovery. Whether it also retains mastery and/or the separate rare-item discovery modifier remains to be clarified. Soul discovery must be investigated independently; do not assume it uses the same mechanism as item discovery.
- Updated goal: add a rare-item drop chance modifier to every Lucky Set armor piece (head, chest, boots and cape) and the ring, if technically possible. Its behavior, magnitude and stacking must be investigated; do not assume +99 LCK implements it.
- Defer custom icons and description line breaks until later; the user plans to design custom icons. Lucky Boots remain experimental, not final.

## User-reported versions and supplied files

- harmonyrecomp: **0.6.0**.
- Mod tools: **0.5.5**.
- User reports these are the latest available versions.
- User reports the HoD Editor is closed source and believes it only edits stages and enemies, not items or equipment. Do not assume equipment editing is available; other tools or documentation may exist.
- User supplied player-folder hex exports under `harmonyrecomp/player/` with `.hex.txt` extensions.
- Confirmed that `guardset.dat.hex.txt` and `player_default.def.hex.txt` are readable text hex dumps with byte offsets and hexadecimal bytes. Inspected their initial lines; guardset starts with the `GURD` signature (`47 55 52 44`). The former binary-text extraction problem is resolved for these exports.
- Full file integrity and equipment field meanings have not yet been validated. Use the hex exports for analysis; equipment schema/tool source may still be needed to establish fields and effects reliably.

## Implementation status

Specification only; no installable mod has been built or tested.

The project references document table-row recipes and standalone item packages, but do not provide the guardset record layout, character equip-mask layout, source item indexes, or the runtime checks for Gambler Glasses and Sonic Boots effects. Do not invent these offsets or assume cloning a row copies an effect that might be checked by item ID.

Need relevant equipment table/tool source and game/build information before implementation. Equipment-only double jump height is unverified; it must not be substituted with a global jump modification. Twice jump height is not necessarily twice jump velocity.

Prefer new items rather than replacing vanilla equipment. Preferred acquisition: add the test item and eventually the Lucky Set to the in-game shop in the main menu, if technically possible. The documented loader recipes do not identify a shop-inventory editor; shop structure, custom-item index support, prices and stock conditions require investigation. A chest-based test remains a fallback, not the preferred final acquisition method. Five +99 luck entries nominally total +495 equipment luck with one ring, or +594 if two identical rings can be equipped and their bonuses stack; equip rules, effective stat cap and drop calculations require verification.

User-added .hodmod files cannot use the documented built-in-only code-patch capabilities. If an effect requires runtime code changes, investigate upstream/tool support rather than claiming a standalone manifest implements it.
