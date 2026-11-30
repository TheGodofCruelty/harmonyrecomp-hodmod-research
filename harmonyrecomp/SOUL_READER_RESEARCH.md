# Soul selector-10 reader and object-field research

Three complete normalized historical static-report transcripts. They do not establish the actual virtual target, buffer or object identity, soul-drop behavior, runtime reachability, or source/build equivalence. Historical paths may disclose local information. Associated scripts remain separate.

- The default/dllsoma scan covers 67 numbered files: 25 candidate loads in default, zero in dllsoma; only 15 of the 25 contexts were printed.
- The object-field scan covers 183 numbered files, finding eight displacement-pattern matches and printing eight contexts. Its regex can also match negative -2652, so these are not necessarily positive-displacement matches. A shared +84 displacement is not proof of a shared buffer: the +84 reads at accumulator base and at the later +96 sub-buffer have different bases. The tagged-record input of sub_824626F0 is not established as the equipment sub-buffer. See the research journal correction.
- The all-module scan covers 183 numbered files, reporting 241 heuristic hits with context capped at 150; all hit summaries were printed. Its stale aliases can produce false positives, while indexed/computed accesses, other aliases and non-numbered files can be missed. A zero count for one module does not rule out a reader.

Hashes below are of the project-exported source bytes, not independently verified original local bytes. Transcripts are decoded as UTF-8 and CRLF/CR normalized to LF; retain original backups for byte-exact archival.

## soul-effect-readers-f30312956c52482c9928a52993f6c783.txt

- Original project path: `harmonyrecomp/lucky-set/reports/soul-effect-readers-f30312956c52482c9928a52993f6c783.txt`
- SHA-256 of project-exported bytes: `568532d22d73175cf6e873228c3d8efd57e9ba3a79b79779bf18bc55a677519a`
- Export size: 35861 bytes

<!-- BEGIN TRANSCRIPT soul-effect-readers-f30312956c52482c9928a52993f6c783.txt -->
`````text
READ-ONLY SELECTOR-10 CANDIDATE SUB-BUFFER READER SEARCH
Only this report is written. No game files, saves, packages, archives or settings are changed.
Source paths may expose your Windows username. This is static heuristic evidence, not runtime verification.
Selector 10 candidate: accumulator +180, potentially sub-buffer +84. A virtual call receives that sub-buffer in r4 if the prior pointer provenance holds.
Scope: numbered harmonyrecomp_recomp.N.cpp files in generated/default and generated/dllsoma only.
Finds PPC lfs, lfsu or lwz at +84 from r4 or a register previously copied from r4 in the same function.
Aliases are not invalidated; register reuse, calls, and unrelated objects produce false positives. Indexed loads, indirect aliases and other modules can be missed.
A match does not prove pointer identity, virtual target, soul-drop behavior, or runtime reachability.
Generated root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated

=== MODULE default ===
Numbered files: 66; detected functions: 34543; candidate load instructions: 25
Candidate summaries, first 500 in file order:
harmonyrecomp_recomp.21.cpp:6762 sub_8245AD10 entry=6418 alias=r31 // lfs f1,84(r31)
harmonyrecomp_recomp.21.cpp:13807 sub_8245D9A0 entry=13096 alias=r31 // lfs f31,84(r31)
harmonyrecomp_recomp.21.cpp:27060 sub_824626F0 entry=24945 alias=r30 // lfs f0,84(r30)
harmonyrecomp_recomp.36.cpp:1466 sub_825DDEC8 entry=1454 alias=r4 // lfs f0,84(r4)
harmonyrecomp_recomp.36.cpp:20594 sub_825E5E10 entry=20523 alias=r4 // lwz r11,84(r4)
harmonyrecomp_recomp.36.cpp:40481 sub_825EE500 entry=40354 alias=r4 // lwz r3,84(r4)
harmonyrecomp_recomp.38.cpp:30740 sub_82622138 entry=30555 alias=r4 // lwz r11,84(r4)
harmonyrecomp_recomp.40.cpp:3613 sub_8264DFF8 entry=3611 alias=r4 // lwz r10,84(r4)
harmonyrecomp_recomp.40.cpp:3633 sub_8264DFF8 entry=3611 alias=r11 // lwz r10,84(r11)
harmonyrecomp_recomp.41.cpp:22615 sub_82673758 entry=22352 alias=r29 // lfs f2,84(r29)
harmonyrecomp_recomp.42.cpp:3923 sub_826886E8 entry=2105 alias=r29 // lwz r4,84(r29)
harmonyrecomp_recomp.42.cpp:42465 sub_82699770 entry=42061 alias=r31 // lwz r9,84(r31)
harmonyrecomp_recomp.42.cpp:55755 sub_8269F5D0 entry=55678 alias=r31 // lwz r10,84(r31)
harmonyrecomp_recomp.42.cpp:55800 sub_8269F5D0 entry=55678 alias=r31 // lwz r11,84(r31)
harmonyrecomp_recomp.48.cpp:23495 sub_827331A8 entry=21356 alias=r4 // lwz r3,84(r4)
harmonyrecomp_recomp.52.cpp:20277 sub_82783298 entry=20257 alias=r4 // lwz r3,84(r4)
harmonyrecomp_recomp.52.cpp:36633 sub_8278A268 entry=36622 alias=r4 // lwz r11,84(r4)
harmonyrecomp_recomp.52.cpp:42482 sub_8278CA78 entry=42429 alias=r31 // lwz r11,84(r31)
harmonyrecomp_recomp.52.cpp:51987 sub_827909B0 entry=51933 alias=r31 // lwz r10,84(r31)
harmonyrecomp_recomp.53.cpp:23035 sub_827A2B68 entry=23002 alias=r4 // lwz r10,84(r4)
harmonyrecomp_recomp.53.cpp:23053 sub_827A2B68 entry=23002 alias=r4 // lwz r10,84(r4)
harmonyrecomp_recomp.53.cpp:23071 sub_827A2B68 entry=23002 alias=r4 // lwz r10,84(r4)
harmonyrecomp_recomp.53.cpp:23090 sub_827A2B68 entry=23002 alias=r4 // lwz r10,84(r4)
harmonyrecomp_recomp.53.cpp:23111 sub_827A2B68 entry=23002 alias=r4 // lwz r7,84(r4)
harmonyrecomp_recomp.53.cpp:74533 sub_827B8048 entry=74396 alias=r31 // lwz r3,84(r31)
Contexts: first 30 float loads and first 10 word loads, in file order; not ranked.

--- default/harmonyrecomp_recomp.21.cpp:6762 sub_8245AD10 ---
6737: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 292);
6738: 	// mtctr r11
6739: 	ctx.ctr.u64 = ctx.r11.u64;
6740: 	// bctrl 
6741: 	ctx.lr = 0x8245AF20;
6742: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6743: 	// lwz r11,0(r29)
6744: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6745: 	// mr r3,r29
6746: 	ctx.r3.u64 = ctx.r29.u64;
6747: 	// lfs f1,80(r31)
6748: 	ctx.fpscr.disableFlushMode();
6749: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 80);
6750: 	ctx.f1.f64 = double(temp.f32);
6751: 	// lwz r11,300(r11)
6752: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 300);
6753: 	// mtctr r11
6754: 	ctx.ctr.u64 = ctx.r11.u64;
6755: 	// bctrl 
6756: 	ctx.lr = 0x8245AF38;
6757: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6758: 	// lwz r11,0(r29)
6759: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6760: 	// mr r3,r29
6761: 	ctx.r3.u64 = ctx.r29.u64;
6762: 	// lfs f1,84(r31)
6763: 	ctx.fpscr.disableFlushMode();
6764: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 84);
6765: 	ctx.f1.f64 = double(temp.f32);
6766: 	// lwz r11,304(r11)
6767: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 304);
6768: 	// mtctr r11
6769: 	ctx.ctr.u64 = ctx.r11.u64;
6770: 	// bctrl 
6771: 	ctx.lr = 0x8245AF50;
6772: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6773: 	// lwz r11,0(r29)
6774: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6775: 	// mr r3,r29
6776: 	ctx.r3.u64 = ctx.r29.u64;
6777: 	// lfs f1,88(r31)
6778: 	ctx.fpscr.disableFlushMode();
6779: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
6780: 	ctx.f1.f64 = double(temp.f32);
6781: 	// lwz r11,308(r11)
6782: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 308);
6783: 	// mtctr r11
6784: 	ctx.ctr.u64 = ctx.r11.u64;
6785: 	// bctrl 
6786: 	ctx.lr = 0x8245AF68;
6787: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6788: 	// lwz r11,0(r29)
6789: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6790: 	// mr r3,r29
6791: 	ctx.r3.u64 = ctx.r29.u64;
6792: 	// lfs f1,92(r31)

--- default/harmonyrecomp_recomp.21.cpp:13807 sub_8245D9A0 ---
13782: 	ctx.f29.f64 = double(temp.f32);
13783: 	// fadds f7,f7,f30
13784: 	ctx.f7.f64 = double(float(ctx.f7.f64 + ctx.f30.f64));
13785: 	// fadds f6,f6,f29
13786: 	ctx.f6.f64 = double(float(ctx.f6.f64 + ctx.f29.f64));
13787: 	// lfs f30,144(r1)
13788: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 144);
13789: 	ctx.f30.f64 = double(temp.f32);
13790: 	// lfs f29,148(r1)
13791: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 148);
13792: 	ctx.f29.f64 = double(temp.f32);
13793: 	// fadds f5,f5,f30
13794: 	ctx.f5.f64 = double(float(ctx.f5.f64 + ctx.f30.f64));
13795: 	// fadds f4,f4,f29
13796: 	ctx.f4.f64 = double(float(ctx.f4.f64 + ctx.f29.f64));
13797: 	// lfs f30,152(r1)
13798: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 152);
13799: 	ctx.f30.f64 = double(temp.f32);
13800: 	// lfs f29,156(r1)
13801: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 156);
13802: 	ctx.f29.f64 = double(temp.f32);
13803: 	// fadds f3,f3,f30
13804: 	ctx.f3.f64 = double(float(ctx.f3.f64 + ctx.f30.f64));
13805: 	// fadds f2,f2,f29
13806: 	ctx.f2.f64 = double(float(ctx.f2.f64 + ctx.f29.f64));
13807: 	// lfs f31,84(r31)
13808: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 84);
13809: 	ctx.f31.f64 = double(temp.f32);
13810: 	// lfs f30,164(r1)
13811: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 164);
13812: 	ctx.f30.f64 = double(temp.f32);
13813: 	// lfs f29,168(r1)
13814: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 168);
13815: 	ctx.f29.f64 = double(temp.f32);
13816: 	// fadds f1,f1,f30
13817: 	ctx.f1.f64 = double(float(ctx.f1.f64 + ctx.f30.f64));
13818: 	// fadds f31,f31,f29
13819: 	ctx.f31.f64 = double(float(ctx.f31.f64 + ctx.f29.f64));
13820: 	// lfs f30,88(r31)
13821: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
13822: 	ctx.f30.f64 = double(temp.f32);
13823: 	// lfs f29,172(r1)
13824: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 172);
13825: 	ctx.f29.f64 = double(temp.f32);
13826: 	// lfs f28,92(r31)
13827: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 92);
13828: 	ctx.f28.f64 = double(temp.f32);
13829: 	// fadds f30,f30,f29
13830: 	ctx.f30.f64 = double(float(ctx.f30.f64 + ctx.f29.f64));
13831: 	// lfs f0,176(r1)
13832: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 176);
13833: 	ctx.f0.f64 = double(temp.f32);
13834: 	// stfs f9,48(r31)
13835: 	temp.f32 = float(ctx.f9.f64);
13836: 	REX_STORE_U32(ctx.r31.u32 + 48, temp.u32);
13837: 	// fadds f0,f28,f0

--- default/harmonyrecomp_recomp.21.cpp:27060 sub_824626F0 ---
27035: 	// li r4,1
27036: 	ctx.r4.s64 = 1;
27037: 	// lwz r11,0(r3)
27038: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27039: 	// lwz r11,468(r11)
27040: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 468);
27041: 	// mtctr r11
27042: 	ctx.ctr.u64 = ctx.r11.u64;
27043: 	// bctrl 
27044: 	ctx.lr = 0x82463524;
27045: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27046: loc_82463524:
27047: 	// lfs f0,76(r30)
27048: 	ctx.fpscr.disableFlushMode();
27049: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 76);
27050: 	ctx.f0.f64 = double(temp.f32);
27051: 	// stfs f0,2644(r31)
27052: 	temp.f32 = float(ctx.f0.f64);
27053: 	REX_STORE_U32(ctx.r31.u32 + 2644, temp.u32);
27054: 	// lfs f0,80(r30)
27055: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
27056: 	ctx.f0.f64 = double(temp.f32);
27057: 	// stfs f0,2648(r31)
27058: 	temp.f32 = float(ctx.f0.f64);
27059: 	REX_STORE_U32(ctx.r31.u32 + 2648, temp.u32);
27060: 	// lfs f0,84(r30)
27061: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
27062: 	ctx.f0.f64 = double(temp.f32);
27063: 	// stfs f0,2652(r31)
27064: 	temp.f32 = float(ctx.f0.f64);
27065: 	REX_STORE_U32(ctx.r31.u32 + 2652, temp.u32);
27066: 	// lwz r11,28(r30)
27067: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
27068: 	// rlwinm. r11,r11,0,30,30
27069: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x2;
27070: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27071: 	// lwz r11,2684(r31)
27072: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2684);
27073: 	// cmplwi cr6,r11,0
27074: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27075: 	// beq 0x82463578
27076: 	if (ctx.cr0.eq) goto loc_82463578;
27077: 	// bne cr6,0x8246359c
27078: 	if (!ctx.cr6.eq) goto loc_8246359C;
27079: 	// lwz r3,2340(r31)
27080: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27081: 	// lwz r11,0(r3)
27082: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27083: 	// lwz r11,168(r11)
27084: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
27085: 	// mtctr r11
27086: 	ctx.ctr.u64 = ctx.r11.u64;
27087: 	// bctrl 
27088: 	ctx.lr = 0x82463568;
27089: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27090: 	// clrlwi. r11,r3,24

--- default/harmonyrecomp_recomp.36.cpp:1466 sub_825DDEC8 ---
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

--- default/harmonyrecomp_recomp.41.cpp:22615 sub_82673758 ---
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

--- default/harmonyrecomp_recomp.36.cpp:20594 sub_825E5E10 ---
20569: 	ctx.lr = 0x825E5E60;
20570: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
20571: 	// lwz r7,0(r30)
20572: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
20573: 	// mr r29,r3
20574: 	ctx.r29.u64 = ctx.r3.u64;
20575: 	// lwz r6,52(r31)
20576: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 52);
20577: 	// mr r3,r30
20578: 	ctx.r3.u64 = ctx.r30.u64;
20579: 	// lwz r5,44(r7)
20580: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r7.u32 + 44);
20581: 	// lwz r4,5(r6)
20582: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r6.u32 + 5);
20583: 	// mtctr r5
20584: 	ctx.ctr.u64 = ctx.r5.u64;
20585: 	// bctrl 
20586: 	ctx.lr = 0x825E5E80;
20587: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
20588: 	// lwz r4,0(r31)
20589: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
20590: 	// mr r28,r3
20591: 	ctx.r28.u64 = ctx.r3.u64;
20592: 	// mr r3,r31
20593: 	ctx.r3.u64 = ctx.r31.u64;
20594: 	// lwz r11,84(r4)
20595: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
20596: 	// mtctr r11
20597: 	ctx.ctr.u64 = ctx.r11.u64;
20598: 	// bctrl 
20599: 	ctx.lr = 0x825E5E98;
20600: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
20601: 	// mr r30,r3
20602: 	ctx.r30.u64 = ctx.r3.u64;
20603: 	// cmpwi cr6,r3,0
20604: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
20605: 	// blt cr6,0x825e5f4c
20606: 	if (ctx.cr6.lt) goto loc_825E5F4C;
20607: 	// lis r4,8324
20608: 	ctx.r4.s64 = 545521664;
20609: 	// li r3,16
20610: 	ctx.r3.s64 = 16;
20611: 	// ori r4,r4,32795
20612: 	ctx.r4.u64 = ctx.r4.u64 | 32795;
20613: 	// bl 0x82657af0
20614: 	ctx.lr = 0x825E5EB4;
20615: 	sub_82657AF0(ctx, base);
20616: 	// cmplwi cr6,r3,0
20617: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
20618: 	// beq cr6,0x825e5ed0
20619: 	if (ctx.cr6.eq) goto loc_825E5ED0;
20620: 	// mr r5,r29
20621: 	ctx.r5.u64 = ctx.r29.u64;
20622: 	// lwz r4,60(r31)
20623: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
20624: 	// bl 0x825eaeb8

--- default/harmonyrecomp_recomp.36.cpp:40481 sub_825EE500 ---
40456: 	// stw r10,124(r1)
40457: 	REX_STORE_U32(ctx.r1.u32 + 124, ctx.r10.u32);
40458: 	// stw r8,116(r1)
40459: 	REX_STORE_U32(ctx.r1.u32 + 116, ctx.r8.u32);
40460: 	// stw r7,112(r1)
40461: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r7.u32);
40462: 	// bl 0x825ee3a0
40463: 	ctx.lr = 0x825EE5B4;
40464: 	sub_825EE3A0(ctx, base);
40465: loc_825EE5B4:
40466: 	// stfs f1,84(r1)
40467: 	ctx.fpscr.disableFlushMode();
40468: 	temp.f32 = float(ctx.f1.f64);
40469: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
40470: 	// lwz r11,84(r1)
40471: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
40472: 	// stw r11,16(r31)
40473: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r11.u32);
40474: loc_825EE5C0:
40475: 	// rlwinm r11,r5,0,28,28
40476: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r5.u32 | (ctx.r5.u64 << 32), 0) & 0x8;
40477: 	// cmplwi cr6,r11,0
40478: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
40479: 	// beq cr6,0x825ee634
40480: 	if (ctx.cr6.eq) goto loc_825EE634;
40481: 	// lwz r3,84(r4)
40482: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
40483: 	// fmr f1,f5
40484: 	ctx.fpscr.disableFlushMode();
40485: 	ctx.f1.f64 = ctx.f5.f64;
40486: 	// cmplwi cr6,r3,0
40487: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
40488: 	// beq cr6,0x825ee5e4
40489: 	if (ctx.cr6.eq) goto loc_825EE5E4;
40490: 	// bl 0x825ee3a0
40491: 	ctx.lr = 0x825EE5E0;
40492: 	sub_825EE3A0(ctx, base);
40493: 	// b 0x825ee628
40494: 	goto loc_825EE628;
40495: loc_825EE5E4:
40496: 	// stfs f4,84(r1)
40497: 	ctx.fpscr.disableFlushMode();
40498: 	temp.f32 = float(ctx.f4.f64);
40499: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
40500: 	// addi r9,r1,112
40501: 	ctx.r9.s64 = ctx.r1.s64 + 112;
40502: 	// stfs f3,80(r1)
40503: 	temp.f32 = float(ctx.f3.f64);
40504: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
40505: 	// lwz r7,80(r1)
40506: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
40507: 	// stw r9,96(r1)
40508: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r9.u32);
40509: 	// addi r3,r1,96
40510: 	ctx.r3.s64 = ctx.r1.s64 + 96;
40511: 	// stw r30,100(r1)

--- default/harmonyrecomp_recomp.38.cpp:30740 sub_82622138 ---
30715: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 24) & 0xFFFF;
30716: 	// rlwinm r10,r9,8,0,15
30717: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 8) & 0xFFFF0000;
30718: 	// or r11,r11,r10
30719: 	ctx.r11.u64 = ctx.r11.u64 | ctx.r10.u64;
30720: 	// stw r11,36(r3)
30721: 	REX_STORE_U32(ctx.r3.u32 + 36, ctx.r11.u32);
30722: 	// lwz r11,80(r4)
30723: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 80);
30724: 	// mr r10,r11
30725: 	ctx.r10.u64 = ctx.r11.u64;
30726: 	// rlwimi r10,r11,16,16,31
30727: 	ctx.r10.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF) | (ctx.r10.u64 & 0xFFFFFFFFFFFF0000);
30728: 	// mr r9,r11
30729: 	ctx.r9.u64 = ctx.r11.u64;
30730: 	// rlwinm r10,r10,24,16,31
30731: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 24) & 0xFFFF;
30732: 	// rlwimi r9,r11,16,0,15
30733: 	ctx.r9.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF0000) | (ctx.r9.u64 & 0xFFFFFFFF0000FFFF);
30734: 	// rlwinm r11,r9,8,0,15
30735: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 8) & 0xFFFF0000;
30736: 	// or r11,r10,r11
30737: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
30738: 	// stw r11,40(r3)
30739: 	REX_STORE_U32(ctx.r3.u32 + 40, ctx.r11.u32);
30740: 	// lwz r11,84(r4)
30741: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
30742: 	// mr r10,r11
30743: 	ctx.r10.u64 = ctx.r11.u64;
30744: 	// mr r9,r11
30745: 	ctx.r9.u64 = ctx.r11.u64;
30746: 	// rlwimi r10,r11,16,16,31
30747: 	ctx.r10.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF) | (ctx.r10.u64 & 0xFFFFFFFFFFFF0000);
30748: 	// rlwimi r9,r11,16,0,15
30749: 	ctx.r9.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF0000) | (ctx.r9.u64 & 0xFFFFFFFF0000FFFF);
30750: 	// rlwinm r11,r10,24,16,31
30751: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 24) & 0xFFFF;
30752: 	// rlwinm r10,r9,8,0,15
30753: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 8) & 0xFFFF0000;
30754: 	// or r11,r11,r10
30755: 	ctx.r11.u64 = ctx.r11.u64 | ctx.r10.u64;
30756: 	// stw r11,44(r3)
30757: 	REX_STORE_U32(ctx.r3.u32 + 44, ctx.r11.u32);
30758: 	// lwz r11,88(r4)
30759: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
30760: 	// mr r10,r11
30761: 	ctx.r10.u64 = ctx.r11.u64;
30762: 	// mr r9,r11
30763: 	ctx.r9.u64 = ctx.r11.u64;
30764: 	// rlwimi r10,r11,16,16,31
30765: 	ctx.r10.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF) | (ctx.r10.u64 & 0xFFFFFFFFFFFF0000);
30766: 	// rlwimi r9,r11,16,0,15
30767: 	ctx.r9.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF0000) | (ctx.r9.u64 & 0xFFFFFFFF0000FFFF);
30768: 	// rlwinm r11,r10,24,16,31
30769: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 24) & 0xFFFF;
30770: 	// rlwinm r10,r9,8,0,15

--- default/harmonyrecomp_recomp.40.cpp:3613 sub_8264DFF8 ---
3611: DEFINE_REX_FUNC(sub_8264DFF8) {
3612: 	REX_FUNC_PROLOGUE();
3613: 	// lwz r10,84(r4)
3614: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
3615: 	// mr r11,r4
3616: 	ctx.r11.u64 = ctx.r4.u64;
3617: 	// mr r9,r5
3618: 	ctx.r9.u64 = ctx.r5.u64;
3619: 	// clrlwi r10,r10,30
3620: 	ctx.r10.u64 = ctx.r10.u32 & 0x3;
3621: 	// li r5,0
3622: 	ctx.r5.s64 = 0;
3623: 	// addi r10,r10,23
3624: 	ctx.r10.s64 = ctx.r10.s64 + 23;
3625: 	// li r4,1
3626: 	ctx.r4.s64 = 1;
3627: 	// rlwinm r10,r10,2,0,29
3628: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
3629: 	// addi r3,r11,60
3630: 	ctx.r3.s64 = ctx.r11.s64 + 60;
3631: 	// stwx r9,r10,r11
3632: 	REX_STORE_U32(ctx.r10.u32 + ctx.r11.u32, ctx.r9.u32);
3633: 	// lwz r10,84(r11)
3634: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
3635: 	// addi r10,r10,1
3636: 	ctx.r10.s64 = ctx.r10.s64 + 1;
3637: 	// stw r10,84(r11)
3638: 	REX_STORE_U32(ctx.r11.u32 + 84, ctx.r10.u32);
3639: 	// b 0x8287321c
3640: 	__imp__KeSetEvent(ctx, base);
3641: 	return;
3642: }
3643: 

--- default/harmonyrecomp_recomp.40.cpp:3633 sub_8264DFF8 ---
3611: DEFINE_REX_FUNC(sub_8264DFF8) {
3612: 	REX_FUNC_PROLOGUE();
3613: 	// lwz r10,84(r4)
3614: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
3615: 	// mr r11,r4
3616: 	ctx.r11.u64 = ctx.r4.u64;
3617: 	// mr r9,r5
3618: 	ctx.r9.u64 = ctx.r5.u64;
3619: 	// clrlwi r10,r10,30
3620: 	ctx.r10.u64 = ctx.r10.u32 & 0x3;
3621: 	// li r5,0
3622: 	ctx.r5.s64 = 0;
3623: 	// addi r10,r10,23
3624: 	ctx.r10.s64 = ctx.r10.s64 + 23;
3625: 	// li r4,1
3626: 	ctx.r4.s64 = 1;
3627: 	// rlwinm r10,r10,2,0,29
3628: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
3629: 	// addi r3,r11,60
3630: 	ctx.r3.s64 = ctx.r11.s64 + 60;
3631: 	// stwx r9,r10,r11
3632: 	REX_STORE_U32(ctx.r10.u32 + ctx.r11.u32, ctx.r9.u32);
3633: 	// lwz r10,84(r11)
3634: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
3635: 	// addi r10,r10,1
3636: 	ctx.r10.s64 = ctx.r10.s64 + 1;
3637: 	// stw r10,84(r11)
3638: 	REX_STORE_U32(ctx.r11.u32 + 84, ctx.r10.u32);
3639: 	// b 0x8287321c
3640: 	__imp__KeSetEvent(ctx, base);
3641: 	return;
3642: }
3643: 
3644: DEFINE_REX_FUNC(sub_8264E030) {
3645: 	REX_FUNC_PROLOGUE();
3646: 	uint32_t ea{};
3647: 	// mflr r12
3648: 	ctx.r12.u64 = ctx.lr;
3649: 	// stw r12,-8(r1)
3650: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
3651: 	// std r31,-16(r1)
3652: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
3653: 	// stwu r1,-96(r1)
3654: 	ea = -96 + ctx.r1.u32;
3655: 	REX_STORE_U32(ea, ctx.r1.u32);
3656: 	ctx.r1.u32 = ea;
3657: 	// mr r31,r3
3658: 	ctx.r31.u64 = ctx.r3.u64;
3659: 	// bl 0x82872c1c
3660: 	ctx.lr = 0x8264E048;
3661: 	__imp__KeGetCurrentProcessType(ctx, base);
3662: 	// cmpwi cr6,r3,2
3663: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);

--- default/harmonyrecomp_recomp.42.cpp:3923 sub_826886E8 ---
3898: 	ctx.fpscr.disableFlushMode();
3899: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
3900: 	ctx.f10.f64 = double(temp.f32);
3901: 	// stfs f10,8(r30)
3902: 	temp.f32 = float(ctx.f10.f64);
3903: 	REX_STORE_U32(ctx.r30.u32 + 8, temp.u32);
3904: 	// bl 0x82687da0
3905: 	ctx.lr = 0x82689324;
3906: 	sub_82687DA0(ctx, base);
3907: 	// lwz r5,60(r29)
3908: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r29.u32 + 60);
3909: 	// mr r3,r30
3910: 	ctx.r3.u64 = ctx.r30.u64;
3911: 	// stw r5,80(r1)
3912: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r5.u32);
3913: 	// lfs f9,80(r1)
3914: 	ctx.fpscr.disableFlushMode();
3915: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
3916: 	ctx.f9.f64 = double(temp.f32);
3917: 	// stfs f9,12(r30)
3918: 	temp.f32 = float(ctx.f9.f64);
3919: 	REX_STORE_U32(ctx.r30.u32 + 12, temp.u32);
3920: 	// bl 0x82687da0
3921: 	ctx.lr = 0x8268933C;
3922: 	sub_82687DA0(ctx, base);
3923: 	// lwz r4,84(r29)
3924: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r29.u32 + 84);
3925: 	// stw r4,80(r1)
3926: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r4.u32);
3927: 	// lfs f8,80(r1)
3928: 	ctx.fpscr.disableFlushMode();
3929: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
3930: 	ctx.f8.f64 = double(temp.f32);
3931: 	// fmuls f7,f8,f20
3932: 	ctx.f7.f64 = double(float(ctx.f8.f64 * ctx.f20.f64));
3933: 	// stfs f7,0(r31)
3934: 	temp.f32 = float(ctx.f7.f64);
3935: 	REX_STORE_U32(ctx.r31.u32 + 0, temp.u32);
3936: 	// addi r1,r1,304
3937: 	ctx.r1.s64 = ctx.r1.s64 + 304;
3938: 	// addi r12,r1,-112
3939: 	ctx.r12.s64 = ctx.r1.s64 + -112;
3940: 	// bl 0x827576f0
3941: 	ctx.lr = 0x8268935C;
3942: 	__restfpr_19(ctx, base);
3943: 	// b 0x827566e4
3944: 	__restgprlr_19(ctx, base);
3945: 	return;
3946: }
3947: 
3948: DEFINE_REX_FUNC(sub_82689360) {
3949: 	REX_FUNC_PROLOGUE();
3950: 	PPCRegister temp{};
3951: 	uint32_t ea{};
3952: 	// mflr r12
3953: 	ctx.r12.u64 = ctx.lr;

--- default/harmonyrecomp_recomp.42.cpp:42465 sub_82699770 ---
42440: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
42441: 	// blt cr6,0x82699c08
42442: 	if (ctx.cr6.lt) goto loc_82699C08;
42443: 	// lwz r11,80(r1)
42444: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
42445: 	// stw r22,80(r31)
42446: 	REX_STORE_U32(ctx.r31.u32 + 80, ctx.r22.u32);
42447: 	// stw r11,84(r31)
42448: 	REX_STORE_U32(ctx.r31.u32 + 84, ctx.r11.u32);
42449: loc_82699A38:
42450: 	// addi r5,r1,80
42451: 	ctx.r5.s64 = ctx.r1.s64 + 80;
42452: 	// lhz r4,110(r30)
42453: 	ctx.r4.u64 = REX_LOAD_U16(ctx.r30.u32 + 110);
42454: 	// addi r3,r31,224
42455: 	ctx.r3.s64 = ctx.r31.s64 + 224;
42456: 	// bl 0x82695018
42457: 	ctx.lr = 0x82699A48;
42458: 	sub_82695018(ctx, base);
42459: 	// cmpwi cr6,r3,0
42460: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
42461: 	// blt cr6,0x82699c08
42462: 	if (ctx.cr6.lt) goto loc_82699C08;
42463: 	// lhz r11,110(r30)
42464: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 110);
42465: 	// lwz r9,84(r31)
42466: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
42467: 	// lwz r8,80(r1)
42468: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
42469: 	// slw r10,r22,r11
42470: 	ctx.r10.u64 = ctx.r11.u8 & 0x20 ? 0 : (ctx.r22.u32 << (ctx.r11.u8 & 0x3F));
42471: 	// slw r7,r9,r11
42472: 	ctx.r7.u64 = ctx.r11.u8 & 0x20 ? 0 : (ctx.r9.u32 << (ctx.r11.u8 & 0x3F));
42473: 	// or r11,r7,r8
42474: 	ctx.r11.u64 = ctx.r7.u64 | ctx.r8.u64;
42475: 	// and r6,r10,r11
42476: 	ctx.r6.u64 = ctx.r10.u64 & ctx.r11.u64;
42477: 	// stw r11,80(r1)
42478: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
42479: 	// cmpwi cr6,r6,0
42480: 	ctx.cr6.compare<int32_t>(ctx.r6.s32, 0, ctx.xer);
42481: 	// beq cr6,0x82699a84
42482: 	if (ctx.cr6.eq) goto loc_82699A84;
42483: 	// addi r10,r10,-1
42484: 	ctx.r10.s64 = ctx.r10.s64 + -1;
42485: 	// orc r11,r11,r10
42486: 	ctx.r11.u64 = ctx.r11.u64 | ~ctx.r10.u64;
42487: 	// stw r11,80(r1)
42488: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
42489: loc_82699A84:
42490: 	// stw r11,0(r26)
42491: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r11.u32);
42492: loc_82699A88:
42493: 	// lhz r11,202(r30)
42494: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 202);
42495: 	// addi r10,r11,1

--- default/harmonyrecomp_recomp.42.cpp:55755 sub_8269F5D0 ---
55730: 	if (ctx.cr6.lt) goto loc_8269F630;
55731: 	// mr r11,r26
55732: 	ctx.r11.u64 = ctx.r26.u64;
55733: loc_8269F630:
55734: 	// subf r26,r11,r26
55735: 	ctx.r26.u64 = ctx.r26.u64 - ctx.r11.u64;
55736: 	// li r10,1
55737: 	ctx.r10.s64 = 1;
55738: 	// srw r9,r25,r26
55739: 	ctx.r9.u64 = ctx.r26.u8 & 0x20 ? 0 : (ctx.r25.u32 >> (ctx.r26.u8 & 0x3F));
55740: 	// slw r10,r10,r26
55741: 	ctx.r10.u64 = ctx.r26.u8 & 0x20 ? 0 : (ctx.r10.u32 << (ctx.r26.u8 & 0x3F));
55742: 	// slw r8,r29,r11
55743: 	ctx.r8.u64 = ctx.r11.u8 & 0x20 ? 0 : (ctx.r29.u32 << (ctx.r11.u8 & 0x3F));
55744: 	// addi r7,r10,-1
55745: 	ctx.r7.s64 = ctx.r10.s64 + -1;
55746: 	// or r29,r8,r9
55747: 	ctx.r29.u64 = ctx.r8.u64 | ctx.r9.u64;
55748: 	// and r25,r7,r25
55749: 	ctx.r25.u64 = ctx.r7.u64 & ctx.r25.u64;
55750: 	// add r30,r11,r30
55751: 	ctx.r30.u64 = ctx.r11.u64 + ctx.r30.u64;
55752: loc_8269F654:
55753: 	// lis r11,-32161
55754: 	ctx.r11.s64 = -2107703296;
55755: 	// lwz r10,84(r31)
55756: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
55757: 	// addi r9,r11,16752
55758: 	ctx.r9.s64 = ctx.r11.s64 + 16752;
55759: 	// cmplw cr6,r10,r9
55760: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
55761: 	// bne cr6,0x8269f69c
55762: 	if (!ctx.cr6.eq) goto loc_8269F69C;
55763: 	// cmplwi cr6,r30,24
55764: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 24, ctx.xer);
55765: 	// bgt cr6,0x8269f6d8
55766: 	if (ctx.cr6.gt) goto loc_8269F6D8;
55767: loc_8269F670:
55768: 	// cmplwi cr6,r27,0
55769: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
55770: 	// beq cr6,0x8269f6d8
55771: 	if (ctx.cr6.eq) goto loc_8269F6D8;
55772: 	// lbz r11,0(r28)
55773: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r28.u32 + 0);
55774: 	// rlwinm r10,r29,8,0,23
55775: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 8) & 0xFFFFFF00;
55776: 	// addi r30,r30,8
55777: 	ctx.r30.s64 = ctx.r30.s64 + 8;
55778: 	// or r29,r10,r11
55779: 	ctx.r29.u64 = ctx.r10.u64 | ctx.r11.u64;
55780: 	// addi r28,r28,1
55781: 	ctx.r28.s64 = ctx.r28.s64 + 1;
55782: 	// addi r27,r27,-1
55783: 	ctx.r27.s64 = ctx.r27.s64 + -1;
55784: 	// cmplwi cr6,r30,24
55785: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 24, ctx.xer);

--- default/harmonyrecomp_recomp.42.cpp:55800 sub_8269F5D0 ---
55775: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 8) & 0xFFFFFF00;
55776: 	// addi r30,r30,8
55777: 	ctx.r30.s64 = ctx.r30.s64 + 8;
55778: 	// or r29,r10,r11
55779: 	ctx.r29.u64 = ctx.r10.u64 | ctx.r11.u64;
55780: 	// addi r28,r28,1
55781: 	ctx.r28.s64 = ctx.r28.s64 + 1;
55782: 	// addi r27,r27,-1
55783: 	ctx.r27.s64 = ctx.r27.s64 + -1;
55784: 	// cmplwi cr6,r30,24
55785: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 24, ctx.xer);
55786: 	// ble cr6,0x8269f670
55787: 	if (!ctx.cr6.gt) goto loc_8269F670;
55788: 	// b 0x8269f6d8
55789: 	goto loc_8269F6D8;
55790: loc_8269F69C:
55791: 	// cmplwi cr6,r30,24
55792: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 24, ctx.xer);
55793: 	// bgt cr6,0x8269f6d8
55794: 	if (ctx.cr6.gt) goto loc_8269F6D8;
55795: loc_8269F6A4:
55796: 	// cmplwi cr6,r27,0
55797: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
55798: 	// beq cr6,0x8269f6d8
55799: 	if (ctx.cr6.eq) goto loc_8269F6D8;
55800: 	// lwz r11,84(r31)
55801: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
55802: 	// lbz r3,0(r28)
55803: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r28.u32 + 0);
55804: 	// mtctr r11
55805: 	ctx.ctr.u64 = ctx.r11.u64;
55806: 	// bctrl 
55807: 	ctx.lr = 0x8269F6BC;
55808: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
55809: 	// addi r30,r30,8
55810: 	ctx.r30.s64 = ctx.r30.s64 + 8;
55811: 	// rlwimi r3,r29,8,0,23
55812: 	ctx.r3.u64 = (__builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 8) & 0xFFFFFF00) | (ctx.r3.u64 & 0xFFFFFFFF000000FF);
55813: 	// addi r28,r28,1
55814: 	ctx.r28.s64 = ctx.r28.s64 + 1;
55815: 	// mr r29,r3
55816: 	ctx.r29.u64 = ctx.r3.u64;
55817: 	// addi r27,r27,-1
55818: 	ctx.r27.s64 = ctx.r27.s64 + -1;
55819: 	// cmplwi cr6,r30,24
55820: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 24, ctx.xer);
55821: 	// ble cr6,0x8269f6a4
55822: 	if (!ctx.cr6.gt) goto loc_8269F6A4;
55823: loc_8269F6D8:
55824: 	// cmplwi cr6,r30,23
55825: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 23, ctx.xer);
55826: 	// bge cr6,0x8269f738
55827: 	if (!ctx.cr6.lt) goto loc_8269F738;
55828: 	// stw r29,36(r31)
55829: 	REX_STORE_U32(ctx.r31.u32 + 36, ctx.r29.u32);
55830: 	// li r5,23

--- default/harmonyrecomp_recomp.48.cpp:23495 sub_827331A8 ---
23470: 	// add r10,r3,r11
23471: 	ctx.r10.u64 = ctx.r3.u64 + ctx.r11.u64;
23472: 	// stw r10,244(r1)
23473: 	REX_STORE_U32(ctx.r1.u32 + 244, ctx.r10.u32);
23474: 	// lwz r9,236(r1)
23475: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r1.u32 + 236);
23476: 	// lwz r8,200(r1)
23477: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 200);
23478: 	// add r7,r9,r8
23479: 	ctx.r7.u64 = ctx.r9.u64 + ctx.r8.u64;
23480: 	// stw r7,236(r1)
23481: 	REX_STORE_U32(ctx.r1.u32 + 236, ctx.r7.u32);
23482: 	// b 0x82733cd0
23483: 	goto loc_82733CD0;
23484: loc_82734180:
23485: 	// lwz r6,420(r1)
23486: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23487: 	// lwz r5,72(r6)
23488: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r6.u32 + 72);
23489: 	// cmpwi cr6,r5,0
23490: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 0, ctx.xer);
23491: 	// beq cr6,0x827341ac
23492: 	if (ctx.cr6.eq) goto loc_827341AC;
23493: 	// lwz r4,420(r1)
23494: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23495: 	// lwz r3,84(r4)
23496: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23497: 	// stw r3,244(r1)
23498: 	REX_STORE_U32(ctx.r1.u32 + 244, ctx.r3.u32);
23499: 	// lwz r11,420(r1)
23500: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23501: 	// lwz r10,96(r11)
23502: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 96);
23503: 	// stw r10,288(r1)
23504: 	REX_STORE_U32(ctx.r1.u32 + 288, ctx.r10.u32);
23505: 	// b 0x827341fc
23506: 	goto loc_827341FC;
23507: loc_827341AC:
23508: 	// lwz r9,420(r1)
23509: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23510: 	// lwz r8,420(r1)
23511: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23512: 	// lwz r7,420(r1)
23513: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23514: 	// lwz r6,36(r8)
23515: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r8.u32 + 36);
23516: 	// lwz r5,32(r7)
23517: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r7.u32 + 32);
23518: 	// mullw r4,r6,r5
23519: 	ctx.r4.s64 = int64_t(ctx.r6.s32) * int64_t(ctx.r5.s32);
23520: 	// lwz r3,56(r9)
23521: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r9.u32 + 56);
23522: 	// add r11,r3,r4
23523: 	ctx.r11.u64 = ctx.r3.u64 + ctx.r4.u64;
23524: 	// lwz r10,420(r1)
23525: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
WARNING: contexts limited to 15 of 25 hits.

=== MODULE dllsoma ===
Numbered files: 1; detected functions: 825; candidate load instructions: 0
Candidate summaries, first 500 in file order:
Contexts: first 30 float loads and first 10 word loads, in file order; not ranked.

=== TOTALS ===
Numbered files scanned: 67; candidate instructions: 25
Virtual dispatch target, source/build equivalence and object identity are not established.

`````
<!-- END TRANSCRIPT soul-effect-readers-f30312956c52482c9928a52993f6c783.txt -->

## soul-object-field-a19be017d6e940f689969a997a0b9727.txt

- Original project path: `harmonyrecomp/lucky-set/reports/soul-object-field-a19be017d6e940f689969a997a0b9727.txt`
- SHA-256 of project-exported bytes: `d05a00ded49c264828cef1905a31f08fc685c5f0cffb8ace20a229ba7c7f9cfc`
- Export size: 144320 bytes

<!-- BEGIN TRANSCRIPT soul-object-field-a19be017d6e940f689969a997a0b9727.txt -->
`````text
READ-ONLY CANDIDATE SOUL OBJECT FIELD TRACE
Only this new Research report is written. No game files, saves, packages, archives or settings are modified.
Paths may disclose your Windows username. Static candidates are not runtime proof.
Prior report: sub_824626F0 loads float +84 from r30 then stores it to +2652 from r31. Pointer identity, dispatch target and soul relevance remain unproven.
Definitions of sub_8245ABE8, sub_8245AD10 and sub_824626F0 are included to inspect provenance and indirect dispatch.
Search: PPC comment instructions with displacement 2652 and any base register; numbered generated C++ files under all existing modules.
This misses indexed loads, computed bases, other displacements and other source file types. Matches may concern unrelated object types.
Generated root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated
Numbered files found: 183

HIT 1 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.20.cpp:24308 sub_824457B8 // stfs f31,2652(r31)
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

=== DEFINITION sub_8245ABE8 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.21.cpp:6247-6416 ===
6247: DEFINE_REX_FUNC(sub_8245ABE8) {
6248: 	REX_FUNC_PROLOGUE();
6249: 	uint32_t ea{};
6250: 	// mflr r12
6251: 	ctx.r12.u64 = ctx.lr;
6252: 	// bl 0x827566ac
6253: 	ctx.lr = 0x8245ABF0;
6254: 	__savegprlr_25(ctx, base);
6255: 	// stwu r1,-464(r1)
6256: 	ea = -464 + ctx.r1.u32;
6257: 	REX_STORE_U32(ea, ctx.r1.u32);
6258: 	ctx.r1.u32 = ea;
6259: 	// mr r25,r3
6260: 	ctx.r25.u64 = ctx.r3.u64;
6261: 	// addi r3,r1,80
6262: 	ctx.r3.s64 = ctx.r1.s64 + 80;
6263: 	// bl 0x82459d78
6264: 	ctx.lr = 0x8245AC00;
6265: 	sub_82459D78(ctx, base);
6266: 	// lis r11,-32110
6267: 	ctx.r11.s64 = -2104360960;
6268: 	// lwz r9,104(r25)
6269: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r25.u32 + 104);
6270: 	// li r27,0
6271: 	ctx.r27.s64 = 0;
6272: 	// lwz r11,-9744(r11)
6273: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9744);
6274: 	// lwz r10,172(r11)
6275: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
6276: 	// rlwinm r11,r9,4,12,27
6277: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
6278: 	// add r11,r10,r11
6279: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
6280: 	// lwz r10,0(r11)
6281: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
6282: 	// cmplw cr6,r10,r9
6283: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
6284: 	// bne cr6,0x8245ac2c
6285: 	if (!ctx.cr6.eq) goto loc_8245AC2C;
6286: 	// lwz r27,4(r11)
6287: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
6288: loc_8245AC2C:
6289: 	// lwz r3,2340(r27)
6290: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 2340);
6291: 	// lwz r11,0(r3)
6292: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6293: 	// lwz r11,168(r11)
6294: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
6295: 	// mtctr r11
6296: 	ctx.ctr.u64 = ctx.r11.u64;
6297: 	// bctrl 
6298: 	ctx.lr = 0x8245AC40;
6299: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6300: 	// clrlwi. r11,r3,24
6301: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
6302: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
6303: 	// bne 0x8245acf8
6304: 	if (!ctx.cr0.eq) goto loc_8245ACF8;
6305: 	// lis r11,-32227
6306: 	ctx.r11.s64 = -2112028672;
6307: 	// li r28,0
6308: 	ctx.r28.s64 = 0;
6309: 	// addi r26,r11,18552
6310: 	ctx.r26.s64 = ctx.r11.s64 + 18552;
6311: loc_8245AC54:
6312: 	// cmpwi cr6,r28,-1
6313: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, -1, ctx.xer);
6314: 	// beq cr6,0x8245acec
6315: 	if (ctx.cr6.eq) goto loc_8245ACEC;
6316: 	// rlwinm r11,r28,2,0,29
6317: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r28.u32 | (ctx.r28.u64 << 32), 2) & 0xFFFFFFFC;
6318: 	// lwzx r3,r11,r25
6319: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r25.u32);
6320: 	// cmplwi cr6,r3,0
6321: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
6322: 	// beq cr6,0x8245acec
6323: 	if (ctx.cr6.eq) goto loc_8245ACEC;
6324: 	// li r11,0
6325: 	ctx.r11.s64 = 0;
6326: 	// addi r10,r26,4
6327: 	ctx.r10.s64 = ctx.r26.s64 + 4;
6328: loc_8245AC74:
6329: 	// lwz r9,0(r10)
6330: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
6331: 	// cmplw cr6,r3,r9
6332: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
6333: 	// blt cr6,0x8245acb4
6334: 	if (ctx.cr6.lt) goto loc_8245ACB4;
6335: 	// addi r11,r11,1
6336: 	ctx.r11.s64 = ctx.r11.s64 + 1;
6337: 	// addi r10,r10,4
6338: 	ctx.r10.s64 = ctx.r10.s64 + 4;
6339: 	// cmplwi cr6,r11,16
6340: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
6341: 	// blt cr6,0x8245ac74
6342: 	if (ctx.cr6.lt) goto loc_8245AC74;
6343: 	// li r29,0
6344: 	ctx.r29.s64 = 0;
6345: loc_8245AC94:
6346: 	// bl 0x823c8be8
6347: 	ctx.lr = 0x8245AC98;
6348: 	sub_823C8BE8(ctx, base);
6349: 	// lwz r11,2340(r27)
6350: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 2340);
6351: 	// lwz r31,2352(r27)
6352: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r27.u32 + 2352);
6353: 	// mr r30,r3
6354: 	ctx.r30.u64 = ctx.r3.u64;
6355: 	// cmplwi cr6,r11,0
6356: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
6357: 	// bne cr6,0x8245acbc
6358: 	if (!ctx.cr6.eq) goto loc_8245ACBC;
6359: 	// li r3,0
6360: 	ctx.r3.s64 = 0;
6361: 	// b 0x8245acd0
6362: 	goto loc_8245ACD0;
6363: loc_8245ACB4:
6364: 	// mr r29,r11
6365: 	ctx.r29.u64 = ctx.r11.u64;
6366: 	// b 0x8245ac94
6367: 	goto loc_8245AC94;
6368: loc_8245ACBC:
6369: 	// lwz r3,2340(r27)
6370: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 2340);
6371: 	// lwz r11,0(r3)
6372: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6373: 	// lwz r11,576(r11)
6374: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
6375: 	// mtctr r11
6376: 	ctx.ctr.u64 = ctx.r11.u64;
6377: 	// bctrl 
6378: 	ctx.lr = 0x8245ACD0;
6379: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6380: loc_8245ACD0:
6381: 	// addi r9,r1,80
6382: 	ctx.r9.s64 = ctx.r1.s64 + 80;
6383: 	// li r8,1
6384: 	ctx.r8.s64 = 1;
6385: 	// mr r7,r30
6386: 	ctx.r7.u64 = ctx.r30.u64;
6387: 	// mr r6,r29
6388: 	ctx.r6.u64 = ctx.r29.u64;
6389: 	// mr r5,r28
6390: 	ctx.r5.u64 = ctx.r28.u64;
6391: 	// mr r4,r31
6392: 	ctx.r4.u64 = ctx.r31.u64;
6393: 	// bl 0x8245df78
6394: 	ctx.lr = 0x8245ACEC;
6395: 	sub_8245DF78(ctx, base);
6396: loc_8245ACEC:
6397: 	// addi r28,r28,1
6398: 	ctx.r28.s64 = ctx.r28.s64 + 1;
6399: 	// cmpwi cr6,r28,15
6400: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, 15, ctx.xer);
6401: 	// blt cr6,0x8245ac54
6402: 	if (ctx.cr6.lt) goto loc_8245AC54;
6403: loc_8245ACF8:
6404: 	// addi r4,r1,80
6405: 	ctx.r4.s64 = ctx.r1.s64 + 80;
6406: 	// mr r3,r25
6407: 	ctx.r3.u64 = ctx.r25.u64;
6408: 	// bl 0x8245ad10
6409: 	ctx.lr = 0x8245AD04;
6410: 	sub_8245AD10(ctx, base);
6411: 	// addi r1,r1,464
6412: 	ctx.r1.s64 = ctx.r1.s64 + 464;
6413: 	// b 0x827566fc
6414: 	__restgprlr_25(ctx, base);
6415: 	return;
6416: }

=== DEFINITION sub_8245AD10 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.21.cpp:6418-6885 ===
6418: DEFINE_REX_FUNC(sub_8245AD10) {
6419: 	REX_FUNC_PROLOGUE();
6420: 	PPCRegister temp{};
6421: 	uint32_t ea{};
6422: 	// mflr r12
6423: 	ctx.r12.u64 = ctx.lr;
6424: 	// bl 0x827566bc
6425: 	ctx.lr = 0x8245AD18;
6426: 	__savegprlr_29(ctx, base);
6427: 	// addi r12,r1,-32
6428: 	ctx.r12.s64 = ctx.r1.s64 + -32;
6429: 	// bl 0x827576c8
6430: 	ctx.lr = 0x8245AD20;
6431: 	__savefpr_28(ctx, base);
6432: 	// stwu r1,-144(r1)
6433: 	ea = -144 + ctx.r1.u32;
6434: 	REX_STORE_U32(ea, ctx.r1.u32);
6435: 	ctx.r1.u32 = ea;
6436: 	// lis r11,-32110
6437: 	ctx.r11.s64 = -2104360960;
6438: 	// lwz r9,104(r3)
6439: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r3.u32 + 104);
6440: 	// mr r31,r4
6441: 	ctx.r31.u64 = ctx.r4.u64;
6442: 	// rlwinm r10,r9,4,12,27
6443: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
6444: 	// li r30,0
6445: 	ctx.r30.s64 = 0;
6446: 	// lwz r11,-9744(r11)
6447: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9744);
6448: 	// lwz r11,172(r11)
6449: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
6450: 	// add r11,r11,r10
6451: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
6452: 	// lwz r10,0(r11)
6453: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
6454: 	// cmplw cr6,r10,r9
6455: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
6456: 	// bne cr6,0x8245ad54
6457: 	if (!ctx.cr6.eq) goto loc_8245AD54;
6458: 	// lwz r30,4(r11)
6459: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
6460: loc_8245AD54:
6461: 	// lwz r3,2340(r30)
6462: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
6463: 	// mr r29,r3
6464: 	ctx.r29.u64 = ctx.r3.u64;
6465: 	// lwz r11,0(r3)
6466: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6467: 	// lwz r11,660(r11)
6468: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 660);
6469: 	// mtctr r11
6470: 	ctx.ctr.u64 = ctx.r11.u64;
6471: 	// bctrl 
6472: 	ctx.lr = 0x8245AD6C;
6473: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6474: 	// lwz r3,2340(r30)
6475: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
6476: 	// fmr f29,f1
6477: 	ctx.fpscr.disableFlushMode();
6478: 	ctx.f29.f64 = ctx.f1.f64;
6479: 	// lwz r11,0(r3)
6480: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6481: 	// lwz r11,696(r11)
6482: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 696);
6483: 	// mtctr r11
6484: 	ctx.ctr.u64 = ctx.r11.u64;
6485: 	// bctrl 
6486: 	ctx.lr = 0x8245AD84;
6487: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6488: 	// lwz r3,2340(r30)
6489: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
6490: 	// fmr f28,f1
6491: 	ctx.fpscr.disableFlushMode();
6492: 	ctx.f28.f64 = ctx.f1.f64;
6493: 	// lwz r11,0(r3)
6494: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6495: 	// lwz r11,664(r11)
6496: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 664);
6497: 	// mtctr r11
6498: 	ctx.ctr.u64 = ctx.r11.u64;
6499: 	// bctrl 
6500: 	ctx.lr = 0x8245AD9C;
6501: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6502: 	// lwz r3,2340(r30)
6503: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
6504: 	// fmr f31,f1
6505: 	ctx.fpscr.disableFlushMode();
6506: 	ctx.f31.f64 = ctx.f1.f64;
6507: 	// lwz r11,0(r3)
6508: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6509: 	// lwz r11,700(r11)
6510: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 700);
6511: 	// mtctr r11
6512: 	ctx.ctr.u64 = ctx.r11.u64;
6513: 	// bctrl 
6514: 	ctx.lr = 0x8245ADB4;
6515: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6516: 	// lwz r11,0(r29)
6517: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6518: 	// mr r3,r29
6519: 	ctx.r3.u64 = ctx.r29.u64;
6520: 	// fmr f30,f1
6521: 	ctx.fpscr.disableFlushMode();
6522: 	ctx.f30.f64 = ctx.f1.f64;
6523: 	// lfs f1,28(r31)
6524: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 28);
6525: 	ctx.f1.f64 = double(temp.f32);
6526: 	// lwz r11,244(r11)
6527: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 244);
6528: 	// mtctr r11
6529: 	ctx.ctr.u64 = ctx.r11.u64;
6530: 	// bctrl 
6531: 	ctx.lr = 0x8245ADD0;
6532: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6533: 	// lwz r11,0(r29)
6534: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6535: 	// mr r3,r29
6536: 	ctx.r3.u64 = ctx.r29.u64;
6537: 	// lfs f1,32(r31)
6538: 	ctx.fpscr.disableFlushMode();
6539: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 32);
6540: 	ctx.f1.f64 = double(temp.f32);
6541: 	// lwz r11,248(r11)
6542: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 248);
6543: 	// mtctr r11
6544: 	ctx.ctr.u64 = ctx.r11.u64;
6545: 	// bctrl 
6546: 	ctx.lr = 0x8245ADE8;
6547: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6548: 	// lwz r11,0(r29)
6549: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6550: 	// mr r3,r29
6551: 	ctx.r3.u64 = ctx.r29.u64;
6552: 	// lfs f1,36(r31)
6553: 	ctx.fpscr.disableFlushMode();
6554: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 36);
6555: 	ctx.f1.f64 = double(temp.f32);
6556: 	// lwz r11,252(r11)
6557: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 252);
6558: 	// mtctr r11
6559: 	ctx.ctr.u64 = ctx.r11.u64;
6560: 	// bctrl 
6561: 	ctx.lr = 0x8245AE00;
6562: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6563: 	// lwz r11,0(r29)
6564: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6565: 	// mr r3,r29
6566: 	ctx.r3.u64 = ctx.r29.u64;
6567: 	// lfs f1,40(r31)
6568: 	ctx.fpscr.disableFlushMode();
6569: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 40);
6570: 	ctx.f1.f64 = double(temp.f32);
6571: 	// lwz r11,256(r11)
6572: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 256);
6573: 	// mtctr r11
6574: 	ctx.ctr.u64 = ctx.r11.u64;
6575: 	// bctrl 
6576: 	ctx.lr = 0x8245AE18;
6577: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6578: 	// lwz r11,0(r29)
6579: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6580: 	// mr r3,r29
6581: 	ctx.r3.u64 = ctx.r29.u64;
6582: 	// lfs f1,44(r31)
6583: 	ctx.fpscr.disableFlushMode();
6584: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 44);
6585: 	ctx.f1.f64 = double(temp.f32);
6586: 	// lwz r11,260(r11)
6587: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 260);
6588: 	// mtctr r11
6589: 	ctx.ctr.u64 = ctx.r11.u64;
6590: 	// bctrl 
6591: 	ctx.lr = 0x8245AE30;
6592: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6593: 	// lwz r11,0(r29)
6594: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6595: 	// mr r3,r29
6596: 	ctx.r3.u64 = ctx.r29.u64;
6597: 	// lfs f1,8(r31)
6598: 	ctx.fpscr.disableFlushMode();
6599: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 8);
6600: 	ctx.f1.f64 = double(temp.f32);
6601: 	// lwz r11,96(r11)
6602: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 96);
6603: 	// mtctr r11
6604: 	ctx.ctr.u64 = ctx.r11.u64;
6605: 	// bctrl 
6606: 	ctx.lr = 0x8245AE48;
6607: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6608: 	// lwz r11,0(r29)
6609: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6610: 	// mr r3,r29
6611: 	ctx.r3.u64 = ctx.r29.u64;
6612: 	// lfs f1,12(r31)
6613: 	ctx.fpscr.disableFlushMode();
6614: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 12);
6615: 	ctx.f1.f64 = double(temp.f32);
6616: 	// lwz r11,100(r11)
6617: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 100);
6618: 	// mtctr r11
6619: 	ctx.ctr.u64 = ctx.r11.u64;
6620: 	// bctrl 
6621: 	ctx.lr = 0x8245AE60;
6622: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6623: 	// lwz r11,0(r29)
6624: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6625: 	// mr r3,r29
6626: 	ctx.r3.u64 = ctx.r29.u64;
6627: 	// lfs f1,48(r31)
6628: 	ctx.fpscr.disableFlushMode();
6629: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 48);
6630: 	ctx.f1.f64 = double(temp.f32);
6631: 	// lwz r11,264(r11)
6632: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 264);
6633: 	// mtctr r11
6634: 	ctx.ctr.u64 = ctx.r11.u64;
6635: 	// bctrl 
6636: 	ctx.lr = 0x8245AE78;
6637: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6638: 	// lwz r11,0(r29)
6639: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6640: 	// mr r3,r29
6641: 	ctx.r3.u64 = ctx.r29.u64;
6642: 	// lfs f1,52(r31)
6643: 	ctx.fpscr.disableFlushMode();
6644: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 52);
6645: 	ctx.f1.f64 = double(temp.f32);
6646: 	// lwz r11,268(r11)
6647: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 268);
6648: 	// mtctr r11
6649: 	ctx.ctr.u64 = ctx.r11.u64;
6650: 	// bctrl 
6651: 	ctx.lr = 0x8245AE90;
6652: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6653: 	// lfs f1,56(r31)
6654: 	ctx.fpscr.disableFlushMode();
6655: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 56);
6656: 	ctx.f1.f64 = double(temp.f32);
6657: 	// mr r3,r29
6658: 	ctx.r3.u64 = ctx.r29.u64;
6659: 	// lwz r11,0(r29)
6660: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6661: 	// lwz r11,272(r11)
6662: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 272);
6663: 	// mtctr r11
6664: 	ctx.ctr.u64 = ctx.r11.u64;
6665: 	// bctrl 
6666: 	ctx.lr = 0x8245AEA8;
6667: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6668: 	// lwz r11,0(r29)
6669: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6670: 	// mr r3,r29
6671: 	ctx.r3.u64 = ctx.r29.u64;
6672: 	// lfs f1,60(r31)
6673: 	ctx.fpscr.disableFlushMode();
6674: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 60);
6675: 	ctx.f1.f64 = double(temp.f32);
6676: 	// lwz r11,276(r11)
6677: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 276);
6678: 	// mtctr r11
6679: 	ctx.ctr.u64 = ctx.r11.u64;
6680: 	// bctrl 
6681: 	ctx.lr = 0x8245AEC0;
6682: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6683: 	// lwz r11,0(r29)
6684: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6685: 	// mr r3,r29
6686: 	ctx.r3.u64 = ctx.r29.u64;
6687: 	// lfs f1,64(r31)
6688: 	ctx.fpscr.disableFlushMode();
6689: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 64);
6690: 	ctx.f1.f64 = double(temp.f32);
6691: 	// lwz r11,280(r11)
6692: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 280);
6693: 	// mtctr r11
6694: 	ctx.ctr.u64 = ctx.r11.u64;
6695: 	// bctrl 
6696: 	ctx.lr = 0x8245AED8;
6697: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6698: 	// lwz r11,0(r29)
6699: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6700: 	// mr r3,r29
6701: 	ctx.r3.u64 = ctx.r29.u64;
6702: 	// lfs f1,68(r31)
6703: 	ctx.fpscr.disableFlushMode();
6704: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 68);
6705: 	ctx.f1.f64 = double(temp.f32);
6706: 	// lwz r11,284(r11)
6707: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 284);
6708: 	// mtctr r11
6709: 	ctx.ctr.u64 = ctx.r11.u64;
6710: 	// bctrl 
6711: 	ctx.lr = 0x8245AEF0;
6712: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6713: 	// lwz r11,0(r29)
6714: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6715: 	// mr r3,r29
6716: 	ctx.r3.u64 = ctx.r29.u64;
6717: 	// lfs f1,72(r31)
6718: 	ctx.fpscr.disableFlushMode();
6719: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 72);
6720: 	ctx.f1.f64 = double(temp.f32);
6721: 	// lwz r11,288(r11)
6722: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 288);
6723: 	// mtctr r11
6724: 	ctx.ctr.u64 = ctx.r11.u64;
6725: 	// bctrl 
6726: 	ctx.lr = 0x8245AF08;
6727: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6728: 	// lwz r11,0(r29)
6729: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6730: 	// mr r3,r29
6731: 	ctx.r3.u64 = ctx.r29.u64;
6732: 	// lfs f1,76(r31)
6733: 	ctx.fpscr.disableFlushMode();
6734: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 76);
6735: 	ctx.f1.f64 = double(temp.f32);
6736: 	// lwz r11,292(r11)
6737: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 292);
6738: 	// mtctr r11
6739: 	ctx.ctr.u64 = ctx.r11.u64;
6740: 	// bctrl 
6741: 	ctx.lr = 0x8245AF20;
6742: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6743: 	// lwz r11,0(r29)
6744: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6745: 	// mr r3,r29
6746: 	ctx.r3.u64 = ctx.r29.u64;
6747: 	// lfs f1,80(r31)
6748: 	ctx.fpscr.disableFlushMode();
6749: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 80);
6750: 	ctx.f1.f64 = double(temp.f32);
6751: 	// lwz r11,300(r11)
6752: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 300);
6753: 	// mtctr r11
6754: 	ctx.ctr.u64 = ctx.r11.u64;
6755: 	// bctrl 
6756: 	ctx.lr = 0x8245AF38;
6757: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6758: 	// lwz r11,0(r29)
6759: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6760: 	// mr r3,r29
6761: 	ctx.r3.u64 = ctx.r29.u64;
6762: 	// lfs f1,84(r31)
6763: 	ctx.fpscr.disableFlushMode();
6764: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 84);
6765: 	ctx.f1.f64 = double(temp.f32);
6766: 	// lwz r11,304(r11)
6767: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 304);
6768: 	// mtctr r11
6769: 	ctx.ctr.u64 = ctx.r11.u64;
6770: 	// bctrl 
6771: 	ctx.lr = 0x8245AF50;
6772: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6773: 	// lwz r11,0(r29)
6774: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6775: 	// mr r3,r29
6776: 	ctx.r3.u64 = ctx.r29.u64;
6777: 	// lfs f1,88(r31)
6778: 	ctx.fpscr.disableFlushMode();
6779: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
6780: 	ctx.f1.f64 = double(temp.f32);
6781: 	// lwz r11,308(r11)
6782: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 308);
6783: 	// mtctr r11
6784: 	ctx.ctr.u64 = ctx.r11.u64;
6785: 	// bctrl 
6786: 	ctx.lr = 0x8245AF68;
6787: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6788: 	// lwz r11,0(r29)
6789: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6790: 	// mr r3,r29
6791: 	ctx.r3.u64 = ctx.r29.u64;
6792: 	// lfs f1,92(r31)
6793: 	ctx.fpscr.disableFlushMode();
6794: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 92);
6795: 	ctx.f1.f64 = double(temp.f32);
6796: 	// lwz r11,312(r11)
6797: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 312);
6798: 	// mtctr r11
6799: 	ctx.ctr.u64 = ctx.r11.u64;
6800: 	// bctrl 
6801: 	ctx.lr = 0x8245AF80;
6802: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6803: 	// fcmpu cr6,f29,f28
6804: 	ctx.fpscr.disableFlushMode();
6805: 	ctx.cr6.compare(ctx.f29.f64, ctx.f28.f64);
6806: 	// bne cr6,0x8245afb0
6807: 	if (!ctx.cr6.eq) goto loc_8245AFB0;
6808: 	// lwz r3,2340(r30)
6809: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
6810: 	// lwz r11,0(r3)
6811: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6812: 	// lwz r11,696(r11)
6813: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 696);
6814: 	// mtctr r11
6815: 	ctx.ctr.u64 = ctx.r11.u64;
6816: 	// bctrl 
6817: 	ctx.lr = 0x8245AF9C;
6818: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6819: 	// lwz r3,2340(r30)
6820: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
6821: 	// lwz r11,0(r3)
6822: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
6823: 	// lwz r11,72(r11)
6824: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 72);
6825: 	// mtctr r11
6826: 	ctx.ctr.u64 = ctx.r11.u64;
6827: 	// bctrl 
6828: 	ctx.lr = 0x8245AFB0;
6829: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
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

=== DEFINITION sub_824626F0 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.21.cpp:24945-27635 ===
24945: DEFINE_REX_FUNC(sub_824626F0) {
24946: 	REX_FUNC_PROLOGUE();
24947: 	PPCRegister temp{};
24948: 	uint32_t ea{};
24949: 	// mflr r12
24950: 	ctx.r12.u64 = ctx.lr;
24951: 	// bl 0x82756698
24952: 	ctx.lr = 0x824626F8;
24953: 	__savegprlr_20(ctx, base);
24954: 	// stfd f30,-120(r1)
24955: 	ctx.fpscr.disableFlushMode();
24956: 	REX_STORE_U64(ctx.r1.u32 + -120, ctx.f30.u64);
24957: 	// stfd f31,-112(r1)
24958: 	REX_STORE_U64(ctx.r1.u32 + -112, ctx.f31.u64);
24959: 	// stwu r1,-320(r1)
24960: 	ea = -320 + ctx.r1.u32;
24961: 	REX_STORE_U32(ea, ctx.r1.u32);
24962: 	ctx.r1.u32 = ea;
24963: 	// lis r11,-32112
24964: 	ctx.r11.s64 = -2104492032;
24965: 	// li r29,0
24966: 	ctx.r29.s64 = 0;
24967: 	// mr r31,r3
24968: 	ctx.r31.u64 = ctx.r3.u64;
24969: 	// mr r30,r4
24970: 	ctx.r30.u64 = ctx.r4.u64;
24971: 	// mr r27,r5
24972: 	ctx.r27.u64 = ctx.r5.u64;
24973: 	// addi r9,r11,15424
24974: 	ctx.r9.s64 = ctx.r11.s64 + 15424;
24975: 	// mr r8,r29
24976: 	ctx.r8.u64 = ctx.r29.u64;
24977: loc_82462720:
24978: 	// lwz r10,0(r9)
24979: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r9.u32 + 0);
24980: 	// mr r11,r30
24981: 	ctx.r11.u64 = ctx.r30.u64;
24982: 	// addi r7,r30,4
24983: 	ctx.r7.s64 = ctx.r30.s64 + 4;
24984: loc_8246272C:
24985: 	// lbz r6,0(r11)
24986: 	ctx.r6.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
24987: 	// lbz r5,0(r10)
24988: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r10.u32 + 0);
24989: 	// subf. r6,r5,r6
24990: 	ctx.r6.u64 = ctx.r6.u64 - ctx.r5.u64;
24991: 	ctx.cr0.compare<int32_t>(ctx.r6.s32, 0, ctx.xer);
24992: 	// bne 0x8246274c
24993: 	if (!ctx.cr0.eq) goto loc_8246274C;
24994: 	// addi r11,r11,1
24995: 	ctx.r11.s64 = ctx.r11.s64 + 1;
24996: 	// addi r10,r10,1
24997: 	ctx.r10.s64 = ctx.r10.s64 + 1;
24998: 	// cmpw cr6,r11,r7
24999: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r7.s32, ctx.xer);
25000: 	// bne cr6,0x8246272c
25001: 	if (!ctx.cr6.eq) goto loc_8246272C;
25002: loc_8246274C:
25003: 	// cmpwi r6,0
25004: 	ctx.cr0.compare<int32_t>(ctx.r6.s32, 0, ctx.xer);
25005: 	// beq 0x82462768
25006: 	if (ctx.cr0.eq) goto loc_82462768;
25007: 	// addi r8,r8,1
25008: 	ctx.r8.s64 = ctx.r8.s64 + 1;
25009: 	// addi r9,r9,4
25010: 	ctx.r9.s64 = ctx.r9.s64 + 4;
25011: 	// cmplwi cr6,r8,6
25012: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, 6, ctx.xer);
25013: 	// blt cr6,0x82462720
25014: 	if (ctx.cr6.lt) goto loc_82462720;
25015: 	// b 0x824638e4
25016: 	goto loc_824638E4;
25017: loc_82462768:
25018: 	// cmpwi cr6,r8,6
25019: 	ctx.cr6.compare<int32_t>(ctx.r8.s32, 6, ctx.xer);
25020: 	// beq cr6,0x824638e4
25021: 	if (ctx.cr6.eq) goto loc_824638E4;
25022: 	// cmplwi cr6,r8,1
25023: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, 1, ctx.xer);
25024: 	// blt cr6,0x824631b8
25025: 	if (ctx.cr6.lt) goto loc_824631B8;
25026: 	// beq cr6,0x82462f74
25027: 	if (ctx.cr6.eq) goto loc_82462F74;
25028: 	// cmplwi cr6,r8,3
25029: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, 3, ctx.xer);
25030: 	// blt cr6,0x82462a00
25031: 	if (ctx.cr6.lt) goto loc_82462A00;
25032: 	// beq cr6,0x82462914
25033: 	if (ctx.cr6.eq) goto loc_82462914;
25034: 	// cmplwi cr6,r8,5
25035: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, 5, ctx.xer);
25036: 	// blt cr6,0x824627f0
25037: 	if (ctx.cr6.lt) goto loc_824627F0;
25038: 	// bne cr6,0x824638e4
25039: 	if (!ctx.cr6.eq) goto loc_824638E4;
25040: 	// lha r11,4(r30)
25041: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 4));
25042: 	// lha r29,6(r30)
25043: 	ctx.r29.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 6));
25044: 	// mr. r30,r11
25045: 	ctx.r30.u64 = ctx.r11.u64;
25046: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
25047: 	// ble 0x824627c0
25048: 	if (!ctx.cr0.gt) goto loc_824627C0;
25049: 	// neg r5,r30
25050: 	ctx.r5.s64 = static_cast<int64_t>(-ctx.r30.u64);
25051: 	// li r4,0
25052: 	ctx.r4.s64 = 0;
25053: 	// mr r3,r31
25054: 	ctx.r3.u64 = ctx.r31.u64;
25055: 	// bl 0x82454000
25056: 	ctx.lr = 0x824627B4;
25057: 	sub_82454000(ctx, base);
25058: 	// li r4,0
25059: 	ctx.r4.s64 = 0;
25060: 	// mr r3,r31
25061: 	ctx.r3.u64 = ctx.r31.u64;
25062: 	// bl 0x824530c0
25063: 	ctx.lr = 0x824627C0;
25064: 	sub_824530C0(ctx, base);
25065: loc_824627C0:
25066: 	// cmpwi cr6,r29,0
25067: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
25068: 	// ble cr6,0x824638e4
25069: 	if (!ctx.cr6.gt) goto loc_824638E4;
25070: 	// neg r5,r29
25071: 	ctx.r5.s64 = static_cast<int64_t>(-ctx.r29.u64);
25072: 	// li r4,1
25073: 	ctx.r4.s64 = 1;
25074: 	// mr r3,r31
25075: 	ctx.r3.u64 = ctx.r31.u64;
25076: 	// bl 0x82454000
25077: 	ctx.lr = 0x824627D8;
25078: 	sub_82454000(ctx, base);
25079: 	// cmpwi cr6,r30,0
25080: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
25081: 	// bne cr6,0x824638e4
25082: 	if (!ctx.cr6.eq) goto loc_824638E4;
25083: 	// li r4,1
25084: 	ctx.r4.s64 = 1;
25085: 	// mr r3,r31
25086: 	ctx.r3.u64 = ctx.r31.u64;
25087: 	// bl 0x824530c0
25088: 	ctx.lr = 0x824627EC;
25089: 	sub_824530C0(ctx, base);
25090: 	// b 0x824638e4
25091: 	goto loc_824638E4;
25092: loc_824627F0:
25093: 	// lis r10,-32227
25094: 	ctx.r10.s64 = -2112028672;
25095: 	// lwz r3,4(r30)
25096: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
25097: 	// mr r11,r29
25098: 	ctx.r11.u64 = ctx.r29.u64;
25099: 	// addi r10,r10,18552
25100: 	ctx.r10.s64 = ctx.r10.s64 + 18552;
25101: 	// addi r10,r10,4
25102: 	ctx.r10.s64 = ctx.r10.s64 + 4;
25103: loc_82462804:
25104: 	// lwz r9,0(r10)
25105: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
25106: 	// cmplw cr6,r3,r9
25107: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
25108: 	// blt cr6,0x8246289c
25109: 	if (ctx.cr6.lt) goto loc_8246289C;
25110: 	// addi r11,r11,1
25111: 	ctx.r11.s64 = ctx.r11.s64 + 1;
25112: 	// addi r10,r10,4
25113: 	ctx.r10.s64 = ctx.r10.s64 + 4;
25114: 	// cmplwi cr6,r11,16
25115: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
25116: 	// blt cr6,0x82462804
25117: 	if (ctx.cr6.lt) goto loc_82462804;
25118: 	// mr r7,r29
25119: 	ctx.r7.u64 = ctx.r29.u64;
25120: loc_82462824:
25121: 	// bl 0x823c8be8
25122: 	ctx.lr = 0x82462828;
25123: 	sub_823C8BE8(ctx, base);
25124: 	// mr r4,r3
25125: 	ctx.r4.u64 = ctx.r3.u64;
25126: 	// cmpwi cr6,r7,13
25127: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 13, ctx.xer);
25128: 	// bne cr6,0x824638e4
25129: 	if (!ctx.cr6.eq) goto loc_824638E4;
25130: 	// cmplwi cr6,r3,22
25131: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 22, ctx.xer);
25132: 	// bne cr6,0x824628a4
25133: 	if (!ctx.cr6.eq) goto loc_824628A4;
25134: 	// lwz r3,8(r30)
25135: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
25136: 	// bl 0x8245cd58
25137: 	ctx.lr = 0x82462844;
25138: 	sub_8245CD58(ctx, base);
25139: 	// mr. r30,r3
25140: 	ctx.r30.u64 = ctx.r3.u64;
25141: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
25142: 	// beq 0x82462888
25143: 	if (ctx.cr0.eq) goto loc_82462888;
25144: 	// lwz r3,2340(r30)
25145: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 2340);
25146: 	// lwz r11,0(r3)
25147: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25148: 	// lwz r11,168(r11)
25149: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
25150: 	// mtctr r11
25151: 	ctx.ctr.u64 = ctx.r11.u64;
25152: 	// bctrl 
25153: 	ctx.lr = 0x82462860;
25154: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25155: 	// clrlwi. r11,r3,24
25156: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
25157: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25158: 	// beq 0x82462888
25159: 	if (ctx.cr0.eq) goto loc_82462888;
25160: 	// lwz r11,2352(r30)
25161: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 2352);
25162: 	// cmpwi cr6,r11,1
25163: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);
25164: 	// bne cr6,0x82462888
25165: 	if (!ctx.cr6.eq) goto loc_82462888;
25166: 	// li r4,0
25167: 	ctx.r4.s64 = 0;
25168: 	// mr r3,r30
25169: 	ctx.r3.u64 = ctx.r30.u64;
25170: 	// bl 0x8244ece0
25171: 	ctx.lr = 0x82462880;
25172: 	sub_8244ECE0(ctx, base);
25173: 	// mr r3,r30
25174: 	ctx.r3.u64 = ctx.r30.u64;
25175: 	// bl 0x8244e608
25176: 	ctx.lr = 0x82462888;
25177: 	sub_8244E608(ctx, base);
25178: loc_82462888:
25179: 	// li r4,97
25180: 	ctx.r4.s64 = 97;
25181: 	// mr r3,r31
25182: 	ctx.r3.u64 = ctx.r31.u64;
25183: 	// bl 0x82453960
25184: 	ctx.lr = 0x82462894;
25185: 	sub_82453960(ctx, base);
25186: 	// li r4,391
25187: 	ctx.r4.s64 = 391;
25188: 	// b 0x82462908
25189: 	goto loc_82462908;
25190: loc_8246289C:
25191: 	// mr r7,r11
25192: 	ctx.r7.u64 = ctx.r11.u64;
25193: 	// b 0x82462824
25194: 	goto loc_82462824;
25195: loc_824628A4:
25196: 	// mr r3,r31
25197: 	ctx.r3.u64 = ctx.r31.u64;
25198: 	// bl 0x824490c8
25199: 	ctx.lr = 0x824628AC;
25200: 	sub_824490C8(ctx, base);
25201: 	// lha r11,12(r30)
25202: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 12));
25203: 	// lha r29,14(r30)
25204: 	ctx.r29.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 14));
25205: 	// mr. r30,r11
25206: 	ctx.r30.u64 = ctx.r11.u64;
25207: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
25208: 	// ble 0x824628d8
25209: 	if (!ctx.cr0.gt) goto loc_824628D8;
25210: 	// neg r5,r30
25211: 	ctx.r5.s64 = static_cast<int64_t>(-ctx.r30.u64);
25212: 	// li r4,0
25213: 	ctx.r4.s64 = 0;
25214: 	// mr r3,r31
25215: 	ctx.r3.u64 = ctx.r31.u64;
25216: 	// bl 0x82454000
25217: 	ctx.lr = 0x824628CC;
25218: 	sub_82454000(ctx, base);
25219: 	// li r4,0
25220: 	ctx.r4.s64 = 0;
25221: 	// mr r3,r31
25222: 	ctx.r3.u64 = ctx.r31.u64;
25223: 	// bl 0x824530c0
25224: 	ctx.lr = 0x824628D8;
25225: 	sub_824530C0(ctx, base);
25226: loc_824628D8:
25227: 	// cmpwi cr6,r29,0
25228: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
25229: 	// ble cr6,0x82462904
25230: 	if (!ctx.cr6.gt) goto loc_82462904;
25231: 	// neg r5,r29
25232: 	ctx.r5.s64 = static_cast<int64_t>(-ctx.r29.u64);
25233: 	// li r4,1
25234: 	ctx.r4.s64 = 1;
25235: 	// mr r3,r31
25236: 	ctx.r3.u64 = ctx.r31.u64;
25237: 	// bl 0x82454000
25238: 	ctx.lr = 0x824628F0;
25239: 	sub_82454000(ctx, base);
25240: 	// cmpwi cr6,r30,0
25241: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
25242: 	// bne cr6,0x82462904
25243: 	if (!ctx.cr6.eq) goto loc_82462904;
25244: 	// li r4,1
25245: 	ctx.r4.s64 = 1;
25246: 	// mr r3,r31
25247: 	ctx.r3.u64 = ctx.r31.u64;
25248: 	// bl 0x824530c0
25249: 	ctx.lr = 0x82462904;
25250: 	sub_824530C0(ctx, base);
25251: loc_82462904:
25252: 	// li r4,183
25253: 	ctx.r4.s64 = 183;
25254: loc_82462908:
25255: 	// mr r3,r31
25256: 	ctx.r3.u64 = ctx.r31.u64;
25257: 	// bl 0x82453918
25258: 	ctx.lr = 0x82462910;
25259: 	sub_82453918(ctx, base);
25260: 	// b 0x824638e4
25261: 	goto loc_824638E4;
25262: loc_82462914:
25263: 	// lfs f0,12(r30)
25264: 	ctx.fpscr.disableFlushMode();
25265: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 12);
25266: 	ctx.f0.f64 = double(temp.f32);
25267: 	// lwz r3,2340(r31)
25268: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
25269: 	// stfs f0,2260(r31)
25270: 	temp.f32 = float(ctx.f0.f64);
25271: 	REX_STORE_U32(ctx.r31.u32 + 2260, temp.u32);
25272: 	// lfs f0,16(r30)
25273: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 16);
25274: 	ctx.f0.f64 = double(temp.f32);
25275: 	// stfs f0,2264(r31)
25276: 	temp.f32 = float(ctx.f0.f64);
25277: 	REX_STORE_U32(ctx.r31.u32 + 2264, temp.u32);
25278: 	// lwz r11,0(r3)
25279: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25280: 	// lwz r10,4(r30)
25281: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
25282: 	// rlwinm r4,r10,1,31,31
25283: 	ctx.r4.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 1) & 0x1;
25284: 	// lwz r11,60(r11)
25285: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 60);
25286: 	// mtctr r11
25287: 	ctx.ctr.u64 = ctx.r11.u64;
25288: 	// bctrl 
25289: 	ctx.lr = 0x82462940;
25290: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25291: 	// lwz r3,2340(r31)
25292: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
25293: 	// cmplwi cr6,r3,0
25294: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
25295: 	// beq cr6,0x82462968
25296: 	if (ctx.cr6.eq) goto loc_82462968;
25297: 	// lwz r11,0(r3)
25298: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25299: 	// lwz r11,576(r11)
25300: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
25301: 	// mtctr r11
25302: 	ctx.ctr.u64 = ctx.r11.u64;
25303: 	// bctrl 
25304: 	ctx.lr = 0x8246295C;
25305: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25306: 	// cmpwi cr6,r3,16
25307: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 16, ctx.xer);
25308: 	// li r11,1
25309: 	ctx.r11.s64 = 1;
25310: 	// beq cr6,0x8246296c
25311: 	if (ctx.cr6.eq) goto loc_8246296C;
25312: loc_82462968:
25313: 	// mr r11,r29
25314: 	ctx.r11.u64 = ctx.r29.u64;
25315: loc_8246296C:
25316: 	// clrlwi. r11,r11,24
25317: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
25318: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25319: 	// beq 0x8246298c
25320: 	if (ctx.cr0.eq) goto loc_8246298C;
25321: 	// lfs f13,2800(r31)
25322: 	ctx.fpscr.disableFlushMode();
25323: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2800);
25324: 	ctx.f13.f64 = double(temp.f32);
25325: 	// lfs f0,2848(r31)
25326: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2848);
25327: 	ctx.f0.f64 = double(temp.f32);
25328: 	// fsubs f0,f0,f13
25329: 	ctx.f0.f64 = double(float(ctx.f0.f64 - ctx.f13.f64));
25330: 	// lfs f13,2264(r31)
25331: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2264);
25332: 	ctx.f13.f64 = double(temp.f32);
25333: 	// fadds f0,f0,f13
25334: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
25335: 	// stfs f0,2264(r31)
25336: 	temp.f32 = float(ctx.f0.f64);
25337: 	REX_STORE_U32(ctx.r31.u32 + 2264, temp.u32);
25338: loc_8246298C:
25339: 	// lbz r11,4(r30)
25340: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 4);
25341: 	// clrlwi r11,r11,27
25342: 	ctx.r11.u64 = ctx.r11.u32 & 0x1F;
25343: 	// cmplwi cr6,r11,32
25344: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 32, ctx.xer);
25345: 	// ble cr6,0x824629a0
25346: 	if (!ctx.cr6.gt) goto loc_824629A0;
25347: 	// li r11,32
25348: 	ctx.r11.s64 = 32;
25349: loc_824629A0:
25350: 	// clrlwi. r29,r11,16
25351: 	ctx.r29.u64 = ctx.r11.u32 & 0xFFFF;
25352: 	ctx.cr0.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
25353: 	// addi r11,r30,20
25354: 	ctx.r11.s64 = ctx.r30.s64 + 20;
25355: 	// beq 0x824638e4
25356: 	if (ctx.cr0.eq) goto loc_824638E4;
25357: 	// addi r30,r11,-2
25358: 	ctx.r30.s64 = ctx.r11.s64 + -2;
25359: loc_824629B0:
25360: 	// lbz r9,9(r30)
25361: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r30.u32 + 9);
25362: 	// lfs f1,14(r30)
25363: 	ctx.fpscr.disableFlushMode();
25364: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 14);
25365: 	ctx.f1.f64 = double(temp.f32);
25366: 	// lbz r28,18(r30)
25367: 	ctx.r28.u64 = REX_LOAD_U8(ctx.r30.u32 + 18);
25368: 	// mr r3,r31
25369: 	ctx.r3.u64 = ctx.r31.u64;
25370: 	// extsb r6,r9
25371: 	ctx.r6.s64 = ctx.r9.s8;
25372: 	// lbz r27,19(r30)
25373: 	ctx.r27.u64 = REX_LOAD_U8(ctx.r30.u32 + 19);
25374: 	// lhz r4,2(r30)
25375: 	ctx.r4.u64 = REX_LOAD_U16(ctx.r30.u32 + 2);
25376: 	// lbz r5,8(r30)
25377: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r30.u32 + 8);
25378: 	// lbz r7,10(r30)
25379: 	ctx.r7.u64 = REX_LOAD_U8(ctx.r30.u32 + 10);
25380: 	// lbz r8,11(r30)
25381: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r30.u32 + 11);
25382: 	// lhz r9,4(r30)
25383: 	ctx.r9.u64 = REX_LOAD_U16(ctx.r30.u32 + 4);
25384: 	// lhz r10,6(r30)
25385: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r30.u32 + 6);
25386: 	// lbzu r11,20(r30)
25387: 	ea = 20 + ctx.r30.u32;
25388: 	ctx.r11.u64 = REX_LOAD_U8(ea);
25389: 	ctx.r30.u32 = ea;
25390: 	// stw r28,92(r1)
25391: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r28.u32);
25392: 	// stw r27,100(r1)
25393: 	REX_STORE_U32(ctx.r1.u32 + 100, ctx.r27.u32);
25394: 	// stw r11,108(r1)
25395: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r11.u32);
25396: 	// bl 0x8244ca98
25397: 	ctx.lr = 0x824629F4;
25398: 	sub_8244CA98(ctx, base);
25399: 	// addic. r29,r29,-1
25400: 	ctx.xer.ca = ctx.r29.u32 > 0;
25401: 	ctx.r29.s64 = ctx.r29.s64 + -1;
25402: 	ctx.cr0.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
25403: 	// bne 0x824629b0
25404: 	if (!ctx.cr0.eq) goto loc_824629B0;
25405: 	// b 0x824638e4
25406: 	goto loc_824638E4;
25407: loc_82462A00:
25408: 	// lwz r3,2340(r31)
25409: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
25410: 	// lwz r4,4(r30)
25411: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
25412: 	// lwz r11,0(r3)
25413: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25414: 	// lwz r11,532(r11)
25415: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 532);
25416: 	// mtctr r11
25417: 	ctx.ctr.u64 = ctx.r11.u64;
25418: 	// bctrl 
25419: 	ctx.lr = 0x82462A18;
25420: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25421: 	// lwz r11,4(r30)
25422: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
25423: 	// cmpwi cr6,r11,13
25424: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 13, ctx.xer);
25425: 	// beq cr6,0x824638e4
25426: 	if (ctx.cr6.eq) goto loc_824638E4;
25427: 	// lwz r11,2352(r31)
25428: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2352);
25429: 	// lis r26,-32110
25430: 	ctx.r26.s64 = -2104360960;
25431: 	// cmpwi cr6,r11,1
25432: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);
25433: 	// bne cr6,0x82462b3c
25434: 	if (!ctx.cr6.eq) goto loc_82462B3C;
25435: 	// clrlwi. r11,r27,24
25436: 	ctx.r11.u64 = ctx.r27.u32 & 0xFF;
25437: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25438: 	// bne 0x82462b3c
25439: 	if (!ctx.cr0.eq) goto loc_82462B3C;
25440: 	// lwz r3,2340(r31)
25441: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
25442: 	// lwz r11,0(r3)
25443: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25444: 	// lwz r11,156(r11)
25445: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
25446: 	// mtctr r11
25447: 	ctx.ctr.u64 = ctx.r11.u64;
25448: 	// bctrl 
25449: 	ctx.lr = 0x82462A50;
25450: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25451: 	// clrlwi. r11,r3,24
25452: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
25453: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25454: 	// bne 0x824638e4
25455: 	if (!ctx.cr0.eq) goto loc_824638E4;
25456: 	// lwz r3,2340(r31)
25457: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
25458: 	// lwz r11,0(r3)
25459: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25460: 	// lwz r11,168(r11)
25461: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
25462: 	// mtctr r11
25463: 	ctx.ctr.u64 = ctx.r11.u64;
25464: 	// bctrl 
25465: 	ctx.lr = 0x82462A6C;
25466: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25467: 	// lha r11,8(r30)
25468: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 8));
25469: 	// mr r28,r3
25470: 	ctx.r28.u64 = ctx.r3.u64;
25471: 	// neg r11,r11
25472: 	ctx.r11.s64 = static_cast<int64_t>(-ctx.r11.u64);
25473: 	// mr r3,r31
25474: 	ctx.r3.u64 = ctx.r31.u64;
25475: 	// extsw r11,r11
25476: 	ctx.r11.s64 = ctx.r11.s32;
25477: 	// std r11,144(r1)
25478: 	REX_STORE_U64(ctx.r1.u32 + 144, ctx.r11.u64);
25479: 	// lfd f0,144(r1)
25480: 	ctx.fpscr.disableFlushMode();
25481: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 144);
25482: 	// fcfid f0,f0
25483: 	ctx.f0.f64 = double(ctx.f0.s64);
25484: 	// frsp f1,f0
25485: 	ctx.f1.f64 = double(float(ctx.f0.f64));
25486: 	// bl 0x8244e268
25487: 	ctx.lr = 0x82462A94;
25488: 	sub_8244E268(ctx, base);
25489: 	// clrlwi. r11,r28,24
25490: 	ctx.r11.u64 = ctx.r28.u32 & 0xFF;
25491: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25492: 	// beq 0x82462aec
25493: 	if (ctx.cr0.eq) goto loc_82462AEC;
25494: 	// lwz r3,2340(r31)
25495: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
25496: 	// lwz r11,0(r3)
25497: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25498: 	// lwz r11,156(r11)
25499: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
25500: 	// mtctr r11
25501: 	ctx.ctr.u64 = ctx.r11.u64;
25502: 	// bctrl 
25503: 	ctx.lr = 0x82462AB0;
25504: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25505: 	// clrlwi. r11,r3,24
25506: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
25507: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25508: 	// beq 0x82462aec
25509: 	if (ctx.cr0.eq) goto loc_82462AEC;
25510: 	// lwz r28,-9784(r26)
25511: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r26.u32 + -9784);
25512: 	// cmplwi cr6,r28,0
25513: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 0, ctx.xer);
25514: 	// beq cr6,0x82462ae0
25515: 	if (ctx.cr6.eq) goto loc_82462AE0;
25516: 	// bl 0x82223348
25517: 	ctx.lr = 0x82462AC8;
25518: 	sub_82223348(ctx, base);
25519: 	// lwz r11,4024(r3)
25520: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4024);
25521: 	// cmpwi cr6,r11,2
25522: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
25523: 	// beq cr6,0x82462ae0
25524: 	if (ctx.cr6.eq) goto loc_82462AE0;
25525: 	// lwz r11,84(r28)
25526: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 84);
25527: 	// addi r11,r11,1
25528: 	ctx.r11.s64 = ctx.r11.s64 + 1;
25529: 	// stw r11,84(r28)
25530: 	REX_STORE_U32(ctx.r28.u32 + 84, ctx.r11.u32);
25531: loc_82462AE0:
25532: 	// li r4,5
25533: 	ctx.r4.s64 = 5;
25534: 	// mr r3,r31
25535: 	ctx.r3.u64 = ctx.r31.u64;
25536: 	// bl 0x82454070
25537: 	ctx.lr = 0x82462AEC;
25538: 	sub_82454070(ctx, base);
25539: loc_82462AEC:
25540: 	// lwz r3,2340(r31)
25541: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
25542: 	// lwz r11,0(r3)
25543: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25544: 	// lwz r11,156(r11)
25545: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
25546: 	// mtctr r11
25547: 	ctx.ctr.u64 = ctx.r11.u64;
25548: 	// bctrl 
25549: 	ctx.lr = 0x82462B00;
25550: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25551: 	// clrlwi. r11,r3,24
25552: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
25553: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25554: 	// beq 0x82462b24
25555: 	if (ctx.cr0.eq) goto loc_82462B24;
25556: 	// lwz r3,2340(r31)
25557: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
25558: 	// li r5,0
25559: 	ctx.r5.s64 = 0;
25560: 	// li r4,31
25561: 	ctx.r4.s64 = 31;
25562: 	// lwz r11,0(r3)
25563: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25564: 	// lwz r11,344(r11)
25565: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 344);
25566: 	// mtctr r11
25567: 	ctx.ctr.u64 = ctx.r11.u64;
25568: 	// bctrl 
25569: 	ctx.lr = 0x82462B24;
25570: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25571: loc_82462B24:
25572: 	// lha r11,8(r30)
25573: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 8));
25574: 	// li r10,2
25575: 	ctx.r10.s64 = 2;
25576: 	// stw r10,2728(r31)
25577: 	REX_STORE_U32(ctx.r31.u32 + 2728, ctx.r10.u32);
25578: 	// mr r3,r31
25579: 	ctx.r3.u64 = ctx.r31.u64;
25580: 	// stw r11,2736(r31)
25581: 	REX_STORE_U32(ctx.r31.u32 + 2736, ctx.r11.u32);
25582: 	// bl 0x82452df0
25583: 	ctx.lr = 0x82462B3C;
25584: 	sub_82452DF0(ctx, base);
25585: loc_82462B3C:
25586: 	// lwz r11,2352(r31)
25587: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2352);
25588: 	// cmpwi cr6,r11,1
25589: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);
25590: 	// beq cr6,0x82462f68
25591: 	if (ctx.cr6.eq) goto loc_82462F68;
25592: 	// clrlwi. r11,r27,24
25593: 	ctx.r11.u64 = ctx.r27.u32 & 0xFF;
25594: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25595: 	// beq 0x82462f68
25596: 	if (ctx.cr0.eq) goto loc_82462F68;
25597: 	// lwz r11,24(r30)
25598: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
25599: 	// rlwinm. r10,r11,0,5,5
25600: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x4000000;
25601: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
25602: 	// rlwinm r28,r11,9,30,31
25603: 	ctx.r28.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 9) & 0x3;
25604: 	// beq 0x82462c74
25605: 	if (ctx.cr0.eq) goto loc_82462C74;
25606: 	// lha r11,18(r30)
25607: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 18));
25608: 	// addi r27,r1,144
25609: 	ctx.r27.s64 = ctx.r1.s64 + 144;
25610: 	// std r11,144(r1)
25611: 	REX_STORE_U64(ctx.r1.u32 + 144, ctx.r11.u64);
25612: 	// addi r10,r1,128
25613: 	ctx.r10.s64 = ctx.r1.s64 + 128;
25614: 	// lha r9,16(r30)
25615: 	ctx.r9.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 16));
25616: 	// addi r24,r1,176
25617: 	ctx.r24.s64 = ctx.r1.s64 + 176;
25618: 	// lha r8,14(r30)
25619: 	ctx.r8.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 14));
25620: 	// addi r23,r1,144
25621: 	ctx.r23.s64 = ctx.r1.s64 + 144;
25622: 	// lfd f0,144(r1)
25623: 	ctx.fpscr.disableFlushMode();
25624: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 144);
25625: 	// std r9,144(r1)
25626: 	REX_STORE_U64(ctx.r1.u32 + 144, ctx.r9.u64);
25627: 	// lha r7,12(r30)
25628: 	ctx.r7.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 12));
25629: 	// fcfid f0,f0
25630: 	ctx.f0.f64 = double(ctx.f0.s64);
25631: 	// mr r11,r8
25632: 	ctx.r11.u64 = ctx.r8.u64;
25633: 	// frsp f0,f0
25634: 	ctx.f0.f64 = double(float(ctx.f0.f64));
25635: 	// addi r11,r1,160
25636: 	ctx.r11.s64 = ctx.r1.s64 + 160;
25637: 	// lhz r5,22(r30)
25638: 	ctx.r5.u64 = REX_LOAD_U16(ctx.r30.u32 + 22);
25639: 	// mr r9,r7
25640: 	ctx.r9.u64 = ctx.r7.u64;
25641: 	// lhz r4,20(r30)
25642: 	ctx.r4.u64 = REX_LOAD_U16(ctx.r30.u32 + 20);
25643: 	// lfd f13,144(r1)
25644: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 144);
25645: 	// std r8,144(r1)
25646: 	REX_STORE_U64(ctx.r1.u32 + 144, ctx.r8.u64);
25647: 	// lfd f12,144(r1)
25648: 	ctx.f12.u64 = REX_LOAD_U64(ctx.r1.u32 + 144);
25649: 	// std r7,144(r1)
25650: 	REX_STORE_U64(ctx.r1.u32 + 144, ctx.r7.u64);
25651: 	// lfd f11,144(r1)
25652: 	ctx.f11.u64 = REX_LOAD_U64(ctx.r1.u32 + 144);
25653: 	// fcfid f13,f13
25654: 	ctx.f13.f64 = double(ctx.f13.s64);
25655: 	// fcfid f12,f12
25656: 	ctx.f12.f64 = double(ctx.f12.s64);
25657: 	// addi r25,r1,128
25658: 	ctx.r25.s64 = ctx.r1.s64 + 128;
25659: 	// addi r9,r1,160
25660: 	ctx.r9.s64 = ctx.r1.s64 + 160;
25661: 	// stfs f0,128(r1)
25662: 	temp.f32 = float(ctx.f0.f64);
25663: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
25664: 	// stfs f0,132(r1)
25665: 	temp.f32 = float(ctx.f0.f64);
25666: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
25667: 	// addi r22,r1,176
25668: 	ctx.r22.s64 = ctx.r1.s64 + 176;
25669: 	// stfs f0,140(r1)
25670: 	temp.f32 = float(ctx.f0.f64);
25671: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
25672: 	// addi r8,r1,128
25673: 	ctx.r8.s64 = ctx.r1.s64 + 128;
25674: 	// stfs f0,136(r1)
25675: 	temp.f32 = float(ctx.f0.f64);
25676: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
25677: 	// li r7,0
25678: 	ctx.r7.s64 = 0;
25679: 	// lvx128 v63,r0,r10
25680: 	ea = (ctx.r10.u32) & ~0xF;
25681: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25682: 	// mr r6,r28
25683: 	ctx.r6.u64 = ctx.r28.u64;
25684: 	// addi r3,r1,144
25685: 	ctx.r3.s64 = ctx.r1.s64 + 144;
25686: 	// frsp f13,f13
25687: 	ctx.f13.f64 = double(float(ctx.f13.f64));
25688: 	// stfs f13,156(r1)
25689: 	temp.f32 = float(ctx.f13.f64);
25690: 	REX_STORE_U32(ctx.r1.u32 + 156, temp.u32);
25691: 	// stfs f13,152(r1)
25692: 	temp.f32 = float(ctx.f13.f64);
25693: 	REX_STORE_U32(ctx.r1.u32 + 152, temp.u32);
25694: 	// frsp f0,f12
25695: 	ctx.f0.f64 = double(float(ctx.f12.f64));
25696: 	// stfs f13,148(r1)
25697: 	temp.f32 = float(ctx.f13.f64);
25698: 	REX_STORE_U32(ctx.r1.u32 + 148, temp.u32);
25699: 	// stfs f13,144(r1)
25700: 	temp.f32 = float(ctx.f13.f64);
25701: 	REX_STORE_U32(ctx.r1.u32 + 144, temp.u32);
25702: 	// lvx128 v62,r0,r27
25703: 	ea = (ctx.r27.u32) & ~0xF;
25704: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25705: 	// stfs f0,148(r1)
25706: 	temp.f32 = float(ctx.f0.f64);
25707: 	REX_STORE_U32(ctx.r1.u32 + 148, temp.u32);
25708: 	// stfs f0,144(r1)
25709: 	temp.f32 = float(ctx.f0.f64);
25710: 	REX_STORE_U32(ctx.r1.u32 + 144, temp.u32);
25711: 	// stfs f0,156(r1)
25712: 	temp.f32 = float(ctx.f0.f64);
25713: 	REX_STORE_U32(ctx.r1.u32 + 156, temp.u32);
25714: 	// stfs f0,152(r1)
25715: 	temp.f32 = float(ctx.f0.f64);
25716: 	REX_STORE_U32(ctx.r1.u32 + 152, temp.u32);
25717: 	// stvx128 v62,r0,r25
25718: 	ea = (ctx.r25.u32) & ~0xF;
25719: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v62.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25720: 	// fcfid f11,f11
25721: 	ctx.f11.f64 = double(ctx.f11.s64);
25722: 	// lfs f12,128(r1)
25723: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
25724: 	ctx.f12.f64 = double(temp.f32);
25725: 	// frsp f11,f11
25726: 	ctx.f11.f64 = double(float(ctx.f11.f64));
25727: 	// stfs f11,160(r1)
25728: 	temp.f32 = float(ctx.f11.f64);
25729: 	REX_STORE_U32(ctx.r1.u32 + 160, temp.u32);
25730: 	// stfs f11,172(r1)
25731: 	temp.f32 = float(ctx.f11.f64);
25732: 	REX_STORE_U32(ctx.r1.u32 + 172, temp.u32);
25733: 	// stfs f11,168(r1)
25734: 	temp.f32 = float(ctx.f11.f64);
25735: 	REX_STORE_U32(ctx.r1.u32 + 168, temp.u32);
25736: 	// stfs f11,164(r1)
25737: 	temp.f32 = float(ctx.f11.f64);
25738: 	REX_STORE_U32(ctx.r1.u32 + 164, temp.u32);
25739: 	// lvx128 v61,r0,r11
25740: 	ea = (ctx.r11.u32) & ~0xF;
25741: 	simde_mm_store_si128((simde__m128i*)ctx.v61.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25742: 	// stvx128 v61,r0,r24
25743: 	ea = (ctx.r24.u32) & ~0xF;
25744: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v61.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25745: 	// stvx128 v63,r0,r9
25746: 	ea = (ctx.r9.u32) & ~0xF;
25747: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25748: 	// lvx128 v63,r0,r23
25749: 	ea = (ctx.r23.u32) & ~0xF;
25750: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25751: 	// lfs f11,176(r1)
25752: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 176);
25753: 	ctx.f11.f64 = double(temp.f32);
25754: 	// stvx128 v63,r0,r22
25755: 	ea = (ctx.r22.u32) & ~0xF;
25756: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25757: 	// lfs f0,176(r1)
25758: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 176);
25759: 	ctx.f0.f64 = double(temp.f32);
25760: 	// lfs f13,160(r1)
25761: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 160);
25762: 	ctx.f13.f64 = double(temp.f32);
25763: 	// stfs f11,144(r1)
25764: 	temp.f32 = float(ctx.f11.f64);
25765: 	REX_STORE_U32(ctx.r1.u32 + 144, temp.u32);
25766: 	// stfs f13,132(r1)
25767: 	temp.f32 = float(ctx.f13.f64);
25768: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
25769: 	// stfs f0,148(r1)
25770: 	temp.f32 = float(ctx.f0.f64);
25771: 	REX_STORE_U32(ctx.r1.u32 + 148, temp.u32);
25772: 	// stfs f12,128(r1)
25773: 	temp.f32 = float(ctx.f12.f64);
25774: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
25775: 	// bl 0x82228d38
25776: 	ctx.lr = 0x82462C74;
25777: 	sub_82228D38(ctx, base);
25778: loc_82462C74:
25779: 	// cmpwi cr6,r28,2
25780: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, 2, ctx.xer);
25781: 	// beq cr6,0x824638e4
25782: 	if (ctx.cr6.eq) goto loc_824638E4;
25783: 	// li r4,0
25784: 	ctx.r4.s64 = 0;
25785: 	// lha r5,8(r30)
25786: 	ctx.r5.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 8));
25787: 	// mr r3,r31
25788: 	ctx.r3.u64 = ctx.r31.u64;
25789: 	// bl 0x82454000
25790: 	ctx.lr = 0x82462C8C;
25791: 	sub_82454000(ctx, base);
25792: 	// mr r3,r31
25793: 	ctx.r3.u64 = ctx.r31.u64;
25794: 	// bl 0x82452df0
25795: 	ctx.lr = 0x82462C94;
25796: 	sub_82452DF0(ctx, base);
25797: 	// lwz r11,24(r30)
25798: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
25799: 	// rlwinm. r11,r11,0,4,4
25800: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x8000000;
25801: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25802: 	// beq 0x82462cd0
25803: 	if (ctx.cr0.eq) goto loc_82462CD0;
25804: 	// li r7,0
25805: 	ctx.r7.s64 = 0;
25806: 	// lwz r3,2528(r31)
25807: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2528);
25808: 	// li r6,0
25809: 	ctx.r6.s64 = 0;
25810: 	// li r5,1
25811: 	ctx.r5.s64 = 1;
25812: 	// li r4,2
25813: 	ctx.r4.s64 = 2;
25814: 	// bl 0x82464870
25815: 	ctx.lr = 0x82462CB8;
25816: 	sub_82464870(ctx, base);
25817: 	// lwz r11,32(r30)
25818: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 32);
25819: 	// cmplwi cr6,r11,0
25820: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25821: 	// bne cr6,0x82462cd0
25822: 	if (!ctx.cr6.eq) goto loc_82462CD0;
25823: 	// li r4,51
25824: 	ctx.r4.s64 = 51;
25825: 	// mr r3,r31
25826: 	ctx.r3.u64 = ctx.r31.u64;
25827: 	// bl 0x82453918
25828: 	ctx.lr = 0x82462CD0;
25829: 	sub_82453918(ctx, base);
25830: loc_82462CD0:
25831: 	// lwz r11,24(r30)
25832: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
25833: 	// rlwinm. r10,r11,0,0,0
25834: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x80000000;
25835: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
25836: 	// beq 0x82462d18
25837: 	if (ctx.cr0.eq) goto loc_82462D18;
25838: 	// rlwinm. r11,r11,0,1,1
25839: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x40000000;
25840: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25841: 	// beq 0x82462d18
25842: 	if (ctx.cr0.eq) goto loc_82462D18;
25843: 	// lwz r28,-9784(r26)
25844: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r26.u32 + -9784);
25845: 	// cmplwi cr6,r28,0
25846: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 0, ctx.xer);
25847: 	// beq cr6,0x82462d0c
25848: 	if (ctx.cr6.eq) goto loc_82462D0C;
25849: 	// bl 0x82223348
25850: 	ctx.lr = 0x82462CF4;
25851: 	sub_82223348(ctx, base);
25852: 	// lwz r11,4024(r3)
25853: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4024);
25854: 	// cmpwi cr6,r11,2
25855: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
25856: 	// beq cr6,0x82462d0c
25857: 	if (ctx.cr6.eq) goto loc_82462D0C;
25858: 	// lwz r11,84(r28)
25859: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 84);
25860: 	// addi r11,r11,1
25861: 	ctx.r11.s64 = ctx.r11.s64 + 1;
25862: 	// stw r11,84(r28)
25863: 	REX_STORE_U32(ctx.r28.u32 + 84, ctx.r11.u32);
25864: loc_82462D0C:
25865: 	// li r4,5
25866: 	ctx.r4.s64 = 5;
25867: 	// mr r3,r31
25868: 	ctx.r3.u64 = ctx.r31.u64;
25869: 	// bl 0x82454070
25870: 	ctx.lr = 0x82462D18;
25871: 	sub_82454070(ctx, base);
25872: loc_82462D18:
25873: 	// lis r11,-32110
25874: 	ctx.r11.s64 = -2104360960;
25875: 	// lwz r4,32(r30)
25876: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 32);
25877: 	// rlwinm r10,r4,4,12,27
25878: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r4.u32 | (ctx.r4.u64 << 32), 4) & 0xFFFF0;
25879: 	// lwz r11,-9744(r11)
25880: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9744);
25881: 	// lwz r11,172(r11)
25882: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
25883: 	// add r11,r10,r11
25884: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
25885: 	// lwz r10,0(r11)
25886: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
25887: 	// cmplw cr6,r10,r4
25888: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r4.u32, ctx.xer);
25889: 	// bne cr6,0x82462f68
25890: 	if (!ctx.cr6.eq) goto loc_82462F68;
25891: 	// lwz r27,4(r11)
25892: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
25893: 	// cmplwi cr6,r27,0
25894: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
25895: 	// beq cr6,0x82462f68
25896: 	if (ctx.cr6.eq) goto loc_82462F68;
25897: 	// lwz r11,8(r27)
25898: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 8);
25899: 	// rlwinm. r11,r11,31,31,31
25900: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 31) & 0x1;
25901: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25902: 	// beq 0x82462f68
25903: 	if (ctx.cr0.eq) goto loc_82462F68;
25904: 	// lwz r11,24(r30)
25905: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
25906: 	// rlwinm. r11,r11,0,6,6
25907: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x2000000;
25908: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25909: 	// beq 0x82462dcc
25910: 	if (ctx.cr0.eq) goto loc_82462DCC;
25911: 	// addi r11,r1,160
25912: 	ctx.r11.s64 = ctx.r1.s64 + 160;
25913: 	// lfs f0,2284(r31)
25914: 	ctx.fpscr.disableFlushMode();
25915: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2284);
25916: 	ctx.f0.f64 = double(temp.f32);
25917: 	// addi r10,r1,160
25918: 	ctx.r10.s64 = ctx.r1.s64 + 160;
25919: 	// stfs f0,160(r1)
25920: 	temp.f32 = float(ctx.f0.f64);
25921: 	REX_STORE_U32(ctx.r1.u32 + 160, temp.u32);
25922: 	// addi r8,r1,160
25923: 	ctx.r8.s64 = ctx.r1.s64 + 160;
25924: 	// stfs f0,164(r1)
25925: 	temp.f32 = float(ctx.f0.f64);
25926: 	REX_STORE_U32(ctx.r1.u32 + 164, temp.u32);
25927: 	// addi r9,r1,176
25928: 	ctx.r9.s64 = ctx.r1.s64 + 176;
25929: 	// stfs f0,172(r1)
25930: 	temp.f32 = float(ctx.f0.f64);
25931: 	REX_STORE_U32(ctx.r1.u32 + 172, temp.u32);
25932: 	// stfs f0,168(r1)
25933: 	temp.f32 = float(ctx.f0.f64);
25934: 	REX_STORE_U32(ctx.r1.u32 + 168, temp.u32);
25935: 	// li r7,0
25936: 	ctx.r7.s64 = 0;
25937: 	// lfs f0,2288(r31)
25938: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2288);
25939: 	ctx.f0.f64 = double(temp.f32);
25940: 	// li r6,1
25941: 	ctx.r6.s64 = 1;
25942: 	// addi r5,r1,144
25943: 	ctx.r5.s64 = ctx.r1.s64 + 144;
25944: 	// lwz r3,4(r31)
25945: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
25946: 	// lvx128 v63,r0,r11
25947: 	ea = (ctx.r11.u32) & ~0xF;
25948: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25949: 	// stfs f0,160(r1)
25950: 	temp.f32 = float(ctx.f0.f64);
25951: 	REX_STORE_U32(ctx.r1.u32 + 160, temp.u32);
25952: 	// stfs f0,172(r1)
25953: 	temp.f32 = float(ctx.f0.f64);
25954: 	REX_STORE_U32(ctx.r1.u32 + 172, temp.u32);
25955: 	// stfs f0,168(r1)
25956: 	temp.f32 = float(ctx.f0.f64);
25957: 	REX_STORE_U32(ctx.r1.u32 + 168, temp.u32);
25958: 	// stfs f0,164(r1)
25959: 	temp.f32 = float(ctx.f0.f64);
25960: 	REX_STORE_U32(ctx.r1.u32 + 164, temp.u32);
25961: 	// lvx128 v62,r0,r10
25962: 	ea = (ctx.r10.u32) & ~0xF;
25963: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25964: 	// stvx128 v62,r0,r9
25965: 	ea = (ctx.r9.u32) & ~0xF;
25966: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v62.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25967: 	// lfs f0,176(r1)
25968: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 176);
25969: 	ctx.f0.f64 = double(temp.f32);
25970: 	// stvx128 v63,r0,r8
25971: 	ea = (ctx.r8.u32) & ~0xF;
25972: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
25973: 	// lfs f13,160(r1)
25974: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 160);
25975: 	ctx.f13.f64 = double(temp.f32);
25976: 	// stfs f13,144(r1)
25977: 	temp.f32 = float(ctx.f13.f64);
25978: 	REX_STORE_U32(ctx.r1.u32 + 144, temp.u32);
25979: 	// stfs f0,148(r1)
25980: 	temp.f32 = float(ctx.f0.f64);
25981: 	REX_STORE_U32(ctx.r1.u32 + 148, temp.u32);
25982: 	// bl 0x8253d6d0
25983: 	ctx.lr = 0x82462DCC;
25984: 	sub_8253D6D0(ctx, base);
25985: loc_82462DCC:
25986: 	// lwz r11,2352(r27)
25987: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 2352);
25988: 	// cmpwi cr6,r11,1
25989: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);
25990: 	// bne cr6,0x82462f68
25991: 	if (!ctx.cr6.eq) goto loc_82462F68;
25992: 	// lha r11,8(r30)
25993: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 8));
25994: 	// cmpwi r11,0
25995: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25996: 	// ble 0x82462f68
25997: 	if (!ctx.cr0.gt) goto loc_82462F68;
25998: 	// lwz r11,2340(r27)
25999: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 2340);
26000: 	// cmplwi cr6,r11,0
26001: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26002: 	// bne cr6,0x82462df8
26003: 	if (!ctx.cr6.eq) goto loc_82462DF8;
26004: 	// mr r28,r29
26005: 	ctx.r28.u64 = ctx.r29.u64;
26006: 	// b 0x82462e10
26007: 	goto loc_82462E10;
26008: loc_82462DF8:
26009: 	// lwz r3,2340(r27)
26010: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 2340);
26011: 	// lwz r11,0(r3)
26012: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26013: 	// lwz r11,576(r11)
26014: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
26015: 	// mtctr r11
26016: 	ctx.ctr.u64 = ctx.r11.u64;
26017: 	// bctrl 
26018: 	ctx.lr = 0x82462E0C;
26019: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26020: 	// mr r28,r3
26021: 	ctx.r28.u64 = ctx.r3.u64;
26022: loc_82462E10:
26023: 	// bl 0x82223348
26024: 	ctx.lr = 0x82462E14;
26025: 	sub_82223348(ctx, base);
26026: 	// lha r9,8(r30)
26027: 	ctx.r9.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 8));
26028: 	// addi r10,r3,4120
26029: 	ctx.r10.s64 = ctx.r3.s64 + 4120;
26030: 	// addi r11,r28,-1
26031: 	ctx.r11.s64 = ctx.r28.s64 + -1;
26032: 	// cmpwi r9,0
26033: 	ctx.cr0.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
26034: 	// ble 0x82462e50
26035: 	if (!ctx.cr0.gt) goto loc_82462E50;
26036: 	// addi r11,r11,2366
26037: 	ctx.r11.s64 = ctx.r11.s64 + 2366;
26038: 	// lis r8,1525
26039: 	ctx.r8.s64 = 99942400;
26040: 	// rlwinm r11,r11,2,0,29
26041: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
26042: 	// ori r8,r8,57599
26043: 	ctx.r8.u64 = ctx.r8.u64 | 57599;
26044: 	// lwzx r7,r11,r10
26045: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
26046: 	// add r9,r9,r7
26047: 	ctx.r9.u64 = ctx.r9.u64 + ctx.r7.u64;
26048: 	// stwx r9,r11,r10
26049: 	REX_STORE_U32(ctx.r11.u32 + ctx.r10.u32, ctx.r9.u32);
26050: 	// cmplw cr6,r9,r8
26051: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r8.u32, ctx.xer);
26052: 	// ble cr6,0x82462e50
26053: 	if (!ctx.cr6.gt) goto loc_82462E50;
26054: 	// stwx r8,r11,r10
26055: 	REX_STORE_U32(ctx.r11.u32 + ctx.r10.u32, ctx.r8.u32);
26056: loc_82462E50:
26057: 	// lha r11,10(r30)
26058: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 10));
26059: 	// lis r10,-32240
26060: 	ctx.r10.s64 = -2112880640;
26061: 	// std r11,144(r1)
26062: 	REX_STORE_U64(ctx.r1.u32 + 144, ctx.r11.u64);
26063: 	// lfd f13,144(r1)
26064: 	ctx.fpscr.disableFlushMode();
26065: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 144);
26066: 	// fcfid f13,f13
26067: 	ctx.f13.f64 = double(ctx.f13.s64);
26068: 	// addi r10,r10,14392
26069: 	ctx.r10.s64 = ctx.r10.s64 + 14392;
26070: 	// frsp f1,f13
26071: 	ctx.f1.f64 = double(float(ctx.f13.f64));
26072: 	// lfs f0,-1908(r10)
26073: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -1908);
26074: 	ctx.f0.f64 = double(temp.f32);
26075: 	// fcmpu cr6,f1,f0
26076: 	ctx.cr6.compare(ctx.f1.f64, ctx.f0.f64);
26077: 	// ble cr6,0x82462e80
26078: 	if (!ctx.cr6.gt) goto loc_82462E80;
26079: 	// mr r3,r27
26080: 	ctx.r3.u64 = ctx.r27.u64;
26081: 	// bl 0x8244e268
26082: 	ctx.lr = 0x82462E80;
26083: 	sub_8244E268(ctx, base);
26084: loc_82462E80:
26085: 	// lwz r11,24(r30)
26086: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
26087: 	// rlwinm. r11,r11,0,3,3
26088: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x10000000;
26089: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26090: 	// beq 0x82462ee0
26091: 	if (ctx.cr0.eq) goto loc_82462EE0;
26092: 	// lis r11,-32113
26093: 	ctx.r11.s64 = -2104557568;
26094: 	// li r5,0
26095: 	ctx.r5.s64 = 0;
26096: 	// addi r11,r11,22392
26097: 	ctx.r11.s64 = ctx.r11.s64 + 22392;
26098: 	// li r4,20
26099: 	ctx.r4.s64 = 20;
26100: 	// lwz r3,44(r11)
26101: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
26102: 	// bl 0x825fc4b0
26103: 	ctx.lr = 0x82462EA4;
26104: 	sub_825FC4B0(ctx, base);
26105: 	// cmplwi r3,0
26106: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26107: 	// beq 0x82462ed8
26108: 	if (ctx.cr0.eq) goto loc_82462ED8;
26109: 	// lwz r10,4(r31)
26110: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
26111: 	// lis r11,-32226
26112: 	ctx.r11.s64 = -2111963136;
26113: 	// lwz r8,32(r30)
26114: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r30.u32 + 32);
26115: 	// li r9,276
26116: 	ctx.r9.s64 = 276;
26117: 	// addi r11,r11,22424
26118: 	ctx.r11.s64 = ctx.r11.s64 + 22424;
26119: 	// stw r29,16(r3)
26120: 	REX_STORE_U32(ctx.r3.u32 + 16, ctx.r29.u32);
26121: 	// stw r9,4(r3)
26122: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r9.u32);
26123: 	// stw r11,0(r3)
26124: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
26125: 	// stw r10,8(r3)
26126: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r10.u32);
26127: 	// stw r8,12(r3)
26128: 	REX_STORE_U32(ctx.r3.u32 + 12, ctx.r8.u32);
26129: 	// b 0x82462edc
26130: 	goto loc_82462EDC;
26131: loc_82462ED8:
26132: 	// mr r3,r29
26133: 	ctx.r3.u64 = ctx.r29.u64;
26134: loc_82462EDC:
26135: 	// bl 0x825becc0
26136: 	ctx.lr = 0x82462EE0;
26137: 	sub_825BECC0(ctx, base);
26138: loc_82462EE0:
26139: 	// bl 0x82223348
26140: 	ctx.lr = 0x82462EE4;
26141: 	sub_82223348(ctx, base);
26142: 	// lwz r11,4024(r3)
26143: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4024);
26144: 	// cmpwi cr6,r11,2
26145: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
26146: 	// bne cr6,0x82462f30
26147: 	if (!ctx.cr6.eq) goto loc_82462F30;
26148: 	// lha r11,8(r30)
26149: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 8));
26150: 	// lwz r10,24(r30)
26151: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
26152: 	// mulli r3,r11,10
26153: 	ctx.r3.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(10));
26154: 	// rlwinm r30,r10,2,31,31
26155: 	ctx.r30.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0x1;
26156: 	// rlwinm r29,r10,1,31,31
26157: 	ctx.r29.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 1) & 0x1;
26158: 	// bl 0x82223e70
26159: 	ctx.lr = 0x82462F08;
26160: 	sub_82223E70(ctx, base);
26161: 	// cmplwi r29,0
26162: 	ctx.cr0.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
26163: 	// beq 0x82462f68
26164: 	if (ctx.cr0.eq) goto loc_82462F68;
26165: 	// clrlwi r11,r30,24
26166: 	ctx.r11.u64 = ctx.r30.u32 & 0xFF;
26167: 	// subfic r11,r11,0
26168: 	ctx.xer.ca = ctx.r11.u32 <= 0;
26169: 	ctx.r11.u64 = static_cast<uint64_t>(0) - ctx.r11.u64;
26170: 	// subfe r11,r11,r11
26171: 	temp.u8 = (~ctx.r11.u32 + ctx.r11.u32 < ~ctx.r11.u32) | (~ctx.r11.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
26172: 	ctx.r11.u64 = ~ctx.r11.u64 + ctx.r11.u64 + ctx.xer.ca;
26173: 	ctx.xer.ca = temp.u8;
26174: 	// rlwinm r11,r11,0,0,27
26175: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFF0;
26176: 	// rlwinm r11,r11,0,25,22
26177: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFFFFFFFE7F;
26178: 	// addi r3,r11,500
26179: 	ctx.r3.s64 = ctx.r11.s64 + 500;
26180: 	// bl 0x82223e70
26181: 	ctx.lr = 0x82462F2C;
26182: 	sub_82223E70(ctx, base);
26183: 	// b 0x82462f68
26184: 	goto loc_82462F68;
26185: loc_82462F30:
26186: 	// lwz r11,24(r30)
26187: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 24);
26188: 	// rlwinm. r10,r11,0,0,0
26189: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x80000000;
26190: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
26191: 	// beq 0x82462f68
26192: 	if (ctx.cr0.eq) goto loc_82462F68;
26193: 	// rlwinm. r10,r11,0,1,1
26194: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x40000000;
26195: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
26196: 	// bne 0x82462f68
26197: 	if (!ctx.cr0.eq) goto loc_82462F68;
26198: 	// rlwinm. r11,r11,0,2,2
26199: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x20000000;
26200: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26201: 	// beq 0x82462f68
26202: 	if (ctx.cr0.eq) goto loc_82462F68;
26203: 	// lwz r11,2948(r31)
26204: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2948);
26205: 	// rlwinm. r10,r11,0,30,30
26206: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x2;
26207: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
26208: 	// bne 0x82462f68
26209: 	if (!ctx.cr0.eq) goto loc_82462F68;
26210: 	// ori r11,r11,2
26211: 	ctx.r11.u64 = ctx.r11.u64 | 2;
26212: 	// li r3,5
26213: 	ctx.r3.s64 = 5;
26214: 	// stw r11,2948(r31)
26215: 	REX_STORE_U32(ctx.r31.u32 + 2948, ctx.r11.u32);
26216: 	// bl 0x82227480
26217: 	ctx.lr = 0x82462F68;
26218: 	sub_82227480(ctx, base);
26219: loc_82462F68:
26220: 	// li r11,1
26221: 	ctx.r11.s64 = 1;
26222: 	// stb r11,2464(r31)
26223: 	REX_STORE_U8(ctx.r31.u32 + 2464, ctx.r11.u8);
26224: 	// b 0x824638e4
26225: 	goto loc_824638E4;
26226: loc_82462F74:
26227: 	// lwz r11,12(r30)
26228: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 12);
26229: 	// lwz r3,2340(r31)
26230: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26231: 	// rlwinm r27,r11,4,28,31
26232: 	ctx.r27.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 4) & 0xF;
26233: 	// cmplwi cr6,r3,0
26234: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26235: 	// beq cr6,0x82462fa4
26236: 	if (ctx.cr6.eq) goto loc_82462FA4;
26237: 	// lwz r11,0(r3)
26238: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26239: 	// lwz r11,576(r11)
26240: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
26241: 	// mtctr r11
26242: 	ctx.ctr.u64 = ctx.r11.u64;
26243: 	// bctrl 
26244: 	ctx.lr = 0x82462F98;
26245: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26246: 	// cmpwi cr6,r3,16
26247: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 16, ctx.xer);
26248: 	// li r11,1
26249: 	ctx.r11.s64 = 1;
26250: 	// beq cr6,0x82462fa8
26251: 	if (ctx.cr6.eq) goto loc_82462FA8;
26252: loc_82462FA4:
26253: 	// mr r11,r29
26254: 	ctx.r11.u64 = ctx.r29.u64;
26255: loc_82462FA8:
26256: 	// clrlwi. r11,r11,24
26257: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
26258: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26259: 	// beq 0x82463014
26260: 	if (ctx.cr0.eq) goto loc_82463014;
26261: 	// lwz r3,2340(r31)
26262: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26263: 	// li r7,0
26264: 	ctx.r7.s64 = 0;
26265: 	// li r6,0
26266: 	ctx.r6.s64 = 0;
26267: 	// li r5,-1
26268: 	ctx.r5.s64 = -1;
26269: 	// lwz r11,0(r3)
26270: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26271: 	// lwz r11,460(r11)
26272: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 460);
26273: loc_82462FC8:
26274: 	// li r8,0
26275: 	ctx.r8.s64 = 0;
26276: loc_82462FCC:
26277: 	// mr r4,r27
26278: 	ctx.r4.u64 = ctx.r27.u64;
26279: 	// mtctr r11
26280: 	ctx.ctr.u64 = ctx.r11.u64;
26281: 	// bctrl 
26282: 	ctx.lr = 0x82462FD8;
26283: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26284: 	// lwz r3,2340(r31)
26285: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26286: 	// lwz r11,12(r30)
26287: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 12);
26288: 	// rlwinm r4,r11,5,31,31
26289: 	ctx.r4.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 5) & 0x1;
26290: 	// lwz r11,0(r3)
26291: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26292: 	// lwz r11,60(r11)
26293: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 60);
26294: 	// mtctr r11
26295: 	ctx.ctr.u64 = ctx.r11.u64;
26296: 	// bctrl 
26297: 	ctx.lr = 0x82462FF4;
26298: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26299: 	// lwz r3,2340(r31)
26300: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26301: 	// lfs f2,8(r30)
26302: 	ctx.fpscr.disableFlushMode();
26303: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 8);
26304: 	ctx.f2.f64 = double(temp.f32);
26305: 	// lfs f1,4(r30)
26306: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 4);
26307: 	ctx.f1.f64 = double(temp.f32);
26308: 	// lwz r11,0(r3)
26309: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26310: 	// lwz r11,464(r11)
26311: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 464);
26312: 	// mtctr r11
26313: 	ctx.ctr.u64 = ctx.r11.u64;
26314: 	// bctrl 
26315: 	ctx.lr = 0x82463010;
26316: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26317: 	// b 0x824638e4
26318: 	goto loc_824638E4;
26319: loc_82463014:
26320: 	// cmplwi cr6,r27,2
26321: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 2, ctx.xer);
26322: 	// blt cr6,0x824630c8
26323: 	if (ctx.cr6.lt) goto loc_824630C8;
26324: 	// cmplwi cr6,r27,6
26325: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 6, ctx.xer);
26326: 	// bge cr6,0x824638e4
26327: 	if (!ctx.cr6.lt) goto loc_824638E4;
26328: 	// cmpwi cr6,r27,6
26329: 	ctx.cr6.compare<int32_t>(ctx.r27.s32, 6, ctx.xer);
26330: 	// beq cr6,0x824638e4
26331: 	if (ctx.cr6.eq) goto loc_824638E4;
26332: 	// lis r11,-32227
26333: 	ctx.r11.s64 = -2112028672;
26334: 	// rlwinm r10,r27,2,0,29
26335: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r27.u32 | (ctx.r27.u64 << 32), 2) & 0xFFFFFFFC;
26336: 	// addi r11,r11,-23252
26337: 	ctx.r11.s64 = ctx.r11.s64 + -23252;
26338: 	// lwzx r11,r10,r11
26339: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
26340: 	// cmpwi cr6,r11,-1
26341: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, -1, ctx.xer);
26342: 	// beq cr6,0x824638e4
26343: 	if (ctx.cr6.eq) goto loc_824638E4;
26344: 	// lwz r10,2504(r31)
26345: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 2504);
26346: 	// rlwinm r11,r11,2,0,29
26347: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
26348: 	// lwzx r7,r11,r10
26349: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
26350: 	// cmplwi cr6,r7,0
26351: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, 0, ctx.xer);
26352: 	// beq cr6,0x824638e4
26353: 	if (ctx.cr6.eq) goto loc_824638E4;
26354: 	// lis r10,-32227
26355: 	ctx.r10.s64 = -2112028672;
26356: 	// mr r11,r29
26357: 	ctx.r11.u64 = ctx.r29.u64;
26358: 	// addi r9,r10,18552
26359: 	ctx.r9.s64 = ctx.r10.s64 + 18552;
26360: 	// addi r10,r9,4
26361: 	ctx.r10.s64 = ctx.r9.s64 + 4;
26362: loc_82463068:
26363: 	// lwz r8,0(r10)
26364: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
26365: 	// cmplw cr6,r7,r8
26366: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r8.u32, ctx.xer);
26367: 	// blt cr6,0x82463088
26368: 	if (ctx.cr6.lt) goto loc_82463088;
26369: 	// addi r11,r11,1
26370: 	ctx.r11.s64 = ctx.r11.s64 + 1;
26371: 	// addi r10,r10,4
26372: 	ctx.r10.s64 = ctx.r10.s64 + 4;
26373: 	// cmplwi cr6,r11,16
26374: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
26375: 	// blt cr6,0x82463068
26376: 	if (ctx.cr6.lt) goto loc_82463068;
26377: 	// mr r11,r29
26378: 	ctx.r11.u64 = ctx.r29.u64;
26379: loc_82463088:
26380: 	// addi r10,r9,104
26381: 	ctx.r10.s64 = ctx.r9.s64 + 104;
26382: 	// rlwinm r11,r11,2,0,29
26383: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
26384: 	// mr r3,r7
26385: 	ctx.r3.u64 = ctx.r7.u64;
26386: 	// lwzx r29,r11,r10
26387: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
26388: 	// bl 0x823c8be8
26389: 	ctx.lr = 0x8246309C;
26390: 	sub_823C8BE8(ctx, base);
26391: 	// mr r28,r3
26392: 	ctx.r28.u64 = ctx.r3.u64;
26393: 	// mr r3,r7
26394: 	ctx.r3.u64 = ctx.r7.u64;
26395: 	// bl 0x823ca4e0
26396: 	ctx.lr = 0x824630A8;
26397: 	sub_823CA4E0(ctx, base);
26398: 	// lwz r11,2340(r31)
26399: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26400: 	// mr r7,r3
26401: 	ctx.r7.u64 = ctx.r3.u64;
26402: 	// mr r3,r11
26403: 	ctx.r3.u64 = ctx.r11.u64;
26404: 	// mr r6,r29
26405: 	ctx.r6.u64 = ctx.r29.u64;
26406: 	// mr r5,r28
26407: 	ctx.r5.u64 = ctx.r28.u64;
26408: 	// lwz r10,0(r11)
26409: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26410: 	// lwz r11,460(r10)
26411: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 460);
26412: 	// b 0x82462fc8
26413: 	goto loc_82462FC8;
26414: loc_824630C8:
26415: 	// cmpwi cr6,r27,6
26416: 	ctx.cr6.compare<int32_t>(ctx.r27.s32, 6, ctx.xer);
26417: 	// beq cr6,0x824638e4
26418: 	if (ctx.cr6.eq) goto loc_824638E4;
26419: 	// addi r11,r27,20
26420: 	ctx.r11.s64 = ctx.r27.s64 + 20;
26421: 	// lwz r10,2504(r31)
26422: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 2504);
26423: 	// rlwinm r11,r11,2,0,29
26424: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
26425: 	// lwzx r28,r11,r10
26426: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
26427: 	// cmplwi cr6,r28,0
26428: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 0, ctx.xer);
26429: 	// beq cr6,0x824638e4
26430: 	if (ctx.cr6.eq) goto loc_824638E4;
26431: 	// cmpwi cr6,r27,0
26432: 	ctx.cr6.compare<int32_t>(ctx.r27.s32, 0, ctx.xer);
26433: 	// beq cr6,0x824630f8
26434: 	if (ctx.cr6.eq) goto loc_824630F8;
26435: 	// cmpwi cr6,r27,1
26436: 	ctx.cr6.compare<int32_t>(ctx.r27.s32, 1, ctx.xer);
26437: 	// bne cr6,0x824630fc
26438: 	if (!ctx.cr6.eq) goto loc_824630FC;
26439: loc_824630F8:
26440: 	// stw r27,2476(r31)
26441: 	REX_STORE_U32(ctx.r31.u32 + 2476, ctx.r27.u32);
26442: loc_824630FC:
26443: 	// lwz r3,2340(r31)
26444: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26445: 	// lwz r11,0(r3)
26446: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26447: 	// lwz r11,476(r11)
26448: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 476);
26449: 	// mtctr r11
26450: 	ctx.ctr.u64 = ctx.r11.u64;
26451: 	// bctrl 
26452: 	ctx.lr = 0x82463110;
26453: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26454: 	// lis r11,-32110
26455: 	ctx.r11.s64 = -2104360960;
26456: 	// rlwinm r10,r28,4,12,27
26457: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r28.u32 | (ctx.r28.u64 << 32), 4) & 0xFFFF0;
26458: 	// lwz r11,-9744(r11)
26459: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9744);
26460: 	// lwz r11,172(r11)
26461: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
26462: 	// add r11,r10,r11
26463: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
26464: 	// lwz r10,0(r11)
26465: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26466: 	// cmplw cr6,r10,r28
26467: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r28.u32, ctx.xer);
26468: 	// bne cr6,0x82463134
26469: 	if (!ctx.cr6.eq) goto loc_82463134;
26470: 	// lwz r29,4(r11)
26471: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
26472: loc_82463134:
26473: 	// lwz r11,0(r29)
26474: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
26475: 	// mr r3,r29
26476: 	ctx.r3.u64 = ctx.r29.u64;
26477: 	// lwz r10,2340(r31)
26478: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26479: 	// lwz r11,72(r11)
26480: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 72);
26481: 	// lwz r28,0(r10)
26482: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
26483: 	// mtctr r11
26484: 	ctx.ctr.u64 = ctx.r11.u64;
26485: 	// bctrl 
26486: 	ctx.lr = 0x82463150;
26487: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26488: 	// bl 0x8246c768
26489: 	ctx.lr = 0x82463154;
26490: 	sub_8246C768(ctx, base);
26491: 	// lwz r11,0(r29)
26492: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
26493: 	// mr r26,r3
26494: 	ctx.r26.u64 = ctx.r3.u64;
26495: 	// mr r3,r29
26496: 	ctx.r3.u64 = ctx.r29.u64;
26497: 	// lwz r11,80(r11)
26498: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 80);
26499: 	// mtctr r11
26500: 	ctx.ctr.u64 = ctx.r11.u64;
26501: 	// bctrl 
26502: 	ctx.lr = 0x8246316C;
26503: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26504: 	// lwz r11,0(r29)
26505: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
26506: 	// mr r25,r3
26507: 	ctx.r25.u64 = ctx.r3.u64;
26508: 	// mr r3,r29
26509: 	ctx.r3.u64 = ctx.r29.u64;
26510: 	// lwz r11,76(r11)
26511: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 76);
26512: 	// mtctr r11
26513: 	ctx.ctr.u64 = ctx.r11.u64;
26514: 	// bctrl 
26515: 	ctx.lr = 0x82463184;
26516: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26517: 	// lwz r11,0(r29)
26518: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
26519: 	// mr r24,r3
26520: 	ctx.r24.u64 = ctx.r3.u64;
26521: 	// mr r3,r29
26522: 	ctx.r3.u64 = ctx.r29.u64;
26523: 	// lwz r11,72(r11)
26524: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 72);
26525: 	// mtctr r11
26526: 	ctx.ctr.u64 = ctx.r11.u64;
26527: 	// bctrl 
26528: 	ctx.lr = 0x8246319C;
26529: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26530: 	// mr r5,r3
26531: 	ctx.r5.u64 = ctx.r3.u64;
26532: 	// lwz r11,460(r28)
26533: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 460);
26534: 	// lwz r3,2340(r31)
26535: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26536: 	// mr r6,r24
26537: 	ctx.r6.u64 = ctx.r24.u64;
26538: 	// mr r7,r25
26539: 	ctx.r7.u64 = ctx.r25.u64;
26540: 	// mr r8,r26
26541: 	ctx.r8.u64 = ctx.r26.u64;
26542: 	// b 0x82462fcc
26543: 	goto loc_82462FCC;
26544: loc_824631B8:
26545: 	// li r23,1
26546: 	ctx.r23.s64 = 1;
26547: 	// lfs f30,20(r30)
26548: 	ctx.fpscr.disableFlushMode();
26549: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 20);
26550: 	ctx.f30.f64 = double(temp.f32);
26551: 	// li r26,-1
26552: 	ctx.r26.s64 = -1;
26553: 	// lis r11,-32240
26554: 	ctx.r11.s64 = -2112880640;
26555: 	// clrlwi. r22,r27,24
26556: 	ctx.r22.u64 = ctx.r27.u32 & 0xFF;
26557: 	ctx.cr0.compare<int32_t>(ctx.r22.s32, 0, ctx.xer);
26558: 	// mr r25,r23
26559: 	ctx.r25.u64 = ctx.r23.u64;
26560: 	// mr r27,r26
26561: 	ctx.r27.u64 = ctx.r26.u64;
26562: 	// addi r24,r11,14392
26563: 	ctx.r24.s64 = ctx.r11.s64 + 14392;
26564: 	// beq 0x824636c4
26565: 	if (ctx.cr0.eq) goto loc_824636C4;
26566: 	// lwz r3,2340(r31)
26567: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26568: 	// lwz r11,28(r30)
26569: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
26570: 	// rlwinm. r11,r11,0,22,22
26571: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x200;
26572: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26573: 	// lwz r11,0(r3)
26574: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26575: 	// lwz r11,168(r11)
26576: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
26577: 	// mtctr r11
26578: 	ctx.ctr.u64 = ctx.r11.u64;
26579: 	// beq 0x8246320c
26580: 	if (ctx.cr0.eq) goto loc_8246320C;
26581: 	// bctrl 
26582: 	ctx.lr = 0x824631FC;
26583: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26584: 	// clrlwi. r11,r3,24
26585: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
26586: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26587: 	// bne 0x82463224
26588: 	if (!ctx.cr0.eq) goto loc_82463224;
26589: 	// li r4,1
26590: 	ctx.r4.s64 = 1;
26591: 	// b 0x8246321c
26592: 	goto loc_8246321C;
26593: loc_8246320C:
26594: 	// bctrl 
26595: 	ctx.lr = 0x82463210;
26596: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26597: 	// clrlwi. r11,r3,24
26598: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
26599: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26600: 	// beq 0x82463224
26601: 	if (ctx.cr0.eq) goto loc_82463224;
26602: 	// li r4,0
26603: 	ctx.r4.s64 = 0;
26604: loc_8246321C:
26605: 	// mr r3,r31
26606: 	ctx.r3.u64 = ctx.r31.u64;
26607: 	// bl 0x8244ece0
26608: 	ctx.lr = 0x82463224;
26609: 	sub_8244ECE0(ctx, base);
26610: loc_82463224:
26611: 	// lwz r11,28(r30)
26612: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
26613: 	// rlwinm. r11,r11,0,21,21
26614: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x400;
26615: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26616: 	// bne 0x82463254
26617: 	if (!ctx.cr0.eq) goto loc_82463254;
26618: 	// lwz r3,2340(r31)
26619: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26620: 	// lwz r11,0(r3)
26621: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26622: 	// lwz r11,156(r11)
26623: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
26624: 	// mtctr r11
26625: 	ctx.ctr.u64 = ctx.r11.u64;
26626: 	// bctrl 
26627: 	ctx.lr = 0x82463244;
26628: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26629: 	// clrlwi. r11,r3,24
26630: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
26631: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26632: 	// beq 0x82463254
26633: 	if (ctx.cr0.eq) goto loc_82463254;
26634: 	// mr r3,r31
26635: 	ctx.r3.u64 = ctx.r31.u64;
26636: 	// bl 0x8244e608
26637: 	ctx.lr = 0x82463254;
26638: 	sub_8244E608(ctx, base);
26639: loc_82463254:
26640: 	// lwz r11,28(r30)
26641: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
26642: 	// lfs f31,-1908(r24)
26643: 	ctx.fpscr.disableFlushMode();
26644: 	temp.u32 = REX_LOAD_U32(ctx.r24.u32 + -1908);
26645: 	ctx.f31.f64 = double(temp.f32);
26646: 	// rlwinm. r11,r11,0,21,21
26647: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x400;
26648: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26649: 	// bne 0x82463270
26650: 	if (!ctx.cr0.eq) goto loc_82463270;
26651: 	// fcmpu cr6,f30,f31
26652: 	ctx.cr6.compare(ctx.f30.f64, ctx.f31.f64);
26653: 	// bne cr6,0x82463270
26654: 	if (!ctx.cr6.eq) goto loc_82463270;
26655: 	// lfs f30,-2140(r24)
26656: 	temp.u32 = REX_LOAD_U32(ctx.r24.u32 + -2140);
26657: 	ctx.f30.f64 = double(temp.f32);
26658: loc_82463270:
26659: 	// lfs f0,36(r30)
26660: 	ctx.fpscr.disableFlushMode();
26661: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 36);
26662: 	ctx.f0.f64 = double(temp.f32);
26663: 	// stfs f0,2312(r31)
26664: 	temp.f32 = float(ctx.f0.f64);
26665: 	REX_STORE_U32(ctx.r31.u32 + 2312, temp.u32);
26666: 	// lfs f0,40(r30)
26667: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 40);
26668: 	ctx.f0.f64 = double(temp.f32);
26669: 	// stfs f0,2316(r31)
26670: 	temp.f32 = float(ctx.f0.f64);
26671: 	REX_STORE_U32(ctx.r31.u32 + 2316, temp.u32);
26672: 	// lwz r11,28(r30)
26673: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
26674: 	// rlwinm. r10,r11,0,19,19
26675: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x1000;
26676: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
26677: 	// stw r29,2368(r31)
26678: 	REX_STORE_U32(ctx.r31.u32 + 2368, ctx.r29.u32);
26679: 	// stw r29,2372(r31)
26680: 	REX_STORE_U32(ctx.r31.u32 + 2372, ctx.r29.u32);
26681: 	// beq 0x824632a4
26682: 	if (ctx.cr0.eq) goto loc_824632A4;
26683: 	// rlwinm r11,r11,21,31,31
26684: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 21) & 0x1;
26685: 	// stb r23,2364(r31)
26686: 	REX_STORE_U8(ctx.r31.u32 + 2364, ctx.r23.u8);
26687: 	// stb r11,2365(r31)
26688: 	REX_STORE_U8(ctx.r31.u32 + 2365, ctx.r11.u8);
26689: 	// b 0x824632a8
26690: 	goto loc_824632A8;
26691: loc_824632A4:
26692: 	// stb r29,2364(r31)
26693: 	REX_STORE_U8(ctx.r31.u32 + 2364, ctx.r29.u8);
26694: loc_824632A8:
26695: 	// lwz r11,28(r30)
26696: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
26697: 	// lbz r27,68(r30)
26698: 	ctx.r27.u64 = REX_LOAD_U8(ctx.r30.u32 + 68);
26699: 	// rlwinm. r11,r11,0,28,28
26700: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x8;
26701: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26702: 	// bne 0x824632c4
26703: 	if (!ctx.cr0.eq) goto loc_824632C4;
26704: 	// mr r28,r29
26705: 	ctx.r28.u64 = ctx.r29.u64;
26706: 	// mr r11,r29
26707: 	ctx.r11.u64 = ctx.r29.u64;
26708: 	// b 0x824632cc
26709: 	goto loc_824632CC;
26710: loc_824632C4:
26711: 	// mr r28,r23
26712: 	ctx.r28.u64 = ctx.r23.u64;
26713: 	// mr r11,r23
26714: 	ctx.r11.u64 = ctx.r23.u64;
26715: loc_824632CC:
26716: 	// lwz r10,2504(r31)
26717: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 2504);
26718: 	// rlwinm r11,r11,2,0,29
26719: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
26720: 	// lwzx r3,r10,r11
26721: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
26722: 	// bl 0x823c8be8
26723: 	ctx.lr = 0x824632DC;
26724: 	sub_823C8BE8(ctx, base);
26725: 	// lbz r20,69(r30)
26726: 	ctx.r20.u64 = REX_LOAD_U8(ctx.r30.u32 + 69);
26727: 	// mr r21,r3
26728: 	ctx.r21.u64 = ctx.r3.u64;
26729: 	// bl 0x8246c700
26730: 	ctx.lr = 0x824632E8;
26731: 	sub_8246C700(ctx, base);
26732: 	// lwz r11,2340(r31)
26733: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26734: 	// mr r7,r3
26735: 	ctx.r7.u64 = ctx.r3.u64;
26736: 	// mr r3,r11
26737: 	ctx.r3.u64 = ctx.r11.u64;
26738: 	// mr r8,r28
26739: 	ctx.r8.u64 = ctx.r28.u64;
26740: 	// mr r6,r21
26741: 	ctx.r6.u64 = ctx.r21.u64;
26742: 	// lwz r10,0(r11)
26743: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26744: 	// mr r5,r20
26745: 	ctx.r5.u64 = ctx.r20.u64;
26746: 	// mr r4,r27
26747: 	ctx.r4.u64 = ctx.r27.u64;
26748: 	// lwz r11,360(r10)
26749: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 360);
26750: 	// mtctr r11
26751: 	ctx.ctr.u64 = ctx.r11.u64;
26752: 	// bctrl 
26753: 	ctx.lr = 0x82463314;
26754: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26755: 	// lbz r11,72(r30)
26756: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 72);
26757: 	// cmplwi cr6,r11,255
26758: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 255, ctx.xer);
26759: 	// bne cr6,0x82463324
26760: 	if (!ctx.cr6.eq) goto loc_82463324;
26761: 	// mr r11,r26
26762: 	ctx.r11.u64 = ctx.r26.u64;
26763: loc_82463324:
26764: 	// mr r4,r11
26765: 	ctx.r4.u64 = ctx.r11.u64;
26766: 	// lbz r5,73(r30)
26767: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r30.u32 + 73);
26768: 	// mr r3,r31
26769: 	ctx.r3.u64 = ctx.r31.u64;
26770: 	// bl 0x824504f0
26771: 	ctx.lr = 0x82463334;
26772: 	sub_824504F0(ctx, base);
26773: 	// lbz r11,70(r30)
26774: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 70);
26775: 	// lwz r3,2340(r31)
26776: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26777: 	// stw r11,2656(r31)
26778: 	REX_STORE_U32(ctx.r31.u32 + 2656, ctx.r11.u32);
26779: 	// lbz r11,71(r30)
26780: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 71);
26781: 	// extsb r11,r11
26782: 	ctx.r11.s64 = ctx.r11.s8;
26783: 	// stw r11,2660(r31)
26784: 	REX_STORE_U32(ctx.r31.u32 + 2660, ctx.r11.u32);
26785: 	// lwz r11,0(r3)
26786: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26787: 	// lwz r11,1020(r11)
26788: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 1020);
26789: 	// mtctr r11
26790: 	ctx.ctr.u64 = ctx.r11.u64;
26791: 	// lwz r10,28(r30)
26792: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
26793: 	// rlwinm r4,r10,27,28,31
26794: 	ctx.r4.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 27) & 0xF;
26795: 	// bctrl 
26796: 	ctx.lr = 0x82463364;
26797: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26798: 	// lwz r11,44(r30)
26799: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 44);
26800: 	// lha r4,52(r30)
26801: 	ctx.r4.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 52));
26802: 	// lis r28,-32110
26803: 	ctx.r28.s64 = -2104360960;
26804: 	// cmplwi cr6,r11,0
26805: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26806: 	// beq cr6,0x824633c0
26807: 	if (ctx.cr6.eq) goto loc_824633C0;
26808: 	// cmpwi cr6,r4,0
26809: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
26810: 	// blt cr6,0x824633c0
26811: 	if (ctx.cr6.lt) goto loc_824633C0;
26812: 	// lwz r10,-9744(r28)
26813: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
26814: 	// rlwinm r9,r11,4,12,27
26815: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 4) & 0xFFFF0;
26816: 	// lwz r10,172(r10)
26817: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 172);
26818: 	// add r10,r9,r10
26819: 	ctx.r10.u64 = ctx.r9.u64 + ctx.r10.u64;
26820: 	// lwz r9,0(r10)
26821: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
26822: 	// cmplw cr6,r9,r11
26823: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
26824: 	// bne cr6,0x824633c0
26825: 	if (!ctx.cr6.eq) goto loc_824633C0;
26826: 	// lwz r3,4(r10)
26827: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
26828: 	// cmplwi cr6,r3,0
26829: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26830: 	// beq cr6,0x824633c0
26831: 	if (ctx.cr6.eq) goto loc_824633C0;
26832: 	// lwz r11,0(r3)
26833: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26834: 	// lwz r11,56(r11)
26835: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 56);
26836: 	// mtctr r11
26837: 	ctx.ctr.u64 = ctx.r11.u64;
26838: 	// bctrl 
26839: 	ctx.lr = 0x824633B8;
26840: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26841: 	// mr r27,r3
26842: 	ctx.r27.u64 = ctx.r3.u64;
26843: 	// b 0x824633c4
26844: 	goto loc_824633C4;
26845: loc_824633C0:
26846: 	// mr r27,r26
26847: 	ctx.r27.u64 = ctx.r26.u64;
26848: loc_824633C4:
26849: 	// lwz r11,48(r30)
26850: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 48);
26851: 	// lha r4,54(r30)
26852: 	ctx.r4.s64 = int16_t(REX_LOAD_U16(ctx.r30.u32 + 54));
26853: 	// cmplwi cr6,r11,0
26854: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26855: 	// beq cr6,0x8246341c
26856: 	if (ctx.cr6.eq) goto loc_8246341C;
26857: 	// cmpwi cr6,r4,0
26858: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
26859: 	// blt cr6,0x8246341c
26860: 	if (ctx.cr6.lt) goto loc_8246341C;
26861: 	// lwz r10,-9744(r28)
26862: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + -9744);
26863: 	// rlwinm r9,r11,4,12,27
26864: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 4) & 0xFFFF0;
26865: 	// lwz r10,172(r10)
26866: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 172);
26867: 	// add r10,r9,r10
26868: 	ctx.r10.u64 = ctx.r9.u64 + ctx.r10.u64;
26869: 	// lwz r9,0(r10)
26870: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
26871: 	// cmplw cr6,r9,r11
26872: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
26873: 	// bne cr6,0x8246341c
26874: 	if (!ctx.cr6.eq) goto loc_8246341C;
26875: 	// lwz r3,4(r10)
26876: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
26877: 	// cmplwi cr6,r3,0
26878: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26879: 	// beq cr6,0x8246341c
26880: 	if (ctx.cr6.eq) goto loc_8246341C;
26881: 	// lwz r11,0(r3)
26882: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26883: 	// lwz r11,56(r11)
26884: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 56);
26885: 	// mtctr r11
26886: 	ctx.ctr.u64 = ctx.r11.u64;
26887: 	// bctrl 
26888: 	ctx.lr = 0x82463414;
26889: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26890: 	// mr r28,r3
26891: 	ctx.r28.u64 = ctx.r3.u64;
26892: 	// b 0x82463420
26893: 	goto loc_82463420;
26894: loc_8246341C:
26895: 	// mr r28,r26
26896: 	ctx.r28.u64 = ctx.r26.u64;
26897: loc_82463420:
26898: 	// lwz r3,2340(r31)
26899: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26900: 	// lwz r11,0(r3)
26901: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26902: 	// lwz r11,860(r11)
26903: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 860);
26904: 	// mtctr r11
26905: 	ctx.ctr.u64 = ctx.r11.u64;
26906: 	// bctrl 
26907: 	ctx.lr = 0x82463434;
26908: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26909: 	// lwz r11,2340(r31)
26910: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26911: 	// lwz r10,28(r30)
26912: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
26913: 	// rlwinm r10,r10,19,30,31
26914: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 19) & 0x3;
26915: 	// lwz r9,0(r11)
26916: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26917: 	// or r4,r3,r10
26918: 	ctx.r4.u64 = ctx.r3.u64 | ctx.r10.u64;
26919: 	// mr r3,r11
26920: 	ctx.r3.u64 = ctx.r11.u64;
26921: 	// lwz r11,424(r9)
26922: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + 424);
26923: 	// mtctr r11
26924: 	ctx.ctr.u64 = ctx.r11.u64;
26925: 	// bctrl 
26926: 	ctx.lr = 0x82463458;
26927: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26928: 	// cmpwi cr6,r28,-1
26929: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, -1, ctx.xer);
26930: 	// beq cr6,0x82463490
26931: 	if (ctx.cr6.eq) goto loc_82463490;
26932: 	// lwz r3,2340(r31)
26933: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26934: 	// mr r4,r28
26935: 	ctx.r4.u64 = ctx.r28.u64;
26936: 	// lwz r11,0(r3)
26937: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26938: 	// lwz r11,432(r11)
26939: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 432);
26940: 	// mtctr r11
26941: 	ctx.ctr.u64 = ctx.r11.u64;
26942: 	// bctrl 
26943: 	ctx.lr = 0x82463478;
26944: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26945: 	// lwz r11,2408(r31)
26946: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2408);
26947: 	// cmplw cr6,r28,r11
26948: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r11.u32, ctx.xer);
26949: 	// bne cr6,0x82463490
26950: 	if (!ctx.cr6.eq) goto loc_82463490;
26951: 	// stw r29,2400(r31)
26952: 	REX_STORE_U32(ctx.r31.u32 + 2400, ctx.r29.u32);
26953: 	// stw r29,2404(r31)
26954: 	REX_STORE_U32(ctx.r31.u32 + 2404, ctx.r29.u32);
26955: 	// stw r26,2408(r31)
26956: 	REX_STORE_U32(ctx.r31.u32 + 2408, ctx.r26.u32);
26957: loc_82463490:
26958: 	// mr r4,r27
26959: 	ctx.r4.u64 = ctx.r27.u64;
26960: 	// mr r3,r31
26961: 	ctx.r3.u64 = ctx.r31.u64;
26962: 	// bl 0x82463b40
26963: 	ctx.lr = 0x8246349C;
26964: 	sub_82463B40(ctx, base);
26965: 	// clrlwi. r11,r3,24
26966: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
26967: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
26968: 	// beq 0x824634ac
26969: 	if (ctx.cr0.eq) goto loc_824634AC;
26970: 	// mr r25,r29
26971: 	ctx.r25.u64 = ctx.r29.u64;
26972: 	// b 0x824634b0
26973: 	goto loc_824634B0;
26974: loc_824634AC:
26975: 	// stw r26,2408(r31)
26976: 	REX_STORE_U32(ctx.r31.u32 + 2408, ctx.r26.u32);
26977: loc_824634B0:
26978: 	// lwz r3,2340(r31)
26979: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
26980: 	// mr r4,r26
26981: 	ctx.r4.u64 = ctx.r26.u64;
26982: 	// lfs f2,60(r30)
26983: 	ctx.fpscr.disableFlushMode();
26984: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 60);
26985: 	ctx.f2.f64 = double(temp.f32);
26986: 	// lfs f1,56(r30)
26987: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 56);
26988: 	ctx.f1.f64 = double(temp.f32);
26989: 	// lwz r11,0(r3)
26990: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26991: 	// lwz r11,552(r11)
26992: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 552);
26993: 	// mtctr r11
26994: 	ctx.ctr.u64 = ctx.r11.u64;
26995: 	// bctrl 
26996: 	ctx.lr = 0x824634D0;
26997: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26998: 	// lwz r11,28(r30)
26999: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
27000: 	// rlwinm. r11,r11,0,27,27
27001: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x10;
27002: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27003: 	// beq 0x824634e4
27004: 	if (ctx.cr0.eq) goto loc_824634E4;
27005: 	// stb r23,2664(r31)
27006: 	REX_STORE_U8(ctx.r31.u32 + 2664, ctx.r23.u8);
27007: 	// b 0x824634e8
27008: 	goto loc_824634E8;
27009: loc_824634E4:
27010: 	// stb r29,2664(r31)
27011: 	REX_STORE_U8(ctx.r31.u32 + 2664, ctx.r29.u8);
27012: loc_824634E8:
27013: 	// lwz r11,64(r30)
27014: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 64);
27015: 	// cmplwi cr6,r11,0
27016: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27017: 	// stw r11,2672(r31)
27018: 	REX_STORE_U32(ctx.r31.u32 + 2672, ctx.r11.u32);
27019: 	// beq cr6,0x82463500
27020: 	if (ctx.cr6.eq) goto loc_82463500;
27021: 	// mr r3,r31
27022: 	ctx.r3.u64 = ctx.r31.u64;
27023: 	// bl 0x8244fd40
27024: 	ctx.lr = 0x82463500;
27025: 	sub_8244FD40(ctx, base);
27026: loc_82463500:
27027: 	// lwz r11,32(r30)
27028: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 32);
27029: 	// cmplwi cr6,r11,0
27030: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27031: 	// beq cr6,0x82463524
27032: 	if (ctx.cr6.eq) goto loc_82463524;
27033: 	// lwz r3,2340(r31)
27034: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27035: 	// li r4,1
27036: 	ctx.r4.s64 = 1;
27037: 	// lwz r11,0(r3)
27038: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27039: 	// lwz r11,468(r11)
27040: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 468);
27041: 	// mtctr r11
27042: 	ctx.ctr.u64 = ctx.r11.u64;
27043: 	// bctrl 
27044: 	ctx.lr = 0x82463524;
27045: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27046: loc_82463524:
27047: 	// lfs f0,76(r30)
27048: 	ctx.fpscr.disableFlushMode();
27049: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 76);
27050: 	ctx.f0.f64 = double(temp.f32);
27051: 	// stfs f0,2644(r31)
27052: 	temp.f32 = float(ctx.f0.f64);
27053: 	REX_STORE_U32(ctx.r31.u32 + 2644, temp.u32);
27054: 	// lfs f0,80(r30)
27055: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
27056: 	ctx.f0.f64 = double(temp.f32);
27057: 	// stfs f0,2648(r31)
27058: 	temp.f32 = float(ctx.f0.f64);
27059: 	REX_STORE_U32(ctx.r31.u32 + 2648, temp.u32);
27060: 	// lfs f0,84(r30)
27061: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
27062: 	ctx.f0.f64 = double(temp.f32);
27063: 	// stfs f0,2652(r31)
27064: 	temp.f32 = float(ctx.f0.f64);
27065: 	REX_STORE_U32(ctx.r31.u32 + 2652, temp.u32);
27066: 	// lwz r11,28(r30)
27067: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
27068: 	// rlwinm. r11,r11,0,30,30
27069: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x2;
27070: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27071: 	// lwz r11,2684(r31)
27072: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2684);
27073: 	// cmplwi cr6,r11,0
27074: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27075: 	// beq 0x82463578
27076: 	if (ctx.cr0.eq) goto loc_82463578;
27077: 	// bne cr6,0x8246359c
27078: 	if (!ctx.cr6.eq) goto loc_8246359C;
27079: 	// lwz r3,2340(r31)
27080: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27081: 	// lwz r11,0(r3)
27082: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27083: 	// lwz r11,168(r11)
27084: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
27085: 	// mtctr r11
27086: 	ctx.ctr.u64 = ctx.r11.u64;
27087: 	// bctrl 
27088: 	ctx.lr = 0x82463568;
27089: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27090: 	// clrlwi. r11,r3,24
27091: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
27092: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27093: 	// bne 0x8246359c
27094: 	if (!ctx.cr0.eq) goto loc_8246359C;
27095: 	// stw r23,2684(r31)
27096: 	REX_STORE_U32(ctx.r31.u32 + 2684, ctx.r23.u32);
27097: 	// b 0x8246359c
27098: 	goto loc_8246359C;
27099: loc_82463578:
27100: 	// ble cr6,0x8246359c
27101: 	if (!ctx.cr6.gt) goto loc_8246359C;
27102: 	// lwz r3,2340(r31)
27103: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27104: 	// lwz r11,0(r3)
27105: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27106: 	// lwz r11,168(r11)
27107: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
27108: 	// mtctr r11
27109: 	ctx.ctr.u64 = ctx.r11.u64;
27110: 	// bctrl 
27111: 	ctx.lr = 0x82463590;
27112: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27113: 	// clrlwi. r11,r3,24
27114: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
27115: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27116: 	// bne 0x8246359c
27117: 	if (!ctx.cr0.eq) goto loc_8246359C;
27118: 	// stw r29,2684(r31)
27119: 	REX_STORE_U32(ctx.r31.u32 + 2684, ctx.r29.u32);
27120: loc_8246359C:
27121: 	// lbz r11,74(r30)
27122: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 74);
27123: 	// li r4,0
27124: 	ctx.r4.s64 = 0;
27125: 	// extsb r11,r11
27126: 	ctx.r11.s64 = ctx.r11.s8;
27127: 	// std r11,144(r1)
27128: 	REX_STORE_U64(ctx.r1.u32 + 144, ctx.r11.u64);
27129: 	// lfd f0,144(r1)
27130: 	ctx.fpscr.disableFlushMode();
27131: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 144);
27132: 	// fcfid f0,f0
27133: 	ctx.f0.f64 = double(ctx.f0.s64);
27134: 	// frsp f0,f0
27135: 	ctx.f0.f64 = double(float(ctx.f0.f64));
27136: 	// stfs f0,2800(r31)
27137: 	temp.f32 = float(ctx.f0.f64);
27138: 	REX_STORE_U32(ctx.r31.u32 + 2800, temp.u32);
27139: 	// lbz r11,75(r30)
27140: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 75);
27141: 	// clrlwi. r11,r11,31
27142: 	ctx.r11.u64 = ctx.r11.u32 & 0x1;
27143: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27144: 	// beq 0x824635f0
27145: 	if (ctx.cr0.eq) goto loc_824635F0;
27146: 	// lwz r3,2340(r31)
27147: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27148: 	// lwz r11,0(r3)
27149: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27150: 	// lwz r11,328(r11)
27151: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 328);
27152: 	// mtctr r11
27153: 	ctx.ctr.u64 = ctx.r11.u64;
27154: 	// bctrl 
27155: 	ctx.lr = 0x824635DC;
27156: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27157: 	// clrlwi. r11,r3,24
27158: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
27159: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27160: 	// bne 0x82463600
27161: 	if (!ctx.cr0.eq) goto loc_82463600;
27162: 	// li r5,1
27163: 	ctx.r5.s64 = 1;
27164: 	// li r4,0
27165: 	ctx.r4.s64 = 0;
27166: 	// b 0x824635f4
27167: 	goto loc_824635F4;
27168: loc_824635F0:
27169: 	// li r5,0
27170: 	ctx.r5.s64 = 0;
27171: loc_824635F4:
27172: 	// mr r3,r31
27173: 	ctx.r3.u64 = ctx.r31.u64;
27174: 	// fmr f1,f31
27175: 	ctx.fpscr.disableFlushMode();
27176: 	ctx.f1.f64 = ctx.f31.f64;
27177: 	// bl 0x8244dca0
27178: 	ctx.lr = 0x82463600;
27179: 	sub_8244DCA0(ctx, base);
27180: loc_82463600:
27181: 	// lbz r11,75(r30)
27182: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 75);
27183: 	// li r4,1
27184: 	ctx.r4.s64 = 1;
27185: 	// rlwinm. r11,r11,0,30,30
27186: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x2;
27187: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27188: 	// beq 0x82463638
27189: 	if (ctx.cr0.eq) goto loc_82463638;
27190: 	// lwz r3,2340(r31)
27191: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27192: 	// lwz r11,0(r3)
27193: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27194: 	// lwz r11,328(r11)
27195: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 328);
27196: 	// mtctr r11
27197: 	ctx.ctr.u64 = ctx.r11.u64;
27198: 	// bctrl 
27199: 	ctx.lr = 0x82463624;
27200: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27201: 	// clrlwi. r11,r3,24
27202: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
27203: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27204: 	// bne 0x82463648
27205: 	if (!ctx.cr0.eq) goto loc_82463648;
27206: 	// li r5,1
27207: 	ctx.r5.s64 = 1;
27208: 	// li r4,1
27209: 	ctx.r4.s64 = 1;
27210: 	// b 0x8246363c
27211: 	goto loc_8246363C;
27212: loc_82463638:
27213: 	// li r5,0
27214: 	ctx.r5.s64 = 0;
27215: loc_8246363C:
27216: 	// mr r3,r31
27217: 	ctx.r3.u64 = ctx.r31.u64;
27218: 	// fmr f1,f31
27219: 	ctx.fpscr.disableFlushMode();
27220: 	ctx.f1.f64 = ctx.f31.f64;
27221: 	// bl 0x8244dca0
27222: 	ctx.lr = 0x82463648;
27223: 	sub_8244DCA0(ctx, base);
27224: loc_82463648:
27225: 	// lwz r3,2340(r31)
27226: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27227: 	// lfs f2,92(r30)
27228: 	ctx.fpscr.disableFlushMode();
27229: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 92);
27230: 	ctx.f2.f64 = double(temp.f32);
27231: 	// lfs f1,88(r30)
27232: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 88);
27233: 	ctx.f1.f64 = double(temp.f32);
27234: 	// lwz r11,0(r3)
27235: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27236: 	// lwz r11,1028(r11)
27237: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 1028);
27238: 	// mtctr r11
27239: 	ctx.ctr.u64 = ctx.r11.u64;
27240: 	// bctrl 
27241: 	ctx.lr = 0x82463664;
27242: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27243: 	// lwz r11,28(r30)
27244: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
27245: 	// rlwinm. r11,r11,0,29,29
27246: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x4;
27247: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27248: 	// lwz r11,2380(r31)
27249: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2380);
27250: 	// beq 0x82463684
27251: 	if (ctx.cr0.eq) goto loc_82463684;
27252: 	// cmpwi cr6,r11,0
27253: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27254: 	// bne cr6,0x824636c4
27255: 	if (!ctx.cr6.eq) goto loc_824636C4;
27256: 	// li r11,3
27257: 	ctx.r11.s64 = 3;
27258: 	// b 0x824636a0
27259: 	goto loc_824636A0;
27260: loc_82463684:
27261: 	// cmpwi cr6,r11,3
27262: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 3, ctx.xer);
27263: 	// bne cr6,0x824636c4
27264: 	if (!ctx.cr6.eq) goto loc_824636C4;
27265: 	// lbz r10,2384(r31)
27266: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r31.u32 + 2384);
27267: 	// mr r11,r29
27268: 	ctx.r11.u64 = ctx.r29.u64;
27269: 	// clrlwi. r10,r10,31
27270: 	ctx.r10.u64 = ctx.r10.u32 & 0x1;
27271: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
27272: 	// beq 0x824636a0
27273: 	if (ctx.cr0.eq) goto loc_824636A0;
27274: 	// mr r11,r23
27275: 	ctx.r11.u64 = ctx.r23.u64;
27276: loc_824636A0:
27277: 	// cmpwi cr6,r11,3
27278: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 3, ctx.xer);
27279: 	// stw r11,2380(r31)
27280: 	REX_STORE_U32(ctx.r31.u32 + 2380, ctx.r11.u32);
27281: 	// blt cr6,0x824636c4
27282: 	if (ctx.cr6.lt) goto loc_824636C4;
27283: 	// li r7,0
27284: 	ctx.r7.s64 = 0;
27285: 	// lwz r3,2528(r31)
27286: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2528);
27287: 	// li r6,0
27288: 	ctx.r6.s64 = 0;
27289: 	// li r5,0
27290: 	ctx.r5.s64 = 0;
27291: 	// li r4,1
27292: 	ctx.r4.s64 = 1;
27293: 	// bl 0x82464870
27294: 	ctx.lr = 0x824636C4;
27295: 	sub_82464870(ctx, base);
27296: loc_824636C4:
27297: 	// clrlwi. r11,r25,24
27298: 	ctx.r11.u64 = ctx.r25.u32 & 0xFF;
27299: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27300: 	// beq 0x824637a0
27301: 	if (ctx.cr0.eq) goto loc_824637A0;
27302: 	// lfs f0,4(r30)
27303: 	ctx.fpscr.disableFlushMode();
27304: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 4);
27305: 	ctx.f0.f64 = double(temp.f32);
27306: 	// lwz r3,2340(r31)
27307: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27308: 	// stfs f0,2260(r31)
27309: 	temp.f32 = float(ctx.f0.f64);
27310: 	REX_STORE_U32(ctx.r31.u32 + 2260, temp.u32);
27311: 	// cmplwi cr6,r22,0
27312: 	ctx.cr6.compare<uint32_t>(ctx.r22.u32, 0, ctx.xer);
27313: 	// lfs f0,8(r30)
27314: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 8);
27315: 	ctx.f0.f64 = double(temp.f32);
27316: 	// stfs f0,2264(r31)
27317: 	temp.f32 = float(ctx.f0.f64);
27318: 	REX_STORE_U32(ctx.r31.u32 + 2264, temp.u32);
27319: 	// bne cr6,0x82463730
27320: 	if (!ctx.cr6.eq) goto loc_82463730;
27321: 	// lwz r11,0(r3)
27322: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27323: 	// li r8,1
27324: 	ctx.r8.s64 = 1;
27325: 	// addi r7,r1,112
27326: 	ctx.r7.s64 = ctx.r1.s64 + 112;
27327: 	// addi r6,r1,128
27328: 	ctx.r6.s64 = ctx.r1.s64 + 128;
27329: 	// addi r5,r1,116
27330: 	ctx.r5.s64 = ctx.r1.s64 + 116;
27331: 	// addi r4,r1,144
27332: 	ctx.r4.s64 = ctx.r1.s64 + 144;
27333: 	// lwz r11,656(r11)
27334: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 656);
27335: 	// mtctr r11
27336: 	ctx.ctr.u64 = ctx.r11.u64;
27337: 	// bctrl 
27338: 	ctx.lr = 0x8246370C;
27339: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27340: 	// lfs f12,116(r1)
27341: 	ctx.fpscr.disableFlushMode();
27342: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 116);
27343: 	ctx.f12.f64 = double(temp.f32);
27344: 	// lfs f13,112(r1)
27345: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 112);
27346: 	ctx.f13.f64 = double(temp.f32);
27347: 	// fsubs f13,f13,f12
27348: 	ctx.f13.f64 = double(float(ctx.f13.f64 - ctx.f12.f64));
27349: 	// lfs f0,0(r24)
27350: 	temp.u32 = REX_LOAD_U32(ctx.r24.u32 + 0);
27351: 	ctx.f0.f64 = double(temp.f32);
27352: 	// lfs f11,2264(r31)
27353: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2264);
27354: 	ctx.f11.f64 = double(temp.f32);
27355: 	// lfs f12,2848(r31)
27356: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2848);
27357: 	ctx.f12.f64 = double(temp.f32);
27358: 	// fmadds f0,f13,f0,f12
27359: 	ctx.f0.f64 = double(float(std::fma(ctx.f13.f64, ctx.f0.f64, ctx.f12.f64)));
27360: 	// fadds f0,f0,f11
27361: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f11.f64));
27362: 	// b 0x82463774
27363: 	goto loc_82463774;
27364: loc_82463730:
27365: 	// cmplwi cr6,r3,0
27366: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
27367: 	// beq cr6,0x82463754
27368: 	if (ctx.cr6.eq) goto loc_82463754;
27369: 	// lwz r11,0(r3)
27370: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27371: 	// lwz r11,576(r11)
27372: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
27373: 	// mtctr r11
27374: 	ctx.ctr.u64 = ctx.r11.u64;
27375: 	// bctrl 
27376: 	ctx.lr = 0x82463748;
27377: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27378: 	// cmpwi cr6,r3,16
27379: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 16, ctx.xer);
27380: 	// mr r11,r23
27381: 	ctx.r11.u64 = ctx.r23.u64;
27382: 	// beq cr6,0x82463758
27383: 	if (ctx.cr6.eq) goto loc_82463758;
27384: loc_82463754:
27385: 	// mr r11,r29
27386: 	ctx.r11.u64 = ctx.r29.u64;
27387: loc_82463758:
27388: 	// clrlwi. r11,r11,24
27389: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
27390: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27391: 	// beq 0x82463778
27392: 	if (ctx.cr0.eq) goto loc_82463778;
27393: 	// lfs f13,2800(r31)
27394: 	ctx.fpscr.disableFlushMode();
27395: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2800);
27396: 	ctx.f13.f64 = double(temp.f32);
27397: 	// lfs f0,2848(r31)
27398: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2848);
27399: 	ctx.f0.f64 = double(temp.f32);
27400: 	// fsubs f0,f0,f13
27401: 	ctx.f0.f64 = double(float(ctx.f0.f64 - ctx.f13.f64));
27402: 	// lfs f13,2264(r31)
27403: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2264);
27404: 	ctx.f13.f64 = double(temp.f32);
27405: 	// fadds f0,f0,f13
27406: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
27407: loc_82463774:
27408: 	// stfs f0,2264(r31)
27409: 	ctx.fpscr.disableFlushMode();
27410: 	temp.f32 = float(ctx.f0.f64);
27411: 	REX_STORE_U32(ctx.r31.u32 + 2264, temp.u32);
27412: loc_82463778:
27413: 	// lfs f2,2264(r31)
27414: 	ctx.fpscr.disableFlushMode();
27415: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2264);
27416: 	ctx.f2.f64 = double(temp.f32);
27417: 	// lwz r3,2340(r31)
27418: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27419: 	// lfs f1,2260(r31)
27420: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2260);
27421: 	ctx.f1.f64 = double(temp.f32);
27422: 	// stfs f2,2272(r31)
27423: 	temp.f32 = float(ctx.f2.f64);
27424: 	REX_STORE_U32(ctx.r31.u32 + 2272, temp.u32);
27425: 	// stfs f1,2268(r31)
27426: 	temp.f32 = float(ctx.f1.f64);
27427: 	REX_STORE_U32(ctx.r31.u32 + 2268, temp.u32);
27428: 	// lwz r11,0(r3)
27429: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27430: 	// lwz r11,52(r11)
27431: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 52);
27432: 	// mtctr r11
27433: 	ctx.ctr.u64 = ctx.r11.u64;
27434: 	// bctrl 
27435: 	ctx.lr = 0x8246379C;
27436: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27437: 	// b 0x824637b4
27438: 	goto loc_824637B4;
27439: loc_824637A0:
27440: 	// stw r27,2748(r31)
27441: 	REX_STORE_U32(ctx.r31.u32 + 2748, ctx.r27.u32);
27442: 	// lwz r11,4(r30)
27443: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
27444: 	// stw r11,2752(r31)
27445: 	REX_STORE_U32(ctx.r31.u32 + 2752, ctx.r11.u32);
27446: 	// lwz r11,8(r30)
27447: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
27448: 	// stw r11,2756(r31)
27449: 	REX_STORE_U32(ctx.r31.u32 + 2756, ctx.r11.u32);
27450: loc_824637B4:
27451: 	// lwz r3,2340(r31)
27452: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27453: 	// fmr f1,f30
27454: 	ctx.fpscr.disableFlushMode();
27455: 	ctx.f1.f64 = ctx.f30.f64;
27456: 	// lwz r11,0(r3)
27457: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27458: 	// lwz r11,72(r11)
27459: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 72);
27460: 	// mtctr r11
27461: 	ctx.ctr.u64 = ctx.r11.u64;
27462: 	// bctrl 
27463: 	ctx.lr = 0x824637CC;
27464: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27465: 	// lwz r3,2340(r31)
27466: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27467: 	// lfs f1,24(r30)
27468: 	ctx.fpscr.disableFlushMode();
27469: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 24);
27470: 	ctx.f1.f64 = double(temp.f32);
27471: 	// lwz r11,0(r3)
27472: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27473: 	// lwz r11,76(r11)
27474: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 76);
27475: 	// mtctr r11
27476: 	ctx.ctr.u64 = ctx.r11.u64;
27477: 	// bctrl 
27478: 	ctx.lr = 0x824637E4;
27479: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27480: 	// lwz r3,2340(r31)
27481: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27482: 	// lwz r11,28(r30)
27483: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
27484: 	// rlwinm r4,r11,1,31,31
27485: 	ctx.r4.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 1) & 0x1;
27486: 	// lwz r11,0(r3)
27487: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27488: 	// lwz r11,60(r11)
27489: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 60);
27490: 	// mtctr r11
27491: 	ctx.ctr.u64 = ctx.r11.u64;
27492: 	// bctrl 
27493: 	ctx.lr = 0x82463800;
27494: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27495: 	// lwz r10,28(r30)
27496: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
27497: 	// mr r11,r23
27498: 	ctx.r11.u64 = ctx.r23.u64;
27499: 	// lbz r9,2384(r31)
27500: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r31.u32 + 2384);
27501: 	// rlwinm r29,r10,9,24,31
27502: 	ctx.r29.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 9) & 0xFF;
27503: 	// rlwinm r28,r10,17,24,31
27504: 	ctx.r28.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 17) & 0xFF;
27505: 	// cmplwi r9,0
27506: 	ctx.cr0.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
27507: 	// beq 0x82463834
27508: 	if (ctx.cr0.eq) goto loc_82463834;
27509: 	// cmplwi cr6,r22,0
27510: 	ctx.cr6.compare<uint32_t>(ctx.r22.u32, 0, ctx.xer);
27511: 	// beq cr6,0x82463834
27512: 	if (ctx.cr6.eq) goto loc_82463834;
27513: 	// addi r10,r29,-31
27514: 	ctx.r10.s64 = ctx.r29.s64 + -31;
27515: 	// addic r10,r10,-1
27516: 	ctx.xer.ca = ctx.r10.u32 > 0;
27517: 	ctx.r10.s64 = ctx.r10.s64 + -1;
27518: 	// subfe r10,r10,r10
27519: 	temp.u8 = (~ctx.r10.u32 + ctx.r10.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r10.u32 + ctx.xer.ca < ctx.xer.ca);
27520: 	ctx.r10.u64 = ~ctx.r10.u64 + ctx.r10.u64 + ctx.xer.ca;
27521: 	ctx.xer.ca = temp.u8;
27522: 	// and r11,r10,r11
27523: 	ctx.r11.u64 = ctx.r10.u64 & ctx.r11.u64;
27524: loc_82463834:
27525: 	// clrlwi. r11,r11,24
27526: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
27527: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27528: 	// beq 0x824638e4
27529: 	if (ctx.cr0.eq) goto loc_824638E4;
27530: 	// lwz r3,2340(r31)
27531: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27532: 	// lfs f2,16(r30)
27533: 	ctx.fpscr.disableFlushMode();
27534: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 16);
27535: 	ctx.f2.f64 = double(temp.f32);
27536: 	// lfs f1,12(r30)
27537: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 12);
27538: 	ctx.f1.f64 = double(temp.f32);
27539: 	// lwz r11,0(r3)
27540: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27541: 	// lwz r11,56(r11)
27542: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 56);
27543: 	// mtctr r11
27544: 	ctx.ctr.u64 = ctx.r11.u64;
27545: 	// bctrl 
27546: 	ctx.lr = 0x82463858;
27547: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27548: 	// lwz r3,2340(r31)
27549: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27550: 	// lwz r11,0(r3)
27551: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27552: 	// lwz r11,960(r11)
27553: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 960);
27554: 	// mtctr r11
27555: 	ctx.ctr.u64 = ctx.r11.u64;
27556: 	// bctrl 
27557: 	ctx.lr = 0x8246386C;
27558: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27559: 	// cmpw cr6,r3,r29
27560: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, ctx.r29.s32, ctx.xer);
27561: 	// beq cr6,0x824638e4
27562: 	if (ctx.cr6.eq) goto loc_824638E4;
27563: 	// lwz r3,2340(r31)
27564: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27565: 	// mr r5,r28
27566: 	ctx.r5.u64 = ctx.r28.u64;
27567: 	// mr r4,r29
27568: 	ctx.r4.u64 = ctx.r29.u64;
27569: 	// lwz r11,0(r3)
27570: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27571: 	// lwz r11,344(r11)
27572: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 344);
27573: 	// mtctr r11
27574: 	ctx.ctr.u64 = ctx.r11.u64;
27575: 	// bctrl 
27576: 	ctx.lr = 0x82463890;
27577: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27578: 	// cmpwi cr6,r29,26
27579: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 26, ctx.xer);
27580: 	// blt cr6,0x824638a0
27581: 	if (ctx.cr6.lt) goto loc_824638A0;
27582: 	// cmpwi cr6,r29,28
27583: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 28, ctx.xer);
27584: 	// ble cr6,0x824638b8
27585: 	if (!ctx.cr6.gt) goto loc_824638B8;
27586: loc_824638A0:
27587: 	// lwz r3,2340(r31)
27588: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27589: 	// li r4,0
27590: 	ctx.r4.s64 = 0;
27591: 	// lwz r11,0(r3)
27592: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27593: 	// lwz r11,532(r11)
27594: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 532);
27595: 	// mtctr r11
27596: 	ctx.ctr.u64 = ctx.r11.u64;
27597: 	// bctrl 
27598: 	ctx.lr = 0x824638B8;
27599: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27600: loc_824638B8:
27601: 	// cmplwi cr6,r22,0
27602: 	ctx.cr6.compare<uint32_t>(ctx.r22.u32, 0, ctx.xer);
27603: 	// beq cr6,0x824638e4
27604: 	if (ctx.cr6.eq) goto loc_824638E4;
27605: 	// cmpwi cr6,r29,30
27606: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 30, ctx.xer);
27607: 	// beq cr6,0x824638e4
27608: 	if (ctx.cr6.eq) goto loc_824638E4;
27609: 	// lwz r3,2340(r31)
27610: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27611: 	// li r5,0
27612: 	ctx.r5.s64 = 0;
27613: 	// li r4,2
27614: 	ctx.r4.s64 = 2;
27615: 	// lwz r11,0(r3)
27616: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27617: 	// lwz r11,320(r11)
27618: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 320);
27619: 	// mtctr r11
27620: 	ctx.ctr.u64 = ctx.r11.u64;
27621: 	// bctrl 
27622: 	ctx.lr = 0x824638E4;
27623: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27624: loc_824638E4:
27625: 	// addi r1,r1,320
27626: 	ctx.r1.s64 = ctx.r1.s64 + 320;
27627: 	// lfd f30,-120(r1)
27628: 	ctx.fpscr.disableFlushMode();
27629: 	ctx.f30.u64 = REX_LOAD_U64(ctx.r1.u32 + -120);
27630: 	// lfd f31,-112(r1)
27631: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -112);
27632: 	// b 0x827566e8
27633: 	__restgprlr_20(ctx, base);
27634: 	return;
27635: }

HIT 2 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.21.cpp:27063 sub_824626F0 // stfs f0,2652(r31)
27033: 	// lwz r3,2340(r31)
27034: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27035: 	// li r4,1
27036: 	ctx.r4.s64 = 1;
27037: 	// lwz r11,0(r3)
27038: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27039: 	// lwz r11,468(r11)
27040: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 468);
27041: 	// mtctr r11
27042: 	ctx.ctr.u64 = ctx.r11.u64;
27043: 	// bctrl 
27044: 	ctx.lr = 0x82463524;
27045: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27046: loc_82463524:
27047: 	// lfs f0,76(r30)
27048: 	ctx.fpscr.disableFlushMode();
27049: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 76);
27050: 	ctx.f0.f64 = double(temp.f32);
27051: 	// stfs f0,2644(r31)
27052: 	temp.f32 = float(ctx.f0.f64);
27053: 	REX_STORE_U32(ctx.r31.u32 + 2644, temp.u32);
27054: 	// lfs f0,80(r30)
27055: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
27056: 	ctx.f0.f64 = double(temp.f32);
27057: 	// stfs f0,2648(r31)
27058: 	temp.f32 = float(ctx.f0.f64);
27059: 	REX_STORE_U32(ctx.r31.u32 + 2648, temp.u32);
27060: 	// lfs f0,84(r30)
27061: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
27062: 	ctx.f0.f64 = double(temp.f32);
27063: 	// stfs f0,2652(r31)
27064: 	temp.f32 = float(ctx.f0.f64);
27065: 	REX_STORE_U32(ctx.r31.u32 + 2652, temp.u32);
27066: 	// lwz r11,28(r30)
27067: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
27068: 	// rlwinm. r11,r11,0,30,30
27069: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x2;
27070: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27071: 	// lwz r11,2684(r31)
27072: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2684);
27073: 	// cmplwi cr6,r11,0
27074: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27075: 	// beq 0x82463578
27076: 	if (ctx.cr0.eq) goto loc_82463578;
27077: 	// bne cr6,0x8246359c
27078: 	if (!ctx.cr6.eq) goto loc_8246359C;
27079: 	// lwz r3,2340(r31)
27080: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27081: 	// lwz r11,0(r3)
27082: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27083: 	// lwz r11,168(r11)
27084: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
27085: 	// mtctr r11
27086: 	ctx.ctr.u64 = ctx.r11.u64;
27087: 	// bctrl 
27088: 	ctx.lr = 0x82463568;
27089: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27090: 	// clrlwi. r11,r3,24
27091: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
27092: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27093: 	// bne 0x8246359c

HIT 3 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.29.cpp:39774 sub_82533878 // lfs f1,2652(r31)
39744: 	// mtctr r11
39745: 	ctx.ctr.u64 = ctx.r11.u64;
39746: 	// bctrl 
39747: 	ctx.lr = 0x82533B58;
39748: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
39749: 	// clrlwi. r11,r3,24
39750: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
39751: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
39752: 	// beq 0x82533b68
39753: 	if (ctx.cr0.eq) goto loc_82533B68;
39754: 	// fmr f1,f29
39755: 	ctx.fpscr.disableFlushMode();
39756: 	ctx.f1.f64 = ctx.f29.f64;
39757: 	// b 0x82533b84
39758: 	goto loc_82533B84;
39759: loc_82533B68:
39760: 	// lwz r11,2352(r31)
39761: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2352);
39762: 	// cmpwi cr6,r11,1
39763: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);
39764: 	// bne cr6,0x82533b80
39765: 	if (!ctx.cr6.eq) goto loc_82533B80;
39766: 	// mr r3,r31
39767: 	ctx.r3.u64 = ctx.r31.u64;
39768: 	// bl 0x82451ba8
39769: 	ctx.lr = 0x82533B7C;
39770: 	sub_82451BA8(ctx, base);
39771: 	// b 0x82533b84
39772: 	goto loc_82533B84;
39773: loc_82533B80:
39774: 	// lfs f1,2652(r31)
39775: 	ctx.fpscr.disableFlushMode();
39776: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 2652);
39777: 	ctx.f1.f64 = double(temp.f32);
39778: loc_82533B84:
39779: 	// fmuls f30,f1,f30
39780: 	ctx.fpscr.disableFlushMode();
39781: 	ctx.f30.f64 = double(float(ctx.f1.f64 * ctx.f30.f64));
39782: loc_82533B88:
39783: 	// fadds f31,f30,f31
39784: 	ctx.fpscr.disableFlushMode();
39785: 	ctx.f31.f64 = double(float(ctx.f30.f64 + ctx.f31.f64));
39786: 	// cmpwi cr6,r29,1
39787: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 1, ctx.xer);
39788: 	// bne cr6,0x82533bd4
39789: 	if (!ctx.cr6.eq) goto loc_82533BD4;
39790: 	// li r4,33
39791: 	ctx.r4.s64 = 33;
39792: 	// mr r3,r31
39793: 	ctx.r3.u64 = ctx.r31.u64;
39794: 	// bl 0x82452ed0
39795: 	ctx.lr = 0x82533BA0;
39796: 	sub_82452ED0(ctx, base);
39797: 	// lis r11,-32227
39798: 	ctx.r11.s64 = -2112028672;
39799: 	// cmpwi cr6,r28,3
39800: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, 3, ctx.xer);
39801: 	// lfs f30,-29968(r11)
39802: 	ctx.fpscr.disableFlushMode();
39803: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -29968);
39804: 	ctx.f30.f64 = double(temp.f32);

HIT 4 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.44.cpp:51283 sub_826DB2F0 // stw r30,2652(r31)
51253: 	ctx.r6.u64 = ctx.r20.u64;
51254: 	// li r5,168
51255: 	ctx.r5.s64 = 168;
51256: 	// bl 0x826db260
51257: 	ctx.lr = 0x826DB39C;
51258: 	sub_826DB260(ctx, base);
51259: 	// cmpwi cr6,r3,0
51260: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
51261: 	// bne cr6,0x826db844
51262: 	if (!ctx.cr6.eq) goto loc_826DB844;
51263: 	// lis r11,-32252
51264: 	ctx.r11.s64 = -2113667072;
51265: 	// lwz r3,2660(r31)
51266: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2660);
51267: 	// lis r10,-32252
51268: 	ctx.r10.s64 = -2113667072;
51269: 	// lis r9,-32253
51270: 	ctx.r9.s64 = -2113732608;
51271: 	// lis r8,-32253
51272: 	ctx.r8.s64 = -2113732608;
51273: 	// lis r7,-32253
51274: 	ctx.r7.s64 = -2113732608;
51275: 	// lis r6,-32253
51276: 	ctx.r6.s64 = -2113732608;
51277: 	// addi r30,r11,-14704
51278: 	ctx.r30.s64 = ctx.r11.s64 + -14704;
51279: 	// addi r29,r10,-14896
51280: 	ctx.r29.s64 = ctx.r10.s64 + -14896;
51281: 	// addi r5,r9,11272
51282: 	ctx.r5.s64 = ctx.r9.s64 + 11272;
51283: 	// stw r30,2652(r31)
51284: 	REX_STORE_U32(ctx.r31.u32 + 2652, ctx.r30.u32);
51285: 	// addi r4,r8,11304
51286: 	ctx.r4.s64 = ctx.r8.s64 + 11304;
51287: 	// stw r29,2656(r31)
51288: 	REX_STORE_U32(ctx.r31.u32 + 2656, ctx.r29.u32);
51289: 	// addi r11,r7,11344
51290: 	ctx.r11.s64 = ctx.r7.s64 + 11344;
51291: 	// stw r5,2636(r31)
51292: 	REX_STORE_U32(ctx.r31.u32 + 2636, ctx.r5.u32);
51293: 	// addi r10,r6,11364
51294: 	ctx.r10.s64 = ctx.r6.s64 + 11364;
51295: 	// stw r4,2640(r31)
51296: 	REX_STORE_U32(ctx.r31.u32 + 2640, ctx.r4.u32);
51297: 	// addi r9,r31,2216
51298: 	ctx.r9.s64 = ctx.r31.s64 + 2216;
51299: 	// stw r11,2644(r31)
51300: 	REX_STORE_U32(ctx.r31.u32 + 2644, ctx.r11.u32);
51301: 	// li r8,185
51302: 	ctx.r8.s64 = 185;
51303: 	// stw r10,2648(r31)
51304: 	REX_STORE_U32(ctx.r31.u32 + 2648, ctx.r10.u32);
51305: 	// li r7,118
51306: 	ctx.r7.s64 = 118;
51307: 	// stw r9,2624(r31)
51308: 	REX_STORE_U32(ctx.r31.u32 + 2624, ctx.r9.u32);
51309: 	// addi r22,r31,2624
51310: 	ctx.r22.s64 = ctx.r31.s64 + 2624;
51311: 	// stw r8,2628(r31)
51312: 	REX_STORE_U32(ctx.r31.u32 + 2628, ctx.r8.u32);
51313: 	// cmplwi cr6,r3,0

HIT 5 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.54.cpp:74002 sub_827D3840 // stfs f0,-2652(r8)
73972: 	// stfs f0,-2656(r9)
73973: 	temp.f32 = float(ctx.f0.f64);
73974: 	REX_STORE_U32(ctx.r9.u32 + -2656, temp.u32);
73975: 	// blr 
73976: 	return;
73977: }
73978: 
73979: DEFINE_REX_FUNC(sub_827D3840) {
73980: 	REX_FUNC_PROLOGUE();
73981: 	PPCRegister temp{};
73982: 	// lis r11,-32113
73983: 	ctx.r11.s64 = -2104557568;
73984: 	// lis r10,-32240
73985: 	ctx.r10.s64 = -2112880640;
73986: 	// lis r9,-32110
73987: 	ctx.r9.s64 = -2104360960;
73988: 	// lis r8,-32110
73989: 	ctx.r8.s64 = -2104360960;
73990: 	// lfs f0,24760(r11)
73991: 	ctx.fpscr.disableFlushMode();
73992: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 24760);
73993: 	ctx.f0.f64 = double(temp.f32);
73994: 	// lfs f13,12484(r10)
73995: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 12484);
73996: 	ctx.f13.f64 = double(temp.f32);
73997: 	// lfs f12,-2700(r9)
73998: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -2700);
73999: 	ctx.f12.f64 = double(temp.f32);
74000: 	// fmadds f0,f0,f13,f12
74001: 	ctx.f0.f64 = double(float(std::fma(ctx.f0.f64, ctx.f13.f64, ctx.f12.f64)));
74002: 	// stfs f0,-2652(r8)
74003: 	temp.f32 = float(ctx.f0.f64);
74004: 	REX_STORE_U32(ctx.r8.u32 + -2652, temp.u32);
74005: 	// blr 
74006: 	return;
74007: }
74008: 
74009: DEFINE_REX_FUNC(sub_827D3868) {
74010: 	REX_FUNC_PROLOGUE();
74011: 	PPCRegister temp{};
74012: 	// lis r11,-32113
74013: 	ctx.r11.s64 = -2104557568;
74014: 	// lis r10,-32110
74015: 	ctx.r10.s64 = -2104360960;
74016: 	// lis r9,-32110
74017: 	ctx.r9.s64 = -2104360960;
74018: 	// lfs f0,24760(r11)
74019: 	ctx.fpscr.disableFlushMode();
74020: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 24760);
74021: 	ctx.f0.f64 = double(temp.f32);
74022: 	// lfs f13,-2700(r10)
74023: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -2700);
74024: 	ctx.f13.f64 = double(temp.f32);
74025: 	// fadds f0,f0,f13
74026: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
74027: 	// stfs f0,-2648(r9)
74028: 	temp.f32 = float(ctx.f0.f64);
74029: 	REX_STORE_U32(ctx.r9.u32 + -2648, temp.u32);
74030: 	// blr 
74031: 	return;
74032: }

HIT 6 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.55.cpp:32715 sub_827DECD8 // stfs f0,2652(r9)
32685: 	// lfs f13,-15112(r10)
32686: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -15112);
32687: 	ctx.f13.f64 = double(temp.f32);
32688: 	// fadds f0,f0,f13
32689: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
32690: 	// stfs f0,2648(r9)
32691: 	temp.f32 = float(ctx.f0.f64);
32692: 	REX_STORE_U32(ctx.r9.u32 + 2648, temp.u32);
32693: 	// blr 
32694: 	return;
32695: }
32696: 
32697: DEFINE_REX_FUNC(sub_827DECD8) {
32698: 	REX_FUNC_PROLOGUE();
32699: 	PPCRegister temp{};
32700: 	// lis r11,-32110
32701: 	ctx.r11.s64 = -2104360960;
32702: 	// lis r10,-32226
32703: 	ctx.r10.s64 = -2111963136;
32704: 	// lis r9,-32110
32705: 	ctx.r9.s64 = -2104360960;
32706: 	// lfs f0,2648(r11)
32707: 	ctx.fpscr.disableFlushMode();
32708: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 2648);
32709: 	ctx.f0.f64 = double(temp.f32);
32710: 	// lfs f13,-15112(r10)
32711: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -15112);
32712: 	ctx.f13.f64 = double(temp.f32);
32713: 	// fadds f0,f0,f13
32714: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
32715: 	// stfs f0,2652(r9)
32716: 	temp.f32 = float(ctx.f0.f64);
32717: 	REX_STORE_U32(ctx.r9.u32 + 2652, temp.u32);
32718: 	// blr 
32719: 	return;
32720: }
32721: 
32722: DEFINE_REX_FUNC(sub_827DECF8) {
32723: 	REX_FUNC_PROLOGUE();
32724: 	PPCRegister temp{};
32725: 	// lis r11,-32113
32726: 	ctx.r11.s64 = -2104557568;
32727: 	// lis r10,-32226
32728: 	ctx.r10.s64 = -2111963136;
32729: 	// lis r9,-32110
32730: 	ctx.r9.s64 = -2104360960;
32731: 	// lfs f0,27696(r11)
32732: 	ctx.fpscr.disableFlushMode();
32733: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 27696);
32734: 	ctx.f0.f64 = double(temp.f32);
32735: 	// lfs f13,-15112(r10)
32736: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -15112);
32737: 	ctx.f13.f64 = double(temp.f32);
32738: 	// fadds f0,f0,f13
32739: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
32740: 	// stfs f0,2656(r9)
32741: 	temp.f32 = float(ctx.f0.f64);
32742: 	REX_STORE_U32(ctx.r9.u32 + 2656, temp.u32);
32743: 	// blr 
32744: 	return;
32745: }

HIT 7 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.60.cpp:36720 sub_8285F308 // stfs f0,-2652(r10)
36690: 	// lfs f0,7664(r11)
36691: 	ctx.fpscr.disableFlushMode();
36692: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 7664);
36693: 	ctx.f0.f64 = double(temp.f32);
36694: 	// lfs f13,-10820(r10)
36695: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -10820);
36696: 	ctx.f13.f64 = double(temp.f32);
36697: 	// lfs f12,-2728(r9)
36698: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -2728);
36699: 	ctx.f12.f64 = double(temp.f32);
36700: 	// fmadds f0,f0,f13,f12
36701: 	ctx.f0.f64 = double(float(std::fma(ctx.f0.f64, ctx.f13.f64, ctx.f12.f64)));
36702: 	// stfs f0,-2656(r8)
36703: 	temp.f32 = float(ctx.f0.f64);
36704: 	REX_STORE_U32(ctx.r8.u32 + -2656, temp.u32);
36705: 	// blr 
36706: 	return;
36707: }
36708: 
36709: DEFINE_REX_FUNC(sub_8285F308) {
36710: 	REX_FUNC_PROLOGUE();
36711: 	PPCRegister temp{};
36712: 	// lis r11,-32109
36713: 	ctx.r11.s64 = -2104295424;
36714: 	// lis r10,-32109
36715: 	ctx.r10.s64 = -2104295424;
36716: 	// lfs f0,-2656(r11)
36717: 	ctx.fpscr.disableFlushMode();
36718: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -2656);
36719: 	ctx.f0.f64 = double(temp.f32);
36720: 	// stfs f0,-2652(r10)
36721: 	temp.f32 = float(ctx.f0.f64);
36722: 	REX_STORE_U32(ctx.r10.u32 + -2652, temp.u32);
36723: 	// blr 
36724: 	return;
36725: }
36726: 
36727: DEFINE_REX_FUNC(sub_8285F320) {
36728: 	REX_FUNC_PROLOGUE();
36729: 	PPCRegister temp{};
36730: 	// lis r11,-32112
36731: 	ctx.r11.s64 = -2104492032;
36732: 	// lis r10,-32226
36733: 	ctx.r10.s64 = -2111963136;
36734: 	// lis r9,-32109
36735: 	ctx.r9.s64 = -2104295424;
36736: 	// lis r8,-32109
36737: 	ctx.r8.s64 = -2104295424;
36738: 	// lfs f0,7664(r11)
36739: 	ctx.fpscr.disableFlushMode();
36740: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 7664);
36741: 	ctx.f0.f64 = double(temp.f32);
36742: 	// lfs f13,-30788(r10)
36743: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -30788);
36744: 	ctx.f13.f64 = double(temp.f32);
36745: 	// lfs f12,-2728(r9)
36746: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -2728);
36747: 	ctx.f12.f64 = double(temp.f32);
36748: 	// fmadds f0,f0,f13,f12
36749: 	ctx.f0.f64 = double(float(std::fma(ctx.f0.f64, ctx.f13.f64, ctx.f12.f64)));
36750: 	// stfs f0,-2648(r8)

HIT 8 D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.60.cpp:71941 sub_8286A728 // stfs f0,2652(r8)
71911: 	// stfs f0,2648(r8)
71912: 	temp.f32 = float(ctx.f0.f64);
71913: 	REX_STORE_U32(ctx.r8.u32 + 2648, temp.u32);
71914: 	// blr 
71915: 	return;
71916: }
71917: 
71918: DEFINE_REX_FUNC(sub_8286A728) {
71919: 	REX_FUNC_PROLOGUE();
71920: 	PPCRegister temp{};
71921: 	// lis r11,-32112
71922: 	ctx.r11.s64 = -2104492032;
71923: 	// lis r10,-32228
71924: 	ctx.r10.s64 = -2112094208;
71925: 	// lis r9,-32109
71926: 	ctx.r9.s64 = -2104295424;
71927: 	// lis r8,-32109
71928: 	ctx.r8.s64 = -2104295424;
71929: 	// lfs f0,10112(r11)
71930: 	ctx.fpscr.disableFlushMode();
71931: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 10112);
71932: 	ctx.f0.f64 = double(temp.f32);
71933: 	// lfs f13,1804(r10)
71934: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 1804);
71935: 	ctx.f13.f64 = double(temp.f32);
71936: 	// lfs f12,2532(r9)
71937: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 2532);
71938: 	ctx.f12.f64 = double(temp.f32);
71939: 	// fmadds f0,f0,f13,f12
71940: 	ctx.f0.f64 = double(float(std::fma(ctx.f0.f64, ctx.f13.f64, ctx.f12.f64)));
71941: 	// stfs f0,2652(r8)
71942: 	temp.f32 = float(ctx.f0.f64);
71943: 	REX_STORE_U32(ctx.r8.u32 + 2652, temp.u32);
71944: 	// blr 
71945: 	return;
71946: }
71947: 
71948: DEFINE_REX_FUNC(sub_8286A750) {
71949: 	REX_FUNC_PROLOGUE();
71950: 	PPCRegister temp{};
71951: 	// lis r11,-32112
71952: 	ctx.r11.s64 = -2104492032;
71953: 	// lis r10,-32240
71954: 	ctx.r10.s64 = -2112880640;
71955: 	// lis r9,-32109
71956: 	ctx.r9.s64 = -2104295424;
71957: 	// lis r8,-32109
71958: 	ctx.r8.s64 = -2104295424;
71959: 	// lfs f0,10112(r11)
71960: 	ctx.fpscr.disableFlushMode();
71961: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 10112);
71962: 	ctx.f0.f64 = double(temp.f32);
71963: 	// lfs f13,12484(r10)
71964: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 12484);
71965: 	ctx.f13.f64 = double(temp.f32);
71966: 	// lfs f12,2556(r9)
71967: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 2556);
71968: 	ctx.f12.f64 = double(temp.f32);
71969: 	// fmadds f0,f0,f13,f12
71970: 	ctx.f0.f64 = double(float(std::fma(ctx.f0.f64, ctx.f13.f64, ctx.f12.f64)));
71971: 	// stfs f0,2656(r8)

=== SUMMARY ===
sub_8245ABE8 definitions: 1
sub_8245AD10 definitions: 1
sub_824626F0 definitions: 1
Numbered files scanned: 183; +2652 instruction hits: 8; contexts printed: 8
A matching displacement does not prove object identity, virtual dispatch, soul-drop behavior, or runtime reachability.

`````
<!-- END TRANSCRIPT soul-object-field-a19be017d6e940f689969a997a0b9727.txt -->

## soul-all-module-readers-e6ee3a1d280e413a84196dbf39015eca.txt

- Original project path: `harmonyrecomp/lucky-set/reports/soul-all-module-readers-e6ee3a1d280e413a84196dbf39015eca.txt`
- SHA-256 of project-exported bytes: `9021fff97e5364b1a27e8b6e970a15e81697e2568e4dd8cf2e3f831d4288d5a4`
- Export size: 332767 bytes

<!-- BEGIN TRANSCRIPT soul-all-module-readers-e6ee3a1d280e413a84196dbf39015eca.txt -->
`````text
READ-ONLY ALL-MODULE CANDIDATE SOUL SUB-BUFFER READER SCAN
Writes only this report. No game files, saves, packages, archives or settings are changed.
Paths may reveal your Windows username. Static matches are not runtime proof.
Candidate: if earlier pointer provenance holds, virtual slot +332 receives sub-buffer in r4 with selector-10 field at +84.
Scans all numbered harmonyrecomp_recomp.N.cpp files recursively. Finds PPC lfs/lfsu/lwz at +84 from entry r4 or simple mr copies.
Aliases are NOT invalidated: unrelated pointers, register reuse and calls can produce false positives. Computed/indexed offsets, other aliases and non-numbered files can be missed.
Matches do not identify the virtual target, buffer identity, reachability or soul-drop behavior.
Generated root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated
Numbered files: 183
HIT 1: default\harmonyrecomp_recomp.1.cpp:50570 sub_82250B78 entry=50022 base=r11 // lwz r11,84(r11)
50550: 	ctx.ctr.u64 = ctx.r11.u64;
50551: 	// bctrl 
50552: 	ctx.lr = 0x82250F44;
50553: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
50554: loc_82250F44:
50555: 	// lwz r3,0(r31)
50556: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
50557: 	// lwz r11,0(r3)
50558: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
50559: 	// lwz r11,4(r11)
50560: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
50561: 	// mtctr r11
50562: 	ctx.ctr.u64 = ctx.r11.u64;
50563: 	// bctrl 
50564: 	ctx.lr = 0x82250F58;
50565: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
50566: 	// lwz r3,0(r31)
50567: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
50568: 	// lwz r11,0(r3)
50569: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
50570: 	// lwz r11,84(r11)
50571: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
50572: 	// mtctr r11
50573: 	ctx.ctr.u64 = ctx.r11.u64;
50574: 	// bctrl 
50575: 	ctx.lr = 0x82250F6C;
50576: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
50577: 	// lwz r31,4(r3)
50578: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
50579: 	// mr r26,r3
50580: 	ctx.r26.u64 = ctx.r3.u64;
50581: 	// b 0x82250f88
50582: 	goto loc_82250F88;
50583: loc_82250F78:
50584: 	// lwz r4,20(r31)
50585: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 20);
50586: 	// lwz r3,16(r31)
50587: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 16);
50588: 	// bl 0x8248a690
50589: 	ctx.lr = 0x82250F84;
50590: 	sub_8248A690(ctx, base);
50591: 	// addi r31,r31,60
50592: 	ctx.r31.s64 = ctx.r31.s64 + 60;
50593: loc_82250F88:
50594: 	// lwz r11,8(r26)
50595: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 8);
50596: 	// cmplw cr6,r31,r11
50597: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r11.u32, ctx.xer);
50598: 	// bne cr6,0x82250f78
50599: 	if (!ctx.cr6.eq) goto loc_82250F78;
50600: 	// lwz r27,4(r26)
HIT 2: default\harmonyrecomp_recomp.1.cpp:51599 sub_822510C8 entry=50782 base=r27 // lwz r11,84(r27)
51579: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
51580: 	// lwz r3,0(r31)
51581: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
51582: 	// mr r4,r29
51583: 	ctx.r4.u64 = ctx.r29.u64;
51584: 	// lwz r11,264(r30)
51585: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 264);
51586: 	// lwz r10,0(r3)
51587: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
51588: 	// lwzx r26,r11,r28
51589: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r28.u32);
51590: 	// lwz r11,964(r10)
51591: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 964);
51592: 	// lwz r27,0(r26)
51593: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
51594: 	// mtctr r11
51595: 	ctx.ctr.u64 = ctx.r11.u64;
51596: 	// bctrl 
51597: 	ctx.lr = 0x82251670;
51598: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
51599: 	// lwz r11,84(r27)
51600: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 84);
51601: 	// mr r3,r26
51602: 	ctx.r3.u64 = ctx.r26.u64;
51603: 	// mtctr r11
51604: 	ctx.ctr.u64 = ctx.r11.u64;
51605: 	// bctrl 
51606: 	ctx.lr = 0x82251680;
51607: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
51608: 	// lwz r3,0(r31)
51609: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
51610: 	// mr r4,r29
51611: 	ctx.r4.u64 = ctx.r29.u64;
51612: 	// lwz r11,264(r30)
51613: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 264);
51614: 	// lwz r10,0(r3)
51615: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
51616: 	// lwzx r26,r11,r28
51617: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r28.u32);
51618: 	// lwz r11,968(r10)
51619: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 968);
51620: 	// lwz r27,0(r26)
51621: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
51622: 	// mtctr r11
51623: 	ctx.ctr.u64 = ctx.r11.u64;
51624: 	// bctrl 
51625: 	ctx.lr = 0x822516A4;
51626: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
51627: 	// lwz r11,88(r27)
51628: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 88);
51629: 	// mr r3,r26
HIT 3: default\harmonyrecomp_recomp.1.cpp:52395 sub_822510C8 entry=50782 base=r27 // lwz r11,84(r27)
52375: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
52376: 	// lwz r3,0(r31)
52377: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
52378: 	// mr r4,r29
52379: 	ctx.r4.u64 = ctx.r29.u64;
52380: 	// lwz r11,248(r30)
52381: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 248);
52382: 	// lwz r10,0(r3)
52383: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
52384: 	// lwzx r26,r28,r11
52385: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r28.u32 + ctx.r11.u32);
52386: 	// lwz r11,1088(r10)
52387: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 1088);
52388: 	// lwz r27,0(r26)
52389: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
52390: 	// mtctr r11
52391: 	ctx.ctr.u64 = ctx.r11.u64;
52392: 	// bctrl 
52393: 	ctx.lr = 0x82251C18;
52394: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
52395: 	// lwz r11,84(r27)
52396: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 84);
52397: 	// mr r3,r26
52398: 	ctx.r3.u64 = ctx.r26.u64;
52399: 	// mtctr r11
52400: 	ctx.ctr.u64 = ctx.r11.u64;
52401: 	// bctrl 
52402: 	ctx.lr = 0x82251C28;
52403: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
52404: 	// lwz r3,0(r31)
52405: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
52406: 	// mr r4,r29
52407: 	ctx.r4.u64 = ctx.r29.u64;
52408: 	// lwz r11,248(r30)
52409: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 248);
52410: 	// lwz r10,0(r3)
52411: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
52412: 	// lwzx r26,r28,r11
52413: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r28.u32 + ctx.r11.u32);
52414: 	// lwz r11,1092(r10)
52415: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 1092);
52416: 	// lwz r27,0(r26)
52417: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
52418: 	// mtctr r11
52419: 	ctx.ctr.u64 = ctx.r11.u64;
52420: 	// bctrl 
52421: 	ctx.lr = 0x82251C4C;
52422: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
52423: 	// lwz r11,88(r27)
52424: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 88);
52425: 	// mr r3,r26
HIT 4: default\harmonyrecomp_recomp.20.cpp:10747 sub_8243F738 entry=9966 base=r31 // lfs f13,84(r31)
10727: 	// fmuls f13,f13,f12
10728: 	ctx.f13.f64 = double(float(ctx.f13.f64 * ctx.f12.f64));
10729: 	// addi r11,r11,2
10730: 	ctx.r11.s64 = ctx.r11.s64 + 2;
10731: 	// fctidz f13,f13
10732: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f13.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f13.f64));
10733: 	// stfd f13,112(r1)
10734: 	REX_STORE_U64(ctx.r1.u32 + 112, ctx.f13.u64);
10735: 	// lhz r9,118(r1)
10736: 	ctx.r9.u64 = REX_LOAD_U16(ctx.r1.u32 + 118);
10737: 	// sth r9,96(r1)
10738: 	REX_STORE_U16(ctx.r1.u32 + 96, ctx.r9.u16);
10739: 	// lbz r9,0(r3)
10740: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r3.u32 + 0);
10741: 	// lbz r8,1(r3)
10742: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r3.u32 + 1);
10743: 	// stb r9,0(r11)
10744: 	REX_STORE_U8(ctx.r11.u32 + 0, ctx.r9.u8);
10745: 	// stb r8,1(r11)
10746: 	REX_STORE_U8(ctx.r11.u32 + 1, ctx.r8.u8);
10747: 	// lfs f13,84(r31)
10748: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 84);
10749: 	ctx.f13.f64 = double(temp.f32);
10750: 	// fmuls f0,f13,f0
10751: 	ctx.f0.f64 = double(float(ctx.f13.f64 * ctx.f0.f64));
10752: 	// addi r11,r11,2
10753: 	ctx.r11.s64 = ctx.r11.s64 + 2;
10754: 	// fctidz f0,f0
10755: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
10756: 	// stfd f0,112(r1)
10757: 	REX_STORE_U64(ctx.r1.u32 + 112, ctx.f0.u64);
10758: 	// lhz r9,118(r1)
10759: 	ctx.r9.u64 = REX_LOAD_U16(ctx.r1.u32 + 118);
10760: 	// sth r9,96(r1)
10761: 	REX_STORE_U16(ctx.r1.u32 + 96, ctx.r9.u16);
10762: 	// lbz r9,0(r10)
10763: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r10.u32 + 0);
10764: 	// lbz r10,1(r10)
10765: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r10.u32 + 1);
10766: 	// stb r9,0(r11)
10767: 	REX_STORE_U8(ctx.r11.u32 + 0, ctx.r9.u8);
10768: 	// stb r10,1(r11)
10769: 	REX_STORE_U8(ctx.r11.u32 + 1, ctx.r10.u8);
10770: 	// addi r11,r11,2
10771: 	ctx.r11.s64 = ctx.r11.s64 + 2;
10772: 	// lfs f0,88(r31)
10773: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
10774: 	ctx.f0.f64 = double(temp.f32);
10775: 	// fmuls f0,f0,f11
10776: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f11.f64));
10777: 	// fctidz f0,f0
HIT 5: default\harmonyrecomp_recomp.21.cpp:6762 sub_8245AD10 entry=6418 base=r31 // lfs f1,84(r31)
6742: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6743: 	// lwz r11,0(r29)
6744: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6745: 	// mr r3,r29
6746: 	ctx.r3.u64 = ctx.r29.u64;
6747: 	// lfs f1,80(r31)
6748: 	ctx.fpscr.disableFlushMode();
6749: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 80);
6750: 	ctx.f1.f64 = double(temp.f32);
6751: 	// lwz r11,300(r11)
6752: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 300);
6753: 	// mtctr r11
6754: 	ctx.ctr.u64 = ctx.r11.u64;
6755: 	// bctrl 
6756: 	ctx.lr = 0x8245AF38;
6757: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6758: 	// lwz r11,0(r29)
6759: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6760: 	// mr r3,r29
6761: 	ctx.r3.u64 = ctx.r29.u64;
6762: 	// lfs f1,84(r31)
6763: 	ctx.fpscr.disableFlushMode();
6764: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 84);
6765: 	ctx.f1.f64 = double(temp.f32);
6766: 	// lwz r11,304(r11)
6767: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 304);
6768: 	// mtctr r11
6769: 	ctx.ctr.u64 = ctx.r11.u64;
6770: 	// bctrl 
6771: 	ctx.lr = 0x8245AF50;
6772: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6773: 	// lwz r11,0(r29)
6774: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6775: 	// mr r3,r29
6776: 	ctx.r3.u64 = ctx.r29.u64;
6777: 	// lfs f1,88(r31)
6778: 	ctx.fpscr.disableFlushMode();
6779: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
6780: 	ctx.f1.f64 = double(temp.f32);
6781: 	// lwz r11,308(r11)
6782: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 308);
6783: 	// mtctr r11
6784: 	ctx.ctr.u64 = ctx.r11.u64;
6785: 	// bctrl 
6786: 	ctx.lr = 0x8245AF68;
6787: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6788: 	// lwz r11,0(r29)
6789: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
6790: 	// mr r3,r29
6791: 	ctx.r3.u64 = ctx.r29.u64;
6792: 	// lfs f1,92(r31)
HIT 6: default\harmonyrecomp_recomp.21.cpp:13807 sub_8245D9A0 entry=13096 base=r31 // lfs f31,84(r31)
13787: 	// lfs f30,144(r1)
13788: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 144);
13789: 	ctx.f30.f64 = double(temp.f32);
13790: 	// lfs f29,148(r1)
13791: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 148);
13792: 	ctx.f29.f64 = double(temp.f32);
13793: 	// fadds f5,f5,f30
13794: 	ctx.f5.f64 = double(float(ctx.f5.f64 + ctx.f30.f64));
13795: 	// fadds f4,f4,f29
13796: 	ctx.f4.f64 = double(float(ctx.f4.f64 + ctx.f29.f64));
13797: 	// lfs f30,152(r1)
13798: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 152);
13799: 	ctx.f30.f64 = double(temp.f32);
13800: 	// lfs f29,156(r1)
13801: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 156);
13802: 	ctx.f29.f64 = double(temp.f32);
13803: 	// fadds f3,f3,f30
13804: 	ctx.f3.f64 = double(float(ctx.f3.f64 + ctx.f30.f64));
13805: 	// fadds f2,f2,f29
13806: 	ctx.f2.f64 = double(float(ctx.f2.f64 + ctx.f29.f64));
13807: 	// lfs f31,84(r31)
13808: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 84);
13809: 	ctx.f31.f64 = double(temp.f32);
13810: 	// lfs f30,164(r1)
13811: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 164);
13812: 	ctx.f30.f64 = double(temp.f32);
13813: 	// lfs f29,168(r1)
13814: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 168);
13815: 	ctx.f29.f64 = double(temp.f32);
13816: 	// fadds f1,f1,f30
13817: 	ctx.f1.f64 = double(float(ctx.f1.f64 + ctx.f30.f64));
13818: 	// fadds f31,f31,f29
13819: 	ctx.f31.f64 = double(float(ctx.f31.f64 + ctx.f29.f64));
13820: 	// lfs f30,88(r31)
13821: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
13822: 	ctx.f30.f64 = double(temp.f32);
13823: 	// lfs f29,172(r1)
13824: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 172);
13825: 	ctx.f29.f64 = double(temp.f32);
13826: 	// lfs f28,92(r31)
13827: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 92);
13828: 	ctx.f28.f64 = double(temp.f32);
13829: 	// fadds f30,f30,f29
13830: 	ctx.f30.f64 = double(float(ctx.f30.f64 + ctx.f29.f64));
13831: 	// lfs f0,176(r1)
13832: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 176);
13833: 	ctx.f0.f64 = double(temp.f32);
13834: 	// stfs f9,48(r31)
13835: 	temp.f32 = float(ctx.f9.f64);
13836: 	REX_STORE_U32(ctx.r31.u32 + 48, temp.u32);
13837: 	// fadds f0,f28,f0
HIT 7: default\harmonyrecomp_recomp.21.cpp:25525 sub_824626F0 entry=24945 base=r28 // lwz r11,84(r28)
25505: 	// clrlwi. r11,r3,24
25506: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
25507: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25508: 	// beq 0x82462aec
25509: 	if (ctx.cr0.eq) goto loc_82462AEC;
25510: 	// lwz r28,-9784(r26)
25511: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r26.u32 + -9784);
25512: 	// cmplwi cr6,r28,0
25513: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 0, ctx.xer);
25514: 	// beq cr6,0x82462ae0
25515: 	if (ctx.cr6.eq) goto loc_82462AE0;
25516: 	// bl 0x82223348
25517: 	ctx.lr = 0x82462AC8;
25518: 	sub_82223348(ctx, base);
25519: 	// lwz r11,4024(r3)
25520: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4024);
25521: 	// cmpwi cr6,r11,2
25522: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
25523: 	// beq cr6,0x82462ae0
25524: 	if (ctx.cr6.eq) goto loc_82462AE0;
25525: 	// lwz r11,84(r28)
25526: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 84);
25527: 	// addi r11,r11,1
25528: 	ctx.r11.s64 = ctx.r11.s64 + 1;
25529: 	// stw r11,84(r28)
25530: 	REX_STORE_U32(ctx.r28.u32 + 84, ctx.r11.u32);
25531: loc_82462AE0:
25532: 	// li r4,5
25533: 	ctx.r4.s64 = 5;
25534: 	// mr r3,r31
25535: 	ctx.r3.u64 = ctx.r31.u64;
25536: 	// bl 0x82454070
25537: 	ctx.lr = 0x82462AEC;
25538: 	sub_82454070(ctx, base);
25539: loc_82462AEC:
25540: 	// lwz r3,2340(r31)
25541: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
25542: 	// lwz r11,0(r3)
25543: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
25544: 	// lwz r11,156(r11)
25545: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
25546: 	// mtctr r11
25547: 	ctx.ctr.u64 = ctx.r11.u64;
25548: 	// bctrl 
25549: 	ctx.lr = 0x82462B00;
25550: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
25551: 	// clrlwi. r11,r3,24
25552: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
25553: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25554: 	// beq 0x82462b24
25555: 	if (ctx.cr0.eq) goto loc_82462B24;
HIT 8: default\harmonyrecomp_recomp.21.cpp:25858 sub_824626F0 entry=24945 base=r28 // lwz r11,84(r28)
25838: 	// rlwinm. r11,r11,0,1,1
25839: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x40000000;
25840: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25841: 	// beq 0x82462d18
25842: 	if (ctx.cr0.eq) goto loc_82462D18;
25843: 	// lwz r28,-9784(r26)
25844: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r26.u32 + -9784);
25845: 	// cmplwi cr6,r28,0
25846: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 0, ctx.xer);
25847: 	// beq cr6,0x82462d0c
25848: 	if (ctx.cr6.eq) goto loc_82462D0C;
25849: 	// bl 0x82223348
25850: 	ctx.lr = 0x82462CF4;
25851: 	sub_82223348(ctx, base);
25852: 	// lwz r11,4024(r3)
25853: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4024);
25854: 	// cmpwi cr6,r11,2
25855: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
25856: 	// beq cr6,0x82462d0c
25857: 	if (ctx.cr6.eq) goto loc_82462D0C;
25858: 	// lwz r11,84(r28)
25859: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 84);
25860: 	// addi r11,r11,1
25861: 	ctx.r11.s64 = ctx.r11.s64 + 1;
25862: 	// stw r11,84(r28)
25863: 	REX_STORE_U32(ctx.r28.u32 + 84, ctx.r11.u32);
25864: loc_82462D0C:
25865: 	// li r4,5
25866: 	ctx.r4.s64 = 5;
25867: 	// mr r3,r31
25868: 	ctx.r3.u64 = ctx.r31.u64;
25869: 	// bl 0x82454070
25870: 	ctx.lr = 0x82462D18;
25871: 	sub_82454070(ctx, base);
25872: loc_82462D18:
25873: 	// lis r11,-32110
25874: 	ctx.r11.s64 = -2104360960;
25875: 	// lwz r4,32(r30)
25876: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 32);
25877: 	// rlwinm r10,r4,4,12,27
25878: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r4.u32 | (ctx.r4.u64 << 32), 4) & 0xFFFF0;
25879: 	// lwz r11,-9744(r11)
25880: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9744);
25881: 	// lwz r11,172(r11)
25882: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
25883: 	// add r11,r10,r11
25884: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
25885: 	// lwz r10,0(r11)
25886: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
25887: 	// cmplw cr6,r10,r4
25888: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r4.u32, ctx.xer);
HIT 9: default\harmonyrecomp_recomp.21.cpp:27060 sub_824626F0 entry=24945 base=r30 // lfs f0,84(r30)
27040: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 468);
27041: 	// mtctr r11
27042: 	ctx.ctr.u64 = ctx.r11.u64;
27043: 	// bctrl 
27044: 	ctx.lr = 0x82463524;
27045: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27046: loc_82463524:
27047: 	// lfs f0,76(r30)
27048: 	ctx.fpscr.disableFlushMode();
27049: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 76);
27050: 	ctx.f0.f64 = double(temp.f32);
27051: 	// stfs f0,2644(r31)
27052: 	temp.f32 = float(ctx.f0.f64);
27053: 	REX_STORE_U32(ctx.r31.u32 + 2644, temp.u32);
27054: 	// lfs f0,80(r30)
27055: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
27056: 	ctx.f0.f64 = double(temp.f32);
27057: 	// stfs f0,2648(r31)
27058: 	temp.f32 = float(ctx.f0.f64);
27059: 	REX_STORE_U32(ctx.r31.u32 + 2648, temp.u32);
27060: 	// lfs f0,84(r30)
27061: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
27062: 	ctx.f0.f64 = double(temp.f32);
27063: 	// stfs f0,2652(r31)
27064: 	temp.f32 = float(ctx.f0.f64);
27065: 	REX_STORE_U32(ctx.r31.u32 + 2652, temp.u32);
27066: 	// lwz r11,28(r30)
27067: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 28);
27068: 	// rlwinm. r11,r11,0,30,30
27069: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x2;
27070: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27071: 	// lwz r11,2684(r31)
27072: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2684);
27073: 	// cmplwi cr6,r11,0
27074: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27075: 	// beq 0x82463578
27076: 	if (ctx.cr0.eq) goto loc_82463578;
27077: 	// bne cr6,0x8246359c
27078: 	if (!ctx.cr6.eq) goto loc_8246359C;
27079: 	// lwz r3,2340(r31)
27080: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27081: 	// lwz r11,0(r3)
27082: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27083: 	// lwz r11,168(r11)
27084: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
27085: 	// mtctr r11
27086: 	ctx.ctr.u64 = ctx.r11.u64;
27087: 	// bctrl 
27088: 	ctx.lr = 0x82463568;
27089: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27090: 	// clrlwi. r11,r3,24
HIT 10: default\harmonyrecomp_recomp.36.cpp:1466 sub_825DDEC8 entry=1454 base=r4 // lfs f0,84(r4)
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
HIT 11: default\harmonyrecomp_recomp.36.cpp:20594 sub_825E5E10 entry=20523 base=r4 // lwz r11,84(r4)
20574: 	ctx.r29.u64 = ctx.r3.u64;
20575: 	// lwz r6,52(r31)
20576: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 52);
20577: 	// mr r3,r30
20578: 	ctx.r3.u64 = ctx.r30.u64;
20579: 	// lwz r5,44(r7)
20580: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r7.u32 + 44);
20581: 	// lwz r4,5(r6)
20582: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r6.u32 + 5);
20583: 	// mtctr r5
20584: 	ctx.ctr.u64 = ctx.r5.u64;
20585: 	// bctrl 
20586: 	ctx.lr = 0x825E5E80;
20587: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
20588: 	// lwz r4,0(r31)
20589: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
20590: 	// mr r28,r3
20591: 	ctx.r28.u64 = ctx.r3.u64;
20592: 	// mr r3,r31
20593: 	ctx.r3.u64 = ctx.r31.u64;
20594: 	// lwz r11,84(r4)
20595: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
20596: 	// mtctr r11
20597: 	ctx.ctr.u64 = ctx.r11.u64;
20598: 	// bctrl 
20599: 	ctx.lr = 0x825E5E98;
20600: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
20601: 	// mr r30,r3
20602: 	ctx.r30.u64 = ctx.r3.u64;
20603: 	// cmpwi cr6,r3,0
20604: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
20605: 	// blt cr6,0x825e5f4c
20606: 	if (ctx.cr6.lt) goto loc_825E5F4C;
20607: 	// lis r4,8324
20608: 	ctx.r4.s64 = 545521664;
20609: 	// li r3,16
20610: 	ctx.r3.s64 = 16;
20611: 	// ori r4,r4,32795
20612: 	ctx.r4.u64 = ctx.r4.u64 | 32795;
20613: 	// bl 0x82657af0
20614: 	ctx.lr = 0x825E5EB4;
20615: 	sub_82657AF0(ctx, base);
20616: 	// cmplwi cr6,r3,0
20617: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
20618: 	// beq cr6,0x825e5ed0
20619: 	if (ctx.cr6.eq) goto loc_825E5ED0;
20620: 	// mr r5,r29
20621: 	ctx.r5.u64 = ctx.r29.u64;
20622: 	// lwz r4,60(r31)
20623: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
20624: 	// bl 0x825eaeb8
HIT 12: default\harmonyrecomp_recomp.36.cpp:40481 sub_825EE500 entry=40354 base=r4 // lwz r3,84(r4)
40461: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r7.u32);
40462: 	// bl 0x825ee3a0
40463: 	ctx.lr = 0x825EE5B4;
40464: 	sub_825EE3A0(ctx, base);
40465: loc_825EE5B4:
40466: 	// stfs f1,84(r1)
40467: 	ctx.fpscr.disableFlushMode();
40468: 	temp.f32 = float(ctx.f1.f64);
40469: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
40470: 	// lwz r11,84(r1)
40471: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
40472: 	// stw r11,16(r31)
40473: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r11.u32);
40474: loc_825EE5C0:
40475: 	// rlwinm r11,r5,0,28,28
40476: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r5.u32 | (ctx.r5.u64 << 32), 0) & 0x8;
40477: 	// cmplwi cr6,r11,0
40478: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
40479: 	// beq cr6,0x825ee634
40480: 	if (ctx.cr6.eq) goto loc_825EE634;
40481: 	// lwz r3,84(r4)
40482: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
40483: 	// fmr f1,f5
40484: 	ctx.fpscr.disableFlushMode();
40485: 	ctx.f1.f64 = ctx.f5.f64;
40486: 	// cmplwi cr6,r3,0
40487: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
40488: 	// beq cr6,0x825ee5e4
40489: 	if (ctx.cr6.eq) goto loc_825EE5E4;
40490: 	// bl 0x825ee3a0
40491: 	ctx.lr = 0x825EE5E0;
40492: 	sub_825EE3A0(ctx, base);
40493: 	// b 0x825ee628
40494: 	goto loc_825EE628;
40495: loc_825EE5E4:
40496: 	// stfs f4,84(r1)
40497: 	ctx.fpscr.disableFlushMode();
40498: 	temp.f32 = float(ctx.f4.f64);
40499: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
40500: 	// addi r9,r1,112
40501: 	ctx.r9.s64 = ctx.r1.s64 + 112;
40502: 	// stfs f3,80(r1)
40503: 	temp.f32 = float(ctx.f3.f64);
40504: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
40505: 	// lwz r7,80(r1)
40506: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
40507: 	// stw r9,96(r1)
40508: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r9.u32);
40509: 	// addi r3,r1,96
40510: 	ctx.r3.s64 = ctx.r1.s64 + 96;
40511: 	// stw r30,100(r1)
HIT 13: default\harmonyrecomp_recomp.38.cpp:30740 sub_82622138 entry=30555 base=r4 // lwz r11,84(r4)
30720: 	// stw r11,36(r3)
30721: 	REX_STORE_U32(ctx.r3.u32 + 36, ctx.r11.u32);
30722: 	// lwz r11,80(r4)
30723: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 80);
30724: 	// mr r10,r11
30725: 	ctx.r10.u64 = ctx.r11.u64;
30726: 	// rlwimi r10,r11,16,16,31
30727: 	ctx.r10.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF) | (ctx.r10.u64 & 0xFFFFFFFFFFFF0000);
30728: 	// mr r9,r11
30729: 	ctx.r9.u64 = ctx.r11.u64;
30730: 	// rlwinm r10,r10,24,16,31
30731: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 24) & 0xFFFF;
30732: 	// rlwimi r9,r11,16,0,15
30733: 	ctx.r9.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF0000) | (ctx.r9.u64 & 0xFFFFFFFF0000FFFF);
30734: 	// rlwinm r11,r9,8,0,15
30735: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 8) & 0xFFFF0000;
30736: 	// or r11,r10,r11
30737: 	ctx.r11.u64 = ctx.r10.u64 | ctx.r11.u64;
30738: 	// stw r11,40(r3)
30739: 	REX_STORE_U32(ctx.r3.u32 + 40, ctx.r11.u32);
30740: 	// lwz r11,84(r4)
30741: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
30742: 	// mr r10,r11
30743: 	ctx.r10.u64 = ctx.r11.u64;
30744: 	// mr r9,r11
30745: 	ctx.r9.u64 = ctx.r11.u64;
30746: 	// rlwimi r10,r11,16,16,31
30747: 	ctx.r10.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF) | (ctx.r10.u64 & 0xFFFFFFFFFFFF0000);
30748: 	// rlwimi r9,r11,16,0,15
30749: 	ctx.r9.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF0000) | (ctx.r9.u64 & 0xFFFFFFFF0000FFFF);
30750: 	// rlwinm r11,r10,24,16,31
30751: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 24) & 0xFFFF;
30752: 	// rlwinm r10,r9,8,0,15
30753: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 8) & 0xFFFF0000;
30754: 	// or r11,r11,r10
30755: 	ctx.r11.u64 = ctx.r11.u64 | ctx.r10.u64;
30756: 	// stw r11,44(r3)
30757: 	REX_STORE_U32(ctx.r3.u32 + 44, ctx.r11.u32);
30758: 	// lwz r11,88(r4)
30759: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
30760: 	// mr r10,r11
30761: 	ctx.r10.u64 = ctx.r11.u64;
30762: 	// mr r9,r11
30763: 	ctx.r9.u64 = ctx.r11.u64;
30764: 	// rlwimi r10,r11,16,16,31
30765: 	ctx.r10.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF) | (ctx.r10.u64 & 0xFFFFFFFFFFFF0000);
30766: 	// rlwimi r9,r11,16,0,15
30767: 	ctx.r9.u64 = (__builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF0000) | (ctx.r9.u64 & 0xFFFFFFFF0000FFFF);
30768: 	// rlwinm r11,r10,24,16,31
30769: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 24) & 0xFFFF;
30770: 	// rlwinm r10,r9,8,0,15
HIT 14: default\harmonyrecomp_recomp.40.cpp:3613 sub_8264DFF8 entry=3611 base=r4 // lwz r10,84(r4)
3611: DEFINE_REX_FUNC(sub_8264DFF8) {
3612: 	REX_FUNC_PROLOGUE();
3613: 	// lwz r10,84(r4)
3614: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
3615: 	// mr r11,r4
3616: 	ctx.r11.u64 = ctx.r4.u64;
3617: 	// mr r9,r5
3618: 	ctx.r9.u64 = ctx.r5.u64;
3619: 	// clrlwi r10,r10,30
3620: 	ctx.r10.u64 = ctx.r10.u32 & 0x3;
3621: 	// li r5,0
3622: 	ctx.r5.s64 = 0;
3623: 	// addi r10,r10,23
3624: 	ctx.r10.s64 = ctx.r10.s64 + 23;
3625: 	// li r4,1
3626: 	ctx.r4.s64 = 1;
3627: 	// rlwinm r10,r10,2,0,29
3628: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
3629: 	// addi r3,r11,60
3630: 	ctx.r3.s64 = ctx.r11.s64 + 60;
3631: 	// stwx r9,r10,r11
3632: 	REX_STORE_U32(ctx.r10.u32 + ctx.r11.u32, ctx.r9.u32);
3633: 	// lwz r10,84(r11)
3634: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
3635: 	// addi r10,r10,1
3636: 	ctx.r10.s64 = ctx.r10.s64 + 1;
3637: 	// stw r10,84(r11)
3638: 	REX_STORE_U32(ctx.r11.u32 + 84, ctx.r10.u32);
3639: 	// b 0x8287321c
3640: 	__imp__KeSetEvent(ctx, base);
3641: 	return;
HIT 15: default\harmonyrecomp_recomp.40.cpp:3633 sub_8264DFF8 entry=3611 base=r11 // lwz r10,84(r11)
3613: 	// lwz r10,84(r4)
3614: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
3615: 	// mr r11,r4
3616: 	ctx.r11.u64 = ctx.r4.u64;
3617: 	// mr r9,r5
3618: 	ctx.r9.u64 = ctx.r5.u64;
3619: 	// clrlwi r10,r10,30
3620: 	ctx.r10.u64 = ctx.r10.u32 & 0x3;
3621: 	// li r5,0
3622: 	ctx.r5.s64 = 0;
3623: 	// addi r10,r10,23
3624: 	ctx.r10.s64 = ctx.r10.s64 + 23;
3625: 	// li r4,1
3626: 	ctx.r4.s64 = 1;
3627: 	// rlwinm r10,r10,2,0,29
3628: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
3629: 	// addi r3,r11,60
3630: 	ctx.r3.s64 = ctx.r11.s64 + 60;
3631: 	// stwx r9,r10,r11
3632: 	REX_STORE_U32(ctx.r10.u32 + ctx.r11.u32, ctx.r9.u32);
3633: 	// lwz r10,84(r11)
3634: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
3635: 	// addi r10,r10,1
3636: 	ctx.r10.s64 = ctx.r10.s64 + 1;
3637: 	// stw r10,84(r11)
3638: 	REX_STORE_U32(ctx.r11.u32 + 84, ctx.r10.u32);
3639: 	// b 0x8287321c
3640: 	__imp__KeSetEvent(ctx, base);
3641: 	return;
HIT 16: default\harmonyrecomp_recomp.41.cpp:22615 sub_82673758 entry=22352 base=r29 // lfs f2,84(r29)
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
HIT 17: default\harmonyrecomp_recomp.42.cpp:3923 sub_826886E8 entry=2105 base=r29 // lwz r4,84(r29)
3903: 	REX_STORE_U32(ctx.r30.u32 + 8, temp.u32);
3904: 	// bl 0x82687da0
3905: 	ctx.lr = 0x82689324;
3906: 	sub_82687DA0(ctx, base);
3907: 	// lwz r5,60(r29)
3908: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r29.u32 + 60);
3909: 	// mr r3,r30
3910: 	ctx.r3.u64 = ctx.r30.u64;
3911: 	// stw r5,80(r1)
3912: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r5.u32);
3913: 	// lfs f9,80(r1)
3914: 	ctx.fpscr.disableFlushMode();
3915: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
3916: 	ctx.f9.f64 = double(temp.f32);
3917: 	// stfs f9,12(r30)
3918: 	temp.f32 = float(ctx.f9.f64);
3919: 	REX_STORE_U32(ctx.r30.u32 + 12, temp.u32);
3920: 	// bl 0x82687da0
3921: 	ctx.lr = 0x8268933C;
3922: 	sub_82687DA0(ctx, base);
3923: 	// lwz r4,84(r29)
3924: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r29.u32 + 84);
3925: 	// stw r4,80(r1)
3926: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r4.u32);
3927: 	// lfs f8,80(r1)
3928: 	ctx.fpscr.disableFlushMode();
3929: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
3930: 	ctx.f8.f64 = double(temp.f32);
3931: 	// fmuls f7,f8,f20
3932: 	ctx.f7.f64 = double(float(ctx.f8.f64 * ctx.f20.f64));
3933: 	// stfs f7,0(r31)
3934: 	temp.f32 = float(ctx.f7.f64);
3935: 	REX_STORE_U32(ctx.r31.u32 + 0, temp.u32);
3936: 	// addi r1,r1,304
3937: 	ctx.r1.s64 = ctx.r1.s64 + 304;
3938: 	// addi r12,r1,-112
3939: 	ctx.r12.s64 = ctx.r1.s64 + -112;
3940: 	// bl 0x827576f0
3941: 	ctx.lr = 0x8268935C;
3942: 	__restfpr_19(ctx, base);
3943: 	// b 0x827566e4
3944: 	__restgprlr_19(ctx, base);
3945: 	return;
HIT 18: default\harmonyrecomp_recomp.42.cpp:42465 sub_82699770 entry=42061 base=r31 // lwz r9,84(r31)
42445: 	// stw r22,80(r31)
42446: 	REX_STORE_U32(ctx.r31.u32 + 80, ctx.r22.u32);
42447: 	// stw r11,84(r31)
42448: 	REX_STORE_U32(ctx.r31.u32 + 84, ctx.r11.u32);
42449: loc_82699A38:
42450: 	// addi r5,r1,80
42451: 	ctx.r5.s64 = ctx.r1.s64 + 80;
42452: 	// lhz r4,110(r30)
42453: 	ctx.r4.u64 = REX_LOAD_U16(ctx.r30.u32 + 110);
42454: 	// addi r3,r31,224
42455: 	ctx.r3.s64 = ctx.r31.s64 + 224;
42456: 	// bl 0x82695018
42457: 	ctx.lr = 0x82699A48;
42458: 	sub_82695018(ctx, base);
42459: 	// cmpwi cr6,r3,0
42460: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
42461: 	// blt cr6,0x82699c08
42462: 	if (ctx.cr6.lt) goto loc_82699C08;
42463: 	// lhz r11,110(r30)
42464: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 110);
42465: 	// lwz r9,84(r31)
42466: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
42467: 	// lwz r8,80(r1)
42468: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
42469: 	// slw r10,r22,r11
42470: 	ctx.r10.u64 = ctx.r11.u8 & 0x20 ? 0 : (ctx.r22.u32 << (ctx.r11.u8 & 0x3F));
42471: 	// slw r7,r9,r11
42472: 	ctx.r7.u64 = ctx.r11.u8 & 0x20 ? 0 : (ctx.r9.u32 << (ctx.r11.u8 & 0x3F));
42473: 	// or r11,r7,r8
42474: 	ctx.r11.u64 = ctx.r7.u64 | ctx.r8.u64;
42475: 	// and r6,r10,r11
42476: 	ctx.r6.u64 = ctx.r10.u64 & ctx.r11.u64;
42477: 	// stw r11,80(r1)
42478: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
42479: 	// cmpwi cr6,r6,0
42480: 	ctx.cr6.compare<int32_t>(ctx.r6.s32, 0, ctx.xer);
42481: 	// beq cr6,0x82699a84
42482: 	if (ctx.cr6.eq) goto loc_82699A84;
42483: 	// addi r10,r10,-1
42484: 	ctx.r10.s64 = ctx.r10.s64 + -1;
42485: 	// orc r11,r11,r10
42486: 	ctx.r11.u64 = ctx.r11.u64 | ~ctx.r10.u64;
42487: 	// stw r11,80(r1)
42488: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
42489: loc_82699A84:
42490: 	// stw r11,0(r26)
42491: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r11.u32);
42492: loc_82699A88:
42493: 	// lhz r11,202(r30)
42494: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 202);
42495: 	// addi r10,r11,1
HIT 19: default\harmonyrecomp_recomp.42.cpp:55755 sub_8269F5D0 entry=55678 base=r31 // lwz r10,84(r31)
55735: 	ctx.r26.u64 = ctx.r26.u64 - ctx.r11.u64;
55736: 	// li r10,1
55737: 	ctx.r10.s64 = 1;
55738: 	// srw r9,r25,r26
55739: 	ctx.r9.u64 = ctx.r26.u8 & 0x20 ? 0 : (ctx.r25.u32 >> (ctx.r26.u8 & 0x3F));
55740: 	// slw r10,r10,r26
55741: 	ctx.r10.u64 = ctx.r26.u8 & 0x20 ? 0 : (ctx.r10.u32 << (ctx.r26.u8 & 0x3F));
55742: 	// slw r8,r29,r11
55743: 	ctx.r8.u64 = ctx.r11.u8 & 0x20 ? 0 : (ctx.r29.u32 << (ctx.r11.u8 & 0x3F));
55744: 	// addi r7,r10,-1
55745: 	ctx.r7.s64 = ctx.r10.s64 + -1;
55746: 	// or r29,r8,r9
55747: 	ctx.r29.u64 = ctx.r8.u64 | ctx.r9.u64;
55748: 	// and r25,r7,r25
55749: 	ctx.r25.u64 = ctx.r7.u64 & ctx.r25.u64;
55750: 	// add r30,r11,r30
55751: 	ctx.r30.u64 = ctx.r11.u64 + ctx.r30.u64;
55752: loc_8269F654:
55753: 	// lis r11,-32161
55754: 	ctx.r11.s64 = -2107703296;
55755: 	// lwz r10,84(r31)
55756: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
55757: 	// addi r9,r11,16752
55758: 	ctx.r9.s64 = ctx.r11.s64 + 16752;
55759: 	// cmplw cr6,r10,r9
55760: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
55761: 	// bne cr6,0x8269f69c
55762: 	if (!ctx.cr6.eq) goto loc_8269F69C;
55763: 	// cmplwi cr6,r30,24
55764: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 24, ctx.xer);
55765: 	// bgt cr6,0x8269f6d8
55766: 	if (ctx.cr6.gt) goto loc_8269F6D8;
55767: loc_8269F670:
55768: 	// cmplwi cr6,r27,0
55769: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
55770: 	// beq cr6,0x8269f6d8
55771: 	if (ctx.cr6.eq) goto loc_8269F6D8;
55772: 	// lbz r11,0(r28)
55773: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r28.u32 + 0);
55774: 	// rlwinm r10,r29,8,0,23
55775: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 8) & 0xFFFFFF00;
55776: 	// addi r30,r30,8
55777: 	ctx.r30.s64 = ctx.r30.s64 + 8;
55778: 	// or r29,r10,r11
55779: 	ctx.r29.u64 = ctx.r10.u64 | ctx.r11.u64;
55780: 	// addi r28,r28,1
55781: 	ctx.r28.s64 = ctx.r28.s64 + 1;
55782: 	// addi r27,r27,-1
55783: 	ctx.r27.s64 = ctx.r27.s64 + -1;
55784: 	// cmplwi cr6,r30,24
55785: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 24, ctx.xer);
HIT 20: default\harmonyrecomp_recomp.42.cpp:55800 sub_8269F5D0 entry=55678 base=r31 // lwz r11,84(r31)
55780: 	// addi r28,r28,1
55781: 	ctx.r28.s64 = ctx.r28.s64 + 1;
55782: 	// addi r27,r27,-1
55783: 	ctx.r27.s64 = ctx.r27.s64 + -1;
55784: 	// cmplwi cr6,r30,24
55785: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 24, ctx.xer);
55786: 	// ble cr6,0x8269f670
55787: 	if (!ctx.cr6.gt) goto loc_8269F670;
55788: 	// b 0x8269f6d8
55789: 	goto loc_8269F6D8;
55790: loc_8269F69C:
55791: 	// cmplwi cr6,r30,24
55792: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 24, ctx.xer);
55793: 	// bgt cr6,0x8269f6d8
55794: 	if (ctx.cr6.gt) goto loc_8269F6D8;
55795: loc_8269F6A4:
55796: 	// cmplwi cr6,r27,0
55797: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
55798: 	// beq cr6,0x8269f6d8
55799: 	if (ctx.cr6.eq) goto loc_8269F6D8;
55800: 	// lwz r11,84(r31)
55801: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
55802: 	// lbz r3,0(r28)
55803: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r28.u32 + 0);
55804: 	// mtctr r11
55805: 	ctx.ctr.u64 = ctx.r11.u64;
55806: 	// bctrl 
55807: 	ctx.lr = 0x8269F6BC;
55808: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
55809: 	// addi r30,r30,8
55810: 	ctx.r30.s64 = ctx.r30.s64 + 8;
55811: 	// rlwimi r3,r29,8,0,23
55812: 	ctx.r3.u64 = (__builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 8) & 0xFFFFFF00) | (ctx.r3.u64 & 0xFFFFFFFF000000FF);
55813: 	// addi r28,r28,1
55814: 	ctx.r28.s64 = ctx.r28.s64 + 1;
55815: 	// mr r29,r3
55816: 	ctx.r29.u64 = ctx.r3.u64;
55817: 	// addi r27,r27,-1
55818: 	ctx.r27.s64 = ctx.r27.s64 + -1;
55819: 	// cmplwi cr6,r30,24
55820: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 24, ctx.xer);
55821: 	// ble cr6,0x8269f6a4
55822: 	if (!ctx.cr6.gt) goto loc_8269F6A4;
55823: loc_8269F6D8:
55824: 	// cmplwi cr6,r30,23
55825: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 23, ctx.xer);
55826: 	// bge cr6,0x8269f738
55827: 	if (!ctx.cr6.lt) goto loc_8269F738;
55828: 	// stw r29,36(r31)
55829: 	REX_STORE_U32(ctx.r31.u32 + 36, ctx.r29.u32);
55830: 	// li r5,23
HIT 21: default\harmonyrecomp_recomp.48.cpp:23495 sub_827331A8 entry=21356 base=r4 // lwz r3,84(r4)
23475: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r1.u32 + 236);
23476: 	// lwz r8,200(r1)
23477: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 200);
23478: 	// add r7,r9,r8
23479: 	ctx.r7.u64 = ctx.r9.u64 + ctx.r8.u64;
23480: 	// stw r7,236(r1)
23481: 	REX_STORE_U32(ctx.r1.u32 + 236, ctx.r7.u32);
23482: 	// b 0x82733cd0
23483: 	goto loc_82733CD0;
23484: loc_82734180:
23485: 	// lwz r6,420(r1)
23486: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23487: 	// lwz r5,72(r6)
23488: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r6.u32 + 72);
23489: 	// cmpwi cr6,r5,0
23490: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 0, ctx.xer);
23491: 	// beq cr6,0x827341ac
23492: 	if (ctx.cr6.eq) goto loc_827341AC;
23493: 	// lwz r4,420(r1)
23494: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23495: 	// lwz r3,84(r4)
23496: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23497: 	// stw r3,244(r1)
23498: 	REX_STORE_U32(ctx.r1.u32 + 244, ctx.r3.u32);
23499: 	// lwz r11,420(r1)
23500: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23501: 	// lwz r10,96(r11)
23502: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 96);
23503: 	// stw r10,288(r1)
23504: 	REX_STORE_U32(ctx.r1.u32 + 288, ctx.r10.u32);
23505: 	// b 0x827341fc
23506: 	goto loc_827341FC;
23507: loc_827341AC:
23508: 	// lwz r9,420(r1)
23509: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23510: 	// lwz r8,420(r1)
23511: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23512: 	// lwz r7,420(r1)
23513: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
23514: 	// lwz r6,36(r8)
23515: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r8.u32 + 36);
23516: 	// lwz r5,32(r7)
23517: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r7.u32 + 32);
23518: 	// mullw r4,r6,r5
23519: 	ctx.r4.s64 = int64_t(ctx.r6.s32) * int64_t(ctx.r5.s32);
23520: 	// lwz r3,56(r9)
23521: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r9.u32 + 56);
23522: 	// add r11,r3,r4
23523: 	ctx.r11.u64 = ctx.r3.u64 + ctx.r4.u64;
23524: 	// lwz r10,420(r1)
23525: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 420);
HIT 22: default\harmonyrecomp_recomp.52.cpp:20277 sub_82783298 entry=20257 base=r4 // lwz r3,84(r4)
20257: DEFINE_REX_FUNC(sub_82783298) {
20258: 	REX_FUNC_PROLOGUE();
20259: 	uint32_t ea{};
20260: 	// mflr r12
20261: 	ctx.r12.u64 = ctx.lr;
20262: 	// bl 0x827566b0
20263: 	ctx.lr = 0x827832A0;
20264: 	__savegprlr_26(ctx, base);
20265: 	// stwu r1,-144(r1)
20266: 	ea = -144 + ctx.r1.u32;
20267: 	REX_STORE_U32(ea, ctx.r1.u32);
20268: 	ctx.r1.u32 = ea;
20269: 	// mr r31,r3
20270: 	ctx.r31.u64 = ctx.r3.u64;
20271: 	// mr r30,r4
20272: 	ctx.r30.u64 = ctx.r4.u64;
20273: 	// cmpwi cr6,r5,0
20274: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 0, ctx.xer);
20275: 	// beq cr6,0x827834c4
20276: 	if (ctx.cr6.eq) goto loc_827834C4;
20277: 	// lwz r3,84(r4)
20278: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
20279: 	// cmplwi cr6,r3,0
20280: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
20281: 	// bne cr6,0x827832cc
20282: 	if (!ctx.cr6.eq) goto loc_827832CC;
20283: 	// lwz r3,88(r4)
20284: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
20285: 	// cmplwi cr6,r3,0
20286: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
20287: 	// beq cr6,0x827832d8
20288: 	if (ctx.cr6.eq) goto loc_827832D8;
20289: loc_827832CC:
20290: 	// mr r4,r30
20291: 	ctx.r4.u64 = ctx.r30.u64;
20292: 	// bl 0x82781688
20293: 	ctx.lr = 0x827832D4;
20294: 	sub_82781688(ctx, base);
20295: 	// b 0x827833b4
20296: 	goto loc_827833B4;
20297: loc_827832D8:
20298: 	// li r7,4
20299: 	ctx.r7.s64 = 4;
20300: 	// addi r8,r31,692
20301: 	ctx.r8.s64 = ctx.r31.s64 + 692;
20302: 	// addi r9,r30,308
20303: 	ctx.r9.s64 = ctx.r30.s64 + 308;
20304: 	// addi r10,r31,592
20305: 	ctx.r10.s64 = ctx.r31.s64 + 592;
20306: 	// addi r11,r30,192
20307: 	ctx.r11.s64 = ctx.r30.s64 + 192;
HIT 23: default\harmonyrecomp_recomp.52.cpp:36633 sub_8278A268 entry=36622 base=r4 // lwz r11,84(r4)
36622: DEFINE_REX_FUNC(sub_8278A268) {
36623: 	REX_FUNC_PROLOGUE();
36624: 	uint32_t ea{};
36625: 	// mflr r12
36626: 	ctx.r12.u64 = ctx.lr;
36627: 	// stw r12,-8(r1)
36628: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
36629: 	// stwu r1,-96(r1)
36630: 	ea = -96 + ctx.r1.u32;
36631: 	REX_STORE_U32(ea, ctx.r1.u32);
36632: 	ctx.r1.u32 = ea;
36633: 	// lwz r11,84(r4)
36634: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
36635: 	// b 0x8278a284
36636: 	goto loc_8278A284;
36637: loc_8278A27C:
36638: 	// mr r4,r11
36639: 	ctx.r4.u64 = ctx.r11.u64;
36640: 	// lwz r11,84(r11)
36641: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
36642: loc_8278A284:
36643: 	// cmplwi r11,0
36644: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
36645: 	// bne 0x8278a27c
36646: 	if (!ctx.cr0.eq) goto loc_8278A27C;
36647: loc_8278A28C:
36648: 	// lwz r11,396(r4)
36649: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 396);
36650: 	// oris r11,r11,1024
36651: 	ctx.r11.u64 = ctx.r11.u64 | 67108864;
36652: 	// stw r11,396(r4)
36653: 	REX_STORE_U32(ctx.r4.u32 + 396, ctx.r11.u32);
36654: 	// lwz r4,88(r4)
36655: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
36656: 	// cmplwi cr6,r4,0
36657: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
36658: 	// bne cr6,0x8278a28c
36659: 	if (!ctx.cr6.eq) goto loc_8278A28C;
36660: 	// lwz r11,188(r3)
36661: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 188);
36662: 	// addic. r11,r11,-1
36663: 	ctx.xer.ca = ctx.r11.u32 > 0;
HIT 24: default\harmonyrecomp_recomp.52.cpp:40560 sub_8278B8A0 entry=39862 base=r11 // lwz r11,84(r11)
40540: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
40541: 	// lwzx r11,r11,r19
40542: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r19.u32);
40543: 	// cmplwi cr6,r11,0
40544: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
40545: 	// beq cr6,0x8278c49c
40546: 	if (ctx.cr6.eq) goto loc_8278C49C;
40547: 	// lwz r11,84(r24)
40548: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r24.u32 + 84);
40549: 	// mr r30,r17
40550: 	ctx.r30.u64 = ctx.r17.u64;
40551: 	// mr r25,r17
40552: 	ctx.r25.u64 = ctx.r17.u64;
40553: 	// mr r31,r24
40554: 	ctx.r31.u64 = ctx.r24.u64;
40555: 	// b 0x8278bd98
40556: 	goto loc_8278BD98;
40557: loc_8278BD90:
40558: 	// mr r31,r11
40559: 	ctx.r31.u64 = ctx.r11.u64;
40560: 	// lwz r11,84(r11)
40561: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
40562: loc_8278BD98:
40563: 	// cmplwi r11,0
40564: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
40565: 	// bne 0x8278bd90
40566: 	if (!ctx.cr0.eq) goto loc_8278BD90;
40567: 	// addi r11,r1,192
40568: 	ctx.r11.s64 = ctx.r1.s64 + 192;
40569: 	// addi r26,r11,-4
40570: 	ctx.r26.s64 = ctx.r11.s64 + -4;
40571: loc_8278BDA8:
40572: 	// stwu r31,4(r26)
40573: 	ea = 4 + ctx.r26.u32;
40574: 	REX_STORE_U32(ea, ctx.r31.u32);
40575: 	ctx.r26.u32 = ea;
40576: 	// mr r3,r31
40577: 	ctx.r3.u64 = ctx.r31.u64;
40578: 	// addi r25,r25,1
40579: 	ctx.r25.s64 = ctx.r25.s64 + 1;
40580: 	// lwz r11,0(r31)
40581: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
40582: 	// lwz r11,4(r11)
40583: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
40584: 	// mtctr r11
40585: 	ctx.ctr.u64 = ctx.r11.u64;
40586: 	// bctrl 
40587: 	ctx.lr = 0x8278BDC4;
40588: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
40589: 	// lbz r11,1(r27)
40590: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r27.u32 + 1);
HIT 25: default\harmonyrecomp_recomp.52.cpp:41000 sub_8278B8A0 entry=39862 base=r11 // lwz r11,84(r11)
40980: 	goto loc_8278C0C0;
40981: loc_8278C078:
40982: 	// lwz r11,396(r30)
40983: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 396);
40984: 	// rlwinm. r11,r11,0,4,4
40985: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x8000000;
40986: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
40987: 	// bne 0x8278c0c0
40988: 	if (!ctx.cr0.eq) goto loc_8278C0C0;
40989: 	// cmplwi cr6,r18,6
40990: 	ctx.cr6.compare<uint32_t>(ctx.r18.u32, 6, ctx.xer);
40991: 	// bne cr6,0x8278c49c
40992: 	if (!ctx.cr6.eq) goto loc_8278C49C;
40993: 	// lwz r11,84(r30)
40994: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 84);
40995: 	// b 0x8278c09c
40996: 	goto loc_8278C09C;
40997: loc_8278C094:
40998: 	// mr r30,r11
40999: 	ctx.r30.u64 = ctx.r11.u64;
41000: 	// lwz r11,84(r11)
41001: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
41002: loc_8278C09C:
41003: 	// cmplwi r11,0
41004: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41005: 	// bne 0x8278c094
41006: 	if (!ctx.cr0.eq) goto loc_8278C094;
41007: 	// b 0x8278c0b4
41008: 	goto loc_8278C0B4;
41009: loc_8278C0A8:
41010: 	// lwz r30,88(r30)
41011: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
41012: 	// cmplwi cr6,r30,0
41013: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
41014: 	// beq cr6,0x8278c49c
41015: 	if (ctx.cr6.eq) goto loc_8278C49C;
41016: loc_8278C0B4:
41017: 	// lwz r11,396(r30)
41018: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 396);
41019: 	// rlwinm. r11,r11,0,4,4
41020: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x8000000;
41021: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
41022: 	// beq 0x8278c0a8
41023: 	if (ctx.cr0.eq) goto loc_8278C0A8;
41024: loc_8278C0C0:
41025: 	// li r11,4
41026: 	ctx.r11.s64 = 4;
41027: 	// addi r10,r1,176
41028: 	ctx.r10.s64 = ctx.r1.s64 + 176;
41029: 	// addi r4,r30,280
41030: 	ctx.r4.s64 = ctx.r30.s64 + 280;
HIT 26: default\harmonyrecomp_recomp.52.cpp:42482 sub_8278CA78 entry=42429 base=r31 // lwz r11,84(r31)
42462: 	ctx.r11.u64 = ctx.r11.u64 | 4119;
42463: 	// cmpw cr6,r3,r11
42464: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, ctx.r11.s32, ctx.xer);
42465: 	// bne cr6,0x8278caf8
42466: 	if (!ctx.cr6.eq) goto loc_8278CAF8;
42467: 	// lis r3,-32761
42468: 	ctx.r3.s64 = -2147024896;
42469: 	// ori r3,r3,1617
42470: 	ctx.r3.u64 = ctx.r3.u64 | 1617;
42471: 	// b 0x8278caf8
42472: 	goto loc_8278CAF8;
42473: loc_8278CAC4:
42474: 	// lwz r11,404(r30)
42475: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 404);
42476: 	// mr r4,r31
42477: 	ctx.r4.u64 = ctx.r31.u64;
42478: 	// addi r11,r11,1
42479: 	ctx.r11.s64 = ctx.r11.s64 + 1;
42480: 	// stw r11,404(r30)
42481: 	REX_STORE_U32(ctx.r30.u32 + 404, ctx.r11.u32);
42482: 	// lwz r11,84(r31)
42483: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
42484: 	// b 0x8278cae4
42485: 	goto loc_8278CAE4;
42486: loc_8278CADC:
42487: 	// mr r4,r11
42488: 	ctx.r4.u64 = ctx.r11.u64;
42489: 	// lwz r11,84(r11)
42490: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
42491: loc_8278CAE4:
42492: 	// cmpwi cr6,r11,0
42493: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
42494: 	// bne cr6,0x8278cadc
42495: 	if (!ctx.cr6.eq) goto loc_8278CADC;
42496: 	// mr r3,r30
42497: 	ctx.r3.u64 = ctx.r30.u64;
42498: 	// bl 0x8278c848
42499: 	ctx.lr = 0x8278CAF4;
42500: 	sub_8278C848(ctx, base);
42501: 	// li r3,0
42502: 	ctx.r3.s64 = 0;
42503: loc_8278CAF8:
42504: 	// addi r1,r1,112
42505: 	ctx.r1.s64 = ctx.r1.s64 + 112;
42506: 	// lwz r12,-8(r1)
42507: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
42508: 	// mtlr r12
42509: 	ctx.lr = ctx.r12.u64;
42510: 	// ld r30,-24(r1)
42511: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
42512: 	// ld r31,-16(r1)
HIT 27: default\harmonyrecomp_recomp.52.cpp:51987 sub_827909B0 entry=51933 base=r31 // lwz r10,84(r31)
51967: 	ctx.r5.s64 = 36;
51968: 	// bl 0x827567d0
51969: 	ctx.lr = 0x827909EC;
51970: 	rexcrt_memcpy(ctx, base);
51971: 	// rlwinm. r11,r29,0,12,12
51972: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 0) & 0x80000;
51973: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
51974: 	// bne 0x82790a00
51975: 	if (!ctx.cr0.eq) goto loc_82790A00;
51976: 	// rlwinm. r11,r29,0,13,13
51977: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 0) & 0x40000;
51978: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
51979: 	// li r9,0
51980: 	ctx.r9.s64 = 0;
51981: 	// beq 0x82790a04
51982: 	if (ctx.cr0.eq) goto loc_82790A04;
51983: loc_82790A00:
51984: 	// li r9,1
51985: 	ctx.r9.s64 = 1;
51986: loc_82790A04:
51987: 	// lwz r10,84(r31)
51988: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
51989: 	// mr r11,r31
51990: 	ctx.r11.u64 = ctx.r31.u64;
51991: 	// b 0x82790a18
51992: 	goto loc_82790A18;
51993: loc_82790A10:
51994: 	// mr r11,r10
51995: 	ctx.r11.u64 = ctx.r10.u64;
51996: 	// lwz r10,84(r10)
51997: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 84);
51998: loc_82790A18:
51999: 	// cmpwi cr6,r10,0
52000: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
52001: 	// bne cr6,0x82790a10
52002: 	if (!ctx.cr6.eq) goto loc_82790A10;
52003: loc_82790A20:
52004: 	// lwz r8,0(r30)
52005: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
52006: 	// addi r10,r11,376
52007: 	ctx.r10.s64 = ctx.r11.s64 + 376;
52008: 	// stw r8,376(r11)
52009: 	REX_STORE_U32(ctx.r11.u32 + 376, ctx.r8.u32);
52010: 	// lwz r10,4(r30)
52011: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
52012: 	// stw r10,380(r11)
52013: 	REX_STORE_U32(ctx.r11.u32 + 380, ctx.r10.u32);
52014: 	// lwz r10,8(r30)
52015: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
52016: 	// stw r10,384(r11)
52017: 	REX_STORE_U32(ctx.r11.u32 + 384, ctx.r10.u32);
HIT 28: default\harmonyrecomp_recomp.53.cpp:23035 sub_827A2B68 entry=23002 base=r4 // lwz r10,84(r4)
23015: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
23016: 	// beq 0x827a2b8c
23017: 	if (ctx.cr0.eq) goto loc_827A2B8C;
23018: 	// li r11,1
23019: 	ctx.r11.s64 = 1;
23020: 	// li r9,0
23021: 	ctx.r9.s64 = 0;
23022: 	// b 0x827a2b94
23023: 	goto loc_827A2B94;
23024: loc_827A2B8C:
23025: 	// li r11,0
23026: 	ctx.r11.s64 = 0;
23027: 	// li r9,1
23028: 	ctx.r9.s64 = 1;
23029: loc_827A2B94:
23030: 	// rlwinm. r7,r8,0,15,15
23031: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 0) & 0x10000;
23032: 	ctx.cr0.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
23033: 	// beq 0x827a2bb4
23034: 	if (ctx.cr0.eq) goto loc_827A2BB4;
23035: 	// lwz r10,84(r4)
23036: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23037: 	// lwz r7,4(r3)
23038: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23039: 	// cmplw cr6,r10,r7
23040: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r7.u32, ctx.xer);
23041: 	// mr r10,r11
23042: 	ctx.r10.u64 = ctx.r11.u64;
23043: 	// beq cr6,0x827a2bb4
23044: 	if (ctx.cr6.eq) goto loc_827A2BB4;
23045: 	// mr r10,r9
23046: 	ctx.r10.u64 = ctx.r9.u64;
23047: loc_827A2BB4:
23048: 	// rlwinm. r7,r8,0,14,14
23049: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 0) & 0x20000;
23050: 	ctx.cr0.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
23051: 	// beq 0x827a2bd4
23052: 	if (ctx.cr0.eq) goto loc_827A2BD4;
23053: 	// lwz r10,84(r4)
23054: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23055: 	// lwz r7,4(r3)
23056: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23057: 	// cmplw cr6,r10,r7
23058: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r7.u32, ctx.xer);
23059: 	// mr r10,r11
23060: 	ctx.r10.u64 = ctx.r11.u64;
23061: 	// bne cr6,0x827a2bd4
23062: 	if (!ctx.cr6.eq) goto loc_827A2BD4;
23063: 	// mr r10,r9
23064: 	ctx.r10.u64 = ctx.r9.u64;
23065: loc_827A2BD4:
HIT 29: default\harmonyrecomp_recomp.53.cpp:23053 sub_827A2B68 entry=23002 base=r4 // lwz r10,84(r4)
23033: 	// beq 0x827a2bb4
23034: 	if (ctx.cr0.eq) goto loc_827A2BB4;
23035: 	// lwz r10,84(r4)
23036: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23037: 	// lwz r7,4(r3)
23038: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23039: 	// cmplw cr6,r10,r7
23040: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r7.u32, ctx.xer);
23041: 	// mr r10,r11
23042: 	ctx.r10.u64 = ctx.r11.u64;
23043: 	// beq cr6,0x827a2bb4
23044: 	if (ctx.cr6.eq) goto loc_827A2BB4;
23045: 	// mr r10,r9
23046: 	ctx.r10.u64 = ctx.r9.u64;
23047: loc_827A2BB4:
23048: 	// rlwinm. r7,r8,0,14,14
23049: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 0) & 0x20000;
23050: 	ctx.cr0.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
23051: 	// beq 0x827a2bd4
23052: 	if (ctx.cr0.eq) goto loc_827A2BD4;
23053: 	// lwz r10,84(r4)
23054: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23055: 	// lwz r7,4(r3)
23056: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23057: 	// cmplw cr6,r10,r7
23058: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r7.u32, ctx.xer);
23059: 	// mr r10,r11
23060: 	ctx.r10.u64 = ctx.r11.u64;
23061: 	// bne cr6,0x827a2bd4
23062: 	if (!ctx.cr6.eq) goto loc_827A2BD4;
23063: 	// mr r10,r9
23064: 	ctx.r10.u64 = ctx.r9.u64;
23065: loc_827A2BD4:
23066: 	// rlwinm. r7,r8,0,13,13
23067: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 0) & 0x40000;
23068: 	ctx.cr0.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
23069: 	// beq 0x827a2bf4
23070: 	if (ctx.cr0.eq) goto loc_827A2BF4;
23071: 	// lwz r10,84(r4)
23072: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23073: 	// lwz r7,4(r3)
23074: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23075: 	// and. r10,r10,r7
23076: 	ctx.r10.u64 = ctx.r10.u64 & ctx.r7.u64;
23077: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
23078: 	// mr r10,r11
23079: 	ctx.r10.u64 = ctx.r11.u64;
23080: 	// bne 0x827a2bf4
23081: 	if (!ctx.cr0.eq) goto loc_827A2BF4;
23082: 	// mr r10,r9
23083: 	ctx.r10.u64 = ctx.r9.u64;
HIT 30: default\harmonyrecomp_recomp.53.cpp:23071 sub_827A2B68 entry=23002 base=r4 // lwz r10,84(r4)
23051: 	// beq 0x827a2bd4
23052: 	if (ctx.cr0.eq) goto loc_827A2BD4;
23053: 	// lwz r10,84(r4)
23054: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23055: 	// lwz r7,4(r3)
23056: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23057: 	// cmplw cr6,r10,r7
23058: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r7.u32, ctx.xer);
23059: 	// mr r10,r11
23060: 	ctx.r10.u64 = ctx.r11.u64;
23061: 	// bne cr6,0x827a2bd4
23062: 	if (!ctx.cr6.eq) goto loc_827A2BD4;
23063: 	// mr r10,r9
23064: 	ctx.r10.u64 = ctx.r9.u64;
23065: loc_827A2BD4:
23066: 	// rlwinm. r7,r8,0,13,13
23067: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 0) & 0x40000;
23068: 	ctx.cr0.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
23069: 	// beq 0x827a2bf4
23070: 	if (ctx.cr0.eq) goto loc_827A2BF4;
23071: 	// lwz r10,84(r4)
23072: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23073: 	// lwz r7,4(r3)
23074: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23075: 	// and. r10,r10,r7
23076: 	ctx.r10.u64 = ctx.r10.u64 & ctx.r7.u64;
23077: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
23078: 	// mr r10,r11
23079: 	ctx.r10.u64 = ctx.r11.u64;
23080: 	// bne 0x827a2bf4
23081: 	if (!ctx.cr0.eq) goto loc_827A2BF4;
23082: 	// mr r10,r9
23083: 	ctx.r10.u64 = ctx.r9.u64;
23084: loc_827A2BF4:
23085: 	// rlwinm. r7,r8,0,12,12
23086: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 0) & 0x80000;
23087: 	ctx.cr0.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
23088: 	// beq 0x827a2c14
23089: 	if (ctx.cr0.eq) goto loc_827A2C14;
23090: 	// lwz r10,84(r4)
23091: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23092: 	// lwz r7,4(r3)
23093: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23094: 	// or. r10,r10,r7
23095: 	ctx.r10.u64 = ctx.r10.u64 | ctx.r7.u64;
23096: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
23097: 	// mr r10,r11
23098: 	ctx.r10.u64 = ctx.r11.u64;
23099: 	// bne 0x827a2c14
23100: 	if (!ctx.cr0.eq) goto loc_827A2C14;
23101: 	// mr r10,r9
HIT 31: default\harmonyrecomp_recomp.53.cpp:23090 sub_827A2B68 entry=23002 base=r4 // lwz r10,84(r4)
23070: 	if (ctx.cr0.eq) goto loc_827A2BF4;
23071: 	// lwz r10,84(r4)
23072: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23073: 	// lwz r7,4(r3)
23074: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23075: 	// and. r10,r10,r7
23076: 	ctx.r10.u64 = ctx.r10.u64 & ctx.r7.u64;
23077: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
23078: 	// mr r10,r11
23079: 	ctx.r10.u64 = ctx.r11.u64;
23080: 	// bne 0x827a2bf4
23081: 	if (!ctx.cr0.eq) goto loc_827A2BF4;
23082: 	// mr r10,r9
23083: 	ctx.r10.u64 = ctx.r9.u64;
23084: loc_827A2BF4:
23085: 	// rlwinm. r7,r8,0,12,12
23086: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 0) & 0x80000;
23087: 	ctx.cr0.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
23088: 	// beq 0x827a2c14
23089: 	if (ctx.cr0.eq) goto loc_827A2C14;
23090: 	// lwz r10,84(r4)
23091: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23092: 	// lwz r7,4(r3)
23093: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23094: 	// or. r10,r10,r7
23095: 	ctx.r10.u64 = ctx.r10.u64 | ctx.r7.u64;
23096: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
23097: 	// mr r10,r11
23098: 	ctx.r10.u64 = ctx.r11.u64;
23099: 	// bne 0x827a2c14
23100: 	if (!ctx.cr0.eq) goto loc_827A2C14;
23101: 	// mr r10,r9
23102: 	ctx.r10.u64 = ctx.r9.u64;
23103: loc_827A2C14:
23104: 	// rlwinm. r7,r8,0,11,11
23105: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 0) & 0x100000;
23106: 	ctx.cr0.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
23107: 	// beq 0x827a2c38
23108: 	if (ctx.cr0.eq) goto loc_827A2C38;
23109: 	// lwz r10,4(r3)
23110: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23111: 	// lwz r7,84(r4)
23112: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23113: 	// and r7,r7,r10
23114: 	ctx.r7.u64 = ctx.r7.u64 & ctx.r10.u64;
23115: 	// cmplw cr6,r7,r10
23116: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r10.u32, ctx.xer);
23117: 	// mr r10,r11
23118: 	ctx.r10.u64 = ctx.r11.u64;
23119: 	// beq cr6,0x827a2c38
23120: 	if (ctx.cr6.eq) goto loc_827A2C38;
HIT 32: default\harmonyrecomp_recomp.53.cpp:23111 sub_827A2B68 entry=23002 base=r4 // lwz r7,84(r4)
23091: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23092: 	// lwz r7,4(r3)
23093: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23094: 	// or. r10,r10,r7
23095: 	ctx.r10.u64 = ctx.r10.u64 | ctx.r7.u64;
23096: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
23097: 	// mr r10,r11
23098: 	ctx.r10.u64 = ctx.r11.u64;
23099: 	// bne 0x827a2c14
23100: 	if (!ctx.cr0.eq) goto loc_827A2C14;
23101: 	// mr r10,r9
23102: 	ctx.r10.u64 = ctx.r9.u64;
23103: loc_827A2C14:
23104: 	// rlwinm. r7,r8,0,11,11
23105: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r8.u32 | (ctx.r8.u64 << 32), 0) & 0x100000;
23106: 	ctx.cr0.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
23107: 	// beq 0x827a2c38
23108: 	if (ctx.cr0.eq) goto loc_827A2C38;
23109: 	// lwz r10,4(r3)
23110: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
23111: 	// lwz r7,84(r4)
23112: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r4.u32 + 84);
23113: 	// and r7,r7,r10
23114: 	ctx.r7.u64 = ctx.r7.u64 & ctx.r10.u64;
23115: 	// cmplw cr6,r7,r10
23116: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r10.u32, ctx.xer);
23117: 	// mr r10,r11
23118: 	ctx.r10.u64 = ctx.r11.u64;
23119: 	// beq cr6,0x827a2c38
23120: 	if (ctx.cr6.eq) goto loc_827A2C38;
23121: 	// mr r10,r9
23122: 	ctx.r10.u64 = ctx.r9.u64;
23123: loc_827A2C38:
23124: 	// lwz r6,12(r3)
23125: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r3.u32 + 12);
23126: 	// cmplwi cr6,r6,0
23127: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 0, ctx.xer);
23128: 	// beq cr6,0x827a2ca4
23129: 	if (ctx.cr6.eq) goto loc_827A2CA4;
23130: 	// clrlwi. r11,r8,31
23131: 	ctx.r11.u64 = ctx.r8.u32 & 0x1;
23132: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
23133: 	// beq 0x827a2c58
23134: 	if (ctx.cr0.eq) goto loc_827A2C58;
23135: 	// mr r7,r10
23136: 	ctx.r7.u64 = ctx.r10.u64;
23137: 	// li r5,0
23138: 	ctx.r5.s64 = 0;
23139: 	// b 0x827a2c60
23140: 	goto loc_827A2C60;
23141: loc_827A2C58:
HIT 33: default\harmonyrecomp_recomp.53.cpp:74533 sub_827B8048 entry=74396 base=r31 // lwz r3,84(r31)
74513: 	ctx.r31.u64 = ctx.r3.u64;
74514: 	// cmpwi cr6,r28,3
74515: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, 3, ctx.xer);
74516: 	// bne cr6,0x827b8144
74517: 	if (!ctx.cr6.eq) goto loc_827B8144;
74518: 	// mr r8,r30
74519: 	ctx.r8.u64 = ctx.r30.u64;
74520: 	// mr r7,r29
74521: 	ctx.r7.u64 = ctx.r29.u64;
74522: 	// mr r6,r25
74523: 	ctx.r6.u64 = ctx.r25.u64;
74524: 	// mr r5,r24
74525: 	ctx.r5.u64 = ctx.r24.u64;
74526: 	// li r4,4
74527: 	ctx.r4.s64 = 4;
74528: 	// bl 0x827b7f78
74529: 	ctx.lr = 0x827B8134;
74530: 	sub_827B7F78(ctx, base);
74531: 	// mr r4,r24
74532: 	ctx.r4.u64 = ctx.r24.u64;
74533: 	// lwz r3,84(r31)
74534: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
74535: 	// bl 0x827b6b20
74536: 	ctx.lr = 0x827B8140;
74537: 	sub_827B6B20(ctx, base);
74538: 	// b 0x827b81d8
74539: 	goto loc_827B81D8;
74540: loc_827B8144:
74541: 	// rlwinm. r11,r30,0,24,24
74542: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r30.u32 | (ctx.r30.u64 << 32), 0) & 0x80;
74543: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
74544: 	// addi r26,r31,96
74545: 	ctx.r26.s64 = ctx.r31.s64 + 96;
74546: 	// beq 0x827b8194
74547: 	if (ctx.cr0.eq) goto loc_827B8194;
74548: 	// rlwinm r27,r29,3,0,28
74549: 	ctx.r27.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 3) & 0xFFFFFFF8;
74550: 	// addi r28,r31,84
74551: 	ctx.r28.s64 = ctx.r31.s64 + 84;
74552: 	// mr r5,r27
74553: 	ctx.r5.u64 = ctx.r27.u64;
74554: 	// mr r4,r25
74555: 	ctx.r4.u64 = ctx.r25.u64;
74556: 	// mr r3,r28
74557: 	ctx.r3.u64 = ctx.r28.u64;
74558: 	// bl 0x827567d0
74559: 	ctx.lr = 0x827B8168;
74560: 	rexcrt_memcpy(ctx, base);
74561: 	// rlwinm. r11,r30,0,6,6
74562: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r30.u32 | (ctx.r30.u64 << 32), 0) & 0x2000000;
74563: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
HIT 34: dll_fcaltair\harmonyrecomp_recomp.0.cpp:9713 sub_88993BD8 entry=9575 base=r4 // lfs f0,84(r4)
9693: 	// stw r10,64(r3)
9694: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
9695: 	// lwz r10,68(r4)
9696: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
9697: 	// stw r10,68(r3)
9698: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
9699: 	// lwz r10,72(r4)
9700: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
9701: 	// stw r10,72(r3)
9702: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
9703: 	// lwz r10,76(r4)
9704: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
9705: 	// stw r10,76(r3)
9706: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
9707: 	// lfs f0,80(r4)
9708: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
9709: 	ctx.f0.f64 = double(temp.f32);
9710: 	// stfs f0,80(r3)
9711: 	temp.f32 = float(ctx.f0.f64);
9712: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
9713: 	// lfs f0,84(r4)
9714: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
9715: 	ctx.f0.f64 = double(temp.f32);
9716: 	// stfs f0,84(r3)
9717: 	temp.f32 = float(ctx.f0.f64);
9718: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
9719: 	// lwz r10,88(r4)
9720: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
9721: 	// stw r10,88(r3)
9722: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
9723: 	// lhz r10,92(r4)
9724: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
9725: 	// sth r10,92(r3)
9726: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
9727: 	// lhz r10,94(r4)
9728: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
9729: 	// sth r10,94(r3)
9730: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
9731: 	// lfs f0,96(r4)
9732: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
9733: 	ctx.f0.f64 = double(temp.f32);
9734: 	// stfs f0,96(r3)
9735: 	temp.f32 = float(ctx.f0.f64);
9736: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
9737: 	// lbz r10,100(r4)
9738: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
9739: 	// stb r10,100(r3)
9740: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
9741: 	// lbz r10,101(r4)
9742: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
9743: 	// stb r10,101(r3)
HIT 35: dll_fcaltair\harmonyrecomp_recomp.0.cpp:9982 sub_88993DB8 entry=9843 base=r30 // lfs f0,84(r30)
9962: 	// stw r11,64(r31)
9963: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
9964: 	// lwz r11,68(r30)
9965: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
9966: 	// stw r11,68(r31)
9967: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
9968: 	// lwz r11,72(r30)
9969: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
9970: 	// stw r11,72(r31)
9971: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
9972: 	// lwz r11,76(r30)
9973: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
9974: 	// stw r11,76(r31)
9975: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
9976: 	// lfs f0,80(r30)
9977: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
9978: 	ctx.f0.f64 = double(temp.f32);
9979: 	// stfs f0,80(r31)
9980: 	temp.f32 = float(ctx.f0.f64);
9981: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
9982: 	// lfs f0,84(r30)
9983: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
9984: 	ctx.f0.f64 = double(temp.f32);
9985: 	// stfs f0,84(r31)
9986: 	temp.f32 = float(ctx.f0.f64);
9987: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
9988: 	// lwz r11,88(r30)
9989: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
9990: 	// stw r11,88(r31)
9991: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
9992: 	// lhz r11,92(r30)
9993: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
9994: 	// sth r11,92(r31)
9995: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
9996: 	// lhz r11,94(r30)
9997: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
9998: 	// sth r11,94(r31)
9999: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
10000: 	// lfs f0,96(r30)
10001: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
10002: 	ctx.f0.f64 = double(temp.f32);
10003: 	// stfs f0,96(r31)
10004: 	temp.f32 = float(ctx.f0.f64);
10005: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
10006: 	// lbz r11,100(r30)
10007: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
10008: 	// stb r11,100(r31)
10009: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
10010: 	// lbz r11,101(r30)
10011: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
10012: 	// stb r11,101(r31)
HIT 36: dll_fcaxe\harmonyrecomp_recomp.0.cpp:12405 sub_88094D80 entry=12267 base=r4 // lfs f0,84(r4)
12385: 	// stw r10,64(r3)
12386: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
12387: 	// lwz r10,68(r4)
12388: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
12389: 	// stw r10,68(r3)
12390: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
12391: 	// lwz r10,72(r4)
12392: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
12393: 	// stw r10,72(r3)
12394: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
12395: 	// lwz r10,76(r4)
12396: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
12397: 	// stw r10,76(r3)
12398: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
12399: 	// lfs f0,80(r4)
12400: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
12401: 	ctx.f0.f64 = double(temp.f32);
12402: 	// stfs f0,80(r3)
12403: 	temp.f32 = float(ctx.f0.f64);
12404: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
12405: 	// lfs f0,84(r4)
12406: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
12407: 	ctx.f0.f64 = double(temp.f32);
12408: 	// stfs f0,84(r3)
12409: 	temp.f32 = float(ctx.f0.f64);
12410: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
12411: 	// lwz r10,88(r4)
12412: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
12413: 	// stw r10,88(r3)
12414: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
12415: 	// lhz r10,92(r4)
12416: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
12417: 	// sth r10,92(r3)
12418: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
12419: 	// lhz r10,94(r4)
12420: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
12421: 	// sth r10,94(r3)
12422: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
12423: 	// lfs f0,96(r4)
12424: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
12425: 	ctx.f0.f64 = double(temp.f32);
12426: 	// stfs f0,96(r3)
12427: 	temp.f32 = float(ctx.f0.f64);
12428: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
12429: 	// lbz r10,100(r4)
12430: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
12431: 	// stb r10,100(r3)
12432: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
12433: 	// lbz r10,101(r4)
12434: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
12435: 	// stb r10,101(r3)
HIT 37: dll_fcaxe\harmonyrecomp_recomp.0.cpp:12674 sub_88094F60 entry=12535 base=r30 // lfs f0,84(r30)
12654: 	// stw r11,64(r31)
12655: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
12656: 	// lwz r11,68(r30)
12657: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
12658: 	// stw r11,68(r31)
12659: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
12660: 	// lwz r11,72(r30)
12661: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
12662: 	// stw r11,72(r31)
12663: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
12664: 	// lwz r11,76(r30)
12665: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
12666: 	// stw r11,76(r31)
12667: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
12668: 	// lfs f0,80(r30)
12669: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
12670: 	ctx.f0.f64 = double(temp.f32);
12671: 	// stfs f0,80(r31)
12672: 	temp.f32 = float(ctx.f0.f64);
12673: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
12674: 	// lfs f0,84(r30)
12675: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
12676: 	ctx.f0.f64 = double(temp.f32);
12677: 	// stfs f0,84(r31)
12678: 	temp.f32 = float(ctx.f0.f64);
12679: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
12680: 	// lwz r11,88(r30)
12681: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
12682: 	// stw r11,88(r31)
12683: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
12684: 	// lhz r11,92(r30)
12685: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
12686: 	// sth r11,92(r31)
12687: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
12688: 	// lhz r11,94(r30)
12689: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
12690: 	// sth r11,94(r31)
12691: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
12692: 	// lfs f0,96(r30)
12693: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
12694: 	ctx.f0.f64 = double(temp.f32);
12695: 	// stfs f0,96(r31)
12696: 	temp.f32 = float(ctx.f0.f64);
12697: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
12698: 	// lbz r11,100(r30)
12699: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
12700: 	// stb r11,100(r31)
12701: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
12702: 	// lbz r11,101(r30)
12703: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
12704: 	// stb r11,101(r31)
HIT 38: dll_fcbat\harmonyrecomp_recomp.0.cpp:10730 sub_88314218 entry=10592 base=r4 // lfs f0,84(r4)
10710: 	// stw r10,64(r3)
10711: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
10712: 	// lwz r10,68(r4)
10713: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
10714: 	// stw r10,68(r3)
10715: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
10716: 	// lwz r10,72(r4)
10717: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
10718: 	// stw r10,72(r3)
10719: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
10720: 	// lwz r10,76(r4)
10721: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
10722: 	// stw r10,76(r3)
10723: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
10724: 	// lfs f0,80(r4)
10725: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
10726: 	ctx.f0.f64 = double(temp.f32);
10727: 	// stfs f0,80(r3)
10728: 	temp.f32 = float(ctx.f0.f64);
10729: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
10730: 	// lfs f0,84(r4)
10731: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
10732: 	ctx.f0.f64 = double(temp.f32);
10733: 	// stfs f0,84(r3)
10734: 	temp.f32 = float(ctx.f0.f64);
10735: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
10736: 	// lwz r10,88(r4)
10737: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
10738: 	// stw r10,88(r3)
10739: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
10740: 	// lhz r10,92(r4)
10741: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
10742: 	// sth r10,92(r3)
10743: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
10744: 	// lhz r10,94(r4)
10745: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
10746: 	// sth r10,94(r3)
10747: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
10748: 	// lfs f0,96(r4)
10749: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
10750: 	ctx.f0.f64 = double(temp.f32);
10751: 	// stfs f0,96(r3)
10752: 	temp.f32 = float(ctx.f0.f64);
10753: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
10754: 	// lbz r10,100(r4)
10755: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
10756: 	// stb r10,100(r3)
10757: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
10758: 	// lbz r10,101(r4)
10759: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
10760: 	// stb r10,101(r3)
HIT 39: dll_fcbat\harmonyrecomp_recomp.0.cpp:10999 sub_883143F8 entry=10860 base=r30 // lfs f0,84(r30)
10979: 	// stw r11,64(r31)
10980: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
10981: 	// lwz r11,68(r30)
10982: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
10983: 	// stw r11,68(r31)
10984: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
10985: 	// lwz r11,72(r30)
10986: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
10987: 	// stw r11,72(r31)
10988: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
10989: 	// lwz r11,76(r30)
10990: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
10991: 	// stw r11,76(r31)
10992: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
10993: 	// lfs f0,80(r30)
10994: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
10995: 	ctx.f0.f64 = double(temp.f32);
10996: 	// stfs f0,80(r31)
10997: 	temp.f32 = float(ctx.f0.f64);
10998: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
10999: 	// lfs f0,84(r30)
11000: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
11001: 	ctx.f0.f64 = double(temp.f32);
11002: 	// stfs f0,84(r31)
11003: 	temp.f32 = float(ctx.f0.f64);
11004: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
11005: 	// lwz r11,88(r30)
11006: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
11007: 	// stw r11,88(r31)
11008: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
11009: 	// lhz r11,92(r30)
11010: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
11011: 	// sth r11,92(r31)
11012: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
11013: 	// lhz r11,94(r30)
11014: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
11015: 	// sth r11,94(r31)
11016: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
11017: 	// lfs f0,96(r30)
11018: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
11019: 	ctx.f0.f64 = double(temp.f32);
11020: 	// stfs f0,96(r31)
11021: 	temp.f32 = float(ctx.f0.f64);
11022: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
11023: 	// lbz r11,100(r30)
11024: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
11025: 	// stb r11,100(r31)
11026: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
11027: 	// lbz r11,101(r30)
11028: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
11029: 	// stb r11,101(r31)
HIT 40: dll_fcbigbat\harmonyrecomp_recomp.0.cpp:14865 sub_88A95D48 entry=14727 base=r4 // lfs f0,84(r4)
14845: 	// stw r10,64(r3)
14846: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
14847: 	// lwz r10,68(r4)
14848: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
14849: 	// stw r10,68(r3)
14850: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
14851: 	// lwz r10,72(r4)
14852: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
14853: 	// stw r10,72(r3)
14854: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
14855: 	// lwz r10,76(r4)
14856: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
14857: 	// stw r10,76(r3)
14858: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
14859: 	// lfs f0,80(r4)
14860: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
14861: 	ctx.f0.f64 = double(temp.f32);
14862: 	// stfs f0,80(r3)
14863: 	temp.f32 = float(ctx.f0.f64);
14864: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
14865: 	// lfs f0,84(r4)
14866: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
14867: 	ctx.f0.f64 = double(temp.f32);
14868: 	// stfs f0,84(r3)
14869: 	temp.f32 = float(ctx.f0.f64);
14870: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
14871: 	// lwz r10,88(r4)
14872: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
14873: 	// stw r10,88(r3)
14874: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
14875: 	// lhz r10,92(r4)
14876: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
14877: 	// sth r10,92(r3)
14878: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
14879: 	// lhz r10,94(r4)
14880: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
14881: 	// sth r10,94(r3)
14882: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
14883: 	// lfs f0,96(r4)
14884: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
14885: 	ctx.f0.f64 = double(temp.f32);
14886: 	// stfs f0,96(r3)
14887: 	temp.f32 = float(ctx.f0.f64);
14888: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
14889: 	// lbz r10,100(r4)
14890: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
14891: 	// stb r10,100(r3)
14892: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
14893: 	// lbz r10,101(r4)
14894: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
14895: 	// stb r10,101(r3)
HIT 41: dll_fcbigbat\harmonyrecomp_recomp.0.cpp:15134 sub_88A95F28 entry=14995 base=r30 // lfs f0,84(r30)
15114: 	// stw r11,64(r31)
15115: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
15116: 	// lwz r11,68(r30)
15117: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
15118: 	// stw r11,68(r31)
15119: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
15120: 	// lwz r11,72(r30)
15121: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
15122: 	// stw r11,72(r31)
15123: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
15124: 	// lwz r11,76(r30)
15125: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
15126: 	// stw r11,76(r31)
15127: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
15128: 	// lfs f0,80(r30)
15129: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
15130: 	ctx.f0.f64 = double(temp.f32);
15131: 	// stfs f0,80(r31)
15132: 	temp.f32 = float(ctx.f0.f64);
15133: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
15134: 	// lfs f0,84(r30)
15135: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
15136: 	ctx.f0.f64 = double(temp.f32);
15137: 	// stfs f0,84(r31)
15138: 	temp.f32 = float(ctx.f0.f64);
15139: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
15140: 	// lwz r11,88(r30)
15141: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
15142: 	// stw r11,88(r31)
15143: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
15144: 	// lhz r11,92(r30)
15145: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
15146: 	// sth r11,92(r31)
15147: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
15148: 	// lhz r11,94(r30)
15149: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
15150: 	// sth r11,94(r31)
15151: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
15152: 	// lfs f0,96(r30)
15153: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
15154: 	ctx.f0.f64 = double(temp.f32);
15155: 	// stfs f0,96(r31)
15156: 	temp.f32 = float(ctx.f0.f64);
15157: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
15158: 	// lbz r11,100(r30)
15159: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
15160: 	// stb r11,100(r31)
15161: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
15162: 	// lbz r11,101(r30)
15163: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
15164: 	// stb r11,101(r31)
HIT 42: dll_fcbonep\harmonyrecomp_recomp.0.cpp:12278 sub_88114CD8 entry=12140 base=r4 // lfs f0,84(r4)
12258: 	// stw r10,64(r3)
12259: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
12260: 	// lwz r10,68(r4)
12261: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
12262: 	// stw r10,68(r3)
12263: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
12264: 	// lwz r10,72(r4)
12265: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
12266: 	// stw r10,72(r3)
12267: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
12268: 	// lwz r10,76(r4)
12269: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
12270: 	// stw r10,76(r3)
12271: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
12272: 	// lfs f0,80(r4)
12273: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
12274: 	ctx.f0.f64 = double(temp.f32);
12275: 	// stfs f0,80(r3)
12276: 	temp.f32 = float(ctx.f0.f64);
12277: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
12278: 	// lfs f0,84(r4)
12279: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
12280: 	ctx.f0.f64 = double(temp.f32);
12281: 	// stfs f0,84(r3)
12282: 	temp.f32 = float(ctx.f0.f64);
12283: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
12284: 	// lwz r10,88(r4)
12285: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
12286: 	// stw r10,88(r3)
12287: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
12288: 	// lhz r10,92(r4)
12289: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
12290: 	// sth r10,92(r3)
12291: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
12292: 	// lhz r10,94(r4)
12293: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
12294: 	// sth r10,94(r3)
12295: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
12296: 	// lfs f0,96(r4)
12297: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
12298: 	ctx.f0.f64 = double(temp.f32);
12299: 	// stfs f0,96(r3)
12300: 	temp.f32 = float(ctx.f0.f64);
12301: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
12302: 	// lbz r10,100(r4)
12303: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
12304: 	// stb r10,100(r3)
12305: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
12306: 	// lbz r10,101(r4)
12307: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
12308: 	// stb r10,101(r3)
HIT 43: dll_fcbonep\harmonyrecomp_recomp.0.cpp:12547 sub_88114EB8 entry=12408 base=r30 // lfs f0,84(r30)
12527: 	// stw r11,64(r31)
12528: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
12529: 	// lwz r11,68(r30)
12530: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
12531: 	// stw r11,68(r31)
12532: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
12533: 	// lwz r11,72(r30)
12534: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
12535: 	// stw r11,72(r31)
12536: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
12537: 	// lwz r11,76(r30)
12538: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
12539: 	// stw r11,76(r31)
12540: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
12541: 	// lfs f0,80(r30)
12542: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
12543: 	ctx.f0.f64 = double(temp.f32);
12544: 	// stfs f0,80(r31)
12545: 	temp.f32 = float(ctx.f0.f64);
12546: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
12547: 	// lfs f0,84(r30)
12548: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
12549: 	ctx.f0.f64 = double(temp.f32);
12550: 	// stfs f0,84(r31)
12551: 	temp.f32 = float(ctx.f0.f64);
12552: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
12553: 	// lwz r11,88(r30)
12554: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
12555: 	// stw r11,88(r31)
12556: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
12557: 	// lhz r11,92(r30)
12558: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
12559: 	// sth r11,92(r31)
12560: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
12561: 	// lhz r11,94(r30)
12562: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
12563: 	// sth r11,94(r31)
12564: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
12565: 	// lfs f0,96(r30)
12566: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
12567: 	ctx.f0.f64 = double(temp.f32);
12568: 	// stfs f0,96(r31)
12569: 	temp.f32 = float(ctx.f0.f64);
12570: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
12571: 	// lbz r11,100(r30)
12572: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
12573: 	// stb r11,100(r31)
12574: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
12575: 	// lbz r11,101(r30)
12576: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
12577: 	// stb r11,101(r31)
HIT 44: dll_fccrow\harmonyrecomp_recomp.0.cpp:10701 sub_88494210 entry=10563 base=r4 // lfs f0,84(r4)
10681: 	// stw r10,64(r3)
10682: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
10683: 	// lwz r10,68(r4)
10684: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
10685: 	// stw r10,68(r3)
10686: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
10687: 	// lwz r10,72(r4)
10688: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
10689: 	// stw r10,72(r3)
10690: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
10691: 	// lwz r10,76(r4)
10692: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
10693: 	// stw r10,76(r3)
10694: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
10695: 	// lfs f0,80(r4)
10696: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
10697: 	ctx.f0.f64 = double(temp.f32);
10698: 	// stfs f0,80(r3)
10699: 	temp.f32 = float(ctx.f0.f64);
10700: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
10701: 	// lfs f0,84(r4)
10702: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
10703: 	ctx.f0.f64 = double(temp.f32);
10704: 	// stfs f0,84(r3)
10705: 	temp.f32 = float(ctx.f0.f64);
10706: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
10707: 	// lwz r10,88(r4)
10708: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
10709: 	// stw r10,88(r3)
10710: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
10711: 	// lhz r10,92(r4)
10712: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
10713: 	// sth r10,92(r3)
10714: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
10715: 	// lhz r10,94(r4)
10716: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
10717: 	// sth r10,94(r3)
10718: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
10719: 	// lfs f0,96(r4)
10720: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
10721: 	ctx.f0.f64 = double(temp.f32);
10722: 	// stfs f0,96(r3)
10723: 	temp.f32 = float(ctx.f0.f64);
10724: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
10725: 	// lbz r10,100(r4)
10726: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
10727: 	// stb r10,100(r3)
10728: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
10729: 	// lbz r10,101(r4)
10730: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
10731: 	// stb r10,101(r3)
HIT 45: dll_fccrow\harmonyrecomp_recomp.0.cpp:10970 sub_884943F0 entry=10831 base=r30 // lfs f0,84(r30)
10950: 	// stw r11,64(r31)
10951: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
10952: 	// lwz r11,68(r30)
10953: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
10954: 	// stw r11,68(r31)
10955: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
10956: 	// lwz r11,72(r30)
10957: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
10958: 	// stw r11,72(r31)
10959: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
10960: 	// lwz r11,76(r30)
10961: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
10962: 	// stw r11,76(r31)
10963: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
10964: 	// lfs f0,80(r30)
10965: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
10966: 	ctx.f0.f64 = double(temp.f32);
10967: 	// stfs f0,80(r31)
10968: 	temp.f32 = float(ctx.f0.f64);
10969: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
10970: 	// lfs f0,84(r30)
10971: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
10972: 	ctx.f0.f64 = double(temp.f32);
10973: 	// stfs f0,84(r31)
10974: 	temp.f32 = float(ctx.f0.f64);
10975: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
10976: 	// lwz r11,88(r30)
10977: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
10978: 	// stw r11,88(r31)
10979: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
10980: 	// lhz r11,92(r30)
10981: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
10982: 	// sth r11,92(r31)
10983: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
10984: 	// lhz r11,94(r30)
10985: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
10986: 	// sth r11,94(r31)
10987: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
10988: 	// lfs f0,96(r30)
10989: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
10990: 	ctx.f0.f64 = double(temp.f32);
10991: 	// stfs f0,96(r31)
10992: 	temp.f32 = float(ctx.f0.f64);
10993: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
10994: 	// lbz r11,100(r30)
10995: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
10996: 	// stb r11,100(r31)
10997: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
10998: 	// lbz r11,101(r30)
10999: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
11000: 	// stb r11,101(r31)
HIT 46: dll_fcdeath\harmonyrecomp_recomp.0.cpp:15529 sub_88396170 entry=15391 base=r4 // lfs f0,84(r4)
15509: 	// stw r10,64(r3)
15510: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
15511: 	// lwz r10,68(r4)
15512: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
15513: 	// stw r10,68(r3)
15514: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
15515: 	// lwz r10,72(r4)
15516: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
15517: 	// stw r10,72(r3)
15518: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
15519: 	// lwz r10,76(r4)
15520: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
15521: 	// stw r10,76(r3)
15522: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
15523: 	// lfs f0,80(r4)
15524: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
15525: 	ctx.f0.f64 = double(temp.f32);
15526: 	// stfs f0,80(r3)
15527: 	temp.f32 = float(ctx.f0.f64);
15528: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
15529: 	// lfs f0,84(r4)
15530: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
15531: 	ctx.f0.f64 = double(temp.f32);
15532: 	// stfs f0,84(r3)
15533: 	temp.f32 = float(ctx.f0.f64);
15534: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
15535: 	// lwz r10,88(r4)
15536: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
15537: 	// stw r10,88(r3)
15538: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
15539: 	// lhz r10,92(r4)
15540: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
15541: 	// sth r10,92(r3)
15542: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
15543: 	// lhz r10,94(r4)
15544: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
15545: 	// sth r10,94(r3)
15546: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
15547: 	// lfs f0,96(r4)
15548: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
15549: 	ctx.f0.f64 = double(temp.f32);
15550: 	// stfs f0,96(r3)
15551: 	temp.f32 = float(ctx.f0.f64);
15552: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
15553: 	// lbz r10,100(r4)
15554: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
15555: 	// stb r10,100(r3)
15556: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
15557: 	// lbz r10,101(r4)
15558: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
15559: 	// stb r10,101(r3)
HIT 47: dll_fcdeath\harmonyrecomp_recomp.0.cpp:15798 sub_88396350 entry=15659 base=r30 // lfs f0,84(r30)
15778: 	// stw r11,64(r31)
15779: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
15780: 	// lwz r11,68(r30)
15781: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
15782: 	// stw r11,68(r31)
15783: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
15784: 	// lwz r11,72(r30)
15785: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
15786: 	// stw r11,72(r31)
15787: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
15788: 	// lwz r11,76(r30)
15789: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
15790: 	// stw r11,76(r31)
15791: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
15792: 	// lfs f0,80(r30)
15793: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
15794: 	ctx.f0.f64 = double(temp.f32);
15795: 	// stfs f0,80(r31)
15796: 	temp.f32 = float(ctx.f0.f64);
15797: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
15798: 	// lfs f0,84(r30)
15799: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
15800: 	ctx.f0.f64 = double(temp.f32);
15801: 	// stfs f0,84(r31)
15802: 	temp.f32 = float(ctx.f0.f64);
15803: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
15804: 	// lwz r11,88(r30)
15805: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
15806: 	// stw r11,88(r31)
15807: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
15808: 	// lhz r11,92(r30)
15809: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
15810: 	// sth r11,92(r31)
15811: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
15812: 	// lhz r11,94(r30)
15813: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
15814: 	// sth r11,94(r31)
15815: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
15816: 	// lfs f0,96(r30)
15817: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
15818: 	ctx.f0.f64 = double(temp.f32);
15819: 	// stfs f0,96(r31)
15820: 	temp.f32 = float(ctx.f0.f64);
15821: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
15822: 	// lbz r11,100(r30)
15823: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
15824: 	// stb r11,100(r31)
15825: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
15826: 	// lbz r11,101(r30)
15827: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
15828: 	// stb r11,101(r31)
HIT 48: dll_fcdracula\harmonyrecomp_recomp.0.cpp:22346 sub_8BF18DC8 entry=22208 base=r4 // lfs f0,84(r4)
22326: 	// stw r10,64(r3)
22327: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
22328: 	// lwz r10,68(r4)
22329: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
22330: 	// stw r10,68(r3)
22331: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
22332: 	// lwz r10,72(r4)
22333: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
22334: 	// stw r10,72(r3)
22335: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
22336: 	// lwz r10,76(r4)
22337: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
22338: 	// stw r10,76(r3)
22339: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
22340: 	// lfs f0,80(r4)
22341: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
22342: 	ctx.f0.f64 = double(temp.f32);
22343: 	// stfs f0,80(r3)
22344: 	temp.f32 = float(ctx.f0.f64);
22345: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
22346: 	// lfs f0,84(r4)
22347: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
22348: 	ctx.f0.f64 = double(temp.f32);
22349: 	// stfs f0,84(r3)
22350: 	temp.f32 = float(ctx.f0.f64);
22351: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
22352: 	// lwz r10,88(r4)
22353: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
22354: 	// stw r10,88(r3)
22355: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
22356: 	// lhz r10,92(r4)
22357: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
22358: 	// sth r10,92(r3)
22359: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
22360: 	// lhz r10,94(r4)
22361: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
22362: 	// sth r10,94(r3)
22363: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
22364: 	// lfs f0,96(r4)
22365: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
22366: 	ctx.f0.f64 = double(temp.f32);
22367: 	// stfs f0,96(r3)
22368: 	temp.f32 = float(ctx.f0.f64);
22369: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
22370: 	// lbz r10,100(r4)
22371: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
22372: 	// stb r10,100(r3)
22373: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
22374: 	// lbz r10,101(r4)
22375: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
22376: 	// stb r10,101(r3)
HIT 49: dll_fcdracula\harmonyrecomp_recomp.0.cpp:22615 sub_8BF18FA8 entry=22476 base=r30 // lfs f0,84(r30)
22595: 	// stw r11,64(r31)
22596: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
22597: 	// lwz r11,68(r30)
22598: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
22599: 	// stw r11,68(r31)
22600: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
22601: 	// lwz r11,72(r30)
22602: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
22603: 	// stw r11,72(r31)
22604: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
22605: 	// lwz r11,76(r30)
22606: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
22607: 	// stw r11,76(r31)
22608: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
22609: 	// lfs f0,80(r30)
22610: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
22611: 	ctx.f0.f64 = double(temp.f32);
22612: 	// stfs f0,80(r31)
22613: 	temp.f32 = float(ctx.f0.f64);
22614: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
22615: 	// lfs f0,84(r30)
22616: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
22617: 	ctx.f0.f64 = double(temp.f32);
22618: 	// stfs f0,84(r31)
22619: 	temp.f32 = float(ctx.f0.f64);
22620: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
22621: 	// lwz r11,88(r30)
22622: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
22623: 	// stw r11,88(r31)
22624: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
22625: 	// lhz r11,92(r30)
22626: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
22627: 	// sth r11,92(r31)
22628: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
22629: 	// lhz r11,94(r30)
22630: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
22631: 	// sth r11,94(r31)
22632: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
22633: 	// lfs f0,96(r30)
22634: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
22635: 	ctx.f0.f64 = double(temp.f32);
22636: 	// stfs f0,96(r31)
22637: 	temp.f32 = float(ctx.f0.f64);
22638: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
22639: 	// lbz r11,100(r30)
22640: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
22641: 	// stb r11,100(r31)
22642: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
22643: 	// lbz r11,101(r30)
22644: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
22645: 	// stb r11,101(r31)
HIT 50: dll_fcdrapet\harmonyrecomp_recomp.0.cpp:8702 sub_88C13560 entry=8564 base=r4 // lfs f0,84(r4)
8682: 	// stw r10,64(r3)
8683: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
8684: 	// lwz r10,68(r4)
8685: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
8686: 	// stw r10,68(r3)
8687: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
8688: 	// lwz r10,72(r4)
8689: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
8690: 	// stw r10,72(r3)
8691: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
8692: 	// lwz r10,76(r4)
8693: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
8694: 	// stw r10,76(r3)
8695: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
8696: 	// lfs f0,80(r4)
8697: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
8698: 	ctx.f0.f64 = double(temp.f32);
8699: 	// stfs f0,80(r3)
8700: 	temp.f32 = float(ctx.f0.f64);
8701: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
8702: 	// lfs f0,84(r4)
8703: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
8704: 	ctx.f0.f64 = double(temp.f32);
8705: 	// stfs f0,84(r3)
8706: 	temp.f32 = float(ctx.f0.f64);
8707: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
8708: 	// lwz r10,88(r4)
8709: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
8710: 	// stw r10,88(r3)
8711: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
8712: 	// lhz r10,92(r4)
8713: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
8714: 	// sth r10,92(r3)
8715: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
8716: 	// lhz r10,94(r4)
8717: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
8718: 	// sth r10,94(r3)
8719: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
8720: 	// lfs f0,96(r4)
8721: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
8722: 	ctx.f0.f64 = double(temp.f32);
8723: 	// stfs f0,96(r3)
8724: 	temp.f32 = float(ctx.f0.f64);
8725: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
8726: 	// lbz r10,100(r4)
8727: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
8728: 	// stb r10,100(r3)
8729: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
8730: 	// lbz r10,101(r4)
8731: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
8732: 	// stb r10,101(r3)
HIT 51: dll_fcdrapet\harmonyrecomp_recomp.0.cpp:8971 sub_88C13740 entry=8832 base=r30 // lfs f0,84(r30)
8951: 	// stw r11,64(r31)
8952: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
8953: 	// lwz r11,68(r30)
8954: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
8955: 	// stw r11,68(r31)
8956: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
8957: 	// lwz r11,72(r30)
8958: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
8959: 	// stw r11,72(r31)
8960: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
8961: 	// lwz r11,76(r30)
8962: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
8963: 	// stw r11,76(r31)
8964: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
8965: 	// lfs f0,80(r30)
8966: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
8967: 	ctx.f0.f64 = double(temp.f32);
8968: 	// stfs f0,80(r31)
8969: 	temp.f32 = float(ctx.f0.f64);
8970: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
8971: 	// lfs f0,84(r30)
8972: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
8973: 	ctx.f0.f64 = double(temp.f32);
8974: 	// stfs f0,84(r31)
8975: 	temp.f32 = float(ctx.f0.f64);
8976: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
8977: 	// lwz r11,88(r30)
8978: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
8979: 	// stw r11,88(r31)
8980: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
8981: 	// lhz r11,92(r30)
8982: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
8983: 	// sth r11,92(r31)
8984: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
8985: 	// lhz r11,94(r30)
8986: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
8987: 	// sth r11,94(r31)
8988: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
8989: 	// lfs f0,96(r30)
8990: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
8991: 	ctx.f0.f64 = double(temp.f32);
8992: 	// stfs f0,96(r31)
8993: 	temp.f32 = float(ctx.f0.f64);
8994: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
8995: 	// lbz r11,100(r30)
8996: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
8997: 	// stb r11,100(r31)
8998: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
8999: 	// lbz r11,101(r30)
9000: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
9001: 	// stb r11,101(r31)
HIT 52: dll_fcfishman\harmonyrecomp_recomp.0.cpp:14802 sub_88915D08 entry=14664 base=r4 // lfs f0,84(r4)
14782: 	// stw r10,64(r3)
14783: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
14784: 	// lwz r10,68(r4)
14785: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
14786: 	// stw r10,68(r3)
14787: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
14788: 	// lwz r10,72(r4)
14789: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
14790: 	// stw r10,72(r3)
14791: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
14792: 	// lwz r10,76(r4)
14793: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
14794: 	// stw r10,76(r3)
14795: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
14796: 	// lfs f0,80(r4)
14797: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
14798: 	ctx.f0.f64 = double(temp.f32);
14799: 	// stfs f0,80(r3)
14800: 	temp.f32 = float(ctx.f0.f64);
14801: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
14802: 	// lfs f0,84(r4)
14803: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
14804: 	ctx.f0.f64 = double(temp.f32);
14805: 	// stfs f0,84(r3)
14806: 	temp.f32 = float(ctx.f0.f64);
14807: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
14808: 	// lwz r10,88(r4)
14809: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
14810: 	// stw r10,88(r3)
14811: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
14812: 	// lhz r10,92(r4)
14813: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
14814: 	// sth r10,92(r3)
14815: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
14816: 	// lhz r10,94(r4)
14817: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
14818: 	// sth r10,94(r3)
14819: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
14820: 	// lfs f0,96(r4)
14821: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
14822: 	ctx.f0.f64 = double(temp.f32);
14823: 	// stfs f0,96(r3)
14824: 	temp.f32 = float(ctx.f0.f64);
14825: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
14826: 	// lbz r10,100(r4)
14827: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
14828: 	// stb r10,100(r3)
14829: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
14830: 	// lbz r10,101(r4)
14831: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
14832: 	// stb r10,101(r3)
HIT 53: dll_fcfishman\harmonyrecomp_recomp.0.cpp:15071 sub_88915EE8 entry=14932 base=r30 // lfs f0,84(r30)
15051: 	// stw r11,64(r31)
15052: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
15053: 	// lwz r11,68(r30)
15054: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
15055: 	// stw r11,68(r31)
15056: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
15057: 	// lwz r11,72(r30)
15058: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
15059: 	// stw r11,72(r31)
15060: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
15061: 	// lwz r11,76(r30)
15062: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
15063: 	// stw r11,76(r31)
15064: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
15065: 	// lfs f0,80(r30)
15066: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
15067: 	ctx.f0.f64 = double(temp.f32);
15068: 	// stfs f0,80(r31)
15069: 	temp.f32 = float(ctx.f0.f64);
15070: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
15071: 	// lfs f0,84(r30)
15072: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
15073: 	ctx.f0.f64 = double(temp.f32);
15074: 	// stfs f0,84(r31)
15075: 	temp.f32 = float(ctx.f0.f64);
15076: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
15077: 	// lwz r11,88(r30)
15078: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
15079: 	// stw r11,88(r31)
15080: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
15081: 	// lhz r11,92(r30)
15082: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
15083: 	// sth r11,92(r31)
15084: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
15085: 	// lhz r11,94(r30)
15086: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
15087: 	// sth r11,94(r31)
15088: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
15089: 	// lfs f0,96(r30)
15090: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
15091: 	ctx.f0.f64 = double(temp.f32);
15092: 	// stfs f0,96(r31)
15093: 	temp.f32 = float(ctx.f0.f64);
15094: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
15095: 	// lbz r11,100(r30)
15096: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
15097: 	// stb r11,100(r31)
15098: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
15099: 	// lbz r11,101(r30)
15100: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
15101: 	// stb r11,101(r31)
HIT 54: dll_fcfranc\harmonyrecomp_recomp.0.cpp:13643 sub_88A15570 entry=13505 base=r4 // lfs f0,84(r4)
13623: 	// stw r10,64(r3)
13624: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
13625: 	// lwz r10,68(r4)
13626: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
13627: 	// stw r10,68(r3)
13628: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
13629: 	// lwz r10,72(r4)
13630: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
13631: 	// stw r10,72(r3)
13632: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
13633: 	// lwz r10,76(r4)
13634: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
13635: 	// stw r10,76(r3)
13636: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
13637: 	// lfs f0,80(r4)
13638: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
13639: 	ctx.f0.f64 = double(temp.f32);
13640: 	// stfs f0,80(r3)
13641: 	temp.f32 = float(ctx.f0.f64);
13642: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
13643: 	// lfs f0,84(r4)
13644: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
13645: 	ctx.f0.f64 = double(temp.f32);
13646: 	// stfs f0,84(r3)
13647: 	temp.f32 = float(ctx.f0.f64);
13648: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
13649: 	// lwz r10,88(r4)
13650: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
13651: 	// stw r10,88(r3)
13652: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
13653: 	// lhz r10,92(r4)
13654: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
13655: 	// sth r10,92(r3)
13656: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
13657: 	// lhz r10,94(r4)
13658: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
13659: 	// sth r10,94(r3)
13660: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
13661: 	// lfs f0,96(r4)
13662: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
13663: 	ctx.f0.f64 = double(temp.f32);
13664: 	// stfs f0,96(r3)
13665: 	temp.f32 = float(ctx.f0.f64);
13666: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
13667: 	// lbz r10,100(r4)
13668: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
13669: 	// stb r10,100(r3)
13670: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
13671: 	// lbz r10,101(r4)
13672: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
13673: 	// stb r10,101(r3)
HIT 55: dll_fcfranc\harmonyrecomp_recomp.0.cpp:13912 sub_88A15750 entry=13773 base=r30 // lfs f0,84(r30)
13892: 	// stw r11,64(r31)
13893: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
13894: 	// lwz r11,68(r30)
13895: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
13896: 	// stw r11,68(r31)
13897: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
13898: 	// lwz r11,72(r30)
13899: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
13900: 	// stw r11,72(r31)
13901: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
13902: 	// lwz r11,76(r30)
13903: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
13904: 	// stw r11,76(r31)
13905: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
13906: 	// lfs f0,80(r30)
13907: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
13908: 	ctx.f0.f64 = double(temp.f32);
13909: 	// stfs f0,80(r31)
13910: 	temp.f32 = float(ctx.f0.f64);
13911: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
13912: 	// lfs f0,84(r30)
13913: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
13914: 	ctx.f0.f64 = double(temp.f32);
13915: 	// stfs f0,84(r31)
13916: 	temp.f32 = float(ctx.f0.f64);
13917: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
13918: 	// lwz r11,88(r30)
13919: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
13920: 	// stw r11,88(r31)
13921: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
13922: 	// lhz r11,92(r30)
13923: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
13924: 	// sth r11,92(r31)
13925: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
13926: 	// lhz r11,94(r30)
13927: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
13928: 	// sth r11,94(r31)
13929: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
13930: 	// lfs f0,96(r30)
13931: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
13932: 	ctx.f0.f64 = double(temp.f32);
13933: 	// stfs f0,96(r31)
13934: 	temp.f32 = float(ctx.f0.f64);
13935: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
13936: 	// lbz r11,100(r30)
13937: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
13938: 	// stb r11,100(r31)
13939: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
13940: 	// lbz r11,101(r30)
13941: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
13942: 	// stb r11,101(r31)
HIT 56: dll_fcghost\harmonyrecomp_recomp.0.cpp:10282 sub_88193F80 entry=10144 base=r4 // lfs f0,84(r4)
10262: 	// stw r10,64(r3)
10263: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
10264: 	// lwz r10,68(r4)
10265: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
10266: 	// stw r10,68(r3)
10267: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
10268: 	// lwz r10,72(r4)
10269: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
10270: 	// stw r10,72(r3)
10271: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
10272: 	// lwz r10,76(r4)
10273: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
10274: 	// stw r10,76(r3)
10275: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
10276: 	// lfs f0,80(r4)
10277: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
10278: 	ctx.f0.f64 = double(temp.f32);
10279: 	// stfs f0,80(r3)
10280: 	temp.f32 = float(ctx.f0.f64);
10281: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
10282: 	// lfs f0,84(r4)
10283: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
10284: 	ctx.f0.f64 = double(temp.f32);
10285: 	// stfs f0,84(r3)
10286: 	temp.f32 = float(ctx.f0.f64);
10287: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
10288: 	// lwz r10,88(r4)
10289: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
10290: 	// stw r10,88(r3)
10291: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
10292: 	// lhz r10,92(r4)
10293: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
10294: 	// sth r10,92(r3)
10295: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
10296: 	// lhz r10,94(r4)
10297: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
10298: 	// sth r10,94(r3)
10299: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
10300: 	// lfs f0,96(r4)
10301: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
10302: 	ctx.f0.f64 = double(temp.f32);
10303: 	// stfs f0,96(r3)
10304: 	temp.f32 = float(ctx.f0.f64);
10305: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
10306: 	// lbz r10,100(r4)
10307: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
10308: 	// stb r10,100(r3)
10309: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
10310: 	// lbz r10,101(r4)
10311: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
10312: 	// stb r10,101(r3)
HIT 57: dll_fcghost\harmonyrecomp_recomp.0.cpp:10551 sub_88194160 entry=10412 base=r30 // lfs f0,84(r30)
10531: 	// stw r11,64(r31)
10532: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
10533: 	// lwz r11,68(r30)
10534: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
10535: 	// stw r11,68(r31)
10536: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
10537: 	// lwz r11,72(r30)
10538: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
10539: 	// stw r11,72(r31)
10540: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
10541: 	// lwz r11,76(r30)
10542: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
10543: 	// stw r11,76(r31)
10544: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
10545: 	// lfs f0,80(r30)
10546: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
10547: 	ctx.f0.f64 = double(temp.f32);
10548: 	// stfs f0,80(r31)
10549: 	temp.f32 = float(ctx.f0.f64);
10550: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
10551: 	// lfs f0,84(r30)
10552: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
10553: 	ctx.f0.f64 = double(temp.f32);
10554: 	// stfs f0,84(r31)
10555: 	temp.f32 = float(ctx.f0.f64);
10556: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
10557: 	// lwz r11,88(r30)
10558: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
10559: 	// stw r11,88(r31)
10560: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
10561: 	// lhz r11,92(r30)
10562: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
10563: 	// sth r11,92(r31)
10564: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
10565: 	// lhz r11,94(r30)
10566: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
10567: 	// sth r11,94(r31)
10568: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
10569: 	// lfs f0,96(r30)
10570: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
10571: 	ctx.f0.f64 = double(temp.f32);
10572: 	// stfs f0,96(r31)
10573: 	temp.f32 = float(ctx.f0.f64);
10574: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
10575: 	// lbz r11,100(r30)
10576: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
10577: 	// stb r11,100(r31)
10578: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
10579: 	// lbz r11,101(r30)
10580: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
10581: 	// stb r11,101(r31)
HIT 58: dll_fcguillotine\harmonyrecomp_recomp.0.cpp:9088 sub_88C937D8 entry=8950 base=r4 // lfs f0,84(r4)
9068: 	// stw r10,64(r3)
9069: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
9070: 	// lwz r10,68(r4)
9071: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
9072: 	// stw r10,68(r3)
9073: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
9074: 	// lwz r10,72(r4)
9075: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
9076: 	// stw r10,72(r3)
9077: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
9078: 	// lwz r10,76(r4)
9079: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
9080: 	// stw r10,76(r3)
9081: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
9082: 	// lfs f0,80(r4)
9083: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
9084: 	ctx.f0.f64 = double(temp.f32);
9085: 	// stfs f0,80(r3)
9086: 	temp.f32 = float(ctx.f0.f64);
9087: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
9088: 	// lfs f0,84(r4)
9089: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
9090: 	ctx.f0.f64 = double(temp.f32);
9091: 	// stfs f0,84(r3)
9092: 	temp.f32 = float(ctx.f0.f64);
9093: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
9094: 	// lwz r10,88(r4)
9095: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
9096: 	// stw r10,88(r3)
9097: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
9098: 	// lhz r10,92(r4)
9099: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
9100: 	// sth r10,92(r3)
9101: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
9102: 	// lhz r10,94(r4)
9103: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
9104: 	// sth r10,94(r3)
9105: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
9106: 	// lfs f0,96(r4)
9107: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
9108: 	ctx.f0.f64 = double(temp.f32);
9109: 	// stfs f0,96(r3)
9110: 	temp.f32 = float(ctx.f0.f64);
9111: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
9112: 	// lbz r10,100(r4)
9113: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
9114: 	// stb r10,100(r3)
9115: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
9116: 	// lbz r10,101(r4)
9117: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
9118: 	// stb r10,101(r3)
HIT 59: dll_fcguillotine\harmonyrecomp_recomp.0.cpp:9357 sub_88C939B8 entry=9218 base=r30 // lfs f0,84(r30)
9337: 	// stw r11,64(r31)
9338: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
9339: 	// lwz r11,68(r30)
9340: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
9341: 	// stw r11,68(r31)
9342: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
9343: 	// lwz r11,72(r30)
9344: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
9345: 	// stw r11,72(r31)
9346: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
9347: 	// lwz r11,76(r30)
9348: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
9349: 	// stw r11,76(r31)
9350: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
9351: 	// lfs f0,80(r30)
9352: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
9353: 	ctx.f0.f64 = double(temp.f32);
9354: 	// stfs f0,80(r31)
9355: 	temp.f32 = float(ctx.f0.f64);
9356: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
9357: 	// lfs f0,84(r30)
9358: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
9359: 	ctx.f0.f64 = double(temp.f32);
9360: 	// stfs f0,84(r31)
9361: 	temp.f32 = float(ctx.f0.f64);
9362: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
9363: 	// lwz r11,88(r30)
9364: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
9365: 	// stw r11,88(r31)
9366: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
9367: 	// lhz r11,92(r30)
9368: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
9369: 	// sth r11,92(r31)
9370: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
9371: 	// lhz r11,94(r30)
9372: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
9373: 	// sth r11,94(r31)
9374: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
9375: 	// lfs f0,96(r30)
9376: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
9377: 	ctx.f0.f64 = double(temp.f32);
9378: 	// stfs f0,96(r31)
9379: 	temp.f32 = float(ctx.f0.f64);
9380: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
9381: 	// lbz r11,100(r30)
9382: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
9383: 	// stb r11,100(r31)
9384: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
9385: 	// lbz r11,101(r30)
9386: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
9387: 	// stb r11,101(r31)
HIT 60: dll_fclance\harmonyrecomp_recomp.0.cpp:11526 sub_88214768 entry=11388 base=r4 // lfs f0,84(r4)
11506: 	// stw r10,64(r3)
11507: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
11508: 	// lwz r10,68(r4)
11509: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
11510: 	// stw r10,68(r3)
11511: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
11512: 	// lwz r10,72(r4)
11513: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
11514: 	// stw r10,72(r3)
11515: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
11516: 	// lwz r10,76(r4)
11517: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
11518: 	// stw r10,76(r3)
11519: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
11520: 	// lfs f0,80(r4)
11521: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
11522: 	ctx.f0.f64 = double(temp.f32);
11523: 	// stfs f0,80(r3)
11524: 	temp.f32 = float(ctx.f0.f64);
11525: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
11526: 	// lfs f0,84(r4)
11527: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
11528: 	ctx.f0.f64 = double(temp.f32);
11529: 	// stfs f0,84(r3)
11530: 	temp.f32 = float(ctx.f0.f64);
11531: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
11532: 	// lwz r10,88(r4)
11533: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
11534: 	// stw r10,88(r3)
11535: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
11536: 	// lhz r10,92(r4)
11537: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
11538: 	// sth r10,92(r3)
11539: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
11540: 	// lhz r10,94(r4)
11541: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
11542: 	// sth r10,94(r3)
11543: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
11544: 	// lfs f0,96(r4)
11545: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
11546: 	ctx.f0.f64 = double(temp.f32);
11547: 	// stfs f0,96(r3)
11548: 	temp.f32 = float(ctx.f0.f64);
11549: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
11550: 	// lbz r10,100(r4)
11551: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
11552: 	// stb r10,100(r3)
11553: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
11554: 	// lbz r10,101(r4)
11555: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
11556: 	// stb r10,101(r3)
HIT 61: dll_fclance\harmonyrecomp_recomp.0.cpp:11795 sub_88214948 entry=11656 base=r30 // lfs f0,84(r30)
11775: 	// stw r11,64(r31)
11776: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
11777: 	// lwz r11,68(r30)
11778: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
11779: 	// stw r11,68(r31)
11780: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
11781: 	// lwz r11,72(r30)
11782: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
11783: 	// stw r11,72(r31)
11784: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
11785: 	// lwz r11,76(r30)
11786: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
11787: 	// stw r11,76(r31)
11788: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
11789: 	// lfs f0,80(r30)
11790: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
11791: 	ctx.f0.f64 = double(temp.f32);
11792: 	// stfs f0,80(r31)
11793: 	temp.f32 = float(ctx.f0.f64);
11794: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
11795: 	// lfs f0,84(r30)
11796: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
11797: 	ctx.f0.f64 = double(temp.f32);
11798: 	// stfs f0,84(r31)
11799: 	temp.f32 = float(ctx.f0.f64);
11800: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
11801: 	// lwz r11,88(r30)
11802: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
11803: 	// stw r11,88(r31)
11804: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
11805: 	// lhz r11,92(r30)
11806: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
11807: 	// sth r11,92(r31)
11808: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
11809: 	// lhz r11,94(r30)
11810: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
11811: 	// sth r11,94(r31)
11812: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
11813: 	// lfs f0,96(r30)
11814: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
11815: 	ctx.f0.f64 = double(temp.f32);
11816: 	// stfs f0,96(r31)
11817: 	temp.f32 = float(ctx.f0.f64);
11818: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
11819: 	// lbz r11,100(r30)
11820: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
11821: 	// stb r11,100(r31)
11822: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
11823: 	// lbz r11,101(r30)
11824: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
11825: 	// stb r11,101(r31)
HIT 62: dll_fcmeduhead\harmonyrecomp_recomp.0.cpp:10322 sub_88813FA0 entry=10184 base=r4 // lfs f0,84(r4)
10302: 	// stw r10,64(r3)
10303: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
10304: 	// lwz r10,68(r4)
10305: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
10306: 	// stw r10,68(r3)
10307: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
10308: 	// lwz r10,72(r4)
10309: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
10310: 	// stw r10,72(r3)
10311: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
10312: 	// lwz r10,76(r4)
10313: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
10314: 	// stw r10,76(r3)
10315: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
10316: 	// lfs f0,80(r4)
10317: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
10318: 	ctx.f0.f64 = double(temp.f32);
10319: 	// stfs f0,80(r3)
10320: 	temp.f32 = float(ctx.f0.f64);
10321: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
10322: 	// lfs f0,84(r4)
10323: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
10324: 	ctx.f0.f64 = double(temp.f32);
10325: 	// stfs f0,84(r3)
10326: 	temp.f32 = float(ctx.f0.f64);
10327: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
10328: 	// lwz r10,88(r4)
10329: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
10330: 	// stw r10,88(r3)
10331: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
10332: 	// lhz r10,92(r4)
10333: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
10334: 	// sth r10,92(r3)
10335: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
10336: 	// lhz r10,94(r4)
10337: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
10338: 	// sth r10,94(r3)
10339: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
10340: 	// lfs f0,96(r4)
10341: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
10342: 	ctx.f0.f64 = double(temp.f32);
10343: 	// stfs f0,96(r3)
10344: 	temp.f32 = float(ctx.f0.f64);
10345: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
10346: 	// lbz r10,100(r4)
10347: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
10348: 	// stb r10,100(r3)
10349: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
10350: 	// lbz r10,101(r4)
10351: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
10352: 	// stb r10,101(r3)
HIT 63: dll_fcmeduhead\harmonyrecomp_recomp.0.cpp:10591 sub_88814180 entry=10452 base=r30 // lfs f0,84(r30)
10571: 	// stw r11,64(r31)
10572: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
10573: 	// lwz r11,68(r30)
10574: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
10575: 	// stw r11,68(r31)
10576: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
10577: 	// lwz r11,72(r30)
10578: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
10579: 	// stw r11,72(r31)
10580: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
10581: 	// lwz r11,76(r30)
10582: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
10583: 	// stw r11,76(r31)
10584: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
10585: 	// lfs f0,80(r30)
10586: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
10587: 	ctx.f0.f64 = double(temp.f32);
10588: 	// stfs f0,80(r31)
10589: 	temp.f32 = float(ctx.f0.f64);
10590: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
10591: 	// lfs f0,84(r30)
10592: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
10593: 	ctx.f0.f64 = double(temp.f32);
10594: 	// stfs f0,84(r31)
10595: 	temp.f32 = float(ctx.f0.f64);
10596: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
10597: 	// lwz r11,88(r30)
10598: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
10599: 	// stw r11,88(r31)
10600: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
10601: 	// lhz r11,92(r30)
10602: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
10603: 	// sth r11,92(r31)
10604: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
10605: 	// lhz r11,94(r30)
10606: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
10607: 	// sth r11,94(r31)
10608: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
10609: 	// lfs f0,96(r30)
10610: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
10611: 	ctx.f0.f64 = double(temp.f32);
10612: 	// stfs f0,96(r31)
10613: 	temp.f32 = float(ctx.f0.f64);
10614: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
10615: 	// lbz r11,100(r30)
10616: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
10617: 	// stb r11,100(r31)
10618: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
10619: 	// lbz r11,101(r30)
10620: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
10621: 	// stb r11,101(r31)
HIT 64: dll_fcmedusa\harmonyrecomp_recomp.0.cpp:14549 sub_88B15B38 entry=14411 base=r4 // lfs f0,84(r4)
14529: 	// stw r10,64(r3)
14530: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
14531: 	// lwz r10,68(r4)
14532: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
14533: 	// stw r10,68(r3)
14534: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
14535: 	// lwz r10,72(r4)
14536: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
14537: 	// stw r10,72(r3)
14538: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
14539: 	// lwz r10,76(r4)
14540: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
14541: 	// stw r10,76(r3)
14542: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
14543: 	// lfs f0,80(r4)
14544: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
14545: 	ctx.f0.f64 = double(temp.f32);
14546: 	// stfs f0,80(r3)
14547: 	temp.f32 = float(ctx.f0.f64);
14548: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
14549: 	// lfs f0,84(r4)
14550: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
14551: 	ctx.f0.f64 = double(temp.f32);
14552: 	// stfs f0,84(r3)
14553: 	temp.f32 = float(ctx.f0.f64);
14554: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
14555: 	// lwz r10,88(r4)
14556: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
14557: 	// stw r10,88(r3)
14558: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
14559: 	// lhz r10,92(r4)
14560: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
14561: 	// sth r10,92(r3)
14562: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
14563: 	// lhz r10,94(r4)
14564: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
14565: 	// sth r10,94(r3)
14566: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
14567: 	// lfs f0,96(r4)
14568: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
14569: 	ctx.f0.f64 = double(temp.f32);
14570: 	// stfs f0,96(r3)
14571: 	temp.f32 = float(ctx.f0.f64);
14572: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
14573: 	// lbz r10,100(r4)
14574: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
14575: 	// stb r10,100(r3)
14576: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
14577: 	// lbz r10,101(r4)
14578: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
14579: 	// stb r10,101(r3)
HIT 65: dll_fcmedusa\harmonyrecomp_recomp.0.cpp:14818 sub_88B15D18 entry=14679 base=r30 // lfs f0,84(r30)
14798: 	// stw r11,64(r31)
14799: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
14800: 	// lwz r11,68(r30)
14801: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
14802: 	// stw r11,68(r31)
14803: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
14804: 	// lwz r11,72(r30)
14805: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
14806: 	// stw r11,72(r31)
14807: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
14808: 	// lwz r11,76(r30)
14809: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
14810: 	// stw r11,76(r31)
14811: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
14812: 	// lfs f0,80(r30)
14813: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
14814: 	ctx.f0.f64 = double(temp.f32);
14815: 	// stfs f0,80(r31)
14816: 	temp.f32 = float(ctx.f0.f64);
14817: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
14818: 	// lfs f0,84(r30)
14819: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
14820: 	ctx.f0.f64 = double(temp.f32);
14821: 	// stfs f0,84(r31)
14822: 	temp.f32 = float(ctx.f0.f64);
14823: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
14824: 	// lwz r11,88(r30)
14825: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
14826: 	// stw r11,88(r31)
14827: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
14828: 	// lhz r11,92(r30)
14829: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
14830: 	// sth r11,92(r31)
14831: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
14832: 	// lhz r11,94(r30)
14833: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
14834: 	// sth r11,94(r31)
14835: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
14836: 	// lfs f0,96(r30)
14837: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
14838: 	ctx.f0.f64 = double(temp.f32);
14839: 	// stfs f0,96(r31)
14840: 	temp.f32 = float(ctx.f0.f64);
14841: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
14842: 	// lbz r11,100(r30)
14843: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
14844: 	// stb r11,100(r31)
14845: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
14846: 	// lbz r11,101(r30)
14847: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
14848: 	// stb r11,101(r31)
HIT 66: dll_fcmummy\harmonyrecomp_recomp.0.cpp:14432 sub_88B95A90 entry=14294 base=r4 // lfs f0,84(r4)
14412: 	// stw r10,64(r3)
14413: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
14414: 	// lwz r10,68(r4)
14415: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
14416: 	// stw r10,68(r3)
14417: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
14418: 	// lwz r10,72(r4)
14419: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
14420: 	// stw r10,72(r3)
14421: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
14422: 	// lwz r10,76(r4)
14423: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
14424: 	// stw r10,76(r3)
14425: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
14426: 	// lfs f0,80(r4)
14427: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
14428: 	ctx.f0.f64 = double(temp.f32);
14429: 	// stfs f0,80(r3)
14430: 	temp.f32 = float(ctx.f0.f64);
14431: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
14432: 	// lfs f0,84(r4)
14433: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
14434: 	ctx.f0.f64 = double(temp.f32);
14435: 	// stfs f0,84(r3)
14436: 	temp.f32 = float(ctx.f0.f64);
14437: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
14438: 	// lwz r10,88(r4)
14439: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
14440: 	// stw r10,88(r3)
14441: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
14442: 	// lhz r10,92(r4)
14443: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
14444: 	// sth r10,92(r3)
14445: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
14446: 	// lhz r10,94(r4)
14447: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
14448: 	// sth r10,94(r3)
14449: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
14450: 	// lfs f0,96(r4)
14451: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
14452: 	ctx.f0.f64 = double(temp.f32);
14453: 	// stfs f0,96(r3)
14454: 	temp.f32 = float(ctx.f0.f64);
14455: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
14456: 	// lbz r10,100(r4)
14457: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
14458: 	// stb r10,100(r3)
14459: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
14460: 	// lbz r10,101(r4)
14461: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
14462: 	// stb r10,101(r3)
HIT 67: dll_fcmummy\harmonyrecomp_recomp.0.cpp:14701 sub_88B95C70 entry=14562 base=r30 // lfs f0,84(r30)
14681: 	// stw r11,64(r31)
14682: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
14683: 	// lwz r11,68(r30)
14684: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
14685: 	// stw r11,68(r31)
14686: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
14687: 	// lwz r11,72(r30)
14688: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
14689: 	// stw r11,72(r31)
14690: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
14691: 	// lwz r11,76(r30)
14692: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
14693: 	// stw r11,76(r31)
14694: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
14695: 	// lfs f0,80(r30)
14696: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
14697: 	ctx.f0.f64 = double(temp.f32);
14698: 	// stfs f0,80(r31)
14699: 	temp.f32 = float(ctx.f0.f64);
14700: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
14701: 	// lfs f0,84(r30)
14702: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
14703: 	ctx.f0.f64 = double(temp.f32);
14704: 	// stfs f0,84(r31)
14705: 	temp.f32 = float(ctx.f0.f64);
14706: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
14707: 	// lwz r11,88(r30)
14708: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
14709: 	// stw r11,88(r31)
14710: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
14711: 	// lhz r11,92(r30)
14712: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
14713: 	// sth r11,92(r31)
14714: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
14715: 	// lhz r11,94(r30)
14716: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
14717: 	// sth r11,94(r31)
14718: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
14719: 	// lfs f0,96(r30)
14720: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
14721: 	ctx.f0.f64 = double(temp.f32);
14722: 	// stfs f0,96(r31)
14723: 	temp.f32 = float(ctx.f0.f64);
14724: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
14725: 	// lbz r11,100(r30)
14726: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
14727: 	// stb r11,100(r31)
14728: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
14729: 	// lbz r11,101(r30)
14730: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
14731: 	// stb r11,101(r31)
HIT 68: dll_fcnomi\harmonyrecomp_recomp.0.cpp:16973 sub_88896B30 entry=16835 base=r4 // lfs f0,84(r4)
16953: 	// stw r10,64(r3)
16954: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
16955: 	// lwz r10,68(r4)
16956: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
16957: 	// stw r10,68(r3)
16958: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
16959: 	// lwz r10,72(r4)
16960: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
16961: 	// stw r10,72(r3)
16962: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
16963: 	// lwz r10,76(r4)
16964: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
16965: 	// stw r10,76(r3)
16966: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
16967: 	// lfs f0,80(r4)
16968: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
16969: 	ctx.f0.f64 = double(temp.f32);
16970: 	// stfs f0,80(r3)
16971: 	temp.f32 = float(ctx.f0.f64);
16972: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
16973: 	// lfs f0,84(r4)
16974: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
16975: 	ctx.f0.f64 = double(temp.f32);
16976: 	// stfs f0,84(r3)
16977: 	temp.f32 = float(ctx.f0.f64);
16978: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
16979: 	// lwz r10,88(r4)
16980: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
16981: 	// stw r10,88(r3)
16982: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
16983: 	// lhz r10,92(r4)
16984: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
16985: 	// sth r10,92(r3)
16986: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
16987: 	// lhz r10,94(r4)
16988: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
16989: 	// sth r10,94(r3)
16990: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
16991: 	// lfs f0,96(r4)
16992: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
16993: 	ctx.f0.f64 = double(temp.f32);
16994: 	// stfs f0,96(r3)
16995: 	temp.f32 = float(ctx.f0.f64);
16996: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
16997: 	// lbz r10,100(r4)
16998: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
16999: 	// stb r10,100(r3)
17000: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
17001: 	// lbz r10,101(r4)
17002: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
17003: 	// stb r10,101(r3)
HIT 69: dll_fcnomi\harmonyrecomp_recomp.0.cpp:17242 sub_88896D10 entry=17103 base=r30 // lfs f0,84(r30)
17222: 	// stw r11,64(r31)
17223: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
17224: 	// lwz r11,68(r30)
17225: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
17226: 	// stw r11,68(r31)
17227: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
17228: 	// lwz r11,72(r30)
17229: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
17230: 	// stw r11,72(r31)
17231: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
17232: 	// lwz r11,76(r30)
17233: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
17234: 	// stw r11,76(r31)
17235: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
17236: 	// lfs f0,80(r30)
17237: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17238: 	ctx.f0.f64 = double(temp.f32);
17239: 	// stfs f0,80(r31)
17240: 	temp.f32 = float(ctx.f0.f64);
17241: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17242: 	// lfs f0,84(r30)
17243: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17244: 	ctx.f0.f64 = double(temp.f32);
17245: 	// stfs f0,84(r31)
17246: 	temp.f32 = float(ctx.f0.f64);
17247: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17248: 	// lwz r11,88(r30)
17249: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17250: 	// stw r11,88(r31)
17251: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17252: 	// lhz r11,92(r30)
17253: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17254: 	// sth r11,92(r31)
17255: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17256: 	// lhz r11,94(r30)
17257: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17258: 	// sth r11,94(r31)
17259: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17260: 	// lfs f0,96(r30)
17261: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17262: 	ctx.f0.f64 = double(temp.f32);
17263: 	// stfs f0,96(r31)
17264: 	temp.f32 = float(ctx.f0.f64);
17265: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17266: 	// lbz r11,100(r30)
17267: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17268: 	// stb r11,100(r31)
17269: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17270: 	// lbz r11,101(r30)
17271: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17272: 	// stb r11,101(r31)
HIT 70: dll_fcpanther\harmonyrecomp_recomp.0.cpp:11716 sub_882948D8 entry=11578 base=r4 // lfs f0,84(r4)
11696: 	// stw r10,64(r3)
11697: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
11698: 	// lwz r10,68(r4)
11699: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
11700: 	// stw r10,68(r3)
11701: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
11702: 	// lwz r10,72(r4)
11703: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
11704: 	// stw r10,72(r3)
11705: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
11706: 	// lwz r10,76(r4)
11707: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
11708: 	// stw r10,76(r3)
11709: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
11710: 	// lfs f0,80(r4)
11711: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
11712: 	ctx.f0.f64 = double(temp.f32);
11713: 	// stfs f0,80(r3)
11714: 	temp.f32 = float(ctx.f0.f64);
11715: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
11716: 	// lfs f0,84(r4)
11717: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
11718: 	ctx.f0.f64 = double(temp.f32);
11719: 	// stfs f0,84(r3)
11720: 	temp.f32 = float(ctx.f0.f64);
11721: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
11722: 	// lwz r10,88(r4)
11723: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
11724: 	// stw r10,88(r3)
11725: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
11726: 	// lhz r10,92(r4)
11727: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
11728: 	// sth r10,92(r3)
11729: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
11730: 	// lhz r10,94(r4)
11731: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
11732: 	// sth r10,94(r3)
11733: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
11734: 	// lfs f0,96(r4)
11735: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
11736: 	ctx.f0.f64 = double(temp.f32);
11737: 	// stfs f0,96(r3)
11738: 	temp.f32 = float(ctx.f0.f64);
11739: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
11740: 	// lbz r10,100(r4)
11741: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
11742: 	// stb r10,100(r3)
11743: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
11744: 	// lbz r10,101(r4)
11745: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
11746: 	// stb r10,101(r3)
HIT 71: dll_fcpanther\harmonyrecomp_recomp.0.cpp:11985 sub_88294AB8 entry=11846 base=r30 // lfs f0,84(r30)
11965: 	// stw r11,64(r31)
11966: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
11967: 	// lwz r11,68(r30)
11968: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
11969: 	// stw r11,68(r31)
11970: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
11971: 	// lwz r11,72(r30)
11972: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
11973: 	// stw r11,72(r31)
11974: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
11975: 	// lwz r11,76(r30)
11976: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
11977: 	// stw r11,76(r31)
11978: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
11979: 	// lfs f0,80(r30)
11980: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
11981: 	ctx.f0.f64 = double(temp.f32);
11982: 	// stfs f0,80(r31)
11983: 	temp.f32 = float(ctx.f0.f64);
11984: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
11985: 	// lfs f0,84(r30)
11986: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
11987: 	ctx.f0.f64 = double(temp.f32);
11988: 	// stfs f0,84(r31)
11989: 	temp.f32 = float(ctx.f0.f64);
11990: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
11991: 	// lwz r11,88(r30)
11992: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
11993: 	// stw r11,88(r31)
11994: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
11995: 	// lhz r11,92(r30)
11996: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
11997: 	// sth r11,92(r31)
11998: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
11999: 	// lhz r11,94(r30)
12000: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
12001: 	// sth r11,94(r31)
12002: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
12003: 	// lfs f0,96(r30)
12004: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
12005: 	ctx.f0.f64 = double(temp.f32);
12006: 	// stfs f0,96(r31)
12007: 	temp.f32 = float(ctx.f0.f64);
12008: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
12009: 	// lbz r11,100(r30)
12010: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
12011: 	// stb r11,100(r31)
12012: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
12013: 	// lbz r11,101(r30)
12014: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
12015: 	// stb r11,101(r31)
HIT 72: dll_fcredskl\harmonyrecomp_recomp.0.cpp:10115 sub_88593E58 entry=9977 base=r4 // lfs f0,84(r4)
10095: 	// stw r10,64(r3)
10096: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
10097: 	// lwz r10,68(r4)
10098: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
10099: 	// stw r10,68(r3)
10100: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
10101: 	// lwz r10,72(r4)
10102: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
10103: 	// stw r10,72(r3)
10104: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
10105: 	// lwz r10,76(r4)
10106: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
10107: 	// stw r10,76(r3)
10108: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
10109: 	// lfs f0,80(r4)
10110: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
10111: 	ctx.f0.f64 = double(temp.f32);
10112: 	// stfs f0,80(r3)
10113: 	temp.f32 = float(ctx.f0.f64);
10114: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
10115: 	// lfs f0,84(r4)
10116: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
10117: 	ctx.f0.f64 = double(temp.f32);
10118: 	// stfs f0,84(r3)
10119: 	temp.f32 = float(ctx.f0.f64);
10120: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
10121: 	// lwz r10,88(r4)
10122: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
10123: 	// stw r10,88(r3)
10124: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
10125: 	// lhz r10,92(r4)
10126: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
10127: 	// sth r10,92(r3)
10128: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
10129: 	// lhz r10,94(r4)
10130: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
10131: 	// sth r10,94(r3)
10132: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
10133: 	// lfs f0,96(r4)
10134: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
10135: 	ctx.f0.f64 = double(temp.f32);
10136: 	// stfs f0,96(r3)
10137: 	temp.f32 = float(ctx.f0.f64);
10138: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
10139: 	// lbz r10,100(r4)
10140: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
10141: 	// stb r10,100(r3)
10142: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
10143: 	// lbz r10,101(r4)
10144: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
10145: 	// stb r10,101(r3)
HIT 73: dll_fcredskl\harmonyrecomp_recomp.0.cpp:10384 sub_88594038 entry=10245 base=r30 // lfs f0,84(r30)
10364: 	// stw r11,64(r31)
10365: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
10366: 	// lwz r11,68(r30)
10367: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
10368: 	// stw r11,68(r31)
10369: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
10370: 	// lwz r11,72(r30)
10371: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
10372: 	// stw r11,72(r31)
10373: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
10374: 	// lwz r11,76(r30)
10375: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
10376: 	// stw r11,76(r31)
10377: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
10378: 	// lfs f0,80(r30)
10379: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
10380: 	ctx.f0.f64 = double(temp.f32);
10381: 	// stfs f0,80(r31)
10382: 	temp.f32 = float(ctx.f0.f64);
10383: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
10384: 	// lfs f0,84(r30)
10385: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
10386: 	ctx.f0.f64 = double(temp.f32);
10387: 	// stfs f0,84(r31)
10388: 	temp.f32 = float(ctx.f0.f64);
10389: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
10390: 	// lwz r11,88(r30)
10391: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
10392: 	// stw r11,88(r31)
10393: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
10394: 	// lhz r11,92(r30)
10395: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
10396: 	// sth r11,92(r31)
10397: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
10398: 	// lhz r11,94(r30)
10399: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
10400: 	// sth r11,94(r31)
10401: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
10402: 	// lfs f0,96(r30)
10403: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
10404: 	ctx.f0.f64 = double(temp.f32);
10405: 	// stfs f0,96(r31)
10406: 	temp.f32 = float(ctx.f0.f64);
10407: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
10408: 	// lbz r11,100(r30)
10409: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
10410: 	// stb r11,100(r31)
10411: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
10412: 	// lbz r11,101(r30)
10413: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
10414: 	// stb r11,101(r31)
HIT 74: dll_fcskl\harmonyrecomp_recomp.0.cpp:13026 sub_88515158 entry=12888 base=r4 // lfs f0,84(r4)
13006: 	// stw r10,64(r3)
13007: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
13008: 	// lwz r10,68(r4)
13009: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
13010: 	// stw r10,68(r3)
13011: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
13012: 	// lwz r10,72(r4)
13013: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
13014: 	// stw r10,72(r3)
13015: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
13016: 	// lwz r10,76(r4)
13017: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
13018: 	// stw r10,76(r3)
13019: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
13020: 	// lfs f0,80(r4)
13021: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
13022: 	ctx.f0.f64 = double(temp.f32);
13023: 	// stfs f0,80(r3)
13024: 	temp.f32 = float(ctx.f0.f64);
13025: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
13026: 	// lfs f0,84(r4)
13027: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
13028: 	ctx.f0.f64 = double(temp.f32);
13029: 	// stfs f0,84(r3)
13030: 	temp.f32 = float(ctx.f0.f64);
13031: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
13032: 	// lwz r10,88(r4)
13033: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
13034: 	// stw r10,88(r3)
13035: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
13036: 	// lhz r10,92(r4)
13037: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
13038: 	// sth r10,92(r3)
13039: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
13040: 	// lhz r10,94(r4)
13041: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
13042: 	// sth r10,94(r3)
13043: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
13044: 	// lfs f0,96(r4)
13045: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
13046: 	ctx.f0.f64 = double(temp.f32);
13047: 	// stfs f0,96(r3)
13048: 	temp.f32 = float(ctx.f0.f64);
13049: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
13050: 	// lbz r10,100(r4)
13051: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
13052: 	// stb r10,100(r3)
13053: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
13054: 	// lbz r10,101(r4)
13055: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
13056: 	// stb r10,101(r3)
HIT 75: dll_fcskl\harmonyrecomp_recomp.0.cpp:13295 sub_88515338 entry=13156 base=r30 // lfs f0,84(r30)
13275: 	// stw r11,64(r31)
13276: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
13277: 	// lwz r11,68(r30)
13278: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
13279: 	// stw r11,68(r31)
13280: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
13281: 	// lwz r11,72(r30)
13282: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
13283: 	// stw r11,72(r31)
13284: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
13285: 	// lwz r11,76(r30)
13286: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
13287: 	// stw r11,76(r31)
13288: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
13289: 	// lfs f0,80(r30)
13290: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
13291: 	ctx.f0.f64 = double(temp.f32);
13292: 	// stfs f0,80(r31)
13293: 	temp.f32 = float(ctx.f0.f64);
13294: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
13295: 	// lfs f0,84(r30)
13296: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
13297: 	ctx.f0.f64 = double(temp.f32);
13298: 	// stfs f0,84(r31)
13299: 	temp.f32 = float(ctx.f0.f64);
13300: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
13301: 	// lwz r11,88(r30)
13302: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
13303: 	// stw r11,88(r31)
13304: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
13305: 	// lhz r11,92(r30)
13306: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
13307: 	// sth r11,92(r31)
13308: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
13309: 	// lhz r11,94(r30)
13310: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
13311: 	// sth r11,94(r31)
13312: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
13313: 	// lfs f0,96(r30)
13314: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
13315: 	ctx.f0.f64 = double(temp.f32);
13316: 	// stfs f0,96(r31)
13317: 	temp.f32 = float(ctx.f0.f64);
13318: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
13319: 	// lbz r11,100(r30)
13320: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
13321: 	// stb r11,100(r31)
13322: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
13323: 	// lbz r11,101(r30)
13324: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
13325: 	// stb r11,101(r31)
HIT 76: dll_fcwhitedra\harmonyrecomp_recomp.0.cpp:13007 sub_88615158 entry=12869 base=r4 // lfs f0,84(r4)
12987: 	// stw r10,64(r3)
12988: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
12989: 	// lwz r10,68(r4)
12990: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
12991: 	// stw r10,68(r3)
12992: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
12993: 	// lwz r10,72(r4)
12994: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
12995: 	// stw r10,72(r3)
12996: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
12997: 	// lwz r10,76(r4)
12998: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
12999: 	// stw r10,76(r3)
13000: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
13001: 	// lfs f0,80(r4)
13002: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
13003: 	ctx.f0.f64 = double(temp.f32);
13004: 	// stfs f0,80(r3)
13005: 	temp.f32 = float(ctx.f0.f64);
13006: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
13007: 	// lfs f0,84(r4)
13008: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
13009: 	ctx.f0.f64 = double(temp.f32);
13010: 	// stfs f0,84(r3)
13011: 	temp.f32 = float(ctx.f0.f64);
13012: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
13013: 	// lwz r10,88(r4)
13014: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
13015: 	// stw r10,88(r3)
13016: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
13017: 	// lhz r10,92(r4)
13018: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
13019: 	// sth r10,92(r3)
13020: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
13021: 	// lhz r10,94(r4)
13022: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
13023: 	// sth r10,94(r3)
13024: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
13025: 	// lfs f0,96(r4)
13026: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
13027: 	ctx.f0.f64 = double(temp.f32);
13028: 	// stfs f0,96(r3)
13029: 	temp.f32 = float(ctx.f0.f64);
13030: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
13031: 	// lbz r10,100(r4)
13032: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
13033: 	// stb r10,100(r3)
13034: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
13035: 	// lbz r10,101(r4)
13036: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
13037: 	// stb r10,101(r3)
HIT 77: dll_fcwhitedra\harmonyrecomp_recomp.0.cpp:13276 sub_88615338 entry=13137 base=r30 // lfs f0,84(r30)
13256: 	// stw r11,64(r31)
13257: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
13258: 	// lwz r11,68(r30)
13259: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
13260: 	// stw r11,68(r31)
13261: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
13262: 	// lwz r11,72(r30)
13263: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
13264: 	// stw r11,72(r31)
13265: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
13266: 	// lwz r11,76(r30)
13267: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
13268: 	// stw r11,76(r31)
13269: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
13270: 	// lfs f0,80(r30)
13271: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
13272: 	ctx.f0.f64 = double(temp.f32);
13273: 	// stfs f0,80(r31)
13274: 	temp.f32 = float(ctx.f0.f64);
13275: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
13276: 	// lfs f0,84(r30)
13277: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
13278: 	ctx.f0.f64 = double(temp.f32);
13279: 	// stfs f0,84(r31)
13280: 	temp.f32 = float(ctx.f0.f64);
13281: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
13282: 	// lwz r11,88(r30)
13283: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
13284: 	// stw r11,88(r31)
13285: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
13286: 	// lhz r11,92(r30)
13287: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
13288: 	// sth r11,92(r31)
13289: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
13290: 	// lhz r11,94(r30)
13291: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
13292: 	// sth r11,94(r31)
13293: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
13294: 	// lfs f0,96(r30)
13295: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
13296: 	ctx.f0.f64 = double(temp.f32);
13297: 	// stfs f0,96(r31)
13298: 	temp.f32 = float(ctx.f0.f64);
13299: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
13300: 	// lbz r11,100(r30)
13301: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
13302: 	// stb r11,100(r31)
13303: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
13304: 	// lbz r11,101(r30)
13305: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
13306: 	// stb r11,101(r31)
HIT 78: dll_fczombi\harmonyrecomp_recomp.0.cpp:11796 sub_88414948 entry=11658 base=r4 // lfs f0,84(r4)
11776: 	// stw r10,64(r3)
11777: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
11778: 	// lwz r10,68(r4)
11779: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
11780: 	// stw r10,68(r3)
11781: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
11782: 	// lwz r10,72(r4)
11783: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
11784: 	// stw r10,72(r3)
11785: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
11786: 	// lwz r10,76(r4)
11787: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
11788: 	// stw r10,76(r3)
11789: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
11790: 	// lfs f0,80(r4)
11791: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
11792: 	ctx.f0.f64 = double(temp.f32);
11793: 	// stfs f0,80(r3)
11794: 	temp.f32 = float(ctx.f0.f64);
11795: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
11796: 	// lfs f0,84(r4)
11797: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
11798: 	ctx.f0.f64 = double(temp.f32);
11799: 	// stfs f0,84(r3)
11800: 	temp.f32 = float(ctx.f0.f64);
11801: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
11802: 	// lwz r10,88(r4)
11803: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
11804: 	// stw r10,88(r3)
11805: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
11806: 	// lhz r10,92(r4)
11807: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
11808: 	// sth r10,92(r3)
11809: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
11810: 	// lhz r10,94(r4)
11811: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
11812: 	// sth r10,94(r3)
11813: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
11814: 	// lfs f0,96(r4)
11815: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
11816: 	ctx.f0.f64 = double(temp.f32);
11817: 	// stfs f0,96(r3)
11818: 	temp.f32 = float(ctx.f0.f64);
11819: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
11820: 	// lbz r10,100(r4)
11821: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
11822: 	// stb r10,100(r3)
11823: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
11824: 	// lbz r10,101(r4)
11825: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
11826: 	// stb r10,101(r3)
HIT 79: dll_fczombi\harmonyrecomp_recomp.0.cpp:12065 sub_88414B28 entry=11926 base=r30 // lfs f0,84(r30)
12045: 	// stw r11,64(r31)
12046: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
12047: 	// lwz r11,68(r30)
12048: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
12049: 	// stw r11,68(r31)
12050: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
12051: 	// lwz r11,72(r30)
12052: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
12053: 	// stw r11,72(r31)
12054: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
12055: 	// lwz r11,76(r30)
12056: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
12057: 	// stw r11,76(r31)
12058: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
12059: 	// lfs f0,80(r30)
12060: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
12061: 	ctx.f0.f64 = double(temp.f32);
12062: 	// stfs f0,80(r31)
12063: 	temp.f32 = float(ctx.f0.f64);
12064: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
12065: 	// lfs f0,84(r30)
12066: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
12067: 	ctx.f0.f64 = double(temp.f32);
12068: 	// stfs f0,84(r31)
12069: 	temp.f32 = float(ctx.f0.f64);
12070: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
12071: 	// lwz r11,88(r30)
12072: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
12073: 	// stw r11,88(r31)
12074: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
12075: 	// lhz r11,92(r30)
12076: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
12077: 	// sth r11,92(r31)
12078: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
12079: 	// lhz r11,94(r30)
12080: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
12081: 	// sth r11,94(r31)
12082: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
12083: 	// lfs f0,96(r30)
12084: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
12085: 	ctx.f0.f64 = double(temp.f32);
12086: 	// stfs f0,96(r31)
12087: 	temp.f32 = float(ctx.f0.f64);
12088: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
12089: 	// lbz r11,100(r30)
12090: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
12091: 	// stb r11,100(r31)
12092: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
12093: 	// lbz r11,101(r30)
12094: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
12095: 	// stb r11,101(r31)
HIT 80: dll_fudokugan\harmonyrecomp_recomp.0.cpp:19867 sub_89197E80 entry=19729 base=r4 // lfs f0,84(r4)
19847: 	// stw r10,64(r3)
19848: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
19849: 	// lwz r10,68(r4)
19850: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
19851: 	// stw r10,68(r3)
19852: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
19853: 	// lwz r10,72(r4)
19854: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
19855: 	// stw r10,72(r3)
19856: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
19857: 	// lwz r10,76(r4)
19858: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
19859: 	// stw r10,76(r3)
19860: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
19861: 	// lfs f0,80(r4)
19862: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
19863: 	ctx.f0.f64 = double(temp.f32);
19864: 	// stfs f0,80(r3)
19865: 	temp.f32 = float(ctx.f0.f64);
19866: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
19867: 	// lfs f0,84(r4)
19868: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
19869: 	ctx.f0.f64 = double(temp.f32);
19870: 	// stfs f0,84(r3)
19871: 	temp.f32 = float(ctx.f0.f64);
19872: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
19873: 	// lwz r10,88(r4)
19874: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
19875: 	// stw r10,88(r3)
19876: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
19877: 	// lhz r10,92(r4)
19878: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
19879: 	// sth r10,92(r3)
19880: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
19881: 	// lhz r10,94(r4)
19882: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
19883: 	// sth r10,94(r3)
19884: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
19885: 	// lfs f0,96(r4)
19886: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
19887: 	ctx.f0.f64 = double(temp.f32);
19888: 	// stfs f0,96(r3)
19889: 	temp.f32 = float(ctx.f0.f64);
19890: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
19891: 	// lbz r10,100(r4)
19892: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
19893: 	// stb r10,100(r3)
19894: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
19895: 	// lbz r10,101(r4)
19896: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
19897: 	// stb r10,101(r3)
HIT 81: dll_fudokugan\harmonyrecomp_recomp.0.cpp:20136 sub_89198060 entry=19997 base=r30 // lfs f0,84(r30)
20116: 	// stw r11,64(r31)
20117: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
20118: 	// lwz r11,68(r30)
20119: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
20120: 	// stw r11,68(r31)
20121: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
20122: 	// lwz r11,72(r30)
20123: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
20124: 	// stw r11,72(r31)
20125: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
20126: 	// lwz r11,76(r30)
20127: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
20128: 	// stw r11,76(r31)
20129: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
20130: 	// lfs f0,80(r30)
20131: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
20132: 	ctx.f0.f64 = double(temp.f32);
20133: 	// stfs f0,80(r31)
20134: 	temp.f32 = float(ctx.f0.f64);
20135: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
20136: 	// lfs f0,84(r30)
20137: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
20138: 	ctx.f0.f64 = double(temp.f32);
20139: 	// stfs f0,84(r31)
20140: 	temp.f32 = float(ctx.f0.f64);
20141: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
20142: 	// lwz r11,88(r30)
20143: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
20144: 	// stw r11,88(r31)
20145: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
20146: 	// lhz r11,92(r30)
20147: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
20148: 	// sth r11,92(r31)
20149: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
20150: 	// lhz r11,94(r30)
20151: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
20152: 	// sth r11,94(r31)
20153: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
20154: 	// lfs f0,96(r30)
20155: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
20156: 	ctx.f0.f64 = double(temp.f32);
20157: 	// stfs f0,96(r31)
20158: 	temp.f32 = float(ctx.f0.f64);
20159: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
20160: 	// lbz r11,100(r30)
20161: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
20162: 	// stb r11,100(r31)
20163: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
20164: 	// lbz r11,101(r30)
20165: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
20166: 	// stb r11,101(r31)
HIT 82: dll_fufugubara\harmonyrecomp_recomp.0.cpp:12682 sub_88E94F88 entry=12544 base=r4 // lfs f0,84(r4)
12662: 	// stw r10,64(r3)
12663: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
12664: 	// lwz r10,68(r4)
12665: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
12666: 	// stw r10,68(r3)
12667: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
12668: 	// lwz r10,72(r4)
12669: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
12670: 	// stw r10,72(r3)
12671: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
12672: 	// lwz r10,76(r4)
12673: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
12674: 	// stw r10,76(r3)
12675: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
12676: 	// lfs f0,80(r4)
12677: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
12678: 	ctx.f0.f64 = double(temp.f32);
12679: 	// stfs f0,80(r3)
12680: 	temp.f32 = float(ctx.f0.f64);
12681: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
12682: 	// lfs f0,84(r4)
12683: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
12684: 	ctx.f0.f64 = double(temp.f32);
12685: 	// stfs f0,84(r3)
12686: 	temp.f32 = float(ctx.f0.f64);
12687: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
12688: 	// lwz r10,88(r4)
12689: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
12690: 	// stw r10,88(r3)
12691: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
12692: 	// lhz r10,92(r4)
12693: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
12694: 	// sth r10,92(r3)
12695: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
12696: 	// lhz r10,94(r4)
12697: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
12698: 	// sth r10,94(r3)
12699: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
12700: 	// lfs f0,96(r4)
12701: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
12702: 	ctx.f0.f64 = double(temp.f32);
12703: 	// stfs f0,96(r3)
12704: 	temp.f32 = float(ctx.f0.f64);
12705: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
12706: 	// lbz r10,100(r4)
12707: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
12708: 	// stb r10,100(r3)
12709: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
12710: 	// lbz r10,101(r4)
12711: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
12712: 	// stb r10,101(r3)
HIT 83: dll_fufugubara\harmonyrecomp_recomp.0.cpp:12951 sub_88E95168 entry=12812 base=r30 // lfs f0,84(r30)
12931: 	// stw r11,64(r31)
12932: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
12933: 	// lwz r11,68(r30)
12934: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
12935: 	// stw r11,68(r31)
12936: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
12937: 	// lwz r11,72(r30)
12938: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
12939: 	// stw r11,72(r31)
12940: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
12941: 	// lwz r11,76(r30)
12942: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
12943: 	// stw r11,76(r31)
12944: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
12945: 	// lfs f0,80(r30)
12946: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
12947: 	ctx.f0.f64 = double(temp.f32);
12948: 	// stfs f0,80(r31)
12949: 	temp.f32 = float(ctx.f0.f64);
12950: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
12951: 	// lfs f0,84(r30)
12952: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
12953: 	ctx.f0.f64 = double(temp.f32);
12954: 	// stfs f0,84(r31)
12955: 	temp.f32 = float(ctx.f0.f64);
12956: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
12957: 	// lwz r11,88(r30)
12958: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
12959: 	// stw r11,88(r31)
12960: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
12961: 	// lhz r11,92(r30)
12962: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
12963: 	// sth r11,92(r31)
12964: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
12965: 	// lhz r11,94(r30)
12966: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
12967: 	// sth r11,94(r31)
12968: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
12969: 	// lfs f0,96(r30)
12970: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
12971: 	ctx.f0.f64 = double(temp.f32);
12972: 	// stfs f0,96(r31)
12973: 	temp.f32 = float(ctx.f0.f64);
12974: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
12975: 	// lbz r11,100(r30)
12976: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
12977: 	// stb r11,100(r31)
12978: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
12979: 	// lbz r11,101(r30)
12980: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
12981: 	// stb r11,101(r31)
HIT 84: dll_fuhannya\harmonyrecomp_recomp.0.cpp:10934 sub_89014390 entry=10796 base=r4 // lfs f0,84(r4)
10914: 	// stw r10,64(r3)
10915: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
10916: 	// lwz r10,68(r4)
10917: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
10918: 	// stw r10,68(r3)
10919: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
10920: 	// lwz r10,72(r4)
10921: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
10922: 	// stw r10,72(r3)
10923: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
10924: 	// lwz r10,76(r4)
10925: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
10926: 	// stw r10,76(r3)
10927: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
10928: 	// lfs f0,80(r4)
10929: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
10930: 	ctx.f0.f64 = double(temp.f32);
10931: 	// stfs f0,80(r3)
10932: 	temp.f32 = float(ctx.f0.f64);
10933: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
10934: 	// lfs f0,84(r4)
10935: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
10936: 	ctx.f0.f64 = double(temp.f32);
10937: 	// stfs f0,84(r3)
10938: 	temp.f32 = float(ctx.f0.f64);
10939: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
10940: 	// lwz r10,88(r4)
10941: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
10942: 	// stw r10,88(r3)
10943: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
10944: 	// lhz r10,92(r4)
10945: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
10946: 	// sth r10,92(r3)
10947: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
10948: 	// lhz r10,94(r4)
10949: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
10950: 	// sth r10,94(r3)
10951: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
10952: 	// lfs f0,96(r4)
10953: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
10954: 	ctx.f0.f64 = double(temp.f32);
10955: 	// stfs f0,96(r3)
10956: 	temp.f32 = float(ctx.f0.f64);
10957: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
10958: 	// lbz r10,100(r4)
10959: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
10960: 	// stb r10,100(r3)
10961: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
10962: 	// lbz r10,101(r4)
10963: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
10964: 	// stb r10,101(r3)
HIT 85: dll_fuhannya\harmonyrecomp_recomp.0.cpp:11203 sub_89014570 entry=11064 base=r30 // lfs f0,84(r30)
11183: 	// stw r11,64(r31)
11184: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
11185: 	// lwz r11,68(r30)
11186: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
11187: 	// stw r11,68(r31)
11188: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
11189: 	// lwz r11,72(r30)
11190: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
11191: 	// stw r11,72(r31)
11192: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
11193: 	// lwz r11,76(r30)
11194: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
11195: 	// stw r11,76(r31)
11196: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
11197: 	// lfs f0,80(r30)
11198: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
11199: 	ctx.f0.f64 = double(temp.f32);
11200: 	// stfs f0,80(r31)
11201: 	temp.f32 = float(ctx.f0.f64);
11202: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
11203: 	// lfs f0,84(r30)
11204: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
11205: 	ctx.f0.f64 = double(temp.f32);
11206: 	// stfs f0,84(r31)
11207: 	temp.f32 = float(ctx.f0.f64);
11208: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
11209: 	// lwz r11,88(r30)
11210: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
11211: 	// stw r11,88(r31)
11212: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
11213: 	// lhz r11,92(r30)
11214: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
11215: 	// sth r11,92(r31)
11216: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
11217: 	// lhz r11,94(r30)
11218: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
11219: 	// sth r11,94(r31)
11220: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
11221: 	// lfs f0,96(r30)
11222: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
11223: 	ctx.f0.f64 = double(temp.f32);
11224: 	// stfs f0,96(r31)
11225: 	temp.f32 = float(ctx.f0.f64);
11226: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
11227: 	// lbz r11,100(r30)
11228: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
11229: 	// stb r11,100(r31)
11230: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
11231: 	// lbz r11,101(r30)
11232: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
11233: 	// stb r11,101(r31)
HIT 86: dll_fuhbsr\harmonyrecomp_recomp.0.cpp:11992 sub_89314AE0 entry=11853 base=r30 // lfs f0,84(r30)
11972: 	// stw r11,64(r31)
11973: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
11974: 	// lwz r11,68(r30)
11975: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
11976: 	// stw r11,68(r31)
11977: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
11978: 	// lwz r11,72(r30)
11979: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
11980: 	// stw r11,72(r31)
11981: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
11982: 	// lwz r11,76(r30)
11983: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
11984: 	// stw r11,76(r31)
11985: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
11986: 	// lfs f0,80(r30)
11987: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
11988: 	ctx.f0.f64 = double(temp.f32);
11989: 	// stfs f0,80(r31)
11990: 	temp.f32 = float(ctx.f0.f64);
11991: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
11992: 	// lfs f0,84(r30)
11993: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
11994: 	ctx.f0.f64 = double(temp.f32);
11995: 	// stfs f0,84(r31)
11996: 	temp.f32 = float(ctx.f0.f64);
11997: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
11998: 	// lwz r11,88(r30)
11999: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
12000: 	// stw r11,88(r31)
12001: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
12002: 	// lhz r11,92(r30)
12003: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
12004: 	// sth r11,92(r31)
12005: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
12006: 	// lhz r11,94(r30)
12007: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
12008: 	// sth r11,94(r31)
12009: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
12010: 	// lfs f0,96(r30)
12011: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
12012: 	ctx.f0.f64 = double(temp.f32);
12013: 	// stfs f0,96(r31)
12014: 	temp.f32 = float(ctx.f0.f64);
12015: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
12016: 	// lbz r11,100(r30)
12017: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
12018: 	// stb r11,100(r31)
12019: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
12020: 	// lbz r11,101(r30)
12021: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
12022: 	// stb r11,101(r31)
HIT 87: dll_fuhbsr\harmonyrecomp_recomp.0.cpp:12198 sub_89314C58 entry=12059 base=r30 // lfs f0,84(r30)
12178: 	// stw r11,64(r31)
12179: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
12180: 	// lwz r11,68(r30)
12181: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
12182: 	// stw r11,68(r31)
12183: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
12184: 	// lwz r11,72(r30)
12185: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
12186: 	// stw r11,72(r31)
12187: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
12188: 	// lwz r11,76(r30)
12189: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
12190: 	// stw r11,76(r31)
12191: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
12192: 	// lfs f0,80(r30)
12193: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
12194: 	ctx.f0.f64 = double(temp.f32);
12195: 	// stfs f0,80(r31)
12196: 	temp.f32 = float(ctx.f0.f64);
12197: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
12198: 	// lfs f0,84(r30)
12199: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
12200: 	ctx.f0.f64 = double(temp.f32);
12201: 	// stfs f0,84(r31)
12202: 	temp.f32 = float(ctx.f0.f64);
12203: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
12204: 	// lwz r11,88(r30)
12205: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
12206: 	// stw r11,88(r31)
12207: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
12208: 	// lhz r11,92(r30)
12209: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
12210: 	// sth r11,92(r31)
12211: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
12212: 	// lhz r11,94(r30)
12213: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
12214: 	// sth r11,94(r31)
12215: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
12216: 	// lfs f0,96(r30)
12217: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
12218: 	ctx.f0.f64 = double(temp.f32);
12219: 	// stfs f0,96(r31)
12220: 	temp.f32 = float(ctx.f0.f64);
12221: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
12222: 	// lbz r11,100(r30)
12223: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
12224: 	// stb r11,100(r31)
12225: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
12226: 	// lbz r11,101(r30)
12227: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
12228: 	// stb r11,101(r31)
HIT 88: dll_fuhiguruma\harmonyrecomp_recomp.0.cpp:12488 sub_89114DC0 entry=12350 base=r4 // lfs f0,84(r4)
12468: 	// stw r10,64(r3)
12469: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
12470: 	// lwz r10,68(r4)
12471: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
12472: 	// stw r10,68(r3)
12473: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
12474: 	// lwz r10,72(r4)
12475: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
12476: 	// stw r10,72(r3)
12477: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
12478: 	// lwz r10,76(r4)
12479: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
12480: 	// stw r10,76(r3)
12481: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
12482: 	// lfs f0,80(r4)
12483: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
12484: 	ctx.f0.f64 = double(temp.f32);
12485: 	// stfs f0,80(r3)
12486: 	temp.f32 = float(ctx.f0.f64);
12487: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
12488: 	// lfs f0,84(r4)
12489: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
12490: 	ctx.f0.f64 = double(temp.f32);
12491: 	// stfs f0,84(r3)
12492: 	temp.f32 = float(ctx.f0.f64);
12493: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
12494: 	// lwz r10,88(r4)
12495: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
12496: 	// stw r10,88(r3)
12497: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
12498: 	// lhz r10,92(r4)
12499: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
12500: 	// sth r10,92(r3)
12501: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
12502: 	// lhz r10,94(r4)
12503: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
12504: 	// sth r10,94(r3)
12505: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
12506: 	// lfs f0,96(r4)
12507: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
12508: 	ctx.f0.f64 = double(temp.f32);
12509: 	// stfs f0,96(r3)
12510: 	temp.f32 = float(ctx.f0.f64);
12511: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
12512: 	// lbz r10,100(r4)
12513: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
12514: 	// stb r10,100(r3)
12515: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
12516: 	// lbz r10,101(r4)
12517: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
12518: 	// stb r10,101(r3)
HIT 89: dll_fuhiguruma\harmonyrecomp_recomp.0.cpp:12757 sub_89114FA0 entry=12618 base=r30 // lfs f0,84(r30)
12737: 	// stw r11,64(r31)
12738: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
12739: 	// lwz r11,68(r30)
12740: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
12741: 	// stw r11,68(r31)
12742: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
12743: 	// lwz r11,72(r30)
12744: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
12745: 	// stw r11,72(r31)
12746: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
12747: 	// lwz r11,76(r30)
12748: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
12749: 	// stw r11,76(r31)
12750: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
12751: 	// lfs f0,80(r30)
12752: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
12753: 	ctx.f0.f64 = double(temp.f32);
12754: 	// stfs f0,80(r31)
12755: 	temp.f32 = float(ctx.f0.f64);
12756: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
12757: 	// lfs f0,84(r30)
12758: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
12759: 	ctx.f0.f64 = double(temp.f32);
12760: 	// stfs f0,84(r31)
12761: 	temp.f32 = float(ctx.f0.f64);
12762: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
12763: 	// lwz r11,88(r30)
12764: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
12765: 	// stw r11,88(r31)
12766: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
12767: 	// lhz r11,92(r30)
12768: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
12769: 	// sth r11,92(r31)
12770: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
12771: 	// lhz r11,94(r30)
12772: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
12773: 	// sth r11,94(r31)
12774: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
12775: 	// lfs f0,96(r30)
12776: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
12777: 	ctx.f0.f64 = double(temp.f32);
12778: 	// stfs f0,96(r31)
12779: 	temp.f32 = float(ctx.f0.f64);
12780: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
12781: 	// lbz r11,100(r30)
12782: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
12783: 	// stb r11,100(r31)
12784: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
12785: 	// lbz r11,101(r30)
12786: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
12787: 	// stb r11,101(r31)
HIT 90: dll_fuhisyouka\harmonyrecomp_recomp.0.cpp:12171 sub_88F94C10 entry=12033 base=r4 // lfs f0,84(r4)
12151: 	// stw r10,64(r3)
12152: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
12153: 	// lwz r10,68(r4)
12154: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
12155: 	// stw r10,68(r3)
12156: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
12157: 	// lwz r10,72(r4)
12158: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
12159: 	// stw r10,72(r3)
12160: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
12161: 	// lwz r10,76(r4)
12162: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
12163: 	// stw r10,76(r3)
12164: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
12165: 	// lfs f0,80(r4)
12166: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
12167: 	ctx.f0.f64 = double(temp.f32);
12168: 	// stfs f0,80(r3)
12169: 	temp.f32 = float(ctx.f0.f64);
12170: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
12171: 	// lfs f0,84(r4)
12172: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
12173: 	ctx.f0.f64 = double(temp.f32);
12174: 	// stfs f0,84(r3)
12175: 	temp.f32 = float(ctx.f0.f64);
12176: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
12177: 	// lwz r10,88(r4)
12178: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
12179: 	// stw r10,88(r3)
12180: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
12181: 	// lhz r10,92(r4)
12182: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
12183: 	// sth r10,92(r3)
12184: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
12185: 	// lhz r10,94(r4)
12186: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
12187: 	// sth r10,94(r3)
12188: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
12189: 	// lfs f0,96(r4)
12190: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
12191: 	ctx.f0.f64 = double(temp.f32);
12192: 	// stfs f0,96(r3)
12193: 	temp.f32 = float(ctx.f0.f64);
12194: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
12195: 	// lbz r10,100(r4)
12196: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
12197: 	// stb r10,100(r3)
12198: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
12199: 	// lbz r10,101(r4)
12200: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
12201: 	// stb r10,101(r3)
HIT 91: dll_fuhisyouka\harmonyrecomp_recomp.0.cpp:12440 sub_88F94DF0 entry=12301 base=r30 // lfs f0,84(r30)
12420: 	// stw r11,64(r31)
12421: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
12422: 	// lwz r11,68(r30)
12423: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
12424: 	// stw r11,68(r31)
12425: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
12426: 	// lwz r11,72(r30)
12427: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
12428: 	// stw r11,72(r31)
12429: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
12430: 	// lwz r11,76(r30)
12431: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
12432: 	// stw r11,76(r31)
12433: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
12434: 	// lfs f0,80(r30)
12435: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
12436: 	ctx.f0.f64 = double(temp.f32);
12437: 	// stfs f0,80(r31)
12438: 	temp.f32 = float(ctx.f0.f64);
12439: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
12440: 	// lfs f0,84(r30)
12441: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
12442: 	ctx.f0.f64 = double(temp.f32);
12443: 	// stfs f0,84(r31)
12444: 	temp.f32 = float(ctx.f0.f64);
12445: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
12446: 	// lwz r11,88(r30)
12447: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
12448: 	// stw r11,88(r31)
12449: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
12450: 	// lhz r11,92(r30)
12451: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
12452: 	// sth r11,92(r31)
12453: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
12454: 	// lhz r11,94(r30)
12455: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
12456: 	// sth r11,94(r31)
12457: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
12458: 	// lfs f0,96(r30)
12459: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
12460: 	ctx.f0.f64 = double(temp.f32);
12461: 	// stfs f0,96(r31)
12462: 	temp.f32 = float(ctx.f0.f64);
12463: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
12464: 	// lbz r11,100(r30)
12465: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
12466: 	// stb r11,100(r31)
12467: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
12468: 	// lbz r11,101(r30)
12469: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
12470: 	// stb r11,101(r31)
HIT 92: dll_fuketsugan\harmonyrecomp_recomp.0.cpp:14687 sub_89095C40 entry=14549 base=r4 // lfs f0,84(r4)
14667: 	// stw r10,64(r3)
14668: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
14669: 	// lwz r10,68(r4)
14670: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
14671: 	// stw r10,68(r3)
14672: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
14673: 	// lwz r10,72(r4)
14674: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
14675: 	// stw r10,72(r3)
14676: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
14677: 	// lwz r10,76(r4)
14678: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
14679: 	// stw r10,76(r3)
14680: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
14681: 	// lfs f0,80(r4)
14682: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
14683: 	ctx.f0.f64 = double(temp.f32);
14684: 	// stfs f0,80(r3)
14685: 	temp.f32 = float(ctx.f0.f64);
14686: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
14687: 	// lfs f0,84(r4)
14688: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
14689: 	ctx.f0.f64 = double(temp.f32);
14690: 	// stfs f0,84(r3)
14691: 	temp.f32 = float(ctx.f0.f64);
14692: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
14693: 	// lwz r10,88(r4)
14694: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
14695: 	// stw r10,88(r3)
14696: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
14697: 	// lhz r10,92(r4)
14698: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
14699: 	// sth r10,92(r3)
14700: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
14701: 	// lhz r10,94(r4)
14702: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
14703: 	// sth r10,94(r3)
14704: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
14705: 	// lfs f0,96(r4)
14706: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
14707: 	ctx.f0.f64 = double(temp.f32);
14708: 	// stfs f0,96(r3)
14709: 	temp.f32 = float(ctx.f0.f64);
14710: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
14711: 	// lbz r10,100(r4)
14712: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
14713: 	// stb r10,100(r3)
14714: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
14715: 	// lbz r10,101(r4)
14716: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
14717: 	// stb r10,101(r3)
HIT 93: dll_fuketsugan\harmonyrecomp_recomp.0.cpp:14956 sub_89095E20 entry=14817 base=r30 // lfs f0,84(r30)
14936: 	// stw r11,64(r31)
14937: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
14938: 	// lwz r11,68(r30)
14939: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
14940: 	// stw r11,68(r31)
14941: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
14942: 	// lwz r11,72(r30)
14943: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
14944: 	// stw r11,72(r31)
14945: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
14946: 	// lwz r11,76(r30)
14947: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
14948: 	// stw r11,76(r31)
14949: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
14950: 	// lfs f0,80(r30)
14951: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
14952: 	ctx.f0.f64 = double(temp.f32);
14953: 	// stfs f0,80(r31)
14954: 	temp.f32 = float(ctx.f0.f64);
14955: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
14956: 	// lfs f0,84(r30)
14957: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
14958: 	ctx.f0.f64 = double(temp.f32);
14959: 	// stfs f0,84(r31)
14960: 	temp.f32 = float(ctx.f0.f64);
14961: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
14962: 	// lwz r11,88(r30)
14963: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
14964: 	// stw r11,88(r31)
14965: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
14966: 	// lhz r11,92(r30)
14967: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
14968: 	// sth r11,92(r31)
14969: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
14970: 	// lhz r11,94(r30)
14971: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
14972: 	// sth r11,94(r31)
14973: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
14974: 	// lfs f0,96(r30)
14975: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
14976: 	ctx.f0.f64 = double(temp.f32);
14977: 	// stfs f0,96(r31)
14978: 	temp.f32 = float(ctx.f0.f64);
14979: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
14980: 	// lbz r11,100(r30)
14981: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
14982: 	// stb r11,100(r31)
14983: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
14984: 	// lbz r11,101(r30)
14985: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
14986: 	// stb r11,101(r31)
HIT 94: dll_fukyokotsu\harmonyrecomp_recomp.0.cpp:19380 sub_89217BC8 entry=19242 base=r4 // lfs f0,84(r4)
19360: 	// stw r10,64(r3)
19361: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
19362: 	// lwz r10,68(r4)
19363: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
19364: 	// stw r10,68(r3)
19365: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
19366: 	// lwz r10,72(r4)
19367: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
19368: 	// stw r10,72(r3)
19369: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
19370: 	// lwz r10,76(r4)
19371: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
19372: 	// stw r10,76(r3)
19373: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
19374: 	// lfs f0,80(r4)
19375: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
19376: 	ctx.f0.f64 = double(temp.f32);
19377: 	// stfs f0,80(r3)
19378: 	temp.f32 = float(ctx.f0.f64);
19379: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
19380: 	// lfs f0,84(r4)
19381: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
19382: 	ctx.f0.f64 = double(temp.f32);
19383: 	// stfs f0,84(r3)
19384: 	temp.f32 = float(ctx.f0.f64);
19385: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
19386: 	// lwz r10,88(r4)
19387: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
19388: 	// stw r10,88(r3)
19389: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
19390: 	// lhz r10,92(r4)
19391: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
19392: 	// sth r10,92(r3)
19393: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
19394: 	// lhz r10,94(r4)
19395: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
19396: 	// sth r10,94(r3)
19397: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
19398: 	// lfs f0,96(r4)
19399: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
19400: 	ctx.f0.f64 = double(temp.f32);
19401: 	// stfs f0,96(r3)
19402: 	temp.f32 = float(ctx.f0.f64);
19403: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
19404: 	// lbz r10,100(r4)
19405: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
19406: 	// stb r10,100(r3)
19407: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
19408: 	// lbz r10,101(r4)
19409: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
19410: 	// stb r10,101(r3)
HIT 95: dll_fukyokotsu\harmonyrecomp_recomp.0.cpp:19649 sub_89217DA8 entry=19510 base=r30 // lfs f0,84(r30)
19629: 	// stw r11,64(r31)
19630: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
19631: 	// lwz r11,68(r30)
19632: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
19633: 	// stw r11,68(r31)
19634: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
19635: 	// lwz r11,72(r30)
19636: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
19637: 	// stw r11,72(r31)
19638: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
19639: 	// lwz r11,76(r30)
19640: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
19641: 	// stw r11,76(r31)
19642: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
19643: 	// lfs f0,80(r30)
19644: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
19645: 	ctx.f0.f64 = double(temp.f32);
19646: 	// stfs f0,80(r31)
19647: 	temp.f32 = float(ctx.f0.f64);
19648: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
19649: 	// lfs f0,84(r30)
19650: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
19651: 	ctx.f0.f64 = double(temp.f32);
19652: 	// stfs f0,84(r31)
19653: 	temp.f32 = float(ctx.f0.f64);
19654: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
19655: 	// lwz r11,88(r30)
19656: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
19657: 	// stw r11,88(r31)
19658: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
19659: 	// lhz r11,92(r30)
19660: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
19661: 	// sth r11,92(r31)
19662: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
19663: 	// lhz r11,94(r30)
19664: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
19665: 	// sth r11,94(r31)
19666: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
19667: 	// lfs f0,96(r30)
19668: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
19669: 	ctx.f0.f64 = double(temp.f32);
19670: 	// stfs f0,96(r31)
19671: 	temp.f32 = float(ctx.f0.f64);
19672: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
19673: 	// lbz r11,100(r30)
19674: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
19675: 	// stb r11,100(r31)
19676: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
19677: 	// lbz r11,101(r30)
19678: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
19679: 	// stb r11,101(r31)
HIT 96: dll_furyukibi\harmonyrecomp_recomp.0.cpp:19455 sub_89297B10 entry=19317 base=r4 // lfs f0,84(r4)
19435: 	// stw r10,64(r3)
19436: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
19437: 	// lwz r10,68(r4)
19438: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
19439: 	// stw r10,68(r3)
19440: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
19441: 	// lwz r10,72(r4)
19442: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
19443: 	// stw r10,72(r3)
19444: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
19445: 	// lwz r10,76(r4)
19446: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
19447: 	// stw r10,76(r3)
19448: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
19449: 	// lfs f0,80(r4)
19450: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
19451: 	ctx.f0.f64 = double(temp.f32);
19452: 	// stfs f0,80(r3)
19453: 	temp.f32 = float(ctx.f0.f64);
19454: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
19455: 	// lfs f0,84(r4)
19456: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
19457: 	ctx.f0.f64 = double(temp.f32);
19458: 	// stfs f0,84(r3)
19459: 	temp.f32 = float(ctx.f0.f64);
19460: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
19461: 	// lwz r10,88(r4)
19462: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
19463: 	// stw r10,88(r3)
19464: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
19465: 	// lhz r10,92(r4)
19466: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
19467: 	// sth r10,92(r3)
19468: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
19469: 	// lhz r10,94(r4)
19470: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
19471: 	// sth r10,94(r3)
19472: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
19473: 	// lfs f0,96(r4)
19474: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
19475: 	ctx.f0.f64 = double(temp.f32);
19476: 	// stfs f0,96(r3)
19477: 	temp.f32 = float(ctx.f0.f64);
19478: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
19479: 	// lbz r10,100(r4)
19480: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
19481: 	// stb r10,100(r3)
19482: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
19483: 	// lbz r10,101(r4)
19484: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
19485: 	// stb r10,101(r3)
HIT 97: dll_furyukibi\harmonyrecomp_recomp.0.cpp:19724 sub_89297CF0 entry=19585 base=r30 // lfs f0,84(r30)
19704: 	// stw r11,64(r31)
19705: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
19706: 	// lwz r11,68(r30)
19707: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
19708: 	// stw r11,68(r31)
19709: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
19710: 	// lwz r11,72(r30)
19711: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
19712: 	// stw r11,72(r31)
19713: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
19714: 	// lwz r11,76(r30)
19715: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
19716: 	// stw r11,76(r31)
19717: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
19718: 	// lfs f0,80(r30)
19719: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
19720: 	ctx.f0.f64 = double(temp.f32);
19721: 	// stfs f0,80(r31)
19722: 	temp.f32 = float(ctx.f0.f64);
19723: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
19724: 	// lfs f0,84(r30)
19725: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
19726: 	ctx.f0.f64 = double(temp.f32);
19727: 	// stfs f0,84(r31)
19728: 	temp.f32 = float(ctx.f0.f64);
19729: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
19730: 	// lwz r11,88(r30)
19731: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
19732: 	// stw r11,88(r31)
19733: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
19734: 	// lhz r11,92(r30)
19735: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
19736: 	// sth r11,92(r31)
19737: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
19738: 	// lhz r11,94(r30)
19739: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
19740: 	// sth r11,94(r31)
19741: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
19742: 	// lfs f0,96(r30)
19743: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
19744: 	ctx.f0.f64 = double(temp.f32);
19745: 	// stfs f0,96(r31)
19746: 	temp.f32 = float(ctx.f0.f64);
19747: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
19748: 	// lbz r11,100(r30)
19749: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
19750: 	// stb r11,100(r31)
19751: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
19752: 	// lbz r11,101(r30)
19753: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
19754: 	// stb r11,101(r31)
HIT 98: dll_fusimon\harmonyrecomp_recomp.0.cpp:12958 sub_88F15120 entry=12820 base=r4 // lfs f0,84(r4)
12938: 	// stw r10,64(r3)
12939: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
12940: 	// lwz r10,68(r4)
12941: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
12942: 	// stw r10,68(r3)
12943: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
12944: 	// lwz r10,72(r4)
12945: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
12946: 	// stw r10,72(r3)
12947: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
12948: 	// lwz r10,76(r4)
12949: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
12950: 	// stw r10,76(r3)
12951: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
12952: 	// lfs f0,80(r4)
12953: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
12954: 	ctx.f0.f64 = double(temp.f32);
12955: 	// stfs f0,80(r3)
12956: 	temp.f32 = float(ctx.f0.f64);
12957: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
12958: 	// lfs f0,84(r4)
12959: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
12960: 	ctx.f0.f64 = double(temp.f32);
12961: 	// stfs f0,84(r3)
12962: 	temp.f32 = float(ctx.f0.f64);
12963: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
12964: 	// lwz r10,88(r4)
12965: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
12966: 	// stw r10,88(r3)
12967: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
12968: 	// lhz r10,92(r4)
12969: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
12970: 	// sth r10,92(r3)
12971: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
12972: 	// lhz r10,94(r4)
12973: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
12974: 	// sth r10,94(r3)
12975: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
12976: 	// lfs f0,96(r4)
12977: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
12978: 	ctx.f0.f64 = double(temp.f32);
12979: 	// stfs f0,96(r3)
12980: 	temp.f32 = float(ctx.f0.f64);
12981: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
12982: 	// lbz r10,100(r4)
12983: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
12984: 	// stb r10,100(r3)
12985: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
12986: 	// lbz r10,101(r4)
12987: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
12988: 	// stb r10,101(r3)
HIT 99: dll_fusimon\harmonyrecomp_recomp.0.cpp:13227 sub_88F15300 entry=13088 base=r30 // lfs f0,84(r30)
13207: 	// stw r11,64(r31)
13208: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
13209: 	// lwz r11,68(r30)
13210: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
13211: 	// stw r11,68(r31)
13212: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
13213: 	// lwz r11,72(r30)
13214: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
13215: 	// stw r11,72(r31)
13216: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
13217: 	// lwz r11,76(r30)
13218: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
13219: 	// stw r11,76(r31)
13220: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
13221: 	// lfs f0,80(r30)
13222: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
13223: 	ctx.f0.f64 = double(temp.f32);
13224: 	// stfs f0,80(r31)
13225: 	temp.f32 = float(ctx.f0.f64);
13226: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
13227: 	// lfs f0,84(r30)
13228: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
13229: 	ctx.f0.f64 = double(temp.f32);
13230: 	// stfs f0,84(r31)
13231: 	temp.f32 = float(ctx.f0.f64);
13232: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
13233: 	// lwz r11,88(r30)
13234: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
13235: 	// stw r11,88(r31)
13236: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
13237: 	// lhz r11,92(r30)
13238: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
13239: 	// sth r11,92(r31)
13240: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
13241: 	// lhz r11,94(r30)
13242: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
13243: 	// sth r11,94(r31)
13244: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
13245: 	// lfs f0,96(r30)
13246: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
13247: 	ctx.f0.f64 = double(temp.f32);
13248: 	// stfs f0,96(r31)
13249: 	temp.f32 = float(ctx.f0.f64);
13250: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
13251: 	// lbz r11,100(r30)
13252: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
13253: 	// stb r11,100(r31)
13254: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
13255: 	// lbz r11,101(r30)
13256: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
13257: 	// stb r11,101(r31)
HIT 100: dll_psanfauglir\harmonyrecomp_recomp.0.cpp:12965 sub_88E15178 entry=12827 base=r4 // lfs f0,84(r4)
12945: 	// stw r10,64(r3)
12946: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
12947: 	// lwz r10,68(r4)
12948: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
12949: 	// stw r10,68(r3)
12950: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
12951: 	// lwz r10,72(r4)
12952: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
12953: 	// stw r10,72(r3)
12954: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
12955: 	// lwz r10,76(r4)
12956: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
12957: 	// stw r10,76(r3)
12958: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
12959: 	// lfs f0,80(r4)
12960: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
12961: 	ctx.f0.f64 = double(temp.f32);
12962: 	// stfs f0,80(r3)
12963: 	temp.f32 = float(ctx.f0.f64);
12964: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
12965: 	// lfs f0,84(r4)
12966: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
12967: 	ctx.f0.f64 = double(temp.f32);
12968: 	// stfs f0,84(r3)
12969: 	temp.f32 = float(ctx.f0.f64);
12970: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
12971: 	// lwz r10,88(r4)
12972: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
12973: 	// stw r10,88(r3)
12974: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
12975: 	// lhz r10,92(r4)
12976: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
12977: 	// sth r10,92(r3)
12978: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
12979: 	// lhz r10,94(r4)
12980: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
12981: 	// sth r10,94(r3)
12982: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
12983: 	// lfs f0,96(r4)
12984: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
12985: 	ctx.f0.f64 = double(temp.f32);
12986: 	// stfs f0,96(r3)
12987: 	temp.f32 = float(ctx.f0.f64);
12988: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
12989: 	// lbz r10,100(r4)
12990: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
12991: 	// stb r10,100(r3)
12992: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
12993: 	// lbz r10,101(r4)
12994: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
12995: 	// stb r10,101(r3)
HIT 101: dll_psanfauglir\harmonyrecomp_recomp.0.cpp:13234 sub_88E15358 entry=13095 base=r30 // lfs f0,84(r30)
13214: 	// stw r11,64(r31)
13215: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
13216: 	// lwz r11,68(r30)
13217: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
13218: 	// stw r11,68(r31)
13219: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
13220: 	// lwz r11,72(r30)
13221: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
13222: 	// stw r11,72(r31)
13223: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
13224: 	// lwz r11,76(r30)
13225: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
13226: 	// stw r11,76(r31)
13227: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
13228: 	// lfs f0,80(r30)
13229: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
13230: 	ctx.f0.f64 = double(temp.f32);
13231: 	// stfs f0,80(r31)
13232: 	temp.f32 = float(ctx.f0.f64);
13233: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
13234: 	// lfs f0,84(r30)
13235: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
13236: 	ctx.f0.f64 = double(temp.f32);
13237: 	// stfs f0,84(r31)
13238: 	temp.f32 = float(ctx.f0.f64);
13239: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
13240: 	// lwz r11,88(r30)
13241: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
13242: 	// stw r11,88(r31)
13243: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
13244: 	// lhz r11,92(r30)
13245: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
13246: 	// sth r11,92(r31)
13247: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
13248: 	// lhz r11,94(r30)
13249: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
13250: 	// sth r11,94(r31)
13251: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
13252: 	// lfs f0,96(r30)
13253: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
13254: 	ctx.f0.f64 = double(temp.f32);
13255: 	// stfs f0,96(r31)
13256: 	temp.f32 = float(ctx.f0.f64);
13257: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
13258: 	// lbz r11,100(r30)
13259: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
13260: 	// stb r11,100(r31)
13261: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
13262: 	// lbz r11,101(r30)
13263: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
13264: 	// stb r11,101(r31)
HIT 102: dll_psbeel\harmonyrecomp_recomp.0.cpp:20521 sub_8BF18230 entry=20383 base=r4 // lfs f0,84(r4)
20501: 	// stw r10,64(r3)
20502: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
20503: 	// lwz r10,68(r4)
20504: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
20505: 	// stw r10,68(r3)
20506: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
20507: 	// lwz r10,72(r4)
20508: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
20509: 	// stw r10,72(r3)
20510: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
20511: 	// lwz r10,76(r4)
20512: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
20513: 	// stw r10,76(r3)
20514: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
20515: 	// lfs f0,80(r4)
20516: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
20517: 	ctx.f0.f64 = double(temp.f32);
20518: 	// stfs f0,80(r3)
20519: 	temp.f32 = float(ctx.f0.f64);
20520: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
20521: 	// lfs f0,84(r4)
20522: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
20523: 	ctx.f0.f64 = double(temp.f32);
20524: 	// stfs f0,84(r3)
20525: 	temp.f32 = float(ctx.f0.f64);
20526: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
20527: 	// lwz r10,88(r4)
20528: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
20529: 	// stw r10,88(r3)
20530: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
20531: 	// lhz r10,92(r4)
20532: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
20533: 	// sth r10,92(r3)
20534: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
20535: 	// lhz r10,94(r4)
20536: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
20537: 	// sth r10,94(r3)
20538: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
20539: 	// lfs f0,96(r4)
20540: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
20541: 	ctx.f0.f64 = double(temp.f32);
20542: 	// stfs f0,96(r3)
20543: 	temp.f32 = float(ctx.f0.f64);
20544: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
20545: 	// lbz r10,100(r4)
20546: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
20547: 	// stb r10,100(r3)
20548: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
20549: 	// lbz r10,101(r4)
20550: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
20551: 	// stb r10,101(r3)
HIT 103: dll_psbeel\harmonyrecomp_recomp.0.cpp:20790 sub_8BF18410 entry=20651 base=r30 // lfs f0,84(r30)
20770: 	// stw r11,64(r31)
20771: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
20772: 	// lwz r11,68(r30)
20773: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
20774: 	// stw r11,68(r31)
20775: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
20776: 	// lwz r11,72(r30)
20777: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
20778: 	// stw r11,72(r31)
20779: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
20780: 	// lwz r11,76(r30)
20781: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
20782: 	// stw r11,76(r31)
20783: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
20784: 	// lfs f0,80(r30)
20785: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
20786: 	ctx.f0.f64 = double(temp.f32);
20787: 	// stfs f0,80(r31)
20788: 	temp.f32 = float(ctx.f0.f64);
20789: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
20790: 	// lfs f0,84(r30)
20791: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
20792: 	ctx.f0.f64 = double(temp.f32);
20793: 	// stfs f0,84(r31)
20794: 	temp.f32 = float(ctx.f0.f64);
20795: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
20796: 	// lwz r11,88(r30)
20797: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
20798: 	// stw r11,88(r31)
20799: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
20800: 	// lhz r11,92(r30)
20801: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
20802: 	// sth r11,92(r31)
20803: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
20804: 	// lhz r11,94(r30)
20805: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
20806: 	// sth r11,94(r31)
20807: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
20808: 	// lfs f0,96(r30)
20809: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
20810: 	ctx.f0.f64 = double(temp.f32);
20811: 	// stfs f0,96(r31)
20812: 	temp.f32 = float(ctx.f0.f64);
20813: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
20814: 	// lbz r11,100(r30)
20815: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
20816: 	// stb r11,100(r31)
20817: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
20818: 	// lbz r11,101(r30)
20819: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
20820: 	// stb r11,101(r31)
HIT 104: dll_psberrigan\harmonyrecomp_recomp.0.cpp:14694 sub_88D15D00 entry=14556 base=r4 // lfs f0,84(r4)
14674: 	// stw r10,64(r3)
14675: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
14676: 	// lwz r10,68(r4)
14677: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
14678: 	// stw r10,68(r3)
14679: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
14680: 	// lwz r10,72(r4)
14681: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
14682: 	// stw r10,72(r3)
14683: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
14684: 	// lwz r10,76(r4)
14685: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
14686: 	// stw r10,76(r3)
14687: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
14688: 	// lfs f0,80(r4)
14689: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
14690: 	ctx.f0.f64 = double(temp.f32);
14691: 	// stfs f0,80(r3)
14692: 	temp.f32 = float(ctx.f0.f64);
14693: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
14694: 	// lfs f0,84(r4)
14695: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
14696: 	ctx.f0.f64 = double(temp.f32);
14697: 	// stfs f0,84(r3)
14698: 	temp.f32 = float(ctx.f0.f64);
14699: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
14700: 	// lwz r10,88(r4)
14701: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
14702: 	// stw r10,88(r3)
14703: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
14704: 	// lhz r10,92(r4)
14705: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
14706: 	// sth r10,92(r3)
14707: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
14708: 	// lhz r10,94(r4)
14709: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
14710: 	// sth r10,94(r3)
14711: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
14712: 	// lfs f0,96(r4)
14713: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
14714: 	ctx.f0.f64 = double(temp.f32);
14715: 	// stfs f0,96(r3)
14716: 	temp.f32 = float(ctx.f0.f64);
14717: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
14718: 	// lbz r10,100(r4)
14719: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
14720: 	// stb r10,100(r3)
14721: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
14722: 	// lbz r10,101(r4)
14723: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
14724: 	// stb r10,101(r3)
HIT 105: dll_psberrigan\harmonyrecomp_recomp.0.cpp:14963 sub_88D15EE0 entry=14824 base=r30 // lfs f0,84(r30)
14943: 	// stw r11,64(r31)
14944: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
14945: 	// lwz r11,68(r30)
14946: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
14947: 	// stw r11,68(r31)
14948: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
14949: 	// lwz r11,72(r30)
14950: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
14951: 	// stw r11,72(r31)
14952: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
14953: 	// lwz r11,76(r30)
14954: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
14955: 	// stw r11,76(r31)
14956: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
14957: 	// lfs f0,80(r30)
14958: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
14959: 	ctx.f0.f64 = double(temp.f32);
14960: 	// stfs f0,80(r31)
14961: 	temp.f32 = float(ctx.f0.f64);
14962: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
14963: 	// lfs f0,84(r30)
14964: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
14965: 	ctx.f0.f64 = double(temp.f32);
14966: 	// stfs f0,84(r31)
14967: 	temp.f32 = float(ctx.f0.f64);
14968: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
14969: 	// lwz r11,88(r30)
14970: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
14971: 	// stw r11,88(r31)
14972: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
14973: 	// lhz r11,92(r30)
14974: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
14975: 	// sth r11,92(r31)
14976: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
14977: 	// lhz r11,94(r30)
14978: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
14979: 	// sth r11,94(r31)
14980: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
14981: 	// lfs f0,96(r30)
14982: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
14983: 	ctx.f0.f64 = double(temp.f32);
14984: 	// stfs f0,96(r31)
14985: 	temp.f32 = float(ctx.f0.f64);
14986: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
14987: 	// lbz r11,100(r30)
14988: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
14989: 	// stb r11,100(r31)
14990: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
14991: 	// lbz r11,101(r30)
14992: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
14993: 	// stb r11,101(r31)
HIT 106: dll_psfishh\harmonyrecomp_recomp.0.cpp:13649 sub_886956B0 entry=13511 base=r4 // lfs f0,84(r4)
13629: 	// stw r10,64(r3)
13630: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
13631: 	// lwz r10,68(r4)
13632: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
13633: 	// stw r10,68(r3)
13634: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
13635: 	// lwz r10,72(r4)
13636: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
13637: 	// stw r10,72(r3)
13638: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
13639: 	// lwz r10,76(r4)
13640: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
13641: 	// stw r10,76(r3)
13642: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
13643: 	// lfs f0,80(r4)
13644: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
13645: 	ctx.f0.f64 = double(temp.f32);
13646: 	// stfs f0,80(r3)
13647: 	temp.f32 = float(ctx.f0.f64);
13648: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
13649: 	// lfs f0,84(r4)
13650: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
13651: 	ctx.f0.f64 = double(temp.f32);
13652: 	// stfs f0,84(r3)
13653: 	temp.f32 = float(ctx.f0.f64);
13654: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
13655: 	// lwz r10,88(r4)
13656: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
13657: 	// stw r10,88(r3)
13658: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
13659: 	// lhz r10,92(r4)
13660: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
13661: 	// sth r10,92(r3)
13662: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
13663: 	// lhz r10,94(r4)
13664: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
13665: 	// sth r10,94(r3)
13666: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
13667: 	// lfs f0,96(r4)
13668: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
13669: 	ctx.f0.f64 = double(temp.f32);
13670: 	// stfs f0,96(r3)
13671: 	temp.f32 = float(ctx.f0.f64);
13672: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
13673: 	// lbz r10,100(r4)
13674: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
13675: 	// stb r10,100(r3)
13676: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
13677: 	// lbz r10,101(r4)
13678: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
13679: 	// stb r10,101(r3)
HIT 107: dll_psfishh\harmonyrecomp_recomp.0.cpp:13918 sub_88695890 entry=13779 base=r30 // lfs f0,84(r30)
13898: 	// stw r11,64(r31)
13899: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
13900: 	// lwz r11,68(r30)
13901: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
13902: 	// stw r11,68(r31)
13903: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
13904: 	// lwz r11,72(r30)
13905: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
13906: 	// stw r11,72(r31)
13907: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
13908: 	// lwz r11,76(r30)
13909: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
13910: 	// stw r11,76(r31)
13911: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
13912: 	// lfs f0,80(r30)
13913: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
13914: 	ctx.f0.f64 = double(temp.f32);
13915: 	// stfs f0,80(r31)
13916: 	temp.f32 = float(ctx.f0.f64);
13917: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
13918: 	// lfs f0,84(r30)
13919: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
13920: 	ctx.f0.f64 = double(temp.f32);
13921: 	// stfs f0,84(r31)
13922: 	temp.f32 = float(ctx.f0.f64);
13923: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
13924: 	// lwz r11,88(r30)
13925: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
13926: 	// stw r11,88(r31)
13927: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
13928: 	// lhz r11,92(r30)
13929: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
13930: 	// sth r11,92(r31)
13931: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
13932: 	// lhz r11,94(r30)
13933: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
13934: 	// sth r11,94(r31)
13935: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
13936: 	// lfs f0,96(r30)
13937: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
13938: 	ctx.f0.f64 = double(temp.f32);
13939: 	// stfs f0,96(r31)
13940: 	temp.f32 = float(ctx.f0.f64);
13941: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
13942: 	// lbz r11,100(r30)
13943: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
13944: 	// stb r11,100(r31)
13945: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
13946: 	// lbz r11,101(r30)
13947: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
13948: 	// stb r11,101(r31)
HIT 108: dll_psgaibon\harmonyrecomp_recomp.0.cpp:13225 sub_88D952D8 entry=13087 base=r4 // lfs f0,84(r4)
13205: 	// stw r10,64(r3)
13206: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
13207: 	// lwz r10,68(r4)
13208: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
13209: 	// stw r10,68(r3)
13210: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
13211: 	// lwz r10,72(r4)
13212: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
13213: 	// stw r10,72(r3)
13214: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
13215: 	// lwz r10,76(r4)
13216: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
13217: 	// stw r10,76(r3)
13218: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
13219: 	// lfs f0,80(r4)
13220: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
13221: 	ctx.f0.f64 = double(temp.f32);
13222: 	// stfs f0,80(r3)
13223: 	temp.f32 = float(ctx.f0.f64);
13224: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
13225: 	// lfs f0,84(r4)
13226: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
13227: 	ctx.f0.f64 = double(temp.f32);
13228: 	// stfs f0,84(r3)
13229: 	temp.f32 = float(ctx.f0.f64);
13230: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
13231: 	// lwz r10,88(r4)
13232: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
13233: 	// stw r10,88(r3)
13234: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
13235: 	// lhz r10,92(r4)
13236: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
13237: 	// sth r10,92(r3)
13238: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
13239: 	// lhz r10,94(r4)
13240: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
13241: 	// sth r10,94(r3)
13242: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
13243: 	// lfs f0,96(r4)
13244: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
13245: 	ctx.f0.f64 = double(temp.f32);
13246: 	// stfs f0,96(r3)
13247: 	temp.f32 = float(ctx.f0.f64);
13248: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
13249: 	// lbz r10,100(r4)
13250: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
13251: 	// stb r10,100(r3)
13252: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
13253: 	// lbz r10,101(r4)
13254: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
13255: 	// stb r10,101(r3)
HIT 109: dll_psgaibon\harmonyrecomp_recomp.0.cpp:13494 sub_88D954B8 entry=13355 base=r30 // lfs f0,84(r30)
13474: 	// stw r11,64(r31)
13475: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
13476: 	// lwz r11,68(r30)
13477: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
13478: 	// stw r11,68(r31)
13479: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
13480: 	// lwz r11,72(r30)
13481: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
13482: 	// stw r11,72(r31)
13483: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
13484: 	// lwz r11,76(r30)
13485: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
13486: 	// stw r11,76(r31)
13487: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
13488: 	// lfs f0,80(r30)
13489: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
13490: 	ctx.f0.f64 = double(temp.f32);
13491: 	// stfs f0,80(r31)
13492: 	temp.f32 = float(ctx.f0.f64);
13493: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
13494: 	// lfs f0,84(r30)
13495: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
13496: 	ctx.f0.f64 = double(temp.f32);
13497: 	// stfs f0,84(r31)
13498: 	temp.f32 = float(ctx.f0.f64);
13499: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
13500: 	// lwz r11,88(r30)
13501: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
13502: 	// stw r11,88(r31)
13503: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
13504: 	// lhz r11,92(r30)
13505: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
13506: 	// sth r11,92(r31)
13507: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
13508: 	// lhz r11,94(r30)
13509: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
13510: 	// sth r11,94(r31)
13511: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
13512: 	// lfs f0,96(r30)
13513: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
13514: 	ctx.f0.f64 = double(temp.f32);
13515: 	// stfs f0,96(r31)
13516: 	temp.f32 = float(ctx.f0.f64);
13517: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
13518: 	// lbz r11,100(r30)
13519: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
13520: 	// stb r11,100(r31)
13521: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
13522: 	// lbz r11,101(r30)
13523: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
13524: 	// stb r11,101(r31)
HIT 110: dll_pskillerf\harmonyrecomp_recomp.0.cpp:11428 sub_88714758 entry=11290 base=r4 // lfs f0,84(r4)
11408: 	// stw r10,64(r3)
11409: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
11410: 	// lwz r10,68(r4)
11411: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
11412: 	// stw r10,68(r3)
11413: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
11414: 	// lwz r10,72(r4)
11415: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
11416: 	// stw r10,72(r3)
11417: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
11418: 	// lwz r10,76(r4)
11419: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
11420: 	// stw r10,76(r3)
11421: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
11422: 	// lfs f0,80(r4)
11423: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
11424: 	ctx.f0.f64 = double(temp.f32);
11425: 	// stfs f0,80(r3)
11426: 	temp.f32 = float(ctx.f0.f64);
11427: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
11428: 	// lfs f0,84(r4)
11429: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
11430: 	ctx.f0.f64 = double(temp.f32);
11431: 	// stfs f0,84(r3)
11432: 	temp.f32 = float(ctx.f0.f64);
11433: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
11434: 	// lwz r10,88(r4)
11435: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
11436: 	// stw r10,88(r3)
11437: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
11438: 	// lhz r10,92(r4)
11439: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
11440: 	// sth r10,92(r3)
11441: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
11442: 	// lhz r10,94(r4)
11443: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
11444: 	// sth r10,94(r3)
11445: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
11446: 	// lfs f0,96(r4)
11447: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
11448: 	ctx.f0.f64 = double(temp.f32);
11449: 	// stfs f0,96(r3)
11450: 	temp.f32 = float(ctx.f0.f64);
11451: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
11452: 	// lbz r10,100(r4)
11453: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
11454: 	// stb r10,100(r3)
11455: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
11456: 	// lbz r10,101(r4)
11457: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
11458: 	// stb r10,101(r3)
HIT 111: dll_pskillerf\harmonyrecomp_recomp.0.cpp:11697 sub_88714938 entry=11558 base=r30 // lfs f0,84(r30)
11677: 	// stw r11,64(r31)
11678: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
11679: 	// lwz r11,68(r30)
11680: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
11681: 	// stw r11,68(r31)
11682: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
11683: 	// lwz r11,72(r30)
11684: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
11685: 	// stw r11,72(r31)
11686: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
11687: 	// lwz r11,76(r30)
11688: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
11689: 	// stw r11,76(r31)
11690: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
11691: 	// lfs f0,80(r30)
11692: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
11693: 	ctx.f0.f64 = double(temp.f32);
11694: 	// stfs f0,80(r31)
11695: 	temp.f32 = float(ctx.f0.f64);
11696: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
11697: 	// lfs f0,84(r30)
11698: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
11699: 	ctx.f0.f64 = double(temp.f32);
11700: 	// stfs f0,84(r31)
11701: 	temp.f32 = float(ctx.f0.f64);
11702: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
11703: 	// lwz r11,88(r30)
11704: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
11705: 	// stw r11,88(r31)
11706: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
11707: 	// lhz r11,92(r30)
11708: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
11709: 	// sth r11,92(r31)
11710: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
11711: 	// lhz r11,94(r30)
11712: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
11713: 	// sth r11,94(r31)
11714: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
11715: 	// lfs f0,96(r30)
11716: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
11717: 	ctx.f0.f64 = double(temp.f32);
11718: 	// stfs f0,96(r31)
11719: 	temp.f32 = float(ctx.f0.f64);
11720: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
11721: 	// lbz r11,100(r30)
11722: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
11723: 	// stb r11,100(r31)
11724: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
11725: 	// lbz r11,101(r30)
11726: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
11727: 	// stb r11,101(r31)
HIT 112: dll_psukobach\harmonyrecomp_recomp.0.cpp:12566 sub_88794ED0 entry=12428 base=r4 // lfs f0,84(r4)
12546: 	// stw r10,64(r3)
12547: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
12548: 	// lwz r10,68(r4)
12549: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
12550: 	// stw r10,68(r3)
12551: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
12552: 	// lwz r10,72(r4)
12553: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
12554: 	// stw r10,72(r3)
12555: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
12556: 	// lwz r10,76(r4)
12557: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
12558: 	// stw r10,76(r3)
12559: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
12560: 	// lfs f0,80(r4)
12561: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
12562: 	ctx.f0.f64 = double(temp.f32);
12563: 	// stfs f0,80(r3)
12564: 	temp.f32 = float(ctx.f0.f64);
12565: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
12566: 	// lfs f0,84(r4)
12567: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
12568: 	ctx.f0.f64 = double(temp.f32);
12569: 	// stfs f0,84(r3)
12570: 	temp.f32 = float(ctx.f0.f64);
12571: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
12572: 	// lwz r10,88(r4)
12573: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
12574: 	// stw r10,88(r3)
12575: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
12576: 	// lhz r10,92(r4)
12577: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
12578: 	// sth r10,92(r3)
12579: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
12580: 	// lhz r10,94(r4)
12581: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
12582: 	// sth r10,94(r3)
12583: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
12584: 	// lfs f0,96(r4)
12585: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
12586: 	ctx.f0.f64 = double(temp.f32);
12587: 	// stfs f0,96(r3)
12588: 	temp.f32 = float(ctx.f0.f64);
12589: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
12590: 	// lbz r10,100(r4)
12591: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
12592: 	// stb r10,100(r3)
12593: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
12594: 	// lbz r10,101(r4)
12595: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
12596: 	// stb r10,101(r3)
HIT 113: dll_psukobach\harmonyrecomp_recomp.0.cpp:12835 sub_887950B0 entry=12696 base=r30 // lfs f0,84(r30)
12815: 	// stw r11,64(r31)
12816: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
12817: 	// lwz r11,68(r30)
12818: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
12819: 	// stw r11,68(r31)
12820: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
12821: 	// lwz r11,72(r30)
12822: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
12823: 	// stw r11,72(r31)
12824: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
12825: 	// lwz r11,76(r30)
12826: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
12827: 	// stw r11,76(r31)
12828: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
12829: 	// lfs f0,80(r30)
12830: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
12831: 	ctx.f0.f64 = double(temp.f32);
12832: 	// stfs f0,80(r31)
12833: 	temp.f32 = float(ctx.f0.f64);
12834: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
12835: 	// lfs f0,84(r30)
12836: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
12837: 	ctx.f0.f64 = double(temp.f32);
12838: 	// stfs f0,84(r31)
12839: 	temp.f32 = float(ctx.f0.f64);
12840: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
12841: 	// lwz r11,88(r30)
12842: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
12843: 	// stw r11,88(r31)
12844: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
12845: 	// lhz r11,92(r30)
12846: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
12847: 	// sth r11,92(r31)
12848: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
12849: 	// lhz r11,94(r30)
12850: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
12851: 	// sth r11,94(r31)
12852: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
12853: 	// lfs f0,96(r30)
12854: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
12855: 	ctx.f0.f64 = double(temp.f32);
12856: 	// stfs f0,96(r31)
12857: 	temp.f32 = float(ctx.f0.f64);
12858: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
12859: 	// lbz r11,100(r30)
12860: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
12861: 	// stb r11,100(r31)
12862: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
12863: 	// lbz r11,101(r30)
12864: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
12865: 	// stb r11,101(r31)
HIT 114: dll_region\harmonyrecomp_recomp.0.cpp:22280 sub_8BF18EC8 entry=22142 base=r4 // lfs f0,84(r4)
22260: 	// stw r10,64(r3)
22261: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
22262: 	// lwz r10,68(r4)
22263: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
22264: 	// stw r10,68(r3)
22265: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
22266: 	// lwz r10,72(r4)
22267: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
22268: 	// stw r10,72(r3)
22269: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
22270: 	// lwz r10,76(r4)
22271: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
22272: 	// stw r10,76(r3)
22273: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
22274: 	// lfs f0,80(r4)
22275: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
22276: 	ctx.f0.f64 = double(temp.f32);
22277: 	// stfs f0,80(r3)
22278: 	temp.f32 = float(ctx.f0.f64);
22279: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
22280: 	// lfs f0,84(r4)
22281: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
22282: 	ctx.f0.f64 = double(temp.f32);
22283: 	// stfs f0,84(r3)
22284: 	temp.f32 = float(ctx.f0.f64);
22285: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
22286: 	// lwz r10,88(r4)
22287: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
22288: 	// stw r10,88(r3)
22289: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
22290: 	// lhz r10,92(r4)
22291: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
22292: 	// sth r10,92(r3)
22293: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
22294: 	// lhz r10,94(r4)
22295: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
22296: 	// sth r10,94(r3)
22297: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
22298: 	// lfs f0,96(r4)
22299: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
22300: 	ctx.f0.f64 = double(temp.f32);
22301: 	// stfs f0,96(r3)
22302: 	temp.f32 = float(ctx.f0.f64);
22303: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
22304: 	// lbz r10,100(r4)
22305: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
22306: 	// stb r10,100(r3)
22307: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
22308: 	// lbz r10,101(r4)
22309: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
22310: 	// stb r10,101(r3)
HIT 115: dll_region\harmonyrecomp_recomp.0.cpp:22549 sub_8BF190A8 entry=22410 base=r30 // lfs f0,84(r30)
22529: 	// stw r11,64(r31)
22530: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
22531: 	// lwz r11,68(r30)
22532: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
22533: 	// stw r11,68(r31)
22534: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
22535: 	// lwz r11,72(r30)
22536: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
22537: 	// stw r11,72(r31)
22538: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
22539: 	// lwz r11,76(r30)
22540: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
22541: 	// stw r11,76(r31)
22542: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
22543: 	// lfs f0,80(r30)
22544: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
22545: 	ctx.f0.f64 = double(temp.f32);
22546: 	// stfs f0,80(r31)
22547: 	temp.f32 = float(ctx.f0.f64);
22548: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
22549: 	// lfs f0,84(r30)
22550: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
22551: 	ctx.f0.f64 = double(temp.f32);
22552: 	// stfs f0,84(r31)
22553: 	temp.f32 = float(ctx.f0.f64);
22554: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
22555: 	// lwz r11,88(r30)
22556: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
22557: 	// stw r11,88(r31)
22558: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
22559: 	// lhz r11,92(r30)
22560: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
22561: 	// sth r11,92(r31)
22562: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
22563: 	// lhz r11,94(r30)
22564: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
22565: 	// sth r11,94(r31)
22566: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
22567: 	// lfs f0,96(r30)
22568: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
22569: 	ctx.f0.f64 = double(temp.f32);
22570: 	// stfs f0,96(r31)
22571: 	temp.f32 = float(ctx.f0.f64);
22572: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
22573: 	// lbz r11,100(r30)
22574: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
22575: 	// stb r11,100(r31)
22576: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
22577: 	// lbz r11,101(r30)
22578: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
22579: 	// stb r11,101(r31)
HIT 116: dll_ryukotsu\harmonyrecomp_recomp.0.cpp:22364 sub_8BF18EF0 entry=22226 base=r4 // lfs f0,84(r4)
22344: 	// stw r10,64(r3)
22345: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
22346: 	// lwz r10,68(r4)
22347: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
22348: 	// stw r10,68(r3)
22349: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
22350: 	// lwz r10,72(r4)
22351: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
22352: 	// stw r10,72(r3)
22353: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
22354: 	// lwz r10,76(r4)
22355: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
22356: 	// stw r10,76(r3)
22357: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
22358: 	// lfs f0,80(r4)
22359: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
22360: 	ctx.f0.f64 = double(temp.f32);
22361: 	// stfs f0,80(r3)
22362: 	temp.f32 = float(ctx.f0.f64);
22363: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
22364: 	// lfs f0,84(r4)
22365: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
22366: 	ctx.f0.f64 = double(temp.f32);
22367: 	// stfs f0,84(r3)
22368: 	temp.f32 = float(ctx.f0.f64);
22369: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
22370: 	// lwz r10,88(r4)
22371: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
22372: 	// stw r10,88(r3)
22373: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
22374: 	// lhz r10,92(r4)
22375: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
22376: 	// sth r10,92(r3)
22377: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
22378: 	// lhz r10,94(r4)
22379: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
22380: 	// sth r10,94(r3)
22381: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
22382: 	// lfs f0,96(r4)
22383: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
22384: 	ctx.f0.f64 = double(temp.f32);
22385: 	// stfs f0,96(r3)
22386: 	temp.f32 = float(ctx.f0.f64);
22387: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
22388: 	// lbz r10,100(r4)
22389: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
22390: 	// stb r10,100(r3)
22391: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
22392: 	// lbz r10,101(r4)
22393: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
22394: 	// stb r10,101(r3)
HIT 117: dll_ryukotsu\harmonyrecomp_recomp.0.cpp:22633 sub_8BF190D0 entry=22494 base=r30 // lfs f0,84(r30)
22613: 	// stw r11,64(r31)
22614: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
22615: 	// lwz r11,68(r30)
22616: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
22617: 	// stw r11,68(r31)
22618: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
22619: 	// lwz r11,72(r30)
22620: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
22621: 	// stw r11,72(r31)
22622: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
22623: 	// lwz r11,76(r30)
22624: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
22625: 	// stw r11,76(r31)
22626: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
22627: 	// lfs f0,80(r30)
22628: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
22629: 	ctx.f0.f64 = double(temp.f32);
22630: 	// stfs f0,80(r31)
22631: 	temp.f32 = float(ctx.f0.f64);
22632: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
22633: 	// lfs f0,84(r30)
22634: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
22635: 	ctx.f0.f64 = double(temp.f32);
22636: 	// stfs f0,84(r31)
22637: 	temp.f32 = float(ctx.f0.f64);
22638: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
22639: 	// lwz r11,88(r30)
22640: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
22641: 	// stw r11,88(r31)
22642: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
22643: 	// lhz r11,92(r30)
22644: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
22645: 	// sth r11,92(r31)
22646: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
22647: 	// lhz r11,94(r30)
22648: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
22649: 	// sth r11,94(r31)
22650: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
22651: 	// lfs f0,96(r30)
22652: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
22653: 	ctx.f0.f64 = double(temp.f32);
22654: 	// stfs f0,96(r31)
22655: 	temp.f32 = float(ctx.f0.f64);
22656: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
22657: 	// lbz r11,100(r30)
22658: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
22659: 	// stb r11,100(r31)
22660: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
22661: 	// lbz r11,101(r30)
22662: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
22663: 	// stb r11,101(r31)
HIT 118: dllshotfcaxe\harmonyrecomp_recomp.0.cpp:17098 sub_83996DE8 entry=16960 base=r4 // lfs f0,84(r4)
17078: 	// stw r10,64(r3)
17079: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
17080: 	// lwz r10,68(r4)
17081: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
17082: 	// stw r10,68(r3)
17083: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
17084: 	// lwz r10,72(r4)
17085: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
17086: 	// stw r10,72(r3)
17087: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
17088: 	// lwz r10,76(r4)
17089: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
17090: 	// stw r10,76(r3)
17091: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
17092: 	// lfs f0,80(r4)
17093: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
17094: 	ctx.f0.f64 = double(temp.f32);
17095: 	// stfs f0,80(r3)
17096: 	temp.f32 = float(ctx.f0.f64);
17097: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
17098: 	// lfs f0,84(r4)
17099: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
17100: 	ctx.f0.f64 = double(temp.f32);
17101: 	// stfs f0,84(r3)
17102: 	temp.f32 = float(ctx.f0.f64);
17103: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
17104: 	// lwz r10,88(r4)
17105: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
17106: 	// stw r10,88(r3)
17107: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
17108: 	// lhz r10,92(r4)
17109: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
17110: 	// sth r10,92(r3)
17111: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
17112: 	// lhz r10,94(r4)
17113: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
17114: 	// sth r10,94(r3)
17115: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
17116: 	// lfs f0,96(r4)
17117: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
17118: 	ctx.f0.f64 = double(temp.f32);
17119: 	// stfs f0,96(r3)
17120: 	temp.f32 = float(ctx.f0.f64);
17121: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
17122: 	// lbz r10,100(r4)
17123: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
17124: 	// stb r10,100(r3)
17125: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
17126: 	// lbz r10,101(r4)
17127: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
17128: 	// stb r10,101(r3)
HIT 119: dllshotfcaxe\harmonyrecomp_recomp.0.cpp:17367 sub_83996FC8 entry=17228 base=r30 // lfs f0,84(r30)
17347: 	// stw r11,64(r31)
17348: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
17349: 	// lwz r11,68(r30)
17350: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
17351: 	// stw r11,68(r31)
17352: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
17353: 	// lwz r11,72(r30)
17354: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
17355: 	// stw r11,72(r31)
17356: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
17357: 	// lwz r11,76(r30)
17358: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
17359: 	// stw r11,76(r31)
17360: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
17361: 	// lfs f0,80(r30)
17362: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17363: 	ctx.f0.f64 = double(temp.f32);
17364: 	// stfs f0,80(r31)
17365: 	temp.f32 = float(ctx.f0.f64);
17366: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17367: 	// lfs f0,84(r30)
17368: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17369: 	ctx.f0.f64 = double(temp.f32);
17370: 	// stfs f0,84(r31)
17371: 	temp.f32 = float(ctx.f0.f64);
17372: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17373: 	// lwz r11,88(r30)
17374: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17375: 	// stw r11,88(r31)
17376: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17377: 	// lhz r11,92(r30)
17378: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17379: 	// sth r11,92(r31)
17380: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17381: 	// lhz r11,94(r30)
17382: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17383: 	// sth r11,94(r31)
17384: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17385: 	// lfs f0,96(r30)
17386: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17387: 	ctx.f0.f64 = double(temp.f32);
17388: 	// stfs f0,96(r31)
17389: 	temp.f32 = float(ctx.f0.f64);
17390: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17391: 	// lbz r11,100(r30)
17392: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17393: 	// stb r11,100(r31)
17394: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17395: 	// lbz r11,101(r30)
17396: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17397: 	// stb r11,101(r31)
HIT 120: dllshotfcbone\harmonyrecomp_recomp.0.cpp:17388 sub_83A96FD0 entry=17250 base=r4 // lfs f0,84(r4)
17368: 	// stw r10,64(r3)
17369: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
17370: 	// lwz r10,68(r4)
17371: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
17372: 	// stw r10,68(r3)
17373: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
17374: 	// lwz r10,72(r4)
17375: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
17376: 	// stw r10,72(r3)
17377: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
17378: 	// lwz r10,76(r4)
17379: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
17380: 	// stw r10,76(r3)
17381: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
17382: 	// lfs f0,80(r4)
17383: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
17384: 	ctx.f0.f64 = double(temp.f32);
17385: 	// stfs f0,80(r3)
17386: 	temp.f32 = float(ctx.f0.f64);
17387: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
17388: 	// lfs f0,84(r4)
17389: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
17390: 	ctx.f0.f64 = double(temp.f32);
17391: 	// stfs f0,84(r3)
17392: 	temp.f32 = float(ctx.f0.f64);
17393: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
17394: 	// lwz r10,88(r4)
17395: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
17396: 	// stw r10,88(r3)
17397: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
17398: 	// lhz r10,92(r4)
17399: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
17400: 	// sth r10,92(r3)
17401: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
17402: 	// lhz r10,94(r4)
17403: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
17404: 	// sth r10,94(r3)
17405: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
17406: 	// lfs f0,96(r4)
17407: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
17408: 	ctx.f0.f64 = double(temp.f32);
17409: 	// stfs f0,96(r3)
17410: 	temp.f32 = float(ctx.f0.f64);
17411: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
17412: 	// lbz r10,100(r4)
17413: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
17414: 	// stb r10,100(r3)
17415: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
17416: 	// lbz r10,101(r4)
17417: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
17418: 	// stb r10,101(r3)
HIT 121: dllshotfcbone\harmonyrecomp_recomp.0.cpp:17657 sub_83A971B0 entry=17518 base=r30 // lfs f0,84(r30)
17637: 	// stw r11,64(r31)
17638: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
17639: 	// lwz r11,68(r30)
17640: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
17641: 	// stw r11,68(r31)
17642: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
17643: 	// lwz r11,72(r30)
17644: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
17645: 	// stw r11,72(r31)
17646: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
17647: 	// lwz r11,76(r30)
17648: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
17649: 	// stw r11,76(r31)
17650: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
17651: 	// lfs f0,80(r30)
17652: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17653: 	ctx.f0.f64 = double(temp.f32);
17654: 	// stfs f0,80(r31)
17655: 	temp.f32 = float(ctx.f0.f64);
17656: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17657: 	// lfs f0,84(r30)
17658: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17659: 	ctx.f0.f64 = double(temp.f32);
17660: 	// stfs f0,84(r31)
17661: 	temp.f32 = float(ctx.f0.f64);
17662: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17663: 	// lwz r11,88(r30)
17664: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17665: 	// stw r11,88(r31)
17666: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17667: 	// lhz r11,92(r30)
17668: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17669: 	// sth r11,92(r31)
17670: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17671: 	// lhz r11,94(r30)
17672: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17673: 	// sth r11,94(r31)
17674: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17675: 	// lfs f0,96(r30)
17676: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17677: 	ctx.f0.f64 = double(temp.f32);
17678: 	// stfs f0,96(r31)
17679: 	temp.f32 = float(ctx.f0.f64);
17680: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17681: 	// lbz r11,100(r30)
17682: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17683: 	// stb r11,100(r31)
17684: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17685: 	// lbz r11,101(r30)
17686: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17687: 	// stb r11,101(r31)
HIT 122: dllshotfccurseexpl\harmonyrecomp_recomp.0.cpp:17034 sub_84916D68 entry=16896 base=r4 // lfs f0,84(r4)
17014: 	// stw r10,64(r3)
17015: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
17016: 	// lwz r10,68(r4)
17017: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
17018: 	// stw r10,68(r3)
17019: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
17020: 	// lwz r10,72(r4)
17021: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
17022: 	// stw r10,72(r3)
17023: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
17024: 	// lwz r10,76(r4)
17025: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
17026: 	// stw r10,76(r3)
17027: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
17028: 	// lfs f0,80(r4)
17029: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
17030: 	ctx.f0.f64 = double(temp.f32);
17031: 	// stfs f0,80(r3)
17032: 	temp.f32 = float(ctx.f0.f64);
17033: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
17034: 	// lfs f0,84(r4)
17035: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
17036: 	ctx.f0.f64 = double(temp.f32);
17037: 	// stfs f0,84(r3)
17038: 	temp.f32 = float(ctx.f0.f64);
17039: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
17040: 	// lwz r10,88(r4)
17041: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
17042: 	// stw r10,88(r3)
17043: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
17044: 	// lhz r10,92(r4)
17045: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
17046: 	// sth r10,92(r3)
17047: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
17048: 	// lhz r10,94(r4)
17049: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
17050: 	// sth r10,94(r3)
17051: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
17052: 	// lfs f0,96(r4)
17053: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
17054: 	ctx.f0.f64 = double(temp.f32);
17055: 	// stfs f0,96(r3)
17056: 	temp.f32 = float(ctx.f0.f64);
17057: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
17058: 	// lbz r10,100(r4)
17059: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
17060: 	// stb r10,100(r3)
17061: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
17062: 	// lbz r10,101(r4)
17063: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
17064: 	// stb r10,101(r3)
HIT 123: dllshotfccurseexpl\harmonyrecomp_recomp.0.cpp:17303 sub_84916F48 entry=17164 base=r30 // lfs f0,84(r30)
17283: 	// stw r11,64(r31)
17284: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
17285: 	// lwz r11,68(r30)
17286: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
17287: 	// stw r11,68(r31)
17288: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
17289: 	// lwz r11,72(r30)
17290: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
17291: 	// stw r11,72(r31)
17292: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
17293: 	// lwz r11,76(r30)
17294: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
17295: 	// stw r11,76(r31)
17296: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
17297: 	// lfs f0,80(r30)
17298: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17299: 	ctx.f0.f64 = double(temp.f32);
17300: 	// stfs f0,80(r31)
17301: 	temp.f32 = float(ctx.f0.f64);
17302: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17303: 	// lfs f0,84(r30)
17304: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17305: 	ctx.f0.f64 = double(temp.f32);
17306: 	// stfs f0,84(r31)
17307: 	temp.f32 = float(ctx.f0.f64);
17308: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17309: 	// lwz r11,88(r30)
17310: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17311: 	// stw r11,88(r31)
17312: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17313: 	// lhz r11,92(r30)
17314: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17315: 	// sth r11,92(r31)
17316: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17317: 	// lhz r11,94(r30)
17318: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17319: 	// sth r11,94(r31)
17320: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17321: 	// lfs f0,96(r30)
17322: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17323: 	ctx.f0.f64 = double(temp.f32);
17324: 	// stfs f0,96(r31)
17325: 	temp.f32 = float(ctx.f0.f64);
17326: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17327: 	// lbz r11,100(r30)
17328: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17329: 	// stb r11,100(r31)
17330: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17331: 	// lbz r11,101(r30)
17332: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17333: 	// stb r11,101(r31)
HIT 124: dllshotfcdrafire\harmonyrecomp_recomp.0.cpp:16963 sub_85616CF0 entry=16825 base=r4 // lfs f0,84(r4)
16943: 	// stw r10,64(r3)
16944: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
16945: 	// lwz r10,68(r4)
16946: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
16947: 	// stw r10,68(r3)
16948: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
16949: 	// lwz r10,72(r4)
16950: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
16951: 	// stw r10,72(r3)
16952: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
16953: 	// lwz r10,76(r4)
16954: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
16955: 	// stw r10,76(r3)
16956: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
16957: 	// lfs f0,80(r4)
16958: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
16959: 	ctx.f0.f64 = double(temp.f32);
16960: 	// stfs f0,80(r3)
16961: 	temp.f32 = float(ctx.f0.f64);
16962: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
16963: 	// lfs f0,84(r4)
16964: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
16965: 	ctx.f0.f64 = double(temp.f32);
16966: 	// stfs f0,84(r3)
16967: 	temp.f32 = float(ctx.f0.f64);
16968: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
16969: 	// lwz r10,88(r4)
16970: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
16971: 	// stw r10,88(r3)
16972: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
16973: 	// lhz r10,92(r4)
16974: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
16975: 	// sth r10,92(r3)
16976: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
16977: 	// lhz r10,94(r4)
16978: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
16979: 	// sth r10,94(r3)
16980: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
16981: 	// lfs f0,96(r4)
16982: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
16983: 	ctx.f0.f64 = double(temp.f32);
16984: 	// stfs f0,96(r3)
16985: 	temp.f32 = float(ctx.f0.f64);
16986: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
16987: 	// lbz r10,100(r4)
16988: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
16989: 	// stb r10,100(r3)
16990: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
16991: 	// lbz r10,101(r4)
16992: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
16993: 	// stb r10,101(r3)
HIT 125: dllshotfcdrafire\harmonyrecomp_recomp.0.cpp:17232 sub_85616ED0 entry=17093 base=r30 // lfs f0,84(r30)
17212: 	// stw r11,64(r31)
17213: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
17214: 	// lwz r11,68(r30)
17215: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
17216: 	// stw r11,68(r31)
17217: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
17218: 	// lwz r11,72(r30)
17219: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
17220: 	// stw r11,72(r31)
17221: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
17222: 	// lwz r11,76(r30)
17223: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
17224: 	// stw r11,76(r31)
17225: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
17226: 	// lfs f0,80(r30)
17227: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17228: 	ctx.f0.f64 = double(temp.f32);
17229: 	// stfs f0,80(r31)
17230: 	temp.f32 = float(ctx.f0.f64);
17231: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17232: 	// lfs f0,84(r30)
17233: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17234: 	ctx.f0.f64 = double(temp.f32);
17235: 	// stfs f0,84(r31)
17236: 	temp.f32 = float(ctx.f0.f64);
17237: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17238: 	// lwz r11,88(r30)
17239: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17240: 	// stw r11,88(r31)
17241: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17242: 	// lhz r11,92(r30)
17243: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17244: 	// sth r11,92(r31)
17245: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17246: 	// lhz r11,94(r30)
17247: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17248: 	// sth r11,94(r31)
17249: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17250: 	// lfs f0,96(r30)
17251: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17252: 	ctx.f0.f64 = double(temp.f32);
17253: 	// stfs f0,96(r31)
17254: 	temp.f32 = float(ctx.f0.f64);
17255: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17256: 	// lbz r11,100(r30)
17257: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17258: 	// stb r11,100(r31)
17259: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17260: 	// lbz r11,101(r30)
17261: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17262: 	// stb r11,101(r31)
HIT 126: dllshotfcdramaku\harmonyrecomp_recomp.0.cpp:16729 sub_85696B58 entry=16591 base=r4 // lfs f0,84(r4)
16709: 	// stw r10,64(r3)
16710: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
16711: 	// lwz r10,68(r4)
16712: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
16713: 	// stw r10,68(r3)
16714: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
16715: 	// lwz r10,72(r4)
16716: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
16717: 	// stw r10,72(r3)
16718: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
16719: 	// lwz r10,76(r4)
16720: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
16721: 	// stw r10,76(r3)
16722: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
16723: 	// lfs f0,80(r4)
16724: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
16725: 	ctx.f0.f64 = double(temp.f32);
16726: 	// stfs f0,80(r3)
16727: 	temp.f32 = float(ctx.f0.f64);
16728: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
16729: 	// lfs f0,84(r4)
16730: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
16731: 	ctx.f0.f64 = double(temp.f32);
16732: 	// stfs f0,84(r3)
16733: 	temp.f32 = float(ctx.f0.f64);
16734: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
16735: 	// lwz r10,88(r4)
16736: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
16737: 	// stw r10,88(r3)
16738: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
16739: 	// lhz r10,92(r4)
16740: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
16741: 	// sth r10,92(r3)
16742: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
16743: 	// lhz r10,94(r4)
16744: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
16745: 	// sth r10,94(r3)
16746: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
16747: 	// lfs f0,96(r4)
16748: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
16749: 	ctx.f0.f64 = double(temp.f32);
16750: 	// stfs f0,96(r3)
16751: 	temp.f32 = float(ctx.f0.f64);
16752: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
16753: 	// lbz r10,100(r4)
16754: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
16755: 	// stb r10,100(r3)
16756: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
16757: 	// lbz r10,101(r4)
16758: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
16759: 	// stb r10,101(r3)
HIT 127: dllshotfcdramaku\harmonyrecomp_recomp.0.cpp:16998 sub_85696D38 entry=16859 base=r30 // lfs f0,84(r30)
16978: 	// stw r11,64(r31)
16979: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
16980: 	// lwz r11,68(r30)
16981: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
16982: 	// stw r11,68(r31)
16983: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
16984: 	// lwz r11,72(r30)
16985: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
16986: 	// stw r11,72(r31)
16987: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
16988: 	// lwz r11,76(r30)
16989: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
16990: 	// stw r11,76(r31)
16991: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
16992: 	// lfs f0,80(r30)
16993: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
16994: 	ctx.f0.f64 = double(temp.f32);
16995: 	// stfs f0,80(r31)
16996: 	temp.f32 = float(ctx.f0.f64);
16997: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
16998: 	// lfs f0,84(r30)
16999: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17000: 	ctx.f0.f64 = double(temp.f32);
17001: 	// stfs f0,84(r31)
17002: 	temp.f32 = float(ctx.f0.f64);
17003: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17004: 	// lwz r11,88(r30)
17005: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17006: 	// stw r11,88(r31)
17007: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17008: 	// lhz r11,92(r30)
17009: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17010: 	// sth r11,92(r31)
17011: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17012: 	// lhz r11,94(r30)
17013: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17014: 	// sth r11,94(r31)
17015: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17016: 	// lfs f0,96(r30)
17017: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17018: 	ctx.f0.f64 = double(temp.f32);
17019: 	// stfs f0,96(r31)
17020: 	temp.f32 = float(ctx.f0.f64);
17021: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17022: 	// lbz r11,100(r30)
17023: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17024: 	// stb r11,100(r31)
17025: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17026: 	// lbz r11,101(r30)
17027: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17028: 	// stb r11,101(r31)
HIT 128: dllshotfcfireball\harmonyrecomp_recomp.0.cpp:17033 sub_83A16D68 entry=16895 base=r4 // lfs f0,84(r4)
17013: 	// stw r10,64(r3)
17014: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
17015: 	// lwz r10,68(r4)
17016: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
17017: 	// stw r10,68(r3)
17018: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
17019: 	// lwz r10,72(r4)
17020: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
17021: 	// stw r10,72(r3)
17022: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
17023: 	// lwz r10,76(r4)
17024: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
17025: 	// stw r10,76(r3)
17026: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
17027: 	// lfs f0,80(r4)
17028: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
17029: 	ctx.f0.f64 = double(temp.f32);
17030: 	// stfs f0,80(r3)
17031: 	temp.f32 = float(ctx.f0.f64);
17032: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
17033: 	// lfs f0,84(r4)
17034: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
17035: 	ctx.f0.f64 = double(temp.f32);
17036: 	// stfs f0,84(r3)
17037: 	temp.f32 = float(ctx.f0.f64);
17038: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
17039: 	// lwz r10,88(r4)
17040: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
17041: 	// stw r10,88(r3)
17042: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
17043: 	// lhz r10,92(r4)
17044: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
17045: 	// sth r10,92(r3)
17046: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
17047: 	// lhz r10,94(r4)
17048: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
17049: 	// sth r10,94(r3)
17050: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
17051: 	// lfs f0,96(r4)
17052: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
17053: 	ctx.f0.f64 = double(temp.f32);
17054: 	// stfs f0,96(r3)
17055: 	temp.f32 = float(ctx.f0.f64);
17056: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
17057: 	// lbz r10,100(r4)
17058: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
17059: 	// stb r10,100(r3)
17060: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
17061: 	// lbz r10,101(r4)
17062: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
17063: 	// stb r10,101(r3)
HIT 129: dllshotfcfireball\harmonyrecomp_recomp.0.cpp:17302 sub_83A16F48 entry=17163 base=r30 // lfs f0,84(r30)
17282: 	// stw r11,64(r31)
17283: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
17284: 	// lwz r11,68(r30)
17285: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
17286: 	// stw r11,68(r31)
17287: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
17288: 	// lwz r11,72(r30)
17289: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
17290: 	// stw r11,72(r31)
17291: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
17292: 	// lwz r11,76(r30)
17293: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
17294: 	// stw r11,76(r31)
17295: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
17296: 	// lfs f0,80(r30)
17297: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17298: 	ctx.f0.f64 = double(temp.f32);
17299: 	// stfs f0,80(r31)
17300: 	temp.f32 = float(ctx.f0.f64);
17301: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17302: 	// lfs f0,84(r30)
17303: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17304: 	ctx.f0.f64 = double(temp.f32);
17305: 	// stfs f0,84(r31)
17306: 	temp.f32 = float(ctx.f0.f64);
17307: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17308: 	// lwz r11,88(r30)
17309: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17310: 	// stw r11,88(r31)
17311: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17312: 	// lhz r11,92(r30)
17313: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17314: 	// sth r11,92(r31)
17315: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17316: 	// lhz r11,94(r30)
17317: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17318: 	// sth r11,94(r31)
17319: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17320: 	// lfs f0,96(r30)
17321: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17322: 	ctx.f0.f64 = double(temp.f32);
17323: 	// stfs f0,96(r31)
17324: 	temp.f32 = float(ctx.f0.f64);
17325: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17326: 	// lbz r11,100(r30)
17327: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17328: 	// stb r11,100(r31)
17329: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17330: 	// lbz r11,101(r30)
17331: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17332: 	// stb r11,101(r31)
HIT 130: dllshotfcgshuriken\harmonyrecomp_recomp.0.cpp:16786 sub_84996BE0 entry=16648 base=r4 // lfs f0,84(r4)
16766: 	// stw r10,64(r3)
16767: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
16768: 	// lwz r10,68(r4)
16769: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
16770: 	// stw r10,68(r3)
16771: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
16772: 	// lwz r10,72(r4)
16773: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
16774: 	// stw r10,72(r3)
16775: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
16776: 	// lwz r10,76(r4)
16777: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
16778: 	// stw r10,76(r3)
16779: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
16780: 	// lfs f0,80(r4)
16781: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
16782: 	ctx.f0.f64 = double(temp.f32);
16783: 	// stfs f0,80(r3)
16784: 	temp.f32 = float(ctx.f0.f64);
16785: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
16786: 	// lfs f0,84(r4)
16787: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
16788: 	ctx.f0.f64 = double(temp.f32);
16789: 	// stfs f0,84(r3)
16790: 	temp.f32 = float(ctx.f0.f64);
16791: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
16792: 	// lwz r10,88(r4)
16793: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
16794: 	// stw r10,88(r3)
16795: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
16796: 	// lhz r10,92(r4)
16797: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
16798: 	// sth r10,92(r3)
16799: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
16800: 	// lhz r10,94(r4)
16801: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
16802: 	// sth r10,94(r3)
16803: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
16804: 	// lfs f0,96(r4)
16805: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
16806: 	ctx.f0.f64 = double(temp.f32);
16807: 	// stfs f0,96(r3)
16808: 	temp.f32 = float(ctx.f0.f64);
16809: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
16810: 	// lbz r10,100(r4)
16811: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
16812: 	// stb r10,100(r3)
16813: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
16814: 	// lbz r10,101(r4)
16815: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
16816: 	// stb r10,101(r3)
HIT 131: dllshotfcgshuriken\harmonyrecomp_recomp.0.cpp:17055 sub_84996DC0 entry=16916 base=r30 // lfs f0,84(r30)
17035: 	// stw r11,64(r31)
17036: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
17037: 	// lwz r11,68(r30)
17038: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
17039: 	// stw r11,68(r31)
17040: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
17041: 	// lwz r11,72(r30)
17042: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
17043: 	// stw r11,72(r31)
17044: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
17045: 	// lwz r11,76(r30)
17046: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
17047: 	// stw r11,76(r31)
17048: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
17049: 	// lfs f0,80(r30)
17050: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17051: 	ctx.f0.f64 = double(temp.f32);
17052: 	// stfs f0,80(r31)
17053: 	temp.f32 = float(ctx.f0.f64);
17054: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17055: 	// lfs f0,84(r30)
17056: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17057: 	ctx.f0.f64 = double(temp.f32);
17058: 	// stfs f0,84(r31)
17059: 	temp.f32 = float(ctx.f0.f64);
17060: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17061: 	// lwz r11,88(r30)
17062: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17063: 	// stw r11,88(r31)
17064: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17065: 	// lhz r11,92(r30)
17066: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17067: 	// sth r11,92(r31)
17068: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17069: 	// lhz r11,94(r30)
17070: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17071: 	// sth r11,94(r31)
17072: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17073: 	// lfs f0,96(r30)
17074: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17075: 	ctx.f0.f64 = double(temp.f32);
17076: 	// stfs f0,96(r31)
17077: 	temp.f32 = float(ctx.f0.f64);
17078: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17079: 	// lbz r11,100(r30)
17080: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17081: 	// stb r11,100(r31)
17082: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17083: 	// lbz r11,101(r30)
17084: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17085: 	// stb r11,101(r31)
HIT 132: dllshotfchadouken\harmonyrecomp_recomp.0.cpp:16743 sub_84A16B98 entry=16605 base=r4 // lfs f0,84(r4)
16723: 	// stw r10,64(r3)
16724: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
16725: 	// lwz r10,68(r4)
16726: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
16727: 	// stw r10,68(r3)
16728: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
16729: 	// lwz r10,72(r4)
16730: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
16731: 	// stw r10,72(r3)
16732: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
16733: 	// lwz r10,76(r4)
16734: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
16735: 	// stw r10,76(r3)
16736: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
16737: 	// lfs f0,80(r4)
16738: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
16739: 	ctx.f0.f64 = double(temp.f32);
16740: 	// stfs f0,80(r3)
16741: 	temp.f32 = float(ctx.f0.f64);
16742: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
16743: 	// lfs f0,84(r4)
16744: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
16745: 	ctx.f0.f64 = double(temp.f32);
16746: 	// stfs f0,84(r3)
16747: 	temp.f32 = float(ctx.f0.f64);
16748: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
16749: 	// lwz r10,88(r4)
16750: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
16751: 	// stw r10,88(r3)
16752: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
16753: 	// lhz r10,92(r4)
16754: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
16755: 	// sth r10,92(r3)
16756: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
16757: 	// lhz r10,94(r4)
16758: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
16759: 	// sth r10,94(r3)
16760: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
16761: 	// lfs f0,96(r4)
16762: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
16763: 	ctx.f0.f64 = double(temp.f32);
16764: 	// stfs f0,96(r3)
16765: 	temp.f32 = float(ctx.f0.f64);
16766: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
16767: 	// lbz r10,100(r4)
16768: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
16769: 	// stb r10,100(r3)
16770: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
16771: 	// lbz r10,101(r4)
16772: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
16773: 	// stb r10,101(r3)
HIT 133: dllshotfchadouken\harmonyrecomp_recomp.0.cpp:17012 sub_84A16D78 entry=16873 base=r30 // lfs f0,84(r30)
16992: 	// stw r11,64(r31)
16993: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
16994: 	// lwz r11,68(r30)
16995: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
16996: 	// stw r11,68(r31)
16997: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
16998: 	// lwz r11,72(r30)
16999: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
17000: 	// stw r11,72(r31)
17001: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
17002: 	// lwz r11,76(r30)
17003: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
17004: 	// stw r11,76(r31)
17005: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
17006: 	// lfs f0,80(r30)
17007: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17008: 	ctx.f0.f64 = double(temp.f32);
17009: 	// stfs f0,80(r31)
17010: 	temp.f32 = float(ctx.f0.f64);
17011: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17012: 	// lfs f0,84(r30)
17013: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17014: 	ctx.f0.f64 = double(temp.f32);
17015: 	// stfs f0,84(r31)
17016: 	temp.f32 = float(ctx.f0.f64);
17017: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17018: 	// lwz r11,88(r30)
17019: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17020: 	// stw r11,88(r31)
17021: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17022: 	// lhz r11,92(r30)
17023: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17024: 	// sth r11,92(r31)
17025: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17026: 	// lhz r11,94(r30)
17027: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17028: 	// sth r11,94(r31)
17029: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17030: 	// lfs f0,96(r30)
17031: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17032: 	ctx.f0.f64 = double(temp.f32);
17033: 	// stfs f0,96(r31)
17034: 	temp.f32 = float(ctx.f0.f64);
17035: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17036: 	// lbz r11,100(r30)
17037: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17038: 	// stb r11,100(r31)
17039: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17040: 	// lbz r11,101(r30)
17041: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17042: 	// stb r11,101(r31)
HIT 134: dllshotfcmdaiko\harmonyrecomp_recomp.0.cpp:16530 sub_84896A28 entry=16392 base=r4 // lfs f0,84(r4)
16510: 	// stw r10,64(r3)
16511: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
16512: 	// lwz r10,68(r4)
16513: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
16514: 	// stw r10,68(r3)
16515: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
16516: 	// lwz r10,72(r4)
16517: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
16518: 	// stw r10,72(r3)
16519: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
16520: 	// lwz r10,76(r4)
16521: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
16522: 	// stw r10,76(r3)
16523: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
16524: 	// lfs f0,80(r4)
16525: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
16526: 	ctx.f0.f64 = double(temp.f32);
16527: 	// stfs f0,80(r3)
16528: 	temp.f32 = float(ctx.f0.f64);
16529: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
16530: 	// lfs f0,84(r4)
16531: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
16532: 	ctx.f0.f64 = double(temp.f32);
16533: 	// stfs f0,84(r3)
16534: 	temp.f32 = float(ctx.f0.f64);
16535: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
16536: 	// lwz r10,88(r4)
16537: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
16538: 	// stw r10,88(r3)
16539: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
16540: 	// lhz r10,92(r4)
16541: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
16542: 	// sth r10,92(r3)
16543: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
16544: 	// lhz r10,94(r4)
16545: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
16546: 	// sth r10,94(r3)
16547: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
16548: 	// lfs f0,96(r4)
16549: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
16550: 	ctx.f0.f64 = double(temp.f32);
16551: 	// stfs f0,96(r3)
16552: 	temp.f32 = float(ctx.f0.f64);
16553: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
16554: 	// lbz r10,100(r4)
16555: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
16556: 	// stb r10,100(r3)
16557: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
16558: 	// lbz r10,101(r4)
16559: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
16560: 	// stb r10,101(r3)
HIT 135: dllshotfcmdaiko\harmonyrecomp_recomp.0.cpp:16799 sub_84896C08 entry=16660 base=r30 // lfs f0,84(r30)
16779: 	// stw r11,64(r31)
16780: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
16781: 	// lwz r11,68(r30)
16782: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
16783: 	// stw r11,68(r31)
16784: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
16785: 	// lwz r11,72(r30)
16786: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
16787: 	// stw r11,72(r31)
16788: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
16789: 	// lwz r11,76(r30)
16790: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
16791: 	// stw r11,76(r31)
16792: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
16793: 	// lfs f0,80(r30)
16794: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
16795: 	ctx.f0.f64 = double(temp.f32);
16796: 	// stfs f0,80(r31)
16797: 	temp.f32 = float(ctx.f0.f64);
16798: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
16799: 	// lfs f0,84(r30)
16800: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
16801: 	ctx.f0.f64 = double(temp.f32);
16802: 	// stfs f0,84(r31)
16803: 	temp.f32 = float(ctx.f0.f64);
16804: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
16805: 	// lwz r11,88(r30)
16806: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
16807: 	// stw r11,88(r31)
16808: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
16809: 	// lhz r11,92(r30)
16810: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
16811: 	// sth r11,92(r31)
16812: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
16813: 	// lhz r11,94(r30)
16814: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
16815: 	// sth r11,94(r31)
16816: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
16817: 	// lfs f0,96(r30)
16818: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
16819: 	ctx.f0.f64 = double(temp.f32);
16820: 	// stfs f0,96(r31)
16821: 	temp.f32 = float(ctx.f0.f64);
16822: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
16823: 	// lbz r11,100(r30)
16824: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
16825: 	// stb r11,100(r31)
16826: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
16827: 	// lbz r11,101(r30)
16828: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
16829: 	// stb r11,101(r31)
HIT 136: dllshotfcvkshot\harmonyrecomp_recomp.0.cpp:16735 sub_83C96B90 entry=16597 base=r4 // lfs f0,84(r4)
16715: 	// stw r10,64(r3)
16716: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
16717: 	// lwz r10,68(r4)
16718: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
16719: 	// stw r10,68(r3)
16720: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
16721: 	// lwz r10,72(r4)
16722: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
16723: 	// stw r10,72(r3)
16724: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
16725: 	// lwz r10,76(r4)
16726: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
16727: 	// stw r10,76(r3)
16728: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
16729: 	// lfs f0,80(r4)
16730: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
16731: 	ctx.f0.f64 = double(temp.f32);
16732: 	// stfs f0,80(r3)
16733: 	temp.f32 = float(ctx.f0.f64);
16734: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
16735: 	// lfs f0,84(r4)
16736: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
16737: 	ctx.f0.f64 = double(temp.f32);
16738: 	// stfs f0,84(r3)
16739: 	temp.f32 = float(ctx.f0.f64);
16740: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
16741: 	// lwz r10,88(r4)
16742: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
16743: 	// stw r10,88(r3)
16744: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
16745: 	// lhz r10,92(r4)
16746: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
16747: 	// sth r10,92(r3)
16748: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
16749: 	// lhz r10,94(r4)
16750: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
16751: 	// sth r10,94(r3)
16752: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
16753: 	// lfs f0,96(r4)
16754: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
16755: 	ctx.f0.f64 = double(temp.f32);
16756: 	// stfs f0,96(r3)
16757: 	temp.f32 = float(ctx.f0.f64);
16758: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
16759: 	// lbz r10,100(r4)
16760: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
16761: 	// stb r10,100(r3)
16762: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
16763: 	// lbz r10,101(r4)
16764: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
16765: 	// stb r10,101(r3)
HIT 137: dllshotfcvkshot\harmonyrecomp_recomp.0.cpp:17004 sub_83C96D70 entry=16865 base=r30 // lfs f0,84(r30)
16984: 	// stw r11,64(r31)
16985: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
16986: 	// lwz r11,68(r30)
16987: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
16988: 	// stw r11,68(r31)
16989: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
16990: 	// lwz r11,72(r30)
16991: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
16992: 	// stw r11,72(r31)
16993: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
16994: 	// lwz r11,76(r30)
16995: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
16996: 	// stw r11,76(r31)
16997: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
16998: 	// lfs f0,80(r30)
16999: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17000: 	ctx.f0.f64 = double(temp.f32);
17001: 	// stfs f0,80(r31)
17002: 	temp.f32 = float(ctx.f0.f64);
17003: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17004: 	// lfs f0,84(r30)
17005: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17006: 	ctx.f0.f64 = double(temp.f32);
17007: 	// stfs f0,84(r31)
17008: 	temp.f32 = float(ctx.f0.f64);
17009: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17010: 	// lwz r11,88(r30)
17011: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17012: 	// stw r11,88(r31)
17013: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17014: 	// lhz r11,92(r30)
17015: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17016: 	// sth r11,92(r31)
17017: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17018: 	// lhz r11,94(r30)
17019: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17020: 	// sth r11,94(r31)
17021: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17022: 	// lfs f0,96(r30)
17023: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17024: 	ctx.f0.f64 = double(temp.f32);
17025: 	// stfs f0,96(r31)
17026: 	temp.f32 = float(ctx.f0.f64);
17027: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17028: 	// lbz r11,100(r30)
17029: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17030: 	// stb r11,100(r31)
17031: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17032: 	// lbz r11,101(r30)
17033: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17034: 	// stb r11,101(r31)
HIT 138: dllshotfumaryukotsushot\harmonyrecomp_recomp.0.cpp:17830 sub_854172C8 entry=17692 base=r4 // lfs f0,84(r4)
17810: 	// stw r10,64(r3)
17811: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
17812: 	// lwz r10,68(r4)
17813: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
17814: 	// stw r10,68(r3)
17815: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
17816: 	// lwz r10,72(r4)
17817: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
17818: 	// stw r10,72(r3)
17819: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
17820: 	// lwz r10,76(r4)
17821: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
17822: 	// stw r10,76(r3)
17823: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
17824: 	// lfs f0,80(r4)
17825: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
17826: 	ctx.f0.f64 = double(temp.f32);
17827: 	// stfs f0,80(r3)
17828: 	temp.f32 = float(ctx.f0.f64);
17829: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
17830: 	// lfs f0,84(r4)
17831: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
17832: 	ctx.f0.f64 = double(temp.f32);
17833: 	// stfs f0,84(r3)
17834: 	temp.f32 = float(ctx.f0.f64);
17835: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
17836: 	// lwz r10,88(r4)
17837: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
17838: 	// stw r10,88(r3)
17839: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
17840: 	// lhz r10,92(r4)
17841: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
17842: 	// sth r10,92(r3)
17843: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
17844: 	// lhz r10,94(r4)
17845: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
17846: 	// sth r10,94(r3)
17847: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
17848: 	// lfs f0,96(r4)
17849: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
17850: 	ctx.f0.f64 = double(temp.f32);
17851: 	// stfs f0,96(r3)
17852: 	temp.f32 = float(ctx.f0.f64);
17853: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
17854: 	// lbz r10,100(r4)
17855: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
17856: 	// stb r10,100(r3)
17857: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
17858: 	// lbz r10,101(r4)
17859: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
17860: 	// stb r10,101(r3)
HIT 139: dllshotfumaryukotsushot\harmonyrecomp_recomp.0.cpp:18099 sub_854174A8 entry=17960 base=r30 // lfs f0,84(r30)
18079: 	// stw r11,64(r31)
18080: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
18081: 	// lwz r11,68(r30)
18082: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
18083: 	// stw r11,68(r31)
18084: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
18085: 	// lwz r11,72(r30)
18086: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
18087: 	// stw r11,72(r31)
18088: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
18089: 	// lwz r11,76(r30)
18090: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
18091: 	// stw r11,76(r31)
18092: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
18093: 	// lfs f0,80(r30)
18094: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
18095: 	ctx.f0.f64 = double(temp.f32);
18096: 	// stfs f0,80(r31)
18097: 	temp.f32 = float(ctx.f0.f64);
18098: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
18099: 	// lfs f0,84(r30)
18100: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
18101: 	ctx.f0.f64 = double(temp.f32);
18102: 	// stfs f0,84(r31)
18103: 	temp.f32 = float(ctx.f0.f64);
18104: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
18105: 	// lwz r11,88(r30)
18106: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
18107: 	// stw r11,88(r31)
18108: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
18109: 	// lhz r11,92(r30)
18110: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
18111: 	// sth r11,92(r31)
18112: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
18113: 	// lhz r11,94(r30)
18114: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
18115: 	// sth r11,94(r31)
18116: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
18117: 	// lfs f0,96(r30)
18118: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
18119: 	ctx.f0.f64 = double(temp.f32);
18120: 	// stfs f0,96(r31)
18121: 	temp.f32 = float(ctx.f0.f64);
18122: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
18123: 	// lbz r11,100(r30)
18124: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
18125: 	// stb r11,100(r31)
18126: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
18127: 	// lbz r11,101(r30)
18128: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
18129: 	// stb r11,101(r31)
HIT 140: dllshotfumaryukotsusoul\harmonyrecomp_recomp.0.cpp:16768 sub_85596BB8 entry=16630 base=r4 // lfs f0,84(r4)
16748: 	// stw r10,64(r3)
16749: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
16750: 	// lwz r10,68(r4)
16751: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
16752: 	// stw r10,68(r3)
16753: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
16754: 	// lwz r10,72(r4)
16755: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
16756: 	// stw r10,72(r3)
16757: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
16758: 	// lwz r10,76(r4)
16759: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
16760: 	// stw r10,76(r3)
16761: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
16762: 	// lfs f0,80(r4)
16763: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
16764: 	ctx.f0.f64 = double(temp.f32);
16765: 	// stfs f0,80(r3)
16766: 	temp.f32 = float(ctx.f0.f64);
16767: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
16768: 	// lfs f0,84(r4)
16769: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
16770: 	ctx.f0.f64 = double(temp.f32);
16771: 	// stfs f0,84(r3)
16772: 	temp.f32 = float(ctx.f0.f64);
16773: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
16774: 	// lwz r10,88(r4)
16775: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
16776: 	// stw r10,88(r3)
16777: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
16778: 	// lhz r10,92(r4)
16779: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
16780: 	// sth r10,92(r3)
16781: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
16782: 	// lhz r10,94(r4)
16783: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
16784: 	// sth r10,94(r3)
16785: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
16786: 	// lfs f0,96(r4)
16787: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
16788: 	ctx.f0.f64 = double(temp.f32);
16789: 	// stfs f0,96(r3)
16790: 	temp.f32 = float(ctx.f0.f64);
16791: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
16792: 	// lbz r10,100(r4)
16793: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
16794: 	// stb r10,100(r3)
16795: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
16796: 	// lbz r10,101(r4)
16797: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
16798: 	// stb r10,101(r3)
HIT 141: dllshotfumaryukotsusoul\harmonyrecomp_recomp.0.cpp:17037 sub_85596D98 entry=16898 base=r30 // lfs f0,84(r30)
17017: 	// stw r11,64(r31)
17018: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
17019: 	// lwz r11,68(r30)
17020: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
17021: 	// stw r11,68(r31)
17022: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
17023: 	// lwz r11,72(r30)
17024: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
17025: 	// stw r11,72(r31)
17026: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
17027: 	// lwz r11,76(r30)
17028: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
17029: 	// stw r11,76(r31)
17030: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
17031: 	// lfs f0,80(r30)
17032: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17033: 	ctx.f0.f64 = double(temp.f32);
17034: 	// stfs f0,80(r31)
17035: 	temp.f32 = float(ctx.f0.f64);
17036: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17037: 	// lfs f0,84(r30)
17038: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17039: 	ctx.f0.f64 = double(temp.f32);
17040: 	// stfs f0,84(r31)
17041: 	temp.f32 = float(ctx.f0.f64);
17042: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17043: 	// lwz r11,88(r30)
17044: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17045: 	// stw r11,88(r31)
17046: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17047: 	// lhz r11,92(r30)
17048: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17049: 	// sth r11,92(r31)
17050: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17051: 	// lhz r11,94(r30)
17052: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17053: 	// sth r11,94(r31)
17054: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17055: 	// lfs f0,96(r30)
17056: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17057: 	ctx.f0.f64 = double(temp.f32);
17058: 	// stfs f0,96(r31)
17059: 	temp.f32 = float(ctx.f0.f64);
17060: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17061: 	// lbz r11,100(r30)
17062: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17063: 	// stb r11,100(r31)
17064: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17065: 	// lbz r11,101(r30)
17066: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17067: 	// stb r11,101(r31)
HIT 142: dllshotglyphacerbatus\harmonyrecomp_recomp.0.cpp:19724 sub_84B17F20 entry=19586 base=r4 // lfs f0,84(r4)
19704: 	// stw r10,64(r3)
19705: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
19706: 	// lwz r10,68(r4)
19707: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
19708: 	// stw r10,68(r3)
19709: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
19710: 	// lwz r10,72(r4)
19711: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
19712: 	// stw r10,72(r3)
19713: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
19714: 	// lwz r10,76(r4)
19715: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
19716: 	// stw r10,76(r3)
19717: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
19718: 	// lfs f0,80(r4)
19719: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
19720: 	ctx.f0.f64 = double(temp.f32);
19721: 	// stfs f0,80(r3)
19722: 	temp.f32 = float(ctx.f0.f64);
19723: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
19724: 	// lfs f0,84(r4)
19725: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
19726: 	ctx.f0.f64 = double(temp.f32);
19727: 	// stfs f0,84(r3)
19728: 	temp.f32 = float(ctx.f0.f64);
19729: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
19730: 	// lwz r10,88(r4)
19731: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
19732: 	// stw r10,88(r3)
19733: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
19734: 	// lhz r10,92(r4)
19735: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
19736: 	// sth r10,92(r3)
19737: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
19738: 	// lhz r10,94(r4)
19739: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
19740: 	// sth r10,94(r3)
19741: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
19742: 	// lfs f0,96(r4)
19743: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
19744: 	ctx.f0.f64 = double(temp.f32);
19745: 	// stfs f0,96(r3)
19746: 	temp.f32 = float(ctx.f0.f64);
19747: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
19748: 	// lbz r10,100(r4)
19749: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
19750: 	// stb r10,100(r3)
19751: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
19752: 	// lbz r10,101(r4)
19753: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
19754: 	// stb r10,101(r3)
HIT 143: dllshotglyphacerbatus\harmonyrecomp_recomp.0.cpp:19993 sub_84B18100 entry=19854 base=r30 // lfs f0,84(r30)
19973: 	// stw r11,64(r31)
19974: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
19975: 	// lwz r11,68(r30)
19976: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
19977: 	// stw r11,68(r31)
19978: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
19979: 	// lwz r11,72(r30)
19980: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
19981: 	// stw r11,72(r31)
19982: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
19983: 	// lwz r11,76(r30)
19984: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
19985: 	// stw r11,76(r31)
19986: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
19987: 	// lfs f0,80(r30)
19988: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
19989: 	ctx.f0.f64 = double(temp.f32);
19990: 	// stfs f0,80(r31)
19991: 	temp.f32 = float(ctx.f0.f64);
19992: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
19993: 	// lfs f0,84(r30)
19994: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
19995: 	ctx.f0.f64 = double(temp.f32);
19996: 	// stfs f0,84(r31)
19997: 	temp.f32 = float(ctx.f0.f64);
19998: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
19999: 	// lwz r11,88(r30)
20000: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
20001: 	// stw r11,88(r31)
20002: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
20003: 	// lhz r11,92(r30)
20004: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
20005: 	// sth r11,92(r31)
20006: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
20007: 	// lhz r11,94(r30)
20008: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
20009: 	// sth r11,94(r31)
20010: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
20011: 	// lfs f0,96(r30)
20012: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
20013: 	ctx.f0.f64 = double(temp.f32);
20014: 	// stfs f0,96(r31)
20015: 	temp.f32 = float(ctx.f0.f64);
20016: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
20017: 	// lbz r11,100(r30)
20018: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
20019: 	// stb r11,100(r31)
20020: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
20021: 	// lbz r11,101(r30)
20022: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
20023: 	// stb r11,101(r31)
HIT 144: dllshotglyphdextrocustos\harmonyrecomp_recomp.0.cpp:16904 sub_84C96C68 entry=16766 base=r4 // lfs f0,84(r4)
16884: 	// stw r10,64(r3)
16885: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
16886: 	// lwz r10,68(r4)
16887: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
16888: 	// stw r10,68(r3)
16889: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
16890: 	// lwz r10,72(r4)
16891: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
16892: 	// stw r10,72(r3)
16893: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
16894: 	// lwz r10,76(r4)
16895: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
16896: 	// stw r10,76(r3)
16897: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
16898: 	// lfs f0,80(r4)
16899: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
16900: 	ctx.f0.f64 = double(temp.f32);
16901: 	// stfs f0,80(r3)
16902: 	temp.f32 = float(ctx.f0.f64);
16903: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
16904: 	// lfs f0,84(r4)
16905: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
16906: 	ctx.f0.f64 = double(temp.f32);
16907: 	// stfs f0,84(r3)
16908: 	temp.f32 = float(ctx.f0.f64);
16909: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
16910: 	// lwz r10,88(r4)
16911: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
16912: 	// stw r10,88(r3)
16913: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
16914: 	// lhz r10,92(r4)
16915: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
16916: 	// sth r10,92(r3)
16917: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
16918: 	// lhz r10,94(r4)
16919: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
16920: 	// sth r10,94(r3)
16921: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
16922: 	// lfs f0,96(r4)
16923: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
16924: 	ctx.f0.f64 = double(temp.f32);
16925: 	// stfs f0,96(r3)
16926: 	temp.f32 = float(ctx.f0.f64);
16927: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
16928: 	// lbz r10,100(r4)
16929: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
16930: 	// stb r10,100(r3)
16931: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
16932: 	// lbz r10,101(r4)
16933: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
16934: 	// stb r10,101(r3)
HIT 145: dllshotglyphdextrocustos\harmonyrecomp_recomp.0.cpp:17173 sub_84C96E48 entry=17034 base=r30 // lfs f0,84(r30)
17153: 	// stw r11,64(r31)
17154: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
17155: 	// lwz r11,68(r30)
17156: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
17157: 	// stw r11,68(r31)
17158: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
17159: 	// lwz r11,72(r30)
17160: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
17161: 	// stw r11,72(r31)
17162: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
17163: 	// lwz r11,76(r30)
17164: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
17165: 	// stw r11,76(r31)
17166: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
17167: 	// lfs f0,80(r30)
17168: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
17169: 	ctx.f0.f64 = double(temp.f32);
17170: 	// stfs f0,80(r31)
17171: 	temp.f32 = float(ctx.f0.f64);
17172: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
17173: 	// lfs f0,84(r30)
17174: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
17175: 	ctx.f0.f64 = double(temp.f32);
17176: 	// stfs f0,84(r31)
17177: 	temp.f32 = float(ctx.f0.f64);
17178: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
17179: 	// lwz r11,88(r30)
17180: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
17181: 	// stw r11,88(r31)
17182: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
17183: 	// lhz r11,92(r30)
17184: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
17185: 	// sth r11,92(r31)
17186: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
17187: 	// lhz r11,94(r30)
17188: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
17189: 	// sth r11,94(r31)
17190: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
17191: 	// lfs f0,96(r30)
17192: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
17193: 	ctx.f0.f64 = double(temp.f32);
17194: 	// stfs f0,96(r31)
17195: 	temp.f32 = float(ctx.f0.f64);
17196: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
17197: 	// lbz r11,100(r30)
17198: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
17199: 	// stb r11,100(r31)
17200: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
17201: 	// lbz r11,101(r30)
17202: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
17203: 	// stb r11,101(r31)
HIT 146: dllshotglyphglobus\harmonyrecomp_recomp.0.cpp:18101 sub_84797460 entry=17963 base=r4 // lfs f0,84(r4)
18081: 	// stw r10,64(r3)
18082: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
18083: 	// lwz r10,68(r4)
18084: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
18085: 	// stw r10,68(r3)
18086: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
18087: 	// lwz r10,72(r4)
18088: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
18089: 	// stw r10,72(r3)
18090: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
18091: 	// lwz r10,76(r4)
18092: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
18093: 	// stw r10,76(r3)
18094: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
18095: 	// lfs f0,80(r4)
18096: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
18097: 	ctx.f0.f64 = double(temp.f32);
18098: 	// stfs f0,80(r3)
18099: 	temp.f32 = float(ctx.f0.f64);
18100: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
18101: 	// lfs f0,84(r4)
18102: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
18103: 	ctx.f0.f64 = double(temp.f32);
18104: 	// stfs f0,84(r3)
18105: 	temp.f32 = float(ctx.f0.f64);
18106: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
18107: 	// lwz r10,88(r4)
18108: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
18109: 	// stw r10,88(r3)
18110: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
18111: 	// lhz r10,92(r4)
18112: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
18113: 	// sth r10,92(r3)
18114: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
18115: 	// lhz r10,94(r4)
18116: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
18117: 	// sth r10,94(r3)
18118: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
18119: 	// lfs f0,96(r4)
18120: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
18121: 	ctx.f0.f64 = double(temp.f32);
18122: 	// stfs f0,96(r3)
18123: 	temp.f32 = float(ctx.f0.f64);
18124: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
18125: 	// lbz r10,100(r4)
18126: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
18127: 	// stb r10,100(r3)
18128: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
18129: 	// lbz r10,101(r4)
18130: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
18131: 	// stb r10,101(r3)
HIT 147: dllshotglyphglobus\harmonyrecomp_recomp.0.cpp:18370 sub_84797640 entry=18231 base=r30 // lfs f0,84(r30)
18350: 	// stw r11,64(r31)
18351: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
18352: 	// lwz r11,68(r30)
18353: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
18354: 	// stw r11,68(r31)
18355: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
18356: 	// lwz r11,72(r30)
18357: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
18358: 	// stw r11,72(r31)
18359: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
18360: 	// lwz r11,76(r30)
18361: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
18362: 	// stw r11,76(r31)
18363: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
18364: 	// lfs f0,80(r30)
18365: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
18366: 	ctx.f0.f64 = double(temp.f32);
18367: 	// stfs f0,80(r31)
18368: 	temp.f32 = float(ctx.f0.f64);
18369: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
18370: 	// lfs f0,84(r30)
18371: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
18372: 	ctx.f0.f64 = double(temp.f32);
18373: 	// stfs f0,84(r31)
18374: 	temp.f32 = float(ctx.f0.f64);
18375: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
18376: 	// lwz r11,88(r30)
18377: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
18378: 	// stw r11,88(r31)
18379: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
18380: 	// lhz r11,92(r30)
18381: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
18382: 	// sth r11,92(r31)
18383: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
18384: 	// lhz r11,94(r30)
18385: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
18386: 	// sth r11,94(r31)
18387: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
18388: 	// lfs f0,96(r30)
18389: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
18390: 	ctx.f0.f64 = double(temp.f32);
18391: 	// stfs f0,96(r31)
18392: 	temp.f32 = float(ctx.f0.f64);
18393: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
18394: 	// lbz r11,100(r30)
18395: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
18396: 	// stb r11,100(r31)
18397: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
18398: 	// lbz r11,101(r30)
18399: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
18400: 	// stb r11,101(r31)
HIT 148: dllshotglyphluminatio\harmonyrecomp_recomp.0.cpp:20312 sub_84E982E8 entry=20174 base=r4 // lfs f0,84(r4)
20292: 	// stw r10,64(r3)
20293: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
20294: 	// lwz r10,68(r4)
20295: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
20296: 	// stw r10,68(r3)
20297: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
20298: 	// lwz r10,72(r4)
20299: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
20300: 	// stw r10,72(r3)
20301: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
20302: 	// lwz r10,76(r4)
20303: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
20304: 	// stw r10,76(r3)
20305: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
20306: 	// lfs f0,80(r4)
20307: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
20308: 	ctx.f0.f64 = double(temp.f32);
20309: 	// stfs f0,80(r3)
20310: 	temp.f32 = float(ctx.f0.f64);
20311: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
20312: 	// lfs f0,84(r4)
20313: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
20314: 	ctx.f0.f64 = double(temp.f32);
20315: 	// stfs f0,84(r3)
20316: 	temp.f32 = float(ctx.f0.f64);
20317: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
20318: 	// lwz r10,88(r4)
20319: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
20320: 	// stw r10,88(r3)
20321: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
20322: 	// lhz r10,92(r4)
20323: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
20324: 	// sth r10,92(r3)
20325: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
20326: 	// lhz r10,94(r4)
20327: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
20328: 	// sth r10,94(r3)
20329: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
20330: 	// lfs f0,96(r4)
20331: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
20332: 	ctx.f0.f64 = double(temp.f32);
20333: 	// stfs f0,96(r3)
20334: 	temp.f32 = float(ctx.f0.f64);
20335: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
20336: 	// lbz r10,100(r4)
20337: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
20338: 	// stb r10,100(r3)
20339: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
20340: 	// lbz r10,101(r4)
20341: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
20342: 	// stb r10,101(r3)
HIT 149: dllshotglyphluminatio\harmonyrecomp_recomp.0.cpp:20581 sub_84E984C8 entry=20442 base=r30 // lfs f0,84(r30)
20561: 	// stw r11,64(r31)
20562: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r11.u32);
20563: 	// lwz r11,68(r30)
20564: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
20565: 	// stw r11,68(r31)
20566: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
20567: 	// lwz r11,72(r30)
20568: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 72);
20569: 	// stw r11,72(r31)
20570: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r11.u32);
20571: 	// lwz r11,76(r30)
20572: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 76);
20573: 	// stw r11,76(r31)
20574: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
20575: 	// lfs f0,80(r30)
20576: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
20577: 	ctx.f0.f64 = double(temp.f32);
20578: 	// stfs f0,80(r31)
20579: 	temp.f32 = float(ctx.f0.f64);
20580: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
20581: 	// lfs f0,84(r30)
20582: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 84);
20583: 	ctx.f0.f64 = double(temp.f32);
20584: 	// stfs f0,84(r31)
20585: 	temp.f32 = float(ctx.f0.f64);
20586: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
20587: 	// lwz r11,88(r30)
20588: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 88);
20589: 	// stw r11,88(r31)
20590: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r11.u32);
20591: 	// lhz r11,92(r30)
20592: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 92);
20593: 	// sth r11,92(r31)
20594: 	REX_STORE_U16(ctx.r31.u32 + 92, ctx.r11.u16);
20595: 	// lhz r11,94(r30)
20596: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 94);
20597: 	// sth r11,94(r31)
20598: 	REX_STORE_U16(ctx.r31.u32 + 94, ctx.r11.u16);
20599: 	// lfs f0,96(r30)
20600: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 96);
20601: 	ctx.f0.f64 = double(temp.f32);
20602: 	// stfs f0,96(r31)
20603: 	temp.f32 = float(ctx.f0.f64);
20604: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
20605: 	// lbz r11,100(r30)
20606: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 100);
20607: 	// stb r11,100(r31)
20608: 	REX_STORE_U8(ctx.r31.u32 + 100, ctx.r11.u8);
20609: 	// lbz r11,101(r30)
20610: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 101);
20611: 	// stb r11,101(r31)
HIT 150: dllshotglyphsinestrocustos\harmonyrecomp_recomp.0.cpp:16904 sub_84D16C68 entry=16766 base=r4 // lfs f0,84(r4)
16884: 	// stw r10,64(r3)
16885: 	REX_STORE_U32(ctx.r3.u32 + 64, ctx.r10.u32);
16886: 	// lwz r10,68(r4)
16887: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 68);
16888: 	// stw r10,68(r3)
16889: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r10.u32);
16890: 	// lwz r10,72(r4)
16891: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 72);
16892: 	// stw r10,72(r3)
16893: 	REX_STORE_U32(ctx.r3.u32 + 72, ctx.r10.u32);
16894: 	// lwz r10,76(r4)
16895: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 76);
16896: 	// stw r10,76(r3)
16897: 	REX_STORE_U32(ctx.r3.u32 + 76, ctx.r10.u32);
16898: 	// lfs f0,80(r4)
16899: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 80);
16900: 	ctx.f0.f64 = double(temp.f32);
16901: 	// stfs f0,80(r3)
16902: 	temp.f32 = float(ctx.f0.f64);
16903: 	REX_STORE_U32(ctx.r3.u32 + 80, temp.u32);
16904: 	// lfs f0,84(r4)
16905: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 84);
16906: 	ctx.f0.f64 = double(temp.f32);
16907: 	// stfs f0,84(r3)
16908: 	temp.f32 = float(ctx.f0.f64);
16909: 	REX_STORE_U32(ctx.r3.u32 + 84, temp.u32);
16910: 	// lwz r10,88(r4)
16911: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r4.u32 + 88);
16912: 	// stw r10,88(r3)
16913: 	REX_STORE_U32(ctx.r3.u32 + 88, ctx.r10.u32);
16914: 	// lhz r10,92(r4)
16915: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 92);
16916: 	// sth r10,92(r3)
16917: 	REX_STORE_U16(ctx.r3.u32 + 92, ctx.r10.u16);
16918: 	// lhz r10,94(r4)
16919: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r4.u32 + 94);
16920: 	// sth r10,94(r3)
16921: 	REX_STORE_U16(ctx.r3.u32 + 94, ctx.r10.u16);
16922: 	// lfs f0,96(r4)
16923: 	temp.u32 = REX_LOAD_U32(ctx.r4.u32 + 96);
16924: 	ctx.f0.f64 = double(temp.f32);
16925: 	// stfs f0,96(r3)
16926: 	temp.f32 = float(ctx.f0.f64);
16927: 	REX_STORE_U32(ctx.r3.u32 + 96, temp.u32);
16928: 	// lbz r10,100(r4)
16929: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 100);
16930: 	// stb r10,100(r3)
16931: 	REX_STORE_U8(ctx.r3.u32 + 100, ctx.r10.u8);
16932: 	// lbz r10,101(r4)
16933: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r4.u32 + 101);
16934: 	// stb r10,101(r3)
HIT 151: dllshotglyphsinestrocustos\harmonyrecomp_recomp.0.cpp:17173 sub_84D16E48 entry=17034 base=r30 // lfs f0,84(r30)
HIT 152: dllshotlearningfcdeath\harmonyrecomp_recomp.0.cpp:17313 sub_84516F38 entry=17175 base=r4 // lfs f0,84(r4)
HIT 153: dllshotlearningfcdeath\harmonyrecomp_recomp.0.cpp:17582 sub_84517118 entry=17443 base=r30 // lfs f0,84(r30)
HIT 154: dllshotpsanfsoul\harmonyrecomp_recomp.0.cpp:16709 sub_85396B50 entry=16571 base=r4 // lfs f0,84(r4)
HIT 155: dllshotpsanfsoul\harmonyrecomp_recomp.0.cpp:16978 sub_85396D30 entry=16839 base=r30 // lfs f0,84(r30)
HIT 156: dllshotpsbeelshot\harmonyrecomp_recomp.0.cpp:18975 sub_854979C8 entry=18837 base=r4 // lfs f0,84(r4)
HIT 157: dllshotpsbeelshot\harmonyrecomp_recomp.0.cpp:19244 sub_85497BA8 entry=19105 base=r30 // lfs f0,84(r30)
HIT 158: dllshotpsbeelsoul\harmonyrecomp_recomp.0.cpp:17263 sub_85516EE8 entry=17125 base=r4 // lfs f0,84(r4)
HIT 159: dllshotpsbeelsoul\harmonyrecomp_recomp.0.cpp:17532 sub_855170C8 entry=17393 base=r30 // lfs f0,84(r30)
HIT 160: dllshotpsberriganshot\harmonyrecomp_recomp.0.cpp:16745 sub_84B96BA0 entry=16607 base=r4 // lfs f0,84(r4)
HIT 161: dllshotpsberriganshot\harmonyrecomp_recomp.0.cpp:17014 sub_84B96D80 entry=16875 base=r30 // lfs f0,84(r30)
HIT 162: dllshotpsberrigansoul\harmonyrecomp_recomp.0.cpp:17071 sub_84C16D88 entry=16933 base=r4 // lfs f0,84(r4)
HIT 163: dllshotpsberrigansoul\harmonyrecomp_recomp.0.cpp:17340 sub_84C16F68 entry=17201 base=r30 // lfs f0,84(r30)
HIT 164: dllshotpsfishhshot\harmonyrecomp_recomp.0.cpp:16854 sub_83B16C50 entry=16716 base=r4 // lfs f0,84(r4)
HIT 165: dllshotpsfishhshot\harmonyrecomp_recomp.0.cpp:17123 sub_83B16E30 entry=16984 base=r30 // lfs f0,84(r30)
HIT 166: dllshotpsfishhsoul\harmonyrecomp_recomp.0.cpp:16952 sub_83B96CE0 entry=16814 base=r4 // lfs f0,84(r4)
HIT 167: dllshotpsfishhsoul\harmonyrecomp_recomp.0.cpp:17221 sub_83B96EC0 entry=17082 base=r30 // lfs f0,84(r30)
HIT 168: dllshotpsgaibonshot\harmonyrecomp_recomp.0.cpp:17156 sub_84D96E48 entry=17018 base=r4 // lfs f0,84(r4)
HIT 169: dllshotpsgaibonshot\harmonyrecomp_recomp.0.cpp:17425 sub_84D97028 entry=17286 base=r30 // lfs f0,84(r30)
HIT 170: dllshotpsgaibonsoul\harmonyrecomp_recomp.0.cpp:18506 sub_84E17678 entry=18368 base=r4 // lfs f0,84(r4)
HIT 171: dllshotpsgaibonsoul\harmonyrecomp_recomp.0.cpp:18775 sub_84E17858 entry=18636 base=r30 // lfs f0,84(r30)
HIT 172: dllshotpskillerfsoul\harmonyrecomp_recomp.0.cpp:18181 sub_848174D8 entry=18043 base=r4 // lfs f0,84(r4)
HIT 173: dllshotpskillerfsoul\harmonyrecomp_recomp.0.cpp:18450 sub_848176B8 entry=18311 base=r30 // lfs f0,84(r30)
HIT 174: dllshotpsukobachfire\harmonyrecomp_recomp.0.cpp:16737 sub_83C16B78 entry=16599 base=r4 // lfs f0,84(r4)
HIT 175: dllshotpsukobachfire\harmonyrecomp_recomp.0.cpp:17006 sub_83C16D58 entry=16867 base=r30 // lfs f0,84(r30)
HIT 176: dllshotregionfire\harmonyrecomp_recomp.0.cpp:16769 sub_83816B98 entry=16631 base=r4 // lfs f0,84(r4)
HIT 177: dllshotregionfire\harmonyrecomp_recomp.0.cpp:17038 sub_83816D78 entry=16899 base=r30 // lfs f0,84(r30)
HIT 178: dllshotregionhuman\harmonyrecomp_recomp.0.cpp:17493 sub_83897040 entry=17355 base=r4 // lfs f0,84(r4)
HIT 179: dllshotregionhuman\harmonyrecomp_recomp.0.cpp:17762 sub_83897220 entry=17623 base=r30 // lfs f0,84(r30)
HIT 180: dllshotregionlaser\harmonyrecomp_recomp.0.cpp:17916 sub_839172D0 entry=17778 base=r4 // lfs f0,84(r4)
HIT 181: dllshotregionlaser\harmonyrecomp_recomp.0.cpp:18185 sub_839174B0 entry=18046 base=r30 // lfs f0,84(r30)
HIT 182: dllshotsoulfcaltair\harmonyrecomp_recomp.0.cpp:17012 sub_84016D48 entry=16874 base=r4 // lfs f0,84(r4)
HIT 183: dllshotsoulfcaltair\harmonyrecomp_recomp.0.cpp:17281 sub_84016F28 entry=17142 base=r30 // lfs f0,84(r30)
HIT 184: dllshotsoulfcbat\harmonyrecomp_recomp.0.cpp:18511 sub_83D976E8 entry=18373 base=r4 // lfs f0,84(r4)
HIT 185: dllshotsoulfcbat\harmonyrecomp_recomp.0.cpp:18780 sub_83D978C8 entry=18641 base=r30 // lfs f0,84(r30)
HIT 186: dllshotsoulfcbigbat\harmonyrecomp_recomp.0.cpp:17057 sub_84296D80 entry=16919 base=r4 // lfs f0,84(r4)
HIT 187: dllshotsoulfcbigbat\harmonyrecomp_recomp.0.cpp:17326 sub_84296F60 entry=17187 base=r30 // lfs f0,84(r30)
HIT 188: dllshotsoulfcbone\harmonyrecomp_recomp.0.cpp:17139 sub_84116E38 entry=17001 base=r4 // lfs f0,84(r4)
HIT 189: dllshotsoulfcbone\harmonyrecomp_recomp.0.cpp:17408 sub_84117018 entry=17269 base=r30 // lfs f0,84(r30)
HIT 190: dllshotsoulfccrow\harmonyrecomp_recomp.0.cpp:18507 sub_83E176E0 entry=18369 base=r4 // lfs f0,84(r4)
HIT 191: dllshotsoulfccrow\harmonyrecomp_recomp.0.cpp:18776 sub_83E178C0 entry=18637 base=r30 // lfs f0,84(r30)
HIT 192: dllshotsoulfcdeath\harmonyrecomp_recomp.0.cpp:17758 sub_84417228 entry=17620 base=r4 // lfs f0,84(r4)
HIT 193: dllshotsoulfcdeath\harmonyrecomp_recomp.0.cpp:18027 sub_84417408 entry=17888 base=r30 // lfs f0,84(r30)
HIT 194: dllshotsoulfcdracula\harmonyrecomp_recomp.0.cpp:16972 sub_84496CC0 entry=16834 base=r4 // lfs f0,84(r4)
HIT 195: dllshotsoulfcdracula\harmonyrecomp_recomp.0.cpp:17241 sub_84496EA0 entry=17102 base=r30 // lfs f0,84(r30)
HIT 196: dllshotsoulfcfishman\harmonyrecomp_recomp.0.cpp:17374 sub_83E96FA0 entry=17236 base=r4 // lfs f0,84(r4)
HIT 197: dllshotsoulfcfishman\harmonyrecomp_recomp.0.cpp:17643 sub_83E97180 entry=17504 base=r30 // lfs f0,84(r30)
HIT 198: dllshotsoulfcghost\harmonyrecomp_recomp.0.cpp:18513 sub_83F176F8 entry=18375 base=r4 // lfs f0,84(r4)
HIT 199: dllshotsoulfcghost\harmonyrecomp_recomp.0.cpp:18782 sub_83F178D8 entry=18643 base=r30 // lfs f0,84(r30)
HIT 200: dllshotsoulfclance\harmonyrecomp_recomp.0.cpp:16824 sub_83D16BE8 entry=16686 base=r4 // lfs f0,84(r4)
HIT 201: dllshotsoulfclance\harmonyrecomp_recomp.0.cpp:17093 sub_83D16DC8 entry=16954 base=r30 // lfs f0,84(r30)
HIT 202: dllshotsoulfcmedusa\harmonyrecomp_recomp.0.cpp:17579 sub_843170F0 entry=17441 base=r4 // lfs f0,84(r4)
HIT 203: dllshotsoulfcmedusa\harmonyrecomp_recomp.0.cpp:17848 sub_843172D0 entry=17709 base=r30 // lfs f0,84(r30)
HIT 204: dllshotsoulfcmummy\harmonyrecomp_recomp.0.cpp:17478 sub_84397038 entry=17340 base=r4 // lfs f0,84(r4)
HIT 205: dllshotsoulfcmummy\harmonyrecomp_recomp.0.cpp:17747 sub_84397218 entry=17608 base=r30 // lfs f0,84(r30)
HIT 206: dllshotsoulfcnomi\harmonyrecomp_recomp.0.cpp:17349 sub_83F96F48 entry=17211 base=r4 // lfs f0,84(r4)
HIT 207: dllshotsoulfcnomi\harmonyrecomp_recomp.0.cpp:17618 sub_83F97128 entry=17479 base=r30 // lfs f0,84(r30)
HIT 208: dllshotsoulfcpanther\harmonyrecomp_recomp.0.cpp:17244 sub_84096E98 entry=17106 base=r4 // lfs f0,84(r4)
HIT 209: dllshotsoulfcpanther\harmonyrecomp_recomp.0.cpp:17513 sub_84097078 entry=17374 base=r30 // lfs f0,84(r30)
HIT 210: dllshotsoulfcwhitedra\harmonyrecomp_recomp.0.cpp:18707 sub_841977E8 entry=18569 base=r4 // lfs f0,84(r4)
HIT 211: dllshotsoulfcwhitedra\harmonyrecomp_recomp.0.cpp:18976 sub_841979C8 entry=18837 base=r30 // lfs f0,84(r30)
HIT 212: dllshotsoulfczombi\harmonyrecomp_recomp.0.cpp:17081 sub_84216D90 entry=16943 base=r4 // lfs f0,84(r4)
HIT 213: dllshotsoulfczombi\harmonyrecomp_recomp.0.cpp:17350 sub_84216F70 entry=17211 base=r30 // lfs f0,84(r30)
HIT 214: dllshotsoulfumadokugan\harmonyrecomp_recomp.0.cpp:19741 sub_85217F10 entry=19603 base=r4 // lfs f0,84(r4)
HIT 215: dllshotsoulfumadokugan\harmonyrecomp_recomp.0.cpp:20010 sub_852180F0 entry=19871 base=r30 // lfs f0,84(r30)
HIT 216: dllshotsoulfumafugubara\harmonyrecomp_recomp.0.cpp:16958 sub_84F16CB8 entry=16820 base=r4 // lfs f0,84(r4)
HIT 217: dllshotsoulfumafugubara\harmonyrecomp_recomp.0.cpp:17227 sub_84F16E98 entry=17088 base=r30 // lfs f0,84(r30)
HIT 218: dllshotsoulfumahannya\harmonyrecomp_recomp.0.cpp:17354 sub_85096F60 entry=17216 base=r4 // lfs f0,84(r4)
HIT 219: dllshotsoulfumahannya\harmonyrecomp_recomp.0.cpp:17623 sub_85097140 entry=17484 base=r30 // lfs f0,84(r30)
HIT 220: dllshotsoulfumahiguruma\harmonyrecomp_recomp.0.cpp:17316 sub_85196EE8 entry=17178 base=r4 // lfs f0,84(r4)
HIT 221: dllshotsoulfumahiguruma\harmonyrecomp_recomp.0.cpp:17585 sub_851970C8 entry=17446 base=r30 // lfs f0,84(r30)
HIT 222: dllshotsoulfumahisyouka\harmonyrecomp_recomp.0.cpp:17074 sub_85016D88 entry=16936 base=r4 // lfs f0,84(r4)
HIT 223: dllshotsoulfumahisyouka\harmonyrecomp_recomp.0.cpp:17343 sub_85016F68 entry=17204 base=r30 // lfs f0,84(r30)
HIT 224: dllshotsoulfumaketsugan\harmonyrecomp_recomp.0.cpp:17018 sub_85116D70 entry=16880 base=r4 // lfs f0,84(r4)
HIT 225: dllshotsoulfumaketsugan\harmonyrecomp_recomp.0.cpp:17287 sub_85116F50 entry=17148 base=r30 // lfs f0,84(r30)
HIT 226: dllshotsoulfumakyokotsu\harmonyrecomp_recomp.0.cpp:18727 sub_85297878 entry=18589 base=r4 // lfs f0,84(r4)
HIT 227: dllshotsoulfumakyokotsu\harmonyrecomp_recomp.0.cpp:18996 sub_85297A58 entry=18857 base=r30 // lfs f0,84(r30)
HIT 228: dllshotsoulfumaryukibi\harmonyrecomp_recomp.0.cpp:19636 sub_85317E08 entry=19498 base=r4 // lfs f0,84(r4)
HIT 229: dllshotsoulfumaryukibi\harmonyrecomp_recomp.0.cpp:19905 sub_85317FE8 entry=19766 base=r30 // lfs f0,84(r30)
HIT 230: dllshotsoulfumasimon\harmonyrecomp_recomp.0.cpp:17655 sub_84F97138 entry=17517 base=r4 // lfs f0,84(r4)
HIT 231: dllshotsoulfumasimon\harmonyrecomp_recomp.0.cpp:17924 sub_84F97318 entry=17785 base=r30 // lfs f0,84(r30)
HIT 232: dllshotsubfcaxe\harmonyrecomp_recomp.0.cpp:16912 sub_84696CC0 entry=16774 base=r4 // lfs f0,84(r4)
HIT 233: dllshotsubfcaxe\harmonyrecomp_recomp.0.cpp:17181 sub_84696EA0 entry=17042 base=r30 // lfs f0,84(r30)
HIT 234: dllshotsubfccross\harmonyrecomp_recomp.0.cpp:16914 sub_84596C90 entry=16776 base=r4 // lfs f0,84(r4)
HIT 235: dllshotsubfccross\harmonyrecomp_recomp.0.cpp:17183 sub_84596E70 entry=17044 base=r30 // lfs f0,84(r30)
HIT 236: dllshotsubfcholywater\harmonyrecomp_recomp.0.cpp:17582 sub_84617108 entry=17444 base=r4 // lfs f0,84(r4)
HIT 237: dllshotsubfcholywater\harmonyrecomp_recomp.0.cpp:17851 sub_846172E8 entry=17712 base=r30 // lfs f0,84(r30)
HIT 238: dllshotsubfcknife\harmonyrecomp_recomp.0.cpp:16890 sub_84716C90 entry=16752 base=r4 // lfs f0,84(r4)
HIT 239: dllshotsubfcknife\harmonyrecomp_recomp.0.cpp:17159 sub_84716E70 entry=17020 base=r30 // lfs f0,84(r30)
HIT 240: dllshotsubjavelin\harmonyrecomp_recomp.0.cpp:16902 sub_84A96C68 entry=16764 base=r4 // lfs f0,84(r4)
HIT 241: dllshotsubjavelin\harmonyrecomp_recomp.0.cpp:17171 sub_84A96E48 entry=17032 base=r30 // lfs f0,84(r30)

=== MODULE COUNTS ===
default: files=66; hits=33
dll_fcaltair: files=1; hits=2
dll_fcaxe: files=1; hits=2
dll_fcbat: files=1; hits=2
dll_fcbigbat: files=1; hits=2
dll_fcbonep: files=1; hits=2
dll_fccrow: files=1; hits=2
dll_fcdeath: files=1; hits=2
dll_fcdracula: files=1; hits=2
dll_fcdrapet: files=1; hits=2
dll_fcfishman: files=1; hits=2
dll_fcfranc: files=1; hits=2
dll_fcghost: files=1; hits=2
dll_fcguillotine: files=1; hits=2
dll_fclance: files=1; hits=2
dll_fcmeduhead: files=1; hits=2
dll_fcmedusa: files=1; hits=2
dll_fcmummy: files=1; hits=2
dll_fcnomi: files=1; hits=2
dll_fcpanther: files=1; hits=2
dll_fcredskl: files=1; hits=2
dll_fcskl: files=1; hits=2
dll_fcwhitedra: files=1; hits=2
dll_fczombi: files=1; hits=2
dll_fudokugan: files=1; hits=2
dll_fufugubara: files=1; hits=2
dll_fuhannya: files=1; hits=2
dll_fuhbsr: files=1; hits=2
dll_fuhiguruma: files=1; hits=2
dll_fuhisyouka: files=1; hits=2
dll_fuketsugan: files=1; hits=2
dll_fukyokotsu: files=1; hits=2
dll_furyukibi: files=1; hits=2
dll_fusimon: files=1; hits=2
dll_psanfauglir: files=1; hits=2
dll_psbeel: files=1; hits=2
dll_psberrigan: files=1; hits=2
dll_psfishh: files=1; hits=2
dll_psgaibon: files=1; hits=2
dll_pskillerf: files=1; hits=2
dll_psukobach: files=1; hits=2
dll_region: files=1; hits=2
dll_ryukotsu: files=1; hits=2
dllalucard: files=2; hits=0
dllaxearmor: files=1; hits=0
dllcharlotte: files=1; hits=0
dllfuma: files=1; hits=0
dlljonathan: files=1; hits=0
dlljulius: files=1; hits=0
dllmaria: files=1; hits=0
dllrichter: files=1; hits=0
dllshanoa: files=1; hits=0
dllshotfcaxe: files=1; hits=2
dllshotfcbone: files=1; hits=2
dllshotfccurseexpl: files=1; hits=2
dllshotfcdrafire: files=1; hits=2
dllshotfcdramaku: files=1; hits=2
dllshotfcfireball: files=1; hits=2
dllshotfcgshuriken: files=1; hits=2
dllshotfchadouken: files=1; hits=2
dllshotfcmdaiko: files=1; hits=2
dllshotfcvkshot: files=1; hits=2
dllshotfumaryukotsushot: files=1; hits=2
dllshotfumaryukotsusoul: files=1; hits=2
dllshotglyphacerbatus: files=1; hits=2
dllshotglyphdextrocustos: files=1; hits=2
dllshotglyphglobus: files=1; hits=2
dllshotglyphluminatio: files=1; hits=2
dllshotglyphsinestrocustos: files=1; hits=2
dllshotlearningfcdeath: files=1; hits=2
dllshotpsanfsoul: files=1; hits=2
dllshotpsbeelshot: files=1; hits=2
dllshotpsbeelsoul: files=1; hits=2
dllshotpsberriganshot: files=1; hits=2
dllshotpsberrigansoul: files=1; hits=2
dllshotpsfishhshot: files=1; hits=2
dllshotpsfishhsoul: files=1; hits=2
dllshotpsgaibonshot: files=1; hits=2
dllshotpsgaibonsoul: files=1; hits=2
dllshotpskillerfsoul: files=1; hits=2
dllshotpsukobachfire: files=1; hits=2
dllshotregionfire: files=1; hits=2
dllshotregionhuman: files=1; hits=2
dllshotregionlaser: files=1; hits=2
dllshotsoulfcaltair: files=1; hits=2
dllshotsoulfcbat: files=1; hits=2
dllshotsoulfcbigbat: files=1; hits=2
dllshotsoulfcbone: files=1; hits=2
dllshotsoulfccrow: files=1; hits=2
dllshotsoulfcdeath: files=1; hits=2
dllshotsoulfcdracula: files=1; hits=2
dllshotsoulfcfishman: files=1; hits=2
dllshotsoulfcghost: files=1; hits=2
dllshotsoulfclance: files=1; hits=2
dllshotsoulfcmedusa: files=1; hits=2
dllshotsoulfcmummy: files=1; hits=2
dllshotsoulfcnomi: files=1; hits=2
dllshotsoulfcpanther: files=1; hits=2
dllshotsoulfcwhitedra: files=1; hits=2
dllshotsoulfczombi: files=1; hits=2
dllshotsoulfumadokugan: files=1; hits=2
dllshotsoulfumafugubara: files=1; hits=2
dllshotsoulfumahannya: files=1; hits=2
dllshotsoulfumahiguruma: files=1; hits=2
dllshotsoulfumahisyouka: files=1; hits=2
dllshotsoulfumaketsugan: files=1; hits=2
dllshotsoulfumakyokotsu: files=1; hits=2
dllshotsoulfumaryukibi: files=1; hits=2
dllshotsoulfumasimon: files=1; hits=2
dllshotsubfcaxe: files=1; hits=2
dllshotsubfccross: files=1; hits=2
dllshotsubfcholywater: files=1; hits=2
dllshotsubfcknife: files=1; hits=2
dllshotsubjavelin: files=1; hits=2
dllsimon: files=1; hits=0
dllsoma: files=1; hits=0
dllyoko: files=1; hits=0

TOTAL files=183; functions=119251; hits=241; contexts=150; context cap=150
WARNING: contexts capped; all hit summaries still listed.
No negative inference for unscanned files or unrecognized access patterns; virtual target unresolved.

`````
<!-- END TRANSCRIPT soul-all-module-readers-e6ee3a1d280e413a84196dbf39015eca.txt -->
