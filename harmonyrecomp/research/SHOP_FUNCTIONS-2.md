# Shop and item-accessor static traces

Partial historical reference, 2026-11-29. These ten reports record the 2026-11-28 price/accessor, shop-filter and armor-eligibility investigations; later research may correct or supersede hypotheses. Guest addresses, host addresses, and file offsets are distinct. This is static generated-code evidence, not a runtime trace or proof of table identity, pointer provenance, shop behavior, or a gameplay formula. See the research journal and remaining reports for subsequent findings.

## Scope and interpretation

- The initial report scans original PPC comments in 66 generated default-module source files. It reports 715 heuristic candidates and displays at most the 100 highest-ranked; register reuse and addressing patterns can cause false positives or misses. A search result is not proof of price or shop code.
- The context and follow-up reports contain candidate definitions and direct-caller contexts, including `sub_823C9ED8`, `sub_823C9448`, and `sub_823C8BE8`. Direct-call searches do not establish indirect calls or executed runtime paths.
- The alignment search identifies candidate 78-byte table-access patterns. Stride or offset resemblance alone does not establish which table was accessed or what an individual field means. Consult later evidence rather than assuming each early candidate is a price accessor.
- The additional shop-filter, shop-side, enumeration and descriptor reports are static and bounded; heuristic direct-call searches can miss indirect calls, and they do not demonstrate runtime state, package loading, text resolution, eligibility or save safety.
- The separate price-getter caller, buy-filter/table, and related reports have not been consolidated here and must be retained.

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


## shop-filter-functions-20261128-182030.txt

