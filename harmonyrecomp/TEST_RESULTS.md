# Harmony research — test results

**Consolidation in progress.** This document transcribes eleven early Lucky Armor, Boots and MP-selector package-inspection reports and summarizes the subsequent MP-recovery comparisons. It is not a complete test history; retain the research journal, prototype history, other reports, and scripts until separately reviewed.

## MP-recovery comparisons — screenshots and user reports

The following preserves the findings of the [historical research journal](lucky-set/RESEARCH.md), sections “Bishamon MP recovery: video comparison”, “Selector-6 MP recovery comparison — user video”, “Selector-0 control MP recovery — user video”, and “Selector 6 MP test: static inspection”. Conditions that are not visible in the images are the user's reports, not independent verification.

- **Bishamon preview:** the image shows LCK 4 → 9, DEF 2 → 3, three resistance values of +10, and a description saying that the raiment increases MP recovery speed. A preview does not prove runtime behavior or the item's candidate table-row identity.
- **Bishamon comparison:** the user reports both runs began at 1 MP. At displayed timecode `00:00:09:27`, the image shows 16 MP with Bishamon versus 12 MP without, according to her identification. Gains of 15 versus 11 differ by 4 MP; the ratio is approximately 1.36 over this interval, not a proven regeneration multiplier. Equipment, starting MP, matched conditions, frame format and exact elapsed time are not independently visible.
- **Selector 6 versus no item:** in the corrected image at displayed `00:00:11:20`, the upper view shows 307 HP and 30 MP and the lower 300 HP and 23 MP. The user identifies the upper run as the selector-6 test item and the lower as no item, and says both started at 0 MP. The 7-MP difference supports a possible effect but does not isolate the selector from the item's other properties. The older comparison image shows the same HUD values at displayed `00:00:21:29`; the corrected image supersedes it for the elapsed-time claim.
- **Selector 0 control:** at displayed `00:00:11:20`, the control image shows 307 HP and 22 MP. The user confirmed the control was on, reported matched equipment and a 0-MP start, and repeated the 22-MP result. Against 30 MP for selector 6, the 8-MP difference strongly supports increased recovery under those reported conditions. The 1-MP difference versus the no-item run may reflect timing or tick alignment; do not overinterpret it. Images do not independently prove equipped items, active mods or starting conditions.
- **Static package checks:** separately inspected 98-byte tables matched expected index-250 variants: selector 6 versus selector 0, magnitude 3, mask `0xFFF`, and +99 LCK. Comparing complete table dumps found one differing byte at file offset `+0x23` (`06` versus `00`); their text-bank hashes differed. These are static outputs, not proof of the packages active during the video, absence of conflicts, decoded text, or save safety. See the MP-selector transcripts below.
- **Timing limitation:** the user described the corrected time as 11 seconds and 20 milliseconds. A source-video properties image shows 60.00 frames/second, 2560 × 1440 and a displayed duration of 35 seconds; the editor's timeline rate and timecode format are unverified. If `00:00:11:20` is hours:minutes:seconds:frames at 60 fps, it denotes about 11.33 seconds, not 11.020 seconds. The source rate alone cannot establish that interpretation. No exact recovery formula, loaded runtime bytes, or coexistence with selector 14 has been established.

### MP-recovery image archive mapping

The [MP-recovery evidence PDF](lucky-set/reports/mp-recovery-evidence.pdf) contains six contextualized images, each also embedded as an original PNG attachment. One screenshot appears per page following the cover:

