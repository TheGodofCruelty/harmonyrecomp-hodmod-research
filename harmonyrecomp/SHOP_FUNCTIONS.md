# Shop and item-accessor static traces

Partial historical reference, 2026-11-29. These six reports record the early 2026-11-28 price/accessor investigation; later research may correct or supersede hypotheses. Guest addresses, host addresses, and file offsets are distinct. This is static generated-code evidence, not a runtime trace or proof of table identity, pointer provenance, shop behavior, or a gameplay formula. See the research journal and remaining reports for subsequent findings.

## Scope and interpretation

- The initial report scans original PPC comments in 66 generated default-module source files. It reports 715 heuristic candidates and displays at most the 100 highest-ranked; register reuse and addressing patterns can cause false positives or misses. A search result is not proof of price or shop code.
- The context and follow-up reports contain candidate definitions and direct-caller contexts, including `sub_823C9ED8`, `sub_823C9448`, and `sub_823C8BE8`. Direct-call searches do not establish indirect calls or executed runtime paths.
- The alignment search identifies candidate 78-byte table-access patterns. Stride or offset resemblance alone does not establish which table was accessed or what an individual field means. Consult later evidence rather than assuming each early candidate is a price accessor.
- Four related shop-filter, shop-side, armor-enumeration and descriptor reports are transcribed in [Shop filters and armor eligibility](SHOP_FILTERS.md). The price-getter caller and buy-filter/table reports, along with three earlier searches and samples, are transcribed in [Shop investigation follow-up](SHOP_FOLLOWUP.md). Other related reports remain separate; retain the independently verified archive and source evidence.

## Transcript provenance

The complete project-exported text of each report follows. The export SHA-256 identifies the bytes supplied by project storage, not necessarily the user's original local file. The transcript normalizes CRLF and CR line endings to LF and retains any Unicode BOM as text; the normalized UTF-8 SHA-256 is also recorded. Files and timestamps in reports describe historical observations, not write instructions. Markdown does not preserve source project revision history or original line endings; retain the independently verified local archive, source scripts, generated sources, and other evidence.

## price-code-candidates-20261128-175304.txt