Historical project path: `harmonyrecomp/research/shop-filter-functions-20261128-182030.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `947b8dd3a9a8cdf0a222c3c3413227a4fc632de6ed90d97784bdbc990c0cfc2c`  
Normalized transcript SHA-256: `5dc2fd3d9e69b2ed70e59735de9ffd2fd3416a2722d871e17ce1b91434b2cf7c`

<!-- BEGIN TRANSCRIPT: shop-filter-functions-20261128-182030.txt -->
````text
﻿Read-only candidate shop-filter function definitions
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Function purpose and runtime paths are not yet confirmed.

=== sub_823C8D50 : harmonyrecomp_recomp.16.cpp:16642 ===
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

=== sub_823C96C8 : harmonyrecomp_recomp.16.cpp:18131 ===
18131: DEFINE_REX_FUNC(sub_823C96C8) {
18132: 	REX_FUNC_PROLOGUE();
18133: 	uint32_t ea{};
18134: 	// mflr r12
18135: 	ctx.r12.u64 = ctx.lr;
18136: 	// stw r12,-8(r1)
18137: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
18138: 	// stwu r1,-96(r1)
18139: 	ea = -96 + ctx.r1.u32;
18140: 	REX_STORE_U32(ea, ctx.r1.u32);
18141: 	ctx.r1.u32 = ea;
18142: 	// lis r10,-32227
18143: 	ctx.r10.s64 = -2112028672;
18144: 	// li r11,0
18145: 	ctx.r11.s64 = 0;
18146: 	// addi r10,r10,18552
18147: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
18148: 	// addi r10,r10,4
18149: 	ctx.r10.s64 = ctx.r10.s64 + 4;
18150: loc_823C96E4:
18151: 	// lwz r9,0(r10)
18152: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
18153: 	// cmplw cr6,r3,r9
18154: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
18155: 	// blt cr6,0x823c9738
18156: 	if (ctx.cr6.lt) goto loc_823C9738;
18157: 	// addi r11,r11,1
18158: 	ctx.r11.s64 = ctx.r11.s64 + 1;
18159: 	// addi r10,r10,4
18160: 	ctx.r10.s64 = ctx.r10.s64 + 4;
18161: 	// cmplwi cr6,r11,16
18162: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
18163: 	// blt cr6,0x823c96e4
18164: 	if (ctx.cr6.lt) goto loc_823C96E4;
18165: 	// li r7,0
18166: 	ctx.r7.s64 = 0;
18167: loc_823C9704:
18168: 	// bl 0x823c8be8
18169: 	ctx.lr = 0x823C9708;
18170: 	sub_823C8BE8(ctx, base);
18171: 	// cmplwi cr6,r7,15
18172: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, 15, ctx.xer);
18173: 	// bgt cr6,0x823c97e4
18174: 	if (ctx.cr6.gt) goto loc_823C97E4;
18175: 	// lis r12,-32226
18176: 	ctx.r12.s64 = -2111963136;
18177: 	// addi r12,r12,-4648
18178: 	ctx.r12.s64 = ctx.r12.s64 + -4648;
18179: 	// lbzx r0,r12,r7
18180: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r7.u32);
18181: 	// lis r12,-32195
18182: 	ctx.r12.s64 = -2109931520;
18183: 	// nop 
18184: 	// addi r12,r12,-26824
18185: 	ctx.r12.s64 = ctx.r12.s64 + -26824;
18186: 	// nop 
18187: 	// add r12,r12,r0
18188: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
18189: 	// mtctr r12
18190: 	ctx.ctr.u64 = ctx.r12.u64;
18191: 	// bctr 
18192: 	switch (ctx.r7.u32) {
18193: 	case 0:
18194: 		goto loc_823C97E4;
18195: 	case 1:
18196: 		goto loc_823C97E4;
18197: 	case 2:
18198: 		goto loc_823C97E4;
18199: 	case 3:
18200: 		goto loc_823C9740;
18201: 	case 4:
18202: 		goto loc_823C9748;
18203: 	case 5:
18204: 		goto loc_823C97C4;
18205: 	case 6:
18206: 		goto loc_823C9798;
18207: 	case 7:
18208: 		goto loc_823C97C4;
18209: 	case 8:
18210: 		goto loc_823C97C4;
18211: 	case 9:
18212: 		goto loc_823C97BC;
18213: 	case 10:
18214: 		goto loc_823C97C4;
18215: 	case 11:
18216: 		goto loc_823C97CC;
18217: 	case 12:
18218: 		goto loc_823C97D4;
18219: 	case 13:
18220: 		goto loc_823C97F8;
18221: 	case 14:
18222: 		goto loc_823C97E4;
18223: 	case 15:
18224: 		goto loc_823C97B4;
18225: 	default:
18226: 		__builtin_trap(); // Switch case out of range
18227: 	}
18228: loc_823C9738:
18229: 	// mr r7,r11
18230: 	ctx.r7.u64 = ctx.r11.u64;
18231: 	// b 0x823c9704
18232: 	goto loc_823C9704;
18233: loc_823C9740:
18234: 	// li r3,0
18235: 	ctx.r3.s64 = 0;
18236: 	// b 0x823c97e8
18237: 	goto loc_823C97E8;
18238: loc_823C9748:
18239: 	// bl 0x8246e588
18240: 	ctx.lr = 0x823C974C;
18241: 	sub_8246E588(ctx, base);
18242: 	// cmplwi cr6,r3,1
18243: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 1, ctx.xer);
18244: 	// blt cr6,0x823c97e4
18245: 	if (ctx.cr6.lt) goto loc_823C97E4;
18246: 	// beq cr6,0x823c9790
18247: 	if (ctx.cr6.eq) goto loc_823C9790;
18248: 	// cmplwi cr6,r3,3
18249: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 3, ctx.xer);
18250: 	// blt cr6,0x823c9788
18251: 	if (ctx.cr6.lt) goto loc_823C9788;
18252: 	// beq cr6,0x823c9780
18253: 	if (ctx.cr6.eq) goto loc_823C9780;
18254: 	// cmplwi cr6,r3,5
18255: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 5, ctx.xer);
18256: 	// blt cr6,0x823c9778
18257: 	if (ctx.cr6.lt) goto loc_823C9778;
18258: 	// bne cr6,0x823c97e4
18259: 	if (!ctx.cr6.eq) goto loc_823C97E4;
18260: 	// li r3,6
18261: 	ctx.r3.s64 = 6;
18262: 	// b 0x823c97e8
18263: 	goto loc_823C97E8;
18264: loc_823C9778:
18265: 	// li r3,5
18266: 	ctx.r3.s64 = 5;
18267: 	// b 0x823c97e8
18268: 	goto loc_823C97E8;
18269: loc_823C9780:
18270: 	// li r3,4
18271: 	ctx.r3.s64 = 4;
18272: 	// b 0x823c97e8
18273: 	goto loc_823C97E8;
18274: loc_823C9788:
18275: 	// li r3,3
18276: 	ctx.r3.s64 = 3;
18277: 	// b 0x823c97e8
18278: 	goto loc_823C97E8;
18279: loc_823C9790:
18280: 	// li r3,2
18281: 	ctx.r3.s64 = 2;
18282: 	// b 0x823c97e8
18283: 	goto loc_823C97E8;
18284: loc_823C9798:
18285: 	// bl 0x8246ec70
18286: 	ctx.lr = 0x823C979C;
18287: 	sub_8246EC70(ctx, base);
18288: 	// cmpwi cr6,r3,1
18289: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
18290: 	// beq cr6,0x823c97b4
18291: 	if (ctx.cr6.eq) goto loc_823C97B4;
18292: 	// cmpwi cr6,r3,2
18293: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
18294: 	// bne cr6,0x823c97c4
18295: 	if (!ctx.cr6.eq) goto loc_823C97C4;
18296: 	// li r3,13
18297: 	ctx.r3.s64 = 13;
18298: 	// b 0x823c97e8
18299: 	goto loc_823C97E8;
18300: loc_823C97B4:
18301: 	// li r3,12
18302: 	ctx.r3.s64 = 12;
18303: 	// b 0x823c97e8
18304: 	goto loc_823C97E8;
18305: loc_823C97BC:
18306: 	// cmplwi cr6,r3,4
18307: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 4, ctx.xer);
18308: loc_823C97C0:
18309: 	// beq cr6,0x823c97b4
18310: 	if (ctx.cr6.eq) goto loc_823C97B4;
18311: loc_823C97C4:
18312: 	// li r3,8
18313: 	ctx.r3.s64 = 8;
18314: 	// b 0x823c97e8
18315: 	goto loc_823C97E8;
18316: loc_823C97CC:
18317: 	// cmplwi cr6,r3,3
18318: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 3, ctx.xer);
18319: 	// b 0x823c97c0
18320: 	goto loc_823C97C0;
18321: loc_823C97D4:
18322: 	// cmplwi cr6,r3,2
18323: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 2, ctx.xer);
18324: 	// beq cr6,0x823c97b4
18325: 	if (ctx.cr6.eq) goto loc_823C97B4;
18326: 	// cmplwi cr6,r3,10
18327: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 10, ctx.xer);
18328: 	// beq cr6,0x823c97b4
18329: 	if (ctx.cr6.eq) goto loc_823C97B4;
18330: loc_823C97E4:
18331: 	// li r3,-1
18332: 	ctx.r3.s64 = -1;
18333: loc_823C97E8:
18334: 	// addi r1,r1,96
18335: 	ctx.r1.s64 = ctx.r1.s64 + 96;
18336: 	// lwz r12,-8(r1)
18337: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
18338: 	// mtlr r12
18339: 	ctx.lr = ctx.r12.u64;
18340: 	// blr 
18341: 	return;
18342: loc_823C97F8:
18343: 	// li r3,14
18344: 	ctx.r3.s64 = 14;
18345: 	// b 0x823c97e8
18346: 	goto loc_823C97E8;
18347: }

=== sub_823CA840 : harmonyrecomp_recomp.16.cpp:20928 ===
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

=== sub_824380B8 : harmonyrecomp_recomp.19.cpp:68047 ===
68047: DEFINE_REX_FUNC(sub_824380B8) {
68048: 	REX_FUNC_PROLOGUE();
68049: 	uint32_t ea{};
68050: 	// mflr r12
68051: 	ctx.r12.u64 = ctx.lr;
68052: 	// bl 0x827566b4
68053: 	ctx.lr = 0x824380C0;
68054: 	__savegprlr_27(ctx, base);
68055: 	// stwu r1,-464(r1)
68056: 	ea = -464 + ctx.r1.u32;
68057: 	REX_STORE_U32(ea, ctx.r1.u32);
68058: 	ctx.r1.u32 = ea;
68059: 	// li r27,0
68060: 	ctx.r27.s64 = 0;
68061: 	// bl 0x82223348
68062: 	ctx.lr = 0x824380CC;
68063: 	sub_82223348(ctx, base);
68064: 	// lbz r11,4041(r3)
68065: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4041);
68066: 	// cmplwi r11,0
68067: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68068: 	// beq 0x824380dc
68069: 	if (ctx.cr0.eq) goto loc_824380DC;
68070: 	// li r27,1
68071: 	ctx.r27.s64 = 1;
68072: loc_824380DC:
68073: 	// lis r11,-32110
68074: 	ctx.r11.s64 = -2104360960;
68075: 	// li r10,1551
68076: 	ctx.r10.s64 = 1551;
68077: 	// stw r10,80(r1)
68078: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r10.u32);
68079: 	// lwz r11,-9876(r11)
68080: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
68081: 	// cmplwi cr6,r11,0
68082: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68083: 	// beq cr6,0x82438104
68084: 	if (ctx.cr6.eq) goto loc_82438104;
68085: 	// addi r4,r11,12
68086: 	ctx.r4.s64 = ctx.r11.s64 + 12;
68087: 	// lwz r3,4(r11)
68088: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
68089: 	// bl 0x8246d6a8
68090: 	ctx.lr = 0x82438100;
68091: 	sub_8246D6A8(ctx, base);
68092: 	// b 0x82438108
68093: 	goto loc_82438108;
68094: loc_82438104:
68095: 	// li r3,0
68096: 	ctx.r3.s64 = 0;
68097: loc_82438108:
68098: 	// lis r11,-32110
68099: 	ctx.r11.s64 = -2104360960;
68100: 	// stw r3,84(r1)
68101: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r3.u32);
68102: 	// li r10,1651
68103: 	ctx.r10.s64 = 1651;
68104: 	// stw r10,88(r1)
68105: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
68106: 	// lwz r11,-9836(r11)
68107: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
68108: 	// cmplwi cr6,r11,0
68109: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68110: 	// beq cr6,0x82438134
68111: 	if (ctx.cr6.eq) goto loc_82438134;
68112: 	// addi r4,r11,12
68113: 	ctx.r4.s64 = ctx.r11.s64 + 12;
68114: 	// lwz r3,4(r11)
68115: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
68116: 	// bl 0x8246d6a8
68117: 	ctx.lr = 0x82438130;
68118: 	sub_8246D6A8(ctx, base);
68119: 	// b 0x82438138
68120: 	goto loc_82438138;
68121: loc_82438134:
68122: 	// li r3,0
68123: 	ctx.r3.s64 = 0;
68124: loc_82438138:
68125: 	// lis r11,-32110
68126: 	ctx.r11.s64 = -2104360960;
68127: 	// stw r3,92(r1)
68128: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r3.u32);
68129: 	// lis r31,-32110
68130: 	ctx.r31.s64 = -2104360960;
68131: 	// li r10,1851
68132: 	ctx.r10.s64 = 1851;
68133: 	// stw r10,96(r1)
68134: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r10.u32);
68135: 	// lwz r11,-9860(r11)
68136: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9860);
68137: 	// lwz r10,-9868(r31)
68138: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + -9868);
68139: 	// cmplwi cr6,r11,0
68140: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68141: 	// beq cr6,0x8243817c
68142: 	if (ctx.cr6.eq) goto loc_8243817C;
68143: 	// lwz r11,4(r11)
68144: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
68145: 	// cmplwi cr6,r10,0
68146: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
68147: 	// beq cr6,0x8243817c
68148: 	if (ctx.cr6.eq) goto loc_8243817C;
68149: 	// cmplwi cr6,r11,0
68150: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68151: 	// beq cr6,0x8243817c
68152: 	if (ctx.cr6.eq) goto loc_8243817C;
68153: 	// lwz r11,16(r11)
68154: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
68155: 	// lwz r11,8(r11)
68156: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
68157: 	// b 0x82438180
68158: 	goto loc_82438180;
68159: loc_8243817C:
68160: 	// li r11,0
68161: 	ctx.r11.s64 = 0;
68162: loc_82438180:
68163: 	// lis r9,-32110
68164: 	ctx.r9.s64 = -2104360960;
68165: 	// stw r11,100(r1)
68166: 	REX_STORE_U32(ctx.r1.u32 + 100, ctx.r11.u32);
68167: 	// li r11,1861
68168: 	ctx.r11.s64 = 1861;
68169: 	// stw r11,104(r1)
68170: 	REX_STORE_U32(ctx.r1.u32 + 104, ctx.r11.u32);
68171: 	// lwz r11,-9848(r9)
68172: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + -9848);
68173: 	// cmplwi cr6,r11,0
68174: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68175: 	// beq cr6,0x824381b0
68176: 	if (ctx.cr6.eq) goto loc_824381B0;
68177: 	// addi r4,r11,12
68178: 	ctx.r4.s64 = ctx.r11.s64 + 12;
68179: 	// lwz r3,4(r11)
68180: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
68181: 	// bl 0x8246d6a8
68182: 	ctx.lr = 0x824381A8;
68183: 	sub_8246D6A8(ctx, base);
68184: 	// lwz r10,-9868(r31)
68185: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + -9868);
68186: 	// b 0x824381b4
68187: 	goto loc_824381B4;
68188: loc_824381B0:
68189: 	// li r3,0
68190: 	ctx.r3.s64 = 0;
68191: loc_824381B4:
68192: 	// lis r11,-32110
68193: 	ctx.r11.s64 = -2104360960;
68194: 	// stw r3,108(r1)
68195: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r3.u32);
68196: 	// li r9,2061
68197: 	ctx.r9.s64 = 2061;
68198: 	// stw r9,112(r1)
68199: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r9.u32);
68200: 	// lwz r11,-9856(r11)
68201: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
68202: 	// cmplwi cr6,r11,0
68203: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68204: 	// beq cr6,0x824381e4
68205: 	if (ctx.cr6.eq) goto loc_824381E4;
68206: 	// addi r4,r11,12
68207: 	ctx.r4.s64 = ctx.r11.s64 + 12;
68208: 	// lwz r3,4(r11)
68209: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
68210: 	// bl 0x8246d6a8
68211: 	ctx.lr = 0x824381DC;
68212: 	sub_8246D6A8(ctx, base);
68213: 	// lwz r10,-9868(r31)
68214: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + -9868);
68215: 	// b 0x824381e8
68216: 	goto loc_824381E8;
68217: loc_824381E4:
68218: 	// li r3,0
68219: 	ctx.r3.s64 = 0;
68220: loc_824381E8:
68221: 	// lis r11,-32110
68222: 	ctx.r11.s64 = -2104360960;
68223: 	// stw r3,116(r1)
68224: 	REX_STORE_U32(ctx.r1.u32 + 116, ctx.r3.u32);
68225: 	// li r9,2161
68226: 	ctx.r9.s64 = 2161;
68227: 	// stw r9,120(r1)
68228: 	REX_STORE_U32(ctx.r1.u32 + 120, ctx.r9.u32);
68229: 	// lwz r11,-9828(r11)
68230: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9828);
68231: 	// cmplwi cr6,r11,0
68232: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68233: 	// beq cr6,0x82438224
68234: 	if (ctx.cr6.eq) goto loc_82438224;
68235: 	// lwz r11,4(r11)
68236: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
68237: 	// cmplwi cr6,r10,0
68238: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
68239: 	// beq cr6,0x82438224
68240: 	if (ctx.cr6.eq) goto loc_82438224;
68241: 	// cmplwi cr6,r11,0
68242: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68243: 	// beq cr6,0x82438224
68244: 	if (ctx.cr6.eq) goto loc_82438224;
68245: 	// lwz r11,16(r11)
68246: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
68247: 	// lwz r11,8(r11)
68248: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
68249: 	// b 0x82438228
68250: 	goto loc_82438228;
68251: loc_82438224:
68252: 	// li r11,0
68253: 	ctx.r11.s64 = 0;
68254: loc_82438228:
68255: 	// lis r9,-32110
68256: 	ctx.r9.s64 = -2104360960;
68257: 	// stw r11,124(r1)
68258: 	REX_STORE_U32(ctx.r1.u32 + 124, ctx.r11.u32);
68259: 	// li r11,2211
68260: 	ctx.r11.s64 = 2211;
68261: 	// stw r11,128(r1)
68262: 	REX_STORE_U32(ctx.r1.u32 + 128, ctx.r11.u32);
68263: 	// lwz r11,-9864(r9)
68264: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + -9864);
68265: 	// cmplwi cr6,r11,0
68266: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68267: 	// beq cr6,0x82438264
68268: 	if (ctx.cr6.eq) goto loc_82438264;
68269: 	// lwz r11,4(r11)
68270: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
68271: 	// cmplwi cr6,r10,0
68272: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
68273: 	// beq cr6,0x82438264
68274: 	if (ctx.cr6.eq) goto loc_82438264;
68275: 	// cmplwi cr6,r11,0
68276: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68277: 	// beq cr6,0x82438264
68278: 	if (ctx.cr6.eq) goto loc_82438264;
68279: 	// lwz r11,16(r11)
68280: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
68281: 	// lwz r11,8(r11)
68282: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
68283: 	// b 0x82438268
68284: 	goto loc_82438268;
68285: loc_82438264:
68286: 	// li r11,0
68287: 	ctx.r11.s64 = 0;
68288: loc_82438268:
68289: 	// lis r9,-32110
68290: 	ctx.r9.s64 = -2104360960;
68291: 	// stw r11,132(r1)
68292: 	REX_STORE_U32(ctx.r1.u32 + 132, ctx.r11.u32);
68293: 	// li r11,2221
68294: 	ctx.r11.s64 = 2221;
68295: 	// stw r11,136(r1)
68296: 	REX_STORE_U32(ctx.r1.u32 + 136, ctx.r11.u32);
68297: 	// lwz r11,-9844(r9)
68298: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + -9844);
68299: 	// cmplwi cr6,r11,0
68300: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68301: 	// beq cr6,0x824382a4
68302: 	if (ctx.cr6.eq) goto loc_824382A4;
68303: 	// lwz r11,4(r11)
68304: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
68305: 	// cmplwi cr6,r10,0
68306: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
68307: 	// beq cr6,0x824382a4
68308: 	if (ctx.cr6.eq) goto loc_824382A4;
68309: 	// cmplwi cr6,r11,0
68310: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68311: 	// beq cr6,0x824382a4
68312: 	if (ctx.cr6.eq) goto loc_824382A4;
68313: 	// lwz r11,16(r11)
68314: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
68315: 	// lwz r11,8(r11)
68316: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
68317: 	// b 0x824382a8
68318: 	goto loc_824382A8;
68319: loc_824382A4:
68320: 	// li r11,0
68321: 	ctx.r11.s64 = 0;
68322: loc_824382A8:
68323: 	// lis r9,-32110
68324: 	ctx.r9.s64 = -2104360960;
68325: 	// stw r11,140(r1)
68326: 	REX_STORE_U32(ctx.r1.u32 + 140, ctx.r11.u32);
68327: 	// li r11,8321
68328: 	ctx.r11.s64 = 8321;
68329: 	// stw r11,144(r1)
68330: 	REX_STORE_U32(ctx.r1.u32 + 144, ctx.r11.u32);
68331: 	// lwz r11,-9840(r9)
68332: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + -9840);
68333: 	// cmplwi cr6,r11,0
68334: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68335: 	// beq cr6,0x824382e4
68336: 	if (ctx.cr6.eq) goto loc_824382E4;
68337: 	// lwz r11,4(r11)
68338: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
68339: 	// cmplwi cr6,r10,0
68340: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
68341: 	// beq cr6,0x824382e4
68342: 	if (ctx.cr6.eq) goto loc_824382E4;
68343: 	// cmplwi cr6,r11,0
68344: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68345: 	// beq cr6,0x824382e4
68346: 	if (ctx.cr6.eq) goto loc_824382E4;
68347: 	// lwz r11,16(r11)
68348: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
68349: 	// lwz r11,8(r11)
68350: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
68351: 	// b 0x824382e8
68352: 	goto loc_824382E8;
68353: loc_824382E4:
68354: 	// li r11,0
68355: 	ctx.r11.s64 = 0;
68356: loc_824382E8:
68357: 	// stw r11,148(r1)
68358: 	REX_STORE_U32(ctx.r1.u32 + 148, ctx.r11.u32);
68359: 	// li r28,0
68360: 	ctx.r28.s64 = 0;
68361: 	// addi r30,r1,84
68362: 	ctx.r30.s64 = ctx.r1.s64 + 84;
68363: loc_824382F4:
68364: 	// lwz r11,-4(r30)
68365: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -4);
68366: 	// lwz r10,0(r30)
68367: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
68368: 	// mr r31,r11
68369: 	ctx.r31.u64 = ctx.r11.u64;
68370: 	// add r29,r10,r11
68371: 	ctx.r29.u64 = ctx.r10.u64 + ctx.r11.u64;
68372: 	// cmplw cr6,r11,r29
68373: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r29.u32, ctx.xer);
68374: 	// bge cr6,0x82438384
68375: 	if (!ctx.cr6.lt) goto loc_82438384;
68376: loc_8243830C:
68377: 	// mr r3,r31
68378: 	ctx.r3.u64 = ctx.r31.u64;
68379: 	// bl 0x823c8c40
68380: 	ctx.lr = 0x82438314;
68381: 	sub_823C8C40(ctx, base);
68382: 	// cmpwi r3,0
68383: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
68384: 	// blt 0x82438378
68385: 	if (ctx.cr0.lt) goto loc_82438378;
68386: 	// mr r3,r31
68387: 	ctx.r3.u64 = ctx.r31.u64;
68388: 	// bl 0x823ca840
68389: 	ctx.lr = 0x82438324;
68390: 	sub_823CA840(ctx, base);
68391: 	// cmpwi r3,0
68392: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
68393: 	// beq 0x82438378
68394: 	if (ctx.cr0.eq) goto loc_82438378;
68395: 	// clrlwi. r11,r27,24
68396: 	ctx.r11.u64 = ctx.r27.u32 & 0xFF;
68397: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
68398: 	// bne 0x82438344
68399: 	if (!ctx.cr0.eq) goto loc_82438344;
68400: 	// mr r3,r31
68401: 	ctx.r3.u64 = ctx.r31.u64;
68402: 	// bl 0x823ca840
68403: 	ctx.lr = 0x8243833C;
68404: 	sub_823CA840(ctx, base);
68405: 	// cmpwi cr6,r3,2
68406: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
68407: 	// beq cr6,0x82438378
68408: 	if (ctx.cr6.eq) goto loc_82438378;
68409: loc_82438344:
68410: 	// mr r3,r31
68411: 	ctx.r3.u64 = ctx.r31.u64;
68412: 	// bl 0x823c9c98
68413: 	ctx.lr = 0x8243834C;
68414: 	sub_823C9C98(ctx, base);
68415: 	// cmplwi r3,0
68416: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68417: 	// beq 0x82438378
68418: 	if (ctx.cr0.eq) goto loc_82438378;
68419: 	// mr r3,r31
68420: 	ctx.r3.u64 = ctx.r31.u64;
68421: 	// bl 0x823c8d50
68422: 	ctx.lr = 0x8243835C;
68423: 	sub_823C8D50(ctx, base);
68424: 	// mr r5,r3
68425: 	ctx.r5.u64 = ctx.r3.u64;
68426: 	// li r4,256
68427: 	ctx.r4.s64 = 256;
68428: 	// addi r3,r1,160
68429: 	ctx.r3.s64 = ctx.r1.s64 + 160;
68430: 	// bl 0x823dc188
68431: 	ctx.lr = 0x8243836C;
68432: 	sub_823DC188(ctx, base);
68433: 	// lbz r11,160(r1)
68434: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 160);
68435: 	// cmplwi r11,0
68436: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68437: 	// bne 0x824383a0
68438: 	if (!ctx.cr0.eq) goto loc_824383A0;
68439: loc_82438378:
68440: 	// addi r31,r31,1
68441: 	ctx.r31.s64 = ctx.r31.s64 + 1;
68442: 	// cmplw cr6,r31,r29
68443: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
68444: 	// blt cr6,0x8243830c
68445: 	if (ctx.cr6.lt) goto loc_8243830C;
68446: loc_82438384:
68447: 	// addi r28,r28,1
68448: 	ctx.r28.s64 = ctx.r28.s64 + 1;
68449: 	// addi r30,r30,8
68450: 	ctx.r30.s64 = ctx.r30.s64 + 8;
68451: 	// cmplwi cr6,r28,9
68452: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 9, ctx.xer);
68453: 	// blt cr6,0x824382f4
68454: 	if (ctx.cr6.lt) goto loc_824382F4;
68455: 	// li r3,0
68456: 	ctx.r3.s64 = 0;
68457: loc_82438398:
68458: 	// addi r1,r1,464
68459: 	ctx.r1.s64 = ctx.r1.s64 + 464;
68460: 	// b 0x82756704
68461: 	__restgprlr_27(ctx, base);
68462: 	return;
68463: loc_824383A0:
68464: 	// li r3,1
68465: 	ctx.r3.s64 = 1;
68466: 	// b 0x82438398
68467: 	goto loc_82438398;
68468: }

=== sub_8243B540 : harmonyrecomp_recomp.19.cpp:75828 ===
75828: DEFINE_REX_FUNC(sub_8243B540) {
75829: 	REX_FUNC_PROLOGUE();
75830: 	PPCRegister temp{};
75831: 	uint32_t ea{};
75832: 	// mflr r12
75833: 	ctx.r12.u64 = ctx.lr;
75834: 	// stw r12,-8(r1)
75835: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
75836: 	// std r30,-24(r1)
75837: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
75838: 	// std r31,-16(r1)
75839: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
75840: 	// stwu r1,-112(r1)
75841: 	ea = -112 + ctx.r1.u32;
75842: 	REX_STORE_U32(ea, ctx.r1.u32);
75843: 	ctx.r1.u32 = ea;
75844: 	// lwz r3,444(r3)
75845: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 444);
75846: 	// mr r31,r4
75847: 	ctx.r31.u64 = ctx.r4.u64;
75848: 	// bl 0x82459238
75849: 	ctx.lr = 0x8243B560;
75850: 	sub_82459238(ctx, base);
75851: 	// mr r30,r3
75852: 	ctx.r30.u64 = ctx.r3.u64;
75853: 	// bl 0x82223348
75854: 	ctx.lr = 0x8243B568;
75855: 	sub_82223348(ctx, base);
75856: 	// bl 0x82223348
75857: 	ctx.lr = 0x8243B56C;
75858: 	sub_82223348(ctx, base);
75859: 	// addi r3,r3,4120
75860: 	ctx.r3.s64 = ctx.r3.s64 + 4120;
75861: 	// mr r4,r31
75862: 	ctx.r4.u64 = ctx.r31.u64;
75863: 	// bl 0x82225108
75864: 	ctx.lr = 0x8243B578;
75865: 	sub_82225108(ctx, base);
75866: 	// subfc r11,r30,r3
75867: 	ctx.xer.ca = ctx.r3.u32 >= ctx.r30.u32;
75868: 	ctx.r11.u64 = ctx.r3.u64 - ctx.r30.u64;
75869: 	// subfe r11,r11,r11
75870: 	temp.u8 = (~ctx.r11.u32 + ctx.r11.u32 < ~ctx.r11.u32) | (~ctx.r11.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
75871: 	ctx.r11.u64 = ~ctx.r11.u64 + ctx.r11.u64 + ctx.xer.ca;
75872: 	ctx.xer.ca = temp.u8;
75873: 	// clrlwi r3,r11,31
75874: 	ctx.r3.u64 = ctx.r11.u32 & 0x1;
75875: 	// addi r1,r1,112
75876: 	ctx.r1.s64 = ctx.r1.s64 + 112;
75877: 	// lwz r12,-8(r1)
75878: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
75879: 	// mtlr r12
75880: 	ctx.lr = ctx.r12.u64;
75881: 	// ld r30,-24(r1)
75882: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
75883: 	// ld r31,-16(r1)
75884: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
75885: 	// blr 
75886: 	return;
75887: }

=== sub_8243B5A0 : harmonyrecomp_recomp.20.cpp:3 ===
3: DEFINE_REX_FUNC(sub_8243B5A0) {
4: 	REX_FUNC_PROLOGUE();
5: 	PPCRegister temp{};
6: 	uint32_t ea{};
7: 	// mflr r12
8: 	ctx.r12.u64 = ctx.lr;
9: 	// bl 0x827566b4
10: 	ctx.lr = 0x8243B5A8;
11: 	__savegprlr_27(ctx, base);
12: 	// stwu r1,-656(r1)
13: 	ea = -656 + ctx.r1.u32;
14: 	REX_STORE_U32(ea, ctx.r1.u32);
15: 	ctx.r1.u32 = ea;
16: 	// mr r31,r3
17: 	ctx.r31.u64 = ctx.r3.u64;
18: 	// bl 0x82223348
19: 	ctx.lr = 0x8243B5B4;
20: 	sub_82223348(ctx, base);
21: 	// bl 0x82223348
22: 	ctx.lr = 0x8243B5B8;
23: 	sub_82223348(ctx, base);
24: 	// addi r27,r31,400
25: 	ctx.r27.s64 = ctx.r31.s64 + 400;
26: 	// mr r3,r27
27: 	ctx.r3.u64 = ctx.r27.u64;
28: 	// bl 0x82523e48
29: 	ctx.lr = 0x8243B5C4;
30: 	sub_82523E48(ctx, base);
31: 	// lwz r30,444(r31)
32: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
33: 	// addi r3,r30,12
34: 	ctx.r3.s64 = ctx.r30.s64 + 12;
35: 	// bl 0x82596378
36: 	ctx.lr = 0x8243B5D0;
37: 	sub_82596378(ctx, base);
38: 	// addi r29,r30,24
39: 	ctx.r29.s64 = ctx.r30.s64 + 24;
40: 	// mr r3,r29
41: 	ctx.r3.u64 = ctx.r29.u64;
42: 	// bl 0x82596378
43: 	ctx.lr = 0x8243B5DC;
44: 	sub_82596378(ctx, base);
45: 	// mr r4,r30
46: 	ctx.r4.u64 = ctx.r30.u64;
47: 	// mr r3,r29
48: 	ctx.r3.u64 = ctx.r29.u64;
49: 	// bl 0x823ec1b8
50: 	ctx.lr = 0x8243B5E8;
51: 	sub_823EC1B8(ctx, base);
52: 	// lwz r11,28(r30)
53: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
54: 	// lwz r11,0(r11)
55: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
56: 	// stw r11,36(r30)
57: 	REX_STORE_U32(ctx.r30.u32 + 36, ctx.r11.u32);
58: 	// lwz r11,356(r31)
59: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
60: 	// cmplwi cr6,r11,7
61: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 7, ctx.xer);
62: 	// bgt cr6,0x8243be38
63: 	if (ctx.cr6.gt) goto loc_8243BE38;
64: 	// mtctr r11
65: 	ctx.ctr.u64 = ctx.r11.u64;
66: 	// cmpwi cr6,r11,0
67: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
68: 	// bdzf 4*cr6+eq,0x8243b6fc
69: 	--ctx.ctr.u64;
70: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243B6FC;
71: 	// bdzf 4*cr6+eq,0x8243b834
72: 	--ctx.ctr.u64;
73: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243B834;
74: 	// bdzf 4*cr6+eq,0x8243b91c
75: 	--ctx.ctr.u64;
76: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243B91C;
77: 	// bdzf 4*cr6+eq,0x8243ba04
78: 	--ctx.ctr.u64;
79: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243BA04;
80: 	// bdzf 4*cr6+eq,0x8243baec
81: 	--ctx.ctr.u64;
82: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243BAEC;
83: 	// bdzf 4*cr6+eq,0x8243bbd4
84: 	--ctx.ctr.u64;
85: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243BBD4;
86: 	// bne cr6,0x8243bcbc
87: 	if (!ctx.cr6.eq) goto loc_8243BCBC;
88: 	// li r4,13
89: 	ctx.r4.s64 = 13;
90: 	// lwz r3,444(r31)
91: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
92: 	// bl 0x8243ca28
93: 	ctx.lr = 0x8243B630;
94: 	sub_8243CA28(ctx, base);
95: 	// lwz r11,444(r31)
96: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
97: 	// lwz r10,28(r11)
98: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
99: 	// lwz r10,0(r10)
100: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
101: 	// stw r10,36(r11)
102: 	REX_STORE_U32(ctx.r11.u32 + 36, ctx.r10.u32);
103: 	// lwz r11,444(r31)
104: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
105: 	// lwz r4,32(r11)
106: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
107: 	// cmpwi cr6,r4,0
108: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
109: 	// stw r4,392(r31)
110: 	REX_STORE_U32(ctx.r31.u32 + 392, ctx.r4.u32);
111: 	// ble cr6,0x8243be38
112: 	if (!ctx.cr6.gt) goto loc_8243BE38;
113: 	// mr r3,r27
114: 	ctx.r3.u64 = ctx.r27.u64;
115: 	// bl 0x823ebf98
116: 	ctx.lr = 0x8243B65C;
117: 	sub_823EBF98(ctx, base);
118: loc_8243B65C:
119: 	// lwz r10,444(r31)
120: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
121: 	// li r30,0
122: 	ctx.r30.s64 = 0;
123: 	// lwz r11,36(r10)
124: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 36);
125: 	// lwz r10,28(r10)
126: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 28);
127: 	// cmplw cr6,r11,r10
128: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
129: 	// beq cr6,0x8243b678
130: 	if (ctx.cr6.eq) goto loc_8243B678;
131: 	// lwz r30,12(r11)
132: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
133: loc_8243B678:
134: 	// mr r4,r30
135: 	ctx.r4.u64 = ctx.r30.u64;
136: 	// stw r30,84(r1)
137: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r30.u32);
138: 	// mr r3,r31
139: 	ctx.r3.u64 = ctx.r31.u64;
140: 	// bl 0x8243b540
141: 	ctx.lr = 0x8243B688;
142: 	sub_8243B540(ctx, base);
143: 	// clrlwi. r11,r3,24
144: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
145: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
146: 	// beq 0x8243b6d0
147: 	if (ctx.cr0.eq) goto loc_8243B6D0;
148: 	// mr r3,r30
149: 	ctx.r3.u64 = ctx.r30.u64;
150: 	// bl 0x823c9c98
151: 	ctx.lr = 0x8243B698;
152: 	sub_823C9C98(ctx, base);
153: 	// cmplwi r3,0
154: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
155: 	// beq 0x8243b6d0
156: 	if (ctx.cr0.eq) goto loc_8243B6D0;
157: 	// mr r3,r30
158: 	ctx.r3.u64 = ctx.r30.u64;
159: 	// bl 0x823c8d50
160: 	ctx.lr = 0x8243B6A8;
161: 	sub_823C8D50(ctx, base);
162: 	// mr r5,r3
163: 	ctx.r5.u64 = ctx.r3.u64;
164: 	// li r4,256
165: 	ctx.r4.s64 = 256;
166: 	// addi r3,r1,96
167: 	ctx.r3.s64 = ctx.r1.s64 + 96;
168: 	// bl 0x823dc188
169: 	ctx.lr = 0x8243B6B8;
170: 	sub_823DC188(ctx, base);
171: 	// lbz r11,96(r1)
172: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 96);
173: 	// cmplwi r11,0
174: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
175: 	// beq 0x8243b6d0
176: 	if (ctx.cr0.eq) goto loc_8243B6D0;
177: 	// addi r4,r1,84
178: 	ctx.r4.s64 = ctx.r1.s64 + 84;
179: 	// mr r3,r27
180: 	ctx.r3.u64 = ctx.r27.u64;
181: 	// bl 0x824b96f8
182: 	ctx.lr = 0x8243B6D0;
183: 	sub_824B96F8(ctx, base);
184: loc_8243B6D0:
185: 	// lwz r30,444(r31)
186: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
187: 	// addi r3,r30,36
188: 	ctx.r3.s64 = ctx.r30.s64 + 36;
189: 	// bl 0x825b65c0
190: 	ctx.lr = 0x8243B6DC;
191: 	sub_825B65C0(ctx, base);
192: 	// lwz r10,28(r30)
193: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
194: 	// lwz r11,36(r30)
195: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
196: 	// subf r11,r11,r10
197: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
198: 	// addic r10,r11,-1
199: 	ctx.xer.ca = ctx.r11.u32 > 0;
200: 	ctx.r10.s64 = ctx.r11.s64 + -1;
201: 	// subfe r11,r10,r11
202: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
203: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
204: 	ctx.xer.ca = temp.u8;
205: 	// clrlwi. r11,r11,24
206: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
207: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
208: 	// bne 0x8243b65c
209: 	if (!ctx.cr0.eq) goto loc_8243B65C;
210: 	// b 0x8243be38
211: 	goto loc_8243BE38;
212: loc_8243B6FC:
213: 	// addi r28,r31,416
214: 	ctx.r28.s64 = ctx.r31.s64 + 416;
215: 	// mr r3,r28
216: 	ctx.r3.u64 = ctx.r28.u64;
217: 	// bl 0x824f6238
218: 	ctx.lr = 0x8243B708;
219: 	sub_824F6238(ctx, base);
220: 	// li r4,3
221: 	ctx.r4.s64 = 3;
222: 	// lwz r3,444(r31)
223: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
224: 	// bl 0x8243ca28
225: 	ctx.lr = 0x8243B714;
226: 	sub_8243CA28(ctx, base);
227: 	// lwz r11,444(r31)
228: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
229: 	// lwz r10,28(r11)
230: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
231: 	// lwz r10,0(r10)
232: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
233: 	// stw r10,36(r11)
234: 	REX_STORE_U32(ctx.r11.u32 + 36, ctx.r10.u32);
235: 	// lwz r11,444(r31)
236: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
237: 	// lwz r4,32(r11)
238: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
239: 	// cmpwi cr6,r4,0
240: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
241: 	// stw r4,392(r31)
242: 	REX_STORE_U32(ctx.r31.u32 + 392, ctx.r4.u32);
243: 	// ble cr6,0x8243be38
244: 	if (!ctx.cr6.gt) goto loc_8243BE38;
245: 	// mr r3,r27
246: 	ctx.r3.u64 = ctx.r27.u64;
247: 	// bl 0x823ebf98
248: 	ctx.lr = 0x8243B740;
249: 	sub_823EBF98(ctx, base);
250: 	// lis r11,-32227
251: 	ctx.r11.s64 = -2112028672;
252: 	// addi r29,r11,-21752
253: 	ctx.r29.s64 = ctx.r11.s64 + -21752;
254: loc_8243B748:
255: 	// lwz r10,444(r31)
256: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
257: 	// li r30,0
258: 	ctx.r30.s64 = 0;
259: 	// lwz r11,36(r10)
260: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 36);
261: 	// lwz r10,28(r10)
262: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 28);
263: 	// cmplw cr6,r11,r10
264: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
265: 	// beq cr6,0x8243b764
266: 	if (ctx.cr6.eq) goto loc_8243B764;
267: 	// lwz r30,12(r11)
268: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
269: loc_8243B764:
270: 	// mr r4,r30
271: 	ctx.r4.u64 = ctx.r30.u64;
272: 	// stw r30,80(r1)
273: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r30.u32);
274: 	// mr r3,r31
275: 	ctx.r3.u64 = ctx.r31.u64;
276: 	// bl 0x8243b540
277: 	ctx.lr = 0x8243B774;
278: 	sub_8243B540(ctx, base);
279: 	// clrlwi. r11,r3,24
280: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
281: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
282: 	// beq 0x8243b808
283: 	if (ctx.cr0.eq) goto loc_8243B808;
284: 	// mr r3,r30
285: 	ctx.r3.u64 = ctx.r30.u64;
286: 	// bl 0x823c9c98
287: 	ctx.lr = 0x8243B784;
288: 	sub_823C9C98(ctx, base);
289: 	// cmplwi r3,0
290: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
291: 	// beq 0x8243b808
292: 	if (ctx.cr0.eq) goto loc_8243B808;
293: 	// mr r3,r30
294: 	ctx.r3.u64 = ctx.r30.u64;
295: 	// bl 0x823c8d50
296: 	ctx.lr = 0x8243B794;
297: 	sub_823C8D50(ctx, base);
298: 	// mr r5,r3
299: 	ctx.r5.u64 = ctx.r3.u64;
300: 	// li r4,256
301: 	ctx.r4.s64 = 256;
302: 	// addi r3,r1,96
303: 	ctx.r3.s64 = ctx.r1.s64 + 96;
304: 	// bl 0x823dc188
305: 	ctx.lr = 0x8243B7A4;
306: 	sub_823DC188(ctx, base);
307: 	// lbz r11,96(r1)
308: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 96);
309: 	// cmplwi r11,0
310: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
311: 	// beq 0x8243b808
312: 	if (ctx.cr0.eq) goto loc_8243B808;
313: 	// mr r3,r30
314: 	ctx.r3.u64 = ctx.r30.u64;
315: 	// bl 0x823e0590
316: 	ctx.lr = 0x8243B7B8;
317: 	sub_823E0590(ctx, base);
318: 	// rlwinm r9,r3,2,0,29
319: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 2) & 0xFFFFFFFC;
320: 	// lwz r11,420(r31)
321: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 420);
322: 	// lwzx r9,r9,r29
323: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r29.u32);
324: 	// lwz r10,0(r11)
325: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
326: 	// stw r9,84(r1)
327: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r9.u32);
328: 	// b 0x8243b7e0
329: 	goto loc_8243B7E0;
330: loc_8243B7D0:
331: 	// lwz r8,8(r10)
332: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r10.u32 + 8);
333: 	// cmpw cr6,r8,r9
334: 	ctx.cr6.compare<int32_t>(ctx.r8.s32, ctx.r9.s32, ctx.xer);
335: 	// beq cr6,0x8243b7e8
336: 	if (ctx.cr6.eq) goto loc_8243B7E8;
337: 	// lwz r10,0(r10)
338: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
339: loc_8243B7E0:
340: 	// cmplw cr6,r10,r11
341: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
342: 	// bne cr6,0x8243b7d0
343: 	if (!ctx.cr6.eq) goto loc_8243B7D0;
344: loc_8243B7E8:
345: 	// cmplw cr6,r11,r10
346: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
347: 	// bne cr6,0x8243b7fc
348: 	if (!ctx.cr6.eq) goto loc_8243B7FC;
349: 	// addi r4,r1,84
350: 	ctx.r4.s64 = ctx.r1.s64 + 84;
351: 	// mr r3,r28
352: 	ctx.r3.u64 = ctx.r28.u64;
353: 	// bl 0x8228def0
354: 	ctx.lr = 0x8243B7FC;
355: 	sub_8228DEF0(ctx, base);
356: loc_8243B7FC:
357: 	// addi r4,r1,80
358: 	ctx.r4.s64 = ctx.r1.s64 + 80;
359: 	// mr r3,r27
360: 	ctx.r3.u64 = ctx.r27.u64;
361: 	// bl 0x824b96f8
362: 	ctx.lr = 0x8243B808;
363: 	sub_824B96F8(ctx, base);
364: loc_8243B808:
365: 	// lwz r30,444(r31)
366: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
367: 	// addi r3,r30,36
368: 	ctx.r3.s64 = ctx.r30.s64 + 36;
369: 	// bl 0x825b65c0
370: 	ctx.lr = 0x8243B814;
371: 	sub_825B65C0(ctx, base);
372: 	// lwz r10,28(r30)
373: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
374: 	// lwz r11,36(r30)
375: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
376: 	// subf r11,r11,r10
377: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
378: 	// addic r10,r11,-1
379: 	ctx.xer.ca = ctx.r11.u32 > 0;
380: 	ctx.r10.s64 = ctx.r11.s64 + -1;
381: 	// subfe r11,r10,r11
382: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
383: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
384: 	ctx.xer.ca = temp.u8;
385: 	// clrlwi. r11,r11,24
386: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
387: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
388: 	// bne 0x8243b748
389: 	if (!ctx.cr0.eq) goto loc_8243B748;
390: 	// b 0x8243be38
391: 	goto loc_8243BE38;
392: loc_8243B834:
393: 	// li r4,4
394: 	ctx.r4.s64 = 4;
395: 	// lwz r3,444(r31)
396: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
397: 	// bl 0x8243ca28
398: 	ctx.lr = 0x8243B840;
399: 	sub_8243CA28(ctx, base);
400: 	// lwz r11,444(r31)
401: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
402: 	// lwz r10,28(r11)
403: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
404: 	// lwz r10,0(r10)
405: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
406: 	// stw r10,36(r11)
407: 	REX_STORE_U32(ctx.r11.u32 + 36, ctx.r10.u32);
408: 	// lwz r11,444(r31)
409: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
410: 	// lwz r4,32(r11)
411: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
412: 	// cmpwi cr6,r4,0
413: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
414: 	// stw r4,392(r31)
415: 	REX_STORE_U32(ctx.r31.u32 + 392, ctx.r4.u32);
416: 	// ble cr6,0x8243be38
417: 	if (!ctx.cr6.gt) goto loc_8243BE38;
418: 	// mr r3,r27
419: 	ctx.r3.u64 = ctx.r27.u64;
420: 	// bl 0x823ebf98
421: 	ctx.lr = 0x8243B86C;
422: 	sub_823EBF98(ctx, base);
423: loc_8243B86C:
424: 	// lwz r10,444(r31)
425: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
426: 	// li r30,0
427: 	ctx.r30.s64 = 0;
428: 	// lwz r11,36(r10)
429: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 36);
430: 	// lwz r10,28(r10)
431: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 28);
432: 	// cmplw cr6,r11,r10
433: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
434: 	// beq cr6,0x8243b888
435: 	if (ctx.cr6.eq) goto loc_8243B888;
436: 	// lwz r30,12(r11)
437: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
438: loc_8243B888:
439: 	// mr r3,r30
440: 	ctx.r3.u64 = ctx.r30.u64;
441: 	// stw r30,80(r1)
442: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r30.u32);
443: 	// bl 0x823c96c8
444: 	ctx.lr = 0x8243B894;
445: 	sub_823C96C8(ctx, base);
446: 	// cmpwi cr6,r3,2
447: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
448: 	// bne cr6,0x8243b8f0
449: 	if (!ctx.cr6.eq) goto loc_8243B8F0;
450: 	// mr r4,r30
451: 	ctx.r4.u64 = ctx.r30.u64;
452: 	// mr r3,r31
453: 	ctx.r3.u64 = ctx.r31.u64;
454: 	// bl 0x8243b540
455: 	ctx.lr = 0x8243B8A8;
456: 	sub_8243B540(ctx, base);
457: 	// clrlwi. r11,r3,24
458: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
459: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
460: 	// beq 0x8243b8f0
461: 	if (ctx.cr0.eq) goto loc_8243B8F0;
462: 	// mr r3,r30
463: 	ctx.r3.u64 = ctx.r30.u64;
464: 	// bl 0x823c9c98
465: 	ctx.lr = 0x8243B8B8;
466: 	sub_823C9C98(ctx, base);
467: 	// cmplwi r3,0
468: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
469: 	// beq 0x8243b8f0
470: 	if (ctx.cr0.eq) goto loc_8243B8F0;
471: 	// mr r3,r30
472: 	ctx.r3.u64 = ctx.r30.u64;
473: 	// bl 0x823c8d50
474: 	ctx.lr = 0x8243B8C8;
475: 	sub_823C8D50(ctx, base);
476: 	// mr r5,r3
477: 	ctx.r5.u64 = ctx.r3.u64;
478: 	// li r4,256
479: 	ctx.r4.s64 = 256;
480: 	// addi r3,r1,96
481: 	ctx.r3.s64 = ctx.r1.s64 + 96;
482: 	// bl 0x823dc188
483: 	ctx.lr = 0x8243B8D8;
484: 	sub_823DC188(ctx, base);
485: 	// lbz r11,96(r1)
486: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 96);
487: 	// cmplwi r11,0
488: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
489: 	// beq 0x8243b8f0
490: 	if (ctx.cr0.eq) goto loc_8243B8F0;
491: 	// addi r4,r1,80
492: 	ctx.r4.s64 = ctx.r1.s64 + 80;
493: 	// mr r3,r27
494: 	ctx.r3.u64 = ctx.r27.u64;
495: 	// bl 0x824b96f8
496: 	ctx.lr = 0x8243B8F0;
497: 	sub_824B96F8(ctx, base);
498: loc_8243B8F0:
499: 	// lwz r30,444(r31)
500: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
501: 	// addi r3,r30,36
502: 	ctx.r3.s64 = ctx.r30.s64 + 36;
503: 	// bl 0x825b65c0
504: 	ctx.lr = 0x8243B8FC;
505: 	sub_825B65C0(ctx, base);
506: 	// lwz r10,28(r30)
507: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
508: 	// lwz r11,36(r30)
509: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
510: 	// subf r11,r11,r10
511: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
512: 	// addic r10,r11,-1
513: 	ctx.xer.ca = ctx.r11.u32 > 0;
514: 	ctx.r10.s64 = ctx.r11.s64 + -1;
515: 	// subfe r11,r10,r11
516: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
517: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
518: 	ctx.xer.ca = temp.u8;
519: 	// clrlwi. r11,r11,24
520: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
521: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
522: 	// bne 0x8243b86c
523: 	if (!ctx.cr0.eq) goto loc_8243B86C;
524: 	// b 0x8243be38
525: 	goto loc_8243BE38;
526: loc_8243B91C:
527: 	// li r4,4
528: 	ctx.r4.s64 = 4;
529: 	// lwz r3,444(r31)
530: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
531: 	// bl 0x8243ca28
532: 	ctx.lr = 0x8243B928;
533: 	sub_8243CA28(ctx, base);
534: 	// lwz r11,444(r31)
535: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
536: 	// lwz r10,28(r11)
537: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
538: 	// lwz r10,0(r10)
539: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
540: 	// stw r10,36(r11)
541: 	REX_STORE_U32(ctx.r11.u32 + 36, ctx.r10.u32);
542: 	// lwz r11,444(r31)
543: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
544: 	// lwz r4,32(r11)
545: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
546: 	// cmpwi cr6,r4,0
547: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
548: 	// stw r4,392(r31)
549: 	REX_STORE_U32(ctx.r31.u32 + 392, ctx.r4.u32);
550: 	// ble cr6,0x8243be38
551: 	if (!ctx.cr6.gt) goto loc_8243BE38;
552: 	// mr r3,r27
553: 	ctx.r3.u64 = ctx.r27.u64;
554: 	// bl 0x823ebf98
555: 	ctx.lr = 0x8243B954;
556: 	sub_823EBF98(ctx, base);
557: loc_8243B954:
558: 	// lwz r10,444(r31)
559: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
560: 	// li r30,0
561: 	ctx.r30.s64 = 0;
562: 	// lwz r11,36(r10)
563: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 36);
564: 	// lwz r10,28(r10)
565: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 28);
566: 	// cmplw cr6,r11,r10
567: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
568: 	// beq cr6,0x8243b970
569: 	if (ctx.cr6.eq) goto loc_8243B970;
570: 	// lwz r30,12(r11)
571: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
572: loc_8243B970:
573: 	// mr r3,r30
574: 	ctx.r3.u64 = ctx.r30.u64;
575: 	// stw r30,80(r1)
576: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r30.u32);
577: 	// bl 0x823c96c8
578: 	ctx.lr = 0x8243B97C;
579: 	sub_823C96C8(ctx, base);
580: 	// cmpwi cr6,r3,3
581: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 3, ctx.xer);
582: 	// bne cr6,0x8243b9d8
583: 	if (!ctx.cr6.eq) goto loc_8243B9D8;
584: 	// mr r4,r30
585: 	ctx.r4.u64 = ctx.r30.u64;
586: 	// mr r3,r31
587: 	ctx.r3.u64 = ctx.r31.u64;
588: 	// bl 0x8243b540
589: 	ctx.lr = 0x8243B990;
590: 	sub_8243B540(ctx, base);
591: 	// clrlwi. r11,r3,24
592: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
593: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
594: 	// beq 0x8243b9d8
595: 	if (ctx.cr0.eq) goto loc_8243B9D8;
596: 	// mr r3,r30
597: 	ctx.r3.u64 = ctx.r30.u64;
598: 	// bl 0x823c9c98
599: 	ctx.lr = 0x8243B9A0;
600: 	sub_823C9C98(ctx, base);
601: 	// cmplwi r3,0
602: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
603: 	// beq 0x8243b9d8
604: 	if (ctx.cr0.eq) goto loc_8243B9D8;
605: 	// mr r3,r30
606: 	ctx.r3.u64 = ctx.r30.u64;
607: 	// bl 0x823c8d50
608: 	ctx.lr = 0x8243B9B0;
609: 	sub_823C8D50(ctx, base);
610: 	// mr r5,r3
611: 	ctx.r5.u64 = ctx.r3.u64;
612: 	// li r4,256
613: 	ctx.r4.s64 = 256;
614: 	// addi r3,r1,96
615: 	ctx.r3.s64 = ctx.r1.s64 + 96;
616: 	// bl 0x823dc188
617: 	ctx.lr = 0x8243B9C0;
618: 	sub_823DC188(ctx, base);
619: 	// lbz r11,96(r1)
620: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 96);
621: 	// cmplwi r11,0
622: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
623: 	// beq 0x8243b9d8
624: 	if (ctx.cr0.eq) goto loc_8243B9D8;
625: 	// addi r4,r1,80
626: 	ctx.r4.s64 = ctx.r1.s64 + 80;
627: 	// mr r3,r27
628: 	ctx.r3.u64 = ctx.r27.u64;
629: 	// bl 0x824b96f8
630: 	ctx.lr = 0x8243B9D8;
631: 	sub_824B96F8(ctx, base);
632: loc_8243B9D8:
633: 	// lwz r30,444(r31)
634: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
635: 	// addi r3,r30,36
636: 	ctx.r3.s64 = ctx.r30.s64 + 36;
637: 	// bl 0x825b65c0
638: 	ctx.lr = 0x8243B9E4;
639: 	sub_825B65C0(ctx, base);
640: 	// lwz r10,28(r30)
641: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
642: 	// lwz r11,36(r30)
643: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
644: 	// subf r11,r11,r10
645: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
646: 	// addic r10,r11,-1
647: 	ctx.xer.ca = ctx.r11.u32 > 0;
648: 	ctx.r10.s64 = ctx.r11.s64 + -1;
649: 	// subfe r11,r10,r11
650: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
651: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
652: 	ctx.xer.ca = temp.u8;
653: 	// clrlwi. r11,r11,24
654: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
655: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
656: 	// bne 0x8243b954
657: 	if (!ctx.cr0.eq) goto loc_8243B954;
658: 	// b 0x8243be38
659: 	goto loc_8243BE38;
660: loc_8243BA04:
661: 	// li r4,4
662: 	ctx.r4.s64 = 4;
663: 	// lwz r3,444(r31)
664: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
665: 	// bl 0x8243ca28
666: 	ctx.lr = 0x8243BA10;
667: 	sub_8243CA28(ctx, base);
668: 	// lwz r11,444(r31)
669: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
670: 	// lwz r10,28(r11)
671: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
672: 	// lwz r10,0(r10)
673: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
674: 	// stw r10,36(r11)
675: 	REX_STORE_U32(ctx.r11.u32 + 36, ctx.r10.u32);
676: 	// lwz r11,444(r31)
677: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
678: 	// lwz r4,32(r11)
679: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
680: 	// cmpwi cr6,r4,0
681: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
682: 	// stw r4,392(r31)
683: 	REX_STORE_U32(ctx.r31.u32 + 392, ctx.r4.u32);
684: 	// ble cr6,0x8243be38
685: 	if (!ctx.cr6.gt) goto loc_8243BE38;
686: 	// mr r3,r27
687: 	ctx.r3.u64 = ctx.r27.u64;
688: 	// bl 0x823ebf98
689: 	ctx.lr = 0x8243BA3C;
690: 	sub_823EBF98(ctx, base);
691: loc_8243BA3C:
692: 	// lwz r10,444(r31)
693: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
694: 	// li r30,0
695: 	ctx.r30.s64 = 0;
696: 	// lwz r11,36(r10)
697: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 36);
698: 	// lwz r10,28(r10)
699: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 28);
700: 	// cmplw cr6,r11,r10
701: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
702: 	// beq cr6,0x8243ba58
703: 	if (ctx.cr6.eq) goto loc_8243BA58;
704: 	// lwz r30,12(r11)
705: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
706: loc_8243BA58:
707: 	// mr r3,r30
708: 	ctx.r3.u64 = ctx.r30.u64;
709: 	// stw r30,80(r1)
710: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r30.u32);
711: 	// bl 0x823c96c8
712: 	ctx.lr = 0x8243BA64;
713: 	sub_823C96C8(ctx, base);
714: 	// cmpwi cr6,r3,5
715: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 5, ctx.xer);
716: 	// bne cr6,0x8243bac0
717: 	if (!ctx.cr6.eq) goto loc_8243BAC0;
718: 	// mr r4,r30
719: 	ctx.r4.u64 = ctx.r30.u64;
720: 	// mr r3,r31
721: 	ctx.r3.u64 = ctx.r31.u64;
722: 	// bl 0x8243b540
723: 	ctx.lr = 0x8243BA78;
724: 	sub_8243B540(ctx, base);
725: 	// clrlwi. r11,r3,24
726: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
727: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
728: 	// beq 0x8243bac0
729: 	if (ctx.cr0.eq) goto loc_8243BAC0;
730: 	// mr r3,r30
731: 	ctx.r3.u64 = ctx.r30.u64;
732: 	// bl 0x823c9c98
733: 	ctx.lr = 0x8243BA88;
734: 	sub_823C9C98(ctx, base);
735: 	// cmplwi r3,0
736: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
737: 	// beq 0x8243bac0
738: 	if (ctx.cr0.eq) goto loc_8243BAC0;
739: 	// mr r3,r30
740: 	ctx.r3.u64 = ctx.r30.u64;
741: 	// bl 0x823c8d50
742: 	ctx.lr = 0x8243BA98;
743: 	sub_823C8D50(ctx, base);
744: 	// mr r5,r3
745: 	ctx.r5.u64 = ctx.r3.u64;
746: 	// li r4,256
747: 	ctx.r4.s64 = 256;
748: 	// addi r3,r1,96
749: 	ctx.r3.s64 = ctx.r1.s64 + 96;
750: 	// bl 0x823dc188
751: 	ctx.lr = 0x8243BAA8;
752: 	sub_823DC188(ctx, base);
753: 	// lbz r11,96(r1)
754: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 96);
755: 	// cmplwi r11,0
756: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
757: 	// beq 0x8243bac0
758: 	if (ctx.cr0.eq) goto loc_8243BAC0;
759: 	// addi r4,r1,80
760: 	ctx.r4.s64 = ctx.r1.s64 + 80;
761: 	// mr r3,r27
762: 	ctx.r3.u64 = ctx.r27.u64;
763: 	// bl 0x824b96f8
764: 	ctx.lr = 0x8243BAC0;
765: 	sub_824B96F8(ctx, base);
766: loc_8243BAC0:
767: 	// lwz r30,444(r31)
768: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
769: 	// addi r3,r30,36
770: 	ctx.r3.s64 = ctx.r30.s64 + 36;
771: 	// bl 0x825b65c0
772: 	ctx.lr = 0x8243BACC;
773: 	sub_825B65C0(ctx, base);
774: 	// lwz r10,28(r30)
775: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
776: 	// lwz r11,36(r30)
777: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
778: 	// subf r11,r11,r10
779: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
780: 	// addic r10,r11,-1
781: 	ctx.xer.ca = ctx.r11.u32 > 0;
782: 	ctx.r10.s64 = ctx.r11.s64 + -1;
783: 	// subfe r11,r10,r11
784: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
785: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
786: 	ctx.xer.ca = temp.u8;
787: 	// clrlwi. r11,r11,24
788: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
789: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
790: 	// bne 0x8243ba3c
791: 	if (!ctx.cr0.eq) goto loc_8243BA3C;
792: 	// b 0x8243be38
793: 	goto loc_8243BE38;
794: loc_8243BAEC:
795: 	// li r4,4
796: 	ctx.r4.s64 = 4;
797: 	// lwz r3,444(r31)
798: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
799: 	// bl 0x8243ca28
800: 	ctx.lr = 0x8243BAF8;
801: 	sub_8243CA28(ctx, base);
802: 	// lwz r11,444(r31)
803: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
804: 	// lwz r10,28(r11)
805: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
806: 	// lwz r10,0(r10)
807: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
808: 	// stw r10,36(r11)
809: 	REX_STORE_U32(ctx.r11.u32 + 36, ctx.r10.u32);
810: 	// lwz r11,444(r31)
811: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
812: 	// lwz r4,32(r11)
813: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
814: 	// cmpwi cr6,r4,0
815: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
816: 	// stw r4,392(r31)
817: 	REX_STORE_U32(ctx.r31.u32 + 392, ctx.r4.u32);
818: 	// ble cr6,0x8243be38
819: 	if (!ctx.cr6.gt) goto loc_8243BE38;
820: 	// mr r3,r27
821: 	ctx.r3.u64 = ctx.r27.u64;
822: 	// bl 0x823ebf98
823: 	ctx.lr = 0x8243BB24;
824: 	sub_823EBF98(ctx, base);
825: loc_8243BB24:
826: 	// lwz r10,444(r31)
827: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
828: 	// li r30,0
829: 	ctx.r30.s64 = 0;
830: 	// lwz r11,36(r10)
831: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 36);
832: 	// lwz r10,28(r10)
833: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 28);
834: 	// cmplw cr6,r11,r10
835: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
836: 	// beq cr6,0x8243bb40
837: 	if (ctx.cr6.eq) goto loc_8243BB40;
838: 	// lwz r30,12(r11)
839: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
840: loc_8243BB40:
841: 	// mr r3,r30
842: 	ctx.r3.u64 = ctx.r30.u64;
843: 	// stw r30,80(r1)
844: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r30.u32);
845: 	// bl 0x823c96c8
846: 	ctx.lr = 0x8243BB4C;
847: 	sub_823C96C8(ctx, base);
848: 	// cmpwi cr6,r3,4
849: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 4, ctx.xer);
850: 	// bne cr6,0x8243bba8
851: 	if (!ctx.cr6.eq) goto loc_8243BBA8;
852: 	// mr r4,r30
853: 	ctx.r4.u64 = ctx.r30.u64;
854: 	// mr r3,r31
855: 	ctx.r3.u64 = ctx.r31.u64;
856: 	// bl 0x8243b540
857: 	ctx.lr = 0x8243BB60;
858: 	sub_8243B540(ctx, base);
859: 	// clrlwi. r11,r3,24
860: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
861: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
862: 	// beq 0x8243bba8
863: 	if (ctx.cr0.eq) goto loc_8243BBA8;
864: 	// mr r3,r30
865: 	ctx.r3.u64 = ctx.r30.u64;
866: 	// bl 0x823c9c98
867: 	ctx.lr = 0x8243BB70;
868: 	sub_823C9C98(ctx, base);
869: 	// cmplwi r3,0
870: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
871: 	// beq 0x8243bba8
872: 	if (ctx.cr0.eq) goto loc_8243BBA8;
873: 	// mr r3,r30
874: 	ctx.r3.u64 = ctx.r30.u64;
875: 	// bl 0x823c8d50
876: 	ctx.lr = 0x8243BB80;
877: 	sub_823C8D50(ctx, base);
878: 	// mr r5,r3
879: 	ctx.r5.u64 = ctx.r3.u64;
880: 	// li r4,256
881: 	ctx.r4.s64 = 256;
882: 	// addi r3,r1,96
883: 	ctx.r3.s64 = ctx.r1.s64 + 96;
884: 	// bl 0x823dc188
885: 	ctx.lr = 0x8243BB90;
886: 	sub_823DC188(ctx, base);
887: 	// lbz r11,96(r1)
888: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 96);
889: 	// cmplwi r11,0
890: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
891: 	// beq 0x8243bba8
892: 	if (ctx.cr0.eq) goto loc_8243BBA8;
893: 	// addi r4,r1,80
894: 	ctx.r4.s64 = ctx.r1.s64 + 80;
895: 	// mr r3,r27
896: 	ctx.r3.u64 = ctx.r27.u64;
897: 	// bl 0x824b96f8
898: 	ctx.lr = 0x8243BBA8;
899: 	sub_824B96F8(ctx, base);
900: loc_8243BBA8:
901: 	// lwz r30,444(r31)
902: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
903: 	// addi r3,r30,36
904: 	ctx.r3.s64 = ctx.r30.s64 + 36;
905: 	// bl 0x825b65c0
906: 	ctx.lr = 0x8243BBB4;
907: 	sub_825B65C0(ctx, base);
908: 	// lwz r10,28(r30)
909: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
910: 	// lwz r11,36(r30)
911: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
912: 	// subf r11,r11,r10
913: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
914: 	// addic r10,r11,-1
915: 	ctx.xer.ca = ctx.r11.u32 > 0;
916: 	ctx.r10.s64 = ctx.r11.s64 + -1;
917: 	// subfe r11,r10,r11
918: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
919: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
920: 	ctx.xer.ca = temp.u8;
921: 	// clrlwi. r11,r11,24
922: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
923: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
924: 	// bne 0x8243bb24
925: 	if (!ctx.cr0.eq) goto loc_8243BB24;
926: 	// b 0x8243be38
927: 	goto loc_8243BE38;
928: loc_8243BBD4:
929: 	// li r4,4
930: 	ctx.r4.s64 = 4;
931: 	// lwz r3,444(r31)
932: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
933: 	// bl 0x8243ca28
934: 	ctx.lr = 0x8243BBE0;
935: 	sub_8243CA28(ctx, base);
936: 	// lwz r11,444(r31)
937: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
938: 	// lwz r10,28(r11)
939: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
940: 	// lwz r10,0(r10)
941: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
942: 	// stw r10,36(r11)
943: 	REX_STORE_U32(ctx.r11.u32 + 36, ctx.r10.u32);
944: 	// lwz r11,444(r31)
945: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
946: 	// lwz r4,32(r11)
947: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
948: 	// cmpwi cr6,r4,0
949: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
950: 	// stw r4,392(r31)
951: 	REX_STORE_U32(ctx.r31.u32 + 392, ctx.r4.u32);
952: 	// ble cr6,0x8243be38
953: 	if (!ctx.cr6.gt) goto loc_8243BE38;
954: 	// mr r3,r27
955: 	ctx.r3.u64 = ctx.r27.u64;
956: 	// bl 0x823ebf98
957: 	ctx.lr = 0x8243BC0C;
958: 	sub_823EBF98(ctx, base);
959: loc_8243BC0C:
960: 	// lwz r10,444(r31)
961: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
962: 	// li r30,0
963: 	ctx.r30.s64 = 0;
964: 	// lwz r11,36(r10)
965: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 36);
966: 	// lwz r10,28(r10)
967: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 28);
968: 	// cmplw cr6,r11,r10
969: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
970: 	// beq cr6,0x8243bc28
971: 	if (ctx.cr6.eq) goto loc_8243BC28;
972: 	// lwz r30,12(r11)
973: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
974: loc_8243BC28:
975: 	// mr r3,r30
976: 	ctx.r3.u64 = ctx.r30.u64;
977: 	// stw r30,80(r1)
978: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r30.u32);
979: 	// bl 0x823c96c8
980: 	ctx.lr = 0x8243BC34;
981: 	sub_823C96C8(ctx, base);
982: 	// cmpwi cr6,r3,6
983: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 6, ctx.xer);
984: 	// bne cr6,0x8243bc90
985: 	if (!ctx.cr6.eq) goto loc_8243BC90;
986: 	// mr r4,r30
987: 	ctx.r4.u64 = ctx.r30.u64;
988: 	// mr r3,r31
989: 	ctx.r3.u64 = ctx.r31.u64;
990: 	// bl 0x8243b540
991: 	ctx.lr = 0x8243BC48;
992: 	sub_8243B540(ctx, base);
993: 	// clrlwi. r11,r3,24
994: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
995: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
996: 	// beq 0x8243bc90
997: 	if (ctx.cr0.eq) goto loc_8243BC90;
998: 	// mr r3,r30
999: 	ctx.r3.u64 = ctx.r30.u64;
1000: 	// bl 0x823c9c98
1001: 	ctx.lr = 0x8243BC58;
1002: 	sub_823C9C98(ctx, base);
1003: 	// cmplwi r3,0
1004: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1005: 	// beq 0x8243bc90
1006: 	if (ctx.cr0.eq) goto loc_8243BC90;
1007: 	// mr r3,r30
1008: 	ctx.r3.u64 = ctx.r30.u64;
1009: 	// bl 0x823c8d50
1010: 	ctx.lr = 0x8243BC68;
1011: 	sub_823C8D50(ctx, base);
1012: 	// mr r5,r3
1013: 	ctx.r5.u64 = ctx.r3.u64;
1014: 	// li r4,256
1015: 	ctx.r4.s64 = 256;
1016: 	// addi r3,r1,96
1017: 	ctx.r3.s64 = ctx.r1.s64 + 96;
1018: 	// bl 0x823dc188
1019: 	ctx.lr = 0x8243BC78;
1020: 	sub_823DC188(ctx, base);
1021: 	// lbz r11,96(r1)
1022: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 96);
1023: 	// cmplwi r11,0
1024: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1025: 	// beq 0x8243bc90
1026: 	if (ctx.cr0.eq) goto loc_8243BC90;
1027: 	// addi r4,r1,80
1028: 	ctx.r4.s64 = ctx.r1.s64 + 80;
1029: 	// mr r3,r27
1030: 	ctx.r3.u64 = ctx.r27.u64;
1031: 	// bl 0x824b96f8
1032: 	ctx.lr = 0x8243BC90;
1033: 	sub_824B96F8(ctx, base);
1034: loc_8243BC90:
1035: 	// lwz r30,444(r31)
1036: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
1037: 	// addi r3,r30,36
1038: 	ctx.r3.s64 = ctx.r30.s64 + 36;
1039: 	// bl 0x825b65c0
1040: 	ctx.lr = 0x8243BC9C;
1041: 	sub_825B65C0(ctx, base);
1042: 	// lwz r10,28(r30)
1043: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
1044: 	// lwz r11,36(r30)
1045: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
1046: 	// subf r11,r11,r10
1047: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
1048: 	// addic r10,r11,-1
1049: 	ctx.xer.ca = ctx.r11.u32 > 0;
1050: 	ctx.r10.s64 = ctx.r11.s64 + -1;
1051: 	// subfe r11,r10,r11
1052: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
1053: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
1054: 	ctx.xer.ca = temp.u8;
1055: 	// clrlwi. r11,r11,24
1056: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
1057: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
1058: 	// bne 0x8243bc0c
1059: 	if (!ctx.cr0.eq) goto loc_8243BC0C;
1060: 	// b 0x8243be38
1061: 	goto loc_8243BE38;
1062: loc_8243BCBC:
1063: 	// li r28,0
1064: 	ctx.r28.s64 = 0;
1065: loc_8243BCC0:
1066: 	// lwz r30,444(r31)
1067: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
1068: 	// addi r3,r30,12
1069: 	ctx.r3.s64 = ctx.r30.s64 + 12;
1070: 	// bl 0x82596378
1071: 	ctx.lr = 0x8243BCCC;
1072: 	sub_82596378(ctx, base);
1073: 	// addi r29,r30,24
1074: 	ctx.r29.s64 = ctx.r30.s64 + 24;
1075: 	// mr r3,r29
1076: 	ctx.r3.u64 = ctx.r29.u64;
1077: 	// bl 0x82596378
1078: 	ctx.lr = 0x8243BCD8;
1079: 	sub_82596378(ctx, base);
1080: 	// mr r4,r30
1081: 	ctx.r4.u64 = ctx.r30.u64;
1082: 	// mr r3,r29
1083: 	ctx.r3.u64 = ctx.r29.u64;
1084: 	// bl 0x823ec1b8
1085: 	ctx.lr = 0x8243BCE4;
1086: 	sub_823EC1B8(ctx, base);
1087: 	// lwz r11,28(r30)
1088: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
1089: 	// cmplwi cr6,r28,8
1090: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 8, ctx.xer);
1091: 	// lwz r11,0(r11)
1092: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
1093: 	// stw r11,36(r30)
1094: 	REX_STORE_U32(ctx.r30.u32 + 36, ctx.r11.u32);
1095: 	// bgt cr6,0x8243bd6c
1096: 	if (ctx.cr6.gt) goto loc_8243BD6C;
1097: 	// mtctr r28
1098: 	ctx.ctr.u64 = ctx.r28.u64;
1099: 	// cmpwi cr6,r28,0
1100: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, 0, ctx.xer);
1101: 	// bdzf 4*cr6+eq,0x8243bd28
1102: 	--ctx.ctr.u64;
1103: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243BD28;
1104: 	// bdzf 4*cr6+eq,0x8243bd30
1105: 	--ctx.ctr.u64;
1106: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243BD30;
1107: 	// bdzf 4*cr6+eq,0x8243bd38
1108: 	--ctx.ctr.u64;
1109: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243BD38;
1110: 	// bdzf 4*cr6+eq,0x8243bd40
1111: 	--ctx.ctr.u64;
1112: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243BD40;
1113: 	// bdzf 4*cr6+eq,0x8243bd48
1114: 	--ctx.ctr.u64;
1115: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243BD48;
1116: 	// bdzf 4*cr6+eq,0x8243bd50
1117: 	--ctx.ctr.u64;
1118: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243BD50;
1119: 	// bdzf 4*cr6+eq,0x8243bd58
1120: 	--ctx.ctr.u64;
1121: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_8243BD58;
1122: 	// bne cr6,0x8243bd60
1123: 	if (!ctx.cr6.eq) goto loc_8243BD60;
1124: 	// li r4,5
1125: 	ctx.r4.s64 = 5;
1126: 	// b 0x8243bd64
1127: 	goto loc_8243BD64;
1128: loc_8243BD28:
1129: 	// li r4,6
1130: 	ctx.r4.s64 = 6;
1131: 	// b 0x8243bd64
1132: 	goto loc_8243BD64;
1133: loc_8243BD30:
1134: 	// li r4,7
1135: 	ctx.r4.s64 = 7;
1136: 	// b 0x8243bd64
1137: 	goto loc_8243BD64;
1138: loc_8243BD38:
1139: 	// li r4,8
1140: 	ctx.r4.s64 = 8;
1141: 	// b 0x8243bd64
1142: 	goto loc_8243BD64;
1143: loc_8243BD40:
1144: 	// li r4,9
1145: 	ctx.r4.s64 = 9;
1146: 	// b 0x8243bd64
1147: 	goto loc_8243BD64;
1148: loc_8243BD48:
1149: 	// li r4,10
1150: 	ctx.r4.s64 = 10;
1151: 	// b 0x8243bd64
1152: 	goto loc_8243BD64;
1153: loc_8243BD50:
1154: 	// li r4,11
1155: 	ctx.r4.s64 = 11;
1156: 	// b 0x8243bd64
1157: 	goto loc_8243BD64;
1158: loc_8243BD58:
1159: 	// li r4,12
1160: 	ctx.r4.s64 = 12;
1161: 	// b 0x8243bd64
1162: 	goto loc_8243BD64;
1163: loc_8243BD60:
1164: 	// li r4,15
1165: 	ctx.r4.s64 = 15;
1166: loc_8243BD64:
1167: 	// lwz r3,444(r31)
1168: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
1169: 	// bl 0x8243ca28
1170: 	ctx.lr = 0x8243BD6C;
1171: 	sub_8243CA28(ctx, base);
1172: loc_8243BD6C:
1173: 	// lwz r11,444(r31)
1174: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
1175: 	// lwz r10,28(r11)
1176: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
1177: 	// lwz r10,0(r10)
1178: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
1179: 	// stw r10,36(r11)
1180: 	REX_STORE_U32(ctx.r11.u32 + 36, ctx.r10.u32);
1181: 	// lwz r11,444(r31)
1182: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
1183: 	// lwz r11,32(r11)
1184: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
1185: 	// cmpwi cr6,r11,0
1186: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
1187: 	// stw r11,392(r31)
1188: 	REX_STORE_U32(ctx.r31.u32 + 392, ctx.r11.u32);
1189: 	// ble cr6,0x8243be2c
1190: 	if (!ctx.cr6.gt) goto loc_8243BE2C;
1191: loc_8243BD90:
1192: 	// lwz r10,444(r31)
1193: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
1194: 	// li r30,0
1195: 	ctx.r30.s64 = 0;
1196: 	// lwz r11,36(r10)
1197: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 36);
1198: 	// lwz r10,28(r10)
1199: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 28);
1200: 	// cmplw cr6,r11,r10
1201: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
1202: 	// beq cr6,0x8243bdac
1203: 	if (ctx.cr6.eq) goto loc_8243BDAC;
1204: 	// lwz r30,12(r11)
1205: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
1206: loc_8243BDAC:
1207: 	// mr r4,r30
1208: 	ctx.r4.u64 = ctx.r30.u64;
1209: 	// stw r30,80(r1)
1210: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r30.u32);
1211: 	// mr r3,r31
1212: 	ctx.r3.u64 = ctx.r31.u64;
1213: 	// bl 0x8243b540
1214: 	ctx.lr = 0x8243BDBC;
1215: 	sub_8243B540(ctx, base);
1216: 	// clrlwi. r11,r3,24
1217: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
1218: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
1219: 	// beq 0x8243be04
1220: 	if (ctx.cr0.eq) goto loc_8243BE04;
1221: 	// mr r3,r30
1222: 	ctx.r3.u64 = ctx.r30.u64;
1223: 	// bl 0x823c9c98
1224: 	ctx.lr = 0x8243BDCC;
1225: 	sub_823C9C98(ctx, base);
1226: 	// cmplwi r3,0
1227: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
1228: 	// beq 0x8243be04
1229: 	if (ctx.cr0.eq) goto loc_8243BE04;
1230: 	// mr r3,r30
1231: 	ctx.r3.u64 = ctx.r30.u64;
1232: 	// bl 0x823c8d50
1233: 	ctx.lr = 0x8243BDDC;
1234: 	sub_823C8D50(ctx, base);
1235: 	// mr r5,r3
1236: 	ctx.r5.u64 = ctx.r3.u64;
1237: 	// li r4,256
1238: 	ctx.r4.s64 = 256;
1239: 	// addi r3,r1,96
1240: 	ctx.r3.s64 = ctx.r1.s64 + 96;
1241: 	// bl 0x823dc188
1242: 	ctx.lr = 0x8243BDEC;
1243: 	sub_823DC188(ctx, base);
1244: 	// lbz r11,96(r1)
1245: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 96);
1246: 	// cmplwi r11,0
1247: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1248: 	// beq 0x8243be04
1249: 	if (ctx.cr0.eq) goto loc_8243BE04;
1250: 	// addi r4,r1,80
1251: 	ctx.r4.s64 = ctx.r1.s64 + 80;
1252: 	// mr r3,r27
1253: 	ctx.r3.u64 = ctx.r27.u64;
1254: 	// bl 0x824b96f8
1255: 	ctx.lr = 0x8243BE04;
1256: 	sub_824B96F8(ctx, base);
1257: loc_8243BE04:
1258: 	// lwz r30,444(r31)
1259: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
1260: 	// addi r3,r30,36
1261: 	ctx.r3.s64 = ctx.r30.s64 + 36;
1262: 	// bl 0x825b65c0
1263: 	ctx.lr = 0x8243BE10;
1264: 	sub_825B65C0(ctx, base);
1265: 	// lwz r10,28(r30)
1266: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
1267: 	// lwz r11,36(r30)
1268: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
1269: 	// subf r11,r11,r10
1270: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
1271: 	// addic r10,r11,-1
1272: 	ctx.xer.ca = ctx.r11.u32 > 0;
1273: 	ctx.r10.s64 = ctx.r11.s64 + -1;
1274: 	// subfe r11,r10,r11
1275: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
1276: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
1277: 	ctx.xer.ca = temp.u8;
1278: 	// clrlwi. r11,r11,24
1279: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
1280: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
1281: 	// bne 0x8243bd90
1282: 	if (!ctx.cr0.eq) goto loc_8243BD90;
1283: loc_8243BE2C:
1284: 	// addi r28,r28,1
1285: 	ctx.r28.s64 = ctx.r28.s64 + 1;
1286: 	// cmplwi cr6,r28,9
1287: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 9, ctx.xer);
1288: 	// blt cr6,0x8243bcc0
1289: 	if (ctx.cr6.lt) goto loc_8243BCC0;
1290: loc_8243BE38:
1291: 	// lwz r10,4(r27)
1292: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 4);
1293: 	// addi r30,r31,500
1294: 	ctx.r30.s64 = ctx.r31.s64 + 500;
1295: 	// lwz r11,8(r27)
1296: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 8);
1297: 	// subf r11,r10,r11
1298: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
1299: 	// rlwinm r11,r11,0,0,29
1300: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFC;
1301: 	// addic r10,r11,-1
1302: 	ctx.xer.ca = ctx.r11.u32 > 0;
1303: 	ctx.r10.s64 = ctx.r11.s64 + -1;
1304: 	// subfe r11,r10,r11
1305: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
1306: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
1307: 	ctx.xer.ca = temp.u8;
1308: 	// stb r11,440(r31)
1309: 	REX_STORE_U8(ctx.r31.u32 + 440, ctx.r11.u8);
1310: 	// lwz r11,4(r27)
1311: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 4);
1312: 	// lwz r10,8(r27)
1313: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 8);
1314: 	// subf r11,r11,r10
1315: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
1316: 	// srawi r11,r11,2
1317: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
1318: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
1319: 	// stw r11,392(r31)
1320: 	REX_STORE_U32(ctx.r31.u32 + 392, ctx.r11.u32);
1321: 	// lwz r11,508(r31)
1322: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 508);
1323: 	// lwz r9,504(r31)
1324: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 504);
1325: 	// cmplw cr6,r9,r11
1326: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
1327: 	// beq cr6,0x8243bea4
1328: 	if (ctx.cr6.eq) goto loc_8243BEA4;
1329: 	// mr r10,r11
1330: 	ctx.r10.u64 = ctx.r11.u64;
1331: 	// cmplw cr6,r11,r11
1332: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r11.u32, ctx.xer);
1333: 	// beq cr6,0x8243bea0
1334: 	if (ctx.cr6.eq) goto loc_8243BEA0;
1335: loc_8243BE88:
1336: 	// lwz r8,0(r10)
1337: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
1338: 	// addi r10,r10,4
1339: 	ctx.r10.s64 = ctx.r10.s64 + 4;
1340: 	// cmplw cr6,r10,r11
1341: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
1342: 	// stw r8,0(r9)
1343: 	REX_STORE_U32(ctx.r9.u32 + 0, ctx.r8.u32);
1344: 	// addi r9,r9,4
1345: 	ctx.r9.s64 = ctx.r9.s64 + 4;
1346: 	// bne cr6,0x8243be88
1347: 	if (!ctx.cr6.eq) goto loc_8243BE88;
1348: loc_8243BEA0:
1349: 	// stw r9,8(r30)
1350: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r9.u32);
1351: loc_8243BEA4:
1352: 	// lbz r11,440(r31)
1353: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 440);
1354: 	// cmplwi r11,0
1355: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1356: 	// beq 0x8243bf80
1357: 	if (ctx.cr0.eq) goto loc_8243BF80;
1358: 	// li r11,0
1359: 	ctx.r11.s64 = 0;
1360: 	// addi r4,r1,80
1361: 	ctx.r4.s64 = ctx.r1.s64 + 80;
1362: 	// stw r11,80(r1)
1363: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
1364: 	// mr r3,r30
1365: 	ctx.r3.u64 = ctx.r30.u64;
1366: 	// bl 0x823ec158
1367: 	ctx.lr = 0x8243BEC4;
1368: 	sub_823EC158(ctx, base);
1369: 	// lwz r11,356(r31)
1370: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
1371: 	// li r10,0
1372: 	ctx.r10.s64 = 0;
1373: 	// cmpwi cr6,r11,0
1374: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
1375: 	// ble cr6,0x8243bee8
1376: 	if (!ctx.cr6.gt) goto loc_8243BEE8;
1377: 	// cmpwi cr6,r11,5
1378: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 5, ctx.xer);
1379: 	// ble cr6,0x8243bee4
1380: 	if (!ctx.cr6.gt) goto loc_8243BEE4;
1381: 	// cmpwi cr6,r11,7
1382: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 7, ctx.xer);
1383: 	// bne cr6,0x8243bee8
1384: 	if (!ctx.cr6.eq) goto loc_8243BEE8;
1385: loc_8243BEE4:
1386: 	// li r10,1
1387: 	ctx.r10.s64 = 1;
1388: loc_8243BEE8:
1389: 	// clrlwi. r11,r10,24
1390: 	ctx.r11.u64 = ctx.r10.u32 & 0xFF;
1391: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
1392: 	// beq 0x8243bf04
1393: 	if (ctx.cr0.eq) goto loc_8243BF04;
1394: 	// li r11,1
1395: 	ctx.r11.s64 = 1;
1396: 	// addi r4,r1,80
1397: 	ctx.r4.s64 = ctx.r1.s64 + 80;
1398: 	// stw r11,80(r1)
1399: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
1400: 	// mr r3,r30
1401: 	ctx.r3.u64 = ctx.r30.u64;
1402: 	// bl 0x823ec158
1403: 	ctx.lr = 0x8243BF04;
1404: 	sub_823EC158(ctx, base);
1405: loc_8243BF04:
1406: 	// li r11,2
1407: 	ctx.r11.s64 = 2;
1408: 	// addi r4,r1,80
1409: 	ctx.r4.s64 = ctx.r1.s64 + 80;
1410: 	// stw r11,80(r1)
1411: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
1412: 	// mr r3,r30
1413: 	ctx.r3.u64 = ctx.r30.u64;
1414: 	// bl 0x823ec158
1415: 	ctx.lr = 0x8243BF18;
1416: 	sub_823EC158(ctx, base);
1417: 	// lwz r10,356(r31)
1418: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
1419: 	// li r11,0
1420: 	ctx.r11.s64 = 0;
1421: 	// cmpwi cr6,r10,1
1422: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 1, ctx.xer);
1423: 	// bne cr6,0x8243bf2c
1424: 	if (!ctx.cr6.eq) goto loc_8243BF2C;
1425: 	// li r11,1
1426: 	ctx.r11.s64 = 1;
1427: loc_8243BF2C:
1428: 	// clrlwi. r11,r11,24
1429: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
1430: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
1431: 	// beq 0x8243bf80
1432: 	if (ctx.cr0.eq) goto loc_8243BF80;
1433: 	// li r29,3
1434: 	ctx.r29.s64 = 3;
1435: loc_8243BF38:
1436: 	// lwz r10,420(r31)
1437: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 420);
1438: 	// lwz r11,0(r10)
1439: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
1440: 	// b 0x8243bf54
1441: 	goto loc_8243BF54;
1442: loc_8243BF44:
1443: 	// lwz r9,8(r11)
1444: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
1445: 	// cmpw cr6,r9,r29
1446: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, ctx.r29.s32, ctx.xer);
1447: 	// beq cr6,0x8243bf5c
1448: 	if (ctx.cr6.eq) goto loc_8243BF5C;
1449: 	// lwz r11,0(r11)
1450: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
1451: loc_8243BF54:
1452: 	// cmplw cr6,r11,r10
1453: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
1454: 	// bne cr6,0x8243bf44
1455: 	if (!ctx.cr6.eq) goto loc_8243BF44;
1456: loc_8243BF5C:
1457: 	// cmplw cr6,r10,r11
1458: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
1459: 	// beq cr6,0x8243bf74
1460: 	if (ctx.cr6.eq) goto loc_8243BF74;
1461: 	// stw r29,80(r1)
1462: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r29.u32);
1463: 	// addi r4,r1,80
1464: 	ctx.r4.s64 = ctx.r1.s64 + 80;
1465: 	// mr r3,r30
1466: 	ctx.r3.u64 = ctx.r30.u64;
1467: 	// bl 0x823ec158
1468: 	ctx.lr = 0x8243BF74;
1469: 	sub_823EC158(ctx, base);
1470: loc_8243BF74:
1471: 	// addi r29,r29,1
1472: 	ctx.r29.s64 = ctx.r29.s64 + 1;
1473: 	// cmpwi cr6,r29,20
1474: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 20, ctx.xer);
1475: 	// ble cr6,0x8243bf38
1476: 	if (!ctx.cr6.gt) goto loc_8243BF38;
1477: loc_8243BF80:
1478: 	// lwz r9,4(r30)
1479: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
1480: 	// li r10,1
1481: 	ctx.r10.s64 = 1;
1482: 	// lwz r11,8(r30)
1483: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
1484: 	// lbz r8,440(r31)
1485: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r31.u32 + 440);
1486: 	// subf r11,r9,r11
1487: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r9.u64;
1488: 	// cmplwi r8,0
1489: 	ctx.cr0.compare<uint32_t>(ctx.r8.u32, 0, ctx.xer);
1490: 	// srawi r11,r11,2
1491: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
1492: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
1493: 	// subfc r9,r11,r10
1494: 	ctx.xer.ca = ctx.r10.u32 >= ctx.r11.u32;
1495: 	ctx.r9.u64 = ctx.r10.u64 - ctx.r11.u64;
1496: 	// stw r11,492(r31)
1497: 	REX_STORE_U32(ctx.r31.u32 + 492, ctx.r11.u32);
1498: 	// eqv r11,r11,r10
1499: 	ctx.r11.u64 = ~(ctx.r11.u64 ^ ctx.r10.u64);
1500: 	// rlwinm r11,r11,1,31,31
1501: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 1) & 0x1;
1502: 	// addze r11,r11
1503: 	temp.s64 = ctx.r11.s64 + ctx.xer.ca;
1504: 	ctx.xer.ca = temp.u32 < ctx.r11.u32;
1505: 	ctx.r11.s64 = temp.s64;
1506: 	// clrlwi r11,r11,31
1507: 	ctx.r11.u64 = ctx.r11.u32 & 0x1;
1508: 	// stb r11,449(r31)
1509: 	REX_STORE_U8(ctx.r31.u32 + 449, ctx.r11.u8);
1510: 	// beq 0x8243bfcc
1511: 	if (ctx.cr0.eq) goto loc_8243BFCC;
1512: 	// li r4,0
1513: 	ctx.r4.s64 = 0;
1514: 	// mr r3,r31
1515: 	ctx.r3.u64 = ctx.r31.u64;
1516: 	// bl 0x8243c050
1517: 	ctx.lr = 0x8243BFC8;
1518: 	sub_8243C050(ctx, base);
1519: 	// b 0x8243c000
1520: 	goto loc_8243C000;
1521: loc_8243BFCC:
1522: 	// lis r5,15
1523: 	ctx.r5.s64 = 983040;
1524: 	// li r4,256
1525: 	ctx.r4.s64 = 256;
1526: 	// addi r3,r1,352
1527: 	ctx.r3.s64 = ctx.r1.s64 + 352;
1528: 	// bl 0x823dc188
1529: 	ctx.lr = 0x8243BFDC;
1530: 	sub_823DC188(ctx, base);
1531: 	// lwz r11,308(r31)
1532: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 308);
1533: 	// li r5,1
1534: 	ctx.r5.s64 = 1;
1535: 	// addi r4,r1,352
1536: 	ctx.r4.s64 = ctx.r1.s64 + 352;
1537: 	// lwz r11,16(r11)
1538: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
1539: 	// lwz r3,0(r11)
1540: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
1541: 	// lwz r11,0(r3)
1542: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
1543: 	// lwz r11,8(r11)
1544: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
1545: 	// mtctr r11
1546: 	ctx.ctr.u64 = ctx.r11.u64;
1547: 	// bctrl 
1548: 	ctx.lr = 0x8243C000;
1549: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
1550: loc_8243C000:
1551: 	// mr r3,r31
1552: 	ctx.r3.u64 = ctx.r31.u64;
1553: 	// lwz r4,396(r31)
1554: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 396);
1555: 	// bl 0x8243b110
1556: 	ctx.lr = 0x8243C00C;
1557: 	sub_8243B110(ctx, base);
1558: 	// lwz r10,436(r31)
1559: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 436);
1560: 	// li r11,12
1561: 	ctx.r11.s64 = 12;
1562: 	// stw r11,16(r10)
1563: 	REX_STORE_U32(ctx.r10.u32 + 16, ctx.r11.u32);
1564: 	// lbz r11,448(r31)
1565: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 448);
1566: 	// cmplwi r11,0
1567: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
1568: 	// beq 0x8243c030
1569: 	if (ctx.cr0.eq) goto loc_8243C030;
1570: 	// lwz r11,492(r31)
1571: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 492);
1572: 	// lwz r10,456(r31)
1573: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 456);
1574: 	// b 0x8243c038
1575: 	goto loc_8243C038;
1576: loc_8243C030:
1577: 	// lwz r11,392(r31)
1578: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 392);
1579: 	// lwz r10,396(r31)
1580: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 396);
1581: loc_8243C038:
1582: 	// lwz r9,436(r31)
1583: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 436);
1584: 	// stw r11,12(r9)
1585: 	REX_STORE_U32(ctx.r9.u32 + 12, ctx.r11.u32);
1586: 	// lwz r11,436(r31)
1587: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 436);
1588: 	// stw r10,20(r11)
1589: 	REX_STORE_U32(ctx.r11.u32 + 20, ctx.r10.u32);
1590: 	// addi r1,r1,656
1591: 	ctx.r1.s64 = ctx.r1.s64 + 656;
1592: 	// b 0x82756704
1593: 	__restgprlr_27(ctx, base);
1594: 	return;
1595: }

Files scanned: 66
sub_823CA840 definitions found: 1
sub_823C96C8 definitions found: 1
sub_823C8D50 definitions found: 1
sub_824380B8 definitions found: 1
sub_8243B540 definitions found: 1
sub_8243B5A0 definitions found: 1

````
<!-- END TRANSCRIPT: shop-filter-functions-20261128-182030.txt -->


## shop-side-trace-20261128-182249.txt

Historical project path: `harmonyrecomp/research/shop-side-trace-20261128-182249.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `fef36f81289f58e142825d442c2a4136c3831fc1dad1c1dea60c9c01a3160c60`  
Normalized transcript SHA-256: `817a9798e0931940f4807d87f563c50965c492caa5b5fc6e91e6de344a6cf751`