| Page | Original file under `lucky-set/screenshots/` | Original PNG SHA-256 |
| --- | --- | --- |
| 2 | `bishamon-raiment-luck-preview.png` | `4F266A21C035922C7D2259346D932AB413DE0897B228A300F6B36E6F04C84D9C` |
| 3 | `bishamon-mp-recovery-comparison.png` | `F6B769CD6A79A36BE74885933BCD65F52D336B7CCE4FD293F19DDD349C88D7FB` |
| 4 | `mp-selector-6-with-without-comparison.png` | `CA5EA2A4664381416F9AB0378CA6E96CB01392C95037A5CD9AA31FFB8FB331A4` |
| 5 | `mp-selector-6-corrected-comparison.png` | `8B8EEA5DE81774DCA03D771B54834D798EB2095F7B1EF34BFF9BC43C6B23C8E9` |
| 6 | `mp-selector-6-source-video-properties.png` | `34D2923D9C32072F7DC064A55C98A86F2EF3EFFC7740DDEEA29C35B14351295A` |
| 7 | `mp-selector-0-control-22.png` | `51E5916C90F0EAD2A12B2AB06B893029D33DE90DBF11CD4CD15661CC8A49E195` |

PDF SHA-256: `211C021C868C29120AD5408CD7BEC91CD273727A7290ECA7C95F4B471096DCBC`. The saved project PDF was checked to contain seven pages and six attachments, all byte-identical to the original project PNGs at the time of consolidation. Extraction requires a PDF reader supporting attachments; a visual PDF page is not itself a byte-identical image replacement. The original project screenshot paths are historical if the separate entries are later removed. The PDF is not a substitute for the original source videos, which were not archived here.

## How to interpret the package-inspection transcripts

The following are **static, read-only output inspections**, not evidence of a game launch or proof of active mod identity, text resolution, equipment eligibility, shop behavior or save safety. A marker not found in one searched directory is not proof that a builder failed elsewhere. User-reported game tests are separate; see [Lucky Set](LUCKY_SET.md), the [prototype history](lucky-set/LUCKY_ARMOR_PROTOTYPE.md), and [research journal](lucky-set/RESEARCH.md). The diagnostic clone probe must not be enabled while launching the game.

The transcripts preserve the source reports' text and observed byte dumps, paths, hashes and cautions. Original project paths and revision numbers are recorded in each heading. Line endings in this Markdown are normalized; this is a text transcription, **not** a byte-identical archival copy or preservation of project revision history. Paths printed inside the reports are historical observations, not instructions to write there. Keep the original files in a verified local archive.

## Early package-inspection sequence

| Report filename suffix | Static result | Important limitation |
| --- | --- | --- |
| `194833` | Marker absent in four candidates under the loader-data directory. | A later search in a different content directory found it; the earlier search did not prove generation failed. |
| `195424` | Marker found in a 98-byte one-row table under the content folder. | Does not validate item text lookup or in-game safety. |
| `200404` | Clone diagnostic matched expected table bytes. | Do not launch with this diagnostic enabled; matching bytes do not prove registration, text, shop or save safety. |
| `201809` | Prototype's 98-byte table matched expectations; the English bank differed from the clone probe. | Manually selected output can be stale; bank was not decoded and runtime was not validated by this inspection. |

### Marker search — loader-data directory

Original project source: `harmonyrecomp/research/lucky-builder-output-20261128-194833.txt`, revision 1, updated 2026-11-28.

```text
Lucky builder probe: read-only inspection of generated files
Loader data: D:\Games\Retro\Recompiles\harmonyrecomp\HoD Editor\HoD Editor Files\tools\modloader\loader_data
Search: guardset_dlc*.dat containing 11 22 33 44 55 66 77 88.
A missing match can mean the loader has not generated output, or writes it elsewhere.
This cannot establish item text lookup or in-game safety.

Guard table candidates scanned: 4; probe marker matches: 0
Current base guardset SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
```

### Marker search — content directory

Original project source: `harmonyrecomp/research/lucky-builder-output-20261128-195424.txt`, revision 1, updated 2026-11-28.

