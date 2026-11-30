# Boot virtual dispatch and player-module research

Four complete normalized historical report transcripts from 2026-11-28. These are static generated-code scans and inventories, not runtime proof of object identity, pointer provenance, movement behavior, a speed formula, or a virtual target. Historical findings and next steps can be superseded by later research.

The default-module +28 scan found 128 candidate functions, printed five of five +2340-store contexts but only 20 of 109 +332-load contexts, and printed only 15 candidate definitions (which may be capped). Ranking and stale aliases do not prove identity or reachability. The factory trace observes an export-resolution call and an indirect invocation but does not identify the chosen module or object. The targeted player scan covered 12 of 13 requested modules, with dllnathan absent; its alias heuristic and instruction filters can miss candidates and generate false positives. The module inventory is bounded and does not resolve ordinal 1 or the vtable. Consult each report for scope and caps. Associated scripts remain separate.

SHA-256 values describe the project-exported source bytes used here, not independently verified original local bytes. Transcripts are decoded as UTF-8 (BOM retained if present), with CRLF and CR normalized to LF. Keep original backups for byte-exact archival. Report paths are historical and may expose local path details.

## boot-vtable-candidates-20261128-215248-975.txt

- Original project path: `harmonyrecomp/research/boot-vtable-candidates-20261128-215248-975.txt`
- SHA-256 of project-exported bytes: `362e3d21f6211356d8aaee379f0414eadeea5a7801b8dfe7be63510fe9b9f7d0`
- Export size: 323556 bytes

<!-- BEGIN TRANSCRIPT boot-vtable-candidates-20261128-215248-975.txt -->
`````text
READ-ONLY BOOT EFFECT VIRTUAL TARGET CANDIDATE SEARCH
Only this new report is written; game files, saves, settings and mod packages are not changed.
Static heuristic only: no virtual table target, pointer identity, register liveness, control flow or runtime behavior is proven.
In sub_8245B008, object = *(input r3+2340); vtable slot +332 is invoked with r4 = sub-buffer.
The candidate effect is at sub-buffer +28 if the prior selector-1 pointer chain executes.
Searches for +28 loads from r4 or a register ever copied from r4 within a function; neighboring reads increase rank.
Aliases may be stale, and dynamic/indexed accesses, interprocedural aliases and nonstandard code may be missed.
Separately searches PPC comment stores at +2340 and indirect-call-like loads from +332; identical offsets can be unrelated.
Source paths can reveal your Windows username. Functions/contexts are capped; totals are reported.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default; numbered files: 66

=== RANKED +28 READER CANDIDATES ===
Candidate functions: 128; listing cap: 300. Scores are heuristics, NOT confidence or proof.
1. score=85 sub_8222A608 harmonyrecomp_recomp.0.cpp:25586-25775 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r30,r4]
    25606: // lwz r4,28(r4); 25639: // lwz r11,0(r30); 25643: // lwz r11,4(r30); 25674: // lfs f9,24(r30); 25716: // lfs f0,12(r30); 25734: // lwz r11,20(r30); 25744: // lfs f1,8(r30); 25751: // lfs f0,16(r30); 25755: // lfs f13,12(r30)
2. score=85 sub_82727728 harmonyrecomp_recomp.47.cpp:58633-59902 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r26,r4]
    58646: // lwz r11,8(r4); 58650: // lwz r30,0(r4); 58654: // lwz r27,4(r4); 58658: // lwz r25,28(r4); 58893: // lwz r10,16(r26); 58898: // lwz r10,12(r26); 59148: // lwz r11,24(r26); 59153: // lwz r11,20(r26)
3. score=80 sub_8222DD18 harmonyrecomp_recomp.0.cpp:34200-34376 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r30,r4]
    34247: // lwz r9,28(r30); 34294: // lwz r10,0(r30); 34300: // lwz r10,4(r30); 34304: // lfs f0,24(r30); 34316: // lfs f0,12(r30); 34334: // lwz r11,20(r30); 34344: // lfs f1,8(r30); 34351: // lfs f13,16(r30); 34357: // lfs f12,12(r30)
4. score=80 sub_8222DF60 harmonyrecomp_recomp.0.cpp:34549-34736 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r30,r4]
    34637: // lwz r10,0(r30); 34643: // lwz r10,4(r30); 34647: // lwz r10,8(r30); 34651: // lwz r10,12(r30); 34655: // lfs f0,16(r30); 34665: // lfs f0,20(r30); 34700: // lfs f13,24(r30); 34704: // lfs f12,20(r30); 34722: // lfs f0,28(r30)
5. score=80 sub_8222E358 harmonyrecomp_recomp.0.cpp:35156-35372 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r30,r4]
    35247: // lfs f0,12(r30); 35265: // lfs f1,16(r30); 35270: // lfs f13,4(r30); 35275: // lfs f12,8(r30); 35278: // lfs f11,20(r30); 35283: // lfs f10,24(r30); 35288: // lwz r10,0(r30); 35337: // lhz r11,28(r30)
6. score=80 sub_8225A858 harmonyrecomp_recomp.2.cpp:6275-6760 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r30,r4]
    6348: // lwz r11,28(r30); 6379: // lwz r11,0(r30); 6400: // lwz r7,28(r30); 6441: // lwz r11,28(r30); 6445: // lwz r11,4(r30); 6464: // lwz r11,0(r30); 6468: // lfs f0,16(r30); 6475: // lwz r10,28(r30); 6496: // lbz r11,20(r30); 6502: // lfs f0,24(r30); 6508: // lfs f0,8(r30); 6514: // lfs f0,12(r30); 6522: // lwz r10,28(r30); 6528: // lwz r11,0(r4); 6553: // lwz r6,4(r30); 6555: // lwz r5,0(r30); 6557: // lwz r10,28(r30); 6563: // lwz r11,0(r4)
7. score=80 sub_822707E0 harmonyrecomp_recomp.2.cpp:60949-61156 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r30,r4]
    60976: // lhz r11,0(r4); 60978: // lwz r29,4(r4); 61036: // lwz r10,20(r30); 61077: // lbz r27,8(r30); 61081: // lwz r25,12(r30); 61083: // lwz r24,24(r30); 61085: // lwz r23,28(r30); 61089: // lwz r3,16(r30)
8. score=80 sub_825CF898 harmonyrecomp_recomp.35.cpp:41163-41617 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r30,r4]
    41190: // lwz r11,0(r4); 41194: // lwz r11,20(r4); 41203: // lwz r11,24(r30); 41216: // lwz r10,4(r30); 41277: // lwz r7,16(r30); 41279: // lwz r5,8(r30); 41281: // lwz r4,4(r30); 41283: // lwz r11,12(r30); 41475: // lwz r4,4(r30); 41487: // lwz r11,28(r30)
9. score=80 sub_825DDEC8 harmonyrecomp_recomp.36.cpp:1454-1640 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r11,r4]
    1481: // lwz r8,0(r4); 1493: // lwz r9,4(r11); 1501: // lwz r9,8(r11); 1505: // lwz r9,12(r11); 1509: // lwz r9,16(r11); 1513: // lwz r9,20(r11); 1517: // lwz r9,24(r11); 1521: // lwz r9,28(r11)
10. score=80 sub_82612728 harmonyrecomp_recomp.37.cpp:55850-56215 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r3,r30,r4]
    55905: // lwz r10,12(r3); 55913: // lwz r4,8(r3); 55962: // lwz r10,12(r3); 55970: // lwz r4,8(r3); 55996: // lwz r4,0(r30); 56022: // lwz r4,4(r30); 56048: // lwz r4,8(r30); 56074: // lwz r3,12(r30); 56080: // lwz r11,16(r30); 56098: // lwz r4,16(r30); 56110: // lwz r4,12(r30); 56122: // lwz r4,20(r30); 56148: // lwz r4,24(r30); 56174: // lwz r4,28(r30)
11. score=80 sub_826129A0 harmonyrecomp_recomp.37.cpp:56217-56609 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r28,r4,r6]
    56231: // lwz r4,0(r4); 56257: // lwz r3,0(r28); 56263: // lwz r4,4(r28); 56286: // lwz r3,4(r28); 56292: // lwz r4,8(r28); 56315: // lwz r3,8(r28); 56323: // lwz r4,12(r28); 56343: // lwz r4,16(r28); 56373: // lwz r3,16(r28); 56379: // lwz r4,20(r28); 56402: // lwz r3,20(r28); 56408: // lwz r4,24(r28); 56431: // lwz r3,24(r28); 56437: // lwz r4,28(r28); 56460: // lwz r3,28(r28)
12. score=80 sub_826632B0 harmonyrecomp_recomp.40.cpp:54781-55027 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r31,r4]
    54843: // lwz r11,12(r31); 54845: // lwz r9,4(r31); 54851: // lwz r8,0(r31); 54853: // lwz r6,8(r31); 54859: // lwz r10,16(r31); 54889: // lwz r6,28(r31); 54897: // lwz r9,20(r31); 54901: // lwz r10,24(r31)
13. score=80 sub_82673758 harmonyrecomp_recomp.41.cpp:22352-23361 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r29,r4]
    22467: // lfs f2,16(r29); 22473: // lfs f31,20(r29); 22478: // lfs f30,12(r29); 22481: // lfs f29,8(r29); 22484: // lfs f28,4(r29); 22487: // lfs f27,0(r29); 22532: // lfs f28,24(r29); 22537: // lfs f27,28(r29)
14. score=80 sub_82783B68 harmonyrecomp_recomp.52.cpp:21538-22378 offsets=[0,4,8,12,16,20,24,28] potential-aliases=[r28,r4]
    21555: // lwz r20,0(r4); 21576: // lwz r11,4(r4); 21606: // lwz r11,4(r28); 21631: // lwz r11,16(r28); 21635: // lwz r4,12(r28); 21677: // lwz r6,8(r28); 21922: // lwz r11,24(r28); 21936: // lwz r9,20(r28); 21951: // lwz r9,28(r28); 22131: // lwz r11,4(r28); 22143: // lwz r11,4(r28); 22250: // lwz r11,12(r28); 22260: // lwz r10,8(r28); 22352: // lwz r7,28(r28)
15. score=75 sub_82616A10 harmonyrecomp_recomp.38.cpp:3059-3442 offsets=[4,8,12,16,20,24,28] potential-aliases=[r31,r4]
    3071: // lbz r11,28(r4); 3092: // lwz r11,8(r31); 3101: // lwz r11,12(r31); 3121: // lwz r11,16(r31); 3125: // lwz r10,20(r31); 3127: // lwz r9,24(r31); 3131: // lbz r8,28(r31); 3413: // lbz r11,28(r31); 3426: // lwz r11,4(r31); 3432: // lbz r11,28(r31)
16. score=75 sub_82622138 harmonyrecomp_recomp.38.cpp:30555-30979 offsets=[4,8,12,16,20,24,28] potential-aliases=[r4]
    30578: // lwz r11,4(r4); 30596: // lwz r11,8(r4); 30614: // lwz r11,12(r4); 30632: // lwz r11,16(r4); 30650: // lwz r11,20(r4); 30668: // lwz r11,24(r4); 30686: // lwz r11,28(r4)
17. score=75 sub_82634618 harmonyrecomp_recomp.39.cpp:11388-12376 offsets=[4,8,12,16,20,24,28] potential-aliases=[r4]
    11906: // lwz r6,4(r4); 11930: // lwz r8,4(r4); 11961: // lwz r10,4(r4); 12059: // lwz r10,4(r4); 12067: // lfs f11,12(r4); 12073: // lfs f9,24(r4); 12080: // lfs f13,8(r4); 12085: // lfs f12,16(r4); 12090: // lfs f10,20(r4); 12095: // lfs f8,28(r4)
18. score=70 sub_822AAD78 harmonyrecomp_recomp.5.cpp:8761-9118 offsets=[0,4,8,16,20,24,28] potential-aliases=[r30,r4]
    8792: // lhz r11,0(r4); 8794: // lwz r29,4(r4); 8893: // lbz r27,8(r30); 8895: // lbz r26,16(r30); 8897: // lwz r25,20(r30); 8901: // lwz r3,24(r30); 8976: // lwz r10,28(r30); 9048: // lbz r11,28(r30); 9069: // lbz r11,28(r30); 9084: // lbz r11,28(r30)
19. score=70 sub_823C7228 harmonyrecomp_recomp.16.cpp:12544-13296 offsets=[4,8,12,16,20,24,28] potential-aliases=[r11,r4]
    12559: // lwz r10,4(r4); 12585: // lfs f13,12(r4); 12609: // lfs f12,24(r4); 12629: // lfs f0,8(r4); 12637: // lfs f11,16(r4); 12658: // lfs f11,28(r11); 12730: // lfs f12,20(r11); 12975: // lwz r10,8(r11); 12979: // lwz r9,12(r11); 12987: // lfs f0,16(r11); 13000: // lfs f13,12(r11); 13006: // lfs f0,20(r11); 13011: // lfs f12,16(r11); 13016: // lfs f11,8(r11)
20. score=70 sub_824626F0 harmonyrecomp_recomp.21.cpp:24945-27635 offsets=[4,8,12,16,20,24,28] potential-aliases=[r30,r4]
    25040: // lha r11,4(r30); 25095: // lwz r3,4(r30); 25134: // lwz r3,8(r30); 25201: // lha r11,12(r30); 25263: // lfs f0,12(r30); 25272: // lfs f0,16(r30); 25280: // lwz r10,4(r30); 25339: // lbz r11,4(r30); 25376: // lbz r5,8(r30); 25382: // lhz r9,4(r30); 25410: // lwz r4,4(r30); 25421: // lwz r11,4(r30); 25467: // lha r11,8(r30); 25572: // lha r11,8(r30); 25597: // lwz r11,24(r30); 25614: // lha r9,16(r30); 25627: // lha r7,12(r30); 25641: // lhz r4,20(r30); 25785: // lha r5,8(r30); 25797: // lwz r11,24(r30); 25831: // lwz r11,24(r30); 25904: // lwz r11,24(r30); 25992: // lha r11,8(r30); 26026: // lha r9,8(r30); 26085: // lwz r11,24(r30); 26148: // lha r11,8(r30); 26150: // lwz r10,24(r30); 26186: // lwz r11,24(r30); 26227: // lwz r11,12(r30); 26286: // lwz r11,12(r30); 26301: // lfs f2,8(r30); 26305: // lfs f1,4(r30); 26547: // lfs f30,20(r30); 26568: // lwz r11,28(r30); 26611: // lwz r11,28(r30); 26640: // lwz r11,28(r30); 26672: // lwz r11,28(r30); 26695: // lwz r11,28(r30); 26791: // lwz r10,28(r30); 26911: // lwz r10,28(r30); 26998: // lwz r11,28(r30); 27066: // lwz r11,28(r30); 27243: // lwz r11,28(r30); 27302: // lfs f0,4(r30); 27313: // lfs f0,8(r30); 27442: // lwz r11,4(r30); 27446: // lwz r11,8(r30); 27467: // lfs f1,24(r30); 27482: // lwz r11,28(r30); 27495: // lwz r10,28(r30); 27532: // lfs f2,16(r30); 27536: // lfs f1,12(r30)
21. score=70 sub_82618E90 harmonyrecomp_recomp.38.cpp:8441-9389 offsets=[0,4,8,12,16,20,28] potential-aliases=[r26,r4]
    8500: // lfs f2,20(r26); 8504: // lfs f1,16(r26); 8507: // lwz r7,12(r26); 8509: // lwz r6,8(r26); 8511: // lwz r5,4(r26); 8513: // lwz r4,0(r26); 8518: // lwz r11,28(r26)
22. score=70 sub_82689360 harmonyrecomp_recomp.42.cpp:3948-4801 offsets=[0,4,8,12,20,24,28] potential-aliases=[r30,r4]
    4133: // lwz r8,4(r30); 4254: // lwz r4,12(r30); 4258: // lwz r7,8(r30); 4373: // lwz r6,20(r30); 4379: // lwz r4,12(r30); 4383: // lwz r11,0(r30); 4588: // lwz r23,24(r30); 4723: // lwz r10,28(r30)
23. score=65 sub_8236B8F0 harmonyrecomp_recomp.12.cpp:40474-40718 offsets=[8,12,16,20,24,28] potential-aliases=[r4]
    40478: // lfs f0,24(r4); 40486: // lfs f0,28(r4); 40582: // lfs f0,12(r4); 40613: // lfs f12,20(r4); 40646: // lfs f0,16(r4); 40649: // lfs f13,8(r4)
24. score=65 sub_825DE4D0 harmonyrecomp_recomp.36.cpp:2361-2562 offsets=[0,4,8,20,24,28] potential-aliases=[r4]
    2376: // lwz r30,28(r4); 2378: // lwz r29,0(r4); 2382: // lwz r9,4(r4); 2412: // lwz r11,8(r4); 2421: // lwz r11,20(r4); 2423: // lwz r31,24(r4)
25. score=65 sub_82788608 harmonyrecomp_recomp.52.cpp:32407-33272 offsets=[0,4,16,20,24,28] potential-aliases=[r4]
    32431: // lwz r11,0(r4); 32437: // lhz r23,28(r4); 32443: // lwz r26,4(r4); 32447: // lwz r19,16(r4); 32449: // lwz r24,20(r4); 32451: // lwz r21,24(r4)
26. score=65 sub_8279F350 harmonyrecomp_recomp.53.cpp:14226-14682 offsets=[8,12,16,20,24,28] potential-aliases=[r30,r4]
    14244: // lwz r28,12(r4); 14248: // lwz r4,28(r4); 14259: // lwz r25,20(r30); 14263: // lwz r26,24(r30); 14384: // lwz r4,16(r30); 14388: // lwz r3,8(r30); 14533: // lwz r11,16(r30)
27. score=65 sub_82873FD8 harmonyrecomp_recomp.61.cpp:17904-27735 offsets=[0,4,12,16,24,28] potential-aliases=[r31,r4]
    18335: // lwz r11,28(r4); 18484: // lwz r11,12(r4); 18508: // lwz r11,28(r4); 18552: // lwz r11,0(r31); 18561: // lbz r8,24(r31); 18577: // lwz r3,0(r31); 18616: // lwz r3,0(r31); 18663: // lwz r21,4(r31); 19177: // lwz r3,0(r31); 19281: // lwz r30,0(r31); 19477: // lwz r10,12(r31); 20343: // lwz r3,0(r31); 20539: // lwz r30,0(r31); 20767: // lwz r30,0(r31); 20897: // lwz r3,0(r31); 20934: // lbz r27,28(r31); 20953: // lwz r3,0(r31); 20986: // lwz r30,0(r31); 21143: // lwz r30,0(r31); 21427: // lwz r30,0(r31); 21563: // lwz r3,0(r31); 21593: // lwz r3,0(r31); 21631: // lwz r30,0(r31); 21788: // lwz r11,0(r31); 21871: // lwz r5,0(r31); 21884: // lwz r24,4(r31); 22436: // lwz r3,0(r31); 22545: // lwz r11,0(r31); 22560: // lwz r30,0(r31); 22723: // lwz r11,0(r31); 22760: // lwz r30,0(r31); 22955: // lwz r10,12(r31); 23713: // lwz r3,0(r31); 23991: // lbz r9,28(r31); 24197: // lwz r30,0(r31); 24433: // lwz r30,0(r31); 24569: // lwz r3,0(r31); 24608: // lwz r3,0(r31); 24638: // lwz r3,0(r31); 24683: // lwz r30,0(r31); 24844: // lwz r11,0(r31); 24904: // lwz r10,0(r31); 24996: // lwz r8,4(r31); 25004: // lbz r4,28(r31); 25238: // lwz r23,16(r4); 25255: // lwz r30,0(r31); 25757: // lwz r11,0(r31); 26796: // lwz r30,0(r31); 26965: // lwz r11,0(r31); 27058: // lwz r3,0(r31); 27086: // lwz r3,0(r31); 27120: // lwz r30,0(r31); 27277: // lwz r10,0(r31)
28. score=65 sub_828AE628 harmonyrecomp_recomp.64.cpp:34397-39314 offsets=[0,4,12,16,24,28] potential-aliases=[r23,r4]
    34750: // lwz r11,16(r4); 34916: // lwz r11,12(r4); 34940: // lwz r11,28(r4); 35010: // lwz r11,0(r23); 35032: // lwz r31,0(r23); 35146: // lwz r31,0(r23); 35277: // lwz r11,0(r23); 35371: // lwz r3,0(r23); 35412: // lbz r8,28(r23); 35422: // lwz r3,0(r23); 35452: // lwz r3,0(r23); 35500: // lwz r3,0(r23); 35531: // lbz r11,24(r23); 35617: // lwz r31,0(r23); 35845: // lwz r31,0(r23); 36122: // lwz r3,16(r4); 36185: // lwz r10,16(r4); 36274: // lwz r7,16(r4); 36629: // lbz r11,4(r4); 36800: // lwz r31,0(r23); 37302: // lwz r11,0(r23); 37706: // lwz r3,16(r4); 37718: // lwz r10,16(r4); 37767: // lwz r10,16(r4); 38380: // lwz r31,0(r23); 38882: // lwz r11,0(r23)
29. score=60 sub_8228CAC0 harmonyrecomp_recomp.3.cpp:62200-62818 offsets=[0,4,8,12,16,28] potential-aliases=[r30,r4]
    62226: // lbz r28,16(r4); 62228: // lwz r29,0(r4); 62232: // lwz r3,4(r30); 62311: // lwz r11,12(r30); 62349: // lbz r11,28(r30); 62375: // lbz r11,28(r30); 62506: // lwz r4,0(r30); 62678: // lwz r9,8(r30)
30. score=60 sub_82377978 harmonyrecomp_recomp.13.cpp:6561-7090 offsets=[4,8,12,20,24,28] potential-aliases=[r31,r4]
    6603: // lwz r11,8(r31); 6647: // lwz r11,4(r31); 6651: // lwz r10,8(r31); 6690: // lwz r11,20(r31); 6694: // lwz r10,24(r31); 6706: // lwz r11,20(r31); 6716: // lbz r11,20(r31); 6741: // lfs f0,20(r31); 6752: // lfs f0,24(r31); 6767: // lbz r11,24(r31); 6771: // lwz r10,20(r31); 6775: // lwz r9,28(r31); 6795: // lfs f0,28(r31); 6817: // lwz r7,20(r31); 6822: // lwz r11,24(r31); 6908: // lfs f0,28(r31); 6929: // lfs f0,24(r31); 6939: // lfs f0,20(r31); 6966: // lwz r11,12(r31); 6970: // lwz r9,20(r31)
31. score=60 sub_825D50B0 harmonyrecomp_recomp.35.cpp:54226-54847 offsets=[4,8,16,20,24,28] potential-aliases=[r29,r4]
    54239: // lwz r11,16(r4); 54288: // lwz r3,8(r29); 54290: // lhz r4,4(r29); 54305: // lwz r3,8(r29); 54307: // lhz r4,4(r29); 54446: // lwz r11,20(r29); 54450: // lwz r11,24(r29); 54466: // lwz r10,28(r29)
32. score=60 sub_82631570 harmonyrecomp_recomp.39.cpp:3885-4226 offsets=[4,8,16,20,24,28] potential-aliases=[r30,r4]
    3990: // lbz r8,20(r30); 3992: // lfs f0,24(r30); 4004: // lwz r8,28(r30); 4006: // lwz r5,16(r30); 4038: // lwz r31,4(r30); 4040: // lwz r11,8(r30); 4107: // lwz r10,8(r30)
33. score=60 sub_82664950 harmonyrecomp_recomp.40.cpp:58204-58474 offsets=[0,4,8,12,16,28] potential-aliases=[r30,r4]
    58262: // lwz r11,0(r30); 58266: // lwz r11,4(r30); 58270: // lwz r11,8(r30); 58274: // lwz r10,12(r30); 58284: // lwz r10,16(r30); 58299: // lwz r10,28(r30); 58335: // lwz r11,28(r30)
34. score=60 sub_826886E8 harmonyrecomp_recomp.42.cpp:2105-3946 offsets=[0,4,8,16,24,28] potential-aliases=[r29,r4]
    2125: // lwz r11,4(r4); 2452: // lwz r8,4(r29); 3208: // lwz r6,16(r29); 3213: // lwz r5,8(r29); 3252: // lwz r19,24(r29); 3261: // lwz r7,28(r29); 3269: // lwz r11,0(r29)
35. score=60 sub_82772AD8 harmonyrecomp_recomp.51.cpp:42595-43245 offsets=[0,4,16,20,24,28] potential-aliases=[r11,r30,r4]
    42800: // lfs f7,0(r30); 42805: // lfs f6,4(r30); 42895: // lfs f1,16(r11); 42915: // lfs f4,16(r11); 42931: // lfs f3,16(r11); 42949: // lfs f3,20(r11); 42965: // lfs f4,20(r11); 42979: // lfs f4,20(r11); 42997: // lfs f4,24(r11); 43015: // lfs f9,24(r11); 43041: // lfs f4,24(r11); 43057: // lfs f8,28(r11); 43073: // lfs f8,28(r11); 43089: // lfs f8,28(r11)
36. score=60 sub_82773AC0 harmonyrecomp_recomp.51.cpp:44907-45553 offsets=[0,4,16,20,24,28] potential-aliases=[r11,r30,r4]
    45112: // lfs f9,0(r30); 45119: // lfs f9,4(r30); 45203: // lfs f1,16(r11); 45225: // lfs f4,16(r11); 45245: // lfs f3,16(r11); 45259: // lfs f3,20(r11); 45275: // lfs f4,20(r11); 45291: // lfs f4,20(r11); 45307: // lfs f4,24(r11); 45325: // lfs f8,24(r11); 45345: // lfs f7,24(r11); 45365: // lfs f6,28(r11); 45381: // lfs f8,28(r11); 45397: // lfs f8,28(r11)
37. score=60 sub_82773F38 harmonyrecomp_recomp.51.cpp:45555-46205 offsets=[0,4,16,20,24,28] potential-aliases=[r11,r30,r4]
    45760: // lfs f7,0(r30); 45765: // lfs f6,4(r30); 45855: // lfs f1,16(r11); 45875: // lfs f4,16(r11); 45891: // lfs f3,16(r11); 45909: // lfs f3,20(r11); 45925: // lfs f4,20(r11); 45939: // lfs f4,20(r11); 45957: // lfs f4,24(r11); 45975: // lfs f9,24(r11); 46001: // lfs f4,24(r11); 46017: // lfs f8,28(r11); 46033: // lfs f8,28(r11); 46049: // lfs f8,28(r11)
38. score=60 sub_827749B8 harmonyrecomp_recomp.51.cpp:47085-47745 offsets=[0,4,16,20,24,28] potential-aliases=[r11,r30,r4]
    47300: // lfs f7,0(r30); 47305: // lfs f6,4(r30); 47395: // lfs f30,16(r11); 47415: // lfs f2,16(r11); 47431: // lfs f1,16(r11); 47449: // lfs f1,20(r11); 47465: // lfs f2,20(r11); 47479: // lfs f2,20(r11); 47497: // lfs f2,24(r11); 47515: // lfs f9,24(r11); 47541: // lfs f2,24(r11); 47557: // lfs f8,28(r11); 47573: // lfs f8,28(r11); 47589: // lfs f8,28(r11)
39. score=60 sub_82774E48 harmonyrecomp_recomp.51.cpp:47747-48397 offsets=[0,4,16,20,24,28] potential-aliases=[r11,r30,r4]
    47952: // lfs f7,0(r30); 47957: // lfs f6,4(r30); 48047: // lfs f1,16(r11); 48067: // lfs f4,16(r11); 48083: // lfs f3,16(r11); 48101: // lfs f3,20(r11); 48117: // lfs f4,20(r11); 48131: // lfs f4,20(r11); 48149: // lfs f4,24(r11); 48167: // lfs f9,24(r11); 48193: // lfs f4,24(r11); 48209: // lfs f8,28(r11); 48225: // lfs f8,28(r11); 48241: // lfs f8,28(r11)
40. score=60 sub_82775990 harmonyrecomp_recomp.51.cpp:49389-50049 offsets=[0,4,16,20,24,28] potential-aliases=[r11,r30,r4]
    49604: // lfs f7,0(r30); 49609: // lfs f6,4(r30); 49699: // lfs f30,16(r11); 49719: // lfs f2,16(r11); 49735: // lfs f1,16(r11); 49753: // lfs f1,20(r11); 49769: // lfs f2,20(r11); 49783: // lfs f2,20(r11); 49801: // lfs f2,24(r11); 49819: // lfs f9,24(r11); 49845: // lfs f2,24(r11); 49861: // lfs f8,28(r11); 49877: // lfs f8,28(r11); 49893: // lfs f8,28(r11)
41. score=60 sub_82775E20 harmonyrecomp_recomp.51.cpp:50051-50713 offsets=[0,4,16,20,24,28] potential-aliases=[r11,r30,r4]
    50260: // lfs f7,0(r30); 50265: // lfs f6,4(r30); 50355: // lfs f1,16(r11); 50375: // lfs f4,16(r11); 50391: // lfs f3,16(r11); 50409: // lfs f3,20(r11); 50425: // lfs f4,20(r11); 50439: // lfs f4,20(r11); 50457: // lfs f4,24(r11); 50475: // lfs f9,24(r11); 50501: // lfs f4,24(r11); 50517: // lfs f8,28(r11); 50533: // lfs f8,28(r11); 50549: // lfs f8,28(r11)
42. score=60 sub_82777328 harmonyrecomp_recomp.51.cpp:53129-53773 offsets=[0,4,16,20,24,28] potential-aliases=[r11,r30,r4]
    53334: // lfs f7,0(r30); 53339: // lfs f6,4(r30); 53429: // lfs f1,16(r11); 53449: // lfs f4,16(r11); 53465: // lfs f3,16(r11); 53483: // lfs f3,20(r11); 53499: // lfs f4,20(r11); 53513: // lfs f4,20(r11); 53531: // lfs f4,24(r11); 53549: // lfs f9,24(r11); 53575: // lfs f4,24(r11); 53591: // lfs f8,28(r11); 53607: // lfs f8,28(r11); 53623: // lfs f8,28(r11)
43. score=60 sub_82777A98 harmonyrecomp_recomp.51.cpp:54209-54863 offsets=[0,4,16,20,24,28] potential-aliases=[r11,r30,r4]
    54424: // lfs f7,0(r30); 54429: // lfs f6,4(r30); 54519: // lfs f30,16(r11); 54539: // lfs f2,16(r11); 54555: // lfs f1,16(r11); 54573: // lfs f1,20(r11); 54589: // lfs f2,20(r11); 54603: // lfs f2,20(r11); 54621: // lfs f2,24(r11); 54639: // lfs f9,24(r11); 54665: // lfs f2,24(r11); 54681: // lfs f8,28(r11); 54697: // lfs f8,28(r11); 54713: // lfs f8,28(r11)
44. score=60 sub_82777F20 harmonyrecomp_recomp.51.cpp:54865-55517 offsets=[0,4,16,20,24,28] potential-aliases=[r11,r30,r4]
    55070: // lfs f7,0(r30); 55075: // lfs f6,4(r30); 55165: // lfs f1,16(r11); 55185: // lfs f4,16(r11); 55201: // lfs f3,16(r11); 55219: // lfs f3,20(r11); 55235: // lfs f4,20(r11); 55249: // lfs f4,20(r11); 55267: // lfs f4,24(r11); 55285: // lfs f9,24(r11); 55311: // lfs f4,24(r11); 55327: // lfs f8,28(r11); 55343: // lfs f8,28(r11); 55359: // lfs f8,28(r11)
45. score=60 sub_82881018 harmonyrecomp_recomp.61.cpp:46874-62275 offsets=[0,4,12,16,24,28] potential-aliases=[r14,r4]
    47143: // lwz r31,0(r14); 47458: // lwz r3,16(r4); 47623: // lwz r3,12(r4); 47691: // lwz r11,0(r14); 47700: // lbz r8,24(r14); 47714: // lwz r31,0(r14); 47957: // lwz r31,0(r14); 48185: // lwz r31,0(r14); 48311: // lwz r31,0(r14); 48423: // lwz r31,0(r14); 48583: // lwz r10,0(r14); 48629: // lbz r29,28(r14); 48872: // lwz r31,0(r14); 49376: // lwz r11,0(r14); 50568: // lwz r8,0(r4); 50574: // lbz r10,4(r4); 52086: // lwz r31,0(r14); 52217: // lwz r31,0(r14); 52341: // lwz r31,0(r14); 52461: // lwz r31,0(r14); 52693: // lwz r31,0(r14); 52887: // lwz r11,0(r14); 54325: // lwz r31,0(r14); 54456: // lwz r31,0(r14); 54580: // lwz r31,0(r14); 54700: // lwz r31,0(r14); 56276: // lwz r31,0(r14); 56413: // lwz r31,0(r14); 56554: // lwz r31,0(r14); 56679: // lwz r31,0(r14); 58236: // lwz r31,0(r14); 58367: // lwz r31,0(r14); 58491: // lwz r31,0(r14); 58611: // lwz r31,0(r14); 59934: // lwz r31,0(r14); 60065: // lwz r31,0(r14); 60200: // lwz r31,0(r14); 60325: // lwz r31,0(r14); 60504: // lwz r31,0(r14); 60664: // lwz r10,0(r14); 60744: // lwz r31,0(r14); 60972: // lwz r31,0(r14); 61110: // lwz r31,0(r14); 61270: // lwz r11,0(r14); 61379: // lwz r31,0(r14); 61539: // lwz r11,0(r14); 61602: // lwz r31,0(r14); 61759: // lwz r10,0(r14); 61784: // lwz r3,0(r14); 61812: // lwz r3,0(r14)
46. score=55 sub_823A2290 harmonyrecomp_recomp.14.cpp:49644-49696 offsets=[4,16,20,24,28] potential-aliases=[r4]
    49647: // lwz r11,4(r4); 49653: // lwz r11,16(r4); 49664: // lwz r11,20(r4); 49674: // lwz r11,24(r4); 49684: // lwz r11,28(r4)
47. score=55 sub_825F00A0 harmonyrecomp_recomp.36.cpp:44677-44936 offsets=[0,4,8,12,28] potential-aliases=[r31,r4]
    44703: // lfs f11,28(r4); 44782: // lfs f9,8(r4); 44793: // lfs f6,12(r4); 44798: // lfs f4,4(r4); 44849: // lwz r11,0(r31)
48. score=55 sub_82759E88 harmonyrecomp_recomp.50.cpp:35442-35542 offsets=[0,16,20,24,28] potential-aliases=[r4]
    35457: // lwz r10,0(r4); 35467: // lwz r11,16(r4); 35475: // lwz r11,20(r4); 35500: // lwz r11,24(r4); 35504: // lwz r11,28(r4)
49. score=55 sub_82792710 harmonyrecomp_recomp.52.cpp:56353-56479 offsets=[12,16,20,24,28] potential-aliases=[r4]
    56360: // lwz r10,12(r4); 56396: // lwz r9,16(r4); 56446: // lwz r10,20(r4); 56450: // lwz r10,24(r4); 56454: // lwz r10,28(r4)
50. score=55 sub_827927F8 harmonyrecomp_recomp.52.cpp:56481-56575 offsets=[12,16,20,24,28] potential-aliases=[r4]
    56488: // lwz r9,12(r4); 56492: // lwz r7,16(r4); 56542: // lwz r9,20(r4); 56546: // lwz r9,24(r4); 56550: // lwz r9,28(r4)
51. score=55 sub_827928B0 harmonyrecomp_recomp.52.cpp:56577-56669 offsets=[12,16,20,24,28] potential-aliases=[r4]
    56586: // lwz r7,16(r4); 56588: // lwz r9,12(r4); 56638: // lwz r8,20(r4); 56642: // lwz r8,24(r4); 56646: // lwz r8,28(r4)
52. score=55 sub_827A01B8 harmonyrecomp_recomp.53.cpp:16366-17005 offsets=[8,12,16,20,28] potential-aliases=[r26,r4]
    16378: // lwz r31,12(r4); 16382: // lwz r28,20(r4); 16386: // lwz r11,28(r4); 16512: // lwz r4,16(r26); 16516: // lwz r3,8(r26)
53. score=50 sub_822804A0 harmonyrecomp_recomp.3.cpp:31401-31769 offsets=[0,4,8,12,28] potential-aliases=[r30,r4]
    31424: // lbz r27,12(r4); 31426: // lwz r29,0(r4); 31430: // lwz r3,4(r30); 31507: // lwz r11,8(r30); 31558: // lbz r11,28(r30); 31584: // lbz r11,28(r30); 31647: // lwz r7,8(r30)
54. score=50 sub_8237EA78 harmonyrecomp_recomp.13.cpp:24185-24281 offsets=[4,8,20,24,28] potential-aliases=[r31,r4]
    24200: // lwz r11,4(r4); 24235: // lwz r11,8(r31); 24237: // lwz r10,28(r31); 24243: // lwz r11,20(r31); 24247: // lwz r11,24(r31)
55. score=50 sub_825EE9B8 harmonyrecomp_recomp.36.cpp:41084-41727 offsets=[0,4,8,12,28] potential-aliases=[r31,r4]
    41104: // lwz r10,0(r4); 41235: // lfs f9,8(r31); 41238: // lfs f8,28(r31); 41241: // lfs f7,12(r31); 41247: // lfs f6,4(r31); 41291: // lwz r10,0(r31); 41314: // lwz r10,0(r31); 41338: // lwz r10,0(r31); 41351: // lwz r11,0(r31); 41379: // lwz r10,0(r31); 41402: // lwz r10,0(r31); 41426: // lwz r10,0(r31); 41450: // lwz r10,0(r31); 41484: // lwz r10,0(r31); 41519: // lwz r10,0(r31)
56. score=50 sub_827AAB40 harmonyrecomp_recomp.53.cpp:42660-42887 offsets=[8,12,16,20,28] potential-aliases=[r31,r4]
    42699: // lwz r10,16(r31); 42703: // lwz r9,20(r31); 42709: // lwz r10,20(r31); 42711: // lwz r9,16(r31); 42723: // lwz r11,8(r31); 42727: // lwz r10,12(r31); 42731: // lwz r11,8(r31); 42733: // lwz r10,12(r31); 42741: // lwz r11,28(r31)
57. score=50 sub_828ABB98 harmonyrecomp_recomp.64.cpp:28521-33341 offsets=[0,12,16,24,28] potential-aliases=[r29,r4]
    28875: // lwz r31,0(r29); 29186: // lwz r3,16(r4); 29357: // lwz r3,12(r4); 29461: // lwz r31,0(r29); 29728: // lwz r3,0(r29); 29761: // lwz r11,0(r29); 29777: // lbz r8,28(r29); 29787: // lwz r3,0(r29); 29817: // lwz r3,0(r29); 29865: // lwz r3,0(r29); 29896: // lbz r11,24(r29); 29948: // lwz r31,0(r29); 30176: // lwz r31,0(r29); 30308: // lbz r8,28(r29); 32179: // lwz r30,0(r29); 32683: // lwz r11,0(r29)
58. score=50 sub_828C9C00 harmonyrecomp_recomp.65.cpp:52145-58369 offsets=[0,12,16,24,28] potential-aliases=[r18,r4]
    52626: // lwz r11,16(r4); 52700: // lwz r11,0(r18); 52725: // lbz r6,24(r18); 52735: // lwz r3,0(r18); 52772: // lwz r3,0(r18); 52822: // lwz r31,0(r18); 53013: // lwz r10,12(r18); 53396: // lwz r3,0(r18); 53435: // lwz r3,0(r18); 53555: // lwz r31,0(r18); 53783: // lwz r31,0(r18); 53926: // lwz r3,0(r18); 53967: // lwz r31,0(r18); 54158: // lwz r10,12(r18); 54542: // lbz r28,28(r18); 54563: // lwz r3,0(r18); 54596: // lwz r31,0(r18); 54753: // lwz r31,0(r18); 55050: // lwz r31,0(r18); 55199: // lwz r3,0(r18); 55229: // lwz r3,0(r18); 55267: // lwz r31,0(r18); 55424: // lwz r11,0(r18); 55564: // lbz r31,28(r18); 55771: // lwz r31,0(r18); 56273: // lwz r11,0(r18); 56819: // lwz r4,16(r4); 57509: // lbz r10,28(r18); 57550: // lwz r31,0(r18); 57707: // lwz r11,0(r18); 57777: // lwz r3,0(r18); 57805: // lwz r3,0(r18); 57839: // lwz r31,0(r18); 57996: // lwz r10,0(r18)
59. score=45 sub_82371B70 harmonyrecomp_recomp.12.cpp:55921-56205 offsets=[0,20,24,28] potential-aliases=[r30,r4]
    55945: // lwz r29,24(r4); 55955: // lwz r26,0(r4); 55963: // lwz r11,28(r4); 56044: // lwz r10,28(r30); 56053: // lwz r11,24(r30); 56055: // lwz r9,20(r30); 56154: // lwz r11,28(r30); 56178: // lwz r11,24(r30); 56182: // lwz r10,0(r30)
60. score=45 sub_823B3DE0 harmonyrecomp_recomp.15.cpp:27325-27416 offsets=[4,20,24,28] potential-aliases=[r4]
    27338: // lwz r11,4(r4); 27360: // lwz r10,20(r4); 27366: // lwz r10,24(r4); 27370: // lbz r10,28(r4)
61. score=45 sub_8262E7E8 harmonyrecomp_recomp.38.cpp:61417-61639 offsets=[4,16,20,28] potential-aliases=[r29,r3,r4]
    61477: // lwz r11,20(r4); 61481: // lwz r10,28(r4); 61483: // lwz r8,16(r4); 61534: // lwz r10,4(r29); 61602: // lwz r11,16(r4)
62. score=45 sub_8278CB10 harmonyrecomp_recomp.52.cpp:42518-43369 offsets=[16,20,24,28] potential-aliases=[r19,r4]
    42531: // lwz r11,28(r4); 42547: // lwz r20,24(r4); 42569: // lwz r21,20(r19); 42586: // lwz r11,16(r19); 43162: // lwz r11,20(r19); 43170: // lwz r4,16(r19); 43265: // lwz r4,16(r19)
63. score=45 sub_8278D0F0 harmonyrecomp_recomp.52.cpp:43371-43677 offsets=[4,20,24,28] potential-aliases=[r3,r4]
    43422: // lwz r11,4(r4); 43460: // lwz r11,20(r4); 43468: // lwz r5,28(r4); 43472: // lwz r4,24(r4); 43494: // lwz r11,20(r4)
64. score=45 sub_8287C558 harmonyrecomp_recomp.61.cpp:36532-40512 offsets=[0,12,24,28] potential-aliases=[r24,r4]
    36932: // lwz r11,28(r4); 37072: // lwz r11,12(r4); 37096: // lwz r11,28(r4); 37159: // lwz r11,0(r24); 37170: // lbz r6,24(r24); 37188: // lwz r3,0(r24); 37248: // lwz r31,0(r24); 37495: // lwz r31,0(r24); 37601: // lwz r31,0(r24); 37701: // lwz r31,0(r24); 37872: // lwz r3,0(r24); 37969: // lwz r31,0(r24); 38197: // lwz r31,0(r24); 39325: // lwz r31,0(r24); 39829: // lwz r11,0(r24)
65. score=40 sub_82259BF0 harmonyrecomp_recomp.2.cpp:4267-4868 offsets=[0,8,24,28] potential-aliases=[r11,r4]
    4332: // lwz r9,0(r11); 4351: // lwz r21,8(r11); 4453: // lbz r10,0(r11); 4569: // lwz r11,28(r11); 4664: // lwz r11,24(r11); 4779: // lwz r11,0(r11)
66. score=40 sub_82372AE8 harmonyrecomp_recomp.12.cpp:58276-58446 offsets=[16,20,24,28] potential-aliases=[r31,r4]
    58366: // lwz r10,20(r31); 58380: // lwz r11,24(r31); 58382: // lwz r9,28(r31); 58384: // lwz r10,20(r31); 58397: // lwz r10,16(r31); 58416: // lwz r11,16(r31); 58421: // lwz r11,16(r31); 58435: // lwz r11,28(r31)
67. score=40 sub_824027A8 harmonyrecomp_recomp.18.cpp:12967-13108 offsets=[16,20,24,28] potential-aliases=[r31,r4]
    13026: // lwz r11,24(r31); 13028: // lwz r9,28(r31); 13030: // lwz r10,20(r31); 13041: // lwz r10,16(r31); 13064: // lwz r11,16(r31); 13069: // lwz r11,16(r31); 13085: // lwz r11,28(r31)
68. score=40 sub_8245D9A0 harmonyrecomp_recomp.21.cpp:13096-14031 offsets=[8,12,24,28] potential-aliases=[r31,r4]
    13404: // lfs f0,24(r31); 13524: // lfs f0,24(r31); 13584: // lfs f12,28(r31); 13611: // lfs f13,24(r31); 13622: // lfs f11,8(r31); 13625: // lfs f13,12(r31); 13728: // lfs f0,28(r31); 13899: // lfs f12,28(r31); 13926: // lfs f13,24(r31); 13981: // lfs f0,24(r31)
69. score=40 sub_824956D0 harmonyrecomp_recomp.23.cpp:10381-10974 offsets=[0,8,24,28] potential-aliases=[r11,r4]
    10442: // lwz r9,0(r11); 10461: // lwz r21,8(r11); 10559: // lbz r10,0(r11); 10675: // lwz r11,28(r11); 10770: // lwz r11,24(r11); 10885: // lwz r11,0(r11)
70. score=40 sub_826051B8 harmonyrecomp_recomp.37.cpp:22633-22737 offsets=[0,8,12,28] potential-aliases=[r30,r4]
    22645: // lwz r11,12(r4); 22663: // lwz r11,0(r4); 22721: // lwz r8,28(r30); 22725: // lwz r6,8(r30)
71. score=40 sub_8278A998 harmonyrecomp_recomp.52.cpp:37669-38192 offsets=[16,20,24,28] potential-aliases=[r28,r4]
    37681: // lwz r11,20(r4); 37685: // lwz r29,24(r4); 37879: // lwz r4,28(r28); 38042: // lwz r11,16(r28)
72. score=40 sub_82792A60 harmonyrecomp_recomp.52.cpp:56850-56960 offsets=[0,8,12,28] potential-aliases=[r11,r4]
    56876: // lwz r5,12(r11); 56882: // lwz r6,28(r11); 56886: // lwz r11,8(r11); 56931: // lwz r11,0(r11)
73. score=40 sub_827A05E0 harmonyrecomp_recomp.53.cpp:17007-17238 offsets=[12,20,24,28] potential-aliases=[r3,r30,r4]
    17019: // lwz r11,20(r4); 17023: // lwz r31,12(r4); 17037: // lwz r28,24(r4); 17186: // lwz r6,28(r30); 17190: // lwz r5,24(r30); 17206: // lwz r5,28(r30)
74. score=35 sub_82256B88 harmonyrecomp_recomp.1.cpp:64236-65142 offsets=[4,8,28] potential-aliases=[r27,r4]
    64249: // lbz r11,28(r4); 64263: // lbz r11,8(r4); 64267: // lwz r11,4(r4)
75. score=35 sub_823821D0 harmonyrecomp_recomp.13.cpp:32784-32883 offsets=[4,24,28] potential-aliases=[r4]
    32788: // lwz r11,4(r4); 32800: // lwz r10,28(r4); 32804: // lwz r8,24(r4)
76. score=35 sub_824B1A78 harmonyrecomp_recomp.24.cpp:17748-18391 offsets=[8,12,28] potential-aliases=[r4]
    18024: // lfs f11,28(r4); 18033: // lfs f0,12(r4); 18088: // lfs f13,8(r4)
77. score=35 sub_825ADC08 harmonyrecomp_recomp.34.cpp:28539-29001 offsets=[8,24,28] potential-aliases=[r4]
    28962: // lwz r4,8(r4); 28964: // lfs f13,24(r4); 28967: // lfs f12,28(r4)
78. score=35 sub_827AB9D8 harmonyrecomp_recomp.53.cpp:44847-44970 offsets=[16,24,28] potential-aliases=[r31,r4]
    44862: // lwz r10,24(r4); 44866: // lwz r9,28(r4); 44874: // lwz r10,28(r4); 44876: // lwz r9,24(r4); 44928: // lwz r10,16(r31)
79. score=30 sub_8222BB30 harmonyrecomp_recomp.0.cpp:28913-28997 offsets=[20,24,28] potential-aliases=[r30,r4]
    28950: // lfs f0,20(r30); 28957: // lfs f13,28(r30); 28960: // lfs f0,24(r30); 28968: // lfs f0,28(r30); 28971: // lfs f13,24(r30)
80. score=30 sub_82259888 harmonyrecomp_recomp.2.cpp:3750-4265 offsets=[0,8,28] potential-aliases=[r11,r4]
    3815: // lwz r9,0(r11); 3834: // lwz r23,8(r11); 3926: // lbz r10,0(r11); 4063: // lwz r11,28(r11); 4181: // lwz r11,0(r11)
81. score=30 sub_82279878 harmonyrecomp_recomp.3.cpp:14231-14660 offsets=[0,4,28] potential-aliases=[r30,r4]
    14256: // lwz r29,0(r4); 14260: // lwz r3,4(r30); 14313: // lbz r11,28(r30); 14351: // lbz r11,28(r30)
82. score=30 sub_823763A0 harmonyrecomp_recomp.13.cpp:3242-3919 offsets=[8,24,28] potential-aliases=[r28,r4]
    3293: // lfs f13,28(r28); 3340: // lfs f13,24(r28); 3874: // lfs f0,8(r28)
83. score=30 sub_8245AD10 harmonyrecomp_recomp.21.cpp:6418-6885 offsets=[8,12,28] potential-aliases=[r31,r4]
    6523: // lfs f1,28(r31); 6597: // lfs f1,8(r31); 6612: // lfs f1,12(r31)
84. score=30 sub_82495378 harmonyrecomp_recomp.23.cpp:9872-10379 offsets=[0,8,28] potential-aliases=[r11,r4]
    9933: // lwz r9,0(r11); 9952: // lwz r23,8(r11); 10040: // lbz r10,0(r11); 10177: // lwz r11,28(r11); 10295: // lwz r11,0(r11)
85. score=30 sub_826B2560 harmonyrecomp_recomp.43.cpp:29521-29629 offsets=[4,8,28] potential-aliases=[r30,r4]
    29533: // lwz r10,4(r4); 29543: // lwz r11,8(r4); 29560: // lwz r11,8(r30); 29588: // lwz r11,28(r30)
86. score=30 sub_82776B80 harmonyrecomp_recomp.51.cpp:52015-52569 offsets=[16,20,28] potential-aliases=[r11,r30,r4]
    52300: // lfs f31,16(r11); 52330: // lfs f3,16(r11); 52344: // lfs f2,16(r11); 52360: // lfs f2,20(r11); 52376: // lfs f3,20(r11); 52390: // lfs f3,20(r11); 52410: // lfs f3,28(r11); 52426: // lfs f10,28(r11); 52444: // lfs f10,28(r11)
87. score=30 sub_82776F50 harmonyrecomp_recomp.51.cpp:52571-53127 offsets=[16,20,28] potential-aliases=[r11,r30,r4]
    52856: // lfs f31,16(r11); 52886: // lfs f3,16(r11); 52900: // lfs f2,16(r11); 52916: // lfs f2,20(r11); 52932: // lfs f3,20(r11); 52946: // lfs f3,20(r11); 52966: // lfs f3,28(r11); 52982: // lfs f10,28(r11); 53000: // lfs f10,28(r11)
88. score=25 sub_8223F998 harmonyrecomp_recomp.1.cpp:7613-7625 offsets=[24,28] potential-aliases=[r4]
    7615: // lwz r11,24(r4); 7617: // lwz r10,28(r4)
89. score=25 sub_82535F20 harmonyrecomp_recomp.29.cpp:45326-45650 offsets=[4,28] potential-aliases=[r4]
    45344: // lwz r11,4(r4); 45389: // lfs f0,28(r4)
90. score=25 sub_825A9348 harmonyrecomp_recomp.34.cpp:17315-18597 offsets=[24,28] potential-aliases=[r4]
    17427: // lfs f11,24(r4); 17458: // lfs f0,28(r4)
91. score=25 sub_827356A8 harmonyrecomp_recomp.48.cpp:26316-27048 offsets=[4,28] potential-aliases=[r4]
    26448: // lwz r10,4(r4); 26771: // lwz r11,28(r4)
92. score=25 sub_82792960 harmonyrecomp_recomp.52.cpp:56671-56848 offsets=[16,28] potential-aliases=[r31,r4]
    56690: // lwz r3,28(r4); 56743: // lwz r10,16(r31)
93. score=25 sub_827936A8 harmonyrecomp_recomp.52.cpp:58771-59000 offsets=[20,28] potential-aliases=[r28,r4]
    58791: // lwz r4,28(r4); 58802: // lwz r9,20(r28)
94. score=25 sub_8279EF20 harmonyrecomp_recomp.53.cpp:13589-14224 offsets=[12,28] potential-aliases=[r20,r4]
    13605: // lwz r22,12(r4); 13609: // lwz r10,28(r4)
95. score=20 sub_82376810 harmonyrecomp_recomp.13.cpp:3921-4108 offsets=[24,28] potential-aliases=[r29,r4]
    3977: // lfs f0,28(r29); 4001: // lfs f0,24(r29)
96. score=20 sub_82481230 harmonyrecomp_recomp.22.cpp:32024-32546 offsets=[0,28] potential-aliases=[r3,r4]
    32135: // lwz r11,28(r3); 32145: // lwz r11,28(r3); 32153: // lwz r11,28(r3); 32161: // lwz r11,28(r3); 32169: // lwz r3,0(r3)
97. score=20 sub_82533878 harmonyrecomp_recomp.29.cpp:39314-39920 offsets=[0,28] potential-aliases=[r28,r3,r4]
    39402: // lha r11,28(r3); 39471: // lha r11,28(r3); 39502: // lha r11,28(r3); 39533: // lha r11,28(r3); 39740: // lwz r11,0(r3)
98. score=20 sub_825D0140 harmonyrecomp_recomp.35.cpp:42410-42623 offsets=[12,28] potential-aliases=[r30,r4]
    42520: // lwz r11,12(r30); 42532: // lwz r11,28(r30)
99. score=20 sub_8265A690 harmonyrecomp_recomp.40.cpp:34126-34489 offsets=[24,28] potential-aliases=[r30,r4]
    34242: // lwz r9,28(r30); 34398: // lwz r10,24(r30); 34404: // lwz r10,24(r30); 34458: // lwz r11,28(r30); 34471: // lwz r9,28(r30)
100. score=20 sub_8269DF00 harmonyrecomp_recomp.42.cpp:52444-52704 offsets=[24,28] potential-aliases=[r29,r4]
    52493: // lwz r3,24(r29); 52573: // lwz r9,28(r29)
101. score=20 sub_8269EEC0 harmonyrecomp_recomp.42.cpp:54686-55676 offsets=[24,28] potential-aliases=[r19,r4]
    54702: // lwz r30,24(r4); 55389: // lwz r9,28(r19)
102. score=20 sub_826B7150 harmonyrecomp_recomp.43.cpp:40110-40422 offsets=[8,28] potential-aliases=[r31,r4]
    40173: // lwz r11,28(r31); 40202: // lwz r11,8(r31); 40344: // lwz r7,28(r31); 40373: // lwz r9,28(r31); 40393: // lwz r9,28(r31)
103. score=20 sub_826B86A8 harmonyrecomp_recomp.43.cpp:43166-43389 offsets=[8,28] potential-aliases=[r4,r7]
    43225: // lwz r11,28(r7); 43263: // lwz r11,8(r7); 43309: // lwz r8,28(r7); 43342: // lwz r8,28(r7); 43360: // lwz r4,28(r7)
104. score=20 sub_826B8840 harmonyrecomp_recomp.43.cpp:43391-43544 offsets=[24,28] potential-aliases=[r31,r4]
    43444: // lwz r11,28(r31); 43518: // lwz r11,24(r31)
105. score=20 sub_827A3CA0 harmonyrecomp_recomp.53.cpp:25674-25880 offsets=[24,28] potential-aliases=[r31,r4]
    25701: // lwz r9,24(r4); 25837: // lwz r5,28(r31)
106. score=20 sub_827B3400 harmonyrecomp_recomp.53.cpp:63061-63143 offsets=[4,28] potential-aliases=[r28,r4]
    63109: // lwz r11,4(r28); 63115: // lwz r11,28(r28)
107. score=15 sub_825EF258 harmonyrecomp_recomp.36.cpp:42459-42649 offsets=[28] potential-aliases=[r4]
    42507: // lfs f6,28(r4)
108. score=15 sub_82620AC8 harmonyrecomp_recomp.38.cpp:27178-27289 offsets=[28] potential-aliases=[r31,r4]
    27191: // lfs f0,28(r4); 27232: // lfs f13,28(r31); 27255: // lfs f0,28(r31)
109. score=15 sub_82620B70 harmonyrecomp_recomp.38.cpp:27291-27471 offsets=[28] potential-aliases=[r11,r28,r4]
    27327: // lfs f0,28(r11); 27414: // lfs f13,28(r4)
110. score=15 sub_82620C98 harmonyrecomp_recomp.38.cpp:27473-27584 offsets=[28] potential-aliases=[r31,r4]
    27486: // lfs f0,28(r4); 27527: // lfs f13,28(r31); 27550: // lfs f0,28(r31)
111. score=15 sub_82620D40 harmonyrecomp_recomp.38.cpp:27586-27766 offsets=[28] potential-aliases=[r11,r28,r4]
    27622: // lfs f0,28(r11); 27709: // lfs f13,28(r4)
112. score=15 sub_82620F18 harmonyrecomp_recomp.38.cpp:27872-28481 offsets=[28] potential-aliases=[r4]
    27919: // lwz r10,28(r4)
113. score=15 sub_8264ACC0 harmonyrecomp_recomp.39.cpp:65633-65865 offsets=[28] potential-aliases=[r27,r4]
    65645: // lwz r10,28(r4)
114. score=15 sub_8265B5F0 harmonyrecomp_recomp.40.cpp:36298-36615 offsets=[28] potential-aliases=[r28,r4]
    36349: // lwz r11,28(r4)
115. score=15 sub_8269F5D0 harmonyrecomp_recomp.42.cpp:55678-56193 offsets=[28] potential-aliases=[r31,r4]
    55702: // lwz r28,28(r4); 55863: // lwz r28,28(r31)
116. score=15 sub_826B4AB8 harmonyrecomp_recomp.43.cpp:34720-37081 offsets=[28] potential-aliases=[r4]
    35628: // lhz r3,28(r4)
117. score=15 sub_826BA548 harmonyrecomp_recomp.43.cpp:47579-47724 offsets=[28] potential-aliases=[r30,r4]
    47593: // lwz r28,28(r4)
118. score=15 sub_827A8708 harmonyrecomp_recomp.53.cpp:37310-37394 offsets=[28] potential-aliases=[r30,r4]
    37322: // lwz r11,28(r4)
119. score=10 sub_8223E978 harmonyrecomp_recomp.1.cpp:5003-5245 offsets=[28] potential-aliases=[r31,r4]
    5191: // lwz r11,28(r31)
120. score=10 sub_823CAE90 harmonyrecomp_recomp.16.cpp:21920-22113 offsets=[28] potential-aliases=[r29,r3,r4]
    21962: // lbz r11,28(r3); 22096: // lbz r11,28(r3)
121. score=10 sub_824026B8 harmonyrecomp_recomp.18.cpp:12822-12965 offsets=[28] potential-aliases=[r3,r4]
    12906: // lbz r11,28(r3); 12950: // lbz r11,28(r3)
122. score=10 sub_825EEDC0 harmonyrecomp_recomp.36.cpp:41729-42457 offsets=[28] potential-aliases=[r29,r4]
    41895: // lfs f6,28(r29)
123. score=10 sub_82601910 harmonyrecomp_recomp.37.cpp:13691-13892 offsets=[28] potential-aliases=[r30,r4]
    13872: // lbz r11,28(r30)
124. score=10 sub_8263AD60 harmonyrecomp_recomp.39.cpp:27073-27484 offsets=[28] potential-aliases=[r30,r4]
    27109: // lwz r11,28(r30)
125. score=10 sub_82651908 harmonyrecomp_recomp.40.cpp:12276-13604 offsets=[28] potential-aliases=[r28,r4]
    12864: // lwz r11,28(r28)
126. score=10 sub_82689928 harmonyrecomp_recomp.42.cpp:4803-4950 offsets=[28] potential-aliases=[r30,r4]
    4828: // lwz r6,28(r30)
127. score=10 sub_826B7398 harmonyrecomp_recomp.43.cpp:40424-40718 offsets=[28] potential-aliases=[r30,r4]
    40479: // lwz r11,28(r30)
128. score=10 sub_827AB440 harmonyrecomp_recomp.53.cpp:44023-44164 offsets=[28] potential-aliases=[r30,r4]
    44059: // lwz r11,28(r30)

=== TOP CANDIDATE DEFINITIONS ===

--- sub_8222A608 harmonyrecomp_recomp.0.cpp:25586-25775, heuristic score 85 ---
25586: DEFINE_REX_FUNC(sub_8222A608) {
25587: 	REX_FUNC_PROLOGUE();
25588: 	PPCRegister temp{};
25589: 	uint32_t ea{};
25590: 	// mflr r12
25591: 	ctx.r12.u64 = ctx.lr;
25592: 	// bl 0x827566bc
25593: 	ctx.lr = 0x8222A610;
25594: 	__savegprlr_29(ctx, base);
25595: 	// stfd f31,-40(r1)
25596: 	ctx.fpscr.disableFlushMode();
25597: 	REX_STORE_U64(ctx.r1.u32 + -40, ctx.f31.u64);
25598: 	// stwu r1,-144(r1)
25599: 	ea = -144 + ctx.r1.u32;
25600: 	REX_STORE_U32(ea, ctx.r1.u32);
25601: 	ctx.r1.u32 = ea;
25602: 	// lis r11,-32226
25603: 	ctx.r11.s64 = -2111963136;
25604: 	// mr r30,r4
25605: 	ctx.r30.u64 = ctx.r4.u64;
25606: 	// lwz r4,28(r4)
25607: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
25608: 	// addi r29,r11,-2512
25609: 	ctx.r29.s64 = ctx.r11.s64 + -2512;
25610: 	// mr r31,r3
25611: 	ctx.r31.u64 = ctx.r3.u64;
25612: 	// lfs f1,244(r29)
25613: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 244);
25614: 	ctx.f1.f64 = double(temp.f32);
25615: 	// bl 0x8222db70
25616: 	ctx.lr = 0x8222A634;
25617: 	sub_8222DB70(ctx, base);
25618: 	// lis r11,-32226
25619: 	ctx.r11.s64 = -2111963136;
25620: 	// li r10,0
25621: 	ctx.r10.s64 = 0;
25622: 	// addi r11,r11,2248
25623: 	ctx.r11.s64 = ctx.r11.s64 + 2248;
25624: 	// stw r10,88(r1)
25625: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
25626: 	// lis r10,-32240
25627: 	ctx.r10.s64 = -2112880640;
25628: 	// stw r11,0(r31)
25629: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
25630: 	// addi r3,r1,88
25631: 	ctx.r3.s64 = ctx.r1.s64 + 88;
25632: 	// lfs f31,12252(r10)
25633: 	ctx.fpscr.disableFlushMode();
25634: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 12252);
25635: 	ctx.f31.f64 = double(temp.f32);
25636: 	// stfs f31,80(r1)
25637: 	temp.f32 = float(ctx.f31.f64);
25638: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
25639: 	// lwz r11,0(r30)
25640: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
25641: 	// stw r11,16(r31)
25642: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r11.u32);
25643: 	// lwz r11,4(r30)
25644: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
25645: 	// stw r11,20(r31)
25646: 	REX_STORE_U32(ctx.r31.u32 + 20, ctx.r11.u32);
25647: 	// bl 0x825c09a8
25648: 	ctx.lr = 0x8222A66C;
25649: 	sub_825C09A8(ctx, base);
25650: 	// lwz r3,0(r3)
25651: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25652: 	// lwz r11,0(r3)
25653: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25654: 	// lwz r11,16(r11)
25655: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
25656: 	// mtctr r11
25657: 	ctx.ctr.u64 = ctx.r11.u64;
25658: 	// bctrl 
25659: 	ctx.lr = 0x8222A680;
25660: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25661: 	// lwz r11,80(r1)
25662: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
25663: 	// rlwinm r10,r3,24,9,31
25664: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 24) & 0x7FFFFF;
25665: 	// lfs f0,968(r29)
25666: 	ctx.fpscr.disableFlushMode();
25667: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 968);
25668: 	ctx.f0.f64 = double(temp.f32);
25669: 	// or r11,r10,r11
25670: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
25671: 	// lfs f13,236(r29)
25672: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 236);
25673: 	ctx.f13.f64 = double(temp.f32);
25674: 	// lfs f9,24(r30)
25675: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 24);
25676: 	ctx.f9.f64 = double(temp.f32);
25677: 	// stw r11,80(r1)
25678: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
25679: 	// lfs f12,80(r1)
25680: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
25681: 	ctx.f12.f64 = double(temp.f32);
25682: 	// fmuls f8,f12,f0
25683: 	ctx.f8.f64 = double(float(ctx.f12.f64 * ctx.f0.f64));
25684: 	// fadds f1,f8,f13
25685: 	ctx.f1.f64 = double(float(ctx.f8.f64 + ctx.f13.f64));
25686: 	// bl 0x822d2870
25687: 	ctx.lr = 0x8222A6AC;
25688: 	sub_822D2870(ctx, base);
25689: 	// fmuls f0,f1,f9
25690: 	ctx.fpscr.disableFlushMode();
25691: 	ctx.f0.f64 = double(float(ctx.f1.f64 * ctx.f9.f64));
25692: 	// stfs f0,88(r1)
25693: 	temp.f32 = float(ctx.f0.f64);
25694: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
25695: 	// fmr f1,f8
25696: 	ctx.f1.f64 = ctx.f8.f64;
25697: 	// bl 0x822d2870
25698: 	ctx.lr = 0x8222A6BC;
25699: 	sub_822D2870(ctx, base);
25700: 	// fmuls f0,f1,f9
25701: 	ctx.fpscr.disableFlushMode();
25702: 	ctx.f0.f64 = double(float(ctx.f1.f64 * ctx.f9.f64));
25703: 	// lwz r11,60(r31)
25704: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
25705: 	// cmplwi cr6,r11,0
25706: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25707: 	// fneg f0,f0
25708: 	ctx.f0.u64 = ctx.f0.u64 ^ 0x8000000000000000;
25709: 	// stfs f0,92(r1)
25710: 	temp.f32 = float(ctx.f0.f64);
25711: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
25712: 	// ld r10,88(r1)
25713: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 88);
25714: 	// std r10,24(r31)
25715: 	REX_STORE_U64(ctx.r31.u32 + 24, ctx.r10.u64);
25716: 	// lfs f0,12(r30)
25717: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 12);
25718: 	ctx.f0.f64 = double(temp.f32);
25719: 	// stfs f0,76(r31)
25720: 	temp.f32 = float(ctx.f0.f64);
25721: 	REX_STORE_U32(ctx.r31.u32 + 76, temp.u32);
25722: 	// stfs f0,72(r31)
25723: 	temp.f32 = float(ctx.f0.f64);
25724: 	REX_STORE_U32(ctx.r31.u32 + 72, temp.u32);
25725: 	// beq cr6,0x8222a6f0
25726: 	if (ctx.cr6.eq) goto loc_8222A6F0;
25727: 	// stfs f0,40(r11)
25728: 	temp.f32 = float(ctx.f0.f64);
25729: 	REX_STORE_U32(ctx.r11.u32 + 40, temp.u32);
25730: 	// stfs f0,44(r11)
25731: 	temp.f32 = float(ctx.f0.f64);
25732: 	REX_STORE_U32(ctx.r11.u32 + 44, temp.u32);
25733: loc_8222A6F0:
25734: 	// lwz r11,20(r30)
25735: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 20);
25736: 	// li r6,0
25737: 	ctx.r6.s64 = 0;
25738: 	// li r4,5
25739: 	ctx.r4.s64 = 5;
25740: 	// mr r3,r31
25741: 	ctx.r3.u64 = ctx.r31.u64;
25742: 	// stw r11,84(r31)
25743: 	REX_STORE_U32(ctx.r31.u32 + 84, ctx.r11.u32);
25744: 	// lfs f1,8(r30)
25745: 	ctx.fpscr.disableFlushMode();
25746: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 8);
25747: 	ctx.f1.f64 = double(temp.f32);
25748: 	// bl 0x822338e0
25749: 	ctx.lr = 0x8222A70C;
25750: 	sub_822338E0(ctx, base);
25751: 	// lfs f0,16(r30)
25752: 	ctx.fpscr.disableFlushMode();
25753: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 16);
25754: 	ctx.f0.f64 = double(temp.f32);
25755: 	// lfs f13,12(r30)
25756: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 12);
25757: 	ctx.f13.f64 = double(temp.f32);
25758: 	// mr r3,r31
25759: 	ctx.r3.u64 = ctx.r31.u64;
25760: 	// fdivs f0,f0,f13
25761: 	ctx.f0.f64 = double(float(ctx.f0.f64 / ctx.f13.f64));
25762: 	// stfs f31,112(r31)
25763: 	temp.f32 = float(ctx.f31.f64);
25764: 	REX_STORE_U32(ctx.r31.u32 + 112, temp.u32);
25765: 	// stfs f0,116(r31)
25766: 	temp.f32 = float(ctx.f0.f64);
25767: 	REX_STORE_U32(ctx.r31.u32 + 116, temp.u32);
25768: 	// addi r1,r1,144
25769: 	ctx.r1.s64 = ctx.r1.s64 + 144;
25770: 	// lfd f31,-40(r1)
25771: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -40);
25772: 	// b 0x8275670c
25773: 	__restgprlr_29(ctx, base);
25774: 	return;
25775: }

--- sub_82727728 harmonyrecomp_recomp.47.cpp:58633-59902, heuristic score 85 ---
58633: DEFINE_REX_FUNC(sub_82727728) {
58634: 	REX_FUNC_PROLOGUE();
58635: 	PPCRegister temp{};
58636: 	uint32_t ea{};
58637: 	// mflr r12
58638: 	ctx.r12.u64 = ctx.lr;
58639: 	// bl 0x82756684
58640: 	ctx.lr = 0x82727730;
58641: 	__savegprlr_15(ctx, base);
58642: 	// stwu r1,-224(r1)
58643: 	ea = -224 + ctx.r1.u32;
58644: 	REX_STORE_U32(ea, ctx.r1.u32);
58645: 	ctx.r1.u32 = ea;
58646: 	// lwz r11,8(r4)
58647: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 8);
58648: 	// mr r22,r3
58649: 	ctx.r22.u64 = ctx.r3.u64;
58650: 	// lwz r30,0(r4)
58651: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r4.u32 + 0);
58652: 	// mr r26,r4
58653: 	ctx.r26.u64 = ctx.r4.u64;
58654: 	// lwz r27,4(r4)
58655: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r4.u32 + 4);
58656: 	// mr r20,r5
58657: 	ctx.r20.u64 = ctx.r5.u64;
58658: 	// lwz r25,28(r4)
58659: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
58660: 	// mr r19,r6
58661: 	ctx.r19.u64 = ctx.r6.u64;
58662: 	// lwz r24,32(r4)
58663: 	ctx.r24.u64 = REX_LOAD_U32(ctx.r4.u32 + 32);
58664: 	// mr r15,r8
58665: 	ctx.r15.u64 = ctx.r8.u64;
58666: 	// lwz r31,84(r3)
58667: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r3.u32 + 84);
58668: 	// mr r18,r9
58669: 	ctx.r18.u64 = ctx.r9.u64;
58670: 	// lwz r17,312(r3)
58671: 	ctx.r17.u64 = REX_LOAD_U32(ctx.r3.u32 + 312);
58672: 	// cmpwi cr6,r7,0
58673: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
58674: 	// lwz r16,316(r3)
58675: 	ctx.r16.u64 = REX_LOAD_U32(ctx.r3.u32 + 316);
58676: 	// addi r23,r11,1
58677: 	ctx.r23.s64 = ctx.r11.s64 + 1;
58678: 	// beq cr6,0x82727920
58679: 	if (ctx.cr6.eq) goto loc_82727920;
58680: 	// lbz r4,8(r30)
58681: 	ctx.r4.u64 = REX_LOAD_U8(ctx.r30.u32 + 8);
58682: 	// ld r11,0(r31)
58683: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
58684: 	// subfic r10,r4,64
58685: 	ctx.xer.ca = ctx.r4.u32 <= 64;
58686: 	ctx.r10.u64 = static_cast<uint64_t>(64) - ctx.r4.u64;
58687: 	// lwz r28,0(r30)
58688: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
58689: 	// clrldi r9,r10,32
58690: 	ctx.r9.u64 = ctx.r10.u64 & 0xFFFFFFFF;
58691: 	// srd r8,r11,r9
58692: 	ctx.r8.u64 = ctx.r9.u8 & 0x40 ? 0 : (ctx.r11.u64 >> (ctx.r9.u8 & 0x7F));
58693: 	// rlwinm r7,r8,1,0,30
58694: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 1) & 0xFFFFFFFE;
58695: 	// lhzx r6,r7,r28
58696: 	ctx.r6.u64 = REX_LOAD_U16(ctx.r7.u32 + ctx.r28.u32);
58697: 	// extsh r30,r6
58698: 	ctx.r30.s64 = ctx.r6.s16;
58699: 	// cmpwi cr6,r30,0
58700: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
58701: 	// blt cr6,0x82727864
58702: 	if (ctx.cr6.lt) goto loc_82727864;
58703: 	// lwz r10,8(r31)
58704: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
58705: 	// clrlwi r9,r30,28
58706: 	ctx.r9.u64 = ctx.r30.u32 & 0xF;
58707: 	// sld r8,r11,r9
58708: 	ctx.r8.u64 = ctx.r9.u8 & 0x40 ? 0 : (ctx.r11.u64 << (ctx.r9.u8 & 0x7F));
58709: 	// subf r7,r9,r10
58710: 	ctx.r7.u64 = ctx.r10.u64 - ctx.r9.u64;
58711: 	// std r8,0(r31)
58712: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r8.u64);
58713: 	// cmpw cr6,r10,r9
58714: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r9.s32, ctx.xer);
58715: 	// stw r7,8(r31)
58716: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r7.u32);
58717: 	// bge cr6,0x8272785c
58718: 	if (!ctx.cr6.lt) goto loc_8272785C;
58719: loc_827277C4:
58720: 	// lwz r10,16(r31)
58721: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 16);
58722: 	// lwz r11,12(r31)
58723: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 12);
58724: 	// addi r10,r10,-4
58725: 	ctx.r10.s64 = ctx.r10.s64 + -4;
58726: 	// cmplw cr6,r11,r10
58727: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
58728: 	// blt cr6,0x827277f0
58729: 	if (ctx.cr6.lt) goto loc_827277F0;
58730: 	// mr r3,r31
58731: 	ctx.r3.u64 = ctx.r31.u64;
58732: 	// bl 0x826e4f30
58733: 	ctx.lr = 0x827277E0;
58734: 	sub_826E4F30(ctx, base);
58735: 	// cmplwi cr6,r3,1
58736: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 1, ctx.xer);
58737: 	// beq cr6,0x827277c4
58738: 	if (ctx.cr6.eq) goto loc_827277C4;
58739: 	// srawi r30,r30,4
58740: 	ctx.xer.ca = (ctx.r30.s32 < 0) & ((ctx.r30.u32 & 0xF) != 0);
58741: 	ctx.r30.s64 = ctx.r30.s32 >> 4;
58742: 	// b 0x827278a4
58743: 	goto loc_827278A4;
58744: loc_827277F0:
58745: 	// lbz r9,0(r11)
58746: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
58747: 	// addi r3,r11,6
58748: 	ctx.r3.s64 = ctx.r11.s64 + 6;
58749: 	// lbz r10,1(r11)
58750: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 1);
58751: 	// rldicr r9,r9,8,63
58752: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u64, 8) & 0xFFFFFFFFFFFFFFFF;
58753: 	// lbz r8,2(r11)
58754: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r11.u32 + 2);
58755: 	// lbz r7,3(r11)
58756: 	ctx.r7.u64 = REX_LOAD_U8(ctx.r11.u32 + 3);
58757: 	// add r10,r9,r10
58758: 	ctx.r10.u64 = ctx.r9.u64 + ctx.r10.u64;
58759: 	// lbz r6,4(r11)
58760: 	ctx.r6.u64 = REX_LOAD_U8(ctx.r11.u32 + 4);
58761: 	// lbz r5,5(r11)
58762: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
58763: 	// rldicr r9,r10,8,55
58764: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r10.u64, 8) & 0xFFFFFFFFFFFFFF00;
58765: 	// lwz r10,8(r31)
58766: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
58767: 	// stw r3,12(r31)
58768: 	REX_STORE_U32(ctx.r31.u32 + 12, ctx.r3.u32);
58769: 	// add r9,r9,r8
58770: 	ctx.r9.u64 = ctx.r9.u64 + ctx.r8.u64;
58771: 	// ld r4,0(r31)
58772: 	ctx.r4.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
58773: 	// neg r8,r10
58774: 	ctx.r8.s64 = static_cast<int64_t>(-ctx.r10.u64);
58775: 	// rldicr r11,r9,8,55
58776: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r9.u64, 8) & 0xFFFFFFFFFFFFFF00;
58777: 	// extsw r3,r8
58778: 	ctx.r3.s64 = ctx.r8.s32;
58779: 	// add r11,r11,r7
58780: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r7.u64;
58781: 	// addi r10,r10,48
58782: 	ctx.r10.s64 = ctx.r10.s64 + 48;
58783: 	// rldicr r11,r11,8,55
58784: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u64, 8) & 0xFFFFFFFFFFFFFF00;
58785: 	// stw r10,8(r31)
58786: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r10.u32);
58787: 	// add r9,r11,r6
58788: 	ctx.r9.u64 = ctx.r11.u64 + ctx.r6.u64;
58789: 	// rldicr r11,r9,8,55
58790: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r9.u64, 8) & 0xFFFFFFFFFFFFFF00;
58791: 	// add r8,r11,r5
58792: 	ctx.r8.u64 = ctx.r11.u64 + ctx.r5.u64;
58793: 	// sld r11,r8,r3
58794: 	ctx.r11.u64 = ctx.r3.u8 & 0x40 ? 0 : (ctx.r8.u64 << (ctx.r3.u8 & 0x7F));
58795: 	// add r7,r11,r4
58796: 	ctx.r7.u64 = ctx.r11.u64 + ctx.r4.u64;
58797: 	// std r7,0(r31)
58798: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r7.u64);
58799: loc_8272785C:
58800: 	// srawi r30,r30,4
58801: 	ctx.xer.ca = (ctx.r30.s32 < 0) & ((ctx.r30.u32 & 0xF) != 0);
58802: 	ctx.r30.s64 = ctx.r30.s32 >> 4;
58803: 	// b 0x827278a4
58804: 	goto loc_827278A4;
58805: loc_82727864:
58806: 	// mr r3,r31
58807: 	ctx.r3.u64 = ctx.r31.u64;
58808: 	// bl 0x826e50c0
58809: 	ctx.lr = 0x8272786C;
58810: 	sub_826E50C0(ctx, base);
58811: 	// lis r11,0
58812: 	ctx.r11.s64 = 0;
58813: 	// ori r29,r11,32768
58814: 	ctx.r29.u64 = ctx.r11.u64 | 32768;
58815: loc_82727874:
58816: 	// ld r11,0(r31)
58817: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
58818: 	// li r4,1
58819: 	ctx.r4.s64 = 1;
58820: 	// mr r3,r31
58821: 	ctx.r3.u64 = ctx.r31.u64;
58822: 	// rldicl r11,r11,1,63
58823: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u64, 1) & 0x1;
58824: 	// add r30,r11,r30
58825: 	ctx.r30.u64 = ctx.r11.u64 + ctx.r30.u64;
58826: 	// bl 0x826e50c0
58827: 	ctx.lr = 0x8272788C;
58828: 	sub_826E50C0(ctx, base);
58829: 	// add r10,r30,r29
58830: 	ctx.r10.u64 = ctx.r30.u64 + ctx.r29.u64;
58831: 	// rlwinm r9,r10,1,0,30
58832: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 1) & 0xFFFFFFFE;
58833: 	// lhzx r8,r9,r28
58834: 	ctx.r8.u64 = REX_LOAD_U16(ctx.r9.u32 + ctx.r28.u32);
58835: 	// extsh r30,r8
58836: 	ctx.r30.s64 = ctx.r8.s16;
58837: 	// cmpwi cr6,r30,0
58838: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
58839: 	// blt cr6,0x82727874
58840: 	if (ctx.cr6.lt) goto loc_82727874;
58841: loc_827278A4:
58842: 	// mr r21,r30
58843: 	ctx.r21.u64 = ctx.r30.u64;
58844: 	// cmplw cr6,r30,r27
58845: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r27.u32, ctx.xer);
58846: 	// bne cr6,0x827278bc
58847: 	if (!ctx.cr6.eq) goto loc_827278BC;
58848: loc_827278B0:
58849: 	// li r3,-1
58850: 	ctx.r3.s64 = -1;
58851: 	// addi r1,r1,224
58852: 	ctx.r1.s64 = ctx.r1.s64 + 224;
58853: 	// b 0x827566d4
58854: 	__restgprlr_15(ctx, base);
58855: 	return;
58856: loc_827278BC:
58857: 	// ld r10,0(r31)
58858: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
58859: 	// lwz r9,8(r31)
58860: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
58861: 	// rldicr r8,r10,1,62
58862: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r10.u64, 1) & 0xFFFFFFFFFFFFFFFE;
58863: 	// addic. r11,r9,-1
58864: 	ctx.xer.ca = ctx.r9.u32 > 0;
58865: 	ctx.r11.s64 = ctx.r9.s64 + -1;
58866: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
58867: 	// rldicl r29,r10,1,63
58868: 	ctx.r29.u64 = __builtin_rotateleft64(ctx.r10.u64, 1) & 0x1;
58869: 	// std r8,0(r31)
58870: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r8.u64);
58871: 	// stw r11,8(r31)
58872: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
58873: 	// bge 0x827278e4
58874: 	if (!ctx.cr0.lt) goto loc_827278E4;
58875: 	// mr r3,r31
58876: 	ctx.r3.u64 = ctx.r31.u64;
58877: 	// bl 0x826e4ff0
58878: 	ctx.lr = 0x827278E4;
58879: 	sub_826E4FF0(ctx, base);
58880: loc_827278E4:
58881: 	// lbzx r11,r30,r25
58882: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + ctx.r25.u32);
58883: 	// neg r9,r29
58884: 	ctx.r9.s64 = static_cast<int64_t>(-ctx.r29.u64);
58885: 	// lbzx r27,r30,r24
58886: 	ctx.r27.u64 = REX_LOAD_U8(ctx.r30.u32 + ctx.r24.u32);
58887: 	// cmplw cr6,r30,r23
58888: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r23.u32, ctx.xer);
58889: 	// extsb r11,r11
58890: 	ctx.r11.s64 = ctx.r11.s8;
58891: 	// blt cr6,0x82727904
58892: 	if (ctx.cr6.lt) goto loc_82727904;
58893: 	// lwz r10,16(r26)
58894: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r26.u32 + 16);
58895: 	// b 0x82727908
58896: 	goto loc_82727908;
58897: loc_82727904:
58898: 	// lwz r10,12(r26)
58899: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r26.u32 + 12);
58900: loc_82727908:
58901: 	// lbzx r8,r10,r27
58902: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r10.u32 + ctx.r27.u32);
58903: 	// extsb r10,r8
58904: 	ctx.r10.s64 = ctx.r8.s8;
58905: 	// add r11,r10,r11
58906: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
58907: 	// xor r11,r11,r9
58908: 	ctx.r11.u64 = ctx.r11.u64 ^ ctx.r9.u64;
58909: 	// subf r10,r9,r11
58910: 	ctx.r10.u64 = ctx.r11.u64 - ctx.r9.u64;
58911: 	// b 0x82727f58
58912: 	goto loc_82727F58;
58913: loc_82727920:
58914: 	// ld r10,0(r31)
58915: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
58916: 	// lwz r9,8(r31)
58917: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
58918: 	// rldicr r8,r10,1,62
58919: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r10.u64, 1) & 0xFFFFFFFFFFFFFFFE;
58920: 	// addic. r11,r9,-1
58921: 	ctx.xer.ca = ctx.r9.u32 > 0;
58922: 	ctx.r11.s64 = ctx.r9.s64 + -1;
58923: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
58924: 	// rldicl r29,r10,1,63
58925: 	ctx.r29.u64 = __builtin_rotateleft64(ctx.r10.u64, 1) & 0x1;
58926: 	// std r8,0(r31)
58927: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r8.u64);
58928: 	// stw r11,8(r31)
58929: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
58930: 	// bge 0x82727948
58931: 	if (!ctx.cr0.lt) goto loc_82727948;
58932: 	// mr r3,r31
58933: 	ctx.r3.u64 = ctx.r31.u64;
58934: 	// bl 0x826e4ff0
58935: 	ctx.lr = 0x82727948;
58936: 	sub_826E4FF0(ctx, base);
58937: loc_82727948:
58938: 	// cmplwi cr6,r29,0
58939: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
58940: 	// beq cr6,0x82727af0
58941: 	if (ctx.cr6.eq) goto loc_82727AF0;
58942: 	// lbz r4,8(r30)
58943: 	ctx.r4.u64 = REX_LOAD_U8(ctx.r30.u32 + 8);
58944: 	// ld r11,0(r31)
58945: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
58946: 	// subfic r10,r4,64
58947: 	ctx.xer.ca = ctx.r4.u32 <= 64;
58948: 	ctx.r10.u64 = static_cast<uint64_t>(64) - ctx.r4.u64;
58949: 	// lwz r28,0(r30)
58950: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
58951: 	// clrldi r9,r10,32
58952: 	ctx.r9.u64 = ctx.r10.u64 & 0xFFFFFFFF;
58953: 	// srd r8,r11,r9
58954: 	ctx.r8.u64 = ctx.r9.u8 & 0x40 ? 0 : (ctx.r11.u64 >> (ctx.r9.u8 & 0x7F));
58955: 	// rlwinm r7,r8,1,0,30
58956: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 1) & 0xFFFFFFFE;
58957: 	// lhzx r6,r7,r28
58958: 	ctx.r6.u64 = REX_LOAD_U16(ctx.r7.u32 + ctx.r28.u32);
58959: 	// extsh r30,r6
58960: 	ctx.r30.s64 = ctx.r6.s16;
58961: 	// cmpwi cr6,r30,0
58962: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
58963: 	// blt cr6,0x82727a3c
58964: 	if (ctx.cr6.lt) goto loc_82727A3C;
58965: 	// lwz r10,8(r31)
58966: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
58967: 	// clrlwi r9,r30,28
58968: 	ctx.r9.u64 = ctx.r30.u32 & 0xF;
58969: 	// subf r8,r9,r10
58970: 	ctx.r8.u64 = ctx.r10.u64 - ctx.r9.u64;
58971: 	// sld r7,r11,r9
58972: 	ctx.r7.u64 = ctx.r9.u8 & 0x40 ? 0 : (ctx.r11.u64 << (ctx.r9.u8 & 0x7F));
58973: 	// stw r8,8(r31)
58974: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r8.u32);
58975: 	// cmpw cr6,r10,r9
58976: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r9.s32, ctx.xer);
58977: 	// std r7,0(r31)
58978: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r7.u64);
58979: 	// bge cr6,0x82727a34
58980: 	if (!ctx.cr6.lt) goto loc_82727A34;
58981: loc_8272799C:
58982: 	// lwz r10,16(r31)
58983: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 16);
58984: 	// lwz r11,12(r31)
58985: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 12);
58986: 	// addi r10,r10,-4
58987: 	ctx.r10.s64 = ctx.r10.s64 + -4;
58988: 	// cmplw cr6,r11,r10
58989: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
58990: 	// blt cr6,0x827279c8
58991: 	if (ctx.cr6.lt) goto loc_827279C8;
58992: 	// mr r3,r31
58993: 	ctx.r3.u64 = ctx.r31.u64;
58994: 	// bl 0x826e4f30
58995: 	ctx.lr = 0x827279B8;
58996: 	sub_826E4F30(ctx, base);
58997: 	// cmplwi cr6,r3,1
58998: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 1, ctx.xer);
58999: 	// beq cr6,0x8272799c
59000: 	if (ctx.cr6.eq) goto loc_8272799C;
59001: 	// srawi r30,r30,4
59002: 	ctx.xer.ca = (ctx.r30.s32 < 0) & ((ctx.r30.u32 & 0xF) != 0);
59003: 	ctx.r30.s64 = ctx.r30.s32 >> 4;
59004: 	// b 0x82727a7c
59005: 	goto loc_82727A7C;
59006: loc_827279C8:
59007: 	// lbz r10,0(r11)
59008: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
59009: 	// addi r3,r11,6
59010: 	ctx.r3.s64 = ctx.r11.s64 + 6;
59011: 	// lbz r9,1(r11)
59012: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r11.u32 + 1);
59013: 	// rldicr r10,r10,8,63
59014: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u64, 8) & 0xFFFFFFFFFFFFFFFF;
59015: 	// lbz r8,2(r11)
59016: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r11.u32 + 2);
59017: 	// lbz r7,3(r11)
59018: 	ctx.r7.u64 = REX_LOAD_U8(ctx.r11.u32 + 3);
59019: 	// add r10,r9,r10
59020: 	ctx.r10.u64 = ctx.r9.u64 + ctx.r10.u64;
59021: 	// lbz r6,4(r11)
59022: 	ctx.r6.u64 = REX_LOAD_U8(ctx.r11.u32 + 4);
59023: 	// lbz r5,5(r11)
59024: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
59025: 	// rldicr r9,r10,8,55
59026: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r10.u64, 8) & 0xFFFFFFFFFFFFFF00;
59027: 	// lwz r10,8(r31)
59028: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
59029: 	// stw r3,12(r31)
59030: 	REX_STORE_U32(ctx.r31.u32 + 12, ctx.r3.u32);
59031: 	// add r9,r9,r8
59032: 	ctx.r9.u64 = ctx.r9.u64 + ctx.r8.u64;
59033: 	// ld r4,0(r31)
59034: 	ctx.r4.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
59035: 	// neg r8,r10
59036: 	ctx.r8.s64 = static_cast<int64_t>(-ctx.r10.u64);
59037: 	// rldicr r11,r9,8,55
59038: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r9.u64, 8) & 0xFFFFFFFFFFFFFF00;
59039: 	// extsw r3,r8
59040: 	ctx.r3.s64 = ctx.r8.s32;
59041: 	// add r11,r11,r7
59042: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r7.u64;
59043: 	// addi r10,r10,48
59044: 	ctx.r10.s64 = ctx.r10.s64 + 48;
59045: 	// rldicr r11,r11,8,55
59046: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u64, 8) & 0xFFFFFFFFFFFFFF00;
59047: 	// stw r10,8(r31)
59048: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r10.u32);
59049: 	// add r9,r11,r6
59050: 	ctx.r9.u64 = ctx.r11.u64 + ctx.r6.u64;
59051: 	// rldicr r11,r9,8,55
59052: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r9.u64, 8) & 0xFFFFFFFFFFFFFF00;
59053: 	// add r8,r11,r5
59054: 	ctx.r8.u64 = ctx.r11.u64 + ctx.r5.u64;
59055: 	// sld r11,r8,r3
59056: 	ctx.r11.u64 = ctx.r3.u8 & 0x40 ? 0 : (ctx.r8.u64 << (ctx.r3.u8 & 0x7F));
59057: 	// add r7,r11,r4
59058: 	ctx.r7.u64 = ctx.r11.u64 + ctx.r4.u64;
59059: 	// std r7,0(r31)
59060: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r7.u64);
59061: loc_82727A34:
59062: 	// srawi r30,r30,4
59063: 	ctx.xer.ca = (ctx.r30.s32 < 0) & ((ctx.r30.u32 & 0xF) != 0);
59064: 	ctx.r30.s64 = ctx.r30.s32 >> 4;
59065: 	// b 0x82727a7c
59066: 	goto loc_82727A7C;
59067: loc_82727A3C:
59068: 	// mr r3,r31
59069: 	ctx.r3.u64 = ctx.r31.u64;
59070: 	// bl 0x826e50c0
59071: 	ctx.lr = 0x82727A44;
59072: 	sub_826E50C0(ctx, base);
59073: 	// lis r11,0
59074: 	ctx.r11.s64 = 0;
59075: 	// ori r29,r11,32768
59076: 	ctx.r29.u64 = ctx.r11.u64 | 32768;
59077: loc_82727A4C:
59078: 	// ld r11,0(r31)
59079: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
59080: 	// li r4,1
59081: 	ctx.r4.s64 = 1;
59082: 	// mr r3,r31
59083: 	ctx.r3.u64 = ctx.r31.u64;
59084: 	// rldicl r11,r11,1,63
59085: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u64, 1) & 0x1;
59086: 	// add r30,r11,r30
59087: 	ctx.r30.u64 = ctx.r11.u64 + ctx.r30.u64;
59088: 	// bl 0x826e50c0
59089: 	ctx.lr = 0x82727A64;
59090: 	sub_826E50C0(ctx, base);
59091: 	// add r10,r30,r29
59092: 	ctx.r10.u64 = ctx.r30.u64 + ctx.r29.u64;
59093: 	// rlwinm r9,r10,1,0,30
59094: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 1) & 0xFFFFFFFE;
59095: 	// lhzx r8,r9,r28
59096: 	ctx.r8.u64 = REX_LOAD_U16(ctx.r9.u32 + ctx.r28.u32);
59097: 	// extsh r30,r8
59098: 	ctx.r30.s64 = ctx.r8.s16;
59099: 	// cmpwi cr6,r30,0
59100: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
59101: 	// blt cr6,0x82727a4c
59102: 	if (ctx.cr6.lt) goto loc_82727A4C;
59103: loc_82727A7C:
59104: 	// mr r21,r30
59105: 	ctx.r21.u64 = ctx.r30.u64;
59106: 	// cmplw cr6,r30,r27
59107: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r27.u32, ctx.xer);
59108: 	// beq cr6,0x827278b0
59109: 	if (ctx.cr6.eq) goto loc_827278B0;
59110: 	// ld r10,0(r31)
59111: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
59112: 	// lwz r9,8(r31)
59113: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
59114: 	// lbzx r8,r30,r25
59115: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r30.u32 + ctx.r25.u32);
59116: 	// rldicr r7,r10,1,62
59117: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r10.u64, 1) & 0xFFFFFFFFFFFFFFFE;
59118: 	// addic. r11,r9,-1
59119: 	ctx.xer.ca = ctx.r9.u32 > 0;
59120: 	ctx.r11.s64 = ctx.r9.s64 + -1;
59121: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
59122: 	// lbzx r28,r30,r24
59123: 	ctx.r28.u64 = REX_LOAD_U8(ctx.r30.u32 + ctx.r24.u32);
59124: 	// extsb r29,r8
59125: 	ctx.r29.s64 = ctx.r8.s8;
59126: 	// std r7,0(r31)
59127: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r7.u64);
59128: 	// rldicl r27,r10,1,63
59129: 	ctx.r27.u64 = __builtin_rotateleft64(ctx.r10.u64, 1) & 0x1;
59130: 	// stw r11,8(r31)
59131: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
59132: 	// bge 0x82727abc
59133: 	if (!ctx.cr0.lt) goto loc_82727ABC;
59134: 	// mr r3,r31
59135: 	ctx.r3.u64 = ctx.r31.u64;
59136: 	// bl 0x826e4ff0
59137: 	ctx.lr = 0x82727ABC;
59138: 	sub_826E4FF0(ctx, base);
59139: loc_82727ABC:
59140: 	// lwz r10,1932(r22)
59141: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r22.u32 + 1932);
59142: 	// neg r9,r27
59143: 	ctx.r9.s64 = static_cast<int64_t>(-ctx.r27.u64);
59144: 	// cmplw cr6,r30,r23
59145: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r23.u32, ctx.xer);
59146: 	// blt cr6,0x82727ad4
59147: 	if (ctx.cr6.lt) goto loc_82727AD4;
59148: 	// lwz r11,24(r26)
59149: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 24);
59150: 	// b 0x82727ad8
59151: 	goto loc_82727AD8;
59152: loc_82727AD4:
59153: 	// lwz r11,20(r26)
59154: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 20);
59155: loc_82727AD8:
59156: 	// lbzx r11,r11,r29
59157: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r11.u32 + ctx.r29.u32);
59158: 	// add r11,r11,r10
59159: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
59160: 	// add r27,r11,r28
59161: 	ctx.r27.u64 = ctx.r11.u64 + ctx.r28.u64;
59162: 	// xor r11,r29,r9
59163: 	ctx.r11.u64 = ctx.r29.u64 ^ ctx.r9.u64;
59164: 	// subf r10,r9,r11
59165: 	ctx.r10.u64 = ctx.r11.u64 - ctx.r9.u64;
59166: 	// b 0x82727f58
59167: 	goto loc_82727F58;
59168: loc_82727AF0:
59169: 	// ld r10,0(r31)
59170: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
59171: 	// lwz r9,8(r31)
59172: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
59173: 	// rldicr r8,r10,1,62
59174: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r10.u64, 1) & 0xFFFFFFFFFFFFFFFE;
59175: 	// addic. r11,r9,-1
59176: 	ctx.xer.ca = ctx.r9.u32 > 0;
59177: 	ctx.r11.s64 = ctx.r9.s64 + -1;
59178: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
59179: 	// rldicl r30,r10,1,63
59180: 	ctx.r30.u64 = __builtin_rotateleft64(ctx.r10.u64, 1) & 0x1;
59181: 	// std r8,0(r31)
59182: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r8.u64);
59183: 	// stw r11,8(r31)
59184: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
59185: 	// bge 0x82727b18
59186: 	if (!ctx.cr0.lt) goto loc_82727B18;
59187: 	// mr r3,r31
59188: 	ctx.r3.u64 = ctx.r31.u64;
59189: 	// bl 0x826e4ff0
59190: 	ctx.lr = 0x82727B18;
59191: 	sub_826E4FF0(ctx, base);
59192: loc_82727B18:
59193: 	// subfic r11,r30,0
59194: 	ctx.xer.ca = ctx.r30.u32 <= 0;
59195: 	ctx.r11.u64 = static_cast<uint64_t>(0) - ctx.r30.u64;
59196: 	// lwz r9,15504(r22)
59197: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r22.u32 + 15504);
59198: 	// subfe r8,r10,r10
59199: 	temp.u8 = (~ctx.r10.u32 + ctx.r10.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r10.u32 + ctx.xer.ca < ctx.xer.ca);
59200: 	ctx.r8.u64 = ~ctx.r10.u64 + ctx.r10.u64 + ctx.xer.ca;
59201: 	ctx.xer.ca = temp.u8;
59202: 	// cmpwi cr6,r9,4
59203: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, 4, ctx.xer);
59204: 	// and r21,r8,r23
59205: 	ctx.r21.u64 = ctx.r8.u64 & ctx.r23.u64;
59206: 	// blt cr6,0x82727df8
59207: 	if (ctx.cr6.lt) goto loc_82727DF8;
59208: 	// lwz r11,1968(r22)
59209: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 1968);
59210: 	// cmpwi cr6,r11,0
59211: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
59212: 	// beq cr6,0x82727b4c
59213: 	if (ctx.cr6.eq) goto loc_82727B4C;
59214: 	// mr r3,r22
59215: 	ctx.r3.u64 = ctx.r22.u64;
59216: 	// bl 0x82721d70
59217: 	ctx.lr = 0x82727B44;
59218: 	sub_82721D70(ctx, base);
59219: 	// li r11,0
59220: 	ctx.r11.s64 = 0;
59221: 	// stw r11,1968(r22)
59222: 	REX_STORE_U32(ctx.r22.u32 + 1968, ctx.r11.u32);
59223: loc_82727B4C:
59224: 	// lwz r30,84(r22)
59225: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r22.u32 + 84);
59226: 	// li r28,0
59227: 	ctx.r28.s64 = 0;
59228: 	// lwz r29,1976(r22)
59229: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r22.u32 + 1976);
59230: 	// cmplwi cr6,r29,32
59231: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 32, ctx.xer);
59232: 	// lwz r10,8(r30)
59233: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
59234: 	// addi r11,r10,16
59235: 	ctx.r11.s64 = ctx.r10.s64 + 16;
59236: 	// ble cr6,0x82727b70
59237: 	if (!ctx.cr6.gt) goto loc_82727B70;
59238: 	// li r27,0
59239: 	ctx.r27.s64 = 0;
59240: 	// b 0x82727c20
59241: 	goto loc_82727C20;
59242: loc_82727B70:
59243: 	// cmplwi cr6,r29,0
59244: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
59245: 	// bne cr6,0x82727b80
59246: 	if (!ctx.cr6.eq) goto loc_82727B80;
59247: 	// li r27,0
59248: 	ctx.r27.s64 = 0;
59249: 	// b 0x82727c20
59250: 	goto loc_82727C20;
59251: loc_82727B80:
59252: 	// cmplw cr6,r29,r11
59253: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
59254: 	// ble cr6,0x82727be0
59255: 	if (!ctx.cr6.gt) goto loc_82727BE0;
59256: loc_82727B88:
59257: 	// cmplwi cr6,r11,0
59258: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
59259: 	// beq cr6,0x82727be0
59260: 	if (ctx.cr6.eq) goto loc_82727BE0;
59261: 	// subfic r9,r11,64
59262: 	ctx.xer.ca = ctx.r11.u32 <= 64;
59263: 	ctx.r9.u64 = static_cast<uint64_t>(64) - ctx.r11.u64;
59264: 	// ld r8,0(r30)
59265: 	ctx.r8.u64 = REX_LOAD_U64(ctx.r30.u32 + 0);
59266: 	// clrldi r7,r11,32
59267: 	ctx.r7.u64 = ctx.r11.u64 & 0xFFFFFFFF;
59268: 	// clrldi r6,r9,32
59269: 	ctx.r6.u64 = ctx.r9.u64 & 0xFFFFFFFF;
59270: 	// subf r29,r11,r29
59271: 	ctx.r29.u64 = ctx.r29.u64 - ctx.r11.u64;
59272: 	// srd r5,r8,r6
59273: 	ctx.r5.u64 = ctx.r6.u8 & 0x40 ? 0 : (ctx.r8.u64 >> (ctx.r6.u8 & 0x7F));
59274: 	// rotlwi r4,r5,0
59275: 	ctx.r4.u64 = __builtin_rotateleft32(ctx.r5.u32, 0);
59276: 	// subf. r3,r11,r10
59277: 	ctx.r3.u64 = ctx.r10.u64 - ctx.r11.u64;
59278: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
59279: 	// slw r11,r4,r29
59280: 	ctx.r11.u64 = ctx.r29.u8 & 0x20 ? 0 : (ctx.r4.u32 << (ctx.r29.u8 & 0x3F));
59281: 	// sld r10,r8,r7
59282: 	ctx.r10.u64 = ctx.r7.u8 & 0x40 ? 0 : (ctx.r8.u64 << (ctx.r7.u8 & 0x7F));
59283: 	// stw r3,8(r30)
59284: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r3.u32);
59285: 	// add r28,r11,r28
59286: 	ctx.r28.u64 = ctx.r11.u64 + ctx.r28.u64;
59287: 	// std r10,0(r30)
59288: 	REX_STORE_U64(ctx.r30.u32 + 0, ctx.r10.u64);
59289: 	// bge 0x82727bd0
59290: 	if (!ctx.cr0.lt) goto loc_82727BD0;
59291: 	// mr r3,r30
59292: 	ctx.r3.u64 = ctx.r30.u64;
59293: 	// bl 0x826e4ff0
59294: 	ctx.lr = 0x82727BD0;
59295: 	sub_826E4FF0(ctx, base);
59296: loc_82727BD0:
59297: 	// lwz r10,8(r30)
59298: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
59299: 	// addi r11,r10,16
59300: 	ctx.r11.s64 = ctx.r10.s64 + 16;
59301: 	// cmplw cr6,r29,r11
59302: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
59303: 	// bgt cr6,0x82727b88
59304: 	if (ctx.cr6.gt) goto loc_82727B88;
59305: loc_82727BE0:
59306: 	// subfic r11,r29,64
59307: 	ctx.xer.ca = ctx.r29.u32 <= 64;
59308: 	ctx.r11.u64 = static_cast<uint64_t>(64) - ctx.r29.u64;
59309: 	// ld r10,0(r30)
59310: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r30.u32 + 0);
59311: 	// lwz r9,8(r30)
59312: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
59313: 	// clrldi r8,r29,32
59314: 	ctx.r8.u64 = ctx.r29.u64 & 0xFFFFFFFF;
59315: 	// clrldi r7,r11,32
59316: 	ctx.r7.u64 = ctx.r11.u64 & 0xFFFFFFFF;
59317: 	// subf. r6,r29,r9
59318: 	ctx.r6.u64 = ctx.r9.u64 - ctx.r29.u64;
59319: 	ctx.cr0.compare<int32_t>(ctx.r6.s32, 0, ctx.xer);
59320: 	// srd r5,r10,r7
59321: 	ctx.r5.u64 = ctx.r7.u8 & 0x40 ? 0 : (ctx.r10.u64 >> (ctx.r7.u8 & 0x7F));
59322: 	// rotlwi r11,r5,0
59323: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r5.u32, 0);
59324: 	// stw r6,8(r30)
59325: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r6.u32);
59326: 	// sld r4,r10,r8
59327: 	ctx.r4.u64 = ctx.r8.u8 & 0x40 ? 0 : (ctx.r10.u64 << (ctx.r8.u8 & 0x7F));
59328: 	// add r29,r11,r28
59329: 	ctx.r29.u64 = ctx.r11.u64 + ctx.r28.u64;
59330: 	// std r4,0(r30)
59331: 	REX_STORE_U64(ctx.r30.u32 + 0, ctx.r4.u64);
59332: 	// bge 0x82727c1c
59333: 	if (!ctx.cr0.lt) goto loc_82727C1C;
59334: 	// mr r3,r30
59335: 	ctx.r3.u64 = ctx.r30.u64;
59336: 	// bl 0x826e4ff0
59337: 	ctx.lr = 0x82727C1C;
59338: 	sub_826E4FF0(ctx, base);
59339: loc_82727C1C:
59340: 	// mr r27,r29
59341: 	ctx.r27.u64 = ctx.r29.u64;
59342: loc_82727C20:
59343: 	// lwz r3,84(r22)
59344: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r22.u32 + 84);
59345: 	// ld r10,0(r3)
59346: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r3.u32 + 0);
59347: 	// lwz r9,8(r3)
59348: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r3.u32 + 8);
59349: 	// rldicr r8,r10,1,62
59350: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r10.u64, 1) & 0xFFFFFFFFFFFFFFFE;
59351: 	// addic. r11,r9,-1
59352: 	ctx.xer.ca = ctx.r9.u32 > 0;
59353: 	ctx.r11.s64 = ctx.r9.s64 + -1;
59354: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
59355: 	// rldicl r30,r10,1,63
59356: 	ctx.r30.u64 = __builtin_rotateleft64(ctx.r10.u64, 1) & 0x1;
59357: 	// std r8,0(r3)
59358: 	REX_STORE_U64(ctx.r3.u32 + 0, ctx.r8.u64);
59359: 	// stw r11,8(r3)
59360: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r11.u32);
59361: 	// bge 0x82727c48
59362: 	if (!ctx.cr0.lt) goto loc_82727C48;
59363: 	// bl 0x826e4ff0
59364: 	ctx.lr = 0x82727C48;
59365: 	sub_826E4FF0(ctx, base);
59366: loc_82727C48:
59367: 	// cmplwi cr6,r30,0
59368: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
59369: 	// lwz r30,84(r22)
59370: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r22.u32 + 84);
59371: 	// lwz r29,1972(r22)
59372: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r22.u32 + 1972);
59373: 	// li r28,0
59374: 	ctx.r28.s64 = 0;
59375: 	// lwz r10,8(r30)
59376: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
59377: 	// addi r11,r10,16
59378: 	ctx.r11.s64 = ctx.r10.s64 + 16;
59379: 	// beq cr6,0x82727d34
59380: 	if (ctx.cr6.eq) goto loc_82727D34;
59381: 	// cmplwi cr6,r29,32
59382: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 32, ctx.xer);
59383: 	// ble cr6,0x82727c78
59384: 	if (!ctx.cr6.gt) goto loc_82727C78;
59385: 	// li r11,0
59386: 	ctx.r11.s64 = 0;
59387: 	// neg r10,r11
59388: 	ctx.r10.s64 = static_cast<int64_t>(-ctx.r11.u64);
59389: 	// b 0x82727f58
59390: 	goto loc_82727F58;
59391: loc_82727C78:
59392: 	// cmplwi cr6,r29,0
59393: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
59394: 	// bne cr6,0x82727c8c
59395: 	if (!ctx.cr6.eq) goto loc_82727C8C;
59396: 	// li r11,0
59397: 	ctx.r11.s64 = 0;
59398: 	// neg r10,r11
59399: 	ctx.r10.s64 = static_cast<int64_t>(-ctx.r11.u64);
59400: 	// b 0x82727f58
59401: 	goto loc_82727F58;
59402: loc_82727C8C:
59403: 	// cmplw cr6,r29,r11
59404: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
59405: 	// ble cr6,0x82727cec
59406: 	if (!ctx.cr6.gt) goto loc_82727CEC;
59407: loc_82727C94:
59408: 	// cmplwi cr6,r11,0
59409: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
59410: 	// beq cr6,0x82727cec
59411: 	if (ctx.cr6.eq) goto loc_82727CEC;
59412: 	// subfic r9,r11,64
59413: 	ctx.xer.ca = ctx.r11.u32 <= 64;
59414: 	ctx.r9.u64 = static_cast<uint64_t>(64) - ctx.r11.u64;
59415: 	// ld r8,0(r30)
59416: 	ctx.r8.u64 = REX_LOAD_U64(ctx.r30.u32 + 0);
59417: 	// clrldi r7,r11,32
59418: 	ctx.r7.u64 = ctx.r11.u64 & 0xFFFFFFFF;
59419: 	// clrldi r6,r9,32
59420: 	ctx.r6.u64 = ctx.r9.u64 & 0xFFFFFFFF;
59421: 	// subf r29,r11,r29
59422: 	ctx.r29.u64 = ctx.r29.u64 - ctx.r11.u64;
59423: 	// srd r5,r8,r6
59424: 	ctx.r5.u64 = ctx.r6.u8 & 0x40 ? 0 : (ctx.r8.u64 >> (ctx.r6.u8 & 0x7F));
59425: 	// rotlwi r4,r5,0
59426: 	ctx.r4.u64 = __builtin_rotateleft32(ctx.r5.u32, 0);
59427: 	// subf. r3,r11,r10
59428: 	ctx.r3.u64 = ctx.r10.u64 - ctx.r11.u64;
59429: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
59430: 	// slw r11,r4,r29
59431: 	ctx.r11.u64 = ctx.r29.u8 & 0x20 ? 0 : (ctx.r4.u32 << (ctx.r29.u8 & 0x3F));
59432: 	// sld r10,r8,r7
59433: 	ctx.r10.u64 = ctx.r7.u8 & 0x40 ? 0 : (ctx.r8.u64 << (ctx.r7.u8 & 0x7F));
59434: 	// stw r3,8(r30)
59435: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r3.u32);
59436: 	// add r28,r11,r28
59437: 	ctx.r28.u64 = ctx.r11.u64 + ctx.r28.u64;
59438: 	// std r10,0(r30)
59439: 	REX_STORE_U64(ctx.r30.u32 + 0, ctx.r10.u64);
59440: 	// bge 0x82727cdc
59441: 	if (!ctx.cr0.lt) goto loc_82727CDC;
59442: 	// mr r3,r30
59443: 	ctx.r3.u64 = ctx.r30.u64;
59444: 	// bl 0x826e4ff0
59445: 	ctx.lr = 0x82727CDC;
59446: 	sub_826E4FF0(ctx, base);
59447: loc_82727CDC:
59448: 	// lwz r10,8(r30)
59449: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
59450: 	// addi r11,r10,16
59451: 	ctx.r11.s64 = ctx.r10.s64 + 16;
59452: 	// cmplw cr6,r29,r11
59453: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
59454: 	// bgt cr6,0x82727c94
59455: 	if (ctx.cr6.gt) goto loc_82727C94;
59456: loc_82727CEC:
59457: 	// subfic r11,r29,64
59458: 	ctx.xer.ca = ctx.r29.u32 <= 64;
59459: 	ctx.r11.u64 = static_cast<uint64_t>(64) - ctx.r29.u64;
59460: 	// ld r10,0(r30)
59461: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r30.u32 + 0);
59462: 	// lwz r9,8(r30)
59463: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
59464: 	// clrldi r8,r29,32
59465: 	ctx.r8.u64 = ctx.r29.u64 & 0xFFFFFFFF;
59466: 	// clrldi r7,r11,32
59467: 	ctx.r7.u64 = ctx.r11.u64 & 0xFFFFFFFF;
59468: 	// subf. r6,r29,r9
59469: 	ctx.r6.u64 = ctx.r9.u64 - ctx.r29.u64;
59470: 	ctx.cr0.compare<int32_t>(ctx.r6.s32, 0, ctx.xer);
59471: 	// srd r5,r10,r7
59472: 	ctx.r5.u64 = ctx.r7.u8 & 0x40 ? 0 : (ctx.r10.u64 >> (ctx.r7.u8 & 0x7F));
59473: 	// rotlwi r11,r5,0
59474: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r5.u32, 0);
59475: 	// stw r6,8(r30)
59476: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r6.u32);
59477: 	// sld r4,r10,r8
59478: 	ctx.r4.u64 = ctx.r8.u8 & 0x40 ? 0 : (ctx.r10.u64 << (ctx.r8.u8 & 0x7F));
59479: 	// add r29,r11,r28
59480: 	ctx.r29.u64 = ctx.r11.u64 + ctx.r28.u64;
59481: 	// std r4,0(r30)
59482: 	REX_STORE_U64(ctx.r30.u32 + 0, ctx.r4.u64);
59483: 	// bge 0x82727d28
59484: 	if (!ctx.cr0.lt) goto loc_82727D28;
59485: 	// mr r3,r30
59486: 	ctx.r3.u64 = ctx.r30.u64;
59487: 	// bl 0x826e4ff0
59488: 	ctx.lr = 0x82727D28;
59489: 	sub_826E4FF0(ctx, base);
59490: loc_82727D28:
59491: 	// mr r11,r29
59492: 	ctx.r11.u64 = ctx.r29.u64;
59493: 	// neg r10,r29
59494: 	ctx.r10.s64 = static_cast<int64_t>(-ctx.r29.u64);
59495: 	// b 0x82727f58
59496: 	goto loc_82727F58;
59497: loc_82727D34:
59498: 	// cmplwi cr6,r29,32
59499: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 32, ctx.xer);
59500: 	// ble cr6,0x82727d44
59501: 	if (!ctx.cr6.gt) goto loc_82727D44;
59502: 	// li r10,0
59503: 	ctx.r10.s64 = 0;
59504: 	// b 0x82727f58
59505: 	goto loc_82727F58;
59506: loc_82727D44:
59507: 	// cmplwi cr6,r29,0
59508: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
59509: 	// bne cr6,0x82727d54
59510: 	if (!ctx.cr6.eq) goto loc_82727D54;
59511: 	// li r10,0
59512: 	ctx.r10.s64 = 0;
59513: 	// b 0x82727f58
59514: 	goto loc_82727F58;
59515: loc_82727D54:
59516: 	// cmplw cr6,r29,r11
59517: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
59518: 	// ble cr6,0x82727db4
59519: 	if (!ctx.cr6.gt) goto loc_82727DB4;
59520: loc_82727D5C:
59521: 	// cmplwi cr6,r11,0
59522: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
59523: 	// beq cr6,0x82727db4
59524: 	if (ctx.cr6.eq) goto loc_82727DB4;
59525: 	// subfic r9,r11,64
59526: 	ctx.xer.ca = ctx.r11.u32 <= 64;
59527: 	ctx.r9.u64 = static_cast<uint64_t>(64) - ctx.r11.u64;
59528: 	// ld r8,0(r30)
59529: 	ctx.r8.u64 = REX_LOAD_U64(ctx.r30.u32 + 0);
59530: 	// clrldi r7,r11,32
59531: 	ctx.r7.u64 = ctx.r11.u64 & 0xFFFFFFFF;
59532: 	// clrldi r6,r9,32
59533: 	ctx.r6.u64 = ctx.r9.u64 & 0xFFFFFFFF;
59534: 	// subf r29,r11,r29
59535: 	ctx.r29.u64 = ctx.r29.u64 - ctx.r11.u64;
59536: 	// srd r5,r8,r6
59537: 	ctx.r5.u64 = ctx.r6.u8 & 0x40 ? 0 : (ctx.r8.u64 >> (ctx.r6.u8 & 0x7F));
59538: 	// rotlwi r4,r5,0
59539: 	ctx.r4.u64 = __builtin_rotateleft32(ctx.r5.u32, 0);
59540: 	// subf. r3,r11,r10
59541: 	ctx.r3.u64 = ctx.r10.u64 - ctx.r11.u64;
59542: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
59543: 	// slw r11,r4,r29
59544: 	ctx.r11.u64 = ctx.r29.u8 & 0x20 ? 0 : (ctx.r4.u32 << (ctx.r29.u8 & 0x3F));
59545: 	// sld r10,r8,r7
59546: 	ctx.r10.u64 = ctx.r7.u8 & 0x40 ? 0 : (ctx.r8.u64 << (ctx.r7.u8 & 0x7F));
59547: 	// stw r3,8(r30)
59548: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r3.u32);
59549: 	// add r28,r11,r28
59550: 	ctx.r28.u64 = ctx.r11.u64 + ctx.r28.u64;
59551: 	// std r10,0(r30)
59552: 	REX_STORE_U64(ctx.r30.u32 + 0, ctx.r10.u64);
59553: 	// bge 0x82727da4
59554: 	if (!ctx.cr0.lt) goto loc_82727DA4;
59555: 	// mr r3,r30
59556: 	ctx.r3.u64 = ctx.r30.u64;
59557: 	// bl 0x826e4ff0
59558: 	ctx.lr = 0x82727DA4;
59559: 	sub_826E4FF0(ctx, base);
59560: loc_82727DA4:
59561: 	// lwz r10,8(r30)
59562: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
59563: 	// addi r11,r10,16
59564: 	ctx.r11.s64 = ctx.r10.s64 + 16;
59565: 	// cmplw cr6,r29,r11
59566: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
59567: 	// bgt cr6,0x82727d5c
59568: 	if (ctx.cr6.gt) goto loc_82727D5C;
59569: loc_82727DB4:
59570: 	// subfic r11,r29,64
59571: 	ctx.xer.ca = ctx.r29.u32 <= 64;
59572: 	ctx.r11.u64 = static_cast<uint64_t>(64) - ctx.r29.u64;
59573: 	// ld r10,0(r30)
59574: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r30.u32 + 0);
59575: 	// lwz r9,8(r30)
59576: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
59577: 	// clrldi r8,r29,32
59578: 	ctx.r8.u64 = ctx.r29.u64 & 0xFFFFFFFF;
59579: 	// clrldi r7,r11,32
59580: 	ctx.r7.u64 = ctx.r11.u64 & 0xFFFFFFFF;
59581: 	// subf. r6,r29,r9
59582: 	ctx.r6.u64 = ctx.r9.u64 - ctx.r29.u64;
59583: 	ctx.cr0.compare<int32_t>(ctx.r6.s32, 0, ctx.xer);
59584: 	// srd r5,r10,r7
59585: 	ctx.r5.u64 = ctx.r7.u8 & 0x40 ? 0 : (ctx.r10.u64 >> (ctx.r7.u8 & 0x7F));
59586: 	// rotlwi r11,r5,0
59587: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r5.u32, 0);
59588: 	// stw r6,8(r30)
59589: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r6.u32);
59590: 	// sld r4,r10,r8
59591: 	ctx.r4.u64 = ctx.r8.u8 & 0x40 ? 0 : (ctx.r10.u64 << (ctx.r8.u8 & 0x7F));
59592: 	// add r29,r11,r28
59593: 	ctx.r29.u64 = ctx.r11.u64 + ctx.r28.u64;
59594: 	// std r4,0(r30)
59595: 	REX_STORE_U64(ctx.r30.u32 + 0, ctx.r4.u64);
59596: 	// bge 0x82727df0
59597: 	if (!ctx.cr0.lt) goto loc_82727DF0;
59598: 	// mr r3,r30
59599: 	ctx.r3.u64 = ctx.r30.u64;
59600: 	// bl 0x826e4ff0
59601: 	ctx.lr = 0x82727DF0;
59602: 	sub_826E4FF0(ctx, base);
59603: loc_82727DF0:
59604: 	// mr r10,r29
59605: 	ctx.r10.u64 = ctx.r29.u64;
59606: 	// b 0x82727f58
59607: 	goto loc_82727F58;
59608: loc_82727DF8:
59609: 	// lwz r10,8(r31)
59610: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
59611: 	// li r30,6
59612: 	ctx.r30.s64 = 6;
59613: 	// li r29,0
59614: 	ctx.r29.s64 = 0;
59615: 	// addi r11,r10,16
59616: 	ctx.r11.s64 = ctx.r10.s64 + 16;
59617: 	// cmplwi cr6,r11,6
59618: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 6, ctx.xer);
59619: 	// bge cr6,0x82727e68
59620: 	if (!ctx.cr6.lt) goto loc_82727E68;
59621: loc_82727E10:
59622: 	// cmplwi cr6,r11,0
59623: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
59624: 	// beq cr6,0x82727e68
59625: 	if (ctx.cr6.eq) goto loc_82727E68;
59626: 	// subfic r9,r11,64
59627: 	ctx.xer.ca = ctx.r11.u32 <= 64;
59628: 	ctx.r9.u64 = static_cast<uint64_t>(64) - ctx.r11.u64;
59629: 	// ld r8,0(r31)
59630: 	ctx.r8.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
59631: 	// clrldi r7,r11,32
59632: 	ctx.r7.u64 = ctx.r11.u64 & 0xFFFFFFFF;
59633: 	// clrldi r6,r9,32
59634: 	ctx.r6.u64 = ctx.r9.u64 & 0xFFFFFFFF;
59635: 	// subf r30,r11,r30
59636: 	ctx.r30.u64 = ctx.r30.u64 - ctx.r11.u64;
59637: 	// srd r5,r8,r6
59638: 	ctx.r5.u64 = ctx.r6.u8 & 0x40 ? 0 : (ctx.r8.u64 >> (ctx.r6.u8 & 0x7F));
59639: 	// rotlwi r4,r5,0
59640: 	ctx.r4.u64 = __builtin_rotateleft32(ctx.r5.u32, 0);
59641: 	// subf. r3,r11,r10
59642: 	ctx.r3.u64 = ctx.r10.u64 - ctx.r11.u64;
59643: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
59644: 	// slw r11,r4,r30
59645: 	ctx.r11.u64 = ctx.r30.u8 & 0x20 ? 0 : (ctx.r4.u32 << (ctx.r30.u8 & 0x3F));
59646: 	// sld r10,r8,r7
59647: 	ctx.r10.u64 = ctx.r7.u8 & 0x40 ? 0 : (ctx.r8.u64 << (ctx.r7.u8 & 0x7F));
59648: 	// stw r3,8(r31)
59649: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r3.u32);
59650: 	// add r29,r11,r29
59651: 	ctx.r29.u64 = ctx.r11.u64 + ctx.r29.u64;
59652: 	// std r10,0(r31)
59653: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r10.u64);
59654: 	// bge 0x82727e58
59655: 	if (!ctx.cr0.lt) goto loc_82727E58;
59656: 	// mr r3,r31
59657: 	ctx.r3.u64 = ctx.r31.u64;
59658: 	// bl 0x826e4ff0
59659: 	ctx.lr = 0x82727E58;
59660: 	sub_826E4FF0(ctx, base);
59661: loc_82727E58:
59662: 	// lwz r10,8(r31)
59663: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
59664: 	// addi r11,r10,16
59665: 	ctx.r11.s64 = ctx.r10.s64 + 16;
59666: 	// cmplw cr6,r30,r11
59667: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r11.u32, ctx.xer);
59668: 	// bgt cr6,0x82727e10
59669: 	if (ctx.cr6.gt) goto loc_82727E10;
59670: loc_82727E68:
59671: 	// subfic r11,r30,64
59672: 	ctx.xer.ca = ctx.r30.u32 <= 64;
59673: 	ctx.r11.u64 = static_cast<uint64_t>(64) - ctx.r30.u64;
59674: 	// ld r10,0(r31)
59675: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
59676: 	// lwz r9,8(r31)
59677: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
59678: 	// clrldi r8,r30,32
59679: 	ctx.r8.u64 = ctx.r30.u64 & 0xFFFFFFFF;
59680: 	// clrldi r7,r11,32
59681: 	ctx.r7.u64 = ctx.r11.u64 & 0xFFFFFFFF;
59682: 	// subf. r6,r30,r9
59683: 	ctx.r6.u64 = ctx.r9.u64 - ctx.r30.u64;
59684: 	ctx.cr0.compare<int32_t>(ctx.r6.s32, 0, ctx.xer);
59685: 	// srd r5,r10,r7
59686: 	ctx.r5.u64 = ctx.r7.u8 & 0x40 ? 0 : (ctx.r10.u64 >> (ctx.r7.u8 & 0x7F));
59687: 	// rotlwi r11,r5,0
59688: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r5.u32, 0);
59689: 	// stw r6,8(r31)
59690: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r6.u32);
59691: 	// sld r4,r10,r8
59692: 	ctx.r4.u64 = ctx.r8.u8 & 0x40 ? 0 : (ctx.r10.u64 << (ctx.r8.u8 & 0x7F));
59693: 	// add r30,r11,r29
59694: 	ctx.r30.u64 = ctx.r11.u64 + ctx.r29.u64;
59695: 	// std r4,0(r31)
59696: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r4.u64);
59697: 	// bge 0x82727ea4
59698: 	if (!ctx.cr0.lt) goto loc_82727EA4;
59699: 	// mr r3,r31
59700: 	ctx.r3.u64 = ctx.r31.u64;
59701: 	// bl 0x826e4ff0
59702: 	ctx.lr = 0x82727EA4;
59703: 	sub_826E4FF0(ctx, base);
59704: loc_82727EA4:
59705: 	// lwz r10,8(r31)
59706: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
59707: 	// mr r27,r30
59708: 	ctx.r27.u64 = ctx.r30.u64;
59709: 	// li r30,8
59710: 	ctx.r30.s64 = 8;
59711: 	// addi r11,r10,16
59712: 	ctx.r11.s64 = ctx.r10.s64 + 16;
59713: 	// li r29,0
59714: 	ctx.r29.s64 = 0;
59715: 	// cmplwi cr6,r11,8
59716: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 8, ctx.xer);
59717: 	// bge cr6,0x82727f18
59718: 	if (!ctx.cr6.lt) goto loc_82727F18;
59719: loc_82727EC0:
59720: 	// cmplwi cr6,r11,0
59721: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
59722: 	// beq cr6,0x82727f18
59723: 	if (ctx.cr6.eq) goto loc_82727F18;
59724: 	// subfic r9,r11,64
59725: 	ctx.xer.ca = ctx.r11.u32 <= 64;
59726: 	ctx.r9.u64 = static_cast<uint64_t>(64) - ctx.r11.u64;
59727: 	// ld r8,0(r31)
59728: 	ctx.r8.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
59729: 	// clrldi r7,r11,32
59730: 	ctx.r7.u64 = ctx.r11.u64 & 0xFFFFFFFF;
59731: 	// clrldi r6,r9,32
59732: 	ctx.r6.u64 = ctx.r9.u64 & 0xFFFFFFFF;
59733: 	// subf r30,r11,r30
59734: 	ctx.r30.u64 = ctx.r30.u64 - ctx.r11.u64;
59735: 	// srd r5,r8,r6
59736: 	ctx.r5.u64 = ctx.r6.u8 & 0x40 ? 0 : (ctx.r8.u64 >> (ctx.r6.u8 & 0x7F));
59737: 	// rotlwi r4,r5,0
59738: 	ctx.r4.u64 = __builtin_rotateleft32(ctx.r5.u32, 0);
59739: 	// subf. r3,r11,r10
59740: 	ctx.r3.u64 = ctx.r10.u64 - ctx.r11.u64;
59741: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
59742: 	// slw r11,r4,r30
59743: 	ctx.r11.u64 = ctx.r30.u8 & 0x20 ? 0 : (ctx.r4.u32 << (ctx.r30.u8 & 0x3F));
59744: 	// sld r10,r8,r7
59745: 	ctx.r10.u64 = ctx.r7.u8 & 0x40 ? 0 : (ctx.r8.u64 << (ctx.r7.u8 & 0x7F));
59746: 	// stw r3,8(r31)
59747: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r3.u32);
59748: 	// add r29,r11,r29
59749: 	ctx.r29.u64 = ctx.r11.u64 + ctx.r29.u64;
59750: 	// std r10,0(r31)
59751: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r10.u64);
59752: 	// bge 0x82727f08
59753: 	if (!ctx.cr0.lt) goto loc_82727F08;
59754: 	// mr r3,r31
59755: 	ctx.r3.u64 = ctx.r31.u64;
59756: 	// bl 0x826e4ff0
59757: 	ctx.lr = 0x82727F08;
59758: 	sub_826E4FF0(ctx, base);
59759: loc_82727F08:
59760: 	// lwz r10,8(r31)
59761: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
59762: 	// addi r11,r10,16
59763: 	ctx.r11.s64 = ctx.r10.s64 + 16;
59764: 	// cmplw cr6,r30,r11
59765: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r11.u32, ctx.xer);
59766: 	// bgt cr6,0x82727ec0
59767: 	if (ctx.cr6.gt) goto loc_82727EC0;
59768: loc_82727F18:
59769: 	// subfic r11,r30,64
59770: 	ctx.xer.ca = ctx.r30.u32 <= 64;
59771: 	ctx.r11.u64 = static_cast<uint64_t>(64) - ctx.r30.u64;
59772: 	// ld r10,0(r31)
59773: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r31.u32 + 0);
59774: 	// lwz r9,8(r31)
59775: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
59776: 	// clrldi r8,r30,32
59777: 	ctx.r8.u64 = ctx.r30.u64 & 0xFFFFFFFF;
59778: 	// clrldi r7,r11,32
59779: 	ctx.r7.u64 = ctx.r11.u64 & 0xFFFFFFFF;
59780: 	// subf. r6,r30,r9
59781: 	ctx.r6.u64 = ctx.r9.u64 - ctx.r30.u64;
59782: 	ctx.cr0.compare<int32_t>(ctx.r6.s32, 0, ctx.xer);
59783: 	// srd r5,r10,r7
59784: 	ctx.r5.u64 = ctx.r7.u8 & 0x40 ? 0 : (ctx.r10.u64 >> (ctx.r7.u8 & 0x7F));
59785: 	// rotlwi r11,r5,0
59786: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r5.u32, 0);
59787: 	// stw r6,8(r31)
59788: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r6.u32);
59789: 	// sld r4,r10,r8
59790: 	ctx.r4.u64 = ctx.r8.u8 & 0x40 ? 0 : (ctx.r10.u64 << (ctx.r8.u8 & 0x7F));
59791: 	// add r30,r11,r29
59792: 	ctx.r30.u64 = ctx.r11.u64 + ctx.r29.u64;
59793: 	// std r4,0(r31)
59794: 	REX_STORE_U64(ctx.r31.u32 + 0, ctx.r4.u64);
59795: 	// bge 0x82727f54
59796: 	if (!ctx.cr0.lt) goto loc_82727F54;
59797: 	// mr r3,r31
59798: 	ctx.r3.u64 = ctx.r31.u64;
59799: 	// bl 0x826e4ff0
59800: 	ctx.lr = 0x82727F54;
59801: 	sub_826E4FF0(ctx, base);
59802: loc_82727F54:
59803: 	// extsb r10,r30
59804: 	ctx.r10.s64 = ctx.r30.s8;
59805: loc_82727F58:
59806: 	// lwz r11,20(r31)
59807: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 20);
59808: 	// cmpwi cr6,r11,0
59809: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
59810: 	// bne cr6,0x827278b0
59811: 	if (!ctx.cr6.eq) goto loc_827278B0;
59812: 	// lwz r11,0(r15)
59813: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r15.u32 + 0);
59814: 	// add r11,r11,r27
59815: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r27.u64;
59816: 	// stw r11,0(r15)
59817: 	REX_STORE_U32(ctx.r15.u32 + 0, ctx.r11.u32);
59818: 	// cmpwi cr6,r11,64
59819: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 64, ctx.xer);
59820: 	// bge cr6,0x827278b0
59821: 	if (!ctx.cr6.lt) goto loc_827278B0;
59822: 	// addi r9,r18,486
59823: 	ctx.r9.s64 = ctx.r18.s64 + 486;
59824: 	// lbzx r11,r11,r19
59825: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r11.u32 + ctx.r19.u32);
59826: 	// rlwinm r9,r9,2,0,29
59827: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 2) & 0xFFFFFFFC;
59828: 	// srawi r8,r11,3
59829: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x7) != 0);
59830: 	ctx.r8.s64 = ctx.r11.s32 >> 3;
59831: 	// cmpwi cr6,r11,8
59832: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 8, ctx.xer);
59833: 	// lwzx r7,r9,r22
59834: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r22.u32);
59835: 	// or r6,r7,r8
59836: 	ctx.r6.u64 = ctx.r7.u64 | ctx.r8.u64;
59837: 	// or r5,r6,r11
59838: 	ctx.r5.u64 = ctx.r6.u64 | ctx.r11.u64;
59839: 	// stwx r5,r9,r22
59840: 	REX_STORE_U32(ctx.r9.u32 + ctx.r22.u32, ctx.r5.u32);
59841: 	// blt cr6,0x82727fb0
59842: 	if (ctx.cr6.lt) goto loc_82727FB0;
59843: 	// clrlwi r9,r11,29
59844: 	ctx.r9.u64 = ctx.r11.u32 & 0x7;
59845: 	// cmpwi cr6,r9,0
59846: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
59847: 	// bne cr6,0x82727fc4
59848: 	if (!ctx.cr6.eq) goto loc_82727FC4;
59849: 	// addi r11,r8,8
59850: 	ctx.r11.s64 = ctx.r8.s64 + 8;
59851: loc_82727FB0:
59852: 	// rlwinm r11,r11,1,0,30
59853: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 1) & 0xFFFFFFFE;
59854: 	// lhzx r9,r11,r20
59855: 	ctx.r9.u64 = REX_LOAD_U16(ctx.r11.u32 + ctx.r20.u32);
59856: 	// add r8,r9,r10
59857: 	ctx.r8.u64 = ctx.r9.u64 + ctx.r10.u64;
59858: 	// sthx r8,r11,r20
59859: 	REX_STORE_U16(ctx.r11.u32 + ctx.r20.u32, ctx.r8.u16);
59860: 	// b 0x82727ff4
59861: 	goto loc_82727FF4;
59862: loc_82727FC4:
59863: 	// lwz r9,1760(r22)
59864: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r22.u32 + 1760);
59865: 	// cmpwi cr6,r10,0
59866: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
59867: 	// ble cr6,0x82727fe4
59868: 	if (!ctx.cr6.gt) goto loc_82727FE4;
59869: 	// mullw r10,r10,r17
59870: 	ctx.r10.s64 = int64_t(ctx.r10.s32) * int64_t(ctx.r17.s32);
59871: 	// rlwinm r8,r11,2,0,29
59872: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
59873: 	// add r7,r10,r16
59874: 	ctx.r7.u64 = ctx.r10.u64 + ctx.r16.u64;
59875: 	// stwx r7,r9,r8
59876: 	REX_STORE_U32(ctx.r9.u32 + ctx.r8.u32, ctx.r7.u32);
59877: 	// b 0x82727ff4
59878: 	goto loc_82727FF4;
59879: loc_82727FE4:
59880: 	// mullw r8,r10,r17
59881: 	ctx.r8.s64 = int64_t(ctx.r10.s32) * int64_t(ctx.r17.s32);
59882: 	// rlwinm r7,r11,2,0,29
59883: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
59884: 	// subf r6,r16,r8
59885: 	ctx.r6.u64 = ctx.r8.u64 - ctx.r16.u64;
59886: 	// stwx r6,r9,r7
59887: 	REX_STORE_U32(ctx.r9.u32 + ctx.r7.u32, ctx.r6.u32);
59888: loc_82727FF4:
59889: 	// lwz r11,0(r15)
59890: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r15.u32 + 0);
59891: 	// mr r3,r21
59892: 	ctx.r3.u64 = ctx.r21.u64;
59893: 	// addi r11,r11,1
59894: 	ctx.r11.s64 = ctx.r11.s64 + 1;
59895: 	// stw r11,0(r15)
59896: 	REX_STORE_U32(ctx.r15.u32 + 0, ctx.r11.u32);
59897: 	// addi r1,r1,224
59898: 	ctx.r1.s64 = ctx.r1.s64 + 224;
59899: 	// b 0x827566d4
59900: 	__restgprlr_15(ctx, base);
59901: 	return;
59902: }

--- sub_8222DD18 harmonyrecomp_recomp.0.cpp:34200-34376, heuristic score 80 ---
34200: DEFINE_REX_FUNC(sub_8222DD18) {
34201: 	REX_FUNC_PROLOGUE();
34202: 	PPCRegister temp{};
34203: 	uint32_t ea{};
34204: 	// mflr r12
34205: 	ctx.r12.u64 = ctx.lr;
34206: 	// bl 0x827566bc
34207: 	ctx.lr = 0x8222DD20;
34208: 	__savegprlr_29(ctx, base);
34209: 	// stwu r1,-128(r1)
34210: 	ea = -128 + ctx.r1.u32;
34211: 	REX_STORE_U32(ea, ctx.r1.u32);
34212: 	ctx.r1.u32 = ea;
34213: 	// lis r11,-32226
34214: 	ctx.r11.s64 = -2111963136;
34215: 	// mr r30,r4
34216: 	ctx.r30.u64 = ctx.r4.u64;
34217: 	// addi r4,r11,2940
34218: 	ctx.r4.s64 = ctx.r11.s64 + 2940;
34219: 	// mr r31,r3
34220: 	ctx.r31.u64 = ctx.r3.u64;
34221: 	// bl 0x82233840
34222: 	ctx.lr = 0x8222DD38;
34223: 	sub_82233840(ctx, base);
34224: 	// lis r11,-32226
34225: 	ctx.r11.s64 = -2111963136;
34226: 	// mr r3,r31
34227: 	ctx.r3.u64 = ctx.r31.u64;
34228: 	// addi r11,r11,2248
34229: 	ctx.r11.s64 = ctx.r11.s64 + 2248;
34230: 	// stw r11,0(r31)
34231: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
34232: 	// bl 0x82233740
34233: 	ctx.lr = 0x8222DD4C;
34234: 	sub_82233740(ctx, base);
34235: 	// lis r11,-32240
34236: 	ctx.r11.s64 = -2112880640;
34237: 	// lis r10,-32226
34238: 	ctx.r10.s64 = -2111963136;
34239: 	// addi r29,r11,12252
34240: 	ctx.r29.s64 = ctx.r11.s64 + 12252;
34241: 	// addi r11,r10,2248
34242: 	ctx.r11.s64 = ctx.r10.s64 + 2248;
34243: 	// li r10,1
34244: 	ctx.r10.s64 = 1;
34245: 	// stw r11,0(r31)
34246: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
34247: 	// lwz r9,28(r30)
34248: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
34249: 	// lfs f0,232(r29)
34250: 	ctx.fpscr.disableFlushMode();
34251: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 232);
34252: 	ctx.f0.f64 = double(temp.f32);
34253: 	// stw r9,140(r31)
34254: 	REX_STORE_U32(ctx.r31.u32 + 140, ctx.r9.u32);
34255: 	// lwz r11,60(r31)
34256: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
34257: 	// stb r10,104(r31)
34258: 	REX_STORE_U8(ctx.r31.u32 + 104, ctx.r10.u8);
34259: 	// cmplwi cr6,r11,0
34260: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
34261: 	// beq cr6,0x8222dda4
34262: 	if (ctx.cr6.eq) goto loc_8222DDA4;
34263: 	// li r8,0
34264: 	ctx.r8.s64 = 0;
34265: 	// stfs f0,108(r11)
34266: 	temp.f32 = float(ctx.f0.f64);
34267: 	REX_STORE_U32(ctx.r11.u32 + 108, temp.u32);
34268: 	// li r9,-1
34269: 	ctx.r9.s64 = -1;
34270: 	// stfs f0,104(r11)
34271: 	temp.f32 = float(ctx.f0.f64);
34272: 	REX_STORE_U32(ctx.r11.u32 + 104, temp.u32);
34273: 	// stb r10,28(r11)
34274: 	REX_STORE_U8(ctx.r11.u32 + 28, ctx.r10.u8);
34275: 	// stw r8,88(r11)
34276: 	REX_STORE_U32(ctx.r11.u32 + 88, ctx.r8.u32);
34277: 	// sth r9,86(r11)
34278: 	REX_STORE_U16(ctx.r11.u32 + 86, ctx.r9.u16);
34279: 	// stw r9,100(r11)
34280: 	REX_STORE_U32(ctx.r11.u32 + 100, ctx.r9.u32);
34281: 	// stw r8,20(r11)
34282: 	REX_STORE_U32(ctx.r11.u32 + 20, ctx.r8.u32);
34283: loc_8222DDA4:
34284: 	// li r10,33
34285: 	ctx.r10.s64 = 33;
34286: 	// stfs f0,80(r1)
34287: 	ctx.fpscr.disableFlushMode();
34288: 	temp.f32 = float(ctx.f0.f64);
34289: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
34290: 	// lwz r11,60(r31)
34291: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
34292: 	// sth r10,102(r31)
34293: 	REX_STORE_U16(ctx.r31.u32 + 102, ctx.r10.u16);
34294: 	// lwz r10,0(r30)
34295: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
34296: 	// cmplwi cr6,r11,0
34297: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
34298: 	// stw r10,16(r31)
34299: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r10.u32);
34300: 	// lwz r10,4(r30)
34301: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
34302: 	// stw r10,20(r31)
34303: 	REX_STORE_U32(ctx.r31.u32 + 20, ctx.r10.u32);
34304: 	// lfs f0,24(r30)
34305: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 24);
34306: 	ctx.f0.f64 = double(temp.f32);
34307: 	// fneg f0,f0
34308: 	ctx.f0.u64 = ctx.f0.u64 ^ 0x8000000000000000;
34309: 	// stfs f0,84(r1)
34310: 	temp.f32 = float(ctx.f0.f64);
34311: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
34312: 	// ld r10,80(r1)
34313: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
34314: 	// std r10,24(r31)
34315: 	REX_STORE_U64(ctx.r31.u32 + 24, ctx.r10.u64);
34316: 	// lfs f0,12(r30)
34317: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 12);
34318: 	ctx.f0.f64 = double(temp.f32);
34319: 	// stfs f0,76(r31)
34320: 	temp.f32 = float(ctx.f0.f64);
34321: 	REX_STORE_U32(ctx.r31.u32 + 76, temp.u32);
34322: 	// stfs f0,72(r31)
34323: 	temp.f32 = float(ctx.f0.f64);
34324: 	REX_STORE_U32(ctx.r31.u32 + 72, temp.u32);
34325: 	// beq cr6,0x8222ddf4
34326: 	if (ctx.cr6.eq) goto loc_8222DDF4;
34327: 	// stfs f0,40(r11)
34328: 	temp.f32 = float(ctx.f0.f64);
34329: 	REX_STORE_U32(ctx.r11.u32 + 40, temp.u32);
34330: 	// stfs f0,44(r11)
34331: 	temp.f32 = float(ctx.f0.f64);
34332: 	REX_STORE_U32(ctx.r11.u32 + 44, temp.u32);
34333: loc_8222DDF4:
34334: 	// lwz r11,20(r30)
34335: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 20);
34336: 	// li r6,0
34337: 	ctx.r6.s64 = 0;
34338: 	// li r4,5
34339: 	ctx.r4.s64 = 5;
34340: 	// mr r3,r31
34341: 	ctx.r3.u64 = ctx.r31.u64;
34342: 	// stw r11,84(r31)
34343: 	REX_STORE_U32(ctx.r31.u32 + 84, ctx.r11.u32);
34344: 	// lfs f1,8(r30)
34345: 	ctx.fpscr.disableFlushMode();
34346: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 8);
34347: 	ctx.f1.f64 = double(temp.f32);
34348: 	// bl 0x822338e0
34349: 	ctx.lr = 0x8222DE10;
34350: 	sub_822338E0(ctx, base);
34351: 	// lfs f13,16(r30)
34352: 	ctx.fpscr.disableFlushMode();
34353: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 16);
34354: 	ctx.f13.f64 = double(temp.f32);
34355: 	// mr r3,r31
34356: 	ctx.r3.u64 = ctx.r31.u64;
34357: 	// lfs f12,12(r30)
34358: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 12);
34359: 	ctx.f12.f64 = double(temp.f32);
34360: 	// lfs f0,0(r29)
34361: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 0);
34362: 	ctx.f0.f64 = double(temp.f32);
34363: 	// fdivs f13,f13,f12
34364: 	ctx.f13.f64 = double(float(ctx.f13.f64 / ctx.f12.f64));
34365: 	// stfs f0,112(r31)
34366: 	temp.f32 = float(ctx.f0.f64);
34367: 	REX_STORE_U32(ctx.r31.u32 + 112, temp.u32);
34368: 	// stfs f13,116(r31)
34369: 	temp.f32 = float(ctx.f13.f64);
34370: 	REX_STORE_U32(ctx.r31.u32 + 116, temp.u32);
34371: 	// addi r1,r1,128
34372: 	ctx.r1.s64 = ctx.r1.s64 + 128;
34373: 	// b 0x8275670c
34374: 	__restgprlr_29(ctx, base);
34375: 	return;
34376: }

--- sub_8222DF60 harmonyrecomp_recomp.0.cpp:34549-34736, heuristic score 80 ---
34549: DEFINE_REX_FUNC(sub_8222DF60) {
34550: 	REX_FUNC_PROLOGUE();
34551: 	PPCRegister temp{};
34552: 	uint32_t ea{};
34553: 	// mflr r12
34554: 	ctx.r12.u64 = ctx.lr;
34555: 	// bl 0x827566bc
34556: 	ctx.lr = 0x8222DF68;
34557: 	__savegprlr_29(ctx, base);
34558: 	// stwu r1,-128(r1)
34559: 	ea = -128 + ctx.r1.u32;
34560: 	REX_STORE_U32(ea, ctx.r1.u32);
34561: 	ctx.r1.u32 = ea;
34562: 	// lis r11,-32226
34563: 	ctx.r11.s64 = -2111963136;
34564: 	// mr r30,r4
34565: 	ctx.r30.u64 = ctx.r4.u64;
34566: 	// addi r4,r11,2940
34567: 	ctx.r4.s64 = ctx.r11.s64 + 2940;
34568: 	// mr r31,r3
34569: 	ctx.r31.u64 = ctx.r3.u64;
34570: 	// bl 0x82233840
34571: 	ctx.lr = 0x8222DF80;
34572: 	sub_82233840(ctx, base);
34573: 	// lis r11,-32226
34574: 	ctx.r11.s64 = -2111963136;
34575: 	// mr r3,r31
34576: 	ctx.r3.u64 = ctx.r31.u64;
34577: 	// addi r11,r11,2248
34578: 	ctx.r11.s64 = ctx.r11.s64 + 2248;
34579: 	// stw r11,0(r31)
34580: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
34581: 	// bl 0x82233740
34582: 	ctx.lr = 0x8222DF94;
34583: 	sub_82233740(ctx, base);
34584: 	// lis r11,-32240
34585: 	ctx.r11.s64 = -2112880640;
34586: 	// lis r9,-32226
34587: 	ctx.r9.s64 = -2111963136;
34588: 	// addi r29,r11,12252
34589: 	ctx.r29.s64 = ctx.r11.s64 + 12252;
34590: 	// addi r11,r9,2248
34591: 	ctx.r11.s64 = ctx.r9.s64 + 2248;
34592: 	// li r10,0
34593: 	ctx.r10.s64 = 0;
34594: 	// stw r11,0(r31)
34595: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
34596: 	// stb r10,104(r31)
34597: 	REX_STORE_U8(ctx.r31.u32 + 104, ctx.r10.u8);
34598: 	// lfs f11,232(r29)
34599: 	ctx.fpscr.disableFlushMode();
34600: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 232);
34601: 	ctx.f11.f64 = double(temp.f32);
34602: 	// lwz r11,60(r31)
34603: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
34604: 	// cmplwi cr6,r11,0
34605: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
34606: 	// beq cr6,0x8222dfe0
34607: 	if (ctx.cr6.eq) goto loc_8222DFE0;
34608: 	// li r9,-1
34609: 	ctx.r9.s64 = -1;
34610: 	// stfs f11,108(r11)
34611: 	temp.f32 = float(ctx.f11.f64);
34612: 	REX_STORE_U32(ctx.r11.u32 + 108, temp.u32);
34613: 	// stfs f11,104(r11)
34614: 	temp.f32 = float(ctx.f11.f64);
34615: 	REX_STORE_U32(ctx.r11.u32 + 104, temp.u32);
34616: 	// stb r10,28(r11)
34617: 	REX_STORE_U8(ctx.r11.u32 + 28, ctx.r10.u8);
34618: 	// stw r10,88(r11)
34619: 	REX_STORE_U32(ctx.r11.u32 + 88, ctx.r10.u32);
34620: 	// sth r9,86(r11)
34621: 	REX_STORE_U16(ctx.r11.u32 + 86, ctx.r9.u16);
34622: 	// stw r9,100(r11)
34623: 	REX_STORE_U32(ctx.r11.u32 + 100, ctx.r9.u32);
34624: 	// stw r10,20(r11)
34625: 	REX_STORE_U32(ctx.r11.u32 + 20, ctx.r10.u32);
34626: loc_8222DFE0:
34627: 	// li r10,33
34628: 	ctx.r10.s64 = 33;
34629: 	// stfs f11,80(r1)
34630: 	ctx.fpscr.disableFlushMode();
34631: 	temp.f32 = float(ctx.f11.f64);
34632: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
34633: 	// lwz r11,60(r31)
34634: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
34635: 	// sth r10,102(r31)
34636: 	REX_STORE_U16(ctx.r31.u32 + 102, ctx.r10.u16);
34637: 	// lwz r10,0(r30)
34638: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
34639: 	// cmplwi cr6,r11,0
34640: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
34641: 	// stw r10,16(r31)
34642: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r10.u32);
34643: 	// lwz r10,4(r30)
34644: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
34645: 	// stw r10,20(r31)
34646: 	REX_STORE_U32(ctx.r31.u32 + 20, ctx.r10.u32);
34647: 	// lwz r10,8(r30)
34648: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
34649: 	// stw r10,24(r31)
34650: 	REX_STORE_U32(ctx.r31.u32 + 24, ctx.r10.u32);
34651: 	// lwz r10,12(r30)
34652: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 12);
34653: 	// stw r10,28(r31)
34654: 	REX_STORE_U32(ctx.r31.u32 + 28, ctx.r10.u32);
34655: 	// lfs f0,16(r30)
34656: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 16);
34657: 	ctx.f0.f64 = double(temp.f32);
34658: 	// stfs f0,84(r1)
34659: 	temp.f32 = float(ctx.f0.f64);
34660: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
34661: 	// ld r10,80(r1)
34662: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
34663: 	// std r10,32(r31)
34664: 	REX_STORE_U64(ctx.r31.u32 + 32, ctx.r10.u64);
34665: 	// lfs f0,20(r30)
34666: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 20);
34667: 	ctx.f0.f64 = double(temp.f32);
34668: 	// stfs f0,76(r31)
34669: 	temp.f32 = float(ctx.f0.f64);
34670: 	REX_STORE_U32(ctx.r31.u32 + 76, temp.u32);
34671: 	// stfs f0,72(r31)
34672: 	temp.f32 = float(ctx.f0.f64);
34673: 	REX_STORE_U32(ctx.r31.u32 + 72, temp.u32);
34674: 	// beq cr6,0x8222e03c
34675: 	if (ctx.cr6.eq) goto loc_8222E03C;
34676: 	// stfs f0,40(r11)
34677: 	temp.f32 = float(ctx.f0.f64);
34678: 	REX_STORE_U32(ctx.r11.u32 + 40, temp.u32);
34679: 	// stfs f0,44(r11)
34680: 	temp.f32 = float(ctx.f0.f64);
34681: 	REX_STORE_U32(ctx.r11.u32 + 44, temp.u32);
34682: loc_8222E03C:
34683: 	// li r11,-1
34684: 	ctx.r11.s64 = -1;
34685: 	// lfs f1,236(r29)
34686: 	ctx.fpscr.disableFlushMode();
34687: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 236);
34688: 	ctx.f1.f64 = double(temp.f32);
34689: 	// li r6,1
34690: 	ctx.r6.s64 = 1;
34691: 	// stw r11,84(r31)
34692: 	REX_STORE_U32(ctx.r31.u32 + 84, ctx.r11.u32);
34693: 	// li r4,13
34694: 	ctx.r4.s64 = 13;
34695: 	// mr r3,r31
34696: 	ctx.r3.u64 = ctx.r31.u64;
34697: 	// bl 0x822338e0
34698: 	ctx.lr = 0x8222E058;
34699: 	sub_822338E0(ctx, base);
34700: 	// lfs f13,24(r30)
34701: 	ctx.fpscr.disableFlushMode();
34702: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 24);
34703: 	ctx.f13.f64 = double(temp.f32);
34704: 	// lfs f12,20(r30)
34705: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 20);
34706: 	ctx.f12.f64 = double(temp.f32);
34707: 	// addi r11,r31,108
34708: 	ctx.r11.s64 = ctx.r31.s64 + 108;
34709: 	// lfs f0,0(r29)
34710: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 0);
34711: 	ctx.f0.f64 = double(temp.f32);
34712: 	// fdivs f13,f13,f12
34713: 	ctx.f13.f64 = double(float(ctx.f13.f64 / ctx.f12.f64));
34714: 	// stfs f0,112(r31)
34715: 	temp.f32 = float(ctx.f0.f64);
34716: 	REX_STORE_U32(ctx.r31.u32 + 112, temp.u32);
34717: 	// mr r3,r31
34718: 	ctx.r3.u64 = ctx.r31.u64;
34719: 	// stfs f13,116(r31)
34720: 	temp.f32 = float(ctx.f13.f64);
34721: 	REX_STORE_U32(ctx.r31.u32 + 116, temp.u32);
34722: 	// lfs f0,28(r30)
34723: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 28);
34724: 	ctx.f0.f64 = double(temp.f32);
34725: 	// stfs f11,120(r31)
34726: 	temp.f32 = float(ctx.f11.f64);
34727: 	REX_STORE_U32(ctx.r31.u32 + 120, temp.u32);
34728: 	// stfs f0,124(r31)
34729: 	temp.f32 = float(ctx.f0.f64);
34730: 	REX_STORE_U32(ctx.r31.u32 + 124, temp.u32);
34731: 	// addi r1,r1,128
34732: 	ctx.r1.s64 = ctx.r1.s64 + 128;
34733: 	// b 0x8275670c
34734: 	__restgprlr_29(ctx, base);
34735: 	return;
34736: }

--- sub_8222E358 harmonyrecomp_recomp.0.cpp:35156-35372, heuristic score 80 ---
35156: DEFINE_REX_FUNC(sub_8222E358) {
35157: 	REX_FUNC_PROLOGUE();
35158: 	PPCRegister temp{};
35159: 	uint32_t ea{};
35160: 	// mflr r12
35161: 	ctx.r12.u64 = ctx.lr;
35162: 	// bl 0x827566bc
35163: 	ctx.lr = 0x8222E360;
35164: 	__savegprlr_29(ctx, base);
35165: 	// stwu r1,-176(r1)
35166: 	ea = -176 + ctx.r1.u32;
35167: 	REX_STORE_U32(ea, ctx.r1.u32);
35168: 	ctx.r1.u32 = ea;
35169: 	// lis r11,-32226
35170: 	ctx.r11.s64 = -2111963136;
35171: 	// lis r10,-32226
35172: 	ctx.r10.s64 = -2111963136;
35173: 	// addi r11,r11,-2512
35174: 	ctx.r11.s64 = ctx.r11.s64 + -2512;
35175: 	// mr r30,r4
35176: 	ctx.r30.u64 = ctx.r4.u64;
35177: 	// addi r4,r10,2940
35178: 	ctx.r4.s64 = ctx.r10.s64 + 2940;
35179: 	// mr r31,r3
35180: 	ctx.r31.u64 = ctx.r3.u64;
35181: 	// lfs f1,244(r11)
35182: 	ctx.fpscr.disableFlushMode();
35183: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 244);
35184: 	ctx.f1.f64 = double(temp.f32);
35185: 	// bl 0x822334a8
35186: 	ctx.lr = 0x8222E384;
35187: 	sub_822334A8(ctx, base);
35188: 	// lis r11,-32226
35189: 	ctx.r11.s64 = -2111963136;
35190: 	// li r29,0
35191: 	ctx.r29.s64 = 0;
35192: 	// addi r11,r11,2728
35193: 	ctx.r11.s64 = ctx.r11.s64 + 2728;
35194: 	// sth r29,96(r31)
35195: 	REX_STORE_U16(ctx.r31.u32 + 96, ctx.r29.u16);
35196: 	// mr r3,r31
35197: 	ctx.r3.u64 = ctx.r31.u64;
35198: 	// stw r11,0(r31)
35199: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
35200: 	// bl 0x82233740
35201: 	ctx.lr = 0x8222E3A0;
35202: 	sub_82233740(ctx, base);
35203: 	// li r10,5
35204: 	ctx.r10.s64 = 5;
35205: 	// li r9,6
35206: 	ctx.r9.s64 = 6;
35207: 	// lwz r11,60(r31)
35208: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
35209: 	// stw r10,80(r1)
35210: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r10.u32);
35211: 	// li r10,8
35212: 	ctx.r10.s64 = 8;
35213: 	// li r8,7
35214: 	ctx.r8.s64 = 7;
35215: 	// stw r9,84(r1)
35216: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r9.u32);
35217: 	// stw r10,92(r1)
35218: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r10.u32);
35219: 	// li r10,11
35220: 	ctx.r10.s64 = 11;
35221: 	// stw r8,88(r1)
35222: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r8.u32);
35223: 	// li r8,10
35224: 	ctx.r8.s64 = 10;
35225: 	// stw r10,104(r1)
35226: 	REX_STORE_U32(ctx.r1.u32 + 104, ctx.r10.u32);
35227: 	// li r10,102
35228: 	ctx.r10.s64 = 102;
35229: 	// stw r10,108(r1)
35230: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r10.u32);
35231: 	// li r10,105
35232: 	ctx.r10.s64 = 105;
35233: 	// li r9,9
35234: 	ctx.r9.s64 = 9;
35235: 	// stw r8,100(r1)
35236: 	REX_STORE_U32(ctx.r1.u32 + 100, ctx.r8.u32);
35237: 	// stw r10,120(r1)
35238: 	REX_STORE_U32(ctx.r1.u32 + 120, ctx.r10.u32);
35239: 	// lis r10,-32226
35240: 	ctx.r10.s64 = -2111963136;
35241: 	// li r8,103
35242: 	ctx.r8.s64 = 103;
35243: 	// stw r9,96(r1)
35244: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r9.u32);
35245: 	// addi r10,r10,2656
35246: 	ctx.r10.s64 = ctx.r10.s64 + 2656;
35247: 	// lfs f0,12(r30)
35248: 	ctx.fpscr.disableFlushMode();
35249: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 12);
35250: 	ctx.f0.f64 = double(temp.f32);
35251: 	// li r7,104
35252: 	ctx.r7.s64 = 104;
35253: 	// stw r8,112(r1)
35254: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r8.u32);
35255: 	// stw r10,0(r31)
35256: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r10.u32);
35257: 	// addi r9,r1,80
35258: 	ctx.r9.s64 = ctx.r1.s64 + 80;
35259: 	// stw r7,116(r1)
35260: 	REX_STORE_U32(ctx.r1.u32 + 116, ctx.r7.u32);
35261: 	// li r8,106
35262: 	ctx.r8.s64 = 106;
35263: 	// li r7,107
35264: 	ctx.r7.s64 = 107;
35265: 	// lfs f1,16(r30)
35266: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 16);
35267: 	ctx.f1.f64 = double(temp.f32);
35268: 	// stw r8,124(r1)
35269: 	REX_STORE_U32(ctx.r1.u32 + 124, ctx.r8.u32);
35270: 	// lfs f13,4(r30)
35271: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 4);
35272: 	ctx.f13.f64 = double(temp.f32);
35273: 	// stw r7,128(r1)
35274: 	REX_STORE_U32(ctx.r1.u32 + 128, ctx.r7.u32);
35275: 	// lfs f12,8(r30)
35276: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 8);
35277: 	ctx.f12.f64 = double(temp.f32);
35278: 	// lfs f11,20(r30)
35279: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 20);
35280: 	ctx.f11.f64 = double(temp.f32);
35281: 	// stb r29,120(r31)
35282: 	REX_STORE_U8(ctx.r31.u32 + 120, ctx.r29.u8);
35283: 	// lfs f10,24(r30)
35284: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 24);
35285: 	ctx.f10.f64 = double(temp.f32);
35286: 	// cmplwi cr6,r11,0
35287: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
35288: 	// lwz r10,0(r30)
35289: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
35290: 	// stfs f1,108(r31)
35291: 	temp.f32 = float(ctx.f1.f64);
35292: 	REX_STORE_U32(ctx.r31.u32 + 108, temp.u32);
35293: 	// stfs f0,76(r31)
35294: 	temp.f32 = float(ctx.f0.f64);
35295: 	REX_STORE_U32(ctx.r31.u32 + 76, temp.u32);
35296: 	// rlwinm r10,r10,2,0,29
35297: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
35298: 	// stfs f0,72(r31)
35299: 	temp.f32 = float(ctx.f0.f64);
35300: 	REX_STORE_U32(ctx.r31.u32 + 72, temp.u32);
35301: 	// stfs f13,100(r31)
35302: 	temp.f32 = float(ctx.f13.f64);
35303: 	REX_STORE_U32(ctx.r31.u32 + 100, temp.u32);
35304: 	// stfs f12,104(r31)
35305: 	temp.f32 = float(ctx.f12.f64);
35306: 	REX_STORE_U32(ctx.r31.u32 + 104, temp.u32);
35307: 	// stfs f11,112(r31)
35308: 	temp.f32 = float(ctx.f11.f64);
35309: 	REX_STORE_U32(ctx.r31.u32 + 112, temp.u32);
35310: 	// stfs f10,116(r31)
35311: 	temp.f32 = float(ctx.f10.f64);
35312: 	REX_STORE_U32(ctx.r31.u32 + 116, temp.u32);
35313: 	// lwzx r10,r10,r9
35314: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r9.u32);
35315: 	// sth r10,96(r31)
35316: 	REX_STORE_U16(ctx.r31.u32 + 96, ctx.r10.u16);
35317: 	// beq cr6,0x8222e474
35318: 	if (ctx.cr6.eq) goto loc_8222E474;
35319: 	// stfs f0,40(r11)
35320: 	temp.f32 = float(ctx.f0.f64);
35321: 	REX_STORE_U32(ctx.r11.u32 + 40, temp.u32);
35322: 	// stfs f0,44(r11)
35323: 	temp.f32 = float(ctx.f0.f64);
35324: 	REX_STORE_U32(ctx.r11.u32 + 44, temp.u32);
35325: loc_8222E474:
35326: 	// lwz r11,0(r31)
35327: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
35328: 	// mr r3,r31
35329: 	ctx.r3.u64 = ctx.r31.u64;
35330: 	// lwz r11,36(r11)
35331: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 36);
35332: 	// mtctr r11
35333: 	ctx.ctr.u64 = ctx.r11.u64;
35334: 	// bctrl 
35335: 	ctx.lr = 0x8222E488;
35336: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
35337: 	// lhz r11,28(r30)
35338: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 28);
35339: 	// lwz r10,60(r31)
35340: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
35341: 	// cmplwi cr6,r10,0
35342: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
35343: 	// sth r11,88(r31)
35344: 	REX_STORE_U16(ctx.r31.u32 + 88, ctx.r11.u16);
35345: 	// beq cr6,0x8222e4a0
35346: 	if (ctx.cr6.eq) goto loc_8222E4A0;
35347: 	// sth r11,84(r10)
35348: 	REX_STORE_U16(ctx.r10.u32 + 84, ctx.r11.u16);
35349: loc_8222E4A0:
35350: 	// lwz r11,60(r31)
35351: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
35352: 	// stb r29,91(r31)
35353: 	REX_STORE_U8(ctx.r31.u32 + 91, ctx.r29.u8);
35354: 	// cmplwi cr6,r11,0
35355: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
35356: 	// beq cr6,0x8222e4b4
35357: 	if (ctx.cr6.eq) goto loc_8222E4B4;
35358: 	// stb r29,140(r11)
35359: 	REX_STORE_U8(ctx.r11.u32 + 140, ctx.r29.u8);
35360: loc_8222E4B4:
35361: 	// li r11,255
35362: 	ctx.r11.s64 = 255;
35363: 	// mr r3,r31
35364: 	ctx.r3.u64 = ctx.r31.u64;
35365: 	// stb r11,87(r31)
35366: 	REX_STORE_U8(ctx.r31.u32 + 87, ctx.r11.u8);
35367: 	// addi r1,r1,176
35368: 	ctx.r1.s64 = ctx.r1.s64 + 176;
35369: 	// b 0x8275670c
35370: 	__restgprlr_29(ctx, base);
35371: 	return;
35372: }

--- sub_8225A858 harmonyrecomp_recomp.2.cpp:6275-6760, heuristic score 80 ---
6275: DEFINE_REX_FUNC(sub_8225A858) {
6276: 	REX_FUNC_PROLOGUE();
6277: 	PPCRegister temp{};
6278: 	uint32_t ea{};
6279: 	// mflr r12
6280: 	ctx.r12.u64 = ctx.lr;
6281: 	// bl 0x827566b0
6282: 	ctx.lr = 0x8225A860;
6283: 	__savegprlr_26(ctx, base);
6284: 	// stwu r1,-192(r1)
6285: 	ea = -192 + ctx.r1.u32;
6286: 	REX_STORE_U32(ea, ctx.r1.u32);
6287: 	ctx.r1.u32 = ea;
6288: 	// lbz r9,32(r4)
6289: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r4.u32 + 32);
6290: 	// mr r28,r3
6291: 	ctx.r28.u64 = ctx.r3.u64;
6292: 	// mr r30,r4
6293: 	ctx.r30.u64 = ctx.r4.u64;
6294: 	// cmplwi r9,0
6295: 	ctx.cr0.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
6296: 	// addis r26,r3,1
6297: 	ctx.r26.s64 = ctx.r3.s64 + 65536;
6298: 	// beq 0x8225a884
6299: 	if (ctx.cr0.eq) goto loc_8225A884;
6300: 	// addi r26,r26,-3088
6301: 	ctx.r26.s64 = ctx.r26.s64 + -3088;
6302: 	// b 0x8225a888
6303: 	goto loc_8225A888;
6304: loc_8225A884:
6305: 	// addi r26,r26,-3084
6306: 	ctx.r26.s64 = ctx.r26.s64 + -3084;
6307: loc_8225A888:
6308: 	// cmplwi cr6,r9,0
6309: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
6310: 	// addi r31,r28,31444
6311: 	ctx.r31.s64 = ctx.r28.s64 + 31444;
6312: 	// bne cr6,0x8225a89c
6313: 	if (!ctx.cr6.eq) goto loc_8225A89C;
6314: 	// addi r31,r28,596
6315: 	ctx.r31.s64 = ctx.r28.s64 + 596;
6316: 	// beq cr6,0x8225a8a8
6317: 	if (ctx.cr6.eq) goto loc_8225A8A8;
6318: loc_8225A89C:
6319: 	// lwz r11,268(r28)
6320: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 268);
6321: 	// lwz r10,264(r28)
6322: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 264);
6323: 	// b 0x8225a8b0
6324: 	goto loc_8225A8B0;
6325: loc_8225A8A8:
6326: 	// lwz r11,252(r28)
6327: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 252);
6328: 	// lwz r10,248(r28)
6329: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 248);
6330: loc_8225A8B0:
6331: 	// subf r11,r10,r11
6332: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
6333: 	// srawi r10,r11,2
6334: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
6335: 	ctx.r10.s64 = ctx.r11.s32 >> 2;
6336: 	// lwz r11,0(r26)
6337: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
6338: 	// cmplwi cr6,r11,8
6339: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 8, ctx.xer);
6340: 	// blt cr6,0x8225a8cc
6341: 	if (ctx.cr6.lt) goto loc_8225A8CC;
6342: loc_8225A8C4:
6343: 	// li r3,-1
6344: 	ctx.r3.s64 = -1;
6345: 	// b 0x8225ab74
6346: 	goto loc_8225AB74;
6347: loc_8225A8CC:
6348: 	// lwz r11,28(r30)
6349: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
6350: 	// cmplw cr6,r11,r10
6351: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
6352: 	// bge cr6,0x8225a8c4
6353: 	if (!ctx.cr6.lt) goto loc_8225A8C4;
6354: 	// cmplwi cr6,r9,0
6355: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
6356: 	// rlwinm r11,r11,2,0,29
6357: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
6358: 	// beq cr6,0x8225a8ec
6359: 	if (ctx.cr6.eq) goto loc_8225A8EC;
6360: 	// lwz r10,264(r28)
6361: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 264);
6362: 	// b 0x8225a8f0
6363: 	goto loc_8225A8F0;
6364: loc_8225A8EC:
6365: 	// lwz r10,248(r28)
6366: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 248);
6367: loc_8225A8F0:
6368: 	// lwzx r3,r11,r10
6369: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
6370: 	// lwz r11,0(r3)
6371: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6372: 	// lwz r11,168(r11)
6373: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
6374: 	// mtctr r11
6375: 	ctx.ctr.u64 = ctx.r11.u64;
6376: 	// bctrl 
6377: 	ctx.lr = 0x8225A904;
6378: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6379: 	// lwz r11,0(r30)
6380: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
6381: 	// cmplw cr6,r11,r3
6382: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r3.u32, ctx.xer);
6383: 	// bge cr6,0x8225a8c4
6384: 	if (!ctx.cr6.lt) goto loc_8225A8C4;
6385: 	// lwz r9,0(r26)
6386: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
6387: 	// li r10,0
6388: 	ctx.r10.s64 = 0;
6389: 	// mr r11,r31
6390: 	ctx.r11.u64 = ctx.r31.u64;
6391: loc_8225A91C:
6392: 	// lbz r8,0(r11)
6393: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
6394: 	// cmplwi r8,0
6395: 	ctx.cr0.compare<uint32_t>(ctx.r8.u32, 0, ctx.xer);
6396: 	// beq 0x8225a938
6397: 	if (ctx.cr0.eq) goto loc_8225A938;
6398: 	// lwz r8,4(r11)
6399: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
6400: 	// lwz r7,28(r30)
6401: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
6402: 	// cmplw cr6,r8,r7
6403: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, ctx.r7.u32, ctx.xer);
6404: 	// beq cr6,0x8225a94c
6405: 	if (ctx.cr6.eq) goto loc_8225A94C;
6406: loc_8225A938:
6407: 	// addi r10,r10,1
6408: 	ctx.r10.s64 = ctx.r10.s64 + 1;
6409: 	// addi r11,r11,3856
6410: 	ctx.r11.s64 = ctx.r11.s64 + 3856;
6411: 	// cmplwi cr6,r10,8
6412: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 8, ctx.xer);
6413: 	// blt cr6,0x8225a91c
6414: 	if (ctx.cr6.lt) goto loc_8225A91C;
6415: 	// b 0x8225a950
6416: 	goto loc_8225A950;
6417: loc_8225A94C:
6418: 	// mr r9,r10
6419: 	ctx.r9.u64 = ctx.r10.u64;
6420: loc_8225A950:
6421: 	// mulli r9,r9,3856
6422: 	ctx.r9.s64 = static_cast<int64_t>(ctx.r9.u64 * static_cast<uint64_t>(3856));
6423: 	// add r29,r9,r31
6424: 	ctx.r29.u64 = ctx.r9.u64 + ctx.r31.u64;
6425: 	// lwz r27,3852(r29)
6426: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r29.u32 + 3852);
6427: 	// cmplwi cr6,r27,64
6428: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 64, ctx.xer);
6429: 	// bge cr6,0x8225a8c4
6430: 	if (!ctx.cr6.lt) goto loc_8225A8C4;
6431: 	// lbz r11,0(r29)
6432: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r29.u32 + 0);
6433: 	// li r10,1
6434: 	ctx.r10.s64 = 1;
6435: 	// cmplwi r11,0
6436: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
6437: 	// bne 0x8225a994
6438: 	if (!ctx.cr0.eq) goto loc_8225A994;
6439: 	// stb r10,0(r29)
6440: 	REX_STORE_U8(ctx.r29.u32 + 0, ctx.r10.u8);
6441: 	// lwz r11,28(r30)
6442: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
6443: 	// stw r11,4(r29)
6444: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r11.u32);
6445: 	// lwz r11,4(r30)
6446: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
6447: 	// stw r11,8(r29)
6448: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r11.u32);
6449: 	// lwz r11,0(r26)
6450: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
6451: 	// addi r11,r11,1
6452: 	ctx.r11.s64 = ctx.r11.s64 + 1;
6453: 	// stw r11,0(r26)
6454: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r11.u32);
6455: loc_8225A994:
6456: 	// mulli r11,r27,60
6457: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r27.u64 * static_cast<uint64_t>(60));
6458: 	// add r11,r11,r9
6459: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r9.u64;
6460: 	// add r31,r11,r31
6461: 	ctx.r31.u64 = ctx.r11.u64 + ctx.r31.u64;
6462: 	// stb r10,12(r31)
6463: 	REX_STORE_U8(ctx.r31.u32 + 12, ctx.r10.u8);
6464: 	// lwz r11,0(r30)
6465: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
6466: 	// stw r11,16(r31)
6467: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r11.u32);
6468: 	// lfs f0,16(r30)
6469: 	ctx.fpscr.disableFlushMode();
6470: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 16);
6471: 	ctx.f0.f64 = double(temp.f32);
6472: 	// stfs f0,20(r31)
6473: 	temp.f32 = float(ctx.f0.f64);
6474: 	REX_STORE_U32(ctx.r31.u32 + 20, temp.u32);
6475: 	// lwz r10,28(r30)
6476: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
6477: 	// rlwinm r10,r10,2,0,29
6478: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
6479: 	// lwz r11,248(r28)
6480: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 248);
6481: 	// lwzx r3,r10,r11
6482: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
6483: 	// lwz r11,0(r3)
6484: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6485: 	// lwz r11,104(r11)
6486: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 104);
6487: 	// mtctr r11
6488: 	ctx.ctr.u64 = ctx.r11.u64;
6489: 	// bctrl 
6490: 	ctx.lr = 0x8225A9D4;
6491: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6492: 	// stfs f1,24(r31)
6493: 	ctx.fpscr.disableFlushMode();
6494: 	temp.f32 = float(ctx.f1.f64);
6495: 	REX_STORE_U32(ctx.r31.u32 + 24, temp.u32);
6496: 	// lbz r11,20(r30)
6497: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 20);
6498: 	// stb r11,28(r31)
6499: 	REX_STORE_U8(ctx.r31.u32 + 28, ctx.r11.u8);
6500: 	// addi r3,r1,80
6501: 	ctx.r3.s64 = ctx.r1.s64 + 80;
6502: 	// lfs f0,24(r30)
6503: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 24);
6504: 	ctx.f0.f64 = double(temp.f32);
6505: 	// stfs f0,32(r31)
6506: 	temp.f32 = float(ctx.f0.f64);
6507: 	REX_STORE_U32(ctx.r31.u32 + 32, temp.u32);
6508: 	// lfs f0,8(r30)
6509: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 8);
6510: 	ctx.f0.f64 = double(temp.f32);
6511: 	// stfs f0,44(r31)
6512: 	temp.f32 = float(ctx.f0.f64);
6513: 	REX_STORE_U32(ctx.r31.u32 + 44, temp.u32);
6514: 	// lfs f0,12(r30)
6515: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 12);
6516: 	ctx.f0.f64 = double(temp.f32);
6517: 	// stfs f0,48(r31)
6518: 	temp.f32 = float(ctx.f0.f64);
6519: 	REX_STORE_U32(ctx.r31.u32 + 48, temp.u32);
6520: 	// lwz r11,248(r28)
6521: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 248);
6522: 	// lwz r10,28(r30)
6523: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
6524: 	// rlwinm r10,r10,2,0,29
6525: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
6526: 	// lwzx r4,r10,r11
6527: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
6528: 	// lwz r11,0(r4)
6529: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 0);
6530: 	// lwz r11,72(r11)
6531: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 72);
6532: 	// mtctr r11
6533: 	ctx.ctr.u64 = ctx.r11.u64;
6534: 	// bctrl 
6535: 	ctx.lr = 0x8225AA1C;
6536: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6537: 	// mr r11,r3
6538: 	ctx.r11.u64 = ctx.r3.u64;
6539: 	// addi r3,r1,96
6540: 	ctx.r3.s64 = ctx.r1.s64 + 96;
6541: 	// addi r26,r31,36
6542: 	ctx.r26.s64 = ctx.r31.s64 + 36;
6543: 	// lwz r10,0(r11)
6544: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
6545: 	// stw r10,36(r31)
6546: 	REX_STORE_U32(ctx.r31.u32 + 36, ctx.r10.u32);
6547: 	// lwz r11,4(r11)
6548: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
6549: 	// stw r11,40(r31)
6550: 	REX_STORE_U32(ctx.r31.u32 + 40, ctx.r11.u32);
6551: 	// lwz r11,248(r28)
6552: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 248);
6553: 	// lwz r6,4(r30)
6554: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
6555: 	// lwz r5,0(r30)
6556: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
6557: 	// lwz r10,28(r30)
6558: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
6559: 	// rlwinm r10,r10,2,0,29
6560: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
6561: 	// lwzx r4,r10,r11
6562: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
6563: 	// lwz r11,0(r4)
6564: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 0);
6565: 	// lwz r11,156(r11)
6566: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
6567: 	// mtctr r11
6568: 	ctx.ctr.u64 = ctx.r11.u64;
6569: 	// bctrl 
6570: 	ctx.lr = 0x8225AA60;
6571: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6572: 	// mr r11,r3
6573: 	ctx.r11.u64 = ctx.r3.u64;
6574: 	// lfs f0,24(r31)
6575: 	ctx.fpscr.disableFlushMode();
6576: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 24);
6577: 	ctx.f0.f64 = double(temp.f32);
6578: 	// li r10,255
6579: 	ctx.r10.s64 = 255;
6580: 	// fneg f0,f0
6581: 	ctx.f0.u64 = ctx.f0.u64 ^ 0x8000000000000000;
6582: 	// li r9,0
6583: 	ctx.r9.s64 = 0;
6584: 	// stfs f0,92(r1)
6585: 	temp.f32 = float(ctx.f0.f64);
6586: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
6587: 	// addi r8,r1,80
6588: 	ctx.r8.s64 = ctx.r1.s64 + 80;
6589: 	// stfs f0,88(r1)
6590: 	temp.f32 = float(ctx.f0.f64);
6591: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
6592: 	// addi r3,r1,112
6593: 	ctx.r3.s64 = ctx.r1.s64 + 112;
6594: 	// stfs f0,84(r1)
6595: 	temp.f32 = float(ctx.f0.f64);
6596: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
6597: 	// lwz r7,0(r11)
6598: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
6599: 	// stfs f0,80(r1)
6600: 	temp.f32 = float(ctx.f0.f64);
6601: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
6602: 	// addi r30,r31,52
6603: 	ctx.r30.s64 = ctx.r31.s64 + 52;
6604: 	// lvx128 v1,r0,r8
6605: 	ea = (ctx.r8.u32) & ~0xF;
6606: 	simde_mm_store_si128((simde__m128i*)ctx.v1.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
6607: 	// stw r7,52(r31)
6608: 	REX_STORE_U32(ctx.r31.u32 + 52, ctx.r7.u32);
6609: 	// lwz r11,4(r11)
6610: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
6611: 	// stw r11,56(r31)
6612: 	REX_STORE_U32(ctx.r31.u32 + 56, ctx.r11.u32);
6613: 	// stw r10,64(r31)
6614: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r10.u32);
6615: 	// stw r9,60(r31)
6616: 	REX_STORE_U32(ctx.r31.u32 + 60, ctx.r9.u32);
6617: 	// bl 0x8222ada8
6618: 	ctx.lr = 0x8225AAB0;
6619: 	sub_8222ADA8(ctx, base);
6620: 	// mr r5,r30
6621: 	ctx.r5.u64 = ctx.r30.u64;
6622: 	// addi r4,r1,112
6623: 	ctx.r4.s64 = ctx.r1.s64 + 112;
6624: 	// addi r3,r1,96
6625: 	ctx.r3.s64 = ctx.r1.s64 + 96;
6626: 	// bl 0x8236e4f8
6627: 	ctx.lr = 0x8225AAC0;
6628: 	sub_8236E4F8(ctx, base);
6629: 	// lfs f0,40(r31)
6630: 	ctx.fpscr.disableFlushMode();
6631: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 40);
6632: 	ctx.f0.f64 = double(temp.f32);
6633: 	// addi r9,r1,112
6634: 	ctx.r9.s64 = ctx.r1.s64 + 112;
6635: 	// lfs f13,4(r3)
6636: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + 4);
6637: 	ctx.f13.f64 = double(temp.f32);
6638: 	// addi r10,r1,80
6639: 	ctx.r10.s64 = ctx.r1.s64 + 80;
6640: 	// stfs f0,124(r1)
6641: 	temp.f32 = float(ctx.f0.f64);
6642: 	REX_STORE_U32(ctx.r1.u32 + 124, temp.u32);
6643: 	// mr r11,r3
6644: 	ctx.r11.u64 = ctx.r3.u64;
6645: 	// addi r7,r1,80
6646: 	ctx.r7.s64 = ctx.r1.s64 + 80;
6647: 	// stfs f13,84(r1)
6648: 	temp.f32 = float(ctx.f13.f64);
6649: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
6650: 	// addi r6,r1,112
6651: 	ctx.r6.s64 = ctx.r1.s64 + 112;
6652: 	// stfs f13,80(r1)
6653: 	temp.f32 = float(ctx.f13.f64);
6654: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
6655: 	// addi r8,r1,112
6656: 	ctx.r8.s64 = ctx.r1.s64 + 112;
6657: 	// stfs f13,92(r1)
6658: 	temp.f32 = float(ctx.f13.f64);
6659: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
6660: 	// addi r5,r1,112
6661: 	ctx.r5.s64 = ctx.r1.s64 + 112;
6662: 	// stfs f13,88(r1)
6663: 	temp.f32 = float(ctx.f13.f64);
6664: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
6665: 	// stfs f0,112(r1)
6666: 	temp.f32 = float(ctx.f0.f64);
6667: 	REX_STORE_U32(ctx.r1.u32 + 112, temp.u32);
6668: 	// mr r3,r27
6669: 	ctx.r3.u64 = ctx.r27.u64;
6670: 	// stfs f0,120(r1)
6671: 	temp.f32 = float(ctx.f0.f64);
6672: 	REX_STORE_U32(ctx.r1.u32 + 120, temp.u32);
6673: 	// stfs f0,116(r1)
6674: 	temp.f32 = float(ctx.f0.f64);
6675: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
6676: 	// lfs f12,0(r11)
6677: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 0);
6678: 	ctx.f12.f64 = double(temp.f32);
6679: 	// lfs f13,36(r31)
6680: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 36);
6681: 	ctx.f13.f64 = double(temp.f32);
6682: 	// lvx128 v63,r0,r10
6683: 	ea = (ctx.r10.u32) & ~0xF;
6684: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
6685: 	// lvx128 v62,r0,r9
6686: 	ea = (ctx.r9.u32) & ~0xF;
6687: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
6688: 	// vaddfp128 v63,v62,v63
6689: 	ctx.fpscr.enableFlushModeUnconditional();
6690: 	simde_mm_store_ps(ctx.v63.f32, simde_mm_add_ps(simde_mm_load_ps(ctx.v62.f32), simde_mm_load_ps(ctx.v63.f32)));
6691: 	// stvx128 v63,r0,r8
6692: 	ea = (ctx.r8.u32) & ~0xF;
6693: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
6694: 	// stfs f12,124(r1)
6695: 	ctx.fpscr.disableFlushModeUnconditional();
6696: 	temp.f32 = float(ctx.f12.f64);
6697: 	REX_STORE_U32(ctx.r1.u32 + 124, temp.u32);
6698: 	// stfs f12,120(r1)
6699: 	temp.f32 = float(ctx.f12.f64);
6700: 	REX_STORE_U32(ctx.r1.u32 + 120, temp.u32);
6701: 	// stfs f12,116(r1)
6702: 	temp.f32 = float(ctx.f12.f64);
6703: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
6704: 	// stfs f13,84(r1)
6705: 	temp.f32 = float(ctx.f13.f64);
6706: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
6707: 	// stfs f13,80(r1)
6708: 	temp.f32 = float(ctx.f13.f64);
6709: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
6710: 	// stfs f13,88(r1)
6711: 	temp.f32 = float(ctx.f13.f64);
6712: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
6713: 	// stfs f13,92(r1)
6714: 	temp.f32 = float(ctx.f13.f64);
6715: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
6716: 	// lvx128 v62,r0,r7
6717: 	ea = (ctx.r7.u32) & ~0xF;
6718: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
6719: 	// lfs f0,112(r1)
6720: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 112);
6721: 	ctx.f0.f64 = double(temp.f32);
6722: 	// stfs f12,112(r1)
6723: 	temp.f32 = float(ctx.f12.f64);
6724: 	REX_STORE_U32(ctx.r1.u32 + 112, temp.u32);
6725: 	// lvx128 v63,r0,r6
6726: 	ea = (ctx.r6.u32) & ~0xF;
6727: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
6728: 	// stfs f0,84(r1)
6729: 	temp.f32 = float(ctx.f0.f64);
6730: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
6731: 	// vaddfp128 v63,v62,v63
6732: 	ctx.fpscr.enableFlushModeUnconditional();
6733: 	simde_mm_store_ps(ctx.v63.f32, simde_mm_add_ps(simde_mm_load_ps(ctx.v62.f32), simde_mm_load_ps(ctx.v63.f32)));
6734: 	// stvx128 v63,r0,r5
6735: 	ea = (ctx.r5.u32) & ~0xF;
6736: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
6737: 	// lfs f13,112(r1)
6738: 	ctx.fpscr.disableFlushModeUnconditional();
6739: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 112);
6740: 	ctx.f13.f64 = double(temp.f32);
6741: 	// stfs f13,80(r1)
6742: 	temp.f32 = float(ctx.f13.f64);
6743: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
6744: 	// ld r11,80(r1)
6745: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
6746: 	// std r11,36(r31)
6747: 	REX_STORE_U64(ctx.r31.u32 + 36, ctx.r11.u64);
6748: 	// lwz r11,3852(r29)
6749: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 3852);
6750: 	// addi r11,r11,1
6751: 	ctx.r11.s64 = ctx.r11.s64 + 1;
6752: 	// stw r11,3852(r29)
6753: 	REX_STORE_U32(ctx.r29.u32 + 3852, ctx.r11.u32);
6754: loc_8225AB74:
6755: 	// addi r1,r1,192
6756: 	ctx.r1.s64 = ctx.r1.s64 + 192;
6757: 	// b 0x82756700
6758: 	__restgprlr_26(ctx, base);
6759: 	return;
6760: }

--- sub_822707E0 harmonyrecomp_recomp.2.cpp:60949-61156, heuristic score 80 ---
60949: DEFINE_REX_FUNC(sub_822707E0) {
60950: 	REX_FUNC_PROLOGUE();
60951: 	PPCRegister temp{};
60952: 	uint32_t ea{};
60953: 	// mflr r12
60954: 	ctx.r12.u64 = ctx.lr;
60955: 	// bl 0x827566a4
60956: 	ctx.lr = 0x822707E8;
60957: 	__savegprlr_23(ctx, base);
60958: 	// stwu r1,-176(r1)
60959: 	ea = -176 + ctx.r1.u32;
60960: 	REX_STORE_U32(ea, ctx.r1.u32);
60961: 	ctx.r1.u32 = ea;
60962: 	// mr r30,r4
60963: 	ctx.r30.u64 = ctx.r4.u64;
60964: 	// mr r31,r6
60965: 	ctx.r31.u64 = ctx.r6.u64;
60966: 	// cmplwi cr6,r6,0
60967: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 0, ctx.xer);
60968: 	// beq cr6,0x8227094c
60969: 	if (ctx.cr6.eq) goto loc_8227094C;
60970: 	// lbz r11,466(r6)
60971: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r6.u32 + 466);
60972: 	// cmplwi r11,0
60973: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
60974: 	// bne 0x8227094c
60975: 	if (!ctx.cr0.eq) goto loc_8227094C;
60976: 	// lhz r11,0(r4)
60977: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r4.u32 + 0);
60978: 	// lwz r29,4(r4)
60979: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r4.u32 + 4);
60980: 	// clrlwi r27,r11,24
60981: 	ctx.r27.u64 = ctx.r11.u32 & 0xFF;
60982: 	// bl 0x82440f20
60983: 	ctx.lr = 0x82270818;
60984: 	sub_82440F20(ctx, base);
60985: 	// lis r11,-32241
60986: 	ctx.r11.s64 = -2112946176;
60987: 	// lfs f0,20084(r11)
60988: 	ctx.fpscr.disableFlushMode();
60989: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 20084);
60990: 	ctx.f0.f64 = double(temp.f32);
60991: 	// fmuls f0,f1,f0
60992: 	ctx.f0.f64 = double(float(ctx.f1.f64 * ctx.f0.f64));
60993: 	// fctidz f0,f0
60994: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
60995: 	// stfd f0,80(r1)
60996: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
60997: 	// lwz r11,84(r1)
60998: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
60999: 	// cmplw cr6,r11,r29
61000: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r29.u32, ctx.xer);
61001: 	// subf r28,r29,r11
61002: 	ctx.r28.u64 = ctx.r11.u64 - ctx.r29.u64;
61003: 	// bgt cr6,0x82270840
61004: 	if (ctx.cr6.gt) goto loc_82270840;
61005: 	// subf r28,r11,r29
61006: 	ctx.r28.u64 = ctx.r29.u64 - ctx.r11.u64;
61007: loc_82270840:
61008: 	// clrlwi r11,r27,24
61009: 	ctx.r11.u64 = ctx.r27.u32 & 0xFF;
61010: 	// cmpwi cr6,r11,1
61011: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);
61012: 	// beq cr6,0x822708a4
61013: 	if (ctx.cr6.eq) goto loc_822708A4;
61014: 	// cmpwi cr6,r11,2
61015: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
61016: 	// bne cr6,0x8227094c
61017: 	if (!ctx.cr6.eq) goto loc_8227094C;
61018: 	// addis r29,r31,1
61019: 	ctx.r29.s64 = ctx.r31.s64 + 65536;
61020: 	// addi r29,r29,-3028
61021: 	ctx.r29.s64 = ctx.r29.s64 + -3028;
61022: 	// lbz r11,28(r29)
61023: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r29.u32 + 28);
61024: 	// cmplwi r11,0
61025: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61026: 	// beq 0x82270870
61027: 	if (ctx.cr0.eq) goto loc_82270870;
61028: 	// mr r3,r29
61029: 	ctx.r3.u64 = ctx.r29.u64;
61030: 	// bl 0x82872dfc
61031: 	ctx.lr = 0x82270870;
61032: 	__imp__RtlEnterCriticalSection(ctx, base);
61033: loc_82270870:
61034: 	// lis r11,0
61035: 	ctx.r11.s64 = 0;
61036: 	// lwz r10,20(r30)
61037: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 20);
61038: 	// lis r9,0
61039: 	ctx.r9.s64 = 0;
61040: 	// lis r8,0
61041: 	ctx.r8.s64 = 0;
61042: 	// ori r11,r11,62496
61043: 	ctx.r11.u64 = ctx.r11.u64 | 62496;
61044: 	// ori r9,r9,62504
61045: 	ctx.r9.u64 = ctx.r9.u64 | 62504;
61046: 	// ori r8,r8,62500
61047: 	ctx.r8.u64 = ctx.r8.u64 | 62500;
61048: 	// li r7,1
61049: 	ctx.r7.s64 = 1;
61050: 	// li r6,7
61051: 	ctx.r6.s64 = 7;
61052: 	// stbx r7,r31,r11
61053: 	REX_STORE_U8(ctx.r31.u32 + ctx.r11.u32, ctx.r7.u8);
61054: 	// stbx r6,r31,r9
61055: 	REX_STORE_U8(ctx.r31.u32 + ctx.r9.u32, ctx.r6.u8);
61056: 	// stwx r10,r31,r8
61057: 	REX_STORE_U32(ctx.r31.u32 + ctx.r8.u32, ctx.r10.u32);
61058: 	// b 0x82270938
61059: 	goto loc_82270938;
61060: loc_822708A4:
61061: 	// addis r29,r31,1
61062: 	ctx.r29.s64 = ctx.r31.s64 + 65536;
61063: 	// addi r29,r29,-3072
61064: 	ctx.r29.s64 = ctx.r29.s64 + -3072;
61065: 	// lbz r11,28(r29)
61066: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r29.u32 + 28);
61067: 	// cmplwi r11,0
61068: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61069: 	// beq 0x822708c0
61070: 	if (ctx.cr0.eq) goto loc_822708C0;
61071: 	// mr r3,r29
61072: 	ctx.r3.u64 = ctx.r29.u64;
61073: 	// bl 0x82872dfc
61074: 	ctx.lr = 0x822708C0;
61075: 	__imp__RtlEnterCriticalSection(ctx, base);
61076: loc_822708C0:
61077: 	// lbz r27,8(r30)
61078: 	ctx.r27.u64 = REX_LOAD_U8(ctx.r30.u32 + 8);
61079: 	// lbz r26,9(r30)
61080: 	ctx.r26.u64 = REX_LOAD_U8(ctx.r30.u32 + 9);
61081: 	// lwz r25,12(r30)
61082: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r30.u32 + 12);
61083: 	// lwz r24,24(r30)
61084: 	ctx.r24.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
61085: 	// lwz r23,28(r30)
61086: 	ctx.r23.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
61087: 	// lwz r4,4(r31)
61088: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
61089: 	// lwz r3,16(r30)
61090: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 16);
61091: 	// bl 0x825c07c8
61092: 	ctx.lr = 0x822708E0;
61093: 	sub_825C07C8(ctx, base);
61094: 	// lis r10,0
61095: 	ctx.r10.s64 = 0;
61096: 	// lis r11,0
61097: 	ctx.r11.s64 = 0;
61098: 	// ori r10,r10,62440
61099: 	ctx.r10.u64 = ctx.r10.u64 | 62440;
61100: 	// lis r9,0
61101: 	ctx.r9.s64 = 0;
61102: 	// lis r8,0
61103: 	ctx.r8.s64 = 0;
61104: 	// lis r7,0
61105: 	ctx.r7.s64 = 0;
61106: 	// lis r6,0
61107: 	ctx.r6.s64 = 0;
61108: 	// lis r5,0
61109: 	ctx.r5.s64 = 0;
61110: 	// stwx r28,r31,r10
61111: 	REX_STORE_U32(ctx.r31.u32 + ctx.r10.u32, ctx.r28.u32);
61112: 	// ori r11,r11,62436
61113: 	ctx.r11.u64 = ctx.r11.u64 | 62436;
61114: 	// ori r9,r9,62444
61115: 	ctx.r9.u64 = ctx.r9.u64 | 62444;
61116: 	// ori r8,r8,62445
61117: 	ctx.r8.u64 = ctx.r8.u64 | 62445;
61118: 	// ori r7,r7,62448
61119: 	ctx.r7.u64 = ctx.r7.u64 | 62448;
61120: 	// ori r6,r6,62456
61121: 	ctx.r6.u64 = ctx.r6.u64 | 62456;
61122: 	// ori r5,r5,62460
61123: 	ctx.r5.u64 = ctx.r5.u64 | 62460;
61124: 	// li r10,1
61125: 	ctx.r10.s64 = 1;
61126: 	// stbx r27,r31,r9
61127: 	REX_STORE_U8(ctx.r31.u32 + ctx.r9.u32, ctx.r27.u8);
61128: 	// stbx r26,r31,r8
61129: 	REX_STORE_U8(ctx.r31.u32 + ctx.r8.u32, ctx.r26.u8);
61130: 	// stbx r10,r31,r11
61131: 	REX_STORE_U8(ctx.r31.u32 + ctx.r11.u32, ctx.r10.u8);
61132: 	// stwx r25,r31,r7
61133: 	REX_STORE_U32(ctx.r31.u32 + ctx.r7.u32, ctx.r25.u32);
61134: 	// stwx r24,r31,r6
61135: 	REX_STORE_U32(ctx.r31.u32 + ctx.r6.u32, ctx.r24.u32);
61136: 	// stwx r23,r31,r5
61137: 	REX_STORE_U32(ctx.r31.u32 + ctx.r5.u32, ctx.r23.u32);
61138: loc_82270938:
61139: 	// lbz r11,28(r29)
61140: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r29.u32 + 28);
61141: 	// cmplwi r11,0
61142: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61143: 	// beq 0x8227094c
61144: 	if (ctx.cr0.eq) goto loc_8227094C;
61145: 	// mr r3,r29
61146: 	ctx.r3.u64 = ctx.r29.u64;
61147: 	// bl 0x82872dec
61148: 	ctx.lr = 0x8227094C;
61149: 	__imp__RtlLeaveCriticalSection(ctx, base);
61150: loc_8227094C:
61151: 	// addi r1,r1,176
61152: 	ctx.r1.s64 = ctx.r1.s64 + 176;
61153: 	// b 0x827566f4
61154: 	__restgprlr_23(ctx, base);
61155: 	return;
61156: }

--- sub_825CF898 harmonyrecomp_recomp.35.cpp:41163-41617, heuristic score 80 ---
41163: DEFINE_REX_FUNC(sub_825CF898) {
41164: 	REX_FUNC_PROLOGUE();
41165: 	PPCRegister temp{};
41166: 	uint32_t ea{};
41167: 	// mflr r12
41168: 	ctx.r12.u64 = ctx.lr;
41169: 	// bl 0x827566b4
41170: 	ctx.lr = 0x825CF8A0;
41171: 	__savegprlr_27(ctx, base);
41172: 	// stwu r1,-192(r1)
41173: 	ea = -192 + ctx.r1.u32;
41174: 	REX_STORE_U32(ea, ctx.r1.u32);
41175: 	ctx.r1.u32 = ea;
41176: 	// mr r31,r3
41177: 	ctx.r31.u64 = ctx.r3.u64;
41178: 	// lwz r3,40(r3)
41179: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 40);
41180: 	// li r28,0
41181: 	ctx.r28.s64 = 0;
41182: 	// mr r30,r4
41183: 	ctx.r30.u64 = ctx.r4.u64;
41184: 	// mr r27,r28
41185: 	ctx.r27.u64 = ctx.r28.u64;
41186: 	// cmpwi cr6,r3,0
41187: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
41188: 	// blt cr6,0x825cfbac
41189: 	if (ctx.cr6.lt) goto loc_825CFBAC;
41190: 	// lwz r11,0(r4)
41191: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 0);
41192: 	// stw r11,100(r31)
41193: 	REX_STORE_U32(ctx.r31.u32 + 100, ctx.r11.u32);
41194: 	// lwz r11,20(r4)
41195: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 20);
41196: 	// cmplwi cr6,r11,0
41197: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41198: 	// beq cr6,0x825cf8d8
41199: 	if (ctx.cr6.eq) goto loc_825CF8D8;
41200: 	// stw r11,248(r31)
41201: 	REX_STORE_U32(ctx.r31.u32 + 248, ctx.r11.u32);
41202: loc_825CF8D8:
41203: 	// lwz r11,24(r30)
41204: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
41205: 	// cmplwi cr6,r11,0
41206: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41207: 	// beq cr6,0x825cf8e8
41208: 	if (ctx.cr6.eq) goto loc_825CF8E8;
41209: 	// stw r11,252(r31)
41210: 	REX_STORE_U32(ctx.r31.u32 + 252, ctx.r11.u32);
41211: loc_825CF8E8:
41212: 	// li r11,1
41213: 	ctx.r11.s64 = 1;
41214: 	// stw r11,128(r31)
41215: 	REX_STORE_U32(ctx.r31.u32 + 128, ctx.r11.u32);
41216: 	// lwz r10,4(r30)
41217: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
41218: 	// cmplwi cr6,r10,0
41219: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
41220: 	// beq cr6,0x825cf98c
41221: 	if (ctx.cr6.eq) goto loc_825CF98C;
41222: 	// lis r4,8324
41223: 	ctx.r4.s64 = 545521664;
41224: 	// li r3,160
41225: 	ctx.r3.s64 = 160;
41226: 	// ori r4,r4,32806
41227: 	ctx.r4.u64 = ctx.r4.u64 | 32806;
41228: 	// bl 0x82657af0
41229: 	ctx.lr = 0x825CF90C;
41230: 	sub_82657AF0(ctx, base);
41231: 	// cmplwi cr6,r3,0
41232: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
41233: 	// beq cr6,0x825cfbb4
41234: 	if (ctx.cr6.eq) goto loc_825CFBB4;
41235: 	// lis r11,-32225
41236: 	ctx.r11.s64 = -2111897600;
41237: 	// stw r3,4(r3)
41238: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r3.u32);
41239: 	// stw r3,8(r3)
41240: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r3.u32);
41241: 	// mr r27,r3
41242: 	ctx.r27.u64 = ctx.r3.u64;
41243: 	// addi r10,r11,21512
41244: 	ctx.r10.s64 = ctx.r11.s64 + 21512;
41245: 	// stw r31,12(r3)
41246: 	REX_STORE_U32(ctx.r3.u32 + 12, ctx.r31.u32);
41247: 	// stw r28,16(r3)
41248: 	REX_STORE_U32(ctx.r3.u32 + 16, ctx.r28.u32);
41249: 	// stw r10,0(r3)
41250: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r10.u32);
41251: 	// sth r28,108(r3)
41252: 	REX_STORE_U16(ctx.r3.u32 + 108, ctx.r28.u16);
41253: 	// stw r28,112(r3)
41254: 	REX_STORE_U32(ctx.r3.u32 + 112, ctx.r28.u32);
41255: 	// stw r28,116(r3)
41256: 	REX_STORE_U32(ctx.r3.u32 + 116, ctx.r28.u32);
41257: 	// stw r28,120(r3)
41258: 	REX_STORE_U32(ctx.r3.u32 + 120, ctx.r28.u32);
41259: 	// stw r28,124(r3)
41260: 	REX_STORE_U32(ctx.r3.u32 + 124, ctx.r28.u32);
41261: 	// stw r28,128(r3)
41262: 	REX_STORE_U32(ctx.r3.u32 + 128, ctx.r28.u32);
41263: 	// stw r28,132(r3)
41264: 	REX_STORE_U32(ctx.r3.u32 + 132, ctx.r28.u32);
41265: 	// stw r28,136(r3)
41266: 	REX_STORE_U32(ctx.r3.u32 + 136, ctx.r28.u32);
41267: 	// stw r28,140(r3)
41268: 	REX_STORE_U32(ctx.r3.u32 + 140, ctx.r28.u32);
41269: 	// stw r28,144(r3)
41270: 	REX_STORE_U32(ctx.r3.u32 + 144, ctx.r28.u32);
41271: 	// stw r28,148(r3)
41272: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r28.u32);
41273: 	// stw r28,152(r3)
41274: 	REX_STORE_U32(ctx.r3.u32 + 152, ctx.r28.u32);
41275: 	// stw r28,156(r3)
41276: 	REX_STORE_U32(ctx.r3.u32 + 156, ctx.r28.u32);
41277: 	// lwz r7,16(r30)
41278: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 16);
41279: 	// lwz r5,8(r30)
41280: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
41281: 	// lwz r4,4(r30)
41282: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
41283: 	// lwz r11,12(r30)
41284: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 12);
41285: 	// clrlwi r6,r11,31
41286: 	ctx.r6.u64 = ctx.r11.u32 & 0x1;
41287: 	// bl 0x825d8318
41288: 	ctx.lr = 0x825CF980;
41289: 	sub_825D8318(ctx, base);
41290: 	// mr r29,r3
41291: 	ctx.r29.u64 = ctx.r3.u64;
41292: 	// cmpwi cr6,r3,0
41293: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
41294: 	// blt cr6,0x825cfb20
41295: 	if (ctx.cr6.lt) goto loc_825CFB20;
41296: loc_825CF98C:
41297: 	// mr r5,r28
41298: 	ctx.r5.u64 = ctx.r28.u64;
41299: 	// cmplwi cr6,r27,0
41300: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
41301: 	// beq cr6,0x825cf9b8
41302: 	if (ctx.cr6.eq) goto loc_825CF9B8;
41303: 	// lwz r11,0(r27)
41304: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 0);
41305: 	// mr r3,r27
41306: 	ctx.r3.u64 = ctx.r27.u64;
41307: 	// lwz r10,44(r11)
41308: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
41309: 	// mtctr r10
41310: 	ctx.ctr.u64 = ctx.r10.u64;
41311: 	// bctrl 
41312: 	ctx.lr = 0x825CF9AC;
41313: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
41314: 	// lhz r8,31(r3)
41315: 	ctx.r8.u64 = REX_LOAD_U16(ctx.r3.u32 + 31);
41316: 	// addic r7,r8,-1
41317: 	ctx.xer.ca = ctx.r8.u32 > 0;
41318: 	ctx.r7.s64 = ctx.r8.s64 + -1;
41319: 	// subfe r5,r7,r8
41320: 	temp.u8 = (~ctx.r7.u32 + ctx.r8.u32 < ~ctx.r7.u32) | (~ctx.r7.u32 + ctx.r8.u32 + ctx.xer.ca < ctx.xer.ca);
41321: 	ctx.r5.u64 = ~ctx.r7.u64 + ctx.r8.u64 + ctx.xer.ca;
41322: 	ctx.xer.ca = temp.u8;
41323: loc_825CF9B8:
41324: 	// lwz r3,36(r31)
41325: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 36);
41326: 	// lwz r4,32(r30)
41327: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 32);
41328: 	// lwz r7,40(r30)
41329: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 40);
41330: 	// lwz r6,36(r30)
41331: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
41332: 	// lwz r11,0(r3)
41333: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
41334: 	// lwz r10,0(r11)
41335: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
41336: 	// mtctr r10
41337: 	ctx.ctr.u64 = ctx.r10.u64;
41338: 	// bctrl 
41339: 	ctx.lr = 0x825CF9D8;
41340: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
41341: 	// mr r29,r3
41342: 	ctx.r29.u64 = ctx.r3.u64;
41343: 	// cmpwi cr6,r3,0
41344: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
41345: 	// blt cr6,0x825cfb20
41346: 	if (ctx.cr6.lt) goto loc_825CFB20;
41347: 	// lwz r11,0(r31)
41348: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
41349: 	// addi r4,r1,96
41350: 	ctx.r4.s64 = ctx.r1.s64 + 96;
41351: 	// mr r3,r31
41352: 	ctx.r3.u64 = ctx.r31.u64;
41353: 	// lwz r10,16(r11)
41354: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
41355: 	// mtctr r10
41356: 	ctx.ctr.u64 = ctx.r10.u64;
41357: 	// bctrl 
41358: 	ctx.lr = 0x825CF9FC;
41359: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
41360: 	// mr r29,r3
41361: 	ctx.r29.u64 = ctx.r3.u64;
41362: 	// cmpwi cr6,r3,0
41363: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
41364: 	// blt cr6,0x825cfb20
41365: 	if (ctx.cr6.lt) goto loc_825CFB20;
41366: 	// lis r11,-32226
41367: 	ctx.r11.s64 = -2111963136;
41368: 	// lwz r10,116(r1)
41369: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
41370: 	// li r7,-1
41371: 	ctx.r7.s64 = -1;
41372: 	// addi r6,r11,-2512
41373: 	ctx.r6.s64 = ctx.r11.s64 + -2512;
41374: 	// rlwinm r9,r10,30,31,31
41375: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 30) & 0x1;
41376: 	// rlwinm r5,r10,0,28,28
41377: 	ctx.r5.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x8;
41378: 	// stw r9,244(r31)
41379: 	REX_STORE_U32(ctx.r31.u32 + 244, ctx.r9.u32);
41380: 	// addi r11,r31,16
41381: 	ctx.r11.s64 = ctx.r31.s64 + 16;
41382: 	// mr r8,r10
41383: 	ctx.r8.u64 = ctx.r10.u64;
41384: 	// stw r10,16(r31)
41385: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r10.u32);
41386: 	// lfs f0,48(r6)
41387: 	ctx.fpscr.disableFlushMode();
41388: 	temp.u32 = REX_LOAD_U32(ctx.r6.u32 + 48);
41389: 	ctx.f0.f64 = double(temp.f32);
41390: 	// cmplwi cr6,r5,0
41391: 	ctx.cr6.compare<uint32_t>(ctx.r5.u32, 0, ctx.xer);
41392: 	// stfs f0,80(r1)
41393: 	temp.f32 = float(ctx.f0.f64);
41394: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
41395: 	// stw r7,24(r31)
41396: 	REX_STORE_U32(ctx.r31.u32 + 24, ctx.r7.u32);
41397: 	// beq cr6,0x825cfa58
41398: 	if (ctx.cr6.eq) goto loc_825CFA58;
41399: 	// rlwinm r7,r10,31,31,31
41400: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 31) & 0x1;
41401: 	// clrlwi r10,r10,31
41402: 	ctx.r10.u64 = ctx.r10.u32 & 0x1;
41403: 	// add r10,r7,r10
41404: 	ctx.r10.u64 = ctx.r7.u64 + ctx.r10.u64;
41405: 	// add r10,r10,r9
41406: 	ctx.r10.u64 = ctx.r10.u64 + ctx.r9.u64;
41407: 	// stw r10,8(r11)
41408: 	REX_STORE_U32(ctx.r11.u32 + 8, ctx.r10.u32);
41409: loc_825CFA58:
41410: 	// mr r10,r28
41411: 	ctx.r10.u64 = ctx.r28.u64;
41412: 	// stw r28,4(r11)
41413: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r28.u32);
41414: loc_825CFA60:
41415: 	// addi r9,r8,-1
41416: 	ctx.r9.s64 = ctx.r8.s64 + -1;
41417: 	// addi r10,r10,1
41418: 	ctx.r10.s64 = ctx.r10.s64 + 1;
41419: 	// and r8,r9,r8
41420: 	ctx.r8.u64 = ctx.r9.u64 & ctx.r8.u64;
41421: 	// cmplwi cr6,r8,0
41422: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, 0, ctx.xer);
41423: 	// bne cr6,0x825cfa60
41424: 	if (!ctx.cr6.eq) goto loc_825CFA60;
41425: 	// lwz r9,80(r1)
41426: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
41427: 	// stfs f0,84(r1)
41428: 	ctx.fpscr.disableFlushMode();
41429: 	temp.f32 = float(ctx.f0.f64);
41430: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
41431: 	// lwz r6,84(r1)
41432: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
41433: 	// cmplwi cr6,r27,0
41434: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
41435: 	// addi r8,r9,-1
41436: 	ctx.r8.s64 = ctx.r9.s64 + -1;
41437: 	// stw r10,4(r11)
41438: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r10.u32);
41439: 	// stw r6,12(r11)
41440: 	REX_STORE_U32(ctx.r11.u32 + 12, ctx.r6.u32);
41441: 	// stw r8,80(r1)
41442: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r8.u32);
41443: 	// lfs f0,80(r1)
41444: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
41445: 	ctx.f0.f64 = double(temp.f32);
41446: 	// stfs f0,80(r1)
41447: 	temp.f32 = float(ctx.f0.f64);
41448: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
41449: 	// lwz r7,80(r1)
41450: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
41451: 	// stw r7,16(r11)
41452: 	REX_STORE_U32(ctx.r11.u32 + 16, ctx.r7.u32);
41453: 	// beq cr6,0x825cfab4
41454: 	if (ctx.cr6.eq) goto loc_825CFAB4;
41455: 	// mr r3,r27
41456: 	ctx.r3.u64 = ctx.r27.u64;
41457: 	// bl 0x825d8400
41458: 	ctx.lr = 0x825CFAB0;
41459: 	sub_825D8400(ctx, base);
41460: 	// mr r29,r3
41461: 	ctx.r29.u64 = ctx.r3.u64;
41462: loc_825CFAB4:
41463: 	// cmpwi cr6,r29,0
41464: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
41465: 	// blt cr6,0x825cfb20
41466: 	if (ctx.cr6.lt) goto loc_825CFB20;
41467: 	// stw r27,184(r31)
41468: 	REX_STORE_U32(ctx.r31.u32 + 184, ctx.r27.u32);
41469: 	// cmplwi cr6,r27,0
41470: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
41471: 	// beq cr6,0x825cfad8
41472: 	if (ctx.cr6.eq) goto loc_825CFAD8;
41473: 	// mr r3,r27
41474: 	ctx.r3.u64 = ctx.r27.u64;
41475: 	// lwz r4,4(r30)
41476: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
41477: 	// bl 0x825d8548
41478: 	ctx.lr = 0x825CFAD4;
41479: 	sub_825D8548(ctx, base);
41480: 	// mr r29,r3
41481: 	ctx.r29.u64 = ctx.r3.u64;
41482: loc_825CFAD8:
41483: 	// cmpwi cr6,r29,0
41484: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
41485: 	// blt cr6,0x825cfb20
41486: 	if (ctx.cr6.lt) goto loc_825CFB20;
41487: 	// lwz r11,28(r30)
41488: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
41489: 	// stw r11,76(r31)
41490: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
41491: 	// bl 0x825cf4c8
41492: 	ctx.lr = 0x825CFAEC;
41493: 	sub_825CF4C8(ctx, base);
41494: 	// stw r3,232(r31)
41495: 	REX_STORE_U32(ctx.r31.u32 + 232, ctx.r3.u32);
41496: 	// addi r4,r31,256
41497: 	ctx.r4.s64 = ctx.r31.s64 + 256;
41498: 	// mr r3,r31
41499: 	ctx.r3.u64 = ctx.r31.u64;
41500: 	// bl 0x825d4280
41501: 	ctx.lr = 0x825CFAFC;
41502: 	sub_825D4280(ctx, base);
41503: 	// mr r29,r3
41504: 	ctx.r29.u64 = ctx.r3.u64;
41505: 	// cmpwi cr6,r3,0
41506: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
41507: 	// blt cr6,0x825cfb20
41508: 	if (ctx.cr6.lt) goto loc_825CFB20;
41509: 	// addi r4,r31,260
41510: 	ctx.r4.s64 = ctx.r31.s64 + 260;
41511: 	// mr r3,r31
41512: 	ctx.r3.u64 = ctx.r31.u64;
41513: 	// bl 0x825daee0
41514: 	ctx.lr = 0x825CFB14;
41515: 	sub_825DAEE0(ctx, base);
41516: 	// mr r29,r3
41517: 	ctx.r29.u64 = ctx.r3.u64;
41518: 	// cmpwi cr6,r3,0
41519: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
41520: 	// bge cr6,0x825cfba8
41521: 	if (!ctx.cr6.lt) goto loc_825CFBA8;
41522: loc_825CFB20:
41523: 	// lwz r3,36(r31)
41524: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 36);
41525: 	// cmplwi cr6,r3,0
41526: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
41527: 	// beq cr6,0x825cfb3c
41528: 	if (ctx.cr6.eq) goto loc_825CFB3C;
41529: 	// lwz r11,0(r3)
41530: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
41531: 	// lwz r10,4(r11)
41532: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
41533: 	// mtctr r10
41534: 	ctx.ctr.u64 = ctx.r10.u64;
41535: 	// bctrl 
41536: 	ctx.lr = 0x825CFB3C;
41537: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
41538: loc_825CFB3C:
41539: 	// lwz r11,256(r31)
41540: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 256);
41541: 	// cmplwi cr6,r11,0
41542: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41543: 	// beq cr6,0x825cfb60
41544: 	if (ctx.cr6.eq) goto loc_825CFB60;
41545: 	// lwz r10,8(r11)
41546: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
41547: 	// addi r3,r11,8
41548: 	ctx.r3.s64 = ctx.r11.s64 + 8;
41549: 	// li r4,1
41550: 	ctx.r4.s64 = 1;
41551: 	// lwz r9,0(r10)
41552: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
41553: 	// mtctr r9
41554: 	ctx.ctr.u64 = ctx.r9.u64;
41555: 	// bctrl 
41556: 	ctx.lr = 0x825CFB60;
41557: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
41558: loc_825CFB60:
41559: 	// lwz r11,260(r31)
41560: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 260);
41561: 	// cmplwi cr6,r11,0
41562: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41563: 	// beq cr6,0x825cfb84
41564: 	if (ctx.cr6.eq) goto loc_825CFB84;
41565: 	// lwz r10,8(r11)
41566: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
41567: 	// addi r3,r11,8
41568: 	ctx.r3.s64 = ctx.r11.s64 + 8;
41569: 	// li r4,1
41570: 	ctx.r4.s64 = 1;
41571: 	// lwz r9,0(r10)
41572: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
41573: 	// mtctr r9
41574: 	ctx.ctr.u64 = ctx.r9.u64;
41575: 	// bctrl 
41576: 	ctx.lr = 0x825CFB84;
41577: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
41578: loc_825CFB84:
41579: 	// cmplwi cr6,r27,0
41580: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
41581: 	// beq cr6,0x825cfba4
41582: 	if (ctx.cr6.eq) goto loc_825CFBA4;
41583: 	// lwz r11,0(r27)
41584: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 0);
41585: 	// li r4,1
41586: 	ctx.r4.s64 = 1;
41587: 	// mr r3,r27
41588: 	ctx.r3.u64 = ctx.r27.u64;
41589: 	// lwz r10,0(r11)
41590: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
41591: 	// mtctr r10
41592: 	ctx.ctr.u64 = ctx.r10.u64;
41593: 	// bctrl 
41594: 	ctx.lr = 0x825CFBA4;
41595: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
41596: loc_825CFBA4:
41597: 	// stw r28,128(r31)
41598: 	REX_STORE_U32(ctx.r31.u32 + 128, ctx.r28.u32);
41599: loc_825CFBA8:
41600: 	// mr r3,r29
41601: 	ctx.r3.u64 = ctx.r29.u64;
41602: loc_825CFBAC:
41603: 	// addi r1,r1,192
41604: 	ctx.r1.s64 = ctx.r1.s64 + 192;
41605: 	// b 0x82756704
41606: 	__restgprlr_27(ctx, base);
41607: 	return;
41608: loc_825CFBB4:
41609: 	// lis r29,-32761
41610: 	ctx.r29.s64 = -2147024896;
41611: 	// mr r27,r28
41612: 	ctx.r27.u64 = ctx.r28.u64;
41613: 	// ori r29,r29,14
41614: 	ctx.r29.u64 = ctx.r29.u64 | 14;
41615: 	// b 0x825cfb20
41616: 	goto loc_825CFB20;
41617: }

--- sub_825DDEC8 harmonyrecomp_recomp.36.cpp:1454-1640, heuristic score 80 ---
1454: DEFINE_REX_FUNC(sub_825DDEC8) {
1455: 	REX_FUNC_PROLOGUE();
1456: 	PPCRegister temp{};
1457: 	uint32_t ea{};
1458: 	// mflr r12
1459: 	ctx.r12.u64 = ctx.lr;
1460: 	// stw r12,-8(r1)
1461: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
1462: 	// stwu r1,-96(r1)
1463: 	ea = -96 + ctx.r1.u32;
1464: 	REX_STORE_U32(ea, ctx.r1.u32);
1465: 	ctx.r1.u32 = ea;
1466: 	// lfs f0,84(r4)
1467: 	ctx.fpscr.disableFlushMode();
1468: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
1469: 	ctx.f0.f64 = double(temp.f32);
1470: 	// mr r11,r4
1471: 	ctx.r11.u64 = ctx.r4.u64;
1472: 	// stfs f0,80(r1)
1473: 	temp.f32 = float(ctx.f0.f64);
1474: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
1475: 	// lwz r9,80(r1)
1476: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
1477: 	// stw r9,8(r3)
1478: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r9.u32);
1479: 	// addi r5,r3,8
1480: 	ctx.r5.s64 = ctx.r3.s64 + 8;
1481: 	// lwz r8,0(r4)
1482: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r4.u32 + 0);
1483: 	// li r7,0
1484: 	ctx.r7.s64 = 0;
1485: 	// lwz r10,4(r3)
1486: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
1487: 	// li r6,52
1488: 	ctx.r6.s64 = 52;
1489: 	// li r4,0
1490: 	ctx.r4.s64 = 0;
1491: 	// stw r8,12(r3)
1492: 	REX_STORE_U32(ctx.r3.u32 + 12, ctx.r8.u32);
1493: 	// lwz r9,4(r11)
1494: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1495: 	// stb r9,16(r3)
1496: 	REX_STORE_U8(ctx.r3.u32 + 16, ctx.r9.u8);
1497: 	// lwz r9,48(r11)
1498: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 48);
1499: 	// stb r9,17(r3)
1500: 	REX_STORE_U8(ctx.r3.u32 + 17, ctx.r9.u8);
1501: 	// lwz r9,8(r11)
1502: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
1503: 	// stb r9,18(r3)
1504: 	REX_STORE_U8(ctx.r3.u32 + 18, ctx.r9.u8);
1505: 	// lwz r9,12(r11)
1506: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
1507: 	// stb r9,19(r3)
1508: 	REX_STORE_U8(ctx.r3.u32 + 19, ctx.r9.u8);
1509: 	// lwz r9,16(r11)
1510: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
1511: 	// stb r9,20(r3)
1512: 	REX_STORE_U8(ctx.r3.u32 + 20, ctx.r9.u8);
1513: 	// lwz r9,20(r11)
1514: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 20);
1515: 	// stb r9,21(r3)
1516: 	REX_STORE_U8(ctx.r3.u32 + 21, ctx.r9.u8);
1517: 	// lwz r9,24(r11)
1518: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 24);
1519: 	// stb r9,22(r3)
1520: 	REX_STORE_U8(ctx.r3.u32 + 22, ctx.r9.u8);
1521: 	// lwz r9,28(r11)
1522: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
1523: 	// stb r9,23(r3)
1524: 	REX_STORE_U8(ctx.r3.u32 + 23, ctx.r9.u8);
1525: 	// lwz r9,32(r11)
1526: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
1527: 	// stb r9,24(r3)
1528: 	REX_STORE_U8(ctx.r3.u32 + 24, ctx.r9.u8);
1529: 	// lwz r9,36(r11)
1530: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 36);
1531: 	// stb r9,25(r3)
1532: 	REX_STORE_U8(ctx.r3.u32 + 25, ctx.r9.u8);
1533: 	// lwz r9,40(r11)
1534: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 40);
1535: 	// stb r9,26(r3)
1536: 	REX_STORE_U8(ctx.r3.u32 + 26, ctx.r9.u8);
1537: 	// lwz r9,44(r11)
1538: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
1539: 	// stb r9,27(r3)
1540: 	REX_STORE_U8(ctx.r3.u32 + 27, ctx.r9.u8);
1541: 	// lfs f13,52(r11)
1542: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 52);
1543: 	ctx.f13.f64 = double(temp.f32);
1544: 	// stfs f13,80(r1)
1545: 	temp.f32 = float(ctx.f13.f64);
1546: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
1547: 	// lwz r9,80(r1)
1548: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
1549: 	// stw r9,28(r3)
1550: 	REX_STORE_U32(ctx.r3.u32 + 28, ctx.r9.u32);
1551: 	// lfs f12,56(r11)
1552: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 56);
1553: 	ctx.f12.f64 = double(temp.f32);
1554: 	// stfs f12,80(r1)
1555: 	temp.f32 = float(ctx.f12.f64);
1556: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
1557: 	// lwz r8,80(r1)
1558: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
1559: 	// stw r8,32(r3)
1560: 	REX_STORE_U32(ctx.r3.u32 + 32, ctx.r8.u32);
1561: 	// lfs f11,60(r11)
1562: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 60);
1563: 	ctx.f11.f64 = double(temp.f32);
1564: 	// stfs f11,80(r1)
1565: 	temp.f32 = float(ctx.f11.f64);
1566: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
1567: 	// lwz r9,80(r1)
1568: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
1569: 	// stw r9,36(r3)
1570: 	REX_STORE_U32(ctx.r3.u32 + 36, ctx.r9.u32);
1571: 	// lfs f10,64(r11)
1572: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 64);
1573: 	ctx.f10.f64 = double(temp.f32);
1574: 	// stfs f10,80(r1)
1575: 	temp.f32 = float(ctx.f10.f64);
1576: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
1577: 	// lwz r8,80(r1)
1578: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
1579: 	// stw r8,40(r3)
1580: 	REX_STORE_U32(ctx.r3.u32 + 40, ctx.r8.u32);
1581: 	// lfs f9,68(r11)
1582: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 68);
1583: 	ctx.f9.f64 = double(temp.f32);
1584: 	// stfs f9,80(r1)
1585: 	temp.f32 = float(ctx.f9.f64);
1586: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
1587: 	// lwz r9,80(r1)
1588: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
1589: 	// stw r9,44(r3)
1590: 	REX_STORE_U32(ctx.r3.u32 + 44, ctx.r9.u32);
1591: 	// lfs f8,72(r11)
1592: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 72);
1593: 	ctx.f8.f64 = double(temp.f32);
1594: 	// stfs f8,80(r1)
1595: 	temp.f32 = float(ctx.f8.f64);
1596: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
1597: 	// lwz r8,80(r1)
1598: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
1599: 	// stw r8,48(r3)
1600: 	REX_STORE_U32(ctx.r3.u32 + 48, ctx.r8.u32);
1601: 	// lfs f7,76(r11)
1602: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 76);
1603: 	ctx.f7.f64 = double(temp.f32);
1604: 	// stfs f7,80(r1)
1605: 	temp.f32 = float(ctx.f7.f64);
1606: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
1607: 	// lwz r9,80(r1)
1608: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
1609: 	// stw r9,52(r3)
1610: 	REX_STORE_U32(ctx.r3.u32 + 52, ctx.r9.u32);
1611: 	// lfs f6,80(r11)
1612: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 80);
1613: 	ctx.f6.f64 = double(temp.f32);
1614: 	// stfs f6,80(r1)
1615: 	temp.f32 = float(ctx.f6.f64);
1616: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
1617: 	// lwz r8,80(r1)
1618: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
1619: 	// stw r8,56(r3)
1620: 	REX_STORE_U32(ctx.r3.u32 + 56, ctx.r8.u32);
1621: 	// lwz r3,0(r10)
1622: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
1623: 	// lwz r11,24(r3)
1624: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 24);
1625: 	// mr r3,r10
1626: 	ctx.r3.u64 = ctx.r10.u64;
1627: 	// mtctr r11
1628: 	ctx.ctr.u64 = ctx.r11.u64;
1629: 	// bctrl 
1630: 	ctx.lr = 0x825DDFF8;
1631: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
1632: 	// addi r1,r1,96
1633: 	ctx.r1.s64 = ctx.r1.s64 + 96;
1634: 	// lwz r12,-8(r1)
1635: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
1636: 	// mtlr r12
1637: 	ctx.lr = ctx.r12.u64;
1638: 	// blr 
1639: 	return;
1640: }

--- sub_82612728 harmonyrecomp_recomp.37.cpp:55850-56215, heuristic score 80 ---
55850: DEFINE_REX_FUNC(sub_82612728) {
55851: 	REX_FUNC_PROLOGUE();
55852: 	uint32_t ea{};
55853: 	// mflr r12
55854: 	ctx.r12.u64 = ctx.lr;
55855: 	// stw r12,-8(r1)
55856: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
55857: 	// std r30,-24(r1)
55858: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
55859: 	// std r31,-16(r1)
55860: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
55861: 	// stwu r1,-112(r1)
55862: 	ea = -112 + ctx.r1.u32;
55863: 	REX_STORE_U32(ea, ctx.r1.u32);
55864: 	ctx.r1.u32 = ea;
55865: 	// lwz r11,180(r3)
55866: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 180);
55867: 	// mr r31,r3
55868: 	ctx.r31.u64 = ctx.r3.u64;
55869: 	// mr r30,r4
55870: 	ctx.r30.u64 = ctx.r4.u64;
55871: 	// cmplwi cr6,r11,0
55872: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55873: 	// beq cr6,0x8261275c
55874: 	if (ctx.cr6.eq) goto loc_8261275C;
55875: 	// lis r3,-16381
55876: 	ctx.r3.s64 = -1073545216;
55877: 	// ori r3,r3,1
55878: 	ctx.r3.u64 = ctx.r3.u64 | 1;
55879: 	// b 0x82612984
55880: 	goto loc_82612984;
55881: loc_8261275C:
55882: 	// lwz r11,32(r30)
55883: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 32);
55884: 	// cmplwi cr6,r11,0
55885: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55886: 	// beq cr6,0x826127c0
55887: 	if (ctx.cr6.eq) goto loc_826127C0;
55888: 	// mr r9,r11
55889: 	ctx.r9.u64 = ctx.r11.u64;
55890: 	// lwz r11,92(r31)
55891: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 92);
55892: 	// addi r3,r31,88
55893: 	ctx.r3.s64 = ctx.r31.s64 + 88;
55894: 	// stw r9,80(r1)
55895: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r9.u32);
55896: 	// cmplwi cr6,r11,0
55897: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55898: 	// bne cr6,0x82612788
55899: 	if (!ctx.cr6.eq) goto loc_82612788;
55900: 	// li r10,0
55901: 	ctx.r10.s64 = 0;
55902: 	// b 0x82612794
55903: 	goto loc_82612794;
55904: loc_82612788:
55905: 	// lwz r10,12(r3)
55906: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 12);
55907: 	// subf r10,r11,r10
55908: 	ctx.r10.u64 = ctx.r10.u64 - ctx.r11.u64;
55909: 	// srawi r10,r10,2
55910: 	ctx.xer.ca = (ctx.r10.s32 < 0) & ((ctx.r10.u32 & 0x3) != 0);
55911: 	ctx.r10.s64 = ctx.r10.s32 >> 2;
55912: loc_82612794:
55913: 	// lwz r4,8(r3)
55914: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r3.u32 + 8);
55915: 	// subf r11,r11,r4
55916: 	ctx.r11.u64 = ctx.r4.u64 - ctx.r11.u64;
55917: 	// srawi r11,r11,2
55918: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
55919: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
55920: 	// cmplw cr6,r11,r10
55921: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
55922: 	// bge cr6,0x826127b8
55923: 	if (!ctx.cr6.lt) goto loc_826127B8;
55924: 	// addi r11,r4,4
55925: 	ctx.r11.s64 = ctx.r4.s64 + 4;
55926: 	// stw r9,0(r4)
55927: 	REX_STORE_U32(ctx.r4.u32 + 0, ctx.r9.u32);
55928: 	// stw r11,8(r3)
55929: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r11.u32);
55930: 	// b 0x826127c0
55931: 	goto loc_826127C0;
55932: loc_826127B8:
55933: 	// addi r5,r1,80
55934: 	ctx.r5.s64 = ctx.r1.s64 + 80;
55935: 	// bl 0x82637328
55936: 	ctx.lr = 0x826127C0;
55937: 	sub_82637328(ctx, base);
55938: loc_826127C0:
55939: 	// lwz r11,36(r30)
55940: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 36);
55941: 	// cmplwi cr6,r11,0
55942: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55943: 	// beq cr6,0x82612824
55944: 	if (ctx.cr6.eq) goto loc_82612824;
55945: 	// mr r9,r11
55946: 	ctx.r9.u64 = ctx.r11.u64;
55947: 	// lwz r11,116(r31)
55948: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 116);
55949: 	// addi r3,r31,112
55950: 	ctx.r3.s64 = ctx.r31.s64 + 112;
55951: 	// stw r9,80(r1)
55952: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r9.u32);
55953: 	// cmplwi cr6,r11,0
55954: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55955: 	// bne cr6,0x826127ec
55956: 	if (!ctx.cr6.eq) goto loc_826127EC;
55957: 	// li r10,0
55958: 	ctx.r10.s64 = 0;
55959: 	// b 0x826127f8
55960: 	goto loc_826127F8;
55961: loc_826127EC:
55962: 	// lwz r10,12(r3)
55963: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 12);
55964: 	// subf r10,r11,r10
55965: 	ctx.r10.u64 = ctx.r10.u64 - ctx.r11.u64;
55966: 	// srawi r10,r10,2
55967: 	ctx.xer.ca = (ctx.r10.s32 < 0) & ((ctx.r10.u32 & 0x3) != 0);
55968: 	ctx.r10.s64 = ctx.r10.s32 >> 2;
55969: loc_826127F8:
55970: 	// lwz r4,8(r3)
55971: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r3.u32 + 8);
55972: 	// subf r11,r11,r4
55973: 	ctx.r11.u64 = ctx.r4.u64 - ctx.r11.u64;
55974: 	// srawi r11,r11,2
55975: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
55976: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
55977: 	// cmplw cr6,r11,r10
55978: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
55979: 	// bge cr6,0x8261281c
55980: 	if (!ctx.cr6.lt) goto loc_8261281C;
55981: 	// addi r11,r4,4
55982: 	ctx.r11.s64 = ctx.r4.s64 + 4;
55983: 	// stw r9,0(r4)
55984: 	REX_STORE_U32(ctx.r4.u32 + 0, ctx.r9.u32);
55985: 	// stw r11,8(r3)
55986: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r11.u32);
55987: 	// b 0x82612824
55988: 	goto loc_82612824;
55989: loc_8261281C:
55990: 	// addi r5,r1,80
55991: 	ctx.r5.s64 = ctx.r1.s64 + 80;
55992: 	// bl 0x82637328
55993: 	ctx.lr = 0x82612824;
55994: 	sub_82637328(ctx, base);
55995: loc_82612824:
55996: 	// lwz r4,0(r30)
55997: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
55998: 	// cmplwi cr6,r4,0
55999: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56000: 	// beq cr6,0x82612850
56001: 	if (ctx.cr6.eq) goto loc_82612850;
56002: 	// lwz r11,12(r31)
56003: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 12);
56004: 	// cmplwi cr6,r11,0
56005: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56006: 	// beq cr6,0x82612848
56007: 	if (ctx.cr6.eq) goto loc_82612848;
56008: 	// mr r3,r4
56009: 	ctx.r3.u64 = ctx.r4.u64;
56010: 	// bl 0x826134d8
56011: 	ctx.lr = 0x82612844;
56012: 	sub_826134D8(ctx, base);
56013: 	// b 0x82612850
56014: 	goto loc_82612850;
56015: loc_82612848:
56016: 	// addi r3,r31,16
56017: 	ctx.r3.s64 = ctx.r31.s64 + 16;
56018: 	// bl 0x826132b8
56019: 	ctx.lr = 0x82612850;
56020: 	sub_826132B8(ctx, base);
56021: loc_82612850:
56022: 	// lwz r4,4(r30)
56023: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
56024: 	// cmplwi cr6,r4,0
56025: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56026: 	// beq cr6,0x8261287c
56027: 	if (ctx.cr6.eq) goto loc_8261287C;
56028: 	// lwz r11,132(r31)
56029: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 132);
56030: 	// cmplwi cr6,r11,0
56031: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56032: 	// beq cr6,0x82612874
56033: 	if (ctx.cr6.eq) goto loc_82612874;
56034: 	// mr r3,r4
56035: 	ctx.r3.u64 = ctx.r4.u64;
56036: 	// bl 0x826134d8
56037: 	ctx.lr = 0x82612870;
56038: 	sub_826134D8(ctx, base);
56039: 	// b 0x8261287c
56040: 	goto loc_8261287C;
56041: loc_82612874:
56042: 	// addi r3,r31,136
56043: 	ctx.r3.s64 = ctx.r31.s64 + 136;
56044: 	// bl 0x826132b8
56045: 	ctx.lr = 0x8261287C;
56046: 	sub_826132B8(ctx, base);
56047: loc_8261287C:
56048: 	// lwz r4,8(r30)
56049: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
56050: 	// cmplwi cr6,r4,0
56051: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56052: 	// beq cr6,0x826128a8
56053: 	if (ctx.cr6.eq) goto loc_826128A8;
56054: 	// lwz r11,156(r31)
56055: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
56056: 	// cmplwi cr6,r11,0
56057: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56058: 	// beq cr6,0x826128a0
56059: 	if (ctx.cr6.eq) goto loc_826128A0;
56060: 	// mr r3,r4
56061: 	ctx.r3.u64 = ctx.r4.u64;
56062: 	// bl 0x826134d8
56063: 	ctx.lr = 0x8261289C;
56064: 	sub_826134D8(ctx, base);
56065: 	// b 0x826128a8
56066: 	goto loc_826128A8;
56067: loc_826128A0:
56068: 	// addi r3,r31,160
56069: 	ctx.r3.s64 = ctx.r31.s64 + 160;
56070: 	// bl 0x826132b8
56071: 	ctx.lr = 0x826128A8;
56072: 	sub_826132B8(ctx, base);
56073: loc_826128A8:
56074: 	// lwz r3,12(r30)
56075: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 12);
56076: 	// cmplwi cr6,r3,0
56077: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
56078: 	// beq cr6,0x826128d4
56079: 	if (ctx.cr6.eq) goto loc_826128D4;
56080: 	// lwz r11,16(r30)
56081: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 16);
56082: 	// cmplwi cr6,r11,0
56083: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56084: 	// beq cr6,0x826128d4
56085: 	if (ctx.cr6.eq) goto loc_826128D4;
56086: 	// lwz r11,180(r31)
56087: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 180);
56088: 	// lwz r10,204(r31)
56089: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 204);
56090: 	// cmplw cr6,r11,r10
56091: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
56092: 	// beq cr6,0x826128d4
56093: 	if (ctx.cr6.eq) goto loc_826128D4;
56094: 	// bl 0x826134d8
56095: 	ctx.lr = 0x826128D4;
56096: 	sub_826134D8(ctx, base);
56097: loc_826128D4:
56098: 	// lwz r4,16(r30)
56099: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 16);
56100: 	// cmplwi cr6,r4,0
56101: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56102: 	// beq cr6,0x826128e8
56103: 	if (ctx.cr6.eq) goto loc_826128E8;
56104: 	// addi r3,r31,208
56105: 	ctx.r3.s64 = ctx.r31.s64 + 208;
56106: 	// bl 0x826132b8
56107: 	ctx.lr = 0x826128E8;
56108: 	sub_826132B8(ctx, base);
56109: loc_826128E8:
56110: 	// lwz r4,12(r30)
56111: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 12);
56112: 	// cmplwi cr6,r4,0
56113: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56114: 	// beq cr6,0x826128fc
56115: 	if (ctx.cr6.eq) goto loc_826128FC;
56116: 	// addi r3,r31,184
56117: 	ctx.r3.s64 = ctx.r31.s64 + 184;
56118: 	// bl 0x826132b8
56119: 	ctx.lr = 0x826128FC;
56120: 	sub_826132B8(ctx, base);
56121: loc_826128FC:
56122: 	// lwz r4,20(r30)
56123: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 20);
56124: 	// cmplwi cr6,r4,0
56125: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56126: 	// beq cr6,0x82612928
56127: 	if (ctx.cr6.eq) goto loc_82612928;
56128: 	// lwz r11,228(r31)
56129: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 228);
56130: 	// cmplwi cr6,r11,0
56131: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56132: 	// beq cr6,0x82612920
56133: 	if (ctx.cr6.eq) goto loc_82612920;
56134: 	// mr r3,r4
56135: 	ctx.r3.u64 = ctx.r4.u64;
56136: 	// bl 0x826134d8
56137: 	ctx.lr = 0x8261291C;
56138: 	sub_826134D8(ctx, base);
56139: 	// b 0x82612928
56140: 	goto loc_82612928;
56141: loc_82612920:
56142: 	// addi r3,r31,232
56143: 	ctx.r3.s64 = ctx.r31.s64 + 232;
56144: 	// bl 0x826132b8
56145: 	ctx.lr = 0x82612928;
56146: 	sub_826132B8(ctx, base);
56147: loc_82612928:
56148: 	// lwz r4,24(r30)
56149: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
56150: 	// cmplwi cr6,r4,0
56151: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56152: 	// beq cr6,0x82612954
56153: 	if (ctx.cr6.eq) goto loc_82612954;
56154: 	// lwz r11,252(r31)
56155: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 252);
56156: 	// cmplwi cr6,r11,0
56157: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56158: 	// beq cr6,0x8261294c
56159: 	if (ctx.cr6.eq) goto loc_8261294C;
56160: 	// mr r3,r4
56161: 	ctx.r3.u64 = ctx.r4.u64;
56162: 	// bl 0x826134d8
56163: 	ctx.lr = 0x82612948;
56164: 	sub_826134D8(ctx, base);
56165: 	// b 0x82612954
56166: 	goto loc_82612954;
56167: loc_8261294C:
56168: 	// addi r3,r31,256
56169: 	ctx.r3.s64 = ctx.r31.s64 + 256;
56170: 	// bl 0x826132b8
56171: 	ctx.lr = 0x82612954;
56172: 	sub_826132B8(ctx, base);
56173: loc_82612954:
56174: 	// lwz r4,28(r30)
56175: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
56176: 	// cmplwi cr6,r4,0
56177: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56178: 	// beq cr6,0x82612980
56179: 	if (ctx.cr6.eq) goto loc_82612980;
56180: 	// lwz r11,36(r31)
56181: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 36);
56182: 	// cmplwi cr6,r11,0
56183: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56184: 	// beq cr6,0x82612978
56185: 	if (ctx.cr6.eq) goto loc_82612978;
56186: 	// mr r3,r4
56187: 	ctx.r3.u64 = ctx.r4.u64;
56188: 	// bl 0x826134d8
56189: 	ctx.lr = 0x82612974;
56190: 	sub_826134D8(ctx, base);
56191: 	// b 0x82612980
56192: 	goto loc_82612980;
56193: loc_82612978:
56194: 	// addi r3,r31,40
56195: 	ctx.r3.s64 = ctx.r31.s64 + 40;
56196: 	// bl 0x826132b8
56197: 	ctx.lr = 0x82612980;
56198: 	sub_826132B8(ctx, base);
56199: loc_82612980:
56200: 	// li r3,0
56201: 	ctx.r3.s64 = 0;
56202: loc_82612984:
56203: 	// addi r1,r1,112
56204: 	ctx.r1.s64 = ctx.r1.s64 + 112;
56205: 	// lwz r12,-8(r1)
56206: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
56207: 	// mtlr r12
56208: 	ctx.lr = ctx.r12.u64;
56209: 	// ld r30,-24(r1)
56210: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
56211: 	// ld r31,-16(r1)
56212: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
56213: 	// blr 
56214: 	return;
56215: }

--- sub_826129A0 harmonyrecomp_recomp.37.cpp:56217-56609, heuristic score 80 ---
56217: DEFINE_REX_FUNC(sub_826129A0) {
56218: 	REX_FUNC_PROLOGUE();
56219: 	uint32_t ea{};
56220: 	// mflr r12
56221: 	ctx.r12.u64 = ctx.lr;
56222: 	// bl 0x827566b0
56223: 	ctx.lr = 0x826129A8;
56224: 	__savegprlr_26(ctx, base);
56225: 	// stwu r1,-144(r1)
56226: 	ea = -144 + ctx.r1.u32;
56227: 	REX_STORE_U32(ea, ctx.r1.u32);
56228: 	ctx.r1.u32 = ea;
56229: 	// mr r28,r4
56230: 	ctx.r28.u64 = ctx.r4.u64;
56231: 	// lwz r4,0(r4)
56232: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r4.u32 + 0);
56233: 	// mr r31,r3
56234: 	ctx.r31.u64 = ctx.r3.u64;
56235: 	// li r27,0
56236: 	ctx.r27.s64 = 0;
56237: 	// cmplwi cr6,r4,0
56238: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56239: 	// beq cr6,0x826129e8
56240: 	if (ctx.cr6.eq) goto loc_826129E8;
56241: 	// addi r3,r3,16
56242: 	ctx.r3.s64 = ctx.r3.s64 + 16;
56243: 	// bl 0x82613330
56244: 	ctx.lr = 0x826129CC;
56245: 	sub_82613330(ctx, base);
56246: 	// mr. r27,r3
56247: 	ctx.r27.u64 = ctx.r3.u64;
56248: 	ctx.cr0.compare<int32_t>(ctx.r27.s32, 0, ctx.xer);
56249: 	// bne 0x826129e8
56250: 	if (!ctx.cr0.eq) goto loc_826129E8;
56251: 	// lwz r11,12(r31)
56252: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 12);
56253: 	// cmplwi cr6,r11,0
56254: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56255: 	// bne cr6,0x826129e8
56256: 	if (!ctx.cr6.eq) goto loc_826129E8;
56257: 	// lwz r3,0(r28)
56258: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
56259: 	// bl 0x826134d8
56260: 	ctx.lr = 0x826129E8;
56261: 	sub_826134D8(ctx, base);
56262: loc_826129E8:
56263: 	// lwz r4,4(r28)
56264: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
56265: 	// cmplwi cr6,r4,0
56266: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56267: 	// beq cr6,0x82612a1c
56268: 	if (ctx.cr6.eq) goto loc_82612A1C;
56269: 	// addi r3,r31,136
56270: 	ctx.r3.s64 = ctx.r31.s64 + 136;
56271: 	// bl 0x82613330
56272: 	ctx.lr = 0x826129FC;
56273: 	sub_82613330(ctx, base);
56274: 	// or r27,r3,r27
56275: 	ctx.r27.u64 = ctx.r3.u64 | ctx.r27.u64;
56276: 	// cmpwi r3,0
56277: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
56278: 	// bne 0x82612a1c
56279: 	if (!ctx.cr0.eq) goto loc_82612A1C;
56280: 	// lwz r11,132(r31)
56281: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 132);
56282: 	// cmplwi cr6,r11,0
56283: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56284: 	// bne cr6,0x82612a1c
56285: 	if (!ctx.cr6.eq) goto loc_82612A1C;
56286: 	// lwz r3,4(r28)
56287: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
56288: 	// bl 0x826134d8
56289: 	ctx.lr = 0x82612A1C;
56290: 	sub_826134D8(ctx, base);
56291: loc_82612A1C:
56292: 	// lwz r4,8(r28)
56293: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r28.u32 + 8);
56294: 	// cmplwi cr6,r4,0
56295: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56296: 	// beq cr6,0x82612a50
56297: 	if (ctx.cr6.eq) goto loc_82612A50;
56298: 	// addi r3,r31,160
56299: 	ctx.r3.s64 = ctx.r31.s64 + 160;
56300: 	// bl 0x82613330
56301: 	ctx.lr = 0x82612A30;
56302: 	sub_82613330(ctx, base);
56303: 	// or r27,r3,r27
56304: 	ctx.r27.u64 = ctx.r3.u64 | ctx.r27.u64;
56305: 	// cmpwi r3,0
56306: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
56307: 	// bne 0x82612a50
56308: 	if (!ctx.cr0.eq) goto loc_82612A50;
56309: 	// lwz r11,156(r31)
56310: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
56311: 	// cmplwi cr6,r11,0
56312: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56313: 	// bne cr6,0x82612a50
56314: 	if (!ctx.cr6.eq) goto loc_82612A50;
56315: 	// lwz r3,8(r28)
56316: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 8);
56317: 	// bl 0x826134d8
56318: 	ctx.lr = 0x82612A50;
56319: 	sub_826134D8(ctx, base);
56320: loc_82612A50:
56321: 	// lis r11,-16381
56322: 	ctx.r11.s64 = -1073545216;
56323: 	// lwz r4,12(r28)
56324: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r28.u32 + 12);
56325: 	// ori r26,r11,1
56326: 	ctx.r26.u64 = ctx.r11.u64 | 1;
56327: 	// cmplwi cr6,r4,0
56328: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56329: 	// mr r30,r26
56330: 	ctx.r30.u64 = ctx.r26.u64;
56331: 	// mr r29,r26
56332: 	ctx.r29.u64 = ctx.r26.u64;
56333: 	// beq cr6,0x82612a78
56334: 	if (ctx.cr6.eq) goto loc_82612A78;
56335: 	// addi r3,r31,184
56336: 	ctx.r3.s64 = ctx.r31.s64 + 184;
56337: 	// bl 0x82613330
56338: 	ctx.lr = 0x82612A74;
56339: 	sub_82613330(ctx, base);
56340: 	// mr r30,r3
56341: 	ctx.r30.u64 = ctx.r3.u64;
56342: loc_82612A78:
56343: 	// lwz r4,16(r28)
56344: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r28.u32 + 16);
56345: 	// cmplwi cr6,r4,0
56346: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56347: 	// beq cr6,0x82612a90
56348: 	if (ctx.cr6.eq) goto loc_82612A90;
56349: 	// addi r3,r31,208
56350: 	ctx.r3.s64 = ctx.r31.s64 + 208;
56351: 	// bl 0x82613330
56352: 	ctx.lr = 0x82612A8C;
56353: 	sub_82613330(ctx, base);
56354: 	// mr r29,r3
56355: 	ctx.r29.u64 = ctx.r3.u64;
56356: loc_82612A90:
56357: 	// cmpwi cr6,r30,0
56358: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
56359: 	// bne cr6,0x82612ab8
56360: 	if (!ctx.cr6.eq) goto loc_82612AB8;
56361: 	// cmpwi cr6,r29,0
56362: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
56363: 	// bne cr6,0x82612ab8
56364: 	if (!ctx.cr6.eq) goto loc_82612AB8;
56365: 	// lwz r11,180(r31)
56366: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 180);
56367: 	// lwz r10,204(r31)
56368: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 204);
56369: 	// cmplw cr6,r11,r10
56370: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
56371: 	// beq cr6,0x82612ab8
56372: 	if (ctx.cr6.eq) goto loc_82612AB8;
56373: 	// lwz r3,16(r28)
56374: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 16);
56375: 	// bl 0x826134d8
56376: 	ctx.lr = 0x82612AB8;
56377: 	sub_826134D8(ctx, base);
56378: loc_82612AB8:
56379: 	// lwz r4,20(r28)
56380: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r28.u32 + 20);
56381: 	// cmplwi cr6,r4,0
56382: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56383: 	// beq cr6,0x82612aec
56384: 	if (ctx.cr6.eq) goto loc_82612AEC;
56385: 	// addi r3,r31,232
56386: 	ctx.r3.s64 = ctx.r31.s64 + 232;
56387: 	// bl 0x82613330
56388: 	ctx.lr = 0x82612ACC;
56389: 	sub_82613330(ctx, base);
56390: 	// or r27,r3,r27
56391: 	ctx.r27.u64 = ctx.r3.u64 | ctx.r27.u64;
56392: 	// cmpwi r3,0
56393: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
56394: 	// bne 0x82612aec
56395: 	if (!ctx.cr0.eq) goto loc_82612AEC;
56396: 	// lwz r11,228(r31)
56397: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 228);
56398: 	// cmplwi cr6,r11,0
56399: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56400: 	// bne cr6,0x82612aec
56401: 	if (!ctx.cr6.eq) goto loc_82612AEC;
56402: 	// lwz r3,20(r28)
56403: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 20);
56404: 	// bl 0x826134d8
56405: 	ctx.lr = 0x82612AEC;
56406: 	sub_826134D8(ctx, base);
56407: loc_82612AEC:
56408: 	// lwz r4,24(r28)
56409: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r28.u32 + 24);
56410: 	// cmplwi cr6,r4,0
56411: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56412: 	// beq cr6,0x82612b20
56413: 	if (ctx.cr6.eq) goto loc_82612B20;
56414: 	// addi r3,r31,256
56415: 	ctx.r3.s64 = ctx.r31.s64 + 256;
56416: 	// bl 0x82613330
56417: 	ctx.lr = 0x82612B00;
56418: 	sub_82613330(ctx, base);
56419: 	// or r27,r3,r27
56420: 	ctx.r27.u64 = ctx.r3.u64 | ctx.r27.u64;
56421: 	// cmpwi r3,0
56422: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
56423: 	// bne 0x82612b20
56424: 	if (!ctx.cr0.eq) goto loc_82612B20;
56425: 	// lwz r11,252(r31)
56426: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 252);
56427: 	// cmplwi cr6,r11,0
56428: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56429: 	// bne cr6,0x82612b20
56430: 	if (!ctx.cr6.eq) goto loc_82612B20;
56431: 	// lwz r3,24(r28)
56432: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 24);
56433: 	// bl 0x826134d8
56434: 	ctx.lr = 0x82612B20;
56435: 	sub_826134D8(ctx, base);
56436: loc_82612B20:
56437: 	// lwz r4,28(r28)
56438: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r28.u32 + 28);
56439: 	// cmplwi cr6,r4,0
56440: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
56441: 	// beq cr6,0x82612b54
56442: 	if (ctx.cr6.eq) goto loc_82612B54;
56443: 	// addi r3,r31,40
56444: 	ctx.r3.s64 = ctx.r31.s64 + 40;
56445: 	// bl 0x82613330
56446: 	ctx.lr = 0x82612B34;
56447: 	sub_82613330(ctx, base);
56448: 	// or r27,r3,r27
56449: 	ctx.r27.u64 = ctx.r3.u64 | ctx.r27.u64;
56450: 	// cmpwi r3,0
56451: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
56452: 	// bne 0x82612b54
56453: 	if (!ctx.cr0.eq) goto loc_82612B54;
56454: 	// lwz r11,36(r31)
56455: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 36);
56456: 	// cmplwi cr6,r11,0
56457: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56458: 	// bne cr6,0x82612b54
56459: 	if (!ctx.cr6.eq) goto loc_82612B54;
56460: 	// lwz r3,28(r28)
56461: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 28);
56462: 	// bl 0x826134d8
56463: 	ctx.lr = 0x82612B54;
56464: 	sub_826134D8(ctx, base);
56465: loc_82612B54:
56466: 	// lwz r10,32(r28)
56467: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 32);
56468: 	// cmplwi cr6,r10,0
56469: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
56470: 	// beq cr6,0x82612bc8
56471: 	if (ctx.cr6.eq) goto loc_82612BC8;
56472: 	// lwz r3,92(r31)
56473: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 92);
56474: 	// addi r30,r31,88
56475: 	ctx.r30.s64 = ctx.r31.s64 + 88;
56476: 	// lwz r11,96(r31)
56477: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 96);
56478: 	// b 0x82612b80
56479: 	goto loc_82612B80;
56480: loc_82612B70:
56481: 	// lwz r9,0(r3)
56482: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
56483: 	// cmplw cr6,r9,r10
56484: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r10.u32, ctx.xer);
56485: 	// beq cr6,0x82612b88
56486: 	if (ctx.cr6.eq) goto loc_82612B88;
56487: 	// addi r3,r3,4
56488: 	ctx.r3.s64 = ctx.r3.s64 + 4;
56489: loc_82612B80:
56490: 	// cmplw cr6,r3,r11
56491: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r11.u32, ctx.xer);
56492: 	// bne cr6,0x82612b70
56493: 	if (!ctx.cr6.eq) goto loc_82612B70;
56494: loc_82612B88:
56495: 	// cmplw cr6,r3,r11
56496: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r11.u32, ctx.xer);
56497: 	// bne cr6,0x82612b98
56498: 	if (!ctx.cr6.eq) goto loc_82612B98;
56499: 	// mr r11,r26
56500: 	ctx.r11.u64 = ctx.r26.u64;
56501: 	// b 0x82612bc4
56502: 	goto loc_82612BC4;
56503: loc_82612B98:
56504: 	// addi r5,r3,4
56505: 	ctx.r5.s64 = ctx.r3.s64 + 4;
56506: 	// subf r11,r5,r11
56507: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r5.u64;
56508: 	// srawi. r11,r11,2
56509: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
56510: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
56511: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
56512: 	// ble 0x82612bb4
56513: 	if (!ctx.cr0.gt) goto loc_82612BB4;
56514: 	// rlwinm r4,r11,2,0,29
56515: 	ctx.r4.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
56516: 	// mr r6,r4
56517: 	ctx.r6.u64 = ctx.r4.u64;
56518: 	// bl 0x82755080
56519: 	ctx.lr = 0x82612BB4;
56520: 	sub_82755080(ctx, base);
56521: loc_82612BB4:
56522: 	// lwz r10,8(r30)
56523: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
56524: 	// li r11,0
56525: 	ctx.r11.s64 = 0;
56526: 	// addi r10,r10,-4
56527: 	ctx.r10.s64 = ctx.r10.s64 + -4;
56528: 	// stw r10,8(r30)
56529: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r10.u32);
56530: loc_82612BC4:
56531: 	// or r27,r11,r27
56532: 	ctx.r27.u64 = ctx.r11.u64 | ctx.r27.u64;
56533: loc_82612BC8:
56534: 	// lwz r10,36(r28)
56535: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 36);
56536: 	// cmplwi cr6,r10,0
56537: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
56538: 	// beq cr6,0x82612c3c
56539: 	if (ctx.cr6.eq) goto loc_82612C3C;
56540: 	// lwz r3,116(r31)
56541: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 116);
56542: 	// addi r30,r31,112
56543: 	ctx.r30.s64 = ctx.r31.s64 + 112;
56544: 	// lwz r11,120(r31)
56545: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 120);
56546: 	// b 0x82612bf4
56547: 	goto loc_82612BF4;
56548: loc_82612BE4:
56549: 	// lwz r9,0(r3)
56550: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
56551: 	// cmplw cr6,r9,r10
56552: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r10.u32, ctx.xer);
56553: 	// beq cr6,0x82612bfc
56554: 	if (ctx.cr6.eq) goto loc_82612BFC;
56555: 	// addi r3,r3,4
56556: 	ctx.r3.s64 = ctx.r3.s64 + 4;
56557: loc_82612BF4:
56558: 	// cmplw cr6,r3,r11
56559: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r11.u32, ctx.xer);
56560: 	// bne cr6,0x82612be4
56561: 	if (!ctx.cr6.eq) goto loc_82612BE4;
56562: loc_82612BFC:
56563: 	// cmplw cr6,r3,r11
56564: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r11.u32, ctx.xer);
56565: 	// bne cr6,0x82612c0c
56566: 	if (!ctx.cr6.eq) goto loc_82612C0C;
56567: 	// mr r11,r26
56568: 	ctx.r11.u64 = ctx.r26.u64;
56569: 	// b 0x82612c38
56570: 	goto loc_82612C38;
56571: loc_82612C0C:
56572: 	// addi r5,r3,4
56573: 	ctx.r5.s64 = ctx.r3.s64 + 4;
56574: 	// subf r11,r5,r11
56575: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r5.u64;
56576: 	// srawi. r11,r11,2
56577: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
56578: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
56579: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
56580: 	// ble 0x82612c28
56581: 	if (!ctx.cr0.gt) goto loc_82612C28;
56582: 	// rlwinm r4,r11,2,0,29
56583: 	ctx.r4.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
56584: 	// mr r6,r4
56585: 	ctx.r6.u64 = ctx.r4.u64;
56586: 	// bl 0x82755080
56587: 	ctx.lr = 0x82612C28;
56588: 	sub_82755080(ctx, base);
56589: loc_82612C28:
56590: 	// lwz r10,8(r30)
56591: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
56592: 	// li r11,0
56593: 	ctx.r11.s64 = 0;
56594: 	// addi r10,r10,-4
56595: 	ctx.r10.s64 = ctx.r10.s64 + -4;
56596: 	// stw r10,8(r30)
56597: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r10.u32);
56598: loc_82612C38:
56599: 	// or r27,r11,r27
56600: 	ctx.r27.u64 = ctx.r11.u64 | ctx.r27.u64;
56601: loc_82612C3C:
56602: 	// mr r3,r27
56603: 	ctx.r3.u64 = ctx.r27.u64;
56604: 	// addi r1,r1,144
56605: 	ctx.r1.s64 = ctx.r1.s64 + 144;
56606: 	// b 0x82756700
56607: 	__restgprlr_26(ctx, base);
56608: 	return;
56609: }

--- sub_826632B0 harmonyrecomp_recomp.40.cpp:54781-55027, heuristic score 80 ---
54781: DEFINE_REX_FUNC(sub_826632B0) {
54782: 	REX_FUNC_PROLOGUE();
54783: 	uint32_t ea{};
54784: 	// mflr r12
54785: 	ctx.r12.u64 = ctx.lr;
54786: 	// bl 0x827566bc
54787: 	ctx.lr = 0x826632B8;
54788: 	__savegprlr_29(ctx, base);
54789: 	// stwu r1,-160(r1)
54790: 	ea = -160 + ctx.r1.u32;
54791: 	REX_STORE_U32(ea, ctx.r1.u32);
54792: 	ctx.r1.u32 = ea;
54793: 	// lwz r11,52(r3)
54794: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 52);
54795: 	// mr r29,r3
54796: 	ctx.r29.u64 = ctx.r3.u64;
54797: 	// mr r31,r4
54798: 	ctx.r31.u64 = ctx.r4.u64;
54799: 	// addi r3,r11,44
54800: 	ctx.r3.s64 = ctx.r11.s64 + 44;
54801: 	// lwz r11,44(r11)
54802: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
54803: 	// lwz r11,8(r11)
54804: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
54805: 	// mtctr r11
54806: 	ctx.ctr.u64 = ctx.r11.u64;
54807: 	// bctrl 
54808: 	ctx.lr = 0x826632DC;
54809: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
54810: 	// bl 0x82872c1c
54811: 	ctx.lr = 0x826632E0;
54812: 	__imp__KeGetCurrentProcessType(ctx, base);
54813: 	// lhz r11,172(r29)
54814: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r29.u32 + 172);
54815: 	// li r30,1
54816: 	ctx.r30.s64 = 1;
54817: 	// cmplwi cr6,r11,2
54818: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 2, ctx.xer);
54819: 	// bne cr6,0x82663308
54820: 	if (!ctx.cr6.eq) goto loc_82663308;
54821: 	// lwz r11,160(r29)
54822: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 160);
54823: 	// lwz r10,64(r29)
54824: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r29.u32 + 64);
54825: 	// rlwinm r11,r11,1,0,30
54826: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 1) & 0xFFFFFFFE;
54827: 	// twllei r10,0
54828: 	if (ctx.r10.s32 == 0 || ctx.r10.u32 < 0u) ppc_trap(ctx, base, 0);
54829: 	// divwu r11,r11,r10
54830: 	ctx.r11.u64 = uint32_t(ctx.r10.u32 ? ctx.r11.u32 / ctx.r10.u32 : 0);
54831: 	// addi r30,r11,-12
54832: 	ctx.r30.s64 = ctx.r11.s64 + -12;
54833: loc_82663308:
54834: 	// li r5,36
54835: 	ctx.r5.s64 = 36;
54836: 	// li r4,0
54837: 	ctx.r4.s64 = 0;
54838: 	// addi r3,r1,84
54839: 	ctx.r3.s64 = ctx.r1.s64 + 84;
54840: 	// bl 0x82756d30
54841: 	ctx.lr = 0x82663318;
54842: 	rexcrt_memset(ctx, base);
54843: 	// lwz r11,12(r31)
54844: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 12);
54845: 	// lwz r9,4(r31)
54846: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
54847: 	// twllei r30,0
54848: 	if (ctx.r30.s32 == 0 || ctx.r30.u32 < 0u) ppc_trap(ctx, base, 0);
54849: 	// divwu r7,r11,r30
54850: 	ctx.r7.u64 = uint32_t(ctx.r30.u32 ? ctx.r11.u32 / ctx.r30.u32 : 0);
54851: 	// lwz r8,0(r31)
54852: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
54853: 	// lwz r6,8(r31)
54854: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
54855: 	// lwz r5,32(r31)
54856: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r31.u32 + 32);
54857: 	// lwz r11,160(r29)
54858: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 160);
54859: 	// lwz r10,16(r31)
54860: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 16);
54861: 	// mullw r7,r7,r11
54862: 	ctx.r7.s64 = int64_t(ctx.r7.s32) * int64_t(ctx.r11.s32);
54863: 	// stw r9,92(r1)
54864: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r9.u32);
54865: 	// stw r8,88(r1)
54866: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r8.u32);
54867: 	// stw r7,96(r1)
54868: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r7.u32);
54869: 	// stw r6,80(r1)
54870: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r6.u32);
54871: 	// stw r5,84(r1)
54872: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r5.u32);
54873: 	// cmplwi cr6,r10,0
54874: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
54875: 	// beq cr6,0x8266336c
54876: 	if (ctx.cr6.eq) goto loc_8266336C;
54877: 	// divwu r10,r10,r30
54878: 	ctx.r10.u64 = uint32_t(ctx.r30.u32 ? ctx.r10.u32 / ctx.r30.u32 : 0);
54879: 	// twllei r30,0
54880: 	if (ctx.r30.s32 == 0 || ctx.r30.u32 < 0u) ppc_trap(ctx, base, 0);
54881: 	// mullw r8,r10,r11
54882: 	ctx.r8.s64 = int64_t(ctx.r10.s32) * int64_t(ctx.r11.s32);
54883: 	// b 0x82663370
54884: 	goto loc_82663370;
54885: loc_8266336C:
54886: 	// subf r8,r7,r9
54887: 	ctx.r8.u64 = ctx.r9.u64 - ctx.r7.u64;
54888: loc_82663370:
54889: 	// lwz r6,28(r31)
54890: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 28);
54891: 	// stw r8,100(r1)
54892: 	REX_STORE_U32(ctx.r1.u32 + 100, ctx.r8.u32);
54893: 	// cmplwi cr6,r6,0
54894: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 0, ctx.xer);
54895: 	// beq cr6,0x826633c0
54896: 	if (ctx.cr6.eq) goto loc_826633C0;
54897: 	// lwz r9,20(r31)
54898: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 20);
54899: 	// twllei r30,0
54900: 	if (ctx.r30.s32 == 0 || ctx.r30.u32 < 0u) ppc_trap(ctx, base, 0);
54901: 	// lwz r10,24(r31)
54902: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
54903: 	// divwu r9,r9,r30
54904: 	ctx.r9.u64 = uint32_t(ctx.r30.u32 ? ctx.r9.u32 / ctx.r30.u32 : 0);
54905: 	// cmplwi cr6,r10,0
54906: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
54907: 	// mullw r9,r9,r11
54908: 	ctx.r9.s64 = int64_t(ctx.r9.s32) * int64_t(ctx.r11.s32);
54909: 	// stw r9,104(r1)
54910: 	REX_STORE_U32(ctx.r1.u32 + 104, ctx.r9.u32);
54911: 	// beq cr6,0x826633b0
54912: 	if (ctx.cr6.eq) goto loc_826633B0;
54913: 	// divwu r10,r10,r30
54914: 	ctx.r10.u64 = uint32_t(ctx.r30.u32 ? ctx.r10.u32 / ctx.r30.u32 : 0);
54915: 	// twllei r30,0
54916: 	if (ctx.r30.s32 == 0 || ctx.r30.u32 < 0u) ppc_trap(ctx, base, 0);
54917: 	// mullw r11,r10,r11
54918: 	ctx.r11.s64 = int64_t(ctx.r10.s32) * int64_t(ctx.r11.s32);
54919: 	// b 0x826633b8
54920: 	goto loc_826633B8;
54921: loc_826633B0:
54922: 	// subf r11,r9,r8
54923: 	ctx.r11.u64 = ctx.r8.u64 - ctx.r9.u64;
54924: 	// add r11,r11,r7
54925: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r7.u64;
54926: loc_826633B8:
54927: 	// stw r11,108(r1)
54928: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r11.u32);
54929: 	// stw r6,112(r1)
54930: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r6.u32);
54931: loc_826633C0:
54932: 	// addi r30,r29,148
54933: 	ctx.r30.s64 = ctx.r29.s64 + 148;
54934: loc_826633C4:
54935: 	// mfmsr r10
54936: 	std::atomic_thread_fence(std::memory_order_seq_cst);
54937: 	ctx.r10.u64 = REX_CHECK_GLOBAL_LOCK();
54938: 	// mtmsrd r13,1
54939: 	std::atomic_thread_fence(std::memory_order_seq_cst);
54940: 	ctx.msr = (ctx.r13.u32 & 0x8020) | (ctx.msr & ~0x8020);
54941: 	REX_ENTER_GLOBAL_LOCK();
54942: 	// lwarx r11,0,r30
54943: 	ea = ctx.r30.u32;
54944: 	ctx.reserved.u32 = *(uint32_t*)REX_RAW_ADDR(ea);
54945: 	ctx.r11.u64 = __builtin_bswap32(ctx.reserved.u32);
54946: 	// addi r11,r11,1
54947: 	ctx.r11.s64 = ctx.r11.s64 + 1;
54948: 	// stwcx. r11,0,r30
54949: 	ea = ctx.r30.u32;
54950: 	ctx.cr0.lt = 0;
54951: 	ctx.cr0.gt = 0;
54952: 	ctx.cr0.eq = __sync_bool_compare_and_swap(reinterpret_cast<uint32_t*>(REX_RAW_ADDR(ea)), ctx.reserved.s32, __builtin_bswap32(ctx.r11.s32));
54953: 	ctx.cr0.so = ctx.xer.so;
54954: 	// mtmsrd r10,1
54955: 	std::atomic_thread_fence(std::memory_order_seq_cst);
54956: 	ctx.msr = (ctx.r10.u32 & 0x8020) | (ctx.msr & ~0x8020);
54957: 	REX_LEAVE_GLOBAL_LOCK();
54958: 	// bne 0x826633c4
54959: 	if (!ctx.cr0.eq) goto loc_826633C4;
54960: 	// lwz r3,144(r29)
54961: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + 144);
54962: 	// li r5,0
54963: 	ctx.r5.s64 = 0;
54964: 	// addi r4,r1,80
54965: 	ctx.r4.s64 = ctx.r1.s64 + 80;
54966: 	// lwz r11,0(r3)
54967: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
54968: 	// lwz r11,28(r11)
54969: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
54970: 	// mtctr r11
54971: 	ctx.ctr.u64 = ctx.r11.u64;
54972: 	// bctrl 
54973: 	ctx.lr = 0x826633FC;
54974: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
54975: 	// mr. r31,r3
54976: 	ctx.r31.u64 = ctx.r3.u64;
54977: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
54978: 	// bge 0x82663420
54979: 	if (!ctx.cr0.lt) goto loc_82663420;
54980: loc_82663404:
54981: 	// mfmsr r10
54982: 	std::atomic_thread_fence(std::memory_order_seq_cst);
54983: 	ctx.r10.u64 = REX_CHECK_GLOBAL_LOCK();
54984: 	// mtmsrd r13,1
54985: 	std::atomic_thread_fence(std::memory_order_seq_cst);
54986: 	ctx.msr = (ctx.r13.u32 & 0x8020) | (ctx.msr & ~0x8020);
54987: 	REX_ENTER_GLOBAL_LOCK();
54988: 	// lwarx r11,0,r30
54989: 	ea = ctx.r30.u32;
54990: 	ctx.reserved.u32 = *(uint32_t*)REX_RAW_ADDR(ea);
54991: 	ctx.r11.u64 = __builtin_bswap32(ctx.reserved.u32);
54992: 	// addi r11,r11,-1
54993: 	ctx.r11.s64 = ctx.r11.s64 + -1;
54994: 	// stwcx. r11,0,r30
54995: 	ea = ctx.r30.u32;
54996: 	ctx.cr0.lt = 0;
54997: 	ctx.cr0.gt = 0;
54998: 	ctx.cr0.eq = __sync_bool_compare_and_swap(reinterpret_cast<uint32_t*>(REX_RAW_ADDR(ea)), ctx.reserved.s32, __builtin_bswap32(ctx.r11.s32));
54999: 	ctx.cr0.so = ctx.xer.so;
55000: 	// mtmsrd r10,1
55001: 	std::atomic_thread_fence(std::memory_order_seq_cst);
55002: 	ctx.msr = (ctx.r10.u32 & 0x8020) | (ctx.msr & ~0x8020);
55003: 	REX_LEAVE_GLOBAL_LOCK();
55004: 	// bne 0x82663404
55005: 	if (!ctx.cr0.eq) goto loc_82663404;
55006: loc_82663420:
55007: 	// lwz r11,52(r29)
55008: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 52);
55009: 	// addi r3,r11,44
55010: 	ctx.r3.s64 = ctx.r11.s64 + 44;
55011: 	// lwz r11,44(r11)
55012: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
55013: 	// lwz r11,20(r11)
55014: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 20);
55015: 	// mtctr r11
55016: 	ctx.ctr.u64 = ctx.r11.u64;
55017: 	// bctrl 
55018: 	ctx.lr = 0x82663438;
55019: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
55020: 	// mr r3,r31
55021: 	ctx.r3.u64 = ctx.r31.u64;
55022: 	// addi r1,r1,160
55023: 	ctx.r1.s64 = ctx.r1.s64 + 160;
55024: 	// b 0x8275670c
55025: 	__restgprlr_29(ctx, base);
55026: 	return;
55027: }

--- sub_82673758 harmonyrecomp_recomp.41.cpp:22352-23361, heuristic score 80 ---
22352: DEFINE_REX_FUNC(sub_82673758) {
22353: 	REX_FUNC_PROLOGUE();
22354: 	PPCRegister temp{};
22355: 	uint32_t ea{};
22356: 	// mflr r12
22357: 	ctx.r12.u64 = ctx.lr;
22358: 	// bl 0x82756694
22359: 	ctx.lr = 0x82673760;
22360: 	__savegprlr_19(ctx, base);
22361: 	// addi r12,r1,-112
22362: 	ctx.r12.s64 = ctx.r1.s64 + -112;
22363: 	// bl 0x827576c4
22364: 	ctx.lr = 0x82673768;
22365: 	__savefpr_27(ctx, base);
22366: 	// stwu r1,-240(r1)
22367: 	ea = -240 + ctx.r1.u32;
22368: 	REX_STORE_U32(ea, ctx.r1.u32);
22369: 	ctx.r1.u32 = ea;
22370: 	// lwz r11,0(r3)
22371: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
22372: 	// mr r30,r3
22373: 	ctx.r30.u64 = ctx.r3.u64;
22374: 	// lwz r10,352(r3)
22375: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 352);
22376: 	// mr r29,r4
22377: 	ctx.r29.u64 = ctx.r4.u64;
22378: 	// lwz r19,360(r3)
22379: 	ctx.r19.u64 = REX_LOAD_U32(ctx.r3.u32 + 360);
22380: 	// mr r28,r6
22381: 	ctx.r28.u64 = ctx.r6.u64;
22382: 	// lwz r31,384(r3)
22383: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r3.u32 + 384);
22384: 	// cmpwi cr6,r10,0
22385: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
22386: 	// lhz r23,34(r11)
22387: 	ctx.r23.u64 = REX_LOAD_U16(ctx.r11.u32 + 34);
22388: 	// beq cr6,0x82673dac
22389: 	if (ctx.cr6.eq) goto loc_82673DAC;
22390: 	// lwz r11,424(r3)
22391: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 424);
22392: 	// cmpwi cr6,r11,0
22393: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
22394: 	// beq cr6,0x826737a4
22395: 	if (ctx.cr6.eq) goto loc_826737A4;
22396: 	// li r19,6
22397: 	ctx.r19.s64 = 6;
22398: loc_826737A4:
22399: 	// cmpwi cr6,r23,6
22400: 	ctx.cr6.compare<int32_t>(ctx.r23.s32, 6, ctx.xer);
22401: 	// bne cr6,0x826739dc
22402: 	if (!ctx.cr6.eq) goto loc_826739DC;
22403: 	// cmpwi cr6,r19,2
22404: 	ctx.cr6.compare<int32_t>(ctx.r19.s32, 2, ctx.xer);
22405: 	// bne cr6,0x826739dc
22406: 	if (!ctx.cr6.eq) goto loc_826739DC;
22407: 	// lwz r11,372(r30)
22408: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
22409: 	// li r10,0
22410: 	ctx.r10.s64 = 0;
22411: 	// cmpwi cr6,r5,4
22412: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 4, ctx.xer);
22413: 	// lwz r9,0(r11)
22414: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
22415: 	// lwz r8,4(r11)
22416: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
22417: 	// lfs f0,0(r9)
22418: 	ctx.fpscr.disableFlushMode();
22419: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 0);
22420: 	ctx.f0.f64 = double(temp.f32);
22421: 	// lfs f13,4(r9)
22422: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 4);
22423: 	ctx.f13.f64 = double(temp.f32);
22424: 	// lfs f12,8(r9)
22425: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 8);
22426: 	ctx.f12.f64 = double(temp.f32);
22427: 	// lfs f11,12(r9)
22428: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 12);
22429: 	ctx.f11.f64 = double(temp.f32);
22430: 	// lfs f10,16(r9)
22431: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 16);
22432: 	ctx.f10.f64 = double(temp.f32);
22433: 	// lfs f9,20(r9)
22434: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 20);
22435: 	ctx.f9.f64 = double(temp.f32);
22436: 	// lfs f8,0(r8)
22437: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 0);
22438: 	ctx.f8.f64 = double(temp.f32);
22439: 	// lfs f7,4(r8)
22440: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 4);
22441: 	ctx.f7.f64 = double(temp.f32);
22442: 	// lfs f6,8(r8)
22443: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 8);
22444: 	ctx.f6.f64 = double(temp.f32);
22445: 	// lfs f5,12(r8)
22446: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 12);
22447: 	ctx.f5.f64 = double(temp.f32);
22448: 	// lfs f4,16(r8)
22449: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 16);
22450: 	ctx.f4.f64 = double(temp.f32);
22451: 	// lfs f3,20(r8)
22452: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 20);
22453: 	ctx.f3.f64 = double(temp.f32);
22454: 	// blt cr6,0x8267395c
22455: 	if (ctx.cr6.lt) goto loc_8267395C;
22456: 	// addi r11,r5,-4
22457: 	ctx.r11.s64 = ctx.r5.s64 + -4;
22458: 	// rlwinm r11,r11,30,2,31
22459: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 30) & 0x3FFFFFFF;
22460: 	// addi r11,r11,1
22461: 	ctx.r11.s64 = ctx.r11.s64 + 1;
22462: 	// rlwinm r10,r11,2,0,29
22463: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
22464: 	// mtctr r11
22465: 	ctx.ctr.u64 = ctx.r11.u64;
22466: loc_82673810:
22467: 	// lfs f2,16(r29)
22468: 	ctx.fpscr.disableFlushMode();
22469: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 16);
22470: 	ctx.f2.f64 = double(temp.f32);
22471: 	// fmuls f1,f2,f10
22472: 	ctx.f1.f64 = double(float(ctx.f2.f64 * ctx.f10.f64));
22473: 	// lfs f31,20(r29)
22474: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 20);
22475: 	ctx.f31.f64 = double(temp.f32);
22476: 	// fmuls f2,f2,f4
22477: 	ctx.f2.f64 = double(float(ctx.f2.f64 * ctx.f4.f64));
22478: 	// lfs f30,12(r29)
22479: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 12);
22480: 	ctx.f30.f64 = double(temp.f32);
22481: 	// lfs f29,8(r29)
22482: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 8);
22483: 	ctx.f29.f64 = double(temp.f32);
22484: 	// lfs f28,4(r29)
22485: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 4);
22486: 	ctx.f28.f64 = double(temp.f32);
22487: 	// lfs f27,0(r29)
22488: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 0);
22489: 	ctx.f27.f64 = double(temp.f32);
22490: 	// fmadds f1,f31,f9,f1
22491: 	ctx.f1.f64 = double(float(std::fma(ctx.f31.f64, ctx.f9.f64, ctx.f1.f64)));
22492: 	// fmadds f2,f31,f3,f2
22493: 	ctx.f2.f64 = double(float(std::fma(ctx.f31.f64, ctx.f3.f64, ctx.f2.f64)));
22494: 	// fmadds f1,f30,f11,f1
22495: 	ctx.f1.f64 = double(float(std::fma(ctx.f30.f64, ctx.f11.f64, ctx.f1.f64)));
22496: 	// fmadds f2,f30,f5,f2
22497: 	ctx.f2.f64 = double(float(std::fma(ctx.f30.f64, ctx.f5.f64, ctx.f2.f64)));
22498: 	// fmadds f1,f29,f12,f1
22499: 	ctx.f1.f64 = double(float(std::fma(ctx.f29.f64, ctx.f12.f64, ctx.f1.f64)));
22500: 	// fmadds f2,f29,f6,f2
22501: 	ctx.f2.f64 = double(float(std::fma(ctx.f29.f64, ctx.f6.f64, ctx.f2.f64)));
22502: 	// fmadds f1,f28,f13,f1
22503: 	ctx.f1.f64 = double(float(std::fma(ctx.f28.f64, ctx.f13.f64, ctx.f1.f64)));
22504: 	// fmadds f2,f28,f7,f2
22505: 	ctx.f2.f64 = double(float(std::fma(ctx.f28.f64, ctx.f7.f64, ctx.f2.f64)));
22506: 	// fmadds f1,f27,f0,f1
22507: 	ctx.f1.f64 = double(float(std::fma(ctx.f27.f64, ctx.f0.f64, ctx.f1.f64)));
22508: 	// stfs f1,0(r28)
22509: 	temp.f32 = float(ctx.f1.f64);
22510: 	REX_STORE_U32(ctx.r28.u32 + 0, temp.u32);
22511: 	// fmadds f2,f27,f8,f2
22512: 	ctx.f2.f64 = double(float(std::fma(ctx.f27.f64, ctx.f8.f64, ctx.f2.f64)));
22513: 	// stfs f2,4(r28)
22514: 	temp.f32 = float(ctx.f2.f64);
22515: 	REX_STORE_U32(ctx.r28.u32 + 4, temp.u32);
22516: 	// lfs f1,44(r29)
22517: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 44);
22518: 	ctx.f1.f64 = double(temp.f32);
22519: 	// lfs f2,36(r29)
22520: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 36);
22521: 	ctx.f2.f64 = double(temp.f32);
22522: 	// lfs f31,32(r29)
22523: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 32);
22524: 	ctx.f31.f64 = double(temp.f32);
22525: 	// lfs f30,40(r29)
22526: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 40);
22527: 	ctx.f30.f64 = double(temp.f32);
22528: 	// fmuls f29,f30,f10
22529: 	ctx.f29.f64 = double(float(ctx.f30.f64 * ctx.f10.f64));
22530: 	// fmuls f30,f30,f4
22531: 	ctx.f30.f64 = double(float(ctx.f30.f64 * ctx.f4.f64));
22532: 	// lfs f28,24(r29)
22533: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 24);
22534: 	ctx.f28.f64 = double(temp.f32);
22535: 	// fmadds f29,f1,f9,f29
22536: 	ctx.f29.f64 = double(float(std::fma(ctx.f1.f64, ctx.f9.f64, ctx.f29.f64)));
22537: 	// lfs f27,28(r29)
22538: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 28);
22539: 	ctx.f27.f64 = double(temp.f32);
22540: 	// fmadds f1,f1,f3,f30
22541: 	ctx.f1.f64 = double(float(std::fma(ctx.f1.f64, ctx.f3.f64, ctx.f30.f64)));
22542: 	// fmadds f30,f2,f11,f29
22543: 	ctx.f30.f64 = double(float(std::fma(ctx.f2.f64, ctx.f11.f64, ctx.f29.f64)));
22544: 	// fmadds f2,f2,f5,f1
22545: 	ctx.f2.f64 = double(float(std::fma(ctx.f2.f64, ctx.f5.f64, ctx.f1.f64)));
22546: 	// fmadds f1,f31,f12,f30
22547: 	ctx.f1.f64 = double(float(std::fma(ctx.f31.f64, ctx.f12.f64, ctx.f30.f64)));
22548: 	// fmadds f2,f31,f6,f2
22549: 	ctx.f2.f64 = double(float(std::fma(ctx.f31.f64, ctx.f6.f64, ctx.f2.f64)));
22550: 	// fmadds f1,f27,f13,f1
22551: 	ctx.f1.f64 = double(float(std::fma(ctx.f27.f64, ctx.f13.f64, ctx.f1.f64)));
22552: 	// fmadds f2,f27,f7,f2
22553: 	ctx.f2.f64 = double(float(std::fma(ctx.f27.f64, ctx.f7.f64, ctx.f2.f64)));
22554: 	// fmadds f1,f28,f0,f1
22555: 	ctx.f1.f64 = double(float(std::fma(ctx.f28.f64, ctx.f0.f64, ctx.f1.f64)));
22556: 	// stfs f1,8(r28)
22557: 	temp.f32 = float(ctx.f1.f64);
22558: 	REX_STORE_U32(ctx.r28.u32 + 8, temp.u32);
22559: 	// fmadds f2,f28,f8,f2
22560: 	ctx.f2.f64 = double(float(std::fma(ctx.f28.f64, ctx.f8.f64, ctx.f2.f64)));
22561: 	// stfs f2,12(r28)
22562: 	temp.f32 = float(ctx.f2.f64);
22563: 	REX_STORE_U32(ctx.r28.u32 + 12, temp.u32);
22564: 	// lfs f1,68(r29)
22565: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 68);
22566: 	ctx.f1.f64 = double(temp.f32);
22567: 	// lfs f2,60(r29)
22568: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 60);
22569: 	ctx.f2.f64 = double(temp.f32);
22570: 	// lfs f31,56(r29)
22571: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 56);
22572: 	ctx.f31.f64 = double(temp.f32);
22573: 	// lfs f30,64(r29)
22574: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 64);
22575: 	ctx.f30.f64 = double(temp.f32);
22576: 	// fmuls f29,f30,f10
22577: 	ctx.f29.f64 = double(float(ctx.f30.f64 * ctx.f10.f64));
22578: 	// fmuls f30,f30,f4
22579: 	ctx.f30.f64 = double(float(ctx.f30.f64 * ctx.f4.f64));
22580: 	// lfs f28,48(r29)
22581: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 48);
22582: 	ctx.f28.f64 = double(temp.f32);
22583: 	// fmadds f29,f1,f9,f29
22584: 	ctx.f29.f64 = double(float(std::fma(ctx.f1.f64, ctx.f9.f64, ctx.f29.f64)));
22585: 	// lfs f27,52(r29)
22586: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 52);
22587: 	ctx.f27.f64 = double(temp.f32);
22588: 	// fmadds f1,f1,f3,f30
22589: 	ctx.f1.f64 = double(float(std::fma(ctx.f1.f64, ctx.f3.f64, ctx.f30.f64)));
22590: 	// fmadds f30,f2,f11,f29
22591: 	ctx.f30.f64 = double(float(std::fma(ctx.f2.f64, ctx.f11.f64, ctx.f29.f64)));
22592: 	// fmadds f2,f2,f5,f1
22593: 	ctx.f2.f64 = double(float(std::fma(ctx.f2.f64, ctx.f5.f64, ctx.f1.f64)));
22594: 	// fmadds f1,f31,f12,f30
22595: 	ctx.f1.f64 = double(float(std::fma(ctx.f31.f64, ctx.f12.f64, ctx.f30.f64)));
22596: 	// fmadds f2,f31,f6,f2
22597: 	ctx.f2.f64 = double(float(std::fma(ctx.f31.f64, ctx.f6.f64, ctx.f2.f64)));
22598: 	// fmadds f1,f27,f13,f1
22599: 	ctx.f1.f64 = double(float(std::fma(ctx.f27.f64, ctx.f13.f64, ctx.f1.f64)));
22600: 	// fmadds f2,f27,f7,f2
22601: 	ctx.f2.f64 = double(float(std::fma(ctx.f27.f64, ctx.f7.f64, ctx.f2.f64)));
22602: 	// fmadds f1,f28,f0,f1
22603: 	ctx.f1.f64 = double(float(std::fma(ctx.f28.f64, ctx.f0.f64, ctx.f1.f64)));
22604: 	// stfs f1,16(r28)
22605: 	temp.f32 = float(ctx.f1.f64);
22606: 	REX_STORE_U32(ctx.r28.u32 + 16, temp.u32);
22607: 	// fmadds f2,f28,f8,f2
22608: 	ctx.f2.f64 = double(float(std::fma(ctx.f28.f64, ctx.f8.f64, ctx.f2.f64)));
22609: 	// stfs f2,20(r28)
22610: 	temp.f32 = float(ctx.f2.f64);
22611: 	REX_STORE_U32(ctx.r28.u32 + 20, temp.u32);
22612: 	// lfs f1,92(r29)
22613: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 92);
22614: 	ctx.f1.f64 = double(temp.f32);
22615: 	// lfs f2,84(r29)
22616: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 84);
22617: 	ctx.f2.f64 = double(temp.f32);
22618: 	// lfs f31,80(r29)
22619: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 80);
22620: 	ctx.f31.f64 = double(temp.f32);
22621: 	// lfs f30,88(r29)
22622: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 88);
22623: 	ctx.f30.f64 = double(temp.f32);
22624: 	// fmuls f29,f30,f10
22625: 	ctx.f29.f64 = double(float(ctx.f30.f64 * ctx.f10.f64));
22626: 	// fmuls f30,f30,f4
22627: 	ctx.f30.f64 = double(float(ctx.f30.f64 * ctx.f4.f64));
22628: 	// lfs f28,72(r29)
22629: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 72);
22630: 	ctx.f28.f64 = double(temp.f32);
22631: 	// fmadds f29,f1,f9,f29
22632: 	ctx.f29.f64 = double(float(std::fma(ctx.f1.f64, ctx.f9.f64, ctx.f29.f64)));
22633: 	// lfs f27,76(r29)
22634: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 76);
22635: 	ctx.f27.f64 = double(temp.f32);
22636: 	// addi r29,r29,96
22637: 	ctx.r29.s64 = ctx.r29.s64 + 96;
22638: 	// fmadds f1,f1,f3,f30
22639: 	ctx.f1.f64 = double(float(std::fma(ctx.f1.f64, ctx.f3.f64, ctx.f30.f64)));
22640: 	// fmadds f30,f2,f11,f29
22641: 	ctx.f30.f64 = double(float(std::fma(ctx.f2.f64, ctx.f11.f64, ctx.f29.f64)));
22642: 	// fmadds f2,f2,f5,f1
22643: 	ctx.f2.f64 = double(float(std::fma(ctx.f2.f64, ctx.f5.f64, ctx.f1.f64)));
22644: 	// fmadds f1,f31,f12,f30
22645: 	ctx.f1.f64 = double(float(std::fma(ctx.f31.f64, ctx.f12.f64, ctx.f30.f64)));
22646: 	// fmadds f2,f31,f6,f2
22647: 	ctx.f2.f64 = double(float(std::fma(ctx.f31.f64, ctx.f6.f64, ctx.f2.f64)));
22648: 	// fmadds f1,f27,f13,f1
22649: 	ctx.f1.f64 = double(float(std::fma(ctx.f27.f64, ctx.f13.f64, ctx.f1.f64)));
22650: 	// fmadds f2,f27,f7,f2
22651: 	ctx.f2.f64 = double(float(std::fma(ctx.f27.f64, ctx.f7.f64, ctx.f2.f64)));
22652: 	// fmadds f1,f28,f0,f1
22653: 	ctx.f1.f64 = double(float(std::fma(ctx.f28.f64, ctx.f0.f64, ctx.f1.f64)));
22654: 	// stfs f1,24(r28)
22655: 	temp.f32 = float(ctx.f1.f64);
22656: 	REX_STORE_U32(ctx.r28.u32 + 24, temp.u32);
22657: 	// fmadds f2,f28,f8,f2
22658: 	ctx.f2.f64 = double(float(std::fma(ctx.f28.f64, ctx.f8.f64, ctx.f2.f64)));
22659: 	// stfs f2,28(r28)
22660: 	temp.f32 = float(ctx.f2.f64);
22661: 	REX_STORE_U32(ctx.r28.u32 + 28, temp.u32);
22662: 	// addi r28,r28,32
22663: 	ctx.r28.s64 = ctx.r28.s64 + 32;
22664: 	// bdnz 0x82673810
22665: 	--ctx.ctr.u64;
22666: 	if (ctx.ctr.u32 != 0) goto loc_82673810;
22667: loc_8267395C:
22668: 	// cmpw cr6,r10,r5
22669: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r5.s32, ctx.xer);
22670: 	// bge cr6,0x82673dac
22671: 	if (!ctx.cr6.lt) goto loc_82673DAC;
22672: 	// subf r9,r10,r5
22673: 	ctx.r9.u64 = ctx.r5.u64 - ctx.r10.u64;
22674: 	// addi r10,r28,-4
22675: 	ctx.r10.s64 = ctx.r28.s64 + -4;
22676: 	// addi r11,r29,-4
22677: 	ctx.r11.s64 = ctx.r29.s64 + -4;
22678: 	// mtctr r9
22679: 	ctx.ctr.u64 = ctx.r9.u64;
22680: loc_82673974:
22681: 	// lfs f2,20(r11)
22682: 	ctx.fpscr.disableFlushMode();
22683: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 20);
22684: 	ctx.f2.f64 = double(temp.f32);
22685: 	// fmuls f1,f2,f10
22686: 	ctx.f1.f64 = double(float(ctx.f2.f64 * ctx.f10.f64));
22687: 	// lfs f31,4(r11)
22688: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 4);
22689: 	ctx.f31.f64 = double(temp.f32);
22690: 	// fmuls f30,f2,f4
22691: 	ctx.f30.f64 = double(float(ctx.f2.f64 * ctx.f4.f64));
22692: 	// lfs f29,8(r11)
22693: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 8);
22694: 	ctx.f29.f64 = double(temp.f32);
22695: 	// lfs f28,12(r11)
22696: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12);
22697: 	ctx.f28.f64 = double(temp.f32);
22698: 	// lfs f27,16(r11)
22699: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 16);
22700: 	ctx.f27.f64 = double(temp.f32);
22701: 	// lfsu f2,24(r11)
22702: 	ea = 24 + ctx.r11.u32;
22703: 	temp.u32 = REX_LOAD_U32(ea);
22704: 	ctx.f2.f64 = double(temp.f32);
22705: 	ctx.r11.u32 = ea;
22706: 	// fmadds f1,f2,f9,f1
22707: 	ctx.f1.f64 = double(float(std::fma(ctx.f2.f64, ctx.f9.f64, ctx.f1.f64)));
22708: 	// fmadds f2,f2,f3,f30
22709: 	ctx.f2.f64 = double(float(std::fma(ctx.f2.f64, ctx.f3.f64, ctx.f30.f64)));
22710: 	// fmadds f1,f27,f11,f1
22711: 	ctx.f1.f64 = double(float(std::fma(ctx.f27.f64, ctx.f11.f64, ctx.f1.f64)));
22712: 	// fmadds f2,f27,f5,f2
22713: 	ctx.f2.f64 = double(float(std::fma(ctx.f27.f64, ctx.f5.f64, ctx.f2.f64)));
22714: 	// fmadds f1,f28,f12,f1
22715: 	ctx.f1.f64 = double(float(std::fma(ctx.f28.f64, ctx.f12.f64, ctx.f1.f64)));
22716: 	// fmadds f2,f28,f6,f2
22717: 	ctx.f2.f64 = double(float(std::fma(ctx.f28.f64, ctx.f6.f64, ctx.f2.f64)));
22718: 	// fmadds f1,f29,f13,f1
22719: 	ctx.f1.f64 = double(float(std::fma(ctx.f29.f64, ctx.f13.f64, ctx.f1.f64)));
22720: 	// fmadds f2,f29,f7,f2
22721: 	ctx.f2.f64 = double(float(std::fma(ctx.f29.f64, ctx.f7.f64, ctx.f2.f64)));
22722: 	// fmadds f1,f31,f0,f1
22723: 	ctx.f1.f64 = double(float(std::fma(ctx.f31.f64, ctx.f0.f64, ctx.f1.f64)));
22724: 	// stfs f1,4(r10)
22725: 	temp.f32 = float(ctx.f1.f64);
22726: 	REX_STORE_U32(ctx.r10.u32 + 4, temp.u32);
22727: 	// fmadds f2,f31,f8,f2
22728: 	ctx.f2.f64 = double(float(std::fma(ctx.f31.f64, ctx.f8.f64, ctx.f2.f64)));
22729: 	// stfsu f2,8(r10)
22730: 	ea = 8 + ctx.r10.u32;
22731: 	temp.f32 = float(ctx.f2.f64);
22732: 	REX_STORE_U32(ea, temp.u32);
22733: 	ctx.r10.u32 = ea;
22734: 	// bdnz 0x82673974
22735: 	--ctx.ctr.u64;
22736: 	if (ctx.ctr.u32 != 0) goto loc_82673974;
22737: 	// li r3,0
22738: 	ctx.r3.s64 = 0;
22739: 	// addi r1,r1,240
22740: 	ctx.r1.s64 = ctx.r1.s64 + 240;
22741: 	// addi r12,r1,-112
22742: 	ctx.r12.s64 = ctx.r1.s64 + -112;
22743: 	// bl 0x82757710
22744: 	ctx.lr = 0x826739D8;
22745: 	__restfpr_27(ctx, base);
22746: 	// b 0x827566e4
22747: 	__restgprlr_19(ctx, base);
22748: 	return;
22749: loc_826739DC:
22750: 	// cmpw cr6,r23,r19
22751: 	ctx.cr6.compare<int32_t>(ctx.r23.s32, ctx.r19.s32, ctx.xer);
22752: 	// blt cr6,0x82673bbc
22753: 	if (ctx.cr6.lt) goto loc_82673BBC;
22754: 	// cmpwi cr6,r5,0
22755: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 0, ctx.xer);
22756: 	// ble cr6,0x82673dac
22757: 	if (!ctx.cr6.gt) goto loc_82673DAC;
22758: 	// rlwinm r25,r23,2,0,29
22759: 	ctx.r25.u64 = __builtin_rotateleft64(ctx.r23.u32 | (ctx.r23.u64 << 32), 2) & 0xFFFFFFFC;
22760: 	// rlwinm r26,r19,2,0,29
22761: 	ctx.r26.u64 = __builtin_rotateleft64(ctx.r19.u32 | (ctx.r19.u64 << 32), 2) & 0xFFFFFFFC;
22762: 	// mr r27,r5
22763: 	ctx.r27.u64 = ctx.r5.u64;
22764: loc_826739F8:
22765: 	// mr r5,r26
22766: 	ctx.r5.u64 = ctx.r26.u64;
22767: 	// li r4,0
22768: 	ctx.r4.s64 = 0;
22769: 	// mr r3,r31
22770: 	ctx.r3.u64 = ctx.r31.u64;
22771: 	// bl 0x82756d30
22772: 	ctx.lr = 0x82673A08;
22773: 	rexcrt_memset(ctx, base);
22774: 	// cmpwi cr6,r19,0
22775: 	ctx.cr6.compare<int32_t>(ctx.r19.s32, 0, ctx.xer);
22776: 	// ble cr6,0x82673b18
22777: 	if (!ctx.cr6.gt) goto loc_82673B18;
22778: 	// li r11,0
22779: 	ctx.r11.s64 = 0;
22780: 	// mr r3,r19
22781: 	ctx.r3.u64 = ctx.r19.u64;
22782: loc_82673A18:
22783: 	// li r4,0
22784: 	ctx.r4.s64 = 0;
22785: 	// cmpwi cr6,r23,4
22786: 	ctx.cr6.compare<int32_t>(ctx.r23.s32, 4, ctx.xer);
22787: 	// blt cr6,0x82673ad4
22788: 	if (ctx.cr6.lt) goto loc_82673AD4;
22789: 	// addi r10,r23,-4
22790: 	ctx.r10.s64 = ctx.r23.s64 + -4;
22791: 	// neg r7,r29
22792: 	ctx.r7.s64 = static_cast<int64_t>(-ctx.r29.u64);
22793: 	// rlwinm r10,r10,30,2,31
22794: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 30) & 0x3FFFFFFF;
22795: 	// li r9,8
22796: 	ctx.r9.s64 = 8;
22797: 	// addi r8,r10,1
22798: 	ctx.r8.s64 = ctx.r10.s64 + 1;
22799: 	// addi r10,r29,8
22800: 	ctx.r10.s64 = ctx.r29.s64 + 8;
22801: 	// addi r6,r7,4
22802: 	ctx.r6.s64 = ctx.r7.s64 + 4;
22803: 	// addi r5,r7,-8
22804: 	ctx.r5.s64 = ctx.r7.s64 + -8;
22805: 	// rlwinm r4,r8,2,0,29
22806: 	ctx.r4.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 2) & 0xFFFFFFFC;
22807: 	// mtctr r8
22808: 	ctx.ctr.u64 = ctx.r8.u64;
22809: loc_82673A4C:
22810: 	// lwz r7,372(r30)
22811: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
22812: 	// add r8,r5,r10
22813: 	ctx.r8.u64 = ctx.r5.u64 + ctx.r10.u64;
22814: 	// lfs f0,-8(r10)
22815: 	ctx.fpscr.disableFlushMode();
22816: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -8);
22817: 	ctx.f0.f64 = double(temp.f32);
22818: 	// lfsx f13,r11,r31
22819: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
22820: 	ctx.f13.f64 = double(temp.f32);
22821: 	// lwzx r7,r7,r11
22822: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r7.u32 + ctx.r11.u32);
22823: 	// lfsx f12,r7,r8
22824: 	temp.u32 = REX_LOAD_U32(ctx.r7.u32 + ctx.r8.u32);
22825: 	ctx.f12.f64 = double(temp.f32);
22826: 	// fmadds f11,f12,f0,f13
22827: 	ctx.f11.f64 = double(float(std::fma(ctx.f12.f64, ctx.f0.f64, ctx.f13.f64)));
22828: 	// stfsx f11,r11,r31
22829: 	temp.f32 = float(ctx.f11.f64);
22830: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, temp.u32);
22831: 	// lwz r7,372(r30)
22832: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
22833: 	// lfs f10,-4(r10)
22834: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -4);
22835: 	ctx.f10.f64 = double(temp.f32);
22836: 	// fmr f9,f11
22837: 	ctx.f9.f64 = ctx.f11.f64;
22838: 	// lwzx r7,r7,r11
22839: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r7.u32 + ctx.r11.u32);
22840: 	// add r8,r7,r8
22841: 	ctx.r8.u64 = ctx.r7.u64 + ctx.r8.u64;
22842: 	// lfs f8,4(r8)
22843: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 4);
22844: 	ctx.f8.f64 = double(temp.f32);
22845: 	// fmadds f7,f8,f10,f11
22846: 	ctx.f7.f64 = double(float(std::fma(ctx.f8.f64, ctx.f10.f64, ctx.f11.f64)));
22847: 	// stfsx f7,r11,r31
22848: 	temp.f32 = float(ctx.f7.f64);
22849: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, temp.u32);
22850: 	// lwz r7,372(r30)
22851: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
22852: 	// lfs f6,0(r10)
22853: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 0);
22854: 	ctx.f6.f64 = double(temp.f32);
22855: 	// fmr f5,f7
22856: 	ctx.f5.f64 = ctx.f7.f64;
22857: 	// lwzx r8,r7,r11
22858: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r7.u32 + ctx.r11.u32);
22859: 	// lfsx f4,r8,r9
22860: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + ctx.r9.u32);
22861: 	ctx.f4.f64 = double(temp.f32);
22862: 	// fmadds f3,f4,f6,f7
22863: 	ctx.f3.f64 = double(float(std::fma(ctx.f4.f64, ctx.f6.f64, ctx.f7.f64)));
22864: 	// stfsx f3,r11,r31
22865: 	temp.f32 = float(ctx.f3.f64);
22866: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, temp.u32);
22867: 	// addi r9,r9,16
22868: 	ctx.r9.s64 = ctx.r9.s64 + 16;
22869: 	// lfs f2,4(r10)
22870: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 4);
22871: 	ctx.f2.f64 = double(temp.f32);
22872: 	// fmr f1,f3
22873: 	ctx.f1.f64 = ctx.f3.f64;
22874: 	// lwz r7,372(r30)
22875: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
22876: 	// lwzx r8,r7,r11
22877: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r7.u32 + ctx.r11.u32);
22878: 	// add r8,r8,r6
22879: 	ctx.r8.u64 = ctx.r8.u64 + ctx.r6.u64;
22880: 	// lfsx f0,r8,r10
22881: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + ctx.r10.u32);
22882: 	ctx.f0.f64 = double(temp.f32);
22883: 	// fmadds f13,f0,f2,f3
22884: 	ctx.f13.f64 = double(float(std::fma(ctx.f0.f64, ctx.f2.f64, ctx.f3.f64)));
22885: 	// stfsx f13,r11,r31
22886: 	temp.f32 = float(ctx.f13.f64);
22887: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, temp.u32);
22888: 	// addi r10,r10,16
22889: 	ctx.r10.s64 = ctx.r10.s64 + 16;
22890: 	// bdnz 0x82673a4c
22891: 	--ctx.ctr.u64;
22892: 	if (ctx.ctr.u32 != 0) goto loc_82673A4C;
22893: loc_82673AD4:
22894: 	// cmpw cr6,r4,r23
22895: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, ctx.r23.s32, ctx.xer);
22896: 	// bge cr6,0x82673b0c
22897: 	if (!ctx.cr6.lt) goto loc_82673B0C;
22898: 	// subf r9,r4,r23
22899: 	ctx.r9.u64 = ctx.r23.u64 - ctx.r4.u64;
22900: 	// rlwinm r10,r4,2,0,29
22901: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r4.u32 | (ctx.r4.u64 << 32), 2) & 0xFFFFFFFC;
22902: 	// mtctr r9
22903: 	ctx.ctr.u64 = ctx.r9.u64;
22904: loc_82673AE8:
22905: 	// lwz r9,372(r30)
22906: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
22907: 	// lfsx f0,r10,r29
22908: 	ctx.fpscr.disableFlushMode();
22909: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + ctx.r29.u32);
22910: 	ctx.f0.f64 = double(temp.f32);
22911: 	// lfsx f13,r11,r31
22912: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
22913: 	ctx.f13.f64 = double(temp.f32);
22914: 	// lwzx r8,r9,r11
22915: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r11.u32);
22916: 	// lfsx f12,r8,r10
22917: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + ctx.r10.u32);
22918: 	ctx.f12.f64 = double(temp.f32);
22919: 	// addi r10,r10,4
22920: 	ctx.r10.s64 = ctx.r10.s64 + 4;
22921: 	// fmadds f11,f12,f0,f13
22922: 	ctx.f11.f64 = double(float(std::fma(ctx.f12.f64, ctx.f0.f64, ctx.f13.f64)));
22923: 	// stfsx f11,r11,r31
22924: 	temp.f32 = float(ctx.f11.f64);
22925: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, temp.u32);
22926: 	// bdnz 0x82673ae8
22927: 	--ctx.ctr.u64;
22928: 	if (ctx.ctr.u32 != 0) goto loc_82673AE8;
22929: loc_82673B0C:
22930: 	// addic. r3,r3,-1
22931: 	ctx.xer.ca = ctx.r3.u32 > 0;
22932: 	ctx.r3.s64 = ctx.r3.s64 + -1;
22933: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
22934: 	// addi r11,r11,4
22935: 	ctx.r11.s64 = ctx.r11.s64 + 4;
22936: 	// bne 0x82673a18
22937: 	if (!ctx.cr0.eq) goto loc_82673A18;
22938: loc_82673B18:
22939: 	// li r8,0
22940: 	ctx.r8.s64 = 0;
22941: 	// cmpwi cr6,r19,4
22942: 	ctx.cr6.compare<int32_t>(ctx.r19.s32, 4, ctx.xer);
22943: 	// blt cr6,0x82673b6c
22944: 	if (ctx.cr6.lt) goto loc_82673B6C;
22945: 	// addi r11,r19,-4
22946: 	ctx.r11.s64 = ctx.r19.s64 + -4;
22947: 	// addi r10,r31,-4
22948: 	ctx.r10.s64 = ctx.r31.s64 + -4;
22949: 	// rlwinm r9,r11,30,2,31
22950: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 30) & 0x3FFFFFFF;
22951: 	// addi r11,r28,4
22952: 	ctx.r11.s64 = ctx.r28.s64 + 4;
22953: 	// addi r9,r9,1
22954: 	ctx.r9.s64 = ctx.r9.s64 + 1;
22955: 	// subf r7,r28,r31
22956: 	ctx.r7.u64 = ctx.r31.u64 - ctx.r28.u64;
22957: 	// rlwinm r8,r9,2,0,29
22958: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 2) & 0xFFFFFFFC;
22959: 	// mtctr r9
22960: 	ctx.ctr.u64 = ctx.r9.u64;
22961: loc_82673B44:
22962: 	// lfs f0,4(r10)
22963: 	ctx.fpscr.disableFlushMode();
22964: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 4);
22965: 	ctx.f0.f64 = double(temp.f32);
22966: 	// stfs f0,-4(r11)
22967: 	temp.f32 = float(ctx.f0.f64);
22968: 	REX_STORE_U32(ctx.r11.u32 + -4, temp.u32);
22969: 	// lfsx f13,r7,r11
22970: 	temp.u32 = REX_LOAD_U32(ctx.r7.u32 + ctx.r11.u32);
22971: 	ctx.f13.f64 = double(temp.f32);
22972: 	// stfs f13,0(r11)
22973: 	temp.f32 = float(ctx.f13.f64);
22974: 	REX_STORE_U32(ctx.r11.u32 + 0, temp.u32);
22975: 	// lfs f12,12(r10)
22976: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 12);
22977: 	ctx.f12.f64 = double(temp.f32);
22978: 	// stfs f12,4(r11)
22979: 	temp.f32 = float(ctx.f12.f64);
22980: 	REX_STORE_U32(ctx.r11.u32 + 4, temp.u32);
22981: 	// lfsu f0,16(r10)
22982: 	ea = 16 + ctx.r10.u32;
22983: 	temp.u32 = REX_LOAD_U32(ea);
22984: 	ctx.f0.f64 = double(temp.f32);
22985: 	ctx.r10.u32 = ea;
22986: 	// stfs f0,8(r11)
22987: 	temp.f32 = float(ctx.f0.f64);
22988: 	REX_STORE_U32(ctx.r11.u32 + 8, temp.u32);
22989: 	// addi r11,r11,16
22990: 	ctx.r11.s64 = ctx.r11.s64 + 16;
22991: 	// bdnz 0x82673b44
22992: 	--ctx.ctr.u64;
22993: 	if (ctx.ctr.u32 != 0) goto loc_82673B44;
22994: loc_82673B6C:
22995: 	// cmpw cr6,r8,r19
22996: 	ctx.cr6.compare<int32_t>(ctx.r8.s32, ctx.r19.s32, ctx.xer);
22997: 	// bge cr6,0x82673b98
22998: 	if (!ctx.cr6.lt) goto loc_82673B98;
22999: 	// subf r9,r8,r19
23000: 	ctx.r9.u64 = ctx.r19.u64 - ctx.r8.u64;
23001: 	// rlwinm r11,r8,2,0,29
23002: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 2) & 0xFFFFFFFC;
23003: 	// subf r10,r28,r31
23004: 	ctx.r10.u64 = ctx.r31.u64 - ctx.r28.u64;
23005: 	// add r11,r11,r28
23006: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r28.u64;
23007: 	// mtctr r9
23008: 	ctx.ctr.u64 = ctx.r9.u64;
23009: loc_82673B88:
23010: 	// lfsx f0,r10,r11
23011: 	ctx.fpscr.disableFlushMode();
23012: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
23013: 	ctx.f0.f64 = double(temp.f32);
23014: 	// stfs f0,0(r11)
23015: 	temp.f32 = float(ctx.f0.f64);
23016: 	REX_STORE_U32(ctx.r11.u32 + 0, temp.u32);
23017: 	// addi r11,r11,4
23018: 	ctx.r11.s64 = ctx.r11.s64 + 4;
23019: 	// bdnz 0x82673b88
23020: 	--ctx.ctr.u64;
23021: 	if (ctx.ctr.u32 != 0) goto loc_82673B88;
23022: loc_82673B98:
23023: 	// addic. r27,r27,-1
23024: 	ctx.xer.ca = ctx.r27.u32 > 0;
23025: 	ctx.r27.s64 = ctx.r27.s64 + -1;
23026: 	ctx.cr0.compare<int32_t>(ctx.r27.s32, 0, ctx.xer);
23027: 	// add r29,r25,r29
23028: 	ctx.r29.u64 = ctx.r25.u64 + ctx.r29.u64;
23029: 	// add r28,r26,r28
23030: 	ctx.r28.u64 = ctx.r26.u64 + ctx.r28.u64;
23031: 	// bne 0x826739f8
23032: 	if (!ctx.cr0.eq) goto loc_826739F8;
23033: 	// li r3,0
23034: 	ctx.r3.s64 = 0;
23035: 	// addi r1,r1,240
23036: 	ctx.r1.s64 = ctx.r1.s64 + 240;
23037: 	// addi r12,r1,-112
23038: 	ctx.r12.s64 = ctx.r1.s64 + -112;
23039: 	// bl 0x82757710
23040: 	ctx.lr = 0x82673BB8;
23041: 	__restfpr_27(ctx, base);
23042: 	// b 0x827566e4
23043: 	__restgprlr_19(ctx, base);
23044: 	return;
23045: loc_82673BBC:
23046: 	// addi r11,r5,-1
23047: 	ctx.r11.s64 = ctx.r5.s64 + -1;
23048: 	// mullw r10,r11,r23
23049: 	ctx.r10.s64 = int64_t(ctx.r11.s32) * int64_t(ctx.r23.s32);
23050: 	// mullw r9,r11,r19
23051: 	ctx.r9.s64 = int64_t(ctx.r11.s32) * int64_t(ctx.r19.s32);
23052: 	// rlwinm r10,r10,2,0,29
23053: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
23054: 	// rlwinm r9,r9,2,0,29
23055: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 2) & 0xFFFFFFFC;
23056: 	// add r28,r10,r4
23057: 	ctx.r28.u64 = ctx.r10.u64 + ctx.r4.u64;
23058: 	// add r27,r9,r6
23059: 	ctx.r27.u64 = ctx.r9.u64 + ctx.r6.u64;
23060: 	// mr r25,r11
23061: 	ctx.r25.u64 = ctx.r11.u64;
23062: 	// cmpwi cr6,r11,0
23063: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
23064: 	// blt cr6,0x82673dac
23065: 	if (ctx.cr6.lt) goto loc_82673DAC;
23066: 	// neg r11,r19
23067: 	ctx.r11.s64 = static_cast<int64_t>(-ctx.r19.u64);
23068: 	// neg r10,r23
23069: 	ctx.r10.s64 = static_cast<int64_t>(-ctx.r23.u64);
23070: 	// rlwinm r22,r23,2,0,29
23071: 	ctx.r22.u64 = __builtin_rotateleft64(ctx.r23.u32 | (ctx.r23.u64 << 32), 2) & 0xFFFFFFFC;
23072: 	// rlwinm r24,r19,2,0,29
23073: 	ctx.r24.u64 = __builtin_rotateleft64(ctx.r19.u32 | (ctx.r19.u64 << 32), 2) & 0xFFFFFFFC;
23074: 	// rlwinm r21,r11,2,0,29
23075: 	ctx.r21.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
23076: 	// rlwinm r20,r10,2,0,29
23077: 	ctx.r20.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
23078: 	// subf r26,r27,r31
23079: 	ctx.r26.u64 = ctx.r31.u64 - ctx.r27.u64;
23080: 	// subfic r29,r28,-8
23081: 	ctx.xer.ca = ctx.r28.u32 <= 4294967288;
23082: 	ctx.r29.u64 = static_cast<uint64_t>(-8) - ctx.r28.u64;
23083: loc_82673C04:
23084: 	// mr r5,r24
23085: 	ctx.r5.u64 = ctx.r24.u64;
23086: 	// li r4,0
23087: 	ctx.r4.s64 = 0;
23088: 	// mr r3,r31
23089: 	ctx.r3.u64 = ctx.r31.u64;
23090: 	// bl 0x82756d30
23091: 	ctx.lr = 0x82673C14;
23092: 	rexcrt_memset(ctx, base);
23093: 	// cmpwi cr6,r19,0
23094: 	ctx.cr6.compare<int32_t>(ctx.r19.s32, 0, ctx.xer);
23095: 	// ble cr6,0x82673d1c
23096: 	if (!ctx.cr6.gt) goto loc_82673D1C;
23097: 	// li r11,0
23098: 	ctx.r11.s64 = 0;
23099: 	// mr r4,r19
23100: 	ctx.r4.u64 = ctx.r19.u64;
23101: loc_82673C24:
23102: 	// li r5,0
23103: 	ctx.r5.s64 = 0;
23104: 	// cmpwi cr6,r23,4
23105: 	ctx.cr6.compare<int32_t>(ctx.r23.s32, 4, ctx.xer);
23106: 	// blt cr6,0x82673cd8
23107: 	if (ctx.cr6.lt) goto loc_82673CD8;
23108: 	// addi r10,r23,-4
23109: 	ctx.r10.s64 = ctx.r23.s64 + -4;
23110: 	// li r9,8
23111: 	ctx.r9.s64 = 8;
23112: 	// rlwinm r10,r10,30,2,31
23113: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 30) & 0x3FFFFFFF;
23114: 	// addi r6,r29,12
23115: 	ctx.r6.s64 = ctx.r29.s64 + 12;
23116: 	// addi r8,r10,1
23117: 	ctx.r8.s64 = ctx.r10.s64 + 1;
23118: 	// addi r10,r28,8
23119: 	ctx.r10.s64 = ctx.r28.s64 + 8;
23120: 	// rlwinm r5,r8,2,0,29
23121: 	ctx.r5.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 2) & 0xFFFFFFFC;
23122: 	// mtctr r8
23123: 	ctx.ctr.u64 = ctx.r8.u64;
23124: loc_82673C50:
23125: 	// lwz r7,372(r30)
23126: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
23127: 	// add r8,r10,r29
23128: 	ctx.r8.u64 = ctx.r10.u64 + ctx.r29.u64;
23129: 	// lfs f0,-8(r10)
23130: 	ctx.fpscr.disableFlushMode();
23131: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -8);
23132: 	ctx.f0.f64 = double(temp.f32);
23133: 	// lfsx f13,r11,r31
23134: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
23135: 	ctx.f13.f64 = double(temp.f32);
23136: 	// lwzx r3,r7,r11
23137: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r7.u32 + ctx.r11.u32);
23138: 	// lfsx f12,r3,r8
23139: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + ctx.r8.u32);
23140: 	ctx.f12.f64 = double(temp.f32);
23141: 	// fmadds f11,f12,f0,f13
23142: 	ctx.f11.f64 = double(float(std::fma(ctx.f12.f64, ctx.f0.f64, ctx.f13.f64)));
23143: 	// stfsx f11,r11,r31
23144: 	temp.f32 = float(ctx.f11.f64);
23145: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, temp.u32);
23146: 	// lfs f10,-4(r10)
23147: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -4);
23148: 	ctx.f10.f64 = double(temp.f32);
23149: 	// fmr f9,f11
23150: 	ctx.f9.f64 = ctx.f11.f64;
23151: 	// lwz r7,372(r30)
23152: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
23153: 	// lwzx r7,r7,r11
23154: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r7.u32 + ctx.r11.u32);
23155: 	// add r3,r7,r8
23156: 	ctx.r3.u64 = ctx.r7.u64 + ctx.r8.u64;
23157: 	// lfs f8,4(r3)
23158: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + 4);
23159: 	ctx.f8.f64 = double(temp.f32);
23160: 	// fmadds f7,f8,f10,f11
23161: 	ctx.f7.f64 = double(float(std::fma(ctx.f8.f64, ctx.f10.f64, ctx.f11.f64)));
23162: 	// stfsx f7,r11,r31
23163: 	temp.f32 = float(ctx.f7.f64);
23164: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, temp.u32);
23165: 	// lwz r8,372(r30)
23166: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
23167: 	// fmr f5,f7
23168: 	ctx.f5.f64 = ctx.f7.f64;
23169: 	// lfs f6,0(r10)
23170: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 0);
23171: 	ctx.f6.f64 = double(temp.f32);
23172: 	// lwzx r7,r8,r11
23173: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r8.u32 + ctx.r11.u32);
23174: 	// lfsx f4,r7,r9
23175: 	temp.u32 = REX_LOAD_U32(ctx.r7.u32 + ctx.r9.u32);
23176: 	ctx.f4.f64 = double(temp.f32);
23177: 	// fmadds f3,f4,f6,f7
23178: 	ctx.f3.f64 = double(float(std::fma(ctx.f4.f64, ctx.f6.f64, ctx.f7.f64)));
23179: 	// stfsx f3,r11,r31
23180: 	temp.f32 = float(ctx.f3.f64);
23181: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, temp.u32);
23182: 	// lwz r3,372(r30)
23183: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
23184: 	// addi r9,r9,16
23185: 	ctx.r9.s64 = ctx.r9.s64 + 16;
23186: 	// fmr f2,f3
23187: 	ctx.f2.f64 = ctx.f3.f64;
23188: 	// lfs f1,4(r10)
23189: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 4);
23190: 	ctx.f1.f64 = double(temp.f32);
23191: 	// lwzx r8,r3,r11
23192: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r3.u32 + ctx.r11.u32);
23193: 	// add r8,r8,r10
23194: 	ctx.r8.u64 = ctx.r8.u64 + ctx.r10.u64;
23195: 	// addi r10,r10,16
23196: 	ctx.r10.s64 = ctx.r10.s64 + 16;
23197: 	// lfsx f0,r8,r6
23198: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + ctx.r6.u32);
23199: 	ctx.f0.f64 = double(temp.f32);
23200: 	// fmadds f13,f0,f1,f3
23201: 	ctx.f13.f64 = double(float(std::fma(ctx.f0.f64, ctx.f1.f64, ctx.f3.f64)));
23202: 	// stfsx f13,r11,r31
23203: 	temp.f32 = float(ctx.f13.f64);
23204: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, temp.u32);
23205: 	// bdnz 0x82673c50
23206: 	--ctx.ctr.u64;
23207: 	if (ctx.ctr.u32 != 0) goto loc_82673C50;
23208: loc_82673CD8:
23209: 	// cmpw cr6,r5,r23
23210: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, ctx.r23.s32, ctx.xer);
23211: 	// bge cr6,0x82673d10
23212: 	if (!ctx.cr6.lt) goto loc_82673D10;
23213: 	// subf r9,r5,r23
23214: 	ctx.r9.u64 = ctx.r23.u64 - ctx.r5.u64;
23215: 	// rlwinm r10,r5,2,0,29
23216: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r5.u32 | (ctx.r5.u64 << 32), 2) & 0xFFFFFFFC;
23217: 	// mtctr r9
23218: 	ctx.ctr.u64 = ctx.r9.u64;
23219: loc_82673CEC:
23220: 	// lwz r9,372(r30)
23221: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 372);
23222: 	// lfsx f0,r10,r28
23223: 	ctx.fpscr.disableFlushMode();
23224: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + ctx.r28.u32);
23225: 	ctx.f0.f64 = double(temp.f32);
23226: 	// lfsx f13,r11,r31
23227: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
23228: 	ctx.f13.f64 = double(temp.f32);
23229: 	// lwzx r8,r9,r11
23230: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r11.u32);
23231: 	// lfsx f12,r8,r10
23232: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + ctx.r10.u32);
23233: 	ctx.f12.f64 = double(temp.f32);
23234: 	// addi r10,r10,4
23235: 	ctx.r10.s64 = ctx.r10.s64 + 4;
23236: 	// fmadds f11,f12,f0,f13
23237: 	ctx.f11.f64 = double(float(std::fma(ctx.f12.f64, ctx.f0.f64, ctx.f13.f64)));
23238: 	// stfsx f11,r11,r31
23239: 	temp.f32 = float(ctx.f11.f64);
23240: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, temp.u32);
23241: 	// bdnz 0x82673cec
23242: 	--ctx.ctr.u64;
23243: 	if (ctx.ctr.u32 != 0) goto loc_82673CEC;
23244: loc_82673D10:
23245: 	// addic. r4,r4,-1
23246: 	ctx.xer.ca = ctx.r4.u32 > 0;
23247: 	ctx.r4.s64 = ctx.r4.s64 + -1;
23248: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
23249: 	// addi r11,r11,4
23250: 	ctx.r11.s64 = ctx.r11.s64 + 4;
23251: 	// bne 0x82673c24
23252: 	if (!ctx.cr0.eq) goto loc_82673C24;
23253: loc_82673D1C:
23254: 	// li r8,0
23255: 	ctx.r8.s64 = 0;
23256: 	// cmpwi cr6,r19,4
23257: 	ctx.cr6.compare<int32_t>(ctx.r19.s32, 4, ctx.xer);
23258: 	// blt cr6,0x82673d6c
23259: 	if (ctx.cr6.lt) goto loc_82673D6C;
23260: 	// addi r11,r19,-4
23261: 	ctx.r11.s64 = ctx.r19.s64 + -4;
23262: 	// addi r10,r31,-4
23263: 	ctx.r10.s64 = ctx.r31.s64 + -4;
23264: 	// rlwinm r9,r11,30,2,31
23265: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 30) & 0x3FFFFFFF;
23266: 	// addi r11,r27,4
23267: 	ctx.r11.s64 = ctx.r27.s64 + 4;
23268: 	// addi r9,r9,1
23269: 	ctx.r9.s64 = ctx.r9.s64 + 1;
23270: 	// rlwinm r8,r9,2,0,29
23271: 	ctx.r8.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 2) & 0xFFFFFFFC;
23272: 	// mtctr r9
23273: 	ctx.ctr.u64 = ctx.r9.u64;
23274: loc_82673D44:
23275: 	// lfs f0,4(r10)
23276: 	ctx.fpscr.disableFlushMode();
23277: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 4);
23278: 	ctx.f0.f64 = double(temp.f32);
23279: 	// stfs f0,-4(r11)
23280: 	temp.f32 = float(ctx.f0.f64);
23281: 	REX_STORE_U32(ctx.r11.u32 + -4, temp.u32);
23282: 	// lfsx f13,r11,r26
23283: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + ctx.r26.u32);
23284: 	ctx.f13.f64 = double(temp.f32);
23285: 	// stfs f13,0(r11)
23286: 	temp.f32 = float(ctx.f13.f64);
23287: 	REX_STORE_U32(ctx.r11.u32 + 0, temp.u32);
23288: 	// lfs f12,12(r10)
23289: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 12);
23290: 	ctx.f12.f64 = double(temp.f32);
23291: 	// stfs f12,4(r11)
23292: 	temp.f32 = float(ctx.f12.f64);
23293: 	REX_STORE_U32(ctx.r11.u32 + 4, temp.u32);
23294: 	// lfsu f0,16(r10)
23295: 	ea = 16 + ctx.r10.u32;
23296: 	temp.u32 = REX_LOAD_U32(ea);
23297: 	ctx.f0.f64 = double(temp.f32);
23298: 	ctx.r10.u32 = ea;
23299: 	// stfs f0,8(r11)
23300: 	temp.f32 = float(ctx.f0.f64);
23301: 	REX_STORE_U32(ctx.r11.u32 + 8, temp.u32);
23302: 	// addi r11,r11,16
23303: 	ctx.r11.s64 = ctx.r11.s64 + 16;
23304: 	// bdnz 0x82673d44
23305: 	--ctx.ctr.u64;
23306: 	if (ctx.ctr.u32 != 0) goto loc_82673D44;
23307: loc_82673D6C:
23308: 	// cmpw cr6,r8,r19
23309: 	ctx.cr6.compare<int32_t>(ctx.r8.s32, ctx.r19.s32, ctx.xer);
23310: 	// bge cr6,0x82673d94
23311: 	if (!ctx.cr6.lt) goto loc_82673D94;
23312: 	// subf r10,r8,r19
23313: 	ctx.r10.u64 = ctx.r19.u64 - ctx.r8.u64;
23314: 	// rlwinm r11,r8,2,0,29
23315: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 2) & 0xFFFFFFFC;
23316: 	// add r11,r11,r27
23317: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r27.u64;
23318: 	// mtctr r10
23319: 	ctx.ctr.u64 = ctx.r10.u64;
23320: loc_82673D84:
23321: 	// lfsx f0,r11,r26
23322: 	ctx.fpscr.disableFlushMode();
23323: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + ctx.r26.u32);
23324: 	ctx.f0.f64 = double(temp.f32);
23325: 	// stfs f0,0(r11)
23326: 	temp.f32 = float(ctx.f0.f64);
23327: 	REX_STORE_U32(ctx.r11.u32 + 0, temp.u32);
23328: 	// addi r11,r11,4
23329: 	ctx.r11.s64 = ctx.r11.s64 + 4;
23330: 	// bdnz 0x82673d84
23331: 	--ctx.ctr.u64;
23332: 	if (ctx.ctr.u32 != 0) goto loc_82673D84;
23333: loc_82673D94:
23334: 	// addic. r25,r25,-1
23335: 	ctx.xer.ca = ctx.r25.u32 > 0;
23336: 	ctx.r25.s64 = ctx.r25.s64 + -1;
23337: 	ctx.cr0.compare<int32_t>(ctx.r25.s32, 0, ctx.xer);
23338: 	// subf r28,r22,r28
23339: 	ctx.r28.u64 = ctx.r28.u64 - ctx.r22.u64;
23340: 	// subf r29,r20,r29
23341: 	ctx.r29.u64 = ctx.r29.u64 - ctx.r20.u64;
23342: 	// subf r27,r24,r27
23343: 	ctx.r27.u64 = ctx.r27.u64 - ctx.r24.u64;
23344: 	// subf r26,r21,r26
23345: 	ctx.r26.u64 = ctx.r26.u64 - ctx.r21.u64;
23346: 	// bge 0x82673c04
23347: 	if (!ctx.cr0.lt) goto loc_82673C04;
23348: loc_82673DAC:
23349: 	// li r3,0
23350: 	ctx.r3.s64 = 0;
23351: 	// addi r1,r1,240
23352: 	ctx.r1.s64 = ctx.r1.s64 + 240;
23353: 	// addi r12,r1,-112
23354: 	ctx.r12.s64 = ctx.r1.s64 + -112;
23355: 	// bl 0x82757710
23356: 	ctx.lr = 0x82673DBC;
23357: 	__restfpr_27(ctx, base);
23358: 	// b 0x827566e4
23359: 	__restgprlr_19(ctx, base);
23360: 	return;
23361: }

--- sub_82783B68 harmonyrecomp_recomp.52.cpp:21538-22378, heuristic score 80 ---
21538: DEFINE_REX_FUNC(sub_82783B68) {
21539: 	REX_FUNC_PROLOGUE();
21540: 	PPCRegister temp{};
21541: 	uint32_t ea{};
21542: 	// mflr r12
21543: 	ctx.r12.u64 = ctx.lr;
21544: 	// bl 0x82756694
21545: 	ctx.lr = 0x82783B70;
21546: 	__savegprlr_19(ctx, base);
21547: 	// stwu r1,-464(r1)
21548: 	ea = -464 + ctx.r1.u32;
21549: 	REX_STORE_U32(ea, ctx.r1.u32);
21550: 	ctx.r1.u32 = ea;
21551: 	// lwz r11,36(r4)
21552: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 36);
21553: 	// mr r19,r3
21554: 	ctx.r19.u64 = ctx.r3.u64;
21555: 	// lwz r20,0(r4)
21556: 	ctx.r20.u64 = REX_LOAD_U32(ctx.r4.u32 + 0);
21557: 	// mr r28,r4
21558: 	ctx.r28.u64 = ctx.r4.u64;
21559: 	// rlwinm. r10,r11,0,28,28
21560: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x8;
21561: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
21562: 	// lbz r5,50(r4)
21563: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r4.u32 + 50);
21564: 	// lis r10,1
21565: 	ctx.r10.s64 = 65536;
21566: 	// beq 0x82783bb8
21567: 	if (ctx.cr0.eq) goto loc_82783BB8;
21568: 	// lwz r11,740(r3)
21569: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 740);
21570: 	// ori r10,r10,65534
21571: 	ctx.r10.u64 = ctx.r10.u64 | 65534;
21572: 	// ori r11,r11,32
21573: 	ctx.r11.u64 = ctx.r11.u64 | 32;
21574: 	// stw r11,740(r3)
21575: 	REX_STORE_U32(ctx.r3.u32 + 740, ctx.r11.u32);
21576: 	// lwz r11,4(r4)
21577: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 4);
21578: 	// lwz r11,24(r11)
21579: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 24);
21580: 	// subf r11,r11,r10
21581: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
21582: 	// oris r11,r11,65016
21583: 	ctx.r11.u64 = ctx.r11.u64 | 4260888576;
21584: 	// b 0x82783be8
21585: 	goto loc_82783BE8;
21586: loc_82783BB8:
21587: 	// rlwinm. r11,r11,0,27,27
21588: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x10;
21589: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
21590: 	// beq 0x82783bd4
21591: 	if (ctx.cr0.eq) goto loc_82783BD4;
21592: 	// lwz r11,740(r19)
21593: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r19.u32 + 740);
21594: 	// ori r10,r10,65530
21595: 	ctx.r10.u64 = ctx.r10.u64 | 65530;
21596: 	// ori r11,r11,16
21597: 	ctx.r11.u64 = ctx.r11.u64 | 16;
21598: 	// stw r11,740(r19)
21599: 	REX_STORE_U32(ctx.r19.u32 + 740, ctx.r11.u32);
21600: 	// b 0x82783bd8
21601: 	goto loc_82783BD8;
21602: loc_82783BD4:
21603: 	// ori r10,r10,65534
21604: 	ctx.r10.u64 = ctx.r10.u64 | 65534;
21605: loc_82783BD8:
21606: 	// lwz r11,4(r28)
21607: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
21608: 	// lwz r11,24(r11)
21609: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 24);
21610: 	// subf r11,r11,r10
21611: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
21612: 	// oris r11,r11,65532
21613: 	ctx.r11.u64 = ctx.r11.u64 | 4294705152;
21614: loc_82783BE8:
21615: 	// stw r11,96(r1)
21616: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r11.u32);
21617: 	// lwz r11,740(r19)
21618: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r19.u32 + 740);
21619: 	// lwz r10,36(r28)
21620: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 36);
21621: 	// rlwinm. r11,r11,0,14,14
21622: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x20000;
21623: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
21624: 	// clrlwi r23,r10,30
21625: 	ctx.r23.u64 = ctx.r10.u32 & 0x3;
21626: 	// bne 0x82783c04
21627: 	if (!ctx.cr0.eq) goto loc_82783C04;
21628: 	// ori r23,r23,64
21629: 	ctx.r23.u64 = ctx.r23.u64 | 64;
21630: loc_82783C04:
21631: 	// lwz r11,16(r28)
21632: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 16);
21633: 	// li r27,1
21634: 	ctx.r27.s64 = 1;
21635: 	// lwz r4,12(r28)
21636: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r28.u32 + 12);
21637: 	// li r22,0
21638: 	ctx.r22.s64 = 0;
21639: 	// clrlwi r25,r5,24
21640: 	ctx.r25.u64 = ctx.r5.u32 & 0xFF;
21641: 	// add. r21,r11,r4
21642: 	ctx.r21.u64 = ctx.r11.u64 + ctx.r4.u64;
21643: 	ctx.cr0.compare<int32_t>(ctx.r21.s32, 0, ctx.xer);
21644: 	// beq 0x82783d9c
21645: 	if (ctx.cr0.eq) goto loc_82783D9C;
21646: 	// clrlwi. r26,r5,28
21647: 	ctx.r26.u64 = ctx.r5.u32 & 0xF;
21648: 	ctx.cr0.compare<int32_t>(ctx.r26.s32, 0, ctx.xer);
21649: 	// beq 0x82783c44
21650: 	if (ctx.cr0.eq) goto loc_82783C44;
21651: 	// cmplwi cr6,r26,2
21652: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 2, ctx.xer);
21653: 	// beq cr6,0x82783c44
21654: 	if (ctx.cr6.eq) goto loc_82783C44;
21655: 	// cmplwi cr6,r26,4
21656: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 4, ctx.xer);
21657: 	// beq cr6,0x82783c44
21658: 	if (ctx.cr6.eq) goto loc_82783C44;
21659: 	// cmplwi cr6,r26,6
21660: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 6, ctx.xer);
21661: 	// mr r24,r22
21662: 	ctx.r24.u64 = ctx.r22.u64;
21663: 	// bne cr6,0x82783c48
21664: 	if (!ctx.cr6.eq) goto loc_82783C48;
21665: loc_82783C44:
21666: 	// mr r24,r27
21667: 	ctx.r24.u64 = ctx.r27.u64;
21668: loc_82783C48:
21669: 	// mr r30,r22
21670: 	ctx.r30.u64 = ctx.r22.u64;
21671: 	// mr r7,r22
21672: 	ctx.r7.u64 = ctx.r22.u64;
21673: 	// cmplwi cr6,r21,0
21674: 	ctx.cr6.compare<uint32_t>(ctx.r21.u32, 0, ctx.xer);
21675: 	// beq cr6,0x82783d14
21676: 	if (ctx.cr6.eq) goto loc_82783D14;
21677: 	// lwz r6,8(r28)
21678: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r28.u32 + 8);
21679: loc_82783C5C:
21680: 	// lwz r8,0(r6)
21681: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r6.u32 + 0);
21682: 	// lwz r11,396(r8)
21683: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r8.u32 + 396);
21684: 	// rlwinm. r11,r11,0,0,0
21685: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x80000000;
21686: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
21687: 	// bne 0x82783d04
21688: 	if (!ctx.cr0.eq) goto loc_82783D04;
21689: 	// mr r11,r22
21690: 	ctx.r11.u64 = ctx.r22.u64;
21691: 	// cmplwi cr6,r30,0
21692: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
21693: 	// beq cr6,0x82783ca4
21694: 	if (ctx.cr6.eq) goto loc_82783CA4;
21695: 	// lwz r9,100(r8)
21696: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r8.u32 + 100);
21697: 	// addi r10,r1,224
21698: 	ctx.r10.s64 = ctx.r1.s64 + 224;
21699: loc_82783C80:
21700: 	// lwz r3,0(r10)
21701: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
21702: 	// cmplw cr6,r3,r9
21703: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
21704: 	// beq cr6,0x82783c9c
21705: 	if (ctx.cr6.eq) goto loc_82783C9C;
21706: 	// addi r11,r11,1
21707: 	ctx.r11.s64 = ctx.r11.s64 + 1;
21708: 	// addi r10,r10,4
21709: 	ctx.r10.s64 = ctx.r10.s64 + 4;
21710: 	// cmplw cr6,r11,r30
21711: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r30.u32, ctx.xer);
21712: 	// blt cr6,0x82783c80
21713: 	if (ctx.cr6.lt) goto loc_82783C80;
21714: loc_82783C9C:
21715: 	// cmplw cr6,r11,r30
21716: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r30.u32, ctx.xer);
21717: 	// blt cr6,0x82783cc0
21718: 	if (ctx.cr6.lt) goto loc_82783CC0;
21719: loc_82783CA4:
21720: 	// lwz r10,100(r8)
21721: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r8.u32 + 100);
21722: 	// rlwinm r9,r11,2,0,29
21723: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
21724: 	// addi r3,r1,224
21725: 	ctx.r3.s64 = ctx.r1.s64 + 224;
21726: 	// addi r31,r1,176
21727: 	ctx.r31.s64 = ctx.r1.s64 + 176;
21728: 	// addi r30,r30,1
21729: 	ctx.r30.s64 = ctx.r30.s64 + 1;
21730: 	// stwx r10,r9,r3
21731: 	REX_STORE_U32(ctx.r9.u32 + ctx.r3.u32, ctx.r10.u32);
21732: 	// stbx r5,r11,r31
21733: 	REX_STORE_U8(ctx.r11.u32 + ctx.r31.u32, ctx.r5.u8);
21734: loc_82783CC0:
21735: 	// cmplwi cr6,r26,0
21736: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
21737: 	// beq cr6,0x82783ce0
21738: 	if (ctx.cr6.eq) goto loc_82783CE0;
21739: 	// cmplwi cr6,r26,2
21740: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 2, ctx.xer);
21741: 	// beq cr6,0x82783ce0
21742: 	if (ctx.cr6.eq) goto loc_82783CE0;
21743: 	// cmplwi cr6,r26,4
21744: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 4, ctx.xer);
21745: 	// beq cr6,0x82783ce0
21746: 	if (ctx.cr6.eq) goto loc_82783CE0;
21747: 	// cmplwi cr6,r26,6
21748: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 6, ctx.xer);
21749: 	// bne cr6,0x82783d04
21750: 	if (!ctx.cr6.eq) goto loc_82783D04;
21751: loc_82783CE0:
21752: 	// cmplw cr6,r7,r4
21753: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r4.u32, ctx.xer);
21754: 	// blt cr6,0x82783d04
21755: 	if (ctx.cr6.lt) goto loc_82783D04;
21756: 	// lwz r9,24(r8)
21757: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r8.u32 + 24);
21758: 	// addi r10,r1,176
21759: 	ctx.r10.s64 = ctx.r1.s64 + 176;
21760: 	// addi r9,r9,4
21761: 	ctx.r9.s64 = ctx.r9.s64 + 4;
21762: 	// slw r9,r27,r9
21763: 	ctx.r9.u64 = ctx.r9.u8 & 0x20 ? 0 : (ctx.r27.u32 << (ctx.r9.u8 & 0x3F));
21764: 	// lbzx r8,r11,r10
21765: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r11.u32 + ctx.r10.u32);
21766: 	// or r9,r9,r8
21767: 	ctx.r9.u64 = ctx.r9.u64 | ctx.r8.u64;
21768: 	// stbx r9,r11,r10
21769: 	REX_STORE_U8(ctx.r11.u32 + ctx.r10.u32, ctx.r9.u8);
21770: loc_82783D04:
21771: 	// addi r7,r7,1
21772: 	ctx.r7.s64 = ctx.r7.s64 + 1;
21773: 	// addi r6,r6,4
21774: 	ctx.r6.s64 = ctx.r6.s64 + 4;
21775: 	// cmplw cr6,r7,r21
21776: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r21.u32, ctx.xer);
21777: 	// blt cr6,0x82783c5c
21778: 	if (ctx.cr6.lt) goto loc_82783C5C;
21779: loc_82783D14:
21780: 	// mr r11,r27
21781: 	ctx.r11.u64 = ctx.r27.u64;
21782: 	// cmplwi cr6,r30,1
21783: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 1, ctx.xer);
21784: 	// ble cr6,0x82783d94
21785: 	if (!ctx.cr6.gt) goto loc_82783D94;
21786: 	// addi r9,r1,228
21787: 	ctx.r9.s64 = ctx.r1.s64 + 228;
21788: loc_82783D24:
21789: 	// addi r8,r1,176
21790: 	ctx.r8.s64 = ctx.r1.s64 + 176;
21791: 	// lwz r3,0(r9)
21792: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r9.u32 + 0);
21793: 	// mr r10,r11
21794: 	ctx.r10.u64 = ctx.r11.u64;
21795: 	// add r8,r11,r8
21796: 	ctx.r8.u64 = ctx.r11.u64 + ctx.r8.u64;
21797: 	// cmplwi cr6,r11,0
21798: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21799: 	// lbz r6,0(r8)
21800: 	ctx.r6.u64 = REX_LOAD_U8(ctx.r8.u32 + 0);
21801: 	// beq cr6,0x82783d70
21802: 	if (ctx.cr6.eq) goto loc_82783D70;
21803: 	// clrlwi r4,r6,24
21804: 	ctx.r4.u64 = ctx.r6.u32 & 0xFF;
21805: 	// addi r8,r8,1
21806: 	ctx.r8.s64 = ctx.r8.s64 + 1;
21807: 	// addi r7,r9,4
21808: 	ctx.r7.s64 = ctx.r9.s64 + 4;
21809: loc_82783D4C:
21810: 	// lbz r5,-2(r8)
21811: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r8.u32 + -2);
21812: 	// mr r31,r5
21813: 	ctx.r31.u64 = ctx.r5.u64;
21814: 	// cmplw cr6,r5,r4
21815: 	ctx.cr6.compare<uint32_t>(ctx.r5.u32, ctx.r4.u32, ctx.xer);
21816: 	// ble cr6,0x82783d70
21817: 	if (!ctx.cr6.gt) goto loc_82783D70;
21818: 	// lwz r31,-8(r7)
21819: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r7.u32 + -8);
21820: 	// addic. r10,r10,-1
21821: 	ctx.xer.ca = ctx.r10.u32 > 0;
21822: 	ctx.r10.s64 = ctx.r10.s64 + -1;
21823: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
21824: 	// stbu r5,-1(r8)
21825: 	ea = -1 + ctx.r8.u32;
21826: 	REX_STORE_U8(ea, ctx.r5.u8);
21827: 	ctx.r8.u32 = ea;
21828: 	// stwu r31,-4(r7)
21829: 	ea = -4 + ctx.r7.u32;
21830: 	REX_STORE_U32(ea, ctx.r31.u32);
21831: 	ctx.r7.u32 = ea;
21832: 	// bne 0x82783d4c
21833: 	if (!ctx.cr0.eq) goto loc_82783D4C;
21834: loc_82783D70:
21835: 	// addi r8,r1,176
21836: 	ctx.r8.s64 = ctx.r1.s64 + 176;
21837: 	// rlwinm r7,r10,2,0,29
21838: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
21839: 	// addi r5,r1,224
21840: 	ctx.r5.s64 = ctx.r1.s64 + 224;
21841: 	// addi r11,r11,1
21842: 	ctx.r11.s64 = ctx.r11.s64 + 1;
21843: 	// addi r9,r9,4
21844: 	ctx.r9.s64 = ctx.r9.s64 + 4;
21845: 	// cmplw cr6,r11,r30
21846: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r30.u32, ctx.xer);
21847: 	// stbx r6,r10,r8
21848: 	REX_STORE_U8(ctx.r10.u32 + ctx.r8.u32, ctx.r6.u8);
21849: 	// stwx r3,r7,r5
21850: 	REX_STORE_U32(ctx.r7.u32 + ctx.r5.u32, ctx.r3.u32);
21851: 	// blt cr6,0x82783d24
21852: 	if (ctx.cr6.lt) goto loc_82783D24;
21853: loc_82783D94:
21854: 	// addi r29,r1,128
21855: 	ctx.r29.s64 = ctx.r1.s64 + 128;
21856: 	// b 0x82783dfc
21857: 	goto loc_82783DFC;
21858: loc_82783D9C:
21859: 	// stb r5,176(r1)
21860: 	REX_STORE_U8(ctx.r1.u32 + 176, ctx.r5.u8);
21861: 	// clrlwi. r26,r5,28
21862: 	ctx.r26.u64 = ctx.r5.u32 & 0xF;
21863: 	ctx.cr0.compare<int32_t>(ctx.r26.s32, 0, ctx.xer);
21864: 	// stw r22,224(r1)
21865: 	REX_STORE_U32(ctx.r1.u32 + 224, ctx.r22.u32);
21866: 	// beq 0x82783dcc
21867: 	if (ctx.cr0.eq) goto loc_82783DCC;
21868: 	// cmplwi cr6,r26,2
21869: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 2, ctx.xer);
21870: 	// beq cr6,0x82783dcc
21871: 	if (ctx.cr6.eq) goto loc_82783DCC;
21872: 	// cmplwi cr6,r26,4
21873: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 4, ctx.xer);
21874: 	// beq cr6,0x82783dcc
21875: 	if (ctx.cr6.eq) goto loc_82783DCC;
21876: 	// cmplwi cr6,r26,6
21877: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 6, ctx.xer);
21878: 	// beq cr6,0x82783dcc
21879: 	if (ctx.cr6.eq) goto loc_82783DCC;
21880: 	// mr r24,r22
21881: 	ctx.r24.u64 = ctx.r22.u64;
21882: 	// b 0x82783dd8
21883: 	goto loc_82783DD8;
21884: loc_82783DCC:
21885: 	// ori r11,r25,240
21886: 	ctx.r11.u64 = ctx.r25.u64 | 240;
21887: 	// mr r24,r27
21888: 	ctx.r24.u64 = ctx.r27.u64;
21889: 	// stb r11,176(r1)
21890: 	REX_STORE_U8(ctx.r1.u32 + 176, ctx.r11.u8);
21891: loc_82783DD8:
21892: 	// lwz r11,400(r19)
21893: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r19.u32 + 400);
21894: 	// cmplwi cr6,r11,0
21895: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21896: 	// beq cr6,0x82783df4
21897: 	if (ctx.cr6.eq) goto loc_82783DF4;
21898: 	// lwz r11,44(r28)
21899: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
21900: 	// mr r30,r27
21901: 	ctx.r30.u64 = ctx.r27.u64;
21902: 	// cmpwi cr6,r11,0
21903: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
21904: 	// beq cr6,0x82783df8
21905: 	if (ctx.cr6.eq) goto loc_82783DF8;
21906: loc_82783DF4:
21907: 	// mr r30,r22
21908: 	ctx.r30.u64 = ctx.r22.u64;
21909: loc_82783DF8:
21910: 	// mr r29,r22
21911: 	ctx.r29.u64 = ctx.r22.u64;
21912: loc_82783DFC:
21913: 	// mr r31,r22
21914: 	ctx.r31.u64 = ctx.r22.u64;
21915: 	// cmplwi cr6,r30,0
21916: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
21917: 	// beq cr6,0x82783fc4
21918: 	if (ctx.cr6.eq) goto loc_82783FC4;
21919: loc_82783E08:
21920: 	// addi r10,r1,176
21921: 	ctx.r10.s64 = ctx.r1.s64 + 176;
21922: 	// lwz r11,24(r28)
21923: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 24);
21924: 	// stw r27,148(r1)
21925: 	REX_STORE_U32(ctx.r1.u32 + 148, ctx.r27.u32);
21926: 	// mr r8,r27
21927: 	ctx.r8.u64 = ctx.r27.u64;
21928: 	// add r10,r31,r10
21929: 	ctx.r10.u64 = ctx.r31.u64 + ctx.r10.u64;
21930: 	// cmplwi cr6,r11,0
21931: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21932: 	// stw r10,144(r1)
21933: 	REX_STORE_U32(ctx.r1.u32 + 144, ctx.r10.u32);
21934: 	// beq cr6,0x82783e38
21935: 	if (ctx.cr6.eq) goto loc_82783E38;
21936: 	// lwz r9,20(r28)
21937: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r28.u32 + 20);
21938: 	// li r8,2
21939: 	ctx.r8.s64 = 2;
21940: 	// stw r11,156(r1)
21941: 	REX_STORE_U32(ctx.r1.u32 + 156, ctx.r11.u32);
21942: 	// stw r9,152(r1)
21943: 	REX_STORE_U32(ctx.r1.u32 + 152, ctx.r9.u32);
21944: loc_82783E38:
21945: 	// lwz r11,32(r28)
21946: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 32);
21947: 	// cmplwi cr6,r11,0
21948: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21949: 	// beq cr6,0x82783e60
21950: 	if (ctx.cr6.eq) goto loc_82783E60;
21951: 	// lwz r9,28(r28)
21952: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r28.u32 + 28);
21953: 	// rlwinm r7,r8,3,0,28
21954: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 3) & 0xFFFFFFF8;
21955: 	// addi r6,r1,144
21956: 	ctx.r6.s64 = ctx.r1.s64 + 144;
21957: 	// addi r5,r1,148
21958: 	ctx.r5.s64 = ctx.r1.s64 + 148;
21959: 	// addi r8,r8,1
21960: 	ctx.r8.s64 = ctx.r8.s64 + 1;
21961: 	// stwx r9,r7,r6
21962: 	REX_STORE_U32(ctx.r7.u32 + ctx.r6.u32, ctx.r9.u32);
21963: 	// stwx r11,r7,r5
21964: 	REX_STORE_U32(ctx.r7.u32 + ctx.r5.u32, ctx.r11.u32);
21965: loc_82783E60:
21966: 	// cmplwi cr6,r26,15
21967: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 15, ctx.xer);
21968: 	// beq cr6,0x82783ec0
21969: 	if (ctx.cr6.eq) goto loc_82783EC0;
21970: 	// lwz r11,36(r28)
21971: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 36);
21972: 	// rlwinm. r9,r11,0,26,26
21973: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x20;
21974: 	ctx.cr0.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
21975: 	// beq 0x82783e7c
21976: 	if (ctx.cr0.eq) goto loc_82783E7C;
21977: 	// li r11,6
21978: 	ctx.r11.s64 = 6;
21979: 	// b 0x82783e90
21980: 	goto loc_82783E90;
21981: loc_82783E7C:
21982: 	// rlwinm r11,r11,0,25,25
21983: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x40;
21984: 	// cntlzw r11,r11
21985: 	ctx.r11.u64 = ctx.r11.u32 == 0 ? 32 : __builtin_clz(ctx.r11.u32);
21986: 	// rlwinm r11,r11,27,31,31
21987: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 27) & 0x1;
21988: 	// xori r11,r11,1
21989: 	ctx.r11.u64 = ctx.r11.u64 ^ 1;
21990: 	// addi r11,r11,7
21991: 	ctx.r11.s64 = ctx.r11.s64 + 7;
21992: loc_82783E90:
21993: 	// stw r11,104(r1)
21994: 	REX_STORE_U32(ctx.r1.u32 + 104, ctx.r11.u32);
21995: 	// cmplwi cr6,r26,2
21996: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 2, ctx.xer);
21997: 	// beq cr6,0x82783ea4
21998: 	if (ctx.cr6.eq) goto loc_82783EA4;
21999: 	// cmplwi cr6,r26,6
22000: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 6, ctx.xer);
22001: 	// bne cr6,0x82783ea8
22002: 	if (!ctx.cr6.eq) goto loc_82783EA8;
22003: loc_82783EA4:
22004: 	// oris r23,r23,256
22005: 	ctx.r23.u64 = ctx.r23.u64 | 16777216;
22006: loc_82783EA8:
22007: 	// lhz r11,48(r28)
22008: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 48);
22009: 	// lbz r10,0(r10)
22010: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r10.u32 + 0);
22011: 	// rlwimi r10,r11,8,0,23
22012: 	ctx.r10.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 8) & 0xFFFFFF00) | (ctx.r10.u64 & 0xFFFFFFFF000000FF);
22013: 	// rlwinm r11,r10,0,0,27
22014: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0xFFFFFFF0;
22015: 	// stw r11,108(r1)
22016: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r11.u32);
22017: 	// b 0x82783ee4
22018: 	goto loc_82783EE4;
22019: loc_82783EC0:
22020: 	// rlwinm r11,r25,0,24,27
22021: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r25.u32 | (ctx.r25.u64 << 32), 0) & 0xF0;
22022: 	// stw r22,108(r1)
22023: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r22.u32);
22024: 	// li r10,15
22025: 	ctx.r10.s64 = 15;
22026: 	// addi r11,r11,-112
22027: 	ctx.r11.s64 = ctx.r11.s64 + -112;
22028: 	// oris r23,r23,256
22029: 	ctx.r23.u64 = ctx.r23.u64 | 16777216;
22030: 	// subfic r11,r11,0
22031: 	ctx.xer.ca = ctx.r11.u32 <= 0;
22032: 	ctx.r11.u64 = static_cast<uint64_t>(0) - ctx.r11.u64;
22033: 	// subfe r11,r11,r11
22034: 	temp.u8 = (~ctx.r11.u32 + ctx.r11.u32 < ~ctx.r11.u32) | (~ctx.r11.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
22035: 	ctx.r11.u64 = ~ctx.r11.u64 + ctx.r11.u64 + ctx.xer.ca;
22036: 	ctx.xer.ca = temp.u8;
22037: 	// and r11,r11,r10
22038: 	ctx.r11.u64 = ctx.r11.u64 & ctx.r10.u64;
22039: 	// stw r11,104(r1)
22040: 	REX_STORE_U32(ctx.r1.u32 + 104, ctx.r11.u32);
22041: loc_82783EE4:
22042: 	// lwz r9,40(r28)
22043: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r28.u32 + 40);
22044: 	// rlwinm r10,r31,2,0,29
22045: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r31.u32 | (ctx.r31.u64 << 32), 2) & 0xFFFFFFFC;
22046: 	// addi r11,r1,224
22047: 	ctx.r11.s64 = ctx.r1.s64 + 224;
22048: 	// stw r27,128(r1)
22049: 	REX_STORE_U32(ctx.r1.u32 + 128, ctx.r27.u32);
22050: 	// addi r31,r31,1
22051: 	ctx.r31.s64 = ctx.r31.s64 + 1;
22052: 	// stw r22,132(r1)
22053: 	REX_STORE_U32(ctx.r1.u32 + 132, ctx.r22.u32);
22054: 	// add r11,r10,r11
22055: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
22056: 	// stw r27,140(r1)
22057: 	REX_STORE_U32(ctx.r1.u32 + 140, ctx.r27.u32);
22058: 	// mr r10,r27
22059: 	ctx.r10.u64 = ctx.r27.u64;
22060: 	// stw r9,112(r1)
22061: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r9.u32);
22062: 	// cmplw cr6,r31,r30
22063: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
22064: 	// stw r11,136(r1)
22065: 	REX_STORE_U32(ctx.r1.u32 + 136, ctx.r11.u32);
22066: 	// bge cr6,0x82783f48
22067: 	if (!ctx.cr6.lt) goto loc_82783F48;
22068: 	// addi r11,r1,176
22069: 	ctx.r11.s64 = ctx.r1.s64 + 176;
22070: 	// add r11,r31,r11
22071: 	ctx.r11.u64 = ctx.r31.u64 + ctx.r11.u64;
22072: loc_82783F20:
22073: 	// lbz r9,0(r11)
22074: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
22075: 	// lbz r7,-1(r11)
22076: 	ctx.r7.u64 = REX_LOAD_U8(ctx.r11.u32 + -1);
22077: 	// cmplw cr6,r9,r7
22078: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r7.u32, ctx.xer);
22079: 	// bne cr6,0x82783f48
22080: 	if (!ctx.cr6.eq) goto loc_82783F48;
22081: 	// addi r31,r31,1
22082: 	ctx.r31.s64 = ctx.r31.s64 + 1;
22083: 	// addi r10,r10,1
22084: 	ctx.r10.s64 = ctx.r10.s64 + 1;
22085: 	// addi r11,r11,1
22086: 	ctx.r11.s64 = ctx.r11.s64 + 1;
22087: 	// stw r10,140(r1)
22088: 	REX_STORE_U32(ctx.r1.u32 + 140, ctx.r10.u32);
22089: 	// cmplw cr6,r31,r30
22090: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
22091: 	// blt cr6,0x82783f20
22092: 	if (ctx.cr6.lt) goto loc_82783F20;
22093: loc_82783F48:
22094: 	// li r10,0
22095: 	ctx.r10.s64 = 0;
22096: 	// lwz r3,400(r19)
22097: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r19.u32 + 400);
22098: 	// addi r9,r1,104
22099: 	ctx.r9.s64 = ctx.r1.s64 + 104;
22100: 	// stw r23,84(r1)
22101: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r23.u32);
22102: 	// addi r7,r1,144
22103: 	ctx.r7.s64 = ctx.r1.s64 + 144;
22104: 	// mr r6,r29
22105: 	ctx.r6.u64 = ctx.r29.u64;
22106: 	// li r5,1
22107: 	ctx.r5.s64 = 1;
22108: 	// addi r4,r1,96
22109: 	ctx.r4.s64 = ctx.r1.s64 + 96;
22110: 	// bl 0x8278e670
22111: 	ctx.lr = 0x82783F6C;
22112: 	sub_8278E670(ctx, base);
22113: 	// cmpwi r3,0
22114: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
22115: 	// blt 0x82783fec
22116: 	if (ctx.cr0.lt) goto loc_82783FEC;
22117: 	// lwz r11,740(r19)
22118: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r19.u32 + 740);
22119: 	// rlwinm. r11,r11,0,14,14
22120: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x20000;
22121: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
22122: 	// bne 0x82783fbc
22123: 	if (!ctx.cr0.eq) goto loc_82783FBC;
22124: 	// lwz r11,36(r28)
22125: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 36);
22126: 	// rlwinm. r10,r11,0,28,28
22127: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x8;
22128: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
22129: 	// beq 0x82783f9c
22130: 	if (ctx.cr0.eq) goto loc_82783F9C;
22131: 	// lwz r11,4(r28)
22132: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
22133: 	// lwz r10,396(r11)
22134: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 396);
22135: 	// ori r10,r10,4096
22136: 	ctx.r10.u64 = ctx.r10.u64 | 4096;
22137: 	// b 0x82783fb8
22138: 	goto loc_82783FB8;
22139: loc_82783F9C:
22140: 	// rlwinm. r11,r11,0,27,27
22141: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x10;
22142: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
22143: 	// lwz r11,4(r28)
22144: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
22145: 	// lwz r10,396(r11)
22146: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 396);
22147: 	// beq 0x82783fb4
22148: 	if (ctx.cr0.eq) goto loc_82783FB4;
22149: 	// ori r10,r10,2048
22150: 	ctx.r10.u64 = ctx.r10.u64 | 2048;
22151: 	// b 0x82783fb8
22152: 	goto loc_82783FB8;
22153: loc_82783FB4:
22154: 	// ori r10,r10,8192
22155: 	ctx.r10.u64 = ctx.r10.u64 | 8192;
22156: loc_82783FB8:
22157: 	// stw r10,396(r11)
22158: 	REX_STORE_U32(ctx.r11.u32 + 396, ctx.r10.u32);
22159: loc_82783FBC:
22160: 	// cmplw cr6,r31,r30
22161: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
22162: 	// blt cr6,0x82783e08
22163: 	if (ctx.cr6.lt) goto loc_82783E08;
22164: loc_82783FC4:
22165: 	// cmpwi cr6,r24,0
22166: 	ctx.cr6.compare<int32_t>(ctx.r24.s32, 0, ctx.xer);
22167: 	// beq cr6,0x8278412c
22168: 	if (ctx.cr6.eq) goto loc_8278412C;
22169: 	// lwz r11,396(r20)
22170: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r20.u32 + 396);
22171: 	// rlwinm. r11,r11,0,4,4
22172: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x8000000;
22173: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
22174: 	// bne 0x82784038
22175: 	if (!ctx.cr0.eq) goto loc_82784038;
22176: 	// cmplwi cr6,r26,6
22177: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 6, ctx.xer);
22178: 	// bne cr6,0x8278412c
22179: 	if (!ctx.cr6.eq) goto loc_8278412C;
22180: 	// lwz r11,84(r20)
22181: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r20.u32 + 84);
22182: 	// mr r10,r20
22183: 	ctx.r10.u64 = ctx.r20.u64;
22184: 	// b 0x82784010
22185: 	goto loc_82784010;
22186: loc_82783FEC:
22187: 	// lis r11,-32646
22188: 	ctx.r11.s64 = -2139488256;
22189: 	// ori r11,r11,4101
22190: 	ctx.r11.u64 = ctx.r11.u64 | 4101;
22191: 	// cmpw cr6,r3,r11
22192: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, ctx.r11.s32, ctx.xer);
22193: 	// bne cr6,0x82784130
22194: 	if (!ctx.cr6.eq) goto loc_82784130;
22195: 	// lis r3,-32761
22196: 	ctx.r3.s64 = -2147024896;
22197: 	// ori r3,r3,4328
22198: 	ctx.r3.u64 = ctx.r3.u64 | 4328;
22199: 	// b 0x82784130
22200: 	goto loc_82784130;
22201: loc_82784008:
22202: 	// mr r10,r11
22203: 	ctx.r10.u64 = ctx.r11.u64;
22204: 	// lwz r11,84(r11)
22205: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
22206: loc_82784010:
22207: 	// cmplwi r11,0
22208: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
22209: 	// bne 0x82784008
22210: 	if (!ctx.cr0.eq) goto loc_82784008;
22211: 	// b 0x82784028
22212: 	goto loc_82784028;
22213: loc_8278401C:
22214: 	// lwz r10,88(r10)
22215: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 88);
22216: 	// cmplwi cr6,r10,0
22217: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
22218: 	// beq cr6,0x8278412c
22219: 	if (ctx.cr6.eq) goto loc_8278412C;
22220: loc_82784028:
22221: 	// lwz r11,396(r10)
22222: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 396);
22223: 	// rlwinm. r11,r11,0,4,4
22224: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x8000000;
22225: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
22226: 	// beq 0x8278401c
22227: 	if (ctx.cr0.eq) goto loc_8278401C;
22228: 	// mr r20,r10
22229: 	ctx.r20.u64 = ctx.r10.u64;
22230: loc_82784038:
22231: 	// addi r11,r1,208
22232: 	ctx.r11.s64 = ctx.r1.s64 + 208;
22233: 	// mr r5,r22
22234: 	ctx.r5.u64 = ctx.r22.u64;
22235: 	// addi r4,r11,-4
22236: 	ctx.r4.s64 = ctx.r11.s64 + -4;
22237: 	// addi r8,r20,280
22238: 	ctx.r8.s64 = ctx.r20.s64 + 280;
22239: 	// addi r9,r20,136
22240: 	ctx.r9.s64 = ctx.r20.s64 + 136;
22241: 	// addi r3,r19,380
22242: 	ctx.r3.s64 = ctx.r19.s64 + 380;
22243: 	// li r31,4
22244: 	ctx.r31.s64 = 4;
22245: loc_82784054:
22246: 	// cmplwi cr6,r21,0
22247: 	ctx.cr6.compare<uint32_t>(ctx.r21.u32, 0, ctx.xer);
22248: 	// beq cr6,0x827840a0
22249: 	if (ctx.cr6.eq) goto loc_827840A0;
22250: 	// lwz r11,12(r28)
22251: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 12);
22252: 	// mr r7,r22
22253: 	ctx.r7.u64 = ctx.r22.u64;
22254: 	// cmplw cr6,r11,r21
22255: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r21.u32, ctx.xer);
22256: 	// bge cr6,0x827840dc
22257: 	if (!ctx.cr6.lt) goto loc_827840DC;
22258: 	// subf r30,r11,r21
22259: 	ctx.r30.u64 = ctx.r21.u64 - ctx.r11.u64;
22260: 	// lwz r10,8(r28)
22261: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 8);
22262: 	// rlwinm r11,r11,2,0,29
22263: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
22264: 	// lwz r6,0(r3)
22265: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
22266: 	// add r11,r11,r10
22267: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
22268: 	// mtctr r30
22269: 	ctx.ctr.u64 = ctx.r30.u64;
22270: loc_82784084:
22271: 	// lwz r10,0(r11)
22272: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
22273: 	// cmplw cr6,r10,r6
22274: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r6.u32, ctx.xer);
22275: 	// bne cr6,0x82784094
22276: 	if (!ctx.cr6.eq) goto loc_82784094;
22277: 	// mr r7,r6
22278: 	ctx.r7.u64 = ctx.r6.u64;
22279: loc_82784094:
22280: 	// addi r11,r11,4
22281: 	ctx.r11.s64 = ctx.r11.s64 + 4;
22282: 	// bdnz 0x82784084
22283: 	--ctx.ctr.u64;
22284: 	if (ctx.ctr.u32 != 0) goto loc_82784084;
22285: 	// b 0x827840a4
22286: 	goto loc_827840A4;
22287: loc_827840A0:
22288: 	// lwz r7,0(r3)
22289: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
22290: loc_827840A4:
22291: 	// cmplwi cr6,r7,0
22292: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, 0, ctx.xer);
22293: 	// beq cr6,0x827840dc
22294: 	if (ctx.cr6.eq) goto loc_827840DC;
22295: 	// lwz r11,396(r7)
22296: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r7.u32 + 396);
22297: 	// rlwinm. r11,r11,0,4,4
22298: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x8000000;
22299: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
22300: 	// beq 0x827840dc
22301: 	if (ctx.cr0.eq) goto loc_827840DC;
22302: 	// stwu r7,4(r4)
22303: 	ea = 4 + ctx.r4.u32;
22304: 	REX_STORE_U32(ea, ctx.r7.u32);
22305: 	ctx.r4.u32 = ea;
22306: 	// addi r5,r5,1
22307: 	ctx.r5.s64 = ctx.r5.s64 + 1;
22308: 	// lwz r10,32(r28)
22309: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 32);
22310: 	// ld r11,0(r9)
22311: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r9.u32 + 0);
22312: 	// add r11,r10,r11
22313: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
22314: 	// std r11,0(r9)
22315: 	REX_STORE_U64(ctx.r9.u32 + 0, ctx.r11.u64);
22316: 	// lwz r11,0(r8)
22317: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r8.u32 + 0);
22318: 	// addi r11,r11,1
22319: 	ctx.r11.s64 = ctx.r11.s64 + 1;
22320: 	// stw r11,0(r8)
22321: 	REX_STORE_U32(ctx.r8.u32 + 0, ctx.r11.u32);
22322: loc_827840DC:
22323: 	// addic. r31,r31,-1
22324: 	ctx.xer.ca = ctx.r31.u32 > 0;
22325: 	ctx.r31.s64 = ctx.r31.s64 + -1;
22326: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
22327: 	// addi r9,r9,8
22328: 	ctx.r9.s64 = ctx.r9.s64 + 8;
22329: 	// addi r3,r3,4
22330: 	ctx.r3.s64 = ctx.r3.s64 + 4;
22331: 	// addi r8,r8,4
22332: 	ctx.r8.s64 = ctx.r8.s64 + 4;
22333: 	// bne 0x82784054
22334: 	if (!ctx.cr0.eq) goto loc_82784054;
22335: 	// cmplwi cr6,r5,0
22336: 	ctx.cr6.compare<uint32_t>(ctx.r5.u32, 0, ctx.xer);
22337: 	// beq cr6,0x8278412c
22338: 	if (ctx.cr6.eq) goto loc_8278412C;
22339: 	// lwz r3,12(r19)
22340: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r19.u32 + 12);
22341: 	// addi r6,r1,208
22342: 	ctx.r6.s64 = ctx.r1.s64 + 208;
22343: 	// lwz r11,44(r28)
22344: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
22345: 	// mr r4,r20
22346: 	ctx.r4.u64 = ctx.r20.u64;
22347: 	// lwz r8,32(r28)
22348: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r28.u32 + 32);
22349: 	// addic r11,r11,-1
22350: 	ctx.xer.ca = ctx.r11.u32 > 0;
22351: 	ctx.r11.s64 = ctx.r11.s64 + -1;
22352: 	// lwz r7,28(r28)
22353: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r28.u32 + 28);
22354: 	// lwz r10,0(r3)
22355: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
22356: 	// subfe r11,r11,r11
22357: 	temp.u8 = (~ctx.r11.u32 + ctx.r11.u32 < ~ctx.r11.u32) | (~ctx.r11.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
22358: 	ctx.r11.u64 = ~ctx.r11.u64 + ctx.r11.u64 + ctx.xer.ca;
22359: 	ctx.xer.ca = temp.u8;
22360: 	// and r5,r11,r5
22361: 	ctx.r5.u64 = ctx.r11.u64 & ctx.r5.u64;
22362: 	// lwz r11,16(r10)
22363: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 16);
22364: 	// mtctr r11
22365: 	ctx.ctr.u64 = ctx.r11.u64;
22366: 	// bctrl 
22367: 	ctx.lr = 0x8278412C;
22368: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
22369: loc_8278412C:
22370: 	// mr r3,r22
22371: 	ctx.r3.u64 = ctx.r22.u64;
22372: loc_82784130:
22373: 	// addi r1,r1,464
22374: 	ctx.r1.s64 = ctx.r1.s64 + 464;
22375: 	// b 0x827566e4
22376: 	__restgprlr_19(ctx, base);
22377: 	return;
22378: }

--- sub_82616A10 harmonyrecomp_recomp.38.cpp:3059-3442, heuristic score 75 ---
3059: DEFINE_REX_FUNC(sub_82616A10) {
3060: 	REX_FUNC_PROLOGUE();
3061: 	uint32_t ea{};
3062: 	// mflr r12
3063: 	ctx.r12.u64 = ctx.lr;
3064: 	// bl 0x8275668c
3065: 	ctx.lr = 0x82616A18;
3066: 	__savegprlr_17(ctx, base);
3067: 	// stwu r1,-208(r1)
3068: 	ea = -208 + ctx.r1.u32;
3069: 	REX_STORE_U32(ea, ctx.r1.u32);
3070: 	ctx.r1.u32 = ea;
3071: 	// lbz r11,28(r4)
3072: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r4.u32 + 28);
3073: 	// mr r25,r3
3074: 	ctx.r25.u64 = ctx.r3.u64;
3075: 	// mr r31,r4
3076: 	ctx.r31.u64 = ctx.r4.u64;
3077: 	// li r4,4
3078: 	ctx.r4.s64 = 4;
3079: 	// rotlwi r3,r11,2
3080: 	ctx.r3.u64 = __builtin_rotateleft32(ctx.r11.u32, 2);
3081: 	// bl 0x826151c0
3082: 	ctx.lr = 0x82616A34;
3083: 	sub_826151C0(ctx, base);
3084: 	// cmplwi r3,0
3085: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
3086: 	// beq 0x82616c84
3087: 	if (ctx.cr0.eq) goto loc_82616C84;
3088: 	// li r22,0
3089: 	ctx.r22.s64 = 0;
3090: 	// stw r3,8(r25)
3091: 	REX_STORE_U32(ctx.r25.u32 + 8, ctx.r3.u32);
3092: 	// lwz r11,8(r31)
3093: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
3094: 	// clrlwi. r11,r11,31
3095: 	ctx.r11.u64 = ctx.r11.u32 & 0x1;
3096: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3097: 	// mr r17,r22
3098: 	ctx.r17.u64 = ctx.r22.u64;
3099: 	// beq 0x82616a78
3100: 	if (ctx.cr0.eq) goto loc_82616A78;
3101: 	// lwz r11,12(r31)
3102: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 12);
3103: 	// add r30,r11,r31
3104: 	ctx.r30.u64 = ctx.r11.u64 + ctx.r31.u64;
3105: 	// lwzx r11,r11,r31
3106: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
3107: 	// add r3,r11,r31
3108: 	ctx.r3.u64 = ctx.r11.u64 + ctx.r31.u64;
3109: 	// lbz r4,8(r30)
3110: 	ctx.r4.u64 = REX_LOAD_U8(ctx.r30.u32 + 8);
3111: 	// bl 0x82627438
3112: 	ctx.lr = 0x82616A6C;
3113: 	sub_82627438(ctx, base);
3114: 	// stw r3,12(r25)
3115: 	REX_STORE_U32(ctx.r25.u32 + 12, ctx.r3.u32);
3116: 	// lwz r11,4(r30)
3117: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
3118: 	// add r17,r11,r31
3119: 	ctx.r17.u64 = ctx.r11.u64 + ctx.r31.u64;
3120: loc_82616A78:
3121: 	// lwz r11,16(r31)
3122: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 16);
3123: 	// mr r24,r22
3124: 	ctx.r24.u64 = ctx.r22.u64;
3125: 	// lwz r10,20(r31)
3126: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 20);
3127: 	// lwz r9,24(r31)
3128: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
3129: 	// add r11,r11,r31
3130: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r31.u64;
3131: 	// lbz r8,28(r31)
3132: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
3133: 	// add r20,r10,r31
3134: 	ctx.r20.u64 = ctx.r10.u64 + ctx.r31.u64;
3135: 	// add r18,r9,r31
3136: 	ctx.r18.u64 = ctx.r9.u64 + ctx.r31.u64;
3137: 	// cmplwi r8,0
3138: 	ctx.cr0.compare<uint32_t>(ctx.r8.u32, 0, ctx.xer);
3139: 	// beq 0x82616c70
3140: 	if (ctx.cr0.eq) goto loc_82616C70;
3141: 	// addi r21,r11,5
3142: 	ctx.r21.s64 = ctx.r11.s64 + 5;
3143: 	// lis r11,-32110
3144: 	ctx.r11.s64 = -2104360960;
3145: 	// mr r26,r22
3146: 	ctx.r26.u64 = ctx.r22.u64;
3147: 	// mr r27,r21
3148: 	ctx.r27.u64 = ctx.r21.u64;
3149: 	// lis r19,-32110
3150: 	ctx.r19.s64 = -2104360960;
3151: 	// addi r23,r11,-11708
3152: 	ctx.r23.s64 = ctx.r11.s64 + -11708;
3153: loc_82616AB8:
3154: 	// lwz r11,8(r25)
3155: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 8);
3156: 	// mr r10,r22
3157: 	ctx.r10.u64 = ctx.r22.u64;
3158: 	// cmplwi cr6,r24,0
3159: 	ctx.cr6.compare<uint32_t>(ctx.r24.u32, 0, ctx.xer);
3160: 	// stwx r22,r26,r11
3161: 	REX_STORE_U32(ctx.r26.u32 + ctx.r11.u32, ctx.r22.u32);
3162: 	// beq cr6,0x82616b30
3163: 	if (ctx.cr6.eq) goto loc_82616B30;
3164: 	// lwz r9,-5(r27)
3165: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r27.u32 + -5);
3166: 	// mr r11,r21
3167: 	ctx.r11.u64 = ctx.r21.u64;
3168: loc_82616AD4:
3169: 	// lwz r8,-5(r11)
3170: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + -5);
3171: 	// cmplw cr6,r9,r8
3172: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r8.u32, ctx.xer);
3173: 	// bne cr6,0x82616b00
3174: 	if (!ctx.cr6.eq) goto loc_82616B00;
3175: 	// lbz r8,-1(r11)
3176: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r11.u32 + -1);
3177: 	// lbz r7,-1(r27)
3178: 	ctx.r7.u64 = REX_LOAD_U8(ctx.r27.u32 + -1);
3179: 	// cmplw cr6,r7,r8
3180: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r8.u32, ctx.xer);
3181: 	// bne cr6,0x82616b00
3182: 	if (!ctx.cr6.eq) goto loc_82616B00;
3183: 	// lbz r8,0(r11)
3184: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
3185: 	// lbz r7,0(r27)
3186: 	ctx.r7.u64 = REX_LOAD_U8(ctx.r27.u32 + 0);
3187: 	// cmplw cr6,r7,r8
3188: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r8.u32, ctx.xer);
3189: 	// beq cr6,0x82616b14
3190: 	if (ctx.cr6.eq) goto loc_82616B14;
3191: loc_82616B00:
3192: 	// addi r10,r10,1
3193: 	ctx.r10.s64 = ctx.r10.s64 + 1;
3194: 	// addi r11,r11,8
3195: 	ctx.r11.s64 = ctx.r11.s64 + 8;
3196: 	// cmplw cr6,r10,r24
3197: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r24.u32, ctx.xer);
3198: 	// blt cr6,0x82616ad4
3199: 	if (ctx.cr6.lt) goto loc_82616AD4;
3200: 	// b 0x82616b30
3201: 	goto loc_82616B30;
3202: loc_82616B14:
3203: 	// lwz r11,8(r25)
3204: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 8);
3205: 	// rlwinm r10,r10,2,0,29
3206: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
3207: 	// lwzx r10,r10,r11
3208: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
3209: 	// stwx r10,r26,r11
3210: 	REX_STORE_U32(ctx.r26.u32 + ctx.r11.u32, ctx.r10.u32);
3211: 	// lwz r11,8(r25)
3212: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 8);
3213: 	// lwzx r3,r26,r11
3214: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r26.u32 + ctx.r11.u32);
3215: 	// bl 0x8262c9c8
3216: 	ctx.lr = 0x82616B30;
3217: 	sub_8262C9C8(ctx, base);
3218: loc_82616B30:
3219: 	// lwz r11,8(r25)
3220: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 8);
3221: 	// lwzx r11,r26,r11
3222: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + ctx.r11.u32);
3223: 	// cmplwi cr6,r11,0
3224: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
3225: 	// bne cr6,0x82616c58
3226: 	if (!ctx.cr6.eq) goto loc_82616C58;
3227: 	// lbz r11,-1(r27)
3228: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r27.u32 + -1);
3229: 	// mr r4,r22
3230: 	ctx.r4.u64 = ctx.r22.u64;
3231: 	// lwz r10,-5(r27)
3232: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + -5);
3233: 	// rotlwi r11,r11,3
3234: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 3);
3235: 	// clrlwi. r10,r10,31
3236: 	ctx.r10.u64 = ctx.r10.u32 & 0x1;
3237: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
3238: 	// lwzx r11,r11,r20
3239: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r20.u32);
3240: 	// add r3,r11,r31
3241: 	ctx.r3.u64 = ctx.r11.u64 + ctx.r31.u64;
3242: 	// bne 0x82616b70
3243: 	if (!ctx.cr0.eq) goto loc_82616B70;
3244: 	// lbz r11,0(r27)
3245: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r27.u32 + 0);
3246: 	// rotlwi r11,r11,3
3247: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 3);
3248: 	// lwzx r11,r11,r18
3249: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r18.u32);
3250: 	// add r4,r11,r31
3251: 	ctx.r4.u64 = ctx.r11.u64 + ctx.r31.u64;
3252: loc_82616B70:
3253: 	// bl 0x8262c638
3254: 	ctx.lr = 0x82616B74;
3255: 	sub_8262C638(ctx, base);
3256: 	// lwz r11,8(r25)
3257: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 8);
3258: 	// stwx r3,r26,r11
3259: 	REX_STORE_U32(ctx.r26.u32 + ctx.r11.u32, ctx.r3.u32);
3260: 	// lwz r28,12(r25)
3261: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r25.u32 + 12);
3262: 	// cmplwi cr6,r28,0
3263: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 0, ctx.xer);
3264: 	// beq cr6,0x82616c58
3265: 	if (ctx.cr6.eq) goto loc_82616C58;
3266: 	// lwz r11,8(r25)
3267: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 8);
3268: 	// mr r3,r23
3269: 	ctx.r3.u64 = ctx.r23.u64;
3270: 	// lwzx r29,r26,r11
3271: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r26.u32 + ctx.r11.u32);
3272: 	// bl 0x82615358
3273: 	ctx.lr = 0x82616B98;
3274: 	sub_82615358(ctx, base);
3275: 	// cmplwi cr6,r29,0
3276: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
3277: 	// beq cr6,0x82616bbc
3278: 	if (ctx.cr6.eq) goto loc_82616BBC;
3279: 	// clrlwi r10,r29,17
3280: 	ctx.r10.u64 = ctx.r29.u32 & 0x7FFF;
3281: 	// lwz r11,-11724(r19)
3282: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r19.u32 + -11724);
3283: 	// mulli r10,r10,48
3284: 	ctx.r10.s64 = static_cast<int64_t>(ctx.r10.u64 * static_cast<uint64_t>(48));
3285: 	// lwzx r9,r10,r11
3286: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
3287: 	// add r30,r10,r11
3288: 	ctx.r30.u64 = ctx.r10.u64 + ctx.r11.u64;
3289: 	// cmplw cr6,r9,r29
3290: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r29.u32, ctx.xer);
3291: 	// beq cr6,0x82616be0
3292: 	if (ctx.cr6.eq) goto loc_82616BE0;
3293: loc_82616BBC:
3294: 	// lwsync 
3295: 	// mr r9,r23
3296: 	ctx.r9.u64 = ctx.r23.u64;
3297: loc_82616BC4:
3298: 	// mfmsr r10
3299: 	std::atomic_thread_fence(std::memory_order_seq_cst);
3300: 	ctx.r10.u64 = REX_CHECK_GLOBAL_LOCK();
3301: 	// mtmsrd r13,1
3302: 	std::atomic_thread_fence(std::memory_order_seq_cst);
3303: 	ctx.msr = (ctx.r13.u32 & 0x8020) | (ctx.msr & ~0x8020);
3304: 	REX_ENTER_GLOBAL_LOCK();
3305: 	// lwarx r11,0,r9
3306: 	ea = ctx.r9.u32;
3307: 	ctx.reserved.u32 = *(uint32_t*)REX_RAW_ADDR(ea);
3308: 	ctx.r11.u64 = __builtin_bswap32(ctx.reserved.u32);
3309: 	// stwcx. r22,0,r9
3310: 	ea = ctx.r9.u32;
3311: 	ctx.cr0.lt = 0;
3312: 	ctx.cr0.gt = 0;
3313: 	ctx.cr0.eq = __sync_bool_compare_and_swap(reinterpret_cast<uint32_t*>(REX_RAW_ADDR(ea)), ctx.reserved.s32, __builtin_bswap32(ctx.r22.s32));
3314: 	ctx.cr0.so = ctx.xer.so;
3315: 	// mtmsrd r10,1
3316: 	std::atomic_thread_fence(std::memory_order_seq_cst);
3317: 	ctx.msr = (ctx.r10.u32 & 0x8020) | (ctx.msr & ~0x8020);
3318: 	REX_LEAVE_GLOBAL_LOCK();
3319: 	// bne 0x82616bc4
3320: 	if (!ctx.cr0.eq) goto loc_82616BC4;
3321: 	// b 0x82616c58
3322: 	goto loc_82616C58;
3323: loc_82616BE0:
3324: 	// mr r3,r28
3325: 	ctx.r3.u64 = ctx.r28.u64;
3326: 	// bl 0x82627728
3327: 	ctx.lr = 0x82616BE8;
3328: 	sub_82627728(ctx, base);
3329: 	// mr r3,r28
3330: 	ctx.r3.u64 = ctx.r28.u64;
3331: 	// bl 0x826278a0
3332: 	ctx.lr = 0x82616BF0;
3333: 	sub_826278A0(ctx, base);
3334: 	// mr. r4,r3
3335: 	ctx.r4.u64 = ctx.r3.u64;
3336: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
3337: 	// bne 0x82616c24
3338: 	if (!ctx.cr0.eq) goto loc_82616C24;
3339: 	// mr r3,r28
3340: 	ctx.r3.u64 = ctx.r28.u64;
3341: 	// bl 0x826277c0
3342: 	ctx.lr = 0x82616C00;
3343: 	sub_826277C0(ctx, base);
3344: 	// lwsync 
3345: 	// mr r9,r23
3346: 	ctx.r9.u64 = ctx.r23.u64;
3347: loc_82616C08:
3348: 	// mfmsr r10
3349: 	std::atomic_thread_fence(std::memory_order_seq_cst);
3350: 	ctx.r10.u64 = REX_CHECK_GLOBAL_LOCK();
3351: 	// mtmsrd r13,1
3352: 	std::atomic_thread_fence(std::memory_order_seq_cst);
3353: 	ctx.msr = (ctx.r13.u32 & 0x8020) | (ctx.msr & ~0x8020);
3354: 	REX_ENTER_GLOBAL_LOCK();
3355: 	// lwarx r11,0,r9
3356: 	ea = ctx.r9.u32;
3357: 	ctx.reserved.u32 = *(uint32_t*)REX_RAW_ADDR(ea);
3358: 	ctx.r11.u64 = __builtin_bswap32(ctx.reserved.u32);
3359: 	// stwcx. r22,0,r9
3360: 	ea = ctx.r9.u32;
3361: 	ctx.cr0.lt = 0;
3362: 	ctx.cr0.gt = 0;
3363: 	ctx.cr0.eq = __sync_bool_compare_and_swap(reinterpret_cast<uint32_t*>(REX_RAW_ADDR(ea)), ctx.reserved.s32, __builtin_bswap32(ctx.r22.s32));
3364: 	ctx.cr0.so = ctx.xer.so;
3365: 	// mtmsrd r10,1
3366: 	std::atomic_thread_fence(std::memory_order_seq_cst);
3367: 	ctx.msr = (ctx.r10.u32 & 0x8020) | (ctx.msr & ~0x8020);
3368: 	REX_LEAVE_GLOBAL_LOCK();
3369: 	// bne 0x82616c08
3370: 	if (!ctx.cr0.eq) goto loc_82616C08;
3371: 	// b 0x82616c58
3372: 	goto loc_82616C58;
3373: loc_82616C24:
3374: 	// mr r5,r17
3375: 	ctx.r5.u64 = ctx.r17.u64;
3376: 	// lwz r6,24(r30)
3377: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
3378: 	// lwz r3,12(r30)
3379: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 12);
3380: 	// bl 0x8264acc0
3381: 	ctx.lr = 0x82616C34;
3382: 	sub_8264ACC0(ctx, base);
3383: 	// stw r28,40(r30)
3384: 	REX_STORE_U32(ctx.r30.u32 + 40, ctx.r28.u32);
3385: 	// lwsync 
3386: 	// mr r9,r23
3387: 	ctx.r9.u64 = ctx.r23.u64;
3388: loc_82616C40:
3389: 	// mfmsr r10
3390: 	std::atomic_thread_fence(std::memory_order_seq_cst);
3391: 	ctx.r10.u64 = REX_CHECK_GLOBAL_LOCK();
3392: 	// mtmsrd r13,1
3393: 	std::atomic_thread_fence(std::memory_order_seq_cst);
3394: 	ctx.msr = (ctx.r13.u32 & 0x8020) | (ctx.msr & ~0x8020);
3395: 	REX_ENTER_GLOBAL_LOCK();
3396: 	// lwarx r11,0,r9
3397: 	ea = ctx.r9.u32;
3398: 	ctx.reserved.u32 = *(uint32_t*)REX_RAW_ADDR(ea);
3399: 	ctx.r11.u64 = __builtin_bswap32(ctx.reserved.u32);
3400: 	// stwcx. r22,0,r9
3401: 	ea = ctx.r9.u32;
3402: 	ctx.cr0.lt = 0;
3403: 	ctx.cr0.gt = 0;
3404: 	ctx.cr0.eq = __sync_bool_compare_and_swap(reinterpret_cast<uint32_t*>(REX_RAW_ADDR(ea)), ctx.reserved.s32, __builtin_bswap32(ctx.r22.s32));
3405: 	ctx.cr0.so = ctx.xer.so;
3406: 	// mtmsrd r10,1
3407: 	std::atomic_thread_fence(std::memory_order_seq_cst);
3408: 	ctx.msr = (ctx.r10.u32 & 0x8020) | (ctx.msr & ~0x8020);
3409: 	REX_LEAVE_GLOBAL_LOCK();
3410: 	// bne 0x82616c40
3411: 	if (!ctx.cr0.eq) goto loc_82616C40;
3412: loc_82616C58:
3413: 	// lbz r11,28(r31)
3414: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
3415: 	// addi r24,r24,1
3416: 	ctx.r24.s64 = ctx.r24.s64 + 1;
3417: 	// addi r26,r26,4
3418: 	ctx.r26.s64 = ctx.r26.s64 + 4;
3419: 	// addi r27,r27,8
3420: 	ctx.r27.s64 = ctx.r27.s64 + 8;
3421: 	// cmplw cr6,r24,r11
3422: 	ctx.cr6.compare<uint32_t>(ctx.r24.u32, ctx.r11.u32, ctx.xer);
3423: 	// blt cr6,0x82616ab8
3424: 	if (ctx.cr6.lt) goto loc_82616AB8;
3425: loc_82616C70:
3426: 	// lwz r11,4(r31)
3427: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
3428: 	// li r3,1
3429: 	ctx.r3.s64 = 1;
3430: 	// stw r11,0(r25)
3431: 	REX_STORE_U32(ctx.r25.u32 + 0, ctx.r11.u32);
3432: 	// lbz r11,28(r31)
3433: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
3434: 	// stw r11,4(r25)
3435: 	REX_STORE_U32(ctx.r25.u32 + 4, ctx.r11.u32);
3436: loc_82616C84:
3437: 	// addi r1,r1,208
3438: 	ctx.r1.s64 = ctx.r1.s64 + 208;
3439: 	// b 0x827566dc
3440: 	__restgprlr_17(ctx, base);
3441: 	return;
3442: }

=== STORES AT +2340: first 20 contexts ===

--- sub_824457B8 harmonyrecomp_recomp.20.cpp:24180 ---
24162: 	// stfs f31,2264(r31)
24163: 	temp.f32 = float(ctx.f31.f64);
24164: 	REX_STORE_U32(ctx.r31.u32 + 2264, temp.u32);
24165: 	// stw r30,2328(r31)
24166: 	REX_STORE_U32(ctx.r31.u32 + 2328, ctx.r30.u32);
24167: 	// stfs f31,2268(r31)
24168: 	temp.f32 = float(ctx.f31.f64);
24169: 	REX_STORE_U32(ctx.r31.u32 + 2268, temp.u32);
24170: 	// stw r30,2332(r31)
24171: 	REX_STORE_U32(ctx.r31.u32 + 2332, ctx.r30.u32);
24172: 	// stfs f31,2272(r31)
24173: 	temp.f32 = float(ctx.f31.f64);
24174: 	REX_STORE_U32(ctx.r31.u32 + 2272, temp.u32);
24175: 	// stw r30,2336(r31)
24176: 	REX_STORE_U32(ctx.r31.u32 + 2336, ctx.r30.u32);
24177: 	// stfs f31,2276(r31)
24178: 	temp.f32 = float(ctx.f31.f64);
24179: 	REX_STORE_U32(ctx.r31.u32 + 2276, temp.u32);
24180: 	// stw r30,2340(r31)
24181: 	REX_STORE_U32(ctx.r31.u32 + 2340, ctx.r30.u32);
24182: 	// stfs f31,2280(r31)
24183: 	temp.f32 = float(ctx.f31.f64);
24184: 	REX_STORE_U32(ctx.r31.u32 + 2280, temp.u32);
24185: 	// stw r30,2352(r31)
24186: 	REX_STORE_U32(ctx.r31.u32 + 2352, ctx.r30.u32);
24187: 	// stfs f31,2292(r31)
24188: 	temp.f32 = float(ctx.f31.f64);
24189: 	REX_STORE_U32(ctx.r31.u32 + 2292, temp.u32);
24190: 	// stw r30,2356(r31)
24191: 	REX_STORE_U32(ctx.r31.u32 + 2356, ctx.r30.u32);
24192: 	// stfs f31,2296(r31)
24193: 	temp.f32 = float(ctx.f31.f64);
24194: 	REX_STORE_U32(ctx.r31.u32 + 2296, temp.u32);
24195: 	// stw r30,2360(r31)
24196: 	REX_STORE_U32(ctx.r31.u32 + 2360, ctx.r30.u32);
24197: 	// stfs f31,2300(r31)
24198: 	temp.f32 = float(ctx.f31.f64);

--- sub_824457B8 harmonyrecomp_recomp.20.cpp:24546 ---
24528: 	sub_82656568(ctx, base);
24529: 	// stw r3,2336(r31)
24530: 	REX_STORE_U32(ctx.r31.u32 + 2336, ctx.r3.u32);
24531: 	// mr r11,r3
24532: 	ctx.r11.u64 = ctx.r3.u64;
24533: 	// lis r10,-32186
24534: 	ctx.r10.s64 = -2109341696;
24535: 	// lis r9,-32188
24536: 	ctx.r9.s64 = -2109472768;
24537: 	// addi r4,r10,-16784
24538: 	ctx.r4.s64 = ctx.r10.s64 + -16784;
24539: 	// addi r3,r9,5376
24540: 	ctx.r3.s64 = ctx.r9.s64 + 5376;
24541: 	// mtctr r11
24542: 	ctx.ctr.u64 = ctx.r11.u64;
24543: 	// bctrl 
24544: 	ctx.lr = 0x82445AC8;
24545: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
24546: 	// stw r3,2340(r31)
24547: 	REX_STORE_U32(ctx.r31.u32 + 2340, ctx.r3.u32);
24548: loc_82445ACC:
24549: 	// lwz r3,2340(r31)
24550: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
24551: 	// cmplwi cr6,r3,0
24552: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
24553: 	// beq cr6,0x82445ba8
24554: 	if (ctx.cr6.eq) goto loc_82445BA8;
24555: 	// lwz r11,0(r3)
24556: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
24557: 	// lis r10,-32188
24558: 	ctx.r10.s64 = -2109472768;
24559: 	// lwz r5,4(r31)
24560: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
24561: 	// addi r4,r10,21480
24562: 	ctx.r4.s64 = ctx.r10.s64 + 21480;
24563: 	// lwz r11,32(r11)
24564: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);

--- sub_82445C68 harmonyrecomp_recomp.20.cpp:24831 ---
24813: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 2332);
24814: 	// li r31,0
24815: 	ctx.r31.s64 = 0;
24816: 	// cmplwi cr6,r11,0
24817: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
24818: 	// beq cr6,0x82445cbc
24819: 	if (ctx.cr6.eq) goto loc_82445CBC;
24820: 	// lwz r3,2340(r30)
24821: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
24822: 	// lwz r11,0(r3)
24823: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
24824: 	// lwz r11,0(r11)
24825: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
24826: 	// mtctr r11
24827: 	ctx.ctr.u64 = ctx.r11.u64;
24828: 	// bctrl 
24829: 	ctx.lr = 0x82445CAC;
24830: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
24831: 	// stw r31,2340(r30)
24832: 	REX_STORE_U32(ctx.r30.u32 + 2340, ctx.r31.u32);
24833: 	// lwz r3,2332(r30)
24834: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2332);
24835: 	// bl 0x82656530
24836: 	ctx.lr = 0x82445CB8;
24837: 	sub_82656530(ctx, base);
24838: 	// stw r31,2332(r30)
24839: 	REX_STORE_U32(ctx.r30.u32 + 2332, ctx.r31.u32);
24840: loc_82445CBC:
24841: 	// lwz r3,4(r30)
24842: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
24843: 	// bl 0x825c0668
24844: 	ctx.lr = 0x82445CC4;
24845: 	sub_825C0668(ctx, base);
24846: 	// lwz r3,2788(r30)
24847: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2788);
24848: 	// addi r28,r30,2784
24849: 	ctx.r28.s64 = ctx.r30.s64 + 2784;

--- sub_8249C290 harmonyrecomp_recomp.23.cpp:27638 ---
27620: 	// stfs f0,2320(r31)
27621: 	temp.f32 = float(ctx.f0.f64);
27622: 	REX_STORE_U32(ctx.r31.u32 + 2320, temp.u32);
27623: 	// stfs f0,2324(r31)
27624: 	temp.f32 = float(ctx.f0.f64);
27625: 	REX_STORE_U32(ctx.r31.u32 + 2324, temp.u32);
27626: 	// stw r11,2328(r31)
27627: 	REX_STORE_U32(ctx.r31.u32 + 2328, ctx.r11.u32);
27628: 	// stfs f0,2344(r31)
27629: 	temp.f32 = float(ctx.f0.f64);
27630: 	REX_STORE_U32(ctx.r31.u32 + 2344, temp.u32);
27631: 	// stw r11,2332(r31)
27632: 	REX_STORE_U32(ctx.r31.u32 + 2332, ctx.r11.u32);
27633: 	// stfs f0,2348(r31)
27634: 	temp.f32 = float(ctx.f0.f64);
27635: 	REX_STORE_U32(ctx.r31.u32 + 2348, temp.u32);
27636: 	// stw r11,2336(r31)
27637: 	REX_STORE_U32(ctx.r31.u32 + 2336, ctx.r11.u32);
27638: 	// stw r11,2340(r31)
27639: 	REX_STORE_U32(ctx.r31.u32 + 2340, ctx.r11.u32);
27640: 	// stb r11,2352(r31)
27641: 	REX_STORE_U8(ctx.r31.u32 + 2352, ctx.r11.u8);
27642: 	// stb r11,2353(r31)
27643: 	REX_STORE_U8(ctx.r31.u32 + 2353, ctx.r11.u8);
27644: 	// stb r7,2354(r31)
27645: 	REX_STORE_U8(ctx.r31.u32 + 2354, ctx.r7.u8);
27646: 	// stb r29,159(r31)
27647: 	REX_STORE_U8(ctx.r31.u32 + 159, ctx.r29.u8);
27648: 	// addi r1,r1,128
27649: 	ctx.r1.s64 = ctx.r1.s64 + 128;
27650: 	// b 0x8275670c
27651: 	__restgprlr_29(ctx, base);
27652: 	return;
27653: }
27654: 
27655: DEFINE_REX_FUNC(sub_8249C398) {
27656: 	REX_FUNC_PROLOGUE();

--- sub_8249C8E0 harmonyrecomp_recomp.23.cpp:28753 ---
28735: 	if (!ctx.cr0.eq) goto loc_8249CACC;
28736: 	// lbz r10,0(r11)
28737: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
28738: 	// extsb. r10,r10
28739: 	ctx.r10.s64 = ctx.r10.s8;
28740: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
28741: 	// ble 0x8249cacc
28742: 	if (!ctx.cr0.gt) goto loc_8249CACC;
28743: 	// lbz r10,-3(r11)
28744: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + -3);
28745: 	// cmplwi r10,0
28746: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
28747: 	// bne 0x8249cacc
28748: 	if (!ctx.cr0.eq) goto loc_8249CACC;
28749: 	// lwz r10,2340(r31)
28750: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
28751: 	// addi r10,r10,1
28752: 	ctx.r10.s64 = ctx.r10.s64 + 1;
28753: 	// stw r10,2340(r31)
28754: 	REX_STORE_U32(ctx.r31.u32 + 2340, ctx.r10.u32);
28755: loc_8249CACC:
28756: 	// addi r11,r11,32
28757: 	ctx.r11.s64 = ctx.r11.s64 + 32;
28758: 	// bdnz 0x8249ca9c
28759: 	--ctx.ctr.u64;
28760: 	if (ctx.ctr.u32 != 0) goto loc_8249CA9C;
28761: 	// li r11,3
28762: 	ctx.r11.s64 = 3;
28763: loc_8249CAD8:
28764: 	// stw r11,2296(r31)
28765: 	REX_STORE_U32(ctx.r31.u32 + 2296, ctx.r11.u32);
28766: 	// b 0x8249cbf4
28767: 	goto loc_8249CBF4;
28768: loc_8249CAE0:
28769: 	// lfs f0,2320(r31)
28770: 	ctx.fpscr.disableFlushMode();
28771: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2320);

=== LOADS AT +332: first 20 contexts ===

--- sub_822546D8 harmonyrecomp_recomp.1.cpp:58848 ---
58830: 	// lwz r10,0(r11)
58831: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
58832: 	// cmplwi cr6,r10,0
58833: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
58834: 	// beqlr cr6
58835: 	if (ctx.cr6.eq) return;
58836: 	// rotlwi r11,r10,0
58837: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
58838: 	// mr r6,r5
58839: 	ctx.r6.u64 = ctx.r5.u64;
58840: 	// mr r5,r4
58841: 	ctx.r5.u64 = ctx.r4.u64;
58842: 	// mr r4,r3
58843: 	ctx.r4.u64 = ctx.r3.u64;
58844: 	// mr r3,r11
58845: 	ctx.r3.u64 = ctx.r11.u64;
58846: 	// lwz r10,0(r11)
58847: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
58848: 	// lwz r11,332(r10)
58849: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 332);
58850: 	// mtctr r11
58851: 	ctx.ctr.u64 = ctx.r11.u64;
58852: 	// bctr 
58853: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
58854: 	return;
58855: }
58856: 
58857: DEFINE_REX_FUNC(sub_82254720) {
58858: 	REX_FUNC_PROLOGUE();
58859: 	// addis r11,r3,1
58860: 	ctx.r11.s64 = ctx.r3.s64 + 65536;
58861: 	// addi r11,r11,-3112
58862: 	ctx.r11.s64 = ctx.r11.s64 + -3112;
58863: 	// lwz r10,0(r11)
58864: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
58865: 	// cmplwi cr6,r10,0
58866: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);

--- sub_82254720 harmonyrecomp_recomp.1.cpp:58873 ---
58855: }
58856: 
58857: DEFINE_REX_FUNC(sub_82254720) {
58858: 	REX_FUNC_PROLOGUE();
58859: 	// addis r11,r3,1
58860: 	ctx.r11.s64 = ctx.r3.s64 + 65536;
58861: 	// addi r11,r11,-3112
58862: 	ctx.r11.s64 = ctx.r11.s64 + -3112;
58863: 	// lwz r10,0(r11)
58864: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
58865: 	// cmplwi cr6,r10,0
58866: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
58867: 	// beqlr cr6
58868: 	if (ctx.cr6.eq) return;
58869: 	// rotlwi r3,r10,0
58870: 	ctx.r3.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
58871: 	// lwz r11,0(r3)
58872: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
58873: 	// lwz r11,332(r11)
58874: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 332);
58875: 	// mtctr r11
58876: 	ctx.ctr.u64 = ctx.r11.u64;
58877: 	// bctr 
58878: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
58879: 	return;
58880: }
58881: 
58882: DEFINE_REX_FUNC(sub_82254750) {
58883: 	REX_FUNC_PROLOGUE();
58884: 	uint32_t ea{};
58885: 	// mflr r12
58886: 	ctx.r12.u64 = ctx.lr;
58887: 	// bl 0x827566b8
58888: 	ctx.lr = 0x82254758;
58889: 	__savegprlr_28(ctx, base);
58890: 	// stwu r1,-128(r1)
58891: 	ea = -128 + ctx.r1.u32;

--- sub_8233C768 harmonyrecomp_recomp.10.cpp:50977 ---
50959: 	temp.f32 = float(ctx.f11.f64);
50960: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
50961: 	// ld r11,112(r1)
50962: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 112);
50963: 	// std r11,304(r1)
50964: 	REX_STORE_U64(ctx.r1.u32 + 304, ctx.r11.u64);
50965: 	// beq cr6,0x8233ca00
50966: 	if (ctx.cr6.eq) goto loc_8233CA00;
50967: 	// fctiwz f0,f0
50968: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
50969: 	// mr r3,r31
50970: 	ctx.r3.u64 = ctx.r31.u64;
50971: 	// fctiwz f13,f13
50972: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
50973: 	// stfd f0,328(r1)
50974: 	REX_STORE_U64(ctx.r1.u32 + 328, ctx.f0.u64);
50975: 	// stfd f13,96(r1)
50976: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f13.u64);
50977: 	// lwz r5,332(r1)
50978: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 332);
50979: 	// lwz r4,100(r1)
50980: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
50981: 	// bl 0x823c3150
50982: 	ctx.lr = 0x8233C9FC;
50983: 	sub_823C3150(ctx, base);
50984: 	// mr r5,r3
50985: 	ctx.r5.u64 = ctx.r3.u64;
50986: loc_8233CA00:
50987: 	// lfs f0,168(r30)
50988: 	ctx.fpscr.disableFlushMode();
50989: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 168);
50990: 	ctx.f0.f64 = double(temp.f32);
50991: 	// lwz r7,4(r30)
50992: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
50993: 	// fctidz f0,f0
50994: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
50995: 	// stfd f0,96(r1)

--- sub_823690C0 harmonyrecomp_recomp.12.cpp:34550 ---
34532: 	if (ctx.cr6.eq) goto loc_82369454;
34533: 	// lfs f0,464(r1)
34534: 	ctx.fpscr.disableFlushModeUnconditional();
34535: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 464);
34536: 	ctx.f0.f64 = double(temp.f32);
34537: 	// fctiwz f0,f0
34538: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
34539: 	// stfd f0,96(r1)
34540: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
34541: 	// lfs f0,496(r1)
34542: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 496);
34543: 	ctx.f0.f64 = double(temp.f32);
34544: 	// lwz r5,100(r1)
34545: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
34546: 	// fctiwz f0,f0
34547: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
34548: 	// stfd f0,328(r1)
34549: 	REX_STORE_U64(ctx.r1.u32 + 328, ctx.f0.u64);
34550: 	// lwz r4,332(r1)
34551: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 332);
34552: 	// bl 0x823c3150
34553: 	ctx.lr = 0x823693F4;
34554: 	sub_823C3150(ctx, base);
34555: 	// lfs f0,168(r30)
34556: 	ctx.fpscr.disableFlushMode();
34557: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 168);
34558: 	ctx.f0.f64 = double(temp.f32);
34559: 	// lwz r6,4(r30)
34560: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
34561: 	// fctidz f0,f0
34562: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
34563: 	// stfd f0,96(r1)
34564: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
34565: 	// lwz r11,100(r1)
34566: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
34567: 	// lis r4,16384
34568: 	ctx.r4.s64 = 1073741824;

--- sub_823847F8 harmonyrecomp_recomp.13.cpp:38863 ---
38845: 	// stw r23,340(r30)
38846: 	REX_STORE_U32(ctx.r30.u32 + 340, ctx.r23.u32);
38847: loc_82384984:
38848: 	// cmplwi cr6,r11,12
38849: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 12, ctx.xer);
38850: 	// bne cr6,0x82384994
38851: 	if (!ctx.cr6.eq) goto loc_82384994;
38852: 	// li r11,1
38853: 	ctx.r11.s64 = 1;
38854: 	// stb r11,1016(r31)
38855: 	REX_STORE_U8(ctx.r31.u32 + 1016, ctx.r11.u8);
38856: loc_82384994:
38857: 	// lwz r11,328(r30)
38858: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 328);
38859: 	// cmpwi cr6,r11,0
38860: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
38861: 	// blt cr6,0x823849c8
38862: 	if (ctx.cr6.lt) goto loc_823849C8;
38863: 	// lwz r11,332(r30)
38864: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 332);
38865: 	// cmpwi cr6,r11,0
38866: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
38867: 	// blt cr6,0x823849c8
38868: 	if (ctx.cr6.lt) goto loc_823849C8;
38869: 	// lwzx r11,r10,r31
38870: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
38871: 	// cmpwi cr6,r11,0
38872: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
38873: 	// blt cr6,0x823849c8
38874: 	if (ctx.cr6.lt) goto loc_823849C8;
38875: 	// lwz r11,340(r30)
38876: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 340);
38877: 	// cmpwi cr6,r11,0
38878: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
38879: 	// li r11,0
38880: 	ctx.r11.s64 = 0;
38881: 	// bge cr6,0x823849cc

--- sub_823852F8 harmonyrecomp_recomp.13.cpp:40403 ---
40385: 	// stwu r1,-208(r1)
40386: 	ea = -208 + ctx.r1.u32;
40387: 	REX_STORE_U32(ea, ctx.r1.u32);
40388: 	ctx.r1.u32 = ea;
40389: 	// mulli r11,r4,56
40390: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r4.u64 * static_cast<uint64_t>(56));
40391: 	// add r31,r11,r3
40392: 	ctx.r31.u64 = ctx.r11.u64 + ctx.r3.u64;
40393: 	// mr r29,r3
40394: 	ctx.r29.u64 = ctx.r3.u64;
40395: 	// mr r30,r4
40396: 	ctx.r30.u64 = ctx.r4.u64;
40397: 	// lwz r11,328(r31)
40398: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 328);
40399: 	// cmpwi cr6,r11,0
40400: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
40401: 	// blt cr6,0x8238535c
40402: 	if (ctx.cr6.lt) goto loc_8238535C;
40403: 	// lwz r11,332(r31)
40404: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 332);
40405: 	// cmpwi cr6,r11,0
40406: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
40407: 	// blt cr6,0x8238535c
40408: 	if (ctx.cr6.lt) goto loc_8238535C;
40409: 	// addi r11,r4,6
40410: 	ctx.r11.s64 = ctx.r4.s64 + 6;
40411: 	// mulli r11,r11,56
40412: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(56));
40413: 	// lwzx r11,r11,r3
40414: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r3.u32);
40415: 	// cmpwi cr6,r11,0
40416: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
40417: 	// blt cr6,0x8238535c
40418: 	if (ctx.cr6.lt) goto loc_8238535C;
40419: 	// lwz r11,340(r31)
40420: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 340);
40421: 	// cmpwi cr6,r11,0

--- sub_823852F8 harmonyrecomp_recomp.13.cpp:40600 ---
40582: 	ctx.r10.s64 = temp.s64;
40583: 	// addi r7,r11,-27232
40584: 	ctx.r7.s64 = ctx.r11.s64 + -27232;
40585: 	// rlwinm r10,r10,1,0,30
40586: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 1) & 0xFFFFFFFE;
40587: 	// li r6,0
40588: 	ctx.r6.s64 = 0;
40589: 	// subf. r11,r10,r30
40590: 	ctx.r11.u64 = ctx.r30.u64 - ctx.r10.u64;
40591: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
40592: 	// bne 0x82385574
40593: 	if (!ctx.cr0.eq) goto loc_82385574;
40594: 	// lwz r11,328(r31)
40595: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 328);
40596: 	// cmpwi cr6,r11,0
40597: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
40598: 	// blt cr6,0x82385464
40599: 	if (ctx.cr6.lt) goto loc_82385464;
40600: 	// lwz r11,332(r31)
40601: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 332);
40602: 	// cmpwi cr6,r11,0
40603: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
40604: 	// bge cr6,0x82385574
40605: 	if (!ctx.cr6.lt) goto loc_82385574;
40606: loc_82385464:
40607: 	// addi r11,r1,96
40608: 	ctx.r11.s64 = ctx.r1.s64 + 96;
40609: 	// lfs f0,312(r31)
40610: 	ctx.fpscr.disableFlushMode();
40611: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 312);
40612: 	ctx.f0.f64 = double(temp.f32);
40613: 	// addi r10,r1,96
40614: 	ctx.r10.s64 = ctx.r1.s64 + 96;
40615: 	// stfs f0,108(r1)
40616: 	temp.f32 = float(ctx.f0.f64);
40617: 	REX_STORE_U32(ctx.r1.u32 + 108, temp.u32);
40618: 	// stfs f0,104(r1)

--- sub_823856D0 harmonyrecomp_recomp.13.cpp:41056 ---
41038: 	PPCRegister temp{};
41039: 	// mulli r11,r4,56
41040: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r4.u64 * static_cast<uint64_t>(56));
41041: 	// stfs f1,0(r5)
41042: 	ctx.fpscr.disableFlushMode();
41043: 	temp.f32 = float(ctx.f1.f64);
41044: 	REX_STORE_U32(ctx.r5.u32 + 0, temp.u32);
41045: 	// stfs f2,0(r6)
41046: 	temp.f32 = float(ctx.f2.f64);
41047: 	REX_STORE_U32(ctx.r6.u32 + 0, temp.u32);
41048: 	// add r11,r11,r3
41049: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
41050: 	// lwz r10,328(r11)
41051: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 328);
41052: 	// cmpwi cr6,r10,0
41053: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
41054: 	// blt cr6,0x8238571c
41055: 	if (ctx.cr6.lt) goto loc_8238571C;
41056: 	// lwz r10,332(r11)
41057: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 332);
41058: 	// cmpwi cr6,r10,0
41059: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
41060: 	// blt cr6,0x8238571c
41061: 	if (ctx.cr6.lt) goto loc_8238571C;
41062: 	// addi r10,r4,6
41063: 	ctx.r10.s64 = ctx.r4.s64 + 6;
41064: 	// mulli r10,r10,56
41065: 	ctx.r10.s64 = static_cast<int64_t>(ctx.r10.u64 * static_cast<uint64_t>(56));
41066: 	// lwzx r10,r10,r3
41067: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r3.u32);
41068: 	// cmpwi cr6,r10,0
41069: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
41070: 	// blt cr6,0x8238571c
41071: 	if (ctx.cr6.lt) goto loc_8238571C;
41072: 	// lwz r11,340(r11)
41073: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 340);
41074: 	// cmpwi cr6,r11,0

--- sub_82389F38 harmonyrecomp_recomp.13.cpp:52464 ---
52446: 	REX_STORE_U32(ea, ctx.r1.u32);
52447: 	ctx.r1.u32 = ea;
52448: 	// lis r11,-32226
52449: 	ctx.r11.s64 = -2111963136;
52450: 	// mr r31,r3
52451: 	ctx.r31.u64 = ctx.r3.u64;
52452: 	// addi r11,r11,24328
52453: 	ctx.r11.s64 = ctx.r11.s64 + 24328;
52454: 	// stw r11,0(r3)
52455: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
52456: 	// bl 0x8238a508
52457: 	ctx.lr = 0x82389F5C;
52458: 	sub_8238A508(ctx, base);
52459: 	// addi r3,r31,332
52460: 	ctx.r3.s64 = ctx.r31.s64 + 332;
52461: 	// bl 0x8238afb8
52462: 	ctx.lr = 0x82389F64;
52463: 	sub_8238AFB8(ctx, base);
52464: 	// lwz r3,332(r31)
52465: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 332);
52466: 	// cmplwi cr6,r3,0
52467: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
52468: 	// beq cr6,0x82389f74
52469: 	if (ctx.cr6.eq) goto loc_82389F74;
52470: 	// bl 0x825fc588
52471: 	ctx.lr = 0x82389F74;
52472: 	sub_825FC588(ctx, base);
52473: loc_82389F74:
52474: 	// lis r11,-32226
52475: 	ctx.r11.s64 = -2111963136;
52476: 	// mr r3,r31
52477: 	ctx.r3.u64 = ctx.r31.u64;
52478: 	// addi r11,r11,4268
52479: 	ctx.r11.s64 = ctx.r11.s64 + 4268;
52480: 	// stw r11,292(r31)
52481: 	REX_STORE_U32(ctx.r31.u32 + 292, ctx.r11.u32);
52482: 	// bl 0x82372418

--- sub_8238A508 harmonyrecomp_recomp.13.cpp:53377 ---
53359: 	// ld r31,-16(r1)
53360: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
53361: 	// blr 
53362: 	return;
53363: }
53364: 
53365: DEFINE_REX_FUNC(sub_8238A508) {
53366: 	REX_FUNC_PROLOGUE();
53367: 	uint32_t ea{};
53368: 	// mflr r12
53369: 	ctx.r12.u64 = ctx.lr;
53370: 	// bl 0x827566b4
53371: 	ctx.lr = 0x8238A510;
53372: 	__savegprlr_27(ctx, base);
53373: 	// stwu r1,-144(r1)
53374: 	ea = -144 + ctx.r1.u32;
53375: 	REX_STORE_U32(ea, ctx.r1.u32);
53376: 	ctx.r1.u32 = ea;
53377: 	// lwz r29,332(r3)
53378: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r3.u32 + 332);
53379: 	// addi r31,r3,332
53380: 	ctx.r31.s64 = ctx.r3.s64 + 332;
53381: 	// lwz r30,356(r3)
53382: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r3.u32 + 356);
53383: 	// lwz r11,360(r3)
53384: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 360);
53385: 	// mr r27,r29
53386: 	ctx.r27.u64 = ctx.r29.u64;
53387: 	// mr r10,r30
53388: 	ctx.r10.u64 = ctx.r30.u64;
53389: 	// add r28,r11,r30
53390: 	ctx.r28.u64 = ctx.r11.u64 + ctx.r30.u64;
53391: 	// stw r29,80(r1)
53392: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r29.u32);
53393: loc_8238A534:
53394: 	// stw r30,84(r1)
53395: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r30.u32);

--- sub_8238A598 harmonyrecomp_recomp.13.cpp:53497 ---
53479: 	// fmr f30,f2
53480: 	ctx.f30.f64 = ctx.f2.f64;
53481: 	// bl 0x822d2870
53482: 	ctx.lr = 0x8238A5BC;
53483: 	sub_822D2870(ctx, base);
53484: 	// fmr f9,f1
53485: 	ctx.fpscr.disableFlushMode();
53486: 	ctx.f9.f64 = ctx.f1.f64;
53487: 	// fmr f1,f2
53488: 	ctx.f1.f64 = ctx.f2.f64;
53489: 	// bl 0x822d2870
53490: 	ctx.lr = 0x8238A5C8;
53491: 	sub_822D2870(ctx, base);
53492: 	// lwz r8,356(r3)
53493: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r3.u32 + 356);
53494: 	// fsubs f0,f9,f1
53495: 	ctx.fpscr.disableFlushMode();
53496: 	ctx.f0.f64 = double(float(ctx.f9.f64 - ctx.f1.f64));
53497: 	// lwz r9,332(r3)
53498: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r3.u32 + 332);
53499: 	// addi r11,r3,332
53500: 	ctx.r11.s64 = ctx.r3.s64 + 332;
53501: 	// lwz r10,360(r3)
53502: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 360);
53503: 	// mr r11,r8
53504: 	ctx.r11.u64 = ctx.r8.u64;
53505: 	// lis r7,-32240
53506: 	ctx.r7.s64 = -2112880640;
53507: 	// add r23,r10,r8
53508: 	ctx.r23.u64 = ctx.r10.u64 + ctx.r8.u64;
53509: 	// stw r8,84(r1)
53510: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r8.u32);
53511: 	// mr r24,r9
53512: 	ctx.r24.u64 = ctx.r9.u64;
53513: 	// stw r9,80(r1)
53514: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r9.u32);
53515: 	// lis r10,-32224

--- sub_8238A868 harmonyrecomp_recomp.13.cpp:53967 ---
53949: 	// addi r10,r9,-4
53950: 	ctx.r10.s64 = ctx.r9.s64 + -4;
53951: 	// addi r11,r3,256
53952: 	ctx.r11.s64 = ctx.r3.s64 + 256;
53953: loc_8238A8A4:
53954: 	// lwz r9,4(r11)
53955: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
53956: 	// stwu r28,4(r11)
53957: 	ea = 4 + ctx.r11.u32;
53958: 	REX_STORE_U32(ea, ctx.r28.u32);
53959: 	ctx.r11.u32 = ea;
53960: 	// stwu r9,4(r10)
53961: 	ea = 4 + ctx.r10.u32;
53962: 	REX_STORE_U32(ea, ctx.r9.u32);
53963: 	ctx.r10.u32 = ea;
53964: 	// bdnz 0x8238a8a4
53965: 	--ctx.ctr.u64;
53966: 	if (ctx.ctr.u32 != 0) goto loc_8238A8A4;
53967: 	// lwz r9,332(r31)
53968: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 332);
53969: 	// addi r11,r31,332
53970: 	ctx.r11.s64 = ctx.r31.s64 + 332;
53971: 	// lwz r8,356(r31)
53972: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
53973: 	// lis r30,-32110
53974: 	ctx.r30.s64 = -2104360960;
53975: 	// lwz r10,360(r31)
53976: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 360);
53977: 	// mr r26,r9
53978: 	ctx.r26.u64 = ctx.r9.u64;
53979: 	// mr r11,r8
53980: 	ctx.r11.u64 = ctx.r8.u64;
53981: 	// add r25,r10,r8
53982: 	ctx.r25.u64 = ctx.r10.u64 + ctx.r8.u64;
53983: 	// stw r9,80(r1)
53984: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r9.u32);
53985: 	// lis r10,-32240

--- sub_82390110 harmonyrecomp_recomp.14.cpp:4483 ---
4465: 	// cmpwi cr6,r3,-1
4466: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, -1, ctx.xer);
4467: 	// addi r11,r11,25200
4468: 	ctx.r11.s64 = ctx.r11.s64 + 25200;
4469: 	// stw r11,0(r29)
4470: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r11.u32);
4471: 	// beq cr6,0x82390140
4472: 	if (ctx.cr6.eq) goto loc_82390140;
4473: 	// li r4,0
4474: 	ctx.r4.s64 = 0;
4475: 	// bl 0x82591ab8
4476: 	ctx.lr = 0x82390140;
4477: 	sub_82591AB8(ctx, base);
4478: loc_82390140:
4479: 	// li r11,-1
4480: 	ctx.r11.s64 = -1;
4481: 	// lwz r31,328(r29)
4482: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r29.u32 + 328);
4483: 	// lwz r30,332(r29)
4484: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r29.u32 + 332);
4485: 	// li r28,0
4486: 	ctx.r28.s64 = 0;
4487: 	// stw r11,340(r29)
4488: 	REX_STORE_U32(ctx.r29.u32 + 340, ctx.r11.u32);
4489: 	// b 0x82390170
4490: 	goto loc_82390170;
4491: loc_82390158:
4492: 	// lwz r3,0(r31)
4493: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
4494: 	// cmplwi cr6,r3,0
4495: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
4496: 	// beq cr6,0x82390168
4497: 	if (ctx.cr6.eq) goto loc_82390168;
4498: 	// bl 0x825fc588
4499: 	ctx.lr = 0x82390168;
4500: 	sub_825FC588(ctx, base);
4501: loc_82390168:

--- sub_82390110 harmonyrecomp_recomp.14.cpp:4515 ---
4497: 	if (ctx.cr6.eq) goto loc_82390168;
4498: 	// bl 0x825fc588
4499: 	ctx.lr = 0x82390168;
4500: 	sub_825FC588(ctx, base);
4501: loc_82390168:
4502: 	// stw r28,0(r31)
4503: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r28.u32);
4504: 	// addi r31,r31,4
4505: 	ctx.r31.s64 = ctx.r31.s64 + 4;
4506: loc_82390170:
4507: 	// cmplw cr6,r31,r30
4508: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
4509: 	// bne cr6,0x82390158
4510: 	if (!ctx.cr6.eq) goto loc_82390158;
4511: 	// lwz r3,328(r29)
4512: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + 328);
4513: 	// addi r31,r29,324
4514: 	ctx.r31.s64 = ctx.r29.s64 + 324;
4515: 	// lwz r5,332(r29)
4516: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r29.u32 + 332);
4517: 	// cmplw cr6,r3,r5
4518: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r5.u32, ctx.xer);
4519: 	// beq cr6,0x823901ac
4520: 	if (ctx.cr6.eq) goto loc_823901AC;
4521: 	// subf r11,r5,r5
4522: 	ctx.r11.u64 = ctx.r5.u64 - ctx.r5.u64;
4523: 	// srawi. r11,r11,2
4524: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
4525: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
4526: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
4527: 	// rlwinm r6,r11,2,0,29
4528: 	ctx.r6.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
4529: 	// add r30,r6,r3
4530: 	ctx.r30.u64 = ctx.r6.u64 + ctx.r3.u64;
4531: 	// ble 0x823901a8
4532: 	if (!ctx.cr0.gt) goto loc_823901A8;
4533: 	// mr r4,r6

--- sub_82390438 harmonyrecomp_recomp.14.cpp:4975 ---
4957: 	// mr r30,r3
4958: 	ctx.r30.u64 = ctx.r3.u64;
4959: 	// lwz r3,340(r3)
4960: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 340);
4961: 	// cmpwi cr6,r3,-1
4962: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, -1, ctx.xer);
4963: 	// beq cr6,0x8239045c
4964: 	if (ctx.cr6.eq) goto loc_8239045C;
4965: 	// li r4,0
4966: 	ctx.r4.s64 = 0;
4967: 	// bl 0x82591ab8
4968: 	ctx.lr = 0x8239045C;
4969: 	sub_82591AB8(ctx, base);
4970: loc_8239045C:
4971: 	// li r11,-1
4972: 	ctx.r11.s64 = -1;
4973: 	// lwz r31,328(r30)
4974: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + 328);
4975: 	// lwz r29,332(r30)
4976: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r30.u32 + 332);
4977: 	// stw r11,340(r30)
4978: 	REX_STORE_U32(ctx.r30.u32 + 340, ctx.r11.u32);
4979: 	// b 0x8239048c
4980: 	goto loc_8239048C;
4981: loc_82390470:
4982: 	// lwz r3,0(r31)
4983: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
4984: 	// cmplwi cr6,r3,0
4985: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
4986: 	// beq cr6,0x82390480
4987: 	if (ctx.cr6.eq) goto loc_82390480;
4988: 	// bl 0x825fc588
4989: 	ctx.lr = 0x82390480;
4990: 	sub_825FC588(ctx, base);
4991: loc_82390480:
4992: 	// li r11,0
4993: 	ctx.r11.s64 = 0;

--- sub_82390438 harmonyrecomp_recomp.14.cpp:5007 ---
4989: 	ctx.lr = 0x82390480;
4990: 	sub_825FC588(ctx, base);
4991: loc_82390480:
4992: 	// li r11,0
4993: 	ctx.r11.s64 = 0;
4994: 	// stw r11,0(r31)
4995: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
4996: 	// addi r31,r31,4
4997: 	ctx.r31.s64 = ctx.r31.s64 + 4;
4998: loc_8239048C:
4999: 	// cmplw cr6,r31,r29
5000: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
5001: 	// bne cr6,0x82390470
5002: 	if (!ctx.cr6.eq) goto loc_82390470;
5003: 	// lwz r3,328(r30)
5004: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 328);
5005: 	// addi r29,r30,324
5006: 	ctx.r29.s64 = ctx.r30.s64 + 324;
5007: 	// lwz r5,332(r30)
5008: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 332);
5009: 	// cmplw cr6,r3,r5
5010: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r5.u32, ctx.xer);
5011: 	// beq cr6,0x823904c8
5012: 	if (ctx.cr6.eq) goto loc_823904C8;
5013: 	// subf r11,r5,r5
5014: 	ctx.r11.u64 = ctx.r5.u64 - ctx.r5.u64;
5015: 	// srawi. r11,r11,2
5016: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
5017: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
5018: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
5019: 	// rlwinm r6,r11,2,0,29
5020: 	ctx.r6.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
5021: 	// add r31,r6,r3
5022: 	ctx.r31.u64 = ctx.r6.u64 + ctx.r3.u64;
5023: 	// ble 0x823904c4
5024: 	if (!ctx.cr0.gt) goto loc_823904C4;
5025: 	// mr r4,r6

--- sub_82390850 harmonyrecomp_recomp.14.cpp:5678 ---
5660: 	ctx.lr = 0x823908DC;
5661: 	sub_823D2648(ctx, base);
5662: 	// lis r11,-32226
5663: 	ctx.r11.s64 = -2111963136;
5664: 	// lwz r9,260(r31)
5665: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 260);
5666: 	// addi r11,r11,-8400
5667: 	ctx.r11.s64 = ctx.r11.s64 + -8400;
5668: 	// rlwinm r9,r9,3,0,28
5669: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 3) & 0xFFFFFFF8;
5670: 	// addi r10,r11,-29372
5671: 	ctx.r10.s64 = ctx.r11.s64 + -29372;
5672: 	// add r30,r9,r10
5673: 	ctx.r30.u64 = ctx.r9.u64 + ctx.r10.u64;
5674: 	// lwzx r26,r9,r10
5675: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r10.u32);
5676: 	// lwz r24,328(r31)
5677: 	ctx.r24.u64 = REX_LOAD_U32(ctx.r31.u32 + 328);
5678: 	// lwz r23,332(r31)
5679: 	ctx.r23.u64 = REX_LOAD_U32(ctx.r31.u32 + 332);
5680: 	// lwz r10,4(r30)
5681: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
5682: 	// cmplw cr6,r24,r23
5683: 	ctx.cr6.compare<uint32_t>(ctx.r24.u32, ctx.r23.u32, ctx.xer);
5684: 	// neg r25,r10
5685: 	ctx.r25.s64 = static_cast<int64_t>(-ctx.r10.u64);
5686: 	// beq cr6,0x82390a18
5687: 	if (ctx.cr6.eq) goto loc_82390A18;
5688: 	// lfs f31,0(r11)
5689: 	ctx.fpscr.disableFlushMode();
5690: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 0);
5691: 	ctx.f31.f64 = double(temp.f32);
5692: loc_82390914:
5693: 	// lwz r11,0(r24)
5694: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r24.u32 + 0);
5695: 	// lbz r10,2(r11)
5696: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 2);

--- sub_82390BF0 harmonyrecomp_recomp.14.cpp:6241 ---
6223: 	// lfs f30,30756(r10)
6224: 	ctx.fpscr.disableFlushMode();
6225: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 30756);
6226: 	ctx.f30.f64 = double(temp.f32);
6227: 	// b 0x82390c9c
6228: 	goto loc_82390C9C;
6229: loc_82390C98:
6230: 	// lfs f30,1132(r9)
6231: 	ctx.fpscr.disableFlushMode();
6232: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 1132);
6233: 	ctx.f30.f64 = double(temp.f32);
6234: loc_82390C9C:
6235: 	// stfs f30,56(r11)
6236: 	ctx.fpscr.disableFlushMode();
6237: 	temp.f32 = float(ctx.f30.f64);
6238: 	REX_STORE_U32(ctx.r11.u32 + 56, temp.u32);
6239: 	// lwz r29,328(r31)
6240: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r31.u32 + 328);
6241: 	// lwz r27,332(r31)
6242: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r31.u32 + 332);
6243: 	// mr r28,r26
6244: 	ctx.r28.u64 = ctx.r26.u64;
6245: 	// cmplw cr6,r29,r27
6246: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r27.u32, ctx.xer);
6247: 	// beq cr6,0x82390d8c
6248: 	if (ctx.cr6.eq) goto loc_82390D8C;
6249: 	// lis r11,-32240
6250: 	ctx.r11.s64 = -2112880640;
6251: 	// lis r25,-32113
6252: 	ctx.r25.s64 = -2104557568;
6253: 	// lfs f29,-29476(r11)
6254: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -29476);
6255: 	ctx.f29.f64 = double(temp.f32);
6256: 	// b 0x82390cc8
6257: 	goto loc_82390CC8;
6258: loc_82390CC4:
6259: 	// lfs f13,9200(r24)

--- sub_82391448 harmonyrecomp_recomp.14.cpp:7586 ---
7568: 	// lwz r11,80(r11)
7569: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 80);
7570: 	// mtctr r11
7571: 	ctx.ctr.u64 = ctx.r11.u64;
7572: 	// bctrl 
7573: 	ctx.lr = 0x82391474;
7574: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
7575: 	// clrlwi. r11,r3,24
7576: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
7577: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
7578: 	// bne 0x823916ac
7579: 	if (!ctx.cr0.eq) goto loc_823916AC;
7580: 	// lis r11,-32240
7581: 	ctx.r11.s64 = -2112880640;
7582: 	// lwz r28,328(r31)
7583: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r31.u32 + 328);
7584: 	// lis r10,-32226
7585: 	ctx.r10.s64 = -2111963136;
7586: 	// lwz r27,332(r31)
7587: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r31.u32 + 332);
7588: 	// addi r29,r11,12484
7589: 	ctx.r29.s64 = ctx.r11.s64 + 12484;
7590: 	// addi r11,r10,-2512
7591: 	ctx.r11.s64 = ctx.r10.s64 + -2512;
7592: 	// cmplw cr6,r28,r27
7593: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r27.u32, ctx.xer);
7594: 	// lfs f29,4(r29)
7595: 	ctx.fpscr.disableFlushMode();
7596: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 4);
7597: 	ctx.f29.f64 = double(temp.f32);
7598: 	// lfs f26,1536(r11)
7599: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 1536);
7600: 	ctx.f26.f64 = double(temp.f32);
7601: 	// beq cr6,0x823915c0
7602: 	if (ctx.cr6.eq) goto loc_823915C0;
7603: 	// lis r10,-32226
7604: 	ctx.r10.s64 = -2111963136;

--- sub_823AD498 harmonyrecomp_recomp.15.cpp:11435 ---
11417: 	sub_82239330(ctx, base);
11418: 	// mr r3,r30
11419: 	ctx.r3.u64 = ctx.r30.u64;
11420: 	// lfs f1,12252(r28)
11421: 	ctx.fpscr.disableFlushMode();
11422: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 12252);
11423: 	ctx.f1.f64 = double(temp.f32);
11424: 	// lfs f3,360(r31)
11425: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 360);
11426: 	ctx.f3.f64 = double(temp.f32);
11427: 	// lfs f2,356(r31)
11428: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 356);
11429: 	ctx.f2.f64 = double(temp.f32);
11430: 	// bl 0x82239330
11431: 	ctx.lr = 0x823AD8E8;
11432: 	sub_82239330(ctx, base);
11433: 	// lis r11,-32226
11434: 	ctx.r11.s64 = -2111963136;
11435: 	// lwz r10,332(r31)
11436: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 332);
11437: 	// addi r11,r11,-2512
11438: 	ctx.r11.s64 = ctx.r11.s64 + -2512;
11439: 	// stw r10,340(r31)
11440: 	REX_STORE_U32(ctx.r31.u32 + 340, ctx.r10.u32);
11441: 	// lfs f0,1688(r11)
11442: 	ctx.fpscr.disableFlushMode();
11443: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 1688);
11444: 	ctx.f0.f64 = double(temp.f32);
11445: 	// lfs f13,1692(r11)
11446: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 1692);
11447: 	ctx.f13.f64 = double(temp.f32);
11448: 	// lfs f12,1696(r11)
11449: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 1696);
11450: 	ctx.f12.f64 = double(temp.f32);
11451: 	// stfs f0,388(r31)
11452: 	temp.f32 = float(ctx.f0.f64);
11453: 	REX_STORE_U32(ctx.r31.u32 + 388, temp.u32);

=== SUMMARY ===
Functions: 34543; potentially unclosed functions: 0; +28 candidate functions: 128
+2340 store matches: 5; contexts printed: 5; +332 load matches: 109; contexts printed: 20
Ranked entries printed: 128; full/partial definitions printed: 15
WARNING: Some output sections were capped; counts include all matching lines/functions.
A matching field layout does not prove a virtual method target. Trace object construction and vtable or observe runtime dispatch.

`````
<!-- END TRANSCRIPT boot-vtable-candidates-20261128-215248-975.txt -->

## boot-object-factory-20261128-215519-559.txt

- Original project path: `harmonyrecomp/research/boot-object-factory-20261128-215519-559.txt`
- SHA-256 of project-exported bytes: `01dc8c1b0ce9d73c652b7355456d0bc7ddb2c72623c56e7ce524f841627c9cae`
- Export size: 55262 bytes

<!-- BEGIN TRANSCRIPT boot-object-factory-20261128-215519-559.txt -->
`````text
READ-ONLY BOOT OBJECT FACTORY TRACE
Only this timestamped Research report is written. Game files, saves, packages, archives and settings are not modified.
Source paths can reveal your Windows username. Generated code is static evidence, not runtime observation.
Prior scan: sub_824457B8 stores an indirect-call result at r31+2340 after calling sub_82656568.
Same field offset does not prove object identity. The factory result, vtable slot +332 and movement behavior remain unresolved.
Full definitions are bounded; direct caller contexts may cross function boundaries. Indirect calls and nonstandard source forms may be missed.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default; numbered files: 66

=== DIRECT CALL sub_82656568 in sub_82250B78 harmonyrecomp_recomp.1.cpp:50185 ===
50155: 	// bl 0x82523e48
50156: 	ctx.lr = 0x82250C70;
50157: 	sub_82523E48(ctx, base);
50158: 	// lis r11,0
50159: 	ctx.r11.s64 = 0;
50160: 	// cmplwi cr6,r28,0
50161: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 0, ctx.xer);
50162: 	// ori r11,r11,62428
50163: 	ctx.r11.u64 = ctx.r11.u64 | 62428;
50164: 	// stwx r29,r30,r11
50165: 	REX_STORE_U32(ctx.r30.u32 + ctx.r11.u32, ctx.r29.u32);
50166: 	// beq cr6,0x82250ff8
50167: 	if (ctx.cr6.eq) goto loc_82250FF8;
50168: 	// li r4,0
50169: 	ctx.r4.s64 = 0;
50170: 	// mr r3,r28
50171: 	ctx.r3.u64 = ctx.r28.u64;
50172: 	// bl 0x826565f0
50173: 	ctx.lr = 0x82250C90;
50174: 	sub_826565F0(ctx, base);
50175: 	// stw r3,0(r27)
50176: 	REX_STORE_U32(ctx.r27.u32 + 0, ctx.r3.u32);
50177: 	// cmplwi r3,0
50178: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
50179: 	// beq 0x82250fd4
50180: 	if (ctx.cr0.eq) goto loc_82250FD4;
50181: 	// li r4,1
50182: 	ctx.r4.s64 = 1;
50183: 	// bl 0x82656568
50184: 	ctx.lr = 0x82250CA4;
50185: 	sub_82656568(ctx, base);
50186: 	// stw r3,0(r26)
50187: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r3.u32);
50188: 	// mr r11,r3
50189: 	ctx.r11.u64 = ctx.r3.u64;
50190: 	// lis r10,-32186
50191: 	ctx.r10.s64 = -2109341696;
50192: 	// lis r9,-32188
50193: 	ctx.r9.s64 = -2109472768;
50194: 	// addi r4,r10,-16784
50195: 	ctx.r4.s64 = ctx.r10.s64 + -16784;
50196: 	// addi r3,r9,5376
50197: 	ctx.r3.s64 = ctx.r9.s64 + 5376;
50198: 	// mtctr r11
50199: 	ctx.ctr.u64 = ctx.r11.u64;
50200: 	// bctrl 
50201: 	ctx.lr = 0x82250CC4;
50202: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
50203: 	// stw r3,0(r31)
50204: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r3.u32);
50205: 	// cmplwi r3,0
50206: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
50207: 	// beq 0x82250fd4
50208: 	if (ctx.cr0.eq) goto loc_82250FD4;
50209: 	// lwz r11,0(r3)
50210: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
50211: 	// lwz r11,44(r11)
50212: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
50213: 	// mtctr r11
50214: 	ctx.ctr.u64 = ctx.r11.u64;
50215: 	// bctrl 

=== DEFINITION sub_824457B8 harmonyrecomp_recomp.20.cpp:24093-24734 ===
24093: DEFINE_REX_FUNC(sub_824457B8) {
24094: 	REX_FUNC_PROLOGUE();
24095: 	PPCRegister temp{};
24096: 	uint32_t ea{};
24097: 	// mflr r12
24098: 	ctx.r12.u64 = ctx.lr;
24099: 	// bl 0x827566a8
24100: 	ctx.lr = 0x824457C0;
24101: 	__savegprlr_24(ctx, base);
24102: 	// stfd f31,-80(r1)
24103: 	ctx.fpscr.disableFlushMode();
24104: 	REX_STORE_U64(ctx.r1.u32 + -80, ctx.f31.u64);
24105: 	// stwu r1,-160(r1)
24106: 	ea = -160 + ctx.r1.u32;
24107: 	REX_STORE_U32(ea, ctx.r1.u32);
24108: 	ctx.r1.u32 = ea;
24109: 	// lis r25,-32110
24110: 	ctx.r25.s64 = -2104360960;
24111: 	// mr r31,r3
24112: 	ctx.r31.u64 = ctx.r3.u64;
24113: 	// mr r26,r4
24114: 	ctx.r26.u64 = ctx.r4.u64;
24115: 	// mr r30,r5
24116: 	ctx.r30.u64 = ctx.r5.u64;
24117: 	// lwz r3,-9744(r25)
24118: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r25.u32 + -9744);
24119: 	// bl 0x825beae8
24120: 	ctx.lr = 0x824457E0;
24121: 	sub_825BEAE8(ctx, base);
24122: 	// mr r4,r3
24123: 	ctx.r4.u64 = ctx.r3.u64;
24124: 	// mr r3,r31
24125: 	ctx.r3.u64 = ctx.r31.u64;
24126: 	// lis r5,4
24127: 	ctx.r5.s64 = 262144;
24128: 	// bl 0x825bd588
24129: 	ctx.lr = 0x824457F0;
24130: 	sub_825BD588(ctx, base);
24131: 	// lis r24,-32240
24132: 	ctx.r24.s64 = -2112880640;
24133: 	// lis r11,-32225
24134: 	ctx.r11.s64 = -2111897600;
24135: 	// stw r30,2324(r31)
24136: 	REX_STORE_U32(ctx.r31.u32 + 2324, ctx.r30.u32);
24137: 	// addi r10,r24,12252
24138: 	ctx.r10.s64 = ctx.r24.s64 + 12252;
24139: 	// li r30,0
24140: 	ctx.r30.s64 = 0;
24141: 	// addi r11,r11,-28112
24142: 	ctx.r11.s64 = ctx.r11.s64 + -28112;
24143: 	// li r9,1
24144: 	ctx.r9.s64 = 1;
24145: 	// stb r30,2308(r31)
24146: 	REX_STORE_U8(ctx.r31.u32 + 2308, ctx.r30.u8);
24147: 	// li r8,2
24148: 	ctx.r8.s64 = 2;
24149: 	// stw r11,0(r31)
24150: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
24151: 	// lfs f31,232(r10)
24152: 	ctx.fpscr.disableFlushMode();
24153: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 232);
24154: 	ctx.f31.f64 = double(temp.f32);
24155: 	// stb r9,2320(r31)
24156: 	REX_STORE_U8(ctx.r31.u32 + 2320, ctx.r9.u8);
24157: 	// stfs f31,2260(r31)
24158: 	temp.f32 = float(ctx.f31.f64);
24159: 	REX_STORE_U32(ctx.r31.u32 + 2260, temp.u32);
24160: 	// stb r30,2321(r31)
24161: 	REX_STORE_U8(ctx.r31.u32 + 2321, ctx.r30.u8);
24162: 	// stfs f31,2264(r31)
24163: 	temp.f32 = float(ctx.f31.f64);
24164: 	REX_STORE_U32(ctx.r31.u32 + 2264, temp.u32);
24165: 	// stw r30,2328(r31)
24166: 	REX_STORE_U32(ctx.r31.u32 + 2328, ctx.r30.u32);
24167: 	// stfs f31,2268(r31)
24168: 	temp.f32 = float(ctx.f31.f64);
24169: 	REX_STORE_U32(ctx.r31.u32 + 2268, temp.u32);
24170: 	// stw r30,2332(r31)
24171: 	REX_STORE_U32(ctx.r31.u32 + 2332, ctx.r30.u32);
24172: 	// stfs f31,2272(r31)
24173: 	temp.f32 = float(ctx.f31.f64);
24174: 	REX_STORE_U32(ctx.r31.u32 + 2272, temp.u32);
24175: 	// stw r30,2336(r31)
24176: 	REX_STORE_U32(ctx.r31.u32 + 2336, ctx.r30.u32);
24177: 	// stfs f31,2276(r31)
24178: 	temp.f32 = float(ctx.f31.f64);
24179: 	REX_STORE_U32(ctx.r31.u32 + 2276, temp.u32);
24180: 	// stw r30,2340(r31)
24181: 	REX_STORE_U32(ctx.r31.u32 + 2340, ctx.r30.u32);
24182: 	// stfs f31,2280(r31)
24183: 	temp.f32 = float(ctx.f31.f64);
24184: 	REX_STORE_U32(ctx.r31.u32 + 2280, temp.u32);
24185: 	// stw r30,2352(r31)
24186: 	REX_STORE_U32(ctx.r31.u32 + 2352, ctx.r30.u32);
24187: 	// stfs f31,2292(r31)
24188: 	temp.f32 = float(ctx.f31.f64);
24189: 	REX_STORE_U32(ctx.r31.u32 + 2292, temp.u32);
24190: 	// stw r30,2356(r31)
24191: 	REX_STORE_U32(ctx.r31.u32 + 2356, ctx.r30.u32);
24192: 	// stfs f31,2296(r31)
24193: 	temp.f32 = float(ctx.f31.f64);
24194: 	REX_STORE_U32(ctx.r31.u32 + 2296, temp.u32);
24195: 	// stw r30,2360(r31)
24196: 	REX_STORE_U32(ctx.r31.u32 + 2360, ctx.r30.u32);
24197: 	// stfs f31,2300(r31)
24198: 	temp.f32 = float(ctx.f31.f64);
24199: 	REX_STORE_U32(ctx.r31.u32 + 2300, temp.u32);
24200: 	// stb r30,2364(r31)
24201: 	REX_STORE_U8(ctx.r31.u32 + 2364, ctx.r30.u8);
24202: 	// stfs f31,2304(r31)
24203: 	temp.f32 = float(ctx.f31.f64);
24204: 	REX_STORE_U32(ctx.r31.u32 + 2304, temp.u32);
24205: 	// stb r30,2365(r31)
24206: 	REX_STORE_U8(ctx.r31.u32 + 2365, ctx.r30.u8);
24207: 	// stfs f31,2312(r31)
24208: 	temp.f32 = float(ctx.f31.f64);
24209: 	REX_STORE_U32(ctx.r31.u32 + 2312, temp.u32);
24210: 	// stb r30,2376(r31)
24211: 	REX_STORE_U8(ctx.r31.u32 + 2376, ctx.r30.u8);
24212: 	// stfs f31,2316(r31)
24213: 	temp.f32 = float(ctx.f31.f64);
24214: 	REX_STORE_U32(ctx.r31.u32 + 2316, temp.u32);
24215: 	// stw r8,2380(r31)
24216: 	REX_STORE_U32(ctx.r31.u32 + 2380, ctx.r8.u32);
24217: 	// stb r30,2384(r31)
24218: 	REX_STORE_U8(ctx.r31.u32 + 2384, ctx.r30.u8);
24219: 	// addi r3,r31,2412
24220: 	ctx.r3.s64 = ctx.r31.s64 + 2412;
24221: 	// bl 0x82596790
24222: 	ctx.lr = 0x8244588C;
24223: 	sub_82596790(ctx, base);
24224: 	// li r29,-1
24225: 	ctx.r29.s64 = -1;
24226: 	// li r11,6
24227: 	ctx.r11.s64 = 6;
24228: 	// stfs f31,2472(r31)
24229: 	ctx.fpscr.disableFlushMode();
24230: 	temp.f32 = float(ctx.f31.f64);
24231: 	REX_STORE_U32(ctx.r31.u32 + 2472, temp.u32);
24232: 	// li r10,4
24233: 	ctx.r10.s64 = 4;
24234: 	// stfs f31,2500(r31)
24235: 	temp.f32 = float(ctx.f31.f64);
24236: 	REX_STORE_U32(ctx.r31.u32 + 2500, temp.u32);
24237: 	// stw r30,2428(r31)
24238: 	REX_STORE_U32(ctx.r31.u32 + 2428, ctx.r30.u32);
24239: 	// addi r27,r31,2548
24240: 	ctx.r27.s64 = ctx.r31.s64 + 2548;
24241: 	// stw r30,2448(r31)
24242: 	REX_STORE_U32(ctx.r31.u32 + 2448, ctx.r30.u32);
24243: 	// li r9,-1
24244: 	ctx.r9.s64 = -1;
24245: 	// stw r30,2452(r31)
24246: 	REX_STORE_U32(ctx.r31.u32 + 2452, ctx.r30.u32);
24247: 	// stw r30,2456(r31)
24248: 	REX_STORE_U32(ctx.r31.u32 + 2456, ctx.r30.u32);
24249: 	// stw r29,2460(r31)
24250: 	REX_STORE_U32(ctx.r31.u32 + 2460, ctx.r29.u32);
24251: 	// stb r30,2464(r31)
24252: 	REX_STORE_U8(ctx.r31.u32 + 2464, ctx.r30.u8);
24253: 	// stb r30,2465(r31)
24254: 	REX_STORE_U8(ctx.r31.u32 + 2465, ctx.r30.u8);
24255: 	// stw r30,2468(r31)
24256: 	REX_STORE_U32(ctx.r31.u32 + 2468, ctx.r30.u32);
24257: 	// stw r11,2476(r31)
24258: 	REX_STORE_U32(ctx.r31.u32 + 2476, ctx.r11.u32);
24259: 	// stb r30,2480(r31)
24260: 	REX_STORE_U8(ctx.r31.u32 + 2480, ctx.r30.u8);
24261: 	// stw r30,2484(r31)
24262: 	REX_STORE_U32(ctx.r31.u32 + 2484, ctx.r30.u32);
24263: 	// stw r30,2488(r31)
24264: 	REX_STORE_U32(ctx.r31.u32 + 2488, ctx.r30.u32);
24265: 	// stw r30,2492(r31)
24266: 	REX_STORE_U32(ctx.r31.u32 + 2492, ctx.r30.u32);
24267: 	// stw r30,2496(r31)
24268: 	REX_STORE_U32(ctx.r31.u32 + 2496, ctx.r30.u32);
24269: 	// stw r30,2504(r31)
24270: 	REX_STORE_U32(ctx.r31.u32 + 2504, ctx.r30.u32);
24271: 	// stw r30,2508(r31)
24272: 	REX_STORE_U32(ctx.r31.u32 + 2508, ctx.r30.u32);
24273: 	// stw r30,2528(r31)
24274: 	REX_STORE_U32(ctx.r31.u32 + 2528, ctx.r30.u32);
24275: 	// stw r29,2532(r31)
24276: 	REX_STORE_U32(ctx.r31.u32 + 2532, ctx.r29.u32);
24277: 	// stfs f31,2540(r31)
24278: 	temp.f32 = float(ctx.f31.f64);
24279: 	REX_STORE_U32(ctx.r31.u32 + 2540, temp.u32);
24280: 	// stw r10,2536(r31)
24281: 	REX_STORE_U32(ctx.r31.u32 + 2536, ctx.r10.u32);
24282: 	// stw r30,2544(r31)
24283: 	REX_STORE_U32(ctx.r31.u32 + 2544, ctx.r30.u32);
24284: 	// stw r30,2552(r31)
24285: 	REX_STORE_U32(ctx.r31.u32 + 2552, ctx.r30.u32);
24286: 	// stw r30,2556(r31)
24287: 	REX_STORE_U32(ctx.r31.u32 + 2556, ctx.r30.u32);
24288: 	// stw r30,2560(r31)
24289: 	REX_STORE_U32(ctx.r31.u32 + 2560, ctx.r30.u32);
24290: 	// stfs f31,2636(r31)
24291: 	temp.f32 = float(ctx.f31.f64);
24292: 	REX_STORE_U32(ctx.r31.u32 + 2636, temp.u32);
24293: 	// stfs f31,2640(r31)
24294: 	temp.f32 = float(ctx.f31.f64);
24295: 	REX_STORE_U32(ctx.r31.u32 + 2640, temp.u32);
24296: 	// stw r30,2624(r31)
24297: 	REX_STORE_U32(ctx.r31.u32 + 2624, ctx.r30.u32);
24298: 	// stfs f31,2644(r31)
24299: 	temp.f32 = float(ctx.f31.f64);
24300: 	REX_STORE_U32(ctx.r31.u32 + 2644, temp.u32);
24301: 	// stw r30,2656(r31)
24302: 	REX_STORE_U32(ctx.r31.u32 + 2656, ctx.r30.u32);
24303: 	// stfs f31,2648(r31)
24304: 	temp.f32 = float(ctx.f31.f64);
24305: 	REX_STORE_U32(ctx.r31.u32 + 2648, temp.u32);
24306: 	// stw r9,2660(r31)
24307: 	REX_STORE_U32(ctx.r31.u32 + 2660, ctx.r9.u32);
24308: 	// stfs f31,2652(r31)
24309: 	temp.f32 = float(ctx.f31.f64);
24310: 	REX_STORE_U32(ctx.r31.u32 + 2652, temp.u32);
24311: 	// stb r30,2676(r31)
24312: 	REX_STORE_U8(ctx.r31.u32 + 2676, ctx.r30.u8);
24313: 	// stfs f31,2680(r31)
24314: 	temp.f32 = float(ctx.f31.f64);
24315: 	REX_STORE_U32(ctx.r31.u32 + 2680, temp.u32);
24316: 	// stw r30,2688(r31)
24317: 	REX_STORE_U32(ctx.r31.u32 + 2688, ctx.r30.u32);
24318: 	// stw r30,2692(r31)
24319: 	REX_STORE_U32(ctx.r31.u32 + 2692, ctx.r30.u32);
24320: 	// addi r28,r31,2984
24321: 	ctx.r28.s64 = ctx.r31.s64 + 2984;
24322: 	// stw r29,2696(r31)
24323: 	REX_STORE_U32(ctx.r31.u32 + 2696, ctx.r29.u32);
24324: 	// stw r30,2700(r31)
24325: 	REX_STORE_U32(ctx.r31.u32 + 2700, ctx.r30.u32);
24326: 	// stb r30,2704(r31)
24327: 	REX_STORE_U8(ctx.r31.u32 + 2704, ctx.r30.u8);
24328: 	// stw r30,2712(r31)
24329: 	REX_STORE_U32(ctx.r31.u32 + 2712, ctx.r30.u32);
24330: 	// stw r30,2716(r31)
24331: 	REX_STORE_U32(ctx.r31.u32 + 2716, ctx.r30.u32);
24332: 	// stw r30,2720(r31)
24333: 	REX_STORE_U32(ctx.r31.u32 + 2720, ctx.r30.u32);
24334: 	// stw r11,2728(r31)
24335: 	REX_STORE_U32(ctx.r31.u32 + 2728, ctx.r11.u32);
24336: 	// stw r11,2732(r31)
24337: 	REX_STORE_U32(ctx.r31.u32 + 2732, ctx.r11.u32);
24338: 	// mr r11,r29
24339: 	ctx.r11.u64 = ctx.r29.u64;
24340: 	// stw r30,2724(r31)
24341: 	REX_STORE_U32(ctx.r31.u32 + 2724, ctx.r30.u32);
24342: 	// stw r30,2736(r31)
24343: 	REX_STORE_U32(ctx.r31.u32 + 2736, ctx.r30.u32);
24344: 	// stw r30,2740(r31)
24345: 	REX_STORE_U32(ctx.r31.u32 + 2740, ctx.r30.u32);
24346: 	// stw r30,2744(r31)
24347: 	REX_STORE_U32(ctx.r31.u32 + 2744, ctx.r30.u32);
24348: 	// stw r30,2764(r31)
24349: 	REX_STORE_U32(ctx.r31.u32 + 2764, ctx.r30.u32);
24350: 	// stw r30,2768(r31)
24351: 	REX_STORE_U32(ctx.r31.u32 + 2768, ctx.r30.u32);
24352: 	// stw r30,2772(r31)
24353: 	REX_STORE_U32(ctx.r31.u32 + 2772, ctx.r30.u32);
24354: 	// stw r30,2776(r31)
24355: 	REX_STORE_U32(ctx.r31.u32 + 2776, ctx.r30.u32);
24356: 	// stw r30,2780(r31)
24357: 	REX_STORE_U32(ctx.r31.u32 + 2780, ctx.r30.u32);
24358: 	// stw r30,2788(r31)
24359: 	REX_STORE_U32(ctx.r31.u32 + 2788, ctx.r30.u32);
24360: 	// stw r30,2792(r31)
24361: 	REX_STORE_U32(ctx.r31.u32 + 2792, ctx.r30.u32);
24362: 	// stw r30,2796(r31)
24363: 	REX_STORE_U32(ctx.r31.u32 + 2796, ctx.r30.u32);
24364: 	// stfs f31,2860(r31)
24365: 	temp.f32 = float(ctx.f31.f64);
24366: 	REX_STORE_U32(ctx.r31.u32 + 2860, temp.u32);
24367: 	// stfs f31,2864(r31)
24368: 	temp.f32 = float(ctx.f31.f64);
24369: 	REX_STORE_U32(ctx.r31.u32 + 2864, temp.u32);
24370: 	// stw r30,2804(r31)
24371: 	REX_STORE_U32(ctx.r31.u32 + 2804, ctx.r30.u32);
24372: 	// stfs f31,2920(r31)
24373: 	temp.f32 = float(ctx.f31.f64);
24374: 	REX_STORE_U32(ctx.r31.u32 + 2920, temp.u32);
24375: 	// stw r30,2808(r31)
24376: 	REX_STORE_U32(ctx.r31.u32 + 2808, ctx.r30.u32);
24377: 	// stfs f31,2924(r31)
24378: 	temp.f32 = float(ctx.f31.f64);
24379: 	REX_STORE_U32(ctx.r31.u32 + 2924, temp.u32);
24380: 	// stw r29,2856(r31)
24381: 	REX_STORE_U32(ctx.r31.u32 + 2856, ctx.r29.u32);
24382: 	// stfs f31,2940(r31)
24383: 	temp.f32 = float(ctx.f31.f64);
24384: 	REX_STORE_U32(ctx.r31.u32 + 2940, temp.u32);
24385: 	// stw r30,2868(r31)
24386: 	REX_STORE_U32(ctx.r31.u32 + 2868, ctx.r30.u32);
24387: 	// stfs f31,2944(r31)
24388: 	temp.f32 = float(ctx.f31.f64);
24389: 	REX_STORE_U32(ctx.r31.u32 + 2944, temp.u32);
24390: 	// stw r30,2872(r31)
24391: 	REX_STORE_U32(ctx.r31.u32 + 2872, ctx.r30.u32);
24392: 	// stw r30,2928(r31)
24393: 	REX_STORE_U32(ctx.r31.u32 + 2928, ctx.r30.u32);
24394: 	// stw r30,2932(r31)
24395: 	REX_STORE_U32(ctx.r31.u32 + 2932, ctx.r30.u32);
24396: 	// stw r30,2948(r31)
24397: 	REX_STORE_U32(ctx.r31.u32 + 2948, ctx.r30.u32);
24398: 	// stw r30,2952(r31)
24399: 	REX_STORE_U32(ctx.r31.u32 + 2952, ctx.r30.u32);
24400: 	// stw r29,2964(r31)
24401: 	REX_STORE_U32(ctx.r31.u32 + 2964, ctx.r29.u32);
24402: 	// stw r29,2968(r31)
24403: 	REX_STORE_U32(ctx.r31.u32 + 2968, ctx.r29.u32);
24404: 	// stw r29,2972(r31)
24405: 	REX_STORE_U32(ctx.r31.u32 + 2972, ctx.r29.u32);
24406: 	// stw r29,2976(r31)
24407: 	REX_STORE_U32(ctx.r31.u32 + 2976, ctx.r29.u32);
24408: 	// stw r29,2980(r31)
24409: 	REX_STORE_U32(ctx.r31.u32 + 2980, ctx.r29.u32);
24410: 	// stw r29,2984(r31)
24411: 	REX_STORE_U32(ctx.r31.u32 + 2984, ctx.r29.u32);
24412: 	// stw r29,2988(r31)
24413: 	REX_STORE_U32(ctx.r31.u32 + 2988, ctx.r29.u32);
24414: 	// stw r29,2992(r31)
24415: 	REX_STORE_U32(ctx.r31.u32 + 2992, ctx.r29.u32);
24416: 	// lwz r3,4(r31)
24417: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
24418: 	// lwz r11,8(r31)
24419: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
24420: 	// ori r11,r11,2
24421: 	ctx.r11.u64 = ctx.r11.u64 | 2;
24422: 	// stw r11,8(r31)
24423: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
24424: 	// bl 0x825c0558
24425: 	ctx.lr = 0x82445A00;
24426: 	sub_825C0558(ctx, base);
24427: 	// lwz r11,-9744(r25)
24428: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + -9744);
24429: 	// lwz r4,4(r31)
24430: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
24431: 	// lwz r11,132(r11)
24432: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 132);
24433: 	// add r11,r11,r4
24434: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r4.u64;
24435: 	// addi r3,r11,1
24436: 	ctx.r3.s64 = ctx.r11.s64 + 1;
24437: 	// bl 0x825c07c8
24438: 	ctx.lr = 0x82445A18;
24439: 	sub_825C07C8(ctx, base);
24440: 	// stfs f31,64(r31)
24441: 	ctx.fpscr.disableFlushMode();
24442: 	temp.f32 = float(ctx.f31.f64);
24443: 	REX_STORE_U32(ctx.r31.u32 + 64, temp.u32);
24444: 	// stw r30,44(r31)
24445: 	REX_STORE_U32(ctx.r31.u32 + 44, ctx.r30.u32);
24446: 	// lfs f0,12252(r24)
24447: 	temp.u32 = REX_LOAD_U32(ctx.r24.u32 + 12252);
24448: 	ctx.f0.f64 = double(temp.f32);
24449: 	// stw r30,48(r31)
24450: 	REX_STORE_U32(ctx.r31.u32 + 48, ctx.r30.u32);
24451: 	// stw r30,52(r31)
24452: 	REX_STORE_U32(ctx.r31.u32 + 52, ctx.r30.u32);
24453: 	// stw r30,56(r31)
24454: 	REX_STORE_U32(ctx.r31.u32 + 56, ctx.r30.u32);
24455: 	// stfs f31,68(r31)
24456: 	temp.f32 = float(ctx.f31.f64);
24457: 	REX_STORE_U32(ctx.r31.u32 + 68, temp.u32);
24458: 	// stfs f0,72(r31)
24459: 	temp.f32 = float(ctx.f0.f64);
24460: 	REX_STORE_U32(ctx.r31.u32 + 72, temp.u32);
24461: 	// stfs f31,76(r31)
24462: 	temp.f32 = float(ctx.f31.f64);
24463: 	REX_STORE_U32(ctx.r31.u32 + 76, temp.u32);
24464: 	// stfs f0,80(r31)
24465: 	temp.f32 = float(ctx.f0.f64);
24466: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
24467: 	// stfs f31,84(r31)
24468: 	temp.f32 = float(ctx.f31.f64);
24469: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
24470: 	// sth r30,88(r31)
24471: 	REX_STORE_U16(ctx.r31.u32 + 88, ctx.r30.u16);
24472: 	// stw r30,92(r31)
24473: 	REX_STORE_U32(ctx.r31.u32 + 92, ctx.r30.u32);
24474: 	// sth r30,96(r31)
24475: 	REX_STORE_U16(ctx.r31.u32 + 96, ctx.r30.u16);
24476: 	// li r11,268
24477: 	ctx.r11.s64 = 268;
24478: 	// stfs f31,100(r31)
24479: 	temp.f32 = float(ctx.f31.f64);
24480: 	REX_STORE_U32(ctx.r31.u32 + 100, temp.u32);
24481: 	// addi r10,r31,112
24482: 	ctx.r10.s64 = ctx.r31.s64 + 112;
24483: 	// stfs f31,104(r31)
24484: 	temp.f32 = float(ctx.f31.f64);
24485: 	REX_STORE_U32(ctx.r31.u32 + 104, temp.u32);
24486: 	// stfs f31,108(r31)
24487: 	temp.f32 = float(ctx.f31.f64);
24488: 	REX_STORE_U32(ctx.r31.u32 + 108, temp.u32);
24489: 	// stb r30,112(r31)
24490: 	REX_STORE_U8(ctx.r31.u32 + 112, ctx.r30.u8);
24491: 	// stb r30,113(r31)
24492: 	REX_STORE_U8(ctx.r31.u32 + 113, ctx.r30.u8);
24493: 	// stb r30,114(r31)
24494: 	REX_STORE_U8(ctx.r31.u32 + 114, ctx.r30.u8);
24495: 	// mtctr r11
24496: 	ctx.ctr.u64 = ctx.r11.u64;
24497: loc_82445A74:
24498: 	// stw r30,4(r10)
24499: 	REX_STORE_U32(ctx.r10.u32 + 4, ctx.r30.u32);
24500: 	// stwu r30,8(r10)
24501: 	ea = 8 + ctx.r10.u32;
24502: 	REX_STORE_U32(ea, ctx.r30.u32);
24503: 	ctx.r10.u32 = ea;
24504: 	// bdnz 0x82445a74
24505: 	--ctx.ctr.u64;
24506: 	if (ctx.ctr.u32 != 0) goto loc_82445A74;
24507: 	// cmplwi cr6,r26,0
24508: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
24509: 	// beq cr6,0x82445acc
24510: 	if (ctx.cr6.eq) goto loc_82445ACC;
24511: 	// li r4,0
24512: 	ctx.r4.s64 = 0;
24513: 	// mr r3,r26
24514: 	ctx.r3.u64 = ctx.r26.u64;
24515: 	// bl 0x826565f0
24516: 	ctx.lr = 0x82445A94;
24517: 	sub_826565F0(ctx, base);
24518: 	// stw r3,2332(r31)
24519: 	REX_STORE_U32(ctx.r31.u32 + 2332, ctx.r3.u32);
24520: 	// cmplwi r3,0
24521: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
24522: 	// beq 0x82445acc
24523: 	if (ctx.cr0.eq) goto loc_82445ACC;
24524: 	// li r4,1
24525: 	ctx.r4.s64 = 1;
24526: 	// bl 0x82656568
24527: 	ctx.lr = 0x82445AA8;
24528: 	sub_82656568(ctx, base);
24529: 	// stw r3,2336(r31)
24530: 	REX_STORE_U32(ctx.r31.u32 + 2336, ctx.r3.u32);
24531: 	// mr r11,r3
24532: 	ctx.r11.u64 = ctx.r3.u64;
24533: 	// lis r10,-32186
24534: 	ctx.r10.s64 = -2109341696;
24535: 	// lis r9,-32188
24536: 	ctx.r9.s64 = -2109472768;
24537: 	// addi r4,r10,-16784
24538: 	ctx.r4.s64 = ctx.r10.s64 + -16784;
24539: 	// addi r3,r9,5376
24540: 	ctx.r3.s64 = ctx.r9.s64 + 5376;
24541: 	// mtctr r11
24542: 	ctx.ctr.u64 = ctx.r11.u64;
24543: 	// bctrl 
24544: 	ctx.lr = 0x82445AC8;
24545: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
24546: 	// stw r3,2340(r31)
24547: 	REX_STORE_U32(ctx.r31.u32 + 2340, ctx.r3.u32);
24548: loc_82445ACC:
24549: 	// lwz r3,2340(r31)
24550: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
24551: 	// cmplwi cr6,r3,0
24552: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
24553: 	// beq cr6,0x82445ba8
24554: 	if (ctx.cr6.eq) goto loc_82445BA8;
24555: 	// lwz r11,0(r3)
24556: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
24557: 	// lis r10,-32188
24558: 	ctx.r10.s64 = -2109472768;
24559: 	// lwz r5,4(r31)
24560: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
24561: 	// addi r4,r10,21480
24562: 	ctx.r4.s64 = ctx.r10.s64 + 21480;
24563: 	// lwz r11,32(r11)
24564: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
24565: 	// mtctr r11
24566: 	ctx.ctr.u64 = ctx.r11.u64;
24567: 	// bctrl 
24568: 	ctx.lr = 0x82445AF4;
24569: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
24570: 	// lwz r3,2340(r31)
24571: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
24572: 	// lis r11,-32195
24573: 	ctx.r11.s64 = -2109931520;
24574: 	// addi r4,r11,-23912
24575: 	ctx.r4.s64 = ctx.r11.s64 + -23912;
24576: 	// lwz r11,0(r3)
24577: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
24578: 	// lwz r11,1088(r11)
24579: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 1088);
24580: 	// mtctr r11
24581: 	ctx.ctr.u64 = ctx.r11.u64;
24582: 	// bctrl 
24583: 	ctx.lr = 0x82445B10;
24584: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
24585: 	// lwz r3,2340(r31)
24586: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
24587: 	// lis r11,-32195
24588: 	ctx.r11.s64 = -2109931520;
24589: 	// addi r4,r11,-21376
24590: 	ctx.r4.s64 = ctx.r11.s64 + -21376;
24591: 	// lwz r11,0(r3)
24592: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
24593: 	// lwz r11,1092(r11)
24594: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 1092);
24595: 	// mtctr r11
24596: 	ctx.ctr.u64 = ctx.r11.u64;
24597: 	// bctrl 
24598: 	ctx.lr = 0x82445B2C;
24599: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
24600: 	// lis r11,-32110
24601: 	ctx.r11.s64 = -2104360960;
24602: 	// lwz r11,-9872(r11)
24603: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
24604: 	// cmplwi cr6,r11,0
24605: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
24606: 	// beq cr6,0x82445b50
24607: 	if (ctx.cr6.eq) goto loc_82445B50;
24608: 	// addi r4,r11,12
24609: 	ctx.r4.s64 = ctx.r11.s64 + 12;
24610: 	// lwz r3,4(r11)
24611: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
24612: 	// bl 0x8246d6a8
24613: 	ctx.lr = 0x82445B48;
24614: 	sub_8246D6A8(ctx, base);
24615: 	// mr r4,r3
24616: 	ctx.r4.u64 = ctx.r3.u64;
24617: 	// b 0x82445b54
24618: 	goto loc_82445B54;
24619: loc_82445B50:
24620: 	// mr r4,r30
24621: 	ctx.r4.u64 = ctx.r30.u64;
24622: loc_82445B54:
24623: 	// lwz r3,2340(r31)
24624: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
24625: 	// lwz r11,0(r3)
24626: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
24627: 	// lwz r11,48(r11)
24628: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 48);
24629: 	// mtctr r11
24630: 	ctx.ctr.u64 = ctx.r11.u64;
24631: 	// bctrl 
24632: 	ctx.lr = 0x82445B68;
24633: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
24634: 	// lwz r3,2340(r31)
24635: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
24636: 	// addi r4,r31,2848
24637: 	ctx.r4.s64 = ctx.r31.s64 + 2848;
24638: 	// lwz r11,0(r3)
24639: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
24640: 	// lwz r11,604(r11)
24641: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 604);
24642: 	// mtctr r11
24643: 	ctx.ctr.u64 = ctx.r11.u64;
24644: 	// bctrl 
24645: 	ctx.lr = 0x82445B80;
24646: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
24647: 	// lwz r3,2340(r31)
24648: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
24649: 	// cmplwi cr6,r3,0
24650: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
24651: 	// bne cr6,0x82445b94
24652: 	if (!ctx.cr6.eq) goto loc_82445B94;
24653: 	// mr r3,r30
24654: 	ctx.r3.u64 = ctx.r30.u64;
24655: 	// b 0x82445ba4
24656: 	goto loc_82445BA4;
24657: loc_82445B94:
24658: 	// lwz r11,0(r3)
24659: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
24660: 	// lwz r11,576(r11)
24661: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
24662: 	// mtctr r11
24663: 	ctx.ctr.u64 = ctx.r11.u64;
24664: 	// bctrl 
24665: 	ctx.lr = 0x82445BA4;
24666: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
24667: loc_82445BA4:
24668: 	// stw r3,2328(r31)
24669: 	REX_STORE_U32(ctx.r31.u32 + 2328, ctx.r3.u32);
24670: loc_82445BA8:
24671: 	// lwz r10,4(r27)
24672: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 4);
24673: 	// lwz r9,8(r27)
24674: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r27.u32 + 8);
24675: 	// cmplw cr6,r10,r9
24676: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
24677: 	// beq cr6,0x82445bf4
24678: 	if (ctx.cr6.eq) goto loc_82445BF4;
24679: 	// mr r11,r9
24680: 	ctx.r11.u64 = ctx.r9.u64;
24681: 	// cmplw cr6,r9,r9
24682: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r9.u32, ctx.xer);
24683: 	// beq cr6,0x82445bf0
24684: 	if (ctx.cr6.eq) goto loc_82445BF0;
24685: loc_82445BC4:
24686: 	// li r8,5
24687: 	ctx.r8.s64 = 5;
24688: 	// addi r7,r11,-4
24689: 	ctx.r7.s64 = ctx.r11.s64 + -4;
24690: 	// addi r6,r10,-4
24691: 	ctx.r6.s64 = ctx.r10.s64 + -4;
24692: 	// mtctr r8
24693: 	ctx.ctr.u64 = ctx.r8.u64;
24694: loc_82445BD4:
24695: 	// lwzu r8,4(r7)
24696: 	ea = 4 + ctx.r7.u32;
24697: 	ctx.r8.u64 = REX_LOAD_U32(ea);
24698: 	ctx.r7.u32 = ea;
24699: 	// stwu r8,4(r6)
24700: 	ea = 4 + ctx.r6.u32;
24701: 	REX_STORE_U32(ea, ctx.r8.u32);
24702: 	ctx.r6.u32 = ea;
24703: 	// bdnz 0x82445bd4
24704: 	--ctx.ctr.u64;
24705: 	if (ctx.ctr.u32 != 0) goto loc_82445BD4;
24706: 	// addi r11,r11,20
24707: 	ctx.r11.s64 = ctx.r11.s64 + 20;
24708: 	// addi r10,r10,20
24709: 	ctx.r10.s64 = ctx.r10.s64 + 20;
24710: 	// cmplw cr6,r11,r9
24711: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r9.u32, ctx.xer);
24712: 	// bne cr6,0x82445bc4
24713: 	if (!ctx.cr6.eq) goto loc_82445BC4;
24714: loc_82445BF0:
24715: 	// stw r10,8(r27)
24716: 	REX_STORE_U32(ctx.r27.u32 + 8, ctx.r10.u32);
24717: loc_82445BF4:
24718: 	// stw r29,0(r28)
24719: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r29.u32);
24720: 	// mr r3,r31
24721: 	ctx.r3.u64 = ctx.r31.u64;
24722: 	// stw r29,4(r28)
24723: 	REX_STORE_U32(ctx.r28.u32 + 4, ctx.r29.u32);
24724: 	// stw r29,8(r28)
24725: 	REX_STORE_U32(ctx.r28.u32 + 8, ctx.r29.u32);
24726: 	// addi r1,r1,160
24727: 	ctx.r1.s64 = ctx.r1.s64 + 160;
24728: 	// lfd f31,-80(r1)
24729: 	ctx.fpscr.disableFlushMode();
24730: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -80);
24731: 	// b 0x827566f8
24732: 	__restgprlr_24(ctx, base);
24733: 	return;
24734: }

=== DIRECT CALL sub_82656568 in sub_824457B8 harmonyrecomp_recomp.20.cpp:24528 ===
24498: 	// stw r30,4(r10)
24499: 	REX_STORE_U32(ctx.r10.u32 + 4, ctx.r30.u32);
24500: 	// stwu r30,8(r10)
24501: 	ea = 8 + ctx.r10.u32;
24502: 	REX_STORE_U32(ea, ctx.r30.u32);
24503: 	ctx.r10.u32 = ea;
24504: 	// bdnz 0x82445a74
24505: 	--ctx.ctr.u64;
24506: 	if (ctx.ctr.u32 != 0) goto loc_82445A74;
24507: 	// cmplwi cr6,r26,0
24508: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
24509: 	// beq cr6,0x82445acc
24510: 	if (ctx.cr6.eq) goto loc_82445ACC;
24511: 	// li r4,0
24512: 	ctx.r4.s64 = 0;
24513: 	// mr r3,r26
24514: 	ctx.r3.u64 = ctx.r26.u64;
24515: 	// bl 0x826565f0
24516: 	ctx.lr = 0x82445A94;
24517: 	sub_826565F0(ctx, base);
24518: 	// stw r3,2332(r31)
24519: 	REX_STORE_U32(ctx.r31.u32 + 2332, ctx.r3.u32);
24520: 	// cmplwi r3,0
24521: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
24522: 	// beq 0x82445acc
24523: 	if (ctx.cr0.eq) goto loc_82445ACC;
24524: 	// li r4,1
24525: 	ctx.r4.s64 = 1;
24526: 	// bl 0x82656568
24527: 	ctx.lr = 0x82445AA8;
24528: 	sub_82656568(ctx, base);
24529: 	// stw r3,2336(r31)
24530: 	REX_STORE_U32(ctx.r31.u32 + 2336, ctx.r3.u32);
24531: 	// mr r11,r3
24532: 	ctx.r11.u64 = ctx.r3.u64;
24533: 	// lis r10,-32186
24534: 	ctx.r10.s64 = -2109341696;
24535: 	// lis r9,-32188
24536: 	ctx.r9.s64 = -2109472768;
24537: 	// addi r4,r10,-16784
24538: 	ctx.r4.s64 = ctx.r10.s64 + -16784;
24539: 	// addi r3,r9,5376
24540: 	ctx.r3.s64 = ctx.r9.s64 + 5376;
24541: 	// mtctr r11
24542: 	ctx.ctr.u64 = ctx.r11.u64;
24543: 	// bctrl 
24544: 	ctx.lr = 0x82445AC8;
24545: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
24546: 	// stw r3,2340(r31)
24547: 	REX_STORE_U32(ctx.r31.u32 + 2340, ctx.r3.u32);
24548: loc_82445ACC:
24549: 	// lwz r3,2340(r31)
24550: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
24551: 	// cmplwi cr6,r3,0
24552: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
24553: 	// beq cr6,0x82445ba8
24554: 	if (ctx.cr6.eq) goto loc_82445BA8;
24555: 	// lwz r11,0(r3)
24556: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
24557: 	// lis r10,-32188
24558: 	ctx.r10.s64 = -2109472768;

=== DIRECT CALL sub_824457B8 in sub_8245C990 harmonyrecomp_recomp.21.cpp:10802 ===
10772: 	ctx.r11.s64 = -2104557568;
10773: 	// li r5,0
10774: 	ctx.r5.s64 = 0;
10775: 	// addi r11,r11,22392
10776: 	ctx.r11.s64 = ctx.r11.s64 + 22392;
10777: 	// li r4,2996
10778: 	ctx.r4.s64 = 2996;
10779: 	// lwz r3,44(r11)
10780: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
10781: 	// bl 0x825fc4b0
10782: 	ctx.lr = 0x8245C9E8;
10783: 	sub_825FC4B0(ctx, base);
10784: 	// cmplwi r3,0
10785: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
10786: 	// beq 0x8245ca14
10787: 	if (ctx.cr0.eq) goto loc_8245CA14;
10788: 	// lwz r11,-9880(r28)
10789: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9880);
10790: 	// mulli r10,r30,808
10791: 	ctx.r10.s64 = static_cast<int64_t>(ctx.r30.u64 * static_cast<uint64_t>(808));
10792: 	// lwz r11,4(r11)
10793: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
10794: 	// add r11,r10,r11
10795: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
10796: 	// mr r5,r29
10797: 	ctx.r5.u64 = ctx.r29.u64;
10798: 	// addi r4,r11,5
10799: 	ctx.r4.s64 = ctx.r11.s64 + 5;
10800: 	// bl 0x824457b8
10801: 	ctx.lr = 0x8245CA0C;
10802: 	sub_824457B8(ctx, base);
10803: 	// mr r31,r3
10804: 	ctx.r31.u64 = ctx.r3.u64;
10805: 	// b 0x8245ca18
10806: 	goto loc_8245CA18;
10807: loc_8245CA14:
10808: 	// li r31,0
10809: 	ctx.r31.s64 = 0;
10810: loc_8245CA18:
10811: 	// lwz r11,-9880(r28)
10812: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9880);
10813: 	// mulli r9,r30,808
10814: 	ctx.r9.s64 = static_cast<int64_t>(ctx.r30.u64 * static_cast<uint64_t>(808));
10815: 	// stw r30,2348(r31)
10816: 	REX_STORE_U32(ctx.r31.u32 + 2348, ctx.r30.u32);
10817: 	// lwz r7,4(r31)
10818: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
10819: 	// lwz r10,4(r11)
10820: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
10821: 	// add r10,r9,r10
10822: 	ctx.r10.u64 = ctx.r9.u64 + ctx.r10.u64;
10823: 	// lwz r10,648(r10)
10824: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 648);
10825: 	// lis r9,-32110
10826: 	ctx.r9.s64 = -2104360960;
10827: 	// stw r10,2344(r31)
10828: 	REX_STORE_U32(ctx.r31.u32 + 2344, ctx.r10.u32);
10829: 	// rlwinm r30,r29,2,0,29
10830: 	ctx.r30.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 2) & 0xFFFFFFFC;
10831: 	// lwz r3,-9784(r9)
10832: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r9.u32 + -9784);

=== DIRECT CALL sub_82656568 in sub_82486B28 harmonyrecomp_recomp.22.cpp:45941 ===
45911: 	// mr r26,r5
45912: 	ctx.r26.u64 = ctx.r5.u64;
45913: 	// cmplwi cr6,r11,16
45914: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
45915: 	// addi r29,r4,4
45916: 	ctx.r29.s64 = ctx.r4.s64 + 4;
45917: 	// blt cr6,0x82486b58
45918: 	if (ctx.cr6.lt) goto loc_82486B58;
45919: 	// lwz r3,4(r4)
45920: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r4.u32 + 4);
45921: 	// b 0x82486b5c
45922: 	goto loc_82486B5C;
45923: loc_82486B58:
45924: 	// mr r3,r29
45925: 	ctx.r3.u64 = ctx.r29.u64;
45926: loc_82486B5C:
45927: 	// bl 0x826565a8
45928: 	ctx.lr = 0x82486B60;
45929: 	sub_826565A8(ctx, base);
45930: 	// mr. r27,r3
45931: 	ctx.r27.u64 = ctx.r3.u64;
45932: 	ctx.cr0.compare<int32_t>(ctx.r27.s32, 0, ctx.xer);
45933: 	// beq 0x82486cbc
45934: 	if (ctx.cr0.eq) goto loc_82486CBC;
45935: 	// li r4,1
45936: 	ctx.r4.s64 = 1;
45937: 	// mr r3,r27
45938: 	ctx.r3.u64 = ctx.r27.u64;
45939: 	// bl 0x82656568
45940: 	ctx.lr = 0x82486B74;
45941: 	sub_82656568(ctx, base);
45942: 	// mr r11,r3
45943: 	ctx.r11.u64 = ctx.r3.u64;
45944: 	// lis r10,-32186
45945: 	ctx.r10.s64 = -2109341696;
45946: 	// lis r9,-32188
45947: 	ctx.r9.s64 = -2109472768;
45948: 	// addi r4,r10,-16784
45949: 	ctx.r4.s64 = ctx.r10.s64 + -16784;
45950: 	// addi r3,r9,5376
45951: 	ctx.r3.s64 = ctx.r9.s64 + 5376;
45952: 	// mtctr r11
45953: 	ctx.ctr.u64 = ctx.r11.u64;
45954: 	// bctrl 
45955: 	ctx.lr = 0x82486B90;
45956: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
45957: 	// lwz r11,0(r3)
45958: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
45959: 	// addi r4,r1,80
45960: 	ctx.r4.s64 = ctx.r1.s64 + 80;
45961: 	// mr r28,r3
45962: 	ctx.r28.u64 = ctx.r3.u64;
45963: 	// lwz r11,96(r11)
45964: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 96);
45965: 	// mtctr r11
45966: 	ctx.ctr.u64 = ctx.r11.u64;
45967: 	// bctrl 
45968: 	ctx.lr = 0x82486BA8;
45969: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
45970: 	// lwz r11,80(r1)
45971: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);

=== DIRECT CALL sub_82656568 in sub_8248D998 harmonyrecomp_recomp.22.cpp:63666 ===
63636: loc_8248D9E4:
63637: 	// lwz r10,68(r11)
63638: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 68);
63639: 	// mulli r11,r3,424
63640: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r3.u64 * static_cast<uint64_t>(424));
63641: 	// add r11,r10,r11
63642: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
63643: loc_8248D9F0:
63644: 	// mr r27,r11
63645: 	ctx.r27.u64 = ctx.r11.u64;
63646: 	// b 0x8248d9fc
63647: 	goto loc_8248D9FC;
63648: loc_8248D9F8:
63649: 	// li r27,0
63650: 	ctx.r27.s64 = 0;
63651: loc_8248D9FC:
63652: 	// cmplwi cr6,r27,0
63653: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
63654: 	// beq cr6,0x8248db7c
63655: 	if (ctx.cr6.eq) goto loc_8248DB7C;
63656: 	// lwz r3,420(r27)
63657: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 420);
63658: 	// cmplwi cr6,r3,0
63659: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
63660: 	// beq cr6,0x8248db7c
63661: 	if (ctx.cr6.eq) goto loc_8248DB7C;
63662: 	// li r4,1
63663: 	ctx.r4.s64 = 1;
63664: 	// bl 0x82656568
63665: 	ctx.lr = 0x8248DA18;
63666: 	sub_82656568(ctx, base);
63667: 	// mr r11,r3
63668: 	ctx.r11.u64 = ctx.r3.u64;
63669: 	// lis r10,-32186
63670: 	ctx.r10.s64 = -2109341696;
63671: 	// lis r9,-32188
63672: 	ctx.r9.s64 = -2109472768;
63673: 	// addi r4,r10,-16784
63674: 	ctx.r4.s64 = ctx.r10.s64 + -16784;
63675: 	// addi r3,r9,5376
63676: 	ctx.r3.s64 = ctx.r9.s64 + 5376;
63677: 	// mtctr r11
63678: 	ctx.ctr.u64 = ctx.r11.u64;
63679: 	// bctrl 
63680: 	ctx.lr = 0x8248DA34;
63681: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
63682: 	// mr. r30,r3
63683: 	ctx.r30.u64 = ctx.r3.u64;
63684: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
63685: 	// beq 0x8248db7c
63686: 	if (ctx.cr0.eq) goto loc_8248DB7C;
63687: 	// lwz r11,0(r30)
63688: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
63689: 	// mr r3,r30
63690: 	ctx.r3.u64 = ctx.r30.u64;
63691: 	// lwz r11,4(r11)
63692: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
63693: 	// mtctr r11
63694: 	ctx.ctr.u64 = ctx.r11.u64;
63695: 	// bctrl 
63696: 	ctx.lr = 0x8248DA50;

=== DIRECT CALL sub_82656568 in sub_8248DB90 harmonyrecomp_recomp.22.cpp:64057 ===
64027: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
64028: 	// addi r3,r11,85
64029: 	ctx.r3.s64 = ctx.r11.s64 + 85;
64030: 	// b 0x8248dca4
64031: 	goto loc_8248DCA4;
64032: loc_8248DCA0:
64033: 	// mr r3,r29
64034: 	ctx.r3.u64 = ctx.r29.u64;
64035: loc_8248DCA4:
64036: 	// stw r3,372(r31)
64037: 	REX_STORE_U32(ctx.r31.u32 + 372, ctx.r3.u32);
64038: 	// cmplwi cr6,r3,0
64039: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
64040: 	// beq cr6,0x8248e15c
64041: 	if (ctx.cr6.eq) goto loc_8248E15C;
64042: 	// li r4,0
64043: 	ctx.r4.s64 = 0;
64044: 	// bl 0x826565f0
64045: 	ctx.lr = 0x8248DCB8;
64046: 	sub_826565F0(ctx, base);
64047: 	// stw r3,376(r31)
64048: 	REX_STORE_U32(ctx.r31.u32 + 376, ctx.r3.u32);
64049: 	// cmplwi r3,0
64050: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
64051: 	// beq 0x8248e15c
64052: 	if (ctx.cr0.eq) goto loc_8248E15C;
64053: 	// li r4,1
64054: 	ctx.r4.s64 = 1;
64055: 	// bl 0x82656568
64056: 	ctx.lr = 0x8248DCCC;
64057: 	sub_82656568(ctx, base);
64058: 	// stw r3,380(r31)
64059: 	REX_STORE_U32(ctx.r31.u32 + 380, ctx.r3.u32);
64060: 	// mr r11,r3
64061: 	ctx.r11.u64 = ctx.r3.u64;
64062: 	// lis r10,-32186
64063: 	ctx.r10.s64 = -2109341696;
64064: 	// lis r9,-32188
64065: 	ctx.r9.s64 = -2109472768;
64066: 	// addi r4,r10,-16784
64067: 	ctx.r4.s64 = ctx.r10.s64 + -16784;
64068: 	// addi r3,r9,5376
64069: 	ctx.r3.s64 = ctx.r9.s64 + 5376;
64070: 	// mtctr r11
64071: 	ctx.ctr.u64 = ctx.r11.u64;
64072: 	// bctrl 
64073: 	ctx.lr = 0x8248DCEC;
64074: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
64075: 	// stw r3,384(r31)
64076: 	REX_STORE_U32(ctx.r31.u32 + 384, ctx.r3.u32);
64077: 	// cmplwi r3,0
64078: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
64079: 	// beq 0x8248e15c
64080: 	if (ctx.cr0.eq) goto loc_8248E15C;
64081: 	// lwz r11,0(r3)
64082: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
64083: 	// lwz r11,1240(r11)
64084: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 1240);
64085: 	// mtctr r11
64086: 	ctx.ctr.u64 = ctx.r11.u64;
64087: 	// bctrl 

=== DIRECT CALL sub_82656568 in sub_8248E1C8 harmonyrecomp_recomp.22.cpp:64991 ===
64961: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
64962: 	// addi r3,r11,85
64963: 	ctx.r3.s64 = ctx.r11.s64 + 85;
64964: 	// b 0x8248e2f8
64965: 	goto loc_8248E2F8;
64966: loc_8248E2F4:
64967: 	// mr r3,r30
64968: 	ctx.r3.u64 = ctx.r30.u64;
64969: loc_8248E2F8:
64970: 	// stw r3,372(r31)
64971: 	REX_STORE_U32(ctx.r31.u32 + 372, ctx.r3.u32);
64972: 	// cmplwi cr6,r3,0
64973: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
64974: 	// beq cr6,0x8248e74c
64975: 	if (ctx.cr6.eq) goto loc_8248E74C;
64976: 	// li r4,0
64977: 	ctx.r4.s64 = 0;
64978: 	// bl 0x826565f0
64979: 	ctx.lr = 0x8248E30C;
64980: 	sub_826565F0(ctx, base);
64981: 	// stw r3,376(r31)
64982: 	REX_STORE_U32(ctx.r31.u32 + 376, ctx.r3.u32);
64983: 	// cmplwi r3,0
64984: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
64985: 	// beq 0x8248e74c
64986: 	if (ctx.cr0.eq) goto loc_8248E74C;
64987: 	// li r4,1
64988: 	ctx.r4.s64 = 1;
64989: 	// bl 0x82656568
64990: 	ctx.lr = 0x8248E320;
64991: 	sub_82656568(ctx, base);
64992: 	// stw r3,380(r31)
64993: 	REX_STORE_U32(ctx.r31.u32 + 380, ctx.r3.u32);
64994: 	// mr r11,r3
64995: 	ctx.r11.u64 = ctx.r3.u64;
64996: 	// lis r10,-32186
64997: 	ctx.r10.s64 = -2109341696;
64998: 	// lis r9,-32188
64999: 	ctx.r9.s64 = -2109472768;
65000: 	// addi r4,r10,-16784
65001: 	ctx.r4.s64 = ctx.r10.s64 + -16784;
65002: 	// addi r3,r9,5376
65003: 	ctx.r3.s64 = ctx.r9.s64 + 5376;
65004: 	// mtctr r11
65005: 	ctx.ctr.u64 = ctx.r11.u64;
65006: 	// bctrl 
65007: 	ctx.lr = 0x8248E340;
65008: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
65009: 	// stw r3,384(r31)
65010: 	REX_STORE_U32(ctx.r31.u32 + 384, ctx.r3.u32);
65011: 	// cmplwi r3,0
65012: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65013: 	// beq 0x8248e74c
65014: 	if (ctx.cr0.eq) goto loc_8248E74C;
65015: 	// lwz r11,0(r3)
65016: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
65017: 	// lwz r11,1240(r11)
65018: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 1240);
65019: 	// mtctr r11
65020: 	ctx.ctr.u64 = ctx.r11.u64;
65021: 	// bctrl 

=== DEFINITION sub_82656568 harmonyrecomp_recomp.40.cpp:23831-23870 ===
23831: DEFINE_REX_FUNC(sub_82656568) {
23832: 	REX_FUNC_PROLOGUE();
23833: 	uint32_t ea{};
23834: 	// mflr r12
23835: 	ctx.r12.u64 = ctx.lr;
23836: 	// stw r12,-8(r1)
23837: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
23838: 	// stwu r1,-96(r1)
23839: 	ea = -96 + ctx.r1.u32;
23840: 	REX_STORE_U32(ea, ctx.r1.u32);
23841: 	ctx.r1.u32 = ea;
23842: 	// addi r5,r1,80
23843: 	ctx.r5.s64 = ctx.r1.s64 + 80;
23844: 	// bl 0x82872c6c
23845: 	ctx.lr = 0x8265657C;
23846: 	__imp__XexGetProcedureAddress(ctx, base);
23847: 	// cmpwi r3,0
23848: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
23849: 	// bge 0x82656590
23850: 	if (!ctx.cr0.lt) goto loc_82656590;
23851: 	// bl 0x82658520
23852: 	ctx.lr = 0x82656588;
23853: 	sub_82658520(ctx, base);
23854: 	// li r3,0
23855: 	ctx.r3.s64 = 0;
23856: 	// b 0x82656594
23857: 	goto loc_82656594;
23858: loc_82656590:
23859: 	// lwz r3,80(r1)
23860: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
23861: loc_82656594:
23862: 	// addi r1,r1,96
23863: 	ctx.r1.s64 = ctx.r1.s64 + 96;
23864: 	// lwz r12,-8(r1)
23865: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
23866: 	// mtlr r12
23867: 	ctx.lr = ctx.r12.u64;
23868: 	// blr 
23869: 	return;
23870: }

=== DIRECT CALL sub_82656568 in sub_82754908 harmonyrecomp_recomp.49.cpp:44915 ===
44885: 	ea = -96 + ctx.r1.u32;
44886: 	REX_STORE_U32(ea, ctx.r1.u32);
44887: 	ctx.r1.u32 = ea;
44888: 	// mr r31,r3
44889: 	ctx.r31.u64 = ctx.r3.u64;
44890: 	// li r11,0
44891: 	ctx.r11.s64 = 0;
44892: 	// lis r10,-32256
44893: 	ctx.r10.s64 = -2113929216;
44894: 	// stw r11,24(r3)
44895: 	REX_STORE_U32(ctx.r3.u32 + 24, ctx.r11.u32);
44896: 	// stw r11,0(r3)
44897: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
44898: 	// addi r3,r10,2496
44899: 	ctx.r3.s64 = ctx.r10.s64 + 2496;
44900: 	// stw r11,4(r31)
44901: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
44902: 	// bl 0x826565a8
44903: 	ctx.lr = 0x82754938;
44904: 	sub_826565A8(ctx, base);
44905: 	// stw r3,24(r31)
44906: 	REX_STORE_U32(ctx.r31.u32 + 24, ctx.r3.u32);
44907: 	// cmplwi r3,0
44908: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
44909: 	// beq 0x827549ec
44910: 	if (ctx.cr0.eq) goto loc_827549EC;
44911: 	// li r4,2815
44912: 	ctx.r4.s64 = 2815;
44913: 	// bl 0x82656568
44914: 	ctx.lr = 0x8275494C;
44915: 	sub_82656568(ctx, base);
44916: 	// stw r3,0(r31)
44917: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r3.u32);
44918: 	// li r4,2816
44919: 	ctx.r4.s64 = 2816;
44920: 	// lwz r3,24(r31)
44921: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44922: 	// bl 0x82656568
44923: 	ctx.lr = 0x8275495C;
44924: 	sub_82656568(ctx, base);
44925: 	// stw r3,4(r31)
44926: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r3.u32);
44927: 	// li r4,2827
44928: 	ctx.r4.s64 = 2827;
44929: 	// lwz r3,24(r31)
44930: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44931: 	// bl 0x82656568
44932: 	ctx.lr = 0x8275496C;
44933: 	sub_82656568(ctx, base);
44934: 	// stw r3,8(r31)
44935: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r3.u32);
44936: 	// li r4,2832
44937: 	ctx.r4.s64 = 2832;
44938: 	// lwz r3,24(r31)
44939: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44940: 	// bl 0x82656568
44941: 	ctx.lr = 0x8275497C;
44942: 	sub_82656568(ctx, base);
44943: 	// stw r3,12(r31)
44944: 	REX_STORE_U32(ctx.r31.u32 + 12, ctx.r3.u32);
44945: 	// li r4,773

=== DIRECT CALL sub_82656568 in sub_82754908 harmonyrecomp_recomp.49.cpp:44924 ===
44894: 	// stw r11,24(r3)
44895: 	REX_STORE_U32(ctx.r3.u32 + 24, ctx.r11.u32);
44896: 	// stw r11,0(r3)
44897: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
44898: 	// addi r3,r10,2496
44899: 	ctx.r3.s64 = ctx.r10.s64 + 2496;
44900: 	// stw r11,4(r31)
44901: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
44902: 	// bl 0x826565a8
44903: 	ctx.lr = 0x82754938;
44904: 	sub_826565A8(ctx, base);
44905: 	// stw r3,24(r31)
44906: 	REX_STORE_U32(ctx.r31.u32 + 24, ctx.r3.u32);
44907: 	// cmplwi r3,0
44908: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
44909: 	// beq 0x827549ec
44910: 	if (ctx.cr0.eq) goto loc_827549EC;
44911: 	// li r4,2815
44912: 	ctx.r4.s64 = 2815;
44913: 	// bl 0x82656568
44914: 	ctx.lr = 0x8275494C;
44915: 	sub_82656568(ctx, base);
44916: 	// stw r3,0(r31)
44917: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r3.u32);
44918: 	// li r4,2816
44919: 	ctx.r4.s64 = 2816;
44920: 	// lwz r3,24(r31)
44921: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44922: 	// bl 0x82656568
44923: 	ctx.lr = 0x8275495C;
44924: 	sub_82656568(ctx, base);
44925: 	// stw r3,4(r31)
44926: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r3.u32);
44927: 	// li r4,2827
44928: 	ctx.r4.s64 = 2827;
44929: 	// lwz r3,24(r31)
44930: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44931: 	// bl 0x82656568
44932: 	ctx.lr = 0x8275496C;
44933: 	sub_82656568(ctx, base);
44934: 	// stw r3,8(r31)
44935: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r3.u32);
44936: 	// li r4,2832
44937: 	ctx.r4.s64 = 2832;
44938: 	// lwz r3,24(r31)
44939: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44940: 	// bl 0x82656568
44941: 	ctx.lr = 0x8275497C;
44942: 	sub_82656568(ctx, base);
44943: 	// stw r3,12(r31)
44944: 	REX_STORE_U32(ctx.r31.u32 + 12, ctx.r3.u32);
44945: 	// li r4,773
44946: 	ctx.r4.s64 = 773;
44947: 	// lwz r3,24(r31)
44948: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44949: 	// bl 0x82656568
44950: 	ctx.lr = 0x8275498C;
44951: 	sub_82656568(ctx, base);
44952: 	// stw r3,16(r31)
44953: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r3.u32);
44954: 	// li r4,779

=== DIRECT CALL sub_82656568 in sub_82754908 harmonyrecomp_recomp.49.cpp:44933 ===
44903: 	ctx.lr = 0x82754938;
44904: 	sub_826565A8(ctx, base);
44905: 	// stw r3,24(r31)
44906: 	REX_STORE_U32(ctx.r31.u32 + 24, ctx.r3.u32);
44907: 	// cmplwi r3,0
44908: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
44909: 	// beq 0x827549ec
44910: 	if (ctx.cr0.eq) goto loc_827549EC;
44911: 	// li r4,2815
44912: 	ctx.r4.s64 = 2815;
44913: 	// bl 0x82656568
44914: 	ctx.lr = 0x8275494C;
44915: 	sub_82656568(ctx, base);
44916: 	// stw r3,0(r31)
44917: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r3.u32);
44918: 	// li r4,2816
44919: 	ctx.r4.s64 = 2816;
44920: 	// lwz r3,24(r31)
44921: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44922: 	// bl 0x82656568
44923: 	ctx.lr = 0x8275495C;
44924: 	sub_82656568(ctx, base);
44925: 	// stw r3,4(r31)
44926: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r3.u32);
44927: 	// li r4,2827
44928: 	ctx.r4.s64 = 2827;
44929: 	// lwz r3,24(r31)
44930: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44931: 	// bl 0x82656568
44932: 	ctx.lr = 0x8275496C;
44933: 	sub_82656568(ctx, base);
44934: 	// stw r3,8(r31)
44935: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r3.u32);
44936: 	// li r4,2832
44937: 	ctx.r4.s64 = 2832;
44938: 	// lwz r3,24(r31)
44939: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44940: 	// bl 0x82656568
44941: 	ctx.lr = 0x8275497C;
44942: 	sub_82656568(ctx, base);
44943: 	// stw r3,12(r31)
44944: 	REX_STORE_U32(ctx.r31.u32 + 12, ctx.r3.u32);
44945: 	// li r4,773
44946: 	ctx.r4.s64 = 773;
44947: 	// lwz r3,24(r31)
44948: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44949: 	// bl 0x82656568
44950: 	ctx.lr = 0x8275498C;
44951: 	sub_82656568(ctx, base);
44952: 	// stw r3,16(r31)
44953: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r3.u32);
44954: 	// li r4,779
44955: 	ctx.r4.s64 = 779;
44956: 	// lwz r3,24(r31)
44957: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44958: 	// bl 0x82656568
44959: 	ctx.lr = 0x8275499C;
44960: 	sub_82656568(ctx, base);
44961: 	// lwz r11,0(r31)
44962: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
44963: 	// stw r3,20(r31)

=== DIRECT CALL sub_82656568 in sub_82754908 harmonyrecomp_recomp.49.cpp:44942 ===
44912: 	ctx.r4.s64 = 2815;
44913: 	// bl 0x82656568
44914: 	ctx.lr = 0x8275494C;
44915: 	sub_82656568(ctx, base);
44916: 	// stw r3,0(r31)
44917: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r3.u32);
44918: 	// li r4,2816
44919: 	ctx.r4.s64 = 2816;
44920: 	// lwz r3,24(r31)
44921: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44922: 	// bl 0x82656568
44923: 	ctx.lr = 0x8275495C;
44924: 	sub_82656568(ctx, base);
44925: 	// stw r3,4(r31)
44926: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r3.u32);
44927: 	// li r4,2827
44928: 	ctx.r4.s64 = 2827;
44929: 	// lwz r3,24(r31)
44930: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44931: 	// bl 0x82656568
44932: 	ctx.lr = 0x8275496C;
44933: 	sub_82656568(ctx, base);
44934: 	// stw r3,8(r31)
44935: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r3.u32);
44936: 	// li r4,2832
44937: 	ctx.r4.s64 = 2832;
44938: 	// lwz r3,24(r31)
44939: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44940: 	// bl 0x82656568
44941: 	ctx.lr = 0x8275497C;
44942: 	sub_82656568(ctx, base);
44943: 	// stw r3,12(r31)
44944: 	REX_STORE_U32(ctx.r31.u32 + 12, ctx.r3.u32);
44945: 	// li r4,773
44946: 	ctx.r4.s64 = 773;
44947: 	// lwz r3,24(r31)
44948: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44949: 	// bl 0x82656568
44950: 	ctx.lr = 0x8275498C;
44951: 	sub_82656568(ctx, base);
44952: 	// stw r3,16(r31)
44953: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r3.u32);
44954: 	// li r4,779
44955: 	ctx.r4.s64 = 779;
44956: 	// lwz r3,24(r31)
44957: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44958: 	// bl 0x82656568
44959: 	ctx.lr = 0x8275499C;
44960: 	sub_82656568(ctx, base);
44961: 	// lwz r11,0(r31)
44962: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
44963: 	// stw r3,20(r31)
44964: 	REX_STORE_U32(ctx.r31.u32 + 20, ctx.r3.u32);
44965: 	// cmplwi cr6,r11,0
44966: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
44967: 	// beq cr6,0x827549e4
44968: 	if (ctx.cr6.eq) goto loc_827549E4;
44969: 	// lwz r11,4(r31)
44970: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
44971: 	// cmplwi cr6,r11,0
44972: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);

=== DIRECT CALL sub_82656568 in sub_82754908 harmonyrecomp_recomp.49.cpp:44951 ===
44921: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44922: 	// bl 0x82656568
44923: 	ctx.lr = 0x8275495C;
44924: 	sub_82656568(ctx, base);
44925: 	// stw r3,4(r31)
44926: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r3.u32);
44927: 	// li r4,2827
44928: 	ctx.r4.s64 = 2827;
44929: 	// lwz r3,24(r31)
44930: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44931: 	// bl 0x82656568
44932: 	ctx.lr = 0x8275496C;
44933: 	sub_82656568(ctx, base);
44934: 	// stw r3,8(r31)
44935: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r3.u32);
44936: 	// li r4,2832
44937: 	ctx.r4.s64 = 2832;
44938: 	// lwz r3,24(r31)
44939: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44940: 	// bl 0x82656568
44941: 	ctx.lr = 0x8275497C;
44942: 	sub_82656568(ctx, base);
44943: 	// stw r3,12(r31)
44944: 	REX_STORE_U32(ctx.r31.u32 + 12, ctx.r3.u32);
44945: 	// li r4,773
44946: 	ctx.r4.s64 = 773;
44947: 	// lwz r3,24(r31)
44948: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44949: 	// bl 0x82656568
44950: 	ctx.lr = 0x8275498C;
44951: 	sub_82656568(ctx, base);
44952: 	// stw r3,16(r31)
44953: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r3.u32);
44954: 	// li r4,779
44955: 	ctx.r4.s64 = 779;
44956: 	// lwz r3,24(r31)
44957: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44958: 	// bl 0x82656568
44959: 	ctx.lr = 0x8275499C;
44960: 	sub_82656568(ctx, base);
44961: 	// lwz r11,0(r31)
44962: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
44963: 	// stw r3,20(r31)
44964: 	REX_STORE_U32(ctx.r31.u32 + 20, ctx.r3.u32);
44965: 	// cmplwi cr6,r11,0
44966: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
44967: 	// beq cr6,0x827549e4
44968: 	if (ctx.cr6.eq) goto loc_827549E4;
44969: 	// lwz r11,4(r31)
44970: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
44971: 	// cmplwi cr6,r11,0
44972: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
44973: 	// beq cr6,0x827549e4
44974: 	if (ctx.cr6.eq) goto loc_827549E4;
44975: 	// lwz r11,8(r31)
44976: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
44977: 	// cmplwi cr6,r11,0
44978: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
44979: 	// beq cr6,0x827549e4
44980: 	if (ctx.cr6.eq) goto loc_827549E4;
44981: 	// lwz r11,12(r31)

=== DIRECT CALL sub_82656568 in sub_82754908 harmonyrecomp_recomp.49.cpp:44960 ===
44930: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44931: 	// bl 0x82656568
44932: 	ctx.lr = 0x8275496C;
44933: 	sub_82656568(ctx, base);
44934: 	// stw r3,8(r31)
44935: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r3.u32);
44936: 	// li r4,2832
44937: 	ctx.r4.s64 = 2832;
44938: 	// lwz r3,24(r31)
44939: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44940: 	// bl 0x82656568
44941: 	ctx.lr = 0x8275497C;
44942: 	sub_82656568(ctx, base);
44943: 	// stw r3,12(r31)
44944: 	REX_STORE_U32(ctx.r31.u32 + 12, ctx.r3.u32);
44945: 	// li r4,773
44946: 	ctx.r4.s64 = 773;
44947: 	// lwz r3,24(r31)
44948: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44949: 	// bl 0x82656568
44950: 	ctx.lr = 0x8275498C;
44951: 	sub_82656568(ctx, base);
44952: 	// stw r3,16(r31)
44953: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r3.u32);
44954: 	// li r4,779
44955: 	ctx.r4.s64 = 779;
44956: 	// lwz r3,24(r31)
44957: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
44958: 	// bl 0x82656568
44959: 	ctx.lr = 0x8275499C;
44960: 	sub_82656568(ctx, base);
44961: 	// lwz r11,0(r31)
44962: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
44963: 	// stw r3,20(r31)
44964: 	REX_STORE_U32(ctx.r31.u32 + 20, ctx.r3.u32);
44965: 	// cmplwi cr6,r11,0
44966: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
44967: 	// beq cr6,0x827549e4
44968: 	if (ctx.cr6.eq) goto loc_827549E4;
44969: 	// lwz r11,4(r31)
44970: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
44971: 	// cmplwi cr6,r11,0
44972: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
44973: 	// beq cr6,0x827549e4
44974: 	if (ctx.cr6.eq) goto loc_827549E4;
44975: 	// lwz r11,8(r31)
44976: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
44977: 	// cmplwi cr6,r11,0
44978: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
44979: 	// beq cr6,0x827549e4
44980: 	if (ctx.cr6.eq) goto loc_827549E4;
44981: 	// lwz r11,12(r31)
44982: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 12);
44983: 	// cmplwi cr6,r11,0
44984: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
44985: 	// beq cr6,0x827549e4
44986: 	if (ctx.cr6.eq) goto loc_827549E4;
44987: 	// lwz r11,16(r31)
44988: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 16);
44989: 	// cmplwi cr6,r11,0
44990: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);

=== SUMMARY ===
sub_824457B8: definitions=1; direct calls=1; contexts printed=1; cap=12
sub_82656568: definitions=1; direct calls=12; contexts printed=12; cap=12
Trace registers and branches manually. This report alone does not prove the vtable target or any speed formula.

`````
<!-- END TRANSCRIPT boot-object-factory-20261128-215519-559.txt -->

## boot-player-readers-20261128-215906-341.txt

- Original project path: `harmonyrecomp/research/boot-player-readers-20261128-215906-341.txt`
- SHA-256 of project-exported bytes: `b494f4a16449a4183afbd184c8dcf173deb906bcb8b182c3129075f0686ddb38`
- Export size: 117890 bytes

<!-- BEGIN TRANSCRIPT boot-player-readers-20261128-215906-341.txt -->
`````text
READ-ONLY PLAYER MODULE BOOT READER SEARCH
Writes only this new Research report; no game files, saves, mods, packages, archives or settings are modified.
Paths may reveal a Windows username. This is static heuristic evidence, not runtime verification.
Scope: explicitly named player directories directly under generated; numbered harmonyrecomp_recomp.N.cpp files only.
Searches PPC lfs, lfsu and lwz at +28 from r4 or a register previously copied from r4 via mr in the same function.
Aliases are not invalidated: register reuse, calls and branches can produce false positives. Indexed access, other instructions and interprocedural aliases can be missed.
A +28 read, even a float read, does not establish object type, vtable target, pointer identity, movement or speed formula. Earlier virtual calls might modify the buffer.
Generated root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated
Requested modules: dllalucard, dllaxearmor, dllcharlotte, dlljonathan, dllshanoa, dllsoma, dllsimon, dllfuma, dlljulius, dllrichter, dllmaria, dllyoko, dllnathan

=== MODULE dllalucard ===
Numbered files: 2; detected functions: 850; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:51042 sub_83023D58 entry=50980 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:63603 sub_83028F98 entry=63487 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:63819 sub_83028F98 entry=63487 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:63832 sub_83028F98 entry=63487 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:65928 sub_8302A068 entry=65877 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dllalucard/harmonyrecomp_recomp.0.cpp:51042 sub_83023D58 ---
51022: 	ctx.r10.s64 = 429064192;
51023: 	// ori r10,r10,1313
51024: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
51025: 	// cmplw cr6,r11,r10
51026: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
51027: 	// beq cr6,0x83023dc0
51028: 	if (ctx.cr6.eq) goto loc_83023DC0;
51029: 	// lis r10,6547
51030: 	ctx.r10.s64 = 429064192;
51031: 	// ori r10,r10,1314
51032: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
51033: 	// cmplw cr6,r11,r10
51034: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
51035: 	// bne cr6,0x83023dd4
51036: 	if (!ctx.cr6.eq) goto loc_83023DD4;
51037: loc_83023DC0:
51038: 	// lwz r11,24(r4)
51039: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
51040: 	// stw r11,0(r31)
51041: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
51042: 	// lwz r11,28(r4)
51043: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
51044: 	// lwz r11,4(r11)
51045: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
51046: 	// b 0x83023ddc
51047: 	goto loc_83023DDC;
51048: loc_83023DD4:
51049: 	// li r11,0
51050: 	ctx.r11.s64 = 0;
51051: 	// stw r11,0(r31)
51052: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
51053: loc_83023DDC:
51054: 	// stw r11,4(r31)
51055: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
51056: 	// bl 0x83024518
51057: 	ctx.lr = 0x83023DE4;
51058: 	sub_83024518(ctx, base);
51059: 	// lwz r11,148(r3)
51060: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
51061: 	// stw r11,8(r31)
51062: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
51063: 	// bl 0x83024518
51064: 	ctx.lr = 0x83023DF0;
51065: 	sub_83024518(ctx, base);
51066: 	// stw r31,148(r3)
51067: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dllalucard/harmonyrecomp_recomp.0.cpp:63603 sub_83028F98 ---
63583: 	// li r6,4
63584: 	ctx.r6.s64 = 4;
63585: 	// ori r5,r5,4096
63586: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
63587: 	// mr r4,r28
63588: 	ctx.r4.u64 = ctx.r28.u64;
63589: 	// addi r3,r1,80
63590: 	ctx.r3.s64 = ctx.r1.s64 + 80;
63591: 	// bl 0x83030094
63592: 	ctx.lr = 0x83029050;
63593: 	__imp__NtAllocateVirtualMemory(ctx, base);
63594: loc_83029050:
63595: 	// cmpwi cr6,r3,0
63596: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
63597: 	// blt cr6,0x83029000
63598: 	if (ctx.cr6.lt) goto loc_83029000;
63599: 	// lhz r11,0(r28)
63600: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
63601: 	// lwz r10,48(r30)
63602: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
63603: 	// lwz r9,28(r30)
63604: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
63605: 	// subf r11,r11,r10
63606: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
63607: 	// stw r11,48(r30)
63608: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
63609: 	// lwz r11,8(r31)
63610: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
63611: 	// cmplw cr6,r9,r11
63612: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
63613: 	// bne cr6,0x8302907c
63614: 	if (!ctx.cr6.eq) goto loc_8302907C;
63615: 	// stw r26,28(r30)
63616: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
63617: loc_8302907C:
63618: 	// lwz r11,64(r30)
63619: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
63620: 	// lwz r7,80(r1)
63621: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63622: 	// mr r3,r7
63623: 	ctx.r3.u64 = ctx.r7.u64;
63624: 	// lbz r10,5(r11)
63625: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
63626: 	// rlwinm. r10,r10,0,27,27
63627: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
63628: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dllalucard/harmonyrecomp_recomp.0.cpp:63819 sub_83028F98 ---
63799: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
63800: 	// rlwinm r10,r10,28,16,31
63801: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
63802: 	// sth r10,0(r3)
63803: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
63804: 	// lhz r11,0(r11)
63805: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
63806: 	// sth r11,2(r3)
63807: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
63808: 	// bne 0x830291ec
63809: 	if (!ctx.cr0.eq) goto loc_830291EC;
63810: 	// clrlwi r10,r10,16
63811: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
63812: 	// rotlwi r11,r10,4
63813: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
63814: 	// add r11,r11,r3
63815: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
63816: 	// sth r10,2(r11)
63817: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
63818: loc_830291EC:
63819: 	// lwz r11,28(r30)
63820: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
63821: 	// cmplwi cr6,r11,0
63822: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63823: 	// bne cr6,0x83029004
63824: 	if (!ctx.cr6.eq) goto loc_83029004;
63825: 	// lwz r11,0(r25)
63826: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
63827: 	// b 0x83029218
63828: 	goto loc_83029218;
63829: loc_83029200:
63830: 	// lwz r10,8(r11)
63831: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
63832: 	// lwz r9,28(r30)
63833: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
63834: 	// cmplw cr6,r10,r9
63835: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
63836: 	// blt cr6,0x83029214
63837: 	if (ctx.cr6.lt) goto loc_83029214;
63838: 	// stw r10,28(r30)
63839: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
63840: loc_83029214:
63841: 	// lwz r11,0(r11)
63842: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
63843: loc_83029218:
63844: 	// cmplwi cr6,r11,0

--- dllalucard/harmonyrecomp_recomp.0.cpp:63832 sub_83028F98 ---
63812: 	// rotlwi r11,r10,4
63813: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
63814: 	// add r11,r11,r3
63815: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
63816: 	// sth r10,2(r11)
63817: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
63818: loc_830291EC:
63819: 	// lwz r11,28(r30)
63820: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
63821: 	// cmplwi cr6,r11,0
63822: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63823: 	// bne cr6,0x83029004
63824: 	if (!ctx.cr6.eq) goto loc_83029004;
63825: 	// lwz r11,0(r25)
63826: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
63827: 	// b 0x83029218
63828: 	goto loc_83029218;
63829: loc_83029200:
63830: 	// lwz r10,8(r11)
63831: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
63832: 	// lwz r9,28(r30)
63833: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
63834: 	// cmplw cr6,r10,r9
63835: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
63836: 	// blt cr6,0x83029214
63837: 	if (ctx.cr6.lt) goto loc_83029214;
63838: 	// stw r10,28(r30)
63839: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
63840: loc_83029214:
63841: 	// lwz r11,0(r11)
63842: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
63843: loc_83029218:
63844: 	// cmplwi cr6,r11,0
63845: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63846: 	// bne cr6,0x83029200
63847: 	if (!ctx.cr6.eq) goto loc_83029200;
63848: 	// b 0x83029004
63849: 	goto loc_83029004;
63850: }
63851: 
63852: DEFINE_REX_FUNC(sub_83029228) {
63853: 	REX_FUNC_PROLOGUE();
63854: 	uint32_t ea{};
63855: 	// mflr r12
63856: 	ctx.r12.u64 = ctx.lr;
63857: 	// stw r12,-8(r1)

--- dllalucard/harmonyrecomp_recomp.0.cpp:65928 sub_8302A068 ---
65908: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
65909: loc_8302A09C:
65910: 	// addi r10,r30,24
65911: 	ctx.r10.s64 = ctx.r30.s64 + 24;
65912: 	// rlwinm r10,r10,2,0,29
65913: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
65914: 	// lwzx r4,r10,r31
65915: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
65916: 	// cmplwi cr6,r4,0
65917: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
65918: 	// stw r4,84(r1)
65919: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
65920: 	// beq cr6,0x8302a120
65921: 	if (ctx.cr6.eq) goto loc_8302A120;
65922: 	// lwz r11,48(r4)
65923: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
65924: 	// cmplw cr6,r29,r11
65925: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
65926: 	// bgt cr6,0x8302a130
65927: 	if (ctx.cr6.gt) goto loc_8302A130;
65928: 	// lwz r11,28(r4)
65929: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
65930: 	// lwz r10,88(r1)
65931: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
65932: 	// cmplw cr6,r10,r11
65933: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
65934: 	// bgt cr6,0x8302a130
65935: 	if (ctx.cr6.gt) goto loc_8302A130;
65936: 	// li r6,0
65937: 	ctx.r6.s64 = 0;
65938: 	// addi r5,r1,88
65939: 	ctx.r5.s64 = ctx.r1.s64 + 88;
65940: 	// mr r3,r31
65941: 	ctx.r3.u64 = ctx.r31.u64;
65942: 	// bl 0x83028f98
65943: 	ctx.lr = 0x8302A0E0;
65944: 	sub_83028F98(ctx, base);
65945: 	// mr. r4,r3
65946: 	ctx.r4.u64 = ctx.r3.u64;
65947: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
65948: 	// beq 0x8302a130
65949: 	if (ctx.cr0.eq) goto loc_8302A130;
65950: 	// lwz r11,88(r1)
65951: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
65952: 	// li r6,0
65953: 	ctx.r6.s64 = 0;

=== MODULE dllaxearmor ===
Numbered files: 1; detected functions: 784; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:40555 sub_8352F8E8 entry=40493 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:53122 sub_83534B28 entry=53006 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:53338 sub_83534B28 entry=53006 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:53351 sub_83534B28 entry=53006 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:55447 sub_83535BF8 entry=55396 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dllaxearmor/harmonyrecomp_recomp.0.cpp:40555 sub_8352F8E8 ---
40535: 	ctx.r10.s64 = 429064192;
40536: 	// ori r10,r10,1313
40537: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
40538: 	// cmplw cr6,r11,r10
40539: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
40540: 	// beq cr6,0x8352f950
40541: 	if (ctx.cr6.eq) goto loc_8352F950;
40542: 	// lis r10,6547
40543: 	ctx.r10.s64 = 429064192;
40544: 	// ori r10,r10,1314
40545: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
40546: 	// cmplw cr6,r11,r10
40547: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
40548: 	// bne cr6,0x8352f964
40549: 	if (!ctx.cr6.eq) goto loc_8352F964;
40550: loc_8352F950:
40551: 	// lwz r11,24(r4)
40552: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
40553: 	// stw r11,0(r31)
40554: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
40555: 	// lwz r11,28(r4)
40556: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
40557: 	// lwz r11,4(r11)
40558: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
40559: 	// b 0x8352f96c
40560: 	goto loc_8352F96C;
40561: loc_8352F964:
40562: 	// li r11,0
40563: 	ctx.r11.s64 = 0;
40564: 	// stw r11,0(r31)
40565: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
40566: loc_8352F96C:
40567: 	// stw r11,4(r31)
40568: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
40569: 	// bl 0x835300a8
40570: 	ctx.lr = 0x8352F974;
40571: 	sub_835300A8(ctx, base);
40572: 	// lwz r11,148(r3)
40573: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
40574: 	// stw r11,8(r31)
40575: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
40576: 	// bl 0x835300a8
40577: 	ctx.lr = 0x8352F980;
40578: 	sub_835300A8(ctx, base);
40579: 	// stw r31,148(r3)
40580: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dllaxearmor/harmonyrecomp_recomp.0.cpp:53122 sub_83534B28 ---
53102: 	// li r6,4
53103: 	ctx.r6.s64 = 4;
53104: 	// ori r5,r5,4096
53105: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
53106: 	// mr r4,r28
53107: 	ctx.r4.u64 = ctx.r28.u64;
53108: 	// addi r3,r1,80
53109: 	ctx.r3.s64 = ctx.r1.s64 + 80;
53110: 	// bl 0x8353bc24
53111: 	ctx.lr = 0x83534BE0;
53112: 	__imp__NtAllocateVirtualMemory(ctx, base);
53113: loc_83534BE0:
53114: 	// cmpwi cr6,r3,0
53115: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
53116: 	// blt cr6,0x83534b90
53117: 	if (ctx.cr6.lt) goto loc_83534B90;
53118: 	// lhz r11,0(r28)
53119: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
53120: 	// lwz r10,48(r30)
53121: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
53122: 	// lwz r9,28(r30)
53123: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53124: 	// subf r11,r11,r10
53125: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
53126: 	// stw r11,48(r30)
53127: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
53128: 	// lwz r11,8(r31)
53129: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
53130: 	// cmplw cr6,r9,r11
53131: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
53132: 	// bne cr6,0x83534c0c
53133: 	if (!ctx.cr6.eq) goto loc_83534C0C;
53134: 	// stw r26,28(r30)
53135: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
53136: loc_83534C0C:
53137: 	// lwz r11,64(r30)
53138: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
53139: 	// lwz r7,80(r1)
53140: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
53141: 	// mr r3,r7
53142: 	ctx.r3.u64 = ctx.r7.u64;
53143: 	// lbz r10,5(r11)
53144: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
53145: 	// rlwinm. r10,r10,0,27,27
53146: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
53147: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dllaxearmor/harmonyrecomp_recomp.0.cpp:53338 sub_83534B28 ---
53318: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
53319: 	// rlwinm r10,r10,28,16,31
53320: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
53321: 	// sth r10,0(r3)
53322: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
53323: 	// lhz r11,0(r11)
53324: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
53325: 	// sth r11,2(r3)
53326: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
53327: 	// bne 0x83534d7c
53328: 	if (!ctx.cr0.eq) goto loc_83534D7C;
53329: 	// clrlwi r10,r10,16
53330: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
53331: 	// rotlwi r11,r10,4
53332: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
53333: 	// add r11,r11,r3
53334: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
53335: 	// sth r10,2(r11)
53336: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
53337: loc_83534D7C:
53338: 	// lwz r11,28(r30)
53339: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53340: 	// cmplwi cr6,r11,0
53341: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53342: 	// bne cr6,0x83534b94
53343: 	if (!ctx.cr6.eq) goto loc_83534B94;
53344: 	// lwz r11,0(r25)
53345: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
53346: 	// b 0x83534da8
53347: 	goto loc_83534DA8;
53348: loc_83534D90:
53349: 	// lwz r10,8(r11)
53350: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53351: 	// lwz r9,28(r30)
53352: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53353: 	// cmplw cr6,r10,r9
53354: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
53355: 	// blt cr6,0x83534da4
53356: 	if (ctx.cr6.lt) goto loc_83534DA4;
53357: 	// stw r10,28(r30)
53358: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
53359: loc_83534DA4:
53360: 	// lwz r11,0(r11)
53361: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53362: loc_83534DA8:
53363: 	// cmplwi cr6,r11,0

--- dllaxearmor/harmonyrecomp_recomp.0.cpp:53351 sub_83534B28 ---
53331: 	// rotlwi r11,r10,4
53332: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
53333: 	// add r11,r11,r3
53334: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
53335: 	// sth r10,2(r11)
53336: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
53337: loc_83534D7C:
53338: 	// lwz r11,28(r30)
53339: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53340: 	// cmplwi cr6,r11,0
53341: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53342: 	// bne cr6,0x83534b94
53343: 	if (!ctx.cr6.eq) goto loc_83534B94;
53344: 	// lwz r11,0(r25)
53345: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
53346: 	// b 0x83534da8
53347: 	goto loc_83534DA8;
53348: loc_83534D90:
53349: 	// lwz r10,8(r11)
53350: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53351: 	// lwz r9,28(r30)
53352: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53353: 	// cmplw cr6,r10,r9
53354: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
53355: 	// blt cr6,0x83534da4
53356: 	if (ctx.cr6.lt) goto loc_83534DA4;
53357: 	// stw r10,28(r30)
53358: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
53359: loc_83534DA4:
53360: 	// lwz r11,0(r11)
53361: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53362: loc_83534DA8:
53363: 	// cmplwi cr6,r11,0
53364: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53365: 	// bne cr6,0x83534d90
53366: 	if (!ctx.cr6.eq) goto loc_83534D90;
53367: 	// b 0x83534b94
53368: 	goto loc_83534B94;
53369: }
53370: 
53371: DEFINE_REX_FUNC(sub_83534DB8) {
53372: 	REX_FUNC_PROLOGUE();
53373: 	uint32_t ea{};
53374: 	// mflr r12
53375: 	ctx.r12.u64 = ctx.lr;
53376: 	// stw r12,-8(r1)

--- dllaxearmor/harmonyrecomp_recomp.0.cpp:55447 sub_83535BF8 ---
55427: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
55428: loc_83535C2C:
55429: 	// addi r10,r30,24
55430: 	ctx.r10.s64 = ctx.r30.s64 + 24;
55431: 	// rlwinm r10,r10,2,0,29
55432: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
55433: 	// lwzx r4,r10,r31
55434: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
55435: 	// cmplwi cr6,r4,0
55436: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
55437: 	// stw r4,84(r1)
55438: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
55439: 	// beq cr6,0x83535cb0
55440: 	if (ctx.cr6.eq) goto loc_83535CB0;
55441: 	// lwz r11,48(r4)
55442: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
55443: 	// cmplw cr6,r29,r11
55444: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
55445: 	// bgt cr6,0x83535cc0
55446: 	if (ctx.cr6.gt) goto loc_83535CC0;
55447: 	// lwz r11,28(r4)
55448: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
55449: 	// lwz r10,88(r1)
55450: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
55451: 	// cmplw cr6,r10,r11
55452: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
55453: 	// bgt cr6,0x83535cc0
55454: 	if (ctx.cr6.gt) goto loc_83535CC0;
55455: 	// li r6,0
55456: 	ctx.r6.s64 = 0;
55457: 	// addi r5,r1,88
55458: 	ctx.r5.s64 = ctx.r1.s64 + 88;
55459: 	// mr r3,r31
55460: 	ctx.r3.u64 = ctx.r31.u64;
55461: 	// bl 0x83534b28
55462: 	ctx.lr = 0x83535C70;
55463: 	sub_83534B28(ctx, base);
55464: 	// mr. r4,r3
55465: 	ctx.r4.u64 = ctx.r3.u64;
55466: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
55467: 	// beq 0x83535cc0
55468: 	if (ctx.cr0.eq) goto loc_83535CC0;
55469: 	// lwz r11,88(r1)
55470: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
55471: 	// li r6,0
55472: 	ctx.r6.s64 = 0;

=== MODULE dllcharlotte ===
Numbered files: 1; detected functions: 826; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:43380 sub_831D0AE8 entry=43318 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:55941 sub_831D5D28 entry=55825 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:56157 sub_831D5D28 entry=55825 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:56170 sub_831D5D28 entry=55825 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:58266 sub_831D6DF8 entry=58215 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dllcharlotte/harmonyrecomp_recomp.0.cpp:43380 sub_831D0AE8 ---
43360: 	ctx.r10.s64 = 429064192;
43361: 	// ori r10,r10,1313
43362: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
43363: 	// cmplw cr6,r11,r10
43364: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
43365: 	// beq cr6,0x831d0b50
43366: 	if (ctx.cr6.eq) goto loc_831D0B50;
43367: 	// lis r10,6547
43368: 	ctx.r10.s64 = 429064192;
43369: 	// ori r10,r10,1314
43370: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
43371: 	// cmplw cr6,r11,r10
43372: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
43373: 	// bne cr6,0x831d0b64
43374: 	if (!ctx.cr6.eq) goto loc_831D0B64;
43375: loc_831D0B50:
43376: 	// lwz r11,24(r4)
43377: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
43378: 	// stw r11,0(r31)
43379: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
43380: 	// lwz r11,28(r4)
43381: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
43382: 	// lwz r11,4(r11)
43383: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
43384: 	// b 0x831d0b6c
43385: 	goto loc_831D0B6C;
43386: loc_831D0B64:
43387: 	// li r11,0
43388: 	ctx.r11.s64 = 0;
43389: 	// stw r11,0(r31)
43390: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
43391: loc_831D0B6C:
43392: 	// stw r11,4(r31)
43393: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
43394: 	// bl 0x831d12a8
43395: 	ctx.lr = 0x831D0B74;
43396: 	sub_831D12A8(ctx, base);
43397: 	// lwz r11,148(r3)
43398: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
43399: 	// stw r11,8(r31)
43400: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
43401: 	// bl 0x831d12a8
43402: 	ctx.lr = 0x831D0B80;
43403: 	sub_831D12A8(ctx, base);
43404: 	// stw r31,148(r3)
43405: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dllcharlotte/harmonyrecomp_recomp.0.cpp:55941 sub_831D5D28 ---
55921: 	// li r6,4
55922: 	ctx.r6.s64 = 4;
55923: 	// ori r5,r5,4096
55924: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
55925: 	// mr r4,r28
55926: 	ctx.r4.u64 = ctx.r28.u64;
55927: 	// addi r3,r1,80
55928: 	ctx.r3.s64 = ctx.r1.s64 + 80;
55929: 	// bl 0x831dce24
55930: 	ctx.lr = 0x831D5DE0;
55931: 	__imp__NtAllocateVirtualMemory(ctx, base);
55932: loc_831D5DE0:
55933: 	// cmpwi cr6,r3,0
55934: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
55935: 	// blt cr6,0x831d5d90
55936: 	if (ctx.cr6.lt) goto loc_831D5D90;
55937: 	// lhz r11,0(r28)
55938: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
55939: 	// lwz r10,48(r30)
55940: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
55941: 	// lwz r9,28(r30)
55942: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
55943: 	// subf r11,r11,r10
55944: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
55945: 	// stw r11,48(r30)
55946: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
55947: 	// lwz r11,8(r31)
55948: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
55949: 	// cmplw cr6,r9,r11
55950: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
55951: 	// bne cr6,0x831d5e0c
55952: 	if (!ctx.cr6.eq) goto loc_831D5E0C;
55953: 	// stw r26,28(r30)
55954: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
55955: loc_831D5E0C:
55956: 	// lwz r11,64(r30)
55957: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
55958: 	// lwz r7,80(r1)
55959: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
55960: 	// mr r3,r7
55961: 	ctx.r3.u64 = ctx.r7.u64;
55962: 	// lbz r10,5(r11)
55963: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
55964: 	// rlwinm. r10,r10,0,27,27
55965: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
55966: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dllcharlotte/harmonyrecomp_recomp.0.cpp:56157 sub_831D5D28 ---
56137: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
56138: 	// rlwinm r10,r10,28,16,31
56139: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
56140: 	// sth r10,0(r3)
56141: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
56142: 	// lhz r11,0(r11)
56143: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
56144: 	// sth r11,2(r3)
56145: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
56146: 	// bne 0x831d5f7c
56147: 	if (!ctx.cr0.eq) goto loc_831D5F7C;
56148: 	// clrlwi r10,r10,16
56149: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
56150: 	// rotlwi r11,r10,4
56151: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
56152: 	// add r11,r11,r3
56153: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
56154: 	// sth r10,2(r11)
56155: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
56156: loc_831D5F7C:
56157: 	// lwz r11,28(r30)
56158: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
56159: 	// cmplwi cr6,r11,0
56160: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56161: 	// bne cr6,0x831d5d94
56162: 	if (!ctx.cr6.eq) goto loc_831D5D94;
56163: 	// lwz r11,0(r25)
56164: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
56165: 	// b 0x831d5fa8
56166: 	goto loc_831D5FA8;
56167: loc_831D5F90:
56168: 	// lwz r10,8(r11)
56169: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
56170: 	// lwz r9,28(r30)
56171: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
56172: 	// cmplw cr6,r10,r9
56173: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
56174: 	// blt cr6,0x831d5fa4
56175: 	if (ctx.cr6.lt) goto loc_831D5FA4;
56176: 	// stw r10,28(r30)
56177: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
56178: loc_831D5FA4:
56179: 	// lwz r11,0(r11)
56180: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
56181: loc_831D5FA8:
56182: 	// cmplwi cr6,r11,0

--- dllcharlotte/harmonyrecomp_recomp.0.cpp:56170 sub_831D5D28 ---
56150: 	// rotlwi r11,r10,4
56151: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
56152: 	// add r11,r11,r3
56153: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
56154: 	// sth r10,2(r11)
56155: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
56156: loc_831D5F7C:
56157: 	// lwz r11,28(r30)
56158: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
56159: 	// cmplwi cr6,r11,0
56160: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56161: 	// bne cr6,0x831d5d94
56162: 	if (!ctx.cr6.eq) goto loc_831D5D94;
56163: 	// lwz r11,0(r25)
56164: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
56165: 	// b 0x831d5fa8
56166: 	goto loc_831D5FA8;
56167: loc_831D5F90:
56168: 	// lwz r10,8(r11)
56169: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
56170: 	// lwz r9,28(r30)
56171: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
56172: 	// cmplw cr6,r10,r9
56173: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
56174: 	// blt cr6,0x831d5fa4
56175: 	if (ctx.cr6.lt) goto loc_831D5FA4;
56176: 	// stw r10,28(r30)
56177: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
56178: loc_831D5FA4:
56179: 	// lwz r11,0(r11)
56180: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
56181: loc_831D5FA8:
56182: 	// cmplwi cr6,r11,0
56183: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56184: 	// bne cr6,0x831d5f90
56185: 	if (!ctx.cr6.eq) goto loc_831D5F90;
56186: 	// b 0x831d5d94
56187: 	goto loc_831D5D94;
56188: }
56189: 
56190: DEFINE_REX_FUNC(sub_831D5FB8) {
56191: 	REX_FUNC_PROLOGUE();
56192: 	uint32_t ea{};
56193: 	// mflr r12
56194: 	ctx.r12.u64 = ctx.lr;
56195: 	// stw r12,-8(r1)

--- dllcharlotte/harmonyrecomp_recomp.0.cpp:58266 sub_831D6DF8 ---
58246: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
58247: loc_831D6E2C:
58248: 	// addi r10,r30,24
58249: 	ctx.r10.s64 = ctx.r30.s64 + 24;
58250: 	// rlwinm r10,r10,2,0,29
58251: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
58252: 	// lwzx r4,r10,r31
58253: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
58254: 	// cmplwi cr6,r4,0
58255: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
58256: 	// stw r4,84(r1)
58257: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
58258: 	// beq cr6,0x831d6eb0
58259: 	if (ctx.cr6.eq) goto loc_831D6EB0;
58260: 	// lwz r11,48(r4)
58261: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
58262: 	// cmplw cr6,r29,r11
58263: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
58264: 	// bgt cr6,0x831d6ec0
58265: 	if (ctx.cr6.gt) goto loc_831D6EC0;
58266: 	// lwz r11,28(r4)
58267: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
58268: 	// lwz r10,88(r1)
58269: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
58270: 	// cmplw cr6,r10,r11
58271: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
58272: 	// bgt cr6,0x831d6ec0
58273: 	if (ctx.cr6.gt) goto loc_831D6EC0;
58274: 	// li r6,0
58275: 	ctx.r6.s64 = 0;
58276: 	// addi r5,r1,88
58277: 	ctx.r5.s64 = ctx.r1.s64 + 88;
58278: 	// mr r3,r31
58279: 	ctx.r3.u64 = ctx.r31.u64;
58280: 	// bl 0x831d5d28
58281: 	ctx.lr = 0x831D6E70;
58282: 	sub_831D5D28(ctx, base);
58283: 	// mr. r4,r3
58284: 	ctx.r4.u64 = ctx.r3.u64;
58285: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
58286: 	// beq 0x831d6ec0
58287: 	if (ctx.cr0.eq) goto loc_831D6EC0;
58288: 	// lwz r11,88(r1)
58289: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
58290: 	// li r6,0
58291: 	ctx.r6.s64 = 0;

=== MODULE dlljonathan ===
Numbered files: 1; detected functions: 828; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:45961 sub_83141BD8 entry=45899 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:58528 sub_83146E18 entry=58412 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:58744 sub_83146E18 entry=58412 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:58757 sub_83146E18 entry=58412 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:60853 sub_83147EE8 entry=60802 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dlljonathan/harmonyrecomp_recomp.0.cpp:45961 sub_83141BD8 ---
45941: 	ctx.r10.s64 = 429064192;
45942: 	// ori r10,r10,1313
45943: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
45944: 	// cmplw cr6,r11,r10
45945: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
45946: 	// beq cr6,0x83141c40
45947: 	if (ctx.cr6.eq) goto loc_83141C40;
45948: 	// lis r10,6547
45949: 	ctx.r10.s64 = 429064192;
45950: 	// ori r10,r10,1314
45951: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
45952: 	// cmplw cr6,r11,r10
45953: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
45954: 	// bne cr6,0x83141c54
45955: 	if (!ctx.cr6.eq) goto loc_83141C54;
45956: loc_83141C40:
45957: 	// lwz r11,24(r4)
45958: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
45959: 	// stw r11,0(r31)
45960: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
45961: 	// lwz r11,28(r4)
45962: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
45963: 	// lwz r11,4(r11)
45964: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
45965: 	// b 0x83141c5c
45966: 	goto loc_83141C5C;
45967: loc_83141C54:
45968: 	// li r11,0
45969: 	ctx.r11.s64 = 0;
45970: 	// stw r11,0(r31)
45971: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
45972: loc_83141C5C:
45973: 	// stw r11,4(r31)
45974: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
45975: 	// bl 0x83142398
45976: 	ctx.lr = 0x83141C64;
45977: 	sub_83142398(ctx, base);
45978: 	// lwz r11,148(r3)
45979: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
45980: 	// stw r11,8(r31)
45981: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
45982: 	// bl 0x83142398
45983: 	ctx.lr = 0x83141C70;
45984: 	sub_83142398(ctx, base);
45985: 	// stw r31,148(r3)
45986: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dlljonathan/harmonyrecomp_recomp.0.cpp:58528 sub_83146E18 ---
58508: 	// li r6,4
58509: 	ctx.r6.s64 = 4;
58510: 	// ori r5,r5,4096
58511: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
58512: 	// mr r4,r28
58513: 	ctx.r4.u64 = ctx.r28.u64;
58514: 	// addi r3,r1,80
58515: 	ctx.r3.s64 = ctx.r1.s64 + 80;
58516: 	// bl 0x8314df14
58517: 	ctx.lr = 0x83146ED0;
58518: 	__imp__NtAllocateVirtualMemory(ctx, base);
58519: loc_83146ED0:
58520: 	// cmpwi cr6,r3,0
58521: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
58522: 	// blt cr6,0x83146e80
58523: 	if (ctx.cr6.lt) goto loc_83146E80;
58524: 	// lhz r11,0(r28)
58525: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
58526: 	// lwz r10,48(r30)
58527: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
58528: 	// lwz r9,28(r30)
58529: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
58530: 	// subf r11,r11,r10
58531: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
58532: 	// stw r11,48(r30)
58533: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
58534: 	// lwz r11,8(r31)
58535: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
58536: 	// cmplw cr6,r9,r11
58537: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
58538: 	// bne cr6,0x83146efc
58539: 	if (!ctx.cr6.eq) goto loc_83146EFC;
58540: 	// stw r26,28(r30)
58541: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
58542: loc_83146EFC:
58543: 	// lwz r11,64(r30)
58544: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
58545: 	// lwz r7,80(r1)
58546: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
58547: 	// mr r3,r7
58548: 	ctx.r3.u64 = ctx.r7.u64;
58549: 	// lbz r10,5(r11)
58550: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
58551: 	// rlwinm. r10,r10,0,27,27
58552: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
58553: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dlljonathan/harmonyrecomp_recomp.0.cpp:58744 sub_83146E18 ---
58724: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
58725: 	// rlwinm r10,r10,28,16,31
58726: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
58727: 	// sth r10,0(r3)
58728: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
58729: 	// lhz r11,0(r11)
58730: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
58731: 	// sth r11,2(r3)
58732: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
58733: 	// bne 0x8314706c
58734: 	if (!ctx.cr0.eq) goto loc_8314706C;
58735: 	// clrlwi r10,r10,16
58736: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
58737: 	// rotlwi r11,r10,4
58738: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
58739: 	// add r11,r11,r3
58740: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
58741: 	// sth r10,2(r11)
58742: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
58743: loc_8314706C:
58744: 	// lwz r11,28(r30)
58745: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
58746: 	// cmplwi cr6,r11,0
58747: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
58748: 	// bne cr6,0x83146e84
58749: 	if (!ctx.cr6.eq) goto loc_83146E84;
58750: 	// lwz r11,0(r25)
58751: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
58752: 	// b 0x83147098
58753: 	goto loc_83147098;
58754: loc_83147080:
58755: 	// lwz r10,8(r11)
58756: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
58757: 	// lwz r9,28(r30)
58758: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
58759: 	// cmplw cr6,r10,r9
58760: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
58761: 	// blt cr6,0x83147094
58762: 	if (ctx.cr6.lt) goto loc_83147094;
58763: 	// stw r10,28(r30)
58764: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
58765: loc_83147094:
58766: 	// lwz r11,0(r11)
58767: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
58768: loc_83147098:
58769: 	// cmplwi cr6,r11,0

--- dlljonathan/harmonyrecomp_recomp.0.cpp:58757 sub_83146E18 ---
58737: 	// rotlwi r11,r10,4
58738: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
58739: 	// add r11,r11,r3
58740: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
58741: 	// sth r10,2(r11)
58742: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
58743: loc_8314706C:
58744: 	// lwz r11,28(r30)
58745: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
58746: 	// cmplwi cr6,r11,0
58747: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
58748: 	// bne cr6,0x83146e84
58749: 	if (!ctx.cr6.eq) goto loc_83146E84;
58750: 	// lwz r11,0(r25)
58751: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
58752: 	// b 0x83147098
58753: 	goto loc_83147098;
58754: loc_83147080:
58755: 	// lwz r10,8(r11)
58756: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
58757: 	// lwz r9,28(r30)
58758: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
58759: 	// cmplw cr6,r10,r9
58760: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
58761: 	// blt cr6,0x83147094
58762: 	if (ctx.cr6.lt) goto loc_83147094;
58763: 	// stw r10,28(r30)
58764: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
58765: loc_83147094:
58766: 	// lwz r11,0(r11)
58767: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
58768: loc_83147098:
58769: 	// cmplwi cr6,r11,0
58770: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
58771: 	// bne cr6,0x83147080
58772: 	if (!ctx.cr6.eq) goto loc_83147080;
58773: 	// b 0x83146e84
58774: 	goto loc_83146E84;
58775: }
58776: 
58777: DEFINE_REX_FUNC(sub_831470A8) {
58778: 	REX_FUNC_PROLOGUE();
58779: 	uint32_t ea{};
58780: 	// mflr r12
58781: 	ctx.r12.u64 = ctx.lr;
58782: 	// stw r12,-8(r1)

--- dlljonathan/harmonyrecomp_recomp.0.cpp:60853 sub_83147EE8 ---
60833: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
60834: loc_83147F1C:
60835: 	// addi r10,r30,24
60836: 	ctx.r10.s64 = ctx.r30.s64 + 24;
60837: 	// rlwinm r10,r10,2,0,29
60838: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
60839: 	// lwzx r4,r10,r31
60840: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
60841: 	// cmplwi cr6,r4,0
60842: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
60843: 	// stw r4,84(r1)
60844: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
60845: 	// beq cr6,0x83147fa0
60846: 	if (ctx.cr6.eq) goto loc_83147FA0;
60847: 	// lwz r11,48(r4)
60848: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
60849: 	// cmplw cr6,r29,r11
60850: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
60851: 	// bgt cr6,0x83147fb0
60852: 	if (ctx.cr6.gt) goto loc_83147FB0;
60853: 	// lwz r11,28(r4)
60854: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
60855: 	// lwz r10,88(r1)
60856: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
60857: 	// cmplw cr6,r10,r11
60858: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
60859: 	// bgt cr6,0x83147fb0
60860: 	if (ctx.cr6.gt) goto loc_83147FB0;
60861: 	// li r6,0
60862: 	ctx.r6.s64 = 0;
60863: 	// addi r5,r1,88
60864: 	ctx.r5.s64 = ctx.r1.s64 + 88;
60865: 	// mr r3,r31
60866: 	ctx.r3.u64 = ctx.r31.u64;
60867: 	// bl 0x83146e18
60868: 	ctx.lr = 0x83147F60;
60869: 	sub_83146E18(ctx, base);
60870: 	// mr. r4,r3
60871: 	ctx.r4.u64 = ctx.r3.u64;
60872: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
60873: 	// beq 0x83147fb0
60874: 	if (ctx.cr0.eq) goto loc_83147FB0;
60875: 	// lwz r11,88(r1)
60876: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
60877: 	// li r6,0
60878: 	ctx.r6.s64 = 0;

=== MODULE dllshanoa ===
Numbered files: 1; detected functions: 860; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:45761 sub_83261B38 entry=45699 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:66759 sub_8326A6F0 entry=66643 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:66975 sub_8326A6F0 entry=66643 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:66988 sub_8326A6F0 entry=66643 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:69084 sub_8326B7C0 entry=69033 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dllshanoa/harmonyrecomp_recomp.0.cpp:45761 sub_83261B38 ---
45741: 	ctx.r10.s64 = 429064192;
45742: 	// ori r10,r10,1313
45743: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
45744: 	// cmplw cr6,r11,r10
45745: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
45746: 	// beq cr6,0x83261ba0
45747: 	if (ctx.cr6.eq) goto loc_83261BA0;
45748: 	// lis r10,6547
45749: 	ctx.r10.s64 = 429064192;
45750: 	// ori r10,r10,1314
45751: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
45752: 	// cmplw cr6,r11,r10
45753: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
45754: 	// bne cr6,0x83261bb4
45755: 	if (!ctx.cr6.eq) goto loc_83261BB4;
45756: loc_83261BA0:
45757: 	// lwz r11,24(r4)
45758: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
45759: 	// stw r11,0(r31)
45760: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
45761: 	// lwz r11,28(r4)
45762: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
45763: 	// lwz r11,4(r11)
45764: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
45765: 	// b 0x83261bbc
45766: 	goto loc_83261BBC;
45767: loc_83261BB4:
45768: 	// li r11,0
45769: 	ctx.r11.s64 = 0;
45770: 	// stw r11,0(r31)
45771: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
45772: loc_83261BBC:
45773: 	// stw r11,4(r31)
45774: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
45775: 	// bl 0x832622f8
45776: 	ctx.lr = 0x83261BC4;
45777: 	sub_832622F8(ctx, base);
45778: 	// lwz r11,148(r3)
45779: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
45780: 	// stw r11,8(r31)
45781: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
45782: 	// bl 0x832622f8
45783: 	ctx.lr = 0x83261BD0;
45784: 	sub_832622F8(ctx, base);
45785: 	// stw r31,148(r3)
45786: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dllshanoa/harmonyrecomp_recomp.0.cpp:66759 sub_8326A6F0 ---
66739: 	// li r6,4
66740: 	ctx.r6.s64 = 4;
66741: 	// ori r5,r5,4096
66742: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
66743: 	// mr r4,r28
66744: 	ctx.r4.u64 = ctx.r28.u64;
66745: 	// addi r3,r1,80
66746: 	ctx.r3.s64 = ctx.r1.s64 + 80;
66747: 	// bl 0x8326df14
66748: 	ctx.lr = 0x8326A7A8;
66749: 	__imp__NtAllocateVirtualMemory(ctx, base);
66750: loc_8326A7A8:
66751: 	// cmpwi cr6,r3,0
66752: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
66753: 	// blt cr6,0x8326a758
66754: 	if (ctx.cr6.lt) goto loc_8326A758;
66755: 	// lhz r11,0(r28)
66756: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
66757: 	// lwz r10,48(r30)
66758: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
66759: 	// lwz r9,28(r30)
66760: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
66761: 	// subf r11,r11,r10
66762: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
66763: 	// stw r11,48(r30)
66764: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
66765: 	// lwz r11,8(r31)
66766: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
66767: 	// cmplw cr6,r9,r11
66768: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
66769: 	// bne cr6,0x8326a7d4
66770: 	if (!ctx.cr6.eq) goto loc_8326A7D4;
66771: 	// stw r26,28(r30)
66772: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
66773: loc_8326A7D4:
66774: 	// lwz r11,64(r30)
66775: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
66776: 	// lwz r7,80(r1)
66777: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
66778: 	// mr r3,r7
66779: 	ctx.r3.u64 = ctx.r7.u64;
66780: 	// lbz r10,5(r11)
66781: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
66782: 	// rlwinm. r10,r10,0,27,27
66783: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
66784: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dllshanoa/harmonyrecomp_recomp.0.cpp:66975 sub_8326A6F0 ---
66955: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
66956: 	// rlwinm r10,r10,28,16,31
66957: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
66958: 	// sth r10,0(r3)
66959: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
66960: 	// lhz r11,0(r11)
66961: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
66962: 	// sth r11,2(r3)
66963: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
66964: 	// bne 0x8326a944
66965: 	if (!ctx.cr0.eq) goto loc_8326A944;
66966: 	// clrlwi r10,r10,16
66967: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
66968: 	// rotlwi r11,r10,4
66969: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
66970: 	// add r11,r11,r3
66971: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
66972: 	// sth r10,2(r11)
66973: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
66974: loc_8326A944:
66975: 	// lwz r11,28(r30)
66976: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
66977: 	// cmplwi cr6,r11,0
66978: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
66979: 	// bne cr6,0x8326a75c
66980: 	if (!ctx.cr6.eq) goto loc_8326A75C;
66981: 	// lwz r11,0(r25)
66982: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
66983: 	// b 0x8326a970
66984: 	goto loc_8326A970;
66985: loc_8326A958:
66986: 	// lwz r10,8(r11)
66987: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
66988: 	// lwz r9,28(r30)
66989: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
66990: 	// cmplw cr6,r10,r9
66991: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
66992: 	// blt cr6,0x8326a96c
66993: 	if (ctx.cr6.lt) goto loc_8326A96C;
66994: 	// stw r10,28(r30)
66995: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
66996: loc_8326A96C:
66997: 	// lwz r11,0(r11)
66998: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
66999: loc_8326A970:
67000: 	// cmplwi cr6,r11,0

--- dllshanoa/harmonyrecomp_recomp.0.cpp:66988 sub_8326A6F0 ---
66968: 	// rotlwi r11,r10,4
66969: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
66970: 	// add r11,r11,r3
66971: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
66972: 	// sth r10,2(r11)
66973: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
66974: loc_8326A944:
66975: 	// lwz r11,28(r30)
66976: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
66977: 	// cmplwi cr6,r11,0
66978: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
66979: 	// bne cr6,0x8326a75c
66980: 	if (!ctx.cr6.eq) goto loc_8326A75C;
66981: 	// lwz r11,0(r25)
66982: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
66983: 	// b 0x8326a970
66984: 	goto loc_8326A970;
66985: loc_8326A958:
66986: 	// lwz r10,8(r11)
66987: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
66988: 	// lwz r9,28(r30)
66989: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
66990: 	// cmplw cr6,r10,r9
66991: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
66992: 	// blt cr6,0x8326a96c
66993: 	if (ctx.cr6.lt) goto loc_8326A96C;
66994: 	// stw r10,28(r30)
66995: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
66996: loc_8326A96C:
66997: 	// lwz r11,0(r11)
66998: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
66999: loc_8326A970:
67000: 	// cmplwi cr6,r11,0
67001: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67002: 	// bne cr6,0x8326a958
67003: 	if (!ctx.cr6.eq) goto loc_8326A958;
67004: 	// b 0x8326a75c
67005: 	goto loc_8326A75C;
67006: }
67007: 
67008: DEFINE_REX_FUNC(sub_8326A980) {
67009: 	REX_FUNC_PROLOGUE();
67010: 	uint32_t ea{};
67011: 	// mflr r12
67012: 	ctx.r12.u64 = ctx.lr;
67013: 	// stw r12,-8(r1)

--- dllshanoa/harmonyrecomp_recomp.0.cpp:69084 sub_8326B7C0 ---
69064: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
69065: loc_8326B7F4:
69066: 	// addi r10,r30,24
69067: 	ctx.r10.s64 = ctx.r30.s64 + 24;
69068: 	// rlwinm r10,r10,2,0,29
69069: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
69070: 	// lwzx r4,r10,r31
69071: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
69072: 	// cmplwi cr6,r4,0
69073: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
69074: 	// stw r4,84(r1)
69075: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
69076: 	// beq cr6,0x8326b878
69077: 	if (ctx.cr6.eq) goto loc_8326B878;
69078: 	// lwz r11,48(r4)
69079: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
69080: 	// cmplw cr6,r29,r11
69081: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
69082: 	// bgt cr6,0x8326b888
69083: 	if (ctx.cr6.gt) goto loc_8326B888;
69084: 	// lwz r11,28(r4)
69085: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
69086: 	// lwz r10,88(r1)
69087: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
69088: 	// cmplw cr6,r10,r11
69089: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
69090: 	// bgt cr6,0x8326b888
69091: 	if (ctx.cr6.gt) goto loc_8326B888;
69092: 	// li r6,0
69093: 	ctx.r6.s64 = 0;
69094: 	// addi r5,r1,88
69095: 	ctx.r5.s64 = ctx.r1.s64 + 88;
69096: 	// mr r3,r31
69097: 	ctx.r3.u64 = ctx.r31.u64;
69098: 	// bl 0x8326a6f0
69099: 	ctx.lr = 0x8326B838;
69100: 	sub_8326A6F0(ctx, base);
69101: 	// mr. r4,r3
69102: 	ctx.r4.u64 = ctx.r3.u64;
69103: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
69104: 	// beq 0x8326b888
69105: 	if (ctx.cr0.eq) goto loc_8326B888;
69106: 	// lwz r11,88(r1)
69107: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
69108: 	// li r6,0
69109: 	ctx.r6.s64 = 0;

=== MODULE dllsoma ===
Numbered files: 1; detected functions: 825; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:45851 sub_830B1B58 entry=45789 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:66849 sub_830BA710 entry=66733 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:67065 sub_830BA710 entry=66733 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:67078 sub_830BA710 entry=66733 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:69174 sub_830BB7E0 entry=69123 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dllsoma/harmonyrecomp_recomp.0.cpp:45851 sub_830B1B58 ---
45831: 	ctx.r10.s64 = 429064192;
45832: 	// ori r10,r10,1313
45833: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
45834: 	// cmplw cr6,r11,r10
45835: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
45836: 	// beq cr6,0x830b1bc0
45837: 	if (ctx.cr6.eq) goto loc_830B1BC0;
45838: 	// lis r10,6547
45839: 	ctx.r10.s64 = 429064192;
45840: 	// ori r10,r10,1314
45841: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
45842: 	// cmplw cr6,r11,r10
45843: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
45844: 	// bne cr6,0x830b1bd4
45845: 	if (!ctx.cr6.eq) goto loc_830B1BD4;
45846: loc_830B1BC0:
45847: 	// lwz r11,24(r4)
45848: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
45849: 	// stw r11,0(r31)
45850: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
45851: 	// lwz r11,28(r4)
45852: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
45853: 	// lwz r11,4(r11)
45854: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
45855: 	// b 0x830b1bdc
45856: 	goto loc_830B1BDC;
45857: loc_830B1BD4:
45858: 	// li r11,0
45859: 	ctx.r11.s64 = 0;
45860: 	// stw r11,0(r31)
45861: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
45862: loc_830B1BDC:
45863: 	// stw r11,4(r31)
45864: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
45865: 	// bl 0x830b2318
45866: 	ctx.lr = 0x830B1BE4;
45867: 	sub_830B2318(ctx, base);
45868: 	// lwz r11,148(r3)
45869: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
45870: 	// stw r11,8(r31)
45871: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
45872: 	// bl 0x830b2318
45873: 	ctx.lr = 0x830B1BF0;
45874: 	sub_830B2318(ctx, base);
45875: 	// stw r31,148(r3)
45876: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dllsoma/harmonyrecomp_recomp.0.cpp:66849 sub_830BA710 ---
66829: 	// li r6,4
66830: 	ctx.r6.s64 = 4;
66831: 	// ori r5,r5,4096
66832: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
66833: 	// mr r4,r28
66834: 	ctx.r4.u64 = ctx.r28.u64;
66835: 	// addi r3,r1,80
66836: 	ctx.r3.s64 = ctx.r1.s64 + 80;
66837: 	// bl 0x830bde94
66838: 	ctx.lr = 0x830BA7C8;
66839: 	__imp__NtAllocateVirtualMemory(ctx, base);
66840: loc_830BA7C8:
66841: 	// cmpwi cr6,r3,0
66842: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
66843: 	// blt cr6,0x830ba778
66844: 	if (ctx.cr6.lt) goto loc_830BA778;
66845: 	// lhz r11,0(r28)
66846: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
66847: 	// lwz r10,48(r30)
66848: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
66849: 	// lwz r9,28(r30)
66850: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
66851: 	// subf r11,r11,r10
66852: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
66853: 	// stw r11,48(r30)
66854: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
66855: 	// lwz r11,8(r31)
66856: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
66857: 	// cmplw cr6,r9,r11
66858: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
66859: 	// bne cr6,0x830ba7f4
66860: 	if (!ctx.cr6.eq) goto loc_830BA7F4;
66861: 	// stw r26,28(r30)
66862: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
66863: loc_830BA7F4:
66864: 	// lwz r11,64(r30)
66865: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
66866: 	// lwz r7,80(r1)
66867: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
66868: 	// mr r3,r7
66869: 	ctx.r3.u64 = ctx.r7.u64;
66870: 	// lbz r10,5(r11)
66871: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
66872: 	// rlwinm. r10,r10,0,27,27
66873: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
66874: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dllsoma/harmonyrecomp_recomp.0.cpp:67065 sub_830BA710 ---
67045: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
67046: 	// rlwinm r10,r10,28,16,31
67047: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
67048: 	// sth r10,0(r3)
67049: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
67050: 	// lhz r11,0(r11)
67051: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
67052: 	// sth r11,2(r3)
67053: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
67054: 	// bne 0x830ba964
67055: 	if (!ctx.cr0.eq) goto loc_830BA964;
67056: 	// clrlwi r10,r10,16
67057: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
67058: 	// rotlwi r11,r10,4
67059: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
67060: 	// add r11,r11,r3
67061: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
67062: 	// sth r10,2(r11)
67063: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
67064: loc_830BA964:
67065: 	// lwz r11,28(r30)
67066: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
67067: 	// cmplwi cr6,r11,0
67068: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67069: 	// bne cr6,0x830ba77c
67070: 	if (!ctx.cr6.eq) goto loc_830BA77C;
67071: 	// lwz r11,0(r25)
67072: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
67073: 	// b 0x830ba990
67074: 	goto loc_830BA990;
67075: loc_830BA978:
67076: 	// lwz r10,8(r11)
67077: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
67078: 	// lwz r9,28(r30)
67079: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
67080: 	// cmplw cr6,r10,r9
67081: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
67082: 	// blt cr6,0x830ba98c
67083: 	if (ctx.cr6.lt) goto loc_830BA98C;
67084: 	// stw r10,28(r30)
67085: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
67086: loc_830BA98C:
67087: 	// lwz r11,0(r11)
67088: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
67089: loc_830BA990:
67090: 	// cmplwi cr6,r11,0

--- dllsoma/harmonyrecomp_recomp.0.cpp:67078 sub_830BA710 ---
67058: 	// rotlwi r11,r10,4
67059: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
67060: 	// add r11,r11,r3
67061: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
67062: 	// sth r10,2(r11)
67063: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
67064: loc_830BA964:
67065: 	// lwz r11,28(r30)
67066: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
67067: 	// cmplwi cr6,r11,0
67068: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67069: 	// bne cr6,0x830ba77c
67070: 	if (!ctx.cr6.eq) goto loc_830BA77C;
67071: 	// lwz r11,0(r25)
67072: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
67073: 	// b 0x830ba990
67074: 	goto loc_830BA990;
67075: loc_830BA978:
67076: 	// lwz r10,8(r11)
67077: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
67078: 	// lwz r9,28(r30)
67079: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
67080: 	// cmplw cr6,r10,r9
67081: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
67082: 	// blt cr6,0x830ba98c
67083: 	if (ctx.cr6.lt) goto loc_830BA98C;
67084: 	// stw r10,28(r30)
67085: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
67086: loc_830BA98C:
67087: 	// lwz r11,0(r11)
67088: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
67089: loc_830BA990:
67090: 	// cmplwi cr6,r11,0
67091: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67092: 	// bne cr6,0x830ba978
67093: 	if (!ctx.cr6.eq) goto loc_830BA978;
67094: 	// b 0x830ba77c
67095: 	goto loc_830BA77C;
67096: }
67097: 
67098: DEFINE_REX_FUNC(sub_830BA9A0) {
67099: 	REX_FUNC_PROLOGUE();
67100: 	uint32_t ea{};
67101: 	// mflr r12
67102: 	ctx.r12.u64 = ctx.lr;
67103: 	// stw r12,-8(r1)

--- dllsoma/harmonyrecomp_recomp.0.cpp:69174 sub_830BB7E0 ---
69154: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
69155: loc_830BB814:
69156: 	// addi r10,r30,24
69157: 	ctx.r10.s64 = ctx.r30.s64 + 24;
69158: 	// rlwinm r10,r10,2,0,29
69159: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
69160: 	// lwzx r4,r10,r31
69161: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
69162: 	// cmplwi cr6,r4,0
69163: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
69164: 	// stw r4,84(r1)
69165: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
69166: 	// beq cr6,0x830bb898
69167: 	if (ctx.cr6.eq) goto loc_830BB898;
69168: 	// lwz r11,48(r4)
69169: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
69170: 	// cmplw cr6,r29,r11
69171: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
69172: 	// bgt cr6,0x830bb8a8
69173: 	if (ctx.cr6.gt) goto loc_830BB8A8;
69174: 	// lwz r11,28(r4)
69175: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
69176: 	// lwz r10,88(r1)
69177: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
69178: 	// cmplw cr6,r10,r11
69179: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
69180: 	// bgt cr6,0x830bb8a8
69181: 	if (ctx.cr6.gt) goto loc_830BB8A8;
69182: 	// li r6,0
69183: 	ctx.r6.s64 = 0;
69184: 	// addi r5,r1,88
69185: 	ctx.r5.s64 = ctx.r1.s64 + 88;
69186: 	// mr r3,r31
69187: 	ctx.r3.u64 = ctx.r31.u64;
69188: 	// bl 0x830ba710
69189: 	ctx.lr = 0x830BB858;
69190: 	sub_830BA710(ctx, base);
69191: 	// mr. r4,r3
69192: 	ctx.r4.u64 = ctx.r3.u64;
69193: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
69194: 	// beq 0x830bb8a8
69195: 	if (ctx.cr0.eq) goto loc_830BB8A8;
69196: 	// lwz r11,88(r1)
69197: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
69198: 	// li r6,0
69199: 	ctx.r6.s64 = 0;

=== MODULE dllsimon ===
Numbered files: 1; detected functions: 789; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:40720 sub_835BF9E8 entry=40658 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:53287 sub_835C4C28 entry=53171 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:53503 sub_835C4C28 entry=53171 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:53516 sub_835C4C28 entry=53171 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:55612 sub_835C5CF8 entry=55561 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dllsimon/harmonyrecomp_recomp.0.cpp:40720 sub_835BF9E8 ---
40700: 	ctx.r10.s64 = 429064192;
40701: 	// ori r10,r10,1313
40702: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
40703: 	// cmplw cr6,r11,r10
40704: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
40705: 	// beq cr6,0x835bfa50
40706: 	if (ctx.cr6.eq) goto loc_835BFA50;
40707: 	// lis r10,6547
40708: 	ctx.r10.s64 = 429064192;
40709: 	// ori r10,r10,1314
40710: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
40711: 	// cmplw cr6,r11,r10
40712: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
40713: 	// bne cr6,0x835bfa64
40714: 	if (!ctx.cr6.eq) goto loc_835BFA64;
40715: loc_835BFA50:
40716: 	// lwz r11,24(r4)
40717: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
40718: 	// stw r11,0(r31)
40719: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
40720: 	// lwz r11,28(r4)
40721: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
40722: 	// lwz r11,4(r11)
40723: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
40724: 	// b 0x835bfa6c
40725: 	goto loc_835BFA6C;
40726: loc_835BFA64:
40727: 	// li r11,0
40728: 	ctx.r11.s64 = 0;
40729: 	// stw r11,0(r31)
40730: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
40731: loc_835BFA6C:
40732: 	// stw r11,4(r31)
40733: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
40734: 	// bl 0x835c01a8
40735: 	ctx.lr = 0x835BFA74;
40736: 	sub_835C01A8(ctx, base);
40737: 	// lwz r11,148(r3)
40738: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
40739: 	// stw r11,8(r31)
40740: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
40741: 	// bl 0x835c01a8
40742: 	ctx.lr = 0x835BFA80;
40743: 	sub_835C01A8(ctx, base);
40744: 	// stw r31,148(r3)
40745: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dllsimon/harmonyrecomp_recomp.0.cpp:53287 sub_835C4C28 ---
53267: 	// li r6,4
53268: 	ctx.r6.s64 = 4;
53269: 	// ori r5,r5,4096
53270: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
53271: 	// mr r4,r28
53272: 	ctx.r4.u64 = ctx.r28.u64;
53273: 	// addi r3,r1,80
53274: 	ctx.r3.s64 = ctx.r1.s64 + 80;
53275: 	// bl 0x835cbd24
53276: 	ctx.lr = 0x835C4CE0;
53277: 	__imp__NtAllocateVirtualMemory(ctx, base);
53278: loc_835C4CE0:
53279: 	// cmpwi cr6,r3,0
53280: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
53281: 	// blt cr6,0x835c4c90
53282: 	if (ctx.cr6.lt) goto loc_835C4C90;
53283: 	// lhz r11,0(r28)
53284: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
53285: 	// lwz r10,48(r30)
53286: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
53287: 	// lwz r9,28(r30)
53288: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53289: 	// subf r11,r11,r10
53290: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
53291: 	// stw r11,48(r30)
53292: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
53293: 	// lwz r11,8(r31)
53294: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
53295: 	// cmplw cr6,r9,r11
53296: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
53297: 	// bne cr6,0x835c4d0c
53298: 	if (!ctx.cr6.eq) goto loc_835C4D0C;
53299: 	// stw r26,28(r30)
53300: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
53301: loc_835C4D0C:
53302: 	// lwz r11,64(r30)
53303: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
53304: 	// lwz r7,80(r1)
53305: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
53306: 	// mr r3,r7
53307: 	ctx.r3.u64 = ctx.r7.u64;
53308: 	// lbz r10,5(r11)
53309: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
53310: 	// rlwinm. r10,r10,0,27,27
53311: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
53312: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dllsimon/harmonyrecomp_recomp.0.cpp:53503 sub_835C4C28 ---
53483: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
53484: 	// rlwinm r10,r10,28,16,31
53485: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
53486: 	// sth r10,0(r3)
53487: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
53488: 	// lhz r11,0(r11)
53489: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
53490: 	// sth r11,2(r3)
53491: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
53492: 	// bne 0x835c4e7c
53493: 	if (!ctx.cr0.eq) goto loc_835C4E7C;
53494: 	// clrlwi r10,r10,16
53495: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
53496: 	// rotlwi r11,r10,4
53497: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
53498: 	// add r11,r11,r3
53499: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
53500: 	// sth r10,2(r11)
53501: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
53502: loc_835C4E7C:
53503: 	// lwz r11,28(r30)
53504: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53505: 	// cmplwi cr6,r11,0
53506: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53507: 	// bne cr6,0x835c4c94
53508: 	if (!ctx.cr6.eq) goto loc_835C4C94;
53509: 	// lwz r11,0(r25)
53510: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
53511: 	// b 0x835c4ea8
53512: 	goto loc_835C4EA8;
53513: loc_835C4E90:
53514: 	// lwz r10,8(r11)
53515: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53516: 	// lwz r9,28(r30)
53517: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53518: 	// cmplw cr6,r10,r9
53519: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
53520: 	// blt cr6,0x835c4ea4
53521: 	if (ctx.cr6.lt) goto loc_835C4EA4;
53522: 	// stw r10,28(r30)
53523: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
53524: loc_835C4EA4:
53525: 	// lwz r11,0(r11)
53526: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53527: loc_835C4EA8:
53528: 	// cmplwi cr6,r11,0

--- dllsimon/harmonyrecomp_recomp.0.cpp:53516 sub_835C4C28 ---
53496: 	// rotlwi r11,r10,4
53497: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
53498: 	// add r11,r11,r3
53499: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
53500: 	// sth r10,2(r11)
53501: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
53502: loc_835C4E7C:
53503: 	// lwz r11,28(r30)
53504: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53505: 	// cmplwi cr6,r11,0
53506: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53507: 	// bne cr6,0x835c4c94
53508: 	if (!ctx.cr6.eq) goto loc_835C4C94;
53509: 	// lwz r11,0(r25)
53510: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
53511: 	// b 0x835c4ea8
53512: 	goto loc_835C4EA8;
53513: loc_835C4E90:
53514: 	// lwz r10,8(r11)
53515: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53516: 	// lwz r9,28(r30)
53517: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53518: 	// cmplw cr6,r10,r9
53519: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
53520: 	// blt cr6,0x835c4ea4
53521: 	if (ctx.cr6.lt) goto loc_835C4EA4;
53522: 	// stw r10,28(r30)
53523: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
53524: loc_835C4EA4:
53525: 	// lwz r11,0(r11)
53526: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53527: loc_835C4EA8:
53528: 	// cmplwi cr6,r11,0
53529: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53530: 	// bne cr6,0x835c4e90
53531: 	if (!ctx.cr6.eq) goto loc_835C4E90;
53532: 	// b 0x835c4c94
53533: 	goto loc_835C4C94;
53534: }
53535: 
53536: DEFINE_REX_FUNC(sub_835C4EB8) {
53537: 	REX_FUNC_PROLOGUE();
53538: 	uint32_t ea{};
53539: 	// mflr r12
53540: 	ctx.r12.u64 = ctx.lr;
53541: 	// stw r12,-8(r1)

--- dllsimon/harmonyrecomp_recomp.0.cpp:55612 sub_835C5CF8 ---
55592: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
55593: loc_835C5D2C:
55594: 	// addi r10,r30,24
55595: 	ctx.r10.s64 = ctx.r30.s64 + 24;
55596: 	// rlwinm r10,r10,2,0,29
55597: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
55598: 	// lwzx r4,r10,r31
55599: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
55600: 	// cmplwi cr6,r4,0
55601: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
55602: 	// stw r4,84(r1)
55603: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
55604: 	// beq cr6,0x835c5db0
55605: 	if (ctx.cr6.eq) goto loc_835C5DB0;
55606: 	// lwz r11,48(r4)
55607: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
55608: 	// cmplw cr6,r29,r11
55609: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
55610: 	// bgt cr6,0x835c5dc0
55611: 	if (ctx.cr6.gt) goto loc_835C5DC0;
55612: 	// lwz r11,28(r4)
55613: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
55614: 	// lwz r10,88(r1)
55615: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
55616: 	// cmplw cr6,r10,r11
55617: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
55618: 	// bgt cr6,0x835c5dc0
55619: 	if (ctx.cr6.gt) goto loc_835C5DC0;
55620: 	// li r6,0
55621: 	ctx.r6.s64 = 0;
55622: 	// addi r5,r1,88
55623: 	ctx.r5.s64 = ctx.r1.s64 + 88;
55624: 	// mr r3,r31
55625: 	ctx.r3.u64 = ctx.r31.u64;
55626: 	// bl 0x835c4c28
55627: 	ctx.lr = 0x835C5D70;
55628: 	sub_835C4C28(ctx, base);
55629: 	// mr. r4,r3
55630: 	ctx.r4.u64 = ctx.r3.u64;
55631: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
55632: 	// beq 0x835c5dc0
55633: 	if (ctx.cr0.eq) goto loc_835C5DC0;
55634: 	// lwz r11,88(r1)
55635: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
55636: 	// li r6,0
55637: 	ctx.r6.s64 = 0;

=== MODULE dllfuma ===
Numbered files: 1; detected functions: 782; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:40691 sub_8364F9D8 entry=40629 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:53252 sub_83654C18 entry=53136 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:53468 sub_83654C18 entry=53136 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:53481 sub_83654C18 entry=53136 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:55577 sub_83655CE8 entry=55526 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dllfuma/harmonyrecomp_recomp.0.cpp:40691 sub_8364F9D8 ---
40671: 	ctx.r10.s64 = 429064192;
40672: 	// ori r10,r10,1313
40673: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
40674: 	// cmplw cr6,r11,r10
40675: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
40676: 	// beq cr6,0x8364fa40
40677: 	if (ctx.cr6.eq) goto loc_8364FA40;
40678: 	// lis r10,6547
40679: 	ctx.r10.s64 = 429064192;
40680: 	// ori r10,r10,1314
40681: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
40682: 	// cmplw cr6,r11,r10
40683: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
40684: 	// bne cr6,0x8364fa54
40685: 	if (!ctx.cr6.eq) goto loc_8364FA54;
40686: loc_8364FA40:
40687: 	// lwz r11,24(r4)
40688: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
40689: 	// stw r11,0(r31)
40690: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
40691: 	// lwz r11,28(r4)
40692: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
40693: 	// lwz r11,4(r11)
40694: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
40695: 	// b 0x8364fa5c
40696: 	goto loc_8364FA5C;
40697: loc_8364FA54:
40698: 	// li r11,0
40699: 	ctx.r11.s64 = 0;
40700: 	// stw r11,0(r31)
40701: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
40702: loc_8364FA5C:
40703: 	// stw r11,4(r31)
40704: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
40705: 	// bl 0x83650198
40706: 	ctx.lr = 0x8364FA64;
40707: 	sub_83650198(ctx, base);
40708: 	// lwz r11,148(r3)
40709: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
40710: 	// stw r11,8(r31)
40711: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
40712: 	// bl 0x83650198
40713: 	ctx.lr = 0x8364FA70;
40714: 	sub_83650198(ctx, base);
40715: 	// stw r31,148(r3)
40716: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dllfuma/harmonyrecomp_recomp.0.cpp:53252 sub_83654C18 ---
53232: 	// li r6,4
53233: 	ctx.r6.s64 = 4;
53234: 	// ori r5,r5,4096
53235: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
53236: 	// mr r4,r28
53237: 	ctx.r4.u64 = ctx.r28.u64;
53238: 	// addi r3,r1,80
53239: 	ctx.r3.s64 = ctx.r1.s64 + 80;
53240: 	// bl 0x8365bd14
53241: 	ctx.lr = 0x83654CD0;
53242: 	__imp__NtAllocateVirtualMemory(ctx, base);
53243: loc_83654CD0:
53244: 	// cmpwi cr6,r3,0
53245: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
53246: 	// blt cr6,0x83654c80
53247: 	if (ctx.cr6.lt) goto loc_83654C80;
53248: 	// lhz r11,0(r28)
53249: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
53250: 	// lwz r10,48(r30)
53251: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
53252: 	// lwz r9,28(r30)
53253: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53254: 	// subf r11,r11,r10
53255: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
53256: 	// stw r11,48(r30)
53257: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
53258: 	// lwz r11,8(r31)
53259: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
53260: 	// cmplw cr6,r9,r11
53261: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
53262: 	// bne cr6,0x83654cfc
53263: 	if (!ctx.cr6.eq) goto loc_83654CFC;
53264: 	// stw r26,28(r30)
53265: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
53266: loc_83654CFC:
53267: 	// lwz r11,64(r30)
53268: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
53269: 	// lwz r7,80(r1)
53270: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
53271: 	// mr r3,r7
53272: 	ctx.r3.u64 = ctx.r7.u64;
53273: 	// lbz r10,5(r11)
53274: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
53275: 	// rlwinm. r10,r10,0,27,27
53276: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
53277: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dllfuma/harmonyrecomp_recomp.0.cpp:53468 sub_83654C18 ---
53448: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
53449: 	// rlwinm r10,r10,28,16,31
53450: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
53451: 	// sth r10,0(r3)
53452: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
53453: 	// lhz r11,0(r11)
53454: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
53455: 	// sth r11,2(r3)
53456: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
53457: 	// bne 0x83654e6c
53458: 	if (!ctx.cr0.eq) goto loc_83654E6C;
53459: 	// clrlwi r10,r10,16
53460: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
53461: 	// rotlwi r11,r10,4
53462: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
53463: 	// add r11,r11,r3
53464: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
53465: 	// sth r10,2(r11)
53466: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
53467: loc_83654E6C:
53468: 	// lwz r11,28(r30)
53469: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53470: 	// cmplwi cr6,r11,0
53471: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53472: 	// bne cr6,0x83654c84
53473: 	if (!ctx.cr6.eq) goto loc_83654C84;
53474: 	// lwz r11,0(r25)
53475: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
53476: 	// b 0x83654e98
53477: 	goto loc_83654E98;
53478: loc_83654E80:
53479: 	// lwz r10,8(r11)
53480: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53481: 	// lwz r9,28(r30)
53482: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53483: 	// cmplw cr6,r10,r9
53484: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
53485: 	// blt cr6,0x83654e94
53486: 	if (ctx.cr6.lt) goto loc_83654E94;
53487: 	// stw r10,28(r30)
53488: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
53489: loc_83654E94:
53490: 	// lwz r11,0(r11)
53491: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53492: loc_83654E98:
53493: 	// cmplwi cr6,r11,0

--- dllfuma/harmonyrecomp_recomp.0.cpp:53481 sub_83654C18 ---
53461: 	// rotlwi r11,r10,4
53462: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
53463: 	// add r11,r11,r3
53464: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
53465: 	// sth r10,2(r11)
53466: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
53467: loc_83654E6C:
53468: 	// lwz r11,28(r30)
53469: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53470: 	// cmplwi cr6,r11,0
53471: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53472: 	// bne cr6,0x83654c84
53473: 	if (!ctx.cr6.eq) goto loc_83654C84;
53474: 	// lwz r11,0(r25)
53475: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
53476: 	// b 0x83654e98
53477: 	goto loc_83654E98;
53478: loc_83654E80:
53479: 	// lwz r10,8(r11)
53480: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53481: 	// lwz r9,28(r30)
53482: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53483: 	// cmplw cr6,r10,r9
53484: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
53485: 	// blt cr6,0x83654e94
53486: 	if (ctx.cr6.lt) goto loc_83654E94;
53487: 	// stw r10,28(r30)
53488: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
53489: loc_83654E94:
53490: 	// lwz r11,0(r11)
53491: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53492: loc_83654E98:
53493: 	// cmplwi cr6,r11,0
53494: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53495: 	// bne cr6,0x83654e80
53496: 	if (!ctx.cr6.eq) goto loc_83654E80;
53497: 	// b 0x83654c84
53498: 	goto loc_83654C84;
53499: }
53500: 
53501: DEFINE_REX_FUNC(sub_83654EA8) {
53502: 	REX_FUNC_PROLOGUE();
53503: 	uint32_t ea{};
53504: 	// mflr r12
53505: 	ctx.r12.u64 = ctx.lr;
53506: 	// stw r12,-8(r1)

--- dllfuma/harmonyrecomp_recomp.0.cpp:55577 sub_83655CE8 ---
55557: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
55558: loc_83655D1C:
55559: 	// addi r10,r30,24
55560: 	ctx.r10.s64 = ctx.r30.s64 + 24;
55561: 	// rlwinm r10,r10,2,0,29
55562: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
55563: 	// lwzx r4,r10,r31
55564: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
55565: 	// cmplwi cr6,r4,0
55566: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
55567: 	// stw r4,84(r1)
55568: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
55569: 	// beq cr6,0x83655da0
55570: 	if (ctx.cr6.eq) goto loc_83655DA0;
55571: 	// lwz r11,48(r4)
55572: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
55573: 	// cmplw cr6,r29,r11
55574: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
55575: 	// bgt cr6,0x83655db0
55576: 	if (ctx.cr6.gt) goto loc_83655DB0;
55577: 	// lwz r11,28(r4)
55578: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
55579: 	// lwz r10,88(r1)
55580: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
55581: 	// cmplw cr6,r10,r11
55582: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
55583: 	// bgt cr6,0x83655db0
55584: 	if (ctx.cr6.gt) goto loc_83655DB0;
55585: 	// li r6,0
55586: 	ctx.r6.s64 = 0;
55587: 	// addi r5,r1,88
55588: 	ctx.r5.s64 = ctx.r1.s64 + 88;
55589: 	// mr r3,r31
55590: 	ctx.r3.u64 = ctx.r31.u64;
55591: 	// bl 0x83654c18
55592: 	ctx.lr = 0x83655D60;
55593: 	sub_83654C18(ctx, base);
55594: 	// mr. r4,r3
55595: 	ctx.r4.u64 = ctx.r3.u64;
55596: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
55597: 	// beq 0x83655db0
55598: 	if (ctx.cr0.eq) goto loc_83655DB0;
55599: 	// lwz r11,88(r1)
55600: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
55601: 	// li r6,0
55602: 	ctx.r6.s64 = 0;

=== MODULE dlljulius ===
Numbered files: 1; detected functions: 838; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:45968 sub_832F1BB8 entry=45906 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:66960 sub_832FA770 entry=66844 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:67176 sub_832FA770 entry=66844 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:67189 sub_832FA770 entry=66844 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:69285 sub_832FB840 entry=69234 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dlljulius/harmonyrecomp_recomp.0.cpp:45968 sub_832F1BB8 ---
45948: 	ctx.r10.s64 = 429064192;
45949: 	// ori r10,r10,1313
45950: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
45951: 	// cmplw cr6,r11,r10
45952: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
45953: 	// beq cr6,0x832f1c20
45954: 	if (ctx.cr6.eq) goto loc_832F1C20;
45955: 	// lis r10,6547
45956: 	ctx.r10.s64 = 429064192;
45957: 	// ori r10,r10,1314
45958: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
45959: 	// cmplw cr6,r11,r10
45960: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
45961: 	// bne cr6,0x832f1c34
45962: 	if (!ctx.cr6.eq) goto loc_832F1C34;
45963: loc_832F1C20:
45964: 	// lwz r11,24(r4)
45965: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
45966: 	// stw r11,0(r31)
45967: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
45968: 	// lwz r11,28(r4)
45969: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
45970: 	// lwz r11,4(r11)
45971: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
45972: 	// b 0x832f1c3c
45973: 	goto loc_832F1C3C;
45974: loc_832F1C34:
45975: 	// li r11,0
45976: 	ctx.r11.s64 = 0;
45977: 	// stw r11,0(r31)
45978: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
45979: loc_832F1C3C:
45980: 	// stw r11,4(r31)
45981: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
45982: 	// bl 0x832f2378
45983: 	ctx.lr = 0x832F1C44;
45984: 	sub_832F2378(ctx, base);
45985: 	// lwz r11,148(r3)
45986: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
45987: 	// stw r11,8(r31)
45988: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
45989: 	// bl 0x832f2378
45990: 	ctx.lr = 0x832F1C50;
45991: 	sub_832F2378(ctx, base);
45992: 	// stw r31,148(r3)
45993: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dlljulius/harmonyrecomp_recomp.0.cpp:66960 sub_832FA770 ---
66940: 	// li r6,4
66941: 	ctx.r6.s64 = 4;
66942: 	// ori r5,r5,4096
66943: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
66944: 	// mr r4,r28
66945: 	ctx.r4.u64 = ctx.r28.u64;
66946: 	// addi r3,r1,80
66947: 	ctx.r3.s64 = ctx.r1.s64 + 80;
66948: 	// bl 0x832fdf94
66949: 	ctx.lr = 0x832FA828;
66950: 	__imp__NtAllocateVirtualMemory(ctx, base);
66951: loc_832FA828:
66952: 	// cmpwi cr6,r3,0
66953: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
66954: 	// blt cr6,0x832fa7d8
66955: 	if (ctx.cr6.lt) goto loc_832FA7D8;
66956: 	// lhz r11,0(r28)
66957: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
66958: 	// lwz r10,48(r30)
66959: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
66960: 	// lwz r9,28(r30)
66961: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
66962: 	// subf r11,r11,r10
66963: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
66964: 	// stw r11,48(r30)
66965: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
66966: 	// lwz r11,8(r31)
66967: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
66968: 	// cmplw cr6,r9,r11
66969: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
66970: 	// bne cr6,0x832fa854
66971: 	if (!ctx.cr6.eq) goto loc_832FA854;
66972: 	// stw r26,28(r30)
66973: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
66974: loc_832FA854:
66975: 	// lwz r11,64(r30)
66976: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
66977: 	// lwz r7,80(r1)
66978: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
66979: 	// mr r3,r7
66980: 	ctx.r3.u64 = ctx.r7.u64;
66981: 	// lbz r10,5(r11)
66982: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
66983: 	// rlwinm. r10,r10,0,27,27
66984: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
66985: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dlljulius/harmonyrecomp_recomp.0.cpp:67176 sub_832FA770 ---
67156: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
67157: 	// rlwinm r10,r10,28,16,31
67158: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
67159: 	// sth r10,0(r3)
67160: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
67161: 	// lhz r11,0(r11)
67162: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
67163: 	// sth r11,2(r3)
67164: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
67165: 	// bne 0x832fa9c4
67166: 	if (!ctx.cr0.eq) goto loc_832FA9C4;
67167: 	// clrlwi r10,r10,16
67168: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
67169: 	// rotlwi r11,r10,4
67170: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
67171: 	// add r11,r11,r3
67172: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
67173: 	// sth r10,2(r11)
67174: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
67175: loc_832FA9C4:
67176: 	// lwz r11,28(r30)
67177: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
67178: 	// cmplwi cr6,r11,0
67179: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67180: 	// bne cr6,0x832fa7dc
67181: 	if (!ctx.cr6.eq) goto loc_832FA7DC;
67182: 	// lwz r11,0(r25)
67183: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
67184: 	// b 0x832fa9f0
67185: 	goto loc_832FA9F0;
67186: loc_832FA9D8:
67187: 	// lwz r10,8(r11)
67188: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
67189: 	// lwz r9,28(r30)
67190: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
67191: 	// cmplw cr6,r10,r9
67192: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
67193: 	// blt cr6,0x832fa9ec
67194: 	if (ctx.cr6.lt) goto loc_832FA9EC;
67195: 	// stw r10,28(r30)
67196: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
67197: loc_832FA9EC:
67198: 	// lwz r11,0(r11)
67199: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
67200: loc_832FA9F0:
67201: 	// cmplwi cr6,r11,0

--- dlljulius/harmonyrecomp_recomp.0.cpp:67189 sub_832FA770 ---
67169: 	// rotlwi r11,r10,4
67170: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
67171: 	// add r11,r11,r3
67172: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
67173: 	// sth r10,2(r11)
67174: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
67175: loc_832FA9C4:
67176: 	// lwz r11,28(r30)
67177: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
67178: 	// cmplwi cr6,r11,0
67179: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67180: 	// bne cr6,0x832fa7dc
67181: 	if (!ctx.cr6.eq) goto loc_832FA7DC;
67182: 	// lwz r11,0(r25)
67183: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
67184: 	// b 0x832fa9f0
67185: 	goto loc_832FA9F0;
67186: loc_832FA9D8:
67187: 	// lwz r10,8(r11)
67188: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
67189: 	// lwz r9,28(r30)
67190: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
67191: 	// cmplw cr6,r10,r9
67192: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
67193: 	// blt cr6,0x832fa9ec
67194: 	if (ctx.cr6.lt) goto loc_832FA9EC;
67195: 	// stw r10,28(r30)
67196: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
67197: loc_832FA9EC:
67198: 	// lwz r11,0(r11)
67199: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
67200: loc_832FA9F0:
67201: 	// cmplwi cr6,r11,0
67202: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67203: 	// bne cr6,0x832fa9d8
67204: 	if (!ctx.cr6.eq) goto loc_832FA9D8;
67205: 	// b 0x832fa7dc
67206: 	goto loc_832FA7DC;
67207: }
67208: 
67209: DEFINE_REX_FUNC(sub_832FAA00) {
67210: 	REX_FUNC_PROLOGUE();
67211: 	uint32_t ea{};
67212: 	// mflr r12
67213: 	ctx.r12.u64 = ctx.lr;
67214: 	// stw r12,-8(r1)

--- dlljulius/harmonyrecomp_recomp.0.cpp:69285 sub_832FB840 ---
69265: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
69266: loc_832FB874:
69267: 	// addi r10,r30,24
69268: 	ctx.r10.s64 = ctx.r30.s64 + 24;
69269: 	// rlwinm r10,r10,2,0,29
69270: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
69271: 	// lwzx r4,r10,r31
69272: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
69273: 	// cmplwi cr6,r4,0
69274: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
69275: 	// stw r4,84(r1)
69276: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
69277: 	// beq cr6,0x832fb8f8
69278: 	if (ctx.cr6.eq) goto loc_832FB8F8;
69279: 	// lwz r11,48(r4)
69280: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
69281: 	// cmplw cr6,r29,r11
69282: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
69283: 	// bgt cr6,0x832fb908
69284: 	if (ctx.cr6.gt) goto loc_832FB908;
69285: 	// lwz r11,28(r4)
69286: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
69287: 	// lwz r10,88(r1)
69288: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
69289: 	// cmplw cr6,r10,r11
69290: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
69291: 	// bgt cr6,0x832fb908
69292: 	if (ctx.cr6.gt) goto loc_832FB908;
69293: 	// li r6,0
69294: 	ctx.r6.s64 = 0;
69295: 	// addi r5,r1,88
69296: 	ctx.r5.s64 = ctx.r1.s64 + 88;
69297: 	// mr r3,r31
69298: 	ctx.r3.u64 = ctx.r31.u64;
69299: 	// bl 0x832fa770
69300: 	ctx.lr = 0x832FB8B8;
69301: 	sub_832FA770(ctx, base);
69302: 	// mr. r4,r3
69303: 	ctx.r4.u64 = ctx.r3.u64;
69304: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
69305: 	// beq 0x832fb908
69306: 	if (ctx.cr0.eq) goto loc_832FB908;
69307: 	// lwz r11,88(r1)
69308: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
69309: 	// li r6,0
69310: 	ctx.r6.s64 = 0;

=== MODULE dllrichter ===
Numbered files: 1; detected functions: 827; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:46636 sub_833820A8 entry=46574 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:59197 sub_833872E8 entry=59081 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:59413 sub_833872E8 entry=59081 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:59426 sub_833872E8 entry=59081 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:61522 sub_833883B8 entry=61471 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dllrichter/harmonyrecomp_recomp.0.cpp:46636 sub_833820A8 ---
46616: 	ctx.r10.s64 = 429064192;
46617: 	// ori r10,r10,1313
46618: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
46619: 	// cmplw cr6,r11,r10
46620: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
46621: 	// beq cr6,0x83382110
46622: 	if (ctx.cr6.eq) goto loc_83382110;
46623: 	// lis r10,6547
46624: 	ctx.r10.s64 = 429064192;
46625: 	// ori r10,r10,1314
46626: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
46627: 	// cmplw cr6,r11,r10
46628: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
46629: 	// bne cr6,0x83382124
46630: 	if (!ctx.cr6.eq) goto loc_83382124;
46631: loc_83382110:
46632: 	// lwz r11,24(r4)
46633: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
46634: 	// stw r11,0(r31)
46635: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
46636: 	// lwz r11,28(r4)
46637: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
46638: 	// lwz r11,4(r11)
46639: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
46640: 	// b 0x8338212c
46641: 	goto loc_8338212C;
46642: loc_83382124:
46643: 	// li r11,0
46644: 	ctx.r11.s64 = 0;
46645: 	// stw r11,0(r31)
46646: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
46647: loc_8338212C:
46648: 	// stw r11,4(r31)
46649: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
46650: 	// bl 0x83382868
46651: 	ctx.lr = 0x83382134;
46652: 	sub_83382868(ctx, base);
46653: 	// lwz r11,148(r3)
46654: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
46655: 	// stw r11,8(r31)
46656: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
46657: 	// bl 0x83382868
46658: 	ctx.lr = 0x83382140;
46659: 	sub_83382868(ctx, base);
46660: 	// stw r31,148(r3)
46661: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dllrichter/harmonyrecomp_recomp.0.cpp:59197 sub_833872E8 ---
59177: 	// li r6,4
59178: 	ctx.r6.s64 = 4;
59179: 	// ori r5,r5,4096
59180: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
59181: 	// mr r4,r28
59182: 	ctx.r4.u64 = ctx.r28.u64;
59183: 	// addi r3,r1,80
59184: 	ctx.r3.s64 = ctx.r1.s64 + 80;
59185: 	// bl 0x8338e3e4
59186: 	ctx.lr = 0x833873A0;
59187: 	__imp__NtAllocateVirtualMemory(ctx, base);
59188: loc_833873A0:
59189: 	// cmpwi cr6,r3,0
59190: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
59191: 	// blt cr6,0x83387350
59192: 	if (ctx.cr6.lt) goto loc_83387350;
59193: 	// lhz r11,0(r28)
59194: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
59195: 	// lwz r10,48(r30)
59196: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
59197: 	// lwz r9,28(r30)
59198: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
59199: 	// subf r11,r11,r10
59200: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
59201: 	// stw r11,48(r30)
59202: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
59203: 	// lwz r11,8(r31)
59204: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
59205: 	// cmplw cr6,r9,r11
59206: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
59207: 	// bne cr6,0x833873cc
59208: 	if (!ctx.cr6.eq) goto loc_833873CC;
59209: 	// stw r26,28(r30)
59210: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
59211: loc_833873CC:
59212: 	// lwz r11,64(r30)
59213: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
59214: 	// lwz r7,80(r1)
59215: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
59216: 	// mr r3,r7
59217: 	ctx.r3.u64 = ctx.r7.u64;
59218: 	// lbz r10,5(r11)
59219: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
59220: 	// rlwinm. r10,r10,0,27,27
59221: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
59222: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dllrichter/harmonyrecomp_recomp.0.cpp:59413 sub_833872E8 ---
59393: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
59394: 	// rlwinm r10,r10,28,16,31
59395: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
59396: 	// sth r10,0(r3)
59397: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
59398: 	// lhz r11,0(r11)
59399: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
59400: 	// sth r11,2(r3)
59401: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
59402: 	// bne 0x8338753c
59403: 	if (!ctx.cr0.eq) goto loc_8338753C;
59404: 	// clrlwi r10,r10,16
59405: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
59406: 	// rotlwi r11,r10,4
59407: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
59408: 	// add r11,r11,r3
59409: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
59410: 	// sth r10,2(r11)
59411: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
59412: loc_8338753C:
59413: 	// lwz r11,28(r30)
59414: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
59415: 	// cmplwi cr6,r11,0
59416: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
59417: 	// bne cr6,0x83387354
59418: 	if (!ctx.cr6.eq) goto loc_83387354;
59419: 	// lwz r11,0(r25)
59420: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
59421: 	// b 0x83387568
59422: 	goto loc_83387568;
59423: loc_83387550:
59424: 	// lwz r10,8(r11)
59425: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
59426: 	// lwz r9,28(r30)
59427: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
59428: 	// cmplw cr6,r10,r9
59429: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
59430: 	// blt cr6,0x83387564
59431: 	if (ctx.cr6.lt) goto loc_83387564;
59432: 	// stw r10,28(r30)
59433: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
59434: loc_83387564:
59435: 	// lwz r11,0(r11)
59436: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
59437: loc_83387568:
59438: 	// cmplwi cr6,r11,0

--- dllrichter/harmonyrecomp_recomp.0.cpp:59426 sub_833872E8 ---
59406: 	// rotlwi r11,r10,4
59407: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
59408: 	// add r11,r11,r3
59409: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
59410: 	// sth r10,2(r11)
59411: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
59412: loc_8338753C:
59413: 	// lwz r11,28(r30)
59414: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
59415: 	// cmplwi cr6,r11,0
59416: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
59417: 	// bne cr6,0x83387354
59418: 	if (!ctx.cr6.eq) goto loc_83387354;
59419: 	// lwz r11,0(r25)
59420: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
59421: 	// b 0x83387568
59422: 	goto loc_83387568;
59423: loc_83387550:
59424: 	// lwz r10,8(r11)
59425: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
59426: 	// lwz r9,28(r30)
59427: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
59428: 	// cmplw cr6,r10,r9
59429: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
59430: 	// blt cr6,0x83387564
59431: 	if (ctx.cr6.lt) goto loc_83387564;
59432: 	// stw r10,28(r30)
59433: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
59434: loc_83387564:
59435: 	// lwz r11,0(r11)
59436: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
59437: loc_83387568:
59438: 	// cmplwi cr6,r11,0
59439: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
59440: 	// bne cr6,0x83387550
59441: 	if (!ctx.cr6.eq) goto loc_83387550;
59442: 	// b 0x83387354
59443: 	goto loc_83387354;
59444: }
59445: 
59446: DEFINE_REX_FUNC(sub_83387578) {
59447: 	REX_FUNC_PROLOGUE();
59448: 	uint32_t ea{};
59449: 	// mflr r12
59450: 	ctx.r12.u64 = ctx.lr;
59451: 	// stw r12,-8(r1)

--- dllrichter/harmonyrecomp_recomp.0.cpp:61522 sub_833883B8 ---
61502: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
61503: loc_833883EC:
61504: 	// addi r10,r30,24
61505: 	ctx.r10.s64 = ctx.r30.s64 + 24;
61506: 	// rlwinm r10,r10,2,0,29
61507: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
61508: 	// lwzx r4,r10,r31
61509: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
61510: 	// cmplwi cr6,r4,0
61511: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
61512: 	// stw r4,84(r1)
61513: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
61514: 	// beq cr6,0x83388470
61515: 	if (ctx.cr6.eq) goto loc_83388470;
61516: 	// lwz r11,48(r4)
61517: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
61518: 	// cmplw cr6,r29,r11
61519: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
61520: 	// bgt cr6,0x83388480
61521: 	if (ctx.cr6.gt) goto loc_83388480;
61522: 	// lwz r11,28(r4)
61523: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
61524: 	// lwz r10,88(r1)
61525: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
61526: 	// cmplw cr6,r10,r11
61527: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
61528: 	// bgt cr6,0x83388480
61529: 	if (ctx.cr6.gt) goto loc_83388480;
61530: 	// li r6,0
61531: 	ctx.r6.s64 = 0;
61532: 	// addi r5,r1,88
61533: 	ctx.r5.s64 = ctx.r1.s64 + 88;
61534: 	// mr r3,r31
61535: 	ctx.r3.u64 = ctx.r31.u64;
61536: 	// bl 0x833872e8
61537: 	ctx.lr = 0x83388430;
61538: 	sub_833872E8(ctx, base);
61539: 	// mr. r4,r3
61540: 	ctx.r4.u64 = ctx.r3.u64;
61541: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
61542: 	// beq 0x83388480
61543: 	if (ctx.cr0.eq) goto loc_83388480;
61544: 	// lwz r11,88(r1)
61545: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
61546: 	// li r6,0
61547: 	ctx.r6.s64 = 0;

=== MODULE dllmaria ===
Numbered files: 1; detected functions: 824; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:43303 sub_834A0AD8 entry=43241 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:55870 sub_834A5D18 entry=55754 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:56086 sub_834A5D18 entry=55754 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:56099 sub_834A5D18 entry=55754 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:58195 sub_834A6DE8 entry=58144 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dllmaria/harmonyrecomp_recomp.0.cpp:43303 sub_834A0AD8 ---
43283: 	ctx.r10.s64 = 429064192;
43284: 	// ori r10,r10,1313
43285: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
43286: 	// cmplw cr6,r11,r10
43287: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
43288: 	// beq cr6,0x834a0b40
43289: 	if (ctx.cr6.eq) goto loc_834A0B40;
43290: 	// lis r10,6547
43291: 	ctx.r10.s64 = 429064192;
43292: 	// ori r10,r10,1314
43293: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
43294: 	// cmplw cr6,r11,r10
43295: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
43296: 	// bne cr6,0x834a0b54
43297: 	if (!ctx.cr6.eq) goto loc_834A0B54;
43298: loc_834A0B40:
43299: 	// lwz r11,24(r4)
43300: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
43301: 	// stw r11,0(r31)
43302: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
43303: 	// lwz r11,28(r4)
43304: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
43305: 	// lwz r11,4(r11)
43306: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
43307: 	// b 0x834a0b5c
43308: 	goto loc_834A0B5C;
43309: loc_834A0B54:
43310: 	// li r11,0
43311: 	ctx.r11.s64 = 0;
43312: 	// stw r11,0(r31)
43313: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
43314: loc_834A0B5C:
43315: 	// stw r11,4(r31)
43316: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
43317: 	// bl 0x834a1298
43318: 	ctx.lr = 0x834A0B64;
43319: 	sub_834A1298(ctx, base);
43320: 	// lwz r11,148(r3)
43321: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
43322: 	// stw r11,8(r31)
43323: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
43324: 	// bl 0x834a1298
43325: 	ctx.lr = 0x834A0B70;
43326: 	sub_834A1298(ctx, base);
43327: 	// stw r31,148(r3)
43328: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dllmaria/harmonyrecomp_recomp.0.cpp:55870 sub_834A5D18 ---
55850: 	// li r6,4
55851: 	ctx.r6.s64 = 4;
55852: 	// ori r5,r5,4096
55853: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
55854: 	// mr r4,r28
55855: 	ctx.r4.u64 = ctx.r28.u64;
55856: 	// addi r3,r1,80
55857: 	ctx.r3.s64 = ctx.r1.s64 + 80;
55858: 	// bl 0x834ace14
55859: 	ctx.lr = 0x834A5DD0;
55860: 	__imp__NtAllocateVirtualMemory(ctx, base);
55861: loc_834A5DD0:
55862: 	// cmpwi cr6,r3,0
55863: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
55864: 	// blt cr6,0x834a5d80
55865: 	if (ctx.cr6.lt) goto loc_834A5D80;
55866: 	// lhz r11,0(r28)
55867: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
55868: 	// lwz r10,48(r30)
55869: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
55870: 	// lwz r9,28(r30)
55871: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
55872: 	// subf r11,r11,r10
55873: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
55874: 	// stw r11,48(r30)
55875: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
55876: 	// lwz r11,8(r31)
55877: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
55878: 	// cmplw cr6,r9,r11
55879: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
55880: 	// bne cr6,0x834a5dfc
55881: 	if (!ctx.cr6.eq) goto loc_834A5DFC;
55882: 	// stw r26,28(r30)
55883: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
55884: loc_834A5DFC:
55885: 	// lwz r11,64(r30)
55886: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
55887: 	// lwz r7,80(r1)
55888: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
55889: 	// mr r3,r7
55890: 	ctx.r3.u64 = ctx.r7.u64;
55891: 	// lbz r10,5(r11)
55892: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
55893: 	// rlwinm. r10,r10,0,27,27
55894: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
55895: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dllmaria/harmonyrecomp_recomp.0.cpp:56086 sub_834A5D18 ---
56066: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
56067: 	// rlwinm r10,r10,28,16,31
56068: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
56069: 	// sth r10,0(r3)
56070: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
56071: 	// lhz r11,0(r11)
56072: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
56073: 	// sth r11,2(r3)
56074: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
56075: 	// bne 0x834a5f6c
56076: 	if (!ctx.cr0.eq) goto loc_834A5F6C;
56077: 	// clrlwi r10,r10,16
56078: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
56079: 	// rotlwi r11,r10,4
56080: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
56081: 	// add r11,r11,r3
56082: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
56083: 	// sth r10,2(r11)
56084: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
56085: loc_834A5F6C:
56086: 	// lwz r11,28(r30)
56087: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
56088: 	// cmplwi cr6,r11,0
56089: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56090: 	// bne cr6,0x834a5d84
56091: 	if (!ctx.cr6.eq) goto loc_834A5D84;
56092: 	// lwz r11,0(r25)
56093: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
56094: 	// b 0x834a5f98
56095: 	goto loc_834A5F98;
56096: loc_834A5F80:
56097: 	// lwz r10,8(r11)
56098: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
56099: 	// lwz r9,28(r30)
56100: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
56101: 	// cmplw cr6,r10,r9
56102: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
56103: 	// blt cr6,0x834a5f94
56104: 	if (ctx.cr6.lt) goto loc_834A5F94;
56105: 	// stw r10,28(r30)
56106: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
56107: loc_834A5F94:
56108: 	// lwz r11,0(r11)
56109: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
56110: loc_834A5F98:
56111: 	// cmplwi cr6,r11,0

--- dllmaria/harmonyrecomp_recomp.0.cpp:56099 sub_834A5D18 ---
56079: 	// rotlwi r11,r10,4
56080: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
56081: 	// add r11,r11,r3
56082: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
56083: 	// sth r10,2(r11)
56084: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
56085: loc_834A5F6C:
56086: 	// lwz r11,28(r30)
56087: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
56088: 	// cmplwi cr6,r11,0
56089: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56090: 	// bne cr6,0x834a5d84
56091: 	if (!ctx.cr6.eq) goto loc_834A5D84;
56092: 	// lwz r11,0(r25)
56093: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
56094: 	// b 0x834a5f98
56095: 	goto loc_834A5F98;
56096: loc_834A5F80:
56097: 	// lwz r10,8(r11)
56098: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
56099: 	// lwz r9,28(r30)
56100: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
56101: 	// cmplw cr6,r10,r9
56102: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
56103: 	// blt cr6,0x834a5f94
56104: 	if (ctx.cr6.lt) goto loc_834A5F94;
56105: 	// stw r10,28(r30)
56106: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
56107: loc_834A5F94:
56108: 	// lwz r11,0(r11)
56109: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
56110: loc_834A5F98:
56111: 	// cmplwi cr6,r11,0
56112: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56113: 	// bne cr6,0x834a5f80
56114: 	if (!ctx.cr6.eq) goto loc_834A5F80;
56115: 	// b 0x834a5d84
56116: 	goto loc_834A5D84;
56117: }
56118: 
56119: DEFINE_REX_FUNC(sub_834A5FA8) {
56120: 	REX_FUNC_PROLOGUE();
56121: 	uint32_t ea{};
56122: 	// mflr r12
56123: 	ctx.r12.u64 = ctx.lr;
56124: 	// stw r12,-8(r1)

--- dllmaria/harmonyrecomp_recomp.0.cpp:58195 sub_834A6DE8 ---
58175: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
58176: loc_834A6E1C:
58177: 	// addi r10,r30,24
58178: 	ctx.r10.s64 = ctx.r30.s64 + 24;
58179: 	// rlwinm r10,r10,2,0,29
58180: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
58181: 	// lwzx r4,r10,r31
58182: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
58183: 	// cmplwi cr6,r4,0
58184: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
58185: 	// stw r4,84(r1)
58186: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
58187: 	// beq cr6,0x834a6ea0
58188: 	if (ctx.cr6.eq) goto loc_834A6EA0;
58189: 	// lwz r11,48(r4)
58190: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
58191: 	// cmplw cr6,r29,r11
58192: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
58193: 	// bgt cr6,0x834a6eb0
58194: 	if (ctx.cr6.gt) goto loc_834A6EB0;
58195: 	// lwz r11,28(r4)
58196: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
58197: 	// lwz r10,88(r1)
58198: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
58199: 	// cmplw cr6,r10,r11
58200: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
58201: 	// bgt cr6,0x834a6eb0
58202: 	if (ctx.cr6.gt) goto loc_834A6EB0;
58203: 	// li r6,0
58204: 	ctx.r6.s64 = 0;
58205: 	// addi r5,r1,88
58206: 	ctx.r5.s64 = ctx.r1.s64 + 88;
58207: 	// mr r3,r31
58208: 	ctx.r3.u64 = ctx.r31.u64;
58209: 	// bl 0x834a5d18
58210: 	ctx.lr = 0x834A6E60;
58211: 	sub_834A5D18(ctx, base);
58212: 	// mr. r4,r3
58213: 	ctx.r4.u64 = ctx.r3.u64;
58214: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
58215: 	// beq 0x834a6eb0
58216: 	if (ctx.cr0.eq) goto loc_834A6EB0;
58217: 	// lwz r11,88(r1)
58218: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
58219: 	// li r6,0
58220: 	ctx.r6.s64 = 0;

=== MODULE dllyoko ===
Numbered files: 1; detected functions: 789; candidate load instructions: 5
All candidate summaries, in file order (up to 500):
harmonyrecomp_recomp.0.cpp:40862 sub_8340FB08 entry=40800 alias=r4 // lwz r11,28(r4)
harmonyrecomp_recomp.0.cpp:53429 sub_83414D48 entry=53313 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:53645 sub_83414D48 entry=53313 alias=r30 // lwz r11,28(r30)
harmonyrecomp_recomp.0.cpp:53658 sub_83414D48 entry=53313 alias=r30 // lwz r9,28(r30)
harmonyrecomp_recomp.0.cpp:55754 sub_83415E18 entry=55703 alias=r4 // lwz r11,28(r4)
Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):

--- dllyoko/harmonyrecomp_recomp.0.cpp:40862 sub_8340FB08 ---
40842: 	ctx.r10.s64 = 429064192;
40843: 	// ori r10,r10,1313
40844: 	ctx.r10.u64 = ctx.r10.u64 | 1313;
40845: 	// cmplw cr6,r11,r10
40846: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
40847: 	// beq cr6,0x8340fb70
40848: 	if (ctx.cr6.eq) goto loc_8340FB70;
40849: 	// lis r10,6547
40850: 	ctx.r10.s64 = 429064192;
40851: 	// ori r10,r10,1314
40852: 	ctx.r10.u64 = ctx.r10.u64 | 1314;
40853: 	// cmplw cr6,r11,r10
40854: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
40855: 	// bne cr6,0x8340fb84
40856: 	if (!ctx.cr6.eq) goto loc_8340FB84;
40857: loc_8340FB70:
40858: 	// lwz r11,24(r4)
40859: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 24);
40860: 	// stw r11,0(r31)
40861: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
40862: 	// lwz r11,28(r4)
40863: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
40864: 	// lwz r11,4(r11)
40865: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
40866: 	// b 0x8340fb8c
40867: 	goto loc_8340FB8C;
40868: loc_8340FB84:
40869: 	// li r11,0
40870: 	ctx.r11.s64 = 0;
40871: 	// stw r11,0(r31)
40872: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
40873: loc_8340FB8C:
40874: 	// stw r11,4(r31)
40875: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r11.u32);
40876: 	// bl 0x834102c8
40877: 	ctx.lr = 0x8340FB94;
40878: 	sub_834102C8(ctx, base);
40879: 	// lwz r11,148(r3)
40880: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 148);
40881: 	// stw r11,8(r31)
40882: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
40883: 	// bl 0x834102c8
40884: 	ctx.lr = 0x8340FBA0;
40885: 	sub_834102C8(ctx, base);
40886: 	// stw r31,148(r3)
40887: 	REX_STORE_U32(ctx.r3.u32 + 148, ctx.r31.u32);

--- dllyoko/harmonyrecomp_recomp.0.cpp:53429 sub_83414D48 ---
53409: 	// li r6,4
53410: 	ctx.r6.s64 = 4;
53411: 	// ori r5,r5,4096
53412: 	ctx.r5.u64 = ctx.r5.u64 | 4096;
53413: 	// mr r4,r28
53414: 	ctx.r4.u64 = ctx.r28.u64;
53415: 	// addi r3,r1,80
53416: 	ctx.r3.s64 = ctx.r1.s64 + 80;
53417: 	// bl 0x8341be44
53418: 	ctx.lr = 0x83414E00;
53419: 	__imp__NtAllocateVirtualMemory(ctx, base);
53420: loc_83414E00:
53421: 	// cmpwi cr6,r3,0
53422: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
53423: 	// blt cr6,0x83414db0
53424: 	if (ctx.cr6.lt) goto loc_83414DB0;
53425: 	// lhz r11,0(r28)
53426: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r28.u32 + 0);
53427: 	// lwz r10,48(r30)
53428: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
53429: 	// lwz r9,28(r30)
53430: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53431: 	// subf r11,r11,r10
53432: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
53433: 	// stw r11,48(r30)
53434: 	REX_STORE_U32(ctx.r30.u32 + 48, ctx.r11.u32);
53435: 	// lwz r11,8(r31)
53436: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
53437: 	// cmplw cr6,r9,r11
53438: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
53439: 	// bne cr6,0x83414e2c
53440: 	if (!ctx.cr6.eq) goto loc_83414E2C;
53441: 	// stw r26,28(r30)
53442: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r26.u32);
53443: loc_83414E2C:
53444: 	// lwz r11,64(r30)
53445: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
53446: 	// lwz r7,80(r1)
53447: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
53448: 	// mr r3,r7
53449: 	ctx.r3.u64 = ctx.r7.u64;
53450: 	// lbz r10,5(r11)
53451: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 5);
53452: 	// rlwinm. r10,r10,0,27,27
53453: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
53454: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);

--- dllyoko/harmonyrecomp_recomp.0.cpp:53645 sub_83414D48 ---
53625: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
53626: 	// rlwinm r10,r10,28,16,31
53627: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 28) & 0xFFFF;
53628: 	// sth r10,0(r3)
53629: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r10.u16);
53630: 	// lhz r11,0(r11)
53631: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
53632: 	// sth r11,2(r3)
53633: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
53634: 	// bne 0x83414f9c
53635: 	if (!ctx.cr0.eq) goto loc_83414F9C;
53636: 	// clrlwi r10,r10,16
53637: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
53638: 	// rotlwi r11,r10,4
53639: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
53640: 	// add r11,r11,r3
53641: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
53642: 	// sth r10,2(r11)
53643: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
53644: loc_83414F9C:
53645: 	// lwz r11,28(r30)
53646: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53647: 	// cmplwi cr6,r11,0
53648: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53649: 	// bne cr6,0x83414db4
53650: 	if (!ctx.cr6.eq) goto loc_83414DB4;
53651: 	// lwz r11,0(r25)
53652: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
53653: 	// b 0x83414fc8
53654: 	goto loc_83414FC8;
53655: loc_83414FB0:
53656: 	// lwz r10,8(r11)
53657: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53658: 	// lwz r9,28(r30)
53659: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53660: 	// cmplw cr6,r10,r9
53661: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
53662: 	// blt cr6,0x83414fc4
53663: 	if (ctx.cr6.lt) goto loc_83414FC4;
53664: 	// stw r10,28(r30)
53665: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
53666: loc_83414FC4:
53667: 	// lwz r11,0(r11)
53668: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53669: loc_83414FC8:
53670: 	// cmplwi cr6,r11,0

--- dllyoko/harmonyrecomp_recomp.0.cpp:53658 sub_83414D48 ---
53638: 	// rotlwi r11,r10,4
53639: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 4);
53640: 	// add r11,r11,r3
53641: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r3.u64;
53642: 	// sth r10,2(r11)
53643: 	REX_STORE_U16(ctx.r11.u32 + 2, ctx.r10.u16);
53644: loc_83414F9C:
53645: 	// lwz r11,28(r30)
53646: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53647: 	// cmplwi cr6,r11,0
53648: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53649: 	// bne cr6,0x83414db4
53650: 	if (!ctx.cr6.eq) goto loc_83414DB4;
53651: 	// lwz r11,0(r25)
53652: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
53653: 	// b 0x83414fc8
53654: 	goto loc_83414FC8;
53655: loc_83414FB0:
53656: 	// lwz r10,8(r11)
53657: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
53658: 	// lwz r9,28(r30)
53659: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
53660: 	// cmplw cr6,r10,r9
53661: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
53662: 	// blt cr6,0x83414fc4
53663: 	if (ctx.cr6.lt) goto loc_83414FC4;
53664: 	// stw r10,28(r30)
53665: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r10.u32);
53666: loc_83414FC4:
53667: 	// lwz r11,0(r11)
53668: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
53669: loc_83414FC8:
53670: 	// cmplwi cr6,r11,0
53671: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53672: 	// bne cr6,0x83414fb0
53673: 	if (!ctx.cr6.eq) goto loc_83414FB0;
53674: 	// b 0x83414db4
53675: 	goto loc_83414DB4;
53676: }
53677: 
53678: DEFINE_REX_FUNC(sub_83414FD8) {
53679: 	REX_FUNC_PROLOGUE();
53680: 	uint32_t ea{};
53681: 	// mflr r12
53682: 	ctx.r12.u64 = ctx.lr;
53683: 	// stw r12,-8(r1)

--- dllyoko/harmonyrecomp_recomp.0.cpp:55754 sub_83415E18 ---
55734: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
55735: loc_83415E4C:
55736: 	// addi r10,r30,24
55737: 	ctx.r10.s64 = ctx.r30.s64 + 24;
55738: 	// rlwinm r10,r10,2,0,29
55739: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
55740: 	// lwzx r4,r10,r31
55741: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
55742: 	// cmplwi cr6,r4,0
55743: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
55744: 	// stw r4,84(r1)
55745: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r4.u32);
55746: 	// beq cr6,0x83415ed0
55747: 	if (ctx.cr6.eq) goto loc_83415ED0;
55748: 	// lwz r11,48(r4)
55749: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 48);
55750: 	// cmplw cr6,r29,r11
55751: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
55752: 	// bgt cr6,0x83415ee0
55753: 	if (ctx.cr6.gt) goto loc_83415EE0;
55754: 	// lwz r11,28(r4)
55755: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 28);
55756: 	// lwz r10,88(r1)
55757: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
55758: 	// cmplw cr6,r10,r11
55759: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
55760: 	// bgt cr6,0x83415ee0
55761: 	if (ctx.cr6.gt) goto loc_83415EE0;
55762: 	// li r6,0
55763: 	ctx.r6.s64 = 0;
55764: 	// addi r5,r1,88
55765: 	ctx.r5.s64 = ctx.r1.s64 + 88;
55766: 	// mr r3,r31
55767: 	ctx.r3.u64 = ctx.r31.u64;
55768: 	// bl 0x83414d48
55769: 	ctx.lr = 0x83415E90;
55770: 	sub_83414D48(ctx, base);
55771: 	// mr. r4,r3
55772: 	ctx.r4.u64 = ctx.r3.u64;
55773: 	ctx.cr0.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
55774: 	// beq 0x83415ee0
55775: 	if (ctx.cr0.eq) goto loc_83415EE0;
55776: 	// lwz r11,88(r1)
55777: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
55778: 	// li r6,0
55779: 	ctx.r6.s64 = 0;

=== MODULE dllnathan ===
Directory missing; not scanned. Dynamic mod modules may not be represented here.

=== TOTALS ===
Modules present: 12 of 13; numbered files: 13; detected functions: 9822; candidate instructions: 60; contexts printed: 60
No automatic vtable or module-to-object mapping performed. Missing or patched modules remain unverified.

`````
<!-- END TRANSCRIPT boot-player-readers-20261128-215906-341.txt -->

## player-module-mapping-20261128-220049-288.txt

- Original project path: `harmonyrecomp/research/player-module-mapping-20261128-220049-288.txt`
- SHA-256 of project-exported bytes: `f42fe5450d64775e626c3e576e6421bf51eb3976823f03b83f3334067788ba33`
- Export size: 162837 bytes

<!-- BEGIN TRANSCRIPT player-module-mapping-20261128-220049-288.txt -->
`````text
READ-ONLY PLAYER MODULE MAPPING INVENTORY
Writes only this report. No game assets, saves, packages or settings are modified.
Paths may reveal your Windows username. Static clues are not runtime vtable or module identity proof.
Only files directly in each named module folder are inventoried; nested files are not scanned.
Generated root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated

=== MODULE dllalucard ===
Direct files: 6
harmonyrecomp_init.cpp (28470 bytes)
harmonyrecomp_init.h (46416 bytes)
harmonyrecomp_recomp.0.cpp (2068737 bytes)
harmonyrecomp_recomp.1.cpp (99318 bytes)
harmonyrecomp_register.cpp (47343 bytes)
sources.cmake (491 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 907; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x83010000, sub_83010000 },
21: 	{ 0x83010070, sub_83010070 },
22: 	{ 0x83010090, sub_83010090 },
23: 	{ 0x83011160, sub_83011160 },
24: 	{ 0x83011168, sub_83011168 },
25: 	{ 0x830111B8, sub_830111B8 },
26: 	{ 0x830111C0, sub_830111C0 },
27: 	{ 0x830111C8, sub_830111C8 },
28: 	{ 0x830111E0, sub_830111E0 },
29: 	{ 0x83011228, sub_83011228 },
30: 	{ 0x83011260, sub_83011260 },
31: 	{ 0x83011278, sub_83011278 },
32: 	{ 0x830112A0, sub_830112A0 },
33: 	{ 0x83011318, sub_83011318 },
34: 	{ 0x83011390, sub_83011390 },
35: 	{ 0x83011418, sub_83011418 },
36: 	{ 0x83011460, sub_83011460 },
37: 	{ 0x83011480, sub_83011480 },
38: 	{ 0x83011488, sub_83011488 },
39: 	{ 0x830114B8, sub_830114B8 },
40: 	{ 0x83011508, sub_83011508 },
41: 	{ 0x83011510, sub_83011510 },
42: 	{ 0x830115A0, sub_830115A0 },
43: 	{ 0x830116C8, sub_830116C8 },
44: 	{ 0x83011788, sub_83011788 },
45: 	{ 0x83011858, sub_83011858 },
46: 	{ 0x830118B0, sub_830118B0 },
47: 	{ 0x830118D0, sub_830118D0 },
48: 	{ 0x83011A28, sub_83011A28 },
49: 	{ 0x83011AB8, sub_83011AB8 },
50: 	{ 0x83011EC0, sub_83011EC0 },
51: 	{ 0x83012068, sub_83012068 },
52: 	{ 0x83012070, sub_83012070 },
53: 	{ 0x830122C8, sub_830122C8 },
54: 	{ 0x83012720, sub_83012720 },
55: 	{ 0x83012730, sub_83012730 },
56: 	{ 0x83012738, sub_83012738 },
57: 	{ 0x83012740, sub_83012740 },
58: 	{ 0x83012B08, sub_83012B08 },
59: 	{ 0x83012C50, sub_83012C50 },
60: 	{ 0x83012D40, sub_83012D40 },
61: 	{ 0x83012D48, sub_83012D48 },
62: 	{ 0x83012D58, sub_83012D58 },
63: 	{ 0x83012D60, sub_83012D60 },
64: 	{ 0x83012D78, sub_83012D78 },
65: 	{ 0x83012D88, sub_83012D88 },
66: 	{ 0x83012D90, sub_83012D90 },
67: 	{ 0x83012DA8, sub_83012DA8 },
68: 	{ 0x83012DB8, sub_83012DB8 },
69: 	{ 0x83012DC0, sub_83012DC0 },
70: 	{ 0x83012DD0, sub_83012DD0 },
71: 	{ 0x83012DD8, sub_83012DD8 },
72: 	{ 0x83012E38, sub_83012E38 },
73: 	{ 0x83012F00, sub_83012F00 },
74: 	{ 0x83012F88, sub_83012F88 },
75: 	{ 0x83013058, sub_83013058 },
76: 	{ 0x83013068, sub_83013068 },
77: 	{ 0x83013070, sub_83013070 },
78: 	{ 0x830130D0, sub_830130D0 },
79: 	{ 0x83013100, sub_83013100 },
80: 	{ 0x83013160, sub_83013160 },
81: 	{ 0x830132A8, sub_830132A8 },
82: 	{ 0x83013538, sub_83013538 },
83: 	{ 0x83013620, sub_83013620 },
84: 	{ 0x830137E0, sub_830137E0 },
85: 	{ 0x830137E8, sub_830137E8 },
86: 	{ 0x830138A0, sub_830138A0 },
87: 	{ 0x83013998, sub_83013998 },
88: 	{ 0x83013A80, sub_83013A80 },
89: 	{ 0x83013B28, sub_83013B28 },
90: 	{ 0x83013B70, sub_83013B70 },
91: 	{ 0x83013B98, sub_83013B98 },
92: 	{ 0x83013BB0, sub_83013BB0 },
93: 	{ 0x83013BF8, sub_83013BF8 },
94: 	{ 0x83013C40, sub_83013C40 },
95: 	{ 0x83013CA0, sub_83013CA0 },
96: 	{ 0x83013DC8, sub_83013DC8 },
97: 	{ 0x83013EF0, sub_83013EF0 },
98: 	{ 0x83013FF0, sub_83013FF0 },
99: 	{ 0x83014050, sub_83014050 },
100: 	{ 0x830140B0, sub_830140B0 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1240; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x83000000ull
13: #define REX_IMAGE_SIZE 0x90000ull
14: #define REX_CODE_BASE 0x83010000ull
15: #define REX_CODE_SIZE 0x20244ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 910; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x83010000, sub_83010000);
25:   registrar->SetFunction(0x83010070, sub_83010070);
26:   registrar->SetFunction(0x83010090, sub_83010090);
27:   registrar->SetFunction(0x83011160, sub_83011160);
28:   registrar->SetFunction(0x83011168, sub_83011168);
29:   registrar->SetFunction(0x830111B8, sub_830111B8);
30:   registrar->SetFunction(0x830111C0, sub_830111C0);
31:   registrar->SetFunction(0x830111C8, sub_830111C8);
32:   registrar->SetFunction(0x830111E0, sub_830111E0);
33:   registrar->SetFunction(0x83011228, sub_83011228);
34:   registrar->SetFunction(0x83011260, sub_83011260);
35:   registrar->SetFunction(0x83011278, sub_83011278);
36:   registrar->SetFunction(0x830112A0, sub_830112A0);
37:   registrar->SetFunction(0x83011318, sub_83011318);
38:   registrar->SetFunction(0x83011390, sub_83011390);
39:   registrar->SetFunction(0x83011418, sub_83011418);
40:   registrar->SetFunction(0x83011460, sub_83011460);
41:   registrar->SetFunction(0x83011480, sub_83011480);
42:   registrar->SetFunction(0x83011488, sub_83011488);
43:   registrar->SetFunction(0x830114B8, sub_830114B8);
44:   registrar->SetFunction(0x83011508, sub_83011508);
45:   registrar->SetFunction(0x83011510, sub_83011510);
46:   registrar->SetFunction(0x830115A0, sub_830115A0);
47:   registrar->SetFunction(0x830116C8, sub_830116C8);
48:   registrar->SetFunction(0x83011788, sub_83011788);
49:   registrar->SetFunction(0x83011858, sub_83011858);
50:   registrar->SetFunction(0x830118B0, sub_830118B0);
51:   registrar->SetFunction(0x830118D0, sub_830118D0);
52:   registrar->SetFunction(0x83011A28, sub_83011A28);
53:   registrar->SetFunction(0x83011AB8, sub_83011AB8);
54:   registrar->SetFunction(0x83011EC0, sub_83011EC0);
55:   registrar->SetFunction(0x83012068, sub_83012068);
56:   registrar->SetFunction(0x83012070, sub_83012070);
57:   registrar->SetFunction(0x830122C8, sub_830122C8);
58:   registrar->SetFunction(0x83012720, sub_83012720);
59:   registrar->SetFunction(0x83012730, sub_83012730);
60:   registrar->SetFunction(0x83012738, sub_83012738);
61:   registrar->SetFunction(0x83012740, sub_83012740);
62:   registrar->SetFunction(0x83012B08, sub_83012B08);
63:   registrar->SetFunction(0x83012C50, sub_83012C50);
64:   registrar->SetFunction(0x83012D40, sub_83012D40);
65:   registrar->SetFunction(0x83012D48, sub_83012D48);
66:   registrar->SetFunction(0x83012D58, sub_83012D58);
67:   registrar->SetFunction(0x83012D60, sub_83012D60);
68:   registrar->SetFunction(0x83012D78, sub_83012D78);
69:   registrar->SetFunction(0x83012D88, sub_83012D88);
70:   registrar->SetFunction(0x83012D90, sub_83012D90);
71:   registrar->SetFunction(0x83012DA8, sub_83012DA8);
72:   registrar->SetFunction(0x83012DB8, sub_83012DB8);
73:   registrar->SetFunction(0x83012DC0, sub_83012DC0);
74:   registrar->SetFunction(0x83012DD0, sub_83012DD0);
75:   registrar->SetFunction(0x83012DD8, sub_83012DD8);
76:   registrar->SetFunction(0x83012E38, sub_83012E38);
77:   registrar->SetFunction(0x83012F00, sub_83012F00);
78:   registrar->SetFunction(0x83012F88, sub_83012F88);
79:   registrar->SetFunction(0x83013058, sub_83013058);
80:   registrar->SetFunction(0x83013068, sub_83013068);
81:   registrar->SetFunction(0x83013070, sub_83013070);
82:   registrar->SetFunction(0x830130D0, sub_830130D0);
83:   registrar->SetFunction(0x83013100, sub_83013100);
84:   registrar->SetFunction(0x83013160, sub_83013160);
85:   registrar->SetFunction(0x830132A8, sub_830132A8);
86:   registrar->SetFunction(0x83013538, sub_83013538);
87:   registrar->SetFunction(0x83013620, sub_83013620);
88:   registrar->SetFunction(0x830137E0, sub_830137E0);
89:   registrar->SetFunction(0x830137E8, sub_830137E8);
90:   registrar->SetFunction(0x830138A0, sub_830138A0);
91:   registrar->SetFunction(0x83013998, sub_83013998);
92:   registrar->SetFunction(0x83013A80, sub_83013A80);
93:   registrar->SetFunction(0x83013B28, sub_83013B28);
94:   registrar->SetFunction(0x83013B70, sub_83013B70);
95:   registrar->SetFunction(0x83013B98, sub_83013B98);
96:   registrar->SetFunction(0x83013BB0, sub_83013BB0);
97:   registrar->SetFunction(0x83013BF8, sub_83013BF8);
98:   registrar->SetFunction(0x83013C40, sub_83013C40);
99:   registrar->SetFunction(0x83013CA0, sub_83013CA0);
100:   registrar->SetFunction(0x83013DC8, sub_83013DC8);
Additional matching lines: 0; printed at most 60.

=== MODULE dllaxearmor ===
Direct files: 5
harmonyrecomp_init.cpp (26424 bytes)
harmonyrecomp_init.h (44304 bytes)
harmonyrecomp_recomp.0.cpp (1877855 bytes)
harmonyrecomp_register.cpp (43911 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 841; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x83520000, sub_83520000 },
21: 	{ 0x83520070, sub_83520070 },
22: 	{ 0x835200D8, sub_835200D8 },
23: 	{ 0x835200F8, sub_835200F8 },
24: 	{ 0x83521128, sub_83521128 },
25: 	{ 0x83521130, sub_83521130 },
26: 	{ 0x83521180, sub_83521180 },
27: 	{ 0x83521188, sub_83521188 },
28: 	{ 0x83521190, sub_83521190 },
29: 	{ 0x835211D8, sub_835211D8 },
30: 	{ 0x835211F0, sub_835211F0 },
31: 	{ 0x83521228, sub_83521228 },
32: 	{ 0x83521240, sub_83521240 },
33: 	{ 0x835212B8, sub_835212B8 },
34: 	{ 0x83521330, sub_83521330 },
35: 	{ 0x835213C0, sub_835213C0 },
36: 	{ 0x83521440, sub_83521440 },
37: 	{ 0x83521450, sub_83521450 },
38: 	{ 0x83521458, sub_83521458 },
39: 	{ 0x83521460, sub_83521460 },
40: 	{ 0x83521578, sub_83521578 },
41: 	{ 0x83521588, sub_83521588 },
42: 	{ 0x83521590, sub_83521590 },
43: 	{ 0x83521598, sub_83521598 },
44: 	{ 0x83521610, sub_83521610 },
45: 	{ 0x83521620, sub_83521620 },
46: 	{ 0x83521628, sub_83521628 },
47: 	{ 0x83521630, sub_83521630 },
48: 	{ 0x835216C8, sub_835216C8 },
49: 	{ 0x835216D0, sub_835216D0 },
50: 	{ 0x83521918, sub_83521918 },
51: 	{ 0x835219E0, sub_835219E0 },
52: 	{ 0x83521BD0, sub_83521BD0 },
53: 	{ 0x83521D50, sub_83521D50 },
54: 	{ 0x83521ED0, sub_83521ED0 },
55: 	{ 0x83521F88, sub_83521F88 },
56: 	{ 0x83521FD8, sub_83521FD8 },
57: 	{ 0x83521FE0, sub_83521FE0 },
58: 	{ 0x83521FE8, sub_83521FE8 },
59: 	{ 0x83521FF0, sub_83521FF0 },
60: 	{ 0x83521FF8, sub_83521FF8 },
61: 	{ 0x83522000, sub_83522000 },
62: 	{ 0x83522018, sub_83522018 },
63: 	{ 0x835220B0, sub_835220B0 },
64: 	{ 0x835220C8, sub_835220C8 },
65: 	{ 0x835220E8, sub_835220E8 },
66: 	{ 0x83522100, sub_83522100 },
67: 	{ 0x83522108, sub_83522108 },
68: 	{ 0x83522118, sub_83522118 },
69: 	{ 0x83522120, sub_83522120 },
70: 	{ 0x83522150, sub_83522150 },
71: 	{ 0x83522180, sub_83522180 },
72: 	{ 0x835221B8, sub_835221B8 },
73: 	{ 0x835221F0, sub_835221F0 },
74: 	{ 0x83522220, sub_83522220 },
75: 	{ 0x83522270, sub_83522270 },
76: 	{ 0x835222C0, sub_835222C0 },
77: 	{ 0x83522310, sub_83522310 },
78: 	{ 0x83522328, sub_83522328 },
79: 	{ 0x83522340, sub_83522340 },
80: 	{ 0x83522358, sub_83522358 },
81: 	{ 0x83522370, sub_83522370 },
82: 	{ 0x83522388, sub_83522388 },
83: 	{ 0x835223A0, sub_835223A0 },
84: 	{ 0x835223B0, sub_835223B0 },
85: 	{ 0x835223B8, sub_835223B8 },
86: 	{ 0x83522418, sub_83522418 },
87: 	{ 0x83522470, sub_83522470 },
88: 	{ 0x83522500, sub_83522500 },
89: 	{ 0x835225E8, sub_835225E8 },
90: 	{ 0x835226F8, sub_835226F8 },
91: 	{ 0x83522720, sub_83522720 },
92: 	{ 0x83522748, sub_83522748 },
93: 	{ 0x83522760, sub_83522760 },
94: 	{ 0x835227D0, sub_835227D0 },
95: 	{ 0x835227E8, sub_835227E8 },
96: 	{ 0x83522800, sub_83522800 },
97: 	{ 0x83522818, sub_83522818 },
98: 	{ 0x83522830, sub_83522830 },
99: 	{ 0x83522848, sub_83522848 },
100: 	{ 0x83522860, sub_83522860 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1174; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x83510000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x83520000ull
15: #define REX_CODE_SIZE 0x1BDD4ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 844; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x83520000, sub_83520000);
25:   registrar->SetFunction(0x83520070, sub_83520070);
26:   registrar->SetFunction(0x835200D8, sub_835200D8);
27:   registrar->SetFunction(0x835200F8, sub_835200F8);
28:   registrar->SetFunction(0x83521128, sub_83521128);
29:   registrar->SetFunction(0x83521130, sub_83521130);
30:   registrar->SetFunction(0x83521180, sub_83521180);
31:   registrar->SetFunction(0x83521188, sub_83521188);
32:   registrar->SetFunction(0x83521190, sub_83521190);
33:   registrar->SetFunction(0x835211D8, sub_835211D8);
34:   registrar->SetFunction(0x835211F0, sub_835211F0);
35:   registrar->SetFunction(0x83521228, sub_83521228);
36:   registrar->SetFunction(0x83521240, sub_83521240);
37:   registrar->SetFunction(0x835212B8, sub_835212B8);
38:   registrar->SetFunction(0x83521330, sub_83521330);
39:   registrar->SetFunction(0x835213C0, sub_835213C0);
40:   registrar->SetFunction(0x83521440, sub_83521440);
41:   registrar->SetFunction(0x83521450, sub_83521450);
42:   registrar->SetFunction(0x83521458, sub_83521458);
43:   registrar->SetFunction(0x83521460, sub_83521460);
44:   registrar->SetFunction(0x83521578, sub_83521578);
45:   registrar->SetFunction(0x83521588, sub_83521588);
46:   registrar->SetFunction(0x83521590, sub_83521590);
47:   registrar->SetFunction(0x83521598, sub_83521598);
48:   registrar->SetFunction(0x83521610, sub_83521610);
49:   registrar->SetFunction(0x83521620, sub_83521620);
50:   registrar->SetFunction(0x83521628, sub_83521628);
51:   registrar->SetFunction(0x83521630, sub_83521630);
52:   registrar->SetFunction(0x835216C8, sub_835216C8);
53:   registrar->SetFunction(0x835216D0, sub_835216D0);
54:   registrar->SetFunction(0x83521918, sub_83521918);
55:   registrar->SetFunction(0x835219E0, sub_835219E0);
56:   registrar->SetFunction(0x83521BD0, sub_83521BD0);
57:   registrar->SetFunction(0x83521D50, sub_83521D50);
58:   registrar->SetFunction(0x83521ED0, sub_83521ED0);
59:   registrar->SetFunction(0x83521F88, sub_83521F88);
60:   registrar->SetFunction(0x83521FD8, sub_83521FD8);
61:   registrar->SetFunction(0x83521FE0, sub_83521FE0);
62:   registrar->SetFunction(0x83521FE8, sub_83521FE8);
63:   registrar->SetFunction(0x83521FF0, sub_83521FF0);
64:   registrar->SetFunction(0x83521FF8, sub_83521FF8);
65:   registrar->SetFunction(0x83522000, sub_83522000);
66:   registrar->SetFunction(0x83522018, sub_83522018);
67:   registrar->SetFunction(0x835220B0, sub_835220B0);
68:   registrar->SetFunction(0x835220C8, sub_835220C8);
69:   registrar->SetFunction(0x835220E8, sub_835220E8);
70:   registrar->SetFunction(0x83522100, sub_83522100);
71:   registrar->SetFunction(0x83522108, sub_83522108);
72:   registrar->SetFunction(0x83522118, sub_83522118);
73:   registrar->SetFunction(0x83522120, sub_83522120);
74:   registrar->SetFunction(0x83522150, sub_83522150);
75:   registrar->SetFunction(0x83522180, sub_83522180);
76:   registrar->SetFunction(0x835221B8, sub_835221B8);
77:   registrar->SetFunction(0x835221F0, sub_835221F0);
78:   registrar->SetFunction(0x83522220, sub_83522220);
79:   registrar->SetFunction(0x83522270, sub_83522270);
80:   registrar->SetFunction(0x835222C0, sub_835222C0);
81:   registrar->SetFunction(0x83522310, sub_83522310);
82:   registrar->SetFunction(0x83522328, sub_83522328);
83:   registrar->SetFunction(0x83522340, sub_83522340);
84:   registrar->SetFunction(0x83522358, sub_83522358);
85:   registrar->SetFunction(0x83522370, sub_83522370);
86:   registrar->SetFunction(0x83522388, sub_83522388);
87:   registrar->SetFunction(0x835223A0, sub_835223A0);
88:   registrar->SetFunction(0x835223B0, sub_835223B0);
89:   registrar->SetFunction(0x835223B8, sub_835223B8);
90:   registrar->SetFunction(0x83522418, sub_83522418);
91:   registrar->SetFunction(0x83522470, sub_83522470);
92:   registrar->SetFunction(0x83522500, sub_83522500);
93:   registrar->SetFunction(0x835225E8, sub_835225E8);
94:   registrar->SetFunction(0x835226F8, sub_835226F8);
95:   registrar->SetFunction(0x83522720, sub_83522720);
96:   registrar->SetFunction(0x83522748, sub_83522748);
97:   registrar->SetFunction(0x83522760, sub_83522760);
98:   registrar->SetFunction(0x835227D0, sub_835227D0);
99:   registrar->SetFunction(0x835227E8, sub_835227E8);
100:   registrar->SetFunction(0x83522800, sub_83522800);
Additional matching lines: 0; printed at most 60.

=== MODULE dllcharlotte ===
Direct files: 5
harmonyrecomp_init.cpp (27726 bytes)
harmonyrecomp_init.h (45648 bytes)
harmonyrecomp_recomp.0.cpp (1946925 bytes)
harmonyrecomp_register.cpp (46095 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 883; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x831C0000, sub_831C0000 },
21: 	{ 0x831C0070, sub_831C0070 },
22: 	{ 0x831C00D8, sub_831C00D8 },
23: 	{ 0x831C00F8, sub_831C00F8 },
24: 	{ 0x831C11C0, sub_831C11C0 },
25: 	{ 0x831C11C8, sub_831C11C8 },
26: 	{ 0x831C1218, sub_831C1218 },
27: 	{ 0x831C1220, sub_831C1220 },
28: 	{ 0x831C1228, sub_831C1228 },
29: 	{ 0x831C1230, sub_831C1230 },
30: 	{ 0x831C1278, sub_831C1278 },
31: 	{ 0x831C1290, sub_831C1290 },
32: 	{ 0x831C12C8, sub_831C12C8 },
33: 	{ 0x831C12E0, sub_831C12E0 },
34: 	{ 0x831C1308, sub_831C1308 },
35: 	{ 0x831C1380, sub_831C1380 },
36: 	{ 0x831C13F8, sub_831C13F8 },
37: 	{ 0x831C1498, sub_831C1498 },
38: 	{ 0x831C14B8, sub_831C14B8 },
39: 	{ 0x831C14C0, sub_831C14C0 },
40: 	{ 0x831C14F0, sub_831C14F0 },
41: 	{ 0x831C15F0, sub_831C15F0 },
42: 	{ 0x831C15F8, sub_831C15F8 },
43: 	{ 0x831C1650, sub_831C1650 },
44: 	{ 0x831C16A0, sub_831C16A0 },
45: 	{ 0x831C17A8, sub_831C17A8 },
46: 	{ 0x831C17B8, sub_831C17B8 },
47: 	{ 0x831C17C0, sub_831C17C0 },
48: 	{ 0x831C17C8, sub_831C17C8 },
49: 	{ 0x831C1900, sub_831C1900 },
50: 	{ 0x831C1910, sub_831C1910 },
51: 	{ 0x831C1918, sub_831C1918 },
52: 	{ 0x831C1920, sub_831C1920 },
53: 	{ 0x831C1A58, sub_831C1A58 },
54: 	{ 0x831C1A68, sub_831C1A68 },
55: 	{ 0x831C1A70, sub_831C1A70 },
56: 	{ 0x831C1A78, sub_831C1A78 },
57: 	{ 0x831C1AD0, sub_831C1AD0 },
58: 	{ 0x831C1AE0, sub_831C1AE0 },
59: 	{ 0x831C1AE8, sub_831C1AE8 },
60: 	{ 0x831C1B40, sub_831C1B40 },
61: 	{ 0x831C1B70, sub_831C1B70 },
62: 	{ 0x831C1BC8, sub_831C1BC8 },
63: 	{ 0x831C1BE0, sub_831C1BE0 },
64: 	{ 0x831C1C30, sub_831C1C30 },
65: 	{ 0x831C1C48, sub_831C1C48 },
66: 	{ 0x831C1C98, sub_831C1C98 },
67: 	{ 0x831C1CC0, sub_831C1CC0 },
68: 	{ 0x831C1CD8, sub_831C1CD8 },
69: 	{ 0x831C1D28, sub_831C1D28 },
70: 	{ 0x831C1D78, sub_831C1D78 },
71: 	{ 0x831C1D88, sub_831C1D88 },
72: 	{ 0x831C1D90, sub_831C1D90 },
73: 	{ 0x831C1DA0, sub_831C1DA0 },
74: 	{ 0x831C1DA8, sub_831C1DA8 },
75: 	{ 0x831C1E00, sub_831C1E00 },
76: 	{ 0x831C1E10, sub_831C1E10 },
77: 	{ 0x831C1E18, sub_831C1E18 },
78: 	{ 0x831C1E28, sub_831C1E28 },
79: 	{ 0x831C1E30, sub_831C1E30 },
80: 	{ 0x831C1F18, sub_831C1F18 },
81: 	{ 0x831C1FE8, sub_831C1FE8 },
82: 	{ 0x831C20C8, sub_831C20C8 },
83: 	{ 0x831C21A8, sub_831C21A8 },
84: 	{ 0x831C2278, sub_831C2278 },
85: 	{ 0x831C2350, sub_831C2350 },
86: 	{ 0x831C2548, sub_831C2548 },
87: 	{ 0x831C2580, sub_831C2580 },
88: 	{ 0x831C2590, sub_831C2590 },
89: 	{ 0x831C2598, sub_831C2598 },
90: 	{ 0x831C25F0, sub_831C25F0 },
91: 	{ 0x831C2648, sub_831C2648 },
92: 	{ 0x831C26A0, sub_831C26A0 },
93: 	{ 0x831C26F8, sub_831C26F8 },
94: 	{ 0x831C2750, sub_831C2750 },
95: 	{ 0x831C27A8, sub_831C27A8 },
96: 	{ 0x831C2800, sub_831C2800 },
97: 	{ 0x831C2A48, sub_831C2A48 },
98: 	{ 0x831C2B10, sub_831C2B10 },
99: 	{ 0x831C2D00, sub_831C2D00 },
100: 	{ 0x831C2E80, sub_831C2E80 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1216; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x831B0000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x831C0000ull
15: #define REX_CODE_SIZE 0x1CFD4ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 886; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x831C0000, sub_831C0000);
25:   registrar->SetFunction(0x831C0070, sub_831C0070);
26:   registrar->SetFunction(0x831C00D8, sub_831C00D8);
27:   registrar->SetFunction(0x831C00F8, sub_831C00F8);
28:   registrar->SetFunction(0x831C11C0, sub_831C11C0);
29:   registrar->SetFunction(0x831C11C8, sub_831C11C8);
30:   registrar->SetFunction(0x831C1218, sub_831C1218);
31:   registrar->SetFunction(0x831C1220, sub_831C1220);
32:   registrar->SetFunction(0x831C1228, sub_831C1228);
33:   registrar->SetFunction(0x831C1230, sub_831C1230);
34:   registrar->SetFunction(0x831C1278, sub_831C1278);
35:   registrar->SetFunction(0x831C1290, sub_831C1290);
36:   registrar->SetFunction(0x831C12C8, sub_831C12C8);
37:   registrar->SetFunction(0x831C12E0, sub_831C12E0);
38:   registrar->SetFunction(0x831C1308, sub_831C1308);
39:   registrar->SetFunction(0x831C1380, sub_831C1380);
40:   registrar->SetFunction(0x831C13F8, sub_831C13F8);
41:   registrar->SetFunction(0x831C1498, sub_831C1498);
42:   registrar->SetFunction(0x831C14B8, sub_831C14B8);
43:   registrar->SetFunction(0x831C14C0, sub_831C14C0);
44:   registrar->SetFunction(0x831C14F0, sub_831C14F0);
45:   registrar->SetFunction(0x831C15F0, sub_831C15F0);
46:   registrar->SetFunction(0x831C15F8, sub_831C15F8);
47:   registrar->SetFunction(0x831C1650, sub_831C1650);
48:   registrar->SetFunction(0x831C16A0, sub_831C16A0);
49:   registrar->SetFunction(0x831C17A8, sub_831C17A8);
50:   registrar->SetFunction(0x831C17B8, sub_831C17B8);
51:   registrar->SetFunction(0x831C17C0, sub_831C17C0);
52:   registrar->SetFunction(0x831C17C8, sub_831C17C8);
53:   registrar->SetFunction(0x831C1900, sub_831C1900);
54:   registrar->SetFunction(0x831C1910, sub_831C1910);
55:   registrar->SetFunction(0x831C1918, sub_831C1918);
56:   registrar->SetFunction(0x831C1920, sub_831C1920);
57:   registrar->SetFunction(0x831C1A58, sub_831C1A58);
58:   registrar->SetFunction(0x831C1A68, sub_831C1A68);
59:   registrar->SetFunction(0x831C1A70, sub_831C1A70);
60:   registrar->SetFunction(0x831C1A78, sub_831C1A78);
61:   registrar->SetFunction(0x831C1AD0, sub_831C1AD0);
62:   registrar->SetFunction(0x831C1AE0, sub_831C1AE0);
63:   registrar->SetFunction(0x831C1AE8, sub_831C1AE8);
64:   registrar->SetFunction(0x831C1B40, sub_831C1B40);
65:   registrar->SetFunction(0x831C1B70, sub_831C1B70);
66:   registrar->SetFunction(0x831C1BC8, sub_831C1BC8);
67:   registrar->SetFunction(0x831C1BE0, sub_831C1BE0);
68:   registrar->SetFunction(0x831C1C30, sub_831C1C30);
69:   registrar->SetFunction(0x831C1C48, sub_831C1C48);
70:   registrar->SetFunction(0x831C1C98, sub_831C1C98);
71:   registrar->SetFunction(0x831C1CC0, sub_831C1CC0);
72:   registrar->SetFunction(0x831C1CD8, sub_831C1CD8);
73:   registrar->SetFunction(0x831C1D28, sub_831C1D28);
74:   registrar->SetFunction(0x831C1D78, sub_831C1D78);
75:   registrar->SetFunction(0x831C1D88, sub_831C1D88);
76:   registrar->SetFunction(0x831C1D90, sub_831C1D90);
77:   registrar->SetFunction(0x831C1DA0, sub_831C1DA0);
78:   registrar->SetFunction(0x831C1DA8, sub_831C1DA8);
79:   registrar->SetFunction(0x831C1E00, sub_831C1E00);
80:   registrar->SetFunction(0x831C1E10, sub_831C1E10);
81:   registrar->SetFunction(0x831C1E18, sub_831C1E18);
82:   registrar->SetFunction(0x831C1E28, sub_831C1E28);
83:   registrar->SetFunction(0x831C1E30, sub_831C1E30);
84:   registrar->SetFunction(0x831C1F18, sub_831C1F18);
85:   registrar->SetFunction(0x831C1FE8, sub_831C1FE8);
86:   registrar->SetFunction(0x831C20C8, sub_831C20C8);
87:   registrar->SetFunction(0x831C21A8, sub_831C21A8);
88:   registrar->SetFunction(0x831C2278, sub_831C2278);
89:   registrar->SetFunction(0x831C2350, sub_831C2350);
90:   registrar->SetFunction(0x831C2548, sub_831C2548);
91:   registrar->SetFunction(0x831C2580, sub_831C2580);
92:   registrar->SetFunction(0x831C2590, sub_831C2590);
93:   registrar->SetFunction(0x831C2598, sub_831C2598);
94:   registrar->SetFunction(0x831C25F0, sub_831C25F0);
95:   registrar->SetFunction(0x831C2648, sub_831C2648);
96:   registrar->SetFunction(0x831C26A0, sub_831C26A0);
97:   registrar->SetFunction(0x831C26F8, sub_831C26F8);
98:   registrar->SetFunction(0x831C2750, sub_831C2750);
99:   registrar->SetFunction(0x831C27A8, sub_831C27A8);
100:   registrar->SetFunction(0x831C2800, sub_831C2800);
Additional matching lines: 0; printed at most 60.

=== MODULE dlljonathan ===
Direct files: 5
harmonyrecomp_init.cpp (27788 bytes)
harmonyrecomp_init.h (45712 bytes)
harmonyrecomp_recomp.0.cpp (2024860 bytes)
harmonyrecomp_register.cpp (46199 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 885; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x83130000, sub_83130000 },
21: 	{ 0x83130070, sub_83130070 },
22: 	{ 0x83130090, sub_83130090 },
23: 	{ 0x831312C0, sub_831312C0 },
24: 	{ 0x831312C8, sub_831312C8 },
25: 	{ 0x83131318, sub_83131318 },
26: 	{ 0x83131320, sub_83131320 },
27: 	{ 0x83131388, sub_83131388 },
28: 	{ 0x83131398, sub_83131398 },
29: 	{ 0x831313D0, sub_831313D0 },
30: 	{ 0x831313E8, sub_831313E8 },
31: 	{ 0x83131410, sub_83131410 },
32: 	{ 0x83131488, sub_83131488 },
33: 	{ 0x83131500, sub_83131500 },
34: 	{ 0x83131590, sub_83131590 },
35: 	{ 0x83131608, sub_83131608 },
36: 	{ 0x831316E8, sub_831316E8 },
37: 	{ 0x83131708, sub_83131708 },
38: 	{ 0x83131710, sub_83131710 },
39: 	{ 0x83131740, sub_83131740 },
40: 	{ 0x831317D8, sub_831317D8 },
41: 	{ 0x831317E0, sub_831317E0 },
42: 	{ 0x83131828, sub_83131828 },
43: 	{ 0x83131940, sub_83131940 },
44: 	{ 0x83131A38, sub_83131A38 },
45: 	{ 0x83131AA8, sub_83131AA8 },
46: 	{ 0x83131C08, sub_83131C08 },
47: 	{ 0x83131C68, sub_83131C68 },
48: 	{ 0x83131CD0, sub_83131CD0 },
49: 	{ 0x83131E10, sub_83131E10 },
50: 	{ 0x83131E70, sub_83131E70 },
51: 	{ 0x83131EF8, sub_83131EF8 },
52: 	{ 0x831320C8, sub_831320C8 },
53: 	{ 0x831323A0, sub_831323A0 },
54: 	{ 0x831323F8, sub_831323F8 },
55: 	{ 0x83132408, sub_83132408 },
56: 	{ 0x83132410, sub_83132410 },
57: 	{ 0x83132468, sub_83132468 },
58: 	{ 0x83132498, sub_83132498 },
59: 	{ 0x831324F0, sub_831324F0 },
60: 	{ 0x831325F8, sub_831325F8 },
61: 	{ 0x83132748, sub_83132748 },
62: 	{ 0x83132848, sub_83132848 },
63: 	{ 0x83132958, sub_83132958 },
64: 	{ 0x83132970, sub_83132970 },
65: 	{ 0x831329C0, sub_831329C0 },
66: 	{ 0x83132A10, sub_83132A10 },
67: 	{ 0x83132A28, sub_83132A28 },
68: 	{ 0x83132A78, sub_83132A78 },
69: 	{ 0x83132AC8, sub_83132AC8 },
70: 	{ 0x83132C48, sub_83132C48 },
71: 	{ 0x83132ED8, sub_83132ED8 },
72: 	{ 0x83132EEC, sub_83132EEC },
73: 	{ 0x83132EF0, sub_83132EF0 },
74: 	{ 0x83132FB8, sub_83132FB8 },
75: 	{ 0x83132FC8, sub_83132FC8 },
76: 	{ 0x83132FD0, sub_83132FD0 },
77: 	{ 0x83132FE0, sub_83132FE0 },
78: 	{ 0x83132FE8, sub_83132FE8 },
79: 	{ 0x83133040, sub_83133040 },
80: 	{ 0x83133098, sub_83133098 },
81: 	{ 0x831330F0, sub_831330F0 },
82: 	{ 0x83133220, sub_83133220 },
83: 	{ 0x831332F8, sub_831332F8 },
84: 	{ 0x83133318, sub_83133318 },
85: 	{ 0x83133370, sub_83133370 },
86: 	{ 0x831333C8, sub_831333C8 },
87: 	{ 0x83133420, sub_83133420 },
88: 	{ 0x831334C8, sub_831334C8 },
89: 	{ 0x831336C0, sub_831336C0 },
90: 	{ 0x83133768, sub_83133768 },
91: 	{ 0x831337C8, sub_831337C8 },
92: 	{ 0x83133820, sub_83133820 },
93: 	{ 0x83133948, sub_83133948 },
94: 	{ 0x83133A58, sub_83133A58 },
95: 	{ 0x83133AB0, sub_83133AB0 },
96: 	{ 0x83133B08, sub_83133B08 },
97: 	{ 0x83133B60, sub_83133B60 },
98: 	{ 0x83133DA8, sub_83133DA8 },
99: 	{ 0x83133E10, sub_83133E10 },
100: 	{ 0x83133ED8, sub_83133ED8 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1218; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x83120000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x83130000ull
15: #define REX_CODE_SIZE 0x1E0C4ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 888; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x83130000, sub_83130000);
25:   registrar->SetFunction(0x83130070, sub_83130070);
26:   registrar->SetFunction(0x83130090, sub_83130090);
27:   registrar->SetFunction(0x831312C0, sub_831312C0);
28:   registrar->SetFunction(0x831312C8, sub_831312C8);
29:   registrar->SetFunction(0x83131318, sub_83131318);
30:   registrar->SetFunction(0x83131320, sub_83131320);
31:   registrar->SetFunction(0x83131388, sub_83131388);
32:   registrar->SetFunction(0x83131398, sub_83131398);
33:   registrar->SetFunction(0x831313D0, sub_831313D0);
34:   registrar->SetFunction(0x831313E8, sub_831313E8);
35:   registrar->SetFunction(0x83131410, sub_83131410);
36:   registrar->SetFunction(0x83131488, sub_83131488);
37:   registrar->SetFunction(0x83131500, sub_83131500);
38:   registrar->SetFunction(0x83131590, sub_83131590);
39:   registrar->SetFunction(0x83131608, sub_83131608);
40:   registrar->SetFunction(0x831316E8, sub_831316E8);
41:   registrar->SetFunction(0x83131708, sub_83131708);
42:   registrar->SetFunction(0x83131710, sub_83131710);
43:   registrar->SetFunction(0x83131740, sub_83131740);
44:   registrar->SetFunction(0x831317D8, sub_831317D8);
45:   registrar->SetFunction(0x831317E0, sub_831317E0);
46:   registrar->SetFunction(0x83131828, sub_83131828);
47:   registrar->SetFunction(0x83131940, sub_83131940);
48:   registrar->SetFunction(0x83131A38, sub_83131A38);
49:   registrar->SetFunction(0x83131AA8, sub_83131AA8);
50:   registrar->SetFunction(0x83131C08, sub_83131C08);
51:   registrar->SetFunction(0x83131C68, sub_83131C68);
52:   registrar->SetFunction(0x83131CD0, sub_83131CD0);
53:   registrar->SetFunction(0x83131E10, sub_83131E10);
54:   registrar->SetFunction(0x83131E70, sub_83131E70);
55:   registrar->SetFunction(0x83131EF8, sub_83131EF8);
56:   registrar->SetFunction(0x831320C8, sub_831320C8);
57:   registrar->SetFunction(0x831323A0, sub_831323A0);
58:   registrar->SetFunction(0x831323F8, sub_831323F8);
59:   registrar->SetFunction(0x83132408, sub_83132408);
60:   registrar->SetFunction(0x83132410, sub_83132410);
61:   registrar->SetFunction(0x83132468, sub_83132468);
62:   registrar->SetFunction(0x83132498, sub_83132498);
63:   registrar->SetFunction(0x831324F0, sub_831324F0);
64:   registrar->SetFunction(0x831325F8, sub_831325F8);
65:   registrar->SetFunction(0x83132748, sub_83132748);
66:   registrar->SetFunction(0x83132848, sub_83132848);
67:   registrar->SetFunction(0x83132958, sub_83132958);
68:   registrar->SetFunction(0x83132970, sub_83132970);
69:   registrar->SetFunction(0x831329C0, sub_831329C0);
70:   registrar->SetFunction(0x83132A10, sub_83132A10);
71:   registrar->SetFunction(0x83132A28, sub_83132A28);
72:   registrar->SetFunction(0x83132A78, sub_83132A78);
73:   registrar->SetFunction(0x83132AC8, sub_83132AC8);
74:   registrar->SetFunction(0x83132C48, sub_83132C48);
75:   registrar->SetFunction(0x83132ED8, sub_83132ED8);
76:   registrar->SetFunction(0x83132EEC, sub_83132EEC);
77:   registrar->SetFunction(0x83132EF0, sub_83132EF0);
78:   registrar->SetFunction(0x83132FB8, sub_83132FB8);
79:   registrar->SetFunction(0x83132FC8, sub_83132FC8);
80:   registrar->SetFunction(0x83132FD0, sub_83132FD0);
81:   registrar->SetFunction(0x83132FE0, sub_83132FE0);
82:   registrar->SetFunction(0x83132FE8, sub_83132FE8);
83:   registrar->SetFunction(0x83133040, sub_83133040);
84:   registrar->SetFunction(0x83133098, sub_83133098);
85:   registrar->SetFunction(0x831330F0, sub_831330F0);
86:   registrar->SetFunction(0x83133220, sub_83133220);
87:   registrar->SetFunction(0x831332F8, sub_831332F8);
88:   registrar->SetFunction(0x83133318, sub_83133318);
89:   registrar->SetFunction(0x83133370, sub_83133370);
90:   registrar->SetFunction(0x831333C8, sub_831333C8);
91:   registrar->SetFunction(0x83133420, sub_83133420);
92:   registrar->SetFunction(0x831334C8, sub_831334C8);
93:   registrar->SetFunction(0x831336C0, sub_831336C0);
94:   registrar->SetFunction(0x83133768, sub_83133768);
95:   registrar->SetFunction(0x831337C8, sub_831337C8);
96:   registrar->SetFunction(0x83133820, sub_83133820);
97:   registrar->SetFunction(0x83133948, sub_83133948);
98:   registrar->SetFunction(0x83133A58, sub_83133A58);
99:   registrar->SetFunction(0x83133AB0, sub_83133AB0);
100:   registrar->SetFunction(0x83133B08, sub_83133B08);
Additional matching lines: 0; printed at most 60.

=== MODULE dllshanoa ===
Direct files: 5
harmonyrecomp_init.cpp (28780 bytes)
harmonyrecomp_init.h (46736 bytes)
harmonyrecomp_recomp.0.cpp (2050316 bytes)
harmonyrecomp_register.cpp (47863 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 917; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x83250000, sub_83250000 },
21: 	{ 0x83250070, sub_83250070 },
22: 	{ 0x83250090, sub_83250090 },
23: 	{ 0x832510E0, sub_832510E0 },
24: 	{ 0x832510E8, sub_832510E8 },
25: 	{ 0x83251138, sub_83251138 },
26: 	{ 0x83251140, sub_83251140 },
27: 	{ 0x83251148, sub_83251148 },
28: 	{ 0x83251190, sub_83251190 },
29: 	{ 0x832511A8, sub_832511A8 },
30: 	{ 0x832511E0, sub_832511E0 },
31: 	{ 0x832511F8, sub_832511F8 },
32: 	{ 0x83251220, sub_83251220 },
33: 	{ 0x83251298, sub_83251298 },
34: 	{ 0x83251310, sub_83251310 },
35: 	{ 0x83251348, sub_83251348 },
36: 	{ 0x83251350, sub_83251350 },
37: 	{ 0x83251370, sub_83251370 },
38: 	{ 0x83251378, sub_83251378 },
39: 	{ 0x832513A8, sub_832513A8 },
40: 	{ 0x83251428, sub_83251428 },
41: 	{ 0x832514B0, sub_832514B0 },
42: 	{ 0x832514E8, sub_832514E8 },
43: 	{ 0x83251680, sub_83251680 },
44: 	{ 0x83251860, sub_83251860 },
45: 	{ 0x832518D0, sub_832518D0 },
46: 	{ 0x832518D8, sub_832518D8 },
47: 	{ 0x83251B28, sub_83251B28 },
48: 	{ 0x83251B98, sub_83251B98 },
49: 	{ 0x83251BA0, sub_83251BA0 },
50: 	{ 0x83251D80, sub_83251D80 },
51: 	{ 0x83251E00, sub_83251E00 },
52: 	{ 0x83251E08, sub_83251E08 },
53: 	{ 0x83251E88, sub_83251E88 },
54: 	{ 0x83251F08, sub_83251F08 },
55: 	{ 0x83251F88, sub_83251F88 },
56: 	{ 0x83252008, sub_83252008 },
57: 	{ 0x83252018, sub_83252018 },
58: 	{ 0x83252020, sub_83252020 },
59: 	{ 0x832520A0, sub_832520A0 },
60: 	{ 0x832520B0, sub_832520B0 },
61: 	{ 0x832520B8, sub_832520B8 },
62: 	{ 0x83252138, sub_83252138 },
63: 	{ 0x832521A8, sub_832521A8 },
64: 	{ 0x83252218, sub_83252218 },
65: 	{ 0x83252288, sub_83252288 },
66: 	{ 0x832522F8, sub_832522F8 },
67: 	{ 0x83252368, sub_83252368 },
68: 	{ 0x832523D8, sub_832523D8 },
69: 	{ 0x83252458, sub_83252458 },
70: 	{ 0x832524C8, sub_832524C8 },
71: 	{ 0x83252538, sub_83252538 },
72: 	{ 0x832525A8, sub_832525A8 },
73: 	{ 0x832526D0, sub_832526D0 },
74: 	{ 0x83252AB8, sub_83252AB8 },
75: 	{ 0x83252B28, sub_83252B28 },
76: 	{ 0x83252F90, sub_83252F90 },
77: 	{ 0x83253080, sub_83253080 },
78: 	{ 0x83253160, sub_83253160 },
79: 	{ 0x83253298, sub_83253298 },
80: 	{ 0x832532C8, sub_832532C8 },
81: 	{ 0x83253348, sub_83253348 },
82: 	{ 0x832533D0, sub_832533D0 },
83: 	{ 0x83253440, sub_83253440 },
84: 	{ 0x832534B0, sub_832534B0 },
85: 	{ 0x83253520, sub_83253520 },
86: 	{ 0x83253590, sub_83253590 },
87: 	{ 0x83253600, sub_83253600 },
88: 	{ 0x83253670, sub_83253670 },
89: 	{ 0x832536E0, sub_832536E0 },
90: 	{ 0x83253928, sub_83253928 },
91: 	{ 0x83253990, sub_83253990 },
92: 	{ 0x83253A58, sub_83253A58 },
93: 	{ 0x83253C48, sub_83253C48 },
94: 	{ 0x83253DC8, sub_83253DC8 },
95: 	{ 0x83253F48, sub_83253F48 },
96: 	{ 0x83254000, sub_83254000 },
97: 	{ 0x83254050, sub_83254050 },
98: 	{ 0x83254058, sub_83254058 },
99: 	{ 0x83254060, sub_83254060 },
100: 	{ 0x83254068, sub_83254068 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1250; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x83240000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x83250000ull
15: #define REX_CODE_SIZE 0x1E0C4ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 920; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x83250000, sub_83250000);
25:   registrar->SetFunction(0x83250070, sub_83250070);
26:   registrar->SetFunction(0x83250090, sub_83250090);
27:   registrar->SetFunction(0x832510E0, sub_832510E0);
28:   registrar->SetFunction(0x832510E8, sub_832510E8);
29:   registrar->SetFunction(0x83251138, sub_83251138);
30:   registrar->SetFunction(0x83251140, sub_83251140);
31:   registrar->SetFunction(0x83251148, sub_83251148);
32:   registrar->SetFunction(0x83251190, sub_83251190);
33:   registrar->SetFunction(0x832511A8, sub_832511A8);
34:   registrar->SetFunction(0x832511E0, sub_832511E0);
35:   registrar->SetFunction(0x832511F8, sub_832511F8);
36:   registrar->SetFunction(0x83251220, sub_83251220);
37:   registrar->SetFunction(0x83251298, sub_83251298);
38:   registrar->SetFunction(0x83251310, sub_83251310);
39:   registrar->SetFunction(0x83251348, sub_83251348);
40:   registrar->SetFunction(0x83251350, sub_83251350);
41:   registrar->SetFunction(0x83251370, sub_83251370);
42:   registrar->SetFunction(0x83251378, sub_83251378);
43:   registrar->SetFunction(0x832513A8, sub_832513A8);
44:   registrar->SetFunction(0x83251428, sub_83251428);
45:   registrar->SetFunction(0x832514B0, sub_832514B0);
46:   registrar->SetFunction(0x832514E8, sub_832514E8);
47:   registrar->SetFunction(0x83251680, sub_83251680);
48:   registrar->SetFunction(0x83251860, sub_83251860);
49:   registrar->SetFunction(0x832518D0, sub_832518D0);
50:   registrar->SetFunction(0x832518D8, sub_832518D8);
51:   registrar->SetFunction(0x83251B28, sub_83251B28);
52:   registrar->SetFunction(0x83251B98, sub_83251B98);
53:   registrar->SetFunction(0x83251BA0, sub_83251BA0);
54:   registrar->SetFunction(0x83251D80, sub_83251D80);
55:   registrar->SetFunction(0x83251E00, sub_83251E00);
56:   registrar->SetFunction(0x83251E08, sub_83251E08);
57:   registrar->SetFunction(0x83251E88, sub_83251E88);
58:   registrar->SetFunction(0x83251F08, sub_83251F08);
59:   registrar->SetFunction(0x83251F88, sub_83251F88);
60:   registrar->SetFunction(0x83252008, sub_83252008);
61:   registrar->SetFunction(0x83252018, sub_83252018);
62:   registrar->SetFunction(0x83252020, sub_83252020);
63:   registrar->SetFunction(0x832520A0, sub_832520A0);
64:   registrar->SetFunction(0x832520B0, sub_832520B0);
65:   registrar->SetFunction(0x832520B8, sub_832520B8);
66:   registrar->SetFunction(0x83252138, sub_83252138);
67:   registrar->SetFunction(0x832521A8, sub_832521A8);
68:   registrar->SetFunction(0x83252218, sub_83252218);
69:   registrar->SetFunction(0x83252288, sub_83252288);
70:   registrar->SetFunction(0x832522F8, sub_832522F8);
71:   registrar->SetFunction(0x83252368, sub_83252368);
72:   registrar->SetFunction(0x832523D8, sub_832523D8);
73:   registrar->SetFunction(0x83252458, sub_83252458);
74:   registrar->SetFunction(0x832524C8, sub_832524C8);
75:   registrar->SetFunction(0x83252538, sub_83252538);
76:   registrar->SetFunction(0x832525A8, sub_832525A8);
77:   registrar->SetFunction(0x832526D0, sub_832526D0);
78:   registrar->SetFunction(0x83252AB8, sub_83252AB8);
79:   registrar->SetFunction(0x83252B28, sub_83252B28);
80:   registrar->SetFunction(0x83252F90, sub_83252F90);
81:   registrar->SetFunction(0x83253080, sub_83253080);
82:   registrar->SetFunction(0x83253160, sub_83253160);
83:   registrar->SetFunction(0x83253298, sub_83253298);
84:   registrar->SetFunction(0x832532C8, sub_832532C8);
85:   registrar->SetFunction(0x83253348, sub_83253348);
86:   registrar->SetFunction(0x832533D0, sub_832533D0);
87:   registrar->SetFunction(0x83253440, sub_83253440);
88:   registrar->SetFunction(0x832534B0, sub_832534B0);
89:   registrar->SetFunction(0x83253520, sub_83253520);
90:   registrar->SetFunction(0x83253590, sub_83253590);
91:   registrar->SetFunction(0x83253600, sub_83253600);
92:   registrar->SetFunction(0x83253670, sub_83253670);
93:   registrar->SetFunction(0x832536E0, sub_832536E0);
94:   registrar->SetFunction(0x83253928, sub_83253928);
95:   registrar->SetFunction(0x83253990, sub_83253990);
96:   registrar->SetFunction(0x83253A58, sub_83253A58);
97:   registrar->SetFunction(0x83253C48, sub_83253C48);
98:   registrar->SetFunction(0x83253DC8, sub_83253DC8);
99:   registrar->SetFunction(0x83253F48, sub_83253F48);
100:   registrar->SetFunction(0x83254000, sub_83254000);
Additional matching lines: 0; printed at most 60.

=== MODULE dllsoma ===
Direct files: 5
harmonyrecomp_init.cpp (27695 bytes)
harmonyrecomp_init.h (45616 bytes)
harmonyrecomp_recomp.0.cpp (2023179 bytes)
harmonyrecomp_register.cpp (46043 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 882; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x830A0000, sub_830A0000 },
21: 	{ 0x830A0070, sub_830A0070 },
22: 	{ 0x830A00D8, sub_830A00D8 },
23: 	{ 0x830A00F8, sub_830A00F8 },
24: 	{ 0x830A11B8, sub_830A11B8 },
25: 	{ 0x830A11C0, sub_830A11C0 },
26: 	{ 0x830A1210, sub_830A1210 },
27: 	{ 0x830A1250, sub_830A1250 },
28: 	{ 0x830A1298, sub_830A1298 },
29: 	{ 0x830A12A8, sub_830A12A8 },
30: 	{ 0x830A12E0, sub_830A12E0 },
31: 	{ 0x830A12F8, sub_830A12F8 },
32: 	{ 0x830A1320, sub_830A1320 },
33: 	{ 0x830A1398, sub_830A1398 },
34: 	{ 0x830A1410, sub_830A1410 },
35: 	{ 0x830A1430, sub_830A1430 },
36: 	{ 0x830A1478, sub_830A1478 },
37: 	{ 0x830A1498, sub_830A1498 },
38: 	{ 0x830A14A0, sub_830A14A0 },
39: 	{ 0x830A14D0, sub_830A14D0 },
40: 	{ 0x830A15A8, sub_830A15A8 },
41: 	{ 0x830A15D0, sub_830A15D0 },
42: 	{ 0x830A15D8, sub_830A15D8 },
43: 	{ 0x830A18D0, sub_830A18D0 },
44: 	{ 0x830A19F0, sub_830A19F0 },
45: 	{ 0x830A19F8, sub_830A19F8 },
46: 	{ 0x830A1BC8, sub_830A1BC8 },
47: 	{ 0x830A1F08, sub_830A1F08 },
48: 	{ 0x830A1FE8, sub_830A1FE8 },
49: 	{ 0x830A1FF0, sub_830A1FF0 },
50: 	{ 0x830A22E0, sub_830A22E0 },
51: 	{ 0x830A2400, sub_830A2400 },
52: 	{ 0x830A2408, sub_830A2408 },
53: 	{ 0x830A2468, sub_830A2468 },
54: 	{ 0x830A2518, sub_830A2518 },
55: 	{ 0x830A2680, sub_830A2680 },
56: 	{ 0x830A2688, sub_830A2688 },
57: 	{ 0x830A2698, sub_830A2698 },
58: 	{ 0x830A26A0, sub_830A26A0 },
59: 	{ 0x830A2700, sub_830A2700 },
60: 	{ 0x830A2730, sub_830A2730 },
61: 	{ 0x830A2790, sub_830A2790 },
62: 	{ 0x830A2868, sub_830A2868 },
63: 	{ 0x830A2970, sub_830A2970 },
64: 	{ 0x830A2A28, sub_830A2A28 },
65: 	{ 0x830A2A40, sub_830A2A40 },
66: 	{ 0x830A2A90, sub_830A2A90 },
67: 	{ 0x830A2AA8, sub_830A2AA8 },
68: 	{ 0x830A2AF8, sub_830A2AF8 },
69: 	{ 0x830A2B10, sub_830A2B10 },
70: 	{ 0x830A2B60, sub_830A2B60 },
71: 	{ 0x830A2B88, sub_830A2B88 },
72: 	{ 0x830A2BD8, sub_830A2BD8 },
73: 	{ 0x830A2BE8, sub_830A2BE8 },
74: 	{ 0x830A2BF0, sub_830A2BF0 },
75: 	{ 0x830A2C00, sub_830A2C00 },
76: 	{ 0x830A2C08, sub_830A2C08 },
77: 	{ 0x830A2C38, sub_830A2C38 },
78: 	{ 0x830A2C48, sub_830A2C48 },
79: 	{ 0x830A2C50, sub_830A2C50 },
80: 	{ 0x830A2CB0, sub_830A2CB0 },
81: 	{ 0x830A2CC0, sub_830A2CC0 },
82: 	{ 0x830A2CC8, sub_830A2CC8 },
83: 	{ 0x830A2CD8, sub_830A2CD8 },
84: 	{ 0x830A2CE0, sub_830A2CE0 },
85: 	{ 0x830A2D10, sub_830A2D10 },
86: 	{ 0x830A2EE0, sub_830A2EE0 },
87: 	{ 0x830A2F40, sub_830A2F40 },
88: 	{ 0x830A2FA0, sub_830A2FA0 },
89: 	{ 0x830A3000, sub_830A3000 },
90: 	{ 0x830A3060, sub_830A3060 },
91: 	{ 0x830A3228, sub_830A3228 },
92: 	{ 0x830A32A0, sub_830A32A0 },
93: 	{ 0x830A3318, sub_830A3318 },
94: 	{ 0x830A3390, sub_830A3390 },
95: 	{ 0x830A33F0, sub_830A33F0 },
96: 	{ 0x830A3830, sub_830A3830 },
97: 	{ 0x830A3BA8, sub_830A3BA8 },
98: 	{ 0x830A3C68, sub_830A3C68 },
99: 	{ 0x830A3EB0, sub_830A3EB0 },
100: 	{ 0x830A3F78, sub_830A3F78 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1215; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x83090000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x830A0000ull
15: #define REX_CODE_SIZE 0x1E044ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 885; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x830A0000, sub_830A0000);
25:   registrar->SetFunction(0x830A0070, sub_830A0070);
26:   registrar->SetFunction(0x830A00D8, sub_830A00D8);
27:   registrar->SetFunction(0x830A00F8, sub_830A00F8);
28:   registrar->SetFunction(0x830A11B8, sub_830A11B8);
29:   registrar->SetFunction(0x830A11C0, sub_830A11C0);
30:   registrar->SetFunction(0x830A1210, sub_830A1210);
31:   registrar->SetFunction(0x830A1250, sub_830A1250);
32:   registrar->SetFunction(0x830A1298, sub_830A1298);
33:   registrar->SetFunction(0x830A12A8, sub_830A12A8);
34:   registrar->SetFunction(0x830A12E0, sub_830A12E0);
35:   registrar->SetFunction(0x830A12F8, sub_830A12F8);
36:   registrar->SetFunction(0x830A1320, sub_830A1320);
37:   registrar->SetFunction(0x830A1398, sub_830A1398);
38:   registrar->SetFunction(0x830A1410, sub_830A1410);
39:   registrar->SetFunction(0x830A1430, sub_830A1430);
40:   registrar->SetFunction(0x830A1478, sub_830A1478);
41:   registrar->SetFunction(0x830A1498, sub_830A1498);
42:   registrar->SetFunction(0x830A14A0, sub_830A14A0);
43:   registrar->SetFunction(0x830A14D0, sub_830A14D0);
44:   registrar->SetFunction(0x830A15A8, sub_830A15A8);
45:   registrar->SetFunction(0x830A15D0, sub_830A15D0);
46:   registrar->SetFunction(0x830A15D8, sub_830A15D8);
47:   registrar->SetFunction(0x830A18D0, sub_830A18D0);
48:   registrar->SetFunction(0x830A19F0, sub_830A19F0);
49:   registrar->SetFunction(0x830A19F8, sub_830A19F8);
50:   registrar->SetFunction(0x830A1BC8, sub_830A1BC8);
51:   registrar->SetFunction(0x830A1F08, sub_830A1F08);
52:   registrar->SetFunction(0x830A1FE8, sub_830A1FE8);
53:   registrar->SetFunction(0x830A1FF0, sub_830A1FF0);
54:   registrar->SetFunction(0x830A22E0, sub_830A22E0);
55:   registrar->SetFunction(0x830A2400, sub_830A2400);
56:   registrar->SetFunction(0x830A2408, sub_830A2408);
57:   registrar->SetFunction(0x830A2468, sub_830A2468);
58:   registrar->SetFunction(0x830A2518, sub_830A2518);
59:   registrar->SetFunction(0x830A2680, sub_830A2680);
60:   registrar->SetFunction(0x830A2688, sub_830A2688);
61:   registrar->SetFunction(0x830A2698, sub_830A2698);
62:   registrar->SetFunction(0x830A26A0, sub_830A26A0);
63:   registrar->SetFunction(0x830A2700, sub_830A2700);
64:   registrar->SetFunction(0x830A2730, sub_830A2730);
65:   registrar->SetFunction(0x830A2790, sub_830A2790);
66:   registrar->SetFunction(0x830A2868, sub_830A2868);
67:   registrar->SetFunction(0x830A2970, sub_830A2970);
68:   registrar->SetFunction(0x830A2A28, sub_830A2A28);
69:   registrar->SetFunction(0x830A2A40, sub_830A2A40);
70:   registrar->SetFunction(0x830A2A90, sub_830A2A90);
71:   registrar->SetFunction(0x830A2AA8, sub_830A2AA8);
72:   registrar->SetFunction(0x830A2AF8, sub_830A2AF8);
73:   registrar->SetFunction(0x830A2B10, sub_830A2B10);
74:   registrar->SetFunction(0x830A2B60, sub_830A2B60);
75:   registrar->SetFunction(0x830A2B88, sub_830A2B88);
76:   registrar->SetFunction(0x830A2BD8, sub_830A2BD8);
77:   registrar->SetFunction(0x830A2BE8, sub_830A2BE8);
78:   registrar->SetFunction(0x830A2BF0, sub_830A2BF0);
79:   registrar->SetFunction(0x830A2C00, sub_830A2C00);
80:   registrar->SetFunction(0x830A2C08, sub_830A2C08);
81:   registrar->SetFunction(0x830A2C38, sub_830A2C38);
82:   registrar->SetFunction(0x830A2C48, sub_830A2C48);
83:   registrar->SetFunction(0x830A2C50, sub_830A2C50);
84:   registrar->SetFunction(0x830A2CB0, sub_830A2CB0);
85:   registrar->SetFunction(0x830A2CC0, sub_830A2CC0);
86:   registrar->SetFunction(0x830A2CC8, sub_830A2CC8);
87:   registrar->SetFunction(0x830A2CD8, sub_830A2CD8);
88:   registrar->SetFunction(0x830A2CE0, sub_830A2CE0);
89:   registrar->SetFunction(0x830A2D10, sub_830A2D10);
90:   registrar->SetFunction(0x830A2EE0, sub_830A2EE0);
91:   registrar->SetFunction(0x830A2F40, sub_830A2F40);
92:   registrar->SetFunction(0x830A2FA0, sub_830A2FA0);
93:   registrar->SetFunction(0x830A3000, sub_830A3000);
94:   registrar->SetFunction(0x830A3060, sub_830A3060);
95:   registrar->SetFunction(0x830A3228, sub_830A3228);
96:   registrar->SetFunction(0x830A32A0, sub_830A32A0);
97:   registrar->SetFunction(0x830A3318, sub_830A3318);
98:   registrar->SetFunction(0x830A3390, sub_830A3390);
99:   registrar->SetFunction(0x830A33F0, sub_830A33F0);
100:   registrar->SetFunction(0x830A3830, sub_830A3830);
Additional matching lines: 0; printed at most 60.

=== MODULE dllsimon ===
Direct files: 5
harmonyrecomp_init.cpp (26579 bytes)
harmonyrecomp_init.h (44464 bytes)
harmonyrecomp_recomp.0.cpp (1883464 bytes)
harmonyrecomp_register.cpp (44171 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 846; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x835B0000, sub_835B0000 },
21: 	{ 0x835B0070, sub_835B0070 },
22: 	{ 0x835B00D8, sub_835B00D8 },
23: 	{ 0x835B00F8, sub_835B00F8 },
24: 	{ 0x835B10F8, sub_835B10F8 },
25: 	{ 0x835B1100, sub_835B1100 },
26: 	{ 0x835B1150, sub_835B1150 },
27: 	{ 0x835B1158, sub_835B1158 },
28: 	{ 0x835B1160, sub_835B1160 },
29: 	{ 0x835B11A8, sub_835B11A8 },
30: 	{ 0x835B11B8, sub_835B11B8 },
31: 	{ 0x835B11F0, sub_835B11F0 },
32: 	{ 0x835B1208, sub_835B1208 },
33: 	{ 0x835B1230, sub_835B1230 },
34: 	{ 0x835B12A8, sub_835B12A8 },
35: 	{ 0x835B1320, sub_835B1320 },
36: 	{ 0x835B1330, sub_835B1330 },
37: 	{ 0x835B1358, sub_835B1358 },
38: 	{ 0x835B1378, sub_835B1378 },
39: 	{ 0x835B13A8, sub_835B13A8 },
40: 	{ 0x835B1468, sub_835B1468 },
41: 	{ 0x835B1484, sub_835B1484 },
42: 	{ 0x835B1488, sub_835B1488 },
43: 	{ 0x835B1490, sub_835B1490 },
44: 	{ 0x835B15D0, sub_835B15D0 },
45: 	{ 0x835B15E0, sub_835B15E0 },
46: 	{ 0x835B15E8, sub_835B15E8 },
47: 	{ 0x835B15F0, sub_835B15F0 },
48: 	{ 0x835B16A8, sub_835B16A8 },
49: 	{ 0x835B16B8, sub_835B16B8 },
50: 	{ 0x835B16C0, sub_835B16C0 },
51: 	{ 0x835B16C8, sub_835B16C8 },
52: 	{ 0x835B17A8, sub_835B17A8 },
53: 	{ 0x835B18B8, sub_835B18B8 },
54: 	{ 0x835B1948, sub_835B1948 },
55: 	{ 0x835B1B90, sub_835B1B90 },
56: 	{ 0x835B1C58, sub_835B1C58 },
57: 	{ 0x835B1E48, sub_835B1E48 },
58: 	{ 0x835B1FC8, sub_835B1FC8 },
59: 	{ 0x835B2148, sub_835B2148 },
60: 	{ 0x835B2200, sub_835B2200 },
61: 	{ 0x835B2250, sub_835B2250 },
62: 	{ 0x835B2258, sub_835B2258 },
63: 	{ 0x835B2260, sub_835B2260 },
64: 	{ 0x835B2268, sub_835B2268 },
65: 	{ 0x835B2270, sub_835B2270 },
66: 	{ 0x835B2278, sub_835B2278 },
67: 	{ 0x835B2290, sub_835B2290 },
68: 	{ 0x835B2328, sub_835B2328 },
69: 	{ 0x835B2340, sub_835B2340 },
70: 	{ 0x835B2360, sub_835B2360 },
71: 	{ 0x835B2378, sub_835B2378 },
72: 	{ 0x835B2380, sub_835B2380 },
73: 	{ 0x835B2390, sub_835B2390 },
74: 	{ 0x835B2398, sub_835B2398 },
75: 	{ 0x835B23C8, sub_835B23C8 },
76: 	{ 0x835B23F8, sub_835B23F8 },
77: 	{ 0x835B2430, sub_835B2430 },
78: 	{ 0x835B2468, sub_835B2468 },
79: 	{ 0x835B2498, sub_835B2498 },
80: 	{ 0x835B24E8, sub_835B24E8 },
81: 	{ 0x835B2538, sub_835B2538 },
82: 	{ 0x835B2588, sub_835B2588 },
83: 	{ 0x835B25A0, sub_835B25A0 },
84: 	{ 0x835B25B8, sub_835B25B8 },
85: 	{ 0x835B25D0, sub_835B25D0 },
86: 	{ 0x835B25E8, sub_835B25E8 },
87: 	{ 0x835B2600, sub_835B2600 },
88: 	{ 0x835B2618, sub_835B2618 },
89: 	{ 0x835B2628, sub_835B2628 },
90: 	{ 0x835B2630, sub_835B2630 },
91: 	{ 0x835B2690, sub_835B2690 },
92: 	{ 0x835B26E8, sub_835B26E8 },
93: 	{ 0x835B2778, sub_835B2778 },
94: 	{ 0x835B2860, sub_835B2860 },
95: 	{ 0x835B2968, sub_835B2968 },
96: 	{ 0x835B2990, sub_835B2990 },
97: 	{ 0x835B29B8, sub_835B29B8 },
98: 	{ 0x835B29D0, sub_835B29D0 },
99: 	{ 0x835B2A40, sub_835B2A40 },
100: 	{ 0x835B2A58, sub_835B2A58 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1179; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x835A0000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x835B0000ull
15: #define REX_CODE_SIZE 0x1BED4ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 849; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x835B0000, sub_835B0000);
25:   registrar->SetFunction(0x835B0070, sub_835B0070);
26:   registrar->SetFunction(0x835B00D8, sub_835B00D8);
27:   registrar->SetFunction(0x835B00F8, sub_835B00F8);
28:   registrar->SetFunction(0x835B10F8, sub_835B10F8);
29:   registrar->SetFunction(0x835B1100, sub_835B1100);
30:   registrar->SetFunction(0x835B1150, sub_835B1150);
31:   registrar->SetFunction(0x835B1158, sub_835B1158);
32:   registrar->SetFunction(0x835B1160, sub_835B1160);
33:   registrar->SetFunction(0x835B11A8, sub_835B11A8);
34:   registrar->SetFunction(0x835B11B8, sub_835B11B8);
35:   registrar->SetFunction(0x835B11F0, sub_835B11F0);
36:   registrar->SetFunction(0x835B1208, sub_835B1208);
37:   registrar->SetFunction(0x835B1230, sub_835B1230);
38:   registrar->SetFunction(0x835B12A8, sub_835B12A8);
39:   registrar->SetFunction(0x835B1320, sub_835B1320);
40:   registrar->SetFunction(0x835B1330, sub_835B1330);
41:   registrar->SetFunction(0x835B1358, sub_835B1358);
42:   registrar->SetFunction(0x835B1378, sub_835B1378);
43:   registrar->SetFunction(0x835B13A8, sub_835B13A8);
44:   registrar->SetFunction(0x835B1468, sub_835B1468);
45:   registrar->SetFunction(0x835B1484, sub_835B1484);
46:   registrar->SetFunction(0x835B1488, sub_835B1488);
47:   registrar->SetFunction(0x835B1490, sub_835B1490);
48:   registrar->SetFunction(0x835B15D0, sub_835B15D0);
49:   registrar->SetFunction(0x835B15E0, sub_835B15E0);
50:   registrar->SetFunction(0x835B15E8, sub_835B15E8);
51:   registrar->SetFunction(0x835B15F0, sub_835B15F0);
52:   registrar->SetFunction(0x835B16A8, sub_835B16A8);
53:   registrar->SetFunction(0x835B16B8, sub_835B16B8);
54:   registrar->SetFunction(0x835B16C0, sub_835B16C0);
55:   registrar->SetFunction(0x835B16C8, sub_835B16C8);
56:   registrar->SetFunction(0x835B17A8, sub_835B17A8);
57:   registrar->SetFunction(0x835B18B8, sub_835B18B8);
58:   registrar->SetFunction(0x835B1948, sub_835B1948);
59:   registrar->SetFunction(0x835B1B90, sub_835B1B90);
60:   registrar->SetFunction(0x835B1C58, sub_835B1C58);
61:   registrar->SetFunction(0x835B1E48, sub_835B1E48);
62:   registrar->SetFunction(0x835B1FC8, sub_835B1FC8);
63:   registrar->SetFunction(0x835B2148, sub_835B2148);
64:   registrar->SetFunction(0x835B2200, sub_835B2200);
65:   registrar->SetFunction(0x835B2250, sub_835B2250);
66:   registrar->SetFunction(0x835B2258, sub_835B2258);
67:   registrar->SetFunction(0x835B2260, sub_835B2260);
68:   registrar->SetFunction(0x835B2268, sub_835B2268);
69:   registrar->SetFunction(0x835B2270, sub_835B2270);
70:   registrar->SetFunction(0x835B2278, sub_835B2278);
71:   registrar->SetFunction(0x835B2290, sub_835B2290);
72:   registrar->SetFunction(0x835B2328, sub_835B2328);
73:   registrar->SetFunction(0x835B2340, sub_835B2340);
74:   registrar->SetFunction(0x835B2360, sub_835B2360);
75:   registrar->SetFunction(0x835B2378, sub_835B2378);
76:   registrar->SetFunction(0x835B2380, sub_835B2380);
77:   registrar->SetFunction(0x835B2390, sub_835B2390);
78:   registrar->SetFunction(0x835B2398, sub_835B2398);
79:   registrar->SetFunction(0x835B23C8, sub_835B23C8);
80:   registrar->SetFunction(0x835B23F8, sub_835B23F8);
81:   registrar->SetFunction(0x835B2430, sub_835B2430);
82:   registrar->SetFunction(0x835B2468, sub_835B2468);
83:   registrar->SetFunction(0x835B2498, sub_835B2498);
84:   registrar->SetFunction(0x835B24E8, sub_835B24E8);
85:   registrar->SetFunction(0x835B2538, sub_835B2538);
86:   registrar->SetFunction(0x835B2588, sub_835B2588);
87:   registrar->SetFunction(0x835B25A0, sub_835B25A0);
88:   registrar->SetFunction(0x835B25B8, sub_835B25B8);
89:   registrar->SetFunction(0x835B25D0, sub_835B25D0);
90:   registrar->SetFunction(0x835B25E8, sub_835B25E8);
91:   registrar->SetFunction(0x835B2600, sub_835B2600);
92:   registrar->SetFunction(0x835B2618, sub_835B2618);
93:   registrar->SetFunction(0x835B2628, sub_835B2628);
94:   registrar->SetFunction(0x835B2630, sub_835B2630);
95:   registrar->SetFunction(0x835B2690, sub_835B2690);
96:   registrar->SetFunction(0x835B26E8, sub_835B26E8);
97:   registrar->SetFunction(0x835B2778, sub_835B2778);
98:   registrar->SetFunction(0x835B2860, sub_835B2860);
99:   registrar->SetFunction(0x835B2968, sub_835B2968);
100:   registrar->SetFunction(0x835B2990, sub_835B2990);
Additional matching lines: 0; printed at most 60.

=== MODULE dllfuma ===
Direct files: 5
harmonyrecomp_init.cpp (26362 bytes)
harmonyrecomp_init.h (44240 bytes)
harmonyrecomp_recomp.0.cpp (1883713 bytes)
harmonyrecomp_register.cpp (43807 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 839; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x83640000, sub_83640000 },
21: 	{ 0x83640070, sub_83640070 },
22: 	{ 0x83640090, sub_83640090 },
23: 	{ 0x83641010, sub_83641010 },
24: 	{ 0x83641018, sub_83641018 },
25: 	{ 0x83641068, sub_83641068 },
26: 	{ 0x83641070, sub_83641070 },
27: 	{ 0x83641078, sub_83641078 },
28: 	{ 0x836410C0, sub_836410C0 },
29: 	{ 0x836410D0, sub_836410D0 },
30: 	{ 0x83641108, sub_83641108 },
31: 	{ 0x83641120, sub_83641120 },
32: 	{ 0x83641148, sub_83641148 },
33: 	{ 0x836411C0, sub_836411C0 },
34: 	{ 0x83641238, sub_83641238 },
35: 	{ 0x836412F0, sub_836412F0 },
36: 	{ 0x83641328, sub_83641328 },
37: 	{ 0x83641358, sub_83641358 },
38: 	{ 0x83641438, sub_83641438 },
39: 	{ 0x83641510, sub_83641510 },
40: 	{ 0x83641518, sub_83641518 },
41: 	{ 0x83641668, sub_83641668 },
42: 	{ 0x83641730, sub_83641730 },
43: 	{ 0x83641738, sub_83641738 },
44: 	{ 0x83641810, sub_83641810 },
45: 	{ 0x836418D8, sub_836418D8 },
46: 	{ 0x836418E0, sub_836418E0 },
47: 	{ 0x83641B28, sub_83641B28 },
48: 	{ 0x83641B90, sub_83641B90 },
49: 	{ 0x83641C58, sub_83641C58 },
50: 	{ 0x83641E48, sub_83641E48 },
51: 	{ 0x83641FC8, sub_83641FC8 },
52: 	{ 0x83642148, sub_83642148 },
53: 	{ 0x83642200, sub_83642200 },
54: 	{ 0x83642250, sub_83642250 },
55: 	{ 0x83642258, sub_83642258 },
56: 	{ 0x83642260, sub_83642260 },
57: 	{ 0x83642268, sub_83642268 },
58: 	{ 0x83642270, sub_83642270 },
59: 	{ 0x83642278, sub_83642278 },
60: 	{ 0x83642290, sub_83642290 },
61: 	{ 0x83642328, sub_83642328 },
62: 	{ 0x83642340, sub_83642340 },
63: 	{ 0x83642360, sub_83642360 },
64: 	{ 0x83642378, sub_83642378 },
65: 	{ 0x83642380, sub_83642380 },
66: 	{ 0x83642390, sub_83642390 },
67: 	{ 0x83642398, sub_83642398 },
68: 	{ 0x836423C8, sub_836423C8 },
69: 	{ 0x836423F8, sub_836423F8 },
70: 	{ 0x83642430, sub_83642430 },
71: 	{ 0x83642468, sub_83642468 },
72: 	{ 0x83642498, sub_83642498 },
73: 	{ 0x836424E8, sub_836424E8 },
74: 	{ 0x83642538, sub_83642538 },
75: 	{ 0x83642588, sub_83642588 },
76: 	{ 0x836425A0, sub_836425A0 },
77: 	{ 0x836425B8, sub_836425B8 },
78: 	{ 0x836425D0, sub_836425D0 },
79: 	{ 0x836425E8, sub_836425E8 },
80: 	{ 0x83642600, sub_83642600 },
81: 	{ 0x83642618, sub_83642618 },
82: 	{ 0x83642628, sub_83642628 },
83: 	{ 0x83642630, sub_83642630 },
84: 	{ 0x83642690, sub_83642690 },
85: 	{ 0x836426E8, sub_836426E8 },
86: 	{ 0x83642778, sub_83642778 },
87: 	{ 0x83642860, sub_83642860 },
88: 	{ 0x83642968, sub_83642968 },
89: 	{ 0x83642990, sub_83642990 },
90: 	{ 0x836429B8, sub_836429B8 },
91: 	{ 0x836429D0, sub_836429D0 },
92: 	{ 0x83642A40, sub_83642A40 },
93: 	{ 0x83642A58, sub_83642A58 },
94: 	{ 0x83642A70, sub_83642A70 },
95: 	{ 0x83642A88, sub_83642A88 },
96: 	{ 0x83642AA0, sub_83642AA0 },
97: 	{ 0x83642AB8, sub_83642AB8 },
98: 	{ 0x83642AD0, sub_83642AD0 },
99: 	{ 0x83642AE8, sub_83642AE8 },
100: 	{ 0x83642B00, sub_83642B00 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1172; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x83630000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x83640000ull
15: #define REX_CODE_SIZE 0x1BEC4ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 842; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x83640000, sub_83640000);
25:   registrar->SetFunction(0x83640070, sub_83640070);
26:   registrar->SetFunction(0x83640090, sub_83640090);
27:   registrar->SetFunction(0x83641010, sub_83641010);
28:   registrar->SetFunction(0x83641018, sub_83641018);
29:   registrar->SetFunction(0x83641068, sub_83641068);
30:   registrar->SetFunction(0x83641070, sub_83641070);
31:   registrar->SetFunction(0x83641078, sub_83641078);
32:   registrar->SetFunction(0x836410C0, sub_836410C0);
33:   registrar->SetFunction(0x836410D0, sub_836410D0);
34:   registrar->SetFunction(0x83641108, sub_83641108);
35:   registrar->SetFunction(0x83641120, sub_83641120);
36:   registrar->SetFunction(0x83641148, sub_83641148);
37:   registrar->SetFunction(0x836411C0, sub_836411C0);
38:   registrar->SetFunction(0x83641238, sub_83641238);
39:   registrar->SetFunction(0x836412F0, sub_836412F0);
40:   registrar->SetFunction(0x83641328, sub_83641328);
41:   registrar->SetFunction(0x83641358, sub_83641358);
42:   registrar->SetFunction(0x83641438, sub_83641438);
43:   registrar->SetFunction(0x83641510, sub_83641510);
44:   registrar->SetFunction(0x83641518, sub_83641518);
45:   registrar->SetFunction(0x83641668, sub_83641668);
46:   registrar->SetFunction(0x83641730, sub_83641730);
47:   registrar->SetFunction(0x83641738, sub_83641738);
48:   registrar->SetFunction(0x83641810, sub_83641810);
49:   registrar->SetFunction(0x836418D8, sub_836418D8);
50:   registrar->SetFunction(0x836418E0, sub_836418E0);
51:   registrar->SetFunction(0x83641B28, sub_83641B28);
52:   registrar->SetFunction(0x83641B90, sub_83641B90);
53:   registrar->SetFunction(0x83641C58, sub_83641C58);
54:   registrar->SetFunction(0x83641E48, sub_83641E48);
55:   registrar->SetFunction(0x83641FC8, sub_83641FC8);
56:   registrar->SetFunction(0x83642148, sub_83642148);
57:   registrar->SetFunction(0x83642200, sub_83642200);
58:   registrar->SetFunction(0x83642250, sub_83642250);
59:   registrar->SetFunction(0x83642258, sub_83642258);
60:   registrar->SetFunction(0x83642260, sub_83642260);
61:   registrar->SetFunction(0x83642268, sub_83642268);
62:   registrar->SetFunction(0x83642270, sub_83642270);
63:   registrar->SetFunction(0x83642278, sub_83642278);
64:   registrar->SetFunction(0x83642290, sub_83642290);
65:   registrar->SetFunction(0x83642328, sub_83642328);
66:   registrar->SetFunction(0x83642340, sub_83642340);
67:   registrar->SetFunction(0x83642360, sub_83642360);
68:   registrar->SetFunction(0x83642378, sub_83642378);
69:   registrar->SetFunction(0x83642380, sub_83642380);
70:   registrar->SetFunction(0x83642390, sub_83642390);
71:   registrar->SetFunction(0x83642398, sub_83642398);
72:   registrar->SetFunction(0x836423C8, sub_836423C8);
73:   registrar->SetFunction(0x836423F8, sub_836423F8);
74:   registrar->SetFunction(0x83642430, sub_83642430);
75:   registrar->SetFunction(0x83642468, sub_83642468);
76:   registrar->SetFunction(0x83642498, sub_83642498);
77:   registrar->SetFunction(0x836424E8, sub_836424E8);
78:   registrar->SetFunction(0x83642538, sub_83642538);
79:   registrar->SetFunction(0x83642588, sub_83642588);
80:   registrar->SetFunction(0x836425A0, sub_836425A0);
81:   registrar->SetFunction(0x836425B8, sub_836425B8);
82:   registrar->SetFunction(0x836425D0, sub_836425D0);
83:   registrar->SetFunction(0x836425E8, sub_836425E8);
84:   registrar->SetFunction(0x83642600, sub_83642600);
85:   registrar->SetFunction(0x83642618, sub_83642618);
86:   registrar->SetFunction(0x83642628, sub_83642628);
87:   registrar->SetFunction(0x83642630, sub_83642630);
88:   registrar->SetFunction(0x83642690, sub_83642690);
89:   registrar->SetFunction(0x836426E8, sub_836426E8);
90:   registrar->SetFunction(0x83642778, sub_83642778);
91:   registrar->SetFunction(0x83642860, sub_83642860);
92:   registrar->SetFunction(0x83642968, sub_83642968);
93:   registrar->SetFunction(0x83642990, sub_83642990);
94:   registrar->SetFunction(0x836429B8, sub_836429B8);
95:   registrar->SetFunction(0x836429D0, sub_836429D0);
96:   registrar->SetFunction(0x83642A40, sub_83642A40);
97:   registrar->SetFunction(0x83642A58, sub_83642A58);
98:   registrar->SetFunction(0x83642A70, sub_83642A70);
99:   registrar->SetFunction(0x83642A88, sub_83642A88);
100:   registrar->SetFunction(0x83642AA0, sub_83642AA0);
Additional matching lines: 0; printed at most 60.

=== MODULE dlljulius ===
Direct files: 5
harmonyrecomp_init.cpp (28098 bytes)
harmonyrecomp_init.h (46032 bytes)
harmonyrecomp_recomp.0.cpp (2061174 bytes)
harmonyrecomp_register.cpp (46719 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 895; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x832E0000, sub_832E0000 },
21: 	{ 0x832E0070, sub_832E0070 },
22: 	{ 0x832E00D8, sub_832E00D8 },
23: 	{ 0x832E00F8, sub_832E00F8 },
24: 	{ 0x832E1238, sub_832E1238 },
25: 	{ 0x832E1240, sub_832E1240 },
26: 	{ 0x832E1290, sub_832E1290 },
27: 	{ 0x832E1298, sub_832E1298 },
28: 	{ 0x832E12F8, sub_832E12F8 },
29: 	{ 0x832E1308, sub_832E1308 },
30: 	{ 0x832E1340, sub_832E1340 },
31: 	{ 0x832E1358, sub_832E1358 },
32: 	{ 0x832E1380, sub_832E1380 },
33: 	{ 0x832E13F8, sub_832E13F8 },
34: 	{ 0x832E1470, sub_832E1470 },
35: 	{ 0x832E1570, sub_832E1570 },
36: 	{ 0x832E1650, sub_832E1650 },
37: 	{ 0x832E1688, sub_832E1688 },
38: 	{ 0x832E16A8, sub_832E16A8 },
39: 	{ 0x832E16D8, sub_832E16D8 },
40: 	{ 0x832E16E0, sub_832E16E0 },
41: 	{ 0x832E1748, sub_832E1748 },
42: 	{ 0x832E17D8, sub_832E17D8 },
43: 	{ 0x832E18D8, sub_832E18D8 },
44: 	{ 0x832E19A0, sub_832E19A0 },
45: 	{ 0x832E1A08, sub_832E1A08 },
46: 	{ 0x832E1B58, sub_832E1B58 },
47: 	{ 0x832E1C20, sub_832E1C20 },
48: 	{ 0x832E1C88, sub_832E1C88 },
49: 	{ 0x832E1D98, sub_832E1D98 },
50: 	{ 0x832E1E60, sub_832E1E60 },
51: 	{ 0x832E1EE8, sub_832E1EE8 },
52: 	{ 0x832E21F0, sub_832E21F0 },
53: 	{ 0x832E2538, sub_832E2538 },
54: 	{ 0x832E25E8, sub_832E25E8 },
55: 	{ 0x832E2750, sub_832E2750 },
56: 	{ 0x832E2758, sub_832E2758 },
57: 	{ 0x832E2888, sub_832E2888 },
58: 	{ 0x832E2A10, sub_832E2A10 },
59: 	{ 0x832E2B10, sub_832E2B10 },
60: 	{ 0x832E2C20, sub_832E2C20 },
61: 	{ 0x832E2E28, sub_832E2E28 },
62: 	{ 0x832E33C0, sub_832E33C0 },
63: 	{ 0x832E33F0, sub_832E33F0 },
64: 	{ 0x832E37D8, sub_832E37D8 },
65: 	{ 0x832E3898, sub_832E3898 },
66: 	{ 0x832E39A0, sub_832E39A0 },
67: 	{ 0x832E3BE8, sub_832E3BE8 },
68: 	{ 0x832E3CB0, sub_832E3CB0 },
69: 	{ 0x832E3EA0, sub_832E3EA0 },
70: 	{ 0x832E4020, sub_832E4020 },
71: 	{ 0x832E41A0, sub_832E41A0 },
72: 	{ 0x832E4258, sub_832E4258 },
73: 	{ 0x832E42A8, sub_832E42A8 },
74: 	{ 0x832E42B0, sub_832E42B0 },
75: 	{ 0x832E42B8, sub_832E42B8 },
76: 	{ 0x832E42C0, sub_832E42C0 },
77: 	{ 0x832E42C8, sub_832E42C8 },
78: 	{ 0x832E42D0, sub_832E42D0 },
79: 	{ 0x832E42E8, sub_832E42E8 },
80: 	{ 0x832E4380, sub_832E4380 },
81: 	{ 0x832E4398, sub_832E4398 },
82: 	{ 0x832E43B8, sub_832E43B8 },
83: 	{ 0x832E43D0, sub_832E43D0 },
84: 	{ 0x832E43D8, sub_832E43D8 },
85: 	{ 0x832E43E8, sub_832E43E8 },
86: 	{ 0x832E43F0, sub_832E43F0 },
87: 	{ 0x832E4420, sub_832E4420 },
88: 	{ 0x832E4450, sub_832E4450 },
89: 	{ 0x832E4488, sub_832E4488 },
90: 	{ 0x832E44C0, sub_832E44C0 },
91: 	{ 0x832E44F0, sub_832E44F0 },
92: 	{ 0x832E4540, sub_832E4540 },
93: 	{ 0x832E4590, sub_832E4590 },
94: 	{ 0x832E45E0, sub_832E45E0 },
95: 	{ 0x832E45F8, sub_832E45F8 },
96: 	{ 0x832E4610, sub_832E4610 },
97: 	{ 0x832E4628, sub_832E4628 },
98: 	{ 0x832E4640, sub_832E4640 },
99: 	{ 0x832E4658, sub_832E4658 },
100: 	{ 0x832E4670, sub_832E4670 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1228; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x832D0000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x832E0000ull
15: #define REX_CODE_SIZE 0x1E144ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 898; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x832E0000, sub_832E0000);
25:   registrar->SetFunction(0x832E0070, sub_832E0070);
26:   registrar->SetFunction(0x832E00D8, sub_832E00D8);
27:   registrar->SetFunction(0x832E00F8, sub_832E00F8);
28:   registrar->SetFunction(0x832E1238, sub_832E1238);
29:   registrar->SetFunction(0x832E1240, sub_832E1240);
30:   registrar->SetFunction(0x832E1290, sub_832E1290);
31:   registrar->SetFunction(0x832E1298, sub_832E1298);
32:   registrar->SetFunction(0x832E12F8, sub_832E12F8);
33:   registrar->SetFunction(0x832E1308, sub_832E1308);
34:   registrar->SetFunction(0x832E1340, sub_832E1340);
35:   registrar->SetFunction(0x832E1358, sub_832E1358);
36:   registrar->SetFunction(0x832E1380, sub_832E1380);
37:   registrar->SetFunction(0x832E13F8, sub_832E13F8);
38:   registrar->SetFunction(0x832E1470, sub_832E1470);
39:   registrar->SetFunction(0x832E1570, sub_832E1570);
40:   registrar->SetFunction(0x832E1650, sub_832E1650);
41:   registrar->SetFunction(0x832E1688, sub_832E1688);
42:   registrar->SetFunction(0x832E16A8, sub_832E16A8);
43:   registrar->SetFunction(0x832E16D8, sub_832E16D8);
44:   registrar->SetFunction(0x832E16E0, sub_832E16E0);
45:   registrar->SetFunction(0x832E1748, sub_832E1748);
46:   registrar->SetFunction(0x832E17D8, sub_832E17D8);
47:   registrar->SetFunction(0x832E18D8, sub_832E18D8);
48:   registrar->SetFunction(0x832E19A0, sub_832E19A0);
49:   registrar->SetFunction(0x832E1A08, sub_832E1A08);
50:   registrar->SetFunction(0x832E1B58, sub_832E1B58);
51:   registrar->SetFunction(0x832E1C20, sub_832E1C20);
52:   registrar->SetFunction(0x832E1C88, sub_832E1C88);
53:   registrar->SetFunction(0x832E1D98, sub_832E1D98);
54:   registrar->SetFunction(0x832E1E60, sub_832E1E60);
55:   registrar->SetFunction(0x832E1EE8, sub_832E1EE8);
56:   registrar->SetFunction(0x832E21F0, sub_832E21F0);
57:   registrar->SetFunction(0x832E2538, sub_832E2538);
58:   registrar->SetFunction(0x832E25E8, sub_832E25E8);
59:   registrar->SetFunction(0x832E2750, sub_832E2750);
60:   registrar->SetFunction(0x832E2758, sub_832E2758);
61:   registrar->SetFunction(0x832E2888, sub_832E2888);
62:   registrar->SetFunction(0x832E2A10, sub_832E2A10);
63:   registrar->SetFunction(0x832E2B10, sub_832E2B10);
64:   registrar->SetFunction(0x832E2C20, sub_832E2C20);
65:   registrar->SetFunction(0x832E2E28, sub_832E2E28);
66:   registrar->SetFunction(0x832E33C0, sub_832E33C0);
67:   registrar->SetFunction(0x832E33F0, sub_832E33F0);
68:   registrar->SetFunction(0x832E37D8, sub_832E37D8);
69:   registrar->SetFunction(0x832E3898, sub_832E3898);
70:   registrar->SetFunction(0x832E39A0, sub_832E39A0);
71:   registrar->SetFunction(0x832E3BE8, sub_832E3BE8);
72:   registrar->SetFunction(0x832E3CB0, sub_832E3CB0);
73:   registrar->SetFunction(0x832E3EA0, sub_832E3EA0);
74:   registrar->SetFunction(0x832E4020, sub_832E4020);
75:   registrar->SetFunction(0x832E41A0, sub_832E41A0);
76:   registrar->SetFunction(0x832E4258, sub_832E4258);
77:   registrar->SetFunction(0x832E42A8, sub_832E42A8);
78:   registrar->SetFunction(0x832E42B0, sub_832E42B0);
79:   registrar->SetFunction(0x832E42B8, sub_832E42B8);
80:   registrar->SetFunction(0x832E42C0, sub_832E42C0);
81:   registrar->SetFunction(0x832E42C8, sub_832E42C8);
82:   registrar->SetFunction(0x832E42D0, sub_832E42D0);
83:   registrar->SetFunction(0x832E42E8, sub_832E42E8);
84:   registrar->SetFunction(0x832E4380, sub_832E4380);
85:   registrar->SetFunction(0x832E4398, sub_832E4398);
86:   registrar->SetFunction(0x832E43B8, sub_832E43B8);
87:   registrar->SetFunction(0x832E43D0, sub_832E43D0);
88:   registrar->SetFunction(0x832E43D8, sub_832E43D8);
89:   registrar->SetFunction(0x832E43E8, sub_832E43E8);
90:   registrar->SetFunction(0x832E43F0, sub_832E43F0);
91:   registrar->SetFunction(0x832E4420, sub_832E4420);
92:   registrar->SetFunction(0x832E4450, sub_832E4450);
93:   registrar->SetFunction(0x832E4488, sub_832E4488);
94:   registrar->SetFunction(0x832E44C0, sub_832E44C0);
95:   registrar->SetFunction(0x832E44F0, sub_832E44F0);
96:   registrar->SetFunction(0x832E4540, sub_832E4540);
97:   registrar->SetFunction(0x832E4590, sub_832E4590);
98:   registrar->SetFunction(0x832E45E0, sub_832E45E0);
99:   registrar->SetFunction(0x832E45F8, sub_832E45F8);
100:   registrar->SetFunction(0x832E4610, sub_832E4610);
Additional matching lines: 0; printed at most 60.

=== MODULE dllrichter ===
Direct files: 5
harmonyrecomp_init.cpp (27757 bytes)
harmonyrecomp_init.h (45680 bytes)
harmonyrecomp_recomp.0.cpp (2042213 bytes)
harmonyrecomp_register.cpp (46147 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 884; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x83370000, sub_83370000 },
21: 	{ 0x83370008, sub_83370008 },
22: 	{ 0x83370078, sub_83370078 },
23: 	{ 0x833700E0, sub_833700E0 },
24: 	{ 0x83370100, sub_83370100 },
25: 	{ 0x83371358, sub_83371358 },
26: 	{ 0x833713D0, sub_833713D0 },
27: 	{ 0x83371420, sub_83371420 },
28: 	{ 0x83371428, sub_83371428 },
29: 	{ 0x83371488, sub_83371488 },
30: 	{ 0x833714A0, sub_833714A0 },
31: 	{ 0x833714D8, sub_833714D8 },
32: 	{ 0x833714F0, sub_833714F0 },
33: 	{ 0x83371518, sub_83371518 },
34: 	{ 0x83371590, sub_83371590 },
35: 	{ 0x83371660, sub_83371660 },
36: 	{ 0x83371680, sub_83371680 },
37: 	{ 0x833716B0, sub_833716B0 },
38: 	{ 0x833716F8, sub_833716F8 },
39: 	{ 0x83371788, sub_83371788 },
40: 	{ 0x83371810, sub_83371810 },
41: 	{ 0x833718D0, sub_833718D0 },
42: 	{ 0x83371988, sub_83371988 },
43: 	{ 0x83371A48, sub_83371A48 },
44: 	{ 0x83371AD8, sub_83371AD8 },
45: 	{ 0x83371B40, sub_83371B40 },
46: 	{ 0x83371CA0, sub_83371CA0 },
47: 	{ 0x83371D28, sub_83371D28 },
48: 	{ 0x83371D90, sub_83371D90 },
49: 	{ 0x83371E58, sub_83371E58 },
50: 	{ 0x83371EC8, sub_83371EC8 },
51: 	{ 0x83371F50, sub_83371F50 },
52: 	{ 0x833720D0, sub_833720D0 },
53: 	{ 0x833723A8, sub_833723A8 },
54: 	{ 0x83372408, sub_83372408 },
55: 	{ 0x83372418, sub_83372418 },
56: 	{ 0x83372420, sub_83372420 },
57: 	{ 0x83372490, sub_83372490 },
58: 	{ 0x833724A0, sub_833724A0 },
59: 	{ 0x833724A8, sub_833724A8 },
60: 	{ 0x83372528, sub_83372528 },
61: 	{ 0x833725A8, sub_833725A8 },
62: 	{ 0x833725C0, sub_833725C0 },
63: 	{ 0x83372640, sub_83372640 },
64: 	{ 0x83372658, sub_83372658 },
65: 	{ 0x833726D8, sub_833726D8 },
66: 	{ 0x833726F0, sub_833726F0 },
67: 	{ 0x83372770, sub_83372770 },
68: 	{ 0x833727F0, sub_833727F0 },
69: 	{ 0x83372800, sub_83372800 },
70: 	{ 0x83372808, sub_83372808 },
71: 	{ 0x83372818, sub_83372818 },
72: 	{ 0x83372820, sub_83372820 },
73: 	{ 0x83372880, sub_83372880 },
74: 	{ 0x833728E0, sub_833728E0 },
75: 	{ 0x83372940, sub_83372940 },
76: 	{ 0x833729A0, sub_833729A0 },
77: 	{ 0x83372A00, sub_83372A00 },
78: 	{ 0x83372B78, sub_83372B78 },
79: 	{ 0x83372E20, sub_83372E20 },
80: 	{ 0x83372EA8, sub_83372EA8 },
81: 	{ 0x83372F50, sub_83372F50 },
82: 	{ 0x833730C0, sub_833730C0 },
83: 	{ 0x833732B0, sub_833732B0 },
84: 	{ 0x83373330, sub_83373330 },
85: 	{ 0x833734C0, sub_833734C0 },
86: 	{ 0x833736E0, sub_833736E0 },
87: 	{ 0x83373780, sub_83373780 },
88: 	{ 0x83373848, sub_83373848 },
89: 	{ 0x833738A8, sub_833738A8 },
90: 	{ 0x83373A08, sub_83373A08 },
91: 	{ 0x83373B18, sub_83373B18 },
92: 	{ 0x83373B78, sub_83373B78 },
93: 	{ 0x83373BD8, sub_83373BD8 },
94: 	{ 0x83373CE0, sub_83373CE0 },
95: 	{ 0x83373DF0, sub_83373DF0 },
96: 	{ 0x83373E50, sub_83373E50 },
97: 	{ 0x83373EB0, sub_83373EB0 },
98: 	{ 0x83373F10, sub_83373F10 },
99: 	{ 0x83374158, sub_83374158 },
100: 	{ 0x83374220, sub_83374220 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1217; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x83360000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x83370000ull
15: #define REX_CODE_SIZE 0x1E594ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 887; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x83370000, sub_83370000);
25:   registrar->SetFunction(0x83370008, sub_83370008);
26:   registrar->SetFunction(0x83370078, sub_83370078);
27:   registrar->SetFunction(0x833700E0, sub_833700E0);
28:   registrar->SetFunction(0x83370100, sub_83370100);
29:   registrar->SetFunction(0x83371358, sub_83371358);
30:   registrar->SetFunction(0x833713D0, sub_833713D0);
31:   registrar->SetFunction(0x83371420, sub_83371420);
32:   registrar->SetFunction(0x83371428, sub_83371428);
33:   registrar->SetFunction(0x83371488, sub_83371488);
34:   registrar->SetFunction(0x833714A0, sub_833714A0);
35:   registrar->SetFunction(0x833714D8, sub_833714D8);
36:   registrar->SetFunction(0x833714F0, sub_833714F0);
37:   registrar->SetFunction(0x83371518, sub_83371518);
38:   registrar->SetFunction(0x83371590, sub_83371590);
39:   registrar->SetFunction(0x83371660, sub_83371660);
40:   registrar->SetFunction(0x83371680, sub_83371680);
41:   registrar->SetFunction(0x833716B0, sub_833716B0);
42:   registrar->SetFunction(0x833716F8, sub_833716F8);
43:   registrar->SetFunction(0x83371788, sub_83371788);
44:   registrar->SetFunction(0x83371810, sub_83371810);
45:   registrar->SetFunction(0x833718D0, sub_833718D0);
46:   registrar->SetFunction(0x83371988, sub_83371988);
47:   registrar->SetFunction(0x83371A48, sub_83371A48);
48:   registrar->SetFunction(0x83371AD8, sub_83371AD8);
49:   registrar->SetFunction(0x83371B40, sub_83371B40);
50:   registrar->SetFunction(0x83371CA0, sub_83371CA0);
51:   registrar->SetFunction(0x83371D28, sub_83371D28);
52:   registrar->SetFunction(0x83371D90, sub_83371D90);
53:   registrar->SetFunction(0x83371E58, sub_83371E58);
54:   registrar->SetFunction(0x83371EC8, sub_83371EC8);
55:   registrar->SetFunction(0x83371F50, sub_83371F50);
56:   registrar->SetFunction(0x833720D0, sub_833720D0);
57:   registrar->SetFunction(0x833723A8, sub_833723A8);
58:   registrar->SetFunction(0x83372408, sub_83372408);
59:   registrar->SetFunction(0x83372418, sub_83372418);
60:   registrar->SetFunction(0x83372420, sub_83372420);
61:   registrar->SetFunction(0x83372490, sub_83372490);
62:   registrar->SetFunction(0x833724A0, sub_833724A0);
63:   registrar->SetFunction(0x833724A8, sub_833724A8);
64:   registrar->SetFunction(0x83372528, sub_83372528);
65:   registrar->SetFunction(0x833725A8, sub_833725A8);
66:   registrar->SetFunction(0x833725C0, sub_833725C0);
67:   registrar->SetFunction(0x83372640, sub_83372640);
68:   registrar->SetFunction(0x83372658, sub_83372658);
69:   registrar->SetFunction(0x833726D8, sub_833726D8);
70:   registrar->SetFunction(0x833726F0, sub_833726F0);
71:   registrar->SetFunction(0x83372770, sub_83372770);
72:   registrar->SetFunction(0x833727F0, sub_833727F0);
73:   registrar->SetFunction(0x83372800, sub_83372800);
74:   registrar->SetFunction(0x83372808, sub_83372808);
75:   registrar->SetFunction(0x83372818, sub_83372818);
76:   registrar->SetFunction(0x83372820, sub_83372820);
77:   registrar->SetFunction(0x83372880, sub_83372880);
78:   registrar->SetFunction(0x833728E0, sub_833728E0);
79:   registrar->SetFunction(0x83372940, sub_83372940);
80:   registrar->SetFunction(0x833729A0, sub_833729A0);
81:   registrar->SetFunction(0x83372A00, sub_83372A00);
82:   registrar->SetFunction(0x83372B78, sub_83372B78);
83:   registrar->SetFunction(0x83372E20, sub_83372E20);
84:   registrar->SetFunction(0x83372EA8, sub_83372EA8);
85:   registrar->SetFunction(0x83372F50, sub_83372F50);
86:   registrar->SetFunction(0x833730C0, sub_833730C0);
87:   registrar->SetFunction(0x833732B0, sub_833732B0);
88:   registrar->SetFunction(0x83373330, sub_83373330);
89:   registrar->SetFunction(0x833734C0, sub_833734C0);
90:   registrar->SetFunction(0x833736E0, sub_833736E0);
91:   registrar->SetFunction(0x83373780, sub_83373780);
92:   registrar->SetFunction(0x83373848, sub_83373848);
93:   registrar->SetFunction(0x833738A8, sub_833738A8);
94:   registrar->SetFunction(0x83373A08, sub_83373A08);
95:   registrar->SetFunction(0x83373B18, sub_83373B18);
96:   registrar->SetFunction(0x83373B78, sub_83373B78);
97:   registrar->SetFunction(0x83373BD8, sub_83373BD8);
98:   registrar->SetFunction(0x83373CE0, sub_83373CE0);
99:   registrar->SetFunction(0x83373DF0, sub_83373DF0);
100:   registrar->SetFunction(0x83373E50, sub_83373E50);
Additional matching lines: 0; printed at most 60.

=== MODULE dllmaria ===
Direct files: 5
harmonyrecomp_init.cpp (27664 bytes)
harmonyrecomp_init.h (45584 bytes)
harmonyrecomp_recomp.0.cpp (1950379 bytes)
harmonyrecomp_register.cpp (45991 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 881; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x83490000, sub_83490000 },
21: 	{ 0x83490070, sub_83490070 },
22: 	{ 0x834900D8, sub_834900D8 },
23: 	{ 0x834900F8, sub_834900F8 },
24: 	{ 0x834911C0, sub_834911C0 },
25: 	{ 0x834911C8, sub_834911C8 },
26: 	{ 0x83491218, sub_83491218 },
27: 	{ 0x83491220, sub_83491220 },
28: 	{ 0x83491228, sub_83491228 },
29: 	{ 0x83491270, sub_83491270 },
30: 	{ 0x83491288, sub_83491288 },
31: 	{ 0x834912C0, sub_834912C0 },
32: 	{ 0x834912D8, sub_834912D8 },
33: 	{ 0x83491300, sub_83491300 },
34: 	{ 0x83491378, sub_83491378 },
35: 	{ 0x834913F0, sub_834913F0 },
36: 	{ 0x83491480, sub_83491480 },
37: 	{ 0x834914A0, sub_834914A0 },
38: 	{ 0x834914D0, sub_834914D0 },
39: 	{ 0x834914D8, sub_834914D8 },
40: 	{ 0x834915D0, sub_834915D0 },
41: 	{ 0x83491678, sub_83491678 },
42: 	{ 0x8349168C, sub_8349168C },
43: 	{ 0x83491690, sub_83491690 },
44: 	{ 0x834917D8, sub_834917D8 },
45: 	{ 0x834917E8, sub_834917E8 },
46: 	{ 0x834917F0, sub_834917F0 },
47: 	{ 0x834917F8, sub_834917F8 },
48: 	{ 0x834918E0, sub_834918E0 },
49: 	{ 0x834918F0, sub_834918F0 },
50: 	{ 0x834918F8, sub_834918F8 },
51: 	{ 0x83491900, sub_83491900 },
52: 	{ 0x83491958, sub_83491958 },
53: 	{ 0x83491A10, sub_83491A10 },
54: 	{ 0x83491B70, sub_83491B70 },
55: 	{ 0x83491B78, sub_83491B78 },
56: 	{ 0x83491B88, sub_83491B88 },
57: 	{ 0x83491B90, sub_83491B90 },
58: 	{ 0x83491BE8, sub_83491BE8 },
59: 	{ 0x83491C40, sub_83491C40 },
60: 	{ 0x83491D28, sub_83491D28 },
61: 	{ 0x83491E78, sub_83491E78 },
62: 	{ 0x83491F48, sub_83491F48 },
63: 	{ 0x83491F50, sub_83491F50 },
64: 	{ 0x83492060, sub_83492060 },
65: 	{ 0x83492110, sub_83492110 },
66: 	{ 0x83492188, sub_83492188 },
67: 	{ 0x834921E8, sub_834921E8 },
68: 	{ 0x83492200, sub_83492200 },
69: 	{ 0x83492250, sub_83492250 },
70: 	{ 0x834922A0, sub_834922A0 },
71: 	{ 0x834922B8, sub_834922B8 },
72: 	{ 0x83492308, sub_83492308 },
73: 	{ 0x83492358, sub_83492358 },
74: 	{ 0x83492368, sub_83492368 },
75: 	{ 0x83492370, sub_83492370 },
76: 	{ 0x83492380, sub_83492380 },
77: 	{ 0x83492388, sub_83492388 },
78: 	{ 0x834923E0, sub_834923E0 },
79: 	{ 0x83492438, sub_83492438 },
80: 	{ 0x83492490, sub_83492490 },
81: 	{ 0x834924C8, sub_834924C8 },
82: 	{ 0x834924D8, sub_834924D8 },
83: 	{ 0x834924E0, sub_834924E0 },
84: 	{ 0x83492538, sub_83492538 },
85: 	{ 0x83492590, sub_83492590 },
86: 	{ 0x834925E8, sub_834925E8 },
87: 	{ 0x83492648, sub_83492648 },
88: 	{ 0x834926A0, sub_834926A0 },
89: 	{ 0x834926F8, sub_834926F8 },
90: 	{ 0x83492750, sub_83492750 },
91: 	{ 0x834927A8, sub_834927A8 },
92: 	{ 0x834929F0, sub_834929F0 },
93: 	{ 0x83492AB8, sub_83492AB8 },
94: 	{ 0x83492CA8, sub_83492CA8 },
95: 	{ 0x83492E28, sub_83492E28 },
96: 	{ 0x83492FA8, sub_83492FA8 },
97: 	{ 0x83493060, sub_83493060 },
98: 	{ 0x834930B0, sub_834930B0 },
99: 	{ 0x834930B8, sub_834930B8 },
100: 	{ 0x834930C0, sub_834930C0 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1214; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x83480000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x83490000ull
15: #define REX_CODE_SIZE 0x1CFC4ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 884; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x83490000, sub_83490000);
25:   registrar->SetFunction(0x83490070, sub_83490070);
26:   registrar->SetFunction(0x834900D8, sub_834900D8);
27:   registrar->SetFunction(0x834900F8, sub_834900F8);
28:   registrar->SetFunction(0x834911C0, sub_834911C0);
29:   registrar->SetFunction(0x834911C8, sub_834911C8);
30:   registrar->SetFunction(0x83491218, sub_83491218);
31:   registrar->SetFunction(0x83491220, sub_83491220);
32:   registrar->SetFunction(0x83491228, sub_83491228);
33:   registrar->SetFunction(0x83491270, sub_83491270);
34:   registrar->SetFunction(0x83491288, sub_83491288);
35:   registrar->SetFunction(0x834912C0, sub_834912C0);
36:   registrar->SetFunction(0x834912D8, sub_834912D8);
37:   registrar->SetFunction(0x83491300, sub_83491300);
38:   registrar->SetFunction(0x83491378, sub_83491378);
39:   registrar->SetFunction(0x834913F0, sub_834913F0);
40:   registrar->SetFunction(0x83491480, sub_83491480);
41:   registrar->SetFunction(0x834914A0, sub_834914A0);
42:   registrar->SetFunction(0x834914D0, sub_834914D0);
43:   registrar->SetFunction(0x834914D8, sub_834914D8);
44:   registrar->SetFunction(0x834915D0, sub_834915D0);
45:   registrar->SetFunction(0x83491678, sub_83491678);
46:   registrar->SetFunction(0x8349168C, sub_8349168C);
47:   registrar->SetFunction(0x83491690, sub_83491690);
48:   registrar->SetFunction(0x834917D8, sub_834917D8);
49:   registrar->SetFunction(0x834917E8, sub_834917E8);
50:   registrar->SetFunction(0x834917F0, sub_834917F0);
51:   registrar->SetFunction(0x834917F8, sub_834917F8);
52:   registrar->SetFunction(0x834918E0, sub_834918E0);
53:   registrar->SetFunction(0x834918F0, sub_834918F0);
54:   registrar->SetFunction(0x834918F8, sub_834918F8);
55:   registrar->SetFunction(0x83491900, sub_83491900);
56:   registrar->SetFunction(0x83491958, sub_83491958);
57:   registrar->SetFunction(0x83491A10, sub_83491A10);
58:   registrar->SetFunction(0x83491B70, sub_83491B70);
59:   registrar->SetFunction(0x83491B78, sub_83491B78);
60:   registrar->SetFunction(0x83491B88, sub_83491B88);
61:   registrar->SetFunction(0x83491B90, sub_83491B90);
62:   registrar->SetFunction(0x83491BE8, sub_83491BE8);
63:   registrar->SetFunction(0x83491C40, sub_83491C40);
64:   registrar->SetFunction(0x83491D28, sub_83491D28);
65:   registrar->SetFunction(0x83491E78, sub_83491E78);
66:   registrar->SetFunction(0x83491F48, sub_83491F48);
67:   registrar->SetFunction(0x83491F50, sub_83491F50);
68:   registrar->SetFunction(0x83492060, sub_83492060);
69:   registrar->SetFunction(0x83492110, sub_83492110);
70:   registrar->SetFunction(0x83492188, sub_83492188);
71:   registrar->SetFunction(0x834921E8, sub_834921E8);
72:   registrar->SetFunction(0x83492200, sub_83492200);
73:   registrar->SetFunction(0x83492250, sub_83492250);
74:   registrar->SetFunction(0x834922A0, sub_834922A0);
75:   registrar->SetFunction(0x834922B8, sub_834922B8);
76:   registrar->SetFunction(0x83492308, sub_83492308);
77:   registrar->SetFunction(0x83492358, sub_83492358);
78:   registrar->SetFunction(0x83492368, sub_83492368);
79:   registrar->SetFunction(0x83492370, sub_83492370);
80:   registrar->SetFunction(0x83492380, sub_83492380);
81:   registrar->SetFunction(0x83492388, sub_83492388);
82:   registrar->SetFunction(0x834923E0, sub_834923E0);
83:   registrar->SetFunction(0x83492438, sub_83492438);
84:   registrar->SetFunction(0x83492490, sub_83492490);
85:   registrar->SetFunction(0x834924C8, sub_834924C8);
86:   registrar->SetFunction(0x834924D8, sub_834924D8);
87:   registrar->SetFunction(0x834924E0, sub_834924E0);
88:   registrar->SetFunction(0x83492538, sub_83492538);
89:   registrar->SetFunction(0x83492590, sub_83492590);
90:   registrar->SetFunction(0x834925E8, sub_834925E8);
91:   registrar->SetFunction(0x83492648, sub_83492648);
92:   registrar->SetFunction(0x834926A0, sub_834926A0);
93:   registrar->SetFunction(0x834926F8, sub_834926F8);
94:   registrar->SetFunction(0x83492750, sub_83492750);
95:   registrar->SetFunction(0x834927A8, sub_834927A8);
96:   registrar->SetFunction(0x834929F0, sub_834929F0);
97:   registrar->SetFunction(0x83492AB8, sub_83492AB8);
98:   registrar->SetFunction(0x83492CA8, sub_83492CA8);
99:   registrar->SetFunction(0x83492E28, sub_83492E28);
100:   registrar->SetFunction(0x83492FA8, sub_83492FA8);
Additional matching lines: 0; printed at most 60.

=== MODULE dllyoko ===
Direct files: 5
harmonyrecomp_init.cpp (26579 bytes)
harmonyrecomp_init.h (44464 bytes)
harmonyrecomp_recomp.0.cpp (1886511 bytes)
harmonyrecomp_register.cpp (44171 bytes)
sources.cmake (434 bytes)

--- Metadata: harmonyrecomp_init.cpp ---
Lines: 846; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: 
4: #include "harmonyrecomp_init.h"
5: 
6: 
7: 
8: const rex::PPCImageInfo PPCImageConfig = {
9:     .code_base = REX_CODE_BASE,
10:     .code_size = REX_CODE_SIZE,
11:     .image_base = REX_IMAGE_BASE,
12:     .image_size = REX_IMAGE_SIZE,
13:     .func_mappings = PPCFuncMappings,
14:     .rexcrt_heap = REXCRT_HEAP,
15: 
16:     .table_base = static_cast<u32>(REX_FUNC_TABLE_BASE),
17: };
18: 
19: PPCFuncMapping PPCFuncMappings[] = {
20: 	{ 0x83400000, sub_83400000 },
21: 	{ 0x83400070, sub_83400070 },
22: 	{ 0x83400090, sub_83400090 },
23: 	{ 0x83401000, sub_83401000 },
24: 	{ 0x83401008, sub_83401008 },
25: 	{ 0x83401058, sub_83401058 },
26: 	{ 0x83401060, sub_83401060 },
27: 	{ 0x83401068, sub_83401068 },
28: 	{ 0x834010B0, sub_834010B0 },
29: 	{ 0x834010C8, sub_834010C8 },
30: 	{ 0x83401100, sub_83401100 },
31: 	{ 0x83401118, sub_83401118 },
32: 	{ 0x83401140, sub_83401140 },
33: 	{ 0x834011B8, sub_834011B8 },
34: 	{ 0x83401230, sub_83401230 },
35: 	{ 0x83401250, sub_83401250 },
36: 	{ 0x83401280, sub_83401280 },
37: 	{ 0x834012C0, sub_834012C0 },
38: 	{ 0x834012C8, sub_834012C8 },
39: 	{ 0x834013B0, sub_834013B0 },
40: 	{ 0x834013C0, sub_834013C0 },
41: 	{ 0x834013C8, sub_834013C8 },
42: 	{ 0x834013D0, sub_834013D0 },
43: 	{ 0x834014F8, sub_834014F8 },
44: 	{ 0x83401508, sub_83401508 },
45: 	{ 0x83401510, sub_83401510 },
46: 	{ 0x83401518, sub_83401518 },
47: 	{ 0x83401608, sub_83401608 },
48: 	{ 0x83401618, sub_83401618 },
49: 	{ 0x83401620, sub_83401620 },
50: 	{ 0x83401628, sub_83401628 },
51: 	{ 0x834016E0, sub_834016E0 },
52: 	{ 0x83401840, sub_83401840 },
53: 	{ 0x83401848, sub_83401848 },
54: 	{ 0x83401A90, sub_83401A90 },
55: 	{ 0x83401AF8, sub_83401AF8 },
56: 	{ 0x83401BC0, sub_83401BC0 },
57: 	{ 0x83401DB0, sub_83401DB0 },
58: 	{ 0x83401F30, sub_83401F30 },
59: 	{ 0x834020B0, sub_834020B0 },
60: 	{ 0x83402168, sub_83402168 },
61: 	{ 0x834021B8, sub_834021B8 },
62: 	{ 0x834021C0, sub_834021C0 },
63: 	{ 0x834021C8, sub_834021C8 },
64: 	{ 0x834021D0, sub_834021D0 },
65: 	{ 0x834021D8, sub_834021D8 },
66: 	{ 0x834021E0, sub_834021E0 },
67: 	{ 0x834021F8, sub_834021F8 },
68: 	{ 0x83402290, sub_83402290 },
69: 	{ 0x834022A8, sub_834022A8 },
70: 	{ 0x834022C8, sub_834022C8 },
71: 	{ 0x834022E0, sub_834022E0 },
72: 	{ 0x834022E8, sub_834022E8 },
73: 	{ 0x834022F8, sub_834022F8 },
74: 	{ 0x83402300, sub_83402300 },
75: 	{ 0x83402330, sub_83402330 },
76: 	{ 0x83402360, sub_83402360 },
77: 	{ 0x83402398, sub_83402398 },
78: 	{ 0x834023D0, sub_834023D0 },
79: 	{ 0x83402400, sub_83402400 },
80: 	{ 0x83402450, sub_83402450 },
81: 	{ 0x834024A0, sub_834024A0 },
82: 	{ 0x834024F0, sub_834024F0 },
83: 	{ 0x83402508, sub_83402508 },
84: 	{ 0x83402520, sub_83402520 },
85: 	{ 0x83402538, sub_83402538 },
86: 	{ 0x83402550, sub_83402550 },
87: 	{ 0x83402568, sub_83402568 },
88: 	{ 0x83402580, sub_83402580 },
89: 	{ 0x83402590, sub_83402590 },
90: 	{ 0x83402598, sub_83402598 },
91: 	{ 0x834025F8, sub_834025F8 },
92: 	{ 0x83402650, sub_83402650 },
93: 	{ 0x834026E0, sub_834026E0 },
94: 	{ 0x834027D0, sub_834027D0 },
95: 	{ 0x834028E0, sub_834028E0 },
96: 	{ 0x83402908, sub_83402908 },
97: 	{ 0x83402930, sub_83402930 },
98: 	{ 0x83402948, sub_83402948 },
99: 	{ 0x834029B8, sub_834029B8 },
100: 	{ 0x834029D0, sub_834029D0 },
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_init.h ---
Lines: 1179; first 100 lines:
1: // Generated by rexglue
2: // DO NOT EDIT - this file is auto-generated
3: #pragma once
4: 
5: //=============================================================================
6: // Project Configuration
7: //=============================================================================
8: 
9: #define REX_CONFIG_H_INCLUDED
10: 
11: 
12: #define REX_IMAGE_BASE 0x833F0000ull
13: #define REX_IMAGE_SIZE 0x80000ull
14: #define REX_CODE_BASE 0x83400000ull
15: #define REX_CODE_SIZE 0x1BFF4ull
16: #define REX_THUNK_RESERVE_SIZE 0x10000ull
17: // Guest address of this module's indirect-call table. Defaults to right
18: // after the image; define it for the module's target to move the table.
19: #ifndef REX_FUNC_TABLE_BASE
20: #define REX_FUNC_TABLE_BASE (REX_IMAGE_BASE + REX_IMAGE_SIZE)
21: #endif
22: 
23: #define REXCRT_HEAP 0
24: 
25: //=============================================================================
26: // SDK Headers
27: //=============================================================================
28: 
29: #include <rex/ppc.h>
30: #include <rex/image_info.h>
31: #include <rex/logging.h>
32: #include <rex/chrono/clock.h>
33: #include <rex/perf/counter.h>
34: #include <rex/thread/mutex.h>
35: #include <rex/system/mmio_handler.h>
36: 
37: #include <atomic>
38: #include <cassert>
39: #include <csetjmp>
40: #include <cstdlib>
41: #include <stdexcept>
42: #include <string_view>
43: #include <unordered_map>
44: 
45: //=============================================================================
46: // Image Info
47: //=============================================================================
48: 
49: extern const rex::PPCImageInfo PPCImageConfig;
50: extern PPCFuncMapping PPCFuncMappings[];
51: 
52: //=============================================================================
53: // Function Definition Macros
54: //=============================================================================
55: 
56: #define DECLARE_REX_FUNC(name) \
57:   REX_EXTERN(name);            \
58:   REX_EXTERN(__imp__##name)
59: 
60: #define DEFINE_REX_FUNC(name)                                  \
61:   __attribute__((alias("__imp__" #name))) REX_WEAK_FUNC(name); \
62:   REX_EXTERN(__imp__##name)
63: 
64: //=============================================================================
65: // Function Prologue
66: //=============================================================================
67: 
68: #if defined(REXGLUE_PROFILE_GUEST_FUNCTIONS) && defined(REXGLUE_ENABLE_PROFILING)
69: #include <tracy/Tracy.hpp>
70: #if defined(__clang__)
71: #define REX_FUNC_PROLOGUE()                     \
72:   __builtin_assume(((size_t)base & 0x1F) == 0); \
73:   ZoneNamedN(___tracy_guest_zone, __func__, true)
74: #elif defined(__GNUC__)
75: #define REX_FUNC_PROLOGUE()         \
76:   do {                              \
77:     if (((size_t)base & 0x1F) != 0) \
78:       __builtin_unreachable();      \
79:   } while (0);                      \
80:   ZoneNamedN(___tracy_guest_zone, __func__, true)
81: #else
82: #define REX_FUNC_PROLOGUE() ZoneNamedN(___tracy_guest_zone, __func__, true)
83: #endif
84: #else
85: #if defined(__clang__)
86: #define REX_FUNC_PROLOGUE() __builtin_assume(((size_t)base & 0x1F) == 0)
87: #elif defined(__GNUC__)
88: #define REX_FUNC_PROLOGUE()         \
89:   do {                              \
90:     if (((size_t)base & 0x1F) != 0) \
91:       __builtin_unreachable();      \
92:   } while (0)
93: #else
94: #define REX_FUNC_PROLOGUE() ((void)0)
95: #endif
96: #endif
97: 
98: //=============================================================================
99: // Memory Access
100: //=============================================================================
Additional matching lines: 0; printed at most 60.

--- Metadata: harmonyrecomp_register.cpp ---
Lines: 849; first 100 lines:
1: //=============================================================================
2: // ReXGlue Generated - harmonyrecomp Function Registration
3: //=============================================================================
4: 
5: #include "harmonyrecomp_init.h"
6: #include <rex/system/function_dispatcher.h>
7: 
8: 
9: #ifdef _WIN32
10: #define REX_MODULE_EXPORT __declspec(dllexport)
11: #else
12: #define REX_MODULE_EXPORT __attribute__((visibility("default")))
13: #endif
14: 
15: // Guest address of this module's indirect-call table (REX_FUNC_TABLE_BASE).
16: extern "C" REX_MODULE_EXPORT
17: uint32_t ReXModule_TableBase() {
18:   return static_cast<uint32_t>(REX_FUNC_TABLE_BASE);
19: }
20: 
21: extern "C" REX_MODULE_EXPORT
22: void ReXModule_Register(rex::runtime::IModuleRegistrar* registrar) {
23: 
24:   registrar->SetFunction(0x83400000, sub_83400000);
25:   registrar->SetFunction(0x83400070, sub_83400070);
26:   registrar->SetFunction(0x83400090, sub_83400090);
27:   registrar->SetFunction(0x83401000, sub_83401000);
28:   registrar->SetFunction(0x83401008, sub_83401008);
29:   registrar->SetFunction(0x83401058, sub_83401058);
30:   registrar->SetFunction(0x83401060, sub_83401060);
31:   registrar->SetFunction(0x83401068, sub_83401068);
32:   registrar->SetFunction(0x834010B0, sub_834010B0);
33:   registrar->SetFunction(0x834010C8, sub_834010C8);
34:   registrar->SetFunction(0x83401100, sub_83401100);
35:   registrar->SetFunction(0x83401118, sub_83401118);
36:   registrar->SetFunction(0x83401140, sub_83401140);
37:   registrar->SetFunction(0x834011B8, sub_834011B8);
38:   registrar->SetFunction(0x83401230, sub_83401230);
39:   registrar->SetFunction(0x83401250, sub_83401250);
40:   registrar->SetFunction(0x83401280, sub_83401280);
41:   registrar->SetFunction(0x834012C0, sub_834012C0);
42:   registrar->SetFunction(0x834012C8, sub_834012C8);
43:   registrar->SetFunction(0x834013B0, sub_834013B0);
44:   registrar->SetFunction(0x834013C0, sub_834013C0);
45:   registrar->SetFunction(0x834013C8, sub_834013C8);
46:   registrar->SetFunction(0x834013D0, sub_834013D0);
47:   registrar->SetFunction(0x834014F8, sub_834014F8);
48:   registrar->SetFunction(0x83401508, sub_83401508);
49:   registrar->SetFunction(0x83401510, sub_83401510);
50:   registrar->SetFunction(0x83401518, sub_83401518);
51:   registrar->SetFunction(0x83401608, sub_83401608);
52:   registrar->SetFunction(0x83401618, sub_83401618);
53:   registrar->SetFunction(0x83401620, sub_83401620);
54:   registrar->SetFunction(0x83401628, sub_83401628);
55:   registrar->SetFunction(0x834016E0, sub_834016E0);
56:   registrar->SetFunction(0x83401840, sub_83401840);
57:   registrar->SetFunction(0x83401848, sub_83401848);
58:   registrar->SetFunction(0x83401A90, sub_83401A90);
59:   registrar->SetFunction(0x83401AF8, sub_83401AF8);
60:   registrar->SetFunction(0x83401BC0, sub_83401BC0);
61:   registrar->SetFunction(0x83401DB0, sub_83401DB0);
62:   registrar->SetFunction(0x83401F30, sub_83401F30);
63:   registrar->SetFunction(0x834020B0, sub_834020B0);
64:   registrar->SetFunction(0x83402168, sub_83402168);
65:   registrar->SetFunction(0x834021B8, sub_834021B8);
66:   registrar->SetFunction(0x834021C0, sub_834021C0);
67:   registrar->SetFunction(0x834021C8, sub_834021C8);
68:   registrar->SetFunction(0x834021D0, sub_834021D0);
69:   registrar->SetFunction(0x834021D8, sub_834021D8);
70:   registrar->SetFunction(0x834021E0, sub_834021E0);
71:   registrar->SetFunction(0x834021F8, sub_834021F8);
72:   registrar->SetFunction(0x83402290, sub_83402290);
73:   registrar->SetFunction(0x834022A8, sub_834022A8);
74:   registrar->SetFunction(0x834022C8, sub_834022C8);
75:   registrar->SetFunction(0x834022E0, sub_834022E0);
76:   registrar->SetFunction(0x834022E8, sub_834022E8);
77:   registrar->SetFunction(0x834022F8, sub_834022F8);
78:   registrar->SetFunction(0x83402300, sub_83402300);
79:   registrar->SetFunction(0x83402330, sub_83402330);
80:   registrar->SetFunction(0x83402360, sub_83402360);
81:   registrar->SetFunction(0x83402398, sub_83402398);
82:   registrar->SetFunction(0x834023D0, sub_834023D0);
83:   registrar->SetFunction(0x83402400, sub_83402400);
84:   registrar->SetFunction(0x83402450, sub_83402450);
85:   registrar->SetFunction(0x834024A0, sub_834024A0);
86:   registrar->SetFunction(0x834024F0, sub_834024F0);
87:   registrar->SetFunction(0x83402508, sub_83402508);
88:   registrar->SetFunction(0x83402520, sub_83402520);
89:   registrar->SetFunction(0x83402538, sub_83402538);
90:   registrar->SetFunction(0x83402550, sub_83402550);
91:   registrar->SetFunction(0x83402568, sub_83402568);
92:   registrar->SetFunction(0x83402580, sub_83402580);
93:   registrar->SetFunction(0x83402590, sub_83402590);
94:   registrar->SetFunction(0x83402598, sub_83402598);
95:   registrar->SetFunction(0x834025F8, sub_834025F8);
96:   registrar->SetFunction(0x83402650, sub_83402650);
97:   registrar->SetFunction(0x834026E0, sub_834026E0);
98:   registrar->SetFunction(0x834027D0, sub_834027D0);
99:   registrar->SetFunction(0x834028E0, sub_834028E0);
100:   registrar->SetFunction(0x83402908, sub_83402908);
Additional matching lines: 0; printed at most 60.

=== MODULE dllnathan ===
Directory missing; not scanned.

=== REGISTRY PLAYER REFERENCES ===
9:   kernel_state->RegisterRecompiledModule(
10:       "dllalucard.dll",
11:       "data/player_dll/dllalucard.dll",
12:       "harmonyrecomp_dllAlucard");
10:       "dllalucard.dll",
11:       "data/player_dll/dllalucard.dll",
12:       "harmonyrecomp_dllAlucard");
13: 
11:       "data/player_dll/dllalucard.dll",
12:       "harmonyrecomp_dllAlucard");
13: 
14:   kernel_state->RegisterRecompiledModule(
14:   kernel_state->RegisterRecompiledModule(
15:       "dllaxearmor.dll",
16:       "data/player_dll/dllaxearmor.dll",
17:       "harmonyrecomp_dllAxeArmor");
15:       "dllaxearmor.dll",
16:       "data/player_dll/dllaxearmor.dll",
17:       "harmonyrecomp_dllAxeArmor");
18: 
16:       "data/player_dll/dllaxearmor.dll",
17:       "harmonyrecomp_dllAxeArmor");
18: 
19:   kernel_state->RegisterRecompiledModule(
19:   kernel_state->RegisterRecompiledModule(
20:       "dllcharlotte.dll",
21:       "data/player_dll/dllcharlotte.dll",
22:       "harmonyrecomp_dllCharlotte");
20:       "dllcharlotte.dll",
21:       "data/player_dll/dllcharlotte.dll",
22:       "harmonyrecomp_dllCharlotte");
23: 
21:       "data/player_dll/dllcharlotte.dll",
22:       "harmonyrecomp_dllCharlotte");
23: 
24:   kernel_state->RegisterRecompiledModule(
24:   kernel_state->RegisterRecompiledModule(
25:       "dlljonathan.dll",
26:       "data/player_dll/dlljonathan.dll",
27:       "harmonyrecomp_dllJonathan");
25:       "dlljonathan.dll",
26:       "data/player_dll/dlljonathan.dll",
27:       "harmonyrecomp_dllJonathan");
28: 
26:       "data/player_dll/dlljonathan.dll",
27:       "harmonyrecomp_dllJonathan");
28: 
29:   kernel_state->RegisterRecompiledModule(
29:   kernel_state->RegisterRecompiledModule(
30:       "dllshanoa.dll",
31:       "data/player_dll/dllshanoa.dll",
32:       "harmonyrecomp_dllShanoa");
30:       "dllshanoa.dll",
31:       "data/player_dll/dllshanoa.dll",
32:       "harmonyrecomp_dllShanoa");
33: 
31:       "data/player_dll/dllshanoa.dll",
32:       "harmonyrecomp_dllShanoa");
33: 
34:   kernel_state->RegisterRecompiledModule(
34:   kernel_state->RegisterRecompiledModule(
35:       "dllsoma.dll",
36:       "data/player_dll/dllsoma.dll",
37:       "harmonyrecomp_dllSoma");
35:       "dllsoma.dll",
36:       "data/player_dll/dllsoma.dll",
37:       "harmonyrecomp_dllSoma");
38: 
36:       "data/player_dll/dllsoma.dll",
37:       "harmonyrecomp_dllSoma");
38: 
39:   kernel_state->RegisterRecompiledModule(
44:   kernel_state->RegisterRecompiledModule(
45:       "dllsimon.dll",
46:       "data/player/dllsimon.dll",
47:       "harmonyrecomp_dllSimon");
45:       "dllsimon.dll",
46:       "data/player/dllsimon.dll",
47:       "harmonyrecomp_dllSimon");
48: 
46:       "data/player/dllsimon.dll",
47:       "harmonyrecomp_dllSimon");
48: 
49:   kernel_state->RegisterRecompiledModule(
69:   kernel_state->RegisterRecompiledModule(
70:       "dllfuma.dll",
71:       "data/player/dllfuma.dll",
72:       "harmonyrecomp_dllFuma");
70:       "dllfuma.dll",
71:       "data/player/dllfuma.dll",
72:       "harmonyrecomp_dllFuma");
73: 
71:       "data/player/dllfuma.dll",
72:       "harmonyrecomp_dllFuma");
73: 
74:   kernel_state->RegisterRecompiledModule(
74:   kernel_state->RegisterRecompiledModule(
75:       "dlljulius.dll",
76:       "data/player/dlljulius.dll",
77:       "harmonyrecomp_dllJulius");
75:       "dlljulius.dll",
76:       "data/player/dlljulius.dll",
77:       "harmonyrecomp_dllJulius");
78: 
76:       "data/player/dlljulius.dll",
77:       "harmonyrecomp_dllJulius");
78: 
79:   kernel_state->RegisterRecompiledModule(
79:   kernel_state->RegisterRecompiledModule(
80:       "dllrichter.dll",
81:       "data/player/dllrichter.dll",
82:       "harmonyrecomp_dllRichter");
80:       "dllrichter.dll",
81:       "data/player/dllrichter.dll",
82:       "harmonyrecomp_dllRichter");
83: 
81:       "data/player/dllrichter.dll",
82:       "harmonyrecomp_dllRichter");
83: 
84:   kernel_state->RegisterRecompiledModule(
84:   kernel_state->RegisterRecompiledModule(
85:       "dllmaria.dll",
86:       "data/player/dllmaria.dll",
87:       "harmonyrecomp_dllMaria");
85:       "dllmaria.dll",
86:       "data/player/dllmaria.dll",
87:       "harmonyrecomp_dllMaria");
88: 
86:       "data/player/dllmaria.dll",
87:       "harmonyrecomp_dllMaria");
88: 
89:   kernel_state->RegisterRecompiledModule(
149:   kernel_state->RegisterRecompiledModule(
150:       "dllyoko.dll",
151:       "data/player/dllyoko.dll",
152:       "harmonyrecomp_dllYoko");
150:       "dllyoko.dll",
151:       "data/player/dllyoko.dll",
152:       "harmonyrecomp_dllYoko");
153: 
151:       "data/player/dllyoko.dll",
152:       "harmonyrecomp_dllYoko");
153: 
154:   kernel_state->RegisterRecompiledModule(

=== LIMITATIONS ===
Does not parse XEX binaries, dump game memory, resolve exports, prove slot +332, or establish a speed formula.

`````
<!-- END TRANSCRIPT player-module-mapping-20261128-220049-288.txt -->