<!-- BEGIN TRANSCRIPT: shop-side-trace-20261128-182249.txt -->
````text
﻿Read-only shop-side helper definitions and direct caller contexts
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Call sites are heuristic; indirect calls are not included.

=== Definition sub_82225108 : harmonyrecomp_recomp.0.cpp:12402 ===
12402: DEFINE_REX_FUNC(sub_82225108) {
12403: 	REX_FUNC_PROLOGUE();
12404: 	uint32_t ea{};
12405: 	// mflr r12
12406: 	ctx.r12.u64 = ctx.lr;
12407: 	// bl 0x827566a4
12408: 	ctx.lr = 0x82225110;
12409: 	__savegprlr_23(ctx, base);
12410: 	// stwu r1,-160(r1)
12411: 	ea = -160 + ctx.r1.u32;
12412: 	REX_STORE_U32(ea, ctx.r1.u32);
12413: 	ctx.r1.u32 = ea;
12414: 	// mr r24,r3
12415: 	ctx.r24.u64 = ctx.r3.u64;
12416: 	// mr r3,r4
12417: 	ctx.r3.u64 = ctx.r4.u64;
12418: 	// mr r27,r4
12419: 	ctx.r27.u64 = ctx.r4.u64;
12420: 	// li r29,0
12421: 	ctx.r29.s64 = 0;
12422: 	// bl 0x823c96c8
12423: 	ctx.lr = 0x82225128;
12424: 	sub_823C96C8(ctx, base);
12425: 	// mr r26,r3
12426: 	ctx.r26.u64 = ctx.r3.u64;
12427: 	// cmpwi cr6,r3,-1
12428: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, -1, ctx.xer);
12429: 	// beq cr6,0x822251d4
12430: 	if (ctx.cr6.eq) goto loc_822251D4;
12431: 	// lis r25,-32110
12432: 	ctx.r25.s64 = -2104360960;
12433: 	// li r23,808
12434: 	ctx.r23.s64 = 808;
12435: 	// lwz r11,-9880(r25)
12436: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + -9880);
12437: 	// cmplwi cr6,r11,0
12438: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
12439: 	// beq cr6,0x8222515c
12440: 	if (ctx.cr6.eq) goto loc_8222515C;
12441: 	// lwz r10,8(r11)
12442: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
12443: 	// lwz r9,4(r11)
12444: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
12445: 	// subf r10,r9,r10
12446: 	ctx.r10.u64 = ctx.r10.u64 - ctx.r9.u64;
12447: 	// divw r28,r10,r23
12448: 	ctx.r28.u64 = uint32_t((ctx.r23.s32 && !(ctx.r10.s32 == INT32_MIN && ctx.r23.s32 == -1)) ? ctx.r10.s32 / ctx.r23.s32 : 0);
12449: 	// b 0x82225160
12450: 	goto loc_82225160;
12451: loc_8222515C:
12452: 	// li r28,0
12453: 	ctx.r28.s64 = 0;
12454: loc_82225160:
12455: 	// li r31,0
12456: 	ctx.r31.s64 = 0;
12457: 	// cmplwi cr6,r28,0
12458: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 0, ctx.xer);
12459: 	// beq cr6,0x822251d4
12460: 	if (ctx.cr6.eq) goto loc_822251D4;
12461: 	// li r30,0
12462: 	ctx.r30.s64 = 0;
12463: loc_82225170:
12464: 	// cmplwi cr6,r11,0
12465: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
12466: 	// beq cr6,0x82225198
12467: 	if (ctx.cr6.eq) goto loc_82225198;
12468: 	// lwz r10,4(r11)
12469: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
12470: 	// lwz r9,8(r11)
12471: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
12472: 	// subf r9,r10,r9
12473: 	ctx.r9.u64 = ctx.r9.u64 - ctx.r10.u64;
12474: 	// divw r9,r9,r23
12475: 	ctx.r9.u64 = uint32_t((ctx.r23.s32 && !(ctx.r9.s32 == INT32_MIN && ctx.r23.s32 == -1)) ? ctx.r9.s32 / ctx.r23.s32 : 0);
12476: 	// cmplw cr6,r31,r9
12477: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r9.u32, ctx.xer);
12478: 	// bge cr6,0x822251c4
12479: 	if (!ctx.cr6.lt) goto loc_822251C4;
12480: 	// lwzx r4,r30,r10
12481: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + ctx.r10.u32);
12482: 	// b 0x8222519c
12483: 	goto loc_8222519C;
12484: loc_82225198:
12485: 	// li r4,0
12486: 	ctx.r4.s64 = 0;
12487: loc_8222519C:
12488: 	// cmplwi cr6,r4,0
12489: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
12490: 	// beq cr6,0x822251c4
12491: 	if (ctx.cr6.eq) goto loc_822251C4;
12492: 	// mr r6,r27
12493: 	ctx.r6.u64 = ctx.r27.u64;
12494: 	// mr r5,r26
12495: 	ctx.r5.u64 = ctx.r26.u64;
12496: 	// mr r3,r24
12497: 	ctx.r3.u64 = ctx.r24.u64;
12498: 	// bl 0x82224f48
12499: 	ctx.lr = 0x822251B4;
12500: 	sub_82224F48(ctx, base);
12501: 	// lwz r11,-9880(r25)
12502: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + -9880);
12503: 	// cmplw cr6,r29,r3
12504: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r3.u32, ctx.xer);
12505: 	// bge cr6,0x822251c4
12506: 	if (!ctx.cr6.lt) goto loc_822251C4;
12507: 	// mr r29,r3
12508: 	ctx.r29.u64 = ctx.r3.u64;
12509: loc_822251C4:
12510: 	// addi r31,r31,1
12511: 	ctx.r31.s64 = ctx.r31.s64 + 1;
12512: 	// addi r30,r30,808
12513: 	ctx.r30.s64 = ctx.r30.s64 + 808;
12514: 	// cmplw cr6,r31,r28
12515: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r28.u32, ctx.xer);
12516: 	// blt cr6,0x82225170
12517: 	if (ctx.cr6.lt) goto loc_82225170;
12518: loc_822251D4:
12519: 	// mr r3,r29
12520: 	ctx.r3.u64 = ctx.r29.u64;
12521: 	// addi r1,r1,160
12522: 	ctx.r1.s64 = ctx.r1.s64 + 160;
12523: 	// b 0x827566f4
12524: 	__restgprlr_23(ctx, base);
12525: 	return;
12526: }