Historical project path: `harmonyrecomp/research/price-code-candidates-20261128-175304.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `5dd31271473bd065f9b58eebb8cc8b5eda9eb984faac86487e71b3dfd2f48879`  
Normalized transcript SHA-256: `340b4b4958a3b27298a87d28bf099ae04186933f64815846ac6898c834aeae4e`

<!-- BEGIN TRANSCRIPT: price-code-candidates-20261128-175304.txt -->
````text
﻿Read-only generated code heuristic search
A price-offset load is only a lead, not proof of armor or shop code.
Search covers immediate decimal load offsets in original PPC comments only.
Register reuse can produce false positives; adjusted addresses, different offsets,
registers and separate functions can produce false negatives.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Files: 66; functions: 34306; candidates: 715
Showing at most 100 candidates ranked by a simple same-base-offset heuristic.

sub_827AFE38 harmonyrecomp_recomp.53.cpp:55045 score=8 stride78=False
  line 55173: // lwz r11,76(r11)
  line 55503: // lwz r11,20(r11)
  line 55578: // lwz r11,64(r11)
  line 55668: // lhz r11,58(r11)
  line 55683: // lhz r11,60(r11)
  line 55728: // lwz r11,68(r11)
  line 55743: // lwz r11,72(r11)

sub_82873FD8 harmonyrecomp_recomp.61.cpp:17904 score=8 stride78=False
  line 17994: // lhz r8,76(r31)
  line 18323: // lwz r7,20(r8)
  line 18496: // lwz r7,20(r8)
  line 19244: // lhz r8,62(r31)
  line 19250: // lhz r7,64(r31)
  line 19258: // lhz r3,68(r31)
  line 19673: // lhz r10,70(r31)
  line 19675: // lhz r9,72(r31)
  line 20432: // lhz r10,62(r31)
  line 20436: // lhz r9,64(r31)
  line 20440: // lhz r5,68(r31)
  line 21147: // lwz r11,20(r30)
  line 21790: // lwz r10,20(r11)
  line 21873: // lwz r4,20(r5)
  line 22503: // lhz r9,62(r31)
  line 22509: // lhz r7,64(r31)
  line 22517: // lhz r3,68(r31)
  line 22549: // lwz r10,20(r11)
  line 22725: // lwz r10,20(r11)
  line 23151: // lhz r10,70(r31)
  line 23153: // lhz r9,72(r31)
  line 23847: // lhz r10,62(r31)
  line 23851: // lhz r9,64(r31)
  line 23855: // lhz r5,68(r31)
  line 24846: // lwz r10,20(r11)
  line 24906: // lwz r9,20(r10)
  line 25759: // lwz r10,20(r11)
  line 26577: // lhz r9,64(r11)
  line 26648: // lhz r8,64(r11)
  line 26730: // lhz r3,64(r11)
  ... additional loads omitted

sub_822260E8 harmonyrecomp_recomp.0.cpp:14828 score=7 stride78=False
  line 14864: // lwz r11,64(r31)
  line 14870: // lwz r10,60(r31)
  line 14899: // lwz r10,60(r31)
  line 15033: // lwz r11,76(r31)
  line 15041: // lwz r11,72(r31)
  line 15114: // lwz r11,72(r31)

sub_823CC0B0 harmonyrecomp_recomp.16.cpp:24606 score=7 stride78=False
  line 25211: // lbz r10,76(r30)
  line 25300: // lwz r11,20(r11)
  line 25354: // lwz r11,64(r31)
  line 25834: // lwz r10,68(r31)
  line 25840: // lwz r10,68(r31)
  line 25848: // lwz r10,72(r31)
  line 25854: // lwz r10,68(r31)
  line 25870: // lwz r10,68(r31)
  line 25878: // lwz r10,76(r31)
  line 25884: // lwz r10,68(r31)
  line 25951: // lwz r11,60(r31)
  line 25966: // lwz r11,60(r31)
  line 25979: // lwz r11,60(r31)
  line 26075: // lwz r10,60(r31)

sub_823F9D80 harmonyrecomp_recomp.17.cpp:67521 score=7 stride78=False
  line 67561: // lwz r3,60(r31)
  line 67621: // lwz r3,60(r31)
  line 67649: // lwz r3,60(r31)
  line 67680: // lwz r3,60(r31)
  line 67704: // lwz r3,60(r31)
  line 67729: // lwz r3,60(r31)
  line 67758: // lwz r3,60(r31)
  line 67786: // lwz r3,60(r31)
  line 67813: // lwz r3,64(r31)
  line 67846: // lwz r3,68(r31)
  line 67978: // lwz r3,76(r31)
  line 68011: // lwz r11,72(r31)
  line 68017: // lwz r3,72(r31)

sub_824083E8 harmonyrecomp_recomp.18.cpp:27030 score=7 stride78=False
  line 27098: // lwz r10,60(r27)
  line 27417: // lwz r11,64(r27)
  line 27424: // lwz r11,68(r27)
  line 27428: // lwz r11,72(r27)
  line 27485: // lwz r3,72(r27)
  line 27513: // lwz r3,76(r27)

sub_8240EE00 harmonyrecomp_recomp.18.cpp:43281 score=7 stride78=False
  line 43362: // lwz r11,76(r31)
  line 43388: // lwz r11,76(r31)
  line 43400: // lwz r10,60(r31)
  line 43402: // lwz r11,68(r31)
  line 43408: // lwz r10,64(r31)
  line 43410: // lwz r11,72(r31)
  line 43416: // lwz r11,68(r31)
  line 43420: // lwz r11,72(r31)
  line 43540: // lwz r11,76(r31)
  line 43647: // lwz r11,76(r31)

sub_82471B10 harmonyrecomp_recomp.21.cpp:63025 score=7 stride78=False
  line 64163: // lwz r4,60(r28)
  line 64174: // lwz r4,64(r28)
  line 64185: // lwz r4,68(r28)
  line 64196: // lwz r4,72(r28)
  line 64207: // lwz r4,76(r28)

sub_825D7740 harmonyrecomp_recomp.35.cpp:59955 score=7 stride78=False
  line 60011: // lwz r4,60(r31)
  line 60080: // lwz r4,60(r31)
  line 60108: // lwz r11,64(r31)
  line 60127: // lwz r3,64(r31)
  line 60133: // lwz r10,20(r11)
  line 60144: // lwz r3,64(r31)
  line 60163: // lwz r3,64(r31)
  line 60193: // lwz r3,64(r31)
  line 60237: // lwz r11,60(r31)
  line 60239: // lwz r30,72(r31)
  line 60254: // lhz r4,76(r31)

sub_825F28B8 harmonyrecomp_recomp.36.cpp:51070 score=7 stride78=False
  line 51143: // lwz r30,60(r31)
  line 51794: // lwz r9,64(r31)
  line 51821: // lwz r7,20(r11)
  line 51939: // lwz r11,64(r31)
  line 51950: // lwz r11,64(r31)
  line 51996: // lwz r11,64(r31)
  line 52004: // lwz r11,64(r31)
  line 52110: // lwz r11,64(r31)
  line 52118: // lwz r11,64(r31)
  line 52496: // lwz r28,64(r31)
  line 52529: // lwz r11,64(r31)
  line 52757: // lwz r10,76(r31)
  line 52786: // lwz r8,76(r31)
  line 53196: // lwz r30,60(r31)
  line 53203: // lwz r8,76(r31)
  line 53232: // lwz r7,76(r31)
  line 53313: // lwz r7,76(r31)
  line 53392: // lwz r11,72(r31)
  line 53411: // lwz r9,72(r31)
  line 53428: // lwz r9,64(r31)
  line 53627: // lwz r11,72(r31)
  line 53646: // lwz r9,72(r31)
  line 53663: // lwz r9,68(r31)
  line 53680: // lwz r10,68(r31)
  line 53704: // lwz r11,68(r31)
  line 53738: // lwz r10,64(r31)
  line 53747: // lwz r10,64(r31)
  line 53785: // lwz r11,64(r31)
  line 53800: // lwz r11,64(r31)
  line 53843: // lwz r11,20(r16)
  ... additional loads omitted

sub_826306A8 harmonyrecomp_recomp.39.cpp:1597 score=7 stride78=False
  line 1701: // lwz r10,60(r11)
  line 1721: // lwz r10,68(r11)
  line 1727: // lwz r9,64(r11)
  line 1741: // lwz r10,76(r11)
  line 1747: // lwz r9,72(r11)

sub_8266E978 harmonyrecomp_recomp.41.cpp:10858 score=7 stride78=False
  line 10885: // lwz r11,20(r3)
  line 10942: // lwz r11,60(r3)
  line 10956: // lwz r11,64(r3)
  line 10970: // lwz r11,68(r3)
  line 10984: // lwz r11,72(r3)
  line 10998: // lwz r11,76(r3)

sub_826886E8 harmonyrecomp_recomp.42.cpp:2105 score=7 stride78=False
  line 2291: // lwz r11,76(r29)
  line 3171: // lwz r9,72(r29)
  line 3723: // lwz r4,68(r29)
  line 3749: // lwz r10,68(r29)
  line 3775: // lwz r7,68(r29)
  line 3801: // lwz r4,68(r29)
  line 3827: // lwz r10,64(r29)
  line 3907: // lwz r5,60(r29)

sub_8269A9B8 harmonyrecomp_recomp.42.cpp:44743 score=7 stride78=False
  line 44886: // lwz r11,60(r27)
  line 44892: // lwz r11,64(r27)
  line 45177: // lwz r11,68(r31)
  line 45198: // lwz r11,72(r31)
  line 45204: // lwz r11,76(r31)
  line 45237: // lwz r11,60(r31)
  line 45274: // lwz r11,64(r31)

sub_8274A488 harmonyrecomp_recomp.49.cpp:18620 score=7 stride78=False
  line 18650: // lwz r11,60(r5)
  line 18665: // lwz r11,64(r5)
  line 18681: // lwz r11,68(r5)
  line 18694: // lwz r11,72(r5)
  line 18713: // lwz r10,76(r5)

sub_8274D1B0 harmonyrecomp_recomp.49.cpp:25450 score=7 stride78=False
  line 26832: // lwz r24,20(r1)
  line 27078: // lwz r9,76(r1)
  line 27101: // lwz r6,64(r1)
  line 27226: // lwz r3,20(r1)
  line 27325: // lwz r4,68(r1)
  line 27433: // lwz r9,68(r1)
  line 27551: // lwz r24,20(r1)
  line 27562: // lwz r26,20(r1)
  line 27571: // lwz r23,60(r1)
  line 27601: // lwz r19,72(r1)
  line 27653: // lwz r18,76(r1)
  line 27683: // lwz r16,64(r1)
  line 27699: // lwz r15,72(r1)
  line 27741: // lwz r15,60(r1)
  line 27761: // lwz r15,20(r1)

sub_8276BDB0 harmonyrecomp_recomp.51.cpp:24081 score=7 stride78=False
  line 24097: // lwz r10,72(r11)
  line 24099: // lwz r9,68(r11)
  line 24101: // lwz r8,60(r11)
  line 24105: // lwz r7,64(r11)
  line 24126: // lwz r9,72(r10)
  line 24128: // lwz r6,68(r10)
  line 24130: // lwz r5,64(r10)
  line 24134: // lwz r10,60(r10)
  line 24191: // lwz r31,76(r11)
  line 24197: // lwz r4,64(r6)
  line 24203: // lwz r27,76(r6)
  line 24205: // lwz r24,60(r6)

sub_8277B340 harmonyrecomp_recomp.52.cpp:1317 score=7 stride78=False
  line 1453: // lwz r9,68(r31)
  line 1457: // lwz r8,60(r31)
  line 1461: // lwz r9,72(r31)
  line 1473: // lwz r9,64(r31)
  line 1499: // lwz r8,76(r31)
  line 1557: // lwz r11,64(r30)

sub_827A5F58 harmonyrecomp_recomp.53.cpp:31185 score=7 stride78=False
  line 31466: // lwz r11,64(r3)
  line 31477: // lwz r11,68(r3)
  line 31510: // lwz r11,72(r3)
  line 31532: // lwz r11,60(r3)
  line 31543: // lwz r11,76(r3)

sub_827BA718 harmonyrecomp_recomp.54.cpp:5272 score=7 stride78=False
  line 5307: // lwz r3,76(r31)
  line 5309: // lwz r20,68(r31)
  line 5311: // lwz r24,72(r31)
  line 5403: // lwz r11,68(r31)
  line 5409: // lwz r3,60(r31)
  line 5422: // lwz r3,60(r31)
  line 5447: // lwz r10,68(r31)
  line 5494: // lwz r11,72(r31)
  line 5500: // lwz r3,60(r31)
  line 5525: // lwz r11,20(r31)
  line 5536: // lwz r11,20(r31)
  line 5560: // lwz r3,60(r31)
  line 5636: // lwz r11,68(r31)
  line 5655: // lwz r11,64(r31)
  line 5661: // lwz r3,60(r31)
  line 5682: // lwz r3,60(r31)
  line 5692: // lwz r11,76(r11)

sub_823E6340 harmonyrecomp_recomp.17.cpp:20413 score=6 stride78=False
  line 20484: // lwz r11,64(r31)
  line 20517: // lwz r11,68(r31)
  line 20544: // lwz r11,72(r31)
  line 20559: // lwz r11,76(r31)
  line 21187: // lwz r11,72(r31)
  line 21235: // lwz r11,76(r31)

sub_82410388 harmonyrecomp_recomp.18.cpp:46581 score=6 stride78=False
  line 46687: // lwz r11,20(r11)
  line 46723: // lwz r11,76(r28)
  line 46751: // lwz r11,76(r28)
  line 46762: // lwz r9,76(r28)
  line 46817: // lwz r10,60(r28)
  line 46823: // lwz r11,68(r28)
  line 46831: // lwz r10,72(r28)
  line 46975: // lwz r11,76(r28)
  line 47032: // lwz r10,76(r28)
  line 47124: // lwz r10,60(r28)
  line 47130: // lwz r11,68(r28)
  line 47138: // lwz r10,72(r28)

sub_824626F0 harmonyrecomp_recomp.21.cpp:24945 score=6 stride78=False
  line 25284: // lwz r11,60(r11)
  line 25641: // lhz r4,20(r30)
  line 26292: // lwz r11,60(r11)
  line 26479: // lwz r11,72(r11)
  line 26510: // lwz r11,76(r11)
  line 26523: // lwz r11,72(r11)
  line 26697: // lbz r27,68(r30)
  line 26755: // lbz r11,72(r30)
  line 26773: // lbz r11,70(r30)
  line 27013: // lwz r11,64(r30)
  line 27458: // lwz r11,72(r11)
  line 27473: // lwz r11,76(r11)
  line 27488: // lwz r11,60(r11)

sub_82479998 harmonyrecomp_recomp.22.cpp:13759 score=6 stride78=False
  line 13958: // lwz r11,68(r21)
  line 13960: // lwz r10,64(r21)
  line 13998: // lwz r11,68(r21)
  line 15059: // lbz r11,72(r11)
  line 16327: // lwz r11,76(r11)
  line 16453: // lwz r9,20(r31)
  line 16892: // lwz r31,76(r11)
  line 17031: // lwz r11,68(r30)
  line 17200: // lwz r11,68(r31)
  line 17261: // lwz r11,68(r31)
  line 17319: // lwz r11,68(r30)
  line 17641: // lbz r11,64(r11)
  line 18572: // lwz r11,20(r11)
  line 18610: // lwz r11,20(r11)

sub_825D7078 harmonyrecomp_recomp.35.cpp:58933 score=6 stride78=False
  line 58945: // lwz r11,60(r3)
  line 58962: // lwz r3,60(r31)
  line 58999: // lwz r11,60(r31)
  line 59040: // lhz r11,76(r31)
  line 59063: // lwz r3,72(r31)
  line 59086: // lwz r3,72(r31)

sub_825EE500 harmonyrecomp_recomp.36.cpp:40354 score=6 stride78=False
  line 40623: // lwz r3,72(r4)
  line 40655: // lwz r11,60(r4)
  line 40701: // lwz r3,76(r4)
  line 40810: // lwz r11,68(r4)
  line 40835: // lwz r11,60(r4)
  line 40846: // lwz r11,60(r4)
  line 40852: // lwz r3,76(r4)
  line 40898: // lwz r5,60(r4)
  line 40939: // lwz r11,68(r4)
  line 40974: // lwz r11,60(r4)
  line 40999: // lwz r3,76(r4)

sub_8261D758 harmonyrecomp_recomp.38.cpp:19434 score=6 stride78=False
  line 19454: // lwz r28,20(r30)
  line 19456: // lwz r31,64(r4)
  line 19516: // lwz r7,64(r31)
  line 19520: // lwz r7,68(r31)
  line 19524: // lwz r7,72(r31)
  line 19528: // lwz r7,76(r31)
  line 19556: // lwz r7,64(r31)
  line 19560: // lwz r7,68(r31)
  line 19564: // lwz r7,72(r31)
  line 19568: // lwz r7,76(r31)

sub_826728C0 harmonyrecomp_recomp.41.cpp:20302 score=6 stride78=False
  line 20611: // lwz r11,60(r31)
  line 20647: // lwz r11,60(r31)
  line 20799: // lwz r10,72(r31)
  line 21121: // lwz r11,60(r31)
  line 21174: // lwz r11,60(r31)
  line 21241: // lwz r9,76(r31)
  line 21256: // lwz r11,60(r31)
  line 21382: // lwz r9,60(r31)
  line 21454: // lwz r11,60(r31)

sub_826B4AB8 harmonyrecomp_recomp.43.cpp:34720 score=6 stride78=False
  line 35027: // lwz r6,20(r9)
  line 35114: // lwz r4,68(r11)
  line 35162: // lwz r4,72(r11)
  line 35246: // lwz r6,20(r3)
  line 35348: // lwz r11,20(r9)
  line 35383: // lwz r11,20(r9)
  line 35474: // lhz r10,64(r31)
  line 35547: // lwz r10,20(r9)
  line 35589: // lwz r10,20(r11)
  line 35640: // lwz r5,20(r9)
  line 35788: // lwz r9,76(r10)
  line 35804: // lwz r9,60(r11)
  line 35836: // lwz r10,20(r11)
  line 35945: // lwz r10,76(r11)
  line 36043: // lwz r11,20(r8)
  line 36068: // lwz r8,20(r10)
  line 36115: // lwz r4,20(r9)
  line 36156: // lwz r9,76(r10)
  line 36172: // lwz r9,60(r11)
  line 36204: // lwz r10,20(r11)
  line 36293: // lwz r9,20(r11)
  line 36331: // lwz r9,20(r10)
  line 36448: // lwz r5,20(r7)
  line 36497: // lwz r7,20(r3)
  line 36600: // lwz r10,76(r11)
  line 36607: // lhz r11,64(r31)
  line 36637: // lwz r6,20(r8)
  line 36692: // lwz r10,76(r11)
  line 36706: // lwz r10,60(r11)
  line 36736: // lwz r10,20(r11)
  ... additional loads omitted

sub_82731970 harmonyrecomp_recomp.48.cpp:18105 score=6 stride78=False
  line 18113: // lwz r11,20(r1)
  line 18121: // lwz r8,20(r1)
  line 18133: // lwz r3,20(r1)
  line 18151: // lwz r6,20(r1)
  line 18161: // lwz r11,20(r1)
  line 18171: // lwz r7,20(r1)
  line 18229: // lwz r3,20(r1)
  line 18243: // lwz r6,20(r1)
  line 18245: // lwz r5,72(r6)
  line 18251: // lwz r4,20(r1)
  line 18253: // lwz r3,76(r4)
  line 18259: // lwz r11,20(r1)
  line 18267: // lwz r9,20(r1)
  line 18273: // lwz r7,20(r1)
  line 18282: // lwz r5,20(r1)
  line 18284: // lwz r4,20(r1)
  line 18292: // lwz r9,64(r5)
  line 18298: // lwz r7,20(r1)
  line 18440: // lwz r10,20(r1)
  line 18572: // lwz r10,20(r1)
  line 18584: // lwz r4,20(r1)
  line 18604: // lwz r4,20(r1)
  line 18606: // lwz r3,72(r4)
  line 18612: // lwz r11,20(r1)
  line 18614: // lwz r10,76(r11)
  line 18620: // lwz r9,20(r1)
  line 18628: // lwz r7,20(r1)
  line 18634: // lwz r5,20(r1)
  line 18643: // lwz r3,20(r1)
  line 18645: // lwz r11,20(r1)
  ... additional loads omitted

sub_827322E8 harmonyrecomp_recomp.48.cpp:19374 score=6 stride78=False
  line 19382: // lwz r11,20(r1)
  line 19390: // lwz r8,20(r1)
  line 19402: // lwz r3,20(r1)
  line 19424: // lwz r4,20(r1)
  line 19446: // lwz r5,20(r1)
  line 19448: // lwz r4,20(r1)
  line 19468: // lwz r4,20(r1)
  line 19488: // lwz r4,20(r1)
  line 19498: // lwz r9,20(r1)
  line 19508: // lwz r5,20(r1)
  line 19518: // lwz r10,20(r1)
  line 19528: // lwz r6,20(r1)
  line 19530: // lwz r5,64(r6)
  line 19605: // lwz r11,20(r1)
  line 19607: // lwz r10,72(r11)
  line 19613: // lwz r9,20(r1)
  line 19615: // lwz r8,76(r9)
  line 19621: // lwz r7,20(r1)
  line 19627: // lwz r5,20(r1)
  line 19636: // lwz r3,20(r1)
  line 19638: // lwz r11,20(r1)
  line 19652: // lwz r5,20(r1)
  line 19659: // lwz r3,20(r1)
  line 19661: // lwz r11,64(r3)
  line 19665: // lwz r10,20(r1)
  line 19761: // lwz r8,20(r1)
  line 19763: // lwz r7,64(r8)
  line 19781: // lwz r3,20(r1)
  line 19866: // lwz r4,20(r1)
  line 19886: // lwz r6,20(r1)
  ... additional loads omitted

sub_82771E60 harmonyrecomp_recomp.51.cpp:40743 score=6 stride78=False
  line 40799: // lwz r11,64(r29)
  line 40840: // lwz r10,76(r29)
  line 40852: // lwz r9,72(r29)
  line 40860: // lwz r10,76(r29)
  line 40979: // lwz r8,68(r31)
  line 40983: // lwz r6,72(r31)
  line 40985: // lwz r9,64(r31)
  line 40993: // lwz r8,76(r31)
  line 41048: // lwz r10,68(r29)

sub_827B4958 harmonyrecomp_recomp.53.cpp:66233 score=6 stride78=False
  line 66279: // lhz r10,76(r30)
  line 66320: // lwz r11,64(r30)
  line 66390: // lwz r10,20(r11)
  line 66488: // lbz r11,72(r30)

sub_827B4C88 harmonyrecomp_recomp.53.cpp:66704 score=6 stride78=False
  line 66777: // lbz r11,72(r29)
  line 66809: // lhz r11,76(r29)
  line 66831: // lhz r11,76(r29)
  line 66857: // lhz r10,76(r27)
  line 66875: // lhz r11,76(r29)
  line 66885: // lwz r11,64(r29)

sub_827B8540 harmonyrecomp_recomp.54.cpp:145 score=6 stride78=False
  line 223: // lbz r11,72(r30)
  line 254: // lwz r10,60(r30)
  line 258: // lbz r10,72(r30)
  line 292: // lhz r11,76(r30)

sub_828C9C00 harmonyrecomp_recomp.65.cpp:52145 score=6 stride78=False
  line 52632: // lwz r9,20(r10)
  line 53215: // lhz r10,70(r18)
  line 53217: // lhz r9,72(r18)
  line 54360: // lhz r10,70(r18)
  line 54362: // lhz r9,72(r18)
  line 54757: // lwz r11,20(r31)
  line 55426: // lwz r10,20(r11)
  line 56275: // lwz r10,20(r11)
  line 57275: // lhz r7,64(r11)
  line 57346: // lhz r8,64(r11)
  line 57428: // lhz r4,64(r11)
  line 57709: // lwz r10,20(r11)
  line 57728: // lwz r31,20(r17)
  line 58000: // lwz r9,20(r10)
  line 58029: // lwz r30,20(r17)
  line 58236: // lhz r5,76(r18)

sub_82372AE8 harmonyrecomp_recomp.12.cpp:58276 score=5 stride78=False
  line 58353: // lwz r11,76(r28)
  line 58355: // lwz r10,72(r28)
  line 58366: // lwz r10,20(r31)
  line 58384: // lwz r10,20(r31)

sub_823CCB50 harmonyrecomp_recomp.16.cpp:26104 score=5 stride78=False
  line 26154: // lwz r3,76(r31)
  line 26166: // lwz r3,72(r31)
  line 26178: // lwz r3,68(r31)

sub_823F4090 harmonyrecomp_recomp.17.cpp:53626 score=5 stride78=False
  line 53697: // lwz r11,72(r31)
  line 53730: // lwz r11,76(r31)

sub_823F94C0 harmonyrecomp_recomp.17.cpp:66163 score=5 stride78=False
  line 66193: // lwz r3,76(r31)
  line 66205: // lwz r3,72(r31)

sub_823F9790 harmonyrecomp_recomp.17.cpp:66620 score=5 stride78=False
  line 66641: // lwz r11,76(r3)
  line 66726: // lwz r3,76(r31)
  line 67006: // lwz r10,72(r31)
  line 67112: // lwz r10,72(r31)
  line 67196: // lwz r11,72(r31)
  line 67289: // lwz r11,72(r31)

sub_823F9C58 harmonyrecomp_recomp.17.cpp:67339 score=5 stride78=False
  line 67379: // lwz r3,72(r31)
  line 67387: // lwz r3,76(r31)
  line 67419: // lwz r11,64(r10)

sub_82406478 harmonyrecomp_recomp.18.cpp:22282 score=5 stride78=False
  line 22541: // lwz r11,68(r31)
  line 22545: // lwz r11,72(r31)
  line 22549: // lwz r3,76(r31)

sub_824125F0 harmonyrecomp_recomp.18.cpp:51779 score=5 stride78=False
  line 52073: // lwz r11,72(r31)
  line 52081: // lwz r11,76(r31)

sub_82414180 harmonyrecomp_recomp.18.cpp:55898 score=5 stride78=False
  line 55919: // lwz r3,72(r31)
  line 55924: // lwz r3,76(r31)
  line 55964: // lwz r11,64(r10)

sub_82414780 harmonyrecomp_recomp.18.cpp:56811 score=5 stride78=False
  line 56835: // lwz r3,76(r28)
  line 56894: // lwz r3,72(r28)

sub_82415010 harmonyrecomp_recomp.18.cpp:58114 score=5 stride78=False
  line 58376: // lwz r8,20(r30)
  line 58400: // lwz r3,72(r31)
  line 58638: // lwz r10,76(r31)
  line 58644: // lwz r3,76(r31)

sub_8225C688 harmonyrecomp_recomp.2.cpp:11066 score=5 stride78=False
  line 11124: // lbz r5,72(r3)
  line 11209: // lwz r8,76(r3)

sub_8225C7D8 harmonyrecomp_recomp.2.cpp:11278 score=5 stride78=False
  line 11338: // lbz r5,72(r31)
  line 11427: // lwz r8,76(r31)

sub_8225CC08 harmonyrecomp_recomp.2.cpp:11963 score=5 stride78=False
  line 12019: // lbz r5,72(r3)
  line 12100: // lwz r8,76(r3)

sub_8225CD88 harmonyrecomp_recomp.2.cpp:12206 score=5 stride78=False
  line 12262: // lbz r5,72(r3)
  line 12345: // lwz r8,76(r3)

sub_82441518 harmonyrecomp_recomp.20.cpp:14171 score=5 stride78=False
  line 14211: // lwz r11,76(r11)
  line 14237: // lwz r11,72(r11)

sub_824470B8 harmonyrecomp_recomp.20.cpp:27932 score=5 stride78=False
  line 27998: // lbz r11,72(r11)
  line 28387: // lwz r11,76(r11)

sub_8245AD10 harmonyrecomp_recomp.21.cpp:6418 score=5 stride78=False
  line 6823: // lwz r11,72(r11)
  line 6851: // lwz r11,76(r11)

sub_8246F5C0 harmonyrecomp_recomp.21.cpp:57418 score=5 stride78=False
  line 57434: // lwz r11,64(r3)
  line 57438: // lwz r9,60(r3)
  line 57535: // lwz r11,72(r11)
  line 57723: // lwz r11,72(r31)
  line 57727: // lwz r11,76(r31)

sub_824802F8 harmonyrecomp_recomp.22.cpp:29684 score=5 stride78=False
  line 29791: // lwz r11,72(r28)
  line 30008: // lwz r11,20(r11)
  line 30312: // lwz r11,76(r28)

sub_8253F2B8 harmonyrecomp_recomp.30.cpp:4411 score=5 stride78=False
  line 4544: // lwz r11,72(r31)
  line 4629: // lwz r11,76(r31)

sub_82548688 harmonyrecomp_recomp.30.cpp:28118 score=5 stride78=False
  line 28142: // lwz r9,76(r3)
  line 28146: // lwz r10,72(r3)
  line 28266: // lwz r10,76(r29)

sub_825CA470 harmonyrecomp_recomp.35.cpp:28481 score=5 stride78=False
  line 28517: // lwz r10,20(r31)
  line 28550: // lwz r3,76(r29)
  line 28573: // lwz r9,20(r31)
  line 28639: // lwz r10,20(r31)
  line 28666: // lwz r10,20(r31)
  line 28702: // lwz r10,20(r31)
  line 29214: // lwz r10,72(r29)

sub_825D2880 harmonyrecomp_recomp.35.cpp:48281 score=5 stride78=False
  line 48297: // lwz r10,76(r11)
  line 48325: // lwz r10,72(r11)
  line 48345: // lwz r10,68(r11)
  line 48486: // lwz r10,20(r11)
  line 48498: // lwz r5,60(r9)

sub_825DF720 harmonyrecomp_recomp.36.cpp:5125 score=5 stride78=False
  line 5157: // lwz r9,20(r10)
  line 5189: // lwz r11,20(r30)
  line 5193: // lwz r28,72(r31)
  line 5197: // lhz r31,76(r31)

sub_825E6908 harmonyrecomp_recomp.36.cpp:22131 score=5 stride78=False
  line 22143: // lwz r11,60(r3)
  line 22185: // lwz r6,72(r31)
  line 22187: // lhz r4,76(r31)
  line 22207: // lwz r6,72(r31)
  line 22209: // lhz r4,76(r31)
  line 22229: // lwz r6,72(r31)
  line 22231: // lhz r4,76(r31)

sub_82607230 harmonyrecomp_recomp.37.cpp:27678 score=5 stride78=False
  line 27706: // lwz r11,72(r31)
  line 27725: // lwz r11,76(r31)

sub_8265A398 harmonyrecomp_recomp.40.cpp:33711 score=5 stride78=False
  line 33732: // lwz r9,76(r10)
  line 33738: // lwz r11,72(r10)
  line 33876: // lwz r11,72(r11)

sub_82669DF8 harmonyrecomp_recomp.40.cpp:70983 score=5 stride78=False
  line 71012: // lwz r11,72(r30)
  line 71061: // lwz r3,76(r30)
  line 71081: // lwz r3,76(r30)
  line 71093: // lwz r11,20(r11)

sub_8266A498 harmonyrecomp_recomp.41.cpp:392 score=5 stride78=False
  line 404: // lwz r11,72(r3)
  line 422: // lwz r11,60(r11)
  line 437: // lwz r30,68(r31)
  line 456: // lwz r30,76(r31)
  line 475: // lwz r3,72(r31)

sub_8266A5C8 harmonyrecomp_recomp.41.cpp:576 score=5 stride78=False
  line 588: // lwz r11,72(r3)
  line 596: // lwz r11,64(r11)
  line 620: // lwz r3,76(r30)
  line 647: // lwz r3,72(r30)
  line 692: // lwz r11,20(r11)
  line 699: // lwz r11,72(r30)
  line 703: // lwz r11,64(r11)
  line 705: // lwz r11,20(r11)

sub_8266BED8 harmonyrecomp_recomp.41.cpp:4448 score=5 stride78=False
  line 4623: // lwz r11,76(r31)
  line 4634: // lwz r11,72(r31)

sub_82699770 harmonyrecomp_recomp.42.cpp:42061 score=5 stride78=False
  line 42270: // lwz r11,72(r31)
  line 42509: // lwz r11,76(r31)

sub_826AC5D8 harmonyrecomp_recomp.43.cpp:16240 score=5 stride78=False
  line 16356: // lwz r10,76(r10)
  line 16379: // lwz r11,76(r11)
  line 16394: // lwz r11,76(r10)
  line 16409: // lwz r11,76(r9)
  line 16424: // lwz r11,76(r8)
  line 17112: // lhz r9,72(r11)
  line 17219: // lhz r9,72(r11)

sub_826B2618 harmonyrecomp_recomp.43.cpp:29631 score=5 stride78=False
  line 29643: // lwz r11,76(r4)
  line 29655: // lhz r11,72(r4)
  line 29681: // lhz r10,72(r30)

sub_826B3DD0 harmonyrecomp_recomp.43.cpp:32962 score=5 stride78=False
  line 33493: // lhz r11,72(r10)
  line 33520: // lhz r10,72(r11)
  line 33522: // lwz r3,76(r11)
  line 33533: // lhz r9,72(r10)
  line 33550: // lwz r10,76(r10)
  line 33587: // lwz r11,76(r11)
  line 33604: // lwz r11,76(r10)
  line 33647: // lwz r11,76(r11)
  line 33668: // lwz r11,76(r9)
  line 33688: // lhz r9,72(r10)
  line 33891: // lwz r29,20(r10)
  line 34073: // lwz r10,20(r11)

sub_826B6700 harmonyrecomp_recomp.43.cpp:38626 score=5 stride78=False
  line 38687: // lwz r11,76(r31)
  line 38759: // lwz r3,72(r31)

sub_826B6818 harmonyrecomp_recomp.43.cpp:38787 score=5 stride78=False
  line 38839: // lwz r10,76(r31)
  line 38901: // lwz r3,72(r31)

sub_826B6910 harmonyrecomp_recomp.43.cpp:38929 score=5 stride78=False
  line 38969: // lwz r10,76(r31)
  line 39034: // lwz r3,72(r31)

sub_826B7398 harmonyrecomp_recomp.43.cpp:40424 score=5 stride78=False
  line 40621: // lwz r10,76(r31)
  line 40683: // lwz r3,72(r31)

sub_82785B80 harmonyrecomp_recomp.52.cpp:26259 score=5 stride78=False
  line 26294: // lwz r11,72(r11)
  line 26453: // lwz r11,76(r11)

sub_827A9198 harmonyrecomp_recomp.53.cpp:38894 score=5 stride78=False
  line 39046: // lwz r11,68(r3)
  line 39220: // lwz r11,72(r3)
  line 39265: // lwz r11,76(r3)

sub_827B4F68 harmonyrecomp_recomp.53.cpp:67134 score=5 stride78=False
  line 67256: // lwz r9,68(r25)
  line 67260: // lwz r9,72(r25)
  line 67264: // lwz r9,76(r25)

sub_827BD880 harmonyrecomp_recomp.54.cpp:12713 score=5 stride78=False
  line 12777: // lwz r11,20(r31)
  line 12805: // lwz r11,20(r31)
  line 12812: // lwz r11,76(r31)
  line 12818: // lwz r3,72(r31)
  line 12841: // lwz r3,72(r31)
  line 12858: // lwz r3,72(r31)
  line 12875: // lwz r3,72(r31)
  line 12883: // lwz r11,72(r11)
  line 12901: // lwz r11,72(r11)

sub_827BDC50 harmonyrecomp_recomp.54.cpp:13293 score=5 stride78=False
  line 13333: // lwz r11,20(r31)
  line 13357: // lwz r11,20(r31)
  line 13366: // lwz r11,76(r31)
  line 13372: // lwz r3,72(r31)
  line 13400: // lwz r3,72(r31)
  line 13422: // lwz r3,72(r31)

sub_822348E8 harmonyrecomp_recomp.0.cpp:51193 score=4 stride78=False
  line 51213: // lwz r11,60(r3)
  line 51249: // lwz r11,60(r31)
  line 51267: // lwz r11,60(r31)
  line 51272: // lwz r11,60(r31)
  line 51280: // lwz r11,60(r31)
  line 51288: // lwz r11,60(r31)
  line 51290: // lbz r8,72(r31)
  line 51314: // lbz r7,70(r31)
  line 51316: // lhz r4,68(r31)
  line 51318: // lwz r3,60(r31)
  line 51327: // lwz r10,60(r31)
  line 51340: // lwz r11,60(r31)
  line 51344: // lwz r11,60(r31)
  line 51350: // lwz r11,60(r31)
  line 51355: // lwz r11,60(r31)
  line 51360: // lwz r11,60(r31)

sub_823C9ED8 harmonyrecomp_recomp.16.cpp:19449 score=4 stride78=False
  line 19626: // lhz r11,72(r3)
  line 19756: // lhz r11,64(r3)
  line 19792: // lhz r11,58(r3)

sub_823F82A0 harmonyrecomp_recomp.17.cpp:63512 score=4 stride78=False
  line 63909: // lhz r30,70(r28)
  line 64045: // lhz r3,72(r28)
  line 64340: // lwz r11,60(r31)
  line 64390: // lwz r11,64(r31)
  line 64430: // lwz r11,72(r31)
  line 64646: // lhz r30,70(r28)
  line 64782: // lhz r3,72(r28)

sub_8240C088 harmonyrecomp_recomp.18.cpp:36301 score=4 stride78=False
  line 36428: // lwz r5,72(r30)
  line 36459: // lwz r5,72(r30)
  line 36549: // lwz r5,72(r30)
  line 36576: // lwz r5,72(r30)
  line 36601: // lwz r11,60(r30)
  line 36605: // lwz r3,64(r30)
  line 36616: // lwz r3,68(r30)

sub_82259BF0 harmonyrecomp_recomp.2.cpp:4267 score=4 stride78=False
  line 4621: // lwz r11,20(r30)
  line 4673: // lwz r11,60(r31)
  line 4683: // lbz r10,60(r30)
  line 4709: // lbz r6,72(r30)
  line 4715: // lwz r4,64(r30)
  line 4720: // lwz r11,64(r30)

sub_8243F738 harmonyrecomp_recomp.20.cpp:9966 score=4 stride78=False
  line 10581: // lwz r10,64(r31)
  line 10601: // lbz r10,68(r31)
  line 10621: // lbz r10,70(r31)
  line 10659: // lbz r4,72(r31)

sub_824956D0 harmonyrecomp_recomp.23.cpp:10381 score=4 stride78=False
  line 10727: // lwz r11,20(r30)
  line 10779: // lwz r11,60(r31)
  line 10789: // lbz r10,60(r30)
  line 10815: // lbz r6,72(r30)
  line 10821: // lwz r4,64(r30)
  line 10826: // lwz r11,64(r30)

sub_82292CE0 harmonyrecomp_recomp.4.cpp:12397 score=4 stride78=False
  line 12477: // lwz r30,60(r11)
  line 12670: // lwz r11,64(r11)
  line 12781: // lwz r23,60(r11)
  line 13008: // lwz r11,72(r11)
  line 13085: // lwz r10,72(r11)
  line 13117: // lwz r11,64(r11)

sub_82293218 harmonyrecomp_recomp.4.cpp:13237 score=4 stride78=False
  line 13372: // lwz r22,60(r7)
  line 13376: // lwz r30,64(r7)
  line 13871: // lwz r11,72(r11)
  line 14050: // lwz r11,20(r11)
  line 14177: // lwz r11,72(r7)
  line 14304: // lwz r11,60(r26)
  line 14659: // lwz r8,72(r11)
  line 14678: // lwz r9,72(r11)
  line 14704: // lwz r10,72(r11)
  line 14761: // lwz r10,72(r11)
  line 14882: // lwz r11,60(r26)
  line 15016: // lwz r24,64(r11)
  line 15663: // lwz r10,72(r11)

sub_82297470 harmonyrecomp_recomp.4.cpp:23732 score=4 stride78=False
  line 24332: // lwz r10,72(r11)
  line 24546: // lwz r11,20(r11)
  line 24853: // lwz r10,72(r11)
  line 24879: // lwz r11,20(r11)
  line 25041: // lwz r10,72(r11)
  line 25086: // lwz r10,72(r11)
  line 25099: // lwz r10,72(r11)
  line 25134: // lwz r10,72(r11)
  line 25232: // lwz r11,72(r11)
  line 25290: // lwz r10,72(r11)
  line 25319: // lwz r11,72(r11)
  line 25435: // lwz r11,60(r11)
  line 25698: // lwz r11,68(r11)
  line 25787: // lwz r7,76(r7)
  line 25868: // lwz r11,64(r11)

sub_8229F598 harmonyrecomp_recomp.4.cpp:44207 score=4 stride78=False
  line 44301: // lwz r11,20(r11)
  line 45283: // lwz r11,72(r11)
  line 45320: // lwz r10,72(r11)
  line 45516: // lwz r10,60(r11)
  line 45520: // lwz r11,64(r11)

sub_8264D9D0 harmonyrecomp_recomp.40.cpp:2643 score=4 stride78=False
  line 2698: // lwz r11,60(r31)
  line 2763: // lwz r11,72(r31)
  line 2769: // lwz r11,64(r31)

sub_82757268 harmonyrecomp_recomp.50.cpp:4970 score=4 stride78=False
  line 5019: // lwz r3,60(r31)
  line 5029: // lwz r3,64(r31)
  line 5039: // lwz r3,68(r31)
  line 5049: // lwz r3,72(r31)

sub_8277B638 harmonyrecomp_recomp.52.cpp:1743 score=4 stride78=False
  line 1755: // lwz r11,76(r3)
  line 1765: // lwz r11,64(r3)
  line 1890: // lwz r11,64(r31)
  line 1907: // lwz r11,72(r31)
  line 1987: // lwz r10,60(r31)
  line 2035: // lwz r10,68(r31)
  line 2090: // lwz r9,64(r31)
  line 2098: // lwz r9,72(r31)
  line 2154: // lwz r11,60(r31)

sub_827876F0 harmonyrecomp_recomp.52.cpp:30226 score=4 stride78=False
  line 30238: // lwz r11,20(r3)
  line 30302: // lwz r7,60(r27)
  line 30374: // lwz r11,68(r27)
  line 30388: // lwz r11,64(r27)
  line 30392: // lwz r10,72(r27)

sub_82794F58 harmonyrecomp_recomp.52.cpp:62668 score=4 stride78=False
  line 62816: // lwz r11,60(r3)
  line 62839: // lwz r9,64(r3)
  line 62867: // lwz r3,72(r3)

sub_8279B058 harmonyrecomp_recomp.53.cpp:3928 score=4 stride78=False
  line 3989: // lwz r3,72(r11)
  line 4107: // lwz r11,64(r11)
  line 4253: // lwz r9,60(r23)
  line 4288: // lwz r9,60(r23)
  line 4292: // lwz r9,76(r23)
  line 4322: // lwz r11,60(r11)

sub_8279B5E8 harmonyrecomp_recomp.53.cpp:4800 score=4 stride78=False
  line 4907: // lwz r4,60(r31)
  line 4980: // lwz r10,60(r31)
  line 5015: // lwz r11,60(r31)
  line 5037: // lwz r10,20(r28)
  line 5239: // lwz r30,64(r31)
  line 5273: // lwz r3,72(r31)

sub_8279E840 harmonyrecomp_recomp.53.cpp:12518 score=4 stride78=False
  line 12560: // lwz r11,60(r21)
  line 12622: // lwz r11,72(r31)
  line 12756: // lwz r10,60(r31)
  line 12865: // lwz r11,64(r31)


````
<!-- END TRANSCRIPT: price-code-candidates-20261128-175304.txt -->

## price-code-context-20261128-175435.txt

Historical project path: `harmonyrecomp/research/price-code-context-20261128-175435.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `b17503d27cbe78839d44607a1ad6eed710d5a669fb59e027592f05c73f58634d`  
Normalized transcript SHA-256: `cbfd950b173a4d9e324b19b658d92e4d5f7f4230cbaa4c54551f81d1c08ff90a`

