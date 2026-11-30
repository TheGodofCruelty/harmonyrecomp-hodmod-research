# Lucky Armor — experimental prototype blueprint

> The historical shop-filter, armor-enumeration and descriptor/eligibility reports referenced below are transcribed in [Shop filters and armor eligibility](../SHOP_FILTERS.md); source filenames remain as provenance. Preserve source scripts, local backups and unlisted reports.

> Consolidation note: transcriptions of the early marker-search, clone-comparison and initial prototype-inspection reports are in [Test results](../TEST_RESULTS.md#early-package-inspection-sequence). Their original project filenames are retained below for provenance; project copies may be removed after backup verification. The rest of this prototype history has not been consolidated.

## Goal and scope

Create one new chest item, not a replacement of Three 7s. Target +99 LCK, an experimental 1,234-gold shop price and shop visibility. The price is a test value, not a final price. The prototype must be tested offline on a backed-up, disposable save. `build-lucky-armor-prototype.ps1` now prepares a separate experimental package and checks an explicitly selected generated package folder. The user built and installed a package and inspected a selected output folder; its table matches the expected bytes, but package identity and runtime behavior remain unverified. Its table intentionally matches the old clone probe, while its English strings differ; table bytes alone do not establish package identity. This tool does not decode TXRC or prove text, runtime behavior, registration, conflict absence, equip permissions, or save safety.

## Evidence

- Source: clean base `assets/data/player/guardset.dat`, SHA-256 `E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050`. The restored file was reconfirmed in the layout report.
- Three 7s is source ordinal 140. In the candidate 20-byte-header model its row begins at 0x2ABC. Its +54 LCK halfword was individually verified; +66 price and +74 shop-availability candidate were tested together on the existing item. The row's final four bytes are `00 00 00 D2` in the clean source.
- DLC samples support, but do not prove, coherent 20-byte-header rows. Official index ranges end at 249. Index 250 is a prototype candidate, not a confirmed safe index or save capacity.

## Construction hypothesis

The guide describes a recipe with 16-byte header, 78-byte recipe rows and a final four-byte word. The candidate runtime model is a 20-byte header followed by 78-byte rows. If the installed builder behaves exactly as documented and the runtime model is right, those views overlap as follows for a **single-row** new table:

| Meaning in 20-byte interpretation | 16-byte recipe interpretation | Proposed prototype |
| --- | --- | --- |
| Header bytes 16–19 | Recipe row +0..3 | `00 00 00 00`; do not blindly retain source ordinal 140's `00 00 00 C5` |
| First 74 bytes of runtime row | Recipe row +4..77 | Clone from source row 140, after required modifications |
| LCK at runtime +54 | Recipe row +58, big-endian u16 | 99 (`00 63`) |
| Candidate price at runtime +66 | Recipe row +70, big-endian u32 | 1,234 (`00 00 04 D2`) |
| Last four bytes of runtime row | Recipe final word, **not** row +78 | Candidate `00 01 00 D2`: first halfword 1, preserving source's final halfword provisionally |

For multiple rows, the boundary would span the next recipe row rather than the final word, so this single-row construction must not be copied blindly to the full set. The lower half of the final word may need to change for a custom row; its meaning is unknown.

This is byte-position arithmetic, not a confirmed manifest. Actual builder implementation/output may differ; `last` might be constrained, ignored or rewritten. Verify all bytes on the generated file before any game test. Do not assume the cloned row's item-specific behavior, identifiers or equip permissions transfer.

## Identity and text blockers

A standalone package needs its own appropriate localized text bank. The source row's first two big-endian words are `0x99`. A promising static clue is `sub_823C8D50` in `harmonyrecomp/research/shop-filter-functions-20261128-182030.txt`: its category-4 branch performs a 78-byte lookup, takes the low 16 bits of the word at returned pointer +0, incorporates an apparent package-dependent value, and ORs 0x00020000 into the result. Its shop caller subsequently resolves that result as a string. This is consistent with a name/text index in group-like slot 2, but group encoding, lookup pointer provenance, actual package indexing and the separate description field remain unproven. The high bits of the on-disk word are not directly preserved by this code path. Do not infer that `text_ids` relocation is necessary or sufficient here without further tracing. Merely copying or zeroing the words does not demonstrate a valid name or description; verify with an existing official package and test English and other languages.

## Builder probe prepared

`probe-package-builder.ps1` creates a standalone diagnostic `.hodmod` in the current working directory's `Research` folder. It requests one blank GURD row with recognizable marker bytes, `last = 0x000100D2`, a relocated u32 at recipe offset 8, and an English text bank with candidate groups 2 and 3. The marker intentionally makes the table **invalid for play**: never start the game while it is enabled. Its `-Inspect` mode searches a specified loader-data directory for generated GURD output and records bytes and nearby English-bank metadata. The user ran `-Inspect`: `harmonyrecomp/research/lucky-builder-output-20261128-194833.txt` found no complete eight-byte marker among four matching guard table filenames under the specified loader-data directory, and reconfirmed the clean base hash. Loader status, applied state and other possible output locations are unknown; the result does not establish rejection or marker preservation. This probes blank-row behavior, not source-row cloning or name resolution; text-ID relocation and text-bank generation do not prove a game item can resolve either string.

## Probe result — installed builder output

The content-folder inspection `harmonyrecomp/research/lucky-builder-output-20261128-195424.txt` found the generated single-row file in `HoDGameMod_61`, without a game launch. Its 98 bytes contain the requested recipe row at file +16, and `last` as its final four bytes. Under the candidate 20-byte view, `00 63`, `00 00 04 D2` and `00 01 00 D2` fall at runtime row +54, +66 and +74 respectively. The recipe text_ids test at +8 relocated 00 02 00 00 to F4 02 00 00, consistent with package 61 multiplied by 4, and a neighboring English text-bank file exists. This confirms one blank-row build's bytes, not clone behavior, runtime registration, item name resolution, availability, or save safety. Index 250 is not yet demonstrated free across all installed mods or safe for saves. Disable the invalid probe before playing.

## Clone probe result

The generated table in `harmonyrecomp/research/lucky-clone-output-20261128-200404.txt` matches all 98 independently constructed expected bytes, including the cloned source, overrides and final word. The English text-bank file exists; its strings and runtime resolution were not tested. The clean base hash was unchanged. This verifies clone output for this one-row recipe, not runtime or save safety. The diagnostic remains unsafe to play.

The existing lookup trace adds a conditional layout clue: `sub_8246D8E8` adds 20 plus index times stride to a selected table pointer; the category-4 name candidate passes stride 78 and reads at that result. If the selected pointer is the file base, this directly matches the candidate row boundary. File-to-memory mapping, package selection, the description index and text bank contents still need verification.

## Text accessor trace

The historical text-accessor and caller reports named below have complete normalized transcripts in [Armor index and text lookup research](../ARMOR_TEXT_RESEARCH.md); their original paths are retained as provenance.

The static trace `harmonyrecomp/research/armor-text-lookup-20261128-200734.txt` shows two parallel category-4/78-byte branches. `sub_823C8D50` reads the word at returned row pointer +0, retains its low 16 bits, adds a field derived from `sub_823C8C40` in bits 26–31, and ORs in `0x00020000`. Its known shop caller resolves it as a string. `sub_823C90C0` instead reads +4 and constructs a corresponding ID with `0x00030000`; it is a strong candidate for a description accessor, not yet proven by its callers. The clone probe writes both words as zero and requests group 2 and 3 entries at index zero, which is consistent with this hypothesis but does not establish runtime lookup or generated text-bank content. The 61×4 relocation previously observed is consistent with a six-bit value occupying bits 26–31, but has not proven `sub_823C8C40` returns 61 for index 250.

## Text-ID caller and range trace

The report `harmonyrecomp/research/armor-text-id-callers-20261128-201035.txt` links the branches directly: for category 4, `sub_823C8C40` passes the armor manager and the index returned by `sub_823C8BE8` to `sub_8246D740`. The latter returns 0 if the index is below the base table count; otherwise it scans 60-byte descriptors, testing a nonzero +44 field and inclusive +32..+36 bounds, and returns the matching descriptor's +0 word or -1. The 78-byte row lookup `sub_8246D8E8` uses the same range logic and subtracts the matched lower bound before applying the stride. If a descriptor exists with bounds 250..250 and selector 61, the first row is read at its table pointer +20 and the selector contributes `0xF4000000` to the text IDs. This is conditional: registration and actual descriptor contents were not observed; 250 is also a table index, not necessarily the input item ID passed to these functions.

The base file reports 231 entries, so 250 would not qualify for the base branch if the runtime count matches. Multiple callers resolve both `sub_823C8D50` and `sub_823C90C0` for the same item and pass the strings to distinct UI objects, strongly supporting the name/description interpretation. The generated English bank's bytes have not been decoded and neither string has been verified in-game. Package registration, selector 61, index/save bounds, language support, acquisition and runtime safety remain unresolved.

## Prototype output inspection

The report `harmonyrecomp/research/lucky-armor-prototype-inspect-20261128-201809.txt` selected `HoDGameMod_61`. The 98-byte generated table exactly matches the expected bytes; the base hash is clean. The 144-byte English TXRC bank has valid magic and a hash different from the earlier clone probe. The selected folder could be stale or belong to another mod; the report's requested strings are hard-coded manifest expectations, not decoded bank contents. Verify the enabled loader entry and installation separately. The report does not establish runtime registration, text resolution, index safety, or save safety.

## First runtime shop observation

The user tested as Nathan in the Chest shop, launching through the Mod Loader. She reports a vanilla shop: no Lucky Armor or unfamiliar item at 1,234 gold. The preceding screenshot shows the prototype ON and both unsafe probes OFF, with other mods enabled, including Nathan. It does not independently establish installed/applied state or runtime registration. Game language and precise conflict state during the test remain unconfirmed. This negative observation does not establish whether the row was enumerated, registered, filtered, or whether its text failed. The earlier Three 7s test established availability for an existing row, not for a newly added package row.

A specific static clue in `harmonyrecomp/research/buy-filter-table-trace-20261128-182513.txt` (full normalized transcript in [shop investigation follow-up](../SHOP_FOLLOWUP.md)): candidate armor-list branch `sub_82435418` (`loc_824356A0`) obtains an enumeration bound from `sub_8246D6A8`, then applies several checks, resolves a name via `sub_823C8D50`/`sub_823DC188`, and skips insertion when the first resolved-name byte is zero. An empty or unresolved name can therefore be a cause of an invisible listing if this path and interpretation apply; it has not been observed at runtime. Package identity/registration, enumeration bounds, category, character, availability, and name resolution remain competing hypotheses. `Changes: nothing for this game` alone does not establish failure: the loader reference describes packages separately from overlays. The prototype remains experimental; avoid purchasing unknown items and disable it and apply the change for normal play.

## Loader package listing confirmation

The user's later screenshot `harmonyrecomp/lucky-set/screenshots/lucky-armor-package-61.png` lists `Lucky Armor experimental package` as game mod package 61, with the prototype ON and both probes OFF. This matches the manually selected `HoDGameMod_61` inspection folder and strengthens its association with the prototype, but the screenshot does not establish installed file freshness, runtime descriptor registration, or enumeration. The shop test was as Nathan with other mods enabled; language is not yet confirmed.

In the candidate armor-list branch `sub_82435418` at `loc_824356A0`, the loop starts at item ID 551 and stops before 551 plus the return value of `sub_8246D6A8`. The result's meaning and conversion from this item ID to global armor index are not yet established. If it is a count rather than a highest-index bound, gaps in loaded DLC ranges could prevent index 250 from being reached; this is a hypothesis only. Other pre-insertion calls include `sub_823C98B0`, `sub_823C96C8`, `sub_823C8C40`, and `sub_823CA840`. A targeted read-only extraction of the bound and filter definitions is the next step.

## Enumeration helper trace

The user supplied `harmonyrecomp/research/armor-enumeration-filters-20261128-203404.txt`. In `sub_8246D6A8`, when its global guard is non-null, the result starts at a value from the base object, or zero if its first argument is null. It visits 60-byte descriptors, calls `sub_8246D4A8` to populate a temporary structure, and, when temporary +44 is nonzero, takes the maximum of the running result and temporary +40. The provenance and meaning of those temporary fields have not been established. Therefore the earlier count/sum-and-gaps hypothesis is not supported by this implementation; a maximum does not by itself prove an exclusive upper bound, descriptor registration or that index 250 is reached. A null global guard returns zero.

The armor loop at `loc_824356A0` starts at item ID 551 and continues while below 551 plus that result. Before inserting an item, it checks `sub_823C98B0`, requires `sub_823C96C8` to return 2, requires a nonnegative selector from `sub_823C8C40`, accepts `sub_823CA840` result 1 or conditionally 2, and requires a nonempty resolved name. `sub_823CA840`'s armor branch reads row +74 after a 78-byte lookup, consistent with the candidate field. Correction: calling this specifically the Chest loop was premature; see the next section. The relationship between IDs and armor indices depends on the runtime boundary array. None of these tests was observed at runtime.

## Descriptor and eligibility trace — category correction

The user supplied `harmonyrecomp/research/armor-descriptor-eligibility-20261128-203624.txt`. `sub_8246D4A8` is a descriptor copy helper: it copies source +40 and +44 into the same offsets in the temporary object. It does not establish where those fields are initialized or what value the prototype supplies. `sub_8246D6A8` therefore uses the maximum of qualifying descriptors' original +40 fields; +44 must be nonzero. Their runtime values remain unknown.

In the armor branch, `sub_823C98B0` looks up a 78-byte row, reads the big-endian 32-bit value at row +16, and tests `1 << (character argument - 1)`; a missing row or unset bit returns false. The inspected prototype has `00 00 07 FF` at file +0x24, which is row +16 if its table pointer corresponds to the file start. Thus bits 0 through 10 are set, but Nathan's runtime argument and actual loaded row are unknown. This alone neither proves nor disproves eligibility.

`sub_8246E588` reads the armor row's +12 halfword. The inspected prototype has `00 02` at file +0x20 (row +12 under the same layout). With a successful armor lookup, `sub_823C96C8` maps that value 2 to return value 3. The earlier `loc_824356A0` branch explicitly requires return 2 and therefore would reject this row; its neighbor `loc_82435788` requires return 3 and applies analogous eligibility, selector, availability, and name checks. The user confirmed the cloned Three 7s is Chest gear, so return 3 is a strong Chest candidate, but exact runtime UI branch selection and lookups remain unobserved. Do not change the category field on the basis of the earlier mistaken branch identification. Enumeration, registration, Nathan's bit, and text remain open.

## Soma shop observation and Nathan eligibility hypothesis

The user confirmed English was selected during the Nathan test. She then reported that the prototype appears in Soma's Chest shop. The precise displayed name, price, mod state, and save state were not independently captured; ask for confirmation if needed. This is positive runtime evidence for Soma's shop listing and argues against a universal registration, enumeration, or English-name failure in that test. It does not establish Nathan's runtime eligibility, purchase/equip behavior, persistence, or save safety.

The Nathan v3 manifest identifies him as character 12 and declares permission bit 0x800. The armor eligibility helper tests 1 << (character argument - 1); if its argument for Nathan is indeed 12, it requires bit 0x800. The generated prototype's mask is 0x000007FF, missing that bit, which is a strong concrete explanation for the difference; runtime argument and the actual failing check have not been observed. A controlled candidate fix is 0x00000FFF (4095), preserving the existing bits and adding 0x800, at runtime row +16 / recipe row +20 / generated file +0x24. This mask change must be built into a separate package or an explicitly revised builder and independently inspected, not applied to the original game file. Its expected bytes become 00 00 0F FF; the existing inspection script expects 00 00 07 FF and must be adapted for the new variant. Test offline with independent backup and disposable save; listing does not prove purchase, equip, stats, persistence, or safe removal.

## Nathan mask test builder

`build-lucky-armor-nathan-test.ps1` derives a separate temporary builder from the unchanged `build-lucky-armor-prototype.ps1`, checking expected source snippets first. It adds a source-row mask check of 0x000007FF and sets recipe row +20 to 0x00000FFF; the inspection expectation changes file +0x24 accordingly and compares the entire 98-byte table. The variant has a distinct mod ID, archive and report names and declares a conflict with the original prototype. Both builders must be present locally; the wrapper writes output under Research in the current working directory. Disable the original prototype and both probes before applying the test, then inspect the exact selected package folder before launching. The user has executed the derived script and inspected its generated output; see the corrected inspection below. A successful Nathan shop listing would support the mask hypothesis, but not prove save, purchase, equip, or persistence safety.

## Nathan test inspection — mismatch

The user supplied `harmonyrecomp/research/lucky-armor-nathan-test-inspect-20261128-205009.txt` after selecting `HoDGameMod_61`. The selected 98-byte table still contains the original mask `00 00 07 FF` at file +0x24; the expected variant is `00 00 0F FF`, and the sole differing byte is file +0x26. The base hash is clean. This does not establish whether the new archive was built/imported/applied, whether a different package number was assigned, or whether the selected folder is stale. Do not launch for a Nathan retest until the active test package and generated table are identified and the entire table matches. The report's heading and requested text reflect the inspecting script's expectations, not independent proof of active package identity.

## Nathan test inspection — corrected output

The user explained that the original prototype had been enabled for the earlier mismatch. After enabling the Nathan test, `harmonyrecomp/research/lucky-armor-nathan-test-inspect-20261128-205457.txt` reports that the selected `HoDGameMod_61` table exactly matches all 98 expected bytes, with mask `00 00 0F FF` at file +0x24 and the clean base hash unchanged. The English TXRC file exists but was not decoded; the prior Soma observation concerned the original prototype. Static output matches do not independently establish runtime behavior, save safety, or absence of conflicts. The next controlled step is Nathan's Chest shop listing test offline on a backed-up disposable save, without purchasing or equipping yet.

## Nathan shop listing and loader warnings

After enabling the corrected Nathan test, the user reports that Lucky Armor shows up in Nathan's shop and confirms the displayed price is 1,234 gold. This supports the eligibility-mask hypothesis and confirms the displayed test price for Nathan. The description, purchase, equip, stats, persistence, and save safety have not been confirmed. Continue offline with a separately backed-up disposable save; listing and price alone do not prove safe purchase or equip.

The user's loader screenshot `harmonyrecomp/lucky-set/screenshots/loader-code-hook-warnings.png` shows yellow previous-start fingerprint mismatch warnings for code-changing mods including Familiars, Glyphs, Nathan Graves, and Shield Rod. The warnings report that functions differed from the reference Wrexxial v0.6.0 build and were hooked anyway. The loader reference states such fingerprint mismatches warn rather than automatically disable the feature, although another reason can turn it off. The Lucky Armor variant's builder generates a table and English text bank, without requesting code hooks; the screenshot does not establish that it caused the mismatches, when they began, or which game or mod version caused them. The clean guardset hash only addresses that base data file, not executable integrity. Hook success and feature correctness remain unverified.

## Nathan purchase, sale, and equipment test

With the Nathan test enabled, the user reports that purchasing Lucky Armor deducted exactly 1,234 gold and that selling it worked for 308 gold. Her screenshots show one Lucky Armor in the Chest equipment list, with the English name and description displayed. The equipment preview shows LCK 4 → 103, DEF 2 → 9, HP +7, and MP +7. Separate before/after status screenshots show LCK 4 → 103, DEF 2 → 9, maximum HP 300 → 307, and maximum MP 100 → 107, confirming those stat changes after equipping in that session. These values supersede the earlier section's statement that purchase, description, equip and stats were unconfirmed. The screenshots do not independently show the purchase/sale transactions; those are user-reported. The sale value is consistent with rounding down one quarter of 1,234, but the game's general resale formula has not been traced or verified. The user subsequently confirmed that every test passed, including a full game restart and the requested persistence check; the detailed post-restart state was not separately captured in these screenshots. Safe removal was not specifically confirmed.

Screenshots: `harmonyrecomp/lucky-set/screenshots/lucky-armor-nathan-equipment.png`, `harmonyrecomp/lucky-set/screenshots/lucky-armor-nathan-before-equip.png`, and `harmonyrecomp/lucky-set/screenshots/lucky-armor-nathan-after-equip.png`. Restart persistence passed by user report. Safe mod removal, other characters, and multiplayer behavior remain unverified. Keep an independent backup and use a disposable save for further tests.

## Required staged validation

1. Obtain an actual generated table or inspect the exact installed recipe implementation. Confirm source row slicing, treatment of row offset 0, `last`, and package-number relocation. If the builder cannot preserve the intended boundaries, investigate a carried table and how its package-local text references are relocated; do not assume it can.
2. Build an isolated package only after valid text mapping and a candidate index have been checked. It must not require the temporary whole-file overlay. Check loader acceptance and save generated table bytes before starting the game.
3. Back up saves separately, disconnect from online play and use a disposable save. With conflicting armor mods disabled for the first test, verify game launch, name and description, Chest list and 1,234 price. Listing alone does not prove purchase.
4. Test purchase, balance change, equip, +99 LCK, persistence after restart, and removal/rollback. Test all requested characters and Nathan separately; existing mask values do not prove universal equipability.
5. Expand to the other items only after testing their unique behavior and compatibility. Special effects, increased running speed, jump height and boosted drop/mastery effects are not established by this prototype.