=== Call sub_823CA840 in sub_82435418 : harmonyrecomp_recomp.19.cpp:61436 ===
61411: 	// mr r4,r25
61412: 	ctx.r4.u64 = ctx.r25.u64;
61413: 	// mr r3,r31
61414: 	ctx.r3.u64 = ctx.r31.u64;
61415: 	// bl 0x823c98b0
61416: 	ctx.lr = 0x824354D4;
61417: 	sub_823C98B0(ctx, base);
61418: 	// clrlwi. r11,r3,24
61419: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
61420: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61421: 	// beq 0x82435554
61422: 	if (ctx.cr0.eq) goto loc_82435554;
61423: 	// mr r3,r31
61424: 	ctx.r3.u64 = ctx.r31.u64;
61425: 	// bl 0x823c8c40
61426: 	ctx.lr = 0x824354E4;
61427: 	sub_823C8C40(ctx, base);
61428: 	// cmpwi r3,0
61429: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
61430: 	// blt 0x82435554
61431: 	if (ctx.cr0.lt) goto loc_82435554;
61432: 	// mr r3,r31
61433: 	ctx.r3.u64 = ctx.r31.u64;
61434: 	// bl 0x823ca840
61435: 	ctx.lr = 0x824354F4;
61436: 	sub_823CA840(ctx, base);
61437: 	// cmpwi cr6,r3,1
61438: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
61439: 	// bne cr6,0x82435504
61440: 	if (!ctx.cr6.eq) goto loc_82435504;
61441: 	// li r11,1
61442: 	ctx.r11.s64 = 1;
61443: 	// b 0x8243551c
61444: 	goto loc_8243551C;
61445: loc_82435504:
61446: 	// clrlwi. r11,r24,24
61447: 	ctx.r11.u64 = ctx.r24.u32 & 0xFF;
61448: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61449: 	// beq 0x82435518
61450: 	if (ctx.cr0.eq) goto loc_82435518;
61451: 	// cmpwi cr6,r3,2
61452: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
61453: 	// li r11,1
61454: 	ctx.r11.s64 = 1;
61455: 	// beq cr6,0x8243551c
61456: 	if (ctx.cr6.eq) goto loc_8243551C;
61457: loc_82435518:
61458: 	// li r11,0
61459: 	ctx.r11.s64 = 0;
61460: loc_8243551C:
61461: 	// clrlwi. r11,r11,24
61462: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
61463: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61464: 	// beq 0x82435554
61465: 	if (ctx.cr0.eq) goto loc_82435554;
61466: 	// mr r3,r31
61467: 	ctx.r3.u64 = ctx.r31.u64;
61468: 	// bl 0x823c8d50
61469: 	ctx.lr = 0x8243552C;
61470: 	sub_823C8D50(ctx, base);
61471: 	// mr r5,r3
61472: 	ctx.r5.u64 = ctx.r3.u64;
61473: 	// li r4,256
61474: 	ctx.r4.s64 = 256;
61475: 	// addi r3,r1,176
61476: 	ctx.r3.s64 = ctx.r1.s64 + 176;
61477: 	// bl 0x823dc188
61478: 	ctx.lr = 0x8243553C;
61479: 	sub_823DC188(ctx, base);
61480: 	// lbz r11,176(r1)
61481: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 176);

