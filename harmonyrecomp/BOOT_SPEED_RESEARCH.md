# Boot row and speed-word research

Two complete historical reports from 2026-11-28. These are static, bounded investigations, not runtime traces or proof of item identity or movement formulas. See the Lucky Set research journal for subsequent findings and corrections. Original project exports are UTF-8 decoded with any BOM retained; CRLF and CR line endings are normalized to LF. SHA-256 values below refer to the original project-export bytes, not the normalized transcripts. Original absolute paths are retained and may contain user-specific information. Keep independent originals for byte-exact preservation.

## Report 1: speed-boot-candidates-20261128-212758-462.txt

- Original project path: `harmonyrecomp/research/speed-boot-candidates-20261128-212758-462.txt`
- Original project-export SHA-256: `302090484a8bb4b8beff09ad25623769f41dd2ce59515f620bfce0a477afc8e5`
- Original export bytes: 118811
- Scope: Base and loose official DLC GURD row scan; ranked stat fingerprints are hypotheses and do not identify a boot.

````````text
READ-ONLY SPEED BOOT CANDIDATE REPORT
Inputs: base guard table and loose official source DLC guard tables only.
No game files, saves, archives, packages, or mod settings are changed.
Paths in this report may include your Windows username.
Base SHA-256 matches recorded clean hash: True
Runtime row interpretation: file offset 20 + ordinal * 78; candidate global index = first + ordinal.
A global index is not necessarily the item ID used in movement code. Name/description words are not decoded.
Category values, stat offsets, and the row interpretation must not be treated as universal or individually confirmed.
In the tested Three 7s row, +54 is confirmed LCK; other stat labels below are hypotheses based on comparisons.
Stat words are unsigned raw big-endian values; negative bonuses or other encodings may not match the ranking.
Sonic screenshot fingerprint: STR +1, CON 0, INT +1, MND 0, LCK 0, HP +5, MP +5, DEF +5.
Score is the number of these eight hypothesized words that match; a score of 8 does not identify an item or prove speed.
No category filter is applied. A zero/partial match does not exclude an item or an alternate layout.
Reported speed tiers: default 1.0; Mercury 1.2; Retro 1.4; Winged/Fuma 1.5; Sonic 1.6. Not independently verified here.
This is not a runtime capture, a movement-code trace, or an exhaustive scan of mod packages or archives.

=== INPUT TABLES ===
BASE: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | SHA-256=E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050 | first=0 count=231 bytes=18038
OFFICIAL SOURCE DLC: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat | SHA-256=8D2B336D302D6D8CA1DCD7771FBBEBA56F417B5D16826523056690C6468B2F7C | first=236 count=4 bytes=332
OFFICIAL SOURCE DLC: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat | SHA-256=AC17AEA3FB0B7C494A7475994D0490D97B359CA18719BFC3F8EBB6077B495CE8 | first=231 count=5 bytes=410
OFFICIAL SOURCE DLC: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat | SHA-256=D5892061DF4A6C842443B04EC9DD4A57780E6D1E30EB63070CB9C0B6540AEC72 | first=240 count=5 bytes=410
OFFICIAL SOURCE DLC: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat | SHA-256=F76B6F71A39C0DED5AE3DDF2F3C7092BEDA34B7AE69B5F77A61104FC4041CB02 | first=245 count=5 bytes=410
Rows successfully scanned: 250

=== TOP SONIC STAT CANDIDATES (up to 30; includes ties only if within limit) ===
[6/8] OFFICIAL SOURCE DLC index?=237 ordinal=1 file+0x62 category=0x0004 mask=0x000007FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat
  STR=1 CON=1 INT=0 MND=0 LCK=0 HP=5 MP=5 DEF=5
  name-word=0x00000001 description-word=0x00000001
  row: 00 00 00 01 00 00 00 01 01 99 00 01 00 04 00 01 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 3C 00 01 00 01 00 00 00 00 00 00 00 05 00 05 00 05 00 0A 00 01 00 00 00 00 00 00 00 05 00 00 00 00
[5/8] BASE index?=72 ordinal=72 file+0x1604 category=0x0001 mask=0x00000020
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=1 CON=0 INT=0 MND=5 LCK=0 HP=5 MP=5 DEF=8
  name-word=0x00000048 description-word=0x00000048
  row: 00 00 00 48 00 00 00 48 00 01 00 01 00 01 00 00 00 00 00 20 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 00 00 00 00 00 00 01 00 00 00 00 00 05 00 00 00 05 00 05 00 08 00 0A 00 48 00 00 55 F0 00 00 00 04 00 00 00 4A
[5/8] BASE index?=85 ordinal=85 file+0x19FA category=0x0005 mask=0x000007FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=5 MP=5 DEF=2
  name-word=0x0000005E description-word=0x0000005E
  row: 00 00 00 5E 00 00 00 5E 00 04 00 00 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 05 00 02 00 0A 00 55 00 00 15 18 00 00 00 03 00 01 00 6D
[5/8] BASE index?=89 ordinal=89 file+0x1B32 category=0x0005 mask=0x000007FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=1 MND=0 LCK=0 HP=5 MP=0 DEF=3
  name-word=0x00000062 description-word=0x00000062
  row: 00 00 00 62 00 00 00 62 00 05 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 05 00 00 00 03 00 0A 00 59 00 00 0F A0 00 00 00 03 00 00 00 6A
[5/8] BASE index?=90 ordinal=90 file+0x1B80 category=0x0005 mask=0x000007FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=1 CON=0 INT=0 MND=0 LCK=0 HP=5 MP=0 DEF=3
  name-word=0x00000063 description-word=0x00000063
  row: 00 00 00 63 00 00 00 63 00 05 00 00 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 05 00 00 00 03 00 0A 00 5A 00 00 12 C0 00 00 00 03 00 01 00 69
[5/8] BASE index?=122 ordinal=122 file+0x2540 category=0x0005 mask=0x000007FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=5 MP=5 DEF=3
  name-word=0x00000084 description-word=0x00000084
  row: 00 00 00 84 00 00 00 84 00 03 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 05 00 03 00 0A 00 7A 00 00 1F 40 00 00 00 03 00 00 00 74
[5/8] BASE index?=148 ordinal=148 file+0x2D2C category=0x0002 mask=0x0000061C
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=1 CON=0 INT=0 MND=0 LCK=0 HP=5 MP=0 DEF=12
  name-word=0x000000A1 description-word=0x000000A1
  row: 00 00 00 A1 00 00 00 A1 00 05 00 01 00 02 00 00 00 00 06 1C 00 00 00 08 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 05 00 00 00 0C 00 0A 00 94 00 00 2E 18 00 00 00 03 00 00 00 AB
[4/8] BASE index?=5 ordinal=5 file+0x19A category=0x0004 mask=0x0000061F
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=3 CON=0 INT=0 MND=0 LCK=0 HP=5 MP=0 DEF=8
  name-word=0x00000005 description-word=0x00000005
  row: 00 00 00 05 00 00 00 05 00 02 00 01 00 04 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 05 00 00 00 08 00 0A 00 05 00 00 1A 90 00 00 00 04 00 00 00 18
[4/8] BASE index?=12 ordinal=12 file+0x3BC category=0x0004 mask=0x000007FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=0 MP=2 DEF=5
  name-word=0x0000000C description-word=0x0000000C
  row: 00 00 00 0C 00 00 00 0C 00 03 00 01 00 04 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 05 00 0A 00 0C 00 00 1A 90 00 00 00 03 00 00 00 17
[4/8] BASE index?=14 ordinal=14 file+0x458 category=0x0004 mask=0x0000063F
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=1 CON=0 INT=0 MND=0 LCK=0 HP=0 MP=0 DEF=2
  name-word=0x0000000E description-word=0x0000000E
  row: 00 00 00 0E 00 00 00 0E 00 09 00 01 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 0A 00 0E 00 00 05 14 00 00 00 01 00 00 00 05
[4/8] BASE index?=15 ordinal=15 file+0x4A6 category=0x0004 mask=0x0000063F
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=1 MND=0 LCK=0 HP=1 MP=0 DEF=2
  name-word=0x0000000F description-word=0x0000000F
  row: 00 00 00 0F 00 00 00 0F 00 08 00 00 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 FF FB 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 01 00 00 00 02 00 0A 00 0F 00 00 04 4C 00 00 00 02 00 01 00 06
[4/8] BASE index?=20 ordinal=20 file+0x62C category=0x0004 mask=0x0000063F
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=0 MP=0 DEF=5
  name-word=0x00000014 description-word=0x00000014
  row: 00 00 00 14 00 00 00 14 00 06 00 01 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 14 00 00 0B B8 00 00 00 02 00 00 00 0D
[4/8] BASE index?=28 ordinal=28 file+0x89C category=0x0004 mask=0x00000020
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=2 CON=0 INT=0 MND=3 LCK=0 HP=5 MP=5 DEF=8
  name-word=0x0000001C description-word=0x0000001C
  row: 00 00 00 1C 00 00 00 1C 00 00 00 01 00 04 00 00 00 00 00 20 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 03 00 00 00 05 00 05 00 08 00 0A 00 1C 00 00 3A 98 00 00 00 04 00 00 00 1D
[4/8] BASE index?=49 ordinal=49 file+0xF02 category=0x0001 mask=0x0000061F
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=3 CON=0 INT=0 MND=0 LCK=0 HP=5 MP=0 DEF=4
  name-word=0x00000031 description-word=0x00000031
  row: 00 00 00 31 00 00 00 31 00 05 00 01 00 01 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 05 00 00 00 04 00 0A 00 31 00 00 15 7C 00 00 00 03 00 00 00 3B
[4/8] BASE index?=51 ordinal=51 file+0xF9E category=0x0001 mask=0x000003FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=1 MND=0 LCK=0 HP=0 MP=0 DEF=3
  name-word=0x00000033 description-word=0x00000033
  row: 00 00 00 33 00 00 00 33 00 08 00 01 00 01 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 03 00 0A 00 33 00 00 09 60 00 00 00 02 00 01 00 2E
[4/8] BASE index?=53 ordinal=53 file+0x103A category=0x0001 mask=0x0000063F
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=0 MP=0 DEF=5
  name-word=0x00000035 description-word=0x00000035
  row: 00 00 00 35 00 00 00 35 00 06 00 01 00 01 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 FF FB 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 35 00 00 0F A0 00 00 00 02 00 00 00 36
[4/8] BASE index?=67 ordinal=67 file+0x147E category=0x0001 mask=0x0000061F
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=1 MND=0 LCK=0 HP=2 MP=0 DEF=1
  name-word=0x00000043 description-word=0x00000043
  row: 00 00 00 43 00 00 00 43 00 0A 00 01 00 01 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 02 00 00 00 01 00 0A 00 43 00 00 03 E8 00 00 00 01 00 01 00 26
[4/8] BASE index?=75 ordinal=75 file+0x16EE category=0x0001 mask=0x000001C0
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=3 INT=1 MND=0 LCK=0 HP=0 MP=5 DEF=3
  name-word=0x0000004B description-word=0x0000004B
  row: 00 00 00 4B 00 00 00 4B 00 05 00 01 00 01 00 00 00 00 01 C0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 01 00 00 00 00 00 00 00 05 00 03 00 0A 00 4B 00 00 11 30 00 00 00 03 00 00 00 39
[4/8] BASE index?=88 ordinal=88 file+0x1AE4 category=0x0005 mask=0x00000001
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=1 CON=1 INT=1 MND=0 LCK=0 HP=4 MP=4 DEF=4
  name-word=0x00000061 description-word=0x00000061
  row: 00 00 00 61 00 00 00 61 00 01 00 01 00 05 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 01 00 01 00 00 00 00 00 04 00 04 00 04 00 0A 00 58 00 00 46 50 00 00 00 04 00 00 00 7A
[4/8] BASE index?=107 ordinal=107 file+0x20AE category=0x0005 mask=0x000001E0
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=6 MP=6 DEF=5
  name-word=0x00000074 description-word=0x00000074
  row: 00 00 00 74 00 00 00 74 00 02 00 01 00 05 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 06 00 06 00 05 00 0A 00 6B 00 00 2E E0 00 00 00 04 00 00 00 75
[4/8] BASE index?=137 ordinal=137 file+0x29D2 category=0x0002 mask=0x000001E1
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=0 MP=5 DEF=17
  name-word=0x00000096 description-word=0x00000096
  row: 00 00 00 96 00 00 00 96 00 02 00 01 00 02 00 00 00 00 01 E1 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 11 00 0A 00 89 00 00 4E 20 00 00 00 04 00 00 00 C1
[4/8] BASE index?=141 ordinal=141 file+0x2B0A category=0x0002 mask=0x000001E0
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=0 MP=5 DEF=17
  name-word=0x0000009A description-word=0x0000009A
  row: 00 00 00 9A 00 00 00 9A 00 02 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 11 00 0A 00 8D 00 00 4E 20 00 00 00 04 00 00 00 C2
[4/8] BASE index?=144 ordinal=144 file+0x2BF4 category=0x0002 mask=0x0000061C
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=5 MP=0 DEF=14
  name-word=0x0000009D description-word=0x0000009D
  row: 00 00 00 9D 00 00 00 9D 00 04 00 01 00 02 00 00 00 00 06 1C 00 05 00 00 FF FB 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 0E 00 0A 00 90 00 00 2E E0 00 00 00 03 00 00 00 AD
[4/8] BASE index?=162 ordinal=162 file+0x3170 category=0x0002 mask=0x000007FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=1 CON=0 INT=0 MND=0 LCK=0 HP=1 MP=0 DEF=3
  name-word=0x000000AF description-word=0x000000AF
  row: 00 00 00 AF 00 00 00 AF 00 09 00 01 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 01 00 00 00 03 00 0A 00 A2 00 00 09 60 00 00 00 01 00 00 00 8E
[4/8] BASE index?=187 ordinal=187 file+0x390E category=0x0002 mask=0x000001E0
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=5 MP=0 DEF=13
  name-word=0x000000CC description-word=0x000000CC
  row: 00 00 00 CC 00 00 00 CC 00 04 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 0D 00 0A 00 BF 00 00 2F A8 00 00 00 03 00 00 00 AF
[4/8] BASE index?=193 ordinal=193 file+0x3AE2 category=0x0002 mask=0x000003FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=1 MND=0 LCK=0 HP=0 MP=0 DEF=6
  name-word=0x000000D3 description-word=0x000000D3
  row: 00 00 00 D3 00 00 00 D3 00 08 00 01 00 02 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 06 00 0A 00 C6 00 00 0E D8 00 00 00 02 00 00 00 94
[4/8] BASE index?=200 ordinal=200 file+0x3D04 category=0x0002 mask=0x000003FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=0 MP=0 DEF=5
  name-word=0x000000DA description-word=0x000000DA
  row: 00 00 00 DA 00 00 00 DA 00 09 00 01 00 02 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 CD 00 00 08 FC 00 00 00 01 00 00 00 90
[4/8] BASE index?=201 ordinal=201 file+0x3D52 category=0x0002 mask=0x000003FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=1 MND=0 LCK=0 HP=0 MP=0 DEF=2
  name-word=0x000000DB description-word=0x000000DB
  row: 00 00 00 DB 00 00 00 DB 00 09 00 01 00 02 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 02 00 0A 00 CE 00 00 05 DC 00 00 00 01 00 00 00 8C
[4/8] BASE index?=220 ordinal=220 file+0x431C category=0x0003 mask=0x000007FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=0 CON=0 INT=0 MND=0 LCK=0 HP=5 MP=3 DEF=4
  name-word=0x000000F3 description-word=0x000000F3
  row: 00 00 00 F3 00 00 00 F3 00 06 00 01 00 03 00 00 00 00 07 FF 00 05 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 03 00 04 00 0A 00 E1 00 00 07 D0 00 00 00 02 00 01 00 E3
[4/8] BASE index?=221 ordinal=221 file+0x436A category=0x0003 mask=0x000007FF
  Source: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  STR=1 CON=0 INT=0 MND=0 LCK=0 HP=4 MP=4 DEF=4
  name-word=0x000000F4 description-word=0x000000F4
  row: 00 00 00 F4 00 00 00 F4 00 05 00 01 00 03 00 00 00 00 07 FF 00 00 00 05 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 04 00 04 00 04 00 0A 00 E2 00 00 0F A0 00 00 00 03 00 01 00 E5

