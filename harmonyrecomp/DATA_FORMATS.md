# Harmony research — data formats

**Consolidation in progress.** This document covers two historical GURD layout reports and a separate historical player-definition sample, not all player data formats, record fields, text banks, installed mods or later experiments. Keep the original reports in a verified local archive, as well as the raw assets, scripts, screenshots and research journals.

## Player definition: historical sample and static record chain

On 2026-11-29 a user-reported reduced Rex probe read a NUL-terminated ASCII string at guest `0x821E9280`: `game:\data\player\player_default.def`. The guest address is the first resource argument to `sub_8259C750` on one static `sub_8245BFA8` branch; neither the probe nor the static trace proves which file the running game actually resolves. The probe's patch application was unverified. See [Rex diagnostics](lucky-set/reports/rex-clang-link-probe-result.md) and [the earlier source trace](lucky-set/RESEARCH.md).

An independent parse of the historical hex dump in [PLAYER_HEX_EXPORTS.md](PLAYER_HEX_EXPORTS.md) reconstructed 1,216 contiguous bytes, SHA-256 `CA8970C0031F63A5B5E06DFE67795E0F7C7F99F5480CBEF320E4F37F4F22FB2A`. This reconstruction is of the earlier editor-docs sample, not a current reading of any installed file. Its digest also equals the `expect_sha256` shown for a `data/player/player_default.def` entry in an unrelated [historical mod manifest export](MOD_EDITOR_EXPORTS.md); equality does not prove either file was used at runtime or that the manifest was active.

The first big-endian word is 6. Starting at offset 4, all six records fit the traced variable stride `140 + 4 * byte[record+137]` exactly, with no bytes left over. A 16-byte field at record +104 starts with the shown ASCII name; the candidate big-endian halfword at +40 is the input mask of the observed construction path:

| Index | Start (file offset) | Name | +0 BE word | +40 mask | +137 byte | Next offset |
|---|---|---|---:|---|---:|---|
| 0 | `0x004` | Soma | 1 | `0x7FFF` | 50 | `0x158` |
| 1 | `0x158` | Alucard | 2 | `0x4FFF` | 5 | `0x1F8` |
| 2 | `0x1F8` | Jonathan | 3 | `0x4FFC` | 12 | `0x2B4` |
| 3 | `0x2B4` | Shanoa | 6 | `0x4FFF` | 4 | `0x350` |
| 4 | `0x350` | Charlotte | 7 | `0x4FFC` | 22 | `0x434` |
| 5 | `0x434` | AxeArmor | 16 | `0x0000` | 0 | `0x4C0` |

The +0 values were read from the historical hex export at these record starts, not from a newly uploaded installation asset. On 2026-11-29 the user reported a resolved-path, pre/post SHA-256-checked instruction-only extraction of `sub_8245D4A8` from `generated/default/harmonyrecomp_recomp.21.cpp` (SHA-256 `8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD`, definition lines 12374–12968). Its instructions save the output pointer from r3 in r31, load a word from input r5+0 and store it to output r31+0. They also form the global mask `1 << source+0` and OR it into collection-object +16, subject to the emitted shift semantics and valid global pointer. The captured constructor transcript is user-supplied, not an independently uploaded source or proof of execution. If the source pointer on the relevant helper-called path actually points to one of these unchanged records, the destination +0 is that record's word: e.g. Soma's is 1. It is a record key, not the zero-based file ordinal or necessarily the live collection index. File order, insertion conditions, dynamic loads, subsequent changes and the active runtime record are not established.

Separately, `sub_822244B0` takes its record-lookup success path only for a key byte below 16; consequently the historical AxeArmor +0 value 16 would fail that condition if supplied through this path, even if a matching record existed. Other paths can handle indices and keys differently. This comparison is static, not evidence of AxeArmor's live behavior.

