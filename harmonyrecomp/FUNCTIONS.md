# Generated function and equipment-effect reference

Partial reference, 2026-11-29. These are static generated-code traces, not runtime confirmation. Guest addresses are not host addresses or file offsets. Consult the full research journal and remaining raw reports for later findings; this is not a complete function inventory. Future function research and report consolidation may continue in [FUNCTIONS_CONTINUED.md](FUNCTIONS_CONTINUED.md).

## Initial index

- `sub_8246E5F0`: the captured definition calls a 78-byte lookup helper, then reads a halfword at +14 when non-null. Its association with a particular equipment effect is a lead, not runtime proof. The scan reports two incomplete or oversized functions.
- `sub_8245B008`: one captured caller passes `r31+96` as `r4`; the definition passes that sub-buffer onward to an indirect vtable slot at byte offset +332. The candidate +28 provenance, virtual target, and any speed meaning are unverified.
- `sub_8245F690`: an alternate caller constructs a buffer including a signed-byte-to-float store at +28 before calling `sub_8245B008`. A shared offset does not prove identical provenance or behavior.
- DLL reader search: zero hits under a narrow `lfs/lfsu` +28 heuristic in 42 `dll_*` directories; player modules and other access forms were outside that scan. This is not evidence that no module reads the field.
- `sub_8245ECE8`: in the captured selector-24/25 branches, arguments 6 and 18 are reversed; conditional code adds to five float fields. Their gameplay meaning and a composite or rare-drop effect remain unproven.

## Candidate selector-displacement scan, 2026-11-29

A user-reported read-only scan found 24 instruction-comment matches across 66 numbered `generated/default` files. The command checked all sources for hash stability before and after reading and additionally checked files 0, 17 and 21 against known SHA-256 values. This is a user-pasted console transcript, not an independently uploaded report or source. All candidates were printed:

```text
harmonyrecomp_recomp.0.cpp:8139 [sub_822233D8] // stb r30,4032(r31)
harmonyrecomp_recomp.0.cpp:8141 [sub_822233D8] // stb r29,4033(r31)
harmonyrecomp_recomp.0.cpp:10585 [sub_822244B0] // stb r29,4033(r3)
harmonyrecomp_recomp.0.cpp:10590 [sub_822244B0] // stb r30,4032(r3)
harmonyrecomp_recomp.18.cpp:50038 [sub_82411980] // stb r11,4032(r3)
harmonyrecomp_recomp.18.cpp:50043 [sub_82411980] // stb r29,4033(r3)
harmonyrecomp_recomp.22.cpp:10279 [sub_82478148] // stb r3,4032(r28)
harmonyrecomp_recomp.22.cpp:10281 [sub_82478148] // stb r22,4033(r28)
harmonyrecomp_recomp.22.cpp:10738 [sub_82478540] // stb r3,4032(r29)
harmonyrecomp_recomp.22.cpp:10742 [sub_82478540] // stb r27,4033(r29)
harmonyrecomp_recomp.22.cpp:13739 [sub_824797F0] // stw r29,4028(r3)
harmonyrecomp_recomp.22.cpp:17561 [sub_82479998] // stw r26,4028(r3)
harmonyrecomp_recomp.22.cpp:27154 [sub_8247F1A8] // stb r11,4033(r3)
harmonyrecomp_recomp.22.cpp:27169 [sub_8247F1A8] // stb r30,4032(r3)
harmonyrecomp_recomp.22.cpp:27926 [sub_8247F750] // stb r11,4033(r3)
harmonyrecomp_recomp.22.cpp:27932 [sub_8247F750] // stb r11,4032(r3)
harmonyrecomp_recomp.22.cpp:28515 [sub_8247F938] // stb r3,4033(r7)
harmonyrecomp_recomp.22.cpp:28520 [sub_8247F938] // stb r3,4032(r7)
harmonyrecomp_recomp.22.cpp:31174 [sub_824802F8] // stb r27,4032(r3)
harmonyrecomp_recomp.22.cpp:31206 [sub_824802F8] // stb r31,4033(r3)
harmonyrecomp_recomp.55.cpp:41767 [sub_827E1AD8] // stfs f0,4028(r8)
harmonyrecomp_recomp.55.cpp:41785 [sub_827E1B00] // stfs f0,4032(r10)
harmonyrecomp_recomp.61.cpp:1146 [sub_8286D498] // stfs f0,4028(r9)
harmonyrecomp_recomp.61.cpp:1171 [sub_8286D4B8] // stfs f0,4032(r9)
```

The `.0.cpp` paired byte stores in `sub_822233D8` and `sub_822244B0` are first inspection targets, but proximity to `sub_82223348` and matching offsets do not prove the same object. For equal base pointers, a four-byte `stw` or `stfs` at +4028 covers +4028 through +4031, not +4032; an `stb` at +4033 alone does not touch +4032. These are broad displacement matches, not proof of overlap, pointer identity, stored value, branch conditions or live execution. The scan misses, among other cases, eight-byte stores at +4024, indexed operations, different base adjustments, indirect/transitive operations and other modules. See [Lucky Set research](lucky-set/RESEARCH.md) for the preceding +4032 predicate and +4033 key distinction.

## Confirmed selector-object stores, 2026-11-29

The user pasted complete definitions of `sub_82223348` (lines 7839–7923), `sub_822233D8` (7925–8186) and `sub_822244B0` (10493–10701), extracted from `generated/default/harmonyrecomp_recomp.0.cpp`. The reported before/after SHA-256 was `910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5`. This is user-supplied static console output, not an independently uploaded source or runtime test. It supersedes the preceding paragraph's uncertainty about these two specific store base pointers.

- `sub_82223348` returns the same statically addressed object after one-time initialization. `sub_822233D8` saves that returned pointer in r31, and on the displayed normal path writes zero to object +4032 and one to +4033. This establishes a reset/initialization-like path, not the later active selection or its execution order.
- `sub_822244B0` reads the unsigned byte at object +17120 and passes it as a key to `sub_8245C6E8`. The earlier documented helper scans the 808-byte collection for a matching +0 word and returns its zero-based index, or -1. When the input byte is below 16 and the lookup does not return -1, this function stores that key byte at object +4033 and the low byte of the returned index at +4032. It does not explicitly check that the returned index fits in a byte.
- Otherwise, it sets the +4032 value to zero; when the collection pointer and computed count are nonzero, it takes the first record's +0 word as the fallback key, otherwise zero, and stores that key's low byte to +4033 and +17120. The full fallback word is also used earlier for an indexed read, so its semantics and range must not be assumed from the byte stores alone. This describes static branches, not evidence of a valid live collection or a gameplay character identity.
- Remaining questions include the origin and subsequent writes of +17120, direct and indirect callers, other +4032 writers, loading/overlay selection and live execution. The base-file Soma mask, menu/equipment alias, and any soul-drop effect remain conditional or unproven.

## Selector-key displacement and caller scan, 2026-11-29

The user reported six matches from a read-only scan across 66 numbered `generated/default` sources; each was hashed before/after, with files 0, 17 and 21 additionally compared to expected digests. These are user-pasted console results, not uploaded sources or live execution evidence; all six matches were printed.

- `.0.cpp:10609`, `sub_822244B0`: `stb r29,17120(r3)` follows the getter, so this is the previously examined same-object fallback/key write. Source SHA-256 `910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5`.
- `.18.cpp:50055`, `sub_82411980`: `stb r29,17120(r3)` immediately follows a call to `sub_82223348`, confirming the same getter-returned object at this store. Nearby getter-based byte stores target +4032, +4033 and +4034, but their values, control flow and r29 provenance require the complete definition. Source SHA-256 `6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6`. The earlier [menu-index scan](lucky-set/reports/soul-menu-index-provenance-128684bba9044c6da51566adfe582593.txt) also lists several +348 stores in this function, without proving their object identity or a relationship to the selector.
- `.20.cpp:6102`, `sub_8243DD10`, and `.22.cpp:31275`, `sub_824802F8`, contain generated direct invocations of `sub_822244B0`. Their contexts and execution conditions remain to be traced. Reported source SHA-256 values are `C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81` and `BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47`, respectively.
- `.56.cpp:49219`, `sub_827FD7D0`, has `stfs f0,17116(r9)`; with the same base this four-byte store ends at +17119 and does not overlap +17120. `.56.cpp:49249`, `sub_827FD7F0`, has `stfs f0,17120(r8)` but object identity is unproven. Source SHA-256 `92E1432DFC643D63EB24063741E4022D726FC4E15BBB3F78E0B399CC935826B7`.

The scan covered explicit listed displacements, `addi` +17120 and one generated direct-call syntax, not adjusted bases, indexed/indirect/transitive writes and calls, other modules, execution ordering or actual loaded data. A direct call to the getter before a store identifies the static base on that path, not that the path executes live.

## Selection index and key writer: `sub_82411980`, 2026-11-29

The user pasted the complete 1,585-line definition from `generated/default/harmonyrecomp_recomp.18.cpp`, lines 49905–51489; the command reported SHA-256 `6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6` before and after reading. This is user-provided static console output, not an independently uploaded source or an observation of live execution. The next analysis supersedes the previous section's pending provenance for this function.

- The receiver is saved in r31. Its +348 is loaded for dispatch among values 0–5 and later set to transition constants such as 0, 1, 2, 3, 4 and 5. It looks like a state variable in this function. Although the earlier scan also matched +348 here, no receiver identity with the separate equipment-menu object used by `sub_823EBDE0` is established; a matching offset is not evidence that these are the same object or menu slot.
- In the branch for receiver +348 == 5, after a floating-point timer condition, it reads a 32-bit candidate record index from receiver +312. With the global collection present and the unsigned index below the computed `(end-start)/808` count, r30 receives the 32-bit word at selected record +0; otherwise r30 is set to 0. The function then calls `sub_82223348` before each store: getter-object +4032 receives the low byte of the original index, +4033 and +17120 receive the low byte of r30, and +4034 receives the low byte of receiver +328. There is no explicit reset of +4032 when the record lookup fails: the original index is still truncated and stored. The full r30 word, not the truncated byte, is used in subsequent address arithmetic and as argument r4 to `sub_82224DD0`.
- Other paths in this definition increment/decrement or wrap receiver +312 relative to receiver +316 and call other helpers; this is consistent with a selectable list position, but its UI meaning, initial value, count provenance and live range are unverified. The branch also writes receiver +328 into getter-object +17120 + the full record key and calls `sub_82224DD0(getter-object+4120, full-key)`; the helper's record-flag reads are described in [Lucky Set research](lucky-set/RESEARCH.md). This does not establish that the key indexes this area safely for arbitrary/malformed records.
- In the previously traced `sub_823E49A8`, getter-object +4032 indexes the 808-byte collection and its predicate reads a mapped +712..+726 flag. Therefore, conditional on these paths running in the relevant order and the record collection remaining unchanged, this function can select which record the predicate reads. It does not prove a live Soma selection, a specific record key, base-file usage, the absence of later overwrites or a soul-drop effect.
- Subsequent evidence below establishes the record +0 source on the inspected constructor path; whether the selected record used the named loose asset, another source, or later changes remains unresolved. Full source and transcript are not archived byte-for-byte here.

## Record-key source: `sub_8245D4A8`, 2026-11-29

The user supplied instruction comments and branch labels for the complete definition, lines 12374–12968, from resolved `generated/default/harmonyrecomp_recomp.21.cpp`; the reported SHA-256 before/after reading is `8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD`. Unlike earlier full-transcript attempts, the pasted command uses the same freshly resolved path for reading and hashing. It is user-supplied console evidence, not an uploaded source, independent hash verification, full C++ transcript or live trace.