=== ALL VALID ROWS (raw bytes for subsequent comparison) ===
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=0 ordinal=0 offset=0x14 category=0x0004 mask=0x000001E0 score=1/8
  00 00 00 00 00 00 00 00 00 00 00 01 00 04 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 02 00 02 00 05 00 00 00 05 00 09 00 0A 00 00 00 00 75 30 00 00 00 04 00 02 00 1F
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=1 ordinal=1 offset=0x62 category=0x0004 mask=0x000007FF score=3/8
  00 00 00 01 00 00 00 01 01 96 00 01 00 04 00 01 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 32 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 01 00 00 00 00 00 00 00 05 00 00 00 21
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=2 ordinal=2 offset=0xB0 category=0x0004 mask=0x000001E0 score=3/8
  00 00 00 02 00 00 00 02 00 03 00 01 00 04 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 09 00 0A 00 02 00 00 1F 40 00 00 00 03 00 00 00 19
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=3 ordinal=3 offset=0xFE category=0x0004 mask=0x000007FF score=3/8
  00 00 00 03 00 00 00 03 01 31 00 01 00 04 00 24 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 03 00 00 00 00 00 00 00 03 00 00 00 13
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=4 ordinal=4 offset=0x14C category=0x0004 mask=0x0000063F score=3/8
  00 00 00 04 00 00 00 04 00 01 00 01 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 09 00 0A 00 04 00 00 23 28 00 00 00 04 00 00 00 1B
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=5 ordinal=5 offset=0x19A category=0x0004 mask=0x0000061F score=4/8
  00 00 00 05 00 00 00 05 00 02 00 01 00 04 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 05 00 00 00 08 00 0A 00 05 00 00 1A 90 00 00 00 04 00 00 00 18
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=6 ordinal=6 offset=0x1E8 category=0x0004 mask=0x0000063F score=3/8
  00 00 00 06 00 00 00 06 00 04 00 01 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00 0A 00 06 00 00 17 70 00 00 00 03 00 00 00 16
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=7 ordinal=7 offset=0x236 category=0x0004 mask=0x000007FF score=3/8
  00 00 00 07 00 00 00 07 01 32 00 01 00 04 00 01 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 07 00 00 00 00 00 00 00 03 00 00 00 14
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=8 ordinal=8 offset=0x284 category=0x0004 mask=0x000007FD score=3/8
  00 00 00 08 00 00 00 08 01 2F 00 01 00 04 00 02 00 00 07 FD 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 08 00 00 00 00 00 00 00 03 00 00 00 12
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=9 ordinal=9 offset=0x2D2 category=0x0004 mask=0x0000063F score=3/8
  00 00 00 09 00 00 00 09 01 2D 00 01 00 04 00 03 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 32 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 09 00 00 00 00 00 00 00 03 00 00 00 11
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=10 ordinal=10 offset=0x320 category=0x0004 mask=0x000001E0 score=1/8
  00 00 00 0A 00 00 00 0A 00 02 00 00 00 04 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 02 00 02 00 00 00 00 00 03 00 04 00 0A 00 0A 00 00 1E DC 00 00 00 04 00 00 00 1A
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=11 ordinal=11 offset=0x36E category=0x0004 mask=0x000007FF score=3/8
  00 00 00 0B 00 00 00 0B 00 05 00 01 00 04 00 00 00 00 07 FF 00 00 00 0A 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 0B 00 00 0A F0 00 00 00 03 00 00 00 0E
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=12 ordinal=12 offset=0x3BC category=0x0004 mask=0x000007FF score=4/8
  00 00 00 0C 00 00 00 0C 00 03 00 01 00 04 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 05 00 0A 00 0C 00 00 1A 90 00 00 00 03 00 00 00 17
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=13 ordinal=13 offset=0x40A category=0x0004 mask=0x0000063F score=3/8
  00 00 00 0D 00 00 00 0D 00 05 00 01 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 06 00 0A 00 0D 00 00 0E D8 00 00 00 03 00 00 00 0F
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=14 ordinal=14 offset=0x458 category=0x0004 mask=0x0000063F score=4/8
  00 00 00 0E 00 00 00 0E 00 09 00 01 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 0A 00 0E 00 00 05 14 00 00 00 01 00 00 00 05
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=15 ordinal=15 offset=0x4A6 category=0x0004 mask=0x0000063F score=4/8
  00 00 00 0F 00 00 00 0F 00 08 00 00 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 FF FB 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 01 00 00 00 02 00 0A 00 0F 00 00 04 4C 00 00 00 02 00 01 00 06
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=16 ordinal=16 offset=0x4F4 category=0x0004 mask=0x000001E0 score=2/8
  00 00 00 10 00 00 00 10 00 05 00 01 00 04 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 02 00 03 00 0A 00 10 00 00 0E 10 00 00 00 03 00 00 00 10
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=17 ordinal=17 offset=0x542 category=0x0004 mask=0x000001E0 score=3/8
  00 00 00 11 00 00 00 11 00 07 00 01 00 04 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 01 00 00 00 00 00 00 00 03 00 0A 00 11 00 00 08 FC 00 00 00 02 00 00 00 0B
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=18 ordinal=18 offset=0x590 category=0x0004 mask=0x000001E0 score=3/8
  00 00 00 12 00 00 00 12 00 08 00 01 00 04 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 12 00 00 07 08 00 00 00 02 00 00 00 08
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=19 ordinal=19 offset=0x5DE category=0x0004 mask=0x0000063F score=3/8
  00 00 00 13 00 00 00 13 00 0A 00 01 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 0A 00 13 00 00 03 20 00 00 00 01 00 00 00 01
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=20 ordinal=20 offset=0x62C category=0x0004 mask=0x0000063F score=4/8
  00 00 00 14 00 00 00 14 00 06 00 01 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 14 00 00 0B B8 00 00 00 02 00 00 00 0D
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=21 ordinal=21 offset=0x67A category=0x0004 mask=0x000001E0 score=3/8
  00 00 00 15 00 00 00 15 00 07 00 01 00 04 00 00 00 00 01 E0 00 00 00 00 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 03 00 0A 00 15 00 00 06 90 00 00 00 02 00 01 00 09
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=22 ordinal=22 offset=0x6C8 category=0x0004 mask=0x000001E0 score=2/8
  00 00 00 16 00 00 00 16 00 06 00 01 00 04 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 03 00 0A 00 16 00 00 0A 14 00 00 00 02 00 00 00 0C
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=23 ordinal=23 offset=0x716 category=0x0004 mask=0x000007FF score=3/8
  00 00 00 17 00 00 00 17 00 08 00 01 00 04 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 0A 00 17 00 00 05 DC 00 00 00 02 00 00 00 07
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=24 ordinal=24 offset=0x764 category=0x0004 mask=0x000007FF score=3/8
  00 00 00 18 00 00 00 18 00 0A 00 01 00 04 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 0A 00 18 00 00 01 F4 00 00 00 01 00 01 00 00
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=25 ordinal=25 offset=0x7B2 category=0x0004 mask=0x000001E0 score=3/8
  00 00 00 19 00 00 00 19 00 0A 00 01 00 04 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 02 00 0A 00 19 00 00 04 B0 00 00 00 01 00 00 00 02
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=26 ordinal=26 offset=0x800 category=0x0004 mask=0x0000063F score=3/8
  00 00 00 1A 00 00 00 1A 00 09 00 01 00 04 00 00 00 00 06 3F 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 0A 00 1A 00 00 03 20 00 00 00 01 00 00 00 03
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=27 ordinal=27 offset=0x84E category=0x0004 mask=0x0000021C score=2/8
  00 00 00 1B 00 00 00 1B 00 00 00 01 00 04 00 00 00 00 02 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 0A 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 03 00 00 00 08 00 00 00 09 00 0A 00 1B 00 00 4E 20 00 00 00 04 00 00 00 1E
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=28 ordinal=28 offset=0x89C category=0x0004 mask=0x00000020 score=4/8
  00 00 00 1C 00 00 00 1C 00 00 00 01 00 04 00 00 00 00 00 20 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 03 00 00 00 05 00 05 00 08 00 0A 00 1C 00 00 3A 98 00 00 00 04 00 00 00 1D
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=29 ordinal=29 offset=0x8EA category=0x0004 mask=0x0000063F score=3/8
  00 00 00 1D 00 00 00 1D 01 91 00 01 00 04 00 04 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 0A 00 1D 00 00 00 00 00 00 00 04 00 00 00 20
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=30 ordinal=30 offset=0x938 category=0x0004 mask=0x00000020 score=3/8
  00 00 00 1E 00 00 00 1E 00 01 00 01 00 04 00 00 00 00 00 20 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 00 00 00 00 00 00 01 00 00 00 00 00 02 00 00 00 03 00 03 00 07 00 0A 00 1E 00 00 2E E0 00 00 00 04 00 00 00 1C
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=31 ordinal=31 offset=0x986 category=0x0004 mask=0x00000020 score=3/8
  00 00 00 1F 00 00 00 1F 00 04 00 01 00 04 00 00 00 00 00 20 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 00 00 01 00 01 00 06 00 0A 00 1F 00 00 13 88 00 00 00 03 00 00 00 15
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=32 ordinal=32 offset=0x9D4 category=0x0004 mask=0x0000063F score=3/8
  00 00 00 20 00 00 00 20 00 07 00 01 00 04 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 0A 00 20 00 00 06 40 00 00 00 02 00 01 00 0A
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=33 ordinal=33 offset=0xA22 category=0x0004 mask=0x000001E0 score=3/8
  00 00 00 21 00 00 00 21 00 09 00 01 00 04 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 0A 00 21 00 00 03 E8 00 00 00 01 00 00 00 04
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=34 ordinal=34 offset=0xA70 category=0x0001 mask=0x000007FF score=3/8
  00 00 00 22 00 00 00 22 00 63 00 00 00 01 00 05 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 22 00 00 27 10 00 00 00 04 00 00 00 22
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=35 ordinal=35 offset=0xABE category=0x0001 mask=0x000007FF score=0/8
  00 00 00 23 00 00 00 23 01 97 00 01 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 05 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 05 00 05 00 0F 00 0F 00 0A 00 0A 00 23 00 00 C3 50 00 00 00 05 00 00 00 4F
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=36 ordinal=36 offset=0xB0C category=0x0001 mask=0x000001E0 score=1/8
  00 00 00 24 00 00 00 24 00 02 00 01 00 01 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 02 00 02 00 00 00 0A 00 07 00 0A 00 24 00 00 4E 20 00 00 00 04 00 00 00 46
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=37 ordinal=37 offset=0xB5A category=0x0001 mask=0x0000061F score=3/8
  00 00 00 25 00 00 00 25 00 01 00 01 00 01 00 00 00 00 06 1F 00 00 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 08 00 00 00 07 00 0A 00 25 00 00 46 50 00 00 00 04 00 00 00 47
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=38 ordinal=38 offset=0xBA8 category=0x0001 mask=0x000001C0 score=3/8
  00 00 00 26 00 00 00 26 00 03 00 01 00 01 00 00 00 00 01 C0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00 08 00 0A 00 26 00 00 27 10 00 00 00 03 00 00 00 3F
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=39 ordinal=39 offset=0xBF6 category=0x0001 mask=0x000001E0 score=3/8
  00 00 00 27 00 00 00 27 01 31 00 01 00 01 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 03 00 05 00 0A 00 27 00 00 00 00 00 00 00 04 00 00 00 4B
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=40 ordinal=40 offset=0xC44 category=0x0001 mask=0x000001E0 score=3/8
  00 00 00 28 00 00 00 28 00 01 00 01 00 01 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 05 00 07 00 0A 00 28 00 00 5D C0 00 00 00 04 00 00 00 49
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=41 ordinal=41 offset=0xC92 category=0x0001 mask=0x000001C0 score=2/8
  00 00 00 29 00 00 00 29 00 00 00 01 00 01 00 00 00 00 01 C0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 05 00 05 00 00 00 00 00 00 00 07 00 00 00 00 00 00 00 00 00 0F 00 09 00 0A 00 29 00 00 84 D0 00 00 00 04 00 00 00 4C
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=42 ordinal=42 offset=0xCE0 category=0x0001 mask=0x000001C0 score=3/8
  00 00 00 2A 00 00 00 2A 00 02 00 01 00 01 00 00 00 00 01 C0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 07 00 00 00 07 00 05 00 0A 00 2A 00 00 2E E0 00 00 00 04 00 00 00 44
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=43 ordinal=43 offset=0xD2E category=0x0001 mask=0x0000061F score=3/8
  00 00 00 2B 00 00 00 2B 00 02 00 01 00 01 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 03 00 00 00 00 00 03 00 00 00 08 00 0A 00 2B 00 00 2B C0 00 00 00 04 00 00 00 45
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=44 ordinal=44 offset=0xD7C category=0x0001 mask=0x0000061F score=3/8
  00 00 00 2C 00 00 00 2C 00 03 00 01 00 01 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 FF FB FF FB 00 00 00 00 00 00 00 00 00 05 00 0A 00 2C 00 00 1F 40 00 00 00 03 00 00 00 40
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=45 ordinal=45 offset=0xDCA category=0x0001 mask=0x0000061F score=2/8
  00 00 00 2D 00 00 00 2D 00 04 00 01 00 01 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 00 00 04 00 0A 00 2D 00 00 19 00 00 00 00 03 00 00 00 3D
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=46 ordinal=46 offset=0xE18 category=0x0001 mask=0x000007FF score=1/8
  00 00 00 2E 00 00 00 2E 00 07 00 01 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 FF F6 00 00 00 00 00 00 00 00 00 00 00 00 FF FD FF FD FF FD 00 00 00 00 00 06 00 0A 00 2E 00 00 0B B8 00 00 00 02 00 00 00 32
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=47 ordinal=47 offset=0xE66 category=0x0001 mask=0x000007FF score=2/8
  00 00 00 2F 00 00 00 2F 00 02 00 00 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 03 00 00 00 00 00 00 00 06 00 0A 00 2F 00 00 1F 40 00 00 00 04 00 02 00 42
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=48 ordinal=48 offset=0xEB4 category=0x0001 mask=0x000007FF score=3/8
  00 00 00 30 00 00 00 30 00 6B 00 01 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 05 00 0A 00 30 00 00 2E E0 00 00 00 04 00 00 00 43
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=49 ordinal=49 offset=0xF02 category=0x0001 mask=0x0000061F score=4/8
  00 00 00 31 00 00 00 31 00 05 00 01 00 01 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 05 00 00 00 04 00 0A 00 31 00 00 15 7C 00 00 00 03 00 00 00 3B
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=50 ordinal=50 offset=0xF50 category=0x0001 mask=0x000001E0 score=3/8
  00 00 00 32 00 00 00 32 00 05 00 00 00 01 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 02 00 00 00 00 00 00 00 05 00 03 00 0A 00 32 00 00 10 68 00 00 00 03 00 00 00 38
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=51 ordinal=51 offset=0xF9E category=0x0001 mask=0x000003FF score=4/8
  00 00 00 33 00 00 00 33 00 08 00 01 00 01 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 03 00 0A 00 33 00 00 09 60 00 00 00 02 00 01 00 2E
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=52 ordinal=52 offset=0xFEC category=0x0001 mask=0x000007FF score=3/8
  00 00 00 34 00 00 00 34 00 05 00 00 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 0A 00 34 00 00 14 50 00 00 00 03 00 02 00 3A
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=53 ordinal=53 offset=0x103A category=0x0001 mask=0x0000063F score=4/8
  00 00 00 35 00 00 00 35 00 06 00 01 00 01 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 FF FB 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 35 00 00 0F A0 00 00 00 02 00 00 00 36
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=54 ordinal=54 offset=0x1088 category=0x0001 mask=0x0000021F score=3/8
  00 00 00 36 00 00 00 36 00 08 00 01 00 01 00 00 00 00 02 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 01 00 00 00 00 00 00 00 02 00 0A 00 36 00 00 06 40 00 00 00 02 00 00 00 2C
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=55 ordinal=55 offset=0x10D6 category=0x0001 mask=0x000001E0 score=2/8
  00 00 00 37 00 00 00 37 00 04 00 01 00 01 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 02 00 00 00 00 00 00 00 03 00 0A 00 37 00 00 13 EC 00 00 00 03 00 00 00 3C
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=56 ordinal=56 offset=0x1124 category=0x0001 mask=0x000001E0 score=3/8
  00 00 00 38 00 00 00 38 00 03 00 01 00 01 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 03 00 00 00 00 00 00 00 03 00 04 00 0A 00 38 00 00 1F 40 00 00 00 03 00 00 00 41
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=57 ordinal=57 offset=0x1172 category=0x0001 mask=0x000003FF score=3/8
  00 00 00 39 00 00 00 39 00 07 00 01 00 01 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 0A 00 39 00 00 0A 28 00 00 00 02 00 00 00 30
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=58 ordinal=58 offset=0x11C0 category=0x0001 mask=0x000007FF score=2/8
  00 00 00 3A 00 00 00 3A 00 08 00 01 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 02 00 0A 00 3A 00 00 07 D0 00 00 00 02 00 00 00 2D
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=59 ordinal=59 offset=0x120E category=0x0001 mask=0x000007FF score=3/8
  00 00 00 3B 00 00 00 3B 00 09 00 01 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 02 00 0A 00 3B 00 00 03 E8 00 00 00 01 00 00 00 29
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=60 ordinal=60 offset=0x125C category=0x0001 mask=0x000007FF score=3/8
  00 00 00 3C 00 00 00 3C 00 07 00 01 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 3C 00 00 07 D0 00 00 00 02 00 00 00 31
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=61 ordinal=61 offset=0x12AA category=0x0001 mask=0x000001E0 score=2/8
  00 00 00 3D 00 00 00 3D 00 06 00 01 00 01 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 03 00 03 00 0A 00 3D 00 00 0E D8 00 00 00 02 00 00 00 37
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=62 ordinal=62 offset=0x12F8 category=0x0001 mask=0x000001E0 score=2/8
  00 00 00 3E 00 00 00 3E 00 07 00 01 00 01 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 02 00 03 00 0A 00 3E 00 00 08 98 00 00 00 02 00 00 00 2F
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=63 ordinal=63 offset=0x1346 category=0x0001 mask=0x0000061F score=3/8
  00 00 00 3F 00 00 00 3F 00 07 00 01 00 01 00 00 00 00 06 1F 00 00 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 00 00 04 00 0A 00 3F 00 00 0C 80 00 00 00 02 00 00 00 33
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=64 ordinal=64 offset=0x1394 category=0x0001 mask=0x000001C0 score=3/8
  00 00 00 40 00 00 00 40 00 06 00 01 00 01 00 00 00 00 01 C0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 04 00 0A 00 40 00 00 0C E4 00 00 00 02 00 00 00 34
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=65 ordinal=65 offset=0x13E2 category=0x0001 mask=0x000003FF score=3/8
  00 00 00 41 00 00 00 41 00 06 00 00 00 01 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 41 00 00 0A F0 00 00 00 02 00 01 00 35
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=66 ordinal=66 offset=0x1430 category=0x0001 mask=0x000007FF score=2/8
  00 00 00 42 00 00 00 42 00 09 00 00 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 01 00 02 00 0A 00 42 00 00 05 DC 00 00 00 01 00 01 00 2A
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=67 ordinal=67 offset=0x147E category=0x0001 mask=0x0000061F score=4/8
  00 00 00 43 00 00 00 43 00 0A 00 01 00 01 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 02 00 00 00 01 00 0A 00 43 00 00 03 E8 00 00 00 01 00 01 00 26
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=68 ordinal=68 offset=0x14CC category=0x0001 mask=0x000007FF score=3/8
  00 00 00 44 00 00 00 44 00 0A 00 00 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 0A 00 44 00 00 01 F4 00 00 00 01 00 01 00 23
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=69 ordinal=69 offset=0x151A category=0x0001 mask=0x000001E0 score=2/8
  00 00 00 45 00 00 00 45 00 09 00 01 00 01 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 01 00 0A 00 45 00 00 03 E8 00 00 00 01 00 00 00 27
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=70 ordinal=70 offset=0x1568 category=0x0001 mask=0x0000021C score=2/8
  00 00 00 46 00 00 00 46 00 00 00 01 00 01 00 00 00 00 02 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 0A 00 00 00 00 00 00 00 05 00 00 00 00 00 03 00 00 00 0A 00 00 00 0B 00 0A 00 46 00 00 88 B8 00 00 00 04 00 00 00 4D
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=71 ordinal=71 offset=0x15B6 category=0x0001 mask=0x00000020 score=2/8
  00 00 00 47 00 00 00 47 00 00 00 01 00 01 00 00 00 00 00 20 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 08 00 00 00 08 00 08 00 0B 00 0A 00 47 00 00 7D 00 00 00 00 04 00 00 00 4E
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=72 ordinal=72 offset=0x1604 category=0x0001 mask=0x00000020 score=5/8
  00 00 00 48 00 00 00 48 00 01 00 01 00 01 00 00 00 00 00 20 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 00 00 00 00 00 00 01 00 00 00 00 00 05 00 00 00 05 00 05 00 08 00 0A 00 48 00 00 55 F0 00 00 00 04 00 00 00 4A
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=73 ordinal=73 offset=0x1652 category=0x0001 mask=0x00000020 score=3/8
  00 00 00 49 00 00 00 49 00 04 00 01 00 01 00 00 00 00 00 20 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 00 00 03 00 03 00 06 00 0A 00 49 00 00 1A 90 00 00 00 03 00 00 00 3E
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=74 ordinal=74 offset=0x16A0 category=0x0001 mask=0x00000403 score=3/8
  00 00 00 4A 00 00 00 4A 00 01 00 01 00 01 00 29 00 00 04 03 00 00 00 00 00 00 00 00 00 00 00 00 FF FA 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 06 00 00 00 06 00 0A 00 4A 00 00 4D 58 00 00 00 04 00 00 00 48
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=75 ordinal=75 offset=0x16EE category=0x0001 mask=0x000001C0 score=4/8
  00 00 00 4B 00 00 00 4B 00 05 00 01 00 01 00 00 00 00 01 C0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 01 00 00 00 00 00 00 00 05 00 03 00 0A 00 4B 00 00 11 30 00 00 00 03 00 00 00 39
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=76 ordinal=76 offset=0x173C category=0x0001 mask=0x000007FF score=3/8
  00 00 00 4C 00 00 00 4C 00 09 00 01 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 03 00 0A 00 4C 00 00 03 E8 00 00 00 01 00 00 00 28
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=77 ordinal=77 offset=0x178A category=0x0001 mask=0x000007FF score=3/8
  00 00 00 4D 00 00 00 4D 00 0A 00 01 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 02 00 0A 00 4D 00 00 03 20 00 00 00 01 00 00 00 25
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=78 ordinal=78 offset=0x17D8 category=0x0001 mask=0x000003FF score=2/8
  00 00 00 4E 00 00 00 4E 00 08 00 01 00 01 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 01 00 02 00 0A 00 4E 00 00 07 08 00 00 00 02 00 00 00 2B
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=79 ordinal=79 offset=0x1826 category=0x0001 mask=0x000007FF score=3/8
  00 00 00 4F 00 00 00 4F 00 0A 00 01 00 01 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 0A 00 4F 00 00 01 F4 00 00 00 01 00 00 00 24
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=80 ordinal=80 offset=0x1874 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 59 00 00 00 59 01 93 00 01 00 05 00 06 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 50 00 00 00 00 00 00 00 04 00 00 00 81
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=81 ordinal=81 offset=0x18C2 category=0x0005 mask=0x00000001 score=1/8
  00 00 00 5A 00 00 00 5A 01 32 00 01 00 05 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 FF FA 00 06 00 06 00 06 00 06 00 00 00 00 00 03 00 03 00 03 00 03 00 00 00 00 00 00 00 04 00 0A 00 51 00 00 00 00 00 00 00 03 00 00 00 6F
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=82 ordinal=82 offset=0x1910 category=0x0005 mask=0x00000001 score=3/8
  00 00 00 5B 00 00 00 5B 01 93 00 00 00 05 00 0A 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 52 00 03 0D 40 00 00 00 04 00 02 00 82
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=83 ordinal=83 offset=0x195E category=0x0005 mask=0x000007FF score=3/8
  00 00 00 5C 00 00 00 5C 00 00 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 53 00 00 75 30 00 00 00 04 00 00 00 7C
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=84 ordinal=84 offset=0x19AC category=0x0005 mask=0x000007FF score=3/8
  00 00 00 5D 00 00 00 5D 00 00 00 00 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 54 00 00 4E 20 00 00 00 04 00 02 00 7B
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=85 ordinal=85 offset=0x19FA category=0x0005 mask=0x000007FF score=5/8
  00 00 00 5E 00 00 00 5E 00 04 00 00 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 05 00 02 00 0A 00 55 00 00 15 18 00 00 00 03 00 01 00 6D
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=86 ordinal=86 offset=0x1A48 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 5F 00 00 00 5F 00 06 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 03 00 0A 00 56 00 00 0D 48 00 00 00 02 00 00 00 67
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=87 ordinal=87 offset=0x1A96 category=0x0005 mask=0x000007FC score=3/8
  00 00 00 60 00 00 00 60 00 01 00 01 00 05 00 00 00 00 07 FC 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 00 00 00 00 01 00 0A 00 57 00 00 3A 98 00 00 00 04 00 00 00 79
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=88 ordinal=88 offset=0x1AE4 category=0x0005 mask=0x00000001 score=4/8
  00 00 00 61 00 00 00 61 00 01 00 01 00 05 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 01 00 01 00 00 00 00 00 04 00 04 00 04 00 0A 00 58 00 00 46 50 00 00 00 04 00 00 00 7A
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=89 ordinal=89 offset=0x1B32 category=0x0005 mask=0x000007FF score=5/8
  00 00 00 62 00 00 00 62 00 05 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 05 00 00 00 03 00 0A 00 59 00 00 0F A0 00 00 00 03 00 00 00 6A
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=90 ordinal=90 offset=0x1B80 category=0x0005 mask=0x000007FF score=5/8
  00 00 00 63 00 00 00 63 00 05 00 00 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 05 00 00 00 03 00 0A 00 5A 00 00 12 C0 00 00 00 03 00 01 00 69
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=91 ordinal=91 offset=0x1BCE category=0x0005 mask=0x000007FF score=1/8
  00 00 00 64 00 00 00 64 00 04 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 0F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 02 00 00 00 04 00 04 00 03 00 0A 00 5B 00 00 14 50 00 00 00 03 00 00 00 6E
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=92 ordinal=92 offset=0x1C1C category=0x0005 mask=0x000007FF score=3/8
  00 00 00 65 00 00 00 65 00 07 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 01 00 0A 00 5C 00 00 0E 10 00 00 00 02 00 00 00 64
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=93 ordinal=93 offset=0x1C6A category=0x0005 mask=0x000007FF score=3/8
  00 00 00 66 00 00 00 66 00 09 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 01 00 00 00 03 00 00 00 01 00 0A 00 5D 00 00 07 08 00 00 00 01 00 00 00 5C
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=94 ordinal=94 offset=0x1CB8 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 67 00 00 00 67 00 08 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 01 00 0A 00 5E 00 00 06 40 00 00 00 02 00 00 00 5F
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=95 ordinal=95 offset=0x1D06 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 68 00 00 00 68 00 09 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 0A 00 5F 00 00 03 E8 00 00 00 01 00 00 00 59
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=96 ordinal=96 offset=0x1D54 category=0x0005 mask=0x000007FF score=2/8
  00 00 00 69 00 00 00 69 00 07 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 FF FB 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 FF FF 00 02 00 02 00 03 00 0A 00 60 00 00 09 60 00 00 00 02 00 00 00 62
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=97 ordinal=97 offset=0x1DA2 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 6A 00 00 00 6A 00 0A 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 0A 00 61 00 00 01 2C 00 00 00 01 00 00 00 55
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=98 ordinal=98 offset=0x1DF0 category=0x0005 mask=0x000007FF score=2/8
  00 00 00 6B 00 00 00 6B 00 0A 00 00 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 0A 00 62 00 00 03 E8 00 00 00 01 00 01 00 58
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=99 ordinal=99 offset=0x1E3E category=0x0005 mask=0x000007FF score=3/8
  00 00 00 6C 00 00 00 6C 00 0A 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 01 00 01 00 0A 00 63 00 00 01 F4 00 00 00 01 00 01 00 56
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=100 ordinal=100 offset=0x1E8C category=0x0005 mask=0x000007FF score=3/8
  00 00 00 6D 00 00 00 6D 00 08 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 0A 00 64 00 00 05 14 00 00 00 02 00 00 00 5D
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=101 ordinal=101 offset=0x1EDA category=0x0005 mask=0x000007FF score=3/8
  00 00 00 6E 00 00 00 6E 01 30 00 01 00 05 00 0B 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 65 00 00 00 00 00 00 00 03 00 00 00 70
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=102 ordinal=102 offset=0x1F28 category=0x0005 mask=0x000007BC score=3/8
  00 00 00 6F 00 00 00 6F 01 95 00 00 00 05 00 0C 00 00 07 BC 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 66 00 03 0D 40 00 00 00 04 00 02 00 7F
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=103 ordinal=103 offset=0x1F76 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 70 00 00 00 70 01 97 00 01 00 05 00 0D 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 67 00 00 00 00 00 00 00 05 00 00 00 80
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=104 ordinal=104 offset=0x1FC4 category=0x0005 mask=0x000007FF score=2/8
  00 00 00 71 00 00 00 71 01 92 00 01 00 05 00 0E 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 0A 00 68 00 00 00 00 00 00 00 04 00 00 00 83
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=105 ordinal=105 offset=0x2012 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 72 00 00 00 72 00 02 00 01 00 05 00 0F 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 69 00 00 27 10 00 00 00 04 00 00 00 76
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=106 ordinal=106 offset=0x2060 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 73 00 00 00 73 00 68 00 01 00 05 00 25 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 6A 00 00 00 00 00 00 00 03 00 00 00 54
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=107 ordinal=107 offset=0x20AE category=0x0005 mask=0x000001E0 score=4/8
  00 00 00 74 00 00 00 74 00 02 00 01 00 05 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 06 00 06 00 05 00 0A 00 6B 00 00 2E E0 00 00 00 04 00 00 00 75
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=108 ordinal=108 offset=0x20FC category=0x0005 mask=0x000007FF score=3/8
  00 00 00 75 00 00 00 75 00 6A 00 01 00 05 00 06 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 6C 00 00 00 00 00 00 00 03 00 00 00 50
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=109 ordinal=109 offset=0x214A category=0x0005 mask=0x000001E0 score=1/8
  00 00 00 77 00 00 00 77 00 00 00 01 00 05 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 03 00 03 00 07 00 07 00 03 00 0A 00 6D 00 00 88 B8 00 00 00 04 00 00 00 7D
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=110 ordinal=110 offset=0x2198 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 78 00 00 00 78 00 69 00 01 00 05 00 11 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 6E 00 00 00 00 00 00 00 03 00 00 00 51
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=111 ordinal=111 offset=0x21E6 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 79 00 00 00 79 00 05 00 00 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 04 00 00 00 0A 00 6F 00 00 10 68 00 00 00 03 00 00 00 6B
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=112 ordinal=112 offset=0x2234 category=0x0005 mask=0x000007FF score=2/8
  00 00 00 7A 00 00 00 7A 00 06 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 03 00 03 00 02 00 0A 00 70 00 00 0E D8 00 00 00 02 00 01 00 65
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=113 ordinal=113 offset=0x2282 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 7B 00 00 00 7B 00 04 00 01 00 05 00 12 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 71 00 00 13 88 00 00 00 03 00 00 00 6C
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=114 ordinal=114 offset=0x22D0 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 7C 00 00 00 7C 01 2D 00 01 00 05 00 13 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 00 00 0A 00 72 00 00 13 88 00 00 00 03 00 00 00 71
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=115 ordinal=115 offset=0x231E category=0x0005 mask=0x000001E0 score=3/8
  00 00 00 7D 00 00 00 7D 00 02 00 01 00 05 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 03 00 01 00 05 00 05 00 04 00 0A 00 73 00 00 2A F8 00 00 00 04 00 00 00 77
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=116 ordinal=116 offset=0x236C category=0x0005 mask=0x000001E0 score=2/8
  00 00 00 7E 00 00 00 7E 00 09 00 01 00 05 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 02 00 01 00 0A 00 74 00 00 04 B0 00 00 00 01 00 00 00 5A
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=117 ordinal=117 offset=0x23BA category=0x0005 mask=0x000007FF score=1/8
  00 00 00 7F 00 00 00 7F 00 06 00 01 00 05 00 15 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 FF 9C 00 00 00 00 00 00 FF F6 00 03 00 03 00 03 00 03 00 00 00 00 00 00 00 06 00 0A 00 75 00 00 0C E4 00 00 00 02 00 00 00 68
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=118 ordinal=118 offset=0x2408 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 80 00 00 00 80 01 91 00 01 00 05 00 17 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 00 00 0A 00 76 00 00 27 10 00 00 00 04 00 00 00 84
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=119 ordinal=119 offset=0x2456 category=0x0005 mask=0x000001E0 score=2/8
  00 00 00 81 00 00 00 81 00 08 00 00 00 05 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 02 00 02 00 01 00 0A 00 77 00 00 07 08 00 00 00 02 00 01 00 60
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=120 ordinal=120 offset=0x24A4 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 82 00 00 00 82 00 03 00 00 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 19 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 78 00 00 17 70 00 00 00 03 00 02 00 72
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=121 ordinal=121 offset=0x24F2 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 83 00 00 00 83 00 03 00 00 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 19 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 79 00 00 17 70 00 00 00 03 00 02 00 73
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=122 ordinal=122 offset=0x2540 category=0x0005 mask=0x000007FF score=5/8
  00 00 00 84 00 00 00 84 00 03 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 05 00 03 00 0A 00 7A 00 00 1F 40 00 00 00 03 00 00 00 74
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=123 ordinal=123 offset=0x258E category=0x0005 mask=0x000007FF score=3/8
  00 00 00 85 00 00 00 85 00 07 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 03 00 02 00 0A 00 7B 00 00 09 C4 00 00 00 02 00 00 00 61
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=124 ordinal=124 offset=0x25DC category=0x0005 mask=0x000001E0 score=2/8
  00 00 00 86 00 00 00 86 00 07 00 01 00 05 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 02 00 02 00 01 00 0A 00 7C 00 00 0A F0 00 00 00 02 00 00 00 63
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=125 ordinal=125 offset=0x262A category=0x0005 mask=0x000001E0 score=2/8
  00 00 00 87 00 00 00 87 00 09 00 01 00 05 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 02 00 02 00 01 00 0A 00 7D 00 00 03 E8 00 00 00 01 00 00 00 5B
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=126 ordinal=126 offset=0x2678 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 88 00 00 00 88 00 08 00 01 00 05 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 01 00 0A 00 7E 00 00 05 DC 00 00 00 02 00 01 00 5E
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=127 ordinal=127 offset=0x26C6 category=0x0005 mask=0x000001E0 score=2/8
  00 00 00 89 00 00 00 89 00 06 00 00 00 05 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 04 00 02 00 0A 00 7F 00 00 0C 80 00 00 00 02 00 01 00 66
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=128 ordinal=128 offset=0x2714 category=0x0005 mask=0x000001E0 score=2/8
  00 00 00 8A 00 00 00 8A 00 0A 00 01 00 05 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 01 00 01 00 0A 00 80 00 00 01 F4 00 00 00 01 00 00 00 57
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=129 ordinal=129 offset=0x2762 category=0x0005 mask=0x000007FF score=3/8
  00 00 00 8E 00 00 00 8E 00 69 00 01 00 05 00 18 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 81 00 00 00 00 00 00 00 03 00 00 00 52
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=130 ordinal=130 offset=0x27B0 category=0x0005 mask=0x00000002 score=3/8
  00 00 00 8F 00 00 00 8F 00 01 00 01 00 05 00 2A 00 00 00 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 82 00 00 2B C0 00 00 00 04 00 00 00 78
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=131 ordinal=131 offset=0x27FE category=0x0005 mask=0x000007FF score=3/8
  00 00 00 90 00 00 00 90 00 69 00 01 00 05 00 19 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 83 00 00 00 00 00 00 00 03 00 00 00 53
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=132 ordinal=132 offset=0x284C category=0x0005 mask=0x0000061C score=3/8
  00 00 00 91 00 00 00 91 00 C9 00 01 00 05 00 1A 00 00 06 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 84 00 00 00 00 00 00 00 04 00 00 00 7E
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=133 ordinal=133 offset=0x289A category=0x0002 mask=0x000007FF score=0/8
  00 00 00 92 00 00 00 92 01 95 00 01 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 FF F3 00 0D 00 0D 00 0D 00 0D 00 00 00 00 00 04 00 04 00 04 00 04 00 04 00 00 00 2C 00 1A 00 0A 00 85 00 00 AB E0 00 00 00 05 00 00 00 D8
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=134 ordinal=134 offset=0x28E8 category=0x0002 mask=0x00000003 score=1/8
  00 00 00 93 00 00 00 93 01 96 00 01 00 02 00 00 00 00 00 03 00 00 00 00 00 00 00 0D 00 0D 00 0D FF F3 00 0D 00 00 00 00 00 00 00 00 00 00 00 06 00 06 00 06 00 06 00 00 00 0D 00 0D 00 1A 00 0A 00 86 00 00 00 00 00 00 00 05 00 00 00 D6
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=135 ordinal=135 offset=0x2936 category=0x0002 mask=0x00000001 score=2/8
  00 00 00 94 00 00 00 94 00 CD 00 01 00 02 00 00 00 00 00 01 00 00 00 0F 00 00 00 00 00 0F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 14 00 00 00 1B 00 0A 00 87 00 00 00 00 00 00 00 04 00 00 00 D1
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=136 ordinal=136 offset=0x2984 category=0x0002 mask=0x00000423 score=3/8
  00 00 00 95 00 00 00 95 00 00 00 01 00 02 00 00 00 00 04 23 00 00 00 00 00 00 FF F3 FF F3 FF F3 FF F3 00 0D 00 00 00 00 00 00 00 00 00 00 00 04 00 00 00 04 00 00 00 00 00 0D 00 00 00 1D 00 0A 00 88 00 00 61 A8 00 00 00 04 00 00 00 CC
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=137 ordinal=137 offset=0x29D2 category=0x0002 mask=0x000001E1 score=4/8
  00 00 00 96 00 00 00 96 00 02 00 01 00 02 00 00 00 00 01 E1 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 11 00 0A 00 89 00 00 4E 20 00 00 00 04 00 00 00 C1
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=138 ordinal=138 offset=0x2A20 category=0x0002 mask=0x00000407 score=3/8
  00 00 00 97 00 00 00 97 00 02 00 01 00 02 00 00 00 00 04 07 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 11 00 0A 00 8A 00 00 43 94 00 00 00 04 00 00 00 BF
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=139 ordinal=139 offset=0x2A6E category=0x0002 mask=0x000001E1 score=2/8
  00 00 00 98 00 00 00 98 00 01 00 01 00 02 00 00 00 00 01 E1 00 00 00 00 00 00 00 08 00 08 00 08 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 05 00 00 00 07 00 12 00 0A 00 8B 00 00 4E 20 00 00 00 04 00 00 00 C5
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=140 ordinal=140 offset=0x2ABC category=0x0002 mask=0x000007FF score=2/8
  00 00 00 99 00 00 00 99 00 CB 00 01 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 07 00 07 00 07 00 07 00 0A 00 8C 00 00 00 00 00 00 00 04 00 00 00 D2
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=141 ordinal=141 offset=0x2B0A category=0x0002 mask=0x000001E0 score=4/8
  00 00 00 9A 00 00 00 9A 00 02 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 11 00 0A 00 8D 00 00 4E 20 00 00 00 04 00 00 00 C2
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=142 ordinal=142 offset=0x2B58 category=0x0002 mask=0x0000061C score=3/8
  00 00 00 9B 00 00 00 9B 00 06 00 01 00 02 00 00 00 00 06 1C 00 0A 00 00 FF F6 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0C 00 0A 00 8E 00 00 1F 40 00 00 00 02 00 02 00 A3
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=143 ordinal=143 offset=0x2BA6 category=0x0002 mask=0x0000061C score=3/8
  00 00 00 9C 00 00 00 9C 00 04 00 01 00 02 00 00 00 00 06 1C 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00 00 00 10 00 0A 00 8F 00 00 35 E8 00 00 00 03 00 00 00 B3
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=144 ordinal=144 offset=0x2BF4 category=0x0002 mask=0x0000061C score=4/8
  00 00 00 9D 00 00 00 9D 00 04 00 01 00 02 00 00 00 00 06 1C 00 05 00 00 FF FB 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 0E 00 0A 00 90 00 00 2E E0 00 00 00 03 00 00 00 AD
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=145 ordinal=145 offset=0x2C42 category=0x0002 mask=0x0000061F score=3/8
  00 00 00 9E 00 00 00 9E 00 05 00 01 00 02 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0C 00 0A 00 91 00 00 37 78 00 00 00 03 00 02 00 A8
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=146 ordinal=146 offset=0x2C90 category=0x0002 mask=0x0000063F score=3/8
  00 00 00 9F 00 00 00 9F 00 07 00 01 00 02 00 00 00 00 06 3F 00 0F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00 0A 00 92 00 00 17 70 00 00 00 02 00 00 00 97
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=147 ordinal=147 offset=0x2CDE category=0x0002 mask=0x0000061C score=3/8
  00 00 00 A0 00 00 00 A0 00 06 00 01 00 02 00 00 00 00 06 1C 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0B 00 0A 00 93 00 00 20 D0 00 00 00 02 00 00 00 A0
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=148 ordinal=148 offset=0x2D2C category=0x0002 mask=0x0000061C score=5/8
  00 00 00 A1 00 00 00 A1 00 05 00 01 00 02 00 00 00 00 06 1C 00 00 00 08 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 05 00 00 00 0C 00 0A 00 94 00 00 2E 18 00 00 00 03 00 00 00 AB
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=149 ordinal=149 offset=0x2D7A category=0x0002 mask=0x000001E0 score=1/8
  00 00 00 A2 00 00 00 A2 00 05 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 02 00 00 00 00 00 03 00 09 00 0A 00 95 00 00 26 48 00 00 00 03 00 00 00 A5
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=150 ordinal=150 offset=0x2DC8 category=0x0002 mask=0x00000003 score=2/8
  00 00 00 A3 00 00 00 A3 01 30 00 01 00 02 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 06 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 04 00 00 00 04 00 04 00 0B 00 0A 00 96 00 00 00 00 00 00 00 03 00 00 00 9C
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=151 ordinal=151 offset=0x2E16 category=0x0002 mask=0x0000063C score=3/8
  00 00 00 A4 00 00 00 A4 00 05 00 01 00 02 00 00 00 00 06 3C 00 05 00 05 FF F6 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0D 00 0A 00 97 00 00 27 10 00 00 00 03 00 00 00 A6
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=152 ordinal=152 offset=0x2E64 category=0x0002 mask=0x0000061F score=3/8
  00 00 00 A5 00 00 00 A5 00 07 00 01 00 02 00 00 00 00 06 1F 00 00 00 05 00 00 00 00 00 00 FF EC 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0C 00 0A 00 98 00 00 1A 90 00 00 00 02 00 00 00 9B
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=153 ordinal=153 offset=0x2EB2 category=0x0002 mask=0x0000061F score=3/8
  00 00 00 A6 00 00 00 A6 00 09 00 01 00 02 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 0A 00 99 00 00 07 D0 00 00 00 01 00 01 00 8D
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=154 ordinal=154 offset=0x2F00 category=0x0002 mask=0x000001E0 score=1/8
  00 00 00 A7 00 00 00 A7 00 05 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 02 00 02 00 00 00 00 00 02 00 0A 00 0A 00 9A 00 00 2B 5C 00 00 00 03 00 00 00 AA
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=155 ordinal=155 offset=0x2F4E category=0x0002 mask=0x0000061F score=3/8
  00 00 00 A8 00 00 00 A8 00 08 00 01 00 02 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 FF E7 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 06 00 0A 00 9B 00 00 0B B8 00 00 00 02 00 00 00 91
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=156 ordinal=156 offset=0x2F9C category=0x0002 mask=0x000007FC score=3/8
  00 00 00 A9 00 00 00 A9 00 07 00 01 00 02 00 00 00 00 07 FC 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 01 00 00 00 02 00 00 00 0A 00 0A 00 9C 00 00 19 64 00 00 00 02 00 00 00 9A
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=157 ordinal=157 offset=0x2FEA category=0x0002 mask=0x00000003 score=3/8
  00 00 00 AA 00 00 00 AA 00 07 00 01 00 02 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 01 00 06 00 0A 00 9D 00 00 19 C8 00 00 00 02 00 00 00 96
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=158 ordinal=158 offset=0x3038 category=0x0002 mask=0x0000061C score=3/8
  00 00 00 AB 00 00 00 AB 00 08 00 01 00 02 00 00 00 00 06 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 07 00 0A 00 9E 00 00 10 CC 00 00 00 02 00 00 00 92
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=159 ordinal=159 offset=0x3086 category=0x0002 mask=0x000001E0 score=3/8
  00 00 00 AC 00 00 00 AC 00 08 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 01 00 08 00 0A 00 9F 00 00 13 88 00 00 00 02 00 00 00 95
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=160 ordinal=160 offset=0x30D4 category=0x0002 mask=0x000007FF score=2/8
  00 00 00 AD 00 00 00 AD 00 06 00 01 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 00 00 03 00 00 00 0A 00 0A 00 A0 00 00 20 6C 00 00 00 02 00 00 00 9E
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=161 ordinal=161 offset=0x3122 category=0x0002 mask=0x000007FF score=3/8
  00 00 00 AE 00 00 00 AE 00 0A 00 01 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 0A 00 A1 00 00 01 90 00 00 00 01 00 00 00 85
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=162 ordinal=162 offset=0x3170 category=0x0002 mask=0x000007FF score=4/8
  00 00 00 AF 00 00 00 AF 00 09 00 01 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 01 00 00 00 03 00 0A 00 A2 00 00 09 60 00 00 00 01 00 00 00 8E
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=163 ordinal=163 offset=0x31BE category=0x0002 mask=0x0000063F score=3/8
  00 00 00 B0 00 00 00 B0 00 09 00 01 00 02 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 A3 00 00 03 E8 00 00 00 01 00 01 00 8A
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=164 ordinal=164 offset=0x320C category=0x0002 mask=0x0000063F score=2/8
  00 00 00 B1 00 00 00 B1 01 95 00 01 00 02 00 2B 00 00 06 3F FF CE FF CE FF CE FF CE FF CE FF CE FF CE FF CE 00 00 00 00 00 00 00 00 00 32 00 0A 00 00 FF EC FF EC 00 00 FF EC 00 00 00 00 00 0A 00 A4 00 00 AF C8 00 00 00 05 00 00 00 D9
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=165 ordinal=165 offset=0x325A category=0x0002 mask=0x000007FF score=3/8
  00 00 00 B2 00 00 00 B2 01 94 00 01 00 02 00 1B 00 00 07 FF 00 0F 00 0F 00 0F 00 0F 00 0F 00 0F 00 0F 00 0F 00 00 00 00 00 00 00 00 FF EC 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 17 00 0A 00 A5 00 00 A4 10 00 00 00 05 00 00 00 DB
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=166 ordinal=166 offset=0x32A8 category=0x0002 mask=0x0000063C score=3/8
  00 00 00 B3 00 00 00 B3 01 92 00 01 00 02 00 09 00 00 06 3C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0C 00 0A 00 A6 00 00 98 58 00 00 00 05 00 00 00 DC
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=167 ordinal=167 offset=0x32F6 category=0x0002 mask=0x0000063F score=3/8
  00 00 00 B4 00 00 00 B4 01 96 00 01 00 02 00 1C 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 50 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 0A 00 A7 00 01 04 28 00 00 00 05 00 00 00 D5
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=168 ordinal=168 offset=0x3344 category=0x0002 mask=0x000001E0 score=1/8
  00 00 00 B5 00 00 00 B5 01 97 00 01 00 02 00 06 00 00 01 E0 00 00 00 00 00 00 00 0A 00 0A 00 0A 00 0A 00 0A 00 0F 00 0F 00 0F 00 00 00 02 00 04 00 04 00 08 00 08 00 00 00 14 00 14 00 19 00 0A 00 A8 00 00 C3 50 00 00 00 05 00 00 00 DA
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=169 ordinal=169 offset=0x3392 category=0x0002 mask=0x0000063F score=3/8
  00 00 00 B6 00 00 00 B6 01 95 00 01 00 02 00 1D 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 A9 00 00 00 00 00 00 00 05 00 00 00 D7
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=170 ordinal=170 offset=0x33E0 category=0x0002 mask=0x00000140 score=0/8
  00 00 00 B7 00 00 00 B7 00 00 00 01 00 02 00 00 00 00 01 40 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 03 00 03 00 03 00 03 00 0A 00 0A 00 15 00 0A 00 AA 00 00 8B D8 00 00 00 04 00 00 00 CE
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=171 ordinal=171 offset=0x342E category=0x0002 mask=0x0000063F score=2/8
  00 00 00 B8 00 00 00 B8 00 00 00 01 00 02 00 1E 00 00 06 3F 00 0A 00 0A 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 FF EC 00 00 00 00 00 05 00 05 00 00 00 14 00 00 00 21 00 0A 00 AB 00 00 61 A8 00 00 00 04 00 00 00 CD
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=172 ordinal=172 offset=0x347C category=0x0002 mask=0x0000061C score=2/8
  00 00 00 B9 00 00 00 B9 00 01 00 01 00 02 00 00 00 00 06 1C 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 05 00 00 00 0A 00 00 00 14 00 0A 00 AC 00 00 52 08 00 00 00 04 00 00 00 C8
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=173 ordinal=173 offset=0x34CA category=0x0002 mask=0x000001E0 score=3/8
  00 00 00 BB 00 00 00 BB 00 01 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 05 00 12 00 0A 00 AE 00 00 55 F0 00 00 00 04 00 00 00 C6
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=174 ordinal=174 offset=0x3518 category=0x0002 mask=0x000001E0 score=2/8
  00 00 00 BD 00 00 00 BD 00 04 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 0E 00 0A 00 B0 00 00 33 F4 00 00 00 03 00 00 00 B1
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=175 ordinal=175 offset=0x3566 category=0x0002 mask=0x000001E0 score=3/8
  00 00 00 BE 00 00 00 BE 00 02 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 00 00 08 00 0F 00 0A 00 B1 00 00 3E 80 00 00 00 04 00 00 00 BD
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=176 ordinal=176 offset=0x35B4 category=0x0002 mask=0x000001E0 score=2/8
  00 00 00 BF 00 00 00 BF 00 02 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 06 00 0F 00 0A 00 B2 00 00 3E 80 00 00 00 04 00 00 00 BE
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=177 ordinal=177 offset=0x3602 category=0x0002 mask=0x0000061F score=1/8
  00 00 00 C0 00 00 00 C0 00 02 00 01 00 02 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 03 00 00 00 0C 00 00 00 10 00 0A 00 B3 00 00 42 68 00 00 00 04 00 00 00 C0
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=178 ordinal=178 offset=0x3650 category=0x0002 mask=0x000001E0 score=3/8
  00 00 00 C1 00 00 00 C1 00 04 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 03 00 00 00 0E 00 0A 00 B4 00 00 36 B0 00 00 00 03 00 00 00 B4
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=179 ordinal=179 offset=0x369E category=0x0002 mask=0x000007FF score=0/8
  00 00 00 C2 00 00 00 C2 00 6B 00 01 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 01 00 01 00 00 00 00 00 0E 00 0A 00 B5 00 00 39 08 00 00 00 04 00 00 00 B5
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=180 ordinal=180 offset=0x36EC category=0x0002 mask=0x0000063F score=3/8
  00 00 00 C3 00 00 00 C3 00 02 00 00 00 02 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00 00 00 11 00 0A 00 B6 00 00 4E 20 00 00 00 04 00 02 00 C3
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=181 ordinal=181 offset=0x373A category=0x0002 mask=0x000001E0 score=3/8
  00 00 00 C4 00 00 00 C4 00 03 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 0A 00 00 00 0F 00 0A 00 B7 00 00 3E 80 00 00 00 03 00 00 00 B7
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=182 ordinal=182 offset=0x3788 category=0x0002 mask=0x000001E0 score=2/8
  00 00 00 C5 00 00 00 C5 00 05 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 0A 00 0A 00 B8 00 00 23 28 00 00 00 03 00 00 00 A7
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=183 ordinal=183 offset=0x37D6 category=0x0002 mask=0x000001E0 score=2/8
  00 00 00 C7 00 00 00 C7 00 04 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 00 00 0E 00 0A 00 BA 00 00 32 C8 00 00 00 03 00 00 00 B0
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=184 ordinal=184 offset=0x3824 category=0x0002 mask=0x000000C0 score=2/8
  00 00 00 C9 00 00 00 C9 00 05 00 01 00 02 00 00 00 00 00 C0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 05 00 05 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 02 00 0D 00 0A 00 BC 00 00 2C 24 00 00 00 03 00 00 00 AC
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=185 ordinal=185 offset=0x3872 category=0x0002 mask=0x00000060 score=2/8
  00 00 00 CA 00 00 00 CA 00 06 00 00 00 02 00 00 00 00 00 60 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 02 00 0A 00 0A 00 BD 00 00 1E 78 00 00 00 02 00 02 00 9F
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=186 ordinal=186 offset=0x38C0 category=0x0002 mask=0x000000C0 score=3/8
  00 00 00 CB 00 00 00 CB 00 06 00 01 00 02 00 00 00 00 00 C0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 0A 00 BE 00 00 21 34 00 00 00 02 00 02 00 A2
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=187 ordinal=187 offset=0x390E category=0x0002 mask=0x000001E0 score=4/8
  00 00 00 CC 00 00 00 CC 00 04 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 0D 00 0A 00 BF 00 00 2F A8 00 00 00 03 00 00 00 AF
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=188 ordinal=188 offset=0x395C category=0x0002 mask=0x0000061C score=3/8
  00 00 00 CD 00 00 00 CD 01 91 00 01 00 02 00 20 00 00 06 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 0A 00 C0 00 00 88 B8 00 00 00 05 00 00 00 DD
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=189 ordinal=189 offset=0x39AA category=0x0002 mask=0x0000061F score=2/8
  00 00 00 CE 00 00 00 CE 00 04 00 01 00 02 00 00 00 00 06 1F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 0D 00 0A 00 C1 00 00 30 70 00 00 00 03 00 00 00 AE
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=190 ordinal=190 offset=0x39F8 category=0x0002 mask=0x000007FF score=2/8
  00 00 00 CF 00 00 00 CF 00 06 00 01 00 02 00 00 00 00 07 FF 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 02 00 00 00 00 00 00 00 03 00 00 00 0B 00 0A 00 C2 00 00 23 F0 00 00 00 02 00 00 00 A4
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=191 ordinal=191 offset=0x3A46 category=0x0002 mask=0x000001E0 score=2/8
  00 00 00 D1 00 00 00 D1 00 07 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 08 00 0A 00 C4 00 00 14 B4 00 00 00 02 00 00 00 98
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=192 ordinal=192 offset=0x3A94 category=0x0002 mask=0x000003FF score=2/8
  00 00 00 D2 00 00 00 D2 00 08 00 01 00 02 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 02 00 00 00 06 00 0A 00 C5 00 00 0F A0 00 00 00 02 00 01 00 93
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=193 ordinal=193 offset=0x3AE2 category=0x0002 mask=0x000003FF score=4/8
  00 00 00 D3 00 00 00 D3 00 08 00 01 00 02 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 06 00 0A 00 C6 00 00 0E D8 00 00 00 02 00 00 00 94
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=194 ordinal=194 offset=0x3B30 category=0x0002 mask=0x000001E0 score=1/8
  00 00 00 D4 00 00 00 D4 00 05 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 03 00 00 00 00 00 00 00 0B 00 0A 00 C7 00 00 2A F8 00 00 00 03 00 00 00 A9
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=195 ordinal=195 offset=0x3B7E category=0x0002 mask=0x000007FF score=3/8
  00 00 00 D5 00 00 00 D5 00 07 00 01 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 02 00 09 00 0A 00 C8 00 00 18 38 00 00 00 02 00 01 00 99
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=196 ordinal=196 offset=0x3BCC category=0x0002 mask=0x000007FF score=3/8
  00 00 00 D6 00 00 00 D6 00 0A 00 00 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 0A 00 C9 00 00 01 90 00 00 00 01 00 01 00 86
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=197 ordinal=197 offset=0x3C1A category=0x0002 mask=0x000001E0 score=2/8
  00 00 00 D7 00 00 00 D7 00 0A 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 01 00 02 00 0A 00 CA 00 00 03 20 00 00 00 01 00 00 00 88
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=198 ordinal=198 offset=0x3C68 category=0x0002 mask=0x000001E0 score=3/8
  00 00 00 D8 00 00 00 D8 00 09 00 01 00 02 00 00 00 00 01 E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 03 00 0A 00 CB 00 00 03 20 00 00 00 01 00 00 00 8B
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=199 ordinal=199 offset=0x3CB6 category=0x0002 mask=0x000007FF score=3/8
  00 00 00 D9 00 00 00 D9 00 0A 00 00 00 02 00 00 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 0A 00 CC 00 00 01 2C 00 00 00 01 00 00 00 89
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=200 ordinal=200 offset=0x3D04 category=0x0002 mask=0x000003FF score=4/8
  00 00 00 DA 00 00 00 DA 00 09 00 01 00 02 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 CD 00 00 08 FC 00 00 00 01 00 00 00 90
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=201 ordinal=201 offset=0x3D52 category=0x0002 mask=0x000003FF score=4/8
  00 00 00 DB 00 00 00 DB 00 09 00 01 00 02 00 00 00 00 03 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 02 00 0A 00 CE 00 00 05 DC 00 00 00 01 00 00 00 8C
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=202 ordinal=202 offset=0x3DA0 category=0x0002 mask=0x00000001 score=3/8
  00 00 00 DC 00 00 00 DC 00 0A 00 00 00 02 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 0A 00 CF 00 00 01 F4 00 00 00 01 00 01 00 87
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=203 ordinal=203 offset=0x3DEE category=0x0002 mask=0x0000021C score=2/8
  00 00 00 DE 00 00 00 DE 01 96 00 01 00 02 00 00 00 00 02 1C 00 0A 00 0A 00 0A 00 00 00 00 00 00 00 00 00 00 00 0A 00 0A 00 0A 00 00 00 00 00 05 00 00 00 00 00 05 00 00 00 1E 00 00 00 1C 00 0A 00 D0 00 00 C3 50 00 00 00 05 00 00 00 D4
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=204 ordinal=204 offset=0x3E3C category=0x0002 mask=0x00000020 score=2/8
  00 00 00 DF 00 00 00 DF 01 96 00 01 00 02 00 00 00 00 00 20 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 04 00 00 00 00 00 0C 00 00 00 0F 00 0F 00 1A 00 0A 00 D1 00 00 C3 50 00 00 00 05 00 00 00 D3
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=205 ordinal=205 offset=0x3E8A category=0x0002 mask=0x00000020 score=3/8
  00 00 00 E0 00 00 00 E0 00 01 00 01 00 02 00 00 00 00 00 20 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 03 00 00 00 00 00 04 00 00 00 05 00 0A 00 12 00 0A 00 D2 00 00 59 D8 00 00 00 04 00 00 00 C7
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=206 ordinal=206 offset=0x3ED8 category=0x0002 mask=0x00000020 score=3/8
  00 00 00 E1 00 00 00 E1 00 03 00 01 00 02 00 00 00 00 00 20 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 00 00 00 00 02 00 00 00 0A 00 05 00 0F 00 0A 00 D3 00 00 3F 48 00 00 00 03 00 00 00 BC
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=207 ordinal=207 offset=0x3F26 category=0x0002 mask=0x00000002 score=2/8
  00 00 00 E2 00 00 00 E2 00 00 00 01 00 02 00 00 00 00 00 02 00 00 00 00 00 00 00 0A 00 0A 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00 00 00 0C 00 0C 00 18 00 0A 00 D4 00 00 88 B8 00 00 00 04 00 00 00 D0
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=208 ordinal=208 offset=0x3F74 category=0x0002 mask=0x000007FF score=2/8
  00 00 00 E3 00 00 00 E3 00 00 00 01 00 02 00 00 00 00 07 FF 00 08 00 08 00 08 00 08 00 08 00 08 00 08 00 08 00 08 00 08 00 08 00 00 00 00 00 00 00 00 00 05 00 05 00 00 00 0A 00 0A 00 17 00 0A 00 D5 00 00 88 B8 00 00 00 04 00 00 00 CF
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=209 ordinal=209 offset=0x3FC2 category=0x0002 mask=0x0000063F score=3/8
  00 00 00 E4 00 00 00 E4 00 01 00 01 00 02 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 1E 00 0A 00 D6 00 00 5D C0 00 00 00 04 00 00 00 CB
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=210 ordinal=210 offset=0x4010 category=0x0002 mask=0x0000063F score=3/8
  00 00 00 E5 00 00 00 E5 00 01 00 01 00 02 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 16 00 0A 00 D7 00 00 4E 20 00 00 00 04 00 00 00 CA
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=211 ordinal=211 offset=0x405E category=0x0002 mask=0x0000063F score=2/8
  00 00 00 E6 00 00 00 E6 00 02 00 01 00 02 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 03 00 00 00 00 00 00 00 00 00 12 00 0A 00 D8 00 00 4E 20 00 00 00 04 00 00 00 C4
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=212 ordinal=212 offset=0x40AC category=0x0002 mask=0x0000061C score=2/8
  00 00 00 E7 00 00 00 E7 00 04 00 01 00 02 00 21 00 00 06 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 04 00 00 00 00 00 00 00 00 00 00 00 0F 00 0A 00 D9 00 00 35 E8 00 00 00 03 00 00 00 B2
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=213 ordinal=213 offset=0x40FA category=0x0002 mask=0x0000063F score=3/8
  00 00 00 EA 00 00 00 EA 00 03 00 01 00 02 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 10 00 0A 00 DA 00 00 3D B8 00 00 00 03 00 00 00 B8
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=214 ordinal=214 offset=0x4148 category=0x0002 mask=0x0000063F score=3/8
  00 00 00 EB 00 00 00 EB 00 03 00 01 00 02 00 00 00 00 06 3F 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 10 00 0A 00 DB 00 00 3D B8 00 00 00 03 00 00 00 B9
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=215 ordinal=215 offset=0x4196 category=0x0002 mask=0x0000063F score=3/8
  00 00 00 EC 00 00 00 C8 00 03 00 01 00 02 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 10 00 0A 00 DC 00 00 3D B8 00 00 00 03 00 00 00 BA
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=216 ordinal=216 offset=0x41E4 category=0x0002 mask=0x0000063F score=3/8
  00 00 00 ED 00 00 00 ED 00 03 00 01 00 02 00 00 00 00 06 3F 00 00 00 00 00 00 00 00 00 1E 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 10 00 0A 00 DD 00 00 3D B8 00 00 00 03 00 00 00 BB
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=217 ordinal=217 offset=0x4232 category=0x0002 mask=0x0000063F score=3/8
  00 00 00 EE 00 00 00 EE 00 06 00 01 00 02 00 22 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 32 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00 0A 00 DE 00 00 23 28 00 00 00 02 00 00 00 9D
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=218 ordinal=218 offset=0x4280 category=0x0003 mask=0x00000003 score=3/8
  00 00 00 F1 00 00 00 F1 00 00 00 01 00 03 00 00 00 00 00 03 00 00 00 00 00 00 00 0F 00 0F 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 0D 00 0D 00 06 00 0A 00 DF 00 00 4E 20 00 00 00 04 00 00 00 EB
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=219 ordinal=219 offset=0x42CE category=0x0003 mask=0x00000003 score=3/8
  00 00 00 F2 00 00 00 F2 00 01 00 01 00 03 00 00 00 00 00 03 00 00 00 00 00 00 00 0A 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 00 02 00 00 00 08 00 08 00 05 00 0A 00 E0 00 00 3A 98 00 00 00 04 00 00 00 E9
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=220 ordinal=220 offset=0x431C category=0x0003 mask=0x000007FF score=4/8
  00 00 00 F3 00 00 00 F3 00 06 00 01 00 03 00 00 00 00 07 FF 00 05 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 03 00 04 00 0A 00 E1 00 00 07 D0 00 00 00 02 00 01 00 E3
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=221 ordinal=221 offset=0x436A category=0x0003 mask=0x000007FF score=4/8
  00 00 00 F4 00 00 00 F4 00 05 00 01 00 03 00 00 00 00 07 FF 00 00 00 05 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 04 00 04 00 04 00 0A 00 E2 00 00 0F A0 00 00 00 03 00 01 00 E5
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=222 ordinal=222 offset=0x43B8 category=0x0003 mask=0x000007FF score=3/8
  00 00 00 F5 00 00 00 F5 00 02 00 01 00 03 00 00 00 00 07 FF 00 00 00 00 00 05 00 05 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 04 00 06 00 05 00 0A 00 E3 00 00 27 10 00 00 00 04 00 02 00 E8
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=223 ordinal=223 offset=0x4406 category=0x0003 mask=0x000007FF score=3/8
  00 00 00 F6 00 00 00 F6 00 00 00 01 00 03 00 00 00 00 07 FF 00 00 00 00 00 00 00 08 00 08 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 0A 00 0F 00 05 00 0A 00 E4 00 00 4E 20 00 00 00 04 00 00 00 EA
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=224 ordinal=224 offset=0x4454 category=0x0003 mask=0x000007FF score=4/8
  00 00 00 F7 00 00 00 F7 00 66 00 01 00 03 00 23 00 00 07 FF 00 00 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 00 00 00 00 02 00 05 00 05 00 04 00 0A 00 E5 00 00 0B B8 00 00 00 03 00 00 00 E4
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=225 ordinal=225 offset=0x44A2 category=0x0003 mask=0x000007FF score=2/8
  00 00 00 F8 00 00 00 F8 00 03 00 01 00 03 00 00 00 00 07 FF 00 00 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 02 00 00 00 03 00 08 00 03 00 0A 00 E6 00 00 1F 40 00 00 00 03 00 00 00 E7
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=226 ordinal=226 offset=0x44F0 category=0x0003 mask=0x000007FF score=2/8
  00 00 00 F9 00 00 00 F9 00 07 00 01 00 03 00 00 00 00 07 FF 00 00 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 03 00 03 00 03 00 0A 00 E7 00 00 05 DC 00 00 00 02 00 00 00 E2
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=227 ordinal=227 offset=0x453E category=0x0003 mask=0x000007FF score=3/8
  00 00 00 FA 00 00 00 FA 00 09 00 01 00 03 00 00 00 00 07 FF 00 00 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02 00 02 00 02 00 0A 00 E8 00 00 03 20 00 00 00 01 00 01 00 E0
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=228 ordinal=228 offset=0x458C category=0x0003 mask=0x000007FF score=3/8
  00 00 00 FB 00 00 00 FB 00 0A 00 01 00 03 00 00 00 00 07 FF 00 00 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 0A 00 E9 00 00 01 2C 00 00 00 01 00 01 00 DF
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=229 ordinal=229 offset=0x45DA category=0x0003 mask=0x000007FF score=4/8
  00 00 00 FD 00 00 00 FD 00 08 00 01 00 03 00 00 00 00 07 FF 00 00 00 00 00 00 00 05 00 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 01 00 01 00 02 00 0A 00 EA 00 00 03 E8 00 00 00 02 00 01 00 E1