<!-- BEGIN TRANSCRIPT: price-code-context-20261128-175435.txt -->
````text
﻿Generated-code context; line numbers refer to the scanned source files.

=== harmonyrecomp_recomp.16.cpp:19449-19500 ===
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

=== harmonyrecomp_recomp.16.cpp:19590-19830 ===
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

=== harmonyrecomp_recomp.43.cpp:29631-29730 ===
29631: DEFINE_REX_FUNC(sub_826B2618) {
29632: 	REX_FUNC_PROLOGUE();
29633: 	uint32_t ea{};
29634: 	// mflr r12
29635: 	ctx.r12.u64 = ctx.lr;
29636: 	// bl 0x827566b8
29637: 	ctx.lr = 0x826B2620;
29638: 	__savegprlr_28(ctx, base);
29639: 	// stwu r1,-128(r1)
29640: 	ea = -128 + ctx.r1.u32;
29641: 	REX_STORE_U32(ea, ctx.r1.u32);
29642: 	ctx.r1.u32 = ea;
29643: 	// lwz r11,76(r4)
29644: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
29645: 	// mr r30,r4
29646: 	ctx.r30.u64 = ctx.r4.u64;
29647: 	// mr r29,r6
29648: 	ctx.r29.u64 = ctx.r6.u64;
29649: 	// addi r28,r4,76
29650: 	ctx.r28.s64 = ctx.r4.s64 + 76;
29651: 	// cmplwi cr6,r11,0
29652: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
29653: 	// beq cr6,0x826b268c
29654: 	if (ctx.cr6.eq) goto loc_826B268C;
29655: 	// lhz r11,72(r4)
29656: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r4.u32 + 72);
29657: 	// cmplwi cr6,r11,0
29658: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
29659: 	// beq cr6,0x826b267c
29660: 	if (ctx.cr6.eq) goto loc_826B267C;
29661: 	// li r31,0
29662: 	ctx.r31.s64 = 0;
29663: loc_826B264C:
29664: 	// lwz r10,0(r28)
29665: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
29666: 	// rlwinm r11,r31,3,0,28
29667: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r31.u32 | (ctx.r31.u64 << 32), 3) & 0xFFFFFFF8;
29668: 	// li r4,11
29669: 	ctx.r4.s64 = 11;
29670: 	// lwz r3,224(r29)
29671: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + 224);
29672: 	// add r11,r11,r10
29673: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
29674: 	// addi r5,r11,4
29675: 	ctx.r5.s64 = ctx.r11.s64 + 4;
29676: 	// bl 0x826abcb0
29677: 	ctx.lr = 0x826B2668;
29678: 	sub_826ABCB0(ctx, base);
29679: 	// addi r11,r31,1
29680: 	ctx.r11.s64 = ctx.r31.s64 + 1;
29681: 	// lhz r10,72(r30)
29682: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r30.u32 + 72);
29683: 	// clrlwi r31,r11,16
29684: 	ctx.r31.u64 = ctx.r11.u32 & 0xFFFF;
29685: 	// cmplw cr6,r31,r10
29686: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r10.u32, ctx.xer);
29687: 	// blt cr6,0x826b264c
29688: 	if (ctx.cr6.lt) goto loc_826B264C;
29689: loc_826B267C:
29690: 	// mr r5,r28
29691: 	ctx.r5.u64 = ctx.r28.u64;
29692: 	// lwz r3,224(r29)
29693: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + 224);
29694: 	// li r4,11
29695: 	ctx.r4.s64 = 11;
29696: 	// bl 0x826abcb0
29697: 	ctx.lr = 0x826B268C;
29698: 	sub_826ABCB0(ctx, base);
29699: loc_826B268C:
29700: 	// lwz r11,80(r30)
29701: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 80);
29702: 	// addi r28,r30,80
29703: 	ctx.r28.s64 = ctx.r30.s64 + 80;
29704: 	// cmplwi cr6,r11,0
29705: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
29706: 	// beq cr6,0x826b26ec
29707: 	if (ctx.cr6.eq) goto loc_826B26EC;
29708: 	// lhz r11,74(r30)
29709: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 74);
29710: 	// cmplwi cr6,r11,0
29711: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
29712: 	// beq cr6,0x826b26dc
29713: 	if (ctx.cr6.eq) goto loc_826B26DC;
29714: 	// li r31,0
29715: 	ctx.r31.s64 = 0;
29716: loc_826B26AC:
29717: 	// lwz r10,0(r28)
29718: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
29719: 	// mulli r11,r31,28
29720: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r31.u64 * static_cast<uint64_t>(28));
29721: 	// lwz r3,224(r29)
29722: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + 224);
29723: 	// add r11,r11,r10
29724: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
29725: 	// li r4,11
29726: 	ctx.r4.s64 = 11;
29727: 	// addi r5,r11,24
29728: 	ctx.r5.s64 = ctx.r11.s64 + 24;
29729: 	// bl 0x826abcb0
29730: 	ctx.lr = 0x826B26C8;