```text
Lucky builder probe: read-only inspection of generated files
Loader data: C:\Users\TheGodofCruelty\Documents\harmonyrecomp
Search: guardset_dlc*.dat containing 11 22 33 44 55 66 77 88.
A missing match can mean the loader has not generated output, or writes it elsewhere.
This cannot establish item text lookup or in-game safety.

=== C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\item\guardset_dlc61.dat ===
SHA-256: DFF3CB1C3CCE67FD9927740A0334D2067B4589B1965B74B9AB7B12711E4A7181
Length=98; marker offset=0x10; first=0xFA
Magic=GURD; version=1; count=1
At recipe row +8:  F4 02 00 00
At recipe row +58: 00 63
At recipe row +70: 00 00 04 D2
Final 4 bytes:     00 01 00 D2
0000: 47 55 52 44 00 00 00 01 00 00 00 01 00 00 00 FA
0010: 11 22 33 44 55 66 77 88 F4 02 00 00 00 00 00 00
0020: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0040: 00 00 00 00 00 00 00 00 00 00 00 63 00 00 00 00
0050: 00 00 00 00 00 00 00 00 04 D2 00 00 00 00 00 01
0060: 00 D2
Nearby English text bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\text\textres61_en.txrc; bytes=128; SHA-256=5C9B5032DE31CF9679969D7F7B20DFEBA4B2548299704887F342797B94BF3B6B

Guard table candidates scanned: 5; probe marker matches: 1
Current base guardset SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
```

### Clone diagnostic comparison

Original project source: `harmonyrecomp/research/lucky-clone-output-20261128-200404.txt`, revision 1, updated 2026-11-28.

```text
Lucky clone probe: read-only comparison; do not launch the game with the probe enabled
Content root: C:\Users\TheGodofCruelty\Documents\harmonyrecomp
Base SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
Expected: cloned source recipe row 140 with requested overrides; one-row GURD first=250.
A matching table confirms bytes only, not registration, text lookup, shop behavior or save safety.
Guard table candidates: 5; enumeration errors: 0

Candidate: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\item\guardset_dlc61.dat
SHA-256: 84F4F48A719D03BCC16E8F21C9D0826F4D6C36EA1ED2CF02D121FD45C229FF9C
Exact expected clone bytes: True; differing bytes: 0
0000: 47 55 52 44 00 00 00 01 00 00 00 01 00 00 00 FA
0010: 00 00 00 00 00 00 00 00 00 00 00 00 00 CB 00 01
0020: 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0040: 00 00 00 00 00 00 00 00 00 00 00 63 00 07 00 07
0050: 00 07 00 0A 00 8C 00 00 04 D2 00 00 00 04 00 01
0060: 00 D2
English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\text\textres61_en.txrc; bytes=128; SHA-256=C74DC83C1600ECD54B60E870C77EAFCE5D1729364C75F30AC0CA9C63A6B401DB

First=250 one-row GURD candidates: 1
```

### Initial Lucky Armor prototype inspection

Original project source: `harmonyrecomp/research/lucky-armor-prototype-inspect-20261128-201809.txt`, revision 1, updated 2026-11-28.

```text
Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation
Selected package folder: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61
Package number inferred from folder and filenames: 61
Clean base SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
Selection is manual: files could be stale or from another mod. Verify active loader entry separately.
The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.

Table: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\item\guardset_dlc61.dat
Table bytes: 98; SHA-256: 84F4F48A719D03BCC16E8F21C9D0826F4D6C36EA1ED2CF02D121FD45C229FF9C
Exact expected table: True; differing common bytes: 0; expected length: 98
0000: 47 55 52 44 00 00 00 01 00 00 00 01 00 00 00 FA
0010: 00 00 00 00 00 00 00 00 00 00 00 00 00 CB 00 01
0020: 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0040: 00 00 00 00 00 00 00 00 00 00 00 63 00 07 00 07
0050: 00 07 00 0A 00 8C 00 00 04 D2 00 00 00 04 00 01
0060: 00 D2

English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\text\textres61_en.txrc
Bank bytes: 144; SHA-256: 5FB24917DE580A039B061CD22B2ABF3288D0517343EB7CFADC756F8DFE4A31D7
Matches earlier clone-probe bank hash: False
Bank magic: TXRC
Hex prefix (up to 128 bytes); this does not decode or validate strings:
0000: 54 58 52 43 CD CF 71 3D 00 00 00 01 00 00 00 20
0010: 00 00 00 30 00 00 00 40 00 00 00 50 00 00 00 00
0020: 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 01
0040: 02 C0 00 00 09 C0 00 0B 00 00 00 00 00 00 00 00
0050: EF 49 5D 8B 00 5B 5C C4 D5 35 81 B0 EF 40 57 A6
0060: 04 02 74 C4 D8 2F 8B C9 EA 56 4B A7 13 43 71 F6
0070: C1 36 FB B4 11 7B 68 D9 34 24 9C E1 B4 5A BA B2

Manifest requests group 2 index 0: Lucky Armor
Manifest requests group 3 index 0: Experimental armor that increases luck.
The bank was not decoded. Hash, existence and magic do not prove requested strings or runtime resolution.
English only; no other language banks are included.
No check here proves package registration, conflict absence, shop behavior, character masks, or save safety.
```