BASE | D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat | index?=230 ordinal=230 offset=0x4628 category=0x0003 mask=0x000007FF score=3/8
  00 00 00 FF 00 00 00 FF 00 04 00 01 00 03 00 11 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00 03 00 03 00 03 00 0A 00 EB 00 00 17 70 00 00 00 03 00 00 00 E6
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat | index?=236 ordinal=0 offset=0x14 category=0x0005 mask=0x000007FF score=2/8
  00 00 00 00 00 00 00 00 00 6D 00 01 00 05 00 14 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 19 00 19 FF 9C 00 19 00 00 FF F6 00 06 00 06 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 F0 00 00 00 00 00 00 00 03 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat | index?=237 ordinal=1 offset=0x62 category=0x0004 mask=0x000007FF score=6/8
  00 00 00 01 00 00 00 01 01 99 00 01 00 04 00 01 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 3C 00 01 00 01 00 00 00 00 00 00 00 05 00 05 00 05 00 0A 00 01 00 00 00 00 00 00 00 05 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat | index?=238 ordinal=2 offset=0xB0 category=0x0003 mask=0x000007FF score=3/8
  00 00 00 02 00 00 00 02 01 35 00 01 00 03 00 0B 00 00 07 FF 00 0A 00 0A 00 0A 00 00 00 00 00 00 00 00 00 00 00 0A 00 0A 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0F 00 00 00 05 00 0A 00 F1 00 00 00 00 00 00 00 04 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat | index?=239 ordinal=3 offset=0xFE category=0x0003 mask=0x000007FF score=3/8
  00 00 00 03 00 00 00 03 00 D1 00 01 00 03 00 1F 00 00 07 FF 00 0A 00 0A 00 0A 00 00 00 00 00 00 00 00 00 00 00 0A 00 0A 00 0A 00 00 00 32 00 00 00 00 00 00 00 00 00 05 00 00 00 0F 00 05 00 0A 00 F2 00 00 00 00 00 00 00 03 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat | index?=231 ordinal=0 offset=0x14 category=0x0003 mask=0x0000021C score=2/8
  00 00 00 00 00 00 00 00 01 98 00 01 00 03 00 00 00 00 02 1C 00 00 00 00 00 00 00 0F 00 0F 00 0F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 00 00 00 00 03 00 00 00 32 00 00 00 08 00 0A 00 EC 00 00 00 00 00 00 00 05 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat | index?=232 ordinal=1 offset=0x62 category=0x0001 mask=0x000007FF score=4/8
  00 00 00 01 00 00 00 01 00 D0 00 01 00 01 00 1C 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 50 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 ED 00 00 00 00 00 00 00 04 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat | index?=233 ordinal=2 offset=0xB0 category=0x0004 mask=0x000007FF score=4/8
  00 00 00 02 00 00 00 02 01 34 00 01 00 04 00 02 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 28 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 08 00 00 00 00 00 00 00 04 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat | index?=234 ordinal=3 offset=0xFE category=0x0005 mask=0x000007FF score=3/8
  00 00 00 03 00 00 00 03 00 6C 00 01 00 05 00 19 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 0A 00 EE 00 00 00 00 00 00 00 03 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat | index?=235 ordinal=4 offset=0x14C category=0x0005 mask=0x000007FF score=3/8
  00 00 00 04 00 00 00 04 00 6C 00 01 00 05 00 18 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 0A 00 EF 00 00 00 00 00 00 00 03 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat | index?=240 ordinal=0 offset=0x14 category=0x0002 mask=0x0000021C score=1/8
  00 00 00 00 00 00 00 00 01 9A 00 01 00 02 00 21 00 00 02 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00 08 00 04 00 00 00 00 00 05 00 1E 00 1E 00 1D 00 0A 00 F3 00 00 00 00 00 00 00 05 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat | index?=241 ordinal=1 offset=0x62 category=0x0001 mask=0x0000021C score=1/8
  00 00 00 01 00 00 00 01 01 9A 00 01 00 01 00 21 00 00 02 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04 00 06 00 03 00 00 00 00 00 05 00 0A 00 0A 00 0A 00 0A 00 F4 00 00 00 00 00 00 00 05 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat | index?=242 ordinal=2 offset=0xB0 category=0x0004 mask=0x0000021C score=1/8
  00 00 00 02 00 00 00 02 01 9A 00 01 00 04 00 01 00 00 02 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 28 00 04 00 02 00 00 00 00 00 03 00 08 00 08 00 08 00 0A 00 F5 00 00 00 00 00 00 00 05 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat | index?=243 ordinal=3 offset=0xFE category=0x0003 mask=0x0000021C score=1/8
  00 00 00 03 00 00 00 03 01 36 00 01 00 03 00 21 00 00 02 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 03 00 02 00 00 00 00 00 02 00 0C 00 0C 00 06 00 0A 00 F6 00 00 00 00 00 00 00 05 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat | index?=244 ordinal=4 offset=0x14C category=0x0004 mask=0x000007FF score=4/8
  00 00 00 04 00 00 00 04 01 9A 00 01 00 04 00 24 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 28 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 03 00 00 00 00 00 00 00 05 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat | index?=245 ordinal=0 offset=0x14 category=0x0002 mask=0x0000061C score=2/8
  00 00 00 00 00 00 00 00 01 9B 00 01 00 02 00 06 00 00 06 1C 00 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 0F 00 0F 00 0F 00 00 00 03 00 08 00 08 00 00 00 00 00 00 00 00 00 1E 00 19 00 0A 00 F7 00 00 00 00 00 00 00 05 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat | index?=246 ordinal=1 offset=0x62 category=0x0001 mask=0x0000061C score=2/8
  00 00 00 01 00 00 00 01 01 9B 00 01 00 01 00 06 00 00 06 1C 00 00 00 0A 00 00 00 00 00 00 00 00 00 00 00 0A 00 0F 00 0F 00 0F 00 00 00 02 00 06 00 06 00 00 00 00 00 00 00 00 00 1E 00 0A 00 0A 00 F8 00 00 00 00 00 00 00 05 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat | index?=247 ordinal=2 offset=0xB0 category=0x0004 mask=0x0000061C score=2/8
  00 00 00 02 00 00 00 02 01 9B 00 01 00 04 00 01 00 00 06 1C 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 0A 00 0F 00 0F 00 0F 00 00 00 32 00 04 00 04 00 00 00 00 00 00 00 00 00 0A 00 08 00 0A 00 F9 00 00 00 00 00 00 00 05 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat | index?=248 ordinal=3 offset=0xFE category=0x0003 mask=0x000007FF score=2/8
  00 00 00 03 00 00 00 03 01 37 00 01 00 03 00 0E 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 0A 00 0A 00 00 00 01 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 01 00 0A 00 FA 00 00 00 00 00 00 00 04 00 00 00 00
OFFICIAL SOURCE DLC | D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat | index?=249 ordinal=4 offset=0x14C category=0x0003 mask=0x000007FF score=2/8
  00 00 00 04 00 00 00 04 00 D3 00 01 00 03 00 06 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 0A 00 0A 00 00 00 03 00 00 00 00 00 00 00 00 00 05 00 00 00 00 00 01 00 0A 00 FB 00 00 00 00 00 00 00 05 00 00 00 00

````````

## Report 2: boot-speed-word-20261128-213223-274.txt

- Original project path: `harmonyrecomp/research/boot-speed-word-20261128-213223-274.txt`
- Original project-export SHA-256: `b5eba581bb73b762be65d9cf7d32e230cee17ac5efabb9004e65c393556394b3`
- Original export bytes: 283943
- Scope: Candidate row +44 value search and bounded generated-code trace; field interpretation and runtime movement effects are not established by the scan.

````````text
READ-ONLY BOOT SPEED-WORD HYPOTHESIS REPORT
No game files, saves, archives, packages or mod settings are modified. Paths may reveal the Windows username.
Base matches recorded clean SHA256: True
Candidate +44 is a 16-bit big-endian word under the 20-byte runtime-row interpretation. It is NOT a proven speed field.
Values 20,40,50,60,100 are hypotheses from reported percentage increases, not verified multipliers. Names, IDs, stat labels and meaning of category are not established by this scan.
Nonmatching items, other encodings, mod packages and archives are not covered. Correlation is not proof; other effects may share values.

=== INPUTS ===
BASE: D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat first=0 count=231 SHA256=E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050
DLC: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat first=236 count=4 SHA256=8D2B336D302D6D8CA1DCD7771FBBEBA56F417B5D16826523056690C6468B2F7C
DLC: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat first=231 count=5 SHA256=AC17AEA3FB0B7C494A7475994D0490D97B359CA18719BFC3F8EBB6077B495CE8
DLC: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat first=240 count=5 SHA256=D5892061DF4A6C842443B04EC9DD4A57780E6D1E30EB63070CB9C0B6540AEC72
DLC: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat first=245 count=5 SHA256=F76B6F71A39C0DED5AE3DDF2F3C7092BEDA34B7AE69B5F77A61104FC4041CB02

=== ROWS WITH CANDIDATE WORD 20/40/50/60/100 ===
+44=20 BASE index?=3 ordinal=3 file+0xFE category=0x0004 source=D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  raw words +46..+60: 0,0,0,0,0,0,0,3
  00 00 00 03 00 00 00 03 01 31 00 01 00 04 00 24 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 03 00 00 00 00 00 00 00 03 00 00 00 13
+44=20 BASE index?=7 ordinal=7 file+0x236 category=0x0004 source=D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  raw words +46..+60: 0,0,0,0,0,0,0,3
  00 00 00 07 00 00 00 07 01 32 00 01 00 04 00 01 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 07 00 00 00 00 00 00 00 03 00 00 00 14
+44=20 BASE index?=74 ordinal=74 file+0x16A0 category=0x0001 source=D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  raw words +46..+60: 0,0,0,0,0,6,0,6
  00 00 00 4A 00 00 00 4A 00 01 00 01 00 01 00 29 00 00 04 03 00 00 00 00 00 00 00 00 00 00 00 00 FF FA 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 06 00 00 00 06 00 0A 00 4A 00 00 4D 58 00 00 00 04 00 00 00 48
+44=20 BASE index?=169 ordinal=169 file+0x3392 category=0x0002 source=D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  raw words +46..+60: 0,0,0,0,0,0,0,0
  00 00 00 B6 00 00 00 B6 01 95 00 01 00 02 00 1D 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 A9 00 00 00 00 00 00 00 05 00 00 00 D7
+44=20 BASE index?=188 ordinal=188 file+0x395C category=0x0002 source=D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  raw words +46..+60: 0,0,0,0,0,0,0,15
  00 00 00 CD 00 00 00 CD 01 91 00 01 00 02 00 20 00 00 06 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0F 00 0A 00 C0 00 00 88 B8 00 00 00 05 00 00 00 DD
+44=40 DLC index?=233 ordinal=2 file+0xB0 category=0x0004 source=D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658\data\item\guardset_dlc02.dat
  raw words +46..+60: 0,0,0,0,0,0,0,5
  00 00 00 02 00 00 00 02 01 34 00 01 00 04 00 02 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 28 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 08 00 00 00 00 00 00 00 04 00 00 00 00
+44=40 DLC index?=242 ordinal=2 file+0xB0 category=0x0004 source=D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat
  raw words +46..+60: 4,2,0,0,3,8,8,8
  00 00 00 02 00 00 00 02 01 9A 00 01 00 04 00 01 00 00 02 1C 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 28 00 04 00 02 00 00 00 00 00 03 00 08 00 08 00 08 00 0A 00 F5 00 00 00 00 00 00 00 05 00 00 00 00
+44=40 DLC index?=244 ordinal=4 file+0x14C category=0x0004 source=D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58\data\item\guardset_dlc04.dat
  raw words +46..+60: 0,0,0,0,0,0,0,5
  00 00 00 04 00 00 00 04 01 9A 00 01 00 04 00 24 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 28 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 05 00 0A 00 03 00 00 00 00 00 00 00 05 00 00 00 00
+44=50 BASE index?=1 ordinal=1 file+0x62 category=0x0004 source=D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  raw words +46..+60: 0,0,0,0,0,0,0,0
  00 00 00 01 00 00 00 01 01 96 00 01 00 04 00 01 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 32 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0A 00 01 00 00 00 00 00 00 00 05 00 00 00 21
+44=50 BASE index?=9 ordinal=9 file+0x2D2 category=0x0004 source=D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  raw words +46..+60: 0,0,0,0,0,0,0,3
  00 00 00 09 00 00 00 09 01 2D 00 01 00 04 00 03 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 32 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 00 0A 00 09 00 00 00 00 00 00 00 03 00 00 00 11
+44=50 BASE index?=164 ordinal=164 file+0x320C category=0x0002 source=D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  raw words +46..+60: 10,0,65516,65516,0,65516,0,0
  00 00 00 B1 00 00 00 B1 01 95 00 01 00 02 00 2B 00 00 06 3F FF CE FF CE FF CE FF CE FF CE FF CE FF CE FF CE 00 00 00 00 00 00 00 00 00 32 00 0A 00 00 FF EC FF EC 00 00 FF EC 00 00 00 00 00 0A 00 A4 00 00 AF C8 00 00 00 05 00 00 00 D9
+44=50 BASE index?=217 ordinal=217 file+0x4232 category=0x0002 source=D:\Games\Retro\Recompiles\harmonyrecomp\assets\data\player\guardset.dat
  raw words +46..+60: 0,0,0,0,0,0,0,8
  00 00 00 EE 00 00 00 EE 00 06 00 01 00 02 00 22 00 00 06 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 32 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00 0A 00 DE 00 00 23 28 00 00 00 02 00 00 00 9D
+44=50 DLC index?=239 ordinal=3 file+0xFE category=0x0003 source=D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat
  raw words +46..+60: 0,0,0,0,5,0,15,5
  00 00 00 03 00 00 00 03 00 D1 00 01 00 03 00 1F 00 00 07 FF 00 0A 00 0A 00 0A 00 00 00 00 00 00 00 00 00 00 00 0A 00 0A 00 0A 00 00 00 32 00 00 00 00 00 00 00 00 00 05 00 00 00 0F 00 05 00 0A 00 F2 00 00 00 00 00 00 00 03 00 00 00 00
+44=50 DLC index?=247 ordinal=2 file+0xB0 category=0x0004 source=D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758\data\item\guardset_dlc07.dat
  raw words +46..+60: 4,4,0,0,0,0,10,8
  00 00 00 02 00 00 00 02 01 9B 00 01 00 04 00 01 00 00 06 1C 00 00 00 00 00 0A 00 00 00 00 00 00 00 00 00 0A 00 0F 00 0F 00 0F 00 00 00 32 00 04 00 04 00 00 00 00 00 00 00 00 00 0A 00 08 00 0A 00 F9 00 00 00 00 00 00 00 05 00 00 00 00
+44=60 DLC index?=237 ordinal=1 file+0x62 category=0x0004 source=D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\assets\dlc\8DB70085912C5829AC27A086CB48D8B39E2744FA58\data\item\guardset_dlc03.dat
  raw words +46..+60: 1,1,0,0,0,5,5,5
  00 00 00 01 00 00 00 01 01 99 00 01 00 04 00 01 00 00 07 FF 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 3C 00 01 00 01 00 00 00 00 00 00 00 05 00 05 00 05 00 0A 00 01 00 00 00 00 00 00 00 05 00 00 00 00