Incoming r3 is copied to r31 and incoming r5 to r30. Before other calls, `lwz r11,0(r5); ... stw r11,0(r31)` copies the 32-bit source word directly into destination record +0. The constructor also ORs `1 << source[+0]` into global collection-object +16, subject to actual shift semantics and valid pointers. The same transcript corroborates the mask loop from source +40 to destination +712..+726 and the 60-byte copy from source +44 to destination +728. It supersedes the earlier unresolved +0-source question for this constructor path, not for other construction or mutation paths. The later `sub_82411980` selector branch can use that copied word as its key when it selects this record.

The historical [player-definition bytes](PLAYER_HEX_EXPORTS.md) give Soma source +0 = 1, while Soma's file ordinal is 0; the six file values and name associations are recorded in [data formats](DATA_FORMATS.md). The user-reported current loose file has the same SHA-256 as the historical reconstruction but was not uploaded. Key 1 would propagate if the relevant runtime source is that unchanged Soma entry and this constructor path executes. Its runtime collection index and selected flag bytes are not established by file order, name, static source or matching file hash. The second, dynamically named source, overlays, other writes, actual execution order and any soul-drop effect remain open.

## Candidate equipment-menu factory and object, 2026-11-29

These are static traces of 66 numbered `generated/default` sources, not proof of live execution, UI identity or a particular equipment slot. The complete [menu-object caller report](FUNCTIONS_CONTINUED-2.md#object-report) and [factory caller report](FUNCTIONS_CONTINUED-2.md#factory-report) are preserved in the menu-report archive, with byte-reconstruction metadata. The latter reports one definition, three direct calls, zero other textual references and zero warnings; indirect dispatch, other modules, split addresses and dynamic state are outside its scope. User-reported and independently computed SHA-256 for both the uploaded factory report and its project copy: `95BEFD1EAB59EA51F5385735D3DF9675BB91DA2F9FB2EDBC0618185912A9EE9B` (140,976 bytes). The source `.18.cpp` was reported unchanged before/after, SHA-256 `6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6`.

- `sub_823E7F00` loads the pointer at outer object +156 and tail-calls `sub_823E8500`. In captured branches, `sub_823E8500` reads the child object's +348 and uses it to index a word array at child +352; that result indexes another array through child +424 before it calls `sub_823EBCC8`. These operations are a menu-index lead, not proof of a ring slot, an equipped item or an effect.
- In `sub_82417E48`, the generated switch operates on incoming `r4 - 2`; case 22 leads to `loc_8241811C`, so that branch corresponds to incoming `r4 == 24`. It requests a 160-byte outer allocation, then a 532-byte child allocation; on a non-null child allocation it calls `sub_823E7FC8` with the outer pointer in `r4` and stores the returned pointer at outer +156. The branch also initializes the child via `sub_823E8100`. These are requested sizes and static control flow; allocation success, constructor result and execution are not established live.
- The three reported direct callers are `sub_82416FC8`, `sub_82417900` and `sub_82417A60`. Their displayed `r4` values come respectively from receiver +920, `r28`, and the selected object's +136. The report does not establish that any equals 24 in the current session. The outer object's live pointer, selected child and observed menu index remain unresolved.
- Further examination of the same factory report, source `.18.cpp` lines 65119–65120, 65644–65723 and 68582–68659, shows incoming `r3` copied to `r22`; on the candidate branch the requested outer allocation is kept in `r31`. On the subsequent captured registration path, code selects an entry from a loop over four positions and stores `r31` at `r22 + 800 + 8 * r29`. An empty entry branches directly to that store; the occupied-entry path has additional selection and helper calls. This is a conditional static manager-to-outer lead, not proof that a valid entry was selected, the allocation succeeded, or this path is active live. The scan also loads manager +832, but this alone does not prove that field always identifies the candidate object. Manager address and lifetime remain unresolved.
- The [manager provenance report](FUNCTIONS_CONTINUED-2.md#manager-report) records a complete 66-source scan with zero warnings: `sub_82416FC8` has one reported direct call, and `sub_82417A60` two, all from `sub_824172F8`; `sub_82417900` has eight direct calls. The uploaded report is 71,260 bytes, SHA-256 `CA3E7E7F3584B5BE74F247C6C74CD58100FC273F9FBED85AEA3B22CDAE17D773`; the user's local console hash was not supplied. Scan limits include indirect dispatch, other modules and split addresses.
- On explicit source `.22.cpp` call paths in `sub_8247EE40` and `sub_8247F938`, `lis r11,-32110; lwz r11,-9900(r11); ... lwz r3,0(r11)` loads the guest word at `0x8291D954`, then loads its first word as the `sub_82417900` receiver. The latter uses that receiver as the factory manager on its captured path. Thus `guest[guest[0x8291D954]+0]` is a conditional manager candidate, not a validated live pointer or a universal source for every factory call. A null wrapper is checked on these paths; its contents and lifetime still need runtime verification.
- At factory entry `r15` receives incoming `r4`, and on the common registration path it is stored to outer +128 (source `.18.cpp` lines 65121–65122, 68798–68799). A value of 24 is therefore a useful candidate discriminator for that path, not proof of object identity, child initialization, slot association, or an atomic snapshot. The [manager provenance scanner](lucky-set/trace-menu-manager-provenance.ps1) produced the reported trace; it cannot establish runtime state.
- The [candidate live manager snapshot](lucky-set/inspect-live-menu-manager.ps1) was executed by the user, but has not been executed or syntax-tested independently here. It follows the candidate global and inspects at most four entries, using the same two mapping anchors as the earlier selector diagnostic; the type-24 child path additionally checks the child's +528 back-pointer. Matching guards and two equal captures do not prove object identity, stability throughout the read, or slot association.
- **User-supplied console result, 2026-11-29:** PID 44256; the script reported a single two-anchor host mapping candidate at `0x100000000`, guest global `0x8291D954` → wrapper `0x42ACE870` → manager candidate `0x42ADF240`. Entries 0, 2, and 3 had null outer pointers; entry 1 pointed to `0x440BEC80`, whose +128 word was 19, not 24, so the script did not follow +156 or read any child index. Manager +832/+836/+840/+844 = 1/0/0/1; +916..+919 = `05-00-00-00`; +920 = 39. The script reported that two consecutive captures agreed. This is negative only for a tag-24 entry among those four read positions at that moment, subject to the script's assumptions; it does not prove the global is the correct or only manager, that type 24 was never active, or that a particular screen corresponds to type 19. The factory's switch on input minus 2 sends input 19 to case 17, a distinct branch calling `sub_823E5260`, whereas input 24 goes to case 22; static branching does not establish what was executing live. The user clarified that this run was on Soma's Defensive Gear menu with the head slot displaying and highlighting Gambler Glasses; on this screen an unequipped slot displays as empty, so the glasses were equipped. This is user-reported screen and loadout context, not an item or slot independently read by the diagnostic. The complete raw report was uploaded and is [transcribed below](#live-manager-report-transcription); its independently computed SHA-256 matches the console: `75F3973104EDC3A58DA31BDBBCB1E5E1EC5FABC688D6716B696CB845E4D6F1EA` (1,312 bytes). The diagnostic itself did not read the equipment slot, active loadout, child pointer or menu index.

### Live manager report transcription

The following is the complete project-exported report text, normalized to LF for this document. The original project export was 1,312 bytes, SHA-256 `75F3973104EDC3A58DA31BDBBCB1E5E1EC5FABC688D6716B696CB845E4D6F1EA`, UTF-8 without BOM, with CRLF line endings. Reconstruct the original project-export bytes by encoding the transcript as UTF-8 without BOM and replacing each LF with CRLF, including the final line ending, then verify the stated hash. The user reported downloading a backup before removing the separate project report; the local backup itself has not been independently verified here. The report reflects the user's capture and its stated limitations.

<!-- BEGIN TRANSCRIPT: live-menu-manager-53ce86d33d014e158e0f993b77293d1a.txt -->
```text
READ-ONLY LIVE CANDIDATE MENU MANAGER SNAPSHOT
No process writes, injection, suspension, launch, or changes to game files.
Paths, process details and memory addresses may be sensitive.
Captured UTC: 2026-11-29T18:22:50.4308292Z
PID: 44256; process start: 2026-11-29T18:59:26.4661440+01:00
Executable: D:\Games\Retro\Recompiles\harmonyrecomp\harmonyrecomp.exe; disk SHA-256: 93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B
Loaded runtime path: D:\Games\Retro\Recompiles\harmonyrecomp\rexruntime.dll; disk SHA-256: 5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD
Disk hashes do not authenticate the process memory or generated sources.
Both anchor tables matched one host mapping candidate: 0x100000000
Guest global 0x8291D954 -> wrapper=0x42ACE870
Wrapper +0 -> manager candidate=0x42ADF240
Manager +832=1 +836=0 +840=0 +844=1
Manager +916..+919 bytes=05-00-00-00; +920=39
Entry 0: outer=0x00000000; +4 raw=0x4288708F
Entry 1: outer=0x440BEC80; +4 raw=0xBF800000
  outer +128 candidate tag=19 (0x00000013)
  Not tagged 24; +156 not followed.
Entry 2: outer=0x00000000; +4 raw=0xBF800000
Entry 3: outer=0x00000000; +4 raw=0xBF800000
Two consecutive captures agreed; this is not atomic and cannot prove object identity, lifetime, slot association or execution.
```
<!-- END TRANSCRIPT: live-menu-manager-53ce86d33d014e158e0f993b77293d1a.txt -->

- **Screen clarification:** The user supplied a screenshot associated with the above report and confirmed it is the same first run, not a second comparison. It shows Soma's **Defensive Gear slot-selection list**, with the head slot selected and Gambler Glasses displayed; the other displayed defensive-gear slots are blank. The right-hand equipment summary also shows Gambler Glasses in the head slot. The screenshot was supplied after the run and its exact capture time is not independently established. The previous instruction to back out to the slot list was mistaken: the baseline was already on that list. A snapshot of the Head item-selection list would be a separate comparison; the result of that comparison is not yet known. The screenshot remains in the conversation because the project reached its 200-file limit and it could not be archived as a separate project file.

The separately reported [live selector and collection snapshot](DATA_FORMATS.md) concerns a different getter-returned object and does not identify this menu object. The reported 13-record collection differs from the six-entry historical loose file; source and overlay provenance remain unresolved. Continue preserving both reports and all original local evidence; the journal is historical, not an exhaustive migrated reference.

## Transcript provenance and limits

The complete project-exported text of five reports follows, in fenced blocks. Line endings were normalized to LF; source byte hashes below identify the uploaded project exports, not necessarily the user's original local files. Encoding, original line endings, revisions and underlying generated sources are not archived here. Keep the local originals and scripts. Scans were bounded, may miss indirect calls, and paths reflect the historical machine. No report here is a runtime test.

## boot-effect-selector-20261128-213731-619.txt

Historical project path: `harmonyrecomp/research/boot-effect-selector-20261128-213731-619.txt`  
Project-export SHA-256: `f3bb8b01eab3f9e0a5598bdc16f0ded5edcfda354dc78542e1d4e2c5f202dc93`  
Normalized transcript SHA-256: `12d0d3f1900bbb1ad395f57c51994d437e4fbb8b74e3e7b5ff7960b03e52780a`

<!-- BEGIN TRANSCRIPT: boot-effect-selector-20261128-213731-619.txt -->
```text
READ-ONLY ARMOR EFFECT SELECTOR AND CALLER TRACE
Only this report is written. Game files, saves, archives, packages and settings are not modified.
Source paths can reveal your Windows username. This is static analysis, not runtime evidence.
Extracts selector helper sub_8246E5F0 and +/-30 lines around direct calls to sub_8245E2B0.
The 78-byte lookup, effect selector, accumulator field and movement semantics still require verification.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Numbered files: 66

=== ACCUMULATOR CALL sub_8245DF78 harmonyrecomp_recomp.21.cpp:14082 (context 14052-14112) ===
14052: 	// cmpwi cr6,r6,3
14053: 	ctx.cr6.compare<int32_t>(ctx.r6.s32, 3, ctx.xer);
14054: 	// beq cr6,0x8245dfcc
14055: 	if (ctx.cr6.eq) goto loc_8245DFCC;
14056: 	// cmpwi cr6,r6,4
14057: 	ctx.cr6.compare<int32_t>(ctx.r6.s32, 4, ctx.xer);
14058: 	// beq cr6,0x8245dfb8
14059: 	if (ctx.cr6.eq) goto loc_8245DFB8;
14060: 	// cmpwi cr6,r6,6
14061: 	ctx.cr6.compare<int32_t>(ctx.r6.s32, 6, ctx.xer);
14062: 	// bne cr6,0x8245e2a4
14063: 	if (!ctx.cr6.eq) goto loc_8245E2A4;
14064: 	// mr r6,r9
14065: 	ctx.r6.u64 = ctx.r9.u64;
14066: 	// mr r5,r7
14067: 	ctx.r5.u64 = ctx.r7.u64;
14068: 	// bl 0x8245ede8
14069: 	ctx.lr = 0x8245DFB4;
14070: 	sub_8245EDE8(ctx, base);
14071: 	// b 0x8245e2a4
14072: 	goto loc_8245E2A4;
14073: loc_8245DFB8:
14074: 	// mr r5,r29
14075: 	ctx.r5.u64 = ctx.r29.u64;
14076: 	// mr r4,r8
14077: 	ctx.r4.u64 = ctx.r8.u64;
14078: 	// mr r3,r30
14079: 	ctx.r3.u64 = ctx.r30.u64;
14080: 	// bl 0x8245e2b0
14081: 	ctx.lr = 0x8245DFC8;
14082: 	sub_8245E2B0(ctx, base);
14083: 	// b 0x8245e2a4
14084: 	goto loc_8245E2A4;
14085: loc_8245DFCC:
14086: 	// mr r3,r30
14087: 	ctx.r3.u64 = ctx.r30.u64;
14088: 	// bl 0x8246c768
14089: 	ctx.lr = 0x8245DFD4;
14090: 	sub_8246C768(ctx, base);
14091: 	// rlwinm. r11,r3,0,18,18
14092: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 0) & 0x2000;
14093: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
14094: 	// beq 0x8245dfe4
14095: 	if (ctx.cr0.eq) goto loc_8245DFE4;
14096: 	// cmpwi cr6,r31,1
14097: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 1, ctx.xer);
14098: 	// beq cr6,0x8245e2a4
14099: 	if (ctx.cr6.eq) goto loc_8245E2A4;
14100: loc_8245DFE4:
14101: 	// lis r31,-32110
14102: 	ctx.r31.s64 = -2104360960;
14103: 	// lwz r11,-9872(r31)
14104: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
14105: 	// cmplwi cr6,r11,0
14106: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14107: 	// beq cr6,0x8245e018
14108: 	if (ctx.cr6.eq) goto loc_8245E018;
14109: 	// lwz r3,4(r11)
14110: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14111: 	// cmplwi cr6,r3,0
14112: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);

=== SELECTOR DEFINITION sub_8246E5F0 harmonyrecomp_recomp.21.cpp:55007-55069 ===
55007: DEFINE_REX_FUNC(sub_8246E5F0) {
55008: 	REX_FUNC_PROLOGUE();
55009: 	uint32_t ea{};
55010: 	// mflr r12
55011: 	ctx.r12.u64 = ctx.lr;
55012: 	// stw r12,-8(r1)
55013: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
55014: 	// stwu r1,-96(r1)
55015: 	ea = -96 + ctx.r1.u32;
55016: 	REX_STORE_U32(ea, ctx.r1.u32);
55017: 	ctx.r1.u32 = ea;
55018: 	// lis r11,-32110
55019: 	ctx.r11.s64 = -2104360960;
55020: 	// mr r5,r3
55021: 	ctx.r5.u64 = ctx.r3.u64;
55022: 	// lwz r11,-9852(r11)
55023: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
55024: 	// cmplwi cr6,r11,0
55025: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55026: 	// beq cr6,0x8246e630
55027: 	if (ctx.cr6.eq) goto loc_8246E630;
55028: 	// lwz r10,4(r11)
55029: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
55030: 	// cmplwi cr6,r10,0
55031: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
55032: 	// beq cr6,0x8246e630
55033: 	if (ctx.cr6.eq) goto loc_8246E630;
55034: 	// li r6,78
55035: 	ctx.r6.s64 = 78;
55036: 	// addi r4,r11,12
55037: 	ctx.r4.s64 = ctx.r11.s64 + 12;
55038: 	// mr r3,r10
55039: 	ctx.r3.u64 = ctx.r10.u64;
55040: 	// bl 0x8246d8e8
55041: 	ctx.lr = 0x8246E62C;
55042: 	sub_8246D8E8(ctx, base);
55043: 	// b 0x8246e634
55044: 	goto loc_8246E634;
55045: loc_8246E630:
55046: 	// li r3,0
55047: 	ctx.r3.s64 = 0;
55048: loc_8246E634:
55049: 	// cmplwi cr6,r3,0
55050: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
55051: 	// beq cr6,0x8246e644
55052: 	if (ctx.cr6.eq) goto loc_8246E644;
55053: 	// lhz r3,14(r3)
55054: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 14);
55055: 	// b 0x8246e648
55056: 	goto loc_8246E648;
55057: loc_8246E644:
55058: 	// li r3,0
55059: 	ctx.r3.s64 = 0;
55060: loc_8246E648:
55061: 	// addi r1,r1,96
55062: 	ctx.r1.s64 = ctx.r1.s64 + 96;
55063: 	// lwz r12,-8(r1)
55064: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
55065: 	// mtlr r12
55066: 	ctx.lr = ctx.r12.u64;
55067: 	// blr 
55068: 	return;
55069: }

=== SUMMARY ===
Selector definitions found: 1
Direct accumulator call sites: 1; printed: 1; cap: 100
Incomplete or oversized function scans: 2

```
<!-- END TRANSCRIPT: boot-effect-selector-20261128-213731-619.txt -->

## boot-effect-subbuffer-20261128-214651-650.txt

Historical project path: `harmonyrecomp/research/boot-effect-subbuffer-20261128-214651-650.txt`  
Project-export SHA-256: `b42739beea0188104dcae30816385399bc569636a8c145243536842795827232`  
Normalized transcript SHA-256: `f639d2647fecf1088a0df44ca1ffabf60c8201ad8fcf4e71380758536304c9de`

<!-- BEGIN TRANSCRIPT: boot-effect-subbuffer-20261128-214651-650.txt -->
```text
READ-ONLY BOOT EFFECT SUB-BUFFER CONSUMER TRACE
Only this new timestamped report is written. No game files, saves, packages, archives or settings are modified.
Source paths can reveal your Windows username. This is static analysis, not runtime evidence.
In sub_8245AD10, r31 is the input buffer and r4=r31+96 when calling sub_8245B008.
If prior buffer provenance and selector-1 path hold, the candidate field is input r4+28 to sub_8245B008.
Extracts a bounded full definition and bounded direct caller contexts; contexts can cross function boundaries.
Direct calls may miss indirect calls. No automatic alias, branch reachability, movement or runtime verification is performed.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Numbered files: 66

=== DIRECT CALL in sub_8245AD10 harmonyrecomp_recomp.21.cpp:6865 (lines 6830-6900) ===
6830: loc_8245AFB0:
6831: 	// fcmpu cr6,f31,f30
6832: 	ctx.fpscr.disableFlushMode();
6833: 	ctx.cr6.compare(ctx.f31.f64, ctx.f30.f64);
6834: 	// bne cr6,0x8245afe0
6835: 	if (!ctx.cr6.eq) goto loc_8245AFE0;
6836: 	// lwz r3,2340(r30)
6837: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
6838: 	// lwz r11,0(r3)
6839: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6840: 	// lwz r11,700(r11)
6841: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 700);
6842: 	// mtctr r11
6843: 	ctx.ctr.u64 = ctx.r11.u64;
6844: 	// bctrl 
6845: 	ctx.lr = 0x8245AFCC;
6846: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6847: 	// lwz r3,2340(r30)
6848: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
6849: 	// lwz r11,0(r3)
6850: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6851: 	// lwz r11,76(r11)
6852: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 76);
6853: 	// mtctr r11
6854: 	ctx.ctr.u64 = ctx.r11.u64;
6855: 	// bctrl 
6856: 	ctx.lr = 0x8245AFE0;
6857: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6858: loc_8245AFE0:
6859: 	// addi r4,r31,96
6860: 	ctx.r4.s64 = ctx.r31.s64 + 96;
6861: 	// mr r3,r30
6862: 	ctx.r3.u64 = ctx.r30.u64;
6863: 	// bl 0x8245b008
6864: 	ctx.lr = 0x8245AFEC;
6865: 	sub_8245B008(ctx, base);
6866: 	// lis r11,-32240
6867: 	ctx.r11.s64 = -2112880640;
6868: 	// lfs f0,12484(r11)
6869: 	ctx.fpscr.disableFlushMode();
6870: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12484);
6871: 	ctx.f0.f64 = double(temp.f32);
6872: 	// stfs f0,2920(r30)
6873: 	temp.f32 = float(ctx.f0.f64);
6874: 	REX_STORE_U32(ctx.r30.u32 + 2920, temp.u32);
6875: 	// addi r1,r1,144
6876: 	ctx.r1.s64 = ctx.r1.s64 + 144;
6877: 	// addi r12,r1,-32
6878: 	ctx.r12.s64 = ctx.r1.s64 + -32;
6879: 	// bl 0x82757714
6880: 	ctx.lr = 0x8245B004;
6881: 	__restfpr_28(ctx, base);
6882: 	// b 0x8275670c
6883: 	__restgprlr_29(ctx, base);
6884: 	return;
6885: }
6886: 
6887: DEFINE_REX_FUNC(sub_8245B008) {
6888: 	REX_FUNC_PROLOGUE();
6889: 	PPCRegister temp{};
6890: 	uint32_t ea{};
6891: 	// mflr r12
6892: 	ctx.r12.u64 = ctx.lr;
6893: 	// bl 0x827566bc
6894: 	ctx.lr = 0x8245B010;
6895: 	__savegprlr_29(ctx, base);
6896: 	// stwu r1,-112(r1)
6897: 	ea = -112 + ctx.r1.u32;
6898: 	REX_STORE_U32(ea, ctx.r1.u32);
6899: 	ctx.r1.u32 = ea;
6900: 	// mr r30,r3

=== DEFINITION sub_8245B008 harmonyrecomp_recomp.21.cpp:6887-7045 ===
6887: DEFINE_REX_FUNC(sub_8245B008) {
6888: 	REX_FUNC_PROLOGUE();
6889: 	PPCRegister temp{};
6890: 	uint32_t ea{};
6891: 	// mflr r12
6892: 	ctx.r12.u64 = ctx.lr;
6893: 	// bl 0x827566bc
6894: 	ctx.lr = 0x8245B010;
6895: 	__savegprlr_29(ctx, base);
6896: 	// stwu r1,-112(r1)
6897: 	ea = -112 + ctx.r1.u32;
6898: 	REX_STORE_U32(ea, ctx.r1.u32);
6899: 	ctx.r1.u32 = ea;
6900: 	// mr r30,r3
6901: 	ctx.r30.u64 = ctx.r3.u64;
6902: 	// mr r31,r4
6903: 	ctx.r31.u64 = ctx.r4.u64;
6904: 	// cmplwi cr6,r4,0
6905: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
6906: 	// beq cr6,0x8245b0f8
6907: 	if (ctx.cr6.eq) goto loc_8245B0F8;
6908: 	// lis r10,-32240
6909: 	ctx.r10.s64 = -2112880640;
6910: 	// lfs f12,0(r4)
6911: 	ctx.fpscr.disableFlushMode();
6912: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 0);
6913: 	ctx.f12.f64 = double(temp.f32);
6914: 	// lis r11,-32226
6915: 	ctx.r11.s64 = -2111963136;
6916: 	// lwz r29,2340(r3)
6917: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r3.u32 + 2340);
6918: 	// lfs f11,4(r4)
6919: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 4);
6920: 	ctx.f11.f64 = double(temp.f32);
6921: 	// addi r11,r11,-2512
6922: 	ctx.r11.s64 = ctx.r11.s64 + -2512;
6923: 	// lfs f10,8(r4)
6924: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 8);
6925: 	ctx.f10.f64 = double(temp.f32);
6926: 	// lfs f9,12(r4)
6927: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 12);
6928: 	ctx.f9.f64 = double(temp.f32);
6929: 	// mr r3,r29
6930: 	ctx.r3.u64 = ctx.r29.u64;
6931: 	// lfs f0,15672(r10)
6932: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 15672);
6933: 	ctx.f0.f64 = double(temp.f32);
6934: 	// fmuls f1,f12,f0
6935: 	ctx.f1.f64 = double(float(ctx.f12.f64 * ctx.f0.f64));
6936: 	// stfs f1,0(r4)
6937: 	temp.f32 = float(ctx.f1.f64);
6938: 	REX_STORE_U32(ctx.r4.u32 + 0, temp.u32);
6939: 	// fmuls f0,f11,f0
6940: 	ctx.f0.f64 = double(float(ctx.f11.f64 * ctx.f0.f64));
6941: 	// stfs f0,4(r4)
6942: 	temp.f32 = float(ctx.f0.f64);
6943: 	REX_STORE_U32(ctx.r4.u32 + 4, temp.u32);
6944: 	// lfs f13,80(r11)
6945: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 80);
6946: 	ctx.f13.f64 = double(temp.f32);
6947: 	// fmuls f12,f10,f13
6948: 	ctx.f12.f64 = double(float(ctx.f10.f64 * ctx.f13.f64));
6949: 	// stfs f12,8(r4)
6950: 	temp.f32 = float(ctx.f12.f64);
6951: 	REX_STORE_U32(ctx.r4.u32 + 8, temp.u32);
6952: 	// fmuls f0,f9,f13
6953: 	ctx.f0.f64 = double(float(ctx.f9.f64 * ctx.f13.f64));
6954: 	// stfs f0,12(r4)
6955: 	temp.f32 = float(ctx.f0.f64);
6956: 	REX_STORE_U32(ctx.r4.u32 + 12, temp.u32);
6957: 	// lwz r11,0(r29)
6958: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6959: 	// lwz r11,116(r11)
6960: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 116);
6961: 	// mtctr r11
6962: 	ctx.ctr.u64 = ctx.r11.u64;
6963: 	// bctrl 
6964: 	ctx.lr = 0x8245B080;
6965: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6966: 	// lwz r11,0(r29)
6967: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6968: 	// mr r3,r29
6969: 	ctx.r3.u64 = ctx.r29.u64;
6970: 	// lfs f1,4(r31)
6971: 	ctx.fpscr.disableFlushMode();
6972: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 4);
6973: 	ctx.f1.f64 = double(temp.f32);
6974: 	// lwz r11,120(r11)
6975: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 120);
6976: 	// mtctr r11
6977: 	ctx.ctr.u64 = ctx.r11.u64;
6978: 	// bctrl 
6979: 	ctx.lr = 0x8245B098;
6980: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6981: 	// lwz r11,0(r29)
6982: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6983: 	// mr r3,r29
6984: 	ctx.r3.u64 = ctx.r29.u64;
6985: 	// lfs f1,8(r31)
6986: 	ctx.fpscr.disableFlushMode();
6987: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 8);
6988: 	ctx.f1.f64 = double(temp.f32);
6989: 	// lwz r11,124(r11)
6990: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
6991: 	// mtctr r11
6992: 	ctx.ctr.u64 = ctx.r11.u64;
6993: 	// bctrl 
6994: 	ctx.lr = 0x8245B0B0;
6995: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6996: 	// lwz r11,0(r29)
6997: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6998: 	// mr r3,r29
6999: 	ctx.r3.u64 = ctx.r29.u64;
7000: 	// lfs f1,12(r31)
7001: 	ctx.fpscr.disableFlushMode();
7002: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 12);
7003: 	ctx.f1.f64 = double(temp.f32);
7004: 	// lwz r11,128(r11)
7005: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 128);
7006: 	// mtctr r11
7007: 	ctx.ctr.u64 = ctx.r11.u64;
7008: 	// bctrl 
7009: 	ctx.lr = 0x8245B0C8;
7010: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
7011: 	// lwz r11,0(r29)
7012: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
7013: 	// mr r4,r31
7014: 	ctx.r4.u64 = ctx.r31.u64;
7015: 	// mr r3,r29
7016: 	ctx.r3.u64 = ctx.r29.u64;
7017: 	// lwz r11,332(r11)
7018: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 332);
7019: 	// mtctr r11
7020: 	ctx.ctr.u64 = ctx.r11.u64;
7021: 	// bctrl 
7022: 	ctx.lr = 0x8245B0E0;
7023: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
7024: 	// lbz r11,24(r31)
7025: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 24);
7026: 	// stb r11,2704(r30)
7027: 	REX_STORE_U8(ctx.r30.u32 + 2704, ctx.r11.u8);
7028: 	// lfs f0,16(r31)
7029: 	ctx.fpscr.disableFlushMode();
7030: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 16);
7031: 	ctx.f0.f64 = double(temp.f32);
7032: 	// stfs f0,2924(r30)
7033: 	temp.f32 = float(ctx.f0.f64);
7034: 	REX_STORE_U32(ctx.r30.u32 + 2924, temp.u32);
7035: 	// lwz r11,20(r31)
7036: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 20);
7037: 	// stw r11,2928(r30)
7038: 	REX_STORE_U32(ctx.r30.u32 + 2928, ctx.r11.u32);
7039: loc_8245B0F8:
7040: 	// addi r1,r1,112
7041: 	ctx.r1.s64 = ctx.r1.s64 + 112;
7042: 	// b 0x8275670c
7043: 	__restgprlr_29(ctx, base);
7044: 	return;
7045: }

=== DIRECT CALL in sub_8245F690 harmonyrecomp_recomp.21.cpp:18021 (lines 17986-18056) ===
17986: 	// stfs f11,36(r31)
17987: 	temp.f32 = float(ctx.f11.f64);
17988: 	REX_STORE_U32(ctx.r31.u32 + 36, temp.u32);
17989: loc_8245F858:
17990: 	// addi r11,r1,102
17991: 	ctx.r11.s64 = ctx.r1.s64 + 102;
17992: 	// lbzx r11,r10,r11
17993: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r10.u32 + ctx.r11.u32);
17994: 	// addi r10,r10,1
17995: 	ctx.r10.s64 = ctx.r10.s64 + 1;
17996: 	// extsb r11,r11
17997: 	ctx.r11.s64 = ctx.r11.s8;
17998: 	// std r11,88(r1)
17999: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.r11.u64);
18000: 	// lfd f0,88(r1)
18001: 	ctx.fpscr.disableFlushMode();
18002: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 88);
18003: 	// fcfid f0,f0
18004: 	ctx.f0.f64 = double(ctx.f0.s64);
18005: 	// frsp f0,f0
18006: 	ctx.f0.f64 = double(float(ctx.f0.f64));
18007: 	// stfsu f0,4(r9)
18008: 	ea = 4 + ctx.r9.u32;
18009: 	temp.f32 = float(ctx.f0.f64);
18010: 	REX_STORE_U32(ea, temp.u32);
18011: 	ctx.r9.u32 = ea;
18012: 	// bdnz 0x8245f858
18013: 	--ctx.ctr.u64;
18014: 	if (ctx.ctr.u32 != 0) goto loc_8245F858;
18015: 	// mr r4,r31
18016: 	ctx.r4.u64 = ctx.r31.u64;
18017: 	// mr r3,r28
18018: 	ctx.r3.u64 = ctx.r28.u64;
18019: 	// bl 0x8245b008
18020: 	ctx.lr = 0x8245F88C;
18021: 	sub_8245B008(ctx, base);
18022: loc_8245F88C:
18023: 	// addi r1,r1,224
18024: 	ctx.r1.s64 = ctx.r1.s64 + 224;
18025: 	// b 0x827566f8
18026: 	__restgprlr_24(ctx, base);
18027: 	return;
18028: }
18029: 
18030: DEFINE_REX_FUNC(sub_8245F898) {
18031: 	REX_FUNC_PROLOGUE();
18032: 	// addi r9,r3,1
18033: 	ctx.r9.s64 = ctx.r3.s64 + 1;
18034: 	// cmplw cr6,r4,r9
18035: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, ctx.r9.u32, ctx.xer);
18036: 	// beqlr cr6
18037: 	if (ctx.cr6.eq) return;
18038: 	// mr r11,r4
18039: 	ctx.r11.u64 = ctx.r4.u64;
18040: loc_8245F8A8:
18041: 	// lbz r10,0(r11)
18042: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
18043: 	// addi r11,r11,1
18044: 	ctx.r11.s64 = ctx.r11.s64 + 1;
18045: 	// cmplwi cr6,r10,0
18046: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
18047: 	// bne cr6,0x8245f8a8
18048: 	if (!ctx.cr6.eq) goto loc_8245F8A8;
18049: 	// subf r11,r4,r11
18050: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r4.u64;
18051: 	// mr r8,r4
18052: 	ctx.r8.u64 = ctx.r4.u64;
18053: 	// addi r11,r11,-1
18054: 	ctx.r11.s64 = ctx.r11.s64 + -1;
18055: 	// li r10,63
18056: 	ctx.r10.s64 = 63;

=== SUMMARY ===
Definitions: 1; direct calls: 2; contexts printed: 2; cap: 40
Possibly incomplete/unclosed detected functions: 0
Trace all registers and branches manually; this report does not establish speed or a multiplier.

```
<!-- END TRANSCRIPT: boot-effect-subbuffer-20261128-214651-650.txt -->

## boot-alternate-buffer-20261128-220420-213.txt

Historical project path: `harmonyrecomp/research/boot-alternate-buffer-20261128-220420-213.txt`  
Project-export SHA-256: `4c9ba7c93716b4cc320e7b53280c2a9fdfdda6cf62d9d8d8a6eaa060230a0c75`  
Normalized transcript SHA-256: `64840aab17be817640c5f922805846f36e7499e5ba87364b56fe326e709244b4`

<!-- BEGIN TRANSCRIPT: boot-alternate-buffer-20261128-220420-213.txt -->
```text
READ-ONLY ALTERNATE BOOT EFFECT BUFFER TRACE
Writes only this new report. No game files, saves, packages, archives or settings are modified.
Paths may reveal your Windows username. Static code is not runtime evidence.
Extracts sub_8245F690, another caller of sub_8245B008, plus bounded direct caller contexts.
Investigate buffer construction and +28 provenance; similarity of offsets does not prove the same values or behavior.
Caller contexts can cross function boundaries; indirect calls and nonstandard definitions are missed.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default; numbered files: 66

=== DEFINITION sub_8245F690 harmonyrecomp_recomp.21.cpp:17721-18028 ===
17721: DEFINE_REX_FUNC(sub_8245F690) {
17722: 	REX_FUNC_PROLOGUE();
17723: 	PPCRegister temp{};
17724: 	uint32_t ea{};
17725: 	// mflr r12
17726: 	ctx.r12.u64 = ctx.lr;
17727: 	// bl 0x827566a8
17728: 	ctx.lr = 0x8245F698;
17729: 	__savegprlr_24(ctx, base);
17730: 	// stwu r1,-224(r1)
17731: 	ea = -224 + ctx.r1.u32;
17732: 	REX_STORE_U32(ea, ctx.r1.u32);
17733: 	ctx.r1.u32 = ea;
17734: 	// mr r28,r3
17735: 	ctx.r28.u64 = ctx.r3.u64;
17736: 	// mr r25,r4
17737: 	ctx.r25.u64 = ctx.r4.u64;
17738: 	// cmplwi cr6,r3,0
17739: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17740: 	// beq cr6,0x8245f88c
17741: 	if (ctx.cr6.eq) goto loc_8245F88C;
17742: 	// lwz r26,2504(r3)
17743: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r3.u32 + 2504);
17744: 	// cmplwi cr6,r26,0
17745: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
17746: 	// beq cr6,0x8245f88c
17747: 	if (ctx.cr6.eq) goto loc_8245F88C;
17748: 	// addi r27,r4,-4
17749: 	ctx.r27.s64 = ctx.r4.s64 + -4;
17750: 	// li r24,15
17751: 	ctx.r24.s64 = 15;
17752: loc_8245F6C0:
17753: 	// lwzu r11,4(r27)
17754: 	ea = 4 + ctx.r27.u32;
17755: 	ctx.r11.u64 = REX_LOAD_U32(ea);
17756: 	ctx.r27.u32 = ea;
17757: 	// li r31,0
17758: 	ctx.r31.s64 = 0;
17759: 	// rlwinm. r30,r11,16,16,31
17760: 	ctx.r30.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF;
17761: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
17762: 	// clrlwi r29,r11,16
17763: 	ctx.r29.u64 = ctx.r11.u32 & 0xFFFF;
17764: 	// beq 0x8245f760
17765: 	if (ctx.cr0.eq) goto loc_8245F760;
17766: 	// lwz r11,2340(r28)
17767: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 2340);
17768: 	// cmplwi cr6,r11,0
17769: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17770: 	// bne cr6,0x8245f6e8
17771: 	if (!ctx.cr6.eq) goto loc_8245F6E8;
17772: 	// li r4,0
17773: 	ctx.r4.s64 = 0;
17774: 	// b 0x8245f700
17775: 	goto loc_8245F700;
17776: loc_8245F6E8:
17777: 	// lwz r3,2340(r28)
17778: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 2340);
17779: 	// lwz r11,0(r3)
17780: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
17781: 	// lwz r11,576(r11)
17782: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
17783: 	// mtctr r11
17784: 	ctx.ctr.u64 = ctx.r11.u64;
17785: 	// bctrl 
17786: 	ctx.lr = 0x8245F6FC;
17787: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
17788: 	// mr r4,r3
17789: 	ctx.r4.u64 = ctx.r3.u64;
17790: loc_8245F700:
17791: 	// mr r3,r30
17792: 	ctx.r3.u64 = ctx.r30.u64;
17793: 	// bl 0x823c98b0
17794: 	ctx.lr = 0x8245F708;
17795: 	sub_823C98B0(ctx, base);
17796: 	// clrlwi. r11,r3,24
17797: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
17798: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
17799: 	// bne 0x8245f764
17800: 	if (!ctx.cr0.eq) goto loc_8245F764;
17801: 	// cmplwi cr6,r29,2
17802: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 2, ctx.xer);
17803: 	// bge cr6,0x8245f760
17804: 	if (!ctx.cr6.lt) goto loc_8245F760;
17805: 	// lwz r11,2340(r28)
17806: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 2340);
17807: 	// cmplwi cr6,r11,0
17808: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17809: 	// bne cr6,0x8245f72c
17810: 	if (!ctx.cr6.eq) goto loc_8245F72C;
17811: 	// li r4,0
17812: 	ctx.r4.s64 = 0;
17813: 	// b 0x8245f744
17814: 	goto loc_8245F744;
17815: loc_8245F72C:
17816: 	// lwz r3,2340(r28)
17817: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 2340);
17818: 	// lwz r11,0(r3)
17819: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
17820: 	// lwz r11,576(r11)
17821: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
17822: 	// mtctr r11
17823: 	ctx.ctr.u64 = ctx.r11.u64;
17824: 	// bctrl 
17825: 	ctx.lr = 0x8245F740;
17826: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
17827: 	// mr r4,r3
17828: 	ctx.r4.u64 = ctx.r3.u64;
17829: loc_8245F744:
17830: 	// li r3,172
17831: 	ctx.r3.s64 = 172;
17832: 	// bl 0x823c98b0
17833: 	ctx.lr = 0x8245F74C;
17834: 	sub_823C98B0(ctx, base);
17835: 	// clrlwi. r11,r3,24
17836: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
17837: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
17838: 	// beq 0x8245f760
17839: 	if (ctx.cr0.eq) goto loc_8245F760;
17840: 	// li r31,0
17841: 	ctx.r31.s64 = 0;
17842: 	// li r30,172
17843: 	ctx.r30.s64 = 172;
17844: 	// b 0x8245f764
17845: 	goto loc_8245F764;
17846: loc_8245F760:
17847: 	// li r31,1
17848: 	ctx.r31.s64 = 1;
17849: loc_8245F764:
17850: 	// clrlwi. r11,r31,24
17851: 	ctx.r11.u64 = ctx.r31.u32 & 0xFF;
17852: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
17853: 	// mr r3,r26
17854: 	ctx.r3.u64 = ctx.r26.u64;
17855: 	// beq 0x8245f77c
17856: 	if (ctx.cr0.eq) goto loc_8245F77C;
17857: 	// mr r4,r29
17858: 	ctx.r4.u64 = ctx.r29.u64;
17859: 	// bl 0x8245a7d0
17860: 	ctx.lr = 0x8245F778;
17861: 	sub_8245A7D0(ctx, base);
17862: 	// b 0x8245f788
17863: 	goto loc_8245F788;
17864: loc_8245F77C:
17865: 	// mr r5,r29
17866: 	ctx.r5.u64 = ctx.r29.u64;
17867: 	// mr r4,r30
17868: 	ctx.r4.u64 = ctx.r30.u64;
17869: 	// bl 0x8245a400
17870: 	ctx.lr = 0x8245F788;
17871: 	sub_8245A400(ctx, base);
17872: loc_8245F788:
17873: 	// addic. r24,r24,-1
17874: 	ctx.xer.ca = ctx.r24.u32 > 0;
17875: 	ctx.r24.s64 = ctx.r24.s64 + -1;
17876: 	ctx.cr0.compare<int32_t>(ctx.r24.s32, 0, ctx.xer);
17877: 	// bne 0x8245f6c0
17878: 	if (!ctx.cr0.eq) goto loc_8245F6C0;
17879: 	// lwz r3,2340(r28)
17880: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 2340);
17881: 	// lwz r11,0(r3)
17882: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
17883: 	// lwz r11,336(r11)
17884: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 336);
17885: 	// mtctr r11
17886: 	ctx.ctr.u64 = ctx.r11.u64;
17887: 	// bctrl 
17888: 	ctx.lr = 0x8245F7A4;
17889: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
17890: 	// mr r31,r3
17891: 	ctx.r31.u64 = ctx.r3.u64;
17892: 	// addi r4,r25,60
17893: 	ctx.r4.s64 = ctx.r25.s64 + 60;
17894: 	// addi r3,r1,96
17895: 	ctx.r3.s64 = ctx.r1.s64 + 96;
17896: 	// li r5,50
17897: 	ctx.r5.s64 = 50;
17898: 	// bl 0x827567d0
17899: 	ctx.lr = 0x8245F7B8;
17900: 	rexcrt_memcpy(ctx, base);
17901: 	// li r11,44
17902: 	ctx.r11.s64 = 44;
17903: 	// lbz r8,98(r1)
17904: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r1.u32 + 98);
17905: 	// li r10,0
17906: 	ctx.r10.s64 = 0;
17907: 	// lbz r7,99(r1)
17908: 	ctx.r7.u64 = REX_LOAD_U8(ctx.r1.u32 + 99);
17909: 	// addi r9,r31,40
17910: 	ctx.r9.s64 = ctx.r31.s64 + 40;
17911: 	// lbz r6,100(r1)
17912: 	ctx.r6.u64 = REX_LOAD_U8(ctx.r1.u32 + 100);
17913: 	// extsb r8,r8
17914: 	ctx.r8.s64 = ctx.r8.s8;
17915: 	// extsb r7,r7
17916: 	ctx.r7.s64 = ctx.r7.s8;
17917: 	// lbz r5,97(r1)
17918: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r1.u32 + 97);
17919: 	// mtctr r11
17920: 	ctx.ctr.u64 = ctx.r11.u64;
17921: 	// std r8,88(r1)
17922: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.r8.u64);
17923: 	// lfd f13,88(r1)
17924: 	ctx.fpscr.disableFlushMode();
17925: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 88);
17926: 	// fcfid f13,f13
17927: 	ctx.f13.f64 = double(ctx.f13.s64);
17928: 	// lbz r11,101(r1)
17929: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 101);
17930: 	// mr r8,r5
17931: 	ctx.r8.u64 = ctx.r5.u64;
17932: 	// lbz r4,96(r1)
17933: 	ctx.r4.u64 = REX_LOAD_U8(ctx.r1.u32 + 96);
17934: 	// frsp f13,f13
17935: 	ctx.f13.f64 = double(float(ctx.f13.f64));
17936: 	// extsb r11,r11
17937: 	ctx.r11.s64 = ctx.r11.s8;
17938: 	// stfs f13,28(r31)
17939: 	temp.f32 = float(ctx.f13.f64);
17940: 	REX_STORE_U32(ctx.r31.u32 + 28, temp.u32);
17941: 	// std r11,80(r1)
17942: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
17943: 	// extsb r11,r6
17944: 	ctx.r11.s64 = ctx.r6.s8;
17945: 	// lfd f0,80(r1)
17946: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
17947: 	// std r7,80(r1)
17948: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r7.u64);
17949: 	// std r11,88(r1)
17950: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.r11.u64);
17951: 	// lfd f12,80(r1)
17952: 	ctx.f12.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
17953: 	// lfd f11,88(r1)
17954: 	ctx.f11.u64 = REX_LOAD_U64(ctx.r1.u32 + 88);
17955: 	// fcfid f0,f0
17956: 	ctx.f0.f64 = double(ctx.f0.s64);
17957: 	// fcfid f12,f12
17958: 	ctx.f12.f64 = double(ctx.f12.s64);
17959: 	// addic r7,r5,-1
17960: 	ctx.xer.ca = ctx.r5.u32 > 0;
17961: 	ctx.r7.s64 = ctx.r5.s64 + -1;
17962: 	// fcfid f11,f11
17963: 	ctx.f11.f64 = double(ctx.f11.s64);
17964: 	// mr r11,r4
17965: 	ctx.r11.u64 = ctx.r4.u64;
17966: 	// subfe r8,r7,r8
17967: 	temp.u8 = (~ctx.r7.u32 + ctx.r8.u32 < ~ctx.r7.u32) | (~ctx.r7.u32 + ctx.r8.u32 + ctx.xer.ca < ctx.xer.ca);
17968: 	ctx.r8.u64 = ~ctx.r7.u64 + ctx.r8.u64 + ctx.xer.ca;
17969: 	ctx.xer.ca = temp.u8;
17970: 	// frsp f0,f0
17971: 	ctx.f0.f64 = double(float(ctx.f0.f64));
17972: 	// stfs f0,40(r31)
17973: 	temp.f32 = float(ctx.f0.f64);
17974: 	REX_STORE_U32(ctx.r31.u32 + 40, temp.u32);
17975: 	// stw r4,20(r31)
17976: 	REX_STORE_U32(ctx.r31.u32 + 20, ctx.r4.u32);
17977: 	// stb r8,24(r31)
17978: 	REX_STORE_U8(ctx.r31.u32 + 24, ctx.r8.u8);
17979: 	// frsp f12,f12
17980: 	ctx.f12.f64 = double(float(ctx.f12.f64));
17981: 	// stfs f12,32(r31)
17982: 	temp.f32 = float(ctx.f12.f64);
17983: 	REX_STORE_U32(ctx.r31.u32 + 32, temp.u32);
17984: 	// frsp f11,f11
17985: 	ctx.f11.f64 = double(float(ctx.f11.f64));
17986: 	// stfs f11,36(r31)
17987: 	temp.f32 = float(ctx.f11.f64);
17988: 	REX_STORE_U32(ctx.r31.u32 + 36, temp.u32);
17989: loc_8245F858:
17990: 	// addi r11,r1,102
17991: 	ctx.r11.s64 = ctx.r1.s64 + 102;
17992: 	// lbzx r11,r10,r11
17993: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r10.u32 + ctx.r11.u32);
17994: 	// addi r10,r10,1
17995: 	ctx.r10.s64 = ctx.r10.s64 + 1;
17996: 	// extsb r11,r11
17997: 	ctx.r11.s64 = ctx.r11.s8;
17998: 	// std r11,88(r1)
17999: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.r11.u64);
18000: 	// lfd f0,88(r1)
18001: 	ctx.fpscr.disableFlushMode();
18002: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 88);
18003: 	// fcfid f0,f0
18004: 	ctx.f0.f64 = double(ctx.f0.s64);
18005: 	// frsp f0,f0
18006: 	ctx.f0.f64 = double(float(ctx.f0.f64));
18007: 	// stfsu f0,4(r9)
18008: 	ea = 4 + ctx.r9.u32;
18009: 	temp.f32 = float(ctx.f0.f64);
18010: 	REX_STORE_U32(ea, temp.u32);
18011: 	ctx.r9.u32 = ea;
18012: 	// bdnz 0x8245f858
18013: 	--ctx.ctr.u64;
18014: 	if (ctx.ctr.u32 != 0) goto loc_8245F858;
18015: 	// mr r4,r31
18016: 	ctx.r4.u64 = ctx.r31.u64;
18017: 	// mr r3,r28
18018: 	ctx.r3.u64 = ctx.r28.u64;
18019: 	// bl 0x8245b008
18020: 	ctx.lr = 0x8245F88C;
18021: 	sub_8245B008(ctx, base);
18022: loc_8245F88C:
18023: 	// addi r1,r1,224
18024: 	ctx.r1.s64 = ctx.r1.s64 + 224;
18025: 	// b 0x827566f8
18026: 	__restgprlr_24(ctx, base);
18027: 	return;
18028: }

=== DIRECT CALL in sub_82479998 harmonyrecomp_recomp.22.cpp:13993 ===
13958: 	// lwz r11,68(r21)
13959: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r21.u32 + 68);
13960: 	// lwz r10,64(r21)
13961: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r21.u32 + 64);
13962: 	// subf r11,r10,r11
13963: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
13964: 	// divw. r11,r11,r27
13965: 	ctx.r11.u64 = uint32_t((ctx.r27.s32 && !(ctx.r11.s32 == INT32_MIN && ctx.r27.s32 == -1)) ? ctx.r11.s32 / ctx.r27.s32 : 0);
13966: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
13967: 	// beq 0x82479b44
13968: 	if (ctx.cr0.eq) goto loc_82479B44;
13969: 	// rotlwi r31,r10,0
13970: 	ctx.r31.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
13971: 	// b 0x82479b30
13972: 	goto loc_82479B30;
13973: loc_82479B08:
13974: 	// lwz r3,0(r31)
13975: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
13976: 	// bl 0x8245cd58
13977: 	ctx.lr = 0x82479B10;
13978: 	sub_8245CD58(ctx, base);
13979: 	// cmplwi r3,0
13980: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
13981: 	// beq 0x82479b2c
13982: 	if (ctx.cr0.eq) goto loc_82479B2C;
13983: 	// lhz r11,8(r31)
13984: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r31.u32 + 8);
13985: 	// cmplwi cr6,r11,110
13986: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 110, ctx.xer);
13987: 	// bne cr6,0x82479b2c
13988: 	if (!ctx.cr6.eq) goto loc_82479B2C;
13989: 	// lwz r4,4(r31)
13990: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
13991: 	// bl 0x8245f690
13992: 	ctx.lr = 0x82479B2C;
13993: 	sub_8245F690(ctx, base);
13994: loc_82479B2C:
13995: 	// addi r31,r31,12
13996: 	ctx.r31.s64 = ctx.r31.s64 + 12;
13997: loc_82479B30:
13998: 	// lwz r11,68(r21)
13999: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r21.u32 + 68);
14000: 	// cmplw cr6,r31,r11
14001: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r11.u32, ctx.xer);
14002: 	// bne cr6,0x82479b08
14003: 	if (!ctx.cr6.eq) goto loc_82479B08;
14004: 	// mr r3,r21
14005: 	ctx.r3.u64 = ctx.r21.u64;
14006: 	// bl 0x8247da90
14007: 	ctx.lr = 0x82479B44;
14008: 	sub_8247DA90(ctx, base);
14009: loc_82479B44:
14010: 	// lbz r11,28(r30)
14011: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 28);
14012: 	// cmplwi r11,0
14013: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14014: 	// beq 0x82479b58
14015: 	if (ctx.cr0.eq) goto loc_82479B58;
14016: 	// mr r3,r30
14017: 	ctx.r3.u64 = ctx.r30.u64;
14018: 	// bl 0x82872dec
14019: 	ctx.lr = 0x82479B58;
14020: 	__imp__RtlLeaveCriticalSection(ctx, base);
14021: loc_82479B58:
14022: 	// lwz r11,32(r21)
14023: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r21.u32 + 32);
14024: 	// cmplwi cr6,r11,6
14025: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 6, ctx.xer);
14026: 	// ble cr6,0x82479ba4
14027: 	if (!ctx.cr6.gt) goto loc_82479BA4;
14028: 	// cmplwi cr6,r11,12

=== SUMMARY ===
Definitions: 1; direct calls: 1; contexts printed: 1; cap: 30
Trace branches and registers manually; buffer identity, virtual target and speed formula remain unproven.

```
<!-- END TRANSCRIPT: boot-alternate-buffer-20261128-220420-213.txt -->

## boot-dll-readers-20261128-215656-182.txt

Historical project path: `harmonyrecomp/research/boot-dll-readers-20261128-215656-182.txt`  
Project-export SHA-256: `122cda8d9d1fa1b984fca8311ef659740794d5ebf60f7f616a02c36b6240cc1c`  
Normalized transcript SHA-256: `442d4b59726911fb9401694194ce7fe380e9112404d2ddb7dc3802e9b4ede557`

<!-- BEGIN TRANSCRIPT: boot-dll-readers-20261128-215656-182.txt -->
```text
READ-ONLY GENERATED DLL MODULE BOOT READER SEARCH
Writes only this timestamped Research report. No game files, saves, mods, packages or settings are modified.
Paths may reveal the Windows username. Static heuristic only; no runtime observation or vtable identity is established.
Search scope: numbered harmonyrecomp_recomp.N.cpp files directly within generated/dll_* folders, not default or arbitrary nested files.
Finds PPC lfs/lfsu loads at +28 from r4 or registers copied from r4 at any point in the function.
Aliases are never invalidated: register reuse, branches and calls can make them stale. Indexed, interprocedural, integer, and other float access forms are missed.
Earlier virtual calls might modify the buffer. The actual module, virtual target, candidate row and speed formula remain unverified.
Generated root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated
DLL module directories: 42

=== MODULE INVENTORY ===
dll_fcaltair
dll_fcaxe
dll_fcbat
dll_fcbigbat
dll_fcbonep
dll_fccrow
dll_fcdeath
dll_fcdracula
dll_fcdrapet
dll_fcfishman
dll_fcfranc
dll_fcghost
dll_fcguillotine
dll_fclance
dll_fcmeduhead
dll_fcmedusa
dll_fcmummy
dll_fcnomi
dll_fcpanther
dll_fcredskl
dll_fcskl
dll_fcwhitedra
dll_fczombi
dll_fudokugan
dll_fufugubara
dll_fuhannya
dll_fuhbsr
dll_fuhiguruma
dll_fuhisyouka
dll_fuketsugan
dll_fukyokotsu
dll_furyukibi
dll_fusimon
dll_psanfauglir
dll_psbeel
dll_psberrigan
dll_psfishh
dll_psgaibon
dll_pskillerf
dll_psukobach
dll_region
dll_ryukotsu

=== TOTALS BY MATCHING MODULE ===
Numbered files: 42; detected functions: 29481; matching load instructions: 0
No matches with this narrow heuristic; this is not proof that DLL modules do not read the field.

=== CANDIDATE LOAD CONTEXTS (first 150 in module/file order; not ranked) ===

Contexts printed: 0 of 0.

=== REGISTRY / EXPORT CLUES ===
default/module_registry.cpp: 589 lines; first 180 lines follow
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Module Registry
3: //=============================================================================
4: 
5: #include <rex/system/kernel_state.h>
6: 
7: void RegisterRecompiledModules(rex::system::KernelState* kernel_state) {
8: 
9:   kernel_state->RegisterRecompiledModule(
10:       "dllalucard.dll",
11:       "data/player_dll/dllalucard.dll",
12:       "harmonyrecomp_dllAlucard");
13: 
14:   kernel_state->RegisterRecompiledModule(
15:       "dllaxearmor.dll",
16:       "data/player_dll/dllaxearmor.dll",
17:       "harmonyrecomp_dllAxeArmor");
18: 
19:   kernel_state->RegisterRecompiledModule(
20:       "dllcharlotte.dll",
21:       "data/player_dll/dllcharlotte.dll",
22:       "harmonyrecomp_dllCharlotte");
23: 
24:   kernel_state->RegisterRecompiledModule(
25:       "dlljonathan.dll",
26:       "data/player_dll/dlljonathan.dll",
27:       "harmonyrecomp_dllJonathan");
28: 
29:   kernel_state->RegisterRecompiledModule(
30:       "dllshanoa.dll",
31:       "data/player_dll/dllshanoa.dll",
32:       "harmonyrecomp_dllShanoa");
33: 
34:   kernel_state->RegisterRecompiledModule(
35:       "dllsoma.dll",
36:       "data/player_dll/dllsoma.dll",
37:       "harmonyrecomp_dllSoma");
38: 
39:   kernel_state->RegisterRecompiledModule(
40:       "dllshotfcvkshot.dll",
41:       "data/dll/shot/dllshotfcvkshot.dll",
42:       "harmonyrecomp_dllshotFCvkshot");
43: 
44:   kernel_state->RegisterRecompiledModule(
45:       "dllsimon.dll",
46:       "data/player/dllsimon.dll",
47:       "harmonyrecomp_dllSimon");
48: 
49:   kernel_state->RegisterRecompiledModule(
50:       "dllshotfccurseexpl.dll",
51:       "data/dll/shot/dllshotfccurseexpl.dll",
52:       "harmonyrecomp_dllshotFCcurseexpl");
53: 
54:   kernel_state->RegisterRecompiledModule(
55:       "dllshotfcgshuriken.dll",
56:       "data/dll/shot/dllshotfcgshuriken.dll",
57:       "harmonyrecomp_dllshotFCgshuriken");
58: 
59:   kernel_state->RegisterRecompiledModule(
60:       "dllshotfchadouken.dll",
61:       "data/dll/shot/dllshotfchadouken.dll",
62:       "harmonyrecomp_dllshotFChadouken");
63: 
64:   kernel_state->RegisterRecompiledModule(
65:       "dllshotfcmdaiko.dll",
66:       "data/dll/shot/dllshotfcmdaiko.dll",
67:       "harmonyrecomp_dllshotFCmdaiko");
68: 
69:   kernel_state->RegisterRecompiledModule(
70:       "dllfuma.dll",
71:       "data/player/dllfuma.dll",
72:       "harmonyrecomp_dllFuma");
73: 
74:   kernel_state->RegisterRecompiledModule(
75:       "dlljulius.dll",
76:       "data/player/dlljulius.dll",
77:       "harmonyrecomp_dllJulius");
78: 
79:   kernel_state->RegisterRecompiledModule(
80:       "dllrichter.dll",
81:       "data/player/dllrichter.dll",
82:       "harmonyrecomp_dllRichter");
83: 
84:   kernel_state->RegisterRecompiledModule(
85:       "dllmaria.dll",
86:       "data/player/dllmaria.dll",
87:       "harmonyrecomp_dllMaria");
88: 
89:   kernel_state->RegisterRecompiledModule(
90:       "dll_psanfauglir.dll",
91:       "dll/enemy/dll_psanfauglir.dll",
92:       "harmonyrecomp_DLL_PSanfauglir");
93: 
94:   kernel_state->RegisterRecompiledModule(
95:       "dll_psbeel.dll",
96:       "dll/enemy/dll_psbeel.dll",
97:       "harmonyrecomp_DLL_PsBeel");
98: 
99:   kernel_state->RegisterRecompiledModule(
100:       "dll_psberrigan.dll",
101:       "dll/enemy/dll_psberrigan.dll",
102:       "harmonyrecomp_DLL_PSberrigan");
103: 
104:   kernel_state->RegisterRecompiledModule(
105:       "dll_psgaibon.dll",
106:       "dll/enemy/dll_psgaibon.dll",
107:       "harmonyrecomp_DLL_PSgaibon");
108: 
109:   kernel_state->RegisterRecompiledModule(
110:       "dllshotglyphacerbatus.dll",
111:       "dll/shot/dllshotglyphacerbatus.dll",
112:       "harmonyrecomp_dllshotGlyphAcerbatus");
113: 
114:   kernel_state->RegisterRecompiledModule(
115:       "dllshotpsanfsoul.dll",
116:       "dll/shot/dllshotpsanfsoul.dll",
117:       "harmonyrecomp_dllshotPSanfsoul");
118: 
119:   kernel_state->RegisterRecompiledModule(
120:       "dllshotpsbeelshot.dll",
121:       "dll/shot/dllshotpsbeelshot.dll",
122:       "harmonyrecomp_dllshotPsBeelShot");
123: 
124:   kernel_state->RegisterRecompiledModule(
125:       "dllshotpsbeelsoul.dll",
126:       "dll/shot/dllshotpsbeelsoul.dll",
127:       "harmonyrecomp_dllshotPsBeelSoul");
128: 
129:   kernel_state->RegisterRecompiledModule(
130:       "dllshotpsberriganshot.dll",
131:       "dll/shot/dllshotpsberriganshot.dll",
132:       "harmonyrecomp_dllshotPSberriganshot");
133: 
134:   kernel_state->RegisterRecompiledModule(
135:       "dllshotpsberrigansoul.dll",
136:       "dll/shot/dllshotpsberrigansoul.dll",
137:       "harmonyrecomp_dllshotPSberrigansoul");
138: 
139:   kernel_state->RegisterRecompiledModule(
140:       "dllshotpsgaibonshot.dll",
141:       "dll/shot/dllshotpsgaibonshot.dll",
142:       "harmonyrecomp_dllshotPSgaibonshot");
143: 
144:   kernel_state->RegisterRecompiledModule(
145:       "dllshotpsgaibonsoul.dll",
146:       "dll/shot/dllshotpsgaibonsoul.dll",
147:       "harmonyrecomp_dllshotPSgaibonsoul");
148: 
149:   kernel_state->RegisterRecompiledModule(
150:       "dllyoko.dll",
151:       "data/player/dllyoko.dll",
152:       "harmonyrecomp_dllYoko");
153: 
154:   kernel_state->RegisterRecompiledModule(
155:       "dll_psfishh.dll",
156:       "dll/enemy/dll_psfishh.dll",
157:       "harmonyrecomp_DLL_PSfishh");
158: 
159:   kernel_state->RegisterRecompiledModule(
160:       "dll_pskillerf.dll",
161:       "dll/enemy/dll_pskillerf.dll",
162:       "harmonyrecomp_DLL_PSkillerf");
163: 
164:   kernel_state->RegisterRecompiledModule(
165:       "dll_psukobach.dll",
166:       "dll/enemy/dll_psukobach.dll",
167:       "harmonyrecomp_DLL_PSukobach");
168: 
169:   kernel_state->RegisterRecompiledModule(
170:       "dll_region.dll",
171:       "dll/enemy/dll_region.dll",
172:       "harmonyrecomp_DLL_Region");
173: 
174:   kernel_state->RegisterRecompiledModule(
175:       "dllshotglyphglobus.dll",
176:       "dll/shot/dllshotglyphglobus.dll",
177:       "harmonyrecomp_dllshotGlyphGlobus");
178: 
179:   kernel_state->RegisterRecompiledModule(
180:       "dllshotpsfishhshot.dll",
WARNING: Registry listing capped at 180 lines.
Module-specific export/ordinal text matches in init and register files, first 100 lines total:
dll_fcaltair/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcaltair/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcaltair/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcaltair/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcaxe/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcaxe/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcaxe/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcaxe/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcbat/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcbat/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcbat/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcbat/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcbigbat/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcbigbat/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcbigbat/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcbigbat/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcbonep/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcbonep/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcbonep/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcbonep/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fccrow/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fccrow/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fccrow/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fccrow/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcdeath/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcdeath/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcdeath/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcdeath/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcdracula/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcdracula/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcdracula/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcdracula/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcdrapet/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcdrapet/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcdrapet/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcdrapet/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcfishman/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcfishman/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcfishman/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcfishman/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcfranc/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcfranc/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcfranc/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcfranc/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcghost/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcghost/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcghost/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcghost/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcguillotine/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcguillotine/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcguillotine/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcguillotine/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fclance/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fclance/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fclance/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fclance/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcmeduhead/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcmeduhead/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcmeduhead/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcmeduhead/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcmedusa/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcmedusa/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcmedusa/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcmedusa/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcmummy/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcmummy/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcmummy/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcmummy/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcnomi/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcnomi/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcnomi/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcnomi/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcpanther/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcpanther/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcpanther/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcpanther/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcredskl/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcredskl/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcredskl/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcredskl/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcskl/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcskl/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcskl/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcskl/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fcwhitedra/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fcwhitedra/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fcwhitedra/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fcwhitedra/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fczombi/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fczombi/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fczombi/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fczombi/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fudokugan/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fudokugan/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fudokugan/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fudokugan/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
dll_fufugubara/harmonyrecomp_register.cpp:10: #define REX_MODULE_EXPORT __declspec(dllexport)
dll_fufugubara/harmonyrecomp_register.cpp:12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
dll_fufugubara/harmonyrecomp_register.cpp:16: extern "C" REX_MODULE_EXPORT
dll_fufugubara/harmonyrecomp_register.cpp:21: extern "C" REX_MODULE_EXPORT
Registration clue lines: 168; printed: 100; cap: 100.
WARNING: Registration clue lines capped.
Absence of matching text does not prove export data is absent. Inspect implementations and module mapping separately.

```
<!-- END TRANSCRIPT: boot-dll-readers-20261128-215656-182.txt -->

## composite-equipment-effects-20261129-011553-029.txt

Historical project path: `harmonyrecomp/research/composite-equipment-effects-20261129-011553-029.txt`  
Project-export SHA-256: `d8a3841f9d0d837be2ad17c3544fc53543ccaf16404dfb714e66ddff29887ce8`  
Normalized transcript SHA-256: `159e7be0d193e9836a6e537c15dca366ad14ca7970f223eea03ee0054141b52f`

<!-- BEGIN TRANSCRIPT: composite-equipment-effects-20261129-011553-029.txt -->
```text
READ-ONLY COMPOSITE EQUIPMENT EFFECT TRACE
Only this report is written. No game files, saves, packages or settings are changed.
Paths may reveal your Windows username. Static code does not establish runtime behavior.
Target: sub_8245ECE8 definition and bounded direct-call contexts in numbered default sources.
Selector 24/25 and arguments 6/18 are leads, not proof of two effects or rare-drop behavior.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Numbered files: 66

=== DIRECT CALL harmonyrecomp_recomp.21.cpp:15999 context 15934-16019 ===
15934: 	// rlwinm r9,r9,30,29,29
15935: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 30) & 0x4;
15936: 	// or r9,r8,r9
15937: 	ctx.r9.u64 = ctx.r8.u64 | ctx.r9.u64;
15938: 	// lfsx f0,r10,r9
15939: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + ctx.r9.u32);
15940: 	ctx.f0.f64 = double(temp.f32);
15941: 	// fsel f0,f0,f13,f1
15942: 	ctx.f0.f64 = ctx.f0.f64 >= 0.0 ? ctx.f13.f64 : ctx.f1.f64;
15943: 	// stfs f0,28(r11)
15944: 	temp.f32 = float(ctx.f0.f64);
15945: 	REX_STORE_U32(ctx.r11.u32 + 28, temp.u32);
15946: 	// b 0x8245ecdc
15947: 	goto loc_8245ECDC;
15948: loc_8245EBDC:
15949: 	// lfs f0,8(r11)
15950: 	ctx.fpscr.disableFlushMode();
15951: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 8);
15952: 	ctx.f0.f64 = double(temp.f32);
15953: 	// fadds f0,f0,f1
15954: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f1.f64));
15955: 	// stfs f0,8(r11)
15956: 	temp.f32 = float(ctx.f0.f64);
15957: 	REX_STORE_U32(ctx.r11.u32 + 8, temp.u32);
15958: 	// b 0x8245ecdc
15959: 	goto loc_8245ECDC;
15960: loc_8245EBEC:
15961: 	// cmpwi cr6,r31,10
15962: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 10, ctx.xer);
15963: 	// blt cr6,0x8245ec94
15964: 	if (ctx.cr6.lt) goto loc_8245EC94;
15965: 	// cmpwi cr6,r31,14
15966: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 14, ctx.xer);
15967: 	// ble cr6,0x8245ec38
15968: 	if (!ctx.cr6.gt) goto loc_8245EC38;
15969: 	// cmpwi cr6,r31,18
15970: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 18, ctx.xer);
15971: 	// beq cr6,0x8245ec38
15972: 	if (ctx.cr6.eq) goto loc_8245EC38;
15973: 	// cmpwi cr6,r31,24
15974: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 24, ctx.xer);
15975: 	// beq cr6,0x8245ec20
15976: 	if (ctx.cr6.eq) goto loc_8245EC20;
15977: 	// cmpwi cr6,r31,25
15978: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 25, ctx.xer);
15979: 	// bne cr6,0x8245ec94
15980: 	if (!ctx.cr6.eq) goto loc_8245EC94;
15981: 	// li r4,6
15982: 	ctx.r4.s64 = 6;
15983: 	// li r3,18
15984: 	ctx.r3.s64 = 18;
15985: 	// b 0x8245ec28
15986: 	goto loc_8245EC28;
15987: loc_8245EC20:
15988: 	// li r4,18
15989: 	ctx.r4.s64 = 18;
15990: 	// li r3,6
15991: 	ctx.r3.s64 = 6;
15992: loc_8245EC28:
15993: 	// mr r6,r27
15994: 	ctx.r6.u64 = ctx.r27.u64;
15995: 	// mr r7,r28
15996: 	ctx.r7.u64 = ctx.r28.u64;
15997: 	// bl 0x8245ece8
15998: 	ctx.lr = 0x8245EC34;
15999: 	sub_8245ECE8(ctx, base);
16000: 	// b 0x8245ecdc
16001: 	goto loc_8245ECDC;
16002: loc_8245EC38:
16003: 	// addi r9,r31,11
16004: 	ctx.r9.s64 = ctx.r31.s64 + 11;
16005: 	// lfs f0,0(r10)
16006: 	ctx.fpscr.disableFlushMode();
16007: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 0);
16008: 	ctx.f0.f64 = double(temp.f32);
16009: 	// rlwinm r10,r9,2,0,29
16010: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 2) & 0xFFFFFFFC;
16011: 	// lfsx f13,r10,r11
16012: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
16013: 	ctx.f13.f64 = double(temp.f32);
16014: 	// fadds f0,f13,f0
16015: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
16016: loc_8245EC4C:
16017: 	// stfsx f0,r10,r11
16018: 	ctx.fpscr.disableFlushMode();
16019: 	temp.f32 = float(ctx.f0.f64);

=== HELPER sub_8245ECE8 harmonyrecomp_recomp.21.cpp:16175-16336 ===
16175: DEFINE_REX_FUNC(sub_8245ECE8) {
16176: 	REX_FUNC_PROLOGUE();
16177: 	PPCRegister temp{};
16178: 	uint32_t ea{};
16179: 	// mflr r12
16180: 	ctx.r12.u64 = ctx.lr;
16181: 	// bl 0x827566bc
16182: 	ctx.lr = 0x8245ECF0;
16183: 	__savegprlr_29(ctx, base);
16184: 	// stfd f31,-40(r1)
16185: 	ctx.fpscr.disableFlushMode();
16186: 	REX_STORE_U64(ctx.r1.u32 + -40, ctx.f31.u64);
16187: 	// stwu r1,-144(r1)
16188: 	ea = -144 + ctx.r1.u32;
16189: 	REX_STORE_U32(ea, ctx.r1.u32);
16190: 	ctx.r1.u32 = ea;
16191: 	// mr r31,r3
16192: 	ctx.r31.u64 = ctx.r3.u64;
16193: 	// fmr f31,f1
16194: 	ctx.f31.f64 = ctx.f1.f64;
16195: 	// mr r30,r4
16196: 	ctx.r30.u64 = ctx.r4.u64;
16197: 	// mr r29,r7
16198: 	ctx.r29.u64 = ctx.r7.u64;
16199: 	// clrlwi. r11,r6,24
16200: 	ctx.r11.u64 = ctx.r6.u32 & 0xFF;
16201: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
16202: 	// beq 0x8245ed54
16203: 	if (ctx.cr0.eq) goto loc_8245ED54;
16204: 	// lis r11,-32110
16205: 	ctx.r11.s64 = -2104360960;
16206: 	// lwz r11,-9784(r11)
16207: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9784);
16208: 	// cmplwi cr6,r11,0
16209: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16210: 	// beq cr6,0x8245ed44
16211: 	if (ctx.cr6.eq) goto loc_8245ED44;
16212: 	// lbz r10,146(r11)
16213: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 146);
16214: 	// cmplwi r10,0
16215: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
16216: 	// beq 0x8245ed44
16217: 	if (ctx.cr0.eq) goto loc_8245ED44;
16218: 	// addi r4,r11,130
16219: 	ctx.r4.s64 = ctx.r11.s64 + 130;
16220: 	// addi r3,r1,80
16221: 	ctx.r3.s64 = ctx.r1.s64 + 80;
16222: 	// li r5,16
16223: 	ctx.r5.s64 = 16;
16224: 	// bl 0x827567d0
16225: 	ctx.lr = 0x8245ED3C;
16226: 	rexcrt_memcpy(ctx, base);
16227: 	// li r11,1
16228: 	ctx.r11.s64 = 1;
16229: 	// b 0x8245ed48
16230: 	goto loc_8245ED48;
16231: loc_8245ED44:
16232: 	// li r11,0
16233: 	ctx.r11.s64 = 0;
16234: loc_8245ED48:
16235: 	// clrlwi. r11,r11,24
16236: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
16237: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
16238: 	// beq 0x8245edd8
16239: 	if (ctx.cr0.eq) goto loc_8245EDD8;
16240: 	// b 0x8245ed5c
16241: 	goto loc_8245ED5C;
16242: loc_8245ED54:
16243: 	// addi r3,r1,80
16244: 	ctx.r3.s64 = ctx.r1.s64 + 80;
16245: 	// bl 0x82656638
16246: 	ctx.lr = 0x8245ED5C;
16247: 	sub_82656638(ctx, base);
16248: loc_8245ED5C:
16249: 	// lhz r11,88(r1)
16250: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r1.u32 + 88);
16251: 	// li r10,0
16252: 	ctx.r10.s64 = 0;
16253: 	// cmplw cr6,r31,r30
16254: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
16255: 	// bgt cr6,0x8245ed78
16256: 	if (ctx.cr6.gt) goto loc_8245ED78;
16257: 	// cmplw cr6,r31,r11
16258: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r11.u32, ctx.xer);
16259: 	// bgt cr6,0x8245ed94
16260: 	if (ctx.cr6.gt) goto loc_8245ED94;
16261: 	// b 0x8245ed88
16262: 	goto loc_8245ED88;
16263: loc_8245ED78:
16264: 	// cmplw cr6,r31,r11
16265: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r11.u32, ctx.xer);
16266: 	// bgt cr6,0x8245ed88
16267: 	if (ctx.cr6.gt) goto loc_8245ED88;
16268: 	// cmplwi cr6,r11,24
16269: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 24, ctx.xer);
16270: 	// ble cr6,0x8245ed90
16271: 	if (!ctx.cr6.gt) goto loc_8245ED90;
16272: loc_8245ED88:
16273: 	// cmplw cr6,r11,r30
16274: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r30.u32, ctx.xer);
16275: 	// bge cr6,0x8245ed94
16276: 	if (!ctx.cr6.lt) goto loc_8245ED94;
16277: loc_8245ED90:
16278: 	// li r10,1
16279: 	ctx.r10.s64 = 1;
16280: loc_8245ED94:
16281: 	// clrlwi. r11,r10,24
16282: 	ctx.r11.u64 = ctx.r10.u32 & 0xFF;
16283: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
16284: 	// beq 0x8245edd8
16285: 	if (ctx.cr0.eq) goto loc_8245EDD8;
16286: 	// lfs f0,28(r29)
16287: 	ctx.fpscr.disableFlushMode();
16288: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 28);
16289: 	ctx.f0.f64 = double(temp.f32);
16290: 	// lfs f13,32(r29)
16291: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 32);
16292: 	ctx.f13.f64 = double(temp.f32);
16293: 	// fadds f0,f0,f31
16294: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f31.f64));
16295: 	// lfs f12,36(r29)
16296: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 36);
16297: 	ctx.f12.f64 = double(temp.f32);
16298: 	// fadds f13,f13,f31
16299: 	ctx.f13.f64 = double(float(ctx.f13.f64 + ctx.f31.f64));
16300: 	// lfs f11,40(r29)
16301: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 40);
16302: 	ctx.f11.f64 = double(temp.f32);
16303: 	// fadds f12,f12,f31
16304: 	ctx.f12.f64 = double(float(ctx.f12.f64 + ctx.f31.f64));
16305: 	// lfs f10,44(r29)
16306: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 44);
16307: 	ctx.f10.f64 = double(temp.f32);
16308: 	// fadds f11,f11,f31
16309: 	ctx.f11.f64 = double(float(ctx.f11.f64 + ctx.f31.f64));
16310: 	// fadds f10,f10,f31
16311: 	ctx.f10.f64 = double(float(ctx.f10.f64 + ctx.f31.f64));
16312: 	// stfs f0,28(r29)
16313: 	temp.f32 = float(ctx.f0.f64);
16314: 	REX_STORE_U32(ctx.r29.u32 + 28, temp.u32);
16315: 	// stfs f13,32(r29)
16316: 	temp.f32 = float(ctx.f13.f64);
16317: 	REX_STORE_U32(ctx.r29.u32 + 32, temp.u32);
16318: 	// stfs f12,36(r29)
16319: 	temp.f32 = float(ctx.f12.f64);
16320: 	REX_STORE_U32(ctx.r29.u32 + 36, temp.u32);
16321: 	// stfs f11,40(r29)
16322: 	temp.f32 = float(ctx.f11.f64);
16323: 	REX_STORE_U32(ctx.r29.u32 + 40, temp.u32);
16324: 	// stfs f10,44(r29)
16325: 	temp.f32 = float(ctx.f10.f64);
16326: 	REX_STORE_U32(ctx.r29.u32 + 44, temp.u32);
16327: loc_8245EDD8:
16328: 	// addi r1,r1,144
16329: 	ctx.r1.s64 = ctx.r1.s64 + 144;
16330: 	// lfd f31,-40(r1)
16331: 	ctx.fpscr.disableFlushMode();
16332: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -40);
16333: 	// b 0x8275670c
16334: 	__restgprlr_29(ctx, base);
16335: 	return;
16336: }

=== SUMMARY AND LIMITATIONS ===
Helper definitions: 1; incomplete/oversized: 0
Direct calls: 1; printed: 1; cap: 100
Only numbered default sources and this exact direct-call spelling were scanned. Indirect calls, other modules, data-driven dispatch and runtime state are not covered.

```
<!-- END TRANSCRIPT: composite-equipment-effects-20261129-011553-029.txt -->