````
<!-- END TRANSCRIPT: price-code-context-20261128-175435.txt -->

## price-accessor-trace-20261128-175727.txt

Historical project path: `harmonyrecomp/research/price-accessor-trace-20261128-175727.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `176b40ad4e582c35d16dff2e5b86e18c83029b0588dbc4d9be284356a599b2a0`  
Normalized transcript SHA-256: `8ecc31feea0b29373d2be2a3cb98e16bf11a6592dbf2e6e4865099e81513281c`

<!-- BEGIN TRANSCRIPT: price-accessor-trace-20261128-175727.txt -->
````text
﻿Read-only trace: suspected price accessor and helper
Direct calls only. Indirect calls and runtime paths are not established.
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Files scanned: 66

=== Definition sub_823C9ED8 harmonyrecomp_recomp.16.cpp:19449 ===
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

=== Direct call 1 in sub_823CA1E8 harmonyrecomp_recomp.16.cpp:19944 ===
19924: 	REX_FUNC_PROLOGUE();
19925: 	PPCRegister temp{};
19926: 	uint32_t ea{};
19927: 	// mflr r12
19928: 	ctx.r12.u64 = ctx.lr;
19929: 	// bl 0x827566bc
19930: 	ctx.lr = 0x823CA1F0;
19931: 	__savegprlr_29(ctx, base);
19932: 	// stwu r1,-112(r1)
19933: 	ea = -112 + ctx.r1.u32;
19934: 	REX_STORE_U32(ea, ctx.r1.u32);
19935: 	ctx.r1.u32 = ea;
19936: 	// mr r31,r3
19937: 	ctx.r31.u64 = ctx.r3.u64;
19938: 	// mr r30,r4
19939: 	ctx.r30.u64 = ctx.r4.u64;
19940: 	// mr r29,r5
19941: 	ctx.r29.u64 = ctx.r5.u64;
19942: 	// bl 0x823c9ed8
19943: 	ctx.lr = 0x823CA204;
19944: 	sub_823C9ED8(ctx, base);
19945: 	// clrlwi r11,r3,16
19946: 	ctx.r11.u64 = ctx.r3.u32 & 0xFFFF;
19947: 	// cmplwi cr6,r11,5
19948: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 5, ctx.xer);
19949: 	// ble cr6,0x823ca214
19950: 	if (!ctx.cr6.gt) goto loc_823CA214;
19951: 	// li r3,5
19952: 	ctx.r3.s64 = 5;
19953: loc_823CA214:
19954: 	// lis r11,-32227
19955: 	ctx.r11.s64 = -2112028672;
19956: 	// rlwinm r9,r3,2,14,29
19957: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 2) & 0x3FFFC;
19958: 	// addi r11,r11,18552
19959: 	ctx.r11.s64 = ctx.r11.s64 + 18552;
19960: 	// li r10,0
19961: 	ctx.r10.s64 = 0;
19962: 	// addi r8,r11,172
19963: 	ctx.r8.s64 = ctx.r11.s64 + 172;
19964: 	// addi r11,r11,4
19965: 	ctx.r11.s64 = ctx.r11.s64 + 4;
19966: 	// lwzx r9,r9,r8
19967: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r8.u32);
19968: loc_823CA230:
19969: 	// lwz r8,0(r11)

=== Direct call 2 in sub_823FBAA0 harmonyrecomp_recomp.17.cpp:72535 ===
72515: 	// rotlwi r10,r10,0
72516: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
72517: 	// addi r11,r11,53
72518: 	ctx.r11.s64 = ctx.r11.s64 + 53;
72519: 	// rlwinm r11,r11,2,0,29
72520: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
72521: 	// lwzx r11,r11,r31
72522: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
72523: 	// rlwinm r11,r11,2,0,29
72524: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
72525: 	// lwzx r26,r11,r10
72526: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
72527: 	// cmplwi cr6,r26,0
72528: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
72529: 	// beq cr6,0x823fc070
72530: 	if (ctx.cr6.eq) goto loc_823FC070;
72531: 	// mr r3,r26
72532: 	ctx.r3.u64 = ctx.r26.u64;
72533: 	// bl 0x823c9ed8
72534: 	ctx.lr = 0x823FBE48;
72535: 	sub_823C9ED8(ctx, base);
72536: 	// clrlwi r30,r3,16
72537: 	ctx.r30.u64 = ctx.r3.u32 & 0xFFFF;
72538: 	// cmplwi cr6,r30,1
72539: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 1, ctx.xer);
72540: 	// bge cr6,0x823fbe5c
72541: 	if (!ctx.cr6.lt) goto loc_823FBE5C;
72542: 	// mr r30,r22
72543: 	ctx.r30.u64 = ctx.r22.u64;
72544: 	// b 0x823fbe68
72545: 	goto loc_823FBE68;
72546: loc_823FBE5C:
72547: 	// cmplwi cr6,r30,5
72548: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 5, ctx.xer);
72549: 	// ble cr6,0x823fbe68
72550: 	if (!ctx.cr6.gt) goto loc_823FBE68;
72551: 	// li r30,5
72552: 	ctx.r30.s64 = 5;
72553: loc_823FBE68:
72554: 	// lis r11,-32226
72555: 	ctx.r11.s64 = -2111963136;
72556: 	// cmplwi cr6,r30,0
72557: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
72558: 	// addi r27,r11,-2512
72559: 	ctx.r27.s64 = ctx.r11.s64 + -2512;
72560: 	// beq cr6,0x823fbec8

=== Definition sub_8246D8E8 harmonyrecomp_recomp.21.cpp:53025 ===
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

Definitions found: 2 (expected 2 if both exist in numbered sources).
Direct call sites found: 2; contexts included: 2.

````
<!-- END TRANSCRIPT: price-accessor-trace-20261128-175727.txt -->

## accessor-callers-20261128-175858.txt

Historical project path: `harmonyrecomp/research/accessor-callers-20261128-175858.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `748e59d1743ac3b83964c6b445865a1e8969480e7cca9fab18cbc72bb76de727`  
Normalized transcript SHA-256: `20202092509ae3b4266402b75c0cd7328a40c22f17d20ae2d5a2d8e2fef6f03d`