## Nathan, speed, boots and MP-selector package inspections

Seven further static reports follow in chronological order. The first Nathan comparison failed: the selected table retained the earlier mask. The subsequent comparison matched the expected table. The speed, boots and MP reports also matched their expected 98-byte tables. None of these static comparisons independently establishes which mod was active or what happened in game. Separate, later gameplay evidence and its conditions are in the prototype history and research journal.

The MP variants' report text states that the **table** variants should differ only at file byte `+0x23`; the English banks themselves have different recorded hashes. The reports describe expected fields and hypotheses at the time, not a guarantee of index safety, a proven movement formula, or save safety. All paths are historical observations; retain the original reports in a verified local archive. Transcripts normalize line endings and do not preserve project revision histories.

### Nathan mask: initial mismatch

Original project source: `harmonyrecomp/research/lucky-armor-nathan-test-inspect-20261128-205009.txt`, revision 1, updated 2026-11-28.

```text
Lucky Armor Nathan test: static output inspection; NOT runtime or save-safety validation
Selected package folder: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61
Package number inferred from folder and filenames: 61
Clean base SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
Selection is manual: files could be stale or from another mod. Verify active loader entry separately.
Expected mask: 00 00 0F FF at file +0x24. This differs from the earlier prototype by one bit. Table bytes alone cannot prove active package identity.

Table: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\item\guardset_dlc61.dat
Table bytes: 98; SHA-256: 84F4F48A719D03BCC16E8F21C9D0826F4D6C36EA1ED2CF02D121FD45C229FF9C
  DIFFERENCE +0x26: expected 0F, got 07
Exact expected table: False; differing common bytes: 1; expected length: 98
0000: 47 55 52 44 00 00 00 01 00 00 00 01 00 00 00 FA
0010: 00 00 00 00 00 00 00 00 00 00 00 00 00 CB 00 01
0020: 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0040: 00 00 00 00 00 00 00 00 00 00 00 63 00 07 00 07
0050: 00 07 00 0A 00 8C 00 00 04 D2 00 00 00 04 00 01
0060: 00 D2

English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\text\textres61_en.txrc
Bank bytes: 144; SHA-256: 5FB24917DE580A039B061CD22B2ABF3288D0517343EB7CFADC756F8DFE4A31D7
Matches earlier clone-probe bank hash: False
Bank magic: TXRC
Hex prefix (up to 128 bytes); this does not decode or validate strings:
0000: 54 58 52 43 CD CF 71 3D 00 00 00 01 00 00 00 20
0010: 00 00 00 30 00 00 00 40 00 00 00 50 00 00 00 00
0020: 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 01
0040: 02 C0 00 00 09 C0 00 0B 00 00 00 00 00 00 00 00
0050: EF 49 5D 8B 00 5B 5C C4 D5 35 81 B0 EF 40 57 A6
0060: 04 02 74 C4 D8 2F 8B C9 EA 56 4B A7 13 43 71 F6
0070: C1 36 FB B4 11 7B 68 D9 34 24 9C E1 B4 5A BA B2

Manifest requests group 2 index 0: Lucky Armor
Manifest requests group 3 index 0: Experimental armor that increases luck.
The bank was not decoded. Hash, existence and magic do not prove requested strings or runtime resolution.
English only; no other language banks are included.
No check here proves package registration, conflict absence, shop behavior, character masks, or save safety.
```