=== Call sub_823CA840 in sub_82435418 : harmonyrecomp_recomp.19.cpp:61573 ===
61548: 	// mr r4,r25
61549: 	ctx.r4.u64 = ctx.r25.u64;
61550: 	// mr r3,r31
61551: 	ctx.r3.u64 = ctx.r31.u64;
61552: 	// bl 0x823c98b0
61553: 	ctx.lr = 0x824355C0;
61554: 	sub_823C98B0(ctx, base);
61555: 	// clrlwi. r11,r3,24
61556: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
61557: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61558: 	// beq 0x8243568c
61559: 	if (ctx.cr0.eq) goto loc_8243568C;
61560: 	// mr r3,r31
61561: 	ctx.r3.u64 = ctx.r31.u64;
61562: 	// bl 0x823c8c40
61563: 	ctx.lr = 0x824355D0;
61564: 	sub_823C8C40(ctx, base);
61565: 	// cmpwi r3,0
61566: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
61567: 	// blt 0x8243568c
61568: 	if (ctx.cr0.lt) goto loc_8243568C;
61569: 	// mr r3,r31
61570: 	ctx.r3.u64 = ctx.r31.u64;
61571: 	// bl 0x823ca840
61572: 	ctx.lr = 0x824355E0;
61573: 	sub_823CA840(ctx, base);
61574: 	// cmpwi cr6,r3,1
61575: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
61576: 	// bne cr6,0x824355f0
61577: 	if (!ctx.cr6.eq) goto loc_824355F0;
61578: 	// li r11,1
61579: 	ctx.r11.s64 = 1;
61580: 	// b 0x82435608
61581: 	goto loc_82435608;
61582: loc_824355F0:
61583: 	// clrlwi. r11,r24,24
61584: 	ctx.r11.u64 = ctx.r24.u32 & 0xFF;
61585: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61586: 	// beq 0x82435604
61587: 	if (ctx.cr0.eq) goto loc_82435604;
61588: 	// cmpwi cr6,r3,2
61589: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
61590: 	// li r11,1
61591: 	ctx.r11.s64 = 1;
61592: 	// beq cr6,0x82435608
61593: 	if (ctx.cr6.eq) goto loc_82435608;
61594: loc_82435604:
61595: 	// li r11,0
61596: 	ctx.r11.s64 = 0;
61597: loc_82435608:
61598: 	// clrlwi. r11,r11,24
61599: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
61600: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61601: 	// beq 0x8243568c
61602: 	if (ctx.cr0.eq) goto loc_8243568C;
61603: 	// mr r3,r31
61604: 	ctx.r3.u64 = ctx.r31.u64;
61605: 	// bl 0x823c8d50
61606: 	ctx.lr = 0x82435618;
61607: 	sub_823C8D50(ctx, base);
61608: 	// mr r5,r3
61609: 	ctx.r5.u64 = ctx.r3.u64;
61610: 	// li r4,256
61611: 	ctx.r4.s64 = 256;
61612: 	// addi r3,r1,176
61613: 	ctx.r3.s64 = ctx.r1.s64 + 176;
61614: 	// bl 0x823dc188
61615: 	ctx.lr = 0x82435628;
61616: 	sub_823DC188(ctx, base);
61617: 	// lbz r11,176(r1)
61618: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 176);

=== Call sub_823CA840 in sub_82435418 : harmonyrecomp_recomp.19.cpp:61752 ===
61727: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61728: 	// beq 0x82435774
61729: 	if (ctx.cr0.eq) goto loc_82435774;
61730: 	// mr r3,r31
61731: 	ctx.r3.u64 = ctx.r31.u64;
61732: 	// bl 0x823c96c8
61733: 	ctx.lr = 0x824356F4;
61734: 	sub_823C96C8(ctx, base);
61735: 	// cmpwi cr6,r3,2
61736: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
61737: 	// bne cr6,0x82435774
61738: 	if (!ctx.cr6.eq) goto loc_82435774;
61739: 	// mr r3,r31
61740: 	ctx.r3.u64 = ctx.r31.u64;
61741: 	// bl 0x823c8c40
61742: 	ctx.lr = 0x82435704;
61743: 	sub_823C8C40(ctx, base);
61744: 	// cmpwi r3,0
61745: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
61746: 	// blt 0x82435774
61747: 	if (ctx.cr0.lt) goto loc_82435774;
61748: 	// mr r3,r31
61749: 	ctx.r3.u64 = ctx.r31.u64;
61750: 	// bl 0x823ca840
61751: 	ctx.lr = 0x82435714;
61752: 	sub_823CA840(ctx, base);
61753: 	// cmpwi cr6,r3,1
61754: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
61755: 	// bne cr6,0x82435724
61756: 	if (!ctx.cr6.eq) goto loc_82435724;
61757: 	// li r11,1
61758: 	ctx.r11.s64 = 1;
61759: 	// b 0x8243573c
61760: 	goto loc_8243573C;
61761: loc_82435724:
61762: 	// clrlwi. r11,r24,24
61763: 	ctx.r11.u64 = ctx.r24.u32 & 0xFF;
61764: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61765: 	// beq 0x82435738
61766: 	if (ctx.cr0.eq) goto loc_82435738;
61767: 	// cmpwi cr6,r3,2
61768: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
61769: 	// li r11,1
61770: 	ctx.r11.s64 = 1;
61771: 	// beq cr6,0x8243573c
61772: 	if (ctx.cr6.eq) goto loc_8243573C;
61773: loc_82435738:
61774: 	// li r11,0
61775: 	ctx.r11.s64 = 0;
61776: loc_8243573C:
61777: 	// clrlwi. r11,r11,24
61778: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
61779: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61780: 	// beq 0x82435774
61781: 	if (ctx.cr0.eq) goto loc_82435774;
61782: 	// mr r3,r31
61783: 	ctx.r3.u64 = ctx.r31.u64;
61784: 	// bl 0x823c8d50
61785: 	ctx.lr = 0x8243574C;
61786: 	sub_823C8D50(ctx, base);
61787: 	// mr r5,r3
61788: 	ctx.r5.u64 = ctx.r3.u64;
61789: 	// li r4,256
61790: 	ctx.r4.s64 = 256;
61791: 	// addi r3,r1,176
61792: 	ctx.r3.s64 = ctx.r1.s64 + 176;
61793: 	// bl 0x823dc188
61794: 	ctx.lr = 0x8243575C;
61795: 	sub_823DC188(ctx, base);
61796: 	// lbz r11,176(r1)
61797: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 176);