For this historical Soma record, the mask occupies file offsets `0x2C–0x2D`; bits 0–14 are all set. Its 15 big-endian words at record +44 are `00000038 00000038 00000000 000002F1 00000000 00000000 00000000 00000000 0000068A 00000000 00000000 00000000 00000000 00000000 00000000`. Static `sub_8245D4A8` expands mask bits 0–14 into destination +712..+726 and copies the 60 bytes to +728..+787, conditional on the selected input buffer actually corresponding to this record. This is a strong format fit, not an observed live buffer or proof of the words' item semantics, menu selection, Soul Eater behavior, DLC/overlay data, or compatibility. The second loader branch uses a dynamic name and is not identified by the first string.

### Current loose base-file check

On 2026-11-29 the user reported a read-only PowerShell inspection of `assets\data\player\player_default.def` in the game root. The reported file was 1,216 bytes; SHA-256 before reading, of the in-memory bytes, and after reading was `CA8970C0031F63A5B5E06DFE67795E0F7C7F99F5480CBEF320E4F37F4F22FB2A`, matching the historical reconstruction above. The printed six names, record boundaries, +40 masks and +137 bytes agree with the historical table, including zero bytes remaining; the 15 reported Soma +44 words also match. This is a user-supplied console result; the current asset itself was not uploaded or independently hashed here. Matching hashes support byte identity with the reconstructed sample, not proof of what the game resolves or loads.

Conditional on the relevant runtime record being constructed from this unmodified Soma source using the traced path, source mask `0x7FFF` would initialize all 15 destination flags to 1, including indices 6 and 7 used by the candidate menu mappings. The live snapshot below subsequently measured the selector and flags, but it does not establish asset provenance, a ring's actual menu slot, equipment-handle preservation, or a drop effect; the dynamically selected second loading branch and active overlays remain unresolved.

### User-reported live selector snapshot, 2026-11-29

The user reported running [the read-only live selector diagnostic](lucky-set/inspect-live-selector.ps1) during a Soma session after being instructed to open Defensive Gear. She subsequently reported that Gambler Glasses were equipped in the head slot during this snapshot. This is user-reported loadout context, not an equipment ID or item state read by the diagnostic; other equipped items are not established by this note. The prior screenshot showed Soma in the pause menu, not the contents of Defensive Gear; the precise screen during the read is not independently captured. The script checks the runtime's on-disk fingerprint and two anchor tables, then attempts two consecutive reads. The following is the complete program output as supplied by the user, not an independently captured raw file; the script was not independently execution-tested here. Process addresses and PID are session-specific. Disk hashes identify files at the recorded paths, not the in-memory image or all loaded code.

```text
Target PID: 44256
Executable: D:\Games\Retro\Recompiles\harmonyrecomp\harmonyrecomp.exe
Executable file SHA-256 (disk fingerprint): 93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B
Process start: 2026-11-29T18:59:26.4661440+01:00
Loaded runtime path: D:\Games\Retro\Recompiles\harmonyrecomp\rexruntime.dll
Loaded runtime file SHA-256 (disk fingerprint): 5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD

Reading bounded live-state candidates...
Both 15-word anchor tables matched at one candidate host mapping base: 0x100000000
Selector guest 0x82933588: +4032 index=0, +4033 key byte=1, +4034=0, +17120 key byte=1
Collection guest pointer=0x40B18230, start=0x40B32170, end(exclusive)=0x40B34A78, count=13
Record index | +0 key (u32) | +712..+726 raw bytes
> 0 | 1 (0x00000001) | 01 01 01 01 01 01 01 01 01 01 01 01 01 01 01
  1 | 2 (0x00000002) | 01 01 01 01 01 01 01 01 01 01 01 01 00 01 01
  2 | 3 (0x00000003) | 00 00 01 01 01 01 01 01 01 01 01 01 00 00 01
  3 | 4 (0x00000004) | 00 00 01 01 01 01 01 01 01 01 01 01 00 00 01
  4 | 5 (0x00000005) | 00 00 01 01 01 01 01 01 01 01 01 01 00 00 01
  5 | 6 (0x00000006) | 01 01 01 01 01 01 01 01 01 01 01 01 00 00 01
  6 | 7 (0x00000007) | 00 00 01 01 01 01 01 01 01 01 01 01 00 00 01
  7 | 8 (0x00000008) | 00 00 01 01 01 01 01 01 01 01 01 01 00 00 01
  8 | 9 (0x00000009) | 00 00 01 01 01 01 01 01 01 01 01 01 00 00 01
  9 | 10 (0x0000000A) | 00 00 01 01 01 01 01 01 01 01 01 01 00 00 01
  10 | 11 (0x0000000B) | 00 00 01 01 01 01 01 01 01 01 01 01 00 00 01
  11 | 12 (0x0000000C) | 00 00 01 01 01 01 01 01 01 01 01 01 01 01 01
  12 | 16 (0x00000010) | 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
Two consecutive snapshots agreed. This is not an atomic snapshot or proof of loaded asset provenance.
The > marker is the reported selector index, not independent proof of character identity.
```

