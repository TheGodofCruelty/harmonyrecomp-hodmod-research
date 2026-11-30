# Shield Rod source repository reference

Checked 2026-11-29. The user supplied the public repository [TheGodofCruelty/harmonyrecomp-hodmod-research](https://github.com/TheGodofCruelty/harmonyrecomp-hodmod-research) for research reference. This is a snapshot of what was visible, not a live or permanent guarantee of availability, and not a replacement for an independently verified backup.

- Default branch when checked: `main`.
- Snapshot commit: [`7e422c9740818b5179c68f21d0886c2280ed0b2a`](https://github.com/TheGodofCruelty/harmonyrecomp-hodmod-research/commit/7e422c9740818b5179c68f21d0886c2280ed0b2a), committed 2026-11-29 23:05:23 UTC.
- Commit root Git tree ID: `97f9721aaaa3e278707275a25621e2c134511e4e`. The [recursive Git tree response](https://api.github.com/repos/TheGodofCruelty/harmonyrecomp-hodmod-research/git/trees/97f9721aaaa3e278707275a25621e2c134511e4e?recursive=1) reported `truncated: false`; the inventory below has 65 Git blobs. Git blob IDs are Git object SHA-1 identifiers, not plain SHA-256 file hashes.
- The [ShieldRodSources directory](https://github.com/TheGodofCruelty/harmonyrecomp-hodmod-research/tree/main/ShieldRodSources) is browsable. `main` can change; use the recorded commit when reproducing findings.

## Access and search checks

- The raw commit-pinned [`runtime/shield_rod_bridge.cpp`](https://raw.githubusercontent.com/TheGodofCruelty/harmonyrecomp-hodmod-research/7e422c9740818b5179c68f21d0886c2280ed0b2a/ShieldRodSources/runtime/shield_rod_bridge.cpp) downloaded and could be searched: `DefenseBonus` occurs on line 13. The downloaded bytes and the project copy matched byte-for-byte: 1,580 bytes, SHA-256 `098f3d98f5ee3d401eb155fd690184a8038d80f7dbfe64846362e717178fc99a`, Git blob `7c4a6e18169651cf2884f4a451a8884a5d86c40b`. This verifies that one pair only, not the entire tree.
- An unauthenticated GitHub code-search API request returned HTTP 401 requiring authentication. Do not assume server-side repository-wide search is available. Individual accessible source files can be fetched and searched; existing project source copies can also be searched, subject to tool size and scan limits. Once a project copy is removed, it is not searchable through project search unless restored or fetched for that session. Only the bridge file was tested end to end from GitHub in this check.
- GitHub lists an unsplit `runtime/shield_rod_sotn_trace.h` of 22,263,362 bytes, Git blob `59513cec5cb91234c094e239b84cba385ac16a18`. The user reports that she has the unsplit source locally and that GitHub's web UI cannot display this large file normally; it must be viewed raw. The direct-fetch tool refused the file as too large. Its complete remote contents were not directly downloaded or searched here, and the local original was not directly checked. Large-file access must be tested separately and cannot be assumed.

## Project split-header comparison

The project currently has `shield_rod_sotn_trace(part1).h` and `shield_rod_sotn_trace(part2).h`; GitHub has the single original-named header. A read-only check found:

| Project copy | Bytes | SHA-256 |
| --- | ---: | --- |
| `(part1).h` | 12,861,497 | `712d22ca257a8725fe85e4ef41ed563a54bd29757975a7b5b28d7778f70126bb` |
| `(part2).h` | 9,572,062 | `f2ce17496ec78d24237cdbfcf50782697f48cddef6a1749c03acc42e12e01d32` |

The parts are CRLF and simple byte concatenation does **not** match the GitHub blob: it is 22,433,559 bytes and has Git blob ID `25fec56a0943ece11f706acb3fd046e9368b28db`. In memory, normalizing CRLF to LF in both parts and inserting one LF **between** them produced 22,263,362 bytes, SHA-256 `a24a489341fb24d8a6a489903c469264a661df30d21a971c600f15925b0627df`, and Git blob ID `59513cec5cb91234c094e239b84cba385ac16a18`, matching the GitHub tree's recorded ID. Appending the missing LF at the end instead did not match. This is an independently computed content-address match against GitHub's reported Git SHA-1, not a direct byte comparison with a downloaded GitHub file or an authenticated SHA-256 supplied by GitHub. No reconstructed file was saved.

## Project-folder comparison and backup, 2026-11-30

The user asked whether the project `ShieldRodSources/` folder could be deleted to recover project-file capacity. A new check fetched the recursive Git tree at `97f9721aaaa3e278707275a25621e2c134511e4e` and compared the 66 existing project-file uploads against its 65 named blobs. All paths correspond after accounting for the two split project header files versus the one remote header. Of the other 64 files, 31 matched their Git blob IDs using the original project bytes; the remaining 33 matched after CRLF-to-LF normalization. The normalized, joined split header matched the tree blob as described above. These are comparisons to GitHub-reported Git SHA-1 object IDs, not direct downloads of all remote file bytes, nor proof of a complete original distribution. The raw project bytes of the 33 line-ending-different files and two split headers are not identical to the Git snapshot.

Created `ShieldRodSources-project-backup-20261130.zip` as a conversation attachment, not as a project file. It contains all 66 project files with their project-relative paths, exact names, original bytes and licenses, plus `SHA256SUMS.txt`. Every extracted ZIP entry was byte-compared with its uploaded project copy and ZIP integrity was checked. ZIP size: 1,443,114 bytes; SHA-256 `ba3f41a3648db793932d98eb1004870a7836e9d5c8e094d6b8283a90540ba428`. The user subsequently reported the matching SHA-256 `BA3F41A3648DB793932D98EB1004870A7836E9D5C8E094D6B8283A90540BA428` for the downloaded ZIP. This is a user-reported local hash check; its exact local path and any additional backup copies were not confirmed. The user separately reported keeping the unsplit source locally, but that copy was not checked. Retain the verified ZIP independently of project storage, preferably with another backup, before removing project source copies. Deleting project copies does not delete the local or GitHub copies, but project search and old project links will no longer resolve; retaining this reference does not make the deleted files locally searchable. Do not delete installed game or loader files.

**Prior plan (2026-11-29):** Keep the files in the project for then; the user created the GitHub repository so source files could be available as read-only reference during later cleanup. On 2026-11-30 the user asked about deleting the project folder; no deletion was performed by the assistant.

## Snapshot file inventory

The paths below are relative to `ShieldRodSources/` at the recorded commit and preserve case and extensions. They are names from the Git tree, not proof that each file's behavior was inspected.

### `converters/` — 11 files

```text
build_familiar_audio.py
build_shield_audio.py
build_shield_sotn.py
familiar_art.py
font_arrows.py
hodsprite.py
ndsfs.py
refectio_fx.py
shield_rod.py
sotn_disc.py
txrc.py
```

### `installer/` — 11 files

```text
app.py
dlc_discovery.py
executable_patch.py
extras.py
installer_core.py
local_build.py
package_installer.py
portable_pcm.py
portable_raster.py
shield_stfs.py
test_installer.py
```

### `licenses/` — 5 files

```text
HarmonyRecomp-BSD.txt
NocturneRecomp.txt
Python.txt
pyinstaller/COPYING.txt
tk8.6.txt
```

### `runtime/` — 18 files

```text
alucard_familiar.cpp
alucard_familiar.h
alucard_familiar_art.h
alucard_familiar_audio.h
alucard_familiar_balance.h
dlc.cpp
dlc.h
equip_card_icon.cpp
hurt_record_guest.h
refectio.cpp
refectio.h
refectio_balance.h
shield_rod.cpp
shield_rod.h
shield_rod_audio.h
shield_rod_balance.h
shield_rod_bridge.cpp
shield_rod_sotn_trace.h
```

### `spu-renderer/` — 20 files

```text
BUILD.txt
dfsound/COPYING
dfsound/adsr.c
dfsound/dma.c
dfsound/externals.h
dfsound/gauss_i.h
dfsound/nullsnd.c
dfsound/out.c
dfsound/out.h
dfsound/psemu_plugin_defs.h
dfsound/psemuxa.h
dfsound/registers.c
dfsound/registers.h
dfsound/reverb.c
dfsound/spu.c
dfsound/spu.h
dfsound/spu_config.h
dfsound/stdafx.h
dfsound/xa.c
render_sotn_spu.c
```

## Research scope

The earlier [uploaded-source investigation](lucky-set/RESEARCH_CONTINUED.md#uploaded-shield-rod-source-inspection-2026-11-29) identified an executable-based installer/build path and generated-code wrappers in the project copies. It did not establish that this source is the installed HoD proxy implementation or that user `.hodmod` packages can load arbitrary code. The repository is reference material; do not run its installers, overwrite base game files, or treat its hook examples as validated runtime hooks for our modkit.