### Nathan mask: subsequent match

Original project source: `harmonyrecomp/research/lucky-armor-nathan-test-inspect-20261128-205457.txt`, revision 1, updated 2026-11-28.

```text
Lucky Armor Nathan test: static output inspection; NOT runtime or save-safety validation
Selected package folder: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61
Package number inferred from folder and filenames: 61
Clean base SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
Selection is manual: files could be stale or from another mod. Verify active loader entry separately.
Expected mask: 00 00 0F FF at file +0x24. This differs from the earlier prototype by one bit. Table bytes alone cannot prove active package identity.

Table: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\item\guardset_dlc61.dat
Table bytes: 98; SHA-256: 4F932B0823F55806838E56CDB3CD70702BC99A1D452384F15C806C083D2C675B
Exact expected table: True; differing common bytes: 0; expected length: 98
0000: 47 55 52 44 00 00 00 01 00 00 00 01 00 00 00 FA
0010: 00 00 00 00 00 00 00 00 00 00 00 00 00 CB 00 01
0020: 00 02 00 00 00 00 0F FF 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0040: 00 00 00 00 00 00 00 00 00 00 00 63 00 07 00 07
0050: 00 07 00 0A 00 8C 00 00 04 D2 00 00 00 04 00 01
0060: 00 D2

English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\text\textres61_en.txrc
Bank bytes: 144; SHA-256: 5FB24917DE580A039B061CD22B2ABF3288D0517343EB7CFADC756F8DFE4A31D7
Matches earlier clone-probe bank hash: False
Bank magic: TXRC
Hex prefix (up to 128 bytes); this does not decode or validate strings:
0000: 54 58 52 43 CD CF 71 3D 00 00 00 01 00 00 00 20
0010: 00 00 00 30 00 00 00 40 00 00 00 50 00 00 00 00
0020: 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 01
0040: 02 C0 00 00 09 C0 00 0B 00 00 00 00 00 00 00 00
0050: EF 49 5D 8B 00 5B 5C C4 D5 35 81 B0 EF 40 57 A6
0060: 04 02 74 C4 D8 2F 8B C9 EA 56 4B A7 13 43 71 F6
0070: C1 36 FB B4 11 7B 68 D9 34 24 9C E1 B4 5A BA B2

Manifest requests group 2 index 0: Lucky Armor
Manifest requests group 3 index 0: Experimental armor that increases luck.
The bank was not decoded. Hash, existence and magic do not prove requested strings or runtime resolution.
English only; no other language banks are included.
No check here proves package registration, conflict absence, shop behavior, character masks, or save safety.
```

### Lucky Armor speed test: magnitude 60

Original project source: `harmonyrecomp/research/lucky-armor-speed-test-inspect-20261128-222554.txt`, revision 1, updated 2026-11-28.

