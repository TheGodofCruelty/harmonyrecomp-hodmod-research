# Lucky Set implementation plan

## Goal

Implement the five new equipment pieces described in SPEC.md, without permanently replacing vanilla items. First validate one new armor item with +99 LCK and shop visibility; expand only after registration, text, equip permissions and acquisition are proven. Use backed-up saves and offline testing throughout.

## Evidence and constraints

- Three 7s LCK mutation from 7 to 27 was observed in-game; absolute offset is 0x2AF2. Relative to the candidate 20-byte-header row 140, that is +54 (u16 big-endian); earlier notes call it +0x3A relative to a 16-byte-header row.
- A test setting price at absolute 0x2AFE to 1234 and availability candidate at 0x2B06 to 1 made Three 7s appear in the Chest shop. Relative to the candidate 20-byte-header row, those are +66 (four bytes) and +74 (u16). Whether the whole four-byte region is price is supported by code but not independently tested above 65535.
- A separate price-only test did not show Three 7s. Results apply to this existing item under reported conditions, not automatically to new package items, or all characters.
- The documented table-row recipe describes 16 + count*78 + 4, and creates rows between the 16-byte header and a trailing word. The generated lookup computes table+20+index*78, and the successful test is consistent with rows starting at +20. Both length interpretations are numerically identical. **A new package made by the recipe could therefore shift or lose important last-row bytes if the interpretations are mixed.** Neither loader behavior nor alignment is fully proven: inspect actual official DLC tables and preferably the recipe implementation/output before building a mod.
- Installed official armor indexes run through 249. Index 250 is only a candidate; unobserved mod claims, game limits and save limits remain unverified. Never put an experimental row on a valuable save.
- The Nathan manifest modifies base/DLC armor permission bits. The original Three 7s permission mask does not establish universal equipability, including Nathan. Do not change unknown bits globally.
- User packages can carry files and use table-row/text-bank build recipes, but cannot also have normal overlays. A new package should not be assumed to inherit base item text correctly. Validate item identity, name and description independently.
- Gambler Glasses, Sonic Boots, Ebisu Raiment, Thief Ring and Master Ring effects may depend on item IDs or other runtime logic, not just cloned bytes. Jump behavior and the requested multipliers are unverified. Do not promise special effects or a global jump patch.

## Milestones

1. Compare clean base and official DLC GURD bytes using inspect-package-layout.ps1. Cross-check 16/20 boundaries, first indices and final words with generated lookup; inspect actual local table-row implementation or a known generated output when available.
2. Build one explicitly experimental standalone package row, ideally a Three 7s-derived chest piece with 99 LCK and visible shop state, once text bank IDs, row layout and safe builder strategy are understood. Use unique mod ID, save backup, and test separately from existing armor-mod conflicts. Do not call it final.
3. Test loader acceptance, game startup, new row name, shop listing and price. Only on a disposable save, test purchase, persistence across restart, equip and resulting +99 LCK. Test base characters and Nathan separately. If shop enumeration excludes package rows, explore a separate documented acquisition overlay.
4. Map the four remaining source rows, names and equip masks. Test item-specific behavior and special effects before deciding whether data alone can implement them. Investigate speed and jump implementation separately; document unsupported or code-dependent behavior.
5. Build the final set only after all decisions, actual item prices and optional effect multipliers are agreed, with compatibility and rollback instructions.

## Current output

The user ran inspect-package-layout.ps1; the report is saved as `harmonyrecomp/research/lucky-package-layout-20261128-191925.txt`. It confirms the clean hash and provides official DLC samples. The two mathematical layouts still have the same total size. See `LUCKY_ARMOR_PROTOTYPE.md` for the resulting candidate construction, its unverified assumptions, and prerequisites. No installable Lucky Armor package has yet been built.