The reported selector index 0 points to record 0, whose +0 key is 1; both reported key bytes are also 1. The 15 flag bytes are all 1, consistent with the historical Soma key and mask. Conditional on the static predicate, matching runtime code/addresses, valid stable state and an input candidate in 0–14, this snapshot would return 1 for every candidate, including 12 and 13; it does not prove any invocation occurred or identify the current menu index. Two matching reads are not atomic and do not establish that the bytes were used at any particular later instant. The 13-record count exceeds the six historical base records, but does not identify the source of extra records or prove which loader branch ran.

For comparison, historical Alucard has key 2 and source mask `0x4FFF`: bits 12 and 13 are zero. The live key-2 record reports flag 12 = 0 but flag 13 = 1 (equivalent mask `0x6FFF` for these 15 Boolean bytes). This discrepancy shows the recorded key-2 flags are not identical to the historical key-2 mask; it does not identify a character, cause, loader branch, overlay or later write. The live key-1 match likewise does not prove use of the loose file. No equipment menu object, selected slot, actual ring ID, equipment owner/handle, loaded source path or drop calculation was read.

## GURD armor tables: what the reports establish

- The sampled version-1 base table reports 231 rows beginning at index 0; its reported SHA-256 is `E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050`. This is a historical measurement, not a current verification of any local file.
- Four sampled official DLC tables report ranges 231–235, 236–239, 240–244 and 245–249. These measurements do not cover every installed mod, archive, overlay, runtime registration or save limit. Index 250 is a candidate, not universally free or safe.
- The measured lengths fit both a 16-byte header + 78-byte rows + 4-byte final word and a 20-byte header + 78-byte rows. **Length alone cannot distinguish them.** Sample bytes and subsequent research support the latter as a candidate runtime interpretation, conditional on the selected runtime table pointer corresponding to the file start; do not treat pointer provenance as established by the static layout report.
- Later Three 7s in-game tests support a LCK halfword at candidate runtime row +54, price at +66, and a shop-availability-related field at +74 for the tested item and conditions. The first test used an older 16-byte row convention, so its +58 is the same file offset as 20-byte-based +54. The positive price/availability test changed both fields together; it does not establish every value or every item. See [research journal](lucky-set/RESEARCH.md) and [prototype history](lucky-set/LUCKY_ARMOR_PROTOTYPE.md) for the sequence, assumptions and later corrections.
- A one-row package-builder probe produced a 78-byte recipe row after a 16-byte prefix followed by the requested four-byte final word. If the 20-byte runtime interpretation is correct, recipe row +4..+77 maps to the first 74 runtime row bytes, and the final word maps to runtime +74..+77. This arithmetic is specific to the tested one-row construction; do not extrapolate blindly to multiple rows. The inspection itself did not establish runtime registration or save safety. See [test results](TEST_RESULTS.md).
- The [armor index and text research companion](ARMOR_TEXT_RESEARCH.md) contains the normalized loose index and text scan transcript; it is not transcribed in this document. Its scope is loose official/content tables and bounded English-bank prefixes; it did not inspect all archives or establish runtime behavior or decode the text banks.