=== Call sub_823CA840 in sub_82435418 : harmonyrecomp_recomp.19.cpp:61887 ===
61862: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61863: 	// beq 0x8243585c
61864: 	if (ctx.cr0.eq) goto loc_8243585C;
61865: 	// mr r3,r31
61866: 	ctx.r3.u64 = ctx.r31.u64;
61867: 	// bl 0x823c96c8
61868: 	ctx.lr = 0x824357DC;
61869: 	sub_823C96C8(ctx, base);
61870: 	// cmpwi cr6,r3,3
61871: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 3, ctx.xer);
61872: 	// bne cr6,0x8243585c
61873: 	if (!ctx.cr6.eq) goto loc_8243585C;
61874: 	// mr r3,r31
61875: 	ctx.r3.u64 = ctx.r31.u64;
61876: 	// bl 0x823c8c40
61877: 	ctx.lr = 0x824357EC;
61878: 	sub_823C8C40(ctx, base);
61879: 	// cmpwi r3,0
61880: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
61881: 	// blt 0x8243585c
61882: 	if (ctx.cr0.lt) goto loc_8243585C;
61883: 	// mr r3,r31
61884: 	ctx.r3.u64 = ctx.r31.u64;
61885: 	// bl 0x823ca840
61886: 	ctx.lr = 0x824357FC;
61887: 	sub_823CA840(ctx, base);
61888: 	// cmpwi cr6,r3,1
61889: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
61890: 	// bne cr6,0x8243580c
61891: 	if (!ctx.cr6.eq) goto loc_8243580C;
61892: 	// li r11,1
61893: 	ctx.r11.s64 = 1;
61894: 	// b 0x82435824
61895: 	goto loc_82435824;
61896: loc_8243580C:
61897: 	// clrlwi. r11,r24,24
61898: 	ctx.r11.u64 = ctx.r24.u32 & 0xFF;
61899: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61900: 	// beq 0x82435820
61901: 	if (ctx.cr0.eq) goto loc_82435820;
61902: 	// cmpwi cr6,r3,2
61903: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
61904: 	// li r11,1
61905: 	ctx.r11.s64 = 1;
61906: 	// beq cr6,0x82435824
61907: 	if (ctx.cr6.eq) goto loc_82435824;
61908: loc_82435820:
61909: 	// li r11,0
61910: 	ctx.r11.s64 = 0;
61911: loc_82435824:
61912: 	// clrlwi. r11,r11,24
61913: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
61914: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61915: 	// beq 0x8243585c
61916: 	if (ctx.cr0.eq) goto loc_8243585C;
61917: 	// mr r3,r31
61918: 	ctx.r3.u64 = ctx.r31.u64;
61919: 	// bl 0x823c8d50
61920: 	ctx.lr = 0x82435834;
61921: 	sub_823C8D50(ctx, base);
61922: 	// mr r5,r3
61923: 	ctx.r5.u64 = ctx.r3.u64;
61924: 	// li r4,256
61925: 	ctx.r4.s64 = 256;
61926: 	// addi r3,r1,176
61927: 	ctx.r3.s64 = ctx.r1.s64 + 176;
61928: 	// bl 0x823dc188
61929: 	ctx.lr = 0x82435844;
61930: 	sub_823DC188(ctx, base);
61931: 	// lbz r11,176(r1)
61932: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 176);

=== Call sub_823CA840 in sub_82435418 : harmonyrecomp_recomp.19.cpp:62022 ===
61997: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61998: 	// beq 0x82435944
61999: 	if (ctx.cr0.eq) goto loc_82435944;
62000: 	// mr r3,r31
62001: 	ctx.r3.u64 = ctx.r31.u64;
62002: 	// bl 0x823c96c8
62003: 	ctx.lr = 0x824358C4;
62004: 	sub_823C96C8(ctx, base);
62005: 	// cmpwi cr6,r3,5
62006: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 5, ctx.xer);
62007: 	// bne cr6,0x82435944
62008: 	if (!ctx.cr6.eq) goto loc_82435944;
62009: 	// mr r3,r31
62010: 	ctx.r3.u64 = ctx.r31.u64;
62011: 	// bl 0x823c8c40
62012: 	ctx.lr = 0x824358D4;
62013: 	sub_823C8C40(ctx, base);
62014: 	// cmpwi r3,0
62015: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
62016: 	// blt 0x82435944
62017: 	if (ctx.cr0.lt) goto loc_82435944;
62018: 	// mr r3,r31
62019: 	ctx.r3.u64 = ctx.r31.u64;
62020: 	// bl 0x823ca840
62021: 	ctx.lr = 0x824358E4;
62022: 	sub_823CA840(ctx, base);
62023: 	// cmpwi cr6,r3,1
62024: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
62025: 	// bne cr6,0x824358f4
62026: 	if (!ctx.cr6.eq) goto loc_824358F4;
62027: 	// li r11,1
62028: 	ctx.r11.s64 = 1;
62029: 	// b 0x8243590c
62030: 	goto loc_8243590C;
62031: loc_824358F4:
62032: 	// clrlwi. r11,r24,24
62033: 	ctx.r11.u64 = ctx.r24.u32 & 0xFF;
62034: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62035: 	// beq 0x82435908
62036: 	if (ctx.cr0.eq) goto loc_82435908;
62037: 	// cmpwi cr6,r3,2
62038: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
62039: 	// li r11,1
62040: 	ctx.r11.s64 = 1;
62041: 	// beq cr6,0x8243590c
62042: 	if (ctx.cr6.eq) goto loc_8243590C;
62043: loc_82435908:
62044: 	// li r11,0
62045: 	ctx.r11.s64 = 0;
62046: loc_8243590C:
62047: 	// clrlwi. r11,r11,24
62048: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
62049: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62050: 	// beq 0x82435944
62051: 	if (ctx.cr0.eq) goto loc_82435944;
62052: 	// mr r3,r31
62053: 	ctx.r3.u64 = ctx.r31.u64;
62054: 	// bl 0x823c8d50
62055: 	ctx.lr = 0x8243591C;
62056: 	sub_823C8D50(ctx, base);
62057: 	// mr r5,r3
62058: 	ctx.r5.u64 = ctx.r3.u64;
62059: 	// li r4,256
62060: 	ctx.r4.s64 = 256;
62061: 	// addi r3,r1,176
62062: 	ctx.r3.s64 = ctx.r1.s64 + 176;
62063: 	// bl 0x823dc188
62064: 	ctx.lr = 0x8243592C;
62065: 	sub_823DC188(ctx, base);
62066: 	// lbz r11,176(r1)
62067: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 176);

=== Call sub_823CA840 in sub_82435418 : harmonyrecomp_recomp.19.cpp:62157 ===
62132: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62133: 	// beq 0x82435a2c
62134: 	if (ctx.cr0.eq) goto loc_82435A2C;
62135: 	// mr r3,r31
62136: 	ctx.r3.u64 = ctx.r31.u64;
62137: 	// bl 0x823c96c8
62138: 	ctx.lr = 0x824359AC;
62139: 	sub_823C96C8(ctx, base);
62140: 	// cmpwi cr6,r3,4
62141: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 4, ctx.xer);
62142: 	// bne cr6,0x82435a2c
62143: 	if (!ctx.cr6.eq) goto loc_82435A2C;
62144: 	// mr r3,r31
62145: 	ctx.r3.u64 = ctx.r31.u64;
62146: 	// bl 0x823c8c40
62147: 	ctx.lr = 0x824359BC;
62148: 	sub_823C8C40(ctx, base);
62149: 	// cmpwi r3,0
62150: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
62151: 	// blt 0x82435a2c
62152: 	if (ctx.cr0.lt) goto loc_82435A2C;
62153: 	// mr r3,r31
62154: 	ctx.r3.u64 = ctx.r31.u64;
62155: 	// bl 0x823ca840
62156: 	ctx.lr = 0x824359CC;
62157: 	sub_823CA840(ctx, base);
62158: 	// cmpwi cr6,r3,1
62159: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
62160: 	// bne cr6,0x824359dc
62161: 	if (!ctx.cr6.eq) goto loc_824359DC;
62162: 	// li r11,1
62163: 	ctx.r11.s64 = 1;
62164: 	// b 0x824359f4
62165: 	goto loc_824359F4;
62166: loc_824359DC:
62167: 	// clrlwi. r11,r24,24
62168: 	ctx.r11.u64 = ctx.r24.u32 & 0xFF;
62169: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62170: 	// beq 0x824359f0
62171: 	if (ctx.cr0.eq) goto loc_824359F0;
62172: 	// cmpwi cr6,r3,2
62173: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
62174: 	// li r11,1
62175: 	ctx.r11.s64 = 1;
62176: 	// beq cr6,0x824359f4
62177: 	if (ctx.cr6.eq) goto loc_824359F4;
62178: loc_824359F0:
62179: 	// li r11,0
62180: 	ctx.r11.s64 = 0;
62181: loc_824359F4:
62182: 	// clrlwi. r11,r11,24
62183: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
62184: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62185: 	// beq 0x82435a2c
62186: 	if (ctx.cr0.eq) goto loc_82435A2C;
62187: 	// mr r3,r31
62188: 	ctx.r3.u64 = ctx.r31.u64;
62189: 	// bl 0x823c8d50
62190: 	ctx.lr = 0x82435A04;
62191: 	sub_823C8D50(ctx, base);
62192: 	// mr r5,r3
62193: 	ctx.r5.u64 = ctx.r3.u64;
62194: 	// li r4,256
62195: 	ctx.r4.s64 = 256;
62196: 	// addi r3,r1,176
62197: 	ctx.r3.s64 = ctx.r1.s64 + 176;
62198: 	// bl 0x823dc188
62199: 	ctx.lr = 0x82435A14;
62200: 	sub_823DC188(ctx, base);
62201: 	// lbz r11,176(r1)
62202: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 176);

=== Call sub_823CA840 in sub_82435418 : harmonyrecomp_recomp.19.cpp:62292 ===
62267: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62268: 	// beq 0x82435b14
62269: 	if (ctx.cr0.eq) goto loc_82435B14;
62270: 	// mr r3,r31
62271: 	ctx.r3.u64 = ctx.r31.u64;
62272: 	// bl 0x823c96c8
62273: 	ctx.lr = 0x82435A94;
62274: 	sub_823C96C8(ctx, base);
62275: 	// cmpwi cr6,r3,6
62276: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 6, ctx.xer);
62277: 	// bne cr6,0x82435b14
62278: 	if (!ctx.cr6.eq) goto loc_82435B14;
62279: 	// mr r3,r31
62280: 	ctx.r3.u64 = ctx.r31.u64;
62281: 	// bl 0x823c8c40
62282: 	ctx.lr = 0x82435AA4;
62283: 	sub_823C8C40(ctx, base);
62284: 	// cmpwi r3,0
62285: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
62286: 	// blt 0x82435b14
62287: 	if (ctx.cr0.lt) goto loc_82435B14;
62288: 	// mr r3,r31
62289: 	ctx.r3.u64 = ctx.r31.u64;
62290: 	// bl 0x823ca840
62291: 	ctx.lr = 0x82435AB4;
62292: 	sub_823CA840(ctx, base);
62293: 	// cmpwi cr6,r3,1
62294: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
62295: 	// bne cr6,0x82435ac4
62296: 	if (!ctx.cr6.eq) goto loc_82435AC4;
62297: 	// li r11,1
62298: 	ctx.r11.s64 = 1;
62299: 	// b 0x82435adc
62300: 	goto loc_82435ADC;
62301: loc_82435AC4:
62302: 	// clrlwi. r11,r24,24
62303: 	ctx.r11.u64 = ctx.r24.u32 & 0xFF;
62304: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62305: 	// beq 0x82435ad8
62306: 	if (ctx.cr0.eq) goto loc_82435AD8;
62307: 	// cmpwi cr6,r3,2
62308: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
62309: 	// li r11,1
62310: 	ctx.r11.s64 = 1;
62311: 	// beq cr6,0x82435adc
62312: 	if (ctx.cr6.eq) goto loc_82435ADC;
62313: loc_82435AD8:
62314: 	// li r11,0
62315: 	ctx.r11.s64 = 0;
62316: loc_82435ADC:
62317: 	// clrlwi. r11,r11,24
62318: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
62319: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62320: 	// beq 0x82435b14
62321: 	if (ctx.cr0.eq) goto loc_82435B14;
62322: 	// mr r3,r31
62323: 	ctx.r3.u64 = ctx.r31.u64;
62324: 	// bl 0x823c8d50
62325: 	ctx.lr = 0x82435AEC;
62326: 	sub_823C8D50(ctx, base);
62327: 	// mr r5,r3
62328: 	ctx.r5.u64 = ctx.r3.u64;
62329: 	// li r4,256
62330: 	ctx.r4.s64 = 256;
62331: 	// addi r3,r1,176
62332: 	ctx.r3.s64 = ctx.r1.s64 + 176;
62333: 	// bl 0x823dc188
62334: 	ctx.lr = 0x82435AFC;
62335: 	sub_823DC188(ctx, base);
62336: 	// lbz r11,176(r1)
62337: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 176);

=== Call sub_823CA840 in sub_82435418 : harmonyrecomp_recomp.19.cpp:62690 ===
62665: 	// mr r4,r25
62666: 	ctx.r4.u64 = ctx.r25.u64;
62667: 	// mr r3,r31
62668: 	ctx.r3.u64 = ctx.r31.u64;
62669: 	// bl 0x823c98b0
62670: 	ctx.lr = 0x82435D64;
62671: 	sub_823C98B0(ctx, base);
62672: 	// clrlwi. r11,r3,24
62673: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
62674: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62675: 	// beq 0x82435de4
62676: 	if (ctx.cr0.eq) goto loc_82435DE4;
62677: 	// mr r3,r31
62678: 	ctx.r3.u64 = ctx.r31.u64;
62679: 	// bl 0x823c8c40
62680: 	ctx.lr = 0x82435D74;
62681: 	sub_823C8C40(ctx, base);
62682: 	// cmpwi r3,0
62683: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
62684: 	// blt 0x82435de4
62685: 	if (ctx.cr0.lt) goto loc_82435DE4;
62686: 	// mr r3,r31
62687: 	ctx.r3.u64 = ctx.r31.u64;
62688: 	// bl 0x823ca840
62689: 	ctx.lr = 0x82435D84;
62690: 	sub_823CA840(ctx, base);
62691: 	// cmpwi cr6,r3,1
62692: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
62693: 	// bne cr6,0x82435d94
62694: 	if (!ctx.cr6.eq) goto loc_82435D94;
62695: 	// li r11,1
62696: 	ctx.r11.s64 = 1;
62697: 	// b 0x82435dac
62698: 	goto loc_82435DAC;
62699: loc_82435D94:
62700: 	// clrlwi. r11,r24,24
62701: 	ctx.r11.u64 = ctx.r24.u32 & 0xFF;
62702: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62703: 	// beq 0x82435da8
62704: 	if (ctx.cr0.eq) goto loc_82435DA8;
62705: 	// cmpwi cr6,r3,2
62706: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
62707: 	// li r11,1
62708: 	ctx.r11.s64 = 1;
62709: 	// beq cr6,0x82435dac
62710: 	if (ctx.cr6.eq) goto loc_82435DAC;
62711: loc_82435DA8:
62712: 	// li r11,0
62713: 	ctx.r11.s64 = 0;
62714: loc_82435DAC:
62715: 	// clrlwi. r11,r11,24
62716: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
62717: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62718: 	// beq 0x82435de4
62719: 	if (ctx.cr0.eq) goto loc_82435DE4;
62720: 	// mr r3,r31
62721: 	ctx.r3.u64 = ctx.r31.u64;
62722: 	// bl 0x823c8d50
62723: 	ctx.lr = 0x82435DBC;
62724: 	sub_823C8D50(ctx, base);
62725: 	// mr r5,r3
62726: 	ctx.r5.u64 = ctx.r3.u64;
62727: 	// li r4,256
62728: 	ctx.r4.s64 = 256;
62729: 	// addi r3,r1,176
62730: 	ctx.r3.s64 = ctx.r1.s64 + 176;
62731: 	// bl 0x823dc188
62732: 	ctx.lr = 0x82435DCC;
62733: 	sub_823DC188(ctx, base);
62734: 	// lbz r11,176(r1)
62735: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 176);

=== Call sub_824380B8 in sub_82436A88 : harmonyrecomp_recomp.19.cpp:64692 ===
64667: 	// stwu r1,-400(r1)
64668: 	ea = -400 + ctx.r1.u32;
64669: 	REX_STORE_U32(ea, ctx.r1.u32);
64670: 	ctx.r1.u32 = ea;
64671: 	// mr r31,r3
64672: 	ctx.r31.u64 = ctx.r3.u64;
64673: 	// lwz r3,164(r3)
64674: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 164);
64675: 	// mr r29,r4
64676: 	ctx.r29.u64 = ctx.r4.u64;
64677: 	// bl 0x82470c18
64678: 	ctx.lr = 0x82436AA4;
64679: 	sub_82470C18(ctx, base);
64680: 	// bl 0x82619bf0
64681: 	ctx.lr = 0x82436AA8;
64682: 	sub_82619BF0(ctx, base);
64683: 	// stw r3,168(r31)
64684: 	REX_STORE_U32(ctx.r31.u32 + 168, ctx.r3.u32);
64685: 	// bl 0x82437dc8
64686: 	ctx.lr = 0x82436AB0;
64687: 	sub_82437DC8(ctx, base);
64688: 	// stb r3,20(r29)
64689: 	REX_STORE_U8(ctx.r29.u32 + 20, ctx.r3.u8);
64690: 	// bl 0x824380b8
64691: 	ctx.lr = 0x82436AB8;
64692: 	sub_824380B8(ctx, base);
64693: 	// stb r3,21(r29)
64694: 	REX_STORE_U8(ctx.r29.u32 + 21, ctx.r3.u8);
64695: 	// lis r11,-32113
64696: 	ctx.r11.s64 = -2104557568;
64697: 	// li r5,0
64698: 	ctx.r5.s64 = 0;
64699: 	// addi r25,r11,22392
64700: 	ctx.r25.s64 = ctx.r11.s64 + 22392;
64701: 	// li r4,188
64702: 	ctx.r4.s64 = 188;
64703: 	// lwz r3,4(r25)
64704: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r25.u32 + 4);
64705: 	// bl 0x825fc4b0
64706: 	ctx.lr = 0x82436AD4;
64707: 	sub_825FC4B0(ctx, base);
64708: 	// li r26,0
64709: 	ctx.r26.s64 = 0;
64710: 	// cmplwi r3,0
64711: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
64712: 	// beq 0x82436af4
64713: 	if (ctx.cr0.eq) goto loc_82436AF4;
64714: 	// lis r11,-32227
64715: 	ctx.r11.s64 = -2112028672;
64716: 	// lwz r4,-19968(r11)
64717: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + -19968);
64718: 	// bl 0x823d2280
64719: 	ctx.lr = 0x82436AEC;
64720: 	sub_823D2280(ctx, base);
64721: 	// mr r11,r3
64722: 	ctx.r11.u64 = ctx.r3.u64;
64723: 	// b 0x82436af8
64724: 	goto loc_82436AF8;
64725: loc_82436AF4:
64726: 	// mr r11,r26
64727: 	ctx.r11.u64 = ctx.r26.u64;
64728: loc_82436AF8:
64729: 	// li r10,10
64730: 	ctx.r10.s64 = 10;
64731: 	// stw r11,76(r31)
64732: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
64733: 	// mr r3,r31
64734: 	ctx.r3.u64 = ctx.r31.u64;
64735: 	// stw r10,120(r11)
64736: 	REX_STORE_U32(ctx.r11.u32 + 120, ctx.r10.u32);
64737: 	// bl 0x82437870

=== Call sub_823CA840 in sub_82437DC8 : harmonyrecomp_recomp.19.cpp:67976 ===
67951: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -4);
67952: 	// lwz r10,0(r30)
67953: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
67954: 	// mr r31,r11
67955: 	ctx.r31.u64 = ctx.r11.u64;
67956: 	// add r29,r10,r11
67957: 	ctx.r29.u64 = ctx.r10.u64 + ctx.r11.u64;
67958: 	// cmplw cr6,r11,r29
67959: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r29.u32, ctx.xer);
67960: 	// bge cr6,0x82438094
67961: 	if (!ctx.cr6.lt) goto loc_82438094;
67962: loc_8243802C:
67963: 	// mr r3,r31
67964: 	ctx.r3.u64 = ctx.r31.u64;
67965: 	// bl 0x823c8c40
67966: 	ctx.lr = 0x82438034;
67967: 	sub_823C8C40(ctx, base);
67968: 	// cmpwi r3,0
67969: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
67970: 	// blt 0x82438088
67971: 	if (ctx.cr0.lt) goto loc_82438088;
67972: 	// mr r3,r31
67973: 	ctx.r3.u64 = ctx.r31.u64;
67974: 	// bl 0x823ca840
67975: 	ctx.lr = 0x82438044;
67976: 	sub_823CA840(ctx, base);
67977: 	// cmpwi r3,0
67978: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
67979: 	// beq 0x82438088
67980: 	if (ctx.cr0.eq) goto loc_82438088;
67981: 	// clrlwi. r11,r27,24
67982: 	ctx.r11.u64 = ctx.r27.u32 & 0xFF;
67983: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
67984: 	// bne 0x82438064
67985: 	if (!ctx.cr0.eq) goto loc_82438064;
67986: 	// mr r3,r31
67987: 	ctx.r3.u64 = ctx.r31.u64;
67988: 	// bl 0x823ca840
67989: 	ctx.lr = 0x8243805C;
67990: 	sub_823CA840(ctx, base);
67991: 	// cmpwi cr6,r3,2
67992: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
67993: 	// beq cr6,0x82438088
67994: 	if (ctx.cr6.eq) goto loc_82438088;
67995: loc_82438064:
67996: 	// mr r3,r31
67997: 	ctx.r3.u64 = ctx.r31.u64;
67998: 	// bl 0x823c8d50
67999: 	ctx.lr = 0x8243806C;
68000: 	sub_823C8D50(ctx, base);
68001: 	// mr r5,r3
68002: 	ctx.r5.u64 = ctx.r3.u64;
68003: 	// li r4,256
68004: 	ctx.r4.s64 = 256;
68005: 	// addi r3,r1,160
68006: 	ctx.r3.s64 = ctx.r1.s64 + 160;
68007: 	// bl 0x823dc188
68008: 	ctx.lr = 0x8243807C;
68009: 	sub_823DC188(ctx, base);
68010: 	// lbz r11,160(r1)
68011: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 160);
68012: 	// cmplwi r11,0
68013: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68014: 	// bne 0x824380b0
68015: 	if (!ctx.cr0.eq) goto loc_824380B0;
68016: loc_82438088:
68017: 	// addi r31,r31,1
68018: 	ctx.r31.s64 = ctx.r31.s64 + 1;
68019: 	// cmplw cr6,r31,r29
68020: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
68021: 	// blt cr6,0x8243802c

=== Call sub_823CA840 in sub_82437DC8 : harmonyrecomp_recomp.19.cpp:67990 ===
67965: 	// bl 0x823c8c40
67966: 	ctx.lr = 0x82438034;
67967: 	sub_823C8C40(ctx, base);
67968: 	// cmpwi r3,0
67969: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
67970: 	// blt 0x82438088
67971: 	if (ctx.cr0.lt) goto loc_82438088;
67972: 	// mr r3,r31
67973: 	ctx.r3.u64 = ctx.r31.u64;
67974: 	// bl 0x823ca840
67975: 	ctx.lr = 0x82438044;
67976: 	sub_823CA840(ctx, base);
67977: 	// cmpwi r3,0
67978: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
67979: 	// beq 0x82438088
67980: 	if (ctx.cr0.eq) goto loc_82438088;
67981: 	// clrlwi. r11,r27,24
67982: 	ctx.r11.u64 = ctx.r27.u32 & 0xFF;
67983: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
67984: 	// bne 0x82438064
67985: 	if (!ctx.cr0.eq) goto loc_82438064;
67986: 	// mr r3,r31
67987: 	ctx.r3.u64 = ctx.r31.u64;
67988: 	// bl 0x823ca840
67989: 	ctx.lr = 0x8243805C;
67990: 	sub_823CA840(ctx, base);
67991: 	// cmpwi cr6,r3,2
67992: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
67993: 	// beq cr6,0x82438088
67994: 	if (ctx.cr6.eq) goto loc_82438088;
67995: loc_82438064:
67996: 	// mr r3,r31
67997: 	ctx.r3.u64 = ctx.r31.u64;
67998: 	// bl 0x823c8d50
67999: 	ctx.lr = 0x8243806C;
68000: 	sub_823C8D50(ctx, base);
68001: 	// mr r5,r3
68002: 	ctx.r5.u64 = ctx.r3.u64;
68003: 	// li r4,256
68004: 	ctx.r4.s64 = 256;
68005: 	// addi r3,r1,160
68006: 	ctx.r3.s64 = ctx.r1.s64 + 160;
68007: 	// bl 0x823dc188
68008: 	ctx.lr = 0x8243807C;
68009: 	sub_823DC188(ctx, base);
68010: 	// lbz r11,160(r1)
68011: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 160);
68012: 	// cmplwi r11,0
68013: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68014: 	// bne 0x824380b0
68015: 	if (!ctx.cr0.eq) goto loc_824380B0;
68016: loc_82438088:
68017: 	// addi r31,r31,1
68018: 	ctx.r31.s64 = ctx.r31.s64 + 1;
68019: 	// cmplw cr6,r31,r29
68020: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
68021: 	// blt cr6,0x8243802c
68022: 	if (ctx.cr6.lt) goto loc_8243802C;
68023: loc_82438094:
68024: 	// addi r28,r28,1
68025: 	ctx.r28.s64 = ctx.r28.s64 + 1;
68026: 	// addi r30,r30,8
68027: 	ctx.r30.s64 = ctx.r30.s64 + 8;
68028: 	// cmplwi cr6,r28,9
68029: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 9, ctx.xer);
68030: 	// blt cr6,0x82438014
68031: 	if (ctx.cr6.lt) goto loc_82438014;
68032: 	// li r3,0
68033: 	ctx.r3.s64 = 0;
68034: loc_824380A8:
68035: 	// addi r1,r1,464