<!-- BEGIN TRANSCRIPT: accessor-callers-20261128-175858.txt -->
````text
﻿Read-only caller context for sub_823C9ED8

=== harmonyrecomp_recomp.16.cpp:19920-20150 ===
19920: 	return;
19921: }
19922: 
19923: DEFINE_REX_FUNC(sub_823CA1E8) {
19924: 	REX_FUNC_PROLOGUE();
19925: 	PPCRegister temp{};
19926: 	uint32_t ea{};
19927: 	// mflr r12
19928: 	ctx.r12.u64 = ctx.lr;
19929: 	// bl 0x827566bc
19930: 	ctx.lr = 0x823CA1F0;
19931: 	__savegprlr_29(ctx, base);
19932: 	// stwu r1,-112(r1)
19933: 	ea = -112 + ctx.r1.u32;
19934: 	REX_STORE_U32(ea, ctx.r1.u32);
19935: 	ctx.r1.u32 = ea;
19936: 	// mr r31,r3
19937: 	ctx.r31.u64 = ctx.r3.u64;
19938: 	// mr r30,r4
19939: 	ctx.r30.u64 = ctx.r4.u64;
19940: 	// mr r29,r5
19941: 	ctx.r29.u64 = ctx.r5.u64;
19942: 	// bl 0x823c9ed8
19943: 	ctx.lr = 0x823CA204;
19944: 	sub_823C9ED8(ctx, base);
19945: 	// clrlwi r11,r3,16
19946: 	ctx.r11.u64 = ctx.r3.u32 & 0xFFFF;
19947: 	// cmplwi cr6,r11,5
19948: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 5, ctx.xer);
19949: 	// ble cr6,0x823ca214
19950: 	if (!ctx.cr6.gt) goto loc_823CA214;
19951: 	// li r3,5
19952: 	ctx.r3.s64 = 5;
19953: loc_823CA214:
19954: 	// lis r11,-32227
19955: 	ctx.r11.s64 = -2112028672;
19956: 	// rlwinm r9,r3,2,14,29
19957: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 2) & 0x3FFFC;
19958: 	// addi r11,r11,18552
19959: 	ctx.r11.s64 = ctx.r11.s64 + 18552;
19960: 	// li r10,0
19961: 	ctx.r10.s64 = 0;
19962: 	// addi r8,r11,172
19963: 	ctx.r8.s64 = ctx.r11.s64 + 172;
19964: 	// addi r11,r11,4
19965: 	ctx.r11.s64 = ctx.r11.s64 + 4;
19966: 	// lwzx r9,r9,r8
19967: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r8.u32);
19968: loc_823CA230:
19969: 	// lwz r8,0(r11)
19970: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
19971: 	// cmplw cr6,r31,r8
19972: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r8.u32, ctx.xer);
19973: 	// blt cr6,0x823ca250
19974: 	if (ctx.cr6.lt) goto loc_823CA250;
19975: 	// addi r10,r10,1
19976: 	ctx.r10.s64 = ctx.r10.s64 + 1;
19977: 	// addi r11,r11,4
19978: 	ctx.r11.s64 = ctx.r11.s64 + 4;
19979: 	// cmplwi cr6,r10,16
19980: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 16, ctx.xer);
19981: 	// blt cr6,0x823ca230
19982: 	if (ctx.cr6.lt) goto loc_823CA230;
19983: 	// li r10,0
19984: 	ctx.r10.s64 = 0;
19985: loc_823CA250:
19986: 	// cmpwi cr6,r10,9
19987: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 9, ctx.xer);
19988: 	// bne cr6,0x823ca25c
19989: 	if (!ctx.cr6.eq) goto loc_823CA25C;
19990: 	// mulli r9,r9,5
19991: 	ctx.r9.s64 = static_cast<int64_t>(ctx.r9.u64 * static_cast<uint64_t>(5));
19992: loc_823CA25C:
19993: 	// cmplwi cr6,r9,0
19994: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
19995: 	// bne cr6,0x823ca26c
19996: 	if (!ctx.cr6.eq) goto loc_823CA26C;
19997: 	// li r3,0
19998: 	ctx.r3.s64 = 0;
19999: 	// b 0x823ca290
20000: 	goto loc_823CA290;
20001: loc_823CA26C:
20002: 	// li r10,10000
20003: 	ctx.r10.s64 = 10000;
20004: 	// mulli r11,r29,10
20005: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r29.u64 * static_cast<uint64_t>(10));
20006: 	// divwu r10,r30,r10
20007: 	ctx.r10.u64 = uint32_t(ctx.r10.u32 ? ctx.r30.u32 / ctx.r10.u32 : 0);
20008: 	// add r11,r11,r9
20009: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r9.u64;
20010: 	// mulli r10,r10,10000
20011: 	ctx.r10.s64 = static_cast<int64_t>(ctx.r10.u64 * static_cast<uint64_t>(10000));
20012: 	// subf r10,r10,r30
20013: 	ctx.r10.u64 = ctx.r30.u64 - ctx.r10.u64;
20014: 	// subfc r11,r11,r10
20015: 	ctx.xer.ca = ctx.r10.u32 >= ctx.r11.u32;
20016: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
20017: 	// subfe r11,r11,r11
20018: 	temp.u8 = (~ctx.r11.u32 + ctx.r11.u32 < ~ctx.r11.u32) | (~ctx.r11.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
20019: 	ctx.r11.u64 = ~ctx.r11.u64 + ctx.r11.u64 + ctx.xer.ca;
20020: 	ctx.xer.ca = temp.u8;
20021: 	// clrlwi r3,r11,31
20022: 	ctx.r3.u64 = ctx.r11.u32 & 0x1;
20023: loc_823CA290:
20024: 	// addi r1,r1,112
20025: 	ctx.r1.s64 = ctx.r1.s64 + 112;
20026: 	// b 0x8275670c
20027: 	__restgprlr_29(ctx, base);
20028: 	return;
20029: }
20030: 
20031: DEFINE_REX_FUNC(sub_823CA298) {
20032: 	REX_FUNC_PROLOGUE();
20033: 	uint32_t ea{};
20034: 	// mflr r12
20035: 	ctx.r12.u64 = ctx.lr;
20036: 	// stw r12,-8(r1)
20037: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
20038: 	// stwu r1,-96(r1)
20039: 	ea = -96 + ctx.r1.u32;
20040: 	REX_STORE_U32(ea, ctx.r1.u32);
20041: 	ctx.r1.u32 = ea;
20042: 	// addi r11,r3,-3
20043: 	ctx.r11.s64 = ctx.r3.s64 + -3;
20044: 	// mr r5,r4
20045: 	ctx.r5.u64 = ctx.r4.u64;
20046: 	// cmplwi cr6,r11,12
20047: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 12, ctx.xer);
20048: 	// bgt cr6,0x823ca460
20049: 	if (ctx.cr6.gt) goto loc_823CA460;
20050: 	// lis r12,-32226
20051: 	ctx.r12.s64 = -2111963136;
20052: 	// addi r12,r12,-4880
20053: 	ctx.r12.s64 = ctx.r12.s64 + -4880;
20054: 	// lbzx r0,r12,r11
20055: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r11.u32);
20056: 	// rlwinm r0,r0,2,0,29
20057: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r0.u32 | (ctx.r0.u64 << 32), 2) & 0xFFFFFFFC;
20058: 	// lis r12,-32195
20059: 	ctx.r12.s64 = -2109931520;
20060: 	// nop 
20061: 	// addi r12,r12,-23844
20062: 	ctx.r12.s64 = ctx.r12.s64 + -23844;
20063: 	// add r12,r12,r0
20064: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
20065: 	// mtctr r12
20066: 	ctx.ctr.u64 = ctx.r12.u64;
20067: 	// bctr 
20068: 	switch (ctx.r11.u32) {
20069: 	case 0:
20070: 		goto loc_823CA2DC;
20071: 	case 1:
20072: 		goto loc_823CA460;
20073: 	case 2:
20074: 		goto loc_823CA328;
20075: 	case 3:
20076: 		goto loc_823CA3D0;
20077: 	case 4:
20078: 		goto loc_823CA37C;
20079: 	case 5:
20080: 		goto loc_823CA3AC;
20081: 	case 6:
20082: 		goto loc_823CA388;
20083: 	case 7:
20084: 		goto loc_823CA3DC;
20085: 	case 8:
20086: 		goto loc_823CA368;
20087: 	case 9:
20088: 		goto loc_823CA3E8;
20089: 	case 10:
20090: 		goto loc_823CA460;
20091: 	case 11:
20092: 		goto loc_823CA460;
20093: 	case 12:
20094: 		goto loc_823CA400;
20095: 	default:
20096: 		__builtin_trap(); // Switch case out of range
20097: 	}
20098: loc_823CA2DC:
20099: 	// lis r11,-32110
20100: 	ctx.r11.s64 = -2104360960;
20101: 	// lwz r11,-9872(r11)
20102: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
20103: 	// cmplwi cr6,r11,0
20104: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
20105: 	// beq cr6,0x823ca308
20106: 	if (ctx.cr6.eq) goto loc_823CA308;
20107: 	// lwz r3,4(r11)
20108: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
20109: 	// cmplwi cr6,r3,0
20110: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
20111: 	// beq cr6,0x823ca308
20112: 	if (ctx.cr6.eq) goto loc_823CA308;
20113: 	// li r6,150
20114: 	ctx.r6.s64 = 150;
20115: loc_823CA2FC:
20116: 	// addi r4,r11,12
20117: 	ctx.r4.s64 = ctx.r11.s64 + 12;
20118: 	// bl 0x8246d8e8
20119: 	ctx.lr = 0x823CA304;
20120: 	sub_8246D8E8(ctx, base);
20121: 	// b 0x823ca30c
20122: 	goto loc_823CA30C;
20123: loc_823CA308:
20124: 	// li r3,0
20125: 	ctx.r3.s64 = 0;
20126: loc_823CA30C:
20127: 	// cmplwi cr6,r3,0
20128: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
20129: 	// beq cr6,0x823ca31c
20130: 	if (ctx.cr6.eq) goto loc_823CA31C;
20131: loc_823CA314:
20132: 	// lhz r11,36(r3)
20133: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 36);
20134: 	// b 0x823ca320
20135: 	goto loc_823CA320;
20136: loc_823CA31C:
20137: 	// li r11,0
20138: 	ctx.r11.s64 = 0;
20139: loc_823CA320:
20140: 	// clrlwi r3,r11,16
20141: 	ctx.r3.u64 = ctx.r11.u32 & 0xFFFF;
20142: 	// b 0x823ca464
20143: 	goto loc_823CA464;
20144: loc_823CA328:
20145: 	// lis r11,-32110
20146: 	ctx.r11.s64 = -2104360960;
20147: 	// lwz r11,-9876(r11)
20148: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
20149: 	// cmplwi cr6,r11,0
20150: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);