```text
Lucky Armor speed test: static output inspection; NOT runtime or save-safety validation
Selected package folder: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61
Package number inferred from folder and filenames: 61
Clean base SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
Selection is manual: files could be stale or from another mod. Verify active loader entry separately.
Expected file +0x22: 00 01; +0x24: 00 00 0F FF; +0x40: 00 3C. Byte match does not prove active package identity or speed behavior.

Table: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\item\guardset_dlc61.dat
Table bytes: 98; SHA-256: 65F5804BA5F03EA57FB905F38AEA52D1EE58C9DF4B689801EC2822EF92443DCA
Exact expected table: True; differing common bytes: 0; expected length: 98
0000: 47 55 52 44 00 00 00 01 00 00 00 01 00 00 00 FA
0010: 00 00 00 00 00 00 00 00 00 00 00 00 00 CB 00 01
0020: 00 02 00 01 00 00 0F FF 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0040: 00 3C 00 00 00 00 00 00 00 00 00 63 00 07 00 07
0050: 00 07 00 0A 00 8C 00 00 04 D2 00 00 00 04 00 01
0060: 00 D2

English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\text\textres61_en.txrc
Bank bytes: 144; SHA-256: 5FB24917DE580A039B061CD22B2ABF3288D0517343EB7CFADC756F8DFE4A31D7
Matches earlier clone-probe bank hash: False
Bank magic: TXRC
Hex prefix (up to 128 bytes); this does not decode or validate strings:
0000: 54 58 52 43 CD CF 71 3D 00 00 00 01 00 00 00 20
0010: 00 00 00 30 00 00 00 40 00 00 00 50 00 00 00 00
0020: 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 01
0040: 02 C0 00 00 09 C0 00 0B 00 00 00 00 00 00 00 00
0050: EF 49 5D 8B 00 5B 5C C4 D5 35 81 B0 EF 40 57 A6
0060: 04 02 74 C4 D8 2F 8B C9 EA 56 4B A7 13 43 71 F6
0070: C1 36 FB B4 11 7B 68 D9 34 24 9C E1 B4 5A BA B2

Manifest requests group 2 index 0: Lucky Armor
Manifest requests group 3 index 0: Experimental armor that increases luck.
The bank was not decoded. Hash, existence and magic do not prove requested strings or runtime resolution.
English only; no other language banks are included.
No check here proves package registration, conflict absence, shop behavior, character masks, or save safety.
```

### Lucky Armor speed test: magnitude 100

Original project source: `harmonyrecomp/research/lucky-armor-speed-100-test-inspect-20261128-230650.txt`, revision 1, updated 2026-11-28.

```text
Lucky Armor speed 100 test: static output inspection; NOT runtime or save-safety validation
Selected package folder: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61
Package number inferred from folder and filenames: 61
Clean base SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
Selection is manual: files could be stale or from another mod. Verify active loader entry separately.
Expected file +0x22: 00 01; +0x24: 00 00 0F FF; +0x40: 00 64. Byte match does not prove active package identity or speed behavior.

Table: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\item\guardset_dlc61.dat
Table bytes: 98; SHA-256: 4B63B167016730A538D7DC05DB1C069A892F5DF0E1A09A50258CF7F8D709414D
Exact expected table: True; differing common bytes: 0; expected length: 98
0000: 47 55 52 44 00 00 00 01 00 00 00 01 00 00 00 FA
0010: 00 00 00 00 00 00 00 00 00 00 00 00 00 CB 00 01
0020: 00 02 00 01 00 00 0F FF 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0040: 00 64 00 00 00 00 00 00 00 00 00 63 00 07 00 07
0050: 00 07 00 0A 00 8C 00 00 04 D2 00 00 00 04 00 01
0060: 00 D2

English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\text\textres61_en.txrc
Bank bytes: 144; SHA-256: 5FB24917DE580A039B061CD22B2ABF3288D0517343EB7CFADC756F8DFE4A31D7
Matches earlier clone-probe bank hash: False
Bank magic: TXRC
Hex prefix (up to 128 bytes); this does not decode or validate strings:
0000: 54 58 52 43 CD CF 71 3D 00 00 00 01 00 00 00 20
0010: 00 00 00 30 00 00 00 40 00 00 00 50 00 00 00 00
0020: 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 01
0040: 02 C0 00 00 09 C0 00 0B 00 00 00 00 00 00 00 00
0050: EF 49 5D 8B 00 5B 5C C4 D5 35 81 B0 EF 40 57 A6
0060: 04 02 74 C4 D8 2F 8B C9 EA 56 4B A7 13 43 71 F6
0070: C1 36 FB B4 11 7B 68 D9 34 24 9C E1 B4 5A BA B2

Manifest requests group 2 index 0: Lucky Armor
Manifest requests group 3 index 0: Experimental armor that increases luck.
The bank was not decoded. Hash, existence and magic do not prove requested strings or runtime resolution.
English only; no other language banks are included.
No check here proves package registration, conflict absence, shop behavior, character masks, or save safety.
```