=== Call sub_823CA840 in sub_824380B8 : harmonyrecomp_recomp.19.cpp:68390 ===
68365: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -4);
68366: 	// lwz r10,0(r30)
68367: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
68368: 	// mr r31,r11
68369: 	ctx.r31.u64 = ctx.r11.u64;
68370: 	// add r29,r10,r11
68371: 	ctx.r29.u64 = ctx.r10.u64 + ctx.r11.u64;
68372: 	// cmplw cr6,r11,r29
68373: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r29.u32, ctx.xer);
68374: 	// bge cr6,0x82438384
68375: 	if (!ctx.cr6.lt) goto loc_82438384;
68376: loc_8243830C:
68377: 	// mr r3,r31
68378: 	ctx.r3.u64 = ctx.r31.u64;
68379: 	// bl 0x823c8c40
68380: 	ctx.lr = 0x82438314;
68381: 	sub_823C8C40(ctx, base);
68382: 	// cmpwi r3,0
68383: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
68384: 	// blt 0x82438378
68385: 	if (ctx.cr0.lt) goto loc_82438378;
68386: 	// mr r3,r31
68387: 	ctx.r3.u64 = ctx.r31.u64;
68388: 	// bl 0x823ca840
68389: 	ctx.lr = 0x82438324;
68390: 	sub_823CA840(ctx, base);
68391: 	// cmpwi r3,0
68392: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
68393: 	// beq 0x82438378
68394: 	if (ctx.cr0.eq) goto loc_82438378;
68395: 	// clrlwi. r11,r27,24
68396: 	ctx.r11.u64 = ctx.r27.u32 & 0xFF;
68397: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
68398: 	// bne 0x82438344
68399: 	if (!ctx.cr0.eq) goto loc_82438344;
68400: 	// mr r3,r31
68401: 	ctx.r3.u64 = ctx.r31.u64;
68402: 	// bl 0x823ca840
68403: 	ctx.lr = 0x8243833C;
68404: 	sub_823CA840(ctx, base);
68405: 	// cmpwi cr6,r3,2
68406: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
68407: 	// beq cr6,0x82438378
68408: 	if (ctx.cr6.eq) goto loc_82438378;
68409: loc_82438344:
68410: 	// mr r3,r31
68411: 	ctx.r3.u64 = ctx.r31.u64;
68412: 	// bl 0x823c9c98
68413: 	ctx.lr = 0x8243834C;
68414: 	sub_823C9C98(ctx, base);
68415: 	// cmplwi r3,0
68416: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68417: 	// beq 0x82438378
68418: 	if (ctx.cr0.eq) goto loc_82438378;
68419: 	// mr r3,r31
68420: 	ctx.r3.u64 = ctx.r31.u64;
68421: 	// bl 0x823c8d50
68422: 	ctx.lr = 0x8243835C;
68423: 	sub_823C8D50(ctx, base);
68424: 	// mr r5,r3
68425: 	ctx.r5.u64 = ctx.r3.u64;
68426: 	// li r4,256
68427: 	ctx.r4.s64 = 256;
68428: 	// addi r3,r1,160
68429: 	ctx.r3.s64 = ctx.r1.s64 + 160;
68430: 	// bl 0x823dc188
68431: 	ctx.lr = 0x8243836C;
68432: 	sub_823DC188(ctx, base);
68433: 	// lbz r11,160(r1)
68434: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 160);
68435: 	// cmplwi r11,0

=== Call sub_823CA840 in sub_824380B8 : harmonyrecomp_recomp.19.cpp:68404 ===
68379: 	// bl 0x823c8c40
68380: 	ctx.lr = 0x82438314;
68381: 	sub_823C8C40(ctx, base);
68382: 	// cmpwi r3,0
68383: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
68384: 	// blt 0x82438378
68385: 	if (ctx.cr0.lt) goto loc_82438378;
68386: 	// mr r3,r31
68387: 	ctx.r3.u64 = ctx.r31.u64;
68388: 	// bl 0x823ca840
68389: 	ctx.lr = 0x82438324;
68390: 	sub_823CA840(ctx, base);
68391: 	// cmpwi r3,0
68392: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
68393: 	// beq 0x82438378
68394: 	if (ctx.cr0.eq) goto loc_82438378;
68395: 	// clrlwi. r11,r27,24
68396: 	ctx.r11.u64 = ctx.r27.u32 & 0xFF;
68397: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
68398: 	// bne 0x82438344
68399: 	if (!ctx.cr0.eq) goto loc_82438344;
68400: 	// mr r3,r31
68401: 	ctx.r3.u64 = ctx.r31.u64;
68402: 	// bl 0x823ca840
68403: 	ctx.lr = 0x8243833C;
68404: 	sub_823CA840(ctx, base);
68405: 	// cmpwi cr6,r3,2
68406: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
68407: 	// beq cr6,0x82438378
68408: 	if (ctx.cr6.eq) goto loc_82438378;
68409: loc_82438344:
68410: 	// mr r3,r31
68411: 	ctx.r3.u64 = ctx.r31.u64;
68412: 	// bl 0x823c9c98
68413: 	ctx.lr = 0x8243834C;
68414: 	sub_823C9C98(ctx, base);
68415: 	// cmplwi r3,0
68416: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68417: 	// beq 0x82438378
68418: 	if (ctx.cr0.eq) goto loc_82438378;
68419: 	// mr r3,r31
68420: 	ctx.r3.u64 = ctx.r31.u64;
68421: 	// bl 0x823c8d50
68422: 	ctx.lr = 0x8243835C;
68423: 	sub_823C8D50(ctx, base);
68424: 	// mr r5,r3
68425: 	ctx.r5.u64 = ctx.r3.u64;
68426: 	// li r4,256
68427: 	ctx.r4.s64 = 256;
68428: 	// addi r3,r1,160
68429: 	ctx.r3.s64 = ctx.r1.s64 + 160;
68430: 	// bl 0x823dc188
68431: 	ctx.lr = 0x8243836C;
68432: 	sub_823DC188(ctx, base);
68433: 	// lbz r11,160(r1)
68434: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 160);
68435: 	// cmplwi r11,0
68436: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
68437: 	// bne 0x824383a0
68438: 	if (!ctx.cr0.eq) goto loc_824383A0;
68439: loc_82438378:
68440: 	// addi r31,r31,1
68441: 	ctx.r31.s64 = ctx.r31.s64 + 1;
68442: 	// cmplw cr6,r31,r29
68443: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
68444: 	// blt cr6,0x8243830c
68445: 	if (ctx.cr6.lt) goto loc_8243830C;
68446: loc_82438384:
68447: 	// addi r28,r28,1
68448: 	ctx.r28.s64 = ctx.r28.s64 + 1;
68449: 	// addi r30,r30,8

=== Call sub_8243B5A0 in sub_824386E8 : harmonyrecomp_recomp.19.cpp:69214 ===
69189: loc_8243884C:
69190: 	// lwz r11,16(r26)
69191: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 16);
69192: 	// cmpwi cr6,r11,0
69193: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
69194: 	// bge cr6,0x82438860
69195: 	if (!ctx.cr6.lt) goto loc_82438860;
69196: 	// li r11,0
69197: 	ctx.r11.s64 = 0;
69198: 	// b 0x8243886c
69199: 	goto loc_8243886C;
69200: loc_82438860:
69201: 	// cmpwi cr6,r11,7
69202: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 7, ctx.xer);
69203: 	// ble cr6,0x8243886c
69204: 	if (!ctx.cr6.gt) goto loc_8243886C;
69205: 	// li r11,7
69206: 	ctx.r11.s64 = 7;
69207: loc_8243886C:
69208: 	// stw r11,356(r31)
69209: 	REX_STORE_U32(ctx.r31.u32 + 356, ctx.r11.u32);
69210: 	// mr r3,r31
69211: 	ctx.r3.u64 = ctx.r31.u64;
69212: 	// bl 0x8243b5a0
69213: 	ctx.lr = 0x82438878;
69214: 	sub_8243B5A0(ctx, base);
69215: 	// mr r3,r31
69216: 	ctx.r3.u64 = ctx.r31.u64;
69217: 	// bl 0x8243a600
69218: 	ctx.lr = 0x82438880;
69219: 	sub_8243A600(ctx, base);
69220: 	// mr r3,r31
69221: 	ctx.r3.u64 = ctx.r31.u64;
69222: 	// lwz r4,396(r31)
69223: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 396);
69224: 	// bl 0x8243b110
69225: 	ctx.lr = 0x8243888C;
69226: 	sub_8243B110(ctx, base);
69227: 	// lwz r9,436(r31)
69228: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 436);
69229: 	// lwz r8,348(r31)
69230: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r31.u32 + 348);
69231: 	// lfs f0,-8(r25)
69232: 	ctx.fpscr.disableFlushMode();
69233: 	temp.u32 = REX_LOAD_U32(ctx.r25.u32 + -8);
69234: 	ctx.f0.f64 = double(temp.f32);
69235: 	// lfs f13,-4(r25)
69236: 	temp.u32 = REX_LOAD_U32(ctx.r25.u32 + -4);
69237: 	ctx.f13.f64 = double(temp.f32);
69238: 	// li r11,12
69239: 	ctx.r11.s64 = 12;
69240: 	// stfs f0,80(r1)
69241: 	temp.f32 = float(ctx.f0.f64);
69242: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
69243: 	// stfs f13,84(r1)
69244: 	temp.f32 = float(ctx.f13.f64);
69245: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
69246: 	// ld r10,80(r1)
69247: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
69248: 	// lfs f0,0(r25)
69249: 	temp.u32 = REX_LOAD_U32(ctx.r25.u32 + 0);
69250: 	ctx.f0.f64 = double(temp.f32);
69251: 	// stw r8,24(r9)
69252: 	REX_STORE_U32(ctx.r9.u32 + 24, ctx.r8.u32);
69253: 	// lwz r9,436(r31)
69254: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 436);
69255: 	// std r10,0(r9)
69256: 	REX_STORE_U64(ctx.r9.u32 + 0, ctx.r10.u64);
69257: 	// lwz r10,436(r31)
69258: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 436);
69259: 	// stfs f0,8(r10)

=== Call sub_8243B5A0 in sub_82438A78 : harmonyrecomp_recomp.19.cpp:69722 ===
69697: loc_82438BA4:
69698: 	// lis r10,15
69699: 	ctx.r10.s64 = 983040;
69700: 	// lwz r11,9332(r11)
69701: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 9332);
69702: 	// ori r10,r10,16960
69703: 	ctx.r10.u64 = ctx.r10.u64 | 16960;
69704: 	// cmplw cr6,r11,r10
69705: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
69706: 	// blt cr6,0x82438bc0
69707: 	if (ctx.cr6.lt) goto loc_82438BC0;
69708: 	// li r3,10
69709: 	ctx.r3.s64 = 10;
69710: 	// bl 0x82227480
69711: 	ctx.lr = 0x82438BC0;
69712: 	sub_82227480(ctx, base);
69713: loc_82438BC0:
69714: 	// li r30,1
69715: 	ctx.r30.s64 = 1;
69716: 	// mr r3,r31
69717: 	ctx.r3.u64 = ctx.r31.u64;
69718: 	// stb r30,540(r31)
69719: 	REX_STORE_U8(ctx.r31.u32 + 540, ctx.r30.u8);
69720: 	// bl 0x8243b5a0
69721: 	ctx.lr = 0x82438BD0;
69722: 	sub_8243B5A0(ctx, base);
69723: 	// lwz r10,356(r31)
69724: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
69725: 	// lwz r11,396(r31)
69726: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 396);
69727: 	// addi r10,r10,90
69728: 	ctx.r10.s64 = ctx.r10.s64 + 90;
69729: 	// addi r9,r11,3
69730: 	ctx.r9.s64 = ctx.r11.s64 + 3;
69731: 	// rlwinm r10,r10,2,0,29
69732: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
69733: 	// lwzx r10,r10,r31
69734: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
69735: 	// cmpw cr6,r10,r9
69736: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r9.s32, ctx.xer);
69737: 	// bgt cr6,0x82438c04
69738: 	if (ctx.cr6.gt) goto loc_82438C04;
69739: 	// cmpwi cr6,r11,0
69740: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
69741: 	// ble cr6,0x82438c04
69742: 	if (!ctx.cr6.gt) goto loc_82438C04;
69743: 	// addi r4,r11,-1
69744: 	ctx.r4.s64 = ctx.r11.s64 + -1;
69745: 	// mr r3,r31
69746: 	ctx.r3.u64 = ctx.r31.u64;
69747: 	// bl 0x8243b110
69748: 	ctx.lr = 0x82438C04;
69749: 	sub_8243B110(ctx, base);
69750: loc_82438C04:
69751: 	// lwz r11,356(r31)
69752: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
69753: 	// addi r11,r11,90
69754: 	ctx.r11.s64 = ctx.r11.s64 + 90;
69755: 	// rlwinm r11,r11,2,0,29
69756: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
69757: 	// lwzx r10,r11,r31
69758: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
69759: 	// cmpwi cr6,r10,0
69760: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
69761: 	// ble cr6,0x82438c34
69762: 	if (!ctx.cr6.gt) goto loc_82438C34;
69763: 	// lwz r9,392(r31)
69764: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 392);
69765: 	// cmpw cr6,r10,r9
69766: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r9.s32, ctx.xer);
69767: 	// blt cr6,0x82438c34

=== Call sub_8243B5A0 in sub_82438A78 : harmonyrecomp_recomp.19.cpp:70701 ===
70676: 	if (!ctx.cr6.gt) goto loc_8243925C;
70677: 	// stw r29,356(r31)
70678: 	REX_STORE_U32(ctx.r31.u32 + 356, ctx.r29.u32);
70679: loc_8243925C:
70680: 	// lwz r11,432(r31)
70681: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 432);
70682: 	// lbz r11,21(r11)
70683: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r11.u32 + 21);
70684: 	// cmplwi r11,0
70685: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
70686: 	// bne 0x8243927c
70687: 	if (!ctx.cr0.eq) goto loc_8243927C;
70688: 	// lwz r11,356(r31)
70689: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
70690: 	// cmpwi cr6,r11,7
70691: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 7, ctx.xer);
70692: 	// bne cr6,0x8243927c
70693: 	if (!ctx.cr6.eq) goto loc_8243927C;
70694: 	// stw r29,356(r31)
70695: 	REX_STORE_U32(ctx.r31.u32 + 356, ctx.r29.u32);
70696: loc_8243927C:
70697: 	// mr r3,r31
70698: 	ctx.r3.u64 = ctx.r31.u64;
70699: 	// bl 0x8243b5a0
70700: 	ctx.lr = 0x82439284;
70701: 	sub_8243B5A0(ctx, base);
70702: loc_82439284:
70703: 	// lwz r11,356(r31)
70704: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
70705: 	// addi r11,r11,90
70706: 	ctx.r11.s64 = ctx.r11.s64 + 90;
70707: 	// rlwinm r11,r11,2,0,29
70708: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
70709: 	// lwzx r4,r11,r31
70710: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
70711: loc_82439294:
70712: 	// mr r3,r31
70713: 	ctx.r3.u64 = ctx.r31.u64;
70714: 	// lwz r5,396(r31)
70715: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r31.u32 + 396);
70716: 	// bl 0x8243ad20
70717: 	ctx.lr = 0x824392A0;
70718: 	sub_8243AD20(ctx, base);
70719: loc_824392A0:
70720: 	// lwz r11,356(r31)
70721: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
70722: 	// cmpw cr6,r11,r26
70723: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r26.s32, ctx.xer);
70724: 	// bne cr6,0x824392c0
70725: 	if (!ctx.cr6.eq) goto loc_824392C0;
70726: 	// addi r11,r11,90
70727: 	ctx.r11.s64 = ctx.r11.s64 + 90;
70728: 	// rlwinm r11,r11,2,0,29
70729: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
70730: 	// lwzx r11,r11,r31
70731: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
70732: 	// cmpw cr6,r11,r27
70733: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r27.s32, ctx.xer);
70734: 	// beq cr6,0x824392d0
70735: 	if (ctx.cr6.eq) goto loc_824392D0;
70736: loc_824392C0:
70737: 	// mr r3,r31
70738: 	ctx.r3.u64 = ctx.r31.u64;
70739: 	// bl 0x8243a600
70740: 	ctx.lr = 0x824392C8;
70741: 	sub_8243A600(ctx, base);
70742: 	// li r3,1
70743: 	ctx.r3.s64 = 1;
70744: loc_824392CC:
70745: 	// bl 0x823dc270
70746: 	ctx.lr = 0x824392D0;

=== Definition sub_8243CA28 : harmonyrecomp_recomp.20.cpp:3067 ===
3067: DEFINE_REX_FUNC(sub_8243CA28) {
3068: 	REX_FUNC_PROLOGUE();
3069: 	uint32_t ea{};
3070: 	// mflr r12
3071: 	ctx.r12.u64 = ctx.lr;
3072: 	// bl 0x827566b8
3073: 	ctx.lr = 0x8243CA30;
3074: 	__savegprlr_28(ctx, base);
3075: 	// stwu r1,-144(r1)
3076: 	ea = -144 + ctx.r1.u32;
3077: 	REX_STORE_U32(ea, ctx.r1.u32);
3078: 	ctx.r1.u32 = ea;
3079: 	// addi r30,r3,24
3080: 	ctx.r30.s64 = ctx.r3.s64 + 24;
3081: 	// mr r31,r3
3082: 	ctx.r31.u64 = ctx.r3.u64;
3083: 	// mr r28,r4
3084: 	ctx.r28.u64 = ctx.r4.u64;
3085: 	// addi r3,r3,12
3086: 	ctx.r3.s64 = ctx.r3.s64 + 12;
3087: 	// mr r4,r30
3088: 	ctx.r4.u64 = ctx.r30.u64;
3089: 	// bl 0x823ec1b8
3090: 	ctx.lr = 0x8243CA4C;
3091: 	sub_823EC1B8(ctx, base);
3092: 	// mr r3,r30
3093: 	ctx.r3.u64 = ctx.r30.u64;
3094: 	// bl 0x82596378
3095: 	ctx.lr = 0x8243CA54;
3096: 	sub_82596378(ctx, base);
3097: 	// lwz r29,16(r31)
3098: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r31.u32 + 16);
3099: 	// lwz r11,0(r29)
3100: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
3101: 	// cmplw cr6,r11,r29
3102: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r29.u32, ctx.xer);
3103: 	// stw r11,80(r1)
3104: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
3105: 	// beq cr6,0x8243cac8
3106: 	if (ctx.cr6.eq) goto loc_8243CAC8;
3107: 	// lis r10,-32227
3108: 	ctx.r10.s64 = -2112028672;
3109: 	// addi r31,r10,18552
3110: 	ctx.r31.s64 = ctx.r10.s64 + 18552;
3111: loc_8243CA70:
3112: 	// addi r5,r11,12
3113: 	ctx.r5.s64 = ctx.r11.s64 + 12;
3114: 	// li r11,0
3115: 	ctx.r11.s64 = 0;
3116: 	// addi r10,r31,4
3117: 	ctx.r10.s64 = ctx.r31.s64 + 4;
3118: 	// lwz r9,0(r5)
3119: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r5.u32 + 0);
3120: loc_8243CA80:
3121: 	// lwz r8,0(r10)
3122: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
3123: 	// cmplw cr6,r9,r8
3124: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r8.u32, ctx.xer);
3125: 	// blt cr6,0x8243caa0
3126: 	if (ctx.cr6.lt) goto loc_8243CAA0;
3127: 	// addi r11,r11,1
3128: 	ctx.r11.s64 = ctx.r11.s64 + 1;
3129: 	// addi r10,r10,4
3130: 	ctx.r10.s64 = ctx.r10.s64 + 4;
3131: 	// cmplwi cr6,r11,16
3132: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
3133: 	// blt cr6,0x8243ca80
3134: 	if (ctx.cr6.lt) goto loc_8243CA80;
3135: 	// li r11,0
3136: 	ctx.r11.s64 = 0;
3137: loc_8243CAA0:
3138: 	// cmpw cr6,r11,r28
3139: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r28.s32, ctx.xer);
3140: 	// bne cr6,0x8243cab4
3141: 	if (!ctx.cr6.eq) goto loc_8243CAB4;
3142: 	// mr r4,r30
3143: 	ctx.r4.u64 = ctx.r30.u64;
3144: 	// addi r3,r1,88
3145: 	ctx.r3.s64 = ctx.r1.s64 + 88;
3146: 	// bl 0x8224dfc8
3147: 	ctx.lr = 0x8243CAB4;
3148: 	sub_8224DFC8(ctx, base);
3149: loc_8243CAB4:
3150: 	// addi r3,r1,80
3151: 	ctx.r3.s64 = ctx.r1.s64 + 80;
3152: 	// bl 0x825b65c0
3153: 	ctx.lr = 0x8243CABC;
3154: 	sub_825B65C0(ctx, base);
3155: 	// lwz r11,80(r1)
3156: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
3157: 	// cmplw cr6,r11,r29
3158: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r29.u32, ctx.xer);
3159: 	// bne cr6,0x8243ca70
3160: 	if (!ctx.cr6.eq) goto loc_8243CA70;
3161: loc_8243CAC8:
3162: 	// addi r1,r1,144
3163: 	ctx.r1.s64 = ctx.r1.s64 + 144;
3164: 	// b 0x82756708
3165: 	__restgprlr_28(ctx, base);
3166: 	return;
3167: }

