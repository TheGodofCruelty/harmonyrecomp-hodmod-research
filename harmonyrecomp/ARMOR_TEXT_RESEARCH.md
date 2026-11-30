# Armor index and text lookup research

Three complete historical project-export transcripts: a loose GURD index and bounded English-bank prefix scan, a static armor-text lookup trace, and a static text-ID caller trace. The loose scan does not cover all archives, overlays, registrations, or save limits and does not decode the banks. The static traces use bounded heuristic searches and direct callers; indirect calls and other patterns can be missed. These are not runtime traces and do not prove pointer provenance, package registration, string resolution, or gameplay behavior. See the research journal for later findings.

## Provenance and preservation

Each section contains the complete exported UTF-8 text, retaining any BOM as a Unicode character and normalizing CRLF and CR to LF. The project-export SHA-256 covers exported bytes, not necessarily the original local file. The normalized transcript hash covers normalized UTF-8 bytes. Line endings and project revision history are not reproduced. Keep verified local backups, scripts, original assets, screenshots, and generated sources. Historical paths are evidence, not instructions.

## lucky-index-text-20261128-200009.txt

Historical project path: `harmonyrecomp/research/lucky-index-text-20261128-200009.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `9a76f6aaa97026037383624b69d10a689c30242f99dc30635fbef7517a86cc1f`  
Normalized transcript SHA-256: `73e8b8bc0cf23b861d06925296f617ca30985caccab2e25c9b738b220ff29715`

<!-- BEGIN TRANSCRIPT: lucky-index-text-20261128-200009.txt -->
````text
Lucky Set: loose armor ranges and package text comparison
Candidate index: 250
Read-only: examines matching loose guard tables and sibling English text banks only.
Does not inspect archives, overlays, loader activation, runtime registration or save capacity.
Content may include stale or disabled generated packages. A probe match is expected if still present.
File paths may contain your Windows username.

=== Official source DLC ===
Root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc
Matching loose guard tables: 4; enumeration errors: 0
--- D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat ---
SHA-256: 8D2B336D302D6D8CA1DCD7771FBBEBA56F417B5D16826523056690C6468B2F7C
Version=1; first=236; count=4; last=239; bytes=332; expected=332; length-match=True; includes-index=False; probe-marker=False
  candidate row 0 index=236 +0..15: 00 00 00 00 00 00 00 00 00 6D 00 01 00 05 00 14
  candidate row 1 index=237 +0..15: 00 00 00 01 00 00 00 01 01 99 00 01 00 04 00 01
  candidate row 2 index=238 +0..15: 00 00 00 02 00 00 00 02 01 35 00 01 00 03 00 0B
  candidate row 3 index=239 +0..15: 00 00 00 03 00 00 00 03 00 D1 00 01 00 03 00 1F
English bank: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\text\textres03_en.txrc; bytes=1168
  SHA-256: 01DD2EFE3532C7C76E4B7DB0E7185235DE5875E86EBF95D5BDBF3E9903379B3B
  Hex prefix: 512 of 1168 bytes (complete if equal)
  0000: 54 58 52 43 8A 1A C6 11 00 00 00 01 00 00 00 20
  0010: 00 00 00 30 00 00 00 80 00 00 01 60 00 00 00 00
  0020: 00 11 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0030: 00 02 00 00 00 02 00 02 00 04 00 04 00 04 00 08
  0040: 00 01 00 0C 00 01 00 0D 00 00 00 0E 00 00 00 0E
  0050: 00 00 00 0E 00 0C 00 0E 00 0C 00 1A 00 00 00 26
  0060: 00 03 00 26 00 06 00 29 00 06 00 2F 00 00 00 35
  0070: 00 00 00 35 00 00 00 00 00 00 00 00 00 00 00 00
  0080: 04 00 00 00 04 40 00 10 06 40 00 21 08 40 00 3A
  0090: 03 40 00 5B 02 C0 00 68 03 C0 00 73 03 80 00 82
  00A0: 07 40 00 90 08 80 00 AD 0A 40 00 CF 0D 00 00 F8
  00B0: 04 C0 01 2C 0E 00 01 3F 01 00 01 77 01 80 01 7B
  00C0: 01 80 01 81 02 40 01 87 00 00 00 00 00 00 00 00
  00D0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  00E0: 00 00 00 00 00 00 00 00 09 C0 01 90 12 80 01 B7
  00F0: 10 C0 02 01 06 40 02 44 00 00 00 00 00 00 00 00
  0100: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0110: 00 00 00 00 00 00 00 00 03 80 02 5D 03 40 02 6B
  0120: 05 00 02 78 02 40 02 8C 01 80 01 7B 01 80 01 81
  0130: 03 00 02 95 01 00 01 77 02 40 01 87 07 C0 02 A1
  0140: 03 40 02 C0 07 00 02 CD 05 80 02 E9 06 80 02 FF
  0150: 05 C0 03 19 00 00 00 00 00 00 00 00 00 00 00 00
  0160: 9E E7 15 93 FD 03 65 8D D1 65 D1 E1 47 EF 8F 05
  0170: AB D4 2C 82 A3 24 22 9C 09 66 8B 13 48 9C A9 1E
  0180: 3B DB 2A 6E C8 36 5E D8 4F 4E ED 1F 2F A8 E5 2D
  0190: 86 EF 15 20 DF F6 7E CF F6 0C 87 CE 51 AA D1 37
  01A0: D0 AE 3B 74 B5 0D 7E 82 04 03 8F E1 40 61 B9 21
  01B0: 73 DC 3F 45 DE 47 4E AD 1F 28 F3 CF 31 81 F6 48
  01C0: 8C 8B D4 71 DE FD 44 B9 F1 5D B0 DA 20 CF 86 3B
  01D0: 6F A1 16 55 87 1F 49 98 EC 46 28 CA 25 70 C4 30
  01E0: 44 CE 24 5E A5 03 29 B2 A8 0F 8C F0 03 9B C4 0B
  01F0: 5F D4 F9 53 A3 CF 42 FD D3 2C 97 AC 3D 9A F4 13

--- D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat ---
SHA-256: AC17AEA3FB0B7C494A7475994D0490D97B359CA18719BFC3F8EBB6077B495CE8
Version=1; first=231; count=5; last=235; bytes=410; expected=410; length-match=True; includes-index=False; probe-marker=False
  candidate row 0 index=231 +0..15: 00 00 00 00 00 00 00 00 01 98 00 01 00 03 00 00
  candidate row 1 index=232 +0..15: 00 00 00 01 00 00 00 01 00 D0 00 01 00 01 00 1C
  candidate row 2 index=233 +0..15: 00 00 00 02 00 00 00 02 01 34 00 01 00 04 00 02
  candidate row 3 index=234 +0..15: 00 00 00 03 00 00 00 03 00 6C 00 01 00 05 00 19
  candidate row 4 index=235 +0..15: 00 00 00 04 00 00 00 04 00 6C 00 01 00 05 00 18
English bank: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\text\textres02_en.txrc; bytes=912
  SHA-256: 00B728B15EFA20DCCBCAB8399CF2FD4E21C855300A57F1B7CA3B4908D46BF324
  Hex prefix: 512 of 912 bytes (complete if equal)
  0000: 54 58 52 43 53 FE F3 5F 00 00 00 01 00 00 00 20
  0010: 00 00 00 30 00 00 00 80 00 00 01 10 00 00 00 00
  0020: 00 11 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0030: 00 00 00 00 00 00 00 00 00 05 00 00 00 05 00 05
  0040: 00 00 00 0A 00 00 00 0A 00 00 00 0A 00 00 00 0A
  0050: 00 00 00 0A 00 04 00 0A 00 04 00 0E 00 00 00 12
  0060: 00 03 00 12 00 07 00 15 00 07 00 1C 00 00 00 23
  0070: 00 00 00 23 00 00 00 00 00 00 00 00 00 00 00 00
  0080: 03 40 00 00 03 C0 00 0D 02 C0 00 1C 03 C0 00 27
  0090: 03 C0 00 36 0C 80 00 45 07 00 00 77 08 C0 00 93
  00A0: 0A 80 00 B6 0A 80 00 E0 02 40 01 0A 02 C0 01 13
  00B0: 01 C0 01 1E 01 80 01 25 0D 80 01 2B 0D C0 01 61
  00C0: 0C 80 01 98 05 00 01 CA 04 40 01 DE 03 00 01 EF
  00D0: 05 00 01 FB 01 C0 02 0F 01 80 02 16 02 40 01 0A
  00E0: 02 C0 01 13 01 C0 01 1E 00 00 00 00 00 00 00 00
  00F0: 03 40 02 1C 06 40 02 29 05 C0 02 42 06 80 02 59
  0100: 02 80 02 73 00 00 00 00 00 00 00 00 00 00 00 00
  0110: 0A 71 AE D7 19 05 64 F6 C2 1A 5A 81 BE DD 52 44
  0120: 96 EC E5 3B 92 87 C2 7C 19 75 D7 DD 3C 76 66 AA
  0130: 1C 4E 6F B7 A2 F8 44 6D 99 E2 EE 27 9C 99 C0 35
  0140: 27 28 E1 C1 09 75 46 B6 1E 0A 49 BF AB ED 4E 4A
  0150: C3 DC EA 2C 8A A1 CD 23 20 6B 8B D0 3E 79 8C DB
  0160: 0D 7E 79 A7 CA 12 07 68 B3 F4 14 4F 82 B2 93 23
  0170: 5C 96 C6 EA 36 76 9E D9 0F 25 35 AF D3 54 5D 71
  0180: BF 13 1C 5C A9 A1 BF 73 52 93 FA E3 26 95 81 CF
  0190: 35 22 74 98 CF 00 78 6F A0 05 4B 4B A1 BE E8 57
  01A0: 42 9B BD CA 28 9D 93 D5 71 32 6D D1 D1 44 6A 6A
  01B0: AB 0F 0D 41 A8 E2 F2 40 48 84 E2 EE 58 E0 BE FC
  01C0: 20 52 94 DC E4 72 4E 91 CB 14 34 6C A0 C9 59 57
  01D0: 6D B9 F7 0D 44 C2 B1 E4 2E 5B D5 D3 E0 3A 8C 91
  01E0: C7 7E 26 7C C9 DB 1D 16 62 A5 15 02 46 A9 AA A0
  01F0: 70 43 9D EA E2 3A 92 9F 8B 25 3F 6B C1 DF 1A 34

--- D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat ---
SHA-256: D5892061DF4A6C842443B04EC9DD4A57780E6D1E30EB63070CB9C0B6540AEC72
Version=1; first=240; count=5; last=244; bytes=410; expected=410; length-match=True; includes-index=False; probe-marker=False
  candidate row 0 index=240 +0..15: 00 00 00 00 00 00 00 00 01 9A 00 01 00 02 00 21
  candidate row 1 index=241 +0..15: 00 00 00 01 00 00 00 01 01 9A 00 01 00 01 00 21
  candidate row 2 index=242 +0..15: 00 00 00 02 00 00 00 02 01 9A 00 01 00 04 00 01
  candidate row 3 index=243 +0..15: 00 00 00 03 00 00 00 03 01 36 00 01 00 03 00 21
  candidate row 4 index=244 +0..15: 00 00 00 04 00 00 00 04 01 9A 00 01 00 04 00 24
English bank: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\text\textres04_en.txrc; bytes=3632
  SHA-256: 4DFF705DB3509A6A8CC677AA4E4991D07630BC05357C3B5492C680EA9AB692EE
  Hex prefix: 512 of 3632 bytes (complete if equal)
  0000: 54 58 52 43 EB 73 5D A3 00 00 00 01 00 00 00 20
  0010: 00 00 00 30 00 00 00 80 00 00 02 90 00 00 00 00
  0020: 00 11 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0030: 00 04 00 00 00 04 00 04 00 05 00 08 00 05 00 0D
  0040: 00 03 00 12 00 03 00 15 00 00 00 18 00 00 00 18
  0050: 00 00 00 18 00 15 00 18 00 15 00 2D 00 00 00 42
  0060: 00 0C 00 42 00 1B 00 4E 00 1B 00 69 00 00 00 84
  0070: 00 00 00 84 00 00 00 00 00 00 00 00 00 00 00 00
  0080: 03 40 00 00 03 C0 00 0D 03 00 00 1C 04 00 00 28
  0090: 0E 40 00 38 0E 00 00 71 09 80 00 A9 0D 80 00 CF
  00A0: 02 C0 01 05 02 80 01 10 02 C0 01 1A 02 C0 01 25
  00B0: 03 40 01 30 0A 00 01 3D 09 C0 01 65 0A 00 01 8C
  00C0: 0A 00 01 B4 0A 40 01 DC 03 40 02 05 00 00 00 00
  00D0: 01 C0 02 12 03 C0 02 19 02 C0 02 28 02 C0 02 28
  00E0: 03 00 02 33 02 40 02 3F 03 C0 02 48 02 80 02 57
  00F0: 04 00 02 61 02 00 02 71 03 80 02 79 04 00 02 87
  0100: 02 00 02 97 03 C0 02 9F 02 C0 02 AE 03 C0 02 B9
  0110: 02 40 02 C8 03 00 02 D1 02 C0 02 DD 02 00 02 E8
  0120: 03 80 02 F0 03 C0 02 FE 03 00 03 0D 03 C0 03 19
  0130: 03 80 03 28 08 C0 03 36 0E 00 03 59 06 C0 03 91
  0140: 0A 00 03 AC 0D 80 03 D4 0F 40 04 0A 0E 00 04 47
  0150: 0A C0 04 7F 0C C0 04 AA 0F 80 04 DD 0D C0 05 1B
  0160: 0D 00 05 52 09 80 05 86 0E C0 05 AC 0E 40 05 E7
  0170: 0B 40 06 20 10 00 06 4D 0D 80 06 8D 0B 00 06 C3
  0180: 0B C0 06 EF 0C 80 07 1E 01 C0 07 50 03 80 07 57
  0190: 01 C0 07 65 03 00 07 6C 04 C0 07 78 03 40 07 8B
  01A0: 02 C0 07 98 03 C0 07 A3 02 C0 07 B2 02 C0 07 BD
  01B0: 03 80 07 C8 03 C0 07 D6 03 C0 02 48 02 80 02 57
  01C0: 03 80 02 79 04 00 02 87 02 00 02 97 02 C0 02 DD
  01D0: 02 00 02 71 02 40 02 C8 03 00 02 D1 02 00 02 E8
  01E0: 04 00 02 61 02 C0 02 AE 03 C0 02 B9 02 40 02 3F
  01F0: 03 80 02 F0 03 C0 02 FE 03 00 03 0D 03 C0 03 19

--- D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat ---
SHA-256: F76B6F71A39C0DED5AE3DDF2F3C7092BEDA34B7AE69B5F77A61104FC4041CB02
Version=1; first=245; count=5; last=249; bytes=410; expected=410; length-match=True; includes-index=False; probe-marker=False
  candidate row 0 index=245 +0..15: 00 00 00 00 00 00 00 00 01 9B 00 01 00 02 00 06
  candidate row 1 index=246 +0..15: 00 00 00 01 00 00 00 01 01 9B 00 01 00 01 00 06
  candidate row 2 index=247 +0..15: 00 00 00 02 00 00 00 02 01 9B 00 01 00 04 00 01
  candidate row 3 index=248 +0..15: 00 00 00 03 00 00 00 03 01 37 00 01 00 03 00 0E
  candidate row 4 index=249 +0..15: 00 00 00 04 00 00 00 04 00 D3 00 01 00 03 00 06
English bank: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\text\textres07_en.txrc; bytes=1776
  SHA-256: DF636DC904100A123EC9C7FA2F6AE2F5D87AF9F1EAFDA48077AB29AD4F9AA68F
  Hex prefix: 512 of 1776 bytes (complete if equal)
  0000: 54 58 52 43 A9 C7 51 8F 00 00 00 01 00 00 00 20
  0010: 00 00 00 30 00 00 00 80 00 00 01 90 00 00 00 00
  0020: 00 11 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0030: 00 02 00 00 00 02 00 02 00 05 00 04 00 05 00 09
  0040: 00 01 00 0E 00 01 00 0F 00 00 00 10 00 00 00 10
  0050: 00 00 00 10 00 0A 00 10 00 0A 00 1A 00 00 00 24
  0060: 00 03 00 24 00 0D 00 27 00 0D 00 34 00 00 00 41
  0070: 00 00 00 41 00 00 00 00 00 00 00 00 00 00 00 00
  0080: 03 00 00 00 02 C0 00 0C 10 00 00 17 08 00 00 57
  0090: 03 00 00 77 02 C0 00 83 03 80 00 8E 03 40 00 9C
  00A0: 04 00 00 A9 0A 40 00 B9 0A 80 00 E2 0A C0 01 0C
  00B0: 0B 40 01 37 07 00 01 64 02 C0 01 80 03 00 01 8B
  00C0: 02 40 01 97 02 00 01 A0 03 40 01 A8 03 40 01 B5
  00D0: 02 80 01 C2 02 00 01 CC 02 C0 01 D4 02 C0 01 DF
  00E0: 02 40 01 EA 02 80 01 F3 0A 00 01 FD 0E C0 02 25
  00F0: 0C 80 02 60 0F 80 02 92 09 40 02 D0 0C 40 02 F5
  0100: 09 00 03 26 0F C0 03 4A 10 00 03 89 0C 00 03 C9
  0110: 04 80 03 F9 03 80 04 0B 02 80 01 F3 02 40 04 19
  0120: 02 80 04 22 02 40 01 97 02 00 01 A0 01 80 04 2C
  0130: 03 40 01 A8 03 40 01 B5 02 80 01 C2 02 00 01 CC
  0140: 02 C0 01 D4 02 80 01 F3 02 C0 01 DF 02 40 01 EA
  0150: 06 C0 04 32 05 00 04 4D 08 00 04 61 04 80 04 81
  0160: 04 40 04 93 05 C0 04 A4 05 C0 04 BB 05 00 04 D2
  0170: 04 80 04 E6 05 40 04 F8 08 80 05 0D 07 80 05 2F
  0180: 04 C0 05 4D 00 00 00 00 00 00 00 00 00 00 00 00
  0190: 4B FD F0 D4 5F 61 45 D4 C0 9F 62 01 03 AD CD BC
  01A0: 0A 2F 1F 97 FD D0 B4 28 E5 61 91 70 C8 E3 DA 5B
  01B0: 39 6E A0 DB B3 24 44 20 B1 A7 C8 4E 34 53 8E 93
  01C0: 6D FE 17 B1 68 63 49 CE 9B DB 56 00 56 A9 D9 A8
  01D0: 77 5D 29 92 ED 84 13 3A 5A 65 CB 6D F6 17 F7 4C
  01E0: 2E 54 91 F9 C4 2D 09 16 B8 D9 A6 3A 65 14 84 A0
  01F0: 9A 5C 02 A1 66 93 73 FB E3 ED 4C 1A 5C DD EF C8

=== Configured content (may contain stale/disabled packages) ===
Root: C:\Users\TheGodofCruelty\Documents\harmonyrecomp
Matching loose guard tables: 4; enumeration errors: 0
--- C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat ---
SHA-256: 8D2B336D302D6D8CA1DCD7771FBBEBA56F417B5D16826523056690C6468B2F7C
Version=1; first=236; count=4; last=239; bytes=332; expected=332; length-match=True; includes-index=False; probe-marker=False
  candidate row 0 index=236 +0..15: 00 00 00 00 00 00 00 00 00 6D 00 01 00 05 00 14
  candidate row 1 index=237 +0..15: 00 00 00 01 00 00 00 01 01 99 00 01 00 04 00 01
  candidate row 2 index=238 +0..15: 00 00 00 02 00 00 00 02 01 35 00 01 00 03 00 0B
  candidate row 3 index=239 +0..15: 00 00 00 03 00 00 00 03 00 D1 00 01 00 03 00 1F
English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\text\textres03_en.txrc; bytes=1168
  SHA-256: 01DD2EFE3532C7C76E4B7DB0E7185235DE5875E86EBF95D5BDBF3E9903379B3B
  Hex prefix: 512 of 1168 bytes (complete if equal)
  0000: 54 58 52 43 8A 1A C6 11 00 00 00 01 00 00 00 20
  0010: 00 00 00 30 00 00 00 80 00 00 01 60 00 00 00 00
  0020: 00 11 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0030: 00 02 00 00 00 02 00 02 00 04 00 04 00 04 00 08
  0040: 00 01 00 0C 00 01 00 0D 00 00 00 0E 00 00 00 0E
  0050: 00 00 00 0E 00 0C 00 0E 00 0C 00 1A 00 00 00 26
  0060: 00 03 00 26 00 06 00 29 00 06 00 2F 00 00 00 35
  0070: 00 00 00 35 00 00 00 00 00 00 00 00 00 00 00 00
  0080: 04 00 00 00 04 40 00 10 06 40 00 21 08 40 00 3A
  0090: 03 40 00 5B 02 C0 00 68 03 C0 00 73 03 80 00 82
  00A0: 07 40 00 90 08 80 00 AD 0A 40 00 CF 0D 00 00 F8
  00B0: 04 C0 01 2C 0E 00 01 3F 01 00 01 77 01 80 01 7B
  00C0: 01 80 01 81 02 40 01 87 00 00 00 00 00 00 00 00
  00D0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  00E0: 00 00 00 00 00 00 00 00 09 C0 01 90 12 80 01 B7
  00F0: 10 C0 02 01 06 40 02 44 00 00 00 00 00 00 00 00
  0100: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0110: 00 00 00 00 00 00 00 00 03 80 02 5D 03 40 02 6B
  0120: 05 00 02 78 02 40 02 8C 01 80 01 7B 01 80 01 81
  0130: 03 00 02 95 01 00 01 77 02 40 01 87 07 C0 02 A1
  0140: 03 40 02 C0 07 00 02 CD 05 80 02 E9 06 80 02 FF
  0150: 05 C0 03 19 00 00 00 00 00 00 00 00 00 00 00 00
  0160: 9E E7 15 93 FD 03 65 8D D1 65 D1 E1 47 EF 8F 05
  0170: AB D4 2C 82 A3 24 22 9C 09 66 8B 13 48 9C A9 1E
  0180: 3B DB 2A 6E C8 36 5E D8 4F 4E ED 1F 2F A8 E5 2D
  0190: 86 EF 15 20 DF F6 7E CF F6 0C 87 CE 51 AA D1 37
  01A0: D0 AE 3B 74 B5 0D 7E 82 04 03 8F E1 40 61 B9 21
  01B0: 73 DC 3F 45 DE 47 4E AD 1F 28 F3 CF 31 81 F6 48
  01C0: 8C 8B D4 71 DE FD 44 B9 F1 5D B0 DA 20 CF 86 3B
  01D0: 6F A1 16 55 87 1F 49 98 EC 46 28 CA 25 70 C4 30
  01E0: 44 CE 24 5E A5 03 29 B2 A8 0F 8C F0 03 9B C4 0B
  01F0: 5F D4 F9 53 A3 CF 42 FD D3 2C 97 AC 3D 9A F4 13

--- C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat ---
SHA-256: AC17AEA3FB0B7C494A7475994D0490D97B359CA18719BFC3F8EBB6077B495CE8
Version=1; first=231; count=5; last=235; bytes=410; expected=410; length-match=True; includes-index=False; probe-marker=False
  candidate row 0 index=231 +0..15: 00 00 00 00 00 00 00 00 01 98 00 01 00 03 00 00
  candidate row 1 index=232 +0..15: 00 00 00 01 00 00 00 01 00 D0 00 01 00 01 00 1C
  candidate row 2 index=233 +0..15: 00 00 00 02 00 00 00 02 01 34 00 01 00 04 00 02
  candidate row 3 index=234 +0..15: 00 00 00 03 00 00 00 03 00 6C 00 01 00 05 00 19
  candidate row 4 index=235 +0..15: 00 00 00 04 00 00 00 04 00 6C 00 01 00 05 00 18
English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\text\textres02_en.txrc; bytes=912
  SHA-256: 00B728B15EFA20DCCBCAB8399CF2FD4E21C855300A57F1B7CA3B4908D46BF324
  Hex prefix: 512 of 912 bytes (complete if equal)
  0000: 54 58 52 43 53 FE F3 5F 00 00 00 01 00 00 00 20
  0010: 00 00 00 30 00 00 00 80 00 00 01 10 00 00 00 00
  0020: 00 11 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0030: 00 00 00 00 00 00 00 00 00 05 00 00 00 05 00 05
  0040: 00 00 00 0A 00 00 00 0A 00 00 00 0A 00 00 00 0A
  0050: 00 00 00 0A 00 04 00 0A 00 04 00 0E 00 00 00 12
  0060: 00 03 00 12 00 07 00 15 00 07 00 1C 00 00 00 23
  0070: 00 00 00 23 00 00 00 00 00 00 00 00 00 00 00 00
  0080: 03 40 00 00 03 C0 00 0D 02 C0 00 1C 03 C0 00 27
  0090: 03 C0 00 36 0C 80 00 45 07 00 00 77 08 C0 00 93
  00A0: 0A 80 00 B6 0A 80 00 E0 02 40 01 0A 02 C0 01 13
  00B0: 01 C0 01 1E 01 80 01 25 0D 80 01 2B 0D C0 01 61
  00C0: 0C 80 01 98 05 00 01 CA 04 40 01 DE 03 00 01 EF
  00D0: 05 00 01 FB 01 C0 02 0F 01 80 02 16 02 40 01 0A
  00E0: 02 C0 01 13 01 C0 01 1E 00 00 00 00 00 00 00 00
  00F0: 03 40 02 1C 06 40 02 29 05 C0 02 42 06 80 02 59
  0100: 02 80 02 73 00 00 00 00 00 00 00 00 00 00 00 00
  0110: 0A 71 AE D7 19 05 64 F6 C2 1A 5A 81 BE DD 52 44
  0120: 96 EC E5 3B 92 87 C2 7C 19 75 D7 DD 3C 76 66 AA
  0130: 1C 4E 6F B7 A2 F8 44 6D 99 E2 EE 27 9C 99 C0 35
  0140: 27 28 E1 C1 09 75 46 B6 1E 0A 49 BF AB ED 4E 4A
  0150: C3 DC EA 2C 8A A1 CD 23 20 6B 8B D0 3E 79 8C DB
  0160: 0D 7E 79 A7 CA 12 07 68 B3 F4 14 4F 82 B2 93 23
  0170: 5C 96 C6 EA 36 76 9E D9 0F 25 35 AF D3 54 5D 71
  0180: BF 13 1C 5C A9 A1 BF 73 52 93 FA E3 26 95 81 CF
  0190: 35 22 74 98 CF 00 78 6F A0 05 4B 4B A1 BE E8 57
  01A0: 42 9B BD CA 28 9D 93 D5 71 32 6D D1 D1 44 6A 6A
  01B0: AB 0F 0D 41 A8 E2 F2 40 48 84 E2 EE 58 E0 BE FC
  01C0: 20 52 94 DC E4 72 4E 91 CB 14 34 6C A0 C9 59 57
  01D0: 6D B9 F7 0D 44 C2 B1 E4 2E 5B D5 D3 E0 3A 8C 91
  01E0: C7 7E 26 7C C9 DB 1D 16 62 A5 15 02 46 A9 AA A0
  01F0: 70 43 9D EA E2 3A 92 9F 8B 25 3F 6B C1 DF 1A 34

--- C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat ---
SHA-256: D5892061DF4A6C842443B04EC9DD4A57780E6D1E30EB63070CB9C0B6540AEC72
Version=1; first=240; count=5; last=244; bytes=410; expected=410; length-match=True; includes-index=False; probe-marker=False
  candidate row 0 index=240 +0..15: 00 00 00 00 00 00 00 00 01 9A 00 01 00 02 00 21
  candidate row 1 index=241 +0..15: 00 00 00 01 00 00 00 01 01 9A 00 01 00 01 00 21
  candidate row 2 index=242 +0..15: 00 00 00 02 00 00 00 02 01 9A 00 01 00 04 00 01
  candidate row 3 index=243 +0..15: 00 00 00 03 00 00 00 03 01 36 00 01 00 03 00 21
  candidate row 4 index=244 +0..15: 00 00 00 04 00 00 00 04 01 9A 00 01 00 04 00 24
English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\text\textres04_en.txrc; bytes=3632
  SHA-256: 4DFF705DB3509A6A8CC677AA4E4991D07630BC05357C3B5492C680EA9AB692EE
  Hex prefix: 512 of 3632 bytes (complete if equal)
  0000: 54 58 52 43 EB 73 5D A3 00 00 00 01 00 00 00 20
  0010: 00 00 00 30 00 00 00 80 00 00 02 90 00 00 00 00
  0020: 00 11 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0030: 00 04 00 00 00 04 00 04 00 05 00 08 00 05 00 0D
  0040: 00 03 00 12 00 03 00 15 00 00 00 18 00 00 00 18
  0050: 00 00 00 18 00 15 00 18 00 15 00 2D 00 00 00 42
  0060: 00 0C 00 42 00 1B 00 4E 00 1B 00 69 00 00 00 84
  0070: 00 00 00 84 00 00 00 00 00 00 00 00 00 00 00 00
  0080: 03 40 00 00 03 C0 00 0D 03 00 00 1C 04 00 00 28
  0090: 0E 40 00 38 0E 00 00 71 09 80 00 A9 0D 80 00 CF
  00A0: 02 C0 01 05 02 80 01 10 02 C0 01 1A 02 C0 01 25
  00B0: 03 40 01 30 0A 00 01 3D 09 C0 01 65 0A 00 01 8C
  00C0: 0A 00 01 B4 0A 40 01 DC 03 40 02 05 00 00 00 00
  00D0: 01 C0 02 12 03 C0 02 19 02 C0 02 28 02 C0 02 28
  00E0: 03 00 02 33 02 40 02 3F 03 C0 02 48 02 80 02 57
  00F0: 04 00 02 61 02 00 02 71 03 80 02 79 04 00 02 87
  0100: 02 00 02 97 03 C0 02 9F 02 C0 02 AE 03 C0 02 B9
  0110: 02 40 02 C8 03 00 02 D1 02 C0 02 DD 02 00 02 E8
  0120: 03 80 02 F0 03 C0 02 FE 03 00 03 0D 03 C0 03 19
  0130: 03 80 03 28 08 C0 03 36 0E 00 03 59 06 C0 03 91
  0140: 0A 00 03 AC 0D 80 03 D4 0F 40 04 0A 0E 00 04 47
  0150: 0A C0 04 7F 0C C0 04 AA 0F 80 04 DD 0D C0 05 1B
  0160: 0D 00 05 52 09 80 05 86 0E C0 05 AC 0E 40 05 E7
  0170: 0B 40 06 20 10 00 06 4D 0D 80 06 8D 0B 00 06 C3
  0180: 0B C0 06 EF 0C 80 07 1E 01 C0 07 50 03 80 07 57
  0190: 01 C0 07 65 03 00 07 6C 04 C0 07 78 03 40 07 8B
  01A0: 02 C0 07 98 03 C0 07 A3 02 C0 07 B2 02 C0 07 BD
  01B0: 03 80 07 C8 03 C0 07 D6 03 C0 02 48 02 80 02 57
  01C0: 03 80 02 79 04 00 02 87 02 00 02 97 02 C0 02 DD
  01D0: 02 00 02 71 02 40 02 C8 03 00 02 D1 02 00 02 E8
  01E0: 04 00 02 61 02 C0 02 AE 03 C0 02 B9 02 40 02 3F
  01F0: 03 80 02 F0 03 C0 02 FE 03 00 03 0D 03 C0 03 19

--- C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat ---
SHA-256: F76B6F71A39C0DED5AE3DDF2F3C7092BEDA34B7AE69B5F77A61104FC4041CB02
Version=1; first=245; count=5; last=249; bytes=410; expected=410; length-match=True; includes-index=False; probe-marker=False
  candidate row 0 index=245 +0..15: 00 00 00 00 00 00 00 00 01 9B 00 01 00 02 00 06
  candidate row 1 index=246 +0..15: 00 00 00 01 00 00 00 01 01 9B 00 01 00 01 00 06
  candidate row 2 index=247 +0..15: 00 00 00 02 00 00 00 02 01 9B 00 01 00 04 00 01
  candidate row 3 index=248 +0..15: 00 00 00 03 00 00 00 03 01 37 00 01 00 03 00 0E
  candidate row 4 index=249 +0..15: 00 00 00 04 00 00 00 04 00 D3 00 01 00 03 00 06
English bank: C:\Users\TheGodofCruelty\Documents\harmonyrecomp\0000000000000000\58410A7A\00000002\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\text\textres07_en.txrc; bytes=1776
  SHA-256: DF636DC904100A123EC9C7FA2F6AE2F5D87AF9F1EAFDA48077AB29AD4F9AA68F
  Hex prefix: 512 of 1776 bytes (complete if equal)
  0000: 54 58 52 43 A9 C7 51 8F 00 00 00 01 00 00 00 20
  0010: 00 00 00 30 00 00 00 80 00 00 01 90 00 00 00 00
  0020: 00 11 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0030: 00 02 00 00 00 02 00 02 00 05 00 04 00 05 00 09
  0040: 00 01 00 0E 00 01 00 0F 00 00 00 10 00 00 00 10
  0050: 00 00 00 10 00 0A 00 10 00 0A 00 1A 00 00 00 24
  0060: 00 03 00 24 00 0D 00 27 00 0D 00 34 00 00 00 41
  0070: 00 00 00 41 00 00 00 00 00 00 00 00 00 00 00 00
  0080: 03 00 00 00 02 C0 00 0C 10 00 00 17 08 00 00 57
  0090: 03 00 00 77 02 C0 00 83 03 80 00 8E 03 40 00 9C
  00A0: 04 00 00 A9 0A 40 00 B9 0A 80 00 E2 0A C0 01 0C
  00B0: 0B 40 01 37 07 00 01 64 02 C0 01 80 03 00 01 8B
  00C0: 02 40 01 97 02 00 01 A0 03 40 01 A8 03 40 01 B5
  00D0: 02 80 01 C2 02 00 01 CC 02 C0 01 D4 02 C0 01 DF
  00E0: 02 40 01 EA 02 80 01 F3 0A 00 01 FD 0E C0 02 25
  00F0: 0C 80 02 60 0F 80 02 92 09 40 02 D0 0C 40 02 F5
  0100: 09 00 03 26 0F C0 03 4A 10 00 03 89 0C 00 03 C9
  0110: 04 80 03 F9 03 80 04 0B 02 80 01 F3 02 40 04 19
  0120: 02 80 04 22 02 40 01 97 02 00 01 A0 01 80 04 2C
  0130: 03 40 01 A8 03 40 01 B5 02 80 01 C2 02 00 01 CC
  0140: 02 C0 01 D4 02 80 01 F3 02 C0 01 DF 02 40 01 EA
  0150: 06 C0 04 32 05 00 04 4D 08 00 04 61 04 80 04 81
  0160: 04 40 04 93 05 C0 04 A4 05 C0 04 BB 05 00 04 D2
  0170: 04 80 04 E6 05 40 04 F8 08 80 05 0D 07 80 05 2F
  0180: 04 C0 05 4D 00 00 00 00 00 00 00 00 00 00 00 00
  0190: 4B FD F0 D4 5F 61 45 D4 C0 9F 62 01 03 AD CD BC
  01A0: 0A 2F 1F 97 FD D0 B4 28 E5 61 91 70 C8 E3 DA 5B
  01B0: 39 6E A0 DB B3 24 44 20 B1 A7 C8 4E 34 53 8E 93
  01C0: 6D FE 17 B1 68 63 49 CE 9B DB 56 00 56 A9 D9 A8
  01D0: 77 5D 29 92 ED 84 13 3A 5A 65 CB 6D F6 17 F7 4C
  01E0: 2E 54 91 F9 C4 2D 09 16 B8 D9 A6 3A 65 14 84 A0
  01F0: 9A 5C 02 A1 66 93 73 FB E3 ED 4C 1A 5C DD EF C8

Base guardset SHA-256: E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050

````
<!-- END TRANSCRIPT: lucky-index-text-20261128-200009.txt -->

## armor-text-lookup-20261128-200734.txt

Historical project path: `harmonyrecomp/research/armor-text-lookup-20261128-200734.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `2052a4f6c7c21220e5898327cb26343cd214f733b65550fdf9403d6fb12e1861`  
Normalized transcript SHA-256: `6a17809f6051993c4c284d08720bcbbd08b0c8da3fa7745eedec0fed27a457d4`

<!-- BEGIN TRANSCRIPT: armor-text-lookup-20261128-200734.txt -->
````text
Read-only armor text and package lookup trace
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Heuristic search: direct sub_8246D8E8 calls and an immediate stride 78 in the same function.
Ranked hints are not proof of armor description, text groups, or runtime behavior. Indirect calls and other coding patterns are missed.
Files scanned: 66; incomplete or oversized function definitions: 4
sub_8246D740 definitions found: 1
sub_8246D4A8 definitions found: 1
Stride-78 candidate functions: 16; up to 12 included below

=== Target sub_8246D4A8 : harmonyrecomp_recomp.21.cpp:52393 ===
52393: DEFINE_REX_FUNC(sub_8246D4A8) {
52394: 	REX_FUNC_PROLOGUE();
52395: 	uint32_t ea{};
52396: 	// mflr r12
52397: 	ctx.r12.u64 = ctx.lr;
52398: 	// stw r12,-8(r1)
52399: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
52400: 	// std r30,-24(r1)
52401: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
52402: 	// std r31,-16(r1)
52403: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
52404: 	// stwu r1,-112(r1)
52405: 	ea = -112 + ctx.r1.u32;
52406: 	REX_STORE_U32(ea, ctx.r1.u32);
52407: 	ctx.r1.u32 = ea;
52408: 	// lwz r11,0(r4)
52409: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 0);
52410: 	// mr r31,r3
52411: 	ctx.r31.u64 = ctx.r3.u64;
52412: 	// mr r30,r4
52413: 	ctx.r30.u64 = ctx.r4.u64;
52414: 	// addi r3,r3,4
52415: 	ctx.r3.s64 = ctx.r3.s64 + 4;
52416: 	// addi r4,r4,4
52417: 	ctx.r4.s64 = ctx.r4.s64 + 4;
52418: 	// stw r11,0(r31)
52419: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
52420: 	// bl 0x8225b198
52421: 	ctx.lr = 0x8246D4D8;
52422: 	sub_8225B198(ctx, base);
52423: 	// lwz r11,32(r30)
52424: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 32);
52425: 	// mr r3,r31
52426: 	ctx.r3.u64 = ctx.r31.u64;
52427: 	// stw r11,32(r31)
52428: 	REX_STORE_U32(ctx.r31.u32 + 32, ctx.r11.u32);
52429: 	// lwz r11,36(r30)
52430: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
52431: 	// stw r11,36(r31)
52432: 	REX_STORE_U32(ctx.r31.u32 + 36, ctx.r11.u32);
52433: 	// lwz r11,40(r30)
52434: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 40);
52435: 	// stw r11,40(r31)
52436: 	REX_STORE_U32(ctx.r31.u32 + 40, ctx.r11.u32);
52437: 	// lwz r11,44(r30)
52438: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 44);
52439: 	// stw r11,44(r31)
52440: 	REX_STORE_U32(ctx.r31.u32 + 44, ctx.r11.u32);
52441: 	// lwz r11,48(r30)
52442: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
52443: 	// stw r11,48(r31)
52444: 	REX_STORE_U32(ctx.r31.u32 + 48, ctx.r11.u32);
52445: 	// lwz r11,52(r30)
52446: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 52);
52447: 	// stw r11,52(r31)
52448: 	REX_STORE_U32(ctx.r31.u32 + 52, ctx.r11.u32);
52449: 	// lbz r11,56(r30)
52450: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 56);
52451: 	// stb r11,56(r31)
52452: 	REX_STORE_U8(ctx.r31.u32 + 56, ctx.r11.u8);
52453: 	// addi r1,r1,112
52454: 	ctx.r1.s64 = ctx.r1.s64 + 112;
52455: 	// lwz r12,-8(r1)
52456: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
52457: 	// mtlr r12
52458: 	ctx.lr = ctx.r12.u64;
52459: 	// ld r30,-24(r1)
52460: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
52461: 	// ld r31,-16(r1)
52462: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
52463: 	// blr 
52464: 	return;
52465: }

=== Target sub_8246D740 : harmonyrecomp_recomp.21.cpp:52777 ===
52777: DEFINE_REX_FUNC(sub_8246D740) {
52778: 	REX_FUNC_PROLOGUE();
52779: 	uint32_t ea{};
52780: 	// mflr r12
52781: 	ctx.r12.u64 = ctx.lr;
52782: 	// bl 0x827566bc
52783: 	ctx.lr = 0x8246D748;
52784: 	__savegprlr_29(ctx, base);
52785: 	// stwu r1,-176(r1)
52786: 	ea = -176 + ctx.r1.u32;
52787: 	REX_STORE_U32(ea, ctx.r1.u32);
52788: 	ctx.r1.u32 = ea;
52789: 	// lis r11,-32110
52790: 	ctx.r11.s64 = -2104360960;
52791: 	// mr r29,r5
52792: 	ctx.r29.u64 = ctx.r5.u64;
52793: 	// lwz r11,-9868(r11)
52794: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9868);
52795: 	// cmplwi cr6,r11,0
52796: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
52797: 	// beq cr6,0x8246d7d8
52798: 	if (ctx.cr6.eq) goto loc_8246D7D8;
52799: 	// cmplwi cr6,r3,0
52800: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
52801: 	// beq cr6,0x8246d780
52802: 	if (ctx.cr6.eq) goto loc_8246D780;
52803: 	// lwz r11,16(r3)
52804: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 16);
52805: 	// lwz r11,8(r11)
52806: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
52807: 	// cmplw cr6,r5,r11
52808: 	ctx.cr6.compare<uint32_t>(ctx.r5.u32, ctx.r11.u32, ctx.xer);
52809: 	// bge cr6,0x8246d780
52810: 	if (!ctx.cr6.lt) goto loc_8246D780;
52811: 	// li r3,0
52812: 	ctx.r3.s64 = 0;
52813: 	// b 0x8246d7dc
52814: 	goto loc_8246D7DC;
52815: loc_8246D780:
52816: 	// lwz r31,4(r4)
52817: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r4.u32 + 4);
52818: 	// lwz r30,8(r4)
52819: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r4.u32 + 8);
52820: 	// b 0x8246d7d0
52821: 	goto loc_8246D7D0;
52822: loc_8246D78C:
52823: 	// mr r4,r31
52824: 	ctx.r4.u64 = ctx.r31.u64;
52825: 	// addi r3,r1,80
52826: 	ctx.r3.s64 = ctx.r1.s64 + 80;
52827: 	// bl 0x8246d4a8
52828: 	ctx.lr = 0x8246D798;
52829: 	sub_8246D4A8(ctx, base);
52830: 	// lwz r11,124(r1)
52831: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
52832: 	// cmplwi cr6,r11,0
52833: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
52834: 	// beq cr6,0x8246d7bc
52835: 	if (ctx.cr6.eq) goto loc_8246D7BC;
52836: 	// lwz r11,112(r1)
52837: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 112);
52838: 	// cmplw cr6,r11,r29
52839: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r29.u32, ctx.xer);
52840: 	// bgt cr6,0x8246d7bc
52841: 	if (ctx.cr6.gt) goto loc_8246D7BC;
52842: 	// lwz r11,116(r1)
52843: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
52844: 	// cmplw cr6,r29,r11
52845: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
52846: 	// ble cr6,0x8246d7e4
52847: 	if (!ctx.cr6.gt) goto loc_8246D7E4;
52848: loc_8246D7BC:
52849: 	// li r5,0
52850: 	ctx.r5.s64 = 0;
52851: 	// li r4,1
52852: 	ctx.r4.s64 = 1;
52853: 	// addi r3,r1,84
52854: 	ctx.r3.s64 = ctx.r1.s64 + 84;
52855: 	// bl 0x82371af8
52856: 	ctx.lr = 0x8246D7CC;
52857: 	sub_82371AF8(ctx, base);
52858: 	// addi r31,r31,60
52859: 	ctx.r31.s64 = ctx.r31.s64 + 60;
52860: loc_8246D7D0:
52861: 	// cmplw cr6,r31,r30
52862: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
52863: 	// bne cr6,0x8246d78c
52864: 	if (!ctx.cr6.eq) goto loc_8246D78C;
52865: loc_8246D7D8:
52866: 	// li r3,-1
52867: 	ctx.r3.s64 = -1;
52868: loc_8246D7DC:
52869: 	// addi r1,r1,176
52870: 	ctx.r1.s64 = ctx.r1.s64 + 176;
52871: 	// b 0x8275670c
52872: 	__restgprlr_29(ctx, base);
52873: 	return;
52874: loc_8246D7E4:
52875: 	// li r5,0
52876: 	ctx.r5.s64 = 0;
52877: 	// lwz r31,80(r1)
52878: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
52879: 	// li r4,1
52880: 	ctx.r4.s64 = 1;
52881: 	// addi r3,r1,84
52882: 	ctx.r3.s64 = ctx.r1.s64 + 84;
52883: 	// bl 0x82371af8
52884: 	ctx.lr = 0x8246D7F8;
52885: 	sub_82371AF8(ctx, base);
52886: 	// mr r3,r31
52887: 	ctx.r3.u64 = ctx.r31.u64;
52888: 	// b 0x8246d7dc
52889: 	goto loc_8246D7DC;
52890: }

=== Candidate sub_823C90C0 : harmonyrecomp_recomp.16.cpp:17180; score=6; hints=oris-immediate-3, word-at-return-pointer-plus-4 ===
17180: DEFINE_REX_FUNC(sub_823C90C0) {
17181: 	REX_FUNC_PROLOGUE();
17182: 	uint32_t ea{};
17183: 	// mflr r12
17184: 	ctx.r12.u64 = ctx.lr;
17185: 	// bl 0x827566b8
17186: 	ctx.lr = 0x823C90C8;
17187: 	__savegprlr_28(ctx, base);
17188: 	// stwu r1,-128(r1)
17189: 	ea = -128 + ctx.r1.u32;
17190: 	REX_STORE_U32(ea, ctx.r1.u32);
17191: 	ctx.r1.u32 = ea;
17192: 	// lis r10,-32227
17193: 	ctx.r10.s64 = -2112028672;
17194: 	// mr r7,r3
17195: 	ctx.r7.u64 = ctx.r3.u64;
17196: 	// addi r10,r10,18552
17197: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
17198: 	// li r11,0
17199: 	ctx.r11.s64 = 0;
17200: 	// addi r10,r10,4
17201: 	ctx.r10.s64 = ctx.r10.s64 + 4;
17202: loc_823C90E0:
17203: 	// lwz r9,0(r10)
17204: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
17205: 	// cmplw cr6,r7,r9
17206: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r9.u32, ctx.xer);
17207: 	// blt cr6,0x823c9128
17208: 	if (ctx.cr6.lt) goto loc_823C9128;
17209: 	// addi r11,r11,1
17210: 	ctx.r11.s64 = ctx.r11.s64 + 1;
17211: 	// addi r10,r10,4
17212: 	ctx.r10.s64 = ctx.r10.s64 + 4;
17213: 	// cmplwi cr6,r11,16
17214: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
17215: 	// blt cr6,0x823c90e0
17216: 	if (ctx.cr6.lt) goto loc_823C90E0;
17217: 	// li r29,0
17218: 	ctx.r29.s64 = 0;
17219: loc_823C9100:
17220: 	// mr r3,r7
17221: 	ctx.r3.u64 = ctx.r7.u64;
17222: 	// bl 0x823c8be8
17223: 	ctx.lr = 0x823C9108;
17224: 	sub_823C8BE8(ctx, base);
17225: 	// mr r30,r3
17226: 	ctx.r30.u64 = ctx.r3.u64;
17227: 	// mr r3,r7
17228: 	ctx.r3.u64 = ctx.r7.u64;
17229: 	// li r31,0
17230: 	ctx.r31.s64 = 0;
17231: 	// bl 0x823c8c40
17232: 	ctx.lr = 0x823C9118;
17233: 	sub_823C8C40(ctx, base);
17234: 	// cmpwi r3,0
17235: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
17236: 	// bge 0x823c9130
17237: 	if (!ctx.cr0.lt) goto loc_823C9130;
17238: 	// li r3,-1
17239: 	ctx.r3.s64 = -1;
17240: 	// b 0x823c943c
17241: 	goto loc_823C943C;
17242: loc_823C9128:
17243: 	// mr r29,r11
17244: 	ctx.r29.u64 = ctx.r11.u64;
17245: 	// b 0x823c9100
17246: 	goto loc_823C9100;
17247: loc_823C9130:
17248: 	// rlwinm r28,r3,4,16,27
17249: 	ctx.r28.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 4) & 0xFFF0;
17250: 	// cmplwi cr6,r29,15
17251: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 15, ctx.xer);
17252: 	// bgt cr6,0x823c9438
17253: 	if (ctx.cr6.gt) goto loc_823C9438;
17254: 	// lis r12,-32226
17255: 	ctx.r12.s64 = -2111963136;
17256: 	// addi r12,r12,-4800
17257: 	ctx.r12.s64 = ctx.r12.s64 + -4800;
17258: 	// lbzx r0,r12,r29
17259: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r29.u32);
17260: 	// rlwinm r0,r0,2,0,29
17261: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r0.u32 | (ctx.r0.u64 << 32), 2) & 0xFFFFFFFC;
17262: 	// lis r12,-32195
17263: 	ctx.r12.s64 = -2109931520;
17264: 	// nop 
17265: 	// addi r12,r12,-28316
17266: 	ctx.r12.s64 = ctx.r12.s64 + -28316;
17267: 	// add r12,r12,r0
17268: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
17269: 	// mtctr r12
17270: 	ctx.ctr.u64 = ctx.r12.u64;
17271: 	// bctr 
17272: 	switch (ctx.r29.u32) {
17273: 	case 0:
17274: 		goto loc_823C9164;
17275: 	case 1:
17276: 		goto loc_823C9164;
17277: 	case 2:
17278: 		goto loc_823C9164;
17279: 	case 3:
17280: 		goto loc_823C916C;
17281: 	case 4:
17282: 		goto loc_823C91C8;
17283: 	case 5:
17284: 		goto loc_823C9224;
17285: 	case 6:
17286: 		goto loc_823C9280;
17287: 	case 7:
17288: 		goto loc_823C92C4;
17289: 	case 8:
17290: 		goto loc_823C92D8;
17291: 	case 9:
17292: 		goto loc_823C92FC;
17293: 	case 10:
17294: 		goto loc_823C9320;
17295: 	case 11:
17296: 		goto loc_823C932C;
17297: 	case 12:
17298: 		goto loc_823C9338;
17299: 	case 13:
17300: 		goto loc_823C9344;
17301: 	case 14:
17302: 		goto loc_823C93A0;
17303: 	case 15:
17304: 		goto loc_823C93C4;
17305: 	default:
17306: 		__builtin_trap(); // Switch case out of range
17307: 	}
17308: loc_823C9164:
17309: 	// li r31,-1
17310: 	ctx.r31.s64 = -1;
17311: 	// b 0x823c9438
17312: 	goto loc_823C9438;
17313: loc_823C916C:
17314: 	// lis r11,-32110
17315: 	ctx.r11.s64 = -2104360960;
17316: 	// lwz r11,-9872(r11)
17317: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
17318: 	// cmplwi cr6,r11,0
17319: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17320: 	// beq cr6,0x823c919c
17321: 	if (ctx.cr6.eq) goto loc_823C919C;
17322: 	// lwz r3,4(r11)
17323: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17324: 	// cmplwi cr6,r3,0
17325: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17326: 	// beq cr6,0x823c919c
17327: 	if (ctx.cr6.eq) goto loc_823C919C;
17328: 	// li r6,150
17329: 	ctx.r6.s64 = 150;
17330: 	// mr r5,r30
17331: 	ctx.r5.u64 = ctx.r30.u64;
17332: 	// addi r4,r11,12
17333: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17334: 	// bl 0x8246d8e8
17335: 	ctx.lr = 0x823C9198;
17336: 	sub_8246D8E8(ctx, base);
17337: 	// b 0x823c91a0
17338: 	goto loc_823C91A0;
17339: loc_823C919C:
17340: 	// li r3,0
17341: 	ctx.r3.s64 = 0;
17342: loc_823C91A0:
17343: 	// cmplwi cr6,r3,0
17344: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17345: 	// beq cr6,0x823c91b0
17346: 	if (ctx.cr6.eq) goto loc_823C91B0;
17347: 	// lwz r11,60(r3)
17348: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 60);
17349: 	// b 0x823c91b4
17350: 	goto loc_823C91B4;
17351: loc_823C91B0:
17352: 	// li r11,-1
17353: 	ctx.r11.s64 = -1;
17354: loc_823C91B4:
17355: 	// rlwinm r10,r28,22,0,9
17356: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r28.u32 | (ctx.r28.u64 << 32), 22) & 0xFFC00000;
17357: 	// clrlwi r11,r11,16
17358: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
17359: 	// or r11,r10,r11
17360: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
17361: 	// oris r31,r11,1
17362: 	ctx.r31.u64 = ctx.r11.u64 | 65536;
17363: 	// b 0x823c9438
17364: 	goto loc_823C9438;
17365: loc_823C91C8:
17366: 	// lis r11,-32110
17367: 	ctx.r11.s64 = -2104360960;
17368: 	// lwz r11,-9852(r11)
17369: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
17370: 	// cmplwi cr6,r11,0
17371: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17372: 	// beq cr6,0x823c91f8
17373: 	if (ctx.cr6.eq) goto loc_823C91F8;
17374: 	// lwz r3,4(r11)
17375: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17376: 	// cmplwi cr6,r3,0
17377: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17378: 	// beq cr6,0x823c91f8
17379: 	if (ctx.cr6.eq) goto loc_823C91F8;
17380: 	// li r6,78
17381: 	ctx.r6.s64 = 78;
17382: 	// mr r5,r30
17383: 	ctx.r5.u64 = ctx.r30.u64;
17384: 	// addi r4,r11,12
17385: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17386: 	// bl 0x8246d8e8
17387: 	ctx.lr = 0x823C91F4;
17388: 	sub_8246D8E8(ctx, base);
17389: 	// b 0x823c91fc
17390: 	goto loc_823C91FC;
17391: loc_823C91F8:
17392: 	// li r3,0
17393: 	ctx.r3.s64 = 0;
17394: loc_823C91FC:
17395: 	// cmplwi cr6,r3,0
17396: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17397: 	// beq cr6,0x823c920c
17398: 	if (ctx.cr6.eq) goto loc_823C920C;
17399: 	// lwz r11,4(r3)
17400: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
17401: 	// b 0x823c9210
17402: 	goto loc_823C9210;
17403: loc_823C920C:
17404: 	// li r11,-1
17405: 	ctx.r11.s64 = -1;
17406: loc_823C9210:
17407: 	// rlwinm r10,r28,22,0,9
17408: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r28.u32 | (ctx.r28.u64 << 32), 22) & 0xFFC00000;
17409: 	// clrlwi r11,r11,16
17410: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
17411: 	// or r11,r10,r11
17412: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
17413: 	// oris r31,r11,3
17414: 	ctx.r31.u64 = ctx.r11.u64 | 196608;
17415: 	// b 0x823c9438
17416: 	goto loc_823C9438;
17417: loc_823C9224:
17418: 	// lis r11,-32110
17419: 	ctx.r11.s64 = -2104360960;
17420: 	// lwz r11,-9876(r11)
17421: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
17422: 	// cmplwi cr6,r11,0
17423: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17424: 	// beq cr6,0x823c9254
17425: 	if (ctx.cr6.eq) goto loc_823C9254;
17426: 	// lwz r3,4(r11)
17427: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17428: 	// cmplwi cr6,r3,0
17429: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17430: 	// beq cr6,0x823c9254
17431: 	if (ctx.cr6.eq) goto loc_823C9254;
17432: 	// li r6,70
17433: 	ctx.r6.s64 = 70;
17434: 	// mr r5,r30
17435: 	ctx.r5.u64 = ctx.r30.u64;
17436: 	// addi r4,r11,12
17437: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17438: 	// bl 0x8246d8e8
17439: 	ctx.lr = 0x823C9250;
17440: 	sub_8246D8E8(ctx, base);
17441: 	// b 0x823c9258
17442: 	goto loc_823C9258;
17443: loc_823C9254:
17444: 	// li r3,0
17445: 	ctx.r3.s64 = 0;
17446: loc_823C9258:
17447: 	// cmplwi cr6,r3,0
17448: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17449: 	// beq cr6,0x823c9268
17450: 	if (ctx.cr6.eq) goto loc_823C9268;
17451: 	// lwz r11,38(r3)
17452: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 38);
17453: 	// b 0x823c926c
17454: 	goto loc_823C926C;
17455: loc_823C9268:
17456: 	// li r11,-1
17457: 	ctx.r11.s64 = -1;
17458: loc_823C926C:
17459: 	// rlwinm r10,r28,22,0,9
17460: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r28.u32 | (ctx.r28.u64 << 32), 22) & 0xFFC00000;
17461: 	// clrlwi r11,r11,16
17462: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
17463: 	// or r11,r10,r11
17464: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
17465: 	// oris r31,r11,14
17466: 	ctx.r31.u64 = ctx.r11.u64 | 917504;
17467: 	// b 0x823c9438
17468: 	goto loc_823C9438;
17469: loc_823C9280:
17470: 	// lis r11,-32110
17471: 	ctx.r11.s64 = -2104360960;
17472: 	// lwz r11,-9836(r11)
17473: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
17474: 	// cmplwi cr6,r11,0
17475: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17476: 	// beq cr6,0x823c92b0
17477: 	if (ctx.cr6.eq) goto loc_823C92B0;
17478: 	// lwz r3,4(r11)
17479: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17480: 	// cmplwi cr6,r3,0
17481: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17482: 	// beq cr6,0x823c92b0
17483: 	if (ctx.cr6.eq) goto loc_823C92B0;
17484: 	// li r6,60
17485: 	ctx.r6.s64 = 60;
17486: loc_823C92A0:
17487: 	// mr r5,r30
17488: 	ctx.r5.u64 = ctx.r30.u64;
17489: 	// addi r4,r11,12
17490: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17491: 	// bl 0x8246d8e8
17492: 	ctx.lr = 0x823C92AC;
17493: 	sub_8246D8E8(ctx, base);
17494: 	// b 0x823c92b4
17495: 	goto loc_823C92B4;
17496: loc_823C92B0:
17497: 	// li r3,0
17498: 	ctx.r3.s64 = 0;
17499: loc_823C92B4:
17500: 	// cmplwi cr6,r3,0
17501: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17502: 	// beq cr6,0x823c9268
17503: 	if (ctx.cr6.eq) goto loc_823C9268;
17504: loc_823C92BC:
17505: 	// lwz r11,4(r3)
17506: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
17507: 	// b 0x823c926c
17508: 	goto loc_823C926C;
17509: loc_823C92C4:
17510: 	// mr r3,r30
17511: 	ctx.r3.u64 = ctx.r30.u64;
17512: 	// bl 0x8246e3b0
17513: 	ctx.lr = 0x823C92CC;
17514: 	sub_8246E3B0(ctx, base);
17515: loc_823C92CC:
17516: 	// cmplwi r3,0
17517: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17518: 	// beq 0x823c9268
17519: 	if (ctx.cr0.eq) goto loc_823C9268;
17520: 	// b 0x823c92bc
17521: 	goto loc_823C92BC;
17522: loc_823C92D8:
17523: 	// lis r11,-32110
17524: 	ctx.r11.s64 = -2104360960;
17525: 	// lwz r11,-9848(r11)
17526: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9848);
17527: 	// cmplwi cr6,r11,0
17528: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17529: 	// beq cr6,0x823c92b0
17530: 	if (ctx.cr6.eq) goto loc_823C92B0;
17531: 	// lwz r3,4(r11)
17532: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17533: 	// cmplwi cr6,r3,0
17534: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17535: 	// beq cr6,0x823c92b0
17536: 	if (ctx.cr6.eq) goto loc_823C92B0;
17537: 	// li r6,58
17538: 	ctx.r6.s64 = 58;
17539: 	// b 0x823c92a0
17540: 	goto loc_823C92A0;
17541: loc_823C92FC:
17542: 	// lis r11,-32110
17543: 	ctx.r11.s64 = -2104360960;
17544: 	// lwz r11,-9856(r11)
17545: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
17546: 	// cmplwi cr6,r11,0
17547: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17548: 	// beq cr6,0x823c92b0
17549: 	if (ctx.cr6.eq) goto loc_823C92B0;
17550: 	// lwz r3,4(r11)
17551: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17552: 	// cmplwi cr6,r3,0
17553: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17554: 	// beq cr6,0x823c92b0
17555: 	if (ctx.cr6.eq) goto loc_823C92B0;
17556: 	// li r6,62
17557: 	ctx.r6.s64 = 62;
17558: 	// b 0x823c92a0
17559: 	goto loc_823C92A0;
17560: loc_823C9320:
17561: 	// mr r3,r30
17562: 	ctx.r3.u64 = ctx.r30.u64;
17563: 	// bl 0x8246ede0
17564: 	ctx.lr = 0x823C9328;
17565: 	sub_8246EDE0(ctx, base);
17566: 	// b 0x823c92cc
17567: 	goto loc_823C92CC;
17568: loc_823C932C:
17569: 	// mr r3,r30
17570: 	ctx.r3.u64 = ctx.r30.u64;
17571: 	// bl 0x8246e328
17572: 	ctx.lr = 0x823C9334;
17573: 	sub_8246E328(ctx, base);
17574: 	// b 0x823c92cc
17575: 	goto loc_823C92CC;
17576: loc_823C9338:
17577: 	// mr r3,r30
17578: 	ctx.r3.u64 = ctx.r30.u64;
17579: 	// bl 0x8246e8e8
17580: 	ctx.lr = 0x823C9340;
17581: 	sub_8246E8E8(ctx, base);
17582: 	// b 0x823c92cc
17583: 	goto loc_823C92CC;
17584: loc_823C9344:
17585: 	// lis r11,-32110
17586: 	ctx.r11.s64 = -2104360960;
17587: 	// lwz r11,-9820(r11)
17588: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
17589: 	// cmplwi cr6,r11,0
17590: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17591: 	// beq cr6,0x823c9374
17592: 	if (ctx.cr6.eq) goto loc_823C9374;
17593: 	// lwz r3,4(r11)
17594: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17595: 	// cmplwi cr6,r3,0
17596: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17597: 	// beq cr6,0x823c9374
17598: 	if (ctx.cr6.eq) goto loc_823C9374;
17599: 	// li r6,58
17600: 	ctx.r6.s64 = 58;
17601: loc_823C9364:
17602: 	// mr r5,r30
17603: 	ctx.r5.u64 = ctx.r30.u64;
17604: 	// addi r4,r11,12
17605: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17606: 	// bl 0x8246d8e8
17607: 	ctx.lr = 0x823C9370;
17608: 	sub_8246D8E8(ctx, base);
17609: 	// b 0x823c9378
17610: 	goto loc_823C9378;
17611: loc_823C9374:
17612: 	// li r3,0
17613: 	ctx.r3.s64 = 0;
17614: loc_823C9378:
17615: 	// cmplwi cr6,r3,0
17616: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17617: 	// beq cr6,0x823c9388
17618: 	if (ctx.cr6.eq) goto loc_823C9388;
17619: 	// lwz r11,4(r3)
17620: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
17621: 	// b 0x823c938c
17622: 	goto loc_823C938C;
17623: loc_823C9388:
17624: 	// li r11,-1
17625: 	ctx.r11.s64 = -1;
17626: loc_823C938C:
17627: 	// rlwinm r10,r28,22,0,9
17628: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r28.u32 | (ctx.r28.u64 << 32), 22) & 0xFFC00000;
17629: 	// clrlwi r11,r11,16
17630: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
17631: 	// or r11,r10,r11
17632: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
17633: 	// oris r31,r11,5
17634: 	ctx.r31.u64 = ctx.r11.u64 | 327680;
17635: 	// b 0x823c9438
17636: 	goto loc_823C9438;
17637: loc_823C93A0:
17638: 	// lis r11,-32110
17639: 	ctx.r11.s64 = -2104360960;
17640: 	// lwz r11,-9832(r11)
17641: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9832);
17642: 	// cmplwi cr6,r11,0
17643: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17644: 	// beq cr6,0x823c9374
17645: 	if (ctx.cr6.eq) goto loc_823C9374;
17646: 	// lwz r3,4(r11)
17647: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17648: 	// cmplwi cr6,r3,0
17649: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17650: 	// beq cr6,0x823c9374
17651: 	if (ctx.cr6.eq) goto loc_823C9374;
17652: 	// li r6,54
17653: 	ctx.r6.s64 = 54;
17654: 	// b 0x823c9364
17655: 	goto loc_823C9364;
17656: loc_823C93C4:
17657: 	// lis r11,-32110
17658: 	ctx.r11.s64 = -2104360960;
17659: 	// lwz r11,-9840(r11)
17660: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9840);
17661: 	// cmplwi cr6,r11,0
17662: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17663: 	// beq cr6,0x823c9410
17664: 	if (ctx.cr6.eq) goto loc_823C9410;
17665: 	// lwz r11,4(r11)
17666: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17667: 	// cmplwi cr6,r11,0
17668: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17669: 	// beq cr6,0x823c9410
17670: 	if (ctx.cr6.eq) goto loc_823C9410;
17671: 	// lis r10,-32110
17672: 	ctx.r10.s64 = -2104360960;
17673: 	// lwz r10,-9868(r10)
17674: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + -9868);
17675: 	// cmplwi cr6,r10,0
17676: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
17677: 	// beq cr6,0x823c9410
17678: 	if (ctx.cr6.eq) goto loc_823C9410;
17679: 	// lwz r11,16(r11)
17680: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
17681: 	// lwz r10,8(r11)
17682: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
17683: 	// cmplw cr6,r10,r30
17684: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r30.u32, ctx.xer);
17685: 	// ble cr6,0x823c9410
17686: 	if (!ctx.cr6.gt) goto loc_823C9410;
17687: 	// mulli r10,r30,12
17688: 	ctx.r10.s64 = static_cast<int64_t>(ctx.r30.u64 * static_cast<uint64_t>(12));
17689: 	// add r11,r10,r11
17690: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
17691: 	// addi r11,r11,20
17692: 	ctx.r11.s64 = ctx.r11.s64 + 20;
17693: 	// b 0x823c9414
17694: 	goto loc_823C9414;
17695: loc_823C9410:
17696: 	// li r11,0
17697: 	ctx.r11.s64 = 0;
17698: loc_823C9414:
17699: 	// cmplwi cr6,r11,0
17700: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17701: 	// beq cr6,0x823c9424
17702: 	if (ctx.cr6.eq) goto loc_823C9424;
17703: 	// lwz r11,4(r11)
17704: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17705: 	// b 0x823c9428
17706: 	goto loc_823C9428;
17707: loc_823C9424:
17708: 	// li r11,-1
17709: 	ctx.r11.s64 = -1;
17710: loc_823C9428:
17711: 	// rlwinm r10,r28,22,0,9
17712: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r28.u32 | (ctx.r28.u64 << 32), 22) & 0xFFC00000;
17713: 	// clrlwi r11,r11,16
17714: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
17715: 	// or r11,r10,r11
17716: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
17717: 	// oris r31,r11,16
17718: 	ctx.r31.u64 = ctx.r11.u64 | 1048576;
17719: loc_823C9438:
17720: 	// mr r3,r31
17721: 	ctx.r3.u64 = ctx.r31.u64;
17722: loc_823C943C:
17723: 	// addi r1,r1,128
17724: 	ctx.r1.s64 = ctx.r1.s64 + 128;
17725: 	// b 0x82756708
17726: 	__restgprlr_28(ctx, base);
17727: 	return;
17728: }

=== Candidate sub_823C8D50 : harmonyrecomp_recomp.16.cpp:16642; score=1; hints=oris-immediate-2 ===
16642: DEFINE_REX_FUNC(sub_823C8D50) {
16643: 	REX_FUNC_PROLOGUE();
16644: 	uint32_t ea{};
16645: 	// mflr r12
16646: 	ctx.r12.u64 = ctx.lr;
16647: 	// bl 0x827566bc
16648: 	ctx.lr = 0x823C8D58;
16649: 	__savegprlr_29(ctx, base);
16650: 	// stwu r1,-112(r1)
16651: 	ea = -112 + ctx.r1.u32;
16652: 	REX_STORE_U32(ea, ctx.r1.u32);
16653: 	ctx.r1.u32 = ea;
16654: 	// lis r10,-32227
16655: 	ctx.r10.s64 = -2112028672;
16656: 	// mr r7,r3
16657: 	ctx.r7.u64 = ctx.r3.u64;
16658: 	// addi r10,r10,18552
16659: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
16660: 	// li r11,0
16661: 	ctx.r11.s64 = 0;
16662: 	// addi r10,r10,4
16663: 	ctx.r10.s64 = ctx.r10.s64 + 4;
16664: loc_823C8D70:
16665: 	// lwz r9,0(r10)
16666: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
16667: 	// cmplw cr6,r7,r9
16668: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r9.u32, ctx.xer);
16669: 	// blt cr6,0x823c8de0
16670: 	if (ctx.cr6.lt) goto loc_823C8DE0;
16671: 	// addi r11,r11,1
16672: 	ctx.r11.s64 = ctx.r11.s64 + 1;
16673: 	// addi r10,r10,4
16674: 	ctx.r10.s64 = ctx.r10.s64 + 4;
16675: 	// cmplwi cr6,r11,16
16676: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
16677: 	// blt cr6,0x823c8d70
16678: 	if (ctx.cr6.lt) goto loc_823C8D70;
16679: 	// li r30,0
16680: 	ctx.r30.s64 = 0;
16681: loc_823C8D90:
16682: 	// mr r3,r7
16683: 	ctx.r3.u64 = ctx.r7.u64;
16684: 	// bl 0x823c8be8
16685: 	ctx.lr = 0x823C8D98;
16686: 	sub_823C8BE8(ctx, base);
16687: 	// mr r31,r3
16688: 	ctx.r31.u64 = ctx.r3.u64;
16689: 	// mr r3,r7
16690: 	ctx.r3.u64 = ctx.r7.u64;
16691: 	// bl 0x823c8c40
16692: 	ctx.lr = 0x823C8DA4;
16693: 	sub_823C8C40(ctx, base);
16694: 	// cmpwi r3,0
16695: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
16696: 	// blt 0x823c90b4
16697: 	if (ctx.cr0.lt) goto loc_823C90B4;
16698: 	// rlwinm r29,r3,4,16,27
16699: 	ctx.r29.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 4) & 0xFFF0;
16700: 	// cmplwi cr6,r30,15
16701: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 15, ctx.xer);
16702: 	// bgt cr6,0x823c90b4
16703: 	if (ctx.cr6.gt) goto loc_823C90B4;
16704: 	// lis r12,-32226
16705: 	ctx.r12.s64 = -2111963136;
16706: 	// addi r12,r12,-4784
16707: 	ctx.r12.s64 = ctx.r12.s64 + -4784;
16708: 	// lbzx r0,r12,r30
16709: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r30.u32);
16710: 	// rlwinm r0,r0,2,0,29
16711: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r0.u32 | (ctx.r0.u64 << 32), 2) & 0xFFFFFFFC;
16712: 	// lis r12,-32195
16713: 	ctx.r12.s64 = -2109931520;
16714: 	// nop 
16715: 	// addi r12,r12,-29216
16716: 	ctx.r12.s64 = ctx.r12.s64 + -29216;
16717: 	// add r12,r12,r0
16718: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
16719: 	// mtctr r12
16720: 	ctx.ctr.u64 = ctx.r12.u64;
16721: 	// bctr 
16722: 	switch (ctx.r30.u32) {
16723: 	case 0:
16724: 		goto loc_823C90B4;
16725: 	case 1:
16726: 		goto loc_823C90B4;
16727: 	case 2:
16728: 		goto loc_823C90B4;
16729: 	case 3:
16730: 		goto loc_823C8DE8;
16731: 	case 4:
16732: 		goto loc_823C8E40;
16733: 	case 5:
16734: 		goto loc_823C8E9C;
16735: 	case 6:
16736: 		goto loc_823C8EF8;
16737: 	case 7:
16738: 		goto loc_823C8F3C;
16739: 	case 8:
16740: 		goto loc_823C8F50;
16741: 	case 9:
16742: 		goto loc_823C8F74;
16743: 	case 10:
16744: 		goto loc_823C8F98;
16745: 	case 11:
16746: 		goto loc_823C8FA4;
16747: 	case 12:
16748: 		goto loc_823C8FB0;
16749: 	case 13:
16750: 		goto loc_823C8FBC;
16751: 	case 14:
16752: 		goto loc_823C9018;
16753: 	case 15:
16754: 		goto loc_823C903C;
16755: 	default:
16756: 		__builtin_trap(); // Switch case out of range
16757: 	}
16758: loc_823C8DE0:
16759: 	// mr r30,r11
16760: 	ctx.r30.u64 = ctx.r11.u64;
16761: 	// b 0x823c8d90
16762: 	goto loc_823C8D90;
16763: loc_823C8DE8:
16764: 	// lis r11,-32110
16765: 	ctx.r11.s64 = -2104360960;
16766: 	// lwz r11,-9872(r11)
16767: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
16768: 	// cmplwi cr6,r11,0
16769: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16770: 	// beq cr6,0x823c8e18
16771: 	if (ctx.cr6.eq) goto loc_823C8E18;
16772: 	// lwz r3,4(r11)
16773: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
16774: 	// cmplwi cr6,r3,0
16775: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16776: 	// beq cr6,0x823c8e18
16777: 	if (ctx.cr6.eq) goto loc_823C8E18;
16778: 	// li r6,150
16779: 	ctx.r6.s64 = 150;
16780: 	// mr r5,r31
16781: 	ctx.r5.u64 = ctx.r31.u64;
16782: 	// addi r4,r11,12
16783: 	ctx.r4.s64 = ctx.r11.s64 + 12;
16784: 	// bl 0x8246d8e8
16785: 	ctx.lr = 0x823C8E14;
16786: 	sub_8246D8E8(ctx, base);
16787: 	// b 0x823c8e1c
16788: 	goto loc_823C8E1C;
16789: loc_823C8E18:
16790: 	// li r3,0
16791: 	ctx.r3.s64 = 0;
16792: loc_823C8E1C:
16793: 	// cmplwi cr6,r3,0
16794: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16795: 	// beq cr6,0x823c8e2c
16796: 	if (ctx.cr6.eq) goto loc_823C8E2C;
16797: 	// lwz r11,56(r3)
16798: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 56);
16799: 	// b 0x823c8e30
16800: 	goto loc_823C8E30;
16801: loc_823C8E2C:
16802: 	// li r11,-1
16803: 	ctx.r11.s64 = -1;
16804: loc_823C8E30:
16805: 	// rlwinm r10,r29,22,0,9
16806: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 22) & 0xFFC00000;
16807: 	// clrlwi r11,r11,16
16808: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
16809: 	// or r3,r10,r11
16810: 	ctx.r3.u64 = ctx.r10.u64 | ctx.r11.u64;
16811: 	// b 0x823c90b8
16812: 	goto loc_823C90B8;
16813: loc_823C8E40:
16814: 	// lis r11,-32110
16815: 	ctx.r11.s64 = -2104360960;
16816: 	// lwz r11,-9852(r11)
16817: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
16818: 	// cmplwi cr6,r11,0
16819: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16820: 	// beq cr6,0x823c8e70
16821: 	if (ctx.cr6.eq) goto loc_823C8E70;
16822: 	// lwz r3,4(r11)
16823: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
16824: 	// cmplwi cr6,r3,0
16825: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16826: 	// beq cr6,0x823c8e70
16827: 	if (ctx.cr6.eq) goto loc_823C8E70;
16828: 	// li r6,78
16829: 	ctx.r6.s64 = 78;
16830: 	// mr r5,r31
16831: 	ctx.r5.u64 = ctx.r31.u64;
16832: 	// addi r4,r11,12
16833: 	ctx.r4.s64 = ctx.r11.s64 + 12;
16834: 	// bl 0x8246d8e8
16835: 	ctx.lr = 0x823C8E6C;
16836: 	sub_8246D8E8(ctx, base);
16837: 	// b 0x823c8e74
16838: 	goto loc_823C8E74;
16839: loc_823C8E70:
16840: 	// li r3,0
16841: 	ctx.r3.s64 = 0;
16842: loc_823C8E74:
16843: 	// cmplwi cr6,r3,0
16844: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16845: 	// beq cr6,0x823c8e84
16846: 	if (ctx.cr6.eq) goto loc_823C8E84;
16847: 	// lwz r11,0(r3)
16848: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
16849: 	// b 0x823c8e88
16850: 	goto loc_823C8E88;
16851: loc_823C8E84:
16852: 	// li r11,-1
16853: 	ctx.r11.s64 = -1;
16854: loc_823C8E88:
16855: 	// rlwinm r10,r29,22,0,9
16856: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 22) & 0xFFC00000;
16857: 	// clrlwi r11,r11,16
16858: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
16859: 	// or r11,r10,r11
16860: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
16861: 	// oris r3,r11,2
16862: 	ctx.r3.u64 = ctx.r11.u64 | 131072;
16863: 	// b 0x823c90b8
16864: 	goto loc_823C90B8;
16865: loc_823C8E9C:
16866: 	// lis r11,-32110
16867: 	ctx.r11.s64 = -2104360960;
16868: 	// lwz r11,-9876(r11)
16869: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
16870: 	// cmplwi cr6,r11,0
16871: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16872: 	// beq cr6,0x823c8ecc
16873: 	if (ctx.cr6.eq) goto loc_823C8ECC;
16874: 	// lwz r3,4(r11)
16875: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
16876: 	// cmplwi cr6,r3,0
16877: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16878: 	// beq cr6,0x823c8ecc
16879: 	if (ctx.cr6.eq) goto loc_823C8ECC;
16880: 	// li r6,70
16881: 	ctx.r6.s64 = 70;
16882: 	// mr r5,r31
16883: 	ctx.r5.u64 = ctx.r31.u64;
16884: 	// addi r4,r11,12
16885: 	ctx.r4.s64 = ctx.r11.s64 + 12;
16886: 	// bl 0x8246d8e8
16887: 	ctx.lr = 0x823C8EC8;
16888: 	sub_8246D8E8(ctx, base);
16889: 	// b 0x823c8ed0
16890: 	goto loc_823C8ED0;
16891: loc_823C8ECC:
16892: 	// li r3,0
16893: 	ctx.r3.s64 = 0;
16894: loc_823C8ED0:
16895: 	// cmplwi cr6,r3,0
16896: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16897: 	// beq cr6,0x823c8ee0
16898: 	if (ctx.cr6.eq) goto loc_823C8EE0;
16899: 	// lwz r11,34(r3)
16900: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 34);
16901: 	// b 0x823c8ee4
16902: 	goto loc_823C8EE4;
16903: loc_823C8EE0:
16904: 	// li r11,-1
16905: 	ctx.r11.s64 = -1;
16906: loc_823C8EE4:
16907: 	// rlwinm r10,r29,22,0,9
16908: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 22) & 0xFFC00000;
16909: 	// clrlwi r11,r11,16
16910: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
16911: 	// or r11,r10,r11
16912: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
16913: 	// oris r3,r11,13
16914: 	ctx.r3.u64 = ctx.r11.u64 | 851968;
16915: 	// b 0x823c90b8
16916: 	goto loc_823C90B8;
16917: loc_823C8EF8:
16918: 	// lis r11,-32110
16919: 	ctx.r11.s64 = -2104360960;
16920: 	// lwz r11,-9836(r11)
16921: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
16922: 	// cmplwi cr6,r11,0
16923: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16924: 	// beq cr6,0x823c8f28
16925: 	if (ctx.cr6.eq) goto loc_823C8F28;
16926: 	// lwz r3,4(r11)
16927: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
16928: 	// cmplwi cr6,r3,0
16929: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16930: 	// beq cr6,0x823c8f28
16931: 	if (ctx.cr6.eq) goto loc_823C8F28;
16932: 	// li r6,60
16933: 	ctx.r6.s64 = 60;
16934: loc_823C8F18:
16935: 	// mr r5,r31
16936: 	ctx.r5.u64 = ctx.r31.u64;
16937: 	// addi r4,r11,12
16938: 	ctx.r4.s64 = ctx.r11.s64 + 12;
16939: 	// bl 0x8246d8e8
16940: 	ctx.lr = 0x823C8F24;
16941: 	sub_8246D8E8(ctx, base);
16942: 	// b 0x823c8f2c
16943: 	goto loc_823C8F2C;
16944: loc_823C8F28:
16945: 	// li r3,0
16946: 	ctx.r3.s64 = 0;
16947: loc_823C8F2C:
16948: 	// cmplwi cr6,r3,0
16949: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16950: 	// beq cr6,0x823c8ee0
16951: 	if (ctx.cr6.eq) goto loc_823C8EE0;
16952: loc_823C8F34:
16953: 	// lwz r11,0(r3)
16954: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
16955: 	// b 0x823c8ee4
16956: 	goto loc_823C8EE4;
16957: loc_823C8F3C:
16958: 	// mr r3,r31
16959: 	ctx.r3.u64 = ctx.r31.u64;
16960: 	// bl 0x8246e3b0
16961: 	ctx.lr = 0x823C8F44;
16962: 	sub_8246E3B0(ctx, base);
16963: loc_823C8F44:
16964: 	// cmplwi r3,0
16965: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16966: 	// beq 0x823c8ee0
16967: 	if (ctx.cr0.eq) goto loc_823C8EE0;
16968: 	// b 0x823c8f34
16969: 	goto loc_823C8F34;
16970: loc_823C8F50:
16971: 	// lis r11,-32110
16972: 	ctx.r11.s64 = -2104360960;
16973: 	// lwz r11,-9848(r11)
16974: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9848);
16975: 	// cmplwi cr6,r11,0
16976: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16977: 	// beq cr6,0x823c8f28
16978: 	if (ctx.cr6.eq) goto loc_823C8F28;
16979: 	// lwz r3,4(r11)
16980: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
16981: 	// cmplwi cr6,r3,0
16982: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16983: 	// beq cr6,0x823c8f28
16984: 	if (ctx.cr6.eq) goto loc_823C8F28;
16985: 	// li r6,58
16986: 	ctx.r6.s64 = 58;
16987: 	// b 0x823c8f18
16988: 	goto loc_823C8F18;
16989: loc_823C8F74:
16990: 	// lis r11,-32110
16991: 	ctx.r11.s64 = -2104360960;
16992: 	// lwz r11,-9856(r11)
16993: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
16994: 	// cmplwi cr6,r11,0
16995: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16996: 	// beq cr6,0x823c8f28
16997: 	if (ctx.cr6.eq) goto loc_823C8F28;
16998: 	// lwz r3,4(r11)
16999: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17000: 	// cmplwi cr6,r3,0
17001: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17002: 	// beq cr6,0x823c8f28
17003: 	if (ctx.cr6.eq) goto loc_823C8F28;
17004: 	// li r6,62
17005: 	ctx.r6.s64 = 62;
17006: 	// b 0x823c8f18
17007: 	goto loc_823C8F18;
17008: loc_823C8F98:
17009: 	// mr r3,r31
17010: 	ctx.r3.u64 = ctx.r31.u64;
17011: 	// bl 0x8246ede0
17012: 	ctx.lr = 0x823C8FA0;
17013: 	sub_8246EDE0(ctx, base);
17014: 	// b 0x823c8f44
17015: 	goto loc_823C8F44;
17016: loc_823C8FA4:
17017: 	// mr r3,r31
17018: 	ctx.r3.u64 = ctx.r31.u64;
17019: 	// bl 0x8246e328
17020: 	ctx.lr = 0x823C8FAC;
17021: 	sub_8246E328(ctx, base);
17022: 	// b 0x823c8f44
17023: 	goto loc_823C8F44;
17024: loc_823C8FB0:
17025: 	// mr r3,r31
17026: 	ctx.r3.u64 = ctx.r31.u64;
17027: 	// bl 0x8246e8e8
17028: 	ctx.lr = 0x823C8FB8;
17029: 	sub_8246E8E8(ctx, base);
17030: 	// b 0x823c8f44
17031: 	goto loc_823C8F44;
17032: loc_823C8FBC:
17033: 	// lis r11,-32110
17034: 	ctx.r11.s64 = -2104360960;
17035: 	// lwz r11,-9820(r11)
17036: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
17037: 	// cmplwi cr6,r11,0
17038: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17039: 	// beq cr6,0x823c8fec
17040: 	if (ctx.cr6.eq) goto loc_823C8FEC;
17041: 	// lwz r3,4(r11)
17042: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17043: 	// cmplwi cr6,r3,0
17044: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17045: 	// beq cr6,0x823c8fec
17046: 	if (ctx.cr6.eq) goto loc_823C8FEC;
17047: 	// li r6,58
17048: 	ctx.r6.s64 = 58;
17049: loc_823C8FDC:
17050: 	// mr r5,r31
17051: 	ctx.r5.u64 = ctx.r31.u64;
17052: 	// addi r4,r11,12
17053: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17054: 	// bl 0x8246d8e8
17055: 	ctx.lr = 0x823C8FE8;
17056: 	sub_8246D8E8(ctx, base);
17057: 	// b 0x823c8ff0
17058: 	goto loc_823C8FF0;
17059: loc_823C8FEC:
17060: 	// li r3,0
17061: 	ctx.r3.s64 = 0;
17062: loc_823C8FF0:
17063: 	// cmplwi cr6,r3,0
17064: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17065: 	// beq cr6,0x823c9000
17066: 	if (ctx.cr6.eq) goto loc_823C9000;
17067: 	// lwz r11,0(r3)
17068: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
17069: 	// b 0x823c9004
17070: 	goto loc_823C9004;
17071: loc_823C9000:
17072: 	// li r11,-1
17073: 	ctx.r11.s64 = -1;
17074: loc_823C9004:
17075: 	// rlwinm r10,r29,22,0,9
17076: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 22) & 0xFFC00000;
17077: 	// clrlwi r11,r11,16
17078: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
17079: 	// or r11,r10,r11
17080: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
17081: 	// oris r3,r11,4
17082: 	ctx.r3.u64 = ctx.r11.u64 | 262144;
17083: 	// b 0x823c90b8
17084: 	goto loc_823C90B8;
17085: loc_823C9018:
17086: 	// lis r11,-32110
17087: 	ctx.r11.s64 = -2104360960;
17088: 	// lwz r11,-9832(r11)
17089: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9832);
17090: 	// cmplwi cr6,r11,0
17091: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17092: 	// beq cr6,0x823c8fec
17093: 	if (ctx.cr6.eq) goto loc_823C8FEC;
17094: 	// lwz r3,4(r11)
17095: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17096: 	// cmplwi cr6,r3,0
17097: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17098: 	// beq cr6,0x823c8fec
17099: 	if (ctx.cr6.eq) goto loc_823C8FEC;
17100: 	// li r6,54
17101: 	ctx.r6.s64 = 54;
17102: 	// b 0x823c8fdc
17103: 	goto loc_823C8FDC;
17104: loc_823C903C:
17105: 	// lis r11,-32110
17106: 	ctx.r11.s64 = -2104360960;
17107: 	// lwz r11,-9840(r11)
17108: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9840);
17109: 	// cmplwi cr6,r11,0
17110: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17111: 	// beq cr6,0x823c9088
17112: 	if (ctx.cr6.eq) goto loc_823C9088;
17113: 	// lwz r11,4(r11)
17114: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17115: 	// cmplwi cr6,r11,0
17116: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17117: 	// beq cr6,0x823c9088
17118: 	if (ctx.cr6.eq) goto loc_823C9088;
17119: 	// lis r10,-32110
17120: 	ctx.r10.s64 = -2104360960;
17121: 	// lwz r10,-9868(r10)
17122: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + -9868);
17123: 	// cmplwi cr6,r10,0
17124: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
17125: 	// beq cr6,0x823c9088
17126: 	if (ctx.cr6.eq) goto loc_823C9088;
17127: 	// lwz r11,16(r11)
17128: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
17129: 	// lwz r10,8(r11)
17130: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
17131: 	// cmplw cr6,r10,r31
17132: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r31.u32, ctx.xer);
17133: 	// ble cr6,0x823c9088
17134: 	if (!ctx.cr6.gt) goto loc_823C9088;
17135: 	// mulli r10,r31,12
17136: 	ctx.r10.s64 = static_cast<int64_t>(ctx.r31.u64 * static_cast<uint64_t>(12));
17137: 	// add r11,r10,r11
17138: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
17139: 	// addi r11,r11,20
17140: 	ctx.r11.s64 = ctx.r11.s64 + 20;
17141: 	// b 0x823c908c
17142: 	goto loc_823C908C;
17143: loc_823C9088:
17144: 	// li r11,0
17145: 	ctx.r11.s64 = 0;
17146: loc_823C908C:
17147: 	// cmplwi cr6,r11,0
17148: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17149: 	// beq cr6,0x823c909c
17150: 	if (ctx.cr6.eq) goto loc_823C909C;
17151: 	// lwz r11,0(r11)
17152: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
17153: 	// b 0x823c90a0
17154: 	goto loc_823C90A0;
17155: loc_823C909C:
17156: 	// li r11,-1
17157: 	ctx.r11.s64 = -1;
17158: loc_823C90A0:
17159: 	// rlwinm r10,r29,22,0,9
17160: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 22) & 0xFFC00000;
17161: 	// clrlwi r11,r11,16
17162: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
17163: 	// or r11,r10,r11
17164: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
17165: 	// oris r3,r11,16
17166: 	ctx.r3.u64 = ctx.r11.u64 | 1048576;
17167: 	// b 0x823c90b8
17168: 	goto loc_823C90B8;
17169: loc_823C90B4:
17170: 	// li r3,-1
17171: 	ctx.r3.s64 = -1;
17172: loc_823C90B8:
17173: 	// addi r1,r1,112
17174: 	ctx.r1.s64 = ctx.r1.s64 + 112;
17175: 	// b 0x8275670c
17176: 	__restgprlr_29(ctx, base);
17177: 	return;
17178: }

=== Candidate sub_823A9CD0 : harmonyrecomp_recomp.15.cpp:2034; score=0; hints= ===
2034: DEFINE_REX_FUNC(sub_823A9CD0) {
2035: 	REX_FUNC_PROLOGUE();
2036: 	uint32_t ea{};
2037: 	// mflr r12
2038: 	ctx.r12.u64 = ctx.lr;
2039: 	// bl 0x82756684
2040: 	ctx.lr = 0x823A9CD8;
2041: 	__savegprlr_15(ctx, base);
2042: 	// stwu r1,-240(r1)
2043: 	ea = -240 + ctx.r1.u32;
2044: 	REX_STORE_U32(ea, ctx.r1.u32);
2045: 	ctx.r1.u32 = ea;
2046: 	// mr r20,r3
2047: 	ctx.r20.u64 = ctx.r3.u64;
2048: 	// bl 0x8245cce8
2049: 	ctx.lr = 0x823A9CE4;
2050: 	sub_8245CCE8(ctx, base);
2051: 	// bl 0x8245cd58
2052: 	ctx.lr = 0x823A9CE8;
2053: 	sub_8245CD58(ctx, base);
2054: 	// lwz r11,2340(r3)
2055: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 2340);
2056: 	// li r28,0
2057: 	ctx.r28.s64 = 0;
2058: 	// cmplwi cr6,r11,0
2059: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2060: 	// bne cr6,0x823a9d00
2061: 	if (!ctx.cr6.eq) goto loc_823A9D00;
2062: 	// mr r19,r28
2063: 	ctx.r19.u64 = ctx.r28.u64;
2064: 	// b 0x823a9d18
2065: 	goto loc_823A9D18;
2066: loc_823A9D00:
2067: 	// lwz r3,2340(r3)
2068: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 2340);
2069: 	// lwz r11,0(r3)
2070: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
2071: 	// lwz r11,576(r11)
2072: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
2073: 	// mtctr r11
2074: 	ctx.ctr.u64 = ctx.r11.u64;
2075: 	// bctrl 
2076: 	ctx.lr = 0x823A9D14;
2077: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
2078: 	// mr r19,r3
2079: 	ctx.r19.u64 = ctx.r3.u64;
2080: loc_823A9D18:
2081: 	// lis r11,-32113
2082: 	ctx.r11.s64 = -2104557568;
2083: 	// mr r15,r28
2084: 	ctx.r15.u64 = ctx.r28.u64;
2085: 	// lis r26,-32110
2086: 	ctx.r26.s64 = -2104360960;
2087: 	// lis r17,-32110
2088: 	ctx.r17.s64 = -2104360960;
2089: 	// lis r18,-32110
2090: 	ctx.r18.s64 = -2104360960;
2091: 	// lis r16,-32110
2092: 	ctx.r16.s64 = -2104360960;
2093: 	// lis r25,-32110
2094: 	ctx.r25.s64 = -2104360960;
2095: 	// lis r24,-32110
2096: 	ctx.r24.s64 = -2104360960;
2097: 	// lis r23,-32110
2098: 	ctx.r23.s64 = -2104360960;
2099: 	// lis r22,-32110
2100: 	ctx.r22.s64 = -2104360960;
2101: 	// addi r27,r11,22392
2102: 	ctx.r27.s64 = ctx.r11.s64 + 22392;
2103: loc_823A9D44:
2104: 	// addi r11,r15,63
2105: 	ctx.r11.s64 = ctx.r15.s64 + 63;
2106: 	// rlwinm r21,r11,2,0,29
2107: 	ctx.r21.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
2108: 	// lwzx r11,r21,r20
2109: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r21.u32 + ctx.r20.u32);
2110: 	// cmpwi cr6,r11,0
2111: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2112: 	// blt cr6,0x823aa594
2113: 	if (ctx.cr6.lt) goto loc_823AA594;
2114: 	// lwz r11,-9872(r22)
2115: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + -9872);
2116: 	// cmplwi cr6,r11,0
2117: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2118: 	// beq cr6,0x823a9d80
2119: 	if (ctx.cr6.eq) goto loc_823A9D80;
2120: 	// rotlwi r10,r11,0
2121: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2122: 	// rotlwi r11,r11,0
2123: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2124: 	// addi r4,r11,12
2125: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2126: 	// lwz r3,4(r10)
2127: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
2128: 	// bl 0x8246d6a8
2129: 	ctx.lr = 0x823A9D78;
2130: 	sub_8246D6A8(ctx, base);
2131: 	// mr r29,r3
2132: 	ctx.r29.u64 = ctx.r3.u64;
2133: 	// b 0x823a9d84
2134: 	goto loc_823A9D84;
2135: loc_823A9D80:
2136: 	// mr r29,r28
2137: 	ctx.r29.u64 = ctx.r28.u64;
2138: loc_823A9D84:
2139: 	// mr r30,r28
2140: 	ctx.r30.u64 = ctx.r28.u64;
2141: 	// cmplwi cr6,r29,0
2142: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
2143: 	// beq cr6,0x823a9e9c
2144: 	if (ctx.cr6.eq) goto loc_823A9E9C;
2145: loc_823A9D90:
2146: 	// lwz r11,-9872(r22)
2147: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + -9872);
2148: 	// cmplwi cr6,r11,0
2149: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2150: 	// beq cr6,0x823a9dc4
2151: 	if (ctx.cr6.eq) goto loc_823A9DC4;
2152: 	// rotlwi r11,r11,0
2153: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2154: 	// lwz r3,4(r11)
2155: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2156: 	// cmplwi cr6,r3,0
2157: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2158: 	// beq cr6,0x823a9dc4
2159: 	if (ctx.cr6.eq) goto loc_823A9DC4;
2160: 	// lwz r11,-9872(r22)
2161: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + -9872);
2162: 	// li r6,150
2163: 	ctx.r6.s64 = 150;
2164: 	// mr r5,r30
2165: 	ctx.r5.u64 = ctx.r30.u64;
2166: 	// addi r4,r11,12
2167: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2168: 	// bl 0x8246d8e8
2169: 	ctx.lr = 0x823A9DC0;
2170: 	sub_8246D8E8(ctx, base);
2171: 	// b 0x823a9dc8
2172: 	goto loc_823A9DC8;
2173: loc_823A9DC4:
2174: 	// mr r3,r28
2175: 	ctx.r3.u64 = ctx.r28.u64;
2176: loc_823A9DC8:
2177: 	// cmplwi cr6,r3,0
2178: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2179: 	// beq cr6,0x823a9dd8
2180: 	if (ctx.cr6.eq) goto loc_823A9DD8;
2181: 	// lha r11,0(r3)
2182: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 0));
2183: 	// b 0x823a9ddc
2184: 	goto loc_823A9DDC;
2185: loc_823A9DD8:
2186: 	// mr r11,r28
2187: 	ctx.r11.u64 = ctx.r28.u64;
2188: loc_823A9DDC:
2189: 	// lwzx r10,r21,r20
2190: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r21.u32 + ctx.r20.u32);
2191: 	// extsh r11,r11
2192: 	ctx.r11.s64 = ctx.r11.s16;
2193: 	// cmpw cr6,r10,r11
2194: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r11.s32, ctx.xer);
2195: 	// bne cr6,0x823a9e90
2196: 	if (!ctx.cr6.eq) goto loc_823A9E90;
2197: 	// lwz r11,-9872(r22)
2198: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + -9872);
2199: 	// cmplwi cr6,r11,0
2200: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2201: 	// beq cr6,0x823a9e20
2202: 	if (ctx.cr6.eq) goto loc_823A9E20;
2203: 	// rotlwi r11,r11,0
2204: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2205: 	// lwz r3,4(r11)
2206: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2207: 	// cmplwi cr6,r3,0
2208: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2209: 	// beq cr6,0x823a9e20
2210: 	if (ctx.cr6.eq) goto loc_823A9E20;
2211: 	// lwz r11,-9872(r22)
2212: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + -9872);
2213: 	// li r6,150
2214: 	ctx.r6.s64 = 150;
2215: 	// mr r5,r30
2216: 	ctx.r5.u64 = ctx.r30.u64;
2217: 	// addi r4,r11,12
2218: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2219: 	// bl 0x8246d8e8
2220: 	ctx.lr = 0x823A9E1C;
2221: 	sub_8246D8E8(ctx, base);
2222: 	// b 0x823a9e24
2223: 	goto loc_823A9E24;
2224: loc_823A9E20:
2225: 	// mr r3,r28
2226: 	ctx.r3.u64 = ctx.r28.u64;
2227: loc_823A9E24:
2228: 	// cmplwi cr6,r3,0
2229: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2230: 	// beq cr6,0x823a9e34
2231: 	if (ctx.cr6.eq) goto loc_823A9E34;
2232: 	// lha r11,2(r3)
2233: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 2));
2234: 	// b 0x823a9e38
2235: 	goto loc_823A9E38;
2236: loc_823A9E34:
2237: 	// mr r11,r28
2238: 	ctx.r11.u64 = ctx.r28.u64;
2239: loc_823A9E38:
2240: 	// extsh. r11,r11
2241: 	ctx.r11.s64 = ctx.r11.s16;
2242: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2243: 	// beq 0x823a9e90
2244: 	if (ctx.cr0.eq) goto loc_823A9E90;
2245: 	// addi r31,r30,51
2246: 	ctx.r31.s64 = ctx.r30.s64 + 51;
2247: 	// mr r4,r19
2248: 	ctx.r4.u64 = ctx.r19.u64;
2249: 	// mr r3,r31
2250: 	ctx.r3.u64 = ctx.r31.u64;
2251: 	// bl 0x823c98b0
2252: 	ctx.lr = 0x823A9E50;
2253: 	sub_823C98B0(ctx, base);
2254: 	// clrlwi. r11,r3,24
2255: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
2256: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2257: 	// beq 0x823a9e90
2258: 	if (ctx.cr0.eq) goto loc_823A9E90;
2259: 	// li r5,0
2260: 	ctx.r5.s64 = 0;
2261: 	// lwz r3,44(r27)
2262: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 44);
2263: 	// li r4,8
2264: 	ctx.r4.s64 = 8;
2265: 	// bl 0x825fc4b0
2266: 	ctx.lr = 0x823A9E68;
2267: 	sub_825FC4B0(ctx, base);
2268: 	// cmplwi r3,0
2269: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2270: 	// beq 0x823a9e80
2271: 	if (ctx.cr0.eq) goto loc_823A9E80;
2272: 	// stw r31,0(r3)
2273: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r31.u32);
2274: 	// stw r3,80(r1)
2275: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r3.u32);
2276: 	// stw r28,4(r3)
2277: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r28.u32);
2278: 	// b 0x823a9e84
2279: 	goto loc_823A9E84;
2280: loc_823A9E80:
2281: 	// stw r28,80(r1)
2282: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r28.u32);
2283: loc_823A9E84:
2284: 	// addi r4,r1,80
2285: 	ctx.r4.s64 = ctx.r1.s64 + 80;
2286: 	// addi r3,r20,264
2287: 	ctx.r3.s64 = ctx.r20.s64 + 264;
2288: 	// bl 0x824b96f8
2289: 	ctx.lr = 0x823A9E90;
2290: 	sub_824B96F8(ctx, base);
2291: loc_823A9E90:
2292: 	// addi r30,r30,1
2293: 	ctx.r30.s64 = ctx.r30.s64 + 1;
2294: 	// cmplw cr6,r30,r29
2295: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r29.u32, ctx.xer);
2296: 	// blt cr6,0x823a9d90
2297: 	if (ctx.cr6.lt) goto loc_823A9D90;
2298: loc_823A9E9C:
2299: 	// lwz r11,-9852(r23)
2300: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r23.u32 + -9852);
2301: 	// cmplwi cr6,r11,0
2302: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2303: 	// beq cr6,0x823a9ec4
2304: 	if (ctx.cr6.eq) goto loc_823A9EC4;
2305: 	// rotlwi r10,r11,0
2306: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2307: 	// rotlwi r11,r11,0
2308: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2309: 	// addi r4,r11,12
2310: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2311: 	// lwz r3,4(r10)
2312: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
2313: 	// bl 0x8246d6a8
2314: 	ctx.lr = 0x823A9EBC;
2315: 	sub_8246D6A8(ctx, base);
2316: 	// mr r29,r3
2317: 	ctx.r29.u64 = ctx.r3.u64;
2318: 	// b 0x823a9ec8
2319: 	goto loc_823A9EC8;
2320: loc_823A9EC4:
2321: 	// mr r29,r28
2322: 	ctx.r29.u64 = ctx.r28.u64;
2323: loc_823A9EC8:
2324: 	// mr r30,r28
2325: 	ctx.r30.u64 = ctx.r28.u64;
2326: 	// cmplwi cr6,r29,0
2327: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
2328: 	// beq cr6,0x823a9fe0
2329: 	if (ctx.cr6.eq) goto loc_823A9FE0;
2330: loc_823A9ED4:
2331: 	// lwz r11,-9852(r23)
2332: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r23.u32 + -9852);
2333: 	// cmplwi cr6,r11,0
2334: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2335: 	// beq cr6,0x823a9f08
2336: 	if (ctx.cr6.eq) goto loc_823A9F08;
2337: 	// rotlwi r11,r11,0
2338: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2339: 	// lwz r3,4(r11)
2340: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2341: 	// cmplwi cr6,r3,0
2342: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2343: 	// beq cr6,0x823a9f08
2344: 	if (ctx.cr6.eq) goto loc_823A9F08;
2345: 	// lwz r11,-9852(r23)
2346: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r23.u32 + -9852);
2347: 	// li r6,78
2348: 	ctx.r6.s64 = 78;
2349: 	// mr r5,r30
2350: 	ctx.r5.u64 = ctx.r30.u64;
2351: 	// addi r4,r11,12
2352: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2353: 	// bl 0x8246d8e8
2354: 	ctx.lr = 0x823A9F04;
2355: 	sub_8246D8E8(ctx, base);
2356: 	// b 0x823a9f0c
2357: 	goto loc_823A9F0C;
2358: loc_823A9F08:
2359: 	// mr r3,r28
2360: 	ctx.r3.u64 = ctx.r28.u64;
2361: loc_823A9F0C:
2362: 	// cmplwi cr6,r3,0
2363: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2364: 	// beq cr6,0x823a9f1c
2365: 	if (ctx.cr6.eq) goto loc_823A9F1C;
2366: 	// lha r11,8(r3)
2367: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 8));
2368: 	// b 0x823a9f20
2369: 	goto loc_823A9F20;
2370: loc_823A9F1C:
2371: 	// mr r11,r28
2372: 	ctx.r11.u64 = ctx.r28.u64;
2373: loc_823A9F20:
2374: 	// lwzx r10,r21,r20
2375: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r21.u32 + ctx.r20.u32);
2376: 	// extsh r11,r11
2377: 	ctx.r11.s64 = ctx.r11.s16;
2378: 	// cmpw cr6,r10,r11
2379: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r11.s32, ctx.xer);
2380: 	// bne cr6,0x823a9fd4
2381: 	if (!ctx.cr6.eq) goto loc_823A9FD4;
2382: 	// lwz r11,-9852(r23)
2383: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r23.u32 + -9852);
2384: 	// cmplwi cr6,r11,0
2385: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2386: 	// beq cr6,0x823a9f64
2387: 	if (ctx.cr6.eq) goto loc_823A9F64;
2388: 	// rotlwi r11,r11,0
2389: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2390: 	// lwz r3,4(r11)
2391: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2392: 	// cmplwi cr6,r3,0
2393: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2394: 	// beq cr6,0x823a9f64
2395: 	if (ctx.cr6.eq) goto loc_823A9F64;
2396: 	// lwz r11,-9852(r23)
2397: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r23.u32 + -9852);
2398: 	// li r6,78
2399: 	ctx.r6.s64 = 78;
2400: 	// mr r5,r30
2401: 	ctx.r5.u64 = ctx.r30.u64;
2402: 	// addi r4,r11,12
2403: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2404: 	// bl 0x8246d8e8
2405: 	ctx.lr = 0x823A9F60;
2406: 	sub_8246D8E8(ctx, base);
2407: 	// b 0x823a9f68
2408: 	goto loc_823A9F68;
2409: loc_823A9F64:
2410: 	// mr r3,r28
2411: 	ctx.r3.u64 = ctx.r28.u64;
2412: loc_823A9F68:
2413: 	// cmplwi cr6,r3,0
2414: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2415: 	// beq cr6,0x823a9f78
2416: 	if (ctx.cr6.eq) goto loc_823A9F78;
2417: 	// lha r11,10(r3)
2418: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 10));
2419: 	// b 0x823a9f7c
2420: 	goto loc_823A9F7C;
2421: loc_823A9F78:
2422: 	// mr r11,r28
2423: 	ctx.r11.u64 = ctx.r28.u64;
2424: loc_823A9F7C:
2425: 	// extsh. r11,r11
2426: 	ctx.r11.s64 = ctx.r11.s16;
2427: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2428: 	// beq 0x823a9fd4
2429: 	if (ctx.cr0.eq) goto loc_823A9FD4;
2430: 	// addi r31,r30,551
2431: 	ctx.r31.s64 = ctx.r30.s64 + 551;
2432: 	// mr r4,r19
2433: 	ctx.r4.u64 = ctx.r19.u64;
2434: 	// mr r3,r31
2435: 	ctx.r3.u64 = ctx.r31.u64;
2436: 	// bl 0x823c98b0
2437: 	ctx.lr = 0x823A9F94;
2438: 	sub_823C98B0(ctx, base);
2439: 	// clrlwi. r11,r3,24
2440: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
2441: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2442: 	// beq 0x823a9fd4
2443: 	if (ctx.cr0.eq) goto loc_823A9FD4;
2444: 	// li r5,0
2445: 	ctx.r5.s64 = 0;
2446: 	// lwz r3,44(r27)
2447: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 44);
2448: 	// li r4,8
2449: 	ctx.r4.s64 = 8;
2450: 	// bl 0x825fc4b0
2451: 	ctx.lr = 0x823A9FAC;
2452: 	sub_825FC4B0(ctx, base);
2453: 	// cmplwi r3,0
2454: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2455: 	// beq 0x823a9fc4
2456: 	if (ctx.cr0.eq) goto loc_823A9FC4;
2457: 	// stw r31,0(r3)
2458: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r31.u32);
2459: 	// stw r3,80(r1)
2460: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r3.u32);
2461: 	// stw r28,4(r3)
2462: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r28.u32);
2463: 	// b 0x823a9fc8
2464: 	goto loc_823A9FC8;
2465: loc_823A9FC4:
2466: 	// stw r28,80(r1)
2467: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r28.u32);
2468: loc_823A9FC8:
2469: 	// addi r4,r1,80
2470: 	ctx.r4.s64 = ctx.r1.s64 + 80;
2471: 	// addi r3,r20,264
2472: 	ctx.r3.s64 = ctx.r20.s64 + 264;
2473: 	// bl 0x824b96f8
2474: 	ctx.lr = 0x823A9FD4;
2475: 	sub_824B96F8(ctx, base);
2476: loc_823A9FD4:
2477: 	// addi r30,r30,1
2478: 	ctx.r30.s64 = ctx.r30.s64 + 1;
2479: 	// cmplw cr6,r30,r29
2480: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r29.u32, ctx.xer);
2481: 	// blt cr6,0x823a9ed4
2482: 	if (ctx.cr6.lt) goto loc_823A9ED4;
2483: loc_823A9FE0:
2484: 	// lwz r11,-9876(r24)
2485: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r24.u32 + -9876);
2486: 	// cmplwi cr6,r11,0
2487: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2488: 	// beq cr6,0x823aa008
2489: 	if (ctx.cr6.eq) goto loc_823AA008;
2490: 	// rotlwi r10,r11,0
2491: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2492: 	// rotlwi r11,r11,0
2493: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2494: 	// addi r4,r11,12
2495: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2496: 	// lwz r3,4(r10)
2497: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
2498: 	// bl 0x8246d6a8
2499: 	ctx.lr = 0x823AA000;
2500: 	sub_8246D6A8(ctx, base);
2501: 	// mr r29,r3
2502: 	ctx.r29.u64 = ctx.r3.u64;
2503: 	// b 0x823aa00c
2504: 	goto loc_823AA00C;
2505: loc_823AA008:
2506: 	// mr r29,r28
2507: 	ctx.r29.u64 = ctx.r28.u64;
2508: loc_823AA00C:
2509: 	// mr r30,r28
2510: 	ctx.r30.u64 = ctx.r28.u64;
2511: 	// cmplwi cr6,r29,0
2512: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
2513: 	// beq cr6,0x823aa124
2514: 	if (ctx.cr6.eq) goto loc_823AA124;
2515: loc_823AA018:
2516: 	// lwz r11,-9876(r24)
2517: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r24.u32 + -9876);
2518: 	// cmplwi cr6,r11,0
2519: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2520: 	// beq cr6,0x823aa04c
2521: 	if (ctx.cr6.eq) goto loc_823AA04C;
2522: 	// rotlwi r11,r11,0
2523: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2524: 	// lwz r3,4(r11)
2525: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2526: 	// cmplwi cr6,r3,0
2527: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2528: 	// beq cr6,0x823aa04c
2529: 	if (ctx.cr6.eq) goto loc_823AA04C;
2530: 	// lwz r11,-9876(r24)
2531: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r24.u32 + -9876);
2532: 	// li r6,70
2533: 	ctx.r6.s64 = 70;
2534: 	// mr r5,r30
2535: 	ctx.r5.u64 = ctx.r30.u64;
2536: 	// addi r4,r11,12
2537: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2538: 	// bl 0x8246d8e8
2539: 	ctx.lr = 0x823AA048;
2540: 	sub_8246D8E8(ctx, base);
2541: 	// b 0x823aa050
2542: 	goto loc_823AA050;
2543: loc_823AA04C:
2544: 	// mr r3,r28
2545: 	ctx.r3.u64 = ctx.r28.u64;
2546: loc_823AA050:
2547: 	// cmplwi cr6,r3,0
2548: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2549: 	// beq cr6,0x823aa060
2550: 	if (ctx.cr6.eq) goto loc_823AA060;
2551: 	// lha r11,60(r3)
2552: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 60));
2553: 	// b 0x823aa064
2554: 	goto loc_823AA064;
2555: loc_823AA060:
2556: 	// mr r11,r28
2557: 	ctx.r11.u64 = ctx.r28.u64;
2558: loc_823AA064:
2559: 	// lwzx r10,r21,r20
2560: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r21.u32 + ctx.r20.u32);
2561: 	// extsh r11,r11
2562: 	ctx.r11.s64 = ctx.r11.s16;
2563: 	// cmpw cr6,r10,r11
2564: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r11.s32, ctx.xer);
2565: 	// bne cr6,0x823aa118
2566: 	if (!ctx.cr6.eq) goto loc_823AA118;
2567: 	// lwz r11,-9876(r24)
2568: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r24.u32 + -9876);
2569: 	// cmplwi cr6,r11,0
2570: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2571: 	// beq cr6,0x823aa0a8
2572: 	if (ctx.cr6.eq) goto loc_823AA0A8;
2573: 	// rotlwi r11,r11,0
2574: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2575: 	// lwz r3,4(r11)
2576: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2577: 	// cmplwi cr6,r3,0
2578: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2579: 	// beq cr6,0x823aa0a8
2580: 	if (ctx.cr6.eq) goto loc_823AA0A8;
2581: 	// lwz r11,-9876(r24)
2582: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r24.u32 + -9876);
2583: 	// li r6,70
2584: 	ctx.r6.s64 = 70;
2585: 	// mr r5,r30
2586: 	ctx.r5.u64 = ctx.r30.u64;
2587: 	// addi r4,r11,12
2588: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2589: 	// bl 0x8246d8e8
2590: 	ctx.lr = 0x823AA0A4;
2591: 	sub_8246D8E8(ctx, base);
2592: 	// b 0x823aa0ac
2593: 	goto loc_823AA0AC;
2594: loc_823AA0A8:
2595: 	// mr r3,r28
2596: 	ctx.r3.u64 = ctx.r28.u64;
2597: loc_823AA0AC:
2598: 	// cmplwi cr6,r3,0
2599: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2600: 	// beq cr6,0x823aa0bc
2601: 	if (ctx.cr6.eq) goto loc_823AA0BC;
2602: 	// lha r11,62(r3)
2603: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 62));
2604: 	// b 0x823aa0c0
2605: 	goto loc_823AA0C0;
2606: loc_823AA0BC:
2607: 	// mr r11,r28
2608: 	ctx.r11.u64 = ctx.r28.u64;
2609: loc_823AA0C0:
2610: 	// extsh. r11,r11
2611: 	ctx.r11.s64 = ctx.r11.s16;
2612: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2613: 	// beq 0x823aa118
2614: 	if (ctx.cr0.eq) goto loc_823AA118;
2615: 	// addi r31,r30,1551
2616: 	ctx.r31.s64 = ctx.r30.s64 + 1551;
2617: 	// mr r4,r19
2618: 	ctx.r4.u64 = ctx.r19.u64;
2619: 	// mr r3,r31
2620: 	ctx.r3.u64 = ctx.r31.u64;
2621: 	// bl 0x823c98b0
2622: 	ctx.lr = 0x823AA0D8;
2623: 	sub_823C98B0(ctx, base);
2624: 	// clrlwi. r11,r3,24
2625: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
2626: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2627: 	// beq 0x823aa118
2628: 	if (ctx.cr0.eq) goto loc_823AA118;
2629: 	// li r5,0
2630: 	ctx.r5.s64 = 0;
2631: 	// lwz r3,44(r27)
2632: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 44);
2633: 	// li r4,8
2634: 	ctx.r4.s64 = 8;
2635: 	// bl 0x825fc4b0
2636: 	ctx.lr = 0x823AA0F0;
2637: 	sub_825FC4B0(ctx, base);
2638: 	// cmplwi r3,0
2639: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2640: 	// beq 0x823aa108
2641: 	if (ctx.cr0.eq) goto loc_823AA108;
2642: 	// stw r31,0(r3)
2643: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r31.u32);
2644: 	// stw r3,80(r1)
2645: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r3.u32);
2646: 	// stw r28,4(r3)
2647: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r28.u32);
2648: 	// b 0x823aa10c
2649: 	goto loc_823AA10C;
2650: loc_823AA108:
2651: 	// stw r28,80(r1)
2652: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r28.u32);
2653: loc_823AA10C:
2654: 	// addi r4,r1,80
2655: 	ctx.r4.s64 = ctx.r1.s64 + 80;
2656: 	// addi r3,r20,264
2657: 	ctx.r3.s64 = ctx.r20.s64 + 264;
2658: 	// bl 0x824b96f8
2659: 	ctx.lr = 0x823AA118;
2660: 	sub_824B96F8(ctx, base);
2661: loc_823AA118:
2662: 	// addi r30,r30,1
2663: 	ctx.r30.s64 = ctx.r30.s64 + 1;
2664: 	// cmplw cr6,r30,r29
2665: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r29.u32, ctx.xer);
2666: 	// blt cr6,0x823aa018
2667: 	if (ctx.cr6.lt) goto loc_823AA018;
2668: loc_823AA124:
2669: 	// lwz r11,-9836(r25)
2670: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + -9836);
2671: 	// cmplwi cr6,r11,0
2672: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2673: 	// beq cr6,0x823aa14c
2674: 	if (ctx.cr6.eq) goto loc_823AA14C;
2675: 	// rotlwi r10,r11,0
2676: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2677: 	// rotlwi r11,r11,0
2678: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2679: 	// addi r4,r11,12
2680: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2681: 	// lwz r3,4(r10)
2682: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
2683: 	// bl 0x8246d6a8
2684: 	ctx.lr = 0x823AA144;
2685: 	sub_8246D6A8(ctx, base);
2686: 	// mr r29,r3
2687: 	ctx.r29.u64 = ctx.r3.u64;
2688: 	// b 0x823aa150
2689: 	goto loc_823AA150;
2690: loc_823AA14C:
2691: 	// mr r29,r28
2692: 	ctx.r29.u64 = ctx.r28.u64;
2693: loc_823AA150:
2694: 	// mr r30,r28
2695: 	ctx.r30.u64 = ctx.r28.u64;
2696: 	// cmplwi cr6,r29,0
2697: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
2698: 	// beq cr6,0x823aa268
2699: 	if (ctx.cr6.eq) goto loc_823AA268;
2700: loc_823AA15C:
2701: 	// lwz r11,-9836(r25)
2702: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + -9836);
2703: 	// cmplwi cr6,r11,0
2704: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2705: 	// beq cr6,0x823aa190
2706: 	if (ctx.cr6.eq) goto loc_823AA190;
2707: 	// rotlwi r11,r11,0
2708: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2709: 	// lwz r3,4(r11)
2710: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2711: 	// cmplwi cr6,r3,0
2712: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2713: 	// beq cr6,0x823aa190
2714: 	if (ctx.cr6.eq) goto loc_823AA190;
2715: 	// lwz r11,-9836(r25)
2716: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + -9836);
2717: 	// li r6,60
2718: 	ctx.r6.s64 = 60;
2719: 	// mr r5,r30
2720: 	ctx.r5.u64 = ctx.r30.u64;
2721: 	// addi r4,r11,12
2722: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2723: 	// bl 0x8246d8e8
2724: 	ctx.lr = 0x823AA18C;
2725: 	sub_8246D8E8(ctx, base);
2726: 	// b 0x823aa194
2727: 	goto loc_823AA194;
2728: loc_823AA190:
2729: 	// mr r3,r28
2730: 	ctx.r3.u64 = ctx.r28.u64;
2731: loc_823AA194:
2732: 	// cmplwi cr6,r3,0
2733: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2734: 	// beq cr6,0x823aa1a4
2735: 	if (ctx.cr6.eq) goto loc_823AA1A4;
2736: 	// lha r11,54(r3)
2737: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 54));
2738: 	// b 0x823aa1a8
2739: 	goto loc_823AA1A8;
2740: loc_823AA1A4:
2741: 	// mr r11,r28
2742: 	ctx.r11.u64 = ctx.r28.u64;
2743: loc_823AA1A8:
2744: 	// lwzx r10,r21,r20
2745: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r21.u32 + ctx.r20.u32);
2746: 	// extsh r11,r11
2747: 	ctx.r11.s64 = ctx.r11.s16;
2748: 	// cmpw cr6,r10,r11
2749: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r11.s32, ctx.xer);
2750: 	// bne cr6,0x823aa25c
2751: 	if (!ctx.cr6.eq) goto loc_823AA25C;
2752: 	// lwz r11,-9836(r25)
2753: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + -9836);
2754: 	// cmplwi cr6,r11,0
2755: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2756: 	// beq cr6,0x823aa1ec
2757: 	if (ctx.cr6.eq) goto loc_823AA1EC;
2758: 	// rotlwi r11,r11,0
2759: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2760: 	// lwz r3,4(r11)
2761: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2762: 	// cmplwi cr6,r3,0
2763: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2764: 	// beq cr6,0x823aa1ec
2765: 	if (ctx.cr6.eq) goto loc_823AA1EC;
2766: 	// lwz r11,-9836(r25)
2767: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + -9836);
2768: 	// li r6,60
2769: 	ctx.r6.s64 = 60;
2770: 	// mr r5,r30
2771: 	ctx.r5.u64 = ctx.r30.u64;
2772: 	// addi r4,r11,12
2773: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2774: 	// bl 0x8246d8e8
2775: 	ctx.lr = 0x823AA1E8;
2776: 	sub_8246D8E8(ctx, base);
2777: 	// b 0x823aa1f0
2778: 	goto loc_823AA1F0;
2779: loc_823AA1EC:
2780: 	// mr r3,r28
2781: 	ctx.r3.u64 = ctx.r28.u64;
2782: loc_823AA1F0:
2783: 	// cmplwi cr6,r3,0
2784: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2785: 	// beq cr6,0x823aa200
2786: 	if (ctx.cr6.eq) goto loc_823AA200;
2787: 	// lha r11,56(r3)
2788: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 56));
2789: 	// b 0x823aa204
2790: 	goto loc_823AA204;
2791: loc_823AA200:
2792: 	// mr r11,r28
2793: 	ctx.r11.u64 = ctx.r28.u64;
2794: loc_823AA204:
2795: 	// extsh. r11,r11
2796: 	ctx.r11.s64 = ctx.r11.s16;
2797: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2798: 	// beq 0x823aa25c
2799: 	if (ctx.cr0.eq) goto loc_823AA25C;
2800: 	// addi r31,r30,1651
2801: 	ctx.r31.s64 = ctx.r30.s64 + 1651;
2802: 	// mr r4,r19
2803: 	ctx.r4.u64 = ctx.r19.u64;
2804: 	// mr r3,r31
2805: 	ctx.r3.u64 = ctx.r31.u64;
2806: 	// bl 0x823c98b0
2807: 	ctx.lr = 0x823AA21C;
2808: 	sub_823C98B0(ctx, base);
2809: 	// clrlwi. r11,r3,24
2810: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
2811: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2812: 	// beq 0x823aa25c
2813: 	if (ctx.cr0.eq) goto loc_823AA25C;
2814: 	// li r5,0
2815: 	ctx.r5.s64 = 0;
2816: 	// lwz r3,44(r27)
2817: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 44);
2818: 	// li r4,8
2819: 	ctx.r4.s64 = 8;
2820: 	// bl 0x825fc4b0
2821: 	ctx.lr = 0x823AA234;
2822: 	sub_825FC4B0(ctx, base);
2823: 	// cmplwi r3,0
2824: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2825: 	// beq 0x823aa24c
2826: 	if (ctx.cr0.eq) goto loc_823AA24C;
2827: 	// stw r31,0(r3)
2828: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r31.u32);
2829: 	// stw r3,80(r1)
2830: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r3.u32);
2831: 	// stw r28,4(r3)
2832: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r28.u32);
2833: 	// b 0x823aa250
2834: 	goto loc_823AA250;
2835: loc_823AA24C:
2836: 	// stw r28,80(r1)
2837: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r28.u32);
2838: loc_823AA250:
2839: 	// addi r4,r1,80
2840: 	ctx.r4.s64 = ctx.r1.s64 + 80;
2841: 	// addi r3,r20,264
2842: 	ctx.r3.s64 = ctx.r20.s64 + 264;
2843: 	// bl 0x824b96f8
2844: 	ctx.lr = 0x823AA25C;
2845: 	sub_824B96F8(ctx, base);
2846: loc_823AA25C:
2847: 	// addi r30,r30,1
2848: 	ctx.r30.s64 = ctx.r30.s64 + 1;
2849: 	// cmplw cr6,r30,r29
2850: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r29.u32, ctx.xer);
2851: 	// blt cr6,0x823aa15c
2852: 	if (ctx.cr6.lt) goto loc_823AA15C;
2853: loc_823AA268:
2854: 	// lwz r11,-9860(r16)
2855: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r16.u32 + -9860);
2856: 	// cmplwi cr6,r11,0
2857: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2858: 	// beq cr6,0x823aa2a8
2859: 	if (ctx.cr6.eq) goto loc_823AA2A8;
2860: 	// rotlwi r11,r11,0
2861: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
2862: 	// lwz r10,-9868(r18)
2863: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r18.u32 + -9868);
2864: 	// cmplwi cr6,r10,0
2865: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
2866: 	// lwz r11,4(r11)
2867: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2868: 	// bne cr6,0x823aa290
2869: 	if (!ctx.cr6.eq) goto loc_823AA290;
2870: loc_823AA288:
2871: 	// mr r11,r28
2872: 	ctx.r11.u64 = ctx.r28.u64;
2873: 	// b 0x823aa2a0
2874: 	goto loc_823AA2A0;
2875: loc_823AA290:
2876: 	// cmplwi cr6,r11,0
2877: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2878: 	// beq cr6,0x823aa288
2879: 	if (ctx.cr6.eq) goto loc_823AA288;
2880: 	// lwz r11,16(r11)
2881: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
2882: 	// lwz r11,8(r11)
2883: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
2884: loc_823AA2A0:
2885: 	// mr r29,r11
2886: 	ctx.r29.u64 = ctx.r11.u64;
2887: 	// b 0x823aa2ac
2888: 	goto loc_823AA2AC;
2889: loc_823AA2A8:
2890: 	// mr r29,r28
2891: 	ctx.r29.u64 = ctx.r28.u64;
2892: loc_823AA2AC:
2893: 	// mr r30,r28
2894: 	ctx.r30.u64 = ctx.r28.u64;
2895: 	// cmplwi cr6,r29,0
2896: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
2897: 	// beq cr6,0x823aa35c
2898: 	if (ctx.cr6.eq) goto loc_823AA35C;
2899: loc_823AA2B8:
2900: 	// mr r3,r30
2901: 	ctx.r3.u64 = ctx.r30.u64;
2902: 	// bl 0x8246e3b0
2903: 	ctx.lr = 0x823AA2C0;
2904: 	sub_8246E3B0(ctx, base);
2905: 	// cmplwi r3,0
2906: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2907: 	// beq 0x823aa2d0
2908: 	if (ctx.cr0.eq) goto loc_823AA2D0;
2909: 	// lha r11,52(r3)
2910: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 52));
2911: 	// b 0x823aa2d4
2912: 	goto loc_823AA2D4;
2913: loc_823AA2D0:
2914: 	// mr r11,r28
2915: 	ctx.r11.u64 = ctx.r28.u64;
2916: loc_823AA2D4:
2917: 	// lwzx r10,r21,r20
2918: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r21.u32 + ctx.r20.u32);
2919: 	// extsh r11,r11
2920: 	ctx.r11.s64 = ctx.r11.s16;
2921: 	// cmpw cr6,r10,r11
2922: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r11.s32, ctx.xer);
2923: 	// bne cr6,0x823aa350
2924: 	if (!ctx.cr6.eq) goto loc_823AA350;
2925: 	// cmplwi r3,0
2926: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2927: 	// beq 0x823aa2f4
2928: 	if (ctx.cr0.eq) goto loc_823AA2F4;
2929: 	// lha r11,54(r3)
2930: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 54));
2931: 	// b 0x823aa2f8
2932: 	goto loc_823AA2F8;
2933: loc_823AA2F4:
2934: 	// mr r11,r28
2935: 	ctx.r11.u64 = ctx.r28.u64;
2936: loc_823AA2F8:
2937: 	// extsh. r11,r11
2938: 	ctx.r11.s64 = ctx.r11.s16;
2939: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2940: 	// beq 0x823aa350
2941: 	if (ctx.cr0.eq) goto loc_823AA350;
2942: 	// addi r31,r30,1851
2943: 	ctx.r31.s64 = ctx.r30.s64 + 1851;
2944: 	// mr r4,r19
2945: 	ctx.r4.u64 = ctx.r19.u64;
2946: 	// mr r3,r31
2947: 	ctx.r3.u64 = ctx.r31.u64;
2948: 	// bl 0x823c98b0
2949: 	ctx.lr = 0x823AA310;
2950: 	sub_823C98B0(ctx, base);
2951: 	// clrlwi. r11,r3,24
2952: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
2953: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2954: 	// beq 0x823aa350
2955: 	if (ctx.cr0.eq) goto loc_823AA350;
2956: 	// li r5,0
2957: 	ctx.r5.s64 = 0;
2958: 	// lwz r3,44(r27)
2959: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 44);
2960: 	// li r4,8
2961: 	ctx.r4.s64 = 8;
2962: 	// bl 0x825fc4b0
2963: 	ctx.lr = 0x823AA328;
2964: 	sub_825FC4B0(ctx, base);
2965: 	// cmplwi r3,0
2966: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2967: 	// beq 0x823aa340
2968: 	if (ctx.cr0.eq) goto loc_823AA340;
2969: 	// stw r31,0(r3)
2970: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r31.u32);
2971: 	// stw r3,80(r1)
2972: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r3.u32);
2973: 	// stw r28,4(r3)
2974: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r28.u32);
2975: 	// b 0x823aa344
2976: 	goto loc_823AA344;
2977: loc_823AA340:
2978: 	// stw r28,80(r1)
2979: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r28.u32);
2980: loc_823AA344:
2981: 	// addi r4,r1,80
2982: 	ctx.r4.s64 = ctx.r1.s64 + 80;
2983: 	// addi r3,r20,264
2984: 	ctx.r3.s64 = ctx.r20.s64 + 264;
2985: 	// bl 0x824b96f8
2986: 	ctx.lr = 0x823AA350;
2987: 	sub_824B96F8(ctx, base);
2988: loc_823AA350:
2989: 	// addi r30,r30,1
2990: 	ctx.r30.s64 = ctx.r30.s64 + 1;
2991: 	// cmplw cr6,r30,r29
2992: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r29.u32, ctx.xer);
2993: 	// blt cr6,0x823aa2b8
2994: 	if (ctx.cr6.lt) goto loc_823AA2B8;
2995: loc_823AA35C:
2996: 	// lwz r11,-9844(r17)
2997: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r17.u32 + -9844);
2998: 	// cmplwi cr6,r11,0
2999: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
3000: 	// beq cr6,0x823aa39c
3001: 	if (ctx.cr6.eq) goto loc_823AA39C;
3002: 	// rotlwi r11,r11,0
3003: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
3004: 	// lwz r10,-9868(r18)
3005: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r18.u32 + -9868);
3006: 	// cmplwi cr6,r10,0
3007: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
3008: 	// lwz r11,4(r11)
3009: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
3010: 	// bne cr6,0x823aa384
3011: 	if (!ctx.cr6.eq) goto loc_823AA384;
3012: loc_823AA37C:
3013: 	// mr r11,r28
3014: 	ctx.r11.u64 = ctx.r28.u64;
3015: 	// b 0x823aa394
3016: 	goto loc_823AA394;
3017: loc_823AA384:
3018: 	// cmplwi cr6,r11,0
3019: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
3020: 	// beq cr6,0x823aa37c
3021: 	if (ctx.cr6.eq) goto loc_823AA37C;
3022: 	// lwz r11,16(r11)
3023: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
3024: 	// lwz r11,8(r11)
3025: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
3026: loc_823AA394:
3027: 	// mr r29,r11
3028: 	ctx.r29.u64 = ctx.r11.u64;
3029: 	// b 0x823aa3a0
3030: 	goto loc_823AA3A0;
3031: loc_823AA39C:
3032: 	// mr r29,r28
3033: 	ctx.r29.u64 = ctx.r28.u64;
3034: loc_823AA3A0:
3035: 	// mr r30,r28
3036: 	ctx.r30.u64 = ctx.r28.u64;
3037: 	// cmplwi cr6,r29,0
3038: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
3039: 	// beq cr6,0x823aa450
3040: 	if (ctx.cr6.eq) goto loc_823AA450;
3041: loc_823AA3AC:
3042: 	// mr r3,r30
3043: 	ctx.r3.u64 = ctx.r30.u64;
3044: 	// bl 0x8246e8e8
3045: 	ctx.lr = 0x823AA3B4;
3046: 	sub_8246E8E8(ctx, base);
3047: 	// cmplwi r3,0
3048: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
3049: 	// beq 0x823aa3c4
3050: 	if (ctx.cr0.eq) goto loc_823AA3C4;
3051: 	// lha r11,50(r3)
3052: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 50));
3053: 	// b 0x823aa3c8
3054: 	goto loc_823AA3C8;
3055: loc_823AA3C4:
3056: 	// mr r11,r28
3057: 	ctx.r11.u64 = ctx.r28.u64;
3058: loc_823AA3C8:
3059: 	// lwzx r10,r21,r20
3060: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r21.u32 + ctx.r20.u32);
3061: 	// extsh r11,r11
3062: 	ctx.r11.s64 = ctx.r11.s16;
3063: 	// cmpw cr6,r10,r11
3064: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r11.s32, ctx.xer);
3065: 	// bne cr6,0x823aa444
3066: 	if (!ctx.cr6.eq) goto loc_823AA444;
3067: 	// cmplwi r3,0
3068: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
3069: 	// beq 0x823aa3e8
3070: 	if (ctx.cr0.eq) goto loc_823AA3E8;
3071: 	// lha r11,52(r3)
3072: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 52));
3073: 	// b 0x823aa3ec
3074: 	goto loc_823AA3EC;
3075: loc_823AA3E8:
3076: 	// mr r11,r28
3077: 	ctx.r11.u64 = ctx.r28.u64;
3078: loc_823AA3EC:
3079: 	// extsh. r11,r11
3080: 	ctx.r11.s64 = ctx.r11.s16;
3081: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3082: 	// beq 0x823aa444
3083: 	if (ctx.cr0.eq) goto loc_823AA444;
3084: 	// addi r31,r30,2221
3085: 	ctx.r31.s64 = ctx.r30.s64 + 2221;
3086: 	// mr r4,r19
3087: 	ctx.r4.u64 = ctx.r19.u64;
3088: 	// mr r3,r31
3089: 	ctx.r3.u64 = ctx.r31.u64;
3090: 	// bl 0x823c98b0
3091: 	ctx.lr = 0x823AA404;
3092: 	sub_823C98B0(ctx, base);
3093: 	// clrlwi. r11,r3,24
3094: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
3095: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3096: 	// beq 0x823aa444
3097: 	if (ctx.cr0.eq) goto loc_823AA444;
3098: 	// li r5,0
3099: 	ctx.r5.s64 = 0;
3100: 	// lwz r3,44(r27)
3101: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 44);
3102: 	// li r4,8
3103: 	ctx.r4.s64 = 8;
3104: 	// bl 0x825fc4b0
3105: 	ctx.lr = 0x823AA41C;
3106: 	sub_825FC4B0(ctx, base);
3107: 	// cmplwi r3,0
3108: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
3109: 	// beq 0x823aa434
3110: 	if (ctx.cr0.eq) goto loc_823AA434;
3111: 	// stw r31,0(r3)
3112: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r31.u32);
3113: 	// stw r3,80(r1)
3114: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r3.u32);
3115: 	// stw r28,4(r3)
3116: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r28.u32);
3117: 	// b 0x823aa438
3118: 	goto loc_823AA438;
3119: loc_823AA434:
3120: 	// stw r28,80(r1)
3121: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r28.u32);
3122: loc_823AA438:
3123: 	// addi r4,r1,80
3124: 	ctx.r4.s64 = ctx.r1.s64 + 80;
3125: 	// addi r3,r20,264
3126: 	ctx.r3.s64 = ctx.r20.s64 + 264;
3127: 	// bl 0x824b96f8
3128: 	ctx.lr = 0x823AA444;
3129: 	sub_824B96F8(ctx, base);
3130: loc_823AA444:
3131: 	// addi r30,r30,1
3132: 	ctx.r30.s64 = ctx.r30.s64 + 1;
3133: 	// cmplw cr6,r30,r29
3134: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r29.u32, ctx.xer);
3135: 	// blt cr6,0x823aa3ac
3136: 	if (ctx.cr6.lt) goto loc_823AA3AC;
3137: loc_823AA450:
3138: 	// lwz r11,-9820(r26)
3139: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + -9820);
3140: 	// cmplwi cr6,r11,0
3141: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
3142: 	// beq cr6,0x823aa478
3143: 	if (ctx.cr6.eq) goto loc_823AA478;
3144: 	// rotlwi r10,r11,0
3145: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
3146: 	// rotlwi r11,r11,0
3147: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
3148: 	// addi r4,r11,12
3149: 	ctx.r4.s64 = ctx.r11.s64 + 12;
3150: 	// lwz r3,4(r10)
3151: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
3152: 	// bl 0x8246d6a8
3153: 	ctx.lr = 0x823AA470;
3154: 	sub_8246D6A8(ctx, base);
3155: 	// mr r29,r3
3156: 	ctx.r29.u64 = ctx.r3.u64;
3157: 	// b 0x823aa47c
3158: 	goto loc_823AA47C;
3159: loc_823AA478:
3160: 	// mr r29,r28
3161: 	ctx.r29.u64 = ctx.r28.u64;
3162: loc_823AA47C:
3163: 	// mr r30,r28
3164: 	ctx.r30.u64 = ctx.r28.u64;
3165: 	// cmplwi cr6,r29,0
3166: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
3167: 	// beq cr6,0x823aa594
3168: 	if (ctx.cr6.eq) goto loc_823AA594;
3169: loc_823AA488:
3170: 	// lwz r11,-9820(r26)
3171: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + -9820);
3172: 	// cmplwi cr6,r11,0
3173: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
3174: 	// beq cr6,0x823aa4bc
3175: 	if (ctx.cr6.eq) goto loc_823AA4BC;
3176: 	// rotlwi r11,r11,0
3177: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
3178: 	// lwz r3,4(r11)
3179: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
3180: 	// cmplwi cr6,r3,0
3181: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
3182: 	// beq cr6,0x823aa4bc
3183: 	if (ctx.cr6.eq) goto loc_823AA4BC;
3184: 	// lwz r11,-9820(r26)
3185: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + -9820);
3186: 	// li r6,58
3187: 	ctx.r6.s64 = 58;
3188: 	// mr r5,r30
3189: 	ctx.r5.u64 = ctx.r30.u64;
3190: 	// addi r4,r11,12
3191: 	ctx.r4.s64 = ctx.r11.s64 + 12;
3192: 	// bl 0x8246d8e8
3193: 	ctx.lr = 0x823AA4B8;
3194: 	sub_8246D8E8(ctx, base);
3195: 	// b 0x823aa4c0
3196: 	goto loc_823AA4C0;
3197: loc_823AA4BC:
3198: 	// mr r3,r28
3199: 	ctx.r3.u64 = ctx.r28.u64;
3200: loc_823AA4C0:
3201: 	// cmplwi cr6,r3,0
3202: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
3203: 	// beq cr6,0x823aa4d0
3204: 	if (ctx.cr6.eq) goto loc_823AA4D0;
3205: 	// lha r11,8(r3)
3206: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 8));
3207: 	// b 0x823aa4d4
3208: 	goto loc_823AA4D4;
3209: loc_823AA4D0:
3210: 	// mr r11,r28
3211: 	ctx.r11.u64 = ctx.r28.u64;
3212: loc_823AA4D4:
3213: 	// lwzx r10,r21,r20
3214: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r21.u32 + ctx.r20.u32);
3215: 	// extsh r11,r11
3216: 	ctx.r11.s64 = ctx.r11.s16;
3217: 	// cmpw cr6,r10,r11
3218: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r11.s32, ctx.xer);
3219: 	// bne cr6,0x823aa588
3220: 	if (!ctx.cr6.eq) goto loc_823AA588;
3221: 	// lwz r11,-9820(r26)
3222: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + -9820);
3223: 	// cmplwi cr6,r11,0
3224: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
3225: 	// beq cr6,0x823aa518
3226: 	if (ctx.cr6.eq) goto loc_823AA518;
3227: 	// rotlwi r11,r11,0
3228: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
3229: 	// lwz r3,4(r11)
3230: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
3231: 	// cmplwi cr6,r3,0
3232: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
3233: 	// beq cr6,0x823aa518
3234: 	if (ctx.cr6.eq) goto loc_823AA518;
3235: 	// lwz r11,-9820(r26)
3236: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + -9820);
3237: 	// li r6,58
3238: 	ctx.r6.s64 = 58;
3239: 	// mr r5,r30
3240: 	ctx.r5.u64 = ctx.r30.u64;
3241: 	// addi r4,r11,12
3242: 	ctx.r4.s64 = ctx.r11.s64 + 12;
3243: 	// bl 0x8246d8e8
3244: 	ctx.lr = 0x823AA514;
3245: 	sub_8246D8E8(ctx, base);
3246: 	// b 0x823aa51c
3247: 	goto loc_823AA51C;
3248: loc_823AA518:
3249: 	// mr r3,r28
3250: 	ctx.r3.u64 = ctx.r28.u64;
3251: loc_823AA51C:
3252: 	// cmplwi cr6,r3,0
3253: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
3254: 	// beq cr6,0x823aa52c
3255: 	if (ctx.cr6.eq) goto loc_823AA52C;
3256: 	// lha r11,10(r3)
3257: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 10));
3258: 	// b 0x823aa530
3259: 	goto loc_823AA530;
3260: loc_823AA52C:
3261: 	// mr r11,r28
3262: 	ctx.r11.u64 = ctx.r28.u64;
3263: loc_823AA530:
3264: 	// extsh. r11,r11
3265: 	ctx.r11.s64 = ctx.r11.s16;
3266: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3267: 	// beq 0x823aa588
3268: 	if (ctx.cr0.eq) goto loc_823AA588;
3269: 	// addi r31,r30,2321
3270: 	ctx.r31.s64 = ctx.r30.s64 + 2321;
3271: 	// mr r4,r19
3272: 	ctx.r4.u64 = ctx.r19.u64;
3273: 	// mr r3,r31
3274: 	ctx.r3.u64 = ctx.r31.u64;
3275: 	// bl 0x823c98b0
3276: 	ctx.lr = 0x823AA548;
3277: 	sub_823C98B0(ctx, base);
3278: 	// clrlwi. r11,r3,24
3279: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
3280: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3281: 	// beq 0x823aa588
3282: 	if (ctx.cr0.eq) goto loc_823AA588;
3283: 	// li r5,0
3284: 	ctx.r5.s64 = 0;
3285: 	// lwz r3,44(r27)
3286: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 44);
3287: 	// li r4,8
3288: 	ctx.r4.s64 = 8;
3289: 	// bl 0x825fc4b0
3290: 	ctx.lr = 0x823AA560;
3291: 	sub_825FC4B0(ctx, base);
3292: 	// cmplwi r3,0
3293: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
3294: 	// beq 0x823aa578
3295: 	if (ctx.cr0.eq) goto loc_823AA578;
3296: 	// stw r31,0(r3)
3297: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r31.u32);
3298: 	// stw r3,80(r1)
3299: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r3.u32);
3300: 	// stw r28,4(r3)
3301: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r28.u32);
3302: 	// b 0x823aa57c
3303: 	goto loc_823AA57C;
3304: loc_823AA578:
3305: 	// stw r28,80(r1)
3306: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r28.u32);
3307: loc_823AA57C:
3308: 	// addi r4,r1,80
3309: 	ctx.r4.s64 = ctx.r1.s64 + 80;
3310: 	// addi r3,r20,264
3311: 	ctx.r3.s64 = ctx.r20.s64 + 264;
3312: 	// bl 0x824b96f8
3313: 	ctx.lr = 0x823AA588;
3314: 	sub_824B96F8(ctx, base);
3315: loc_823AA588:
3316: 	// addi r30,r30,1
3317: 	ctx.r30.s64 = ctx.r30.s64 + 1;
3318: 	// cmplw cr6,r30,r29
3319: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r29.u32, ctx.xer);
3320: 	// blt cr6,0x823aa488
3321: 	if (ctx.cr6.lt) goto loc_823AA488;
3322: loc_823AA594:
3323: 	// addi r15,r15,1
3324: 	ctx.r15.s64 = ctx.r15.s64 + 1;
3325: 	// cmpwi cr6,r15,2
3326: 	ctx.cr6.compare<int32_t>(ctx.r15.s32, 2, ctx.xer);
3327: 	// blt cr6,0x823a9d44
3328: 	if (ctx.cr6.lt) goto loc_823A9D44;
3329: 	// lwz r11,272(r20)
3330: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r20.u32 + 272);
3331: 	// addi r31,r20,264
3332: 	ctx.r31.s64 = ctx.r20.s64 + 264;
3333: 	// lwz r10,268(r20)
3334: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r20.u32 + 268);
3335: 	// subf r11,r10,r11
3336: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
3337: 	// rlwinm. r11,r11,0,0,29
3338: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFC;
3339: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3340: 	// bne 0x823aa5f4
3341: 	if (!ctx.cr0.eq) goto loc_823AA5F4;
3342: 	// li r5,0
3343: 	ctx.r5.s64 = 0;
3344: 	// lwz r3,44(r27)
3345: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 44);
3346: 	// li r4,8
3347: 	ctx.r4.s64 = 8;
3348: 	// bl 0x825fc4b0
3349: 	ctx.lr = 0x823AA5C8;
3350: 	sub_825FC4B0(ctx, base);
3351: 	// cmplwi r3,0
3352: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
3353: 	// beq 0x823aa5e4
3354: 	if (ctx.cr0.eq) goto loc_823AA5E4;
3355: 	// li r11,7
3356: 	ctx.r11.s64 = 7;
3357: 	// stw r3,80(r1)
3358: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r3.u32);
3359: 	// stw r28,4(r3)
3360: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r28.u32);
3361: 	// stw r11,0(r3)
3362: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
3363: 	// b 0x823aa5e8
3364: 	goto loc_823AA5E8;
3365: loc_823AA5E4:
3366: 	// stw r28,80(r1)
3367: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r28.u32);
3368: loc_823AA5E8:
3369: 	// addi r4,r1,80
3370: 	ctx.r4.s64 = ctx.r1.s64 + 80;
3371: 	// mr r3,r31
3372: 	ctx.r3.u64 = ctx.r31.u64;
3373: 	// bl 0x824b96f8
3374: 	ctx.lr = 0x823AA5F4;
3375: 	sub_824B96F8(ctx, base);
3376: loc_823AA5F4:
3377: 	// addi r1,r1,240
3378: 	ctx.r1.s64 = ctx.r1.s64 + 240;
3379: 	// b 0x827566d4
3380: 	__restgprlr_15(ctx, base);
3381: 	return;
3382: }

=== Candidate sub_823C9448 : harmonyrecomp_recomp.16.cpp:17730; score=0; hints= ===
17730: DEFINE_REX_FUNC(sub_823C9448) {
17731: 	REX_FUNC_PROLOGUE();
17732: 	uint32_t ea{};
17733: 	// mflr r12
17734: 	ctx.r12.u64 = ctx.lr;
17735: 	// stw r12,-8(r1)
17736: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
17737: 	// stwu r1,-96(r1)
17738: 	ea = -96 + ctx.r1.u32;
17739: 	REX_STORE_U32(ea, ctx.r1.u32);
17740: 	ctx.r1.u32 = ea;
17741: 	// lis r10,-32227
17742: 	ctx.r10.s64 = -2112028672;
17743: 	// li r11,0
17744: 	ctx.r11.s64 = 0;
17745: 	// addi r10,r10,18552
17746: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
17747: 	// addi r10,r10,4
17748: 	ctx.r10.s64 = ctx.r10.s64 + 4;
17749: loc_823C9464:
17750: 	// lwz r9,0(r10)
17751: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
17752: 	// cmplw cr6,r3,r9
17753: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
17754: 	// blt cr6,0x823c94c0
17755: 	if (ctx.cr6.lt) goto loc_823C94C0;
17756: 	// addi r11,r11,1
17757: 	ctx.r11.s64 = ctx.r11.s64 + 1;
17758: 	// addi r10,r10,4
17759: 	ctx.r10.s64 = ctx.r10.s64 + 4;
17760: 	// cmplwi cr6,r11,16
17761: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
17762: 	// blt cr6,0x823c9464
17763: 	if (ctx.cr6.lt) goto loc_823C9464;
17764: 	// li r7,0
17765: 	ctx.r7.s64 = 0;
17766: loc_823C9484:
17767: 	// bl 0x823c8be8
17768: 	ctx.lr = 0x823C9488;
17769: 	sub_823C8BE8(ctx, base);
17770: 	// mr r5,r3
17771: 	ctx.r5.u64 = ctx.r3.u64;
17772: 	// li r11,0
17773: 	ctx.r11.s64 = 0;
17774: 	// cmplwi cr6,r7,14
17775: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, 14, ctx.xer);
17776: 	// bgt cr6,0x823c9600
17777: 	if (ctx.cr6.gt) goto loc_823C9600;
17778: 	// lis r12,-32226
17779: 	ctx.r12.s64 = -2111963136;
17780: 	// addi r12,r12,-4816
17781: 	ctx.r12.s64 = ctx.r12.s64 + -4816;
17782: 	// lbzx r0,r12,r7
17783: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r7.u32);
17784: 	// rlwinm r0,r0,2,0,29
17785: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r0.u32 | (ctx.r0.u64 << 32), 2) & 0xFFFFFFFC;
17786: 	// lis r12,-32195
17787: 	ctx.r12.s64 = -2109931520;
17788: 	// nop 
17789: 	// addi r12,r12,-27456
17790: 	ctx.r12.s64 = ctx.r12.s64 + -27456;
17791: 	// add r12,r12,r0
17792: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
17793: 	// mtctr r12
17794: 	ctx.ctr.u64 = ctx.r12.u64;
17795: 	// bctr 
17796: 	switch (ctx.r7.u32) {
17797: 	case 0:
17798: 		goto loc_823C95FC;
17799: 	case 1:
17800: 		goto loc_823C95FC;
17801: 	case 2:
17802: 		goto loc_823C95FC;
17803: 	case 3:
17804: 		goto loc_823C94C8;
17805: 	case 4:
17806: 		goto loc_823C9508;
17807: 	case 5:
17808: 		goto loc_823C9548;
17809: 	case 6:
17810: 		goto loc_823C9588;
17811: 	case 7:
17812: 		goto loc_823C95AC;
17813: 	case 8:
17814: 		goto loc_823C95C4;
17815: 	case 9:
17816: 		goto loc_823C9614;
17817: 	case 10:
17818: 		goto loc_823C9638;
17819: 	case 11:
17820: 		goto loc_823C9644;
17821: 	case 12:
17822: 		goto loc_823C9650;
17823: 	case 13:
17824: 		goto loc_823C9664;
17825: 	case 14:
17826: 		goto loc_823C9688;
17827: 	default:
17828: 		__builtin_trap(); // Switch case out of range
17829: 	}
17830: loc_823C94C0:
17831: 	// mr r7,r11
17832: 	ctx.r7.u64 = ctx.r11.u64;
17833: 	// b 0x823c9484
17834: 	goto loc_823C9484;
17835: loc_823C94C8:
17836: 	// lis r11,-32110
17837: 	ctx.r11.s64 = -2104360960;
17838: 	// lwz r11,-9872(r11)
17839: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
17840: 	// cmplwi cr6,r11,0
17841: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17842: 	// beq cr6,0x823c94f4
17843: 	if (ctx.cr6.eq) goto loc_823C94F4;
17844: 	// lwz r3,4(r11)
17845: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17846: 	// cmplwi cr6,r3,0
17847: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17848: 	// beq cr6,0x823c94f4
17849: 	if (ctx.cr6.eq) goto loc_823C94F4;
17850: 	// li r6,150
17851: 	ctx.r6.s64 = 150;
17852: 	// addi r4,r11,12
17853: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17854: 	// bl 0x8246d8e8
17855: 	ctx.lr = 0x823C94F0;
17856: 	sub_8246D8E8(ctx, base);
17857: 	// b 0x823c94f8
17858: 	goto loc_823C94F8;
17859: loc_823C94F4:
17860: 	// li r3,0
17861: 	ctx.r3.s64 = 0;
17862: loc_823C94F8:
17863: 	// cmplwi cr6,r3,0
17864: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17865: 	// beq cr6,0x823c95fc
17866: 	if (ctx.cr6.eq) goto loc_823C95FC;
17867: loc_823C9500:
17868: 	// lhz r11,44(r3)
17869: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 44);
17870: 	// b 0x823c9600
17871: 	goto loc_823C9600;
17872: loc_823C9508:
17873: 	// lis r11,-32110
17874: 	ctx.r11.s64 = -2104360960;
17875: 	// lwz r11,-9852(r11)
17876: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
17877: 	// cmplwi cr6,r11,0
17878: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17879: 	// beq cr6,0x823c9534
17880: 	if (ctx.cr6.eq) goto loc_823C9534;
17881: 	// lwz r3,4(r11)
17882: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17883: 	// cmplwi cr6,r3,0
17884: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17885: 	// beq cr6,0x823c9534
17886: 	if (ctx.cr6.eq) goto loc_823C9534;
17887: 	// li r6,78
17888: 	ctx.r6.s64 = 78;
17889: 	// addi r4,r11,12
17890: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17891: 	// bl 0x8246d8e8
17892: 	ctx.lr = 0x823C9530;
17893: 	sub_8246D8E8(ctx, base);
17894: 	// b 0x823c9538
17895: 	goto loc_823C9538;
17896: loc_823C9534:
17897: 	// li r3,0
17898: 	ctx.r3.s64 = 0;
17899: loc_823C9538:
17900: 	// cmplwi cr6,r3,0
17901: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17902: 	// beq cr6,0x823c95fc
17903: 	if (ctx.cr6.eq) goto loc_823C95FC;
17904: 	// lhz r11,64(r3)
17905: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 64);
17906: 	// b 0x823c9600
17907: 	goto loc_823C9600;
17908: loc_823C9548:
17909: 	// lis r11,-32110
17910: 	ctx.r11.s64 = -2104360960;
17911: 	// lwz r11,-9876(r11)
17912: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
17913: 	// cmplwi cr6,r11,0
17914: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17915: 	// beq cr6,0x823c9574
17916: 	if (ctx.cr6.eq) goto loc_823C9574;
17917: 	// lwz r3,4(r11)
17918: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17919: 	// cmplwi cr6,r3,0
17920: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17921: 	// beq cr6,0x823c9574
17922: 	if (ctx.cr6.eq) goto loc_823C9574;
17923: 	// li r6,70
17924: 	ctx.r6.s64 = 70;
17925: 	// addi r4,r11,12
17926: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17927: 	// bl 0x8246d8e8
17928: 	ctx.lr = 0x823C9570;
17929: 	sub_8246D8E8(ctx, base);
17930: 	// b 0x823c9578
17931: 	goto loc_823C9578;
17932: loc_823C9574:
17933: 	// li r3,0
17934: 	ctx.r3.s64 = 0;
17935: loc_823C9578:
17936: 	// cmplwi cr6,r3,0
17937: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17938: 	// beq cr6,0x823c95fc
17939: 	if (ctx.cr6.eq) goto loc_823C95FC;
17940: 	// lhz r11,22(r3)
17941: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 22);
17942: 	// b 0x823c9600
17943: 	goto loc_823C9600;
17944: loc_823C9588:
17945: 	// lis r11,-32110
17946: 	ctx.r11.s64 = -2104360960;
17947: 	// lwz r11,-9836(r11)
17948: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
17949: 	// cmplwi cr6,r11,0
17950: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17951: 	// beq cr6,0x823c96b4
17952: 	if (ctx.cr6.eq) goto loc_823C96B4;
17953: 	// lwz r3,4(r11)
17954: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17955: 	// cmplwi cr6,r3,0
17956: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17957: 	// beq cr6,0x823c96b4
17958: 	if (ctx.cr6.eq) goto loc_823C96B4;
17959: 	// li r6,60
17960: 	ctx.r6.s64 = 60;
17961: 	// b 0x823c96a8
17962: 	goto loc_823C96A8;
17963: loc_823C95AC:
17964: 	// mr r3,r5
17965: 	ctx.r3.u64 = ctx.r5.u64;
17966: 	// bl 0x8246e3b0
17967: 	ctx.lr = 0x823C95B4;
17968: 	sub_8246E3B0(ctx, base);
17969: loc_823C95B4:
17970: 	// cmplwi r3,0
17971: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17972: 	// beq 0x823c95fc
17973: 	if (ctx.cr0.eq) goto loc_823C95FC;
17974: loc_823C95BC:
17975: 	// lhz r11,46(r3)
17976: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 46);
17977: 	// b 0x823c9600
17978: 	goto loc_823C9600;
17979: loc_823C95C4:
17980: 	// lis r11,-32110
17981: 	ctx.r11.s64 = -2104360960;
17982: 	// lwz r11,-9848(r11)
17983: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9848);
17984: 	// cmplwi cr6,r11,0
17985: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17986: 	// beq cr6,0x823c95f0
17987: 	if (ctx.cr6.eq) goto loc_823C95F0;
17988: 	// lwz r3,4(r11)
17989: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17990: 	// cmplwi cr6,r3,0
17991: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17992: 	// beq cr6,0x823c95f0
17993: 	if (ctx.cr6.eq) goto loc_823C95F0;
17994: 	// li r6,58
17995: 	ctx.r6.s64 = 58;
17996: loc_823C95E4:
17997: 	// addi r4,r11,12
17998: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17999: 	// bl 0x8246d8e8
18000: 	ctx.lr = 0x823C95EC;
18001: 	sub_8246D8E8(ctx, base);
18002: 	// b 0x823c95f4
18003: 	goto loc_823C95F4;
18004: loc_823C95F0:
18005: 	// li r3,0
18006: 	ctx.r3.s64 = 0;
18007: loc_823C95F4:
18008: 	// cmplwi cr6,r3,0
18009: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18010: 	// bne cr6,0x823c95bc
18011: 	if (!ctx.cr6.eq) goto loc_823C95BC;
18012: loc_823C95FC:
18013: 	// li r11,0
18014: 	ctx.r11.s64 = 0;
18015: loc_823C9600:
18016: 	// mr r3,r11
18017: 	ctx.r3.u64 = ctx.r11.u64;
18018: 	// addi r1,r1,96
18019: 	ctx.r1.s64 = ctx.r1.s64 + 96;
18020: 	// lwz r12,-8(r1)
18021: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
18022: 	// mtlr r12
18023: 	ctx.lr = ctx.r12.u64;
18024: 	// blr 
18025: 	return;
18026: loc_823C9614:
18027: 	// lis r11,-32110
18028: 	ctx.r11.s64 = -2104360960;
18029: 	// lwz r11,-9856(r11)
18030: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
18031: 	// cmplwi cr6,r11,0
18032: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
18033: 	// beq cr6,0x823c95f0
18034: 	if (ctx.cr6.eq) goto loc_823C95F0;
18035: 	// lwz r3,4(r11)
18036: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
18037: 	// cmplwi cr6,r3,0
18038: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18039: 	// beq cr6,0x823c95f0
18040: 	if (ctx.cr6.eq) goto loc_823C95F0;
18041: 	// li r6,62
18042: 	ctx.r6.s64 = 62;
18043: 	// b 0x823c95e4
18044: 	goto loc_823C95E4;
18045: loc_823C9638:
18046: 	// mr r3,r5
18047: 	ctx.r3.u64 = ctx.r5.u64;
18048: 	// bl 0x8246ede0
18049: 	ctx.lr = 0x823C9640;
18050: 	sub_8246EDE0(ctx, base);
18051: 	// b 0x823c95b4
18052: 	goto loc_823C95B4;
18053: loc_823C9644:
18054: 	// mr r3,r5
18055: 	ctx.r3.u64 = ctx.r5.u64;
18056: 	// bl 0x8246e328
18057: 	ctx.lr = 0x823C964C;
18058: 	sub_8246E328(ctx, base);
18059: 	// b 0x823c95b4
18060: 	goto loc_823C95B4;
18061: loc_823C9650:
18062: 	// mr r3,r5
18063: 	ctx.r3.u64 = ctx.r5.u64;
18064: 	// bl 0x8246e8e8
18065: 	ctx.lr = 0x823C9658;
18066: 	sub_8246E8E8(ctx, base);
18067: 	// cmplwi r3,0
18068: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18069: 	// beq 0x823c95fc
18070: 	if (ctx.cr0.eq) goto loc_823C95FC;
18071: 	// b 0x823c9500
18072: 	goto loc_823C9500;
18073: loc_823C9664:
18074: 	// lis r11,-32110
18075: 	ctx.r11.s64 = -2104360960;
18076: 	// lwz r11,-9820(r11)
18077: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
18078: 	// cmplwi cr6,r11,0
18079: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
18080: 	// beq cr6,0x823c96b4
18081: 	if (ctx.cr6.eq) goto loc_823C96B4;
18082: 	// lwz r3,4(r11)
18083: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
18084: 	// cmplwi cr6,r3,0
18085: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18086: 	// beq cr6,0x823c96b4
18087: 	if (ctx.cr6.eq) goto loc_823C96B4;
18088: 	// li r6,58
18089: 	ctx.r6.s64 = 58;
18090: 	// b 0x823c96a8
18091: 	goto loc_823C96A8;
18092: loc_823C9688:
18093: 	// lis r11,-32110
18094: 	ctx.r11.s64 = -2104360960;
18095: 	// lwz r11,-9832(r11)
18096: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9832);
18097: 	// cmplwi cr6,r11,0
18098: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
18099: 	// beq cr6,0x823c96b4
18100: 	if (ctx.cr6.eq) goto loc_823C96B4;
18101: 	// lwz r3,4(r11)
18102: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
18103: 	// cmplwi cr6,r3,0
18104: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18105: 	// beq cr6,0x823c96b4
18106: 	if (ctx.cr6.eq) goto loc_823C96B4;
18107: 	// li r6,54
18108: 	ctx.r6.s64 = 54;
18109: loc_823C96A8:
18110: 	// addi r4,r11,12
18111: 	ctx.r4.s64 = ctx.r11.s64 + 12;
18112: 	// bl 0x8246d8e8
18113: 	ctx.lr = 0x823C96B0;
18114: 	sub_8246D8E8(ctx, base);
18115: 	// b 0x823c96b8
18116: 	goto loc_823C96B8;
18117: loc_823C96B4:
18118: 	// li r3,0
18119: 	ctx.r3.s64 = 0;
18120: loc_823C96B8:
18121: 	// cmplwi cr6,r3,0
18122: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18123: 	// beq cr6,0x823c95fc
18124: 	if (ctx.cr6.eq) goto loc_823C95FC;
18125: 	// lhz r11,48(r3)
18126: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 48);
18127: 	// b 0x823c9600
18128: 	goto loc_823C9600;
18129: }

=== Candidate sub_823C98B0 : harmonyrecomp_recomp.16.cpp:18487; score=0; hints= ===
18487: DEFINE_REX_FUNC(sub_823C98B0) {
18488: 	REX_FUNC_PROLOGUE();
18489: 	uint32_t ea{};
18490: 	// mflr r12
18491: 	ctx.r12.u64 = ctx.lr;
18492: 	// stw r12,-8(r1)
18493: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
18494: 	// std r30,-24(r1)
18495: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
18496: 	// std r31,-16(r1)
18497: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
18498: 	// stwu r1,-112(r1)
18499: 	ea = -112 + ctx.r1.u32;
18500: 	REX_STORE_U32(ea, ctx.r1.u32);
18501: 	ctx.r1.u32 = ea;
18502: 	// lis r10,-32227
18503: 	ctx.r10.s64 = -2112028672;
18504: 	// mr r30,r4
18505: 	ctx.r30.u64 = ctx.r4.u64;
18506: 	// addi r10,r10,18552
18507: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
18508: 	// li r11,0
18509: 	ctx.r11.s64 = 0;
18510: 	// addi r10,r10,4
18511: 	ctx.r10.s64 = ctx.r10.s64 + 4;
18512: loc_823C98D8:
18513: 	// lwz r9,0(r10)
18514: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
18515: 	// cmplw cr6,r3,r9
18516: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
18517: 	// blt cr6,0x823c9930
18518: 	if (ctx.cr6.lt) goto loc_823C9930;
18519: 	// addi r11,r11,1
18520: 	ctx.r11.s64 = ctx.r11.s64 + 1;
18521: 	// addi r10,r10,4
18522: 	ctx.r10.s64 = ctx.r10.s64 + 4;
18523: 	// cmplwi cr6,r11,16
18524: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
18525: 	// blt cr6,0x823c98d8
18526: 	if (ctx.cr6.lt) goto loc_823C98D8;
18527: 	// li r7,0
18528: 	ctx.r7.s64 = 0;
18529: loc_823C98F8:
18530: 	// bl 0x823c8be8
18531: 	ctx.lr = 0x823C98FC;
18532: 	sub_823C8BE8(ctx, base);
18533: 	// mr r31,r3
18534: 	ctx.r31.u64 = ctx.r3.u64;
18535: 	// cmplwi cr6,r7,14
18536: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, 14, ctx.xer);
18537: 	// bgt cr6,0x823c9b54
18538: 	if (ctx.cr6.gt) goto loc_823C9B54;
18539: 	// lis r12,-32226
18540: 	ctx.r12.s64 = -2111963136;
18541: 	// addi r12,r12,-4832
18542: 	ctx.r12.s64 = ctx.r12.s64 + -4832;
18543: 	// lbzx r0,r12,r7
18544: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r7.u32);
18545: 	// rlwinm r0,r0,2,0,29
18546: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r0.u32 | (ctx.r0.u64 << 32), 2) & 0xFFFFFFFC;
18547: 	// lis r12,-32195
18548: 	ctx.r12.s64 = -2109931520;
18549: 	// nop 
18550: 	// addi r12,r12,-26320
18551: 	ctx.r12.s64 = ctx.r12.s64 + -26320;
18552: 	// add r12,r12,r0
18553: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
18554: 	// mtctr r12
18555: 	ctx.ctr.u64 = ctx.r12.u64;
18556: 	// bctr 
18557: 	switch (ctx.r7.u32) {
18558: 	case 0:
18559: 		goto loc_823C9938;
18560: 	case 1:
18561: 		goto loc_823C9938;
18562: 	case 2:
18563: 		goto loc_823C9938;
18564: 	case 3:
18565: 		goto loc_823C9940;
18566: 	case 4:
18567: 		goto loc_823C999C;
18568: 	case 5:
18569: 		goto loc_823C99E0;
18570: 	case 6:
18571: 		goto loc_823C9A24;
18572: 	case 7:
18573: 		goto loc_823C9A68;
18574: 	case 8:
18575: 		goto loc_823C9A80;
18576: 	case 9:
18577: 		goto loc_823C9AC0;
18578: 	case 10:
18579: 		goto loc_823C9AE4;
18580: 	case 11:
18581: 		goto loc_823C9AF0;
18582: 	case 12:
18583: 		goto loc_823C9AFC;
18584: 	case 13:
18585: 		goto loc_823C9B14;
18586: 	case 14:
18587: 		goto loc_823C9938;
18588: 	default:
18589: 		__builtin_trap(); // Switch case out of range
18590: 	}
18591: loc_823C9930:
18592: 	// mr r7,r11
18593: 	ctx.r7.u64 = ctx.r11.u64;
18594: 	// b 0x823c98f8
18595: 	goto loc_823C98F8;
18596: loc_823C9938:
18597: 	// li r3,1
18598: 	ctx.r3.s64 = 1;
18599: 	// b 0x823c9b58
18600: 	goto loc_823C9B58;
18601: loc_823C9940:
18602: 	// lis r11,-32110
18603: 	ctx.r11.s64 = -2104360960;
18604: 	// lwz r11,-9872(r11)
18605: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
18606: 	// cmplwi cr6,r11,0
18607: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
18608: 	// beq cr6,0x823c9970
18609: 	if (ctx.cr6.eq) goto loc_823C9970;
18610: 	// lwz r3,4(r11)
18611: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
18612: 	// cmplwi cr6,r3,0
18613: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18614: 	// beq cr6,0x823c9970
18615: 	if (ctx.cr6.eq) goto loc_823C9970;
18616: 	// li r6,150
18617: 	ctx.r6.s64 = 150;
18618: 	// mr r5,r31
18619: 	ctx.r5.u64 = ctx.r31.u64;
18620: 	// addi r4,r11,12
18621: 	ctx.r4.s64 = ctx.r11.s64 + 12;
18622: 	// bl 0x8246d8e8
18623: 	ctx.lr = 0x823C996C;
18624: 	sub_8246D8E8(ctx, base);
18625: 	// b 0x823c9974
18626: 	goto loc_823C9974;
18627: loc_823C9970:
18628: 	// li r3,0
18629: 	ctx.r3.s64 = 0;
18630: loc_823C9974:
18631: 	// cmplwi cr6,r3,0
18632: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18633: 	// beq cr6,0x823c9b54
18634: 	if (ctx.cr6.eq) goto loc_823C9B54;
18635: 	// lwz r10,52(r3)
18636: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 52);
18637: loc_823C9980:
18638: 	// addi r11,r30,-1
18639: 	ctx.r11.s64 = ctx.r30.s64 + -1;
18640: 	// li r9,1
18641: 	ctx.r9.s64 = 1;
18642: 	// li r3,1
18643: 	ctx.r3.s64 = 1;
18644: 	// slw r11,r9,r11
18645: 	ctx.r11.u64 = ctx.r11.u8 & 0x20 ? 0 : (ctx.r9.u32 << (ctx.r11.u8 & 0x3F));
18646: 	// and. r11,r11,r10
18647: 	ctx.r11.u64 = ctx.r11.u64 & ctx.r10.u64;
18648: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
18649: 	// bne 0x823c9b58
18650: 	if (!ctx.cr0.eq) goto loc_823C9B58;
18651: 	// b 0x823c9b54
18652: 	goto loc_823C9B54;
18653: loc_823C999C:
18654: 	// lis r11,-32110
18655: 	ctx.r11.s64 = -2104360960;
18656: 	// lwz r11,-9852(r11)
18657: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
18658: 	// cmplwi cr6,r11,0
18659: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
18660: 	// beq cr6,0x823c99cc
18661: 	if (ctx.cr6.eq) goto loc_823C99CC;
18662: 	// lwz r3,4(r11)
18663: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
18664: 	// cmplwi cr6,r3,0
18665: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18666: 	// beq cr6,0x823c99cc
18667: 	if (ctx.cr6.eq) goto loc_823C99CC;
18668: 	// li r6,78
18669: 	ctx.r6.s64 = 78;
18670: 	// mr r5,r31
18671: 	ctx.r5.u64 = ctx.r31.u64;
18672: 	// addi r4,r11,12
18673: 	ctx.r4.s64 = ctx.r11.s64 + 12;
18674: 	// bl 0x8246d8e8
18675: 	ctx.lr = 0x823C99C8;
18676: 	sub_8246D8E8(ctx, base);
18677: 	// b 0x823c99d0
18678: 	goto loc_823C99D0;
18679: loc_823C99CC:
18680: 	// li r3,0
18681: 	ctx.r3.s64 = 0;
18682: loc_823C99D0:
18683: 	// cmplwi cr6,r3,0
18684: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18685: 	// beq cr6,0x823c9b54
18686: 	if (ctx.cr6.eq) goto loc_823C9B54;
18687: 	// lwz r10,16(r3)
18688: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 16);
18689: 	// b 0x823c9980
18690: 	goto loc_823C9980;
18691: loc_823C99E0:
18692: 	// lis r11,-32110
18693: 	ctx.r11.s64 = -2104360960;
18694: 	// lwz r11,-9876(r11)
18695: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
18696: 	// cmplwi cr6,r11,0
18697: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
18698: 	// beq cr6,0x823c9a10
18699: 	if (ctx.cr6.eq) goto loc_823C9A10;
18700: 	// lwz r3,4(r11)
18701: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
18702: 	// cmplwi cr6,r3,0
18703: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18704: 	// beq cr6,0x823c9a10
18705: 	if (ctx.cr6.eq) goto loc_823C9A10;
18706: 	// li r6,70
18707: 	ctx.r6.s64 = 70;
18708: 	// mr r5,r31
18709: 	ctx.r5.u64 = ctx.r31.u64;
18710: 	// addi r4,r11,12
18711: 	ctx.r4.s64 = ctx.r11.s64 + 12;
18712: 	// bl 0x8246d8e8
18713: 	ctx.lr = 0x823C9A0C;
18714: 	sub_8246D8E8(ctx, base);
18715: 	// b 0x823c9a14
18716: 	goto loc_823C9A14;
18717: loc_823C9A10:
18718: 	// li r3,0
18719: 	ctx.r3.s64 = 0;
18720: loc_823C9A14:
18721: 	// cmplwi cr6,r3,0
18722: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18723: 	// beq cr6,0x823c9b54
18724: 	if (ctx.cr6.eq) goto loc_823C9B54;
18725: 	// lwz r10,30(r3)
18726: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 30);
18727: 	// b 0x823c9980
18728: 	goto loc_823C9980;
18729: loc_823C9A24:
18730: 	// lis r11,-32110
18731: 	ctx.r11.s64 = -2104360960;
18732: 	// lwz r11,-9836(r11)
18733: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
18734: 	// cmplwi cr6,r11,0
18735: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
18736: 	// beq cr6,0x823c9a54
18737: 	if (ctx.cr6.eq) goto loc_823C9A54;
18738: 	// lwz r3,4(r11)
18739: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
18740: 	// cmplwi cr6,r3,0
18741: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18742: 	// beq cr6,0x823c9a54
18743: 	if (ctx.cr6.eq) goto loc_823C9A54;
18744: 	// li r6,60
18745: 	ctx.r6.s64 = 60;
18746: 	// mr r5,r31
18747: 	ctx.r5.u64 = ctx.r31.u64;
18748: 	// addi r4,r11,12
18749: 	ctx.r4.s64 = ctx.r11.s64 + 12;
18750: 	// bl 0x8246d8e8
18751: 	ctx.lr = 0x823C9A50;
18752: 	sub_8246D8E8(ctx, base);
18753: 	// b 0x823c9a58
18754: 	goto loc_823C9A58;
18755: loc_823C9A54:
18756: 	// li r3,0
18757: 	ctx.r3.s64 = 0;
18758: loc_823C9A58:
18759: 	// cmplwi cr6,r3,0
18760: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18761: 	// beq cr6,0x823c9b54
18762: 	if (ctx.cr6.eq) goto loc_823C9B54;
18763: 	// lwz r10,8(r3)
18764: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 8);
18765: 	// b 0x823c9980
18766: 	goto loc_823C9980;
18767: loc_823C9A68:
18768: 	// mr r3,r31
18769: 	ctx.r3.u64 = ctx.r31.u64;
18770: 	// bl 0x8246e3b0
18771: 	ctx.lr = 0x823C9A70;
18772: 	sub_8246E3B0(ctx, base);
18773: loc_823C9A70:
18774: 	// cmplwi r3,0
18775: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18776: 	// beq 0x823c9b54
18777: 	if (ctx.cr0.eq) goto loc_823C9B54;
18778: loc_823C9A78:
18779: 	// lwz r10,42(r3)
18780: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 42);
18781: 	// b 0x823c9980
18782: 	goto loc_823C9980;
18783: loc_823C9A80:
18784: 	// lis r11,-32110
18785: 	ctx.r11.s64 = -2104360960;
18786: 	// lwz r11,-9848(r11)
18787: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9848);
18788: 	// cmplwi cr6,r11,0
18789: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
18790: 	// beq cr6,0x823c9ab0
18791: 	if (ctx.cr6.eq) goto loc_823C9AB0;
18792: 	// lwz r3,4(r11)
18793: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
18794: 	// cmplwi cr6,r3,0
18795: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18796: 	// beq cr6,0x823c9ab0
18797: 	if (ctx.cr6.eq) goto loc_823C9AB0;
18798: 	// li r6,58
18799: 	ctx.r6.s64 = 58;
18800: loc_823C9AA0:
18801: 	// mr r5,r31
18802: 	ctx.r5.u64 = ctx.r31.u64;
18803: 	// addi r4,r11,12
18804: 	ctx.r4.s64 = ctx.r11.s64 + 12;
18805: 	// bl 0x8246d8e8
18806: 	ctx.lr = 0x823C9AAC;
18807: 	sub_8246D8E8(ctx, base);
18808: 	// b 0x823c9ab4
18809: 	goto loc_823C9AB4;
18810: loc_823C9AB0:
18811: 	// li r3,0
18812: 	ctx.r3.s64 = 0;
18813: loc_823C9AB4:
18814: 	// cmplwi cr6,r3,0
18815: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18816: 	// beq cr6,0x823c9b54
18817: 	if (ctx.cr6.eq) goto loc_823C9B54;
18818: 	// b 0x823c9a78
18819: 	goto loc_823C9A78;
18820: loc_823C9AC0:
18821: 	// lis r11,-32110
18822: 	ctx.r11.s64 = -2104360960;
18823: 	// lwz r11,-9856(r11)
18824: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
18825: 	// cmplwi cr6,r11,0
18826: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
18827: 	// beq cr6,0x823c9ab0
18828: 	if (ctx.cr6.eq) goto loc_823C9AB0;
18829: 	// lwz r3,4(r11)
18830: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
18831: 	// cmplwi cr6,r3,0
18832: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18833: 	// beq cr6,0x823c9ab0
18834: 	if (ctx.cr6.eq) goto loc_823C9AB0;
18835: 	// li r6,62
18836: 	ctx.r6.s64 = 62;
18837: 	// b 0x823c9aa0
18838: 	goto loc_823C9AA0;
18839: loc_823C9AE4:
18840: 	// mr r3,r31
18841: 	ctx.r3.u64 = ctx.r31.u64;
18842: 	// bl 0x8246ede0
18843: 	ctx.lr = 0x823C9AEC;
18844: 	sub_8246EDE0(ctx, base);
18845: 	// b 0x823c9a70
18846: 	goto loc_823C9A70;
18847: loc_823C9AF0:
18848: 	// mr r3,r31
18849: 	ctx.r3.u64 = ctx.r31.u64;
18850: 	// bl 0x8246e328
18851: 	ctx.lr = 0x823C9AF8;
18852: 	sub_8246E328(ctx, base);
18853: 	// b 0x823c9a70
18854: 	goto loc_823C9A70;
18855: loc_823C9AFC:
18856: 	// mr r3,r31
18857: 	ctx.r3.u64 = ctx.r31.u64;
18858: 	// bl 0x8246e8e8
18859: 	ctx.lr = 0x823C9B04;
18860: 	sub_8246E8E8(ctx, base);
18861: 	// cmplwi r3,0
18862: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
18863: 	// beq 0x823c9b54
18864: 	if (ctx.cr0.eq) goto loc_823C9B54;
18865: 	// lwz r10,40(r3)
18866: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 40);
18867: 	// b 0x823c9980
18868: 	goto loc_823C9980;
18869: loc_823C9B14:
18870: 	// lis r11,-32110
18871: 	ctx.r11.s64 = -2104360960;
18872: 	// lwz r11,-9820(r11)
18873: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
18874: 	// cmplwi cr6,r11,0
18875: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
18876: 	// beq cr6,0x823c9b54
18877: 	if (ctx.cr6.eq) goto loc_823C9B54;
18878: 	// mr r5,r31
18879: 	ctx.r5.u64 = ctx.r31.u64;
18880: 	// lwz r3,4(r11)
18881: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
18882: 	// addi r4,r11,12
18883: 	ctx.r4.s64 = ctx.r11.s64 + 12;
18884: 	// bl 0x8246d740
18885: 	ctx.lr = 0x823C9B34;
18886: 	sub_8246D740(ctx, base);
18887: 	// cmpwi r3,0
18888: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
18889: 	// blt 0x823c9b54
18890: 	if (ctx.cr0.lt) goto loc_823C9B54;
18891: 	// cmplwi cr6,r31,62
18892: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 62, ctx.xer);
18893: 	// bne cr6,0x823c9938
18894: 	if (!ctx.cr6.eq) goto loc_823C9938;
18895: 	// cmpwi cr6,r30,8
18896: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 8, ctx.xer);
18897: 	// beq cr6,0x823c9938
18898: 	if (ctx.cr6.eq) goto loc_823C9938;
18899: 	// cmpwi cr6,r30,9
18900: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 9, ctx.xer);
18901: 	// beq cr6,0x823c9938
18902: 	if (ctx.cr6.eq) goto loc_823C9938;
18903: loc_823C9B54:
18904: 	// li r3,0
18905: 	ctx.r3.s64 = 0;
18906: loc_823C9B58:
18907: 	// addi r1,r1,112
18908: 	ctx.r1.s64 = ctx.r1.s64 + 112;
18909: 	// lwz r12,-8(r1)
18910: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
18911: 	// mtlr r12
18912: 	ctx.lr = ctx.r12.u64;
18913: 	// ld r30,-24(r1)
18914: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
18915: 	// ld r31,-16(r1)
18916: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
18917: 	// blr 
18918: 	return;
18919: }

=== Candidate sub_823C9C98 : harmonyrecomp_recomp.16.cpp:19127; score=0; hints= ===
19127: DEFINE_REX_FUNC(sub_823C9C98) {
19128: 	REX_FUNC_PROLOGUE();
19129: 	uint32_t ea{};
19130: 	// mflr r12
19131: 	ctx.r12.u64 = ctx.lr;
19132: 	// stw r12,-8(r1)
19133: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
19134: 	// stwu r1,-96(r1)
19135: 	ea = -96 + ctx.r1.u32;
19136: 	REX_STORE_U32(ea, ctx.r1.u32);
19137: 	ctx.r1.u32 = ea;
19138: 	// lis r11,-32227
19139: 	ctx.r11.s64 = -2112028672;
19140: 	// mr r6,r3
19141: 	ctx.r6.u64 = ctx.r3.u64;
19142: 	// addi r11,r11,18552
19143: 	ctx.r11.s64 = ctx.r11.s64 + 18552;
19144: 	// li r7,0
19145: 	ctx.r7.s64 = 0;
19146: 	// addi r11,r11,4
19147: 	ctx.r11.s64 = ctx.r11.s64 + 4;
19148: loc_823C9CB8:
19149: 	// lwz r10,0(r11)
19150: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
19151: 	// cmplw cr6,r6,r10
19152: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, ctx.r10.u32, ctx.xer);
19153: 	// blt cr6,0x823c9cd8
19154: 	if (ctx.cr6.lt) goto loc_823C9CD8;
19155: 	// addi r7,r7,1
19156: 	ctx.r7.s64 = ctx.r7.s64 + 1;
19157: 	// addi r11,r11,4
19158: 	ctx.r11.s64 = ctx.r11.s64 + 4;
19159: 	// cmplwi cr6,r7,16
19160: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, 16, ctx.xer);
19161: 	// blt cr6,0x823c9cb8
19162: 	if (ctx.cr6.lt) goto loc_823C9CB8;
19163: 	// li r7,0
19164: 	ctx.r7.s64 = 0;
19165: loc_823C9CD8:
19166: 	// mr r3,r6
19167: 	ctx.r3.u64 = ctx.r6.u64;
19168: 	// bl 0x823c8be8
19169: 	ctx.lr = 0x823C9CE0;
19170: 	sub_823C8BE8(ctx, base);
19171: 	// mr r5,r3
19172: 	ctx.r5.u64 = ctx.r3.u64;
19173: 	// li r11,0
19174: 	ctx.r11.s64 = 0;
19175: 	// cmpwi cr6,r7,1
19176: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 1, ctx.xer);
19177: 	// beq cr6,0x823c9e54
19178: 	if (ctx.cr6.eq) goto loc_823C9E54;
19179: 	// cmpwi cr6,r7,3
19180: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 3, ctx.xer);
19181: 	// beq cr6,0x823c9e08
19182: 	if (ctx.cr6.eq) goto loc_823C9E08;
19183: 	// cmpwi cr6,r7,4
19184: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 4, ctx.xer);
19185: 	// beq cr6,0x823c9dc4
19186: 	if (ctx.cr6.eq) goto loc_823C9DC4;
19187: 	// cmpwi cr6,r7,5
19188: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 5, ctx.xer);
19189: 	// beq cr6,0x823c9d80
19190: 	if (ctx.cr6.eq) goto loc_823C9D80;
19191: 	// cmpwi cr6,r7,13
19192: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 13, ctx.xer);
19193: 	// beq cr6,0x823c9d5c
19194: 	if (ctx.cr6.eq) goto loc_823C9D5C;
19195: 	// cmpwi cr6,r7,14
19196: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 14, ctx.xer);
19197: 	// bne cr6,0x823c9ec0
19198: 	if (!ctx.cr6.eq) goto loc_823C9EC0;
19199: 	// lis r11,-32110
19200: 	ctx.r11.s64 = -2104360960;
19201: 	// lwz r10,-9832(r11)
19202: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + -9832);
19203: 	// cmplwi cr6,r10,0
19204: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
19205: 	// beq cr6,0x823c9d48
19206: 	if (ctx.cr6.eq) goto loc_823C9D48;
19207: 	// lwz r11,4(r10)
19208: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
19209: 	// cmplwi cr6,r11,0
19210: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19211: 	// beq cr6,0x823c9d48
19212: 	if (ctx.cr6.eq) goto loc_823C9D48;
19213: 	// li r6,54
19214: 	ctx.r6.s64 = 54;
19215: loc_823C9D38:
19216: 	// addi r4,r10,12
19217: 	ctx.r4.s64 = ctx.r10.s64 + 12;
19218: 	// mr r3,r11
19219: 	ctx.r3.u64 = ctx.r11.u64;
19220: 	// bl 0x8246d8e8
19221: 	ctx.lr = 0x823C9D44;
19222: 	sub_8246D8E8(ctx, base);
19223: 	// b 0x823c9d4c
19224: 	goto loc_823C9D4C;
19225: loc_823C9D48:
19226: 	// li r3,0
19227: 	ctx.r3.s64 = 0;
19228: loc_823C9D4C:
19229: 	// cmplwi cr6,r3,0
19230: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19231: 	// beq cr6,0x823c9e4c
19232: 	if (ctx.cr6.eq) goto loc_823C9E4C;
19233: 	// lwz r11,44(r3)
19234: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 44);
19235: 	// b 0x823c9ec0
19236: 	goto loc_823C9EC0;
19237: loc_823C9D5C:
19238: 	// lis r11,-32110
19239: 	ctx.r11.s64 = -2104360960;
19240: 	// lwz r10,-9820(r11)
19241: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
19242: 	// cmplwi cr6,r10,0
19243: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
19244: 	// beq cr6,0x823c9d48
19245: 	if (ctx.cr6.eq) goto loc_823C9D48;
19246: 	// lwz r11,4(r10)
19247: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
19248: 	// cmplwi cr6,r11,0
19249: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19250: 	// beq cr6,0x823c9d48
19251: 	if (ctx.cr6.eq) goto loc_823C9D48;
19252: 	// li r6,58
19253: 	ctx.r6.s64 = 58;
19254: 	// b 0x823c9d38
19255: 	goto loc_823C9D38;
19256: loc_823C9D80:
19257: 	// lis r11,-32110
19258: 	ctx.r11.s64 = -2104360960;
19259: 	// lwz r10,-9876(r11)
19260: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
19261: 	// cmplwi cr6,r10,0
19262: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
19263: 	// beq cr6,0x823c9db0
19264: 	if (ctx.cr6.eq) goto loc_823C9DB0;
19265: 	// lwz r11,4(r10)
19266: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
19267: 	// cmplwi cr6,r11,0
19268: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19269: 	// beq cr6,0x823c9db0
19270: 	if (ctx.cr6.eq) goto loc_823C9DB0;
19271: 	// li r6,70
19272: 	ctx.r6.s64 = 70;
19273: 	// addi r4,r10,12
19274: 	ctx.r4.s64 = ctx.r10.s64 + 12;
19275: 	// mr r3,r11
19276: 	ctx.r3.u64 = ctx.r11.u64;
19277: 	// bl 0x8246d8e8
19278: 	ctx.lr = 0x823C9DAC;
19279: 	sub_8246D8E8(ctx, base);
19280: 	// b 0x823c9db4
19281: 	goto loc_823C9DB4;
19282: loc_823C9DB0:
19283: 	// li r3,0
19284: 	ctx.r3.s64 = 0;
19285: loc_823C9DB4:
19286: 	// cmplwi cr6,r3,0
19287: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19288: 	// beq cr6,0x823c9e4c
19289: 	if (ctx.cr6.eq) goto loc_823C9E4C;
19290: 	// lwz r11,26(r3)
19291: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 26);
19292: 	// b 0x823c9ec0
19293: 	goto loc_823C9EC0;
19294: loc_823C9DC4:
19295: 	// lis r11,-32110
19296: 	ctx.r11.s64 = -2104360960;
19297: 	// lwz r10,-9852(r11)
19298: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
19299: 	// cmplwi cr6,r10,0
19300: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
19301: 	// beq cr6,0x823c9df4
19302: 	if (ctx.cr6.eq) goto loc_823C9DF4;
19303: 	// lwz r11,4(r10)
19304: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
19305: 	// cmplwi cr6,r11,0
19306: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19307: 	// beq cr6,0x823c9df4
19308: 	if (ctx.cr6.eq) goto loc_823C9DF4;
19309: 	// li r6,78
19310: 	ctx.r6.s64 = 78;
19311: 	// addi r4,r10,12
19312: 	ctx.r4.s64 = ctx.r10.s64 + 12;
19313: 	// mr r3,r11
19314: 	ctx.r3.u64 = ctx.r11.u64;
19315: 	// bl 0x8246d8e8
19316: 	ctx.lr = 0x823C9DF0;
19317: 	sub_8246D8E8(ctx, base);
19318: 	// b 0x823c9df8
19319: 	goto loc_823C9DF8;
19320: loc_823C9DF4:
19321: 	// li r3,0
19322: 	ctx.r3.s64 = 0;
19323: loc_823C9DF8:
19324: 	// cmplwi cr6,r3,0
19325: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19326: 	// beq cr6,0x823c9e4c
19327: 	if (ctx.cr6.eq) goto loc_823C9E4C;
19328: 	// lwz r11,66(r3)
19329: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 66);
19330: 	// b 0x823c9ec0
19331: 	goto loc_823C9EC0;
19332: loc_823C9E08:
19333: 	// lis r11,-32110
19334: 	ctx.r11.s64 = -2104360960;
19335: 	// lwz r10,-9872(r11)
19336: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
19337: 	// cmplwi cr6,r10,0
19338: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
19339: 	// beq cr6,0x823c9e38
19340: 	if (ctx.cr6.eq) goto loc_823C9E38;
19341: 	// lwz r11,4(r10)
19342: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
19343: 	// cmplwi cr6,r11,0
19344: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19345: 	// beq cr6,0x823c9e38
19346: 	if (ctx.cr6.eq) goto loc_823C9E38;
19347: 	// li r6,150
19348: 	ctx.r6.s64 = 150;
19349: 	// addi r4,r10,12
19350: 	ctx.r4.s64 = ctx.r10.s64 + 12;
19351: 	// mr r3,r11
19352: 	ctx.r3.u64 = ctx.r11.u64;
19353: 	// bl 0x8246d8e8
19354: 	ctx.lr = 0x823C9E34;
19355: 	sub_8246D8E8(ctx, base);
19356: 	// b 0x823c9e3c
19357: 	goto loc_823C9E3C;
19358: loc_823C9E38:
19359: 	// li r3,0
19360: 	ctx.r3.s64 = 0;
19361: loc_823C9E3C:
19362: 	// cmplwi cr6,r3,0
19363: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19364: 	// beq cr6,0x823c9e4c
19365: 	if (ctx.cr6.eq) goto loc_823C9E4C;
19366: 	// lwz r11,48(r3)
19367: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 48);
19368: 	// b 0x823c9ec0
19369: 	goto loc_823C9EC0;
19370: loc_823C9E4C:
19371: 	// li r11,0
19372: 	ctx.r11.s64 = 0;
19373: 	// b 0x823c9ec0
19374: 	goto loc_823C9EC0;
19375: loc_823C9E54:
19376: 	// cmplwi cr6,r6,1
19377: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 1, ctx.xer);
19378: 	// beq cr6,0x823c9ebc
19379: 	if (ctx.cr6.eq) goto loc_823C9EBC;
19380: 	// cmplwi cr6,r6,2
19381: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 2, ctx.xer);
19382: 	// beq cr6,0x823c9eb4
19383: 	if (ctx.cr6.eq) goto loc_823C9EB4;
19384: 	// cmplwi cr6,r6,3
19385: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 3, ctx.xer);
19386: 	// beq cr6,0x823c9eac
19387: 	if (ctx.cr6.eq) goto loc_823C9EAC;
19388: 	// cmplwi cr6,r6,4
19389: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 4, ctx.xer);
19390: 	// beq cr6,0x823c9ea4
19391: 	if (ctx.cr6.eq) goto loc_823C9EA4;
19392: 	// cmplwi cr6,r6,5
19393: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 5, ctx.xer);
19394: 	// beq cr6,0x823c9e9c
19395: 	if (ctx.cr6.eq) goto loc_823C9E9C;
19396: 	// cmplwi cr6,r6,6
19397: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 6, ctx.xer);
19398: 	// beq cr6,0x823c9e94
19399: 	if (ctx.cr6.eq) goto loc_823C9E94;
19400: 	// cmplwi cr6,r6,7
19401: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 7, ctx.xer);
19402: 	// bne cr6,0x823c9ec0
19403: 	if (!ctx.cr6.eq) goto loc_823C9EC0;
19404: 	// li r11,2000
19405: 	ctx.r11.s64 = 2000;
19406: 	// b 0x823c9ec0
19407: 	goto loc_823C9EC0;
19408: loc_823C9E94:
19409: 	// li r11,1000
19410: 	ctx.r11.s64 = 1000;
19411: 	// b 0x823c9ec0
19412: 	goto loc_823C9EC0;
19413: loc_823C9E9C:
19414: 	// li r11,500
19415: 	ctx.r11.s64 = 500;
19416: 	// b 0x823c9ec0
19417: 	goto loc_823C9EC0;
19418: loc_823C9EA4:
19419: 	// li r11,100
19420: 	ctx.r11.s64 = 100;
19421: 	// b 0x823c9ec0
19422: 	goto loc_823C9EC0;
19423: loc_823C9EAC:
19424: 	// li r11,50
19425: 	ctx.r11.s64 = 50;
19426: 	// b 0x823c9ec0
19427: 	goto loc_823C9EC0;
19428: loc_823C9EB4:
19429: 	// li r11,10
19430: 	ctx.r11.s64 = 10;
19431: 	// b 0x823c9ec0
19432: 	goto loc_823C9EC0;
19433: loc_823C9EBC:
19434: 	// li r11,1
19435: 	ctx.r11.s64 = 1;
19436: loc_823C9EC0:
19437: 	// mr r3,r11
19438: 	ctx.r3.u64 = ctx.r11.u64;
19439: 	// addi r1,r1,96
19440: 	ctx.r1.s64 = ctx.r1.s64 + 96;
19441: 	// lwz r12,-8(r1)
19442: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
19443: 	// mtlr r12
19444: 	ctx.lr = ctx.r12.u64;
19445: 	// blr 
19446: 	return;
19447: }

=== Candidate sub_823C9ED8 : harmonyrecomp_recomp.16.cpp:19449; score=0; hints= ===
19449: DEFINE_REX_FUNC(sub_823C9ED8) {
19450: 	REX_FUNC_PROLOGUE();
19451: 	uint32_t ea{};
19452: 	// mflr r12
19453: 	ctx.r12.u64 = ctx.lr;
19454: 	// stw r12,-8(r1)
19455: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
19456: 	// stwu r1,-96(r1)
19457: 	ea = -96 + ctx.r1.u32;
19458: 	REX_STORE_U32(ea, ctx.r1.u32);
19459: 	ctx.r1.u32 = ea;
19460: 	// lis r10,-32227
19461: 	ctx.r10.s64 = -2112028672;
19462: 	// li r11,0
19463: 	ctx.r11.s64 = 0;
19464: 	// addi r10,r10,18552
19465: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
19466: 	// addi r10,r10,4
19467: 	ctx.r10.s64 = ctx.r10.s64 + 4;
19468: loc_823C9EF4:
19469: 	// lwz r9,0(r10)
19470: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
19471: 	// cmplw cr6,r3,r9
19472: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
19473: 	// blt cr6,0x823c9f50
19474: 	if (ctx.cr6.lt) goto loc_823C9F50;
19475: 	// addi r11,r11,1
19476: 	ctx.r11.s64 = ctx.r11.s64 + 1;
19477: 	// addi r10,r10,4
19478: 	ctx.r10.s64 = ctx.r10.s64 + 4;
19479: 	// cmplwi cr6,r11,16
19480: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
19481: 	// blt cr6,0x823c9ef4
19482: 	if (ctx.cr6.lt) goto loc_823C9EF4;
19483: 	// li r7,0
19484: 	ctx.r7.s64 = 0;
19485: loc_823C9F14:
19486: 	// bl 0x823c8be8
19487: 	ctx.lr = 0x823C9F18;
19488: 	sub_823C8BE8(ctx, base);
19489: 	// addi r11,r7,-3
19490: 	ctx.r11.s64 = ctx.r7.s64 + -3;
19491: 	// mr r5,r3
19492: 	ctx.r5.u64 = ctx.r3.u64;
19493: 	// cmplwi cr6,r11,12
19494: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 12, ctx.xer);
19495: 	// bgt cr6,0x823ca1d0
19496: 	if (ctx.cr6.gt) goto loc_823CA1D0;
19497: 	// lis r12,-32226
19498: 	ctx.r12.s64 = -2111963136;
19499: 	// addi r12,r12,-4864
19500: 	ctx.r12.s64 = ctx.r12.s64 + -4864;
19501: 	// lbzx r0,r12,r11
19502: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r11.u32);
19503: 	// rlwinm r0,r0,2,0,29
19504: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r0.u32 | (ctx.r0.u64 << 32), 2) & 0xFFFFFFFC;
19505: 	// lis r12,-32195
19506: 	ctx.r12.s64 = -2109931520;
19507: 	// nop 
19508: 	// addi r12,r12,-24752
19509: 	ctx.r12.s64 = ctx.r12.s64 + -24752;
19510: 	// add r12,r12,r0
19511: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
19512: 	// mtctr r12
19513: 	ctx.ctr.u64 = ctx.r12.u64;
19514: 	// bctr 
19515: 	switch (ctx.r11.u32) {
19516: 	case 0:
19517: 		goto loc_823C9F58;
19518: 	case 1:
19519: 		goto loc_823C9FA4;
19520: 	case 2:
19521: 		goto loc_823CA088;
19522: 	case 3:
19523: 		goto loc_823CA0C8;
19524: 	case 4:
19525: 		goto loc_823CA108;
19526: 	case 5:
19527: 		goto loc_823C9FE4;
19528: 	case 6:
19529: 		goto loc_823CA11C;
19530: 	case 7:
19531: 		goto loc_823CA140;
19532: 	case 8:
19533: 		goto loc_823CA14C;
19534: 	case 9:
19535: 		goto loc_823CA158;
19536: 	case 10:
19537: 		goto loc_823CA024;
19538: 	case 11:
19539: 		goto loc_823CA064;
19540: 	case 12:
19541: 		goto loc_823CA170;
19542: 	default:
19543: 		__builtin_trap(); // Switch case out of range
19544: 	}
19545: loc_823C9F50:
19546: 	// mr r7,r11
19547: 	ctx.r7.u64 = ctx.r11.u64;
19548: 	// b 0x823c9f14
19549: 	goto loc_823C9F14;
19550: loc_823C9F58:
19551: 	// lis r11,-32110
19552: 	ctx.r11.s64 = -2104360960;
19553: 	// lwz r11,-9872(r11)
19554: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
19555: 	// cmplwi cr6,r11,0
19556: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19557: 	// beq cr6,0x823c9f84
19558: 	if (ctx.cr6.eq) goto loc_823C9F84;
19559: 	// lwz r3,4(r11)
19560: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
19561: 	// cmplwi cr6,r3,0
19562: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19563: 	// beq cr6,0x823c9f84
19564: 	if (ctx.cr6.eq) goto loc_823C9F84;
19565: 	// li r6,150
19566: 	ctx.r6.s64 = 150;
19567: 	// addi r4,r11,12
19568: 	ctx.r4.s64 = ctx.r11.s64 + 12;
19569: 	// bl 0x8246d8e8
19570: 	ctx.lr = 0x823C9F80;
19571: 	sub_8246D8E8(ctx, base);
19572: 	// b 0x823c9f88
19573: 	goto loc_823C9F88;
19574: loc_823C9F84:
19575: 	// li r3,0
19576: 	ctx.r3.s64 = 0;
19577: loc_823C9F88:
19578: 	// cmplwi cr6,r3,0
19579: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19580: 	// beq cr6,0x823c9f98
19581: 	if (ctx.cr6.eq) goto loc_823C9F98;
19582: 	// lhz r11,144(r3)
19583: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 144);
19584: 	// b 0x823c9f9c
19585: 	goto loc_823C9F9C;
19586: loc_823C9F98:
19587: 	// li r11,0
19588: 	ctx.r11.s64 = 0;
19589: loc_823C9F9C:
19590: 	// clrlwi r3,r11,16
19591: 	ctx.r3.u64 = ctx.r11.u32 & 0xFFFF;
19592: 	// b 0x823ca1d4
19593: 	goto loc_823CA1D4;
19594: loc_823C9FA4:
19595: 	// lis r11,-32110
19596: 	ctx.r11.s64 = -2104360960;
19597: 	// lwz r11,-9852(r11)
19598: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
19599: 	// cmplwi cr6,r11,0
19600: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19601: 	// beq cr6,0x823c9fd0
19602: 	if (ctx.cr6.eq) goto loc_823C9FD0;
19603: 	// lwz r3,4(r11)
19604: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
19605: 	// cmplwi cr6,r3,0
19606: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19607: 	// beq cr6,0x823c9fd0
19608: 	if (ctx.cr6.eq) goto loc_823C9FD0;
19609: 	// li r6,78
19610: 	ctx.r6.s64 = 78;
19611: 	// addi r4,r11,12
19612: 	ctx.r4.s64 = ctx.r11.s64 + 12;
19613: 	// bl 0x8246d8e8
19614: 	ctx.lr = 0x823C9FCC;
19615: 	sub_8246D8E8(ctx, base);
19616: 	// b 0x823c9fd4
19617: 	goto loc_823C9FD4;
19618: loc_823C9FD0:
19619: 	// li r3,0
19620: 	ctx.r3.s64 = 0;
19621: loc_823C9FD4:
19622: 	// cmplwi cr6,r3,0
19623: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19624: 	// beq cr6,0x823c9f98
19625: 	if (ctx.cr6.eq) goto loc_823C9F98;
19626: 	// lhz r11,72(r3)
19627: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 72);
19628: 	// b 0x823c9f9c
19629: 	goto loc_823C9F9C;
19630: loc_823C9FE4:
19631: 	// lis r11,-32110
19632: 	ctx.r11.s64 = -2104360960;
19633: 	// lwz r11,-9848(r11)
19634: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9848);
19635: 	// cmplwi cr6,r11,0
19636: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19637: 	// beq cr6,0x823ca010
19638: 	if (ctx.cr6.eq) goto loc_823CA010;
19639: 	// lwz r3,4(r11)
19640: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
19641: 	// cmplwi cr6,r3,0
19642: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19643: 	// beq cr6,0x823ca010
19644: 	if (ctx.cr6.eq) goto loc_823CA010;
19645: 	// li r6,58
19646: 	ctx.r6.s64 = 58;
19647: loc_823CA004:
19648: 	// addi r4,r11,12
19649: 	ctx.r4.s64 = ctx.r11.s64 + 12;
19650: 	// bl 0x8246d8e8
19651: 	ctx.lr = 0x823CA00C;
19652: 	sub_8246D8E8(ctx, base);
19653: 	// b 0x823ca014
19654: 	goto loc_823CA014;
19655: loc_823CA010:
19656: 	// li r3,0
19657: 	ctx.r3.s64 = 0;
19658: loc_823CA014:
19659: 	// cmplwi cr6,r3,0
19660: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19661: 	// beq cr6,0x823c9f98
19662: 	if (ctx.cr6.eq) goto loc_823C9F98;
19663: loc_823CA01C:
19664: 	// lhz r11,56(r3)
19665: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 56);
19666: 	// b 0x823c9f9c
19667: 	goto loc_823C9F9C;
19668: loc_823CA024:
19669: 	// lis r11,-32110
19670: 	ctx.r11.s64 = -2104360960;
19671: 	// lwz r11,-9820(r11)
19672: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
19673: 	// cmplwi cr6,r11,0
19674: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19675: 	// beq cr6,0x823ca050
19676: 	if (ctx.cr6.eq) goto loc_823CA050;
19677: 	// lwz r3,4(r11)
19678: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
19679: 	// cmplwi cr6,r3,0
19680: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19681: 	// beq cr6,0x823ca050
19682: 	if (ctx.cr6.eq) goto loc_823CA050;
19683: 	// li r6,58
19684: 	ctx.r6.s64 = 58;
19685: loc_823CA044:
19686: 	// addi r4,r11,12
19687: 	ctx.r4.s64 = ctx.r11.s64 + 12;
19688: 	// bl 0x8246d8e8
19689: 	ctx.lr = 0x823CA04C;
19690: 	sub_8246D8E8(ctx, base);
19691: 	// b 0x823ca054
19692: 	goto loc_823CA054;
19693: loc_823CA050:
19694: 	// li r3,0
19695: 	ctx.r3.s64 = 0;
19696: loc_823CA054:
19697: 	// cmplwi cr6,r3,0
19698: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19699: 	// beq cr6,0x823c9f98
19700: 	if (ctx.cr6.eq) goto loc_823C9F98;
19701: 	// lhz r11,52(r3)
19702: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 52);
19703: 	// b 0x823c9f9c
19704: 	goto loc_823C9F9C;
19705: loc_823CA064:
19706: 	// lis r11,-32110
19707: 	ctx.r11.s64 = -2104360960;
19708: 	// lwz r11,-9832(r11)
19709: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9832);
19710: 	// cmplwi cr6,r11,0
19711: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19712: 	// beq cr6,0x823ca050
19713: 	if (ctx.cr6.eq) goto loc_823CA050;
19714: 	// lwz r3,4(r11)
19715: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
19716: 	// cmplwi cr6,r3,0
19717: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19718: 	// beq cr6,0x823ca050
19719: 	if (ctx.cr6.eq) goto loc_823CA050;
19720: 	// li r6,54
19721: 	ctx.r6.s64 = 54;
19722: 	// b 0x823ca044
19723: 	goto loc_823CA044;
19724: loc_823CA088:
19725: 	// lis r11,-32110
19726: 	ctx.r11.s64 = -2104360960;
19727: 	// lwz r11,-9876(r11)
19728: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
19729: 	// cmplwi cr6,r11,0
19730: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19731: 	// beq cr6,0x823ca0b4
19732: 	if (ctx.cr6.eq) goto loc_823CA0B4;
19733: 	// lwz r3,4(r11)
19734: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
19735: 	// cmplwi cr6,r3,0
19736: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19737: 	// beq cr6,0x823ca0b4
19738: 	if (ctx.cr6.eq) goto loc_823CA0B4;
19739: 	// li r6,70
19740: 	ctx.r6.s64 = 70;
19741: 	// addi r4,r11,12
19742: 	ctx.r4.s64 = ctx.r11.s64 + 12;
19743: 	// bl 0x8246d8e8
19744: 	ctx.lr = 0x823CA0B0;
19745: 	sub_8246D8E8(ctx, base);
19746: 	// b 0x823ca0b8
19747: 	goto loc_823CA0B8;
19748: loc_823CA0B4:
19749: 	// li r3,0
19750: 	ctx.r3.s64 = 0;
19751: loc_823CA0B8:
19752: 	// cmplwi cr6,r3,0
19753: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19754: 	// beq cr6,0x823c9f98
19755: 	if (ctx.cr6.eq) goto loc_823C9F98;
19756: 	// lhz r11,64(r3)
19757: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 64);
19758: 	// b 0x823c9f9c
19759: 	goto loc_823C9F9C;
19760: loc_823CA0C8:
19761: 	// lis r11,-32110
19762: 	ctx.r11.s64 = -2104360960;
19763: 	// lwz r11,-9836(r11)
19764: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
19765: 	// cmplwi cr6,r11,0
19766: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19767: 	// beq cr6,0x823ca0f4
19768: 	if (ctx.cr6.eq) goto loc_823CA0F4;
19769: 	// lwz r3,4(r11)
19770: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
19771: 	// cmplwi cr6,r3,0
19772: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19773: 	// beq cr6,0x823ca0f4
19774: 	if (ctx.cr6.eq) goto loc_823CA0F4;
19775: 	// li r6,60
19776: 	ctx.r6.s64 = 60;
19777: 	// addi r4,r11,12
19778: 	ctx.r4.s64 = ctx.r11.s64 + 12;
19779: 	// bl 0x8246d8e8
19780: 	ctx.lr = 0x823CA0F0;
19781: 	sub_8246D8E8(ctx, base);
19782: 	// b 0x823ca0f8
19783: 	goto loc_823CA0F8;
19784: loc_823CA0F4:
19785: 	// li r3,0
19786: 	ctx.r3.s64 = 0;
19787: loc_823CA0F8:
19788: 	// cmplwi cr6,r3,0
19789: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19790: 	// beq cr6,0x823c9f98
19791: 	if (ctx.cr6.eq) goto loc_823C9F98;
19792: 	// lhz r11,58(r3)
19793: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 58);
19794: 	// b 0x823c9f9c
19795: 	goto loc_823C9F9C;
19796: loc_823CA108:
19797: 	// mr r3,r5
19798: 	ctx.r3.u64 = ctx.r5.u64;
19799: 	// bl 0x8246e3b0
19800: 	ctx.lr = 0x823CA110;
19801: 	sub_8246E3B0(ctx, base);
19802: loc_823CA110:
19803: 	// cmplwi r3,0
19804: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19805: 	// beq 0x823c9f98
19806: 	if (ctx.cr0.eq) goto loc_823C9F98;
19807: 	// b 0x823ca01c
19808: 	goto loc_823CA01C;
19809: loc_823CA11C:
19810: 	// lis r11,-32110
19811: 	ctx.r11.s64 = -2104360960;
19812: 	// lwz r11,-9856(r11)
19813: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
19814: 	// cmplwi cr6,r11,0
19815: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19816: 	// beq cr6,0x823ca010
19817: 	if (ctx.cr6.eq) goto loc_823CA010;
19818: 	// lwz r3,4(r11)
19819: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
19820: 	// cmplwi cr6,r3,0
19821: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19822: 	// beq cr6,0x823ca010
19823: 	if (ctx.cr6.eq) goto loc_823CA010;
19824: 	// li r6,62
19825: 	ctx.r6.s64 = 62;
19826: 	// b 0x823ca004
19827: 	goto loc_823CA004;
19828: loc_823CA140:
19829: 	// mr r3,r5
19830: 	ctx.r3.u64 = ctx.r5.u64;
19831: 	// bl 0x8246ede0
19832: 	ctx.lr = 0x823CA148;
19833: 	sub_8246EDE0(ctx, base);
19834: 	// b 0x823ca110
19835: 	goto loc_823CA110;
19836: loc_823CA14C:
19837: 	// mr r3,r5
19838: 	ctx.r3.u64 = ctx.r5.u64;
19839: 	// bl 0x8246e328
19840: 	ctx.lr = 0x823CA154;
19841: 	sub_8246E328(ctx, base);
19842: 	// b 0x823ca110
19843: 	goto loc_823CA110;
19844: loc_823CA158:
19845: 	// mr r3,r5
19846: 	ctx.r3.u64 = ctx.r5.u64;
19847: 	// bl 0x8246e8e8
19848: 	ctx.lr = 0x823CA160;
19849: 	sub_8246E8E8(ctx, base);
19850: 	// cmplwi r3,0
19851: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
19852: 	// beq 0x823c9f98
19853: 	if (ctx.cr0.eq) goto loc_823C9F98;
19854: 	// lhz r11,54(r3)
19855: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 54);
19856: 	// b 0x823c9f9c
19857: 	goto loc_823C9F9C;
19858: loc_823CA170:
19859: 	// lis r11,-32110
19860: 	ctx.r11.s64 = -2104360960;
19861: 	// lwz r11,-9840(r11)
19862: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9840);
19863: 	// cmplwi cr6,r11,0
19864: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19865: 	// beq cr6,0x823ca1bc
19866: 	if (ctx.cr6.eq) goto loc_823CA1BC;
19867: 	// lwz r11,4(r11)
19868: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
19869: 	// cmplwi cr6,r11,0
19870: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19871: 	// beq cr6,0x823ca1bc
19872: 	if (ctx.cr6.eq) goto loc_823CA1BC;
19873: 	// lis r10,-32110
19874: 	ctx.r10.s64 = -2104360960;
19875: 	// lwz r10,-9868(r10)
19876: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + -9868);
19877: 	// cmplwi cr6,r10,0
19878: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
19879: 	// beq cr6,0x823ca1bc
19880: 	if (ctx.cr6.eq) goto loc_823CA1BC;
19881: 	// lwz r11,16(r11)
19882: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
19883: 	// lwz r10,8(r11)
19884: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
19885: 	// cmplw cr6,r10,r5
19886: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r5.u32, ctx.xer);
19887: 	// ble cr6,0x823ca1bc
19888: 	if (!ctx.cr6.gt) goto loc_823CA1BC;
19889: 	// mulli r10,r5,12
19890: 	ctx.r10.s64 = static_cast<int64_t>(ctx.r5.u64 * static_cast<uint64_t>(12));
19891: 	// add r11,r10,r11
19892: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
19893: 	// addi r11,r11,20
19894: 	ctx.r11.s64 = ctx.r11.s64 + 20;
19895: 	// b 0x823ca1c0
19896: 	goto loc_823CA1C0;
19897: loc_823CA1BC:
19898: 	// li r11,0
19899: 	ctx.r11.s64 = 0;
19900: loc_823CA1C0:
19901: 	// cmplwi cr6,r11,0
19902: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
19903: 	// beq cr6,0x823c9f98
19904: 	if (ctx.cr6.eq) goto loc_823C9F98;
19905: 	// lhz r11,10(r11)
19906: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 10);
19907: 	// b 0x823c9f9c
19908: 	goto loc_823C9F9C;
19909: loc_823CA1D0:
19910: 	// li r3,0
19911: 	ctx.r3.s64 = 0;
19912: loc_823CA1D4:
19913: 	// addi r1,r1,96
19914: 	ctx.r1.s64 = ctx.r1.s64 + 96;
19915: 	// lwz r12,-8(r1)
19916: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
19917: 	// mtlr r12
19918: 	ctx.lr = ctx.r12.u64;
19919: 	// blr 
19920: 	return;
19921: }

=== Candidate sub_823CA840 : harmonyrecomp_recomp.16.cpp:20928; score=0; hints= ===
20928: DEFINE_REX_FUNC(sub_823CA840) {
20929: 	REX_FUNC_PROLOGUE();
20930: 	uint32_t ea{};
20931: 	// mflr r12
20932: 	ctx.r12.u64 = ctx.lr;
20933: 	// stw r12,-8(r1)
20934: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
20935: 	// stwu r1,-96(r1)
20936: 	ea = -96 + ctx.r1.u32;
20937: 	REX_STORE_U32(ea, ctx.r1.u32);
20938: 	ctx.r1.u32 = ea;
20939: 	// lis r10,-32227
20940: 	ctx.r10.s64 = -2112028672;
20941: 	// li r11,0
20942: 	ctx.r11.s64 = 0;
20943: 	// addi r10,r10,18552
20944: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
20945: 	// addi r10,r10,4
20946: 	ctx.r10.s64 = ctx.r10.s64 + 4;
20947: loc_823CA85C:
20948: 	// lwz r9,0(r10)
20949: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
20950: 	// cmplw cr6,r3,r9
20951: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
20952: 	// blt cr6,0x823ca8b8
20953: 	if (ctx.cr6.lt) goto loc_823CA8B8;
20954: 	// addi r11,r11,1
20955: 	ctx.r11.s64 = ctx.r11.s64 + 1;
20956: 	// addi r10,r10,4
20957: 	ctx.r10.s64 = ctx.r10.s64 + 4;
20958: 	// cmplwi cr6,r11,16
20959: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
20960: 	// blt cr6,0x823ca85c
20961: 	if (ctx.cr6.lt) goto loc_823CA85C;
20962: 	// li r7,0
20963: 	ctx.r7.s64 = 0;
20964: loc_823CA87C:
20965: 	// bl 0x823c8be8
20966: 	ctx.lr = 0x823CA880;
20967: 	sub_823C8BE8(ctx, base);
20968: 	// addi r11,r7,-3
20969: 	ctx.r11.s64 = ctx.r7.s64 + -3;
20970: 	// mr r5,r3
20971: 	ctx.r5.u64 = ctx.r3.u64;
20972: 	// cmplwi cr6,r11,10
20973: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 10, ctx.xer);
20974: 	// bgt cr6,0x823ca9dc
20975: 	if (ctx.cr6.gt) goto loc_823CA9DC;
20976: 	// lis r12,-32226
20977: 	ctx.r12.s64 = -2111963136;
20978: 	// addi r12,r12,-4896
20979: 	ctx.r12.s64 = ctx.r12.s64 + -4896;
20980: 	// lbzx r0,r12,r11
20981: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r11.u32);
20982: 	// rlwinm r0,r0,2,0,29
20983: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r0.u32 | (ctx.r0.u64 << 32), 2) & 0xFFFFFFFC;
20984: 	// lis r12,-32195
20985: 	ctx.r12.s64 = -2109931520;
20986: 	// nop 
20987: 	// addi r12,r12,-22344
20988: 	ctx.r12.s64 = ctx.r12.s64 + -22344;
20989: 	// add r12,r12,r0
20990: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
20991: 	// mtctr r12
20992: 	ctx.ctr.u64 = ctx.r12.u64;
20993: 	// bctr 
20994: 	switch (ctx.r11.u32) {
20995: 	case 0:
20996: 		goto loc_823CA8C0;
20997: 	case 1:
20998: 		goto loc_823CA940;
20999: 	case 2:
21000: 		goto loc_823CA900;
21001: 	case 3:
21002: 		goto loc_823CA9DC;
21003: 	case 4:
21004: 		goto loc_823CA998;
21005: 	case 5:
21006: 		goto loc_823CA9DC;
21007: 	case 6:
21008: 		goto loc_823CA9A4;
21009: 	case 7:
21010: 		goto loc_823CA9F0;
21011: 	case 8:
21012: 		goto loc_823CA980;
21013: 	case 9:
21014: 		goto loc_823CA9FC;
21015: 	case 10:
21016: 		goto loc_823CAA14;
21017: 	default:
21018: 		__builtin_trap(); // Switch case out of range
21019: 	}
21020: loc_823CA8B8:
21021: 	// mr r7,r11
21022: 	ctx.r7.u64 = ctx.r11.u64;
21023: 	// b 0x823ca87c
21024: 	goto loc_823CA87C;
21025: loc_823CA8C0:
21026: 	// lis r11,-32110
21027: 	ctx.r11.s64 = -2104360960;
21028: 	// lwz r11,-9872(r11)
21029: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
21030: 	// cmplwi cr6,r11,0
21031: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21032: 	// beq cr6,0x823ca8ec
21033: 	if (ctx.cr6.eq) goto loc_823CA8EC;
21034: 	// lwz r3,4(r11)
21035: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21036: 	// cmplwi cr6,r3,0
21037: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21038: 	// beq cr6,0x823ca8ec
21039: 	if (ctx.cr6.eq) goto loc_823CA8EC;
21040: 	// li r6,150
21041: 	ctx.r6.s64 = 150;
21042: 	// addi r4,r11,12
21043: 	ctx.r4.s64 = ctx.r11.s64 + 12;
21044: 	// bl 0x8246d8e8
21045: 	ctx.lr = 0x823CA8E8;
21046: 	sub_8246D8E8(ctx, base);
21047: 	// b 0x823ca8f0
21048: 	goto loc_823CA8F0;
21049: loc_823CA8EC:
21050: 	// li r3,0
21051: 	ctx.r3.s64 = 0;
21052: loc_823CA8F0:
21053: 	// cmplwi cr6,r3,0
21054: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21055: 	// beq cr6,0x823ca9dc
21056: 	if (ctx.cr6.eq) goto loc_823CA9DC;
21057: 	// lhz r3,146(r3)
21058: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 146);
21059: 	// b 0x823ca9e0
21060: 	goto loc_823CA9E0;
21061: loc_823CA900:
21062: 	// lis r11,-32110
21063: 	ctx.r11.s64 = -2104360960;
21064: 	// lwz r11,-9876(r11)
21065: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
21066: 	// cmplwi cr6,r11,0
21067: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21068: 	// beq cr6,0x823ca92c
21069: 	if (ctx.cr6.eq) goto loc_823CA92C;
21070: 	// lwz r3,4(r11)
21071: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21072: 	// cmplwi cr6,r3,0
21073: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21074: 	// beq cr6,0x823ca92c
21075: 	if (ctx.cr6.eq) goto loc_823CA92C;
21076: 	// li r6,70
21077: 	ctx.r6.s64 = 70;
21078: 	// addi r4,r11,12
21079: 	ctx.r4.s64 = ctx.r11.s64 + 12;
21080: 	// bl 0x8246d8e8
21081: 	ctx.lr = 0x823CA928;
21082: 	sub_8246D8E8(ctx, base);
21083: 	// b 0x823ca930
21084: 	goto loc_823CA930;
21085: loc_823CA92C:
21086: 	// li r3,0
21087: 	ctx.r3.s64 = 0;
21088: loc_823CA930:
21089: 	// cmplwi cr6,r3,0
21090: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21091: 	// beq cr6,0x823ca9dc
21092: 	if (ctx.cr6.eq) goto loc_823CA9DC;
21093: 	// lhz r3,66(r3)
21094: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 66);
21095: 	// b 0x823ca9e0
21096: 	goto loc_823CA9E0;
21097: loc_823CA940:
21098: 	// lis r11,-32110
21099: 	ctx.r11.s64 = -2104360960;
21100: 	// lwz r11,-9852(r11)
21101: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
21102: 	// cmplwi cr6,r11,0
21103: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21104: 	// beq cr6,0x823ca96c
21105: 	if (ctx.cr6.eq) goto loc_823CA96C;
21106: 	// lwz r3,4(r11)
21107: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21108: 	// cmplwi cr6,r3,0
21109: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21110: 	// beq cr6,0x823ca96c
21111: 	if (ctx.cr6.eq) goto loc_823CA96C;
21112: 	// li r6,78
21113: 	ctx.r6.s64 = 78;
21114: 	// addi r4,r11,12
21115: 	ctx.r4.s64 = ctx.r11.s64 + 12;
21116: 	// bl 0x8246d8e8
21117: 	ctx.lr = 0x823CA968;
21118: 	sub_8246D8E8(ctx, base);
21119: 	// b 0x823ca970
21120: 	goto loc_823CA970;
21121: loc_823CA96C:
21122: 	// li r3,0
21123: 	ctx.r3.s64 = 0;
21124: loc_823CA970:
21125: 	// cmplwi cr6,r3,0
21126: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21127: 	// beq cr6,0x823ca9dc
21128: 	if (ctx.cr6.eq) goto loc_823CA9DC;
21129: 	// lhz r3,74(r3)
21130: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 74);
21131: 	// b 0x823ca9e0
21132: 	goto loc_823CA9E0;
21133: loc_823CA980:
21134: 	// mr r3,r5
21135: 	ctx.r3.u64 = ctx.r5.u64;
21136: 	// bl 0x8246e328
21137: 	ctx.lr = 0x823CA988;
21138: 	sub_8246E328(ctx, base);
21139: loc_823CA988:
21140: 	// cmplwi r3,0
21141: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21142: 	// beq 0x823ca9dc
21143: 	if (ctx.cr0.eq) goto loc_823CA9DC;
21144: loc_823CA990:
21145: 	// lhz r3,58(r3)
21146: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 58);
21147: 	// b 0x823ca9e0
21148: 	goto loc_823CA9E0;
21149: loc_823CA998:
21150: 	// mr r3,r5
21151: 	ctx.r3.u64 = ctx.r5.u64;
21152: 	// bl 0x8246e3b0
21153: 	ctx.lr = 0x823CA9A0;
21154: 	sub_8246E3B0(ctx, base);
21155: 	// b 0x823ca988
21156: 	goto loc_823CA988;
21157: loc_823CA9A4:
21158: 	// lis r11,-32110
21159: 	ctx.r11.s64 = -2104360960;
21160: 	// lwz r11,-9856(r11)
21161: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
21162: 	// cmplwi cr6,r11,0
21163: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21164: 	// beq cr6,0x823ca9d0
21165: 	if (ctx.cr6.eq) goto loc_823CA9D0;
21166: 	// lwz r3,4(r11)
21167: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21168: 	// cmplwi cr6,r3,0
21169: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21170: 	// beq cr6,0x823ca9d0
21171: 	if (ctx.cr6.eq) goto loc_823CA9D0;
21172: 	// li r6,62
21173: 	ctx.r6.s64 = 62;
21174: 	// addi r4,r11,12
21175: 	ctx.r4.s64 = ctx.r11.s64 + 12;
21176: 	// bl 0x8246d8e8
21177: 	ctx.lr = 0x823CA9CC;
21178: 	sub_8246D8E8(ctx, base);
21179: 	// b 0x823ca9d4
21180: 	goto loc_823CA9D4;
21181: loc_823CA9D0:
21182: 	// li r3,0
21183: 	ctx.r3.s64 = 0;
21184: loc_823CA9D4:
21185: 	// cmplwi cr6,r3,0
21186: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21187: 	// bne cr6,0x823ca990
21188: 	if (!ctx.cr6.eq) goto loc_823CA990;
21189: loc_823CA9DC:
21190: 	// li r3,0
21191: 	ctx.r3.s64 = 0;
21192: loc_823CA9E0:
21193: 	// addi r1,r1,96
21194: 	ctx.r1.s64 = ctx.r1.s64 + 96;
21195: 	// lwz r12,-8(r1)
21196: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
21197: 	// mtlr r12
21198: 	ctx.lr = ctx.r12.u64;
21199: 	// blr 
21200: 	return;
21201: loc_823CA9F0:
21202: 	// mr r3,r5
21203: 	ctx.r3.u64 = ctx.r5.u64;
21204: 	// bl 0x8246ede0
21205: 	ctx.lr = 0x823CA9F8;
21206: 	sub_8246EDE0(ctx, base);
21207: 	// b 0x823ca988
21208: 	goto loc_823CA988;
21209: loc_823CA9FC:
21210: 	// mr r3,r5
21211: 	ctx.r3.u64 = ctx.r5.u64;
21212: 	// bl 0x8246e8e8
21213: 	ctx.lr = 0x823CAA04;
21214: 	sub_8246E8E8(ctx, base);
21215: 	// cmplwi r3,0
21216: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21217: 	// beq 0x823ca9dc
21218: 	if (ctx.cr0.eq) goto loc_823CA9DC;
21219: 	// lhz r3,56(r3)
21220: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 56);
21221: 	// b 0x823ca9e0
21222: 	goto loc_823CA9E0;
21223: loc_823CAA14:
21224: 	// lis r11,-32110
21225: 	ctx.r11.s64 = -2104360960;
21226: 	// lwz r11,-9820(r11)
21227: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
21228: 	// cmplwi cr6,r11,0
21229: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21230: 	// beq cr6,0x823caa40
21231: 	if (ctx.cr6.eq) goto loc_823CAA40;
21232: 	// lwz r3,4(r11)
21233: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21234: 	// cmplwi cr6,r3,0
21235: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21236: 	// beq cr6,0x823caa40
21237: 	if (ctx.cr6.eq) goto loc_823CAA40;
21238: 	// li r6,58
21239: 	ctx.r6.s64 = 58;
21240: 	// addi r4,r11,12
21241: 	ctx.r4.s64 = ctx.r11.s64 + 12;
21242: 	// bl 0x8246d8e8
21243: 	ctx.lr = 0x823CAA3C;
21244: 	sub_8246D8E8(ctx, base);
21245: 	// b 0x823caa44
21246: 	goto loc_823CAA44;
21247: loc_823CAA40:
21248: 	// li r3,0
21249: 	ctx.r3.s64 = 0;
21250: loc_823CAA44:
21251: 	// cmplwi cr6,r3,0
21252: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21253: 	// beq cr6,0x823ca9dc
21254: 	if (ctx.cr6.eq) goto loc_823CA9DC;
21255: 	// lhz r3,54(r3)
21256: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 54);
21257: 	// b 0x823ca9e0
21258: 	goto loc_823CA9E0;
21259: }

=== Candidate sub_823CAA58 : harmonyrecomp_recomp.16.cpp:21261; score=0; hints= ===
21261: DEFINE_REX_FUNC(sub_823CAA58) {
21262: 	REX_FUNC_PROLOGUE();
21263: 	uint32_t ea{};
21264: 	// mflr r12
21265: 	ctx.r12.u64 = ctx.lr;
21266: 	// stw r12,-8(r1)
21267: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
21268: 	// stwu r1,-96(r1)
21269: 	ea = -96 + ctx.r1.u32;
21270: 	REX_STORE_U32(ea, ctx.r1.u32);
21271: 	ctx.r1.u32 = ea;
21272: 	// lis r10,-32227
21273: 	ctx.r10.s64 = -2112028672;
21274: 	// li r11,0
21275: 	ctx.r11.s64 = 0;
21276: 	// addi r10,r10,18552
21277: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
21278: 	// addi r10,r10,4
21279: 	ctx.r10.s64 = ctx.r10.s64 + 4;
21280: loc_823CAA74:
21281: 	// lwz r9,0(r10)
21282: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
21283: 	// cmplw cr6,r3,r9
21284: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
21285: 	// blt cr6,0x823caad0
21286: 	if (ctx.cr6.lt) goto loc_823CAAD0;
21287: 	// addi r11,r11,1
21288: 	ctx.r11.s64 = ctx.r11.s64 + 1;
21289: 	// addi r10,r10,4
21290: 	ctx.r10.s64 = ctx.r10.s64 + 4;
21291: 	// cmplwi cr6,r11,16
21292: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
21293: 	// blt cr6,0x823caa74
21294: 	if (ctx.cr6.lt) goto loc_823CAA74;
21295: 	// li r7,0
21296: 	ctx.r7.s64 = 0;
21297: loc_823CAA94:
21298: 	// bl 0x823c8be8
21299: 	ctx.lr = 0x823CAA98;
21300: 	sub_823C8BE8(ctx, base);
21301: 	// addi r11,r7,-3
21302: 	ctx.r11.s64 = ctx.r7.s64 + -3;
21303: 	// mr r5,r3
21304: 	ctx.r5.u64 = ctx.r3.u64;
21305: 	// cmplwi cr6,r11,10
21306: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 10, ctx.xer);
21307: 	// bgt cr6,0x823cac68
21308: 	if (ctx.cr6.gt) goto loc_823CAC68;
21309: 	// lis r12,-32226
21310: 	ctx.r12.s64 = -2111963136;
21311: 	// addi r12,r12,-4912
21312: 	ctx.r12.s64 = ctx.r12.s64 + -4912;
21313: 	// lbzx r0,r12,r11
21314: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r11.u32);
21315: 	// rlwinm r0,r0,2,0,29
21316: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r0.u32 | (ctx.r0.u64 << 32), 2) & 0xFFFFFFFC;
21317: 	// lis r12,-32195
21318: 	ctx.r12.s64 = -2109931520;
21319: 	// nop 
21320: 	// addi r12,r12,-21808
21321: 	ctx.r12.s64 = ctx.r12.s64 + -21808;
21322: 	// add r12,r12,r0
21323: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
21324: 	// mtctr r12
21325: 	ctx.ctr.u64 = ctx.r12.u64;
21326: 	// bctr 
21327: 	switch (ctx.r11.u32) {
21328: 	case 0:
21329: 		goto loc_823CAAD8;
21330: 	case 1:
21331: 		goto loc_823CAB64;
21332: 	case 2:
21333: 		goto loc_823CAB24;
21334: 	case 3:
21335: 		goto loc_823CAC68;
21336: 	case 4:
21337: 		goto loc_823CABBC;
21338: 	case 5:
21339: 		goto loc_823CAC68;
21340: 	case 6:
21341: 		goto loc_823CABC8;
21342: 	case 7:
21343: 		goto loc_823CAC04;
21344: 	case 8:
21345: 		goto loc_823CABA4;
21346: 	case 9:
21347: 		goto loc_823CAC10;
21348: 	case 10:
21349: 		goto loc_823CAC28;
21350: 	default:
21351: 		__builtin_trap(); // Switch case out of range
21352: 	}
21353: loc_823CAAD0:
21354: 	// mr r7,r11
21355: 	ctx.r7.u64 = ctx.r11.u64;
21356: 	// b 0x823caa94
21357: 	goto loc_823CAA94;
21358: loc_823CAAD8:
21359: 	// lis r11,-32110
21360: 	ctx.r11.s64 = -2104360960;
21361: 	// lwz r11,-9872(r11)
21362: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
21363: 	// cmplwi cr6,r11,0
21364: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21365: 	// beq cr6,0x823cab04
21366: 	if (ctx.cr6.eq) goto loc_823CAB04;
21367: 	// lwz r3,4(r11)
21368: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21369: 	// cmplwi cr6,r3,0
21370: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21371: 	// beq cr6,0x823cab04
21372: 	if (ctx.cr6.eq) goto loc_823CAB04;
21373: 	// li r6,150
21374: 	ctx.r6.s64 = 150;
21375: 	// addi r4,r11,12
21376: 	ctx.r4.s64 = ctx.r11.s64 + 12;
21377: 	// bl 0x8246d8e8
21378: 	ctx.lr = 0x823CAB00;
21379: 	sub_8246D8E8(ctx, base);
21380: 	// b 0x823cab08
21381: 	goto loc_823CAB08;
21382: loc_823CAB04:
21383: 	// li r3,0
21384: 	ctx.r3.s64 = 0;
21385: loc_823CAB08:
21386: 	// cmplwi cr6,r3,0
21387: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21388: 	// beq cr6,0x823cab18
21389: 	if (ctx.cr6.eq) goto loc_823CAB18;
21390: 	// lhz r11,148(r3)
21391: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 148);
21392: 	// b 0x823cab1c
21393: 	goto loc_823CAB1C;
21394: loc_823CAB18:
21395: 	// li r11,0
21396: 	ctx.r11.s64 = 0;
21397: loc_823CAB1C:
21398: 	// clrlwi r3,r11,16
21399: 	ctx.r3.u64 = ctx.r11.u32 & 0xFFFF;
21400: 	// b 0x823cac6c
21401: 	goto loc_823CAC6C;
21402: loc_823CAB24:
21403: 	// lis r11,-32110
21404: 	ctx.r11.s64 = -2104360960;
21405: 	// lwz r11,-9876(r11)
21406: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
21407: 	// cmplwi cr6,r11,0
21408: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21409: 	// beq cr6,0x823cab50
21410: 	if (ctx.cr6.eq) goto loc_823CAB50;
21411: 	// lwz r3,4(r11)
21412: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21413: 	// cmplwi cr6,r3,0
21414: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21415: 	// beq cr6,0x823cab50
21416: 	if (ctx.cr6.eq) goto loc_823CAB50;
21417: 	// li r6,70
21418: 	ctx.r6.s64 = 70;
21419: 	// addi r4,r11,12
21420: 	ctx.r4.s64 = ctx.r11.s64 + 12;
21421: 	// bl 0x8246d8e8
21422: 	ctx.lr = 0x823CAB4C;
21423: 	sub_8246D8E8(ctx, base);
21424: 	// b 0x823cab54
21425: 	goto loc_823CAB54;
21426: loc_823CAB50:
21427: 	// li r3,0
21428: 	ctx.r3.s64 = 0;
21429: loc_823CAB54:
21430: 	// cmplwi cr6,r3,0
21431: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21432: 	// beq cr6,0x823cab18
21433: 	if (ctx.cr6.eq) goto loc_823CAB18;
21434: 	// lhz r11,68(r3)
21435: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 68);
21436: 	// b 0x823cab1c
21437: 	goto loc_823CAB1C;
21438: loc_823CAB64:
21439: 	// lis r11,-32110
21440: 	ctx.r11.s64 = -2104360960;
21441: 	// lwz r11,-9852(r11)
21442: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
21443: 	// cmplwi cr6,r11,0
21444: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21445: 	// beq cr6,0x823cab90
21446: 	if (ctx.cr6.eq) goto loc_823CAB90;
21447: 	// lwz r3,4(r11)
21448: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21449: 	// cmplwi cr6,r3,0
21450: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21451: 	// beq cr6,0x823cab90
21452: 	if (ctx.cr6.eq) goto loc_823CAB90;
21453: 	// li r6,78
21454: 	ctx.r6.s64 = 78;
21455: 	// addi r4,r11,12
21456: 	ctx.r4.s64 = ctx.r11.s64 + 12;
21457: 	// bl 0x8246d8e8
21458: 	ctx.lr = 0x823CAB8C;
21459: 	sub_8246D8E8(ctx, base);
21460: 	// b 0x823cab94
21461: 	goto loc_823CAB94;
21462: loc_823CAB90:
21463: 	// li r3,0
21464: 	ctx.r3.s64 = 0;
21465: loc_823CAB94:
21466: 	// cmplwi cr6,r3,0
21467: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21468: 	// beq cr6,0x823cab18
21469: 	if (ctx.cr6.eq) goto loc_823CAB18;
21470: 	// lhz r11,76(r3)
21471: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 76);
21472: 	// b 0x823cab1c
21473: 	goto loc_823CAB1C;
21474: loc_823CABA4:
21475: 	// mr r3,r5
21476: 	ctx.r3.u64 = ctx.r5.u64;
21477: 	// bl 0x8246e328
21478: 	ctx.lr = 0x823CABAC;
21479: 	sub_8246E328(ctx, base);
21480: loc_823CABAC:
21481: 	// cmplwi r3,0
21482: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21483: 	// beq 0x823cab18
21484: 	if (ctx.cr0.eq) goto loc_823CAB18;
21485: loc_823CABB4:
21486: 	// lhz r11,60(r3)
21487: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 60);
21488: 	// b 0x823cab1c
21489: 	goto loc_823CAB1C;
21490: loc_823CABBC:
21491: 	// mr r3,r5
21492: 	ctx.r3.u64 = ctx.r5.u64;
21493: 	// bl 0x8246e3b0
21494: 	ctx.lr = 0x823CABC4;
21495: 	sub_8246E3B0(ctx, base);
21496: 	// b 0x823cabac
21497: 	goto loc_823CABAC;
21498: loc_823CABC8:
21499: 	// lis r11,-32110
21500: 	ctx.r11.s64 = -2104360960;
21501: 	// lwz r11,-9856(r11)
21502: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
21503: 	// cmplwi cr6,r11,0
21504: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21505: 	// beq cr6,0x823cabf4
21506: 	if (ctx.cr6.eq) goto loc_823CABF4;
21507: 	// lwz r3,4(r11)
21508: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21509: 	// cmplwi cr6,r3,0
21510: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21511: 	// beq cr6,0x823cabf4
21512: 	if (ctx.cr6.eq) goto loc_823CABF4;
21513: 	// li r6,62
21514: 	ctx.r6.s64 = 62;
21515: 	// addi r4,r11,12
21516: 	ctx.r4.s64 = ctx.r11.s64 + 12;
21517: 	// bl 0x8246d8e8
21518: 	ctx.lr = 0x823CABF0;
21519: 	sub_8246D8E8(ctx, base);
21520: 	// b 0x823cabf8
21521: 	goto loc_823CABF8;
21522: loc_823CABF4:
21523: 	// li r3,0
21524: 	ctx.r3.s64 = 0;
21525: loc_823CABF8:
21526: 	// cmplwi cr6,r3,0
21527: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21528: 	// beq cr6,0x823cab18
21529: 	if (ctx.cr6.eq) goto loc_823CAB18;
21530: 	// b 0x823cabb4
21531: 	goto loc_823CABB4;
21532: loc_823CAC04:
21533: 	// mr r3,r5
21534: 	ctx.r3.u64 = ctx.r5.u64;
21535: 	// bl 0x8246ede0
21536: 	ctx.lr = 0x823CAC0C;
21537: 	sub_8246EDE0(ctx, base);
21538: 	// b 0x823cabac
21539: 	goto loc_823CABAC;
21540: loc_823CAC10:
21541: 	// mr r3,r5
21542: 	ctx.r3.u64 = ctx.r5.u64;
21543: 	// bl 0x8246e8e8
21544: 	ctx.lr = 0x823CAC18;
21545: 	sub_8246E8E8(ctx, base);
21546: 	// cmplwi r3,0
21547: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21548: 	// beq 0x823cab18
21549: 	if (ctx.cr0.eq) goto loc_823CAB18;
21550: 	// lhz r11,58(r3)
21551: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 58);
21552: 	// b 0x823cab1c
21553: 	goto loc_823CAB1C;
21554: loc_823CAC28:
21555: 	// lis r11,-32110
21556: 	ctx.r11.s64 = -2104360960;
21557: 	// lwz r11,-9820(r11)
21558: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
21559: 	// cmplwi cr6,r11,0
21560: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21561: 	// beq cr6,0x823cac54
21562: 	if (ctx.cr6.eq) goto loc_823CAC54;
21563: 	// lwz r3,4(r11)
21564: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21565: 	// cmplwi cr6,r3,0
21566: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21567: 	// beq cr6,0x823cac54
21568: 	if (ctx.cr6.eq) goto loc_823CAC54;
21569: 	// li r6,58
21570: 	ctx.r6.s64 = 58;
21571: 	// addi r4,r11,12
21572: 	ctx.r4.s64 = ctx.r11.s64 + 12;
21573: 	// bl 0x8246d8e8
21574: 	ctx.lr = 0x823CAC50;
21575: 	sub_8246D8E8(ctx, base);
21576: 	// b 0x823cac58
21577: 	goto loc_823CAC58;
21578: loc_823CAC54:
21579: 	// li r3,0
21580: 	ctx.r3.s64 = 0;
21581: loc_823CAC58:
21582: 	// cmplwi cr6,r3,0
21583: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
21584: 	// beq cr6,0x823cab18
21585: 	if (ctx.cr6.eq) goto loc_823CAB18;
21586: 	// lhz r11,56(r3)
21587: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 56);
21588: 	// b 0x823cab1c
21589: 	goto loc_823CAB1C;
21590: loc_823CAC68:
21591: 	// li r3,0
21592: 	ctx.r3.s64 = 0;
21593: loc_823CAC6C:
21594: 	// addi r1,r1,96
21595: 	ctx.r1.s64 = ctx.r1.s64 + 96;
21596: 	// lwz r12,-8(r1)
21597: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
21598: 	// mtlr r12
21599: 	ctx.lr = ctx.r12.u64;
21600: 	// blr 
21601: 	return;
21602: }

=== Candidate sub_823E4AB0 : harmonyrecomp_recomp.17.cpp:16693; score=0; hints= ===
16693: DEFINE_REX_FUNC(sub_823E4AB0) {
16694: 	REX_FUNC_PROLOGUE();
16695: 	PPCRegister temp{};
16696: 	uint32_t ea{};
16697: 	// mflr r12
16698: 	ctx.r12.u64 = ctx.lr;
16699: 	// bl 0x8275669c
16700: 	ctx.lr = 0x823E4AB8;
16701: 	__savegprlr_21(ctx, base);
16702: 	// stwu r1,-192(r1)
16703: 	ea = -192 + ctx.r1.u32;
16704: 	REX_STORE_U32(ea, ctx.r1.u32);
16705: 	ctx.r1.u32 = ea;
16706: 	// li r22,0
16707: 	ctx.r22.s64 = 0;
16708: 	// mr r23,r3
16709: 	ctx.r23.u64 = ctx.r3.u64;
16710: 	// mr r28,r4
16711: 	ctx.r28.u64 = ctx.r4.u64;
16712: 	// stb r22,0(r6)
16713: 	REX_STORE_U8(ctx.r6.u32 + 0, ctx.r22.u8);
16714: 	// mr r26,r5
16715: 	ctx.r26.u64 = ctx.r5.u64;
16716: 	// stb r22,0(r7)
16717: 	REX_STORE_U8(ctx.r7.u32 + 0, ctx.r22.u8);
16718: 	// mr r27,r6
16719: 	ctx.r27.u64 = ctx.r6.u64;
16720: 	// mr r25,r7
16721: 	ctx.r25.u64 = ctx.r7.u64;
16722: 	// cmplwi cr6,r3,0
16723: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16724: 	// mr r29,r22
16725: 	ctx.r29.u64 = ctx.r22.u64;
16726: 	// bne cr6,0x823e4af0
16727: 	if (!ctx.cr6.eq) goto loc_823E4AF0;
16728: 	// li r3,0
16729: 	ctx.r3.s64 = 0;
16730: 	// b 0x823e4e44
16731: 	goto loc_823E4E44;
16732: loc_823E4AF0:
16733: 	// lis r11,-32227
16734: 	ctx.r11.s64 = -2112028672;
16735: 	// mr r31,r22
16736: 	ctx.r31.u64 = ctx.r22.u64;
16737: 	// addi r21,r11,18552
16738: 	ctx.r21.s64 = ctx.r11.s64 + 18552;
16739: 	// addi r11,r21,4
16740: 	ctx.r11.s64 = ctx.r21.s64 + 4;
16741: loc_823E4B00:
16742: 	// lwz r10,0(r11)
16743: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
16744: 	// cmplw cr6,r23,r10
16745: 	ctx.cr6.compare<uint32_t>(ctx.r23.u32, ctx.r10.u32, ctx.xer);
16746: 	// blt cr6,0x823e4b20
16747: 	if (ctx.cr6.lt) goto loc_823E4B20;
16748: 	// addi r31,r31,1
16749: 	ctx.r31.s64 = ctx.r31.s64 + 1;
16750: 	// addi r11,r11,4
16751: 	ctx.r11.s64 = ctx.r11.s64 + 4;
16752: 	// cmplwi cr6,r31,16
16753: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 16, ctx.xer);
16754: 	// blt cr6,0x823e4b00
16755: 	if (ctx.cr6.lt) goto loc_823E4B00;
16756: 	// mr r31,r22
16757: 	ctx.r31.u64 = ctx.r22.u64;
16758: loc_823E4B20:
16759: 	// mr r3,r23
16760: 	ctx.r3.u64 = ctx.r23.u64;
16761: 	// bl 0x823c8be8
16762: 	ctx.lr = 0x823E4B28;
16763: 	sub_823C8BE8(ctx, base);
16764: 	// mr r30,r3
16765: 	ctx.r30.u64 = ctx.r3.u64;
16766: 	// li r24,1
16767: 	ctx.r24.s64 = 1;
16768: 	// cmpwi cr6,r31,3
16769: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 3, ctx.xer);
16770: 	// beq cr6,0x823e4d3c
16771: 	if (ctx.cr6.eq) goto loc_823E4D3C;
16772: 	// cmpwi cr6,r31,4
16773: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 4, ctx.xer);
16774: 	// beq cr6,0x823e4cb0
16775: 	if (ctx.cr6.eq) goto loc_823E4CB0;
16776: 	// cmpwi cr6,r31,5
16777: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 5, ctx.xer);
16778: 	// beq cr6,0x823e4c8c
16779: 	if (ctx.cr6.eq) goto loc_823E4C8C;
16780: 	// cmpwi cr6,r31,6
16781: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 6, ctx.xer);
16782: 	// beq cr6,0x823e4c44
16783: 	if (ctx.cr6.eq) goto loc_823E4C44;
16784: 	// cmpwi cr6,r31,8
16785: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 8, ctx.xer);
16786: 	// ble cr6,0x823e4df0
16787: 	if (!ctx.cr6.gt) goto loc_823E4DF0;
16788: 	// cmpwi cr6,r31,11
16789: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 11, ctx.xer);
16790: 	// ble cr6,0x823e4c8c
16791: 	if (!ctx.cr6.gt) goto loc_823E4C8C;
16792: 	// cmpwi cr6,r31,13
16793: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 13, ctx.xer);
16794: 	// bne cr6,0x823e4df0
16795: 	if (!ctx.cr6.eq) goto loc_823E4DF0;
16796: 	// bl 0x8246ef98
16797: 	ctx.lr = 0x823E4B6C;
16798: 	sub_8246EF98(ctx, base);
16799: 	// cmplwi cr6,r3,1
16800: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 1, ctx.xer);
16801: 	// blt cr6,0x823e4bb4
16802: 	if (ctx.cr6.lt) goto loc_823E4BB4;
16803: 	// beq cr6,0x823e4b9c
16804: 	if (ctx.cr6.eq) goto loc_823E4B9C;
16805: 	// cmplwi cr6,r3,3
16806: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 3, ctx.xer);
16807: 	// bge cr6,0x823e4bc8
16808: 	if (!ctx.cr6.lt) goto loc_823E4BC8;
16809: 	// mr r3,r30
16810: 	ctx.r3.u64 = ctx.r30.u64;
16811: 	// bl 0x8246f000
16812: 	ctx.lr = 0x823E4B88;
16813: 	sub_8246F000(ctx, base);
16814: 	// extsh r11,r3
16815: 	ctx.r11.s64 = ctx.r3.s16;
16816: 	// stb r24,0(r25)
16817: 	REX_STORE_U8(ctx.r25.u32 + 0, ctx.r24.u8);
16818: 	// stw r11,0(r28)
16819: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r11.u32);
16820: 	// stw r11,0(r26)
16821: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r11.u32);
16822: 	// b 0x823e4bc4
16823: 	goto loc_823E4BC4;
16824: loc_823E4B9C:
16825: 	// mr r3,r30
16826: 	ctx.r3.u64 = ctx.r30.u64;
16827: 	// bl 0x8246f000
16828: 	ctx.lr = 0x823E4BA4;
16829: 	sub_8246F000(ctx, base);
16830: 	// extsh r11,r3
16831: 	ctx.r11.s64 = ctx.r3.s16;
16832: 	// stb r24,0(r25)
16833: 	REX_STORE_U8(ctx.r25.u32 + 0, ctx.r24.u8);
16834: 	// stw r11,0(r26)
16835: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r11.u32);
16836: 	// b 0x823e4bc8
16837: 	goto loc_823E4BC8;
16838: loc_823E4BB4:
16839: 	// mr r3,r30
16840: 	ctx.r3.u64 = ctx.r30.u64;
16841: 	// bl 0x8246f000
16842: 	ctx.lr = 0x823E4BBC;
16843: 	sub_8246F000(ctx, base);
16844: 	// extsh r11,r3
16845: 	ctx.r11.s64 = ctx.r3.s16;
16846: 	// stw r11,0(r28)
16847: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r11.u32);
16848: loc_823E4BC4:
16849: 	// stb r24,0(r27)
16850: 	REX_STORE_U8(ctx.r27.u32 + 0, ctx.r24.u8);
16851: loc_823E4BC8:
16852: 	// lis r11,-32110
16853: 	ctx.r11.s64 = -2104360960;
16854: 	// lwz r11,-9820(r11)
16855: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
16856: 	// cmplwi cr6,r11,0
16857: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16858: 	// beq cr6,0x823e4bf8
16859: 	if (ctx.cr6.eq) goto loc_823E4BF8;
16860: 	// lwz r3,4(r11)
16861: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
16862: 	// cmplwi cr6,r3,0
16863: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16864: 	// beq cr6,0x823e4bf8
16865: 	if (ctx.cr6.eq) goto loc_823E4BF8;
16866: 	// li r6,58
16867: 	ctx.r6.s64 = 58;
16868: 	// mr r5,r30
16869: 	ctx.r5.u64 = ctx.r30.u64;
16870: 	// addi r4,r11,12
16871: 	ctx.r4.s64 = ctx.r11.s64 + 12;
16872: 	// bl 0x8246d8e8
16873: 	ctx.lr = 0x823E4BF4;
16874: 	sub_8246D8E8(ctx, base);
16875: 	// b 0x823e4bfc
16876: 	goto loc_823E4BFC;
16877: loc_823E4BF8:
16878: 	// mr r3,r22
16879: 	ctx.r3.u64 = ctx.r22.u64;
16880: loc_823E4BFC:
16881: 	// lis r11,-32240
16882: 	ctx.r11.s64 = -2112880640;
16883: 	// cmplwi cr6,r3,0
16884: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16885: 	// lfs f13,12484(r11)
16886: 	ctx.fpscr.disableFlushMode();
16887: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12484);
16888: 	ctx.f13.f64 = double(temp.f32);
16889: 	// beq cr6,0x823e4c28
16890: 	if (ctx.cr6.eq) goto loc_823E4C28;
16891: 	// lhz r11,20(r3)
16892: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 20);
16893: 	// extsw r11,r11
16894: 	ctx.r11.s64 = ctx.r11.s32;
16895: 	// std r11,80(r1)
16896: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
16897: 	// lfd f0,80(r1)
16898: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
16899: 	// fcfid f0,f0
16900: 	ctx.f0.f64 = double(ctx.f0.s64);
16901: 	// frsp f0,f0
16902: 	ctx.f0.f64 = double(float(ctx.f0.f64));
16903: 	// b 0x823e4c2c
16904: 	goto loc_823E4C2C;
16905: loc_823E4C28:
16906: 	// fmr f0,f13
16907: 	ctx.fpscr.disableFlushMode();
16908: 	ctx.f0.f64 = ctx.f13.f64;
16909: loc_823E4C2C:
16910: 	// fcmpu cr6,f0,f13
16911: 	ctx.fpscr.disableFlushMode();
16912: 	ctx.cr6.compare(ctx.f0.f64, ctx.f13.f64);
16913: 	// ble cr6,0x823e4c3c
16914: 	if (!ctx.cr6.gt) goto loc_823E4C3C;
16915: 	// li r29,4
16916: 	ctx.r29.s64 = 4;
16917: 	// b 0x823e4df0
16918: 	goto loc_823E4DF0;
16919: loc_823E4C3C:
16920: 	// li r29,3
16921: 	ctx.r29.s64 = 3;
16922: 	// b 0x823e4df0
16923: 	goto loc_823E4DF0;
16924: loc_823E4C44:
16925: 	// lis r11,-18839
16926: 	ctx.r11.s64 = -1234632704;
16927: 	// mr r5,r26
16928: 	ctx.r5.u64 = ctx.r26.u64;
16929: 	// ori r31,r11,64814
16930: 	ctx.r31.u64 = ctx.r11.u64 | 64814;
16931: 	// mr r4,r28
16932: 	ctx.r4.u64 = ctx.r28.u64;
16933: 	// stw r31,0(r26)
16934: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r31.u32);
16935: 	// mr r3,r23
16936: 	ctx.r3.u64 = ctx.r23.u64;
16937: 	// stw r31,0(r28)
16938: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r31.u32);
16939: 	// bl 0x823e4e58
16940: 	ctx.lr = 0x823E4C64;
16941: 	sub_823E4E58(ctx, base);
16942: 	// lwz r11,0(r28)
16943: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
16944: 	// lwz r10,0(r26)
16945: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
16946: 	// subf r11,r11,r31
16947: 	ctx.r11.u64 = ctx.r31.u64 - ctx.r11.u64;
16948: 	// subf r10,r10,r31
16949: 	ctx.r10.u64 = ctx.r31.u64 - ctx.r10.u64;
16950: 	// addic r9,r11,-1
16951: 	ctx.xer.ca = ctx.r11.u32 > 0;
16952: 	ctx.r9.s64 = ctx.r11.s64 + -1;
16953: 	// subfe r11,r9,r11
16954: 	temp.u8 = (~ctx.r9.u32 + ctx.r11.u32 < ~ctx.r9.u32) | (~ctx.r9.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
16955: 	ctx.r11.u64 = ~ctx.r9.u64 + ctx.r11.u64 + ctx.xer.ca;
16956: 	ctx.xer.ca = temp.u8;
16957: 	// addic r9,r10,-1
16958: 	ctx.xer.ca = ctx.r10.u32 > 0;
16959: 	ctx.r9.s64 = ctx.r10.s64 + -1;
16960: 	// stb r11,0(r27)
16961: 	REX_STORE_U8(ctx.r27.u32 + 0, ctx.r11.u8);
16962: 	// subfe r11,r9,r10
16963: 	temp.u8 = (~ctx.r9.u32 + ctx.r10.u32 < ~ctx.r9.u32) | (~ctx.r9.u32 + ctx.r10.u32 + ctx.xer.ca < ctx.xer.ca);
16964: 	ctx.r11.u64 = ~ctx.r9.u64 + ctx.r10.u64 + ctx.xer.ca;
16965: 	ctx.xer.ca = temp.u8;
16966: 	// b 0x823e4de8
16967: 	goto loc_823E4DE8;
16968: loc_823E4C8C:
16969: 	// bl 0x82223348
16970: 	ctx.lr = 0x823E4C90;
16971: 	sub_82223348(ctx, base);
16972: 	// mr r5,r30
16973: 	ctx.r5.u64 = ctx.r30.u64;
16974: 	// mr r4,r31
16975: 	ctx.r4.u64 = ctx.r31.u64;
16976: 	// lbz r3,4033(r3)
16977: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16978: 	// bl 0x823ca6d8
16979: 	ctx.lr = 0x823E4CA0;
16980: 	sub_823CA6D8(ctx, base);
16981: 	// stw r3,0(r28)
16982: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r3.u32);
16983: 	// mr r29,r24
16984: 	ctx.r29.u64 = ctx.r24.u64;
16985: 	// stb r24,0(r27)
16986: 	REX_STORE_U8(ctx.r27.u32 + 0, ctx.r24.u8);
16987: 	// b 0x823e4df0
16988: 	goto loc_823E4DF0;
16989: loc_823E4CB0:
16990: 	// lis r31,-32110
16991: 	ctx.r31.s64 = -2104360960;
16992: 	// lwz r11,-9852(r31)
16993: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
16994: 	// cmplwi cr6,r11,0
16995: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16996: 	// beq cr6,0x823e4ce4
16997: 	if (ctx.cr6.eq) goto loc_823E4CE4;
16998: 	// lwz r3,4(r11)
16999: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17000: 	// cmplwi cr6,r3,0
17001: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17002: 	// beq cr6,0x823e4ce4
17003: 	if (ctx.cr6.eq) goto loc_823E4CE4;
17004: 	// li r6,78
17005: 	ctx.r6.s64 = 78;
17006: 	// mr r5,r30
17007: 	ctx.r5.u64 = ctx.r30.u64;
17008: 	// addi r4,r11,12
17009: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17010: 	// bl 0x8246d8e8
17011: 	ctx.lr = 0x823E4CDC;
17012: 	sub_8246D8E8(ctx, base);
17013: 	// lwz r11,-9852(r31)
17014: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
17015: 	// b 0x823e4ce8
17016: 	goto loc_823E4CE8;
17017: loc_823E4CE4:
17018: 	// mr r3,r22
17019: 	ctx.r3.u64 = ctx.r22.u64;
17020: loc_823E4CE8:
17021: 	// cmplwi cr6,r3,0
17022: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17023: 	// beq cr6,0x823e4cf8
17024: 	if (ctx.cr6.eq) goto loc_823E4CF8;
17025: 	// lha r10,56(r3)
17026: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 56));
17027: 	// b 0x823e4cfc
17028: 	goto loc_823E4CFC;
17029: loc_823E4CF8:
17030: 	// mr r10,r22
17031: 	ctx.r10.u64 = ctx.r22.u64;
17032: loc_823E4CFC:
17033: 	// stw r10,0(r28)
17034: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r10.u32);
17035: 	// cmplwi cr6,r11,0
17036: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17037: 	// beq cr6,0x823e4d28
17038: 	if (ctx.cr6.eq) goto loc_823E4D28;
17039: 	// lwz r3,4(r11)
17040: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17041: 	// cmplwi cr6,r3,0
17042: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17043: 	// beq cr6,0x823e4d28
17044: 	if (ctx.cr6.eq) goto loc_823E4D28;
17045: 	// li r6,78
17046: 	ctx.r6.s64 = 78;
17047: 	// mr r5,r30
17048: 	ctx.r5.u64 = ctx.r30.u64;
17049: 	// addi r4,r11,12
17050: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17051: 	// bl 0x8246d8e8
17052: 	ctx.lr = 0x823E4D24;
17053: 	sub_8246D8E8(ctx, base);
17054: 	// b 0x823e4d2c
17055: 	goto loc_823E4D2C;
17056: loc_823E4D28:
17057: 	// mr r3,r22
17058: 	ctx.r3.u64 = ctx.r22.u64;
17059: loc_823E4D2C:
17060: 	// cmplwi cr6,r3,0
17061: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17062: 	// beq cr6,0x823e4dc8
17063: 	if (ctx.cr6.eq) goto loc_823E4DC8;
17064: 	// lha r11,58(r3)
17065: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 58));
17066: 	// b 0x823e4dcc
17067: 	goto loc_823E4DCC;
17068: loc_823E4D3C:
17069: 	// lis r31,-32110
17070: 	ctx.r31.s64 = -2104360960;
17071: 	// lwz r11,-9872(r31)
17072: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
17073: 	// cmplwi cr6,r11,0
17074: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17075: 	// beq cr6,0x823e4d70
17076: 	if (ctx.cr6.eq) goto loc_823E4D70;
17077: 	// lwz r3,4(r11)
17078: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17079: 	// cmplwi cr6,r3,0
17080: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17081: 	// beq cr6,0x823e4d70
17082: 	if (ctx.cr6.eq) goto loc_823E4D70;
17083: 	// li r6,150
17084: 	ctx.r6.s64 = 150;
17085: 	// mr r5,r30
17086: 	ctx.r5.u64 = ctx.r30.u64;
17087: 	// addi r4,r11,12
17088: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17089: 	// bl 0x8246d8e8
17090: 	ctx.lr = 0x823E4D68;
17091: 	sub_8246D8E8(ctx, base);
17092: 	// lwz r11,-9872(r31)
17093: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
17094: 	// b 0x823e4d74
17095: 	goto loc_823E4D74;
17096: loc_823E4D70:
17097: 	// mr r3,r22
17098: 	ctx.r3.u64 = ctx.r22.u64;
17099: loc_823E4D74:
17100: 	// cmplwi cr6,r3,0
17101: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17102: 	// beq cr6,0x823e4d84
17103: 	if (ctx.cr6.eq) goto loc_823E4D84;
17104: 	// lha r10,24(r3)
17105: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 24));
17106: 	// b 0x823e4d88
17107: 	goto loc_823E4D88;
17108: loc_823E4D84:
17109: 	// mr r10,r22
17110: 	ctx.r10.u64 = ctx.r22.u64;
17111: loc_823E4D88:
17112: 	// stw r10,0(r28)
17113: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r10.u32);
17114: 	// cmplwi cr6,r11,0
17115: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17116: 	// beq cr6,0x823e4db4
17117: 	if (ctx.cr6.eq) goto loc_823E4DB4;
17118: 	// lwz r3,4(r11)
17119: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17120: 	// cmplwi cr6,r3,0
17121: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17122: 	// beq cr6,0x823e4db4
17123: 	if (ctx.cr6.eq) goto loc_823E4DB4;
17124: 	// li r6,150
17125: 	ctx.r6.s64 = 150;
17126: 	// mr r5,r30
17127: 	ctx.r5.u64 = ctx.r30.u64;
17128: 	// addi r4,r11,12
17129: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17130: 	// bl 0x8246d8e8
17131: 	ctx.lr = 0x823E4DB0;
17132: 	sub_8246D8E8(ctx, base);
17133: 	// b 0x823e4db8
17134: 	goto loc_823E4DB8;
17135: loc_823E4DB4:
17136: 	// mr r3,r22
17137: 	ctx.r3.u64 = ctx.r22.u64;
17138: loc_823E4DB8:
17139: 	// cmplwi cr6,r3,0
17140: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17141: 	// beq cr6,0x823e4dc8
17142: 	if (ctx.cr6.eq) goto loc_823E4DC8;
17143: 	// lha r11,26(r3)
17144: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 26));
17145: 	// b 0x823e4dcc
17146: 	goto loc_823E4DCC;
17147: loc_823E4DC8:
17148: 	// mr r11,r22
17149: 	ctx.r11.u64 = ctx.r22.u64;
17150: loc_823E4DCC:
17151: 	// stw r11,0(r26)
17152: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r11.u32);
17153: 	// lwz r10,0(r28)
17154: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
17155: 	// addic r9,r10,-1
17156: 	ctx.xer.ca = ctx.r10.u32 > 0;
17157: 	ctx.r9.s64 = ctx.r10.s64 + -1;
17158: 	// subfe r10,r9,r10
17159: 	temp.u8 = (~ctx.r9.u32 + ctx.r10.u32 < ~ctx.r9.u32) | (~ctx.r9.u32 + ctx.r10.u32 + ctx.xer.ca < ctx.xer.ca);
17160: 	ctx.r10.u64 = ~ctx.r9.u64 + ctx.r10.u64 + ctx.xer.ca;
17161: 	ctx.xer.ca = temp.u8;
17162: 	// addic r9,r11,-1
17163: 	ctx.xer.ca = ctx.r11.u32 > 0;
17164: 	ctx.r9.s64 = ctx.r11.s64 + -1;
17165: 	// stb r10,0(r27)
17166: 	REX_STORE_U8(ctx.r27.u32 + 0, ctx.r10.u8);
17167: 	// subfe r11,r9,r11
17168: 	temp.u8 = (~ctx.r9.u32 + ctx.r11.u32 < ~ctx.r9.u32) | (~ctx.r9.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
17169: 	ctx.r11.u64 = ~ctx.r9.u64 + ctx.r11.u64 + ctx.xer.ca;
17170: 	ctx.xer.ca = temp.u8;
17171: loc_823E4DE8:
17172: 	// li r29,2
17173: 	ctx.r29.s64 = 2;
17174: 	// stb r11,0(r25)
17175: 	REX_STORE_U8(ctx.r25.u32 + 0, ctx.r11.u8);
17176: loc_823E4DF0:
17177: 	// mr r11,r22
17178: 	ctx.r11.u64 = ctx.r22.u64;
17179: 	// addi r10,r21,4
17180: 	ctx.r10.s64 = ctx.r21.s64 + 4;
17181: loc_823E4DF8:
17182: 	// lwz r9,0(r10)
17183: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
17184: 	// cmplw cr6,r23,r9
17185: 	ctx.cr6.compare<uint32_t>(ctx.r23.u32, ctx.r9.u32, ctx.xer);
17186: 	// blt cr6,0x823e4e4c
17187: 	if (ctx.cr6.lt) goto loc_823E4E4C;
17188: 	// addi r11,r11,1
17189: 	ctx.r11.s64 = ctx.r11.s64 + 1;
17190: 	// addi r10,r10,4
17191: 	ctx.r10.s64 = ctx.r10.s64 + 4;
17192: 	// cmplwi cr6,r11,16
17193: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
17194: 	// blt cr6,0x823e4df8
17195: 	if (ctx.cr6.lt) goto loc_823E4DF8;
17196: 	// mr r7,r22
17197: 	ctx.r7.u64 = ctx.r22.u64;
17198: loc_823E4E18:
17199: 	// mr r3,r23
17200: 	ctx.r3.u64 = ctx.r23.u64;
17201: 	// bl 0x823c8be8
17202: 	ctx.lr = 0x823E4E20;
17203: 	sub_823C8BE8(ctx, base);
17204: 	// mr r4,r3
17205: 	ctx.r4.u64 = ctx.r3.u64;
17206: 	// mr r3,r7
17207: 	ctx.r3.u64 = ctx.r7.u64;
17208: 	// bl 0x823ca298
17209: 	ctx.lr = 0x823E4E2C;
17210: 	sub_823CA298(ctx, base);
17211: 	// clrlwi. r11,r3,16
17212: 	ctx.r11.u64 = ctx.r3.u32 & 0xFFFF;
17213: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
17214: 	// beq 0x823e4e40
17215: 	if (ctx.cr0.eq) goto loc_823E4E40;
17216: 	// stw r11,0(r26)
17217: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r11.u32);
17218: 	// mr r29,r24
17219: 	ctx.r29.u64 = ctx.r24.u64;
17220: 	// stb r24,0(r25)
17221: 	REX_STORE_U8(ctx.r25.u32 + 0, ctx.r24.u8);
17222: loc_823E4E40:
17223: 	// mr r3,r29
17224: 	ctx.r3.u64 = ctx.r29.u64;
17225: loc_823E4E44:
17226: 	// addi r1,r1,192
17227: 	ctx.r1.s64 = ctx.r1.s64 + 192;
17228: 	// b 0x827566ec
17229: 	__restgprlr_21(ctx, base);
17230: 	return;
17231: loc_823E4E4C:
17232: 	// mr r7,r11
17233: 	ctx.r7.u64 = ctx.r11.u64;
17234: 	// b 0x823e4e18
17235: 	goto loc_823E4E18;
17236: }

=== Candidate sub_823FD200 : harmonyrecomp_recomp.18.cpp:3; score=0; hints= ===
3: DEFINE_REX_FUNC(sub_823FD200) {
4: 	REX_FUNC_PROLOGUE();
5: 	uint32_t ea{};
6: 	// mflr r12
7: 	ctx.r12.u64 = ctx.lr;
8: 	// bl 0x827566bc
9: 	ctx.lr = 0x823FD208;
10: 	__savegprlr_29(ctx, base);
11: 	// stwu r1,-112(r1)
12: 	ea = -112 + ctx.r1.u32;
13: 	REX_STORE_U32(ea, ctx.r1.u32);
14: 	ctx.r1.u32 = ea;
15: 	// li r11,7
16: 	ctx.r11.s64 = 7;
17: 	// mr r29,r4
18: 	ctx.r29.u64 = ctx.r4.u64;
19: 	// addi r10,r4,-4
20: 	ctx.r10.s64 = ctx.r4.s64 + -4;
21: 	// li r9,0
22: 	ctx.r9.s64 = 0;
23: 	// mtctr r11
24: 	ctx.ctr.u64 = ctx.r11.u64;
25: loc_823FD220:
26: 	// stwu r9,4(r10)
27: 	ea = 4 + ctx.r10.u32;
28: 	REX_STORE_U32(ea, ctx.r9.u32);
29: 	ctx.r10.u32 = ea;
30: 	// bdnz 0x823fd220
31: 	--ctx.ctr.u64;
32: 	if (ctx.ctr.u32 != 0) goto loc_823FD220;
33: 	// lwz r11,260(r3)
34: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 260);
35: 	// lwz r10,256(r3)
36: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 256);
37: 	// subf r11,r10,r11
38: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
39: 	// srawi. r11,r11,2
40: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
41: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
42: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
43: 	// beq 0x823fe0c4
44: 	if (ctx.cr0.eq) goto loc_823FE0C4;
45: 	// lwz r11,208(r3)
46: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 208);
47: 	// lis r9,-32227
48: 	ctx.r9.s64 = -2112028672;
49: 	// rotlwi r8,r10,0
50: 	ctx.r8.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
51: 	// addi r7,r11,53
52: 	ctx.r7.s64 = ctx.r11.s64 + 53;
53: 	// addi r11,r9,18552
54: 	ctx.r11.s64 = ctx.r9.s64 + 18552;
55: 	// rlwinm r9,r7,2,0,29
56: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r7.u32 | (ctx.r7.u64 << 32), 2) & 0xFFFFFFFC;
57: 	// li r10,0
58: 	ctx.r10.s64 = 0;
59: 	// addi r11,r11,4
60: 	ctx.r11.s64 = ctx.r11.s64 + 4;
61: 	// lwzx r9,r9,r3
62: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r3.u32);
63: 	// rlwinm r9,r9,2,0,29
64: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 2) & 0xFFFFFFFC;
65: 	// lwzx r3,r9,r8
66: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r8.u32);
67: loc_823FD268:
68: 	// lwz r9,0(r11)
69: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
70: 	// cmplw cr6,r3,r9
71: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
72: 	// blt cr6,0x823fd2c4
73: 	if (ctx.cr6.lt) goto loc_823FD2C4;
74: 	// addi r10,r10,1
75: 	ctx.r10.s64 = ctx.r10.s64 + 1;
76: 	// addi r11,r11,4
77: 	ctx.r11.s64 = ctx.r11.s64 + 4;
78: 	// cmplwi cr6,r10,16
79: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 16, ctx.xer);
80: 	// blt cr6,0x823fd268
81: 	if (ctx.cr6.lt) goto loc_823FD268;
82: 	// li r7,0
83: 	ctx.r7.s64 = 0;
84: loc_823FD288:
85: 	// bl 0x823c8be8
86: 	ctx.lr = 0x823FD28C;
87: 	sub_823C8BE8(ctx, base);
88: 	// addi r11,r7,-3
89: 	ctx.r11.s64 = ctx.r7.s64 + -3;
90: 	// mr r30,r3
91: 	ctx.r30.u64 = ctx.r3.u64;
92: 	// cmplwi cr6,r11,10
93: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 10, ctx.xer);
94: 	// bgt cr6,0x823fe0c4
95: 	if (ctx.cr6.gt) goto loc_823FE0C4;
96: 	// lis r12,-32226
97: 	ctx.r12.s64 = -2111963136;
98: 	// rlwinm r0,r11,1,0,30
99: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 1) & 0xFFFFFFFE;
100: 	// addi r12,r12,-4704
101: 	ctx.r12.s64 = ctx.r12.s64 + -4704;
102: 	// lhzx r0,r12,r0
103: 	ctx.r0.u64 = REX_LOAD_U16(ctx.r12.u32 + ctx.r0.u32);
104: 	// lis r12,-32192
105: 	ctx.r12.s64 = -2109734912;
106: 	// addi r12,r12,-11580
107: 	ctx.r12.s64 = ctx.r12.s64 + -11580;
108: 	// nop 
109: 	// add r12,r12,r0
110: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
111: 	// mtctr r12
112: 	ctx.ctr.u64 = ctx.r12.u64;
113: 	// bctr 
114: 	switch (ctx.r11.u32) {
115: 	case 0:
116: 		goto loc_823FD2CC;
117: 	case 1:
118: 		goto loc_823FD458;
119: 	case 2:
120: 		goto loc_823FD658;
121: 	case 3:
122: 		goto loc_823FD674;
123: 	case 4:
124: 		goto loc_823FD8E8;
125: 	case 5:
126: 		goto loc_823FD9E4;
127: 	case 6:
128: 		goto loc_823FDBBC;
129: 	case 7:
130: 		goto loc_823FDD78;
131: 	case 8:
132: 		goto loc_823FDE68;
133: 	case 9:
134: 		goto loc_823FE0C4;
135: 	case 10:
136: 		goto loc_823FDF58;
137: 	default:
138: 		__builtin_trap(); // Switch case out of range
139: 	}
140: loc_823FD2C4:
141: 	// mr r7,r10
142: 	ctx.r7.u64 = ctx.r10.u64;
143: 	// b 0x823fd288
144: 	goto loc_823FD288;
145: loc_823FD2CC:
146: 	// mr r3,r30
147: 	ctx.r3.u64 = ctx.r30.u64;
148: 	// bl 0x8246c840
149: 	ctx.lr = 0x823FD2D4;
150: 	sub_8246C840(ctx, base);
151: 	// mr r11,r3
152: 	ctx.r11.u64 = ctx.r3.u64;
153: 	// mr r3,r30
154: 	ctx.r3.u64 = ctx.r30.u64;
155: 	// srawi r10,r11,31
156: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x7FFFFFFF) != 0);
157: 	ctx.r10.s64 = ctx.r11.s32 >> 31;
158: 	// xor r11,r11,r10
159: 	ctx.r11.u64 = ctx.r11.u64 ^ ctx.r10.u64;
160: 	// subf r11,r10,r11
161: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
162: 	// stw r11,0(r29)
163: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r11.u32);
164: 	// bl 0x8246c8a8
165: 	ctx.lr = 0x823FD2F0;
166: 	sub_8246C8A8(ctx, base);
167: 	// lis r31,-32110
168: 	ctx.r31.s64 = -2104360960;
169: 	// stw r3,4(r29)
170: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r3.u32);
171: 	// lwz r11,-9872(r31)
172: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
173: 	// cmplwi cr6,r11,0
174: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
175: 	// beq cr6,0x823fd328
176: 	if (ctx.cr6.eq) goto loc_823FD328;
177: 	// lwz r3,4(r11)
178: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
179: 	// cmplwi cr6,r3,0
180: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
181: 	// beq cr6,0x823fd328
182: 	if (ctx.cr6.eq) goto loc_823FD328;
183: 	// li r6,150
184: 	ctx.r6.s64 = 150;
185: 	// mr r5,r30
186: 	ctx.r5.u64 = ctx.r30.u64;
187: 	// addi r4,r11,12
188: 	ctx.r4.s64 = ctx.r11.s64 + 12;
189: 	// bl 0x8246d8e8
190: 	ctx.lr = 0x823FD320;
191: 	sub_8246D8E8(ctx, base);
192: 	// lwz r11,-9872(r31)
193: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
194: 	// b 0x823fd32c
195: 	goto loc_823FD32C;
196: loc_823FD328:
197: 	// li r3,0
198: 	ctx.r3.s64 = 0;
199: loc_823FD32C:
200: 	// cmplwi cr6,r3,0
201: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
202: 	// beq cr6,0x823fd33c
203: 	if (ctx.cr6.eq) goto loc_823FD33C;
204: 	// lha r10,14(r3)
205: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 14));
206: 	// b 0x823fd340
207: 	goto loc_823FD340;
208: loc_823FD33C:
209: 	// li r10,0
210: 	ctx.r10.s64 = 0;
211: loc_823FD340:
212: 	// stw r10,8(r29)
213: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r10.u32);
214: 	// cmplwi cr6,r11,0
215: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
216: 	// beq cr6,0x823fd370
217: 	if (ctx.cr6.eq) goto loc_823FD370;
218: 	// lwz r3,4(r11)
219: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
220: 	// cmplwi cr6,r3,0
221: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
222: 	// beq cr6,0x823fd370
223: 	if (ctx.cr6.eq) goto loc_823FD370;
224: 	// li r6,150
225: 	ctx.r6.s64 = 150;
226: 	// mr r5,r30
227: 	ctx.r5.u64 = ctx.r30.u64;
228: 	// addi r4,r11,12
229: 	ctx.r4.s64 = ctx.r11.s64 + 12;
230: 	// bl 0x8246d8e8
231: 	ctx.lr = 0x823FD368;
232: 	sub_8246D8E8(ctx, base);
233: 	// lwz r11,-9872(r31)
234: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
235: 	// b 0x823fd374
236: 	goto loc_823FD374;
237: loc_823FD370:
238: 	// li r3,0
239: 	ctx.r3.s64 = 0;
240: loc_823FD374:
241: 	// cmplwi cr6,r3,0
242: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
243: 	// beq cr6,0x823fd384
244: 	if (ctx.cr6.eq) goto loc_823FD384;
245: 	// lha r10,18(r3)
246: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 18));
247: 	// b 0x823fd388
248: 	goto loc_823FD388;
249: loc_823FD384:
250: 	// li r10,0
251: 	ctx.r10.s64 = 0;
252: loc_823FD388:
253: 	// stw r10,12(r29)
254: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r10.u32);
255: 	// cmplwi cr6,r11,0
256: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
257: 	// beq cr6,0x823fd3b8
258: 	if (ctx.cr6.eq) goto loc_823FD3B8;
259: 	// lwz r3,4(r11)
260: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
261: 	// cmplwi cr6,r3,0
262: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
263: 	// beq cr6,0x823fd3b8
264: 	if (ctx.cr6.eq) goto loc_823FD3B8;
265: 	// li r6,150
266: 	ctx.r6.s64 = 150;
267: 	// mr r5,r30
268: 	ctx.r5.u64 = ctx.r30.u64;
269: 	// addi r4,r11,12
270: 	ctx.r4.s64 = ctx.r11.s64 + 12;
271: 	// bl 0x8246d8e8
272: 	ctx.lr = 0x823FD3B0;
273: 	sub_8246D8E8(ctx, base);
274: 	// lwz r11,-9872(r31)
275: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
276: 	// b 0x823fd3bc
277: 	goto loc_823FD3BC;
278: loc_823FD3B8:
279: 	// li r3,0
280: 	ctx.r3.s64 = 0;
281: loc_823FD3BC:
282: 	// cmplwi cr6,r3,0
283: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
284: 	// beq cr6,0x823fd3cc
285: 	if (ctx.cr6.eq) goto loc_823FD3CC;
286: 	// lha r10,16(r3)
287: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 16));
288: 	// b 0x823fd3d0
289: 	goto loc_823FD3D0;
290: loc_823FD3CC:
291: 	// li r10,0
292: 	ctx.r10.s64 = 0;
293: loc_823FD3D0:
294: 	// stw r10,16(r29)
295: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r10.u32);
296: 	// cmplwi cr6,r11,0
297: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
298: 	// beq cr6,0x823fd400
299: 	if (ctx.cr6.eq) goto loc_823FD400;
300: 	// lwz r3,4(r11)
301: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
302: 	// cmplwi cr6,r3,0
303: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
304: 	// beq cr6,0x823fd400
305: 	if (ctx.cr6.eq) goto loc_823FD400;
306: 	// li r6,150
307: 	ctx.r6.s64 = 150;
308: 	// mr r5,r30
309: 	ctx.r5.u64 = ctx.r30.u64;
310: 	// addi r4,r11,12
311: 	ctx.r4.s64 = ctx.r11.s64 + 12;
312: 	// bl 0x8246d8e8
313: 	ctx.lr = 0x823FD3F8;
314: 	sub_8246D8E8(ctx, base);
315: 	// lwz r11,-9872(r31)
316: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
317: 	// b 0x823fd404
318: 	goto loc_823FD404;
319: loc_823FD400:
320: 	// li r3,0
321: 	ctx.r3.s64 = 0;
322: loc_823FD404:
323: 	// cmplwi cr6,r3,0
324: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
325: 	// beq cr6,0x823fd414
326: 	if (ctx.cr6.eq) goto loc_823FD414;
327: 	// lha r10,20(r3)
328: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 20));
329: 	// b 0x823fd418
330: 	goto loc_823FD418;
331: loc_823FD414:
332: 	// li r10,0
333: 	ctx.r10.s64 = 0;
334: loc_823FD418:
335: 	// stw r10,20(r29)
336: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r10.u32);
337: 	// cmplwi cr6,r11,0
338: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
339: 	// beq cr6,0x823fd444
340: 	if (ctx.cr6.eq) goto loc_823FD444;
341: 	// lwz r3,4(r11)
342: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
343: 	// cmplwi cr6,r3,0
344: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
345: 	// beq cr6,0x823fd444
346: 	if (ctx.cr6.eq) goto loc_823FD444;
347: 	// li r6,150
348: 	ctx.r6.s64 = 150;
349: 	// mr r5,r30
350: 	ctx.r5.u64 = ctx.r30.u64;
351: 	// addi r4,r11,12
352: 	ctx.r4.s64 = ctx.r11.s64 + 12;
353: 	// bl 0x8246d8e8
354: 	ctx.lr = 0x823FD440;
355: 	sub_8246D8E8(ctx, base);
356: 	// b 0x823fd448
357: 	goto loc_823FD448;
358: loc_823FD444:
359: 	// li r3,0
360: 	ctx.r3.s64 = 0;
361: loc_823FD448:
362: 	// cmplwi cr6,r3,0
363: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
364: 	// beq cr6,0x823fe0bc
365: 	if (ctx.cr6.eq) goto loc_823FE0BC;
366: 	// lha r11,22(r3)
367: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 22));
368: 	// b 0x823fe0c0
369: 	goto loc_823FE0C0;
370: loc_823FD458:
371: 	// mr r3,r30
372: 	ctx.r3.u64 = ctx.r30.u64;
373: 	// bl 0x8246e5f0
374: 	ctx.lr = 0x823FD460;
375: 	sub_8246E5F0(ctx, base);
376: 	// cmpwi cr6,r3,24
377: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 24, ctx.xer);
378: 	// blt cr6,0x823fd4e4
379: 	if (ctx.cr6.lt) goto loc_823FD4E4;
380: 	// cmpwi cr6,r3,25
381: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 25, ctx.xer);
382: 	// bgt cr6,0x823fd4e4
383: 	if (ctx.cr6.gt) goto loc_823FD4E4;
384: 	// lis r11,-32110
385: 	ctx.r11.s64 = -2104360960;
386: 	// lwz r11,-9852(r11)
387: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
388: 	// cmplwi cr6,r11,0
389: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
390: 	// beq cr6,0x823fd4a0
391: 	if (ctx.cr6.eq) goto loc_823FD4A0;
392: 	// lwz r3,4(r11)
393: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
394: 	// cmplwi cr6,r3,0
395: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
396: 	// beq cr6,0x823fd4a0
397: 	if (ctx.cr6.eq) goto loc_823FD4A0;
398: 	// li r6,78
399: 	ctx.r6.s64 = 78;
400: 	// mr r5,r30
401: 	ctx.r5.u64 = ctx.r30.u64;
402: 	// addi r4,r11,12
403: 	ctx.r4.s64 = ctx.r11.s64 + 12;
404: 	// bl 0x8246d8e8
405: 	ctx.lr = 0x823FD49C;
406: 	sub_8246D8E8(ctx, base);
407: 	// b 0x823fd4a4
408: 	goto loc_823FD4A4;
409: loc_823FD4A0:
410: 	// li r3,0
411: 	ctx.r3.s64 = 0;
412: loc_823FD4A4:
413: 	// cmplwi cr6,r3,0
414: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
415: 	// beq cr6,0x823fd4b4
416: 	if (ctx.cr6.eq) goto loc_823FD4B4;
417: 	// lha r11,44(r3)
418: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 44));
419: 	// b 0x823fd4b8
420: 	goto loc_823FD4B8;
421: loc_823FD4B4:
422: 	// li r11,0
423: 	ctx.r11.s64 = 0;
424: loc_823FD4B8:
425: 	// extsh r11,r11
426: 	ctx.r11.s64 = ctx.r11.s16;
427: 	// mr r3,r30
428: 	ctx.r3.u64 = ctx.r30.u64;
429: 	// stw r11,24(r29)
430: 	REX_STORE_U32(ctx.r29.u32 + 24, ctx.r11.u32);
431: 	// stw r11,20(r29)
432: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r11.u32);
433: 	// stw r11,16(r29)
434: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r11.u32);
435: 	// stw r11,12(r29)
436: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r11.u32);
437: 	// stw r11,8(r29)
438: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r11.u32);
439: 	// bl 0x8246e658
440: 	ctx.lr = 0x823FD4D8;
441: 	sub_8246E658(ctx, base);
442: 	// extsh r11,r3
443: 	ctx.r11.s64 = ctx.r3.s16;
444: 	// stw r11,4(r29)
445: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r11.u32);
446: 	// b 0x823fe0c4
447: 	goto loc_823FE0C4;
448: loc_823FD4E4:
449: 	// mr r3,r30
450: 	ctx.r3.u64 = ctx.r30.u64;
451: 	// bl 0x8246e658
452: 	ctx.lr = 0x823FD4EC;
453: 	sub_8246E658(ctx, base);
454: 	// lis r31,-32110
455: 	ctx.r31.s64 = -2104360960;
456: 	// extsh r11,r3
457: 	ctx.r11.s64 = ctx.r3.s16;
458: 	// stw r11,4(r29)
459: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r11.u32);
460: 	// lwz r11,-9852(r31)
461: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
462: 	// cmplwi cr6,r11,0
463: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
464: 	// beq cr6,0x823fd528
465: 	if (ctx.cr6.eq) goto loc_823FD528;
466: 	// lwz r3,4(r11)
467: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
468: 	// cmplwi cr6,r3,0
469: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
470: 	// beq cr6,0x823fd528
471: 	if (ctx.cr6.eq) goto loc_823FD528;
472: 	// li r6,78
473: 	ctx.r6.s64 = 78;
474: 	// mr r5,r30
475: 	ctx.r5.u64 = ctx.r30.u64;
476: 	// addi r4,r11,12
477: 	ctx.r4.s64 = ctx.r11.s64 + 12;
478: 	// bl 0x8246d8e8
479: 	ctx.lr = 0x823FD520;
480: 	sub_8246D8E8(ctx, base);
481: 	// lwz r11,-9852(r31)
482: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
483: 	// b 0x823fd52c
484: 	goto loc_823FD52C;
485: loc_823FD528:
486: 	// li r3,0
487: 	ctx.r3.s64 = 0;
488: loc_823FD52C:
489: 	// cmplwi cr6,r3,0
490: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
491: 	// beq cr6,0x823fd53c
492: 	if (ctx.cr6.eq) goto loc_823FD53C;
493: 	// lha r10,46(r3)
494: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 46));
495: 	// b 0x823fd540
496: 	goto loc_823FD540;
497: loc_823FD53C:
498: 	// li r10,0
499: 	ctx.r10.s64 = 0;
500: loc_823FD540:
501: 	// stw r10,8(r29)
502: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r10.u32);
503: 	// cmplwi cr6,r11,0
504: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
505: 	// beq cr6,0x823fd570
506: 	if (ctx.cr6.eq) goto loc_823FD570;
507: 	// lwz r3,4(r11)
508: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
509: 	// cmplwi cr6,r3,0
510: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
511: 	// beq cr6,0x823fd570
512: 	if (ctx.cr6.eq) goto loc_823FD570;
513: 	// li r6,78
514: 	ctx.r6.s64 = 78;
515: 	// mr r5,r30
516: 	ctx.r5.u64 = ctx.r30.u64;
517: 	// addi r4,r11,12
518: 	ctx.r4.s64 = ctx.r11.s64 + 12;
519: 	// bl 0x8246d8e8
520: 	ctx.lr = 0x823FD568;
521: 	sub_8246D8E8(ctx, base);
522: 	// lwz r11,-9852(r31)
523: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
524: 	// b 0x823fd574
525: 	goto loc_823FD574;
526: loc_823FD570:
527: 	// li r3,0
528: 	ctx.r3.s64 = 0;
529: loc_823FD574:
530: 	// cmplwi cr6,r3,0
531: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
532: 	// beq cr6,0x823fd584
533: 	if (ctx.cr6.eq) goto loc_823FD584;
534: 	// lha r10,50(r3)
535: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 50));
536: 	// b 0x823fd588
537: 	goto loc_823FD588;
538: loc_823FD584:
539: 	// li r10,0
540: 	ctx.r10.s64 = 0;
541: loc_823FD588:
542: 	// stw r10,12(r29)
543: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r10.u32);
544: 	// cmplwi cr6,r11,0
545: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
546: 	// beq cr6,0x823fd5b8
547: 	if (ctx.cr6.eq) goto loc_823FD5B8;
548: 	// lwz r3,4(r11)
549: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
550: 	// cmplwi cr6,r3,0
551: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
552: 	// beq cr6,0x823fd5b8
553: 	if (ctx.cr6.eq) goto loc_823FD5B8;
554: 	// li r6,78
555: 	ctx.r6.s64 = 78;
556: 	// mr r5,r30
557: 	ctx.r5.u64 = ctx.r30.u64;
558: 	// addi r4,r11,12
559: 	ctx.r4.s64 = ctx.r11.s64 + 12;
560: 	// bl 0x8246d8e8
561: 	ctx.lr = 0x823FD5B0;
562: 	sub_8246D8E8(ctx, base);
563: 	// lwz r11,-9852(r31)
564: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
565: 	// b 0x823fd5bc
566: 	goto loc_823FD5BC;
567: loc_823FD5B8:
568: 	// li r3,0
569: 	ctx.r3.s64 = 0;
570: loc_823FD5BC:
571: 	// cmplwi cr6,r3,0
572: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
573: 	// beq cr6,0x823fd5cc
574: 	if (ctx.cr6.eq) goto loc_823FD5CC;
575: 	// lha r10,48(r3)
576: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 48));
577: 	// b 0x823fd5d0
578: 	goto loc_823FD5D0;
579: loc_823FD5CC:
580: 	// li r10,0
581: 	ctx.r10.s64 = 0;
582: loc_823FD5D0:
583: 	// stw r10,16(r29)
584: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r10.u32);
585: 	// cmplwi cr6,r11,0
586: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
587: 	// beq cr6,0x823fd600
588: 	if (ctx.cr6.eq) goto loc_823FD600;
589: 	// lwz r3,4(r11)
590: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
591: 	// cmplwi cr6,r3,0
592: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
593: 	// beq cr6,0x823fd600
594: 	if (ctx.cr6.eq) goto loc_823FD600;
595: 	// li r6,78
596: 	ctx.r6.s64 = 78;
597: 	// mr r5,r30
598: 	ctx.r5.u64 = ctx.r30.u64;
599: 	// addi r4,r11,12
600: 	ctx.r4.s64 = ctx.r11.s64 + 12;
601: 	// bl 0x8246d8e8
602: 	ctx.lr = 0x823FD5F8;
603: 	sub_8246D8E8(ctx, base);
604: 	// lwz r11,-9852(r31)
605: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
606: 	// b 0x823fd604
607: 	goto loc_823FD604;
608: loc_823FD600:
609: 	// li r3,0
610: 	ctx.r3.s64 = 0;
611: loc_823FD604:
612: 	// cmplwi cr6,r3,0
613: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
614: 	// beq cr6,0x823fd614
615: 	if (ctx.cr6.eq) goto loc_823FD614;
616: 	// lha r10,52(r3)
617: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 52));
618: 	// b 0x823fd618
619: 	goto loc_823FD618;
620: loc_823FD614:
621: 	// li r10,0
622: 	ctx.r10.s64 = 0;
623: loc_823FD618:
624: 	// stw r10,20(r29)
625: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r10.u32);
626: 	// cmplwi cr6,r11,0
627: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
628: 	// beq cr6,0x823fd644
629: 	if (ctx.cr6.eq) goto loc_823FD644;
630: 	// lwz r3,4(r11)
631: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
632: 	// cmplwi cr6,r3,0
633: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
634: 	// beq cr6,0x823fd644
635: 	if (ctx.cr6.eq) goto loc_823FD644;
636: 	// li r6,78
637: 	ctx.r6.s64 = 78;
638: 	// mr r5,r30
639: 	ctx.r5.u64 = ctx.r30.u64;
640: 	// addi r4,r11,12
641: 	ctx.r4.s64 = ctx.r11.s64 + 12;
642: 	// bl 0x8246d8e8
643: 	ctx.lr = 0x823FD640;
644: 	sub_8246D8E8(ctx, base);
645: 	// b 0x823fd648
646: 	goto loc_823FD648;
647: loc_823FD644:
648: 	// li r3,0
649: 	ctx.r3.s64 = 0;
650: loc_823FD648:
651: 	// cmplwi cr6,r3,0
652: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
653: 	// beq cr6,0x823fe0bc
654: 	if (ctx.cr6.eq) goto loc_823FE0BC;
655: 	// lha r11,54(r3)
656: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 54));
657: 	// b 0x823fe0c0
658: 	goto loc_823FE0C0;
659: loc_823FD658:
660: 	// mr r3,r30
661: 	ctx.r3.u64 = ctx.r30.u64;
662: 	// bl 0x8246bc80
663: 	ctx.lr = 0x823FD660;
664: 	sub_8246BC80(ctx, base);
665: 	// srawi r11,r3,31
666: 	ctx.xer.ca = (ctx.r3.s32 < 0) & ((ctx.r3.u32 & 0x7FFFFFFF) != 0);
667: 	ctx.r11.s64 = ctx.r3.s32 >> 31;
668: 	// xor r10,r3,r11
669: 	ctx.r10.u64 = ctx.r3.u64 ^ ctx.r11.u64;
670: 	// subf r11,r11,r10
671: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
672: 	// stw r11,0(r29)
673: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r11.u32);
674: 	// b 0x823fe0c4
675: 	goto loc_823FE0C4;
676: loc_823FD674:
677: 	// mr r3,r30
678: 	ctx.r3.u64 = ctx.r30.u64;
679: 	// bl 0x8246ec70
680: 	ctx.lr = 0x823FD67C;
681: 	sub_8246EC70(ctx, base);
682: 	// cmpwi cr6,r3,2
683: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
684: 	// mr r3,r30
685: 	ctx.r3.u64 = ctx.r30.u64;
686: 	// beq cr6,0x823fd86c
687: 	if (ctx.cr6.eq) goto loc_823FD86C;
688: 	// bl 0x8246eb20
689: 	ctx.lr = 0x823FD68C;
690: 	sub_8246EB20(ctx, base);
691: 	// extsh r11,r3
692: 	ctx.r11.s64 = ctx.r3.s16;
693: 	// lis r31,-32110
694: 	ctx.r31.s64 = -2104360960;
695: 	// srawi r10,r11,31
696: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x7FFFFFFF) != 0);
697: 	ctx.r10.s64 = ctx.r11.s32 >> 31;
698: 	// xor r9,r11,r10
699: 	ctx.r9.u64 = ctx.r11.u64 ^ ctx.r10.u64;
700: 	// lwz r11,-9836(r31)
701: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
702: 	// subf r10,r10,r9
703: 	ctx.r10.u64 = ctx.r9.u64 - ctx.r10.u64;
704: 	// stw r10,0(r29)
705: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r10.u32);
706: 	// cmplwi cr6,r11,0
707: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
708: 	// beq cr6,0x823fd6d4
709: 	if (ctx.cr6.eq) goto loc_823FD6D4;
710: 	// lwz r3,4(r11)
711: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
712: 	// cmplwi cr6,r3,0
713: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
714: 	// beq cr6,0x823fd6d4
715: 	if (ctx.cr6.eq) goto loc_823FD6D4;
716: 	// li r6,60
717: 	ctx.r6.s64 = 60;
718: 	// mr r5,r30
719: 	ctx.r5.u64 = ctx.r30.u64;
720: 	// addi r4,r11,12
721: 	ctx.r4.s64 = ctx.r11.s64 + 12;
722: 	// bl 0x8246d8e8
723: 	ctx.lr = 0x823FD6CC;
724: 	sub_8246D8E8(ctx, base);
725: 	// lwz r11,-9836(r31)
726: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
727: 	// b 0x823fd6d8
728: 	goto loc_823FD6D8;
729: loc_823FD6D4:
730: 	// li r3,0
731: 	ctx.r3.s64 = 0;
732: loc_823FD6D8:
733: 	// cmplwi cr6,r3,0
734: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
735: 	// beq cr6,0x823fd6e8
736: 	if (ctx.cr6.eq) goto loc_823FD6E8;
737: 	// lha r10,38(r3)
738: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 38));
739: 	// b 0x823fd6ec
740: 	goto loc_823FD6EC;
741: loc_823FD6E8:
742: 	// li r10,0
743: 	ctx.r10.s64 = 0;
744: loc_823FD6EC:
745: 	// extsh r10,r10
746: 	ctx.r10.s64 = ctx.r10.s16;
747: 	// cmplwi cr6,r11,0
748: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
749: 	// stw r10,4(r29)
750: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r10.u32);
751: 	// beq cr6,0x823fd720
752: 	if (ctx.cr6.eq) goto loc_823FD720;
753: 	// lwz r3,4(r11)
754: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
755: 	// cmplwi cr6,r3,0
756: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
757: 	// beq cr6,0x823fd720
758: 	if (ctx.cr6.eq) goto loc_823FD720;
759: 	// li r6,60
760: 	ctx.r6.s64 = 60;
761: 	// mr r5,r30
762: 	ctx.r5.u64 = ctx.r30.u64;
763: 	// addi r4,r11,12
764: 	ctx.r4.s64 = ctx.r11.s64 + 12;
765: 	// bl 0x8246d8e8
766: 	ctx.lr = 0x823FD718;
767: 	sub_8246D8E8(ctx, base);
768: 	// lwz r11,-9836(r31)
769: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
770: 	// b 0x823fd724
771: 	goto loc_823FD724;
772: loc_823FD720:
773: 	// li r3,0
774: 	ctx.r3.s64 = 0;
775: loc_823FD724:
776: 	// cmplwi cr6,r3,0
777: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
778: 	// beq cr6,0x823fd734
779: 	if (ctx.cr6.eq) goto loc_823FD734;
780: 	// lha r10,20(r3)
781: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 20));
782: 	// b 0x823fd738
783: 	goto loc_823FD738;
784: loc_823FD734:
785: 	// li r10,0
786: 	ctx.r10.s64 = 0;
787: loc_823FD738:
788: 	// extsh r10,r10
789: 	ctx.r10.s64 = ctx.r10.s16;
790: 	// cmplwi cr6,r11,0
791: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
792: 	// stw r10,8(r29)
793: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r10.u32);
794: 	// beq cr6,0x823fd76c
795: 	if (ctx.cr6.eq) goto loc_823FD76C;
796: 	// lwz r3,4(r11)
797: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
798: 	// cmplwi cr6,r3,0
799: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
800: 	// beq cr6,0x823fd76c
801: 	if (ctx.cr6.eq) goto loc_823FD76C;
802: 	// li r6,60
803: 	ctx.r6.s64 = 60;
804: 	// mr r5,r30
805: 	ctx.r5.u64 = ctx.r30.u64;
806: 	// addi r4,r11,12
807: 	ctx.r4.s64 = ctx.r11.s64 + 12;
808: 	// bl 0x8246d8e8
809: 	ctx.lr = 0x823FD764;
810: 	sub_8246D8E8(ctx, base);
811: 	// lwz r11,-9836(r31)
812: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
813: 	// b 0x823fd770
814: 	goto loc_823FD770;
815: loc_823FD76C:
816: 	// li r3,0
817: 	ctx.r3.s64 = 0;
818: loc_823FD770:
819: 	// cmplwi cr6,r3,0
820: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
821: 	// beq cr6,0x823fd780
822: 	if (ctx.cr6.eq) goto loc_823FD780;
823: 	// lha r10,24(r3)
824: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 24));
825: 	// b 0x823fd784
826: 	goto loc_823FD784;
827: loc_823FD780:
828: 	// li r10,0
829: 	ctx.r10.s64 = 0;
830: loc_823FD784:
831: 	// extsh r10,r10
832: 	ctx.r10.s64 = ctx.r10.s16;
833: 	// cmplwi cr6,r11,0
834: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
835: 	// stw r10,12(r29)
836: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r10.u32);
837: 	// beq cr6,0x823fd7b8
838: 	if (ctx.cr6.eq) goto loc_823FD7B8;
839: 	// lwz r3,4(r11)
840: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
841: 	// cmplwi cr6,r3,0
842: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
843: 	// beq cr6,0x823fd7b8
844: 	if (ctx.cr6.eq) goto loc_823FD7B8;
845: 	// li r6,60
846: 	ctx.r6.s64 = 60;
847: 	// mr r5,r30
848: 	ctx.r5.u64 = ctx.r30.u64;
849: 	// addi r4,r11,12
850: 	ctx.r4.s64 = ctx.r11.s64 + 12;
851: 	// bl 0x8246d8e8
852: 	ctx.lr = 0x823FD7B0;
853: 	sub_8246D8E8(ctx, base);
854: 	// lwz r11,-9836(r31)
855: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
856: 	// b 0x823fd7bc
857: 	goto loc_823FD7BC;
858: loc_823FD7B8:
859: 	// li r3,0
860: 	ctx.r3.s64 = 0;
861: loc_823FD7BC:
862: 	// cmplwi cr6,r3,0
863: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
864: 	// beq cr6,0x823fd7cc
865: 	if (ctx.cr6.eq) goto loc_823FD7CC;
866: 	// lha r10,22(r3)
867: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 22));
868: 	// b 0x823fd7d0
869: 	goto loc_823FD7D0;
870: loc_823FD7CC:
871: 	// li r10,0
872: 	ctx.r10.s64 = 0;
873: loc_823FD7D0:
874: 	// extsh r10,r10
875: 	ctx.r10.s64 = ctx.r10.s16;
876: 	// cmplwi cr6,r11,0
877: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
878: 	// stw r10,16(r29)
879: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r10.u32);
880: 	// beq cr6,0x823fd804
881: 	if (ctx.cr6.eq) goto loc_823FD804;
882: 	// lwz r3,4(r11)
883: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
884: 	// cmplwi cr6,r3,0
885: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
886: 	// beq cr6,0x823fd804
887: 	if (ctx.cr6.eq) goto loc_823FD804;
888: 	// li r6,60
889: 	ctx.r6.s64 = 60;
890: 	// mr r5,r30
891: 	ctx.r5.u64 = ctx.r30.u64;
892: 	// addi r4,r11,12
893: 	ctx.r4.s64 = ctx.r11.s64 + 12;
894: 	// bl 0x8246d8e8
895: 	ctx.lr = 0x823FD7FC;
896: 	sub_8246D8E8(ctx, base);
897: 	// lwz r11,-9836(r31)
898: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
899: 	// b 0x823fd808
900: 	goto loc_823FD808;
901: loc_823FD804:
902: 	// li r3,0
903: 	ctx.r3.s64 = 0;
904: loc_823FD808:
905: 	// cmplwi cr6,r3,0
906: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
907: 	// beq cr6,0x823fd818
908: 	if (ctx.cr6.eq) goto loc_823FD818;
909: 	// lha r10,26(r3)
910: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 26));
911: 	// b 0x823fd81c
912: 	goto loc_823FD81C;
913: loc_823FD818:
914: 	// li r10,0
915: 	ctx.r10.s64 = 0;
916: loc_823FD81C:
917: 	// extsh r10,r10
918: 	ctx.r10.s64 = ctx.r10.s16;
919: 	// cmplwi cr6,r11,0
920: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
921: 	// stw r10,20(r29)
922: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r10.u32);
923: 	// beq cr6,0x823fd84c
924: 	if (ctx.cr6.eq) goto loc_823FD84C;
925: 	// lwz r3,4(r11)
926: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
927: 	// cmplwi cr6,r3,0
928: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
929: 	// beq cr6,0x823fd84c
930: 	if (ctx.cr6.eq) goto loc_823FD84C;
931: 	// li r6,60
932: 	ctx.r6.s64 = 60;
933: 	// mr r5,r30
934: 	ctx.r5.u64 = ctx.r30.u64;
935: 	// addi r4,r11,12
936: 	ctx.r4.s64 = ctx.r11.s64 + 12;
937: 	// bl 0x8246d8e8
938: 	ctx.lr = 0x823FD848;
939: 	sub_8246D8E8(ctx, base);
940: 	// b 0x823fd850
941: 	goto loc_823FD850;
942: loc_823FD84C:
943: 	// li r3,0
944: 	ctx.r3.s64 = 0;
945: loc_823FD850:
946: 	// cmplwi cr6,r3,0
947: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
948: 	// beq cr6,0x823fd860
949: 	if (ctx.cr6.eq) goto loc_823FD860;
950: 	// lha r11,28(r3)
951: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 28));
952: 	// b 0x823fd864
953: 	goto loc_823FD864;
954: loc_823FD860:
955: 	// li r11,0
956: 	ctx.r11.s64 = 0;
957: loc_823FD864:
958: 	// extsh r11,r11
959: 	ctx.r11.s64 = ctx.r11.s16;
960: 	// b 0x823fe0c0
961: 	goto loc_823FE0C0;
962: loc_823FD86C:
963: 	// bl 0x8246ea48
964: 	ctx.lr = 0x823FD870;
965: 	sub_8246EA48(ctx, base);
966: 	// cmpwi cr6,r3,3
967: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 3, ctx.xer);
968: 	// bne cr6,0x823fe0c4
969: 	if (!ctx.cr6.eq) goto loc_823FE0C4;
970: 	// mr r3,r30
971: 	ctx.r3.u64 = ctx.r30.u64;
972: 	// bl 0x8246eab0
973: 	ctx.lr = 0x823FD880;
974: 	sub_8246EAB0(ctx, base);
975: 	// clrlwi r11,r3,16
976: 	ctx.r11.u64 = ctx.r3.u32 & 0xFFFF;
977: 	// cmpwi cr6,r11,36
978: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 36, ctx.xer);
979: 	// beq cr6,0x823fd8cc
980: 	if (ctx.cr6.eq) goto loc_823FD8CC;
981: 	// cmpwi cr6,r11,37
982: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 37, ctx.xer);
983: 	// beq cr6,0x823fd8c4
984: 	if (ctx.cr6.eq) goto loc_823FD8C4;
985: 	// cmpwi cr6,r11,38
986: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 38, ctx.xer);
987: 	// beq cr6,0x823fd8bc
988: 	if (ctx.cr6.eq) goto loc_823FD8BC;
989: 	// cmpwi cr6,r11,39
990: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 39, ctx.xer);
991: 	// beq cr6,0x823fd8b4
992: 	if (ctx.cr6.eq) goto loc_823FD8B4;
993: 	// cmpwi cr6,r11,40
994: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 40, ctx.xer);
995: 	// bne cr6,0x823fe0c4
996: 	if (!ctx.cr6.eq) goto loc_823FE0C4;
997: 	// li r31,6
998: 	ctx.r31.s64 = 6;
999: 	// b 0x823fd8d0
1000: 	goto loc_823FD8D0;
1001: loc_823FD8B4:
1002: 	// li r31,5
1003: 	ctx.r31.s64 = 5;
1004: 	// b 0x823fd8d0
1005: 	goto loc_823FD8D0;
1006: loc_823FD8BC:
1007: 	// li r31,3
1008: 	ctx.r31.s64 = 3;
1009: 	// b 0x823fd8d0
1010: 	goto loc_823FD8D0;
1011: loc_823FD8C4:
1012: 	// li r31,4
1013: 	ctx.r31.s64 = 4;
1014: 	// b 0x823fd8d0
1015: 	goto loc_823FD8D0;
1016: loc_823FD8CC:
1017: 	// li r31,2
1018: 	ctx.r31.s64 = 2;
1019: loc_823FD8D0:
1020: 	// mr r3,r30
1021: 	ctx.r3.u64 = ctx.r30.u64;
1022: 	// bl 0x8246eb20
1023: 	ctx.lr = 0x823FD8D8;
1024: 	sub_8246EB20(ctx, base);
1025: 	// rlwinm r11,r31,2,0,29
1026: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r31.u32 | (ctx.r31.u64 << 32), 2) & 0xFFFFFFFC;
1027: 	// extsh r10,r3
1028: 	ctx.r10.s64 = ctx.r3.s16;
1029: 	// stwx r10,r11,r29
1030: 	REX_STORE_U32(ctx.r11.u32 + ctx.r29.u32, ctx.r10.u32);
1031: 	// b 0x823fe0c4
1032: 	goto loc_823FE0C4;
1033: loc_823FD8E8:
1034: 	// mr r3,r30
1035: 	ctx.r3.u64 = ctx.r30.u64;
1036: 	// bl 0x8246e3b0
1037: 	ctx.lr = 0x823FD8F0;
1038: 	sub_8246E3B0(ctx, base);
1039: 	// cmplwi r3,0
1040: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1041: 	// beq 0x823fd900
1042: 	if (ctx.cr0.eq) goto loc_823FD900;
1043: 	// lha r11,28(r3)
1044: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 28));
1045: 	// b 0x823fd904
1046: 	goto loc_823FD904;
1047: loc_823FD900:
1048: 	// li r11,0
1049: 	ctx.r11.s64 = 0;
1050: loc_823FD904:
1051: 	// extsh r11,r11
1052: 	ctx.r11.s64 = ctx.r11.s16;
1053: 	// mr r3,r30
1054: 	ctx.r3.u64 = ctx.r30.u64;
1055: 	// srawi r10,r11,31
1056: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x7FFFFFFF) != 0);
1057: 	ctx.r10.s64 = ctx.r11.s32 >> 31;
1058: 	// xor r11,r11,r10
1059: 	ctx.r11.u64 = ctx.r11.u64 ^ ctx.r10.u64;
1060: 	// subf r11,r10,r11
1061: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
1062: 	// stw r11,0(r29)
1063: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r11.u32);
1064: 	// bl 0x8246e3b0
1065: 	ctx.lr = 0x823FD920;
1066: 	sub_8246E3B0(ctx, base);
1067: 	// cmplwi r3,0
1068: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1069: 	// beq 0x823fd930
1070: 	if (ctx.cr0.eq) goto loc_823FD930;
1071: 	// lha r11,32(r3)
1072: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 32));
1073: 	// b 0x823fd934
1074: 	goto loc_823FD934;
1075: loc_823FD930:
1076: 	// li r11,0
1077: 	ctx.r11.s64 = 0;
1078: loc_823FD934:
1079: 	// extsh r11,r11
1080: 	ctx.r11.s64 = ctx.r11.s16;
1081: 	// mr r3,r30
1082: 	ctx.r3.u64 = ctx.r30.u64;
1083: 	// stw r11,4(r29)
1084: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r11.u32);
1085: 	// bl 0x8246e3b0
1086: 	ctx.lr = 0x823FD944;
1087: 	sub_8246E3B0(ctx, base);
1088: 	// cmplwi r3,0
1089: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1090: 	// beq 0x823fd954
1091: 	if (ctx.cr0.eq) goto loc_823FD954;
1092: 	// lha r11,14(r3)
1093: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 14));
1094: 	// b 0x823fd958
1095: 	goto loc_823FD958;
1096: loc_823FD954:
1097: 	// li r11,0
1098: 	ctx.r11.s64 = 0;
1099: loc_823FD958:
1100: 	// extsh r11,r11
1101: 	ctx.r11.s64 = ctx.r11.s16;
1102: 	// mr r3,r30
1103: 	ctx.r3.u64 = ctx.r30.u64;
1104: 	// stw r11,8(r29)
1105: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r11.u32);
1106: 	// bl 0x8246e3b0
1107: 	ctx.lr = 0x823FD968;
1108: 	sub_8246E3B0(ctx, base);
1109: 	// cmplwi r3,0
1110: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1111: 	// beq 0x823fd978
1112: 	if (ctx.cr0.eq) goto loc_823FD978;
1113: 	// lha r11,18(r3)
1114: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 18));
1115: 	// b 0x823fd97c
1116: 	goto loc_823FD97C;
1117: loc_823FD978:
1118: 	// li r11,0
1119: 	ctx.r11.s64 = 0;
1120: loc_823FD97C:
1121: 	// extsh r11,r11
1122: 	ctx.r11.s64 = ctx.r11.s16;
1123: 	// mr r3,r30
1124: 	ctx.r3.u64 = ctx.r30.u64;
1125: 	// stw r11,12(r29)
1126: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r11.u32);
1127: 	// bl 0x8246e3b0
1128: 	ctx.lr = 0x823FD98C;
1129: 	sub_8246E3B0(ctx, base);
1130: 	// cmplwi r3,0
1131: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1132: 	// beq 0x823fd99c
1133: 	if (ctx.cr0.eq) goto loc_823FD99C;
1134: 	// lha r11,16(r3)
1135: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 16));
1136: 	// b 0x823fd9a0
1137: 	goto loc_823FD9A0;
1138: loc_823FD99C:
1139: 	// li r11,0
1140: 	ctx.r11.s64 = 0;
1141: loc_823FD9A0:
1142: 	// extsh r11,r11
1143: 	ctx.r11.s64 = ctx.r11.s16;
1144: 	// mr r3,r30
1145: 	ctx.r3.u64 = ctx.r30.u64;
1146: 	// stw r11,16(r29)
1147: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r11.u32);
1148: 	// bl 0x8246e3b0
1149: 	ctx.lr = 0x823FD9B0;
1150: 	sub_8246E3B0(ctx, base);
1151: 	// cmplwi r3,0
1152: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1153: 	// beq 0x823fd9c0
1154: 	if (ctx.cr0.eq) goto loc_823FD9C0;
1155: 	// lha r11,20(r3)
1156: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 20));
1157: 	// b 0x823fd9c4
1158: 	goto loc_823FD9C4;
1159: loc_823FD9C0:
1160: 	// li r11,0
1161: 	ctx.r11.s64 = 0;
1162: loc_823FD9C4:
1163: 	// extsh r11,r11
1164: 	ctx.r11.s64 = ctx.r11.s16;
1165: 	// mr r3,r30
1166: 	ctx.r3.u64 = ctx.r30.u64;
1167: 	// stw r11,20(r29)
1168: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r11.u32);
1169: 	// bl 0x8246e3b0
1170: 	ctx.lr = 0x823FD9D4;
1171: 	sub_8246E3B0(ctx, base);
1172: loc_823FD9D4:
1173: 	// cmplwi r3,0
1174: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1175: 	// beq 0x823fd860
1176: 	if (ctx.cr0.eq) goto loc_823FD860;
1177: loc_823FD9DC:
1178: 	// lha r11,22(r3)
1179: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 22));
1180: 	// b 0x823fd864
1181: 	goto loc_823FD864;
1182: loc_823FD9E4:
1183: 	// mr r3,r30
1184: 	ctx.r3.u64 = ctx.r30.u64;
1185: 	// bl 0x8246e7a0
1186: 	ctx.lr = 0x823FD9EC;
1187: 	sub_8246E7A0(ctx, base);
1188: 	// extsh r11,r3
1189: 	ctx.r11.s64 = ctx.r3.s16;
1190: 	// lis r31,-32110
1191: 	ctx.r31.s64 = -2104360960;
1192: 	// srawi r10,r11,31
1193: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x7FFFFFFF) != 0);
1194: 	ctx.r10.s64 = ctx.r11.s32 >> 31;
1195: 	// xor r9,r11,r10
1196: 	ctx.r9.u64 = ctx.r11.u64 ^ ctx.r10.u64;
1197: 	// lwz r11,-9848(r31)
1198: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9848);
1199: 	// subf r10,r10,r9
1200: 	ctx.r10.u64 = ctx.r9.u64 - ctx.r10.u64;
1201: 	// stw r10,0(r29)
1202: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r10.u32);
1203: 	// cmplwi cr6,r11,0
1204: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1205: 	// beq cr6,0x823fda34
1206: 	if (ctx.cr6.eq) goto loc_823FDA34;
1207: 	// lwz r3,4(r11)
1208: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1209: 	// cmplwi cr6,r3,0
1210: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1211: 	// beq cr6,0x823fda34
1212: 	if (ctx.cr6.eq) goto loc_823FDA34;
1213: 	// li r6,58
1214: 	ctx.r6.s64 = 58;
1215: 	// mr r5,r30
1216: 	ctx.r5.u64 = ctx.r30.u64;
1217: 	// addi r4,r11,12
1218: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1219: 	// bl 0x8246d8e8
1220: 	ctx.lr = 0x823FDA2C;
1221: 	sub_8246D8E8(ctx, base);
1222: 	// lwz r11,-9848(r31)
1223: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9848);
1224: 	// b 0x823fda38
1225: 	goto loc_823FDA38;
1226: loc_823FDA34:
1227: 	// li r3,0
1228: 	ctx.r3.s64 = 0;
1229: loc_823FDA38:
1230: 	// cmplwi cr6,r3,0
1231: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1232: 	// beq cr6,0x823fda48
1233: 	if (ctx.cr6.eq) goto loc_823FDA48;
1234: 	// lha r10,32(r3)
1235: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 32));
1236: 	// b 0x823fda4c
1237: 	goto loc_823FDA4C;
1238: loc_823FDA48:
1239: 	// li r10,0
1240: 	ctx.r10.s64 = 0;
1241: loc_823FDA4C:
1242: 	// extsh r10,r10
1243: 	ctx.r10.s64 = ctx.r10.s16;
1244: 	// cmplwi cr6,r11,0
1245: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1246: 	// stw r10,4(r29)
1247: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r10.u32);
1248: 	// beq cr6,0x823fda80
1249: 	if (ctx.cr6.eq) goto loc_823FDA80;
1250: 	// lwz r3,4(r11)
1251: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1252: 	// cmplwi cr6,r3,0
1253: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1254: 	// beq cr6,0x823fda80
1255: 	if (ctx.cr6.eq) goto loc_823FDA80;
1256: 	// li r6,58
1257: 	ctx.r6.s64 = 58;
1258: 	// mr r5,r30
1259: 	ctx.r5.u64 = ctx.r30.u64;
1260: 	// addi r4,r11,12
1261: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1262: 	// bl 0x8246d8e8
1263: 	ctx.lr = 0x823FDA78;
1264: 	sub_8246D8E8(ctx, base);
1265: 	// lwz r11,-9848(r31)
1266: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9848);
1267: 	// b 0x823fda84
1268: 	goto loc_823FDA84;
1269: loc_823FDA80:
1270: 	// li r3,0
1271: 	ctx.r3.s64 = 0;
1272: loc_823FDA84:
1273: 	// cmplwi cr6,r3,0
1274: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1275: 	// beq cr6,0x823fda94
1276: 	if (ctx.cr6.eq) goto loc_823FDA94;
1277: 	// lha r10,14(r3)
1278: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 14));
1279: 	// b 0x823fda98
1280: 	goto loc_823FDA98;
1281: loc_823FDA94:
1282: 	// li r10,0
1283: 	ctx.r10.s64 = 0;
1284: loc_823FDA98:
1285: 	// extsh r10,r10
1286: 	ctx.r10.s64 = ctx.r10.s16;
1287: 	// cmplwi cr6,r11,0
1288: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1289: 	// stw r10,8(r29)
1290: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r10.u32);
1291: 	// beq cr6,0x823fdacc
1292: 	if (ctx.cr6.eq) goto loc_823FDACC;
1293: 	// lwz r3,4(r11)
1294: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1295: 	// cmplwi cr6,r3,0
1296: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1297: 	// beq cr6,0x823fdacc
1298: 	if (ctx.cr6.eq) goto loc_823FDACC;
1299: 	// li r6,58
1300: 	ctx.r6.s64 = 58;
1301: 	// mr r5,r30
1302: 	ctx.r5.u64 = ctx.r30.u64;
1303: 	// addi r4,r11,12
1304: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1305: 	// bl 0x8246d8e8
1306: 	ctx.lr = 0x823FDAC4;
1307: 	sub_8246D8E8(ctx, base);
1308: 	// lwz r11,-9848(r31)
1309: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9848);
1310: 	// b 0x823fdad0
1311: 	goto loc_823FDAD0;
1312: loc_823FDACC:
1313: 	// li r3,0
1314: 	ctx.r3.s64 = 0;
1315: loc_823FDAD0:
1316: 	// cmplwi cr6,r3,0
1317: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1318: 	// beq cr6,0x823fdae0
1319: 	if (ctx.cr6.eq) goto loc_823FDAE0;
1320: 	// lha r10,18(r3)
1321: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 18));
1322: 	// b 0x823fdae4
1323: 	goto loc_823FDAE4;
1324: loc_823FDAE0:
1325: 	// li r10,0
1326: 	ctx.r10.s64 = 0;
1327: loc_823FDAE4:
1328: 	// extsh r10,r10
1329: 	ctx.r10.s64 = ctx.r10.s16;
1330: 	// cmplwi cr6,r11,0
1331: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1332: 	// stw r10,12(r29)
1333: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r10.u32);
1334: 	// beq cr6,0x823fdb18
1335: 	if (ctx.cr6.eq) goto loc_823FDB18;
1336: 	// lwz r3,4(r11)
1337: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1338: 	// cmplwi cr6,r3,0
1339: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1340: 	// beq cr6,0x823fdb18
1341: 	if (ctx.cr6.eq) goto loc_823FDB18;
1342: 	// li r6,58
1343: 	ctx.r6.s64 = 58;
1344: 	// mr r5,r30
1345: 	ctx.r5.u64 = ctx.r30.u64;
1346: 	// addi r4,r11,12
1347: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1348: 	// bl 0x8246d8e8
1349: 	ctx.lr = 0x823FDB10;
1350: 	sub_8246D8E8(ctx, base);
1351: 	// lwz r11,-9848(r31)
1352: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9848);
1353: 	// b 0x823fdb1c
1354: 	goto loc_823FDB1C;
1355: loc_823FDB18:
1356: 	// li r3,0
1357: 	ctx.r3.s64 = 0;
1358: loc_823FDB1C:
1359: 	// cmplwi cr6,r3,0
1360: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1361: 	// beq cr6,0x823fdb2c
1362: 	if (ctx.cr6.eq) goto loc_823FDB2C;
1363: 	// lha r10,16(r3)
1364: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 16));
1365: 	// b 0x823fdb30
1366: 	goto loc_823FDB30;
1367: loc_823FDB2C:
1368: 	// li r10,0
1369: 	ctx.r10.s64 = 0;
1370: loc_823FDB30:
1371: 	// extsh r10,r10
1372: 	ctx.r10.s64 = ctx.r10.s16;
1373: 	// cmplwi cr6,r11,0
1374: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1375: 	// stw r10,16(r29)
1376: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r10.u32);
1377: 	// beq cr6,0x823fdb64
1378: 	if (ctx.cr6.eq) goto loc_823FDB64;
1379: 	// lwz r3,4(r11)
1380: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1381: 	// cmplwi cr6,r3,0
1382: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1383: 	// beq cr6,0x823fdb64
1384: 	if (ctx.cr6.eq) goto loc_823FDB64;
1385: 	// li r6,58
1386: 	ctx.r6.s64 = 58;
1387: 	// mr r5,r30
1388: 	ctx.r5.u64 = ctx.r30.u64;
1389: 	// addi r4,r11,12
1390: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1391: 	// bl 0x8246d8e8
1392: 	ctx.lr = 0x823FDB5C;
1393: 	sub_8246D8E8(ctx, base);
1394: 	// lwz r11,-9848(r31)
1395: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9848);
1396: 	// b 0x823fdb68
1397: 	goto loc_823FDB68;
1398: loc_823FDB64:
1399: 	// li r3,0
1400: 	ctx.r3.s64 = 0;
1401: loc_823FDB68:
1402: 	// cmplwi cr6,r3,0
1403: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1404: 	// beq cr6,0x823fdb78
1405: 	if (ctx.cr6.eq) goto loc_823FDB78;
1406: 	// lha r10,20(r3)
1407: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 20));
1408: 	// b 0x823fdb7c
1409: 	goto loc_823FDB7C;
1410: loc_823FDB78:
1411: 	// li r10,0
1412: 	ctx.r10.s64 = 0;
1413: loc_823FDB7C:
1414: 	// extsh r10,r10
1415: 	ctx.r10.s64 = ctx.r10.s16;
1416: 	// cmplwi cr6,r11,0
1417: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1418: 	// stw r10,20(r29)
1419: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r10.u32);
1420: 	// beq cr6,0x823fdbac
1421: 	if (ctx.cr6.eq) goto loc_823FDBAC;
1422: 	// lwz r3,4(r11)
1423: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1424: 	// cmplwi cr6,r3,0
1425: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1426: 	// beq cr6,0x823fdbac
1427: 	if (ctx.cr6.eq) goto loc_823FDBAC;
1428: 	// li r6,58
1429: 	ctx.r6.s64 = 58;
1430: loc_823FDB9C:
1431: 	// mr r5,r30
1432: 	ctx.r5.u64 = ctx.r30.u64;
1433: 	// addi r4,r11,12
1434: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1435: 	// bl 0x8246d8e8
1436: 	ctx.lr = 0x823FDBA8;
1437: 	sub_8246D8E8(ctx, base);
1438: 	// b 0x823fdbb0
1439: 	goto loc_823FDBB0;
1440: loc_823FDBAC:
1441: 	// li r3,0
1442: 	ctx.r3.s64 = 0;
1443: loc_823FDBB0:
1444: 	// cmplwi cr6,r3,0
1445: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1446: 	// beq cr6,0x823fd860
1447: 	if (ctx.cr6.eq) goto loc_823FD860;
1448: 	// b 0x823fd9dc
1449: 	goto loc_823FD9DC;
1450: loc_823FDBBC:
1451: 	// mr r3,r30
1452: 	ctx.r3.u64 = ctx.r30.u64;
1453: 	// bl 0x8246e440
1454: 	ctx.lr = 0x823FDBC4;
1455: 	sub_8246E440(ctx, base);
1456: 	// extsh r11,r3
1457: 	ctx.r11.s64 = ctx.r3.s16;
1458: 	// lis r31,-32110
1459: 	ctx.r31.s64 = -2104360960;
1460: 	// srawi r10,r11,31
1461: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x7FFFFFFF) != 0);
1462: 	ctx.r10.s64 = ctx.r11.s32 >> 31;
1463: 	// xor r9,r11,r10
1464: 	ctx.r9.u64 = ctx.r11.u64 ^ ctx.r10.u64;
1465: 	// lwz r11,-9856(r31)
1466: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9856);
1467: 	// subf r10,r10,r9
1468: 	ctx.r10.u64 = ctx.r9.u64 - ctx.r10.u64;
1469: 	// stw r10,0(r29)
1470: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r10.u32);
1471: 	// cmplwi cr6,r11,0
1472: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1473: 	// beq cr6,0x823fdc0c
1474: 	if (ctx.cr6.eq) goto loc_823FDC0C;
1475: 	// lwz r3,4(r11)
1476: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1477: 	// cmplwi cr6,r3,0
1478: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1479: 	// beq cr6,0x823fdc0c
1480: 	if (ctx.cr6.eq) goto loc_823FDC0C;
1481: 	// li r6,62
1482: 	ctx.r6.s64 = 62;
1483: 	// mr r5,r30
1484: 	ctx.r5.u64 = ctx.r30.u64;
1485: 	// addi r4,r11,12
1486: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1487: 	// bl 0x8246d8e8
1488: 	ctx.lr = 0x823FDC04;
1489: 	sub_8246D8E8(ctx, base);
1490: 	// lwz r11,-9856(r31)
1491: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9856);
1492: 	// b 0x823fdc10
1493: 	goto loc_823FDC10;
1494: loc_823FDC0C:
1495: 	// li r3,0
1496: 	ctx.r3.s64 = 0;
1497: loc_823FDC10:
1498: 	// cmplwi cr6,r3,0
1499: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1500: 	// beq cr6,0x823fdc20
1501: 	if (ctx.cr6.eq) goto loc_823FDC20;
1502: 	// lha r10,32(r3)
1503: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 32));
1504: 	// b 0x823fdc24
1505: 	goto loc_823FDC24;
1506: loc_823FDC20:
1507: 	// li r10,0
1508: 	ctx.r10.s64 = 0;
1509: loc_823FDC24:
1510: 	// extsh r10,r10
1511: 	ctx.r10.s64 = ctx.r10.s16;
1512: 	// cmplwi cr6,r11,0
1513: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1514: 	// stw r10,4(r29)
1515: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r10.u32);
1516: 	// beq cr6,0x823fdc58
1517: 	if (ctx.cr6.eq) goto loc_823FDC58;
1518: 	// lwz r3,4(r11)
1519: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1520: 	// cmplwi cr6,r3,0
1521: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1522: 	// beq cr6,0x823fdc58
1523: 	if (ctx.cr6.eq) goto loc_823FDC58;
1524: 	// li r6,62
1525: 	ctx.r6.s64 = 62;
1526: 	// mr r5,r30
1527: 	ctx.r5.u64 = ctx.r30.u64;
1528: 	// addi r4,r11,12
1529: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1530: 	// bl 0x8246d8e8
1531: 	ctx.lr = 0x823FDC50;
1532: 	sub_8246D8E8(ctx, base);
1533: 	// lwz r11,-9856(r31)
1534: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9856);
1535: 	// b 0x823fdc5c
1536: 	goto loc_823FDC5C;
1537: loc_823FDC58:
1538: 	// li r3,0
1539: 	ctx.r3.s64 = 0;
1540: loc_823FDC5C:
1541: 	// cmplwi cr6,r3,0
1542: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1543: 	// beq cr6,0x823fdc6c
1544: 	if (ctx.cr6.eq) goto loc_823FDC6C;
1545: 	// lha r10,14(r3)
1546: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 14));
1547: 	// b 0x823fdc70
1548: 	goto loc_823FDC70;
1549: loc_823FDC6C:
1550: 	// li r10,0
1551: 	ctx.r10.s64 = 0;
1552: loc_823FDC70:
1553: 	// extsh r10,r10
1554: 	ctx.r10.s64 = ctx.r10.s16;
1555: 	// cmplwi cr6,r11,0
1556: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1557: 	// stw r10,8(r29)
1558: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r10.u32);
1559: 	// beq cr6,0x823fdca4
1560: 	if (ctx.cr6.eq) goto loc_823FDCA4;
1561: 	// lwz r3,4(r11)
1562: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1563: 	// cmplwi cr6,r3,0
1564: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1565: 	// beq cr6,0x823fdca4
1566: 	if (ctx.cr6.eq) goto loc_823FDCA4;
1567: 	// li r6,62
1568: 	ctx.r6.s64 = 62;
1569: 	// mr r5,r30
1570: 	ctx.r5.u64 = ctx.r30.u64;
1571: 	// addi r4,r11,12
1572: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1573: 	// bl 0x8246d8e8
1574: 	ctx.lr = 0x823FDC9C;
1575: 	sub_8246D8E8(ctx, base);
1576: 	// lwz r11,-9856(r31)
1577: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9856);
1578: 	// b 0x823fdca8
1579: 	goto loc_823FDCA8;
1580: loc_823FDCA4:
1581: 	// li r3,0
1582: 	ctx.r3.s64 = 0;
1583: loc_823FDCA8:
1584: 	// cmplwi cr6,r3,0
1585: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1586: 	// beq cr6,0x823fdcb8
1587: 	if (ctx.cr6.eq) goto loc_823FDCB8;
1588: 	// lha r10,18(r3)
1589: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 18));
1590: 	// b 0x823fdcbc
1591: 	goto loc_823FDCBC;
1592: loc_823FDCB8:
1593: 	// li r10,0
1594: 	ctx.r10.s64 = 0;
1595: loc_823FDCBC:
1596: 	// extsh r10,r10
1597: 	ctx.r10.s64 = ctx.r10.s16;
1598: 	// cmplwi cr6,r11,0
1599: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1600: 	// stw r10,12(r29)
1601: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r10.u32);
1602: 	// beq cr6,0x823fdcf0
1603: 	if (ctx.cr6.eq) goto loc_823FDCF0;
1604: 	// lwz r3,4(r11)
1605: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1606: 	// cmplwi cr6,r3,0
1607: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1608: 	// beq cr6,0x823fdcf0
1609: 	if (ctx.cr6.eq) goto loc_823FDCF0;
1610: 	// li r6,62
1611: 	ctx.r6.s64 = 62;
1612: 	// mr r5,r30
1613: 	ctx.r5.u64 = ctx.r30.u64;
1614: 	// addi r4,r11,12
1615: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1616: 	// bl 0x8246d8e8
1617: 	ctx.lr = 0x823FDCE8;
1618: 	sub_8246D8E8(ctx, base);
1619: 	// lwz r11,-9856(r31)
1620: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9856);
1621: 	// b 0x823fdcf4
1622: 	goto loc_823FDCF4;
1623: loc_823FDCF0:
1624: 	// li r3,0
1625: 	ctx.r3.s64 = 0;
1626: loc_823FDCF4:
1627: 	// cmplwi cr6,r3,0
1628: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1629: 	// beq cr6,0x823fdd04
1630: 	if (ctx.cr6.eq) goto loc_823FDD04;
1631: 	// lha r10,16(r3)
1632: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 16));
1633: 	// b 0x823fdd08
1634: 	goto loc_823FDD08;
1635: loc_823FDD04:
1636: 	// li r10,0
1637: 	ctx.r10.s64 = 0;
1638: loc_823FDD08:
1639: 	// extsh r10,r10
1640: 	ctx.r10.s64 = ctx.r10.s16;
1641: 	// cmplwi cr6,r11,0
1642: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1643: 	// stw r10,16(r29)
1644: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r10.u32);
1645: 	// beq cr6,0x823fdd3c
1646: 	if (ctx.cr6.eq) goto loc_823FDD3C;
1647: 	// lwz r3,4(r11)
1648: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1649: 	// cmplwi cr6,r3,0
1650: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1651: 	// beq cr6,0x823fdd3c
1652: 	if (ctx.cr6.eq) goto loc_823FDD3C;
1653: 	// li r6,62
1654: 	ctx.r6.s64 = 62;
1655: 	// mr r5,r30
1656: 	ctx.r5.u64 = ctx.r30.u64;
1657: 	// addi r4,r11,12
1658: 	ctx.r4.s64 = ctx.r11.s64 + 12;
1659: 	// bl 0x8246d8e8
1660: 	ctx.lr = 0x823FDD34;
1661: 	sub_8246D8E8(ctx, base);
1662: 	// lwz r11,-9856(r31)
1663: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9856);
1664: 	// b 0x823fdd40
1665: 	goto loc_823FDD40;
1666: loc_823FDD3C:
1667: 	// li r3,0
1668: 	ctx.r3.s64 = 0;
1669: loc_823FDD40:
1670: 	// cmplwi cr6,r3,0
1671: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1672: 	// beq cr6,0x823fdd50
1673: 	if (ctx.cr6.eq) goto loc_823FDD50;
1674: 	// lha r10,20(r3)
1675: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 20));
1676: 	// b 0x823fdd54
1677: 	goto loc_823FDD54;
1678: loc_823FDD50:
1679: 	// li r10,0
1680: 	ctx.r10.s64 = 0;
1681: loc_823FDD54:
1682: 	// extsh r10,r10
1683: 	ctx.r10.s64 = ctx.r10.s16;
1684: 	// cmplwi cr6,r11,0
1685: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1686: 	// stw r10,20(r29)
1687: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r10.u32);
1688: 	// beq cr6,0x823fdbac
1689: 	if (ctx.cr6.eq) goto loc_823FDBAC;
1690: 	// lwz r3,4(r11)
1691: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1692: 	// cmplwi cr6,r3,0
1693: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1694: 	// beq cr6,0x823fdbac
1695: 	if (ctx.cr6.eq) goto loc_823FDBAC;
1696: 	// li r6,62
1697: 	ctx.r6.s64 = 62;
1698: 	// b 0x823fdb9c
1699: 	goto loc_823FDB9C;
1700: loc_823FDD78:
1701: 	// mr r3,r30
1702: 	ctx.r3.u64 = ctx.r30.u64;
1703: 	// bl 0x8246ede0
1704: 	ctx.lr = 0x823FDD80;
1705: 	sub_8246EDE0(ctx, base);
1706: 	// cmplwi r3,0
1707: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1708: 	// beq 0x823fdd90
1709: 	if (ctx.cr0.eq) goto loc_823FDD90;
1710: 	// lha r11,28(r3)
1711: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 28));
1712: 	// b 0x823fdd94
1713: 	goto loc_823FDD94;
1714: loc_823FDD90:
1715: 	// li r11,0
1716: 	ctx.r11.s64 = 0;
1717: loc_823FDD94:
1718: 	// extsh r11,r11
1719: 	ctx.r11.s64 = ctx.r11.s16;
1720: 	// mr r3,r30
1721: 	ctx.r3.u64 = ctx.r30.u64;
1722: 	// srawi r10,r11,31
1723: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x7FFFFFFF) != 0);
1724: 	ctx.r10.s64 = ctx.r11.s32 >> 31;
1725: 	// xor r11,r11,r10
1726: 	ctx.r11.u64 = ctx.r11.u64 ^ ctx.r10.u64;
1727: 	// subf r11,r10,r11
1728: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
1729: 	// stw r11,0(r29)
1730: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r11.u32);
1731: 	// bl 0x8246ede0
1732: 	ctx.lr = 0x823FDDB0;
1733: 	sub_8246EDE0(ctx, base);
1734: 	// cmplwi r3,0
1735: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1736: 	// beq 0x823fddc0
1737: 	if (ctx.cr0.eq) goto loc_823FDDC0;
1738: 	// lha r11,32(r3)
1739: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 32));
1740: 	// b 0x823fddc4
1741: 	goto loc_823FDDC4;
1742: loc_823FDDC0:
1743: 	// li r11,0
1744: 	ctx.r11.s64 = 0;
1745: loc_823FDDC4:
1746: 	// extsh r11,r11
1747: 	ctx.r11.s64 = ctx.r11.s16;
1748: 	// mr r3,r30
1749: 	ctx.r3.u64 = ctx.r30.u64;
1750: 	// stw r11,4(r29)
1751: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r11.u32);
1752: 	// bl 0x8246ede0
1753: 	ctx.lr = 0x823FDDD4;
1754: 	sub_8246EDE0(ctx, base);
1755: 	// cmplwi r3,0
1756: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1757: 	// beq 0x823fdde4
1758: 	if (ctx.cr0.eq) goto loc_823FDDE4;
1759: 	// lha r11,14(r3)
1760: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 14));
1761: 	// b 0x823fdde8
1762: 	goto loc_823FDDE8;
1763: loc_823FDDE4:
1764: 	// li r11,0
1765: 	ctx.r11.s64 = 0;
1766: loc_823FDDE8:
1767: 	// extsh r11,r11
1768: 	ctx.r11.s64 = ctx.r11.s16;
1769: 	// mr r3,r30
1770: 	ctx.r3.u64 = ctx.r30.u64;
1771: 	// stw r11,8(r29)
1772: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r11.u32);
1773: 	// bl 0x8246ede0
1774: 	ctx.lr = 0x823FDDF8;
1775: 	sub_8246EDE0(ctx, base);
1776: 	// cmplwi r3,0
1777: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1778: 	// beq 0x823fde08
1779: 	if (ctx.cr0.eq) goto loc_823FDE08;
1780: 	// lha r11,18(r3)
1781: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 18));
1782: 	// b 0x823fde0c
1783: 	goto loc_823FDE0C;
1784: loc_823FDE08:
1785: 	// li r11,0
1786: 	ctx.r11.s64 = 0;
1787: loc_823FDE0C:
1788: 	// extsh r11,r11
1789: 	ctx.r11.s64 = ctx.r11.s16;
1790: 	// mr r3,r30
1791: 	ctx.r3.u64 = ctx.r30.u64;
1792: 	// stw r11,12(r29)
1793: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r11.u32);
1794: 	// bl 0x8246ede0
1795: 	ctx.lr = 0x823FDE1C;
1796: 	sub_8246EDE0(ctx, base);
1797: 	// cmplwi r3,0
1798: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1799: 	// beq 0x823fde2c
1800: 	if (ctx.cr0.eq) goto loc_823FDE2C;
1801: 	// lha r11,16(r3)
1802: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 16));
1803: 	// b 0x823fde30
1804: 	goto loc_823FDE30;
1805: loc_823FDE2C:
1806: 	// li r11,0
1807: 	ctx.r11.s64 = 0;
1808: loc_823FDE30:
1809: 	// extsh r11,r11
1810: 	ctx.r11.s64 = ctx.r11.s16;
1811: 	// mr r3,r30
1812: 	ctx.r3.u64 = ctx.r30.u64;
1813: 	// stw r11,16(r29)
1814: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r11.u32);
1815: 	// bl 0x8246ede0
1816: 	ctx.lr = 0x823FDE40;
1817: 	sub_8246EDE0(ctx, base);
1818: 	// cmplwi r3,0
1819: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1820: 	// beq 0x823fde50
1821: 	if (ctx.cr0.eq) goto loc_823FDE50;
1822: 	// lha r11,20(r3)
1823: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 20));
1824: 	// b 0x823fde54
1825: 	goto loc_823FDE54;
1826: loc_823FDE50:
1827: 	// li r11,0
1828: 	ctx.r11.s64 = 0;
1829: loc_823FDE54:
1830: 	// extsh r11,r11
1831: 	ctx.r11.s64 = ctx.r11.s16;
1832: 	// mr r3,r30
1833: 	ctx.r3.u64 = ctx.r30.u64;
1834: 	// stw r11,20(r29)
1835: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r11.u32);
1836: 	// bl 0x8246ede0
1837: 	ctx.lr = 0x823FDE64;
1838: 	sub_8246EDE0(ctx, base);
1839: 	// b 0x823fd9d4
1840: 	goto loc_823FD9D4;
1841: loc_823FDE68:
1842: 	// mr r3,r30
1843: 	ctx.r3.u64 = ctx.r30.u64;
1844: 	// bl 0x8246e328
1845: 	ctx.lr = 0x823FDE70;
1846: 	sub_8246E328(ctx, base);
1847: 	// cmplwi r3,0
1848: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1849: 	// beq 0x823fde80
1850: 	if (ctx.cr0.eq) goto loc_823FDE80;
1851: 	// lha r11,28(r3)
1852: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 28));
1853: 	// b 0x823fde84
1854: 	goto loc_823FDE84;
1855: loc_823FDE80:
1856: 	// li r11,0
1857: 	ctx.r11.s64 = 0;
1858: loc_823FDE84:
1859: 	// extsh r11,r11
1860: 	ctx.r11.s64 = ctx.r11.s16;
1861: 	// mr r3,r30
1862: 	ctx.r3.u64 = ctx.r30.u64;
1863: 	// srawi r10,r11,31
1864: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x7FFFFFFF) != 0);
1865: 	ctx.r10.s64 = ctx.r11.s32 >> 31;
1866: 	// xor r11,r11,r10
1867: 	ctx.r11.u64 = ctx.r11.u64 ^ ctx.r10.u64;
1868: 	// subf r11,r10,r11
1869: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
1870: 	// stw r11,0(r29)
1871: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r11.u32);
1872: 	// bl 0x8246e328
1873: 	ctx.lr = 0x823FDEA0;
1874: 	sub_8246E328(ctx, base);
1875: 	// cmplwi r3,0
1876: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1877: 	// beq 0x823fdeb0
1878: 	if (ctx.cr0.eq) goto loc_823FDEB0;
1879: 	// lha r11,32(r3)
1880: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 32));
1881: 	// b 0x823fdeb4
1882: 	goto loc_823FDEB4;
1883: loc_823FDEB0:
1884: 	// li r11,0
1885: 	ctx.r11.s64 = 0;
1886: loc_823FDEB4:
1887: 	// extsh r11,r11
1888: 	ctx.r11.s64 = ctx.r11.s16;
1889: 	// mr r3,r30
1890: 	ctx.r3.u64 = ctx.r30.u64;
1891: 	// stw r11,4(r29)
1892: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r11.u32);
1893: 	// bl 0x8246e328
1894: 	ctx.lr = 0x823FDEC4;
1895: 	sub_8246E328(ctx, base);
1896: 	// cmplwi r3,0
1897: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1898: 	// beq 0x823fded4
1899: 	if (ctx.cr0.eq) goto loc_823FDED4;
1900: 	// lha r11,14(r3)
1901: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 14));
1902: 	// b 0x823fded8
1903: 	goto loc_823FDED8;
1904: loc_823FDED4:
1905: 	// li r11,0
1906: 	ctx.r11.s64 = 0;
1907: loc_823FDED8:
1908: 	// extsh r11,r11
1909: 	ctx.r11.s64 = ctx.r11.s16;
1910: 	// mr r3,r30
1911: 	ctx.r3.u64 = ctx.r30.u64;
1912: 	// stw r11,8(r29)
1913: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r11.u32);
1914: 	// bl 0x8246e328
1915: 	ctx.lr = 0x823FDEE8;
1916: 	sub_8246E328(ctx, base);
1917: 	// cmplwi r3,0
1918: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1919: 	// beq 0x823fdef8
1920: 	if (ctx.cr0.eq) goto loc_823FDEF8;
1921: 	// lha r11,18(r3)
1922: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 18));
1923: 	// b 0x823fdefc
1924: 	goto loc_823FDEFC;
1925: loc_823FDEF8:
1926: 	// li r11,0
1927: 	ctx.r11.s64 = 0;
1928: loc_823FDEFC:
1929: 	// extsh r11,r11
1930: 	ctx.r11.s64 = ctx.r11.s16;
1931: 	// mr r3,r30
1932: 	ctx.r3.u64 = ctx.r30.u64;
1933: 	// stw r11,12(r29)
1934: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r11.u32);
1935: 	// bl 0x8246e328
1936: 	ctx.lr = 0x823FDF0C;
1937: 	sub_8246E328(ctx, base);
1938: 	// cmplwi r3,0
1939: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1940: 	// beq 0x823fdf1c
1941: 	if (ctx.cr0.eq) goto loc_823FDF1C;
1942: 	// lha r11,16(r3)
1943: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 16));
1944: 	// b 0x823fdf20
1945: 	goto loc_823FDF20;
1946: loc_823FDF1C:
1947: 	// li r11,0
1948: 	ctx.r11.s64 = 0;
1949: loc_823FDF20:
1950: 	// extsh r11,r11
1951: 	ctx.r11.s64 = ctx.r11.s16;
1952: 	// mr r3,r30
1953: 	ctx.r3.u64 = ctx.r30.u64;
1954: 	// stw r11,16(r29)
1955: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r11.u32);
1956: 	// bl 0x8246e328
1957: 	ctx.lr = 0x823FDF30;
1958: 	sub_8246E328(ctx, base);
1959: 	// cmplwi r3,0
1960: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1961: 	// beq 0x823fdf40
1962: 	if (ctx.cr0.eq) goto loc_823FDF40;
1963: 	// lha r11,20(r3)
1964: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 20));
1965: 	// b 0x823fdf44
1966: 	goto loc_823FDF44;
1967: loc_823FDF40:
1968: 	// li r11,0
1969: 	ctx.r11.s64 = 0;
1970: loc_823FDF44:
1971: 	// extsh r11,r11
1972: 	ctx.r11.s64 = ctx.r11.s16;
1973: 	// mr r3,r30
1974: 	ctx.r3.u64 = ctx.r30.u64;
1975: 	// stw r11,20(r29)
1976: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r11.u32);
1977: 	// bl 0x8246e328
1978: 	ctx.lr = 0x823FDF54;
1979: 	sub_8246E328(ctx, base);
1980: 	// b 0x823fd9d4
1981: 	goto loc_823FD9D4;
1982: loc_823FDF58:
1983: 	// lis r31,-32110
1984: 	ctx.r31.s64 = -2104360960;
1985: 	// lwz r11,-9820(r31)
1986: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9820);
1987: 	// cmplwi cr6,r11,0
1988: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1989: 	// beq cr6,0x823fdf8c
1990: 	if (ctx.cr6.eq) goto loc_823FDF8C;
1991: 	// lwz r3,4(r11)
1992: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1993: 	// cmplwi cr6,r3,0
1994: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1995: 	// beq cr6,0x823fdf8c
1996: 	if (ctx.cr6.eq) goto loc_823FDF8C;
1997: 	// li r6,58
1998: 	ctx.r6.s64 = 58;
1999: 	// mr r5,r30
2000: 	ctx.r5.u64 = ctx.r30.u64;
2001: 	// addi r4,r11,12
2002: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2003: 	// bl 0x8246d8e8
2004: 	ctx.lr = 0x823FDF84;
2005: 	sub_8246D8E8(ctx, base);
2006: 	// lwz r11,-9820(r31)
2007: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9820);
2008: 	// b 0x823fdf90
2009: 	goto loc_823FDF90;
2010: loc_823FDF8C:
2011: 	// li r3,0
2012: 	ctx.r3.s64 = 0;
2013: loc_823FDF90:
2014: 	// cmplwi cr6,r3,0
2015: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2016: 	// beq cr6,0x823fdfa0
2017: 	if (ctx.cr6.eq) goto loc_823FDFA0;
2018: 	// lha r10,30(r3)
2019: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 30));
2020: 	// b 0x823fdfa4
2021: 	goto loc_823FDFA4;
2022: loc_823FDFA0:
2023: 	// li r10,0
2024: 	ctx.r10.s64 = 0;
2025: loc_823FDFA4:
2026: 	// stw r10,8(r29)
2027: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r10.u32);
2028: 	// cmplwi cr6,r11,0
2029: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2030: 	// beq cr6,0x823fdfd4
2031: 	if (ctx.cr6.eq) goto loc_823FDFD4;
2032: 	// lwz r3,4(r11)
2033: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2034: 	// cmplwi cr6,r3,0
2035: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2036: 	// beq cr6,0x823fdfd4
2037: 	if (ctx.cr6.eq) goto loc_823FDFD4;
2038: 	// li r6,58
2039: 	ctx.r6.s64 = 58;
2040: 	// mr r5,r30
2041: 	ctx.r5.u64 = ctx.r30.u64;
2042: 	// addi r4,r11,12
2043: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2044: 	// bl 0x8246d8e8
2045: 	ctx.lr = 0x823FDFCC;
2046: 	sub_8246D8E8(ctx, base);
2047: 	// lwz r11,-9820(r31)
2048: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9820);
2049: 	// b 0x823fdfd8
2050: 	goto loc_823FDFD8;
2051: loc_823FDFD4:
2052: 	// li r3,0
2053: 	ctx.r3.s64 = 0;
2054: loc_823FDFD8:
2055: 	// cmplwi cr6,r3,0
2056: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2057: 	// beq cr6,0x823fdfe8
2058: 	if (ctx.cr6.eq) goto loc_823FDFE8;
2059: 	// lha r10,34(r3)
2060: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 34));
2061: 	// b 0x823fdfec
2062: 	goto loc_823FDFEC;
2063: loc_823FDFE8:
2064: 	// li r10,0
2065: 	ctx.r10.s64 = 0;
2066: loc_823FDFEC:
2067: 	// stw r10,12(r29)
2068: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r10.u32);
2069: 	// cmplwi cr6,r11,0
2070: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2071: 	// beq cr6,0x823fe01c
2072: 	if (ctx.cr6.eq) goto loc_823FE01C;
2073: 	// lwz r3,4(r11)
2074: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2075: 	// cmplwi cr6,r3,0
2076: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2077: 	// beq cr6,0x823fe01c
2078: 	if (ctx.cr6.eq) goto loc_823FE01C;
2079: 	// li r6,58
2080: 	ctx.r6.s64 = 58;
2081: 	// mr r5,r30
2082: 	ctx.r5.u64 = ctx.r30.u64;
2083: 	// addi r4,r11,12
2084: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2085: 	// bl 0x8246d8e8
2086: 	ctx.lr = 0x823FE014;
2087: 	sub_8246D8E8(ctx, base);
2088: 	// lwz r11,-9820(r31)
2089: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9820);
2090: 	// b 0x823fe020
2091: 	goto loc_823FE020;
2092: loc_823FE01C:
2093: 	// li r3,0
2094: 	ctx.r3.s64 = 0;
2095: loc_823FE020:
2096: 	// cmplwi cr6,r3,0
2097: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2098: 	// beq cr6,0x823fe030
2099: 	if (ctx.cr6.eq) goto loc_823FE030;
2100: 	// lha r10,32(r3)
2101: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 32));
2102: 	// b 0x823fe034
2103: 	goto loc_823FE034;
2104: loc_823FE030:
2105: 	// li r10,0
2106: 	ctx.r10.s64 = 0;
2107: loc_823FE034:
2108: 	// stw r10,16(r29)
2109: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r10.u32);
2110: 	// cmplwi cr6,r11,0
2111: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2112: 	// beq cr6,0x823fe064
2113: 	if (ctx.cr6.eq) goto loc_823FE064;
2114: 	// lwz r3,4(r11)
2115: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2116: 	// cmplwi cr6,r3,0
2117: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2118: 	// beq cr6,0x823fe064
2119: 	if (ctx.cr6.eq) goto loc_823FE064;
2120: 	// li r6,58
2121: 	ctx.r6.s64 = 58;
2122: 	// mr r5,r30
2123: 	ctx.r5.u64 = ctx.r30.u64;
2124: 	// addi r4,r11,12
2125: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2126: 	// bl 0x8246d8e8
2127: 	ctx.lr = 0x823FE05C;
2128: 	sub_8246D8E8(ctx, base);
2129: 	// lwz r11,-9820(r31)
2130: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9820);
2131: 	// b 0x823fe068
2132: 	goto loc_823FE068;
2133: loc_823FE064:
2134: 	// li r3,0
2135: 	ctx.r3.s64 = 0;
2136: loc_823FE068:
2137: 	// cmplwi cr6,r3,0
2138: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2139: 	// beq cr6,0x823fe078
2140: 	if (ctx.cr6.eq) goto loc_823FE078;
2141: 	// lha r10,36(r3)
2142: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 36));
2143: 	// b 0x823fe07c
2144: 	goto loc_823FE07C;
2145: loc_823FE078:
2146: 	// li r10,0
2147: 	ctx.r10.s64 = 0;
2148: loc_823FE07C:
2149: 	// stw r10,20(r29)
2150: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r10.u32);
2151: 	// cmplwi cr6,r11,0
2152: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2153: 	// beq cr6,0x823fe0a8
2154: 	if (ctx.cr6.eq) goto loc_823FE0A8;
2155: 	// lwz r3,4(r11)
2156: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2157: 	// cmplwi cr6,r3,0
2158: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2159: 	// beq cr6,0x823fe0a8
2160: 	if (ctx.cr6.eq) goto loc_823FE0A8;
2161: 	// li r6,58
2162: 	ctx.r6.s64 = 58;
2163: 	// mr r5,r30
2164: 	ctx.r5.u64 = ctx.r30.u64;
2165: 	// addi r4,r11,12
2166: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2167: 	// bl 0x8246d8e8
2168: 	ctx.lr = 0x823FE0A4;
2169: 	sub_8246D8E8(ctx, base);
2170: 	// b 0x823fe0ac
2171: 	goto loc_823FE0AC;
2172: loc_823FE0A8:
2173: 	// li r3,0
2174: 	ctx.r3.s64 = 0;
2175: loc_823FE0AC:
2176: 	// cmplwi cr6,r3,0
2177: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2178: 	// beq cr6,0x823fe0bc
2179: 	if (ctx.cr6.eq) goto loc_823FE0BC;
2180: 	// lha r11,38(r3)
2181: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 38));
2182: 	// b 0x823fe0c0
2183: 	goto loc_823FE0C0;
2184: loc_823FE0BC:
2185: 	// li r11,0
2186: 	ctx.r11.s64 = 0;
2187: loc_823FE0C0:
2188: 	// stw r11,24(r29)
2189: 	REX_STORE_U32(ctx.r29.u32 + 24, ctx.r11.u32);
2190: loc_823FE0C4:
2191: 	// addi r1,r1,112
2192: 	ctx.r1.s64 = ctx.r1.s64 + 112;
2193: 	// b 0x8275670c
2194: 	__restgprlr_29(ctx, base);
2195: 	return;
2196: }

=== Candidate sub_823FE0D0 : harmonyrecomp_recomp.18.cpp:2198; score=0; hints= ===
2198: DEFINE_REX_FUNC(sub_823FE0D0) {
2199: 	REX_FUNC_PROLOGUE();
2200: 	uint32_t ea{};
2201: 	// mflr r12
2202: 	ctx.r12.u64 = ctx.lr;
2203: 	// bl 0x827566bc
2204: 	ctx.lr = 0x823FE0D8;
2205: 	__savegprlr_29(ctx, base);
2206: 	// stwu r1,-112(r1)
2207: 	ea = -112 + ctx.r1.u32;
2208: 	REX_STORE_U32(ea, ctx.r1.u32);
2209: 	ctx.r1.u32 = ea;
2210: 	// li r11,11
2211: 	ctx.r11.s64 = 11;
2212: 	// mr r29,r4
2213: 	ctx.r29.u64 = ctx.r4.u64;
2214: 	// addi r10,r4,-4
2215: 	ctx.r10.s64 = ctx.r4.s64 + -4;
2216: 	// li r9,0
2217: 	ctx.r9.s64 = 0;
2218: 	// mtctr r11
2219: 	ctx.ctr.u64 = ctx.r11.u64;
2220: loc_823FE0F0:
2221: 	// stwu r9,4(r10)
2222: 	ea = 4 + ctx.r10.u32;
2223: 	REX_STORE_U32(ea, ctx.r9.u32);
2224: 	ctx.r10.u32 = ea;
2225: 	// bdnz 0x823fe0f0
2226: 	--ctx.ctr.u64;
2227: 	if (ctx.ctr.u32 != 0) goto loc_823FE0F0;
2228: 	// lwz r11,260(r3)
2229: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 260);
2230: 	// lwz r10,256(r3)
2231: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 256);
2232: 	// subf r11,r10,r11
2233: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
2234: 	// srawi. r11,r11,2
2235: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
2236: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
2237: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
2238: 	// beq 0x823fe578
2239: 	if (ctx.cr0.eq) goto loc_823FE578;
2240: 	// lwz r11,208(r3)
2241: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 208);
2242: 	// lis r9,-32227
2243: 	ctx.r9.s64 = -2112028672;
2244: 	// rotlwi r8,r10,0
2245: 	ctx.r8.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
2246: 	// addi r7,r11,53
2247: 	ctx.r7.s64 = ctx.r11.s64 + 53;
2248: 	// addi r11,r9,18552
2249: 	ctx.r11.s64 = ctx.r9.s64 + 18552;
2250: 	// rlwinm r9,r7,2,0,29
2251: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r7.u32 | (ctx.r7.u64 << 32), 2) & 0xFFFFFFFC;
2252: 	// li r10,0
2253: 	ctx.r10.s64 = 0;
2254: 	// addi r11,r11,4
2255: 	ctx.r11.s64 = ctx.r11.s64 + 4;
2256: 	// lwzx r9,r9,r3
2257: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r3.u32);
2258: 	// rlwinm r9,r9,2,0,29
2259: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 2) & 0xFFFFFFFC;
2260: 	// lwzx r3,r9,r8
2261: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r8.u32);
2262: loc_823FE138:
2263: 	// lwz r9,0(r11)
2264: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
2265: 	// cmplw cr6,r3,r9
2266: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
2267: 	// blt cr6,0x823fe1bc
2268: 	if (ctx.cr6.lt) goto loc_823FE1BC;
2269: 	// addi r10,r10,1
2270: 	ctx.r10.s64 = ctx.r10.s64 + 1;
2271: 	// addi r11,r11,4
2272: 	ctx.r11.s64 = ctx.r11.s64 + 4;
2273: 	// cmplwi cr6,r10,16
2274: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 16, ctx.xer);
2275: 	// blt cr6,0x823fe138
2276: 	if (ctx.cr6.lt) goto loc_823FE138;
2277: 	// li r7,0
2278: 	ctx.r7.s64 = 0;
2279: loc_823FE158:
2280: 	// bl 0x823c8be8
2281: 	ctx.lr = 0x823FE15C;
2282: 	sub_823C8BE8(ctx, base);
2283: 	// mr r30,r3
2284: 	ctx.r30.u64 = ctx.r3.u64;
2285: 	// cmpwi cr6,r7,4
2286: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 4, ctx.xer);
2287: 	// beq cr6,0x823fe230
2288: 	if (ctx.cr6.eq) goto loc_823FE230;
2289: 	// cmpwi cr6,r7,6
2290: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 6, ctx.xer);
2291: 	// bne cr6,0x823fe578
2292: 	if (!ctx.cr6.eq) goto loc_823FE578;
2293: 	// bl 0x8246ea48
2294: 	ctx.lr = 0x823FE174;
2295: 	sub_8246EA48(ctx, base);
2296: 	// cmpwi cr6,r3,6
2297: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 6, ctx.xer);
2298: 	// bne cr6,0x823fe578
2299: 	if (!ctx.cr6.eq) goto loc_823FE578;
2300: 	// mr r3,r30
2301: 	ctx.r3.u64 = ctx.r30.u64;
2302: 	// bl 0x8246eab0
2303: 	ctx.lr = 0x823FE184;
2304: 	sub_8246EAB0(ctx, base);
2305: 	// clrlwi r11,r3,16
2306: 	ctx.r11.u64 = ctx.r3.u32 & 0xFFFF;
2307: 	// addi r11,r11,-47
2308: 	ctx.r11.s64 = ctx.r11.s64 + -47;
2309: 	// cmplwi cr6,r11,10
2310: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 10, ctx.xer);
2311: 	// bgt cr6,0x823fe578
2312: 	if (ctx.cr6.gt) goto loc_823FE578;
2313: 	// lis r12,-32226
2314: 	ctx.r12.s64 = -2111963136;
2315: 	// addi r12,r12,-4960
2316: 	ctx.r12.s64 = ctx.r12.s64 + -4960;
2317: 	// lbzx r0,r12,r11
2318: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r11.u32);
2319: 	// rlwinm r0,r0,2,0,29
2320: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r0.u32 | (ctx.r0.u64 << 32), 2) & 0xFFFFFFFC;
2321: 	// lis r12,-32192
2322: 	ctx.r12.s64 = -2109734912;
2323: 	// nop 
2324: 	// addi r12,r12,-7748
2325: 	ctx.r12.s64 = ctx.r12.s64 + -7748;
2326: 	// add r12,r12,r0
2327: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
2328: 	// mtctr r12
2329: 	ctx.ctr.u64 = ctx.r12.u64;
2330: 	// bctr 
2331: 	switch (ctx.r11.u32) {
2332: 	case 0:
2333: 		goto loc_823FE1C4;
2334: 	case 1:
2335: 		goto loc_823FE1CC;
2336: 	case 2:
2337: 		goto loc_823FE1D4;
2338: 	case 3:
2339: 		goto loc_823FE1DC;
2340: 	case 4:
2341: 		goto loc_823FE1E4;
2342: 	case 5:
2343: 		goto loc_823FE1EC;
2344: 	case 6:
2345: 		goto loc_823FE1F4;
2346: 	case 7:
2347: 		goto loc_823FE1FC;
2348: 	case 8:
2349: 		goto loc_823FE204;
2350: 	case 9:
2351: 		goto loc_823FE20C;
2352: 	case 10:
2353: 		goto loc_823FE214;
2354: 	default:
2355: 		__builtin_trap(); // Switch case out of range
2356: 	}
2357: loc_823FE1BC:
2358: 	// mr r7,r10
2359: 	ctx.r7.u64 = ctx.r10.u64;
2360: 	// b 0x823fe158
2361: 	goto loc_823FE158;
2362: loc_823FE1C4:
2363: 	// li r31,4
2364: 	ctx.r31.s64 = 4;
2365: 	// b 0x823fe218
2366: 	goto loc_823FE218;
2367: loc_823FE1CC:
2368: 	// li r31,0
2369: 	ctx.r31.s64 = 0;
2370: 	// b 0x823fe218
2371: 	goto loc_823FE218;
2372: loc_823FE1D4:
2373: 	// li r31,8
2374: 	ctx.r31.s64 = 8;
2375: 	// b 0x823fe218
2376: 	goto loc_823FE218;
2377: loc_823FE1DC:
2378: 	// li r31,1
2379: 	ctx.r31.s64 = 1;
2380: 	// b 0x823fe218
2381: 	goto loc_823FE218;
2382: loc_823FE1E4:
2383: 	// li r31,5
2384: 	ctx.r31.s64 = 5;
2385: 	// b 0x823fe218
2386: 	goto loc_823FE218;
2387: loc_823FE1EC:
2388: 	// li r31,9
2389: 	ctx.r31.s64 = 9;
2390: 	// b 0x823fe218
2391: 	goto loc_823FE218;
2392: loc_823FE1F4:
2393: 	// li r31,6
2394: 	ctx.r31.s64 = 6;
2395: 	// b 0x823fe218
2396: 	goto loc_823FE218;
2397: loc_823FE1FC:
2398: 	// li r31,10
2399: 	ctx.r31.s64 = 10;
2400: 	// b 0x823fe218
2401: 	goto loc_823FE218;
2402: loc_823FE204:
2403: 	// li r31,7
2404: 	ctx.r31.s64 = 7;
2405: 	// b 0x823fe218
2406: 	goto loc_823FE218;
2407: loc_823FE20C:
2408: 	// li r31,3
2409: 	ctx.r31.s64 = 3;
2410: 	// b 0x823fe218
2411: 	goto loc_823FE218;
2412: loc_823FE214:
2413: 	// li r31,2
2414: 	ctx.r31.s64 = 2;
2415: loc_823FE218:
2416: 	// mr r3,r30
2417: 	ctx.r3.u64 = ctx.r30.u64;
2418: 	// bl 0x8246eb20
2419: 	ctx.lr = 0x823FE220;
2420: 	sub_8246EB20(ctx, base);
2421: 	// rlwinm r11,r31,2,0,29
2422: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r31.u32 | (ctx.r31.u64 << 32), 2) & 0xFFFFFFFC;
2423: 	// extsh r10,r3
2424: 	ctx.r10.s64 = ctx.r3.s16;
2425: 	// stwx r10,r11,r29
2426: 	REX_STORE_U32(ctx.r11.u32 + ctx.r29.u32, ctx.r10.u32);
2427: 	// b 0x823fe578
2428: 	goto loc_823FE578;
2429: loc_823FE230:
2430: 	// lis r31,-32110
2431: 	ctx.r31.s64 = -2104360960;
2432: 	// lwz r11,-9852(r31)
2433: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2434: 	// cmplwi cr6,r11,0
2435: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2436: 	// beq cr6,0x823fe264
2437: 	if (ctx.cr6.eq) goto loc_823FE264;
2438: 	// lwz r3,4(r11)
2439: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2440: 	// cmplwi cr6,r3,0
2441: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2442: 	// beq cr6,0x823fe264
2443: 	if (ctx.cr6.eq) goto loc_823FE264;
2444: 	// li r6,78
2445: 	ctx.r6.s64 = 78;
2446: 	// mr r5,r30
2447: 	ctx.r5.u64 = ctx.r30.u64;
2448: 	// addi r4,r11,12
2449: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2450: 	// bl 0x8246d8e8
2451: 	ctx.lr = 0x823FE25C;
2452: 	sub_8246D8E8(ctx, base);
2453: 	// lwz r11,-9852(r31)
2454: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2455: 	// b 0x823fe268
2456: 	goto loc_823FE268;
2457: loc_823FE264:
2458: 	// li r3,0
2459: 	ctx.r3.s64 = 0;
2460: loc_823FE268:
2461: 	// cmplwi cr6,r3,0
2462: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2463: 	// beq cr6,0x823fe278
2464: 	if (ctx.cr6.eq) goto loc_823FE278;
2465: 	// lha r10,22(r3)
2466: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 22));
2467: 	// b 0x823fe27c
2468: 	goto loc_823FE27C;
2469: loc_823FE278:
2470: 	// li r10,0
2471: 	ctx.r10.s64 = 0;
2472: loc_823FE27C:
2473: 	// extsh r10,r10
2474: 	ctx.r10.s64 = ctx.r10.s16;
2475: 	// cmplwi cr6,r11,0
2476: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2477: 	// stw r10,0(r29)
2478: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r10.u32);
2479: 	// beq cr6,0x823fe2b0
2480: 	if (ctx.cr6.eq) goto loc_823FE2B0;
2481: 	// lwz r3,4(r11)
2482: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2483: 	// cmplwi cr6,r3,0
2484: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2485: 	// beq cr6,0x823fe2b0
2486: 	if (ctx.cr6.eq) goto loc_823FE2B0;
2487: 	// li r6,78
2488: 	ctx.r6.s64 = 78;
2489: 	// mr r5,r30
2490: 	ctx.r5.u64 = ctx.r30.u64;
2491: 	// addi r4,r11,12
2492: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2493: 	// bl 0x8246d8e8
2494: 	ctx.lr = 0x823FE2A8;
2495: 	sub_8246D8E8(ctx, base);
2496: 	// lwz r11,-9852(r31)
2497: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2498: 	// b 0x823fe2b4
2499: 	goto loc_823FE2B4;
2500: loc_823FE2B0:
2501: 	// li r3,0
2502: 	ctx.r3.s64 = 0;
2503: loc_823FE2B4:
2504: 	// cmplwi cr6,r3,0
2505: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2506: 	// beq cr6,0x823fe2c4
2507: 	if (ctx.cr6.eq) goto loc_823FE2C4;
2508: 	// lha r10,26(r3)
2509: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 26));
2510: 	// b 0x823fe2c8
2511: 	goto loc_823FE2C8;
2512: loc_823FE2C4:
2513: 	// li r10,0
2514: 	ctx.r10.s64 = 0;
2515: loc_823FE2C8:
2516: 	// extsh r10,r10
2517: 	ctx.r10.s64 = ctx.r10.s16;
2518: 	// cmplwi cr6,r11,0
2519: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2520: 	// stw r10,4(r29)
2521: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r10.u32);
2522: 	// beq cr6,0x823fe2fc
2523: 	if (ctx.cr6.eq) goto loc_823FE2FC;
2524: 	// lwz r3,4(r11)
2525: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2526: 	// cmplwi cr6,r3,0
2527: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2528: 	// beq cr6,0x823fe2fc
2529: 	if (ctx.cr6.eq) goto loc_823FE2FC;
2530: 	// li r6,78
2531: 	ctx.r6.s64 = 78;
2532: 	// mr r5,r30
2533: 	ctx.r5.u64 = ctx.r30.u64;
2534: 	// addi r4,r11,12
2535: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2536: 	// bl 0x8246d8e8
2537: 	ctx.lr = 0x823FE2F4;
2538: 	sub_8246D8E8(ctx, base);
2539: 	// lwz r11,-9852(r31)
2540: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2541: 	// b 0x823fe300
2542: 	goto loc_823FE300;
2543: loc_823FE2FC:
2544: 	// li r3,0
2545: 	ctx.r3.s64 = 0;
2546: loc_823FE300:
2547: 	// cmplwi cr6,r3,0
2548: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2549: 	// beq cr6,0x823fe310
2550: 	if (ctx.cr6.eq) goto loc_823FE310;
2551: 	// lha r10,40(r3)
2552: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 40));
2553: 	// b 0x823fe314
2554: 	goto loc_823FE314;
2555: loc_823FE310:
2556: 	// li r10,0
2557: 	ctx.r10.s64 = 0;
2558: loc_823FE314:
2559: 	// extsh r10,r10
2560: 	ctx.r10.s64 = ctx.r10.s16;
2561: 	// cmplwi cr6,r11,0
2562: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2563: 	// stw r10,8(r29)
2564: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r10.u32);
2565: 	// beq cr6,0x823fe348
2566: 	if (ctx.cr6.eq) goto loc_823FE348;
2567: 	// lwz r3,4(r11)
2568: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2569: 	// cmplwi cr6,r3,0
2570: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2571: 	// beq cr6,0x823fe348
2572: 	if (ctx.cr6.eq) goto loc_823FE348;
2573: 	// li r6,78
2574: 	ctx.r6.s64 = 78;
2575: 	// mr r5,r30
2576: 	ctx.r5.u64 = ctx.r30.u64;
2577: 	// addi r4,r11,12
2578: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2579: 	// bl 0x8246d8e8
2580: 	ctx.lr = 0x823FE340;
2581: 	sub_8246D8E8(ctx, base);
2582: 	// lwz r11,-9852(r31)
2583: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2584: 	// b 0x823fe34c
2585: 	goto loc_823FE34C;
2586: loc_823FE348:
2587: 	// li r3,0
2588: 	ctx.r3.s64 = 0;
2589: loc_823FE34C:
2590: 	// cmplwi cr6,r3,0
2591: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2592: 	// beq cr6,0x823fe35c
2593: 	if (ctx.cr6.eq) goto loc_823FE35C;
2594: 	// lha r10,36(r3)
2595: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 36));
2596: 	// b 0x823fe360
2597: 	goto loc_823FE360;
2598: loc_823FE35C:
2599: 	// li r10,0
2600: 	ctx.r10.s64 = 0;
2601: loc_823FE360:
2602: 	// extsh r10,r10
2603: 	ctx.r10.s64 = ctx.r10.s16;
2604: 	// cmplwi cr6,r11,0
2605: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2606: 	// stw r10,12(r29)
2607: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r10.u32);
2608: 	// beq cr6,0x823fe394
2609: 	if (ctx.cr6.eq) goto loc_823FE394;
2610: 	// lwz r3,4(r11)
2611: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2612: 	// cmplwi cr6,r3,0
2613: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2614: 	// beq cr6,0x823fe394
2615: 	if (ctx.cr6.eq) goto loc_823FE394;
2616: 	// li r6,78
2617: 	ctx.r6.s64 = 78;
2618: 	// mr r5,r30
2619: 	ctx.r5.u64 = ctx.r30.u64;
2620: 	// addi r4,r11,12
2621: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2622: 	// bl 0x8246d8e8
2623: 	ctx.lr = 0x823FE38C;
2624: 	sub_8246D8E8(ctx, base);
2625: 	// lwz r11,-9852(r31)
2626: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2627: 	// b 0x823fe398
2628: 	goto loc_823FE398;
2629: loc_823FE394:
2630: 	// li r3,0
2631: 	ctx.r3.s64 = 0;
2632: loc_823FE398:
2633: 	// cmplwi cr6,r3,0
2634: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2635: 	// beq cr6,0x823fe3a8
2636: 	if (ctx.cr6.eq) goto loc_823FE3A8;
2637: 	// lha r10,20(r3)
2638: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 20));
2639: 	// b 0x823fe3ac
2640: 	goto loc_823FE3AC;
2641: loc_823FE3A8:
2642: 	// li r10,0
2643: 	ctx.r10.s64 = 0;
2644: loc_823FE3AC:
2645: 	// extsh r10,r10
2646: 	ctx.r10.s64 = ctx.r10.s16;
2647: 	// cmplwi cr6,r11,0
2648: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2649: 	// stw r10,16(r29)
2650: 	REX_STORE_U32(ctx.r29.u32 + 16, ctx.r10.u32);
2651: 	// beq cr6,0x823fe3e0
2652: 	if (ctx.cr6.eq) goto loc_823FE3E0;
2653: 	// lwz r3,4(r11)
2654: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2655: 	// cmplwi cr6,r3,0
2656: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2657: 	// beq cr6,0x823fe3e0
2658: 	if (ctx.cr6.eq) goto loc_823FE3E0;
2659: 	// li r6,78
2660: 	ctx.r6.s64 = 78;
2661: 	// mr r5,r30
2662: 	ctx.r5.u64 = ctx.r30.u64;
2663: 	// addi r4,r11,12
2664: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2665: 	// bl 0x8246d8e8
2666: 	ctx.lr = 0x823FE3D8;
2667: 	sub_8246D8E8(ctx, base);
2668: 	// lwz r11,-9852(r31)
2669: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2670: 	// b 0x823fe3e4
2671: 	goto loc_823FE3E4;
2672: loc_823FE3E0:
2673: 	// li r3,0
2674: 	ctx.r3.s64 = 0;
2675: loc_823FE3E4:
2676: 	// cmplwi cr6,r3,0
2677: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2678: 	// beq cr6,0x823fe3f4
2679: 	if (ctx.cr6.eq) goto loc_823FE3F4;
2680: 	// lha r10,28(r3)
2681: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 28));
2682: 	// b 0x823fe3f8
2683: 	goto loc_823FE3F8;
2684: loc_823FE3F4:
2685: 	// li r10,0
2686: 	ctx.r10.s64 = 0;
2687: loc_823FE3F8:
2688: 	// extsh r10,r10
2689: 	ctx.r10.s64 = ctx.r10.s16;
2690: 	// cmplwi cr6,r11,0
2691: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2692: 	// stw r10,20(r29)
2693: 	REX_STORE_U32(ctx.r29.u32 + 20, ctx.r10.u32);
2694: 	// beq cr6,0x823fe42c
2695: 	if (ctx.cr6.eq) goto loc_823FE42C;
2696: 	// lwz r3,4(r11)
2697: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2698: 	// cmplwi cr6,r3,0
2699: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2700: 	// beq cr6,0x823fe42c
2701: 	if (ctx.cr6.eq) goto loc_823FE42C;
2702: 	// li r6,78
2703: 	ctx.r6.s64 = 78;
2704: 	// mr r5,r30
2705: 	ctx.r5.u64 = ctx.r30.u64;
2706: 	// addi r4,r11,12
2707: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2708: 	// bl 0x8246d8e8
2709: 	ctx.lr = 0x823FE424;
2710: 	sub_8246D8E8(ctx, base);
2711: 	// lwz r11,-9852(r31)
2712: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2713: 	// b 0x823fe430
2714: 	goto loc_823FE430;
2715: loc_823FE42C:
2716: 	// li r3,0
2717: 	ctx.r3.s64 = 0;
2718: loc_823FE430:
2719: 	// cmplwi cr6,r3,0
2720: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2721: 	// beq cr6,0x823fe440
2722: 	if (ctx.cr6.eq) goto loc_823FE440;
2723: 	// lha r10,32(r3)
2724: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 32));
2725: 	// b 0x823fe444
2726: 	goto loc_823FE444;
2727: loc_823FE440:
2728: 	// li r10,0
2729: 	ctx.r10.s64 = 0;
2730: loc_823FE444:
2731: 	// extsh r10,r10
2732: 	ctx.r10.s64 = ctx.r10.s16;
2733: 	// cmplwi cr6,r11,0
2734: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2735: 	// stw r10,24(r29)
2736: 	REX_STORE_U32(ctx.r29.u32 + 24, ctx.r10.u32);
2737: 	// beq cr6,0x823fe478
2738: 	if (ctx.cr6.eq) goto loc_823FE478;
2739: 	// lwz r3,4(r11)
2740: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2741: 	// cmplwi cr6,r3,0
2742: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2743: 	// beq cr6,0x823fe478
2744: 	if (ctx.cr6.eq) goto loc_823FE478;
2745: 	// li r6,78
2746: 	ctx.r6.s64 = 78;
2747: 	// mr r5,r30
2748: 	ctx.r5.u64 = ctx.r30.u64;
2749: 	// addi r4,r11,12
2750: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2751: 	// bl 0x8246d8e8
2752: 	ctx.lr = 0x823FE470;
2753: 	sub_8246D8E8(ctx, base);
2754: 	// lwz r11,-9852(r31)
2755: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2756: 	// b 0x823fe47c
2757: 	goto loc_823FE47C;
2758: loc_823FE478:
2759: 	// li r3,0
2760: 	ctx.r3.s64 = 0;
2761: loc_823FE47C:
2762: 	// cmplwi cr6,r3,0
2763: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2764: 	// beq cr6,0x823fe48c
2765: 	if (ctx.cr6.eq) goto loc_823FE48C;
2766: 	// lha r10,38(r3)
2767: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 38));
2768: 	// b 0x823fe490
2769: 	goto loc_823FE490;
2770: loc_823FE48C:
2771: 	// li r10,0
2772: 	ctx.r10.s64 = 0;
2773: loc_823FE490:
2774: 	// extsh r10,r10
2775: 	ctx.r10.s64 = ctx.r10.s16;
2776: 	// cmplwi cr6,r11,0
2777: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2778: 	// stw r10,28(r29)
2779: 	REX_STORE_U32(ctx.r29.u32 + 28, ctx.r10.u32);
2780: 	// beq cr6,0x823fe4c4
2781: 	if (ctx.cr6.eq) goto loc_823FE4C4;
2782: 	// lwz r3,4(r11)
2783: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2784: 	// cmplwi cr6,r3,0
2785: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2786: 	// beq cr6,0x823fe4c4
2787: 	if (ctx.cr6.eq) goto loc_823FE4C4;
2788: 	// li r6,78
2789: 	ctx.r6.s64 = 78;
2790: 	// mr r5,r30
2791: 	ctx.r5.u64 = ctx.r30.u64;
2792: 	// addi r4,r11,12
2793: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2794: 	// bl 0x8246d8e8
2795: 	ctx.lr = 0x823FE4BC;
2796: 	sub_8246D8E8(ctx, base);
2797: 	// lwz r11,-9852(r31)
2798: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2799: 	// b 0x823fe4c8
2800: 	goto loc_823FE4C8;
2801: loc_823FE4C4:
2802: 	// li r3,0
2803: 	ctx.r3.s64 = 0;
2804: loc_823FE4C8:
2805: 	// cmplwi cr6,r3,0
2806: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2807: 	// beq cr6,0x823fe4d8
2808: 	if (ctx.cr6.eq) goto loc_823FE4D8;
2809: 	// lha r10,24(r3)
2810: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 24));
2811: 	// b 0x823fe4dc
2812: 	goto loc_823FE4DC;
2813: loc_823FE4D8:
2814: 	// li r10,0
2815: 	ctx.r10.s64 = 0;
2816: loc_823FE4DC:
2817: 	// extsh r10,r10
2818: 	ctx.r10.s64 = ctx.r10.s16;
2819: 	// cmplwi cr6,r11,0
2820: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2821: 	// stw r10,32(r29)
2822: 	REX_STORE_U32(ctx.r29.u32 + 32, ctx.r10.u32);
2823: 	// beq cr6,0x823fe510
2824: 	if (ctx.cr6.eq) goto loc_823FE510;
2825: 	// lwz r3,4(r11)
2826: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2827: 	// cmplwi cr6,r3,0
2828: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2829: 	// beq cr6,0x823fe510
2830: 	if (ctx.cr6.eq) goto loc_823FE510;
2831: 	// li r6,78
2832: 	ctx.r6.s64 = 78;
2833: 	// mr r5,r30
2834: 	ctx.r5.u64 = ctx.r30.u64;
2835: 	// addi r4,r11,12
2836: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2837: 	// bl 0x8246d8e8
2838: 	ctx.lr = 0x823FE508;
2839: 	sub_8246D8E8(ctx, base);
2840: 	// lwz r11,-9852(r31)
2841: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9852);
2842: 	// b 0x823fe514
2843: 	goto loc_823FE514;
2844: loc_823FE510:
2845: 	// li r3,0
2846: 	ctx.r3.s64 = 0;
2847: loc_823FE514:
2848: 	// cmplwi cr6,r3,0
2849: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2850: 	// beq cr6,0x823fe524
2851: 	if (ctx.cr6.eq) goto loc_823FE524;
2852: 	// lha r10,30(r3)
2853: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 30));
2854: 	// b 0x823fe528
2855: 	goto loc_823FE528;
2856: loc_823FE524:
2857: 	// li r10,0
2858: 	ctx.r10.s64 = 0;
2859: loc_823FE528:
2860: 	// extsh r10,r10
2861: 	ctx.r10.s64 = ctx.r10.s16;
2862: 	// cmplwi cr6,r11,0
2863: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2864: 	// stw r10,36(r29)
2865: 	REX_STORE_U32(ctx.r29.u32 + 36, ctx.r10.u32);
2866: 	// beq cr6,0x823fe558
2867: 	if (ctx.cr6.eq) goto loc_823FE558;
2868: 	// lwz r3,4(r11)
2869: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2870: 	// cmplwi cr6,r3,0
2871: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2872: 	// beq cr6,0x823fe558
2873: 	if (ctx.cr6.eq) goto loc_823FE558;
2874: 	// li r6,78
2875: 	ctx.r6.s64 = 78;
2876: 	// mr r5,r30
2877: 	ctx.r5.u64 = ctx.r30.u64;
2878: 	// addi r4,r11,12
2879: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2880: 	// bl 0x8246d8e8
2881: 	ctx.lr = 0x823FE554;
2882: 	sub_8246D8E8(ctx, base);
2883: 	// b 0x823fe55c
2884: 	goto loc_823FE55C;
2885: loc_823FE558:
2886: 	// li r3,0
2887: 	ctx.r3.s64 = 0;
2888: loc_823FE55C:
2889: 	// cmplwi cr6,r3,0
2890: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2891: 	// beq cr6,0x823fe56c
2892: 	if (ctx.cr6.eq) goto loc_823FE56C;
2893: 	// lha r11,34(r3)
2894: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 34));
2895: 	// b 0x823fe570
2896: 	goto loc_823FE570;
2897: loc_823FE56C:
2898: 	// li r11,0
2899: 	ctx.r11.s64 = 0;
2900: loc_823FE570:
2901: 	// extsh r11,r11
2902: 	ctx.r11.s64 = ctx.r11.s16;
2903: 	// stw r11,40(r29)
2904: 	REX_STORE_U32(ctx.r29.u32 + 40, ctx.r11.u32);
2905: loc_823FE578:
2906: 	// addi r1,r1,112
2907: 	ctx.r1.s64 = ctx.r1.s64 + 112;
2908: 	// b 0x8275670c
2909: 	__restgprlr_29(ctx, base);
2910: 	return;
2911: }

````
<!-- END TRANSCRIPT: armor-text-lookup-20261128-200734.txt -->

## armor-text-id-callers-20261128-201035.txt

Historical project path: `harmonyrecomp/research/armor-text-id-callers-20261128-201035.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `e361353835a2865765a5e09f1840995f6ed14f1bc5cccf95d4817582f3aa93b8`  
Normalized transcript SHA-256: `129058cb504a241c8011c8a9d57e2722db0366a04adde0e3de358e8d03b68c56`

<!-- BEGIN TRANSCRIPT: armor-text-id-callers-20261128-201035.txt -->
````text
Read-only armor text-ID investigation; static code is not proof of runtime behavior.
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Files: 66; maximum displayed caller contexts per target: 20
Call-site contexts may omit surrounding control flow. Indirect calls are not included.

=== Definition sub_823C8C40 : harmonyrecomp_recomp.16.cpp:16457 ===
16457: DEFINE_REX_FUNC(sub_823C8C40) {
16458: 	REX_FUNC_PROLOGUE();
16459: 	uint32_t ea{};
16460: 	// mflr r12
16461: 	ctx.r12.u64 = ctx.lr;
16462: 	// stw r12,-8(r1)
16463: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16464: 	// stwu r1,-96(r1)
16465: 	ea = -96 + ctx.r1.u32;
16466: 	REX_STORE_U32(ea, ctx.r1.u32);
16467: 	ctx.r1.u32 = ea;
16468: 	// lis r10,-32227
16469: 	ctx.r10.s64 = -2112028672;
16470: 	// li r11,0
16471: 	ctx.r11.s64 = 0;
16472: 	// addi r10,r10,18552
16473: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
16474: 	// addi r10,r10,4
16475: 	ctx.r10.s64 = ctx.r10.s64 + 4;
16476: loc_823C8C5C:
16477: 	// lwz r9,0(r10)
16478: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
16479: 	// cmplw cr6,r3,r9
16480: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
16481: 	// blt cr6,0x823c8cb8
16482: 	if (ctx.cr6.lt) goto loc_823C8CB8;
16483: 	// addi r11,r11,1
16484: 	ctx.r11.s64 = ctx.r11.s64 + 1;
16485: 	// addi r10,r10,4
16486: 	ctx.r10.s64 = ctx.r10.s64 + 4;
16487: 	// cmplwi cr6,r11,16
16488: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
16489: 	// blt cr6,0x823c8c5c
16490: 	if (ctx.cr6.lt) goto loc_823C8C5C;
16491: 	// li r7,0
16492: 	ctx.r7.s64 = 0;
16493: loc_823C8C7C:
16494: 	// bl 0x823c8be8
16495: 	ctx.lr = 0x823C8C80;
16496: 	sub_823C8BE8(ctx, base);
16497: 	// addi r11,r7,-3
16498: 	ctx.r11.s64 = ctx.r7.s64 + -3;
16499: 	// mr r5,r3
16500: 	ctx.r5.u64 = ctx.r3.u64;
16501: 	// cmplwi cr6,r11,11
16502: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 11, ctx.xer);
16503: 	// bgt cr6,0x823c8d3c
16504: 	if (ctx.cr6.gt) goto loc_823C8D3C;
16505: 	// lis r12,-32226
16506: 	ctx.r12.s64 = -2111963136;
16507: 	// addi r12,r12,-5032
16508: 	ctx.r12.s64 = ctx.r12.s64 + -5032;
16509: 	// lbzx r0,r12,r11
16510: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r11.u32);
16511: 	// lis r12,-32195
16512: 	ctx.r12.s64 = -2109931520;
16513: 	// nop 
16514: 	// addi r12,r12,-29512
16515: 	ctx.r12.s64 = ctx.r12.s64 + -29512;
16516: 	// nop 
16517: 	// add r12,r12,r0
16518: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
16519: 	// mtctr r12
16520: 	ctx.ctr.u64 = ctx.r12.u64;
16521: 	// bctr 
16522: 	switch (ctx.r11.u32) {
16523: 	case 0:
16524: 		goto loc_823C8CC0;
16525: 	case 1:
16526: 		goto loc_823C8CE8;
16527: 	case 2:
16528: 		goto loc_823C8CF4;
16529: 	case 3:
16530: 		goto loc_823C8D00;
16531: 	case 4:
16532: 		goto loc_823C8D3C;
16533: 	case 5:
16534: 		goto loc_823C8D0C;
16535: 	case 6:
16536: 		goto loc_823C8D18;
16537: 	case 7:
16538: 		goto loc_823C8D3C;
16539: 	case 8:
16540: 		goto loc_823C8D3C;
16541: 	case 9:
16542: 		goto loc_823C8D3C;
16543: 	case 10:
16544: 		goto loc_823C8D24;
16545: 	case 11:
16546: 		goto loc_823C8D30;
16547: 	default:
16548: 		__builtin_trap(); // Switch case out of range
16549: 	}
16550: loc_823C8CB8:
16551: 	// mr r7,r11
16552: 	ctx.r7.u64 = ctx.r11.u64;
16553: 	// b 0x823c8c7c
16554: 	goto loc_823C8C7C;
16555: loc_823C8CC0:
16556: 	// lis r11,-32110
16557: 	ctx.r11.s64 = -2104360960;
16558: 	// lwz r11,-9872(r11)
16559: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
16560: loc_823C8CC8:
16561: 	// cmplwi cr6,r11,0
16562: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16563: 	// bne cr6,0x823c8cd8
16564: 	if (!ctx.cr6.eq) goto loc_823C8CD8;
16565: 	// li r3,-1
16566: 	ctx.r3.s64 = -1;
16567: 	// b 0x823c8d40
16568: 	goto loc_823C8D40;
16569: loc_823C8CD8:
16570: 	// addi r4,r11,12
16571: 	ctx.r4.s64 = ctx.r11.s64 + 12;
16572: 	// lwz r3,4(r11)
16573: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
16574: 	// bl 0x8246d740
16575: 	ctx.lr = 0x823C8CE4;
16576: 	sub_8246D740(ctx, base);
16577: 	// b 0x823c8d40
16578: 	goto loc_823C8D40;
16579: loc_823C8CE8:
16580: 	// lis r11,-32110
16581: 	ctx.r11.s64 = -2104360960;
16582: 	// lwz r11,-9852(r11)
16583: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
16584: 	// b 0x823c8cc8
16585: 	goto loc_823C8CC8;
16586: loc_823C8CF4:
16587: 	// lis r11,-32110
16588: 	ctx.r11.s64 = -2104360960;
16589: 	// lwz r11,-9876(r11)
16590: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
16591: 	// b 0x823c8cc8
16592: 	goto loc_823C8CC8;
16593: loc_823C8D00:
16594: 	// lis r11,-32110
16595: 	ctx.r11.s64 = -2104360960;
16596: 	// lwz r11,-9836(r11)
16597: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
16598: 	// b 0x823c8cc8
16599: 	goto loc_823C8CC8;
16600: loc_823C8D0C:
16601: 	// lis r11,-32110
16602: 	ctx.r11.s64 = -2104360960;
16603: 	// lwz r11,-9848(r11)
16604: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9848);
16605: 	// b 0x823c8cc8
16606: 	goto loc_823C8CC8;
16607: loc_823C8D18:
16608: 	// lis r11,-32110
16609: 	ctx.r11.s64 = -2104360960;
16610: 	// lwz r11,-9856(r11)
16611: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
16612: 	// b 0x823c8cc8
16613: 	goto loc_823C8CC8;
16614: loc_823C8D24:
16615: 	// lis r11,-32110
16616: 	ctx.r11.s64 = -2104360960;
16617: 	// lwz r11,-9820(r11)
16618: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
16619: 	// b 0x823c8cc8
16620: 	goto loc_823C8CC8;
16621: loc_823C8D30:
16622: 	// lis r11,-32110
16623: 	ctx.r11.s64 = -2104360960;
16624: 	// lwz r11,-9832(r11)
16625: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9832);
16626: 	// b 0x823c8cc8
16627: 	goto loc_823C8CC8;
16628: loc_823C8D3C:
16629: 	// li r3,0
16630: 	ctx.r3.s64 = 0;
16631: loc_823C8D40:
16632: 	// addi r1,r1,96
16633: 	ctx.r1.s64 = ctx.r1.s64 + 96;
16634: 	// lwz r12,-8(r1)
16635: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16636: 	// mtlr r12
16637: 	ctx.lr = ctx.r12.u64;
16638: 	// blr 
16639: 	return;
16640: }

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:6865 ===
6845: 	return;
6846: }
6847: 
6848: DEFINE_REX_FUNC(sub_823E0A10) {
6849: 	REX_FUNC_PROLOGUE();
6850: 	uint32_t ea{};
6851: 	// mflr r12
6852: 	ctx.r12.u64 = ctx.lr;
6853: 	// stw r12,-8(r1)
6854: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
6855: 	// std r31,-16(r1)
6856: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
6857: 	// stwu r1,-608(r1)
6858: 	ea = -608 + ctx.r1.u32;
6859: 	REX_STORE_U32(ea, ctx.r1.u32);
6860: 	ctx.r1.u32 = ea;
6861: 	// mr r31,r4
6862: 	ctx.r31.u64 = ctx.r4.u64;
6863: 	// bl 0x823c8d50
6864: 	ctx.lr = 0x823E0A28;
6865: 	sub_823C8D50(ctx, base);
6866: 	// mr r5,r3
6867: 	ctx.r5.u64 = ctx.r3.u64;
6868: 	// li r4,256
6869: 	ctx.r4.s64 = 256;
6870: 	// addi r3,r1,336
6871: 	ctx.r3.s64 = ctx.r1.s64 + 336;
6872: 	// bl 0x823dc188
6873: 	ctx.lr = 0x823E0A38;
6874: 	sub_823DC188(ctx, base);
6875: 	// mr r3,r31
6876: 	ctx.r3.u64 = ctx.r31.u64;
6877: 	// bl 0x823c8d50
6878: 	ctx.lr = 0x823E0A40;
6879: 	sub_823C8D50(ctx, base);
6880: 	// mr r5,r3
6881: 	ctx.r5.u64 = ctx.r3.u64;
6882: 	// li r4,256
6883: 	ctx.r4.s64 = 256;
6884: 	// addi r3,r1,80
6885: 	ctx.r3.s64 = ctx.r1.s64 + 80;
6886: 	// bl 0x823dc188
6887: 	ctx.lr = 0x823E0A50;
6888: 	sub_823DC188(ctx, base);
6889: 	// addi r10,r1,80

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:6879 ===
6859: 	REX_STORE_U32(ea, ctx.r1.u32);
6860: 	ctx.r1.u32 = ea;
6861: 	// mr r31,r4
6862: 	ctx.r31.u64 = ctx.r4.u64;
6863: 	// bl 0x823c8d50
6864: 	ctx.lr = 0x823E0A28;
6865: 	sub_823C8D50(ctx, base);
6866: 	// mr r5,r3
6867: 	ctx.r5.u64 = ctx.r3.u64;
6868: 	// li r4,256
6869: 	ctx.r4.s64 = 256;
6870: 	// addi r3,r1,336
6871: 	ctx.r3.s64 = ctx.r1.s64 + 336;
6872: 	// bl 0x823dc188
6873: 	ctx.lr = 0x823E0A38;
6874: 	sub_823DC188(ctx, base);
6875: 	// mr r3,r31
6876: 	ctx.r3.u64 = ctx.r31.u64;
6877: 	// bl 0x823c8d50
6878: 	ctx.lr = 0x823E0A40;
6879: 	sub_823C8D50(ctx, base);
6880: 	// mr r5,r3
6881: 	ctx.r5.u64 = ctx.r3.u64;
6882: 	// li r4,256
6883: 	ctx.r4.s64 = 256;
6884: 	// addi r3,r1,80
6885: 	ctx.r3.s64 = ctx.r1.s64 + 80;
6886: 	// bl 0x823dc188
6887: 	ctx.lr = 0x823E0A50;
6888: 	sub_823DC188(ctx, base);
6889: 	// addi r10,r1,80
6890: 	ctx.r10.s64 = ctx.r1.s64 + 80;
6891: 	// addi r11,r1,336
6892: 	ctx.r11.s64 = ctx.r1.s64 + 336;
6893: loc_823E0A58:
6894: 	// lbz r9,0(r11)
6895: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
6896: 	// lbz r8,0(r10)
6897: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r10.u32 + 0);
6898: 	// cmpwi r9,0
6899: 	ctx.cr0.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
6900: 	// subf r9,r8,r9
6901: 	ctx.r9.u64 = ctx.r9.u64 - ctx.r8.u64;
6902: 	// beq 0x823e0a7c
6903: 	if (ctx.cr0.eq) goto loc_823E0A7C;

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:20152 ===
20132: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
20133: 	// bge cr6,0x823e6164
20134: 	if (!ctx.cr6.lt) goto loc_823E6164;
20135: 	// cmplwi cr6,r31,15
20136: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 15, ctx.xer);
20137: 	// bge cr6,0x823e6164
20138: 	if (!ctx.cr6.lt) goto loc_823E6164;
20139: 	// mulli r11,r11,15
20140: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(15));
20141: 	// add r11,r11,r31
20142: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r31.u64;
20143: 	// addi r11,r11,-5
20144: 	ctx.r11.s64 = ctx.r11.s64 + -5;
20145: 	// rlwinm r11,r11,2,0,29
20146: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
20147: 	// lwzx r3,r11,r29
20148: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r29.u32);
20149: loc_823E6164:
20150: 	// bl 0x823c8d50
20151: 	ctx.lr = 0x823E6168;
20152: 	sub_823C8D50(ctx, base);
20153: 	// mr r5,r3
20154: 	ctx.r5.u64 = ctx.r3.u64;
20155: 	// li r4,256
20156: 	ctx.r4.s64 = 256;
20157: 	// addi r3,r1,112
20158: 	ctx.r3.s64 = ctx.r1.s64 + 112;
20159: 	// bl 0x823dc188
20160: 	ctx.lr = 0x823E6178;
20161: 	sub_823DC188(ctx, base);
20162: 	// addi r11,r1,80
20163: 	ctx.r11.s64 = ctx.r1.s64 + 80;
20164: 	// li r5,1
20165: 	ctx.r5.s64 = 1;
20166: 	// addi r4,r1,112
20167: 	ctx.r4.s64 = ctx.r1.s64 + 112;
20168: 	// lwzx r11,r30,r11
20169: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + ctx.r11.u32);
20170: 	// rlwinm r11,r11,2,0,29
20171: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
20172: 	// lwzx r11,r11,r27
20173: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r27.u32);
20174: 	// lwz r11,16(r11)
20175: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
20176: 	// lwz r3,0(r11)

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:20261 ===
20241: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
20242: 	// bge cr6,0x823e6230
20243: 	if (!ctx.cr6.lt) goto loc_823E6230;
20244: 	// cmplwi cr6,r30,15
20245: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 15, ctx.xer);
20246: 	// bge cr6,0x823e6230
20247: 	if (!ctx.cr6.lt) goto loc_823E6230;
20248: 	// mulli r11,r11,15
20249: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(15));
20250: 	// add r11,r11,r30
20251: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r30.u64;
20252: 	// addi r11,r11,-5
20253: 	ctx.r11.s64 = ctx.r11.s64 + -5;
20254: 	// rlwinm r11,r11,2,0,29
20255: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
20256: 	// lwzx r3,r11,r29
20257: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r29.u32);
20258: loc_823E6230:
20259: 	// bl 0x823c8d50
20260: 	ctx.lr = 0x823E6234;
20261: 	sub_823C8D50(ctx, base);
20262: 	// mr r5,r3
20263: 	ctx.r5.u64 = ctx.r3.u64;
20264: 	// li r4,256
20265: 	ctx.r4.s64 = 256;
20266: 	// addi r3,r1,112
20267: 	ctx.r3.s64 = ctx.r1.s64 + 112;
20268: 	// bl 0x823dc188
20269: 	ctx.lr = 0x823E6244;
20270: 	sub_823DC188(ctx, base);
20271: 	// addi r11,r28,-200
20272: 	ctx.r11.s64 = ctx.r28.s64 + -200;
20273: 	// li r5,1
20274: 	ctx.r5.s64 = 1;
20275: 	// addi r4,r1,112
20276: 	ctx.r4.s64 = ctx.r1.s64 + 112;
20277: 	// lwzx r11,r31,r11
20278: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + ctx.r11.u32);
20279: 	// rlwinm r11,r11,2,0,29
20280: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
20281: 	// lwzx r11,r11,r27
20282: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r27.u32);
20283: 	// lwz r11,16(r11)
20284: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
20285: 	// lwz r3,0(r11)

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:20474 ===
20454: 	if (!ctx.cr6.lt) goto loc_823E63A0;
20455: 	// cmplwi cr6,r29,15
20456: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 15, ctx.xer);
20457: 	// bge cr6,0x823e63a0
20458: 	if (!ctx.cr6.lt) goto loc_823E63A0;
20459: 	// mulli r11,r11,15
20460: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(15));
20461: 	// add r11,r11,r29
20462: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r29.u64;
20463: 	// addi r11,r11,-5
20464: 	ctx.r11.s64 = ctx.r11.s64 + -5;
20465: 	// rlwinm r11,r11,2,0,29
20466: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
20467: 	// lwzx r30,r11,r28
20468: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r28.u32);
20469: loc_823E63A0:
20470: 	// mr r3,r30
20471: 	ctx.r3.u64 = ctx.r30.u64;
20472: 	// bl 0x823c8d50
20473: 	ctx.lr = 0x823E63A8;
20474: 	sub_823C8D50(ctx, base);
20475: 	// mr r5,r3
20476: 	ctx.r5.u64 = ctx.r3.u64;
20477: 	// li r4,256
20478: 	ctx.r4.s64 = 256;
20479: 	// addi r3,r1,112
20480: 	ctx.r3.s64 = ctx.r1.s64 + 112;
20481: 	// bl 0x823dc188
20482: 	ctx.lr = 0x823E63B8;
20483: 	sub_823DC188(ctx, base);
20484: 	// lwz r11,64(r31)
20485: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 64);
20486: 	// li r5,1
20487: 	ctx.r5.s64 = 1;
20488: 	// addi r4,r1,112
20489: 	ctx.r4.s64 = ctx.r1.s64 + 112;
20490: 	// lwz r11,16(r11)
20491: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
20492: 	// lwz r3,0(r11)
20493: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
20494: 	// lwz r11,0(r3)
20495: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
20496: 	// lwz r11,8(r11)
20497: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
20498: 	// mtctr r11

=== Direct caller sub_823C90C0 : harmonyrecomp_recomp.17.cpp:20507 ===
20487: 	ctx.r5.s64 = 1;
20488: 	// addi r4,r1,112
20489: 	ctx.r4.s64 = ctx.r1.s64 + 112;
20490: 	// lwz r11,16(r11)
20491: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
20492: 	// lwz r3,0(r11)
20493: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
20494: 	// lwz r11,0(r3)
20495: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
20496: 	// lwz r11,8(r11)
20497: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
20498: 	// mtctr r11
20499: 	ctx.ctr.u64 = ctx.r11.u64;
20500: 	// bctrl 
20501: 	ctx.lr = 0x823E63DC;
20502: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
20503: 	// mr r3,r30
20504: 	ctx.r3.u64 = ctx.r30.u64;
20505: 	// bl 0x823c90c0
20506: 	ctx.lr = 0x823E63E4;
20507: 	sub_823C90C0(ctx, base);
20508: 	// mr r5,r3
20509: 	ctx.r5.u64 = ctx.r3.u64;
20510: 	// li r4,256
20511: 	ctx.r4.s64 = 256;
20512: 	// addi r3,r1,112
20513: 	ctx.r3.s64 = ctx.r1.s64 + 112;
20514: 	// bl 0x823dc188
20515: 	ctx.lr = 0x823E63F4;
20516: 	sub_823DC188(ctx, base);
20517: 	// lwz r11,68(r31)
20518: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 68);
20519: 	// li r5,1
20520: 	ctx.r5.s64 = 1;
20521: 	// addi r4,r1,112
20522: 	ctx.r4.s64 = ctx.r1.s64 + 112;
20523: 	// lwz r11,16(r11)
20524: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
20525: 	// lwz r3,0(r11)
20526: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
20527: 	// lwz r11,0(r3)
20528: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
20529: 	// lwz r11,8(r11)
20530: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
20531: 	// mtctr r11

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:29889 ===
29869: 	// beq 0x823ea70c
29870: 	if (ctx.cr0.eq) goto loc_823EA70C;
29871: 	// lwz r11,348(r31)
29872: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 348);
29873: 	// rotlwi r10,r10,0
29874: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
29875: 	// addi r11,r11,88
29876: 	ctx.r11.s64 = ctx.r11.s64 + 88;
29877: 	// rlwinm r11,r11,2,0,29
29878: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
29879: 	// lwzx r11,r11,r31
29880: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
29881: 	// rlwinm r11,r11,2,0,29
29882: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
29883: 	// lwzx r30,r11,r10
29884: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
29885: 	// mr r3,r30
29886: 	ctx.r3.u64 = ctx.r30.u64;
29887: 	// bl 0x823c8d50
29888: 	ctx.lr = 0x823EA294;
29889: 	sub_823C8D50(ctx, base);
29890: 	// mr r5,r3
29891: 	ctx.r5.u64 = ctx.r3.u64;
29892: 	// li r4,256
29893: 	ctx.r4.s64 = 256;
29894: 	// addi r3,r1,112
29895: 	ctx.r3.s64 = ctx.r1.s64 + 112;
29896: 	// bl 0x823dc188
29897: 	ctx.lr = 0x823EA2A4;
29898: 	sub_823DC188(ctx, base);
29899: 	// lwz r11,144(r31)
29900: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 144);
29901: 	// li r5,1
29902: 	ctx.r5.s64 = 1;
29903: 	// addi r4,r1,112
29904: 	ctx.r4.s64 = ctx.r1.s64 + 112;
29905: 	// lwz r11,16(r11)
29906: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
29907: 	// lwz r3,0(r11)
29908: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
29909: 	// lwz r11,0(r3)
29910: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
29911: 	// lwz r11,8(r11)
29912: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
29913: 	// mtctr r11

=== Direct caller sub_823C90C0 : harmonyrecomp_recomp.17.cpp:29922 ===
29902: 	ctx.r5.s64 = 1;
29903: 	// addi r4,r1,112
29904: 	ctx.r4.s64 = ctx.r1.s64 + 112;
29905: 	// lwz r11,16(r11)
29906: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
29907: 	// lwz r3,0(r11)
29908: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
29909: 	// lwz r11,0(r3)
29910: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
29911: 	// lwz r11,8(r11)
29912: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
29913: 	// mtctr r11
29914: 	ctx.ctr.u64 = ctx.r11.u64;
29915: 	// bctrl 
29916: 	ctx.lr = 0x823EA2C8;
29917: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
29918: 	// mr r3,r30
29919: 	ctx.r3.u64 = ctx.r30.u64;
29920: 	// bl 0x823c90c0
29921: 	ctx.lr = 0x823EA2D0;
29922: 	sub_823C90C0(ctx, base);
29923: 	// mr r5,r3
29924: 	ctx.r5.u64 = ctx.r3.u64;
29925: 	// li r4,256
29926: 	ctx.r4.s64 = 256;
29927: 	// addi r3,r1,112
29928: 	ctx.r3.s64 = ctx.r1.s64 + 112;
29929: 	// bl 0x823dc188
29930: 	ctx.lr = 0x823EA2E0;
29931: 	sub_823DC188(ctx, base);
29932: 	// lwz r11,148(r31)
29933: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 148);
29934: 	// li r5,1
29935: 	ctx.r5.s64 = 1;
29936: 	// addi r4,r1,112
29937: 	ctx.r4.s64 = ctx.r1.s64 + 112;
29938: 	// lwz r11,16(r11)
29939: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
29940: 	// lwz r3,0(r11)
29941: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
29942: 	// lwz r11,0(r3)
29943: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
29944: 	// lwz r11,8(r11)
29945: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
29946: 	// mtctr r11

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:30992 ===
30972: 	ctx.f31.f64 = double(temp.f32);
30973: loc_823EA9F4:
30974: 	// cmpw cr6,r31,r26
30975: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, ctx.r26.s32, ctx.xer);
30976: 	// bge cr6,0x823eaa90
30977: 	if (!ctx.cr6.lt) goto loc_823EAA90;
30978: 	// lwz r11,416(r30)
30979: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 416);
30980: 	// lwz r10,424(r30)
30981: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 424);
30982: 	// add r11,r31,r11
30983: 	ctx.r11.u64 = ctx.r31.u64 + ctx.r11.u64;
30984: 	// rlwinm r11,r11,2,0,29
30985: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
30986: 	// lwzx r25,r11,r10
30987: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
30988: 	// mr r3,r25
30989: 	ctx.r3.u64 = ctx.r25.u64;
30990: 	// bl 0x823c8d50
30991: 	ctx.lr = 0x823EAA18;
30992: 	sub_823C8D50(ctx, base);
30993: 	// mr r5,r3
30994: 	ctx.r5.u64 = ctx.r3.u64;
30995: 	// li r4,256
30996: 	ctx.r4.s64 = 256;
30997: 	// addi r3,r1,80
30998: 	ctx.r3.s64 = ctx.r1.s64 + 80;
30999: 	// bl 0x823dc188
31000: 	ctx.lr = 0x823EAA28;
31001: 	sub_823DC188(ctx, base);
31002: 	// cmplw cr6,r25,r28
31003: 	ctx.cr6.compare<uint32_t>(ctx.r25.u32, ctx.r28.u32, ctx.xer);
31004: 	// bne cr6,0x823eaa98
31005: 	if (!ctx.cr6.eq) goto loc_823EAA98;
31006: 	// lwz r11,4(r29)
31007: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 4);
31008: 	// li r27,1
31009: 	ctx.r27.s64 = 1;
31010: 	// lwz r3,244(r30)
31011: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 244);
31012: 	// lwz r11,16(r11)
31013: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
31014: 	// lwz r10,0(r3)
31015: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
31016: 	// lwz r11,0(r11)

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:32042 ===
32022: 	// mflr r12
32023: 	ctx.r12.u64 = ctx.lr;
32024: 	// stw r12,-8(r1)
32025: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
32026: 	// std r30,-24(r1)
32027: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
32028: 	// std r31,-16(r1)
32029: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
32030: 	// stwu r1,-384(r1)
32031: 	ea = -384 + ctx.r1.u32;
32032: 	REX_STORE_U32(ea, ctx.r1.u32);
32033: 	ctx.r1.u32 = ea;
32034: 	// mr r30,r3
32035: 	ctx.r30.u64 = ctx.r3.u64;
32036: 	// mr r3,r4
32037: 	ctx.r3.u64 = ctx.r4.u64;
32038: 	// mr r31,r4
32039: 	ctx.r31.u64 = ctx.r4.u64;
32040: 	// bl 0x823c8d50
32041: 	ctx.lr = 0x823EB14C;
32042: 	sub_823C8D50(ctx, base);
32043: 	// mr r5,r3
32044: 	ctx.r5.u64 = ctx.r3.u64;
32045: 	// li r4,256
32046: 	ctx.r4.s64 = 256;
32047: 	// addi r3,r1,96
32048: 	ctx.r3.s64 = ctx.r1.s64 + 96;
32049: 	// bl 0x823dc188
32050: 	ctx.lr = 0x823EB15C;
32051: 	sub_823DC188(ctx, base);
32052: 	// lwz r11,132(r30)
32053: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 132);
32054: 	// li r5,1
32055: 	ctx.r5.s64 = 1;
32056: 	// addi r4,r1,96
32057: 	ctx.r4.s64 = ctx.r1.s64 + 96;
32058: 	// lwz r11,16(r11)
32059: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
32060: 	// lwz r3,0(r11)
32061: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
32062: 	// lwz r11,0(r3)
32063: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
32064: 	// lwz r11,8(r11)
32065: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
32066: 	// mtctr r11

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:34124 ===
34104: 	ctx.r4.s64 = ctx.r9.s64 + -31904;
34105: 	// lwz r11,512(r31)
34106: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 512);
34107: 	// lwz r11,0(r11)
34108: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
34109: 	// addi r3,r11,40
34110: 	ctx.r3.s64 = ctx.r11.s64 + 40;
34111: 	// stw r10,32(r11)
34112: 	REX_STORE_U32(ctx.r11.u32 + 32, ctx.r10.u32);
34113: 	// stw r10,28(r11)
34114: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r10.u32);
34115: 	// bl 0x827551c0
34116: 	ctx.lr = 0x823EBF5C;
34117: 	sub_827551C0(ctx, base);
34118: 	// stw r30,524(r31)
34119: 	REX_STORE_U32(ctx.r31.u32 + 524, ctx.r30.u32);
34120: 	// mr r3,r27
34121: 	ctx.r3.u64 = ctx.r27.u64;
34122: 	// bl 0x823c8d50
34123: 	ctx.lr = 0x823EBF68;
34124: 	sub_823C8D50(ctx, base);
34125: 	// lwz r11,512(r31)
34126: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 512);
34127: 	// mr r4,r3
34128: 	ctx.r4.u64 = ctx.r3.u64;
34129: 	// lwz r3,0(r11)
34130: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
34131: 	// bl 0x823de440
34132: 	ctx.lr = 0x823EBF78;
34133: 	sub_823DE440(ctx, base);
34134: 	// lwz r10,512(r31)
34135: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 512);
34136: 	// lis r11,16
34137: 	ctx.r11.s64 = 1048576;
34138: 	// ori r11,r11,287
34139: 	ctx.r11.u64 = ctx.r11.u64 | 287;
34140: 	// lwz r10,0(r10)
34141: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
34142: 	// stw r11,24(r10)
34143: 	REX_STORE_U32(ctx.r10.u32 + 24, ctx.r11.u32);
34144: 	// addi r1,r1,128
34145: 	ctx.r1.s64 = ctx.r1.s64 + 128;
34146: 	// b 0x82756704
34147: 	__restgprlr_27(ctx, base);
34148: 	return;

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:36564 ===
36544: 	if (ctx.cr6.lt) goto loc_823ECEB8;
36545: 	// lwz r11,184(r31)
36546: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 184);
36547: 	// mr r28,r26
36548: 	ctx.r28.u64 = ctx.r26.u64;
36549: 	// cmpwi cr6,r11,0
36550: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
36551: 	// ble cr6,0x823ecfcc
36552: 	if (!ctx.cr6.gt) goto loc_823ECFCC;
36553: 	// addi r27,r31,192
36554: 	ctx.r27.s64 = ctx.r31.s64 + 192;
36555: 	// mr r30,r26
36556: 	ctx.r30.u64 = ctx.r26.u64;
36557: loc_823ECF44:
36558: 	// lwzu r3,4(r27)
36559: 	ea = 4 + ctx.r27.u32;
36560: 	ctx.r3.u64 = REX_LOAD_U32(ea);
36561: 	ctx.r27.u32 = ea;
36562: 	// bl 0x823c8d50
36563: 	ctx.lr = 0x823ECF4C;
36564: 	sub_823C8D50(ctx, base);
36565: 	// mr r5,r3
36566: 	ctx.r5.u64 = ctx.r3.u64;
36567: 	// li r4,256
36568: 	ctx.r4.s64 = 256;
36569: 	// addi r3,r1,112
36570: 	ctx.r3.s64 = ctx.r1.s64 + 112;
36571: 	// bl 0x823dc188
36572: 	ctx.lr = 0x823ECF5C;
36573: 	sub_823DC188(ctx, base);
36574: 	// lwzx r11,r30,r29
36575: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + ctx.r29.u32);
36576: 	// li r5,1
36577: 	ctx.r5.s64 = 1;
36578: 	// rlwinm r11,r11,2,0,29
36579: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
36580: 	// addi r4,r1,112
36581: 	ctx.r4.s64 = ctx.r1.s64 + 112;
36582: 	// lwzx r11,r11,r31
36583: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
36584: 	// lwz r11,16(r11)
36585: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
36586: 	// lwz r3,0(r11)
36587: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
36588: 	// lwz r11,0(r3)

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:36873 ===
36853: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
36854: 	// bge cr6,0x823ed170
36855: 	if (!ctx.cr6.lt) goto loc_823ED170;
36856: 	// cmplwi cr6,r31,15
36857: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 15, ctx.xer);
36858: 	// bge cr6,0x823ed170
36859: 	if (!ctx.cr6.lt) goto loc_823ED170;
36860: 	// mulli r11,r11,15
36861: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(15));
36862: 	// add r11,r11,r31
36863: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r31.u64;
36864: 	// addi r11,r11,-5
36865: 	ctx.r11.s64 = ctx.r11.s64 + -5;
36866: 	// rlwinm r11,r11,2,0,29
36867: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
36868: 	// lwzx r3,r11,r29
36869: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r29.u32);
36870: loc_823ED170:
36871: 	// bl 0x823c8d50
36872: 	ctx.lr = 0x823ED174;
36873: 	sub_823C8D50(ctx, base);
36874: 	// mr r5,r3
36875: 	ctx.r5.u64 = ctx.r3.u64;
36876: 	// li r4,256
36877: 	ctx.r4.s64 = 256;
36878: 	// addi r3,r1,144
36879: 	ctx.r3.s64 = ctx.r1.s64 + 144;
36880: 	// bl 0x823dc188
36881: 	ctx.lr = 0x823ED184;
36882: 	sub_823DC188(ctx, base);
36883: 	// addi r11,r1,80
36884: 	ctx.r11.s64 = ctx.r1.s64 + 80;
36885: 	// li r5,1
36886: 	ctx.r5.s64 = 1;
36887: 	// addi r4,r1,144
36888: 	ctx.r4.s64 = ctx.r1.s64 + 144;
36889: 	// lwzx r11,r30,r11
36890: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + ctx.r11.u32);
36891: 	// rlwinm r11,r11,2,0,29
36892: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
36893: 	// lwzx r11,r11,r27
36894: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r27.u32);
36895: 	// lwz r11,16(r11)
36896: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
36897: 	// lwz r3,0(r11)

=== Direct caller sub_823C90C0 : harmonyrecomp_recomp.17.cpp:36950 ===
36930: 	// std r31,-16(r1)
36931: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
36932: 	// stwu r1,-624(r1)
36933: 	ea = -624 + ctx.r1.u32;
36934: 	REX_STORE_U32(ea, ctx.r1.u32);
36935: 	ctx.r1.u32 = ea;
36936: 	// lwz r11,180(r3)
36937: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 180);
36938: 	// mr r31,r3
36939: 	ctx.r31.u64 = ctx.r3.u64;
36940: 	// addi r11,r11,49
36941: 	ctx.r11.s64 = ctx.r11.s64 + 49;
36942: 	// rlwinm r11,r11,2,0,29
36943: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
36944: 	// lwzx r30,r11,r3
36945: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r3.u32);
36946: 	// mr r3,r30
36947: 	ctx.r3.u64 = ctx.r30.u64;
36948: 	// bl 0x823c90c0
36949: 	ctx.lr = 0x823ED1F8;
36950: 	sub_823C90C0(ctx, base);
36951: 	// mr r5,r3
36952: 	ctx.r5.u64 = ctx.r3.u64;
36953: 	// li r4,256
36954: 	ctx.r4.s64 = 256;
36955: 	// addi r3,r1,80
36956: 	ctx.r3.s64 = ctx.r1.s64 + 80;
36957: 	// bl 0x823dc188
36958: 	ctx.lr = 0x823ED208;
36959: 	sub_823DC188(ctx, base);
36960: 	// lwz r11,88(r31)
36961: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 88);
36962: 	// li r5,1
36963: 	ctx.r5.s64 = 1;
36964: 	// addi r4,r1,80
36965: 	ctx.r4.s64 = ctx.r1.s64 + 80;
36966: 	// lwz r11,16(r11)
36967: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
36968: 	// lwz r3,0(r11)
36969: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
36970: 	// lwz r11,0(r3)
36971: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
36972: 	// lwz r11,8(r11)
36973: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
36974: 	// mtctr r11

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:53421 ===
53401: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
53402: 	// bge cr6,0x823f3f0c
53403: 	if (!ctx.cr6.lt) goto loc_823F3F0C;
53404: 	// cmplwi cr6,r30,15
53405: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 15, ctx.xer);
53406: 	// bge cr6,0x823f3f0c
53407: 	if (!ctx.cr6.lt) goto loc_823F3F0C;
53408: 	// mulli r11,r11,15
53409: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(15));
53410: 	// add r11,r11,r30
53411: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r30.u64;
53412: 	// addi r11,r11,-5
53413: 	ctx.r11.s64 = ctx.r11.s64 + -5;
53414: 	// rlwinm r11,r11,2,0,29
53415: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
53416: 	// lwzx r3,r11,r29
53417: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r29.u32);
53418: loc_823F3F0C:
53419: 	// bl 0x823c8d50
53420: 	ctx.lr = 0x823F3F10;
53421: 	sub_823C8D50(ctx, base);
53422: 	// mr r5,r3
53423: 	ctx.r5.u64 = ctx.r3.u64;
53424: 	// li r4,256
53425: 	ctx.r4.s64 = 256;
53426: 	// addi r3,r1,112
53427: 	ctx.r3.s64 = ctx.r1.s64 + 112;
53428: 	// bl 0x823dc188
53429: 	ctx.lr = 0x823F3F20;
53430: 	sub_823DC188(ctx, base);
53431: 	// addi r11,r28,760
53432: 	ctx.r11.s64 = ctx.r28.s64 + 760;
53433: 	// li r5,1
53434: 	ctx.r5.s64 = 1;
53435: 	// addi r4,r1,112
53436: 	ctx.r4.s64 = ctx.r1.s64 + 112;
53437: 	// lwzx r11,r31,r11
53438: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + ctx.r11.u32);
53439: 	// rlwinm r11,r11,2,0,29
53440: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
53441: 	// lwzx r11,r11,r27
53442: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r27.u32);
53443: 	// lwz r11,16(r11)
53444: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
53445: 	// lwz r3,0(r11)

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:53578 ===
53558: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
53559: 	// bge cr6,0x823f4034
53560: 	if (!ctx.cr6.lt) goto loc_823F4034;
53561: 	// cmplwi cr6,r30,15
53562: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 15, ctx.xer);
53563: 	// bge cr6,0x823f4034
53564: 	if (!ctx.cr6.lt) goto loc_823F4034;
53565: 	// mulli r11,r11,15
53566: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(15));
53567: 	// add r11,r11,r30
53568: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r30.u64;
53569: 	// addi r11,r11,-5
53570: 	ctx.r11.s64 = ctx.r11.s64 + -5;
53571: 	// rlwinm r11,r11,2,0,29
53572: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
53573: 	// lwzx r3,r11,r29
53574: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r29.u32);
53575: loc_823F4034:
53576: 	// bl 0x823c8d50
53577: 	ctx.lr = 0x823F4038;
53578: 	sub_823C8D50(ctx, base);
53579: 	// mr r5,r3
53580: 	ctx.r5.u64 = ctx.r3.u64;
53581: 	// li r4,256
53582: 	ctx.r4.s64 = 256;
53583: 	// addi r3,r1,112
53584: 	ctx.r3.s64 = ctx.r1.s64 + 112;
53585: 	// bl 0x823dc188
53586: 	ctx.lr = 0x823F4048;
53587: 	sub_823DC188(ctx, base);
53588: 	// addi r11,r1,80
53589: 	ctx.r11.s64 = ctx.r1.s64 + 80;
53590: 	// li r5,1
53591: 	ctx.r5.s64 = 1;
53592: 	// addi r4,r1,112
53593: 	ctx.r4.s64 = ctx.r1.s64 + 112;
53594: 	// lwzx r11,r31,r11
53595: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + ctx.r11.u32);
53596: 	// rlwinm r11,r11,2,0,29
53597: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
53598: 	// lwzx r11,r11,r27
53599: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r27.u32);
53600: 	// lwz r11,16(r11)
53601: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
53602: 	// lwz r3,0(r11)

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:53687 ===
53667: 	if (!ctx.cr6.lt) goto loc_823F40F0;
53668: 	// cmplwi cr6,r29,15
53669: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 15, ctx.xer);
53670: 	// bge cr6,0x823f40f0
53671: 	if (!ctx.cr6.lt) goto loc_823F40F0;
53672: 	// mulli r11,r11,15
53673: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(15));
53674: 	// add r11,r11,r29
53675: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r29.u64;
53676: 	// addi r11,r11,-5
53677: 	ctx.r11.s64 = ctx.r11.s64 + -5;
53678: 	// rlwinm r11,r11,2,0,29
53679: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
53680: 	// lwzx r30,r11,r28
53681: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r28.u32);
53682: loc_823F40F0:
53683: 	// mr r3,r30
53684: 	ctx.r3.u64 = ctx.r30.u64;
53685: 	// bl 0x823c8d50
53686: 	ctx.lr = 0x823F40F8;
53687: 	sub_823C8D50(ctx, base);
53688: 	// mr r5,r3
53689: 	ctx.r5.u64 = ctx.r3.u64;
53690: 	// li r4,256
53691: 	ctx.r4.s64 = 256;
53692: 	// addi r3,r1,112
53693: 	ctx.r3.s64 = ctx.r1.s64 + 112;
53694: 	// bl 0x823dc188
53695: 	ctx.lr = 0x823F4108;
53696: 	sub_823DC188(ctx, base);
53697: 	// lwz r11,72(r31)
53698: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 72);
53699: 	// li r5,1
53700: 	ctx.r5.s64 = 1;
53701: 	// addi r4,r1,112
53702: 	ctx.r4.s64 = ctx.r1.s64 + 112;
53703: 	// lwz r11,16(r11)
53704: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
53705: 	// lwz r3,0(r11)
53706: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53707: 	// lwz r11,0(r3)
53708: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
53709: 	// lwz r11,8(r11)
53710: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53711: 	// mtctr r11

=== Direct caller sub_823C90C0 : harmonyrecomp_recomp.17.cpp:53720 ===
53700: 	ctx.r5.s64 = 1;
53701: 	// addi r4,r1,112
53702: 	ctx.r4.s64 = ctx.r1.s64 + 112;
53703: 	// lwz r11,16(r11)
53704: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
53705: 	// lwz r3,0(r11)
53706: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53707: 	// lwz r11,0(r3)
53708: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
53709: 	// lwz r11,8(r11)
53710: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53711: 	// mtctr r11
53712: 	ctx.ctr.u64 = ctx.r11.u64;
53713: 	// bctrl 
53714: 	ctx.lr = 0x823F412C;
53715: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
53716: 	// mr r3,r30
53717: 	ctx.r3.u64 = ctx.r30.u64;
53718: 	// bl 0x823c90c0
53719: 	ctx.lr = 0x823F4134;
53720: 	sub_823C90C0(ctx, base);
53721: 	// mr r5,r3
53722: 	ctx.r5.u64 = ctx.r3.u64;
53723: 	// li r4,256
53724: 	ctx.r4.s64 = 256;
53725: 	// addi r3,r1,112
53726: 	ctx.r3.s64 = ctx.r1.s64 + 112;
53727: 	// bl 0x823dc188
53728: 	ctx.lr = 0x823F4144;
53729: 	sub_823DC188(ctx, base);
53730: 	// lwz r11,76(r31)
53731: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 76);
53732: 	// li r5,1
53733: 	ctx.r5.s64 = 1;
53734: 	// addi r4,r1,112
53735: 	ctx.r4.s64 = ctx.r1.s64 + 112;
53736: 	// lwz r11,16(r11)
53737: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
53738: 	// lwz r3,0(r11)
53739: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53740: 	// lwz r11,0(r3)
53741: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
53742: 	// lwz r11,8(r11)
53743: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53744: 	// mtctr r11

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:63899 ===
63879: 	ctx.r30.u64 = ctx.r10.u64 + ctx.r11.u64;
63880: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
63881: 	// beq 0x823f85b0
63882: 	if (ctx.cr0.eq) goto loc_823F85B0;
63883: 	// cmplwi cr6,r26,0
63884: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
63885: 	// beq cr6,0x823f859c
63886: 	if (ctx.cr6.eq) goto loc_823F859C;
63887: 	// bl 0x823f9370
63888: 	ctx.lr = 0x823F8544;
63889: 	sub_823F9370(ctx, base);
63890: 	// clrlwi. r11,r3,24
63891: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
63892: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
63893: 	// beq 0x823f859c
63894: 	if (ctx.cr0.eq) goto loc_823F859C;
63895: 	// mr r3,r30
63896: 	ctx.r3.u64 = ctx.r30.u64;
63897: 	// bl 0x823c8d50
63898: 	ctx.lr = 0x823F8554;
63899: 	sub_823C8D50(ctx, base);
63900: 	// mr r5,r3
63901: 	ctx.r5.u64 = ctx.r3.u64;
63902: 	// li r4,256
63903: 	ctx.r4.s64 = 256;
63904: 	// addi r3,r1,96
63905: 	ctx.r3.s64 = ctx.r1.s64 + 96;
63906: 	// bl 0x823dc188
63907: 	ctx.lr = 0x823F8564;
63908: 	sub_823DC188(ctx, base);
63909: 	// lhz r30,70(r28)
63910: 	ctx.r30.u64 = REX_LOAD_U16(ctx.r28.u32 + 70);
63911: 	// bl 0x82223348
63912: 	ctx.lr = 0x823F856C;
63913: 	sub_82223348(ctx, base);
63914: 	// addi r4,r1,608
63915: 	ctx.r4.s64 = ctx.r1.s64 + 608;
63916: 	// lbz r3,4033(r3)
63917: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
63918: 	// bl 0x8245d9a0
63919: 	ctx.lr = 0x823F8578;
63920: 	sub_8245D9A0(ctx, base);
63921: 	// lfs f0,652(r1)
63922: 	ctx.fpscr.disableFlushMode();
63923: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 652);

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:64035 ===
64015: 	ctx.r30.u64 = ctx.r10.u64 + ctx.r11.u64;
64016: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
64017: 	// beq 0x823f8680
64018: 	if (ctx.cr0.eq) goto loc_823F8680;
64019: 	// cmplwi cr6,r26,0
64020: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
64021: 	// beq cr6,0x823f866c
64022: 	if (ctx.cr6.eq) goto loc_823F866C;
64023: 	// bl 0x823f9370
64024: 	ctx.lr = 0x823F8634;
64025: 	sub_823F9370(ctx, base);
64026: 	// clrlwi. r11,r3,24
64027: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
64028: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
64029: 	// beq 0x823f866c
64030: 	if (ctx.cr0.eq) goto loc_823F866C;
64031: 	// mr r3,r30
64032: 	ctx.r3.u64 = ctx.r30.u64;
64033: 	// bl 0x823c8d50
64034: 	ctx.lr = 0x823F8644;
64035: 	sub_823C8D50(ctx, base);
64036: 	// mr r5,r3
64037: 	ctx.r5.u64 = ctx.r3.u64;
64038: 	// li r4,256
64039: 	ctx.r4.s64 = 256;
64040: 	// addi r3,r1,96
64041: 	ctx.r3.s64 = ctx.r1.s64 + 96;
64042: 	// bl 0x823dc188
64043: 	ctx.lr = 0x823F8654;
64044: 	sub_823DC188(ctx, base);
64045: 	// lhz r3,72(r28)
64046: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r28.u32 + 72);
64047: 	// bl 0x823feb30
64048: 	ctx.lr = 0x823F865C;
64049: 	sub_823FEB30(ctx, base);
64050: 	// mr r4,r3
64051: 	ctx.r4.u64 = ctx.r3.u64;
64052: 	// addi r3,r1,352
64053: 	ctx.r3.s64 = ctx.r1.s64 + 352;
64054: 	// bl 0x823fecf0
64055: 	ctx.lr = 0x823F8668;
64056: 	sub_823FECF0(ctx, base);
64057: 	// b 0x823f8694
64058: 	goto loc_823F8694;
64059: loc_823F866C:

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:64636 ===
64616: 	ctx.r30.u64 = ctx.r10.u64 + ctx.r11.u64;
64617: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
64618: 	// beq 0x823f8ad8
64619: 	if (ctx.cr0.eq) goto loc_823F8AD8;
64620: 	// cmplwi cr6,r26,0
64621: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
64622: 	// beq cr6,0x823f8ac4
64623: 	if (ctx.cr6.eq) goto loc_823F8AC4;
64624: 	// bl 0x823f9370
64625: 	ctx.lr = 0x823F8A6C;
64626: 	sub_823F9370(ctx, base);
64627: 	// clrlwi. r11,r3,24
64628: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
64629: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
64630: 	// beq 0x823f8ac4
64631: 	if (ctx.cr0.eq) goto loc_823F8AC4;
64632: 	// mr r3,r30
64633: 	ctx.r3.u64 = ctx.r30.u64;
64634: 	// bl 0x823c8d50
64635: 	ctx.lr = 0x823F8A7C;
64636: 	sub_823C8D50(ctx, base);
64637: 	// mr r5,r3
64638: 	ctx.r5.u64 = ctx.r3.u64;
64639: 	// li r4,256
64640: 	ctx.r4.s64 = 256;
64641: 	// addi r3,r1,96
64642: 	ctx.r3.s64 = ctx.r1.s64 + 96;
64643: 	// bl 0x823dc188
64644: 	ctx.lr = 0x823F8A8C;
64645: 	sub_823DC188(ctx, base);
64646: 	// lhz r30,70(r28)
64647: 	ctx.r30.u64 = REX_LOAD_U16(ctx.r28.u32 + 70);
64648: 	// bl 0x82223348
64649: 	ctx.lr = 0x823F8A94;
64650: 	sub_82223348(ctx, base);
64651: 	// addi r4,r1,608
64652: 	ctx.r4.s64 = ctx.r1.s64 + 608;
64653: 	// lbz r3,4033(r3)
64654: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
64655: 	// bl 0x8245d9a0
64656: 	ctx.lr = 0x823F8AA0;
64657: 	sub_8245D9A0(ctx, base);
64658: 	// lfs f0,652(r1)
64659: 	ctx.fpscr.disableFlushMode();
64660: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 652);

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:64772 ===
64752: 	ctx.r30.u64 = ctx.r10.u64 + ctx.r11.u64;
64753: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
64754: 	// beq 0x823f8ba8
64755: 	if (ctx.cr0.eq) goto loc_823F8BA8;
64756: 	// cmplwi cr6,r26,0
64757: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
64758: 	// beq cr6,0x823f8b94
64759: 	if (ctx.cr6.eq) goto loc_823F8B94;
64760: 	// bl 0x823f9370
64761: 	ctx.lr = 0x823F8B5C;
64762: 	sub_823F9370(ctx, base);
64763: 	// clrlwi. r11,r3,24
64764: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
64765: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
64766: 	// beq 0x823f8b94
64767: 	if (ctx.cr0.eq) goto loc_823F8B94;
64768: 	// mr r3,r30
64769: 	ctx.r3.u64 = ctx.r30.u64;
64770: 	// bl 0x823c8d50
64771: 	ctx.lr = 0x823F8B6C;
64772: 	sub_823C8D50(ctx, base);
64773: 	// mr r5,r3
64774: 	ctx.r5.u64 = ctx.r3.u64;
64775: 	// li r4,256
64776: 	ctx.r4.s64 = 256;
64777: 	// addi r3,r1,96
64778: 	ctx.r3.s64 = ctx.r1.s64 + 96;
64779: 	// bl 0x823dc188
64780: 	ctx.lr = 0x823F8B7C;
64781: 	sub_823DC188(ctx, base);
64782: 	// lhz r3,72(r28)
64783: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r28.u32 + 72);
64784: 	// bl 0x823feb30
64785: 	ctx.lr = 0x823F8B84;
64786: 	sub_823FEB30(ctx, base);
64787: 	// mr r4,r3
64788: 	ctx.r4.u64 = ctx.r3.u64;
64789: 	// addi r3,r1,352
64790: 	ctx.r3.s64 = ctx.r1.s64 + 352;
64791: 	// bl 0x823fecf0
64792: 	ctx.lr = 0x823F8B90;
64793: 	sub_823FECF0(ctx, base);
64794: 	// b 0x823f8bbc
64795: 	goto loc_823F8BBC;
64796: loc_823F8B94:

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:73559 ===
73539: 	// beq 0x823fc57c
73540: 	if (ctx.cr0.eq) goto loc_823FC57C;
73541: 	// lwz r11,208(r3)
73542: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 208);
73543: 	// rotlwi r10,r10,0
73544: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
73545: 	// addi r11,r11,53
73546: 	ctx.r11.s64 = ctx.r11.s64 + 53;
73547: 	// rlwinm r11,r11,2,0,29
73548: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
73549: 	// lwzx r11,r11,r3
73550: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r3.u32);
73551: 	// rlwinm r11,r11,2,0,29
73552: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
73553: 	// lwzx r30,r11,r10
73554: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
73555: 	// mr r3,r30
73556: 	ctx.r3.u64 = ctx.r30.u64;
73557: 	// bl 0x823c8d50
73558: 	ctx.lr = 0x823FC528;
73559: 	sub_823C8D50(ctx, base);
73560: 	// mr r5,r3
73561: 	ctx.r5.u64 = ctx.r3.u64;
73562: 	// li r4,256
73563: 	ctx.r4.s64 = 256;
73564: 	// addi r3,r1,80
73565: 	ctx.r3.s64 = ctx.r1.s64 + 80;
73566: 	// bl 0x823dc188
73567: 	ctx.lr = 0x823FC538;
73568: 	sub_823DC188(ctx, base);
73569: 	// lwz r11,108(r31)
73570: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 108);
73571: 	// li r5,1
73572: 	ctx.r5.s64 = 1;
73573: 	// addi r4,r1,80
73574: 	ctx.r4.s64 = ctx.r1.s64 + 80;
73575: 	// lwz r11,16(r11)
73576: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
73577: 	// lwz r3,0(r11)
73578: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
73579: 	// lwz r11,0(r3)
73580: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
73581: 	// lwz r11,8(r11)
73582: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
73583: 	// mtctr r11

=== Direct caller sub_823C90C0 : harmonyrecomp_recomp.17.cpp:73592 ===
73572: 	ctx.r5.s64 = 1;
73573: 	// addi r4,r1,80
73574: 	ctx.r4.s64 = ctx.r1.s64 + 80;
73575: 	// lwz r11,16(r11)
73576: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
73577: 	// lwz r3,0(r11)
73578: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
73579: 	// lwz r11,0(r3)
73580: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
73581: 	// lwz r11,8(r11)
73582: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
73583: 	// mtctr r11
73584: 	ctx.ctr.u64 = ctx.r11.u64;
73585: 	// bctrl 
73586: 	ctx.lr = 0x823FC55C;
73587: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
73588: 	// mr r3,r30
73589: 	ctx.r3.u64 = ctx.r30.u64;
73590: 	// bl 0x823c90c0
73591: 	ctx.lr = 0x823FC564;
73592: 	sub_823C90C0(ctx, base);
73593: 	// mr r5,r3
73594: 	ctx.r5.u64 = ctx.r3.u64;
73595: 	// li r4,256
73596: 	ctx.r4.s64 = 256;
73597: 	// addi r3,r1,80
73598: 	ctx.r3.s64 = ctx.r1.s64 + 80;
73599: 	// bl 0x823dc188
73600: 	ctx.lr = 0x823FC574;
73601: 	sub_823DC188(ctx, base);
73602: 	// addi r4,r1,80
73603: 	ctx.r4.s64 = ctx.r1.s64 + 80;
73604: 	// b 0x823fc5ac
73605: 	goto loc_823FC5AC;
73606: loc_823FC57C:
73607: 	// lwz r11,108(r31)
73608: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 108);
73609: 	// lis r10,-32226
73610: 	ctx.r10.s64 = -2111963136;
73611: 	// li r5,1
73612: 	ctx.r5.s64 = 1;
73613: 	// addi r30,r10,6434
73614: 	ctx.r30.s64 = ctx.r10.s64 + 6434;
73615: 	// mr r4,r30
73616: 	ctx.r4.u64 = ctx.r30.u64;

=== Direct caller sub_823C8D50 : harmonyrecomp_recomp.17.cpp:74039 ===
74019: 	ctx.r31.s64 = 0;
74020: 	// addi r29,r30,120
74021: 	ctx.r29.s64 = ctx.r30.s64 + 120;
74022: loc_823FC828:
74023: 	// cmpw cr6,r31,r28
74024: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, ctx.r28.s32, ctx.xer);
74025: 	// bge cr6,0x823fc85c
74026: 	if (!ctx.cr6.lt) goto loc_823FC85C;
74027: 	// lwz r11,248(r30)
74028: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 248);
74029: 	// lwz r10,256(r30)
74030: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 256);
74031: 	// add r11,r31,r11
74032: 	ctx.r11.u64 = ctx.r31.u64 + ctx.r11.u64;
74033: 	// rlwinm r11,r11,2,0,29
74034: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
74035: 	// lwzx r3,r11,r10
74036: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
74037: 	// bl 0x823c8d50
74038: 	ctx.lr = 0x823FC848;
74039: 	sub_823C8D50(ctx, base);
74040: 	// mr r5,r3
74041: 	ctx.r5.u64 = ctx.r3.u64;
74042: 	// li r4,256
74043: 	ctx.r4.s64 = 256;
74044: 	// addi r3,r1,80
74045: 	ctx.r3.s64 = ctx.r1.s64 + 80;
74046: 	// bl 0x823dc188
74047: 	ctx.lr = 0x823FC858;
74048: 	sub_823DC188(ctx, base);
74049: 	// b 0x823fc864
74050: 	goto loc_823FC864;
74051: loc_823FC85C:
74052: 	// li r11,0
74053: 	ctx.r11.s64 = 0;
74054: 	// stb r11,80(r1)
74055: 	REX_STORE_U8(ctx.r1.u32 + 80, ctx.r11.u8);
74056: loc_823FC864:
74057: 	// lwzu r11,4(r29)
74058: 	ea = 4 + ctx.r29.u32;
74059: 	ctx.r11.u64 = REX_LOAD_U32(ea);
74060: 	ctx.r29.u32 = ea;
74061: 	// li r5,1
74062: 	ctx.r5.s64 = 1;
74063: 	// addi r4,r1,80

=== Direct caller sub_823C90C0 : harmonyrecomp_recomp.19.cpp:59350 ===
59330: 	ctx.r5.s64 = 1;
59331: 	// addi r4,r1,128
59332: 	ctx.r4.s64 = ctx.r1.s64 + 128;
59333: 	// lwz r11,16(r11)
59334: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
59335: 	// lwz r3,0(r11)
59336: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
59337: 	// lwz r11,0(r3)
59338: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
59339: 	// lwz r11,8(r11)
59340: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
59341: 	// mtctr r11
59342: 	ctx.ctr.u64 = ctx.r11.u64;
59343: 	// bctrl 
59344: 	ctx.lr = 0x824346B4;
59345: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
59346: 	// mr r3,r28
59347: 	ctx.r3.u64 = ctx.r28.u64;
59348: 	// bl 0x823c90c0
59349: 	ctx.lr = 0x824346BC;
59350: 	sub_823C90C0(ctx, base);
59351: 	// mr r5,r3
59352: 	ctx.r5.u64 = ctx.r3.u64;
59353: 	// li r4,256
59354: 	ctx.r4.s64 = 256;
59355: 	// addi r3,r1,128
59356: 	ctx.r3.s64 = ctx.r1.s64 + 128;
59357: 	// bl 0x823dc188
59358: 	ctx.lr = 0x824346CC;
59359: 	sub_823DC188(ctx, base);
59360: 	// lwz r11,148(r31)
59361: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 148);
59362: 	// li r5,1
59363: 	ctx.r5.s64 = 1;
59364: 	// addi r4,r1,128
59365: 	ctx.r4.s64 = ctx.r1.s64 + 128;
59366: 	// lwz r11,16(r11)
59367: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
59368: 	// lwz r3,0(r11)
59369: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
59370: 	// lwz r11,0(r3)
59371: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
59372: 	// lwz r11,8(r11)
59373: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
59374: 	// mtctr r11

=== Direct caller sub_823C90C0 : harmonyrecomp_recomp.19.cpp:73930 ===
73910: 	ctx.r5.s64 = 1;
73911: 	// addi r4,r1,112
73912: 	ctx.r4.s64 = ctx.r1.s64 + 112;
73913: 	// lwz r11,16(r11)
73914: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
73915: 	// lwz r3,0(r11)
73916: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
73917: 	// lwz r11,0(r3)
73918: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
73919: 	// lwz r11,8(r11)
73920: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
73921: 	// mtctr r11
73922: 	ctx.ctr.u64 = ctx.r11.u64;
73923: 	// bctrl 
73924: 	ctx.lr = 0x8243A834;
73925: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
73926: 	// mr r3,r30
73927: 	ctx.r3.u64 = ctx.r30.u64;
73928: 	// bl 0x823c90c0
73929: 	ctx.lr = 0x8243A83C;
73930: 	sub_823C90C0(ctx, base);
73931: 	// mr r5,r3
73932: 	ctx.r5.u64 = ctx.r3.u64;
73933: 	// li r4,256
73934: 	ctx.r4.s64 = 256;
73935: 	// addi r3,r1,112
73936: 	ctx.r3.s64 = ctx.r1.s64 + 112;
73937: 	// bl 0x823dc188
73938: 	ctx.lr = 0x8243A84C;
73939: 	sub_823DC188(ctx, base);
73940: 	// lwz r11,148(r31)
73941: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 148);
73942: 	// li r5,1
73943: 	ctx.r5.s64 = 1;
73944: 	// addi r4,r1,112
73945: 	ctx.r4.s64 = ctx.r1.s64 + 112;
73946: 	// lwz r11,16(r11)
73947: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
73948: 	// lwz r3,0(r11)
73949: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
73950: 	// lwz r11,0(r3)
73951: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
73952: 	// lwz r11,8(r11)
73953: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
73954: 	// mtctr r11

=== Definition sub_8246D740 : harmonyrecomp_recomp.21.cpp:52777 ===
52777: DEFINE_REX_FUNC(sub_8246D740) {
52778: 	REX_FUNC_PROLOGUE();
52779: 	uint32_t ea{};
52780: 	// mflr r12
52781: 	ctx.r12.u64 = ctx.lr;
52782: 	// bl 0x827566bc
52783: 	ctx.lr = 0x8246D748;
52784: 	__savegprlr_29(ctx, base);
52785: 	// stwu r1,-176(r1)
52786: 	ea = -176 + ctx.r1.u32;
52787: 	REX_STORE_U32(ea, ctx.r1.u32);
52788: 	ctx.r1.u32 = ea;
52789: 	// lis r11,-32110
52790: 	ctx.r11.s64 = -2104360960;
52791: 	// mr r29,r5
52792: 	ctx.r29.u64 = ctx.r5.u64;
52793: 	// lwz r11,-9868(r11)
52794: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9868);
52795: 	// cmplwi cr6,r11,0
52796: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
52797: 	// beq cr6,0x8246d7d8
52798: 	if (ctx.cr6.eq) goto loc_8246D7D8;
52799: 	// cmplwi cr6,r3,0
52800: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
52801: 	// beq cr6,0x8246d780
52802: 	if (ctx.cr6.eq) goto loc_8246D780;
52803: 	// lwz r11,16(r3)
52804: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 16);
52805: 	// lwz r11,8(r11)
52806: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
52807: 	// cmplw cr6,r5,r11
52808: 	ctx.cr6.compare<uint32_t>(ctx.r5.u32, ctx.r11.u32, ctx.xer);
52809: 	// bge cr6,0x8246d780
52810: 	if (!ctx.cr6.lt) goto loc_8246D780;
52811: 	// li r3,0
52812: 	ctx.r3.s64 = 0;
52813: 	// b 0x8246d7dc
52814: 	goto loc_8246D7DC;
52815: loc_8246D780:
52816: 	// lwz r31,4(r4)
52817: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r4.u32 + 4);
52818: 	// lwz r30,8(r4)
52819: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r4.u32 + 8);
52820: 	// b 0x8246d7d0
52821: 	goto loc_8246D7D0;
52822: loc_8246D78C:
52823: 	// mr r4,r31
52824: 	ctx.r4.u64 = ctx.r31.u64;
52825: 	// addi r3,r1,80
52826: 	ctx.r3.s64 = ctx.r1.s64 + 80;
52827: 	// bl 0x8246d4a8
52828: 	ctx.lr = 0x8246D798;
52829: 	sub_8246D4A8(ctx, base);
52830: 	// lwz r11,124(r1)
52831: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
52832: 	// cmplwi cr6,r11,0
52833: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
52834: 	// beq cr6,0x8246d7bc
52835: 	if (ctx.cr6.eq) goto loc_8246D7BC;
52836: 	// lwz r11,112(r1)
52837: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 112);
52838: 	// cmplw cr6,r11,r29
52839: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r29.u32, ctx.xer);
52840: 	// bgt cr6,0x8246d7bc
52841: 	if (ctx.cr6.gt) goto loc_8246D7BC;
52842: 	// lwz r11,116(r1)
52843: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
52844: 	// cmplw cr6,r29,r11
52845: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
52846: 	// ble cr6,0x8246d7e4
52847: 	if (!ctx.cr6.gt) goto loc_8246D7E4;
52848: loc_8246D7BC:
52849: 	// li r5,0
52850: 	ctx.r5.s64 = 0;
52851: 	// li r4,1
52852: 	ctx.r4.s64 = 1;
52853: 	// addi r3,r1,84
52854: 	ctx.r3.s64 = ctx.r1.s64 + 84;
52855: 	// bl 0x82371af8
52856: 	ctx.lr = 0x8246D7CC;
52857: 	sub_82371AF8(ctx, base);
52858: 	// addi r31,r31,60
52859: 	ctx.r31.s64 = ctx.r31.s64 + 60;
52860: loc_8246D7D0:
52861: 	// cmplw cr6,r31,r30
52862: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
52863: 	// bne cr6,0x8246d78c
52864: 	if (!ctx.cr6.eq) goto loc_8246D78C;
52865: loc_8246D7D8:
52866: 	// li r3,-1
52867: 	ctx.r3.s64 = -1;
52868: loc_8246D7DC:
52869: 	// addi r1,r1,176
52870: 	ctx.r1.s64 = ctx.r1.s64 + 176;
52871: 	// b 0x8275670c
52872: 	__restgprlr_29(ctx, base);
52873: 	return;
52874: loc_8246D7E4:
52875: 	// li r5,0
52876: 	ctx.r5.s64 = 0;
52877: 	// lwz r31,80(r1)
52878: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
52879: 	// li r4,1
52880: 	ctx.r4.s64 = 1;
52881: 	// addi r3,r1,84
52882: 	ctx.r3.s64 = ctx.r1.s64 + 84;
52883: 	// bl 0x82371af8
52884: 	ctx.lr = 0x8246D7F8;
52885: 	sub_82371AF8(ctx, base);
52886: 	// mr r3,r31
52887: 	ctx.r3.u64 = ctx.r31.u64;
52888: 	// b 0x8246d7dc
52889: 	goto loc_8246D7DC;
52890: }

=== Definition sub_8246D8E8 : harmonyrecomp_recomp.21.cpp:53025 ===
53025: DEFINE_REX_FUNC(sub_8246D8E8) {
53026: 	REX_FUNC_PROLOGUE();
53027: 	uint32_t ea{};
53028: 	// mflr r12
53029: 	ctx.r12.u64 = ctx.lr;
53030: 	// bl 0x827566b4
53031: 	ctx.lr = 0x8246D8F0;
53032: 	__savegprlr_27(ctx, base);
53033: 	// stwu r1,-192(r1)
53034: 	ea = -192 + ctx.r1.u32;
53035: 	REX_STORE_U32(ea, ctx.r1.u32);
53036: 	ctx.r1.u32 = ea;
53037: 	// lis r11,-32110
53038: 	ctx.r11.s64 = -2104360960;
53039: 	// mr r28,r5
53040: 	ctx.r28.u64 = ctx.r5.u64;
53041: 	// mr r27,r6
53042: 	ctx.r27.u64 = ctx.r6.u64;
53043: 	// lwz r11,-9868(r11)
53044: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9868);
53045: 	// cmplwi cr6,r11,0
53046: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53047: 	// bne cr6,0x8246d914
53048: 	if (!ctx.cr6.eq) goto loc_8246D914;
53049: loc_8246D90C:
53050: 	// li r3,0
53051: 	ctx.r3.s64 = 0;
53052: 	// b 0x8246d9bc
53053: 	goto loc_8246D9BC;
53054: loc_8246D914:
53055: 	// cmplwi cr6,r3,0
53056: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
53057: 	// beq cr6,0x8246d934
53058: 	if (ctx.cr6.eq) goto loc_8246D934;
53059: 	// lwz r31,16(r3)
53060: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r3.u32 + 16);
53061: 	// lwz r11,8(r31)
53062: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
53063: 	// cmplw cr6,r28,r11
53064: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r11.u32, ctx.xer);
53065: 	// bge cr6,0x8246d934
53066: 	if (!ctx.cr6.lt) goto loc_8246D934;
53067: 	// li r30,0
53068: 	ctx.r30.s64 = 0;
53069: 	// b 0x8246d9ac
53070: 	goto loc_8246D9AC;
53071: loc_8246D934:
53072: 	// lwz r31,4(r4)
53073: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r4.u32 + 4);
53074: 	// lwz r29,8(r4)
53075: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r4.u32 + 8);
53076: 	// b 0x8246d984
53077: 	goto loc_8246D984;
53078: loc_8246D940:
53079: 	// mr r4,r31
53080: 	ctx.r4.u64 = ctx.r31.u64;
53081: 	// addi r3,r1,80
53082: 	ctx.r3.s64 = ctx.r1.s64 + 80;
53083: 	// bl 0x8246d4a8
53084: 	ctx.lr = 0x8246D94C;
53085: 	sub_8246D4A8(ctx, base);
53086: 	// lwz r11,124(r1)
53087: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
53088: 	// cmplwi cr6,r11,0
53089: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53090: 	// beq cr6,0x8246d970
53091: 	if (ctx.cr6.eq) goto loc_8246D970;
53092: 	// lwz r30,112(r1)
53093: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r1.u32 + 112);
53094: 	// cmplw cr6,r30,r28
53095: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r28.u32, ctx.xer);
53096: 	// bgt cr6,0x8246d970
53097: 	if (ctx.cr6.gt) goto loc_8246D970;
53098: 	// lwz r10,116(r1)
53099: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
53100: 	// cmplw cr6,r28,r10
53101: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r10.u32, ctx.xer);
53102: 	// ble cr6,0x8246d990
53103: 	if (!ctx.cr6.gt) goto loc_8246D990;
53104: loc_8246D970:
53105: 	// li r5,0
53106: 	ctx.r5.s64 = 0;
53107: 	// li r4,1
53108: 	ctx.r4.s64 = 1;
53109: 	// addi r3,r1,84
53110: 	ctx.r3.s64 = ctx.r1.s64 + 84;
53111: 	// bl 0x82371af8
53112: 	ctx.lr = 0x8246D980;
53113: 	sub_82371AF8(ctx, base);
53114: 	// addi r31,r31,60
53115: 	ctx.r31.s64 = ctx.r31.s64 + 60;
53116: loc_8246D984:
53117: 	// cmplw cr6,r31,r29
53118: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
53119: 	// bne cr6,0x8246d940
53120: 	if (!ctx.cr6.eq) goto loc_8246D940;
53121: 	// b 0x8246d90c
53122: 	goto loc_8246D90C;
53123: loc_8246D990:
53124: 	// li r5,0
53125: 	ctx.r5.s64 = 0;
53126: 	// lwz r31,16(r11)
53127: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
53128: 	// li r4,1
53129: 	ctx.r4.s64 = 1;
53130: 	// addi r3,r1,84
53131: 	ctx.r3.s64 = ctx.r1.s64 + 84;
53132: 	// bl 0x82371af8
53133: 	ctx.lr = 0x8246D9A4;
53134: 	sub_82371AF8(ctx, base);
53135: 	// cmplwi cr6,r31,0
53136: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
53137: 	// beq cr6,0x8246d90c
53138: 	if (ctx.cr6.eq) goto loc_8246D90C;
53139: loc_8246D9AC:
53140: 	// subf r11,r30,r28
53141: 	ctx.r11.u64 = ctx.r28.u64 - ctx.r30.u64;
53142: 	// mullw r11,r11,r27
53143: 	ctx.r11.s64 = int64_t(ctx.r11.s32) * int64_t(ctx.r27.s32);
53144: 	// add r11,r11,r31
53145: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r31.u64;
53146: 	// addi r3,r11,20
53147: 	ctx.r3.s64 = ctx.r11.s64 + 20;
53148: loc_8246D9BC:
53149: 	// addi r1,r1,192
53150: 	ctx.r1.s64 = ctx.r1.s64 + 192;
53151: 	// b 0x82756704
53152: 	__restgprlr_27(ctx, base);
53153: 	return;
53154: }

=== Counts ===
Definitions sub_823C8C40: 1
Definitions sub_8246D8E8: 1
Definitions sub_8246D740: 1
Direct calls sub_823C8D50: 51; contexts shown: 20
Direct calls sub_823C90C0: 7; contexts shown: 7

````
<!-- END TRANSCRIPT: armor-text-id-callers-20261128-201035.txt -->