=== GENERATED CODE HEURISTIC ===
Source files: 66; functions seen: 34306; incomplete or oversized: 4; candidate functions: 11
Search: a PPC lhz/lha/lwz at decimal displacement 44 (or 0x2c), plus direct armor lookup helper OR immediate stride 78 in same function. Includes false positives and misses indirect, indexed and differently expressed accesses. Row offset and pointer origin may differ.
=== sub_823A9CD0 harmonyrecomp_recomp.15.cpp:2034-3382 score=3 helper=True stride=True ===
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
=== sub_823C9448 harmonyrecomp_recomp.16.cpp:17730-18129 score=3 helper=True stride=True ===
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
=== sub_823C9C98 harmonyrecomp_recomp.16.cpp:19127-19447 score=3 helper=True stride=True ===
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
=== sub_823FD200 harmonyrecomp_recomp.18.cpp:3-2196 score=3 helper=True stride=True ===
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
=== sub_8245E2B0 harmonyrecomp_recomp.21.cpp:14517-16173 score=3 helper=True stride=True ===
14517: DEFINE_REX_FUNC(sub_8245E2B0) {
14518: 	REX_FUNC_PROLOGUE();
14519: 	PPCRegister temp{};
14520: 	uint32_t ea{};
14521: 	// mflr r12
14522: 	ctx.r12.u64 = ctx.lr;
14523: 	// bl 0x827566b4
14524: 	ctx.lr = 0x8245E2B8;
14525: 	__savegprlr_27(ctx, base);
14526: 	// stwu r1,-144(r1)
14527: 	ea = -144 + ctx.r1.u32;
14528: 	REX_STORE_U32(ea, ctx.r1.u32);
14529: 	ctx.r1.u32 = ea;
14530: 	// lis r29,-32110
14531: 	ctx.r29.s64 = -2104360960;
14532: 	// mr r30,r3
14533: 	ctx.r30.u64 = ctx.r3.u64;
14534: 	// mr r27,r4
14535: 	ctx.r27.u64 = ctx.r4.u64;
14536: 	// mr r28,r5
14537: 	ctx.r28.u64 = ctx.r5.u64;
14538: 	// lwz r11,-9852(r29)
14539: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
14540: 	// cmplwi cr6,r11,0
14541: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14542: 	// beq cr6,0x8245e2fc
14543: 	if (ctx.cr6.eq) goto loc_8245E2FC;
14544: 	// lwz r3,4(r11)
14545: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14546: 	// cmplwi cr6,r3,0
14547: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14548: 	// beq cr6,0x8245e2fc
14549: 	if (ctx.cr6.eq) goto loc_8245E2FC;
14550: 	// li r6,78
14551: 	ctx.r6.s64 = 78;
14552: 	// mr r5,r30
14553: 	ctx.r5.u64 = ctx.r30.u64;
14554: 	// addi r4,r11,12
14555: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14556: 	// bl 0x8246d8e8
14557: 	ctx.lr = 0x8245E2F4;
14558: 	sub_8246D8E8(ctx, base);
14559: 	// lwz r11,-9852(r29)
14560: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
14561: 	// b 0x8245e300
14562: 	goto loc_8245E300;
14563: loc_8245E2FC:
14564: 	// li r3,0
14565: 	ctx.r3.s64 = 0;
14566: loc_8245E300:
14567: 	// cmplwi cr6,r3,0
14568: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14569: 	// beq cr6,0x8245e310
14570: 	if (ctx.cr6.eq) goto loc_8245E310;
14571: 	// lha r10,46(r3)
14572: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 46));
14573: 	// b 0x8245e314
14574: 	goto loc_8245E314;
14575: loc_8245E310:
14576: 	// li r10,0
14577: 	ctx.r10.s64 = 0;
14578: loc_8245E314:
14579: 	// extsw r10,r10
14580: 	ctx.r10.s64 = ctx.r10.s32;
14581: 	// lfs f0,28(r28)
14582: 	ctx.fpscr.disableFlushMode();
14583: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 28);
14584: 	ctx.f0.f64 = double(temp.f32);
14585: 	// cmplwi cr6,r11,0
14586: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14587: 	// std r10,80(r1)
14588: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14589: 	// lfd f13,80(r1)
14590: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14591: 	// fcfid f13,f13
14592: 	ctx.f13.f64 = double(ctx.f13.s64);
14593: 	// frsp f13,f13
14594: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14595: 	// fadds f0,f13,f0
14596: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14597: 	// stfs f0,28(r28)
14598: 	temp.f32 = float(ctx.f0.f64);
14599: 	REX_STORE_U32(ctx.r28.u32 + 28, temp.u32);
14600: 	// beq cr6,0x8245e360
14601: 	if (ctx.cr6.eq) goto loc_8245E360;
14602: 	// lwz r3,4(r11)
14603: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14604: 	// cmplwi cr6,r3,0
14605: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14606: 	// beq cr6,0x8245e360
14607: 	if (ctx.cr6.eq) goto loc_8245E360;
14608: 	// li r6,78
14609: 	ctx.r6.s64 = 78;
14610: 	// mr r5,r30
14611: 	ctx.r5.u64 = ctx.r30.u64;
14612: 	// addi r4,r11,12
14613: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14614: 	// bl 0x8246d8e8
14615: 	ctx.lr = 0x8245E358;
14616: 	sub_8246D8E8(ctx, base);
14617: 	// lwz r11,-9852(r29)
14618: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
14619: 	// b 0x8245e364
14620: 	goto loc_8245E364;
14621: loc_8245E360:
14622: 	// li r3,0
14623: 	ctx.r3.s64 = 0;
14624: loc_8245E364:
14625: 	// cmplwi cr6,r3,0
14626: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14627: 	// beq cr6,0x8245e374
14628: 	if (ctx.cr6.eq) goto loc_8245E374;
14629: 	// lha r10,48(r3)
14630: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 48));
14631: 	// b 0x8245e378
14632: 	goto loc_8245E378;
14633: loc_8245E374:
14634: 	// li r10,0
14635: 	ctx.r10.s64 = 0;
14636: loc_8245E378:
14637: 	// extsw r10,r10
14638: 	ctx.r10.s64 = ctx.r10.s32;
14639: 	// lfs f0,32(r28)
14640: 	ctx.fpscr.disableFlushMode();
14641: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 32);
14642: 	ctx.f0.f64 = double(temp.f32);
14643: 	// cmplwi cr6,r11,0
14644: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14645: 	// std r10,80(r1)
14646: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14647: 	// lfd f13,80(r1)
14648: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14649: 	// fcfid f13,f13
14650: 	ctx.f13.f64 = double(ctx.f13.s64);
14651: 	// frsp f13,f13
14652: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14653: 	// fadds f0,f13,f0
14654: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14655: 	// stfs f0,32(r28)
14656: 	temp.f32 = float(ctx.f0.f64);
14657: 	REX_STORE_U32(ctx.r28.u32 + 32, temp.u32);
14658: 	// beq cr6,0x8245e3c4
14659: 	if (ctx.cr6.eq) goto loc_8245E3C4;
14660: 	// lwz r3,4(r11)
14661: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14662: 	// cmplwi cr6,r3,0
14663: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14664: 	// beq cr6,0x8245e3c4
14665: 	if (ctx.cr6.eq) goto loc_8245E3C4;
14666: 	// li r6,78
14667: 	ctx.r6.s64 = 78;
14668: 	// mr r5,r30
14669: 	ctx.r5.u64 = ctx.r30.u64;
14670: 	// addi r4,r11,12
14671: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14672: 	// bl 0x8246d8e8
14673: 	ctx.lr = 0x8245E3BC;
14674: 	sub_8246D8E8(ctx, base);
14675: 	// lwz r11,-9852(r29)
14676: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
14677: 	// b 0x8245e3c8
14678: 	goto loc_8245E3C8;
14679: loc_8245E3C4:
14680: 	// li r3,0
14681: 	ctx.r3.s64 = 0;
14682: loc_8245E3C8:
14683: 	// cmplwi cr6,r3,0
14684: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14685: 	// beq cr6,0x8245e3d8
14686: 	if (ctx.cr6.eq) goto loc_8245E3D8;
14687: 	// lha r10,50(r3)
14688: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 50));
14689: 	// b 0x8245e3dc
14690: 	goto loc_8245E3DC;
14691: loc_8245E3D8:
14692: 	// li r10,0
14693: 	ctx.r10.s64 = 0;
14694: loc_8245E3DC:
14695: 	// extsw r10,r10
14696: 	ctx.r10.s64 = ctx.r10.s32;
14697: 	// lfs f0,36(r28)
14698: 	ctx.fpscr.disableFlushMode();
14699: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 36);
14700: 	ctx.f0.f64 = double(temp.f32);
14701: 	// cmplwi cr6,r11,0
14702: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14703: 	// std r10,80(r1)
14704: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14705: 	// lfd f13,80(r1)
14706: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14707: 	// fcfid f13,f13
14708: 	ctx.f13.f64 = double(ctx.f13.s64);
14709: 	// frsp f13,f13
14710: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14711: 	// fadds f0,f13,f0
14712: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14713: 	// stfs f0,36(r28)
14714: 	temp.f32 = float(ctx.f0.f64);
14715: 	REX_STORE_U32(ctx.r28.u32 + 36, temp.u32);
14716: 	// beq cr6,0x8245e428
14717: 	if (ctx.cr6.eq) goto loc_8245E428;
14718: 	// lwz r3,4(r11)
14719: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14720: 	// cmplwi cr6,r3,0
14721: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14722: 	// beq cr6,0x8245e428
14723: 	if (ctx.cr6.eq) goto loc_8245E428;
14724: 	// li r6,78
14725: 	ctx.r6.s64 = 78;
14726: 	// mr r5,r30
14727: 	ctx.r5.u64 = ctx.r30.u64;
14728: 	// addi r4,r11,12
14729: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14730: 	// bl 0x8246d8e8
14731: 	ctx.lr = 0x8245E420;
14732: 	sub_8246D8E8(ctx, base);
14733: 	// lwz r11,-9852(r29)
14734: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
14735: 	// b 0x8245e42c
14736: 	goto loc_8245E42C;
14737: loc_8245E428:
14738: 	// li r3,0
14739: 	ctx.r3.s64 = 0;
14740: loc_8245E42C:
14741: 	// cmplwi cr6,r3,0
14742: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14743: 	// beq cr6,0x8245e43c
14744: 	if (ctx.cr6.eq) goto loc_8245E43C;
14745: 	// lha r10,52(r3)
14746: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 52));
14747: 	// b 0x8245e440
14748: 	goto loc_8245E440;
14749: loc_8245E43C:
14750: 	// li r10,0
14751: 	ctx.r10.s64 = 0;
14752: loc_8245E440:
14753: 	// extsw r10,r10
14754: 	ctx.r10.s64 = ctx.r10.s32;
14755: 	// lfs f0,40(r28)
14756: 	ctx.fpscr.disableFlushMode();
14757: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 40);
14758: 	ctx.f0.f64 = double(temp.f32);
14759: 	// cmplwi cr6,r11,0
14760: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14761: 	// std r10,80(r1)
14762: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14763: 	// lfd f13,80(r1)
14764: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14765: 	// fcfid f13,f13
14766: 	ctx.f13.f64 = double(ctx.f13.s64);
14767: 	// frsp f13,f13
14768: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14769: 	// fadds f0,f13,f0
14770: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14771: 	// stfs f0,40(r28)
14772: 	temp.f32 = float(ctx.f0.f64);
14773: 	REX_STORE_U32(ctx.r28.u32 + 40, temp.u32);
14774: 	// beq cr6,0x8245e48c
14775: 	if (ctx.cr6.eq) goto loc_8245E48C;
14776: 	// lwz r3,4(r11)
14777: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14778: 	// cmplwi cr6,r3,0
14779: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14780: 	// beq cr6,0x8245e48c
14781: 	if (ctx.cr6.eq) goto loc_8245E48C;
14782: 	// li r6,78
14783: 	ctx.r6.s64 = 78;
14784: 	// mr r5,r30
14785: 	ctx.r5.u64 = ctx.r30.u64;
14786: 	// addi r4,r11,12
14787: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14788: 	// bl 0x8246d8e8
14789: 	ctx.lr = 0x8245E484;
14790: 	sub_8246D8E8(ctx, base);
14791: 	// lwz r11,-9852(r29)
14792: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
14793: 	// b 0x8245e490
14794: 	goto loc_8245E490;
14795: loc_8245E48C:
14796: 	// li r3,0
14797: 	ctx.r3.s64 = 0;
14798: loc_8245E490:
14799: 	// cmplwi cr6,r3,0
14800: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14801: 	// beq cr6,0x8245e4a0
14802: 	if (ctx.cr6.eq) goto loc_8245E4A0;
14803: 	// lha r10,54(r3)
14804: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 54));
14805: 	// b 0x8245e4a4
14806: 	goto loc_8245E4A4;
14807: loc_8245E4A0:
14808: 	// li r10,0
14809: 	ctx.r10.s64 = 0;
14810: loc_8245E4A4:
14811: 	// extsw r10,r10
14812: 	ctx.r10.s64 = ctx.r10.s32;
14813: 	// lfs f0,44(r28)
14814: 	ctx.fpscr.disableFlushMode();
14815: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 44);
14816: 	ctx.f0.f64 = double(temp.f32);
14817: 	// cmplwi cr6,r11,0
14818: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14819: 	// std r10,80(r1)
14820: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14821: 	// lfd f13,80(r1)
14822: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14823: 	// fcfid f13,f13
14824: 	ctx.f13.f64 = double(ctx.f13.s64);
14825: 	// frsp f13,f13
14826: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14827: 	// fadds f0,f13,f0
14828: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14829: 	// stfs f0,44(r28)
14830: 	temp.f32 = float(ctx.f0.f64);
14831: 	REX_STORE_U32(ctx.r28.u32 + 44, temp.u32);
14832: 	// beq cr6,0x8245e4f0
14833: 	if (ctx.cr6.eq) goto loc_8245E4F0;
14834: 	// lwz r3,4(r11)
14835: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14836: 	// cmplwi cr6,r3,0
14837: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14838: 	// beq cr6,0x8245e4f0
14839: 	if (ctx.cr6.eq) goto loc_8245E4F0;
14840: 	// li r6,78
14841: 	ctx.r6.s64 = 78;
14842: 	// mr r5,r30
14843: 	ctx.r5.u64 = ctx.r30.u64;
14844: 	// addi r4,r11,12
14845: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14846: 	// bl 0x8246d8e8
14847: 	ctx.lr = 0x8245E4E8;
14848: 	sub_8246D8E8(ctx, base);
14849: 	// lwz r11,-9852(r29)
14850: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
14851: 	// b 0x8245e4f4
14852: 	goto loc_8245E4F4;
14853: loc_8245E4F0:
14854: 	// li r3,0
14855: 	ctx.r3.s64 = 0;
14856: loc_8245E4F4:
14857: 	// cmplwi cr6,r3,0
14858: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14859: 	// beq cr6,0x8245e504
14860: 	if (ctx.cr6.eq) goto loc_8245E504;
14861: 	// lha r10,56(r3)
14862: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 56));
14863: 	// b 0x8245e508
14864: 	goto loc_8245E508;
14865: loc_8245E504:
14866: 	// li r10,0
14867: 	ctx.r10.s64 = 0;
14868: loc_8245E508:
14869: 	// extsw r10,r10
14870: 	ctx.r10.s64 = ctx.r10.s32;
14871: 	// lfs f0,8(r28)
14872: 	ctx.fpscr.disableFlushMode();
14873: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 8);
14874: 	ctx.f0.f64 = double(temp.f32);
14875: 	// cmplwi cr6,r11,0
14876: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14877: 	// std r10,80(r1)
14878: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14879: 	// lfd f13,80(r1)
14880: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14881: 	// fcfid f13,f13
14882: 	ctx.f13.f64 = double(ctx.f13.s64);
14883: 	// frsp f13,f13
14884: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14885: 	// fadds f0,f13,f0
14886: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14887: 	// stfs f0,8(r28)
14888: 	temp.f32 = float(ctx.f0.f64);
14889: 	REX_STORE_U32(ctx.r28.u32 + 8, temp.u32);
14890: 	// beq cr6,0x8245e554
14891: 	if (ctx.cr6.eq) goto loc_8245E554;
14892: 	// lwz r3,4(r11)
14893: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14894: 	// cmplwi cr6,r3,0
14895: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14896: 	// beq cr6,0x8245e554
14897: 	if (ctx.cr6.eq) goto loc_8245E554;
14898: 	// li r6,78
14899: 	ctx.r6.s64 = 78;
14900: 	// mr r5,r30
14901: 	ctx.r5.u64 = ctx.r30.u64;
14902: 	// addi r4,r11,12
14903: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14904: 	// bl 0x8246d8e8
14905: 	ctx.lr = 0x8245E54C;
14906: 	sub_8246D8E8(ctx, base);
14907: 	// lwz r11,-9852(r29)
14908: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
14909: 	// b 0x8245e558
14910: 	goto loc_8245E558;
14911: loc_8245E554:
14912: 	// li r3,0
14913: 	ctx.r3.s64 = 0;
14914: loc_8245E558:
14915: 	// cmplwi cr6,r3,0
14916: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14917: 	// beq cr6,0x8245e568
14918: 	if (ctx.cr6.eq) goto loc_8245E568;
14919: 	// lha r10,58(r3)
14920: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 58));
14921: 	// b 0x8245e56c
14922: 	goto loc_8245E56C;
14923: loc_8245E568:
14924: 	// li r10,0
14925: 	ctx.r10.s64 = 0;
14926: loc_8245E56C:
14927: 	// extsw r10,r10
14928: 	ctx.r10.s64 = ctx.r10.s32;
14929: 	// lfs f0,12(r28)
14930: 	ctx.fpscr.disableFlushMode();
14931: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 12);
14932: 	ctx.f0.f64 = double(temp.f32);
14933: 	// cmplwi cr6,r11,0
14934: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14935: 	// std r10,80(r1)
14936: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14937: 	// lfd f13,80(r1)
14938: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14939: 	// fcfid f13,f13
14940: 	ctx.f13.f64 = double(ctx.f13.s64);
14941: 	// frsp f13,f13
14942: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14943: 	// fadds f0,f13,f0
14944: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14945: 	// stfs f0,12(r28)
14946: 	temp.f32 = float(ctx.f0.f64);
14947: 	REX_STORE_U32(ctx.r28.u32 + 12, temp.u32);
14948: 	// beq cr6,0x8245e5b8
14949: 	if (ctx.cr6.eq) goto loc_8245E5B8;
14950: 	// lwz r3,4(r11)
14951: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14952: 	// cmplwi cr6,r3,0
14953: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14954: 	// beq cr6,0x8245e5b8
14955: 	if (ctx.cr6.eq) goto loc_8245E5B8;
14956: 	// li r6,78
14957: 	ctx.r6.s64 = 78;
14958: 	// mr r5,r30
14959: 	ctx.r5.u64 = ctx.r30.u64;
14960: 	// addi r4,r11,12
14961: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14962: 	// bl 0x8246d8e8
14963: 	ctx.lr = 0x8245E5B0;
14964: 	sub_8246D8E8(ctx, base);
14965: 	// lwz r11,-9852(r29)
14966: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
14967: 	// b 0x8245e5bc
14968: 	goto loc_8245E5BC;
14969: loc_8245E5B8:
14970: 	// li r3,0
14971: 	ctx.r3.s64 = 0;
14972: loc_8245E5BC:
14973: 	// cmplwi cr6,r3,0
14974: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14975: 	// beq cr6,0x8245e5cc
14976: 	if (ctx.cr6.eq) goto loc_8245E5CC;
14977: 	// lha r10,20(r3)
14978: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 20));
14979: 	// b 0x8245e5d0
14980: 	goto loc_8245E5D0;
14981: loc_8245E5CC:
14982: 	// li r10,0
14983: 	ctx.r10.s64 = 0;
14984: loc_8245E5D0:
14985: 	// extsh r10,r10
14986: 	ctx.r10.s64 = ctx.r10.s16;
14987: 	// lfs f0,48(r28)
14988: 	ctx.fpscr.disableFlushMode();
14989: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 48);
14990: 	ctx.f0.f64 = double(temp.f32);
14991: 	// cmplwi cr6,r11,0
14992: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14993: 	// std r10,80(r1)
14994: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14995: 	// lfd f13,80(r1)
14996: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14997: 	// fcfid f13,f13
14998: 	ctx.f13.f64 = double(ctx.f13.s64);
14999: 	// frsp f13,f13
15000: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15001: 	// fadds f0,f13,f0
15002: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15003: 	// stfs f0,48(r28)
15004: 	temp.f32 = float(ctx.f0.f64);
15005: 	REX_STORE_U32(ctx.r28.u32 + 48, temp.u32);
15006: 	// beq cr6,0x8245e61c
15007: 	if (ctx.cr6.eq) goto loc_8245E61C;
15008: 	// lwz r3,4(r11)
15009: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15010: 	// cmplwi cr6,r3,0
15011: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15012: 	// beq cr6,0x8245e61c
15013: 	if (ctx.cr6.eq) goto loc_8245E61C;
15014: 	// li r6,78
15015: 	ctx.r6.s64 = 78;
15016: 	// mr r5,r30
15017: 	ctx.r5.u64 = ctx.r30.u64;
15018: 	// addi r4,r11,12
15019: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15020: 	// bl 0x8246d8e8
15021: 	ctx.lr = 0x8245E614;
15022: 	sub_8246D8E8(ctx, base);
15023: 	// lwz r11,-9852(r29)
15024: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15025: 	// b 0x8245e620
15026: 	goto loc_8245E620;
15027: loc_8245E61C:
15028: 	// li r3,0
15029: 	ctx.r3.s64 = 0;
15030: loc_8245E620:
15031: 	// cmplwi cr6,r3,0
15032: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15033: 	// beq cr6,0x8245e630
15034: 	if (ctx.cr6.eq) goto loc_8245E630;
15035: 	// lha r10,22(r3)
15036: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 22));
15037: 	// b 0x8245e634
15038: 	goto loc_8245E634;
15039: loc_8245E630:
15040: 	// li r10,0
15041: 	ctx.r10.s64 = 0;
15042: loc_8245E634:
15043: 	// extsh r10,r10
15044: 	ctx.r10.s64 = ctx.r10.s16;
15045: 	// lfs f0,52(r28)
15046: 	ctx.fpscr.disableFlushMode();
15047: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 52);
15048: 	ctx.f0.f64 = double(temp.f32);
15049: 	// cmplwi cr6,r11,0
15050: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15051: 	// std r10,80(r1)
15052: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15053: 	// lfd f13,80(r1)
15054: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15055: 	// fcfid f13,f13
15056: 	ctx.f13.f64 = double(ctx.f13.s64);
15057: 	// frsp f13,f13
15058: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15059: 	// fadds f0,f13,f0
15060: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15061: 	// stfs f0,52(r28)
15062: 	temp.f32 = float(ctx.f0.f64);
15063: 	REX_STORE_U32(ctx.r28.u32 + 52, temp.u32);
15064: 	// beq cr6,0x8245e680
15065: 	if (ctx.cr6.eq) goto loc_8245E680;
15066: 	// lwz r3,4(r11)
15067: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15068: 	// cmplwi cr6,r3,0
15069: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15070: 	// beq cr6,0x8245e680
15071: 	if (ctx.cr6.eq) goto loc_8245E680;
15072: 	// li r6,78
15073: 	ctx.r6.s64 = 78;
15074: 	// mr r5,r30
15075: 	ctx.r5.u64 = ctx.r30.u64;
15076: 	// addi r4,r11,12
15077: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15078: 	// bl 0x8246d8e8
15079: 	ctx.lr = 0x8245E678;
15080: 	sub_8246D8E8(ctx, base);
15081: 	// lwz r11,-9852(r29)
15082: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15083: 	// b 0x8245e684
15084: 	goto loc_8245E684;
15085: loc_8245E680:
15086: 	// li r3,0
15087: 	ctx.r3.s64 = 0;
15088: loc_8245E684:
15089: 	// cmplwi cr6,r3,0
15090: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15091: 	// beq cr6,0x8245e694
15092: 	if (ctx.cr6.eq) goto loc_8245E694;
15093: 	// lha r10,24(r3)
15094: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 24));
15095: 	// b 0x8245e698
15096: 	goto loc_8245E698;
15097: loc_8245E694:
15098: 	// li r10,0
15099: 	ctx.r10.s64 = 0;
15100: loc_8245E698:
15101: 	// extsh r10,r10
15102: 	ctx.r10.s64 = ctx.r10.s16;
15103: 	// lfs f0,56(r28)
15104: 	ctx.fpscr.disableFlushMode();
15105: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 56);
15106: 	ctx.f0.f64 = double(temp.f32);
15107: 	// cmplwi cr6,r11,0
15108: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15109: 	// std r10,80(r1)
15110: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15111: 	// lfd f13,80(r1)
15112: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15113: 	// fcfid f13,f13
15114: 	ctx.f13.f64 = double(ctx.f13.s64);
15115: 	// frsp f13,f13
15116: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15117: 	// fadds f0,f13,f0
15118: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15119: 	// stfs f0,56(r28)
15120: 	temp.f32 = float(ctx.f0.f64);
15121: 	REX_STORE_U32(ctx.r28.u32 + 56, temp.u32);
15122: 	// beq cr6,0x8245e6e4
15123: 	if (ctx.cr6.eq) goto loc_8245E6E4;
15124: 	// lwz r3,4(r11)
15125: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15126: 	// cmplwi cr6,r3,0
15127: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15128: 	// beq cr6,0x8245e6e4
15129: 	if (ctx.cr6.eq) goto loc_8245E6E4;
15130: 	// li r6,78
15131: 	ctx.r6.s64 = 78;
15132: 	// mr r5,r30
15133: 	ctx.r5.u64 = ctx.r30.u64;
15134: 	// addi r4,r11,12
15135: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15136: 	// bl 0x8246d8e8
15137: 	ctx.lr = 0x8245E6DC;
15138: 	sub_8246D8E8(ctx, base);
15139: 	// lwz r11,-9852(r29)
15140: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15141: 	// b 0x8245e6e8
15142: 	goto loc_8245E6E8;
15143: loc_8245E6E4:
15144: 	// li r3,0
15145: 	ctx.r3.s64 = 0;
15146: loc_8245E6E8:
15147: 	// cmplwi cr6,r3,0
15148: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15149: 	// beq cr6,0x8245e6f8
15150: 	if (ctx.cr6.eq) goto loc_8245E6F8;
15151: 	// lha r10,26(r3)
15152: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 26));
15153: 	// b 0x8245e6fc
15154: 	goto loc_8245E6FC;
15155: loc_8245E6F8:
15156: 	// li r10,0
15157: 	ctx.r10.s64 = 0;
15158: loc_8245E6FC:
15159: 	// extsh r10,r10
15160: 	ctx.r10.s64 = ctx.r10.s16;
15161: 	// lfs f0,60(r28)
15162: 	ctx.fpscr.disableFlushMode();
15163: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 60);
15164: 	ctx.f0.f64 = double(temp.f32);
15165: 	// cmplwi cr6,r11,0
15166: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15167: 	// std r10,80(r1)
15168: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15169: 	// lfd f13,80(r1)
15170: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15171: 	// fcfid f13,f13
15172: 	ctx.f13.f64 = double(ctx.f13.s64);
15173: 	// frsp f13,f13
15174: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15175: 	// fadds f0,f13,f0
15176: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15177: 	// stfs f0,60(r28)
15178: 	temp.f32 = float(ctx.f0.f64);
15179: 	REX_STORE_U32(ctx.r28.u32 + 60, temp.u32);
15180: 	// beq cr6,0x8245e748
15181: 	if (ctx.cr6.eq) goto loc_8245E748;
15182: 	// lwz r3,4(r11)
15183: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15184: 	// cmplwi cr6,r3,0
15185: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15186: 	// beq cr6,0x8245e748
15187: 	if (ctx.cr6.eq) goto loc_8245E748;
15188: 	// li r6,78
15189: 	ctx.r6.s64 = 78;
15190: 	// mr r5,r30
15191: 	ctx.r5.u64 = ctx.r30.u64;
15192: 	// addi r4,r11,12
15193: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15194: 	// bl 0x8246d8e8
15195: 	ctx.lr = 0x8245E740;
15196: 	sub_8246D8E8(ctx, base);
15197: 	// lwz r11,-9852(r29)
15198: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15199: 	// b 0x8245e74c
15200: 	goto loc_8245E74C;
15201: loc_8245E748:
15202: 	// li r3,0
15203: 	ctx.r3.s64 = 0;
15204: loc_8245E74C:
15205: 	// cmplwi cr6,r3,0
15206: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15207: 	// beq cr6,0x8245e75c
15208: 	if (ctx.cr6.eq) goto loc_8245E75C;
15209: 	// lha r10,28(r3)
15210: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 28));
15211: 	// b 0x8245e760
15212: 	goto loc_8245E760;
15213: loc_8245E75C:
15214: 	// li r10,0
15215: 	ctx.r10.s64 = 0;
15216: loc_8245E760:
15217: 	// extsh r10,r10
15218: 	ctx.r10.s64 = ctx.r10.s16;
15219: 	// lfs f0,64(r28)
15220: 	ctx.fpscr.disableFlushMode();
15221: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 64);
15222: 	ctx.f0.f64 = double(temp.f32);
15223: 	// cmplwi cr6,r11,0
15224: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15225: 	// std r10,80(r1)
15226: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15227: 	// lfd f13,80(r1)
15228: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15229: 	// fcfid f13,f13
15230: 	ctx.f13.f64 = double(ctx.f13.s64);
15231: 	// frsp f13,f13
15232: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15233: 	// fadds f0,f13,f0
15234: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15235: 	// stfs f0,64(r28)
15236: 	temp.f32 = float(ctx.f0.f64);
15237: 	REX_STORE_U32(ctx.r28.u32 + 64, temp.u32);
15238: 	// beq cr6,0x8245e7ac
15239: 	if (ctx.cr6.eq) goto loc_8245E7AC;
15240: 	// lwz r3,4(r11)
15241: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15242: 	// cmplwi cr6,r3,0
15243: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15244: 	// beq cr6,0x8245e7ac
15245: 	if (ctx.cr6.eq) goto loc_8245E7AC;
15246: 	// li r6,78
15247: 	ctx.r6.s64 = 78;
15248: 	// mr r5,r30
15249: 	ctx.r5.u64 = ctx.r30.u64;
15250: 	// addi r4,r11,12
15251: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15252: 	// bl 0x8246d8e8
15253: 	ctx.lr = 0x8245E7A4;
15254: 	sub_8246D8E8(ctx, base);
15255: 	// lwz r11,-9852(r29)
15256: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15257: 	// b 0x8245e7b0
15258: 	goto loc_8245E7B0;
15259: loc_8245E7AC:
15260: 	// li r3,0
15261: 	ctx.r3.s64 = 0;
15262: loc_8245E7B0:
15263: 	// cmplwi cr6,r3,0
15264: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15265: 	// beq cr6,0x8245e7c0
15266: 	if (ctx.cr6.eq) goto loc_8245E7C0;
15267: 	// lha r10,30(r3)
15268: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 30));
15269: 	// b 0x8245e7c4
15270: 	goto loc_8245E7C4;
15271: loc_8245E7C0:
15272: 	// li r10,0
15273: 	ctx.r10.s64 = 0;
15274: loc_8245E7C4:
15275: 	// extsh r10,r10
15276: 	ctx.r10.s64 = ctx.r10.s16;
15277: 	// lfs f0,68(r28)
15278: 	ctx.fpscr.disableFlushMode();
15279: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 68);
15280: 	ctx.f0.f64 = double(temp.f32);
15281: 	// cmplwi cr6,r11,0
15282: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15283: 	// std r10,80(r1)
15284: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15285: 	// lfd f13,80(r1)
15286: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15287: 	// fcfid f13,f13
15288: 	ctx.f13.f64 = double(ctx.f13.s64);
15289: 	// frsp f13,f13
15290: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15291: 	// fadds f0,f13,f0
15292: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15293: 	// stfs f0,68(r28)
15294: 	temp.f32 = float(ctx.f0.f64);
15295: 	REX_STORE_U32(ctx.r28.u32 + 68, temp.u32);
15296: 	// beq cr6,0x8245e810
15297: 	if (ctx.cr6.eq) goto loc_8245E810;
15298: 	// lwz r3,4(r11)
15299: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15300: 	// cmplwi cr6,r3,0
15301: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15302: 	// beq cr6,0x8245e810
15303: 	if (ctx.cr6.eq) goto loc_8245E810;
15304: 	// li r6,78
15305: 	ctx.r6.s64 = 78;
15306: 	// mr r5,r30
15307: 	ctx.r5.u64 = ctx.r30.u64;
15308: 	// addi r4,r11,12
15309: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15310: 	// bl 0x8246d8e8
15311: 	ctx.lr = 0x8245E808;
15312: 	sub_8246D8E8(ctx, base);
15313: 	// lwz r11,-9852(r29)
15314: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15315: 	// b 0x8245e814
15316: 	goto loc_8245E814;
15317: loc_8245E810:
15318: 	// li r3,0
15319: 	ctx.r3.s64 = 0;
15320: loc_8245E814:
15321: 	// cmplwi cr6,r3,0
15322: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15323: 	// beq cr6,0x8245e824
15324: 	if (ctx.cr6.eq) goto loc_8245E824;
15325: 	// lha r10,32(r3)
15326: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 32));
15327: 	// b 0x8245e828
15328: 	goto loc_8245E828;
15329: loc_8245E824:
15330: 	// li r10,0
15331: 	ctx.r10.s64 = 0;
15332: loc_8245E828:
15333: 	// extsh r10,r10
15334: 	ctx.r10.s64 = ctx.r10.s16;
15335: 	// lfs f0,72(r28)
15336: 	ctx.fpscr.disableFlushMode();
15337: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 72);
15338: 	ctx.f0.f64 = double(temp.f32);
15339: 	// cmplwi cr6,r11,0
15340: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15341: 	// std r10,80(r1)
15342: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15343: 	// lfd f13,80(r1)
15344: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15345: 	// fcfid f13,f13
15346: 	ctx.f13.f64 = double(ctx.f13.s64);
15347: 	// frsp f13,f13
15348: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15349: 	// fadds f0,f13,f0
15350: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15351: 	// stfs f0,72(r28)
15352: 	temp.f32 = float(ctx.f0.f64);
15353: 	REX_STORE_U32(ctx.r28.u32 + 72, temp.u32);
15354: 	// beq cr6,0x8245e874
15355: 	if (ctx.cr6.eq) goto loc_8245E874;
15356: 	// lwz r3,4(r11)
15357: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15358: 	// cmplwi cr6,r3,0
15359: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15360: 	// beq cr6,0x8245e874
15361: 	if (ctx.cr6.eq) goto loc_8245E874;
15362: 	// li r6,78
15363: 	ctx.r6.s64 = 78;
15364: 	// mr r5,r30
15365: 	ctx.r5.u64 = ctx.r30.u64;
15366: 	// addi r4,r11,12
15367: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15368: 	// bl 0x8246d8e8
15369: 	ctx.lr = 0x8245E86C;
15370: 	sub_8246D8E8(ctx, base);
15371: 	// lwz r11,-9852(r29)
15372: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15373: 	// b 0x8245e878
15374: 	goto loc_8245E878;
15375: loc_8245E874:
15376: 	// li r3,0
15377: 	ctx.r3.s64 = 0;
15378: loc_8245E878:
15379: 	// cmplwi cr6,r3,0
15380: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15381: 	// beq cr6,0x8245e888
15382: 	if (ctx.cr6.eq) goto loc_8245E888;
15383: 	// lha r10,34(r3)
15384: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 34));
15385: 	// b 0x8245e88c
15386: 	goto loc_8245E88C;
15387: loc_8245E888:
15388: 	// li r10,0
15389: 	ctx.r10.s64 = 0;
15390: loc_8245E88C:
15391: 	// extsh r10,r10
15392: 	ctx.r10.s64 = ctx.r10.s16;
15393: 	// lfs f0,76(r28)
15394: 	ctx.fpscr.disableFlushMode();
15395: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 76);
15396: 	ctx.f0.f64 = double(temp.f32);
15397: 	// cmplwi cr6,r11,0
15398: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15399: 	// std r10,80(r1)
15400: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15401: 	// lfd f13,80(r1)
15402: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15403: 	// fcfid f13,f13
15404: 	ctx.f13.f64 = double(ctx.f13.s64);
15405: 	// frsp f13,f13
15406: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15407: 	// fadds f0,f13,f0
15408: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15409: 	// stfs f0,76(r28)
15410: 	temp.f32 = float(ctx.f0.f64);
15411: 	REX_STORE_U32(ctx.r28.u32 + 76, temp.u32);
15412: 	// beq cr6,0x8245e8d8
15413: 	if (ctx.cr6.eq) goto loc_8245E8D8;
15414: 	// lwz r3,4(r11)
15415: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15416: 	// cmplwi cr6,r3,0
15417: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15418: 	// beq cr6,0x8245e8d8
15419: 	if (ctx.cr6.eq) goto loc_8245E8D8;
15420: 	// li r6,78
15421: 	ctx.r6.s64 = 78;
15422: 	// mr r5,r30
15423: 	ctx.r5.u64 = ctx.r30.u64;
15424: 	// addi r4,r11,12
15425: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15426: 	// bl 0x8246d8e8
15427: 	ctx.lr = 0x8245E8D0;
15428: 	sub_8246D8E8(ctx, base);
15429: 	// lwz r11,-9852(r29)
15430: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15431: 	// b 0x8245e8dc
15432: 	goto loc_8245E8DC;
15433: loc_8245E8D8:
15434: 	// li r3,0
15435: 	ctx.r3.s64 = 0;
15436: loc_8245E8DC:
15437: 	// cmplwi cr6,r3,0
15438: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15439: 	// beq cr6,0x8245e8ec
15440: 	if (ctx.cr6.eq) goto loc_8245E8EC;
15441: 	// lha r10,36(r3)
15442: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 36));
15443: 	// b 0x8245e8f0
15444: 	goto loc_8245E8F0;
15445: loc_8245E8EC:
15446: 	// li r10,0
15447: 	ctx.r10.s64 = 0;
15448: loc_8245E8F0:
15449: 	// extsh r10,r10
15450: 	ctx.r10.s64 = ctx.r10.s16;
15451: 	// lfs f0,80(r28)
15452: 	ctx.fpscr.disableFlushMode();
15453: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 80);
15454: 	ctx.f0.f64 = double(temp.f32);
15455: 	// cmplwi cr6,r11,0
15456: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15457: 	// std r10,80(r1)
15458: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15459: 	// lfd f13,80(r1)
15460: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15461: 	// fcfid f13,f13
15462: 	ctx.f13.f64 = double(ctx.f13.s64);
15463: 	// frsp f13,f13
15464: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15465: 	// fadds f0,f13,f0
15466: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15467: 	// stfs f0,80(r28)
15468: 	temp.f32 = float(ctx.f0.f64);
15469: 	REX_STORE_U32(ctx.r28.u32 + 80, temp.u32);
15470: 	// beq cr6,0x8245e93c
15471: 	if (ctx.cr6.eq) goto loc_8245E93C;
15472: 	// lwz r3,4(r11)
15473: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15474: 	// cmplwi cr6,r3,0
15475: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15476: 	// beq cr6,0x8245e93c
15477: 	if (ctx.cr6.eq) goto loc_8245E93C;
15478: 	// li r6,78
15479: 	ctx.r6.s64 = 78;
15480: 	// mr r5,r30
15481: 	ctx.r5.u64 = ctx.r30.u64;
15482: 	// addi r4,r11,12
15483: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15484: 	// bl 0x8246d8e8
15485: 	ctx.lr = 0x8245E934;
15486: 	sub_8246D8E8(ctx, base);
15487: 	// lwz r11,-9852(r29)
15488: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15489: 	// b 0x8245e940
15490: 	goto loc_8245E940;
15491: loc_8245E93C:
15492: 	// li r3,0
15493: 	ctx.r3.s64 = 0;
15494: loc_8245E940:
15495: 	// cmplwi cr6,r3,0
15496: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15497: 	// beq cr6,0x8245e950
15498: 	if (ctx.cr6.eq) goto loc_8245E950;
15499: 	// lha r10,38(r3)
15500: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 38));
15501: 	// b 0x8245e954
15502: 	goto loc_8245E954;
15503: loc_8245E950:
15504: 	// li r10,0
15505: 	ctx.r10.s64 = 0;
15506: loc_8245E954:
15507: 	// extsh r10,r10
15508: 	ctx.r10.s64 = ctx.r10.s16;
15509: 	// lfs f0,84(r28)
15510: 	ctx.fpscr.disableFlushMode();
15511: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 84);
15512: 	ctx.f0.f64 = double(temp.f32);
15513: 	// cmplwi cr6,r11,0
15514: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15515: 	// std r10,80(r1)
15516: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15517: 	// lfd f13,80(r1)
15518: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15519: 	// fcfid f13,f13
15520: 	ctx.f13.f64 = double(ctx.f13.s64);
15521: 	// frsp f13,f13
15522: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15523: 	// fadds f0,f13,f0
15524: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15525: 	// stfs f0,84(r28)
15526: 	temp.f32 = float(ctx.f0.f64);
15527: 	REX_STORE_U32(ctx.r28.u32 + 84, temp.u32);
15528: 	// beq cr6,0x8245e9a0
15529: 	if (ctx.cr6.eq) goto loc_8245E9A0;
15530: 	// lwz r3,4(r11)
15531: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15532: 	// cmplwi cr6,r3,0
15533: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15534: 	// beq cr6,0x8245e9a0
15535: 	if (ctx.cr6.eq) goto loc_8245E9A0;
15536: 	// li r6,78
15537: 	ctx.r6.s64 = 78;
15538: 	// mr r5,r30
15539: 	ctx.r5.u64 = ctx.r30.u64;
15540: 	// addi r4,r11,12
15541: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15542: 	// bl 0x8246d8e8
15543: 	ctx.lr = 0x8245E998;
15544: 	sub_8246D8E8(ctx, base);
15545: 	// lwz r11,-9852(r29)
15546: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15547: 	// b 0x8245e9a4
15548: 	goto loc_8245E9A4;
15549: loc_8245E9A0:
15550: 	// li r3,0
15551: 	ctx.r3.s64 = 0;
15552: loc_8245E9A4:
15553: 	// cmplwi cr6,r3,0
15554: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15555: 	// beq cr6,0x8245e9b4
15556: 	if (ctx.cr6.eq) goto loc_8245E9B4;
15557: 	// lha r10,40(r3)
15558: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 40));
15559: 	// b 0x8245e9b8
15560: 	goto loc_8245E9B8;
15561: loc_8245E9B4:
15562: 	// li r10,0
15563: 	ctx.r10.s64 = 0;
15564: loc_8245E9B8:
15565: 	// extsh r10,r10
15566: 	ctx.r10.s64 = ctx.r10.s16;
15567: 	// lfs f0,88(r28)
15568: 	ctx.fpscr.disableFlushMode();
15569: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 88);
15570: 	ctx.f0.f64 = double(temp.f32);
15571: 	// cmplwi cr6,r11,0
15572: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15573: 	// std r10,80(r1)
15574: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15575: 	// lfd f13,80(r1)
15576: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15577: 	// fcfid f13,f13
15578: 	ctx.f13.f64 = double(ctx.f13.s64);
15579: 	// frsp f13,f13
15580: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15581: 	// fadds f0,f13,f0
15582: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15583: 	// stfs f0,88(r28)
15584: 	temp.f32 = float(ctx.f0.f64);
15585: 	REX_STORE_U32(ctx.r28.u32 + 88, temp.u32);
15586: 	// beq cr6,0x8245ea00
15587: 	if (ctx.cr6.eq) goto loc_8245EA00;
15588: 	// lwz r3,4(r11)
15589: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15590: 	// cmplwi cr6,r3,0
15591: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15592: 	// beq cr6,0x8245ea00
15593: 	if (ctx.cr6.eq) goto loc_8245EA00;
15594: 	// li r6,78
15595: 	ctx.r6.s64 = 78;
15596: 	// mr r5,r30
15597: 	ctx.r5.u64 = ctx.r30.u64;
15598: 	// addi r4,r11,12
15599: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15600: 	// bl 0x8246d8e8
15601: 	ctx.lr = 0x8245E9FC;
15602: 	sub_8246D8E8(ctx, base);
15603: 	// b 0x8245ea04
15604: 	goto loc_8245EA04;
15605: loc_8245EA00:
15606: 	// li r3,0
15607: 	ctx.r3.s64 = 0;
15608: loc_8245EA04:
15609: 	// cmplwi cr6,r3,0
15610: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15611: 	// beq cr6,0x8245ea14
15612: 	if (ctx.cr6.eq) goto loc_8245EA14;
15613: 	// lha r11,42(r3)
15614: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 42));
15615: 	// b 0x8245ea18
15616: 	goto loc_8245EA18;
15617: loc_8245EA14:
15618: 	// li r11,0
15619: 	ctx.r11.s64 = 0;
15620: loc_8245EA18:
15621: 	// extsh r11,r11
15622: 	ctx.r11.s64 = ctx.r11.s16;
15623: 	// lfs f0,92(r28)
15624: 	ctx.fpscr.disableFlushMode();
15625: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 92);
15626: 	ctx.f0.f64 = double(temp.f32);
15627: 	// mr r3,r30
15628: 	ctx.r3.u64 = ctx.r30.u64;
15629: 	// std r11,80(r1)
15630: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
15631: 	// lfd f13,80(r1)
15632: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15633: 	// fcfid f13,f13
15634: 	ctx.f13.f64 = double(ctx.f13.s64);
15635: 	// frsp f13,f13
15636: 	ctx.f13.f64 = double(float(ctx.f13.f64));
15637: 	// fadds f0,f13,f0
15638: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
15639: 	// stfs f0,92(r28)
15640: 	temp.f32 = float(ctx.f0.f64);
15641: 	REX_STORE_U32(ctx.r28.u32 + 92, temp.u32);
15642: 	// bl 0x8246e5f0
15643: 	ctx.lr = 0x8245EA40;
15644: 	sub_8246E5F0(ctx, base);
15645: 	// mr. r31,r3
15646: 	ctx.r31.u64 = ctx.r3.u64;
15647: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
15648: 	// ble 0x8245ecdc
15649: 	if (!ctx.cr0.gt) goto loc_8245ECDC;
15650: 	// cmpwi cr6,r31,44
15651: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 44, ctx.xer);
15652: 	// bge cr6,0x8245ecdc
15653: 	if (!ctx.cr6.lt) goto loc_8245ECDC;
15654: 	// lwz r11,-9852(r29)
15655: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
15656: 	// cmplwi cr6,r11,0
15657: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15658: 	// beq cr6,0x8245ea7c
15659: 	if (ctx.cr6.eq) goto loc_8245EA7C;
15660: 	// lwz r3,4(r11)
15661: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15662: 	// cmplwi cr6,r3,0
15663: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15664: 	// beq cr6,0x8245ea7c
15665: 	if (ctx.cr6.eq) goto loc_8245EA7C;
15666: 	// li r6,78
15667: 	ctx.r6.s64 = 78;
15668: 	// mr r5,r30
15669: 	ctx.r5.u64 = ctx.r30.u64;
15670: 	// addi r4,r11,12
15671: 	ctx.r4.s64 = ctx.r11.s64 + 12;
15672: 	// bl 0x8246d8e8
15673: 	ctx.lr = 0x8245EA78;
15674: 	sub_8246D8E8(ctx, base);
15675: 	// b 0x8245ea80
15676: 	goto loc_8245EA80;
15677: loc_8245EA7C:
15678: 	// li r3,0
15679: 	ctx.r3.s64 = 0;
15680: loc_8245EA80:
15681: 	// cmplwi cr6,r3,0
15682: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15683: 	// beq cr6,0x8245ea90
15684: 	if (ctx.cr6.eq) goto loc_8245EA90;
15685: 	// lha r11,44(r3)
15686: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 44));
15687: 	// b 0x8245ea94
15688: 	goto loc_8245EA94;
15689: loc_8245EA90:
15690: 	// li r11,0
15691: 	ctx.r11.s64 = 0;
15692: loc_8245EA94:
15693: 	// mr r10,r11
15694: 	ctx.r10.u64 = ctx.r11.u64;
15695: 	// addi r11,r28,96
15696: 	ctx.r11.s64 = ctx.r28.s64 + 96;
15697: 	// extsh r10,r10
15698: 	ctx.r10.s64 = ctx.r10.s16;
15699: 	// cmpwi cr6,r31,20
15700: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 20, ctx.xer);
15701: 	// std r10,80(r1)
15702: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
15703: 	// lfd f0,80(r1)
15704: 	ctx.fpscr.disableFlushMode();
15705: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15706: 	// fcfid f0,f0
15707: 	ctx.f0.f64 = double(ctx.f0.s64);
15708: 	// frsp f1,f0
15709: 	ctx.f1.f64 = double(float(ctx.f0.f64));
15710: 	// blt cr6,0x8245eae8
15711: 	if (ctx.cr6.lt) goto loc_8245EAE8;
15712: 	// cmpwi cr6,r31,22
15713: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 22, ctx.xer);
15714: 	// ble cr6,0x8245ead0
15715: 	if (!ctx.cr6.gt) goto loc_8245EAD0;
15716: 	// cmpwi cr6,r31,27
15717: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 27, ctx.xer);
15718: 	// beq cr6,0x8245ead0
15719: 	if (ctx.cr6.eq) goto loc_8245EAD0;
15720: 	// cmpwi cr6,r31,30
15721: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 30, ctx.xer);
15722: 	// bne cr6,0x8245eae8
15723: 	if (!ctx.cr6.eq) goto loc_8245EAE8;
15724: loc_8245EAD0:
15725: 	// lis r10,-32240
15726: 	ctx.r10.s64 = -2112880640;
15727: 	// addi r10,r10,12252
15728: 	ctx.r10.s64 = ctx.r10.s64 + 12252;
15729: 	// lfs f0,232(r10)
15730: 	ctx.fpscr.disableFlushMode();
15731: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 232);
15732: 	ctx.f0.f64 = double(temp.f32);
15733: 	// fcmpu cr6,f1,f0
15734: 	ctx.cr6.compare(ctx.f1.f64, ctx.f0.f64);
15735: 	// bge cr6,0x8245ecdc
15736: 	if (!ctx.cr6.lt) goto loc_8245ECDC;
15737: 	// b 0x8245eafc
15738: 	goto loc_8245EAFC;
15739: loc_8245EAE8:
15740: 	// lis r10,-32240
15741: 	ctx.r10.s64 = -2112880640;
15742: 	// addi r10,r10,12252
15743: 	ctx.r10.s64 = ctx.r10.s64 + 12252;
15744: 	// lfs f0,232(r10)
15745: 	ctx.fpscr.disableFlushMode();
15746: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 232);
15747: 	ctx.f0.f64 = double(temp.f32);
15748: 	// fcmpu cr6,f1,f0
15749: 	ctx.cr6.compare(ctx.f1.f64, ctx.f0.f64);
15750: 	// ble cr6,0x8245ecdc
15751: 	if (!ctx.cr6.gt) goto loc_8245ECDC;
15752: loc_8245EAFC:
15753: 	// cmpwi cr6,r31,30
15754: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 30, ctx.xer);
15755: 	// bgt cr6,0x8245ec8c
15756: 	if (ctx.cr6.gt) goto loc_8245EC8C;
15757: 	// beq cr6,0x8245ec54
15758: 	if (ctx.cr6.eq) goto loc_8245EC54;
15759: 	// cmpwi cr6,r31,9
15760: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 9, ctx.xer);
15761: 	// bgt cr6,0x8245ebec
15762: 	if (ctx.cr6.gt) goto loc_8245EBEC;
15763: 	// beq cr6,0x8245ebdc
15764: 	if (ctx.cr6.eq) goto loc_8245EBDC;
15765: 	// cmpwi cr6,r31,1
15766: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 1, ctx.xer);
15767: 	// beq cr6,0x8245eba4
15768: 	if (ctx.cr6.eq) goto loc_8245EBA4;
15769: 	// cmpwi cr6,r31,2
15770: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 2, ctx.xer);
15771: 	// beq cr6,0x8245eb6c
15772: 	if (ctx.cr6.eq) goto loc_8245EB6C;
15773: 	// cmpwi cr6,r31,6
15774: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 6, ctx.xer);
15775: 	// beq cr6,0x8245eb5c
15776: 	if (ctx.cr6.eq) goto loc_8245EB5C;
15777: 	// cmpwi cr6,r31,7
15778: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 7, ctx.xer);
15779: 	// beq cr6,0x8245eb4c
15780: 	if (ctx.cr6.eq) goto loc_8245EB4C;
15781: 	// cmpwi cr6,r31,8
15782: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 8, ctx.xer);
15783: 	// bne cr6,0x8245ec94
15784: 	if (!ctx.cr6.eq) goto loc_8245EC94;
15785: 	// lfs f0,12(r11)
15786: 	ctx.fpscr.disableFlushMode();
15787: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12);
15788: 	ctx.f0.f64 = double(temp.f32);
15789: 	// fadds f0,f0,f1
15790: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f1.f64));
15791: 	// stfs f0,12(r11)
15792: 	temp.f32 = float(ctx.f0.f64);
15793: 	REX_STORE_U32(ctx.r11.u32 + 12, temp.u32);
15794: 	// b 0x8245ecdc
15795: 	goto loc_8245ECDC;
15796: loc_8245EB4C:
15797: 	// lfs f0,0(r11)
15798: 	ctx.fpscr.disableFlushMode();
15799: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 0);
15800: 	ctx.f0.f64 = double(temp.f32);
15801: 	// fadds f0,f0,f1
15802: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f1.f64));
15803: 	// stfs f0,0(r11)
15804: 	temp.f32 = float(ctx.f0.f64);
15805: 	REX_STORE_U32(ctx.r11.u32 + 0, temp.u32);
15806: 	// b 0x8245ecdc
15807: 	goto loc_8245ECDC;
15808: loc_8245EB5C:
15809: 	// lfs f0,4(r11)
15810: 	ctx.fpscr.disableFlushMode();
15811: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 4);
15812: 	ctx.f0.f64 = double(temp.f32);
15813: 	// fadds f0,f0,f1
15814: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f1.f64));
15815: 	// stfs f0,4(r11)
15816: 	temp.f32 = float(ctx.f0.f64);
15817: 	REX_STORE_U32(ctx.r11.u32 + 4, temp.u32);
15818: 	// b 0x8245ecdc
15819: 	goto loc_8245ECDC;
15820: loc_8245EB6C:
15821: 	// lfs f13,36(r11)
15822: 	ctx.fpscr.disableFlushMode();
15823: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 36);
15824: 	ctx.f13.f64 = double(temp.f32);
15825: 	// lis r10,-32226
15826: 	ctx.r10.s64 = -2111963136;
15827: 	// fsubs f12,f13,f1
15828: 	ctx.f12.f64 = double(float(ctx.f13.f64 - ctx.f1.f64));
15829: 	// addi r10,r10,-2512
15830: 	ctx.r10.s64 = ctx.r10.s64 + -2512;
15831: 	// addi r10,r10,184
15832: 	ctx.r10.s64 = ctx.r10.s64 + 184;
15833: 	// fcmpu cr6,f12,f0
15834: 	ctx.cr6.compare(ctx.f12.f64, ctx.f0.f64);
15835: 	// mfcr r9
15836: 	ctx.r9.u64 = ctx.cr0.lt ? 0x80000000 : 0;
15837: 	ctx.r9.u64 |= ctx.cr0.gt ? 0x40000000 : 0;
15838: 	ctx.r9.u64 |= ctx.cr0.eq ? 0x20000000 : 0;
15839: 	ctx.r9.u64 |= ctx.cr0.so ? 0x10000000 : 0;
15840: 	ctx.r9.u64 |= ctx.cr1.lt ? 0x8000000 : 0;
15841: 	ctx.r9.u64 |= ctx.cr1.gt ? 0x4000000 : 0;
15842: 	ctx.r9.u64 |= ctx.cr1.eq ? 0x2000000 : 0;
15843: 	ctx.r9.u64 |= ctx.cr1.so ? 0x1000000 : 0;
15844: 	ctx.r9.u64 |= ctx.cr2.lt ? 0x800000 : 0;
15845: 	ctx.r9.u64 |= ctx.cr2.gt ? 0x400000 : 0;
15846: 	ctx.r9.u64 |= ctx.cr2.eq ? 0x200000 : 0;
15847: 	ctx.r9.u64 |= ctx.cr2.so ? 0x100000 : 0;
15848: 	ctx.r9.u64 |= ctx.cr3.lt ? 0x80000 : 0;
15849: 	ctx.r9.u64 |= ctx.cr3.gt ? 0x40000 : 0;
15850: 	ctx.r9.u64 |= ctx.cr3.eq ? 0x20000 : 0;
15851: 	ctx.r9.u64 |= ctx.cr3.so ? 0x10000 : 0;
15852: 	ctx.r9.u64 |= ctx.cr4.lt ? 0x8000 : 0;
15853: 	ctx.r9.u64 |= ctx.cr4.gt ? 0x4000 : 0;
15854: 	ctx.r9.u64 |= ctx.cr4.eq ? 0x2000 : 0;
15855: 	ctx.r9.u64 |= ctx.cr4.so ? 0x1000 : 0;
15856: 	ctx.r9.u64 |= ctx.cr5.lt ? 0x800 : 0;
15857: 	ctx.r9.u64 |= ctx.cr5.gt ? 0x400 : 0;
15858: 	ctx.r9.u64 |= ctx.cr5.eq ? 0x200 : 0;
15859: 	ctx.r9.u64 |= ctx.cr5.so ? 0x100 : 0;
15860: 	ctx.r9.u64 |= ctx.cr6.lt ? 0x80 : 0;
15861: 	ctx.r9.u64 |= ctx.cr6.gt ? 0x40 : 0;
15862: 	ctx.r9.u64 |= ctx.cr6.eq ? 0x20 : 0;
15863: 	ctx.r9.u64 |= ctx.cr6.so ? 0x10 : 0;
15864: 	ctx.r9.u64 |= ctx.cr7.lt ? 0x8 : 0;
15865: 	ctx.r9.u64 |= ctx.cr7.gt ? 0x4 : 0;
15866: 	ctx.r9.u64 |= ctx.cr7.eq ? 0x2 : 0;
15867: 	ctx.r9.u64 |= ctx.cr7.so ? 0x1 : 0;
15868: 	// rlwinm r8,r9,27,29,29
15869: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 27) & 0x4;
15870: 	// rlwinm r9,r9,30,29,29
15871: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 30) & 0x4;
15872: 	// or r9,r8,r9
15873: 	ctx.r9.u64 = ctx.r8.u64 | ctx.r9.u64;
15874: 	// lfsx f0,r10,r9
15875: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + ctx.r9.u32);
15876: 	ctx.f0.f64 = double(temp.f32);
15877: 	// fsel f0,f0,f13,f1
15878: 	ctx.f0.f64 = ctx.f0.f64 >= 0.0 ? ctx.f13.f64 : ctx.f1.f64;
15879: 	// stfs f0,36(r11)
15880: 	temp.f32 = float(ctx.f0.f64);
15881: 	REX_STORE_U32(ctx.r11.u32 + 36, temp.u32);
15882: 	// b 0x8245ecdc
15883: 	goto loc_8245ECDC;
15884: loc_8245EBA4:
15885: 	// lfs f13,28(r11)
15886: 	ctx.fpscr.disableFlushMode();
15887: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 28);
15888: 	ctx.f13.f64 = double(temp.f32);
15889: 	// lis r10,-32226
15890: 	ctx.r10.s64 = -2111963136;
15891: 	// fsubs f12,f13,f1
15892: 	ctx.f12.f64 = double(float(ctx.f13.f64 - ctx.f1.f64));
15893: 	// addi r10,r10,-2512
15894: 	ctx.r10.s64 = ctx.r10.s64 + -2512;
15895: 	// addi r10,r10,184
15896: 	ctx.r10.s64 = ctx.r10.s64 + 184;
15897: 	// fcmpu cr6,f12,f0
15898: 	ctx.cr6.compare(ctx.f12.f64, ctx.f0.f64);
15899: 	// mfcr r9
15900: 	ctx.r9.u64 = ctx.cr0.lt ? 0x80000000 : 0;
15901: 	ctx.r9.u64 |= ctx.cr0.gt ? 0x40000000 : 0;
15902: 	ctx.r9.u64 |= ctx.cr0.eq ? 0x20000000 : 0;
15903: 	ctx.r9.u64 |= ctx.cr0.so ? 0x10000000 : 0;
15904: 	ctx.r9.u64 |= ctx.cr1.lt ? 0x8000000 : 0;
15905: 	ctx.r9.u64 |= ctx.cr1.gt ? 0x4000000 : 0;
15906: 	ctx.r9.u64 |= ctx.cr1.eq ? 0x2000000 : 0;
15907: 	ctx.r9.u64 |= ctx.cr1.so ? 0x1000000 : 0;
15908: 	ctx.r9.u64 |= ctx.cr2.lt ? 0x800000 : 0;
15909: 	ctx.r9.u64 |= ctx.cr2.gt ? 0x400000 : 0;
15910: 	ctx.r9.u64 |= ctx.cr2.eq ? 0x200000 : 0;
15911: 	ctx.r9.u64 |= ctx.cr2.so ? 0x100000 : 0;
15912: 	ctx.r9.u64 |= ctx.cr3.lt ? 0x80000 : 0;
15913: 	ctx.r9.u64 |= ctx.cr3.gt ? 0x40000 : 0;
15914: 	ctx.r9.u64 |= ctx.cr3.eq ? 0x20000 : 0;
15915: 	ctx.r9.u64 |= ctx.cr3.so ? 0x10000 : 0;
15916: 	ctx.r9.u64 |= ctx.cr4.lt ? 0x8000 : 0;
15917: 	ctx.r9.u64 |= ctx.cr4.gt ? 0x4000 : 0;
15918: 	ctx.r9.u64 |= ctx.cr4.eq ? 0x2000 : 0;
15919: 	ctx.r9.u64 |= ctx.cr4.so ? 0x1000 : 0;
15920: 	ctx.r9.u64 |= ctx.cr5.lt ? 0x800 : 0;
15921: 	ctx.r9.u64 |= ctx.cr5.gt ? 0x400 : 0;
15922: 	ctx.r9.u64 |= ctx.cr5.eq ? 0x200 : 0;
15923: 	ctx.r9.u64 |= ctx.cr5.so ? 0x100 : 0;
15924: 	ctx.r9.u64 |= ctx.cr6.lt ? 0x80 : 0;
15925: 	ctx.r9.u64 |= ctx.cr6.gt ? 0x40 : 0;
15926: 	ctx.r9.u64 |= ctx.cr6.eq ? 0x20 : 0;
15927: 	ctx.r9.u64 |= ctx.cr6.so ? 0x10 : 0;
15928: 	ctx.r9.u64 |= ctx.cr7.lt ? 0x8 : 0;
15929: 	ctx.r9.u64 |= ctx.cr7.gt ? 0x4 : 0;
15930: 	ctx.r9.u64 |= ctx.cr7.eq ? 0x2 : 0;
15931: 	ctx.r9.u64 |= ctx.cr7.so ? 0x1 : 0;
15932: 	// rlwinm r8,r9,27,29,29
15933: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 27) & 0x4;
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
16020: 	REX_STORE_U32(ctx.r10.u32 + ctx.r11.u32, temp.u32);
16021: 	// b 0x8245ecdc
16022: 	goto loc_8245ECDC;
16023: loc_8245EC54:
16024: 	// lfs f13,32(r11)
16025: 	ctx.fpscr.disableFlushMode();
16026: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 32);
16027: 	ctx.f13.f64 = double(temp.f32);
16028: 	// lis r10,-32226
16029: 	ctx.r10.s64 = -2111963136;
16030: 	// fsubs f12,f13,f1
16031: 	ctx.f12.f64 = double(float(ctx.f13.f64 - ctx.f1.f64));
16032: 	// addi r10,r10,-2512
16033: 	ctx.r10.s64 = ctx.r10.s64 + -2512;
16034: 	// addi r10,r10,184
16035: 	ctx.r10.s64 = ctx.r10.s64 + 184;
16036: 	// fcmpu cr6,f12,f0
16037: 	ctx.cr6.compare(ctx.f12.f64, ctx.f0.f64);
16038: 	// mfcr r9
16039: 	ctx.r9.u64 = ctx.cr0.lt ? 0x80000000 : 0;
16040: 	ctx.r9.u64 |= ctx.cr0.gt ? 0x40000000 : 0;
16041: 	ctx.r9.u64 |= ctx.cr0.eq ? 0x20000000 : 0;
16042: 	ctx.r9.u64 |= ctx.cr0.so ? 0x10000000 : 0;
16043: 	ctx.r9.u64 |= ctx.cr1.lt ? 0x8000000 : 0;
16044: 	ctx.r9.u64 |= ctx.cr1.gt ? 0x4000000 : 0;
16045: 	ctx.r9.u64 |= ctx.cr1.eq ? 0x2000000 : 0;
16046: 	ctx.r9.u64 |= ctx.cr1.so ? 0x1000000 : 0;
16047: 	ctx.r9.u64 |= ctx.cr2.lt ? 0x800000 : 0;
16048: 	ctx.r9.u64 |= ctx.cr2.gt ? 0x400000 : 0;
16049: 	ctx.r9.u64 |= ctx.cr2.eq ? 0x200000 : 0;
16050: 	ctx.r9.u64 |= ctx.cr2.so ? 0x100000 : 0;
16051: 	ctx.r9.u64 |= ctx.cr3.lt ? 0x80000 : 0;
16052: 	ctx.r9.u64 |= ctx.cr3.gt ? 0x40000 : 0;
16053: 	ctx.r9.u64 |= ctx.cr3.eq ? 0x20000 : 0;
16054: 	ctx.r9.u64 |= ctx.cr3.so ? 0x10000 : 0;
16055: 	ctx.r9.u64 |= ctx.cr4.lt ? 0x8000 : 0;
16056: 	ctx.r9.u64 |= ctx.cr4.gt ? 0x4000 : 0;
16057: 	ctx.r9.u64 |= ctx.cr4.eq ? 0x2000 : 0;
16058: 	ctx.r9.u64 |= ctx.cr4.so ? 0x1000 : 0;
16059: 	ctx.r9.u64 |= ctx.cr5.lt ? 0x800 : 0;
16060: 	ctx.r9.u64 |= ctx.cr5.gt ? 0x400 : 0;
16061: 	ctx.r9.u64 |= ctx.cr5.eq ? 0x200 : 0;
16062: 	ctx.r9.u64 |= ctx.cr5.so ? 0x100 : 0;
16063: 	ctx.r9.u64 |= ctx.cr6.lt ? 0x80 : 0;
16064: 	ctx.r9.u64 |= ctx.cr6.gt ? 0x40 : 0;
16065: 	ctx.r9.u64 |= ctx.cr6.eq ? 0x20 : 0;
16066: 	ctx.r9.u64 |= ctx.cr6.so ? 0x10 : 0;
16067: 	ctx.r9.u64 |= ctx.cr7.lt ? 0x8 : 0;
16068: 	ctx.r9.u64 |= ctx.cr7.gt ? 0x4 : 0;
16069: 	ctx.r9.u64 |= ctx.cr7.eq ? 0x2 : 0;
16070: 	ctx.r9.u64 |= ctx.cr7.so ? 0x1 : 0;
16071: 	// rlwinm r8,r9,27,29,29
16072: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 27) & 0x4;
16073: 	// rlwinm r9,r9,30,29,29
16074: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 30) & 0x4;
16075: 	// or r9,r8,r9
16076: 	ctx.r9.u64 = ctx.r8.u64 | ctx.r9.u64;
16077: 	// lfsx f0,r10,r9
16078: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + ctx.r9.u32);
16079: 	ctx.f0.f64 = double(temp.f32);
16080: 	// fsel f0,f0,f1,f13
16081: 	ctx.f0.f64 = ctx.f0.f64 >= 0.0 ? ctx.f1.f64 : ctx.f13.f64;
16082: 	// stfs f0,32(r11)
16083: 	temp.f32 = float(ctx.f0.f64);
16084: 	REX_STORE_U32(ctx.r11.u32 + 32, temp.u32);
16085: 	// b 0x8245ecdc
16086: 	goto loc_8245ECDC;
16087: loc_8245EC8C:
16088: 	// cmpwi cr6,r31,36
16089: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 36, ctx.xer);
16090: 	// beq cr6,0x8245eca8
16091: 	if (ctx.cr6.eq) goto loc_8245ECA8;
16092: loc_8245EC94:
16093: 	// addi r10,r31,11
16094: 	ctx.r10.s64 = ctx.r31.s64 + 11;
16095: 	// rlwinm r10,r10,2,0,29
16096: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
16097: 	// lfsx f0,r10,r11
16098: 	ctx.fpscr.disableFlushMode();
16099: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
16100: 	ctx.f0.f64 = double(temp.f32);
16101: 	// fadds f0,f0,f1
16102: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f1.f64));
16103: 	// b 0x8245ec4c
16104: 	goto loc_8245EC4C;
16105: loc_8245ECA8:
16106: 	// lfs f13,40(r11)
16107: 	ctx.fpscr.disableFlushMode();
16108: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 40);
16109: 	ctx.f13.f64 = double(temp.f32);
16110: 	// lis r10,-32226
16111: 	ctx.r10.s64 = -2111963136;
16112: 	// fsubs f12,f13,f1
16113: 	ctx.f12.f64 = double(float(ctx.f13.f64 - ctx.f1.f64));
16114: 	// addi r10,r10,-2512
16115: 	ctx.r10.s64 = ctx.r10.s64 + -2512;
16116: 	// addi r10,r10,184
16117: 	ctx.r10.s64 = ctx.r10.s64 + 184;
16118: 	// fcmpu cr6,f12,f0
16119: 	ctx.cr6.compare(ctx.f12.f64, ctx.f0.f64);
16120: 	// mfcr r9
16121: 	ctx.r9.u64 = ctx.cr0.lt ? 0x80000000 : 0;
16122: 	ctx.r9.u64 |= ctx.cr0.gt ? 0x40000000 : 0;
16123: 	ctx.r9.u64 |= ctx.cr0.eq ? 0x20000000 : 0;
16124: 	ctx.r9.u64 |= ctx.cr0.so ? 0x10000000 : 0;
16125: 	ctx.r9.u64 |= ctx.cr1.lt ? 0x8000000 : 0;
16126: 	ctx.r9.u64 |= ctx.cr1.gt ? 0x4000000 : 0;
16127: 	ctx.r9.u64 |= ctx.cr1.eq ? 0x2000000 : 0;
16128: 	ctx.r9.u64 |= ctx.cr1.so ? 0x1000000 : 0;
16129: 	ctx.r9.u64 |= ctx.cr2.lt ? 0x800000 : 0;
16130: 	ctx.r9.u64 |= ctx.cr2.gt ? 0x400000 : 0;
16131: 	ctx.r9.u64 |= ctx.cr2.eq ? 0x200000 : 0;
16132: 	ctx.r9.u64 |= ctx.cr2.so ? 0x100000 : 0;
16133: 	ctx.r9.u64 |= ctx.cr3.lt ? 0x80000 : 0;
16134: 	ctx.r9.u64 |= ctx.cr3.gt ? 0x40000 : 0;
16135: 	ctx.r9.u64 |= ctx.cr3.eq ? 0x20000 : 0;
16136: 	ctx.r9.u64 |= ctx.cr3.so ? 0x10000 : 0;
16137: 	ctx.r9.u64 |= ctx.cr4.lt ? 0x8000 : 0;
16138: 	ctx.r9.u64 |= ctx.cr4.gt ? 0x4000 : 0;
16139: 	ctx.r9.u64 |= ctx.cr4.eq ? 0x2000 : 0;
16140: 	ctx.r9.u64 |= ctx.cr4.so ? 0x1000 : 0;
16141: 	ctx.r9.u64 |= ctx.cr5.lt ? 0x800 : 0;
16142: 	ctx.r9.u64 |= ctx.cr5.gt ? 0x400 : 0;
16143: 	ctx.r9.u64 |= ctx.cr5.eq ? 0x200 : 0;
16144: 	ctx.r9.u64 |= ctx.cr5.so ? 0x100 : 0;
16145: 	ctx.r9.u64 |= ctx.cr6.lt ? 0x80 : 0;
16146: 	ctx.r9.u64 |= ctx.cr6.gt ? 0x40 : 0;
16147: 	ctx.r9.u64 |= ctx.cr6.eq ? 0x20 : 0;
16148: 	ctx.r9.u64 |= ctx.cr6.so ? 0x10 : 0;
16149: 	ctx.r9.u64 |= ctx.cr7.lt ? 0x8 : 0;
16150: 	ctx.r9.u64 |= ctx.cr7.gt ? 0x4 : 0;
16151: 	ctx.r9.u64 |= ctx.cr7.eq ? 0x2 : 0;
16152: 	ctx.r9.u64 |= ctx.cr7.so ? 0x1 : 0;
16153: 	// rlwinm r8,r9,27,29,29
16154: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 27) & 0x4;
16155: 	// rlwinm r9,r9,30,29,29
16156: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 30) & 0x4;
16157: 	// or r9,r8,r9
16158: 	ctx.r9.u64 = ctx.r8.u64 | ctx.r9.u64;
16159: 	// lfsx f0,r10,r9
16160: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + ctx.r9.u32);
16161: 	ctx.f0.f64 = double(temp.f32);
16162: 	// fsel f0,f0,f13,f1
16163: 	ctx.f0.f64 = ctx.f0.f64 >= 0.0 ? ctx.f13.f64 : ctx.f1.f64;
16164: 	// stfs f0,40(r11)
16165: 	temp.f32 = float(ctx.f0.f64);
16166: 	REX_STORE_U32(ctx.r11.u32 + 40, temp.u32);
16167: loc_8245ECDC:
16168: 	// addi r1,r1,144
16169: 	ctx.r1.s64 = ctx.r1.s64 + 144;
16170: 	// b 0x82756704
16171: 	__restgprlr_27(ctx, base);
16172: 	return;
16173: }
=== sub_82449A40 harmonyrecomp_recomp.20.cpp:34393-34684 score=2 helper=True stride=False ===
34393: DEFINE_REX_FUNC(sub_82449A40) {
34394: 	REX_FUNC_PROLOGUE();
34395: 	PPCRegister temp{};
34396: 	uint32_t ea{};
34397: 	// mflr r12
34398: 	ctx.r12.u64 = ctx.lr;
34399: 	// bl 0x827566bc
34400: 	ctx.lr = 0x82449A48;
34401: 	__savegprlr_29(ctx, base);
34402: 	// stwu r1,-144(r1)
34403: 	ea = -144 + ctx.r1.u32;
34404: 	REX_STORE_U32(ea, ctx.r1.u32);
34405: 	ctx.r1.u32 = ea;
34406: 	// lwz r11,2420(r3)
34407: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 2420);
34408: 	// mr r30,r3
34409: 	ctx.r30.u64 = ctx.r3.u64;
34410: 	// cmplwi cr6,r11,0
34411: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
34412: 	// beq cr6,0x82449c20
34413: 	if (ctx.cr6.eq) goto loc_82449C20;
34414: 	// lis r10,-32113
34415: 	ctx.r10.s64 = -2104557568;
34416: 	// li r5,0
34417: 	ctx.r5.s64 = 0;
34418: 	// addi r10,r10,22392
34419: 	ctx.r10.s64 = ctx.r10.s64 + 22392;
34420: 	// rlwinm r4,r11,2,0,29
34421: 	ctx.r4.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
34422: 	// lwz r3,44(r10)
34423: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 44);
34424: 	// bl 0x825fc4b0
34425: 	ctx.lr = 0x82449A74;
34426: 	sub_825FC4B0(ctx, base);
34427: 	// lwz r10,2416(r30)
34428: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 2416);
34429: 	// mr r31,r3
34430: 	ctx.r31.u64 = ctx.r3.u64;
34431: 	// lwz r11,0(r10)
34432: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
34433: 	// cmplw cr6,r11,r10
34434: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
34435: 	// beq cr6,0x82449aa0
34436: 	if (ctx.cr6.eq) goto loc_82449AA0;
34437: 	// addi r9,r3,-4
34438: 	ctx.r9.s64 = ctx.r3.s64 + -4;
34439: loc_82449A8C:
34440: 	// lwz r8,8(r11)
34441: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
34442: 	// stwu r8,4(r9)
34443: 	ea = 4 + ctx.r9.u32;
34444: 	REX_STORE_U32(ea, ctx.r8.u32);
34445: 	ctx.r9.u32 = ea;
34446: 	// lwz r11,0(r11)
34447: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
34448: 	// cmplw cr6,r11,r10
34449: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
34450: 	// bne cr6,0x82449a8c
34451: 	if (!ctx.cr6.eq) goto loc_82449A8C;
34452: loc_82449AA0:
34453: 	// lwz r3,2340(r30)
34454: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
34455: 	// addi r6,r1,84
34456: 	ctx.r6.s64 = ctx.r1.s64 + 84;
34457: 	// mr r4,r31
34458: 	ctx.r4.u64 = ctx.r31.u64;
34459: 	// lwz r5,2420(r30)
34460: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 2420);
34461: 	// lwz r11,0(r3)
34462: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
34463: 	// lwz r11,1068(r11)
34464: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 1068);
34465: 	// mtctr r11
34466: 	ctx.ctr.u64 = ctx.r11.u64;
34467: 	// bctrl 
34468: 	ctx.lr = 0x82449AC0;
34469: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
34470: 	// mr r29,r3
34471: 	ctx.r29.u64 = ctx.r3.u64;
34472: 	// cmplwi cr6,r31,0
34473: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
34474: 	// beq cr6,0x82449ad4
34475: 	if (ctx.cr6.eq) goto loc_82449AD4;
34476: 	// mr r3,r31
34477: 	ctx.r3.u64 = ctx.r31.u64;
34478: 	// bl 0x825fc588
34479: 	ctx.lr = 0x82449AD4;
34480: 	sub_825FC588(ctx, base);
34481: loc_82449AD4:
34482: 	// cmpwi cr6,r29,0
34483: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
34484: 	// blt cr6,0x82449c20
34485: 	if (ctx.cr6.lt) goto loc_82449C20;
34486: 	// lwz r3,2340(r30)
34487: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
34488: 	// li r11,-1
34489: 	ctx.r11.s64 = -1;
34490: 	// li r31,0
34491: 	ctx.r31.s64 = 0;
34492: 	// stw r11,92(r1)
34493: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r11.u32);
34494: 	// addi r6,r1,80
34495: 	ctx.r6.s64 = ctx.r1.s64 + 80;
34496: 	// addi r5,r1,96
34497: 	ctx.r5.s64 = ctx.r1.s64 + 96;
34498: 	// stw r31,88(r1)
34499: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r31.u32);
34500: 	// mr r4,r29
34501: 	ctx.r4.u64 = ctx.r29.u64;
34502: 	// lwz r11,0(r3)
34503: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
34504: 	// lwz r11,1072(r11)
34505: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 1072);
34506: 	// mtctr r11
34507: 	ctx.ctr.u64 = ctx.r11.u64;
34508: 	// bctrl 
34509: 	ctx.lr = 0x82449B0C;
34510: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
34511: 	// lwz r11,96(r1)
34512: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 96);
34513: 	// cmpwi cr6,r11,9
34514: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 9, ctx.xer);
34515: 	// beq cr6,0x82449b58
34516: 	if (ctx.cr6.eq) goto loc_82449B58;
34517: 	// cmpwi cr6,r11,10
34518: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 10, ctx.xer);
34519: 	// bne cr6,0x82449bd0
34520: 	if (!ctx.cr6.eq) goto loc_82449BD0;
34521: 	// lwz r3,80(r1)
34522: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
34523: 	// bl 0x8246e8e8
34524: 	ctx.lr = 0x82449B28;
34525: 	sub_8246E8E8(ctx, base);
34526: 	// cmplwi r3,0
34527: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
34528: 	// beq 0x82449b38
34529: 	if (ctx.cr0.eq) goto loc_82449B38;
34530: 	// lhz r11,34(r3)
34531: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 34);
34532: 	// b 0x82449b3c
34533: 	goto loc_82449B3C;
34534: loc_82449B38:
34535: 	// mr r11,r31
34536: 	ctx.r11.u64 = ctx.r31.u64;
34537: loc_82449B3C:
34538: 	// clrlwi r11,r11,16
34539: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
34540: 	// std r11,104(r1)
34541: 	REX_STORE_U64(ctx.r1.u32 + 104, ctx.r11.u64);
34542: 	// lfd f0,104(r1)
34543: 	ctx.fpscr.disableFlushMode();
34544: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 104);
34545: loc_82449B48:
34546: 	// fcfid f0,f0
34547: 	ctx.fpscr.disableFlushMode();
34548: 	ctx.f0.f64 = double(ctx.f0.s64);
34549: 	// li r31,1
34550: 	ctx.r31.s64 = 1;
34551: 	// frsp f1,f0
34552: 	ctx.f1.f64 = double(float(ctx.f0.f64));
34553: 	// b 0x82449bd4
34554: 	goto loc_82449BD4;
34555: loc_82449B58:
34556: 	// addi r7,r1,88
34557: 	ctx.r7.s64 = ctx.r1.s64 + 88;
34558: 	// lwz r4,84(r1)
34559: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
34560: 	// addi r6,r1,92
34561: 	ctx.r6.s64 = ctx.r1.s64 + 92;
34562: 	// addi r5,r1,80
34563: 	ctx.r5.s64 = ctx.r1.s64 + 80;
34564: 	// mr r3,r30
34565: 	ctx.r3.u64 = ctx.r30.u64;
34566: 	// bl 0x82451cb0
34567: 	ctx.lr = 0x82449B70;
34568: 	sub_82451CB0(ctx, base);
34569: 	// clrlwi. r11,r3,24
34570: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
34571: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
34572: 	// beq 0x82449bd0
34573: 	if (ctx.cr0.eq) goto loc_82449BD0;
34574: 	// lis r11,-32110
34575: 	ctx.r11.s64 = -2104360960;
34576: 	// lwz r11,-9816(r11)
34577: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9816);
34578: 	// cmplwi cr6,r11,0
34579: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
34580: 	// beq cr6,0x82449ba8
34581: 	if (ctx.cr6.eq) goto loc_82449BA8;
34582: 	// lwz r3,4(r11)
34583: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
34584: 	// cmplwi cr6,r3,0
34585: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
34586: 	// beq cr6,0x82449ba8
34587: 	if (ctx.cr6.eq) goto loc_82449BA8;
34588: 	// li r6,54
34589: 	ctx.r6.s64 = 54;
34590: 	// lwz r5,80(r1)
34591: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
34592: 	// addi r4,r11,12
34593: 	ctx.r4.s64 = ctx.r11.s64 + 12;
34594: 	// bl 0x8246d8e8
34595: 	ctx.lr = 0x82449BA4;
34596: 	sub_8246D8E8(ctx, base);
34597: 	// b 0x82449bac
34598: 	goto loc_82449BAC;
34599: loc_82449BA8:
34600: 	// mr r3,r31
34601: 	ctx.r3.u64 = ctx.r31.u64;
34602: loc_82449BAC:
34603: 	// cmplwi cr6,r3,0
34604: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
34605: 	// beq cr6,0x82449bbc
34606: 	if (ctx.cr6.eq) goto loc_82449BBC;
34607: 	// lhz r11,34(r3)
34608: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 34);
34609: 	// b 0x82449bc0
34610: 	goto loc_82449BC0;
34611: loc_82449BBC:
34612: 	// mr r11,r31
34613: 	ctx.r11.u64 = ctx.r31.u64;
34614: loc_82449BC0:
34615: 	// clrlwi r11,r11,16
34616: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
34617: 	// std r11,104(r1)
34618: 	REX_STORE_U64(ctx.r1.u32 + 104, ctx.r11.u64);
34619: 	// lfd f0,104(r1)
34620: 	ctx.fpscr.disableFlushMode();
34621: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 104);
34622: 	// b 0x82449b48
34623: 	goto loc_82449B48;
34624: loc_82449BD0:
34625: 	// lfs f1,96(r1)
34626: 	ctx.fpscr.disableFlushMode();
34627: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 96);
34628: 	ctx.f1.f64 = double(temp.f32);
34629: loc_82449BD4:
34630: 	// clrlwi. r11,r31,24
34631: 	ctx.r11.u64 = ctx.r31.u32 & 0xFF;
34632: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
34633: 	// beq 0x82449c10
34634: 	if (ctx.cr0.eq) goto loc_82449C10;
34635: 	// lwz r3,2340(r30)
34636: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
34637: 	// mr r4,r29
34638: 	ctx.r4.u64 = ctx.r29.u64;
34639: 	// lwz r11,84(r1)
34640: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
34641: 	// lwz r7,88(r1)
34642: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
34643: 	// addi r11,r11,-5
34644: 	ctx.r11.s64 = ctx.r11.s64 + -5;
34645: 	// lwz r6,92(r1)
34646: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
34647: 	// lwz r5,80(r1)
34648: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
34649: 	// lwz r10,0(r3)
34650: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
34651: 	// addic r9,r11,-1
34652: 	ctx.xer.ca = ctx.r11.u32 > 0;
34653: 	ctx.r9.s64 = ctx.r11.s64 + -1;
34654: 	// subfe r9,r9,r11
34655: 	temp.u8 = (~ctx.r9.u32 + ctx.r11.u32 < ~ctx.r9.u32) | (~ctx.r9.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
34656: 	ctx.r9.u64 = ~ctx.r9.u64 + ctx.r11.u64 + ctx.xer.ca;
34657: 	ctx.xer.ca = temp.u8;
34658: 	// lwz r11,356(r10)
34659: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 356);
34660: 	// mtctr r11
34661: 	ctx.ctr.u64 = ctx.r11.u64;
34662: 	// bctrl 
34663: 	ctx.lr = 0x82449C10;
34664: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
34665: loc_82449C10:
34666: 	// addi r3,r30,2412
34667: 	ctx.r3.s64 = ctx.r30.s64 + 2412;
34668: 	// bl 0x824f6238
34669: 	ctx.lr = 0x82449C18;
34670: 	sub_824F6238(ctx, base);
34671: 	// mr r3,r31
34672: 	ctx.r3.u64 = ctx.r31.u64;
34673: 	// b 0x82449c24
34674: 	goto loc_82449C24;
34675: loc_82449C20:
34676: 	// li r3,0
34677: 	ctx.r3.s64 = 0;
34678: loc_82449C24:
34679: 	// addi r1,r1,144
34680: 	ctx.r1.s64 = ctx.r1.s64 + 144;
34681: 	// b 0x8275670c
34682: 	__restgprlr_29(ctx, base);
34683: 	return;
34684: }
=== sub_8244A068 harmonyrecomp_recomp.20.cpp:35347-35542 score=2 helper=True stride=False ===
35347: DEFINE_REX_FUNC(sub_8244A068) {
35348: 	REX_FUNC_PROLOGUE();
35349: 	uint32_t ea{};
35350: 	// mflr r12
35351: 	ctx.r12.u64 = ctx.lr;
35352: 	// bl 0x827566b0
35353: 	ctx.lr = 0x8244A070;
35354: 	__savegprlr_26(ctx, base);
35355: 	// stwu r1,-144(r1)
35356: 	ea = -144 + ctx.r1.u32;
35357: 	REX_STORE_U32(ea, ctx.r1.u32);
35358: 	ctx.r1.u32 = ea;
35359: 	// mr r31,r3
35360: 	ctx.r31.u64 = ctx.r3.u64;
35361: 	// lwz r3,2340(r3)
35362: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 2340);
35363: 	// mr r30,r4
35364: 	ctx.r30.u64 = ctx.r4.u64;
35365: 	// lwz r11,0(r3)
35366: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
35367: 	// lwz r11,652(r11)
35368: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 652);
35369: 	// mtctr r11
35370: 	ctx.ctr.u64 = ctx.r11.u64;
35371: 	// bctrl 
35372: 	ctx.lr = 0x8244A090;
35373: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
35374: 	// lwz r11,0(r30)
35375: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
35376: 	// mr r26,r3
35377: 	ctx.r26.u64 = ctx.r3.u64;
35378: 	// mr r3,r30
35379: 	ctx.r3.u64 = ctx.r30.u64;
35380: 	// lwz r11,72(r11)
35381: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 72);
35382: 	// mtctr r11
35383: 	ctx.ctr.u64 = ctx.r11.u64;
35384: 	// bctrl 
35385: 	ctx.lr = 0x8244A0A8;
35386: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
35387: 	// mr r27,r3
35388: 	ctx.r27.u64 = ctx.r3.u64;
35389: 	// lwz r3,44(r31)
35390: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
35391: 	// bl 0x823d71f8
35392: 	ctx.lr = 0x8244A0B4;
35393: 	sub_823D71F8(ctx, base);
35394: 	// lis r30,-32110
35395: 	ctx.r30.s64 = -2104360960;
35396: 	// lwz r28,80(r1)
35397: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
35398: 	// li r29,0
35399: 	ctx.r29.s64 = 0;
35400: 	// lwz r7,-9872(r30)
35401: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + -9872);
35402: loc_8244A0C4:
35403: 	// cmplwi cr6,r7,0
35404: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, 0, ctx.xer);
35405: 	// beq cr6,0x8244a0f0
35406: 	if (ctx.cr6.eq) goto loc_8244A0F0;
35407: 	// lwz r3,4(r7)
35408: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r7.u32 + 4);
35409: 	// cmplwi cr6,r3,0
35410: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
35411: 	// beq cr6,0x8244a0f0
35412: 	if (ctx.cr6.eq) goto loc_8244A0F0;
35413: 	// li r6,150
35414: 	ctx.r6.s64 = 150;
35415: 	// mr r5,r27
35416: 	ctx.r5.u64 = ctx.r27.u64;
35417: 	// addi r4,r7,12
35418: 	ctx.r4.s64 = ctx.r7.s64 + 12;
35419: 	// bl 0x8246d8e8
35420: 	ctx.lr = 0x8244A0E8;
35421: 	sub_8246D8E8(ctx, base);
35422: 	// lwz r7,-9872(r30)
35423: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + -9872);
35424: 	// b 0x8244a0f4
35425: 	goto loc_8244A0F4;
35426: loc_8244A0F0:
35427: 	// li r3,0
35428: 	ctx.r3.s64 = 0;
35429: loc_8244A0F4:
35430: 	// cmplwi cr6,r3,0
35431: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
35432: 	// beq cr6,0x8244a138
35433: 	if (ctx.cr6.eq) goto loc_8244A138;
35434: 	// cmplwi cr6,r29,3
35435: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 3, ctx.xer);
35436: 	// bge cr6,0x8244a138
35437: 	if (!ctx.cr6.lt) goto loc_8244A138;
35438: 	// cmplwi cr6,r26,2
35439: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 2, ctx.xer);
35440: 	// blt cr6,0x8244a11c
35441: 	if (ctx.cr6.lt) goto loc_8244A11C;
35442: 	// cmplwi cr6,r26,4
35443: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 4, ctx.xer);
35444: 	// bge cr6,0x8244a120
35445: 	if (!ctx.cr6.lt) goto loc_8244A120;
35446: 	// li r28,1
35447: 	ctx.r28.s64 = 1;
35448: 	// b 0x8244a120
35449: 	goto loc_8244A120;
35450: loc_8244A11C:
35451: 	// li r28,0
35452: 	ctx.r28.s64 = 0;
35453: loc_8244A120:
35454: 	// mulli r11,r28,3
35455: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r28.u64 * static_cast<uint64_t>(3));
35456: 	// add r11,r11,r29
35457: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r29.u64;
35458: 	// addi r11,r11,34
35459: 	ctx.r11.s64 = ctx.r11.s64 + 34;
35460: 	// rlwinm r11,r11,1,0,30
35461: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 1) & 0xFFFFFFFE;
35462: 	// lhzx r10,r11,r3
35463: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r11.u32 + ctx.r3.u32);
35464: 	// b 0x8244a13c
35465: 	goto loc_8244A13C;
35466: loc_8244A138:
35467: 	// li r10,0
35468: 	ctx.r10.s64 = 0;
35469: loc_8244A13C:
35470: 	// lwz r11,44(r31)
35471: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
35472: 	// extsh r9,r10
35473: 	ctx.r9.s64 = ctx.r10.s16;
35474: 	// sth r10,80(r1)
35475: 	REX_STORE_U16(ctx.r1.u32 + 80, ctx.r10.u16);
35476: 	// addi r3,r11,172
35477: 	ctx.r3.s64 = ctx.r11.s64 + 172;
35478: 	// lwz r8,168(r11)
35479: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
35480: 	// add r9,r9,r8
35481: 	ctx.r9.u64 = ctx.r9.u64 + ctx.r8.u64;
35482: 	// stw r9,168(r11)
35483: 	REX_STORE_U32(ctx.r11.u32 + 168, ctx.r9.u32);
35484: 	// lwz r11,176(r11)
35485: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 176);
35486: 	// cmplwi cr6,r11,0
35487: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
35488: 	// bne cr6,0x8244a16c
35489: 	if (!ctx.cr6.eq) goto loc_8244A16C;
35490: 	// li r9,0
35491: 	ctx.r9.s64 = 0;
35492: 	// b 0x8244a178
35493: 	goto loc_8244A178;
35494: loc_8244A16C:
35495: 	// lwz r9,12(r3)
35496: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r3.u32 + 12);
35497: 	// subf r9,r11,r9
35498: 	ctx.r9.u64 = ctx.r9.u64 - ctx.r11.u64;
35499: 	// srawi r9,r9,1
35500: 	ctx.xer.ca = (ctx.r9.s32 < 0) & ((ctx.r9.u32 & 0x1) != 0);
35501: 	ctx.r9.s64 = ctx.r9.s32 >> 1;
35502: loc_8244A178:
35503: 	// lwz r4,8(r3)
35504: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r3.u32 + 8);
35505: 	// subf r11,r11,r4
35506: 	ctx.r11.u64 = ctx.r4.u64 - ctx.r11.u64;
35507: 	// srawi r11,r11,1
35508: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x1) != 0);
35509: 	ctx.r11.s64 = ctx.r11.s32 >> 1;
35510: 	// cmplw cr6,r11,r9
35511: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r9.u32, ctx.xer);
35512: 	// bge cr6,0x8244a19c
35513: 	if (!ctx.cr6.lt) goto loc_8244A19C;
35514: 	// addi r11,r4,2
35515: 	ctx.r11.s64 = ctx.r4.s64 + 2;
35516: 	// sth r10,0(r4)
35517: 	REX_STORE_U16(ctx.r4.u32 + 0, ctx.r10.u16);
35518: 	// stw r11,8(r3)
35519: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r11.u32);
35520: 	// b 0x8244a1a8
35521: 	goto loc_8244A1A8;
35522: loc_8244A19C:
35523: 	// addi r5,r1,80
35524: 	ctx.r5.s64 = ctx.r1.s64 + 80;
35525: 	// bl 0x823d7318
35526: 	ctx.lr = 0x8244A1A4;
35527: 	sub_823D7318(ctx, base);
35528: 	// lwz r7,-9872(r30)
35529: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + -9872);
35530: loc_8244A1A8:
35531: 	// addi r29,r29,1
35532: 	ctx.r29.s64 = ctx.r29.s64 + 1;
35533: 	// cmplwi cr6,r29,3
35534: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 3, ctx.xer);
35535: 	// blt cr6,0x8244a0c4
35536: 	if (ctx.cr6.lt) goto loc_8244A0C4;
35537: 	// addi r1,r1,144
35538: 	ctx.r1.s64 = ctx.r1.s64 + 144;
35539: 	// b 0x82756700
35540: 	__restgprlr_26(ctx, base);
35541: 	return;
35542: }
=== sub_8246C4B0 harmonyrecomp_recomp.21.cpp:50008-50318 score=2 helper=True stride=False ===
50008: DEFINE_REX_FUNC(sub_8246C4B0) {
50009: 	REX_FUNC_PROLOGUE();
50010: 	uint32_t ea{};
50011: 	// mflr r12
50012: 	ctx.r12.u64 = ctx.lr;
50013: 	// bl 0x827566b4
50014: 	ctx.lr = 0x8246C4B8;
50015: 	__savegprlr_27(ctx, base);
50016: 	// stwu r1,-128(r1)
50017: 	ea = -128 + ctx.r1.u32;
50018: 	REX_STORE_U32(ea, ctx.r1.u32);
50019: 	ctx.r1.u32 = ea;
50020: 	// lis r11,-32110
50021: 	ctx.r11.s64 = -2104360960;
50022: 	// lwz r9,0(r3)
50023: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
50024: 	// mr r30,r3
50025: 	ctx.r30.u64 = ctx.r3.u64;
50026: 	// rlwinm r10,r9,4,12,27
50027: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
50028: 	// mr r28,r5
50029: 	ctx.r28.u64 = ctx.r5.u64;
50030: 	// mr r27,r6
50031: 	ctx.r27.u64 = ctx.r6.u64;
50032: 	// lwz r11,-9744(r11)
50033: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9744);
50034: 	// mr r29,r7
50035: 	ctx.r29.u64 = ctx.r7.u64;
50036: 	// lwz r11,172(r11)
50037: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
50038: 	// add r11,r11,r10
50039: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
50040: 	// lwz r10,0(r11)
50041: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
50042: 	// cmplw cr6,r10,r9
50043: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
50044: 	// bne cr6,0x8246c6c0
50045: 	if (!ctx.cr6.eq) goto loc_8246C6C0;
50046: 	// lwz r11,4(r11)
50047: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
50048: 	// cmplwi cr6,r11,0
50049: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
50050: 	// beq cr6,0x8246c6c0
50051: 	if (ctx.cr6.eq) goto loc_8246C6C0;
50052: 	// cmpwi cr6,r6,1
50053: 	ctx.cr6.compare<int32_t>(ctx.r6.s32, 1, ctx.xer);
50054: 	// beq cr6,0x8246c574
50055: 	if (ctx.cr6.eq) goto loc_8246C574;
50056: 	// ble cr6,0x8246c6c0
50057: 	if (!ctx.cr6.gt) goto loc_8246C6C0;
50058: 	// cmpwi cr6,r6,9
50059: 	ctx.cr6.compare<int32_t>(ctx.r6.s32, 9, ctx.xer);
50060: 	// ble cr6,0x8246c518
50061: 	if (!ctx.cr6.gt) goto loc_8246C518;
50062: 	// cmpwi cr6,r6,11
50063: 	ctx.cr6.compare<int32_t>(ctx.r6.s32, 11, ctx.xer);
50064: 	// bne cr6,0x8246c6c0
50065: 	if (!ctx.cr6.eq) goto loc_8246C6C0;
50066: loc_8246C518:
50067: 	// lis r11,-32113
50068: 	ctx.r11.s64 = -2104557568;
50069: 	// li r5,0
50070: 	ctx.r5.s64 = 0;
50071: 	// addi r11,r11,22392
50072: 	ctx.r11.s64 = ctx.r11.s64 + 22392;
50073: 	// li r4,164
50074: 	ctx.r4.s64 = 164;
50075: 	// lwz r3,44(r11)
50076: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
50077: 	// bl 0x825fc4b0
50078: 	ctx.lr = 0x8246C530;
50079: 	sub_825FC4B0(ctx, base);
50080: 	// mr. r31,r3
50081: 	ctx.r31.u64 = ctx.r3.u64;
50082: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
50083: 	// beq 0x8246c568
50084: 	if (ctx.cr0.eq) goto loc_8246C568;
50085: 	// mr r5,r28
50086: 	ctx.r5.u64 = ctx.r28.u64;
50087: 	// lwz r4,0(r30)
50088: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
50089: 	// mr r3,r31
50090: 	ctx.r3.u64 = ctx.r31.u64;
50091: 	// bl 0x8246bd90
50092: 	ctx.lr = 0x8246C548;
50093: 	sub_8246BD90(ctx, base);
50094: 	// lis r11,-32225
50095: 	ctx.r11.s64 = -2111897600;
50096: 	// li r10,0
50097: 	ctx.r10.s64 = 0;
50098: 	// stw r29,160(r31)
50099: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r29.u32);
50100: 	// addi r9,r11,-25832
50101: 	ctx.r9.s64 = ctx.r11.s64 + -25832;
50102: 	// stb r10,156(r31)
50103: 	REX_STORE_U8(ctx.r31.u32 + 156, ctx.r10.u8);
50104: 	// mr r11,r31
50105: 	ctx.r11.u64 = ctx.r31.u64;
50106: 	// stw r9,0(r31)
50107: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r9.u32);
50108: 	// b 0x8246c56c
50109: 	goto loc_8246C56C;
50110: loc_8246C568:
50111: 	// li r11,0
50112: 	ctx.r11.s64 = 0;
50113: loc_8246C56C:
50114: 	// mr r30,r11
50115: 	ctx.r30.u64 = ctx.r11.u64;
50116: 	// b 0x8246c694
50117: 	goto loc_8246C694;
50118: loc_8246C574:
50119: 	// clrlwi. r11,r4,24
50120: 	ctx.r11.u64 = ctx.r4.u32 & 0xFF;
50121: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
50122: 	// lis r11,-32113
50123: 	ctx.r11.s64 = -2104557568;
50124: 	// li r5,0
50125: 	ctx.r5.s64 = 0;
50126: 	// addi r11,r11,22392
50127: 	ctx.r11.s64 = ctx.r11.s64 + 22392;
50128: 	// lwz r3,44(r11)
50129: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
50130: 	// beq 0x8246c5c0
50131: 	if (ctx.cr0.eq) goto loc_8246C5C0;
50132: 	// li r4,156
50133: 	ctx.r4.s64 = 156;
50134: 	// bl 0x825fc4b0
50135: 	ctx.lr = 0x8246C594;
50136: 	sub_825FC4B0(ctx, base);
50137: 	// mr. r31,r3
50138: 	ctx.r31.u64 = ctx.r3.u64;
50139: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
50140: 	// beq 0x8246c600
50141: 	if (ctx.cr0.eq) goto loc_8246C600;
50142: 	// mr r5,r28
50143: 	ctx.r5.u64 = ctx.r28.u64;
50144: 	// lwz r4,0(r30)
50145: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
50146: 	// mr r3,r31
50147: 	ctx.r3.u64 = ctx.r31.u64;
50148: 	// bl 0x8246bd90
50149: 	ctx.lr = 0x8246C5AC;
50150: 	sub_8246BD90(ctx, base);
50151: 	// lis r10,-32225
50152: 	ctx.r10.s64 = -2111897600;
50153: 	// mr r11,r31
50154: 	ctx.r11.u64 = ctx.r31.u64;
50155: 	// addi r10,r10,-25928
50156: 	ctx.r10.s64 = ctx.r10.s64 + -25928;
50157: 	// stw r10,0(r31)
50158: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r10.u32);
50159: 	// b 0x8246c604
50160: 	goto loc_8246C604;
50161: loc_8246C5C0:
50162: 	// li r4,164
50163: 	ctx.r4.s64 = 164;
50164: 	// bl 0x825fc4b0
50165: 	ctx.lr = 0x8246C5C8;
50166: 	sub_825FC4B0(ctx, base);
50167: 	// mr. r31,r3
50168: 	ctx.r31.u64 = ctx.r3.u64;
50169: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
50170: 	// beq 0x8246c600
50171: 	if (ctx.cr0.eq) goto loc_8246C600;
50172: 	// mr r5,r28
50173: 	ctx.r5.u64 = ctx.r28.u64;
50174: 	// lwz r4,0(r30)
50175: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
50176: 	// mr r3,r31
50177: 	ctx.r3.u64 = ctx.r31.u64;
50178: 	// bl 0x8246bd90
50179: 	ctx.lr = 0x8246C5E0;
50180: 	sub_8246BD90(ctx, base);
50181: 	// lis r11,-32225
50182: 	ctx.r11.s64 = -2111897600;
50183: 	// li r10,0
50184: 	ctx.r10.s64 = 0;
50185: 	// stw r29,160(r31)
50186: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r29.u32);
50187: 	// addi r9,r11,-25832
50188: 	ctx.r9.s64 = ctx.r11.s64 + -25832;
50189: 	// stb r10,156(r31)
50190: 	REX_STORE_U8(ctx.r31.u32 + 156, ctx.r10.u8);
50191: 	// mr r11,r31
50192: 	ctx.r11.u64 = ctx.r31.u64;
50193: 	// stw r9,0(r31)
50194: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r9.u32);
50195: 	// b 0x8246c604
50196: 	goto loc_8246C604;
50197: loc_8246C600:
50198: 	// li r11,0
50199: 	ctx.r11.s64 = 0;
50200: loc_8246C604:
50201: 	// mr r3,r28
50202: 	ctx.r3.u64 = ctx.r28.u64;
50203: 	// mr r30,r11
50204: 	ctx.r30.u64 = ctx.r11.u64;
50205: 	// bl 0x8248b3f0
50206: 	ctx.lr = 0x8246C610;
50207: 	sub_8248B3F0(ctx, base);
50208: 	// clrlwi. r11,r3,24
50209: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
50210: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
50211: 	// bne 0x8246c624
50212: 	if (!ctx.cr0.eq) goto loc_8246C624;
50213: 	// mr r4,r28
50214: 	ctx.r4.u64 = ctx.r28.u64;
50215: 	// li r3,10
50216: 	ctx.r3.s64 = 10;
50217: 	// bl 0x8248d998
50218: 	ctx.lr = 0x8246C624;
50219: 	sub_8248D998(ctx, base);
50220: loc_8246C624:
50221: 	// lis r11,-32110
50222: 	ctx.r11.s64 = -2104360960;
50223: 	// lwz r11,-9872(r11)
50224: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
50225: 	// cmplwi cr6,r11,0
50226: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
50227: 	// beq cr6,0x8246c654
50228: 	if (ctx.cr6.eq) goto loc_8246C654;
50229: 	// lwz r3,4(r11)
50230: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
50231: 	// cmplwi cr6,r3,0
50232: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
50233: 	// beq cr6,0x8246c654
50234: 	if (ctx.cr6.eq) goto loc_8246C654;
50235: 	// li r6,150
50236: 	ctx.r6.s64 = 150;
50237: 	// mr r5,r28
50238: 	ctx.r5.u64 = ctx.r28.u64;
50239: 	// addi r4,r11,12
50240: 	ctx.r4.s64 = ctx.r11.s64 + 12;
50241: 	// bl 0x8246d8e8
50242: 	ctx.lr = 0x8246C650;
50243: 	sub_8246D8E8(ctx, base);
50244: 	// b 0x8246c658
50245: 	goto loc_8246C658;
50246: loc_8246C654:
50247: 	// li r3,0
50248: 	ctx.r3.s64 = 0;
50249: loc_8246C658:
50250: 	// cmplwi cr6,r3,0
50251: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
50252: 	// beq cr6,0x8246c668
50253: 	if (ctx.cr6.eq) goto loc_8246C668;
50254: 	// lhz r11,42(r3)
50255: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 42);
50256: 	// b 0x8246c66c
50257: 	goto loc_8246C66C;
50258: loc_8246C668:
50259: 	// li r11,0
50260: 	ctx.r11.s64 = 0;
50261: loc_8246C66C:
50262: 	// cmplwi cr6,r11,0
50263: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
50264: 	// beq cr6,0x8246c694
50265: 	if (ctx.cr6.eq) goto loc_8246C694;
50266: 	// addi r31,r11,-1
50267: 	ctx.r31.s64 = ctx.r11.s64 + -1;
50268: 	// mr r3,r31
50269: 	ctx.r3.u64 = ctx.r31.u64;
50270: 	// bl 0x8248b158
50271: 	ctx.lr = 0x8246C680;
50272: 	sub_8248B158(ctx, base);
50273: 	// clrlwi. r11,r3,24
50274: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
50275: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
50276: 	// bne 0x8246c694
50277: 	if (!ctx.cr0.eq) goto loc_8246C694;
50278: 	// mr r4,r31
50279: 	ctx.r4.u64 = ctx.r31.u64;
50280: 	// li r3,4
50281: 	ctx.r3.s64 = 4;
50282: 	// bl 0x8248d998
50283: 	ctx.lr = 0x8246C694;
50284: 	sub_8248D998(ctx, base);
50285: loc_8246C694:
50286: 	// cmplwi cr6,r30,0
50287: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
50288: 	// beq cr6,0x8246c6c0
50289: 	if (ctx.cr6.eq) goto loc_8246C6C0;
50290: 	// lwz r11,0(r30)
50291: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
50292: 	// mr r3,r30
50293: 	ctx.r3.u64 = ctx.r30.u64;
50294: 	// lwz r11,8(r11)
50295: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
50296: 	// mtctr r11
50297: 	ctx.ctr.u64 = ctx.r11.u64;
50298: 	// bctrl 
50299: 	ctx.lr = 0x8246C6B0;
50300: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
50301: 	// lwz r3,4(r30)
50302: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
50303: 	// stw r28,136(r30)
50304: 	REX_STORE_U32(ctx.r30.u32 + 136, ctx.r28.u32);
50305: 	// stw r27,140(r30)
50306: 	REX_STORE_U32(ctx.r30.u32 + 140, ctx.r27.u32);
50307: 	// b 0x8246c6c4
50308: 	goto loc_8246C6C4;
50309: loc_8246C6C0:
50310: 	// li r3,0
50311: 	ctx.r3.s64 = 0;
50312: loc_8246C6C4:
50313: 	// addi r1,r1,128
50314: 	ctx.r1.s64 = ctx.r1.s64 + 128;
50315: 	// b 0x82756704
50316: 	__restgprlr_27(ctx, base);
50317: 	return;
50318: }
=== sub_8246F5C0 harmonyrecomp_recomp.21.cpp:57418-57999 score=2 helper=True stride=False ===
57418: DEFINE_REX_FUNC(sub_8246F5C0) {
57419: 	REX_FUNC_PROLOGUE();
57420: 	PPCRegister temp{};
57421: 	uint32_t ea{};
57422: 	// mflr r12
57423: 	ctx.r12.u64 = ctx.lr;
57424: 	// bl 0x827566ac
57425: 	ctx.lr = 0x8246F5C8;
57426: 	__savegprlr_25(ctx, base);
57427: 	// stfd f31,-72(r1)
57428: 	ctx.fpscr.disableFlushMode();
57429: 	REX_STORE_U64(ctx.r1.u32 + -72, ctx.f31.u64);
57430: 	// stwu r1,-176(r1)
57431: 	ea = -176 + ctx.r1.u32;
57432: 	REX_STORE_U32(ea, ctx.r1.u32);
57433: 	ctx.r1.u32 = ea;
57434: 	// lwz r11,64(r3)
57435: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 64);
57436: 	// lis r10,-32240
57437: 	ctx.r10.s64 = -2112880640;
57438: 	// lwz r9,60(r3)
57439: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r3.u32 + 60);
57440: 	// mr r31,r3
57441: 	ctx.r31.u64 = ctx.r3.u64;
57442: 	// li r26,0
57443: 	ctx.r26.s64 = 0;
57444: 	// subf r11,r9,r11
57445: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r9.u64;
57446: 	// li r25,1
57447: 	ctx.r25.s64 = 1;
57448: 	// lfs f31,12484(r10)
57449: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 12484);
57450: 	ctx.f31.f64 = double(temp.f32);
57451: 	// srawi. r11,r11,2
57452: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
57453: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
57454: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
57455: 	// beq 0x8246f984
57456: 	if (ctx.cr0.eq) goto loc_8246F984;
57457: 	// rotlwi r11,r9,0
57458: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r9.u32, 0);
57459: 	// lwz r30,0(r11)
57460: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
57461: 	// lbz r11,356(r30)
57462: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 356);
57463: 	// cmplwi r11,0
57464: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57465: 	// beq 0x8246f63c
57466: 	if (ctx.cr0.eq) goto loc_8246F63C;
57467: 	// lwz r11,0(r30)
57468: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
57469: 	// mr r3,r30
57470: 	ctx.r3.u64 = ctx.r30.u64;
57471: 	// lwz r11,156(r11)
57472: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
57473: 	// mtctr r11
57474: 	ctx.ctr.u64 = ctx.r11.u64;
57475: 	// bctrl 
57476: 	ctx.lr = 0x8246F620;
57477: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57478: 	// clrlwi. r11,r3,24
57479: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
57480: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
57481: 	// beq 0x8246f6e0
57482: 	if (ctx.cr0.eq) goto loc_8246F6E0;
57483: 	// lwz r11,0(r30)
57484: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
57485: 	// mr r3,r30
57486: 	ctx.r3.u64 = ctx.r30.u64;
57487: 	// lwz r11,152(r11)
57488: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 152);
57489: 	// mtctr r11
57490: 	ctx.ctr.u64 = ctx.r11.u64;
57491: 	// bctrl 
57492: 	ctx.lr = 0x8246F63C;
57493: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57494: loc_8246F63C:
57495: 	// lis r28,-32110
57496: 	ctx.r28.s64 = -2104360960;
57497: 	// lwz r9,44(r31)
57498: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
57499: 	// mr r29,r26
57500: 	ctx.r29.u64 = ctx.r26.u64;
57501: 	// rlwinm r10,r9,4,12,27
57502: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
57503: 	// lwz r11,-9744(r28)
57504: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
57505: 	// lwz r11,172(r11)
57506: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
57507: 	// add r11,r11,r10
57508: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
57509: 	// lwz r10,0(r11)
57510: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
57511: 	// cmplw cr6,r10,r9
57512: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
57513: 	// bne cr6,0x8246f668
57514: 	if (!ctx.cr6.eq) goto loc_8246F668;
57515: 	// lwz r29,4(r11)
57516: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
57517: loc_8246F668:
57518: 	// lwz r11,0(r31)
57519: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
57520: 	// mr r3,r31
57521: 	ctx.r3.u64 = ctx.r31.u64;
57522: 	// lwz r11,80(r11)
57523: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 80);
57524: 	// mtctr r11
57525: 	ctx.ctr.u64 = ctx.r11.u64;
57526: 	// bctrl 
57527: 	ctx.lr = 0x8246F67C;
57528: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57529: 	// lwz r11,0(r31)
57530: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
57531: 	// mr r27,r3
57532: 	ctx.r27.u64 = ctx.r3.u64;
57533: 	// mr r3,r31
57534: 	ctx.r3.u64 = ctx.r31.u64;
57535: 	// lwz r11,72(r11)
57536: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 72);
57537: 	// mtctr r11
57538: 	ctx.ctr.u64 = ctx.r11.u64;
57539: 	// bctrl 
57540: 	ctx.lr = 0x8246F694;
57541: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57542: 	// lwz r11,2340(r29)
57543: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 2340);
57544: 	// mr r4,r3
57545: 	ctx.r4.u64 = ctx.r3.u64;
57546: 	// mr r5,r27
57547: 	ctx.r5.u64 = ctx.r27.u64;
57548: 	// mr r3,r11
57549: 	ctx.r3.u64 = ctx.r11.u64;
57550: 	// lwz r10,0(r11)
57551: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
57552: 	// lwz r11,1044(r10)
57553: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 1044);
57554: 	// mtctr r11
57555: 	ctx.ctr.u64 = ctx.r11.u64;
57556: 	// bctrl 
57557: 	ctx.lr = 0x8246F6B4;
57558: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57559: 	// lwz r11,-9744(r28)
57560: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
57561: 	// mr r27,r3
57562: 	ctx.r27.u64 = ctx.r3.u64;
57563: 	// lwz r9,44(r31)
57564: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
57565: 	// rlwinm r10,r9,4,12,27
57566: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
57567: 	// lwz r11,172(r11)
57568: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
57569: 	// add r11,r11,r10
57570: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
57571: 	// lwz r10,0(r11)
57572: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
57573: 	// cmplw cr6,r10,r9
57574: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
57575: 	// beq cr6,0x8246f6e8
57576: 	if (ctx.cr6.eq) goto loc_8246F6E8;
57577: 	// mr r11,r26
57578: 	ctx.r11.u64 = ctx.r26.u64;
57579: 	// b 0x8246f6ec
57580: 	goto loc_8246F6EC;
57581: loc_8246F6E0:
57582: 	// li r3,0
57583: 	ctx.r3.s64 = 0;
57584: 	// b 0x8246f9b0
57585: 	goto loc_8246F9B0;
57586: loc_8246F6E8:
57587: 	// lwz r11,4(r11)
57588: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
57589: loc_8246F6EC:
57590: 	// lwz r3,2340(r11)
57591: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 2340);
57592: 	// addi r5,r1,88
57593: 	ctx.r5.s64 = ctx.r1.s64 + 88;
57594: 	// addi r4,r1,80
57595: 	ctx.r4.s64 = ctx.r1.s64 + 80;
57596: 	// lwz r11,0(r3)
57597: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
57598: 	// lwz r11,992(r11)
57599: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 992);
57600: 	// mtctr r11
57601: 	ctx.ctr.u64 = ctx.r11.u64;
57602: 	// bctrl 
57603: 	ctx.lr = 0x8246F708;
57604: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57605: 	// lwz r9,88(r31)
57606: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 88);
57607: 	// lfs f13,88(r1)
57608: 	ctx.fpscr.disableFlushMode();
57609: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 88);
57610: 	ctx.f13.f64 = double(temp.f32);
57611: 	// lwz r11,-9744(r28)
57612: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
57613: 	// lfs f0,80(r1)
57614: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
57615: 	ctx.f0.f64 = double(temp.f32);
57616: 	// addi r10,r9,-1
57617: 	ctx.r10.s64 = ctx.r9.s64 + -1;
57618: 	// cntlzw r10,r10
57619: 	ctx.r10.u64 = ctx.r10.u32 == 0 ? 32 : __builtin_clz(ctx.r10.u32);
57620: 	// rlwinm r29,r10,27,31,31
57621: 	ctx.r29.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 27) & 0x1;
57622: 	// lwz r9,44(r31)
57623: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
57624: 	// lwz r11,172(r11)
57625: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
57626: 	// stfs f0,88(r1)
57627: 	temp.f32 = float(ctx.f0.f64);
57628: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
57629: 	// rlwinm r10,r9,4,12,27
57630: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
57631: 	// stfs f13,92(r1)
57632: 	temp.f32 = float(ctx.f13.f64);
57633: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
57634: 	// add r11,r11,r10
57635: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
57636: 	// lwz r10,0(r11)
57637: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
57638: 	// cmplw cr6,r10,r9
57639: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
57640: 	// beq cr6,0x8246f750
57641: 	if (ctx.cr6.eq) goto loc_8246F750;
57642: 	// mr r11,r26
57643: 	ctx.r11.u64 = ctx.r26.u64;
57644: 	// b 0x8246f754
57645: 	goto loc_8246F754;
57646: loc_8246F750:
57647: 	// lwz r11,4(r11)
57648: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
57649: loc_8246F754:
57650: 	// lwz r10,2340(r11)
57651: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 2340);
57652: 	// cmplwi cr6,r10,0
57653: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
57654: 	// beq cr6,0x8246f780
57655: 	if (ctx.cr6.eq) goto loc_8246F780;
57656: 	// rotlwi r3,r10,0
57657: 	ctx.r3.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
57658: 	// lwz r11,0(r3)
57659: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
57660: 	// lwz r11,652(r11)
57661: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 652);
57662: 	// mtctr r11
57663: 	ctx.ctr.u64 = ctx.r11.u64;
57664: 	// bctrl 
57665: 	ctx.lr = 0x8246F774;
57666: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57667: 	// cmpwi cr6,r3,1
57668: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
57669: 	// bne cr6,0x8246f780
57670: 	if (!ctx.cr6.eq) goto loc_8246F780;
57671: 	// stfs f31,92(r1)
57672: 	ctx.fpscr.disableFlushMode();
57673: 	temp.f32 = float(ctx.f31.f64);
57674: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
57675: loc_8246F780:
57676: 	// ld r11,88(r1)
57677: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 88);
57678: 	// clrlwi. r10,r29,24
57679: 	ctx.r10.u64 = ctx.r29.u32 & 0xFF;
57680: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
57681: 	// std r11,68(r30)
57682: 	REX_STORE_U64(ctx.r30.u32 + 68, ctx.r11.u64);
57683: 	// lwz r11,368(r30)
57684: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 368);
57685: 	// cmpwi cr6,r11,0
57686: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
57687: 	// beq 0x8246f7b0
57688: 	if (ctx.cr0.eq) goto loc_8246F7B0;
57689: 	// beq cr6,0x8246f7a8
57690: 	if (ctx.cr6.eq) goto loc_8246F7A8;
57691: 	// cmpwi cr6,r11,2
57692: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
57693: 	// li r11,3
57694: 	ctx.r11.s64 = 3;
57695: 	// bne cr6,0x8246f7cc
57696: 	if (!ctx.cr6.eq) goto loc_8246F7CC;
57697: loc_8246F7A8:
57698: 	// li r11,2
57699: 	ctx.r11.s64 = 2;
57700: 	// b 0x8246f7cc
57701: 	goto loc_8246F7CC;
57702: loc_8246F7B0:
57703: 	// beq cr6,0x8246f7c8
57704: 	if (ctx.cr6.eq) goto loc_8246F7C8;
57705: 	// cmpwi cr6,r11,2
57706: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
57707: 	// beq cr6,0x8246f7c8
57708: 	if (ctx.cr6.eq) goto loc_8246F7C8;
57709: 	// mr r11,r25
57710: 	ctx.r11.u64 = ctx.r25.u64;
57711: 	// stw r25,368(r30)
57712: 	REX_STORE_U32(ctx.r30.u32 + 368, ctx.r25.u32);
57713: 	// b 0x8246f7cc
57714: 	goto loc_8246F7CC;
57715: loc_8246F7C8:
57716: 	// mr r11,r26
57717: 	ctx.r11.u64 = ctx.r26.u64;
57718: loc_8246F7CC:
57719: 	// stw r11,368(r30)
57720: 	REX_STORE_U32(ctx.r30.u32 + 368, ctx.r11.u32);
57721: 	// mr r3,r31
57722: 	ctx.r3.u64 = ctx.r31.u64;
57723: 	// lwz r11,72(r31)
57724: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 72);
57725: 	// stw r11,44(r30)
57726: 	REX_STORE_U32(ctx.r30.u32 + 44, ctx.r11.u32);
57727: 	// lwz r11,76(r31)
57728: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 76);
57729: 	// stw r11,48(r30)
57730: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
57731: 	// stw r27,364(r30)
57732: 	REX_STORE_U32(ctx.r30.u32 + 364, ctx.r27.u32);
57733: 	// lfs f0,108(r31)
57734: 	ctx.fpscr.disableFlushMode();
57735: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 108);
57736: 	ctx.f0.f64 = double(temp.f32);
57737: 	// stfs f0,272(r30)
57738: 	temp.f32 = float(ctx.f0.f64);
57739: 	REX_STORE_U32(ctx.r30.u32 + 272, temp.u32);
57740: 	// bl 0x8246c408
57741: 	ctx.lr = 0x8246F7F4;
57742: 	sub_8246C408(ctx, base);
57743: 	// lwz r11,8(r30)
57744: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
57745: 	// mr r10,r25
57746: 	ctx.r10.u64 = ctx.r25.u64;
57747: 	// stw r3,176(r30)
57748: 	REX_STORE_U32(ctx.r30.u32 + 176, ctx.r3.u32);
57749: 	// lwz r9,0(r30)
57750: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
57751: 	// mr r3,r30
57752: 	ctx.r3.u64 = ctx.r30.u64;
57753: 	// rlwimi r11,r10,5,28,28
57754: 	ctx.r11.u64 = (__builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 5) & 0x8) | (ctx.r11.u64 & 0xFFFFFFFFFFFFFFF7);
57755: 	// rlwimi r11,r25,5,26,26
57756: 	ctx.r11.u64 = (__builtin_rotateleft64(ctx.r25.u32 | (ctx.r25.u64 << 32), 5) & 0x20) | (ctx.r11.u64 & 0xFFFFFFFFFFFFFFDF);
57757: 	// stw r11,8(r30)
57758: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r11.u32);
57759: 	// lwz r11,104(r31)
57760: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 104);
57761: 	// stb r11,159(r30)
57762: 	REX_STORE_U8(ctx.r30.u32 + 159, ctx.r11.u8);
57763: 	// lwz r11,168(r9)
57764: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + 168);
57765: 	// mtctr r11
57766: 	ctx.ctr.u64 = ctx.r11.u64;
57767: 	// bctrl 
57768: 	ctx.lr = 0x8246F828;
57769: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57770: 	// lwz r11,-9744(r28)
57771: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
57772: 	// clrlwi r29,r3,16
57773: 	ctx.r29.u64 = ctx.r3.u32 & 0xFFFF;
57774: 	// lwz r9,44(r31)
57775: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
57776: 	// rlwinm r10,r9,4,12,27
57777: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
57778: 	// lwz r11,172(r11)
57779: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
57780: 	// add r11,r10,r11
57781: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
57782: 	// lwz r10,0(r11)
57783: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
57784: 	// cmplw cr6,r10,r9
57785: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
57786: 	// bne cr6,0x8246f864
57787: 	if (!ctx.cr6.eq) goto loc_8246F864;
57788: 	// lwz r3,4(r11)
57789: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
57790: 	// cmplwi cr6,r3,0
57791: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
57792: 	// beq cr6,0x8246f864
57793: 	if (ctx.cr6.eq) goto loc_8246F864;
57794: 	// bl 0x8244d4e8
57795: 	ctx.lr = 0x8246F85C;
57796: 	sub_8244D4E8(ctx, base);
57797: 	// mr r4,r3
57798: 	ctx.r4.u64 = ctx.r3.u64;
57799: 	// b 0x8246f868
57800: 	goto loc_8246F868;
57801: loc_8246F864:
57802: 	// mr r4,r26
57803: 	ctx.r4.u64 = ctx.r26.u64;
57804: loc_8246F868:
57805: 	// mr r3,r30
57806: 	ctx.r3.u64 = ctx.r30.u64;
57807: 	// bl 0x824702f0
57808: 	ctx.lr = 0x8246F870;
57809: 	sub_824702F0(ctx, base);
57810: 	// cmplwi cr6,r29,0
57811: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
57812: 	// beq cr6,0x8246f984
57813: 	if (ctx.cr6.eq) goto loc_8246F984;
57814: 	// lwz r11,-9744(r28)
57815: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
57816: 	// lwz r9,44(r31)
57817: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
57818: 	// rlwinm r10,r9,4,12,27
57819: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
57820: 	// lwz r11,172(r11)
57821: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
57822: 	// add r11,r10,r11
57823: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
57824: 	// lwz r10,0(r11)
57825: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
57826: 	// cmplw cr6,r10,r9
57827: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
57828: 	// beq cr6,0x8246f8a0
57829: 	if (ctx.cr6.eq) goto loc_8246F8A0;
57830: 	// mr r11,r26
57831: 	ctx.r11.u64 = ctx.r26.u64;
57832: 	// b 0x8246f8a4
57833: 	goto loc_8246F8A4;
57834: loc_8246F8A0:
57835: 	// lwz r11,4(r11)
57836: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
57837: loc_8246F8A4:
57838: 	// lwz r3,2340(r11)
57839: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 2340);
57840: 	// lwz r11,0(r3)
57841: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
57842: 	// lwz r11,1048(r11)
57843: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 1048);
57844: 	// mtctr r11
57845: 	ctx.ctr.u64 = ctx.r11.u64;
57846: 	// bctrl 
57847: 	ctx.lr = 0x8246F8B8;
57848: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57849: 	// cmpwi cr6,r3,1
57850: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
57851: 	// bne cr6,0x8246f984
57852: 	if (!ctx.cr6.eq) goto loc_8246F984;
57853: 	// lis r11,-32110
57854: 	ctx.r11.s64 = -2104360960;
57855: 	// lwz r5,136(r31)
57856: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
57857: 	// lwz r11,-9872(r11)
57858: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
57859: 	// cmplwi cr6,r11,0
57860: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57861: 	// beq cr6,0x8246f8f0
57862: 	if (ctx.cr6.eq) goto loc_8246F8F0;
57863: 	// lwz r3,4(r11)
57864: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
57865: 	// cmplwi cr6,r3,0
57866: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
57867: 	// beq cr6,0x8246f8f0
57868: 	if (ctx.cr6.eq) goto loc_8246F8F0;
57869: 	// li r6,150
57870: 	ctx.r6.s64 = 150;
57871: 	// addi r4,r11,12
57872: 	ctx.r4.s64 = ctx.r11.s64 + 12;
57873: 	// bl 0x8246d8e8
57874: 	ctx.lr = 0x8246F8EC;
57875: 	sub_8246D8E8(ctx, base);
57876: 	// b 0x8246f8f4
57877: 	goto loc_8246F8F4;
57878: loc_8246F8F0:
57879: 	// mr r3,r26
57880: 	ctx.r3.u64 = ctx.r26.u64;
57881: loc_8246F8F4:
57882: 	// cmplwi cr6,r3,0
57883: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
57884: 	// beq cr6,0x8246f904
57885: 	if (ctx.cr6.eq) goto loc_8246F904;
57886: 	// lbz r30,39(r3)
57887: 	ctx.r30.u64 = REX_LOAD_U8(ctx.r3.u32 + 39);
57888: 	// b 0x8246f908
57889: 	goto loc_8246F908;
57890: loc_8246F904:
57891: 	// mr r30,r26
57892: 	ctx.r30.u64 = ctx.r26.u64;
57893: loc_8246F908:
57894: 	// lwz r11,-9744(r28)
57895: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
57896: 	// lwz r9,44(r31)
57897: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
57898: 	// rlwinm r10,r9,4,12,27
57899: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
57900: 	// lwz r11,172(r11)
57901: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
57902: 	// add r11,r10,r11
57903: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
57904: 	// lwz r10,0(r11)
57905: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
57906: 	// cmplw cr6,r10,r9
57907: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
57908: 	// beq cr6,0x8246f930
57909: 	if (ctx.cr6.eq) goto loc_8246F930;
57910: 	// mr r11,r26
57911: 	ctx.r11.u64 = ctx.r26.u64;
57912: 	// b 0x8246f934
57913: 	goto loc_8246F934;
57914: loc_8246F930:
57915: 	// lwz r11,4(r11)
57916: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
57917: loc_8246F934:
57918: 	// lwz r10,2340(r11)
57919: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 2340);
57920: 	// cmplwi cr6,r10,0
57921: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
57922: 	// bne cr6,0x8246f948
57923: 	if (!ctx.cr6.eq) goto loc_8246F948;
57924: 	// mr r3,r26
57925: 	ctx.r3.u64 = ctx.r26.u64;
57926: 	// b 0x8246f95c
57927: 	goto loc_8246F95C;
57928: loc_8246F948:
57929: 	// lwz r3,2340(r11)
57930: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 2340);
57931: 	// lwz r11,0(r3)
57932: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
57933: 	// lwz r11,652(r11)
57934: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 652);
57935: 	// mtctr r11
57936: 	ctx.ctr.u64 = ctx.r11.u64;
57937: 	// bctrl 
57938: 	ctx.lr = 0x8246F95C;
57939: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57940: loc_8246F95C:
57941: 	// cmplwi cr6,r30,0
57942: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
57943: 	// beq cr6,0x8246f97c
57944: 	if (ctx.cr6.eq) goto loc_8246F97C;
57945: 	// cmpwi cr6,r3,2
57946: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
57947: 	// beq cr6,0x8246f974
57948: 	if (ctx.cr6.eq) goto loc_8246F974;
57949: 	// cmpwi cr6,r3,3
57950: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 3, ctx.xer);
57951: 	// bne cr6,0x8246f988
57952: 	if (!ctx.cr6.eq) goto loc_8246F988;
57953: loc_8246F974:
57954: 	// cmplw cr6,r30,r29
57955: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r29.u32, ctx.xer);
57956: 	// ble cr6,0x8246f988
57957: 	if (!ctx.cr6.gt) goto loc_8246F988;
57958: loc_8246F97C:
57959: 	// mr r30,r29
57960: 	ctx.r30.u64 = ctx.r29.u64;
57961: 	// b 0x8246f988
57962: 	goto loc_8246F988;
57963: loc_8246F984:
57964: 	// mr r30,r25
57965: 	ctx.r30.u64 = ctx.r25.u64;
57966: loc_8246F988:
57967: 	// stw r26,120(r31)
57968: 	REX_STORE_U32(ctx.r31.u32 + 120, ctx.r26.u32);
57969: 	// cmplwi cr6,r30,0
57970: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
57971: 	// stw r26,116(r31)
57972: 	REX_STORE_U32(ctx.r31.u32 + 116, ctx.r26.u32);
57973: 	// stw r26,124(r31)
57974: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r26.u32);
57975: 	// stw r26,128(r31)
57976: 	REX_STORE_U32(ctx.r31.u32 + 128, ctx.r26.u32);
57977: 	// beq cr6,0x8246f9ac
57978: 	if (ctx.cr6.eq) goto loc_8246F9AC;
57979: 	// stfs f31,132(r31)
57980: 	ctx.fpscr.disableFlushMode();
57981: 	temp.f32 = float(ctx.f31.f64);
57982: 	REX_STORE_U32(ctx.r31.u32 + 132, temp.u32);
57983: 	// stw r30,116(r31)
57984: 	REX_STORE_U32(ctx.r31.u32 + 116, ctx.r30.u32);
57985: 	// stb r25,112(r31)
57986: 	REX_STORE_U8(ctx.r31.u32 + 112, ctx.r25.u8);
57987: loc_8246F9AC:
57988: 	// li r3,1
57989: 	ctx.r3.s64 = 1;
57990: loc_8246F9B0:
57991: 	// addi r1,r1,176
57992: 	ctx.r1.s64 = ctx.r1.s64 + 176;
57993: 	// lfd f31,-72(r1)
57994: 	ctx.fpscr.disableFlushMode();
57995: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -72);
57996: 	// b 0x827566fc
57997: 	__restgprlr_25(ctx, base);
57998: 	return;
57999: }
=== sub_8246FC70 harmonyrecomp_recomp.21.cpp:58426-58757 score=2 helper=True stride=False ===
58426: DEFINE_REX_FUNC(sub_8246FC70) {
58427: 	REX_FUNC_PROLOGUE();
58428: 	PPCRegister temp{};
58429: 	uint32_t ea{};
58430: 	// mflr r12
58431: 	ctx.r12.u64 = ctx.lr;
58432: 	// bl 0x827566b4
58433: 	ctx.lr = 0x8246FC78;
58434: 	__savegprlr_27(ctx, base);
58435: 	// stfd f31,-56(r1)
58436: 	ctx.fpscr.disableFlushMode();
58437: 	REX_STORE_U64(ctx.r1.u32 + -56, ctx.f31.u64);
58438: 	// stwu r1,-144(r1)
58439: 	ea = -144 + ctx.r1.u32;
58440: 	REX_STORE_U32(ea, ctx.r1.u32);
58441: 	ctx.r1.u32 = ea;
58442: 	// mr r30,r3
58443: 	ctx.r30.u64 = ctx.r3.u64;
58444: 	// bl 0x8246e108
58445: 	ctx.lr = 0x8246FC88;
58446: 	sub_8246E108(ctx, base);
58447: 	// li r4,0
58448: 	ctx.r4.s64 = 0;
58449: 	// mr r3,r30
58450: 	ctx.r3.u64 = ctx.r30.u64;
58451: 	// bl 0x824704f8
58452: 	ctx.lr = 0x8246FC94;
58453: 	sub_824704F8(ctx, base);
58454: 	// lis r28,-32110
58455: 	ctx.r28.s64 = -2104360960;
58456: 	// li r27,0
58457: 	ctx.r27.s64 = 0;
58458: 	// lwz r31,216(r30)
58459: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + 216);
58460: 	// lwz r29,220(r30)
58461: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r30.u32 + 220);
58462: 	// cmplw cr6,r31,r29
58463: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
58464: 	// beq cr6,0x8246fd2c
58465: 	if (ctx.cr6.eq) goto loc_8246FD2C;
58466: 	// lis r11,-32240
58467: 	ctx.r11.s64 = -2112880640;
58468: 	// lfs f31,14296(r11)
58469: 	ctx.fpscr.disableFlushMode();
58470: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 14296);
58471: 	ctx.f31.f64 = double(temp.f32);
58472: loc_8246FCB4:
58473: 	// lwz r11,0(r31)
58474: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
58475: 	// li r4,0
58476: 	ctx.r4.s64 = 0;
58477: 	// stw r27,76(r11)
58478: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r27.u32);
58479: 	// lwz r3,0(r31)
58480: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
58481: 	// lwz r11,0(r3)
58482: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
58483: 	// lwz r11,32(r11)
58484: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
58485: 	// mtctr r11
58486: 	ctx.ctr.u64 = ctx.r11.u64;
58487: 	// bctrl 
58488: 	ctx.lr = 0x8246FCD4;
58489: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
58490: 	// lwz r11,-9744(r28)
58491: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
58492: 	// lwz r9,392(r30)
58493: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 392);
58494: 	// lwz r11,172(r11)
58495: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
58496: 	// rlwinm r10,r9,4,12,27
58497: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
58498: 	// lwz r3,0(r31)
58499: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
58500: 	// add r11,r11,r10
58501: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
58502: 	// lwz r10,0(r11)
58503: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
58504: 	// cmplw cr6,r10,r9
58505: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
58506: 	// beq cr6,0x8246fd00
58507: 	if (ctx.cr6.eq) goto loc_8246FD00;
58508: 	// mr r11,r27
58509: 	ctx.r11.u64 = ctx.r27.u64;
58510: 	// b 0x8246fd04
58511: 	goto loc_8246FD04;
58512: loc_8246FD00:
58513: 	// lwz r11,4(r11)
58514: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
58515: loc_8246FD04:
58516: 	// lwz r10,0(r3)
58517: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
58518: 	// lwz r11,44(r11)
58519: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
58520: 	// lwz r10,120(r10)
58521: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 120);
58522: 	// lfs f0,96(r11)
58523: 	ctx.fpscr.disableFlushMode();
58524: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 96);
58525: 	ctx.f0.f64 = double(temp.f32);
58526: 	// fadds f1,f0,f31
58527: 	ctx.f1.f64 = double(float(ctx.f0.f64 + ctx.f31.f64));
58528: 	// mtctr r10
58529: 	ctx.ctr.u64 = ctx.r10.u64;
58530: 	// bctrl 
58531: 	ctx.lr = 0x8246FD20;
58532: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
58533: 	// addi r31,r31,4
58534: 	ctx.r31.s64 = ctx.r31.s64 + 4;
58535: 	// cmplw cr6,r31,r29
58536: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
58537: 	// bne cr6,0x8246fcb4
58538: 	if (!ctx.cr6.eq) goto loc_8246FCB4;
58539: loc_8246FD2C:
58540: 	// lwz r11,-9744(r28)
58541: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
58542: 	// li r10,1
58543: 	ctx.r10.s64 = 1;
58544: 	// lwz r9,392(r30)
58545: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 392);
58546: 	// mr r29,r27
58547: 	ctx.r29.u64 = ctx.r27.u64;
58548: 	// stb r10,359(r30)
58549: 	REX_STORE_U8(ctx.r30.u32 + 359, ctx.r10.u8);
58550: 	// mr r31,r27
58551: 	ctx.r31.u64 = ctx.r27.u64;
58552: 	// stw r27,400(r30)
58553: 	REX_STORE_U32(ctx.r30.u32 + 400, ctx.r27.u32);
58554: 	// lwz r10,172(r11)
58555: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
58556: 	// rlwinm r11,r9,4,12,27
58557: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
58558: 	// add r11,r10,r11
58559: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
58560: 	// lwz r10,0(r11)
58561: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
58562: 	// cmplw cr6,r10,r9
58563: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
58564: 	// beq cr6,0x8246fd68
58565: 	if (ctx.cr6.eq) goto loc_8246FD68;
58566: 	// mr r11,r27
58567: 	ctx.r11.u64 = ctx.r27.u64;
58568: 	// b 0x8246fd6c
58569: 	goto loc_8246FD6C;
58570: loc_8246FD68:
58571: 	// lwz r11,4(r11)
58572: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
58573: loc_8246FD6C:
58574: 	// lwz r3,2340(r11)
58575: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 2340);
58576: 	// lwz r11,0(r3)
58577: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
58578: 	// lwz r11,932(r11)
58579: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 932);
58580: 	// mtctr r11
58581: 	ctx.ctr.u64 = ctx.r11.u64;
58582: 	// bctrl 
58583: 	ctx.lr = 0x8246FD80;
58584: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
58585: 	// clrlwi. r11,r3,24
58586: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
58587: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
58588: 	// beq 0x8246fe1c
58589: 	if (ctx.cr0.eq) goto loc_8246FE1C;
58590: 	// lis r31,-32110
58591: 	ctx.r31.s64 = -2104360960;
58592: 	// lwz r5,388(r30)
58593: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 388);
58594: 	// lwz r11,-9872(r31)
58595: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
58596: 	// cmplwi cr6,r11,0
58597: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
58598: 	// beq cr6,0x8246fdbc
58599: 	if (ctx.cr6.eq) goto loc_8246FDBC;
58600: 	// lwz r3,4(r11)
58601: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
58602: 	// cmplwi cr6,r3,0
58603: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
58604: 	// beq cr6,0x8246fdbc
58605: 	if (ctx.cr6.eq) goto loc_8246FDBC;
58606: 	// li r6,150
58607: 	ctx.r6.s64 = 150;
58608: 	// addi r4,r11,12
58609: 	ctx.r4.s64 = ctx.r11.s64 + 12;
58610: 	// bl 0x8246d8e8
58611: 	ctx.lr = 0x8246FDB4;
58612: 	sub_8246D8E8(ctx, base);
58613: 	// lwz r11,-9872(r31)
58614: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
58615: 	// b 0x8246fdc0
58616: 	goto loc_8246FDC0;
58617: loc_8246FDBC:
58618: 	// mr r3,r27
58619: 	ctx.r3.u64 = ctx.r27.u64;
58620: loc_8246FDC0:
58621: 	// cmplwi cr6,r3,0
58622: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
58623: 	// beq cr6,0x8246fdd0
58624: 	if (ctx.cr6.eq) goto loc_8246FDD0;
58625: 	// lhz r10,64(r3)
58626: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r3.u32 + 64);
58627: 	// b 0x8246fdd4
58628: 	goto loc_8246FDD4;
58629: loc_8246FDD0:
58630: 	// mr r10,r27
58631: 	ctx.r10.u64 = ctx.r27.u64;
58632: loc_8246FDD4:
58633: 	// lwz r5,388(r30)
58634: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 388);
58635: 	// clrlwi r29,r10,16
58636: 	ctx.r29.u64 = ctx.r10.u32 & 0xFFFF;
58637: 	// cmplwi cr6,r11,0
58638: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
58639: 	// beq cr6,0x8246fe00
58640: 	if (ctx.cr6.eq) goto loc_8246FE00;
58641: 	// lwz r3,4(r11)
58642: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
58643: 	// cmplwi cr6,r3,0
58644: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
58645: 	// beq cr6,0x8246fe00
58646: 	if (ctx.cr6.eq) goto loc_8246FE00;
58647: 	// li r6,150
58648: 	ctx.r6.s64 = 150;
58649: 	// addi r4,r11,12
58650: 	ctx.r4.s64 = ctx.r11.s64 + 12;
58651: 	// bl 0x8246d8e8
58652: 	ctx.lr = 0x8246FDFC;
58653: 	sub_8246D8E8(ctx, base);
58654: 	// b 0x8246fe04
58655: 	goto loc_8246FE04;
58656: loc_8246FE00:
58657: 	// mr r3,r27
58658: 	ctx.r3.u64 = ctx.r27.u64;
58659: loc_8246FE04:
58660: 	// cmplwi cr6,r3,0
58661: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
58662: 	// beq cr6,0x8246fe14
58663: 	if (ctx.cr6.eq) goto loc_8246FE14;
58664: 	// lhz r11,66(r3)
58665: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 66);
58666: 	// b 0x8246fe18
58667: 	goto loc_8246FE18;
58668: loc_8246FE14:
58669: 	// mr r11,r27
58670: 	ctx.r11.u64 = ctx.r27.u64;
58671: loc_8246FE18:
58672: 	// clrlwi r31,r11,16
58673: 	ctx.r31.u64 = ctx.r11.u32 & 0xFFFF;
58674: loc_8246FE1C:
58675: 	// clrlwi. r11,r31,16
58676: 	ctx.r11.u64 = ctx.r31.u32 & 0xFFFF;
58677: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
58678: 	// bne 0x8246fe9c
58679: 	if (!ctx.cr0.eq) goto loc_8246FE9C;
58680: 	// lwz r11,-9744(r28)
58681: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
58682: 	// mr r31,r27
58683: 	ctx.r31.u64 = ctx.r27.u64;
58684: 	// lwz r9,392(r30)
58685: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 392);
58686: 	// rlwinm r10,r9,4,12,27
58687: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
58688: 	// lwz r11,172(r11)
58689: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
58690: 	// add r11,r11,r10
58691: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
58692: 	// lwz r10,0(r11)
58693: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
58694: 	// cmplw cr6,r10,r9
58695: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
58696: 	// bne cr6,0x8246fe4c
58697: 	if (!ctx.cr6.eq) goto loc_8246FE4C;
58698: 	// lwz r31,4(r11)
58699: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
58700: loc_8246FE4C:
58701: 	// lwz r3,2340(r31)
58702: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
58703: 	// lwz r4,388(r30)
58704: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 388);
58705: 	// lwz r11,0(r3)
58706: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
58707: 	// lwz r11,936(r11)
58708: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 936);
58709: 	// mtctr r11
58710: 	ctx.ctr.u64 = ctx.r11.u64;
58711: 	// bctrl 
58712: 	ctx.lr = 0x8246FE64;
58713: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
58714: 	// cmplwi r3,0
58715: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
58716: 	// beq 0x8246fe98
58717: 	if (ctx.cr0.eq) goto loc_8246FE98;
58718: 	// lwz r3,2340(r31)
58719: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
58720: 	// lwz r4,388(r30)
58721: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 388);
58722: 	// lhz r31,88(r31)
58723: 	ctx.r31.u64 = REX_LOAD_U16(ctx.r31.u32 + 88);
58724: 	// lwz r11,0(r3)
58725: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
58726: 	// lwz r11,936(r11)
58727: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 936);
58728: 	// mtctr r11
58729: 	ctx.ctr.u64 = ctx.r11.u64;
58730: 	// bctrl 
58731: 	ctx.lr = 0x8246FE88;
58732: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
58733: 	// mr r11,r31
58734: 	ctx.r11.u64 = ctx.r31.u64;
58735: 	// mullw r11,r3,r11
58736: 	ctx.r11.s64 = int64_t(ctx.r3.s32) * int64_t(ctx.r11.s32);
58737: 	// clrlwi r31,r11,16
58738: 	ctx.r31.u64 = ctx.r11.u32 & 0xFFFF;
58739: 	// b 0x8246fe9c
58740: 	goto loc_8246FE9C;
58741: loc_8246FE98:
58742: 	// mr r31,r27
58743: 	ctx.r31.u64 = ctx.r27.u64;
58744: loc_8246FE9C:
58745: 	// sth r29,404(r30)
58746: 	REX_STORE_U16(ctx.r30.u32 + 404, ctx.r29.u16);
58747: 	// sth r31,260(r30)
58748: 	REX_STORE_U16(ctx.r30.u32 + 260, ctx.r31.u16);
58749: 	// addi r1,r1,144
58750: 	ctx.r1.s64 = ctx.r1.s64 + 144;
58751: 	// lfd f31,-56(r1)
58752: 	ctx.fpscr.disableFlushMode();
58753: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -56);
58754: 	// b 0x82756704
58755: 	__restgprlr_27(ctx, base);
58756: 	return;
58757: }
=== sub_82631570 harmonyrecomp_recomp.39.cpp:3885-4226 score=1 helper=False stride=True ===
3885: DEFINE_REX_FUNC(sub_82631570) {
3886: 	REX_FUNC_PROLOGUE();
3887: 	PPCRegister temp{};
3888: 	uint32_t ea{};
3889: 	// mflr r12
3890: 	ctx.r12.u64 = ctx.lr;
3891: 	// bl 0x827566ac
3892: 	ctx.lr = 0x82631578;
3893: 	__savegprlr_25(ctx, base);
3894: 	// stwu r1,-176(r1)
3895: 	ea = -176 + ctx.r1.u32;
3896: 	REX_STORE_U32(ea, ctx.r1.u32);
3897: 	ctx.r1.u32 = ea;
3898: 	// lwz r11,320(r4)
3899: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 320);
3900: 	// mr r25,r3
3901: 	ctx.r25.u64 = ctx.r3.u64;
3902: 	// mr r30,r4
3903: 	ctx.r30.u64 = ctx.r4.u64;
3904: 	// clrlwi. r11,r11,31
3905: 	ctx.r11.u64 = ctx.r11.u32 & 0x1;
3906: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3907: 	// bne 0x826317c0
3908: 	if (!ctx.cr0.eq) goto loc_826317C0;
3909: 	// lwz r10,316(r4)
3910: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 316);
3911: 	// cmplwi cr6,r10,0
3912: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
3913: 	// beq cr6,0x826317c0
3914: 	if (ctx.cr6.eq) goto loc_826317C0;
3915: 	// lwz r11,8(r3)
3916: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 8);
3917: 	// li r9,7
3918: 	ctx.r9.s64 = 7;
3919: 	// li r8,24
3920: 	ctx.r8.s64 = 24;
3921: 	// li r27,0
3922: 	ctx.r27.s64 = 0;
3923: 	// cmplwi r10,0
3924: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
3925: 	// sth r9,0(r11)
3926: 	REX_STORE_U16(ctx.r11.u32 + 0, ctx.r9.u16);
3927: 	// sth r8,2(r11)
3928: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r8.u16);
3929: 	// beq 0x826315e4
3930: 	if (ctx.cr0.eq) goto loc_826315E4;
3931: 	// li r7,4
3932: 	ctx.r7.s64 = 4;
3933: 	// addi r9,r10,-4
3934: 	ctx.r9.s64 = ctx.r10.s64 + -4;
3935: 	// mr r8,r11
3936: 	ctx.r8.u64 = ctx.r11.u64;
3937: 	// mtctr r7
3938: 	ctx.ctr.u64 = ctx.r7.u64;
3939: loc_826315CC:
3940: 	// lwzu r7,4(r9)
3941: 	ea = 4 + ctx.r9.u32;
3942: 	ctx.r7.u64 = REX_LOAD_U32(ea);
3943: 	ctx.r9.u32 = ea;
3944: 	// stwu r7,4(r8)
3945: 	ea = 4 + ctx.r8.u32;
3946: 	REX_STORE_U32(ea, ctx.r7.u32);
3947: 	ctx.r8.u32 = ea;
3948: 	// bdnz 0x826315cc
3949: 	--ctx.ctr.u64;
3950: 	if (ctx.ctr.u32 != 0) goto loc_826315CC;
3951: 	// lwz r10,16(r10)
3952: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 16);
3953: 	// stw r10,20(r11)
3954: 	REX_STORE_U32(ctx.r11.u32 + 20, ctx.r10.u32);
3955: 	// b 0x826315fc
3956: 	goto loc_826315FC;
3957: loc_826315E4:
3958: 	// stw r27,4(r11)
3959: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r27.u32);
3960: 	// addi r10,r11,4
3961: 	ctx.r10.s64 = ctx.r11.s64 + 4;
3962: 	// stw r27,8(r11)
3963: 	REX_STORE_U32(ctx.r11.u32 + 8, ctx.r27.u32);
3964: 	// stw r27,12(r11)
3965: 	REX_STORE_U32(ctx.r11.u32 + 12, ctx.r27.u32);
3966: 	// stw r27,16(r11)
3967: 	REX_STORE_U32(ctx.r11.u32 + 16, ctx.r27.u32);
3968: 	// stw r27,20(r11)
3969: 	REX_STORE_U32(ctx.r11.u32 + 20, ctx.r27.u32);
3970: loc_826315FC:
3971: 	// lwz r10,0(r11)
3972: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
3973: 	// clrlwi r10,r10,16
3974: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
3975: 	// add r11,r10,r11
3976: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
3977: 	// stw r11,8(r25)
3978: 	REX_STORE_U32(ctx.r25.u32 + 8, ctx.r11.u32);
3979: 	// lwz r10,320(r30)
3980: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 320);
3981: 	// rlwinm. r10,r10,0,30,30
3982: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x2;
3983: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
3984: 	// beq 0x82631678
3985: 	if (ctx.cr0.eq) goto loc_82631678;
3986: 	// lbz r10,23(r30)
3987: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r30.u32 + 23);
3988: 	// li r9,20
3989: 	ctx.r9.s64 = 20;
3990: 	// lbz r8,20(r30)
3991: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r30.u32 + 20);
3992: 	// lfs f0,24(r30)
3993: 	ctx.fpscr.disableFlushMode();
3994: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 24);
3995: 	ctx.f0.f64 = double(temp.f32);
3996: 	// rotlwi r10,r10,8
3997: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r10.u32, 8);
3998: 	// lbz r7,21(r30)
3999: 	ctx.r7.u64 = REX_LOAD_U8(ctx.r30.u32 + 21);
4000: 	// lbz r6,22(r30)
4001: 	ctx.r6.u64 = REX_LOAD_U8(ctx.r30.u32 + 22);
4002: 	// or r10,r10,r8
4003: 	ctx.r10.u64 = ctx.r10.u64 | ctx.r8.u64;
4004: 	// lwz r8,28(r30)
4005: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
4006: 	// lwz r5,16(r30)
4007: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 16);
4008: 	// stfs f0,12(r11)
4009: 	temp.f32 = float(ctx.f0.f64);
4010: 	REX_STORE_U32(ctx.r11.u32 + 12, temp.u32);
4011: 	// rlwinm r10,r10,8,0,23
4012: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 8) & 0xFFFFFF00;
4013: 	// sth r9,2(r11)
4014: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r9.u16);
4015: 	// sth r27,0(r11)
4016: 	REX_STORE_U16(ctx.r11.u32 + 0, ctx.r27.u16);
4017: 	// or r9,r10,r7
4018: 	ctx.r9.u64 = ctx.r10.u64 | ctx.r7.u64;
4019: 	// lwz r10,0(r11)
4020: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
4021: 	// clrlwi r10,r10,16
4022: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
4023: 	// stw r8,16(r11)
4024: 	REX_STORE_U32(ctx.r11.u32 + 16, ctx.r8.u32);
4025: 	// rlwinm r9,r9,8,0,23
4026: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 8) & 0xFFFFFF00;
4027: 	// stw r5,4(r11)
4028: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r5.u32);
4029: 	// add r10,r10,r11
4030: 	ctx.r10.u64 = ctx.r10.u64 + ctx.r11.u64;
4031: 	// or r9,r9,r6
4032: 	ctx.r9.u64 = ctx.r9.u64 | ctx.r6.u64;
4033: 	// stw r9,8(r11)
4034: 	REX_STORE_U32(ctx.r11.u32 + 8, ctx.r9.u32);
4035: 	// stw r10,8(r25)
4036: 	REX_STORE_U32(ctx.r25.u32 + 8, ctx.r10.u32);
4037: loc_82631678:
4038: 	// lwz r31,4(r30)
4039: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
4040: 	// lwz r11,8(r30)
4041: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
4042: 	// cmplw cr6,r31,r11
4043: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r11.u32, ctx.xer);
4044: 	// beq cr6,0x82631708
4045: 	if (ctx.cr6.eq) goto loc_82631708;
4046: 	// lis r29,-32110
4047: 	ctx.r29.s64 = -2104360960;
4048: loc_8263168C:
4049: 	// lwz r10,0(r31)
4050: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
4051: 	// subfic r11,r10,0
4052: 	ctx.xer.ca = ctx.r10.u32 <= 0;
4053: 	ctx.r11.u64 = static_cast<uint64_t>(0) - ctx.r10.u64;
4054: 	// addi r9,r10,4
4055: 	ctx.r9.s64 = ctx.r10.s64 + 4;
4056: 	// subfe r11,r11,r11
4057: 	temp.u8 = (~ctx.r11.u32 + ctx.r11.u32 < ~ctx.r11.u32) | (~ctx.r11.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
4058: 	ctx.r11.u64 = ~ctx.r11.u64 + ctx.r11.u64 + ctx.xer.ca;
4059: 	ctx.xer.ca = temp.u8;
4060: 	// and r11,r11,r9
4061: 	ctx.r11.u64 = ctx.r11.u64 & ctx.r9.u64;
4062: 	// lwz r11,28(r11)
4063: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
4064: 	// clrlwi. r11,r11,31
4065: 	ctx.r11.u64 = ctx.r11.u32 & 0x1;
4066: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
4067: 	// bne 0x826316ec
4068: 	if (!ctx.cr0.eq) goto loc_826316EC;
4069: 	// lwz r11,8(r25)
4070: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 8);
4071: 	// li r9,78
4072: 	ctx.r9.s64 = 78;
4073: 	// li r8,12
4074: 	ctx.r8.s64 = 12;
4075: 	// stw r10,84(r1)
4076: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r10.u32);
4077: 	// stw r30,88(r1)
4078: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r30.u32);
4079: 	// addi r3,r1,80
4080: 	ctx.r3.s64 = ctx.r1.s64 + 80;
4081: 	// sth r9,0(r11)
4082: 	REX_STORE_U16(ctx.r11.u32 + 0, ctx.r9.u16);
4083: 	// sth r8,2(r11)
4084: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r8.u16);
4085: 	// lwz r10,0(r11)
4086: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
4087: 	// clrlwi r10,r10,16
4088: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
4089: 	// add r10,r10,r11
4090: 	ctx.r10.u64 = ctx.r10.u64 + ctx.r11.u64;
4091: 	// stw r27,4(r11)
4092: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r27.u32);
4093: 	// stw r27,8(r11)
4094: 	REX_STORE_U32(ctx.r11.u32 + 8, ctx.r27.u32);
4095: 	// stw r11,80(r1)
4096: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
4097: 	// stw r10,8(r25)
4098: 	REX_STORE_U32(ctx.r25.u32 + 8, ctx.r10.u32);
4099: 	// bl 0x82631bf8
4100: 	ctx.lr = 0x826316EC;
4101: 	sub_82631BF8(ctx, base);
4102: loc_826316EC:
4103: 	// lwz r11,-8464(r29)
4104: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -8464);
4105: 	// addi r31,r31,8
4106: 	ctx.r31.s64 = ctx.r31.s64 + 8;
4107: 	// lwz r10,8(r30)
4108: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
4109: 	// addi r11,r11,1
4110: 	ctx.r11.s64 = ctx.r11.s64 + 1;
4111: 	// cmplw cr6,r31,r10
4112: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r10.u32, ctx.xer);
4113: 	// stw r11,-8464(r29)
4114: 	REX_STORE_U32(ctx.r29.u32 + -8464, ctx.r11.u32);
4115: 	// bne cr6,0x8263168c
4116: 	if (!ctx.cr6.eq) goto loc_8263168C;
4117: loc_82631708:
4118: 	// addi r31,r30,32
4119: 	ctx.r31.s64 = ctx.r30.s64 + 32;
4120: 	// mr r28,r27
4121: 	ctx.r28.u64 = ctx.r27.u64;
4122: 	// addi r29,r1,80
4123: 	ctx.r29.s64 = ctx.r1.s64 + 80;
4124: 	// li r26,1
4125: 	ctx.r26.s64 = 1;
4126: loc_82631718:
4127: 	// slw r11,r26,r28
4128: 	ctx.r11.u64 = ctx.r28.u8 & 0x20 ? 0 : (ctx.r26.u32 << (ctx.r28.u8 & 0x3F));
4129: 	// lwz r10,320(r30)
4130: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 320);
4131: 	// li r9,2
4132: 	ctx.r9.s64 = 2;
4133: 	// stw r27,80(r1)
4134: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r27.u32);
4135: 	// rlwinm r11,r11,2,0,29
4136: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
4137: 	// stw r26,84(r1)
4138: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r26.u32);
4139: 	// stw r9,88(r1)
4140: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r9.u32);
4141: 	// li r9,4
4142: 	ctx.r9.s64 = 4;
4143: 	// and. r11,r11,r10
4144: 	ctx.r11.u64 = ctx.r11.u64 & ctx.r10.u64;
4145: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
4146: 	// li r10,3
4147: 	ctx.r10.s64 = 3;
4148: 	// stw r9,96(r1)
4149: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r9.u32);
4150: 	// stw r10,92(r1)
4151: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r10.u32);
4152: 	// beq 0x8263179c
4153: 	if (ctx.cr0.eq) goto loc_8263179C;
4154: 	// lwz r11,52(r31)
4155: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 52);
4156: 	// mr r5,r27
4157: 	ctx.r5.u64 = ctx.r27.u64;
4158: 	// clrlwi. r10,r11,31
4159: 	ctx.r10.u64 = ctx.r11.u32 & 0x1;
4160: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
4161: 	// beq 0x82631760
4162: 	if (ctx.cr0.eq) goto loc_82631760;
4163: 	// mr r5,r31
4164: 	ctx.r5.u64 = ctx.r31.u64;
4165: loc_82631760:
4166: 	// rlwinm. r10,r11,0,30,30
4167: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x2;
4168: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
4169: 	// mr r7,r27
4170: 	ctx.r7.u64 = ctx.r27.u64;
4171: 	// beq 0x82631770
4172: 	if (ctx.cr0.eq) goto loc_82631770;
4173: 	// addi r7,r31,16
4174: 	ctx.r7.s64 = ctx.r31.s64 + 16;
4175: loc_82631770:
4176: 	// rlwinm. r9,r11,0,29,29
4177: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x4;
4178: 	ctx.cr0.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
4179: 	// mr r10,r27
4180: 	ctx.r10.u64 = ctx.r27.u64;
4181: 	// beq 0x82631780
4182: 	if (ctx.cr0.eq) goto loc_82631780;
4183: 	// addi r10,r31,24
4184: 	ctx.r10.s64 = ctx.r31.s64 + 24;
4185: loc_82631780:
4186: 	// lwz r6,0(r29)
4187: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
4188: 	// mr r3,r25
4189: 	ctx.r3.u64 = ctx.r25.u64;
4190: 	// lwz r9,48(r31)
4191: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 48);
4192: 	// or r4,r6,r11
4193: 	ctx.r4.u64 = ctx.r6.u64 | ctx.r11.u64;
4194: 	// lwz r8,44(r31)
4195: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
4196: 	// lwz r6,40(r31)
4197: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 40);
4198: 	// bl 0x82470d48
4199: 	ctx.lr = 0x8263179C;
4200: 	sub_82470D48(ctx, base);
4201: loc_8263179C:
4202: 	// addi r28,r28,1
4203: 	ctx.r28.s64 = ctx.r28.s64 + 1;
4204: 	// addi r29,r29,4
4205: 	ctx.r29.s64 = ctx.r29.s64 + 4;
4206: 	// addi r31,r31,56
4207: 	ctx.r31.s64 = ctx.r31.s64 + 56;
4208: 	// cmpwi cr6,r28,5
4209: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, 5, ctx.xer);
4210: 	// blt cr6,0x82631718
4211: 	if (ctx.cr6.lt) goto loc_82631718;
4212: 	// lis r10,-32110
4213: 	ctx.r10.s64 = -2104360960;
4214: 	// lwz r11,-8468(r10)
4215: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + -8468);
4216: 	// addi r11,r11,1
4217: 	ctx.r11.s64 = ctx.r11.s64 + 1;
4218: 	// stw r11,-8468(r10)
4219: 	REX_STORE_U32(ctx.r10.u32 + -8468, ctx.r11.u32);
4220: loc_826317C0:
4221: 	// addi r1,r1,176
4222: 	ctx.r1.s64 = ctx.r1.s64 + 176;
4223: 	// b 0x827566fc
4224: 	__restgprlr_25(ctx, base);
4225: 	return;
4226: }

````````