## Historical report transcriptions

The following are text transcriptions of two project reports, revision 1, dated 2026-11-28. Report content is retained, but leading/trailing blank lines are trimmed and line endings are normalized; original encoding/BOM, line endings and project revision history are not preserved. Historical Windows paths describe where the scan found files; they are not instructions to modify those paths. The original raw files should remain in a verified local archive.

### Official DLC ranges

Original project path: `harmonyrecomp/research/guard-dlc-ranges-20261128-171003.txt`.

```text
File           : D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat
Version        : 1
First          : 236
Count          : 4
Last           : 239
Length         : 332
ExpectedLength : 332
LengthMatches  : True

File           : D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat
Version        : 1
First          : 231
Count          : 5
Last           : 235
Length         : 410
ExpectedLength : 410
LengthMatches  : True

File           : D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat
Version        : 1
First          : 240
Count          : 5
Last           : 244
Length         : 410
ExpectedLength : 410
LengthMatches  : True

File           : D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat
Version        : 1
First          : 245
Count          : 5
Last           : 249
Length         : 410
ExpectedLength : 410
LengthMatches  : True
```

### Base and official DLC package layout

Original project path: `harmonyrecomp/research/lucky-package-layout-20261128-191925.txt`.

```text
Read-only Lucky Set GURD package layout comparison
Both 16-byte/trailer and 20-byte interpretations fit these lengths; row and global-index labels are candidates.
Does not determine text mapping, runtime load behavior, purchase behavior, or safe index ranges.

=== D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat ===
SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
Version=1; count=231; first=0; bytes=18038; expected 20+count*78=18038; matches=True
First 20 bytes: 47 55 52 44 00 00 00 01 00 00 00 E7 00 00 00 00 00 00 00 00
Final 4 bytes:  00 00 00 E6
Row ordinal 139; global-index candidate 139; offsets 16-based=0x2A6A, 20-based=0x2A6E
  16-based first 8:  00 00 00 BF 00 00 00 98
  20-based first 8:  00 00 00 98 00 00 00 98
  20-based +12..19:  00 02 00 00 00 00 01 E1
  20-based +52..61:  00 00 00 05 00 00 00 07 00 12
  20-based +66..77:  00 00 4E 20 00 00 00 04 00 00 00 C5
Row ordinal 140; global-index candidate 140; offsets 16-based=0x2AB8, 20-based=0x2ABC
  16-based first 8:  00 00 00 C5 00 00 00 99
  20-based first 8:  00 00 00 99 00 00 00 99
  20-based +12..19:  00 02 00 00 00 00 07 FF
  20-based +52..61:  00 00 00 07 00 07 00 07 00 07
  20-based +66..77:  00 00 00 00 00 00 00 04 00 00 00 D2
Row ordinal 141; global-index candidate 141; offsets 16-based=0x2B06, 20-based=0x2B0A
  16-based first 8:  00 00 00 D2 00 00 00 9A
  20-based first 8:  00 00 00 9A 00 00 00 9A
  20-based +12..19:  00 02 00 00 00 00 01 E0
  20-based +52..61:  00 00 00 00 00 00 00 05 00 11
  20-based +66..77:  00 00 4E 20 00 00 00 04 00 00 00 C2
Row ordinal 194; global-index candidate 194; offsets 16-based=0x3B2C, 20-based=0x3B30
  16-based first 8:  00 00 00 94 00 00 00 D4
  20-based first 8:  00 00 00 D4 00 00 00 D4
  20-based +12..19:  00 02 00 00 00 00 01 E0
  20-based +52..61:  00 03 00 00 00 00 00 00 00 0B
  20-based +66..77:  00 00 2A F8 00 00 00 03 00 00 00 A9
Row ordinal 195; global-index candidate 195; offsets 16-based=0x3B7A, 20-based=0x3B7E
  16-based first 8:  00 00 00 A9 00 00 00 D5
  20-based first 8:  00 00 00 D5 00 00 00 D5
  20-based +12..19:  00 02 00 00 00 00 07 FF
  20-based +52..61:  00 00 00 00 00 03 00 02 00 09
  20-based +66..77:  00 00 18 38 00 00 00 02 00 01 00 99
Row ordinal 196; global-index candidate 196; offsets 16-based=0x3BC8, 20-based=0x3BCC
  16-based first 8:  00 01 00 99 00 00 00 D6
  20-based first 8:  00 00 00 D6 00 00 00 D6
  20-based +12..19:  00 02 00 00 00 00 07 FF
  20-based +52..61:  00 00 00 00 00 00 00 00 00 01
  20-based +66..77:  00 00 01 90 00 00 00 01 00 01 00 86

=== D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat ===
SHA-256: 8D2B336D302D6D8CA1DCD7771FBBEBA56F417B5D16826523056690C6468B2F7C
Version=1; count=4; first=236; bytes=332; expected 20+count*78=332; matches=True
First 20 bytes: 47 55 52 44 00 00 00 01 00 00 00 04 00 00 00 EC 00 00 00 00
Final 4 bytes:  00 00 00 00
Row ordinal 0; global-index candidate 236; offsets 16-based=0x10, 20-based=0x14
  16-based first 8:  00 00 00 00 00 00 00 00
  20-based first 8:  00 00 00 00 00 00 00 00
  20-based +12..19:  00 05 00 14 00 00 07 FF
  20-based +52..61:  00 00 00 00 00 00 00 00 00 00
  20-based +66..77:  00 00 00 00 00 00 00 03 00 00 00 00
Row ordinal 1; global-index candidate 237; offsets 16-based=0x5E, 20-based=0x62
  16-based first 8:  00 00 00 00 00 00 00 01
  20-based first 8:  00 00 00 01 00 00 00 01
  20-based +12..19:  00 04 00 01 00 00 07 FF
  20-based +52..61:  00 00 00 00 00 05 00 05 00 05
  20-based +66..77:  00 00 00 00 00 00 00 05 00 00 00 00
Row ordinal 2; global-index candidate 238; offsets 16-based=0xAC, 20-based=0xB0
  16-based first 8:  00 00 00 00 00 00 00 02
  20-based first 8:  00 00 00 02 00 00 00 02
  20-based +12..19:  00 03 00 0B 00 00 07 FF
  20-based +52..61:  00 00 00 05 00 0F 00 00 00 05
  20-based +66..77:  00 00 00 00 00 00 00 04 00 00 00 00

=== D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat ===
SHA-256: AC17AEA3FB0B7C494A7475994D0490D97B359CA18719BFC3F8EBB6077B495CE8
Version=1; count=5; first=231; bytes=410; expected 20+count*78=410; matches=True
First 20 bytes: 47 55 52 44 00 00 00 01 00 00 00 05 00 00 00 E7 00 00 00 00
Final 4 bytes:  00 00 00 00
Row ordinal 0; global-index candidate 231; offsets 16-based=0x10, 20-based=0x14
  16-based first 8:  00 00 00 00 00 00 00 00
  20-based first 8:  00 00 00 00 00 00 00 00
  20-based +12..19:  00 03 00 00 00 00 02 1C
  20-based +52..61:  00 03 00 00 00 32 00 00 00 08
  20-based +66..77:  00 00 00 00 00 00 00 05 00 00 00 00
Row ordinal 1; global-index candidate 232; offsets 16-based=0x5E, 20-based=0x62
  16-based first 8:  00 00 00 00 00 00 00 01
  20-based first 8:  00 00 00 01 00 00 00 01
  20-based +12..19:  00 01 00 1C 00 00 07 FF
  20-based +52..61:  00 00 00 00 00 00 00 00 00 05
  20-based +66..77:  00 00 00 00 00 00 00 04 00 00 00 00
Row ordinal 2; global-index candidate 233; offsets 16-based=0xAC, 20-based=0xB0
  16-based first 8:  00 00 00 00 00 00 00 02
  20-based first 8:  00 00 00 02 00 00 00 02
  20-based +12..19:  00 04 00 02 00 00 07 FF
  20-based +52..61:  00 00 00 00 00 00 00 00 00 05
  20-based +66..77:  00 00 00 00 00 00 00 04 00 00 00 00

=== D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat ===
SHA-256: D5892061DF4A6C842443B04EC9DD4A57780E6D1E30EB63070CB9C0B6540AEC72
Version=1; count=5; first=240; bytes=410; expected 20+count*78=410; matches=True
First 20 bytes: 47 55 52 44 00 00 00 01 00 00 00 05 00 00 00 F0 00 00 00 00
Final 4 bytes:  00 00 00 00
Row ordinal 0; global-index candidate 240; offsets 16-based=0x10, 20-based=0x14
  16-based first 8:  00 00 00 00 00 00 00 00
  20-based first 8:  00 00 00 00 00 00 00 00
  20-based +12..19:  00 02 00 21 00 00 02 1C
  20-based +52..61:  00 00 00 05 00 1E 00 1E 00 1D
  20-based +66..77:  00 00 00 00 00 00 00 05 00 00 00 00
Row ordinal 1; global-index candidate 241; offsets 16-based=0x5E, 20-based=0x62
  16-based first 8:  00 00 00 00 00 00 00 01
  20-based first 8:  00 00 00 01 00 00 00 01
  20-based +12..19:  00 01 00 21 00 00 02 1C
  20-based +52..61:  00 00 00 05 00 0A 00 0A 00 0A
  20-based +66..77:  00 00 00 00 00 00 00 05 00 00 00 00
Row ordinal 2; global-index candidate 242; offsets 16-based=0xAC, 20-based=0xB0
  16-based first 8:  00 00 00 00 00 00 00 02
  20-based first 8:  00 00 00 02 00 00 00 02
  20-based +12..19:  00 04 00 01 00 00 02 1C
  20-based +52..61:  00 00 00 03 00 08 00 08 00 08
  20-based +66..77:  00 00 00 00 00 00 00 04 00 00 00 00

=== D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat ===
SHA-256: F76B6F71A39C0DED5AE3DDF2F3C7092BEDA34B7AE69B5F77A61104FC4041CB02
Version=1; count=5; first=245; bytes=410; expected 20+count*78=410; matches=True
First 20 bytes: 47 55 52 44 00 00 00 01 00 00 00 05 00 00 00 F5 00 00 00 00
Final 4 bytes:  00 00 00 00
Row ordinal 0; global-index candidate 245; offsets 16-based=0x10, 20-based=0x14
  16-based first 8:  00 00 00 00 00 00 00 00
  20-based first 8:  00 00 00 00 00 00 00 00
  20-based +12..19:  00 02 00 06 00 00 06 1C
  20-based +52..61:  00 00 00 00 00 00 00 1E 00 19
  20-based +66..77:  00 00 00 00 00 00 00 05 00 00 00 00
Row ordinal 1; global-index candidate 246; offsets 16-based=0x5E, 20-based=0x62
  16-based first 8:  00 00 00 00 00 00 00 01
  20-based first 8:  00 00 00 01 00 00 00 01
  20-based +12..19:  00 01 00 06 00 00 06 1C
  20-based +52..61:  00 00 00 00 00 00 00 1E 00 0A
  20-based +66..77:  00 00 00 00 00 00 00 05 00 00 00 00
Row ordinal 2; global-index candidate 247; offsets 16-based=0xAC, 20-based=0xB0
  16-based first 8:  00 00 00 00 00 00 00 02
  20-based first 8:  00 00 00 02 00 00 00 02
  20-based +12..19:  00 04 00 01 00 00 06 1C
  20-based +52..61:  00 00 00 00 00 00 00 0A 00 08
  20-based +66..77:  00 00 00 00 00 00 00 05 00 00 00 00

DLC armor files found: 4
```