=== Definition sub_82459238 : harmonyrecomp_recomp.21.cpp:2298 ===
2298: DEFINE_REX_FUNC(sub_82459238) {
2299: 	REX_FUNC_PROLOGUE();
2300: 	uint32_t ea{};
2301: 	// mflr r12
2302: 	ctx.r12.u64 = ctx.lr;
2303: 	// stw r12,-8(r1)
2304: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
2305: 	// std r31,-16(r1)
2306: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
2307: 	// stwu r1,-96(r1)
2308: 	ea = -96 + ctx.r1.u32;
2309: 	REX_STORE_U32(ea, ctx.r1.u32);
2310: 	ctx.r1.u32 = ea;
2311: 	// stw r4,124(r1)
2312: 	REX_STORE_U32(ctx.r1.u32 + 124, ctx.r4.u32);
2313: 	// addi r4,r1,124
2314: 	ctx.r4.s64 = ctx.r1.s64 + 124;
2315: 	// mr r31,r3
2316: 	ctx.r31.u64 = ctx.r3.u64;
2317: 	// bl 0x82459af8
2318: 	ctx.lr = 0x82459258;
2319: 	sub_82459AF8(ctx, base);
2320: 	// cmplwi r3,0
2321: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
2322: 	// beq 0x82459270
2323: 	if (ctx.cr0.eq) goto loc_82459270;
2324: 	// addi r4,r1,124
2325: 	ctx.r4.s64 = ctx.r1.s64 + 124;
2326: 	// mr r3,r31
2327: 	ctx.r3.u64 = ctx.r31.u64;
2328: 	// bl 0x82459948
2329: 	ctx.lr = 0x8245926C;
2330: 	sub_82459948(ctx, base);
2331: 	// lwz r3,0(r3)
2332: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
2333: loc_82459270:
2334: 	// addi r1,r1,96
2335: 	ctx.r1.s64 = ctx.r1.s64 + 96;
2336: 	// lwz r12,-8(r1)
2337: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
2338: 	// mtlr r12
2339: 	ctx.lr = ctx.r12.u64;
2340: 	// ld r31,-16(r1)
2341: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
2342: 	// blr 
2343: 	return;
2344: }

=== Definition sub_8246E588 : harmonyrecomp_recomp.21.cpp:54943 ===
54943: DEFINE_REX_FUNC(sub_8246E588) {
54944: 	REX_FUNC_PROLOGUE();
54945: 	uint32_t ea{};
54946: 	// mflr r12
54947: 	ctx.r12.u64 = ctx.lr;
54948: 	// stw r12,-8(r1)
54949: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
54950: 	// stwu r1,-96(r1)
54951: 	ea = -96 + ctx.r1.u32;
54952: 	REX_STORE_U32(ea, ctx.r1.u32);
54953: 	ctx.r1.u32 = ea;
54954: 	// lis r11,-32110
54955: 	ctx.r11.s64 = -2104360960;
54956: 	// mr r5,r3
54957: 	ctx.r5.u64 = ctx.r3.u64;
54958: 	// lwz r11,-9852(r11)
54959: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
54960: 	// cmplwi cr6,r11,0
54961: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
54962: 	// beq cr6,0x8246e5c8
54963: 	if (ctx.cr6.eq) goto loc_8246E5C8;
54964: 	// lwz r10,4(r11)
54965: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
54966: 	// cmplwi cr6,r10,0
54967: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
54968: 	// beq cr6,0x8246e5c8
54969: 	if (ctx.cr6.eq) goto loc_8246E5C8;
54970: 	// li r6,78
54971: 	ctx.r6.s64 = 78;
54972: 	// addi r4,r11,12
54973: 	ctx.r4.s64 = ctx.r11.s64 + 12;
54974: 	// mr r3,r10
54975: 	ctx.r3.u64 = ctx.r10.u64;
54976: 	// bl 0x8246d8e8
54977: 	ctx.lr = 0x8246E5C4;
54978: 	sub_8246D8E8(ctx, base);
54979: 	// b 0x8246e5cc
54980: 	goto loc_8246E5CC;
54981: loc_8246E5C8:
54982: 	// li r3,0
54983: 	ctx.r3.s64 = 0;
54984: loc_8246E5CC:
54985: 	// cmplwi cr6,r3,0
54986: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
54987: 	// beq cr6,0x8246e5dc
54988: 	if (ctx.cr6.eq) goto loc_8246E5DC;
54989: 	// lhz r3,12(r3)
54990: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 12);
54991: 	// b 0x8246e5e0
54992: 	goto loc_8246E5E0;
54993: loc_8246E5DC:
54994: 	// li r3,0
54995: 	ctx.r3.s64 = 0;
54996: loc_8246E5E0:
54997: 	// addi r1,r1,96
54998: 	ctx.r1.s64 = ctx.r1.s64 + 96;
54999: 	// lwz r12,-8(r1)
55000: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
55001: 	// mtlr r12
55002: 	ctx.lr = ctx.r12.u64;
55003: 	// blr 
55004: 	return;
55005: }

Files scanned: 66
sub_8246E588 definitions found: 1
sub_8243CA28 definitions found: 1
sub_82459238 definitions found: 1
sub_82225108 definitions found: 1
sub_823CA840 direct calls found: 12; contexts included: 12
sub_824380B8 direct calls found: 1; contexts included: 1
sub_8243B5A0 direct calls found: 3; contexts included: 3

````
<!-- END TRANSCRIPT: shop-side-trace-20261128-182249.txt -->


## armor-enumeration-filters-20261128-203404.txt

Historical project path: `harmonyrecomp/research/armor-enumeration-filters-20261128-203404.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `cbbd9e9ac7c4c8362bfff1819a7ed20d117c8ebf8e92e561fdb7ff3e15666c35`  
Normalized transcript SHA-256: `2e5464aa122c267daef95812398b79fba48c7e3444e3968b1dbce3753dc10d4f`

<!-- BEGIN TRANSCRIPT: armor-enumeration-filters-20261128-203404.txt -->
````text
Read-only static trace: armor shop enumeration and filter helpers
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Definitions only; runtime state, package loading, text resolution and save safety are not observed.

=== Definition sub_823C8BE8 : harmonyrecomp_recomp.16.cpp:16408 ===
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

=== Definition sub_823C96C8 : harmonyrecomp_recomp.16.cpp:18131 ===
18131: DEFINE_REX_FUNC(sub_823C96C8) {
18132: 	REX_FUNC_PROLOGUE();
18133: 	uint32_t ea{};
18134: 	// mflr r12
18135: 	ctx.r12.u64 = ctx.lr;
18136: 	// stw r12,-8(r1)
18137: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
18138: 	// stwu r1,-96(r1)
18139: 	ea = -96 + ctx.r1.u32;
18140: 	REX_STORE_U32(ea, ctx.r1.u32);
18141: 	ctx.r1.u32 = ea;
18142: 	// lis r10,-32227
18143: 	ctx.r10.s64 = -2112028672;
18144: 	// li r11,0
18145: 	ctx.r11.s64 = 0;
18146: 	// addi r10,r10,18552
18147: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
18148: 	// addi r10,r10,4
18149: 	ctx.r10.s64 = ctx.r10.s64 + 4;
18150: loc_823C96E4:
18151: 	// lwz r9,0(r10)
18152: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
18153: 	// cmplw cr6,r3,r9
18154: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
18155: 	// blt cr6,0x823c9738
18156: 	if (ctx.cr6.lt) goto loc_823C9738;
18157: 	// addi r11,r11,1
18158: 	ctx.r11.s64 = ctx.r11.s64 + 1;
18159: 	// addi r10,r10,4
18160: 	ctx.r10.s64 = ctx.r10.s64 + 4;
18161: 	// cmplwi cr6,r11,16
18162: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
18163: 	// blt cr6,0x823c96e4
18164: 	if (ctx.cr6.lt) goto loc_823C96E4;
18165: 	// li r7,0
18166: 	ctx.r7.s64 = 0;
18167: loc_823C9704:
18168: 	// bl 0x823c8be8
18169: 	ctx.lr = 0x823C9708;
18170: 	sub_823C8BE8(ctx, base);
18171: 	// cmplwi cr6,r7,15
18172: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, 15, ctx.xer);
18173: 	// bgt cr6,0x823c97e4
18174: 	if (ctx.cr6.gt) goto loc_823C97E4;
18175: 	// lis r12,-32226
18176: 	ctx.r12.s64 = -2111963136;
18177: 	// addi r12,r12,-4648
18178: 	ctx.r12.s64 = ctx.r12.s64 + -4648;
18179: 	// lbzx r0,r12,r7
18180: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r7.u32);
18181: 	// lis r12,-32195
18182: 	ctx.r12.s64 = -2109931520;
18183: 	// nop 
18184: 	// addi r12,r12,-26824
18185: 	ctx.r12.s64 = ctx.r12.s64 + -26824;
18186: 	// nop 
18187: 	// add r12,r12,r0
18188: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
18189: 	// mtctr r12
18190: 	ctx.ctr.u64 = ctx.r12.u64;
18191: 	// bctr 
18192: 	switch (ctx.r7.u32) {
18193: 	case 0:
18194: 		goto loc_823C97E4;
18195: 	case 1:
18196: 		goto loc_823C97E4;
18197: 	case 2:
18198: 		goto loc_823C97E4;
18199: 	case 3:
18200: 		goto loc_823C9740;
18201: 	case 4:
18202: 		goto loc_823C9748;
18203: 	case 5:
18204: 		goto loc_823C97C4;
18205: 	case 6:
18206: 		goto loc_823C9798;
18207: 	case 7:
18208: 		goto loc_823C97C4;
18209: 	case 8:
18210: 		goto loc_823C97C4;
18211: 	case 9:
18212: 		goto loc_823C97BC;
18213: 	case 10:
18214: 		goto loc_823C97C4;
18215: 	case 11:
18216: 		goto loc_823C97CC;
18217: 	case 12:
18218: 		goto loc_823C97D4;
18219: 	case 13:
18220: 		goto loc_823C97F8;
18221: 	case 14:
18222: 		goto loc_823C97E4;
18223: 	case 15:
18224: 		goto loc_823C97B4;
18225: 	default:
18226: 		__builtin_trap(); // Switch case out of range
18227: 	}
18228: loc_823C9738:
18229: 	// mr r7,r11
18230: 	ctx.r7.u64 = ctx.r11.u64;
18231: 	// b 0x823c9704
18232: 	goto loc_823C9704;
18233: loc_823C9740:
18234: 	// li r3,0
18235: 	ctx.r3.s64 = 0;
18236: 	// b 0x823c97e8
18237: 	goto loc_823C97E8;
18238: loc_823C9748:
18239: 	// bl 0x8246e588
18240: 	ctx.lr = 0x823C974C;
18241: 	sub_8246E588(ctx, base);
18242: 	// cmplwi cr6,r3,1
18243: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 1, ctx.xer);
18244: 	// blt cr6,0x823c97e4
18245: 	if (ctx.cr6.lt) goto loc_823C97E4;
18246: 	// beq cr6,0x823c9790
18247: 	if (ctx.cr6.eq) goto loc_823C9790;
18248: 	// cmplwi cr6,r3,3
18249: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 3, ctx.xer);
18250: 	// blt cr6,0x823c9788
18251: 	if (ctx.cr6.lt) goto loc_823C9788;
18252: 	// beq cr6,0x823c9780
18253: 	if (ctx.cr6.eq) goto loc_823C9780;
18254: 	// cmplwi cr6,r3,5
18255: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 5, ctx.xer);
18256: 	// blt cr6,0x823c9778
18257: 	if (ctx.cr6.lt) goto loc_823C9778;
18258: 	// bne cr6,0x823c97e4
18259: 	if (!ctx.cr6.eq) goto loc_823C97E4;
18260: 	// li r3,6
18261: 	ctx.r3.s64 = 6;
18262: 	// b 0x823c97e8
18263: 	goto loc_823C97E8;
18264: loc_823C9778:
18265: 	// li r3,5
18266: 	ctx.r3.s64 = 5;
18267: 	// b 0x823c97e8
18268: 	goto loc_823C97E8;
18269: loc_823C9780:
18270: 	// li r3,4
18271: 	ctx.r3.s64 = 4;
18272: 	// b 0x823c97e8
18273: 	goto loc_823C97E8;
18274: loc_823C9788:
18275: 	// li r3,3
18276: 	ctx.r3.s64 = 3;
18277: 	// b 0x823c97e8
18278: 	goto loc_823C97E8;
18279: loc_823C9790:
18280: 	// li r3,2
18281: 	ctx.r3.s64 = 2;
18282: 	// b 0x823c97e8
18283: 	goto loc_823C97E8;
18284: loc_823C9798:
18285: 	// bl 0x8246ec70
18286: 	ctx.lr = 0x823C979C;
18287: 	sub_8246EC70(ctx, base);
18288: 	// cmpwi cr6,r3,1
18289: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
18290: 	// beq cr6,0x823c97b4
18291: 	if (ctx.cr6.eq) goto loc_823C97B4;
18292: 	// cmpwi cr6,r3,2
18293: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
18294: 	// bne cr6,0x823c97c4
18295: 	if (!ctx.cr6.eq) goto loc_823C97C4;
18296: 	// li r3,13
18297: 	ctx.r3.s64 = 13;
18298: 	// b 0x823c97e8
18299: 	goto loc_823C97E8;
18300: loc_823C97B4:
18301: 	// li r3,12
18302: 	ctx.r3.s64 = 12;
18303: 	// b 0x823c97e8
18304: 	goto loc_823C97E8;
18305: loc_823C97BC:
18306: 	// cmplwi cr6,r3,4
18307: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 4, ctx.xer);
18308: loc_823C97C0:
18309: 	// beq cr6,0x823c97b4
18310: 	if (ctx.cr6.eq) goto loc_823C97B4;
18311: loc_823C97C4:
18312: 	// li r3,8
18313: 	ctx.r3.s64 = 8;
18314: 	// b 0x823c97e8
18315: 	goto loc_823C97E8;
18316: loc_823C97CC:
18317: 	// cmplwi cr6,r3,3
18318: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 3, ctx.xer);
18319: 	// b 0x823c97c0
18320: 	goto loc_823C97C0;
18321: loc_823C97D4:
18322: 	// cmplwi cr6,r3,2
18323: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 2, ctx.xer);
18324: 	// beq cr6,0x823c97b4
18325: 	if (ctx.cr6.eq) goto loc_823C97B4;
18326: 	// cmplwi cr6,r3,10
18327: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 10, ctx.xer);
18328: 	// beq cr6,0x823c97b4
18329: 	if (ctx.cr6.eq) goto loc_823C97B4;
18330: loc_823C97E4:
18331: 	// li r3,-1
18332: 	ctx.r3.s64 = -1;
18333: loc_823C97E8:
18334: 	// addi r1,r1,96
18335: 	ctx.r1.s64 = ctx.r1.s64 + 96;
18336: 	// lwz r12,-8(r1)
18337: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
18338: 	// mtlr r12
18339: 	ctx.lr = ctx.r12.u64;
18340: 	// blr 
18341: 	return;
18342: loc_823C97F8:
18343: 	// li r3,14
18344: 	ctx.r3.s64 = 14;
18345: 	// b 0x823c97e8
18346: 	goto loc_823C97E8;
18347: }

=== Definition sub_823CA840 : harmonyrecomp_recomp.16.cpp:20928 ===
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

=== Definition sub_8246D6A8 : harmonyrecomp_recomp.21.cpp:52683 ===
52683: DEFINE_REX_FUNC(sub_8246D6A8) {
52684: 	REX_FUNC_PROLOGUE();
52685: 	uint32_t ea{};
52686: 	// mflr r12
52687: 	ctx.r12.u64 = ctx.lr;
52688: 	// bl 0x827566bc
52689: 	ctx.lr = 0x8246D6B0;
52690: 	__savegprlr_29(ctx, base);
52691: 	// stwu r1,-176(r1)
52692: 	ea = -176 + ctx.r1.u32;
52693: 	REX_STORE_U32(ea, ctx.r1.u32);
52694: 	ctx.r1.u32 = ea;
52695: 	// lis r11,-32110
52696: 	ctx.r11.s64 = -2104360960;
52697: 	// lwz r11,-9868(r11)
52698: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9868);
52699: 	// cmplwi cr6,r11,0
52700: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
52701: 	// bne cr6,0x8246d6cc
52702: 	if (!ctx.cr6.eq) goto loc_8246D6CC;
52703: 	// li r3,0
52704: 	ctx.r3.s64 = 0;
52705: 	// b 0x8246d738
52706: 	goto loc_8246D738;
52707: loc_8246D6CC:
52708: 	// cmplwi cr6,r3,0
52709: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
52710: 	// bne cr6,0x8246d6dc
52711: 	if (!ctx.cr6.eq) goto loc_8246D6DC;
52712: 	// li r29,0
52713: 	ctx.r29.s64 = 0;
52714: 	// b 0x8246d6e4
52715: 	goto loc_8246D6E4;
52716: loc_8246D6DC:
52717: 	// lwz r11,16(r3)
52718: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 16);
52719: 	// lwz r29,8(r11)
52720: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
52721: loc_8246D6E4:
52722: 	// lwz r31,4(r4)
52723: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r4.u32 + 4);
52724: 	// lwz r30,8(r4)
52725: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r4.u32 + 8);
52726: 	// b 0x8246d72c
52727: 	goto loc_8246D72C;
52728: loc_8246D6F0:
52729: 	// mr r4,r31
52730: 	ctx.r4.u64 = ctx.r31.u64;
52731: 	// addi r3,r1,80
52732: 	ctx.r3.s64 = ctx.r1.s64 + 80;
52733: 	// bl 0x8246d4a8
52734: 	ctx.lr = 0x8246D6FC;
52735: 	sub_8246D4A8(ctx, base);
52736: 	// lwz r11,124(r1)
52737: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
52738: 	// cmplwi cr6,r11,0
52739: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
52740: 	// beq cr6,0x8246d718
52741: 	if (ctx.cr6.eq) goto loc_8246D718;
52742: 	// lwz r11,120(r1)
52743: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 120);
52744: 	// cmplw cr6,r11,r29
52745: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r29.u32, ctx.xer);
52746: 	// ble cr6,0x8246d718
52747: 	if (!ctx.cr6.gt) goto loc_8246D718;
52748: 	// mr r29,r11
52749: 	ctx.r29.u64 = ctx.r11.u64;
52750: loc_8246D718:
52751: 	// li r5,0
52752: 	ctx.r5.s64 = 0;
52753: 	// li r4,1
52754: 	ctx.r4.s64 = 1;
52755: 	// addi r3,r1,84
52756: 	ctx.r3.s64 = ctx.r1.s64 + 84;
52757: 	// bl 0x82371af8
52758: 	ctx.lr = 0x8246D728;
52759: 	sub_82371AF8(ctx, base);
52760: 	// addi r31,r31,60
52761: 	ctx.r31.s64 = ctx.r31.s64 + 60;
52762: loc_8246D72C:
52763: 	// cmplw cr6,r31,r30
52764: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
52765: 	// bne cr6,0x8246d6f0
52766: 	if (!ctx.cr6.eq) goto loc_8246D6F0;
52767: 	// mr r3,r29
52768: 	ctx.r3.u64 = ctx.r29.u64;
52769: loc_8246D738:
52770: 	// addi r1,r1,176
52771: 	ctx.r1.s64 = ctx.r1.s64 + 176;
52772: 	// b 0x8275670c
52773: 	__restgprlr_29(ctx, base);
52774: 	return;
52775: }

Files scanned: 66
sub_8246D6A8 definitions found: 1
sub_823C8BE8 definitions found: 1
sub_823C96C8 definitions found: 1
sub_823CA840 definitions found: 1

````
<!-- END TRANSCRIPT: armor-enumeration-filters-20261128-203404.txt -->


## armor-descriptor-eligibility-20261128-203624.txt

Historical project path: `harmonyrecomp/research/armor-descriptor-eligibility-20261128-203624.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `846786573b9fd49e2df548d065e065a42f1efedc9b7de7b66c95ed477ea70d2e`  
Normalized transcript SHA-256: `db7162fb1d342e579dad589ef27ddf44035d2111084ebc86a4ebfd93124b32e1`

<!-- BEGIN TRANSCRIPT: armor-descriptor-eligibility-20261128-203624.txt -->
````text
Read-only static trace: descriptor construction and item eligibility helpers
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Definitions only; runtime registration, character eligibility, text resolution and save safety are not observed.

=== Definition sub_823C98B0 : harmonyrecomp_recomp.16.cpp:18487 ===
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

=== Definition sub_8246D4A8 : harmonyrecomp_recomp.21.cpp:52393 ===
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

=== Definition sub_8246E588 : harmonyrecomp_recomp.21.cpp:54943 ===
54943: DEFINE_REX_FUNC(sub_8246E588) {
54944: 	REX_FUNC_PROLOGUE();
54945: 	uint32_t ea{};
54946: 	// mflr r12
54947: 	ctx.r12.u64 = ctx.lr;
54948: 	// stw r12,-8(r1)
54949: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
54950: 	// stwu r1,-96(r1)
54951: 	ea = -96 + ctx.r1.u32;
54952: 	REX_STORE_U32(ea, ctx.r1.u32);
54953: 	ctx.r1.u32 = ea;
54954: 	// lis r11,-32110
54955: 	ctx.r11.s64 = -2104360960;
54956: 	// mr r5,r3
54957: 	ctx.r5.u64 = ctx.r3.u64;
54958: 	// lwz r11,-9852(r11)
54959: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
54960: 	// cmplwi cr6,r11,0
54961: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
54962: 	// beq cr6,0x8246e5c8
54963: 	if (ctx.cr6.eq) goto loc_8246E5C8;
54964: 	// lwz r10,4(r11)
54965: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
54966: 	// cmplwi cr6,r10,0
54967: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
54968: 	// beq cr6,0x8246e5c8
54969: 	if (ctx.cr6.eq) goto loc_8246E5C8;
54970: 	// li r6,78
54971: 	ctx.r6.s64 = 78;
54972: 	// addi r4,r11,12
54973: 	ctx.r4.s64 = ctx.r11.s64 + 12;
54974: 	// mr r3,r10
54975: 	ctx.r3.u64 = ctx.r10.u64;
54976: 	// bl 0x8246d8e8
54977: 	ctx.lr = 0x8246E5C4;
54978: 	sub_8246D8E8(ctx, base);
54979: 	// b 0x8246e5cc
54980: 	goto loc_8246E5CC;
54981: loc_8246E5C8:
54982: 	// li r3,0
54983: 	ctx.r3.s64 = 0;
54984: loc_8246E5CC:
54985: 	// cmplwi cr6,r3,0
54986: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
54987: 	// beq cr6,0x8246e5dc
54988: 	if (ctx.cr6.eq) goto loc_8246E5DC;
54989: 	// lhz r3,12(r3)
54990: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 12);
54991: 	// b 0x8246e5e0
54992: 	goto loc_8246E5E0;
54993: loc_8246E5DC:
54994: 	// li r3,0
54995: 	ctx.r3.s64 = 0;
54996: loc_8246E5E0:
54997: 	// addi r1,r1,96
54998: 	ctx.r1.s64 = ctx.r1.s64 + 96;
54999: 	// lwz r12,-8(r1)
55000: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
55001: 	// mtlr r12
55002: 	ctx.lr = ctx.r12.u64;
55003: 	// blr 
55004: 	return;
55005: }

Files scanned: 66
sub_8246D4A8 definitions found: 1
sub_823C98B0 definitions found: 1
sub_8246E588 definitions found: 1

````
<!-- END TRANSCRIPT: armor-descriptor-eligibility-20261128-203624.txt -->