### Lucky Boots test: magnitude 120

Original project source: `harmonyrecomp/research/lucky-boots-test-inspect-20261128-232937.txt`, revision 1, updated 2026-11-28.

```text
Lucky Boots test: static output inspection; NOT runtime or save-safety validation
Selected package folder: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61
Package number inferred from folder and filenames: 61
Clean base SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
Selection is manual: files could be stale or from another mod. Verify active loader entry separately.
Expected index 251; file +0x20=00 04 category, +0x22=00 01 selector, +0x24=00 00 0F FF mask, +0x40=00 78 magnitude, +0x4A=00 63 LCK. Category, index safety and speed formula are unverified.

Table: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\item\guardset_dlc61.dat
Table bytes: 98; SHA-256: 7B7C4EBC6F6CAC7B8A4A7169FE4943BD6C19E28BCAFDB2CEEE071126BD311AE7
Exact expected table: True; differing common bytes: 0; expected length: 98
0000: 47 55 52 44 00 00 00 01 00 00 00 01 00 00 00 FB
0010: 00 00 00 00 00 00 00 00 00 00 00 00 00 CB 00 01
0020: 00 04 00 01 00 00 0F FF 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0040: 00 78 00 00 00 00 00 00 00 00 00 63 00 07 00 07
0050: 00 07 00 0A 00 8C 00 00 04 D2 00 00 00 04 00 01
0060: 00 D2

English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\text\textres61_en.txrc
Bank bytes: 160; SHA-256: B909A60E1FAB4C38F4DC9C495EE42DC7B209F0D158161E45B3915E99D8A9B1D8
Matches earlier clone-probe bank hash: False
Bank magic: TXRC
Hex prefix (up to 128 bytes); this does not decode or validate strings:
0000: 54 58 52 43 CD CF 71 3D 00 00 00 01 00 00 00 20
0010: 00 00 00 30 00 00 00 40 00 00 00 50 00 00 00 00
0020: 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 01
0040: 02 C0 00 00 0E 40 00 0B 00 00 00 00 00 00 00 00
0050: EF 49 5D 8B 00 5B 5F D9 D7 2E 80 B0 EF 40 57 A6
0060: 04 02 74 C4 D8 2F 8B C9 E9 4B 49 BC 12 43 71 F6
0070: C1 36 FB B4 11 7B 68 D9 34 24 9C B2 F8 43 AC BA

Manifest requests group 2 index 0: Lucky Boots
Manifest requests group 3 index 0: Experimental boots that increase luck and movement speed.
The bank was not decoded. Hash, existence and magic do not prove requested strings or runtime resolution.
English only; no other language banks are included.
No check here proves package registration, conflict absence, shop behavior, character masks, or save safety.
```

### MP selector 6 test

Original project source: `harmonyrecomp/research/mp-selector-6-test-inspect-20261129-003511.txt`, revision 1, updated 2026-11-28.