=== harmonyrecomp_recomp.17.cpp:72470-72740 ===
72470: 	// addi r11,r1,160
72471: 	ctx.r11.s64 = ctx.r1.s64 + 160;
72472: 	// li r5,1
72473: 	ctx.r5.s64 = 1;
72474: 	// addi r4,r1,224
72475: 	ctx.r4.s64 = ctx.r1.s64 + 224;
72476: 	// lwzx r11,r30,r11
72477: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + ctx.r11.u32);
72478: 	// rlwinm r11,r11,2,0,29
72479: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
72480: 	// lwzx r11,r11,r31
72481: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
72482: 	// lwz r11,16(r11)
72483: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
72484: 	// lwz r3,0(r11)
72485: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
72486: 	// lwz r11,0(r3)
72487: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
72488: 	// lwz r11,8(r11)
72489: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
72490: 	// mtctr r11
72491: 	ctx.ctr.u64 = ctx.r11.u64;
72492: 	// bctrl 
72493: 	ctx.lr = 0x823FBDFC;
72494: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
72495: 	// addi r30,r30,4
72496: 	ctx.r30.s64 = ctx.r30.s64 + 4;
72497: 	// cmplwi cr6,r30,44
72498: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 44, ctx.xer);
72499: 	// blt cr6,0x823fbd9c
72500: 	if (ctx.cr6.lt) goto loc_823FBD9C;
72501: 	// lwz r11,260(r31)
72502: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 260);
72503: 	// lwz r10,256(r31)
72504: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 256);
72505: 	// subf r11,r10,r11
72506: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
72507: 	// srawi. r11,r11,2
72508: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
72509: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
72510: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
72511: 	// beq 0x823fc070
72512: 	if (ctx.cr0.eq) goto loc_823FC070;
72513: 	// lwz r11,208(r31)
72514: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 208);
72515: 	// rotlwi r10,r10,0
72516: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
72517: 	// addi r11,r11,53
72518: 	ctx.r11.s64 = ctx.r11.s64 + 53;
72519: 	// rlwinm r11,r11,2,0,29
72520: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
72521: 	// lwzx r11,r11,r31
72522: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
72523: 	// rlwinm r11,r11,2,0,29
72524: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
72525: 	// lwzx r26,r11,r10
72526: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
72527: 	// cmplwi cr6,r26,0
72528: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
72529: 	// beq cr6,0x823fc070
72530: 	if (ctx.cr6.eq) goto loc_823FC070;
72531: 	// mr r3,r26
72532: 	ctx.r3.u64 = ctx.r26.u64;
72533: 	// bl 0x823c9ed8
72534: 	ctx.lr = 0x823FBE48;
72535: 	sub_823C9ED8(ctx, base);
72536: 	// clrlwi r30,r3,16
72537: 	ctx.r30.u64 = ctx.r3.u32 & 0xFFFF;
72538: 	// cmplwi cr6,r30,1
72539: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 1, ctx.xer);
72540: 	// bge cr6,0x823fbe5c
72541: 	if (!ctx.cr6.lt) goto loc_823FBE5C;
72542: 	// mr r30,r22
72543: 	ctx.r30.u64 = ctx.r22.u64;
72544: 	// b 0x823fbe68
72545: 	goto loc_823FBE68;
72546: loc_823FBE5C:
72547: 	// cmplwi cr6,r30,5
72548: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 5, ctx.xer);
72549: 	// ble cr6,0x823fbe68
72550: 	if (!ctx.cr6.gt) goto loc_823FBE68;
72551: 	// li r30,5
72552: 	ctx.r30.s64 = 5;
72553: loc_823FBE68:
72554: 	// lis r11,-32226
72555: 	ctx.r11.s64 = -2111963136;
72556: 	// cmplwi cr6,r30,0
72557: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
72558: 	// addi r27,r11,-2512
72559: 	ctx.r27.s64 = ctx.r11.s64 + -2512;
72560: 	// beq cr6,0x823fbec8
72561: 	if (ctx.cr6.eq) goto loc_823FBEC8;
72562: 	// lfs f31,3324(r27)
72563: 	ctx.fpscr.disableFlushMode();
72564: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 3324);
72565: 	ctx.f31.f64 = double(temp.f32);
72566: 	// li r29,1070
72567: 	ctx.r29.s64 = 1070;
72568: loc_823FBE80:
72569: 	// extsw r11,r29
72570: 	ctx.r11.s64 = ctx.r29.s32;
72571: 	// lwz r6,200(r31)
72572: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 200);
72573: 	// li r10,0
72574: 	ctx.r10.s64 = 0;
72575: 	// lwz r3,180(r31)
72576: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 180);
72577: 	// std r11,112(r1)
72578: 	REX_STORE_U64(ctx.r1.u32 + 112, ctx.r11.u64);
72579: 	// lfd f0,112(r1)
72580: 	ctx.fpscr.disableFlushMode();
72581: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 112);
72582: 	// fcfid f0,f0
72583: 	ctx.f0.f64 = double(ctx.f0.s64);
72584: 	// mr r9,r24
72585: 	ctx.r9.u64 = ctx.r24.u64;
72586: 	// li r4,2
72587: 	ctx.r4.s64 = 2;
72588: 	// stb r23,95(r1)
72589: 	REX_STORE_U8(ctx.r1.u32 + 95, ctx.r23.u8);
72590: 	// fmr f4,f29
72591: 	ctx.f4.f64 = ctx.f29.f64;
72592: 	// fmr f3,f31
72593: 	ctx.f3.f64 = ctx.f31.f64;
72594: 	// frsp f2,f0
72595: 	ctx.f2.f64 = double(float(ctx.f0.f64));
72596: 	// fmr f1,f28
72597: 	ctx.f1.f64 = ctx.f28.f64;
72598: 	// bl 0x823dae00
72599: 	ctx.lr = 0x823FBEBC;
72600: 	sub_823DAE00(ctx, base);
72601: 	// addic. r30,r30,-1
72602: 	ctx.xer.ca = ctx.r30.u32 > 0;
72603: 	ctx.r30.s64 = ctx.r30.s64 + -1;
72604: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
72605: 	// addi r29,r29,-26
72606: 	ctx.r29.s64 = ctx.r29.s64 + -26;
72607: 	// bne 0x823fbe80
72608: 	if (!ctx.cr0.eq) goto loc_823FBE80;
72609: loc_823FBEC8:
72610: 	// lis r11,-32110
72611: 	ctx.r11.s64 = -2104360960;
72612: 	// lwz r9,-9784(r11)
72613: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + -9784);
72614: 	// cmplwi cr6,r9,0
72615: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
72616: 	// beq cr6,0x823fc070
72617: 	if (ctx.cr6.eq) goto loc_823FC070;
72618: 	// addi r10,r28,-7256
72619: 	ctx.r10.s64 = ctx.r28.s64 + -7256;
72620: 	// mr r11,r23
72621: 	ctx.r11.u64 = ctx.r23.u64;
72622: 	// addi r10,r10,4
72623: 	ctx.r10.s64 = ctx.r10.s64 + 4;
72624: loc_823FBEE4:
72625: 	// lwz r8,0(r10)
72626: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
72627: 	// cmplw cr6,r26,r8
72628: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, ctx.r8.u32, ctx.xer);
72629: 	// blt cr6,0x823fbf04
72630: 	if (ctx.cr6.lt) goto loc_823FBF04;
72631: 	// addi r11,r11,1
72632: 	ctx.r11.s64 = ctx.r11.s64 + 1;
72633: 	// addi r10,r10,4
72634: 	ctx.r10.s64 = ctx.r10.s64 + 4;
72635: 	// cmplwi cr6,r11,16
72636: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
72637: 	// blt cr6,0x823fbee4
72638: 	if (ctx.cr6.lt) goto loc_823FBEE4;
72639: 	// mr r11,r23
72640: 	ctx.r11.u64 = ctx.r23.u64;
72641: loc_823FBF04:
72642: 	// cmpwi cr6,r11,3
72643: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 3, ctx.xer);
72644: 	// beq cr6,0x823fbf38
72645: 	if (ctx.cr6.eq) goto loc_823FBF38;
72646: 	// cmpwi cr6,r11,4
72647: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 4, ctx.xer);
72648: 	// beq cr6,0x823fbf30
72649: 	if (ctx.cr6.eq) goto loc_823FBF30;
72650: 	// ble cr6,0x823fbf28
72651: 	if (!ctx.cr6.gt) goto loc_823FBF28;
72652: 	// cmpwi cr6,r11,12
72653: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 12, ctx.xer);
72654: 	// bgt cr6,0x823fbf28
72655: 	if (ctx.cr6.gt) goto loc_823FBF28;
72656: 	// li r11,3
72657: 	ctx.r11.s64 = 3;
72658: 	// b 0x823fbf3c
72659: 	goto loc_823FBF3C;
72660: loc_823FBF28:
72661: 	// mr r11,r23
72662: 	ctx.r11.u64 = ctx.r23.u64;
72663: 	// b 0x823fbf3c
72664: 	goto loc_823FBF3C;
72665: loc_823FBF30:
72666: 	// mr r11,r22
72667: 	ctx.r11.u64 = ctx.r22.u64;
72668: 	// b 0x823fbf3c
72669: 	goto loc_823FBF3C;
72670: loc_823FBF38:
72671: 	// li r11,2
72672: 	ctx.r11.s64 = 2;
72673: loc_823FBF3C:
72674: 	// lwz r10,232(r9)
72675: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r9.u32 + 232);
72676: 	// lwz r8,228(r9)
72677: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r9.u32 + 228);
72678: 	// subf r10,r8,r10
72679: 	ctx.r10.u64 = ctx.r10.u64 - ctx.r8.u64;
72680: 	// srawi r10,r10,2
72681: 	ctx.xer.ca = (ctx.r10.s32 < 0) & ((ctx.r10.u32 & 0x3) != 0);
72682: 	ctx.r10.s64 = ctx.r10.s32 >> 2;
72683: 	// cmplw cr6,r11,r10
72684: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
72685: 	// bge cr6,0x823fbf88
72686: 	if (!ctx.cr6.lt) goto loc_823FBF88;
72687: 	// rotlwi r10,r8,0
72688: 	ctx.r10.u64 = __builtin_rotateleft32(ctx.r8.u32, 0);
72689: 	// rlwinm r11,r11,2,0,29
72690: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
72691: 	// lwzx r8,r11,r10
72692: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
72693: 	// cmplwi cr6,r8,0
72694: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, 0, ctx.xer);
72695: 	// beq cr6,0x823fbf88
72696: 	if (ctx.cr6.eq) goto loc_823FBF88;
72697: 	// mr r3,r8
72698: 	ctx.r3.u64 = ctx.r8.u64;
72699: 	// bl 0x824761f0
72700: 	ctx.lr = 0x823FBF70;
72701: 	sub_824761F0(ctx, base);
72702: 	// clrlwi. r11,r3,24
72703: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
72704: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
72705: 	// bne 0x823fbf88
72706: 	if (!ctx.cr0.eq) goto loc_823FBF88;
72707: 	// mr r3,r8
72708: 	ctx.r3.u64 = ctx.r8.u64;
72709: 	// bl 0x82476250
72710: 	ctx.lr = 0x823FBF80;
72711: 	sub_82476250(ctx, base);
72712: 	// mr r30,r3
72713: 	ctx.r30.u64 = ctx.r3.u64;
72714: 	// b 0x823fbf8c
72715: 	goto loc_823FBF8C;
72716: loc_823FBF88:
72717: 	// mr r30,r23
72718: 	ctx.r30.u64 = ctx.r23.u64;
72719: loc_823FBF8C:
72720: 	// cmplwi cr6,r30,0
72721: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
72722: 	// beq cr6,0x823fc070
72723: 	if (ctx.cr6.eq) goto loc_823FC070;
72724: 	// mr r3,r26
72725: 	ctx.r3.u64 = ctx.r26.u64;
72726: 	// bl 0x823c9448
72727: 	ctx.lr = 0x823FBF9C;
72728: 	sub_823C9448(ctx, base);
72729: 	// srawi r11,r3,4
72730: 	ctx.xer.ca = (ctx.r3.s32 < 0) & ((ctx.r3.u32 & 0xF) != 0);
72731: 	ctx.r11.s64 = ctx.r3.s32 >> 4;
72732: 	// lfs f13,3320(r27)
72733: 	ctx.fpscr.disableFlushMode();
72734: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 3320);
72735: 	ctx.f13.f64 = double(temp.f32);
72736: 	// stb r23,87(r1)
72737: 	REX_STORE_U8(ctx.r1.u32 + 87, ctx.r23.u8);
72738: 	// addze r11,r11
72739: 	temp.s64 = ctx.r11.s64 + ctx.xer.ca;
72740: 	ctx.xer.ca = temp.u32 < ctx.r11.u32;


