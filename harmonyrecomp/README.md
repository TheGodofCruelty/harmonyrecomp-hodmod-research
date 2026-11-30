# Harmony of Despair recompilation research

This folder contains modding references and Lucky Set experiments for Harmony of Despair's recompilation. Documentation consolidation is **in progress**. Existing notes and raw evidence remain available; this index is not a declaration that they can be deleted.

## Start here

- [Research conventions and safety](AGENTS.md) — instructions for working with this research.
- [Rex runtime and Soma loading](REX_LOADING.md) — current loading observations and unresolved issues.
- [DXGI forwarding and chain research](DXGI_FORWARDING_RESEARCH.md) — recorded dispatch evidence, test-only forwarding control, and unresolved safety and integration gates.
- [Lucky Set design and implementation](LUCKY_SET.md) — current requirements, prototype status, roadmap, and transcribed historical specification and plan.
- [Test results](TEST_RESULTS.md) — eleven early static package inspections plus MP-recovery comparisons, limitations and a verified six-image archive mapping; not the full test history.
- [Data formats](DATA_FORMATS.md) — partial GURD and player-definition reference, including the reported live selector and 808-byte record snapshot; other formats remain unconsolidated.
- [Player hex export archive](PLAYER_HEX_EXPORTS.md) — 17 byte-preserved editor-documentation text dumps, with project-export hashes; underlying binary completeness and identity are unverified.
- [Base installation asset exports](BASE_ASSET_EXPORTS.md) — byte-preserved guardset and English text-bank hex exports and recorded hashes; reconstructed streams match the recorded historical asset hashes, not the current installation.
- [Installation and tooling exports](INSTALLATION_TOOL_EXPORTS.md) — three byte-preserved historical project exports: installation path listing, bounded build-availability inventory, and tool help output. Not a live installation check.
- [Mod and editor metadata exports](MOD_EDITOR_EXPORTS.md) — four byte-preserved historical captures: combined mod manifests, separately captured Nathan manifest, Circle of the Moon item list, and editor library index. Not a live mod inventory.
- [Equipment research exports](EQUIPMENT_RESEARCH_EXPORTS.md) — separately preserved armor-candidate scan and boot record-110 trace, with project-export hashes and their original limitations.
- [Generated functions](FUNCTIONS.md) — partial equipment-effect function index and five static-trace transcripts; semantics and runtime behavior remain unverified.
- [Generated functions — continuation](FUNCTIONS_CONTINUED.md) — future function findings and current menu investigation handoff.
- [Equipment-menu report archive](FUNCTIONS_CONTINUED-2.md) — three complete static transcripts with original project-export hashes and verified mixed-line-ending reconstruction; near the full-write limit.
- [Armor index and text lookup research](ARMOR_TEXT_RESEARCH.md) — three full normalized transcripts covering the loose index scan and static lookup/caller traces; runtime behavior remains unverified.
- [Boot row and speed-word research](BOOT_SPEED_RESEARCH.md) — two complete normalized historical row-scan and generated-code transcripts; item identity and runtime movement behavior remain unverified by these reports.
- [Boot buffer and accumulator research](BOOT_BUFFER_RESEARCH.md) — two normalized static-trace transcripts; scan caps and unresolved pointer provenance limit their conclusions.
- [Boot virtual dispatch and player-module research](BOOT_DISPATCH_RESEARCH.md) — four normalized static reports; virtual target, selected module and speed behavior remain unresolved.
- [Soul selector-10 reader research](SOUL_READER_RESEARCH.md) — three normalized static-report transcripts with scan limits and object-provenance corrections; virtual target and soul-drop behavior remain unresolved.
- [Soma and equipment trace reports](SOMA_EQUIPMENT_TRACE_REPORTS.md) — eleven byte-preserved static reports with hashes and filename mapping below; preserve exact document bytes for recovery.
- [Shield Rod GitHub source reference](SHIELD_ROD_GITHUB_REFERENCE.md) — public repository snapshot, complete file inventory, tested access and search limits, and split-header Git blob comparison.
- [Harmony PowerShell script collection](HARMONY_POWERSHELL_SCRIPTS.md) — 93 complete byte-preserved scripts with original project paths and SHA-256 hashes, plus the complete earlier 19-script consolidated document. All saved sections were byte-checked on 2026-11-29. Preserve exact document bytes to retain valid recovery offsets. The user keeps and runs scripts locally; inspect the relevant script and its dependencies, then identify the exact local filename. Historical project script links may no longer resolve. The two explicitly named reconstructed probes are independently reconstructed copies, not originally uploaded generated builders.
- [Screenshot evidence PDF mapping](#screenshot-evidence-pdfs--filename-and-page-mapping) — four PDFs with 43 verified original PNG attachments, page mappings and research caveats.
- [Index-10 descriptor and manager archive](INDEX10_DESCRIPTOR_RESEARCH.md) — three complete static traces with project-export hashes and verified mixed-line-ending reconstruction; see filename mapping below.
- [Drop threshold and result-object archive](DROP_RESULT_RESEARCH.md) — four complete static reports with project-export hashes and verified mixed-line-ending reconstruction; near the full-write limit. See filename mapping below.
- [Shop and item-accessor traces](SHOP_FUNCTIONS.md) — six early static-report transcripts, including superseded price hypotheses.
- [Shop filters and armor eligibility](SHOP_FILTERS.md) — four static-report transcripts on candidate filters, enumeration and descriptors; runtime behavior remains unverified.
- [Shop searches and follow-up traces](SHOP_FOLLOWUP.md) — five additional transcripts, including the candidate price-getter callers and buy-filter/table trace; static evidence only.
- [Lucky Armor prototype](lucky-set/LUCKY_ARMOR_PROTOTYPE.md) — package construction, tested behavior, limitations and open questions.
- [Lucky Set research journal](lucky-set/RESEARCH.md) — extensive, chronological equipment, drop-rate, and generated-code evidence. Older sections describe the state at the time; later observations may supersede them.
- [Lucky Set research journal — continuation](lucky-set/RESEARCH_CONTINUED.md) — new chronological notes and the current equipment-menu investigation handoff; subject references remain the primary location for consolidated findings.
- [Dullahan Soul Eater image archive](lucky-set/reports/dullahan-soul-eater-evidence.pdf) — six contextualized comparison images with the original PNG bytes embedded as attachments; see the mapping below.
- [Rex diagnostic history](lucky-set/reports/rex-clang-link-probe-result.md) — detailed probe chronology and cautions; historical statements such as “not run” refer to the time of the entry.
- [.hodmod syntax reference](HODMOD_REFERENCE_FOR_AI.md) and [markup and build guide](MARKUP_AND_BUILD.md) — loader-format references. Their documented versions and source dates matter; verify against the installed tools where relevant.

## Current research status

- **Lucky Set:** a separate Lucky Armor prototype was tested with Nathan. The equipment screenshots show +99 LCK; purchase, sale, and restart-persistence checks were reported by the user. This is not a completed set or proof of multiplayer compatibility, universal equipability, or safe removal. See the prototype journal for conditions.
- **Soma loading:** an earlier path attempt failed, but a later isolated wide-entry device-path probe reported a non-null Soma module, successful main and Soma patch application, shutdown, and exit 0. This reduced setup is not a normal game session and does not establish exact patched bytes or virtual dispatch. See [REX_LOADING.md](REX_LOADING.md) for the chronology and limitations.
- **Equipment-menu investigation:** the [generated-functions reference](FUNCTIONS.md#candidate-equipment-menu-factory-and-object-2026-11-29) summarizes the candidate object and factory. Complete menu-object, factory-caller and manager-provenance reports are in the [menu-report archive](FUNCTIONS_CONTINUED-2.md), with original export hashes and verified byte reconstruction. The three separate project reports were no longer present when the project was checked on 2026-11-29; historical raw-report paths may therefore no longer resolve. A live object pointer and actual equipment-slot association remain unresolved; the separately reported [selector snapshot](DATA_FORMATS.md) is not a menu-object identification.
- **Historical journal:** [RESEARCH.md](lucky-set/RESEARCH.md) was 261,336 bytes on 2026-11-29, close to the 262,144-byte project full-write limit. Preserve it intact; add checked findings to the appropriate existing subject reference with links to original evidence. No deletion or claim of complete migration is implied.
- **Future directional whipping:** a separate longer-term goal, not yet implemented. Loading probes do not establish attack or movement modification capability.

## Dullahan screenshot archive mapping

The historical journal retains the original `lucky-set/screenshots/` paths. These six names correspond to identically named embedded PNG attachments in the [Dullahan PDF](lucky-set/reports/dullahan-soul-eater-evidence.pdf), with one image per page following the cover:

- Pages 2–4, percentage display, respectively zero, one and two rings: `dullahan-gambler-soul-eater-zero.png`, `dullahan-gambler-soul-eater-one.png`, `dullahan-gambler-soul-eater-two.png`.
- Pages 5–7, star display, respectively no, one and two rings: `dullahan-soul-eater-no-ring.png`, `dullahan-soul-eater-one-ring.png`, `dullahan-soul-eater-two-rings.png`.

PDF SHA-256: `F2BF94F20632C3BFE14D9B2E06BB7462A84488CD062280B75C22541BA0ADF650`. All six embedded attachments were checked byte-for-byte against the separate project PNGs; per-image hashes and observational caveats are in the PDF. Use a PDF reader that supports attachments to extract original PNGs. The six standalone project PNGs were no longer present when checked on 2026-11-29; the journal's original screenshot paths are historical.

## Screenshot evidence PDFs — filename and page mapping

Four PDFs preserve all 43 PNGs that were separately present in `lucky-set/screenshots/` when checked on 2026-11-29. Each PDF displays one image per page after a cover, retains the original filename and project-context caption, and embeds the original PNG as an attachment. All 43 attachments were independently byte-compared against the individual project images from the saved PDFs. Displayed previews are scaled; use a PDF viewer with attachment support for the original bytes. An image or reported caption does not alone confirm loadout, active mod bytes, or execution. When checked on 2026-11-29 after consolidation, all 43 separate project PNGs were gone; their paths in older journals are historical. Keep and check independent backups of the PDFs.

Part 1: [PDF](lucky-set/reports/harmony-screenshot-evidence-part-1.pdf), SHA-256 `26B0D868CD9E90EC24653FF369D0C5AE2A3380BB049230306E8ADC208933C1F7`. Pages 2–12 respectively:

1. `bundled-mods-code-change.png`
2. `dullahan-soul-eater-gate-0.png`
3. `dullahan-soul-eater-gate-1.png`
4. `dullahan-soul-eater-magnitude-20-test.png`
5. `ebisu-raiment.png`
6. `gambler-glasses.png`
7. `loader-code-hook-warnings.png`
8. `lucky-armor-nathan-after-equip.png`
9. `lucky-armor-nathan-before-equip.png`
10. `lucky-armor-nathan-equipment.png`
11. `lucky-armor-package-61.png`

Part 2: [PDF](lucky-set/reports/harmony-screenshot-evidence-part-2.pdf), SHA-256 `2C1836C120B966D1C4ABD957DE178795502EF8A963CE8FF8B783239903DA3F66`. Pages 2–12 respectively:

1. `lucky-armor-prototype-loader.png`
2. `lucky-boots-shop-preview.png`
3. `master-ring-nathan-preview.png`
4. `master-ring-stacking-search.png`
5. `master-ring.png`
6. `shop-chest-justaucorps.png`
7. `shop-head-travelers-hat.png`
8. `soma-soul-eater-test-base-stats.png`
9. `sonic-boots-nathan-preview.png`
10. `sonic-boots.png`
11. `soul-eater-gate-0-equipped.png`

Part 3: [PDF](lucky-set/reports/harmony-screenshot-evidence-part-3.pdf), SHA-256 `44344DD748EFA136F57BD006E590BF3F84AD78AE6B83EA86037BDAEE0F5C1A97`. Pages 2–12 respectively:

1. `soul-eater-gate-1-luck-preview.png`
2. `soul-eater-magnitude-20-loader.png`
3. `soul-eater-magnitude-20-loadout.png`
4. `soul-eater-magnitude-20-stats.png`
5. `soul-eater-ring-soma-preview.png`
6. `soul-eater-row-82-luck-test.png`
7. `surcoat-price-test-1234.png`
8. `surcoat.png`
9. `thief-ring-nathan-preview.png`
10. `thief-ring.png`
11. `three-7s-lck-test.png`

Part 4: [PDF](lucky-set/reports/harmony-screenshot-evidence-part-4.pdf), SHA-256 `965180E8467FAEF0EF9C24267B8B44D6A2EC449820BB1BE8CFD908D4A9CB8634`. Pages 2–11 respectively:

1. `three-7s.png`
2. `three7s-availability-test-1234.png`
3. `zombie-bishamon-raiment-test.png`
4. `zombie-ebisu-raiment-test.png`
5. `zombie-lucky-boots-luck-test.png`
6. `zombie-no-luck-gear-baseline.png`
7. `zombie-thief-ring-one-confirmed.png`
8. `zombie-thief-ring-one.png`
9. `zombie-thief-ring-two-confirmed.png`
10. `zombie-three-7s-luck-test.png`

## Drop report archive mapping

The historical journal retains original `lucky-set/reports/` links. The following project-export names correspond to sections in the [drop threshold and result-object archive](DROP_RESULT_RESEARCH.md), even if standalone copies are later removed:

- `drop-threshold-context-265141d6f93541cc92570bada04eb80a.txt` — Threshold report.
- `drop-identifiers-e3fa2e13ce70458b9d30f9149e3b91e7.txt` — Identifiers report.
- `drop-result-handler-5fb22300731f4d7c8bec2d09d660b9b8.txt` — Handler report.
- `drop-object-initializer-e2fe6d85e18f4384af3bfcad13b0f7b1.txt` — Initializer report.

The saved archive was 245,808 bytes on 2026-11-29; its four project exports were independently reconstructed byte-for-byte. The archive's included PowerShell recovery procedure has not itself been run. The four standalone project copies were no longer present when checked on 2026-11-29; historical links to them may no longer resolve.

## Index-10 descriptor report archive mapping

The historical journal retains original `lucky-set/reports/` links. These filenames correspond to sections in the [index-10 descriptor and manager archive](INDEX10_DESCRIPTOR_RESEARCH.md), even if standalone copies are later removed:

- `index10-descriptor-global-f986d09e1e12457884259823c6b21af4.txt` — Global report.
- `index10-descriptor-users-e194e882f9544908bdf07c183d44161a.txt` — Users report.
- `index10-manager-loading-7685561fb8c84b92a32b4b0bc505f043.txt` — Loading report.

The saved archive was 232,023 bytes on 2026-11-29; all three project exports were independently reconstructed byte-for-byte. Its PowerShell recovery procedure has not itself been run. The three standalone project copies were no longer present when checked on 2026-11-29. These are static traces and preserve their original scan limits, uncertainty and correction history.

## Soma and equipment trace report mapping

Eleven complete reports are preserved in [SOMA_EQUIPMENT_TRACE_REPORTS.md](SOMA_EQUIPMENT_TRACE_REPORTS.md), with original bytes, byte offsets and project-export SHA-256 hashes. The saved document was checked against all eleven individual project files on 2026-11-29. Its PowerShell recovery procedure has not been run. Original paths below are historical paths under `lucky-set/reports/`; if separate project copies are removed, find the exact filename in the consolidated document:

- `soma-index-10-14-functions-b6b4e147e6384cd1836003db64be571d.txt`
- `soma-index-wrapper-callers-5d5f3aa59f694ac1b5a08692e398ef0a.txt`
- `soma-vtable-340-callers-fab04b1bc1724e32b3827dc50d9ebde0.txt`
- `soul-332-owner-registration-a8eab27874064fc786cd4fe57fc48d67.txt`
- `soul-332-receiver-provenance-673ec37726c24ab7a2c1a2dcc643ee9b.txt`
- `soul-equipment-id-provenance-ac69b97d07444819b5994c7e8920a946.txt`
- `soul-handle-registry-setup-2176e1feb0f24fa3ac616c60cf3f6914.txt`
- `soul-menu-index-provenance-128684bba9044c6da51566adfe582593.txt`
- `soul-menu-index-targets-816d127dd3e64622a08e3eff38543144.txt`
- `soul-owner-handle-init-bdab4b3f992f4b3a93130cd124d0e1ea.txt`
- `soul-registry-init-equip-helper-adb1409e7d84449e87524ee0500a891f.txt`

These are static traces with individual scope limits; they do not establish runtime behavior or object identities. Keep and check an independent backup before removing individual reports. The consolidated document's recorded byte offsets are invalidated by edits or newline normalization; preserve the exact bytes for recovery.

## Documentation migration

The Lucky Set specification and early implementation plan have been consolidated into [LUCKY_SET.md](LUCKY_SET.md); the prototype and research journals still contain material not consolidated there. The function index, data formats, and test-results references are partial; expand them incrementally as source material is checked. The original nine-document proposal was a target organization, not a reason to discard details or merge unrelated references blindly.

Before deleting any project copy, verify the local archive and preserve details needed to reproduce and interpret the evidence, including scope, uncertainty, hashes, tool versions and relevant filenames. Documentation is not a lossless replacement for screenshots, raw reports, source, or working scripts. No automatic deletion has been performed.

## Paths and case

Project paths are case-sensitive in this documentation. The user's PowerShell session is always in the existing `Research` folder; local scripts and generated output belong there unless she specifies otherwise. Do not create a nested `Research` folder or assume the working directory is the game root. Project storage is separate from the user's game installation and local archive. See [AGENTS.md](AGENTS.md) before running or modifying anything.