```text
MP Selector 6 Test: static output inspection; NOT runtime or save-safety validation
Selected package folder: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61
Package number inferred from folder and filenames: 61
Clean base SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
Selection is manual: files could be stale or from another mod. Verify active loader entry separately.
Expected file +0x22 selector: 0006; +0x24 mask: 00000FFF; +0x40 magnitude: 0003. Matched variants should differ only at selector byte +0x23.

Table: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\item\guardset_dlc61.dat
Table bytes: 98; SHA-256: FE507DBF04BBE346E65BF6197F43CD564CDFDFC27D696CF5125D5031DBDC40FD
Exact expected table: True; differing common bytes: 0; expected length: 98
0000: 47 55 52 44 00 00 00 01 00 00 00 01 00 00 00 FA
0010: 00 00 00 00 00 00 00 00 00 00 00 00 00 CB 00 01
0020: 00 02 00 06 00 00 0F FF 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0040: 00 03 00 00 00 00 00 00 00 00 00 63 00 07 00 07
0050: 00 07 00 0A 00 8C 00 00 04 D2 00 00 00 04 00 01
0060: 00 D2

English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\text\textres61_en.txrc
Bank bytes: 144; SHA-256: 689E3640DA93321FC670EDD731BF6B07E3D4AD69762A42975DAF577CA740F668
Matches earlier clone-probe bank hash: False
Bank magic: TXRC
Hex prefix (up to 128 bytes); this does not decode or validate strings:
0000: 54 58 52 43 CD CF 71 3D 00 00 00 01 00 00 00 20
0010: 00 00 00 30 00 00 00 40 00 00 00 50 00 00 00 00
0020: 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 01
0040: 03 80 00 00 09 00 00 0E 00 00 00 00 00 00 00 00
0050: EE 6C 1E B4 1C 08 69 96 FD 3C 95 90 F4 44 77 AC
0060: 1D 0A 63 C3 C1 2B 89 9D EA 48 06 85 31 43 77 FB
0070: C3 2D AD B8 0D 61 3A DF 3A 3A 89 F3 E6 5F BC BE

Manifest requests group 2 index 0: MP Test Effect
Manifest requests group 3 index 0: Experimental MP recovery comparison.
The bank was not decoded. Hash, existence and magic do not prove requested strings or runtime resolution.
English only; no other language banks are included.
No check here proves package registration, conflict absence, shop behavior, character masks, or save safety.
```

### MP selector 0 control

Original project source: `harmonyrecomp/research/mp-selector-0-control-inspect-20261129-010016.txt`, revision 1, updated 2026-11-29.

```text
MP Selector 0 Control: static output inspection; NOT runtime or save-safety validation
Selected package folder: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61
Package number inferred from folder and filenames: 61
Clean base SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
Selection is manual: files could be stale or from another mod. Verify active loader entry separately.
Expected file +0x22 selector: 0000; +0x24 mask: 00000FFF; +0x40 magnitude: 0003. Matched variants should differ only at selector byte +0x23.

Table: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\item\guardset_dlc61.dat
Table bytes: 98; SHA-256: 1B91F8D169EC7E6175D6D208483DA0F210B24CDE97A73EAB4B9E21C7570A70F1
Exact expected table: True; differing common bytes: 0; expected length: 98
0000: 47 55 52 44 00 00 00 01 00 00 00 01 00 00 00 FA
0010: 00 00 00 00 00 00 00 00 00 00 00 00 00 CB 00 01
0020: 00 02 00 00 00 00 0F FF 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0040: 00 03 00 00 00 00 00 00 00 00 00 63 00 07 00 07
0050: 00 07 00 0A 00 8C 00 00 04 D2 00 00 00 04 00 01
0060: 00 D2

English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\HoDGameMod_61\data\text\textres61_en.txrc
Bank bytes: 144; SHA-256: 9875B199FEA3E0A7BC37721BD990987D46DCC4CAACC2B736A600EFD5FB582BA7
Matches earlier clone-probe bank hash: False
Bank magic: TXRC
Hex prefix (up to 128 bytes); this does not decode or validate strings:
0000: 54 58 52 43 CD CF 71 3D 00 00 00 01 00 00 00 20
0010: 00 00 00 30 00 00 00 40 00 00 00 50 00 00 00 00
0020: 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00
0030: 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 01
0040: 03 C0 00 00 09 00 00 0F 00 00 00 00 00 00 00 00
0050: EE 6C 1E B4 1C 08 69 96 FB 35 9D 81 E5 5F 5E 91
0060: 15 1F 74 D8 C5 23 82 87 FF 45 4A E8 2C 33 25 EC
0070: C5 21 B4 AB 1A 6A 63 9C 36 38 94 E2 F5 44 A6 A2

Manifest requests group 2 index 0: MP Test Control
Manifest requests group 3 index 0: Experimental MP recovery comparison.
The bank was not decoded. Hash, existence and magic do not prove requested strings or runtime resolution.
English only; no other language banks are included.
No check here proves package registration, conflict absence, shop behavior, character masks, or save safety.
```