````
<!-- END TRANSCRIPT: accessor-callers-20261128-175858.txt -->

## item-accessors-20261128-180008.txt

Historical project path: `harmonyrecomp/research/item-accessors-20261128-180008.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `6dc6dde61bf3e9c196eae5bd4d5f241e8d016cdd245986603f96ee31a2d1040a`  
Normalized transcript SHA-256: `4b307dde9b6c1fd0d9308f9f509ab436a89ea9d4bc0cb297a48c24ca926c4eb9`

<!-- BEGIN TRANSCRIPT: item-accessors-20261128-180008.txt -->
````text
﻿Read-only generated-code function definitions
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default

=== sub_823C9448 : D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.16.cpp:17730 ===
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

=== sub_823C8BE8 : D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.16.cpp:16408 ===
16408: DEFINE_REX_FUNC(sub_823C8BE8) {
16409: 	REX_FUNC_PROLOGUE();
16410: 	// cmplwi cr6,r3,0
16411: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16412: 	// bne cr6,0x823c8bf8
16413: 	if (!ctx.cr6.eq) goto loc_823C8BF8;
16414: 	// li r3,-1
16415: 	ctx.r3.s64 = -1;
16416: 	// blr 
16417: 	return;
16418: loc_823C8BF8:
16419: 	// lis r10,-32227
16420: 	ctx.r10.s64 = -2112028672;
16421: 	// li r11,0
16422: 	ctx.r11.s64 = 0;
16423: 	// addi r9,r10,18552
16424: 	ctx.r9.s64 = ctx.r10.s64 + 18552;
16425: 	// addi r10,r9,4
16426: 	ctx.r10.s64 = ctx.r9.s64 + 4;
16427: loc_823C8C08:
16428: 	// lwz r8,0(r10)
16429: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
16430: 	// cmplw cr6,r3,r8
16431: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r8.u32, ctx.xer);
16432: 	// blt cr6,0x823c8c2c
16433: 	if (ctx.cr6.lt) goto loc_823C8C2C;
16434: 	// addi r11,r11,1
16435: 	ctx.r11.s64 = ctx.r11.s64 + 1;
16436: 	// addi r10,r10,4
16437: 	ctx.r10.s64 = ctx.r10.s64 + 4;
16438: 	// cmplwi cr6,r11,16
16439: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
16440: 	// blt cr6,0x823c8c08
16441: 	if (ctx.cr6.lt) goto loc_823C8C08;
16442: 	// li r3,0
16443: 	ctx.r3.s64 = 0;
16444: 	// blr 
16445: 	return;
16446: loc_823C8C2C:
16447: 	// rlwinm r11,r11,2,0,29
16448: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
16449: 	// lwzx r11,r11,r9
16450: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r9.u32);
16451: 	// subf r3,r11,r3
16452: 	ctx.r3.u64 = ctx.r3.u64 - ctx.r11.u64;
16453: 	// blr 
16454: 	return;
16455: }


````
<!-- END TRANSCRIPT: item-accessors-20261128-180008.txt -->

## price-alignment-candidates-20261128-180123.txt

Historical project path: `harmonyrecomp/research/price-alignment-candidates-20261128-180123.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `b91e2c7e443043ca09dcf11a81cfc524e0aa95fdd4c9d470414e516cf768b5ec`  
Normalized transcript SHA-256: `7414cb0251b2f8e0a13101374e13b400c426278b505ed28864baa22066619596`

<!-- BEGIN TRANSCRIPT: price-alignment-candidates-20261128-180123.txt -->
````text
﻿Read-only search for candidate 78-byte table accessors
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Heuristic only; pointer provenance and table identity are unverified.

=== sub_823C9C98 : harmonyrecomp_recomp.16.cpp:19127 ===
--- Load at source line 19328 ---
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

=== sub_823C9ED8 : harmonyrecomp_recomp.16.cpp:19449 ===
--- Load at source line 19626 ---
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

=== sub_823CA840 : harmonyrecomp_recomp.16.cpp:20928 ===
--- Load at source line 21093 ---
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

=== sub_823CAA58 : harmonyrecomp_recomp.16.cpp:21261 ===
--- Load at source line 21434 ---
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

Files scanned: 66
Functions scanned: 34306
Candidate functions: 4
Candidates included: 4; limit: 40

````
<!-- END TRANSCRIPT: price-alignment-candidates-20261128-180123.txt -->
