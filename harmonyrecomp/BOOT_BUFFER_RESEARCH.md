# Boot effect buffer and accumulator research

Two complete normalized historical report transcripts from 2026-11-28. This is a static generated-code investigation, not runtime proof of movement behavior, pointer provenance, object identity, or a speed formula. The producer-to-consumer path and selector-1 branch are conditional.

The accumulator search counted 616 direct +124 matches but printed only 180 contexts; same-offset matches are not proof of the same object. The consumer trace includes bounded function definitions and direct callers, not necessarily indirect calls. Read the full report warnings and summaries below. The associated scripts remain separate.

SHA-256 values below describe the project-exported source bytes as received for this consolidation. Transcripts decode as UTF-8 (retaining any BOM as a character) and normalize CRLF and CR line endings to LF; retain original backups for exact bytes. Reported paths are historical.

## boot-accumulator-readers-20261128-214150-596.txt

- Original project path: `harmonyrecomp/research/boot-accumulator-readers-20261128-214150-596.txt`
- SHA-256 of project-exported bytes: `c6df7c32609dc76a521582807e84993ef911bfd561acaed1b19b13ba640a0a28`
- Export size: 391928 bytes

<!-- BEGIN TRANSCRIPT boot-accumulator-readers-20261128-214150-596.txt -->
`````text
READ-ONLY BOOT EFFECT ACCUMULATOR READER TRACE
Only this new timestamped report is written. Game files, saves, packages, archives and settings are not modified.
Paths can reveal your Windows username. Generated code is static evidence, not a runtime measurement.
Prior selector-1 branch: argument 5 of sub_8245E2B0 is copied to r28; r11=r28+96; selector branch accesses r11+28 (total +124).
Searches direct PPC comment loads at displacement 124 and nearby +96 alias / +28 load patterns, plus callers of sub_8245DF78.
Same displacement does NOT prove object identity; aliases may be stale or unrelated. Other offsets, indirect/indexed accesses, long-distance aliases, nonstandard comments and dynamic calls can be missed.
Contexts may cross function boundaries. Results are capped per section and ordered by source file; all matching lines are counted.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Numbered files: 66

=== DIRECT +124 LOAD CANDIDATE in sub_82229858 harmonyrecomp_recomp.0.cpp:23688 (lines 23666-23710) ===
23666: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 68);
23667: 	ctx.f13.f64 = double(temp.f32);
23668: 	// stfs f13,64(r30)
23669: 	temp.f32 = float(ctx.f13.f64);
23670: 	REX_STORE_U32(ctx.r30.u32 + 64, temp.u32);
23671: 	// frsp f0,f0
23672: 	ctx.f0.f64 = double(float(ctx.f0.f64));
23673: 	// fmuls f0,f0,f27
23674: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f27.f64));
23675: 	// fmuls f13,f0,f29
23676: 	ctx.f13.f64 = double(float(ctx.f0.f64 * ctx.f29.f64));
23677: 	// fctid f13,f13
23678: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f13.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvtsd_si64(simde_mm_load_sd(&ctx.f13.f64));
23679: 	// fcfid f13,f13
23680: 	ctx.f13.f64 = double(ctx.f13.s64);
23681: 	// frsp f13,f13
23682: 	ctx.f13.f64 = double(float(ctx.f13.f64));
23683: 	// fnmsubs f0,f13,f30,f0
23684: 	ctx.f0.f64 = double(float(-std::fma(ctx.f13.f64, ctx.f30.f64, -ctx.f0.f64)));
23685: 	// stfs f0,76(r30)
23686: 	temp.f32 = float(ctx.f0.f64);
23687: 	REX_STORE_U32(ctx.r30.u32 + 76, temp.u32);
23688: 	// lfs f13,124(r26)
23689: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 124);
23690: 	ctx.f13.f64 = double(temp.f32);
23691: 	// lfs f0,116(r26)
23692: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 116);
23693: 	ctx.f0.f64 = double(temp.f32);
23694: 	// fdivs f0,f0,f13
23695: 	ctx.f0.f64 = double(float(ctx.f0.f64 / ctx.f13.f64));
23696: 	// fmuls f0,f0,f28
23697: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f28.f64));
23698: 	// stfs f0,80(r30)
23699: 	temp.f32 = float(ctx.f0.f64);
23700: 	REX_STORE_U32(ctx.r30.u32 + 80, temp.u32);
23701: 	// lfs f0,124(r26)
23702: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 124);
23703: 	ctx.f0.f64 = double(temp.f32);
23704: 	// lfs f13,80(r30)
23705: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
23706: 	ctx.f13.f64 = double(temp.f32);
23707: 	// fdivs f0,f13,f0
23708: 	ctx.f0.f64 = double(float(ctx.f13.f64 / ctx.f0.f64));
23709: 	// fneg f0,f0
23710: 	ctx.f0.u64 = ctx.f0.u64 ^ 0x8000000000000000;

=== DIRECT +124 LOAD CANDIDATE in sub_82229858 harmonyrecomp_recomp.0.cpp:23701 (lines 23679-23723) ===
23679: 	// fcfid f13,f13
23680: 	ctx.f13.f64 = double(ctx.f13.s64);
23681: 	// frsp f13,f13
23682: 	ctx.f13.f64 = double(float(ctx.f13.f64));
23683: 	// fnmsubs f0,f13,f30,f0
23684: 	ctx.f0.f64 = double(float(-std::fma(ctx.f13.f64, ctx.f30.f64, -ctx.f0.f64)));
23685: 	// stfs f0,76(r30)
23686: 	temp.f32 = float(ctx.f0.f64);
23687: 	REX_STORE_U32(ctx.r30.u32 + 76, temp.u32);
23688: 	// lfs f13,124(r26)
23689: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 124);
23690: 	ctx.f13.f64 = double(temp.f32);
23691: 	// lfs f0,116(r26)
23692: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 116);
23693: 	ctx.f0.f64 = double(temp.f32);
23694: 	// fdivs f0,f0,f13
23695: 	ctx.f0.f64 = double(float(ctx.f0.f64 / ctx.f13.f64));
23696: 	// fmuls f0,f0,f28
23697: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f28.f64));
23698: 	// stfs f0,80(r30)
23699: 	temp.f32 = float(ctx.f0.f64);
23700: 	REX_STORE_U32(ctx.r30.u32 + 80, temp.u32);
23701: 	// lfs f0,124(r26)
23702: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 124);
23703: 	ctx.f0.f64 = double(temp.f32);
23704: 	// lfs f13,80(r30)
23705: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 80);
23706: 	ctx.f13.f64 = double(temp.f32);
23707: 	// fdivs f0,f13,f0
23708: 	ctx.f0.f64 = double(float(ctx.f13.f64 / ctx.f0.f64));
23709: 	// fneg f0,f0
23710: 	ctx.f0.u64 = ctx.f0.u64 ^ 0x8000000000000000;
23711: 	// stfs f0,84(r30)
23712: 	temp.f32 = float(ctx.f0.f64);
23713: 	REX_STORE_U32(ctx.r30.u32 + 84, temp.u32);
23714: 	// lwz r3,48(r25)
23715: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r25.u32 + 48);
23716: 	// bl 0x825fc4b0
23717: 	ctx.lr = 0x82229A38;
23718: 	sub_825FC4B0(ctx, base);
23719: 	// mr r27,r3
23720: 	ctx.r27.u64 = ctx.r3.u64;
23721: 	// cmplwi cr6,r3,0
23722: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
23723: 	// beq cr6,0x82229c68

=== DIRECT +124 LOAD CANDIDATE in sub_82229DC8 harmonyrecomp_recomp.0.cpp:24472 (lines 24450-24494) ===
24450: 	ctx.lr = 0x82229EBC;
24451: 	sub_82371960(ctx, base);
24452: 	// lwz r31,0(r3)
24453: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
24454: 	// cmplwi cr6,r31,0
24455: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
24456: 	// beq cr6,0x8222a24c
24457: 	if (ctx.cr6.eq) goto loc_8222A24C;
24458: 	// mr r3,r31
24459: 	ctx.r3.u64 = ctx.r31.u64;
24460: 	// bl 0x8238afb8
24461: 	ctx.lr = 0x82229ED0;
24462: 	sub_8238AFB8(ctx, base);
24463: 	// lfs f0,88(r31)
24464: 	ctx.fpscr.disableFlushMode();
24465: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
24466: 	ctx.f0.f64 = double(temp.f32);
24467: 	// fadds f12,f0,f30
24468: 	ctx.f12.f64 = double(float(ctx.f0.f64 + ctx.f30.f64));
24469: 	// stfs f12,88(r31)
24470: 	temp.f32 = float(ctx.f12.f64);
24471: 	REX_STORE_U32(ctx.r31.u32 + 88, temp.u32);
24472: 	// lfs f0,124(r26)
24473: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 124);
24474: 	ctx.f0.f64 = double(temp.f32);
24475: 	// fdivs f13,f12,f0
24476: 	ctx.f13.f64 = double(float(ctx.f12.f64 / ctx.f0.f64));
24477: 	// fcmpu cr6,f12,f0
24478: 	ctx.cr6.compare(ctx.f12.f64, ctx.f0.f64);
24479: 	// blt cr6,0x82229efc
24480: 	if (ctx.cr6.lt) goto loc_82229EFC;
24481: 	// stfs f0,88(r31)
24482: 	temp.f32 = float(ctx.f0.f64);
24483: 	REX_STORE_U32(ctx.r31.u32 + 88, temp.u32);
24484: 	// fmr f13,f29
24485: 	ctx.f13.f64 = ctx.f29.f64;
24486: 	// stfs f31,80(r31)
24487: 	temp.f32 = float(ctx.f31.f64);
24488: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
24489: 	// stfs f31,84(r31)
24490: 	temp.f32 = float(ctx.f31.f64);
24491: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
24492: loc_82229EFC:
24493: 	// lfs f0,76(r31)
24494: 	ctx.fpscr.disableFlushMode();

=== DIRECT +124 LOAD CANDIDATE in sub_8222CBE8 harmonyrecomp_recomp.0.cpp:31907 (lines 31885-31929) ===
31885: 	ctx.cr6.compare(ctx.f11.f64, ctx.f12.f64);
31886: 	// blt cr6,0x8222cdd8
31887: 	if (ctx.cr6.lt) goto loc_8222CDD8;
31888: 	// stw r24,60(r31)
31889: 	REX_STORE_U32(ctx.r31.u32 + 60, ctx.r24.u32);
31890: loc_8222CDD8:
31891: 	// lfs f13,120(r31)
31892: 	ctx.fpscr.disableFlushMode();
31893: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 120);
31894: 	ctx.f13.f64 = double(temp.f32);
31895: 	// lfs f0,-948(r9)
31896: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -948);
31897: 	ctx.f0.f64 = double(temp.f32);
31898: 	// fmuls f0,f13,f0
31899: 	ctx.f0.f64 = double(float(ctx.f13.f64 * ctx.f0.f64));
31900: 	// lfs f13,64(r31)
31901: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 64);
31902: 	ctx.f13.f64 = double(temp.f32);
31903: 	// fcmpu cr6,f13,f0
31904: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);
31905: 	// blt cr6,0x8222ce00
31906: 	if (ctx.cr6.lt) goto loc_8222CE00;
31907: 	// lfs f13,124(r31)
31908: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
31909: 	ctx.f13.f64 = double(temp.f32);
31910: 	// lfs f0,13576(r8)
31911: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 13576);
31912: 	ctx.f0.f64 = double(temp.f32);
31913: 	// fmadds f0,f9,f0,f13
31914: 	ctx.f0.f64 = double(float(std::fma(ctx.f9.f64, ctx.f0.f64, ctx.f13.f64)));
31915: 	// stfs f0,124(r31)
31916: 	temp.f32 = float(ctx.f0.f64);
31917: 	REX_STORE_U32(ctx.r31.u32 + 124, temp.u32);
31918: loc_8222CE00:
31919: 	// lwz r26,104(r31)
31920: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r31.u32 + 104);
31921: 	// cmplwi cr6,r26,0
31922: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 0, ctx.xer);
31923: 	// beq cr6,0x8222ce10
31924: 	if (ctx.cr6.eq) goto loc_8222CE10;
31925: 	// addi r25,r26,-1
31926: 	ctx.r25.s64 = ctx.r26.s64 + -1;
31927: loc_8222CE10:
31928: 	// cmplwi cr6,r26,3
31929: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 3, ctx.xer);

=== DIRECT +124 LOAD CANDIDATE in sub_8222CBE8 harmonyrecomp_recomp.0.cpp:31953 (lines 31931-31975) ===
31931: 	if (!ctx.cr6.eq) goto loc_8222CE20;
31932: 	// mr r28,r23
31933: 	ctx.r28.u64 = ctx.r23.u64;
31934: 	// b 0x8222ce30
31935: 	goto loc_8222CE30;
31936: loc_8222CE20:
31937: 	// addi r28,r26,1
31938: 	ctx.r28.s64 = ctx.r26.s64 + 1;
31939: 	// mr r27,r23
31940: 	ctx.r27.u64 = ctx.r23.u64;
31941: 	// cmplwi cr6,r28,3
31942: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 3, ctx.xer);
31943: 	// beq cr6,0x8222ce34
31944: 	if (ctx.cr6.eq) goto loc_8222CE34;
31945: loc_8222CE30:
31946: 	// addi r27,r28,1
31947: 	ctx.r27.s64 = ctx.r28.s64 + 1;
31948: loc_8222CE34:
31949: 	// lfs f5,-448(r9)
31950: 	ctx.fpscr.disableFlushMode();
31951: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -448);
31952: 	ctx.f5.f64 = double(temp.f32);
31953: 	// lfs f0,124(r31)
31954: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
31955: 	ctx.f0.f64 = double(temp.f32);
31956: 	// fmuls f0,f0,f5
31957: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f5.f64));
31958: 	// lfs f13,68(r31)
31959: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 68);
31960: 	ctx.f13.f64 = double(temp.f32);
31961: 	// fdivs f0,f13,f0
31962: 	ctx.f0.f64 = double(float(ctx.f13.f64 / ctx.f0.f64));
31963: 	// fcmpu cr6,f0,f10
31964: 	ctx.cr6.compare(ctx.f0.f64, ctx.f10.f64);
31965: 	// bge cr6,0x8222ce58
31966: 	if (!ctx.cr6.lt) goto loc_8222CE58;
31967: 	// fmr f6,f10
31968: 	ctx.f6.f64 = ctx.f10.f64;
31969: 	// b 0x8222ce64
31970: 	goto loc_8222CE64;
31971: loc_8222CE58:
31972: 	// fcmpu cr6,f0,f6
31973: 	ctx.fpscr.disableFlushMode();
31974: 	ctx.cr6.compare(ctx.f0.f64, ctx.f6.f64);
31975: 	// bgt cr6,0x8222ce64

=== DIRECT +124 LOAD CANDIDATE in sub_8222CBE8 harmonyrecomp_recomp.0.cpp:32111 (lines 32089-32133) ===
32089: 	// fmr f1,f6
32090: 	ctx.fpscr.disableFlushMode();
32091: 	ctx.f1.f64 = ctx.f6.f64;
32092: 	// rlwinm r11,r11,2,0,29
32093: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
32094: 	// stwx r3,r11,r31
32095: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, ctx.r3.u32);
32096: 	// mr r3,r30
32097: 	ctx.r3.u64 = ctx.r30.u64;
32098: 	// bl 0x8223c638
32099: 	ctx.lr = 0x8222CF40;
32100: 	sub_8223C638(ctx, base);
32101: 	// addi r11,r25,22
32102: 	ctx.r11.s64 = ctx.r25.s64 + 22;
32103: 	// rlwinm r11,r11,2,0,29
32104: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
32105: 	// stwx r3,r11,r31
32106: 	REX_STORE_U32(ctx.r11.u32 + ctx.r31.u32, ctx.r3.u32);
32107: 	// lfs f13,68(r31)
32108: 	ctx.fpscr.disableFlushMode();
32109: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 68);
32110: 	ctx.f13.f64 = double(temp.f32);
32111: 	// lfs f0,124(r31)
32112: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
32113: 	ctx.f0.f64 = double(temp.f32);
32114: 	// fmuls f0,f0,f5
32115: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f5.f64));
32116: 	// fcmpu cr6,f13,f0
32117: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);
32118: 	// blt cr6,0x8222cf84
32119: 	if (ctx.cr6.lt) goto loc_8222CF84;
32120: 	// lwz r11,104(r31)
32121: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 104);
32122: 	// fsubs f0,f13,f0
32123: 	ctx.f0.f64 = double(float(ctx.f13.f64 - ctx.f0.f64));
32124: 	// stfs f0,68(r31)
32125: 	temp.f32 = float(ctx.f0.f64);
32126: 	REX_STORE_U32(ctx.r31.u32 + 68, temp.u32);
32127: 	// cmplwi cr6,r11,3
32128: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 3, ctx.xer);
32129: 	// bne cr6,0x8222cf7c
32130: 	if (!ctx.cr6.eq) goto loc_8222CF7C;
32131: 	// mr r11,r23
32132: 	ctx.r11.u64 = ctx.r23.u64;
32133: 	// b 0x8222cf80

=== DIRECT +124 LOAD CANDIDATE in sub_8222F9B8 harmonyrecomp_recomp.0.cpp:38783 (lines 38761-38805) ===
38761: 	// lfs f13,128(r3)
38762: 	ctx.fpscr.disableFlushMode();
38763: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + 128);
38764: 	ctx.f13.f64 = double(temp.f32);
38765: 	// addi r8,r1,80
38766: 	ctx.r8.s64 = ctx.r1.s64 + 80;
38767: 	// stfs f13,80(r1)
38768: 	temp.f32 = float(ctx.f13.f64);
38769: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
38770: 	// addi r11,r1,96
38771: 	ctx.r11.s64 = ctx.r1.s64 + 96;
38772: 	// stfs f13,92(r1)
38773: 	temp.f32 = float(ctx.f13.f64);
38774: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
38775: 	// stfs f13,88(r1)
38776: 	temp.f32 = float(ctx.f13.f64);
38777: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
38778: 	// addi r9,r1,96
38779: 	ctx.r9.s64 = ctx.r1.s64 + 96;
38780: 	// stfs f13,84(r1)
38781: 	temp.f32 = float(ctx.f13.f64);
38782: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
38783: 	// lfs f0,124(r3)
38784: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + 124);
38785: 	ctx.f0.f64 = double(temp.f32);
38786: 	// lvx128 v63,r0,r10
38787: 	ea = (ctx.r10.u32) & ~0xF;
38788: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
38789: 	// stfs f0,96(r1)
38790: 	temp.f32 = float(ctx.f0.f64);
38791: 	REX_STORE_U32(ctx.r1.u32 + 96, temp.u32);
38792: 	// stfs f0,104(r1)
38793: 	temp.f32 = float(ctx.f0.f64);
38794: 	REX_STORE_U32(ctx.r1.u32 + 104, temp.u32);
38795: 	// stfs f0,100(r1)
38796: 	temp.f32 = float(ctx.f0.f64);
38797: 	REX_STORE_U32(ctx.r1.u32 + 100, temp.u32);
38798: 	// stfs f0,108(r1)
38799: 	temp.f32 = float(ctx.f0.f64);
38800: 	REX_STORE_U32(ctx.r1.u32 + 108, temp.u32);
38801: 	// stvx128 v63,r0,r8
38802: 	ea = (ctx.r8.u32) & ~0xF;
38803: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
38804: 	// lvx128 v63,r0,r11
38805: 	ea = (ctx.r11.u32) & ~0xF;

=== DIRECT +124 LOAD CANDIDATE in sub_82231B90 harmonyrecomp_recomp.0.cpp:44312 (lines 44290-44334) ===
44290: 	ctx.f13.f64 = double(temp.f32);
44291: 	// cmplwi cr6,r11,1
44292: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 1, ctx.xer);
44293: 	// fmadds f0,f12,f0,f13
44294: 	ctx.f0.f64 = double(float(std::fma(ctx.f12.f64, ctx.f0.f64, ctx.f13.f64)));
44295: 	// stfs f0,112(r31)
44296: 	temp.f32 = float(ctx.f0.f64);
44297: 	REX_STORE_U32(ctx.r31.u32 + 112, temp.u32);
44298: 	// blt cr6,0x82231dd0
44299: 	if (ctx.cr6.lt) goto loc_82231DD0;
44300: 	// beq cr6,0x82231d98
44301: 	if (ctx.cr6.eq) goto loc_82231D98;
44302: 	// cmplwi cr6,r11,3
44303: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 3, ctx.xer);
44304: 	// blt cr6,0x82231d10
44305: 	if (ctx.cr6.lt) goto loc_82231D10;
44306: 	// beq cr6,0x82231cc4
44307: 	if (ctx.cr6.eq) goto loc_82231CC4;
44308: 	// cmplwi cr6,r11,5
44309: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 5, ctx.xer);
44310: 	// bge cr6,0x82231e1c
44311: 	if (!ctx.cr6.lt) goto loc_82231E1C;
44312: 	// lbz r11,124(r31)
44313: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 124);
44314: 	// cmplwi r11,0
44315: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
44316: 	// bne 0x82231e1c
44317: 	if (!ctx.cr0.eq) goto loc_82231E1C;
44318: 	// li r28,0
44319: 	ctx.r28.s64 = 0;
44320: 	// b 0x82231e1c
44321: 	goto loc_82231E1C;
44322: loc_82231CC4:
44323: 	// lfs f0,156(r31)
44324: 	ctx.fpscr.disableFlushMode();
44325: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 156);
44326: 	ctx.f0.f64 = double(temp.f32);
44327: 	// lis r11,-32226
44328: 	ctx.r11.s64 = -2111963136;
44329: 	// fadds f11,f31,f0
44330: 	ctx.f11.f64 = double(float(ctx.f31.f64 + ctx.f0.f64));
44331: 	// lfs f0,844(r30)
44332: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 844);
44333: 	ctx.f0.f64 = double(temp.f32);
44334: 	// lfs f12,27132(r10)

=== DIRECT +124 LOAD CANDIDATE in sub_822330C8 harmonyrecomp_recomp.0.cpp:47589 (lines 47567-47611) ===
47567: 	// fcmpu cr6,f9,f0
47568: 	ctx.cr6.compare(ctx.f9.f64, ctx.f0.f64);
47569: 	// blt cr6,0x822331ec
47570: 	if (ctx.cr6.lt) goto loc_822331EC;
47571: 	// li r11,1
47572: 	ctx.r11.s64 = 1;
47573: 	// fmr f13,f0
47574: 	ctx.f13.f64 = ctx.f0.f64;
47575: 	// stw r11,104(r31)
47576: 	REX_STORE_U32(ctx.r31.u32 + 104, ctx.r11.u32);
47577: loc_822331EC:
47578: 	// fdivs f1,f13,f0
47579: 	ctx.fpscr.disableFlushMode();
47580: 	ctx.f1.f64 = double(float(ctx.f13.f64 / ctx.f0.f64));
47581: 	// bl 0x822d2870
47582: 	ctx.lr = 0x822331F4;
47583: 	sub_822D2870(ctx, base);
47584: 	// fmr f9,f1
47585: 	ctx.fpscr.disableFlushMode();
47586: 	ctx.f9.f64 = ctx.f1.f64;
47587: 	// lis r11,-32226
47588: 	ctx.r11.s64 = -2111963136;
47589: 	// lfs f13,124(r31)
47590: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
47591: 	ctx.f13.f64 = double(temp.f32);
47592: 	// addi r11,r11,-2512
47593: 	ctx.r11.s64 = ctx.r11.s64 + -2512;
47594: 	// lfs f8,116(r31)
47595: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 116);
47596: 	ctx.f8.f64 = double(temp.f32);
47597: 	// lfs f0,236(r11)
47598: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 236);
47599: 	ctx.f0.f64 = double(temp.f32);
47600: 	// fadds f1,f8,f0
47601: 	ctx.f1.f64 = double(float(ctx.f8.f64 + ctx.f0.f64));
47602: 	// fmuls f7,f13,f9
47603: 	ctx.f7.f64 = double(float(ctx.f13.f64 * ctx.f9.f64));
47604: 	// bl 0x822d2870
47605: 	ctx.lr = 0x82233218;
47606: 	sub_822D2870(ctx, base);
47607: 	// lfs f0,132(r31)
47608: 	ctx.fpscr.disableFlushMode();
47609: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 132);
47610: 	ctx.f0.f64 = double(temp.f32);
47611: 	// fmuls f0,f0,f9

=== DIRECT +124 LOAD CANDIDATE in sub_82234380 harmonyrecomp_recomp.0.cpp:50392 (lines 50370-50414) ===
50370: 	// stwu r1,-112(r1)
50371: 	ea = -112 + ctx.r1.u32;
50372: 	REX_STORE_U32(ea, ctx.r1.u32);
50373: 	ctx.r1.u32 = ea;
50374: 	// mr r31,r3
50375: 	ctx.r31.u64 = ctx.r3.u64;
50376: 	// bl 0x82233740
50377: 	ctx.lr = 0x8223439C;
50378: 	sub_82233740(ctx, base);
50379: 	// lbz r11,93(r31)
50380: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 93);
50381: 	// mr r30,r3
50382: 	ctx.r30.u64 = ctx.r3.u64;
50383: 	// cmplwi r11,0
50384: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
50385: 	// bne 0x822343f8
50386: 	if (!ctx.cr0.eq) goto loc_822343F8;
50387: 	// clrlwi. r11,r3,24
50388: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
50389: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
50390: 	// beq 0x822343f8
50391: 	if (ctx.cr0.eq) goto loc_822343F8;
50392: 	// lbz r11,124(r31)
50393: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 124);
50394: 	// lfs f0,12(r31)
50395: 	ctx.fpscr.disableFlushMode();
50396: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 12);
50397: 	ctx.f0.f64 = double(temp.f32);
50398: 	// stfs f0,104(r31)
50399: 	temp.f32 = float(ctx.f0.f64);
50400: 	REX_STORE_U32(ctx.r31.u32 + 104, temp.u32);
50401: 	// addi r3,r31,100
50402: 	ctx.r3.s64 = ctx.r31.s64 + 100;
50403: 	// cmplwi r11,0
50404: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
50405: 	// bne 0x822343e8
50406: 	if (!ctx.cr0.eq) goto loc_822343E8;
50407: 	// lbz r11,25(r3)
50408: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 25);
50409: 	// cmplwi r11,0
50410: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
50411: 	// beq 0x822343e8
50412: 	if (ctx.cr0.eq) goto loc_822343E8;
50413: 	// li r11,1
50414: 	ctx.r11.s64 = 1;

=== DIRECT +124 LOAD CANDIDATE in sub_82234418 harmonyrecomp_recomp.0.cpp:50487 (lines 50465-50509) ===
50465: 	// cmplwi r11,0
50466: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
50467: 	// bne 0x822344e4
50468: 	if (!ctx.cr0.eq) goto loc_822344E4;
50469: 	// lwz r11,100(r3)
50470: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 100);
50471: 	// addi r30,r3,100
50472: 	ctx.r30.s64 = ctx.r3.s64 + 100;
50473: 	// mr r3,r30
50474: 	ctx.r3.u64 = ctx.r30.u64;
50475: 	// lwz r11,4(r11)
50476: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
50477: 	// mtctr r11
50478: 	ctx.ctr.u64 = ctx.r11.u64;
50479: 	// bctrl 
50480: 	ctx.lr = 0x8223444C;
50481: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
50482: 	// clrlwi. r11,r3,24
50483: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
50484: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
50485: 	// beq 0x82234464
50486: 	if (ctx.cr0.eq) goto loc_82234464;
50487: 	// lbz r10,124(r31)
50488: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r31.u32 + 124);
50489: 	// li r29,1
50490: 	ctx.r29.s64 = 1;
50491: 	// cmplwi r10,0
50492: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
50493: 	// bne 0x82234468
50494: 	if (!ctx.cr0.eq) goto loc_82234468;
50495: loc_82234464:
50496: 	// li r29,0
50497: 	ctx.r29.s64 = 0;
50498: loc_82234468:
50499: 	// cmplwi cr6,r11,0
50500: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
50501: 	// beq cr6,0x82234488
50502: 	if (ctx.cr6.eq) goto loc_82234488;
50503: 	// lwz r4,60(r31)
50504: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
50505: 	// cmplwi cr6,r4,0
50506: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
50507: 	// beq cr6,0x82234488
50508: 	if (ctx.cr6.eq) goto loc_82234488;
50509: 	// mr r3,r30

=== DIRECT +124 LOAD CANDIDATE in sub_822360A8 harmonyrecomp_recomp.0.cpp:54992 (lines 54970-55014) ===
54970: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
54971: 	// fmadds f0,f11,f1,f13
54972: 	ctx.f0.f64 = double(float(std::fma(ctx.f11.f64, ctx.f1.f64, ctx.f13.f64)));
54973: 	// stfs f0,84(r1)
54974: 	temp.f32 = float(ctx.f0.f64);
54975: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
54976: 	// bctrl 
54977: 	ctx.lr = 0x82236104;
54978: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
54979: 	// lis r11,-32240
54980: 	ctx.r11.s64 = -2112880640;
54981: 	// lfs f13,152(r31)
54982: 	ctx.fpscr.disableFlushMode();
54983: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 152);
54984: 	ctx.f13.f64 = double(temp.f32);
54985: 	// lis r10,-32226
54986: 	ctx.r10.s64 = -2111963136;
54987: 	// lfs f12,120(r31)
54988: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 120);
54989: 	ctx.f12.f64 = double(temp.f32);
54990: 	// lwz r4,132(r31)
54991: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 132);
54992: 	// lfs f11,124(r31)
54993: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
54994: 	ctx.f11.f64 = double(temp.f32);
54995: 	// lwz r3,128(r31)
54996: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
54997: 	// fsubs f11,f11,f12
54998: 	ctx.f11.f64 = double(float(ctx.f11.f64 - ctx.f12.f64));
54999: 	// lfs f6,12252(r11)
55000: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12252);
55001: 	ctx.f6.f64 = double(temp.f32);
55002: 	// fmr f1,f31
55003: 	ctx.f1.f64 = ctx.f31.f64;
55004: 	// fsubs f13,f13,f6
55005: 	ctx.f13.f64 = double(float(ctx.f13.f64 - ctx.f6.f64));
55006: 	// lfs f0,-8400(r10)
55007: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -8400);
55008: 	ctx.f0.f64 = double(temp.f32);
55009: 	// fmadds f12,f11,f31,f12
55010: 	ctx.f12.f64 = double(float(std::fma(ctx.f11.f64, ctx.f31.f64, ctx.f12.f64)));
55011: 	// stfs f12,60(r31)
55012: 	temp.f32 = float(ctx.f12.f64);
55013: 	REX_STORE_U32(ctx.r31.u32 + 60, temp.u32);
55014: 	// fmadds f13,f13,f31,f6

=== DIRECT +124 LOAD CANDIDATE in sub_822362F0 harmonyrecomp_recomp.0.cpp:55436 (lines 55414-55458) ===
55414: 	// fcmpu cr6,f0,f13
55415: 	ctx.cr6.compare(ctx.f0.f64, ctx.f13.f64);
55416: 	// ble cr6,0x822363bc
55417: 	if (!ctx.cr6.gt) goto loc_822363BC;
55418: 	// stfs f13,116(r31)
55419: 	temp.f32 = float(ctx.f13.f64);
55420: 	REX_STORE_U32(ctx.r31.u32 + 116, temp.u32);
55421: loc_822363BC:
55422: 	// clrlwi. r11,r10,24
55423: 	ctx.r11.u64 = ctx.r10.u32 & 0xFF;
55424: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
55425: 	// beq 0x8223644c
55426: 	if (ctx.cr0.eq) goto loc_8223644C;
55427: 	// lfs f0,116(r31)
55428: 	ctx.fpscr.disableFlushMode();
55429: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 116);
55430: 	ctx.f0.f64 = double(temp.f32);
55431: 	// mr r3,r31
55432: 	ctx.r3.u64 = ctx.r31.u64;
55433: 	// stfs f0,60(r31)
55434: 	temp.f32 = float(ctx.f0.f64);
55435: 	REX_STORE_U32(ctx.r31.u32 + 60, temp.u32);
55436: 	// lfs f1,124(r31)
55437: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
55438: 	ctx.f1.f64 = double(temp.f32);
55439: 	// bl 0x82235d40
55440: 	ctx.lr = 0x822363D8;
55441: 	sub_82235D40(ctx, base);
55442: 	// lwz r11,100(r31)
55443: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 100);
55444: 	// lfs f0,132(r31)
55445: 	ctx.fpscr.disableFlushMode();
55446: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 132);
55447: 	ctx.f0.f64 = double(temp.f32);
55448: 	// std r11,88(r1)
55449: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.r11.u64);
55450: 	// lfd f13,88(r1)
55451: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 88);
55452: 	// fcfid f13,f13
55453: 	ctx.f13.f64 = double(ctx.f13.s64);
55454: 	// lwz r9,104(r31)
55455: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 104);
55456: 	// frsp f13,f13
55457: 	ctx.f13.f64 = double(float(ctx.f13.f64));
55458: 	// lwz r11,88(r31)

=== DIRECT +124 LOAD CANDIDATE in sub_82236468 harmonyrecomp_recomp.0.cpp:55757 (lines 55735-55779) ===
55735: 	// stfs f12,152(r31)
55736: 	temp.f32 = float(ctx.f12.f64);
55737: 	REX_STORE_U32(ctx.r31.u32 + 152, temp.u32);
55738: 	// stfs f12,148(r31)
55739: 	temp.f32 = float(ctx.f12.f64);
55740: 	REX_STORE_U32(ctx.r31.u32 + 148, temp.u32);
55741: 	// blt cr6,0x822365e8
55742: 	if (ctx.cr6.lt) goto loc_822365E8;
55743: 	// lfs f0,0(r28)
55744: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 0);
55745: 	ctx.f0.f64 = double(temp.f32);
55746: 	// fcmpu cr6,f13,f0
55747: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);
55748: 	// bgt cr6,0x822365e8
55749: 	if (ctx.cr6.gt) goto loc_822365E8;
55750: 	// fmr f0,f13
55751: 	ctx.f0.f64 = ctx.f13.f64;
55752: loc_822365E8:
55753: 	// lfs f13,1520(r26)
55754: 	ctx.fpscr.disableFlushMode();
55755: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 1520);
55756: 	ctx.f13.f64 = double(temp.f32);
55757: 	// lwz r11,124(r31)
55758: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
55759: 	// fmuls f13,f0,f13
55760: 	ctx.f13.f64 = double(float(ctx.f0.f64 * ctx.f13.f64));
55761: 	// stfs f0,128(r31)
55762: 	temp.f32 = float(ctx.f0.f64);
55763: 	REX_STORE_U32(ctx.r31.u32 + 128, temp.u32);
55764: 	// mr r3,r31
55765: 	ctx.r3.u64 = ctx.r31.u64;
55766: 	// stb r30,52(r31)
55767: 	REX_STORE_U8(ctx.r31.u32 + 52, ctx.r30.u8);
55768: 	// fctidz f0,f13
55769: 	ctx.f0.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f13.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f13.f64));
55770: 	// stfd f0,80(r1)
55771: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
55772: 	// lwz r10,84(r1)
55773: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
55774: 	// subfic r10,r10,1
55775: 	ctx.xer.ca = ctx.r10.u32 <= 1;
55776: 	ctx.r10.u64 = static_cast<uint64_t>(1) - ctx.r10.u64;
55777: 	// mullw r11,r10,r11
55778: 	ctx.r11.s64 = int64_t(ctx.r10.s32) * int64_t(ctx.r11.s32);
55779: 	// addi r11,r11,1

=== DIRECT +124 LOAD CANDIDATE in sub_82236BE8 harmonyrecomp_recomp.0.cpp:57484 (lines 57462-57506) ===
57462: 	// beq 0x822370cc
57463: 	if (ctx.cr0.eq) goto loc_822370CC;
57464: 	// ld r11,104(r1)
57465: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 104);
57466: 	// std r11,0(r4)
57467: 	REX_STORE_U64(ctx.r4.u32 + 0, ctx.r11.u64);
57468: loc_822370CC:
57469: 	// addi r11,r4,8
57470: 	ctx.r11.s64 = ctx.r4.s64 + 8;
57471: 	// stw r11,8(r31)
57472: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
57473: 	// b 0x822370e4
57474: 	goto loc_822370E4;
57475: loc_822370D8:
57476: 	// addi r5,r1,104
57477: 	ctx.r5.s64 = ctx.r1.s64 + 104;
57478: 	// mr r3,r31
57479: 	ctx.r3.u64 = ctx.r31.u64;
57480: 	// bl 0x82237f58
57481: 	ctx.lr = 0x822370E4;
57482: 	sub_82237F58(ctx, base);
57483: loc_822370E4:
57484: 	// lwz r11,124(r27)
57485: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 124);
57486: 	// addi r30,r30,1
57487: 	ctx.r30.s64 = ctx.r30.s64 + 1;
57488: 	// addi r11,r11,1
57489: 	ctx.r11.s64 = ctx.r11.s64 + 1;
57490: 	// cmplw cr6,r30,r11
57491: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r11.u32, ctx.xer);
57492: 	// bge cr6,0x82237108
57493: 	if (!ctx.cr6.lt) goto loc_82237108;
57494: loc_822370F8:
57495: 	// lwz r11,24(r31)
57496: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
57497: 	// addi r29,r29,4
57498: 	ctx.r29.s64 = ctx.r29.s64 + 4;
57499: 	// cmplw cr6,r29,r11
57500: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r11.u32, ctx.xer);
57501: 	// bne cr6,0x82236fb8
57502: 	if (!ctx.cr6.eq) goto loc_82236FB8;
57503: loc_82237108:
57504: 	// addi r10,r30,-1
57505: 	ctx.r10.s64 = ctx.r30.s64 + -1;
57506: 	// lwz r11,160(r27)

=== DIRECT +124 LOAD CANDIDATE in sub_82237158 harmonyrecomp_recomp.0.cpp:57658 (lines 57636-57680) ===
57636: 	// lfs f26,20804(r8)
57637: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 20804);
57638: 	ctx.f26.f64 = double(temp.f32);
57639: 	// lfs f31,24(r10)
57640: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 24);
57641: 	ctx.f31.f64 = double(temp.f32);
57642: 	// lfs f30,-8400(r7)
57643: 	temp.u32 = REX_LOAD_U32(ctx.r7.u32 + -8400);
57644: 	ctx.f30.f64 = double(temp.f32);
57645: loc_822371E8:
57646: 	// lwz r27,0(r24)
57647: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r24.u32 + 0);
57648: 	// cmplwi cr6,r27,0
57649: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, 0, ctx.xer);
57650: 	// beq cr6,0x82237530
57651: 	if (ctx.cr6.eq) goto loc_82237530;
57652: 	// lwz r10,4(r27)
57653: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 4);
57654: 	// li r30,0
57655: 	ctx.r30.s64 = 0;
57656: 	// lwz r11,8(r27)
57657: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 8);
57658: 	// lwz r9,124(r29)
57659: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r29.u32 + 124);
57660: 	// subf r11,r10,r11
57661: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
57662: 	// srawi r10,r11,3
57663: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x7) != 0);
57664: 	ctx.r10.s64 = ctx.r11.s32 >> 3;
57665: 	// addic. r11,r9,1
57666: 	ctx.xer.ca = ctx.r9.u32 > 4294967294;
57667: 	ctx.r11.s64 = ctx.r9.s64 + 1;
57668: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
57669: 	// beq 0x82237530
57670: 	if (ctx.cr0.eq) goto loc_82237530;
57671: 	// mulli r11,r25,40
57672: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r25.u64 * static_cast<uint64_t>(40));
57673: 	// add r11,r11,r23
57674: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r23.u64;
57675: 	// addi r26,r10,-1
57676: 	ctx.r26.s64 = ctx.r10.s64 + -1;
57677: 	// addi r31,r11,28
57678: 	ctx.r31.s64 = ctx.r11.s64 + 28;
57679: loc_82237224:
57680: 	// cmplw cr6,r30,r26

=== DIRECT +124 LOAD CANDIDATE in sub_82237158 harmonyrecomp_recomp.0.cpp:58090 (lines 58068-58112) ===
58068: 	// lwz r10,92(r1)
58069: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
58070: 	// lbz r11,103(r1)
58071: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 103);
58072: 	// lbz r8,199(r1)
58073: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r1.u32 + 199);
58074: 	// lbz r5,111(r1)
58075: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r1.u32 + 111);
58076: 	// stb r5,91(r1)
58077: 	REX_STORE_U8(ctx.r1.u32 + 91, ctx.r5.u8);
58078: 	// stb r11,89(r1)
58079: 	REX_STORE_U8(ctx.r1.u32 + 89, ctx.r11.u8);
58080: 	// stb r8,88(r1)
58081: 	REX_STORE_U8(ctx.r1.u32 + 88, ctx.r8.u8);
58082: 	// stw r10,40(r31)
58083: 	REX_STORE_U32(ctx.r31.u32 + 40, ctx.r10.u32);
58084: 	// lwz r11,88(r1)
58085: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
58086: 	// stw r11,0(r31)
58087: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
58088: 	// addi r31,r31,80
58089: 	ctx.r31.s64 = ctx.r31.s64 + 80;
58090: 	// lwz r11,124(r29)
58091: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 124);
58092: 	// addi r11,r11,1
58093: 	ctx.r11.s64 = ctx.r11.s64 + 1;
58094: 	// cmplw cr6,r28,r11
58095: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r11.u32, ctx.xer);
58096: 	// blt cr6,0x82237224
58097: 	if (ctx.cr6.lt) goto loc_82237224;
58098: loc_82237530:
58099: 	// lwz r11,68(r29)
58100: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 68);
58101: 	// addi r24,r24,4
58102: 	ctx.r24.s64 = ctx.r24.s64 + 4;
58103: 	// cmplw cr6,r24,r11
58104: 	ctx.cr6.compare<uint32_t>(ctx.r24.u32, ctx.r11.u32, ctx.xer);
58105: 	// bne cr6,0x822371e8
58106: 	if (!ctx.cr6.eq) goto loc_822371E8;
58107: loc_82237540:
58108: 	// addi r1,r1,416
58109: 	ctx.r1.s64 = ctx.r1.s64 + 416;
58110: 	// addi r12,r1,-88
58111: 	ctx.r12.s64 = ctx.r1.s64 + -88;
58112: 	// bl 0x82757708

=== DIRECT +124 LOAD CANDIDATE in sub_82238780 harmonyrecomp_recomp.0.cpp:61194 (lines 61172-61216) ===
61172: 	// stfs f10,136(r31)
61173: 	temp.f32 = float(ctx.f10.f64);
61174: 	REX_STORE_U32(ctx.r31.u32 + 136, temp.u32);
61175: 	// fsubs f9,f8,f9
61176: 	ctx.f9.f64 = double(float(ctx.f8.f64 - ctx.f9.f64));
61177: 	// stfs f9,120(r31)
61178: 	temp.f32 = float(ctx.f9.f64);
61179: 	REX_STORE_U32(ctx.r31.u32 + 120, temp.u32);
61180: 	// fcmpu cr6,f10,f13
61181: 	ctx.cr6.compare(ctx.f10.f64, ctx.f13.f64);
61182: 	// bge cr6,0x822388f4
61183: 	if (!ctx.cr6.lt) goto loc_822388F4;
61184: 	// stfs f13,136(r31)
61185: 	temp.f32 = float(ctx.f13.f64);
61186: 	REX_STORE_U32(ctx.r31.u32 + 136, temp.u32);
61187: loc_822388F4:
61188: 	// lfs f10,140(r31)
61189: 	ctx.fpscr.disableFlushMode();
61190: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 140);
61191: 	ctx.f10.f64 = double(temp.f32);
61192: 	// fsubs f12,f10,f12
61193: 	ctx.f12.f64 = double(float(ctx.f10.f64 - ctx.f12.f64));
61194: 	// lfs f10,124(r31)
61195: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
61196: 	ctx.f10.f64 = double(temp.f32);
61197: 	// lfs f9,132(r31)
61198: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 132);
61199: 	ctx.f9.f64 = double(temp.f32);
61200: 	// fsubs f10,f10,f9
61201: 	ctx.f10.f64 = double(float(ctx.f10.f64 - ctx.f9.f64));
61202: 	// stfs f10,124(r31)
61203: 	temp.f32 = float(ctx.f10.f64);
61204: 	REX_STORE_U32(ctx.r31.u32 + 124, temp.u32);
61205: 	// stfs f12,140(r31)
61206: 	temp.f32 = float(ctx.f12.f64);
61207: 	REX_STORE_U32(ctx.r31.u32 + 140, temp.u32);
61208: 	// fcmpu cr6,f12,f13
61209: 	ctx.cr6.compare(ctx.f12.f64, ctx.f13.f64);
61210: 	// bge cr6,0x8223891c
61211: 	if (!ctx.cr6.lt) goto loc_8223891C;
61212: 	// stfs f13,140(r31)
61213: 	temp.f32 = float(ctx.f13.f64);
61214: 	REX_STORE_U32(ctx.r31.u32 + 140, temp.u32);
61215: loc_8223891C:
61216: 	// fcmpu cr6,f0,f11

=== DIRECT +124 LOAD CANDIDATE in sub_822398D0 harmonyrecomp_recomp.0.cpp:63661 (lines 63639-63683) ===
63639: 	// stfd f31,-40(r1)
63640: 	ctx.fpscr.disableFlushMode();
63641: 	REX_STORE_U64(ctx.r1.u32 + -40, ctx.f31.u64);
63642: 	// stwu r1,-144(r1)
63643: 	ea = -144 + ctx.r1.u32;
63644: 	REX_STORE_U32(ea, ctx.r1.u32);
63645: 	ctx.r1.u32 = ea;
63646: 	// mr r31,r3
63647: 	ctx.r31.u64 = ctx.r3.u64;
63648: 	// bl 0x82233740
63649: 	ctx.lr = 0x822398E8;
63650: 	sub_82233740(ctx, base);
63651: 	// clrlwi. r11,r3,24
63652: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
63653: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
63654: 	// bne 0x822398f8
63655: 	if (!ctx.cr0.eq) goto loc_822398F8;
63656: 	// li r3,0
63657: 	ctx.r3.s64 = 0;
63658: 	// b 0x82239d04
63659: 	goto loc_82239D04;
63660: loc_822398F8:
63661: 	// lbz r11,124(r31)
63662: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 124);
63663: 	// cmplwi r11,0
63664: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63665: 	// beq 0x82239d00
63666: 	if (ctx.cr0.eq) goto loc_82239D00;
63667: 	// lfs f0,8(r31)
63668: 	ctx.fpscr.disableFlushMode();
63669: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 8);
63670: 	ctx.f0.f64 = double(temp.f32);
63671: 	// lis r11,-32240
63672: 	ctx.r11.s64 = -2112880640;
63673: 	// fabs f12,f0
63674: 	ctx.f12.u64 = ctx.f0.u64 & ~0x8000000000000000;
63675: 	// li r30,1
63676: 	ctx.r30.s64 = 1;
63677: 	// addi r11,r11,15340
63678: 	ctx.r11.s64 = ctx.r11.s64 + 15340;
63679: 	// li r29,0
63680: 	ctx.r29.s64 = 0;
63681: 	// mr r10,r30
63682: 	ctx.r10.u64 = ctx.r30.u64;
63683: 	// lfs f13,-1120(r11)

=== DIRECT +124 LOAD CANDIDATE in sub_82239D10 harmonyrecomp_recomp.0.cpp:64301 (lines 64279-64323) ===
64279: 	ctx.fpscr.disableFlushMode();
64280: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -40);
64281: 	// b 0x8275670c
64282: 	__restgprlr_29(ctx, base);
64283: 	return;
64284: }
64285: 
64286: DEFINE_REX_FUNC(sub_82239D10) {
64287: 	REX_FUNC_PROLOGUE();
64288: 	uint32_t ea{};
64289: 	// mflr r12
64290: 	ctx.r12.u64 = ctx.lr;
64291: 	// stw r12,-8(r1)
64292: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
64293: 	// std r30,-24(r1)
64294: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
64295: 	// std r31,-16(r1)
64296: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
64297: 	// stwu r1,-112(r1)
64298: 	ea = -112 + ctx.r1.u32;
64299: 	REX_STORE_U32(ea, ctx.r1.u32);
64300: 	ctx.r1.u32 = ea;
64301: 	// lbz r11,124(r3)
64302: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
64303: 	// mr r31,r3
64304: 	ctx.r31.u64 = ctx.r3.u64;
64305: 	// cmplwi r11,0
64306: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
64307: 	// beq 0x82239d84
64308: 	if (ctx.cr0.eq) goto loc_82239D84;
64309: 	// lbz r11,93(r3)
64310: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 93);
64311: 	// cmplwi r11,0
64312: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
64313: 	// bne 0x82239d50
64314: 	if (!ctx.cr0.eq) goto loc_82239D50;
64315: 	// lwz r11,0(r3)
64316: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
64317: 	// lwz r11,60(r11)
64318: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 60);
64319: 	// mtctr r11
64320: 	ctx.ctr.u64 = ctx.r11.u64;
64321: 	// bctrl 
64322: 	ctx.lr = 0x82239D50;
64323: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);

=== POSSIBLE +96/+28 ALIAS in sub_8223A910; addi line 66656 harmonyrecomp_recomp.0.cpp:66767 (lines 66652-66882) ===
66652: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.r11.u64);
66653: 	// bl 0x8236e4f8
66654: 	ctx.lr = 0x8223ABA0;
66655: 	sub_8236E4F8(ctx, base);
66656: 	// addi r11,r1,96
66657: 	ctx.r11.s64 = ctx.r1.s64 + 96;
66658: 	// lfs f0,84(r1)
66659: 	ctx.fpscr.disableFlushMode();
66660: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 84);
66661: 	ctx.f0.f64 = double(temp.f32);
66662: 	// addi r10,r1,112
66663: 	ctx.r10.s64 = ctx.r1.s64 + 112;
66664: 	// stfs f31,124(r1)
66665: 	temp.f32 = float(ctx.f31.f64);
66666: 	REX_STORE_U32(ctx.r1.u32 + 124, temp.u32);
66667: 	// stfs f31,120(r1)
66668: 	temp.f32 = float(ctx.f31.f64);
66669: 	REX_STORE_U32(ctx.r1.u32 + 120, temp.u32);
66670: 	// stfs f0,108(r1)
66671: 	temp.f32 = float(ctx.f0.f64);
66672: 	REX_STORE_U32(ctx.r1.u32 + 108, temp.u32);
66673: 	// addi r8,r1,112
66674: 	ctx.r8.s64 = ctx.r1.s64 + 112;
66675: 	// stfs f0,104(r1)
66676: 	temp.f32 = float(ctx.f0.f64);
66677: 	REX_STORE_U32(ctx.r1.u32 + 104, temp.u32);
66678: 	// addi r9,r1,112
66679: 	ctx.r9.s64 = ctx.r1.s64 + 112;
66680: 	// stfs f31,116(r1)
66681: 	temp.f32 = float(ctx.f31.f64);
66682: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
66683: 	// addi r6,r1,112
66684: 	ctx.r6.s64 = ctx.r1.s64 + 112;
66685: 	// stfs f31,112(r1)
66686: 	temp.f32 = float(ctx.f31.f64);
66687: 	REX_STORE_U32(ctx.r1.u32 + 112, temp.u32);
66688: 	// stfs f0,100(r1)
66689: 	temp.f32 = float(ctx.f0.f64);
66690: 	REX_STORE_U32(ctx.r1.u32 + 100, temp.u32);
66691: 	// addi r7,r1,96
66692: 	ctx.r7.s64 = ctx.r1.s64 + 96;
66693: 	// stfs f0,96(r1)
66694: 	temp.f32 = float(ctx.f0.f64);
66695: 	REX_STORE_U32(ctx.r1.u32 + 96, temp.u32);
66696: 	// addi r4,r1,88
66697: 	ctx.r4.s64 = ctx.r1.s64 + 88;
66698: 	// lvx128 v62,r0,r10
66699: 	ea = (ctx.r10.u32) & ~0xF;
66700: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
66701: 	// mr r3,r31
66702: 	ctx.r3.u64 = ctx.r31.u64;
66703: 	// lvx128 v63,r0,r11
66704: 	ea = (ctx.r11.u32) & ~0xF;
66705: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
66706: 	// vmulfp128 v63,v63,v62
66707: 	ctx.fpscr.enableFlushModeUnconditional();
66708: 	simde_mm_store_ps(ctx.v63.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v63.f32), simde_mm_load_ps(ctx.v62.f32)));
66709: 	// stvx128 v63,r0,r9
66710: 	ea = (ctx.r9.u32) & ~0xF;
66711: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
66712: 	// lfs f13,80(r1)
66713: 	ctx.fpscr.disableFlushModeUnconditional();
66714: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
66715: 	ctx.f13.f64 = double(temp.f32);
66716: 	// lfs f0,112(r1)
66717: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 112);
66718: 	ctx.f0.f64 = double(temp.f32);
66719: 	// stfs f13,124(r1)
66720: 	temp.f32 = float(ctx.f13.f64);
66721: 	REX_STORE_U32(ctx.r1.u32 + 124, temp.u32);
66722: 	// stfs f13,120(r1)
66723: 	temp.f32 = float(ctx.f13.f64);
66724: 	REX_STORE_U32(ctx.r1.u32 + 120, temp.u32);
66725: 	// stfs f13,116(r1)
66726: 	temp.f32 = float(ctx.f13.f64);
66727: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
66728: 	// stfs f13,112(r1)
66729: 	temp.f32 = float(ctx.f13.f64);
66730: 	REX_STORE_U32(ctx.r1.u32 + 112, temp.u32);
66731: 	// stfs f31,108(r1)
66732: 	temp.f32 = float(ctx.f31.f64);
66733: 	REX_STORE_U32(ctx.r1.u32 + 108, temp.u32);
66734: 	// stfs f31,104(r1)
66735: 	temp.f32 = float(ctx.f31.f64);
66736: 	REX_STORE_U32(ctx.r1.u32 + 104, temp.u32);
66737: 	// stfs f31,100(r1)
66738: 	temp.f32 = float(ctx.f31.f64);
66739: 	REX_STORE_U32(ctx.r1.u32 + 100, temp.u32);
66740: 	// stfs f31,96(r1)
66741: 	temp.f32 = float(ctx.f31.f64);
66742: 	REX_STORE_U32(ctx.r1.u32 + 96, temp.u32);
66743: 	// lvx128 v63,r0,r8
66744: 	ea = (ctx.r8.u32) & ~0xF;
66745: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
66746: 	// lvx128 v62,r0,r7
66747: 	ea = (ctx.r7.u32) & ~0xF;
66748: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
66749: 	// vmulfp128 v63,v63,v62
66750: 	ctx.fpscr.enableFlushModeUnconditional();
66751: 	simde_mm_store_ps(ctx.v63.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v63.f32), simde_mm_load_ps(ctx.v62.f32)));
66752: 	// stvx128 v63,r0,r6
66753: 	ea = (ctx.r6.u32) & ~0xF;
66754: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
66755: 	// lfs f13,112(r1)
66756: 	ctx.fpscr.disableFlushModeUnconditional();
66757: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 112);
66758: 	ctx.f13.f64 = double(temp.f32);
66759: 	// stfs f0,92(r1)
66760: 	temp.f32 = float(ctx.f0.f64);
66761: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
66762: 	// stfs f13,88(r1)
66763: 	temp.f32 = float(ctx.f13.f64);
66764: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
66765: 	// lwz r11,0(r31)
66766: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
66767: 	// lwz r11,28(r11)
66768: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
66769: 	// mtctr r11
66770: 	ctx.ctr.u64 = ctx.r11.u64;
66771: 	// bctrl 
66772: 	ctx.lr = 0x8223AC48;
66773: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
66774: 	// li r6,0
66775: 	ctx.r6.s64 = 0;
66776: 	// fmr f1,f29
66777: 	ctx.fpscr.disableFlushMode();
66778: 	ctx.f1.f64 = ctx.f29.f64;
66779: 	// li r4,3
66780: 	ctx.r4.s64 = 3;
66781: 	// mr r3,r31
66782: 	ctx.r3.u64 = ctx.r31.u64;
66783: 	// bl 0x822338e0
66784: 	ctx.lr = 0x8223AC5C;
66785: 	sub_822338E0(ctx, base);
66786: 	// mr r4,r31
66787: 	ctx.r4.u64 = ctx.r31.u64;
66788: 	// addi r3,r30,100
66789: 	ctx.r3.s64 = ctx.r30.s64 + 100;
66790: 	// bl 0x8222b128
66791: 	ctx.lr = 0x8223AC68;
66792: 	sub_8222B128(ctx, base);
66793: loc_8223AC68:
66794: 	// addi r1,r1,240
66795: 	ctx.r1.s64 = ctx.r1.s64 + 240;
66796: 	// addi r12,r1,-48
66797: 	ctx.r12.s64 = ctx.r1.s64 + -48;
66798: 	// bl 0x82757714
66799: 	ctx.lr = 0x8223AC74;
66800: 	__restfpr_28(ctx, base);
66801: 	// b 0x82756704
66802: 	__restgprlr_27(ctx, base);
66803: 	return;
66804: }
66805: 
66806: DEFINE_REX_FUNC(sub_8223AC78) {
66807: 	REX_FUNC_PROLOGUE();
66808: 	PPCRegister temp{};
66809: 	uint32_t ea{};
66810: 	// mflr r12
66811: 	ctx.r12.u64 = ctx.lr;
66812: 	// bl 0x82756690
66813: 	ctx.lr = 0x8223AC80;
66814: 	__savegprlr_18(ctx, base);
66815: 	// addi r12,r1,-120
66816: 	ctx.r12.s64 = ctx.r1.s64 + -120;
66817: 	// bl 0x827576b4
66818: 	ctx.lr = 0x8223AC88;
66819: 	__savefpr_23(ctx, base);
66820: 	// stwu r1,-336(r1)
66821: 	ea = -336 + ctx.r1.u32;
66822: 	REX_STORE_U32(ea, ctx.r1.u32);
66823: 	ctx.r1.u32 = ea;
66824: 	// mr r28,r3
66825: 	ctx.r28.u64 = ctx.r3.u64;
66826: 	// lwz r3,180(r3)
66827: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 180);
66828: 	// bl 0x8245cd58
66829: 	ctx.lr = 0x8223AC98;
66830: 	sub_8245CD58(ctx, base);
66831: 	// cmplwi r3,0
66832: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66833: 	// beq 0x8223af7c
66834: 	if (ctx.cr0.eq) goto loc_8223AF7C;
66835: 	// addi r4,r1,80
66836: 	ctx.r4.s64 = ctx.r1.s64 + 80;
66837: 	// bl 0x82448730
66838: 	ctx.lr = 0x8223ACA8;
66839: 	sub_82448730(ctx, base);
66840: 	// lis r10,-32113
66841: 	ctx.r10.s64 = -2104557568;
66842: 	// lis r11,-32226
66843: 	ctx.r11.s64 = -2111963136;
66844: 	// lis r8,-32240
66845: 	ctx.r8.s64 = -2112880640;
66846: 	// addi r9,r11,-2512
66847: 	ctx.r9.s64 = ctx.r11.s64 + -2512;
66848: 	// lis r11,-32226
66849: 	ctx.r11.s64 = -2111963136;
66850: 	// lfs f0,23652(r10)
66851: 	ctx.fpscr.disableFlushMode();
66852: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 23652);
66853: 	ctx.f0.f64 = double(temp.f32);
66854: 	// lis r10,-32228
66855: 	ctx.r10.s64 = -2112094208;
66856: 	// addi r27,r11,-28872
66857: 	ctx.r27.s64 = ctx.r11.s64 + -28872;
66858: 	// addi r30,r10,-6328
66859: 	ctx.r30.s64 = ctx.r10.s64 + -6328;
66860: 	// lfs f26,12484(r8)
66861: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 12484);
66862: 	ctx.f26.f64 = double(temp.f32);
66863: 	// lfs f13,80(r9)
66864: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 80);
66865: 	ctx.f13.f64 = double(temp.f32);
66866: 	// li r19,0
66867: 	ctx.r19.s64 = 0;
66868: 	// lfs f27,3024(r9)
66869: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 3024);
66870: 	ctx.f27.f64 = double(temp.f32);
66871: 	// lis r11,-32226
66872: 	ctx.r11.s64 = -2111963136;
66873: 	// lis r10,-32226
66874: 	ctx.r10.s64 = -2111963136;
66875: 	// fmuls f24,f0,f13
66876: 	ctx.f24.f64 = double(float(ctx.f0.f64 * ctx.f13.f64));
66877: 	// lis r9,-32113
66878: 	ctx.r9.s64 = -2104557568;
66879: 	// lfs f29,0(r27)
66880: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 0);
66881: 	ctx.f29.f64 = double(temp.f32);
66882: 	// lfs f28,9060(r30)

=== DIRECT +124 LOAD CANDIDATE in sub_8223B718 harmonyrecomp_recomp.0.cpp:68534 (lines 68512-68556) ===
68512: 	uint32_t ea{};
68513: 	// mflr r12
68514: 	ctx.r12.u64 = ctx.lr;
68515: 	// bl 0x827566b8
68516: 	ctx.lr = 0x8223B720;
68517: 	__savegprlr_28(ctx, base);
68518: 	// stwu r1,-128(r1)
68519: 	ea = -128 + ctx.r1.u32;
68520: 	REX_STORE_U32(ea, ctx.r1.u32);
68521: 	ctx.r1.u32 = ea;
68522: 	// lis r11,-32226
68523: 	ctx.r11.s64 = -2111963136;
68524: 	// mr r29,r3
68525: 	ctx.r29.u64 = ctx.r3.u64;
68526: 	// addi r11,r11,4608
68527: 	ctx.r11.s64 = ctx.r11.s64 + 4608;
68528: 	// addi r31,r3,100
68529: 	ctx.r31.s64 = ctx.r3.s64 + 100;
68530: 	// stw r11,0(r3)
68531: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
68532: 	// lwz r28,100(r3)
68533: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r3.u32 + 100);
68534: 	// lwz r30,124(r3)
68535: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r3.u32 + 124);
68536: 	// stw r28,80(r1)
68537: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r28.u32);
68538: loc_8223B744:
68539: 	// lwz r9,0(r31)
68540: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
68541: 	// lwz r10,28(r31)
68542: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 28);
68543: 	// lwz r11,24(r31)
68544: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
68545: 	// cmplw cr6,r28,r9
68546: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r9.u32, ctx.xer);
68547: 	// stw r30,84(r1)
68548: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r30.u32);
68549: 	// add r11,r10,r11
68550: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
68551: 	// bne cr6,0x8223b76c
68552: 	if (!ctx.cr6.eq) goto loc_8223B76C;
68553: 	// cmplw cr6,r30,r11
68554: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r11.u32, ctx.xer);
68555: 	// li r11,1
68556: 	ctx.r11.s64 = 1;

=== DIRECT +124 LOAD CANDIDATE in sub_82241BA0 harmonyrecomp_recomp.1.cpp:13012 (lines 12990-13034) ===
12990: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
12991: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
12992: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
12993: 	// fmr f30,f31
12994: 	ctx.f30.f64 = ctx.f31.f64;
12995: 	// beq 0x82241cd8
12996: 	if (ctx.cr0.eq) goto loc_82241CD8;
12997: 	// li r29,0
12998: 	ctx.r29.s64 = 0;
12999: loc_82241C0C:
13000: 	// lbz r11,148(r31)
13001: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 148);
13002: 	// cmplwi r11,0
13003: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13004: 	// beq 0x82241c70
13005: 	if (ctx.cr0.eq) goto loc_82241C70;
13006: 	// lwz r11,248(r31)
13007: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
13008: 	// lwzx r3,r11,r29
13009: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r29.u32);
13010: 	// lwz r11,0(r3)
13011: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13012: 	// lwz r11,124(r11)
13013: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
13014: 	// mtctr r11
13015: 	ctx.ctr.u64 = ctx.r11.u64;
13016: 	// bctrl 
13017: 	ctx.lr = 0x82241C30;
13018: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13019: 	// lhz r11,6(r31)
13020: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r31.u32 + 6);
13021: 	// lfs f0,-7164(r27)
13022: 	ctx.fpscr.disableFlushMode();
13023: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + -7164);
13024: 	ctx.f0.f64 = double(temp.f32);
13025: 	// lwz r10,248(r31)
13026: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
13027: 	// fmr f30,f1
13028: 	ctx.f30.f64 = ctx.f1.f64;
13029: 	// extsw r11,r11
13030: 	ctx.r11.s64 = ctx.r11.s32;
13031: 	// std r11,80(r1)
13032: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
13033: 	// lfd f13,80(r1)
13034: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);

=== DIRECT +124 LOAD CANDIDATE in sub_82241BA0 harmonyrecomp_recomp.1.cpp:13146 (lines 13124-13168) ===
13124: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
13125: 	// srawi. r11,r11,2
13126: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
13127: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
13128: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
13129: 	// beq 0x82241ddc
13130: 	if (ctx.cr0.eq) goto loc_82241DDC;
13131: 	// li r30,0
13132: 	ctx.r30.s64 = 0;
13133: loc_82241CF8:
13134: 	// lbz r11,148(r31)
13135: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 148);
13136: 	// cmplwi r11,0
13137: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13138: 	// beq 0x82241d5c
13139: 	if (ctx.cr0.eq) goto loc_82241D5C;
13140: 	// lwz r11,264(r31)
13141: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
13142: 	// lwzx r3,r30,r11
13143: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + ctx.r11.u32);
13144: 	// lwz r11,0(r3)
13145: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13146: 	// lwz r11,124(r11)
13147: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
13148: 	// mtctr r11
13149: 	ctx.ctr.u64 = ctx.r11.u64;
13150: 	// bctrl 
13151: 	ctx.lr = 0x82241D1C;
13152: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13153: 	// lhz r11,6(r31)
13154: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r31.u32 + 6);
13155: 	// lfs f0,-7164(r27)
13156: 	ctx.fpscr.disableFlushMode();
13157: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + -7164);
13158: 	ctx.f0.f64 = double(temp.f32);
13159: 	// lwz r10,264(r31)
13160: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
13161: 	// fmr f30,f1
13162: 	ctx.f30.f64 = ctx.f1.f64;
13163: 	// extsw r11,r11
13164: 	ctx.r11.s64 = ctx.r11.s32;
13165: 	// std r11,80(r1)
13166: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
13167: 	// lfd f13,80(r1)
13168: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);

=== DIRECT +124 LOAD CANDIDATE in sub_82245AF8 harmonyrecomp_recomp.1.cpp:24776 (lines 24754-24798) ===
24754: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
24755: 	// beq cr6,0x822467c8
24756: 	if (ctx.cr6.eq) goto loc_822467C8;
24757: 	// lfs f0,896(r1)
24758: 	ctx.fpscr.disableFlushMode();
24759: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 896);
24760: 	ctx.f0.f64 = double(temp.f32);
24761: 	// mr r3,r30
24762: 	ctx.r3.u64 = ctx.r30.u64;
24763: 	// fctiwz f0,f0
24764: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
24765: 	// stfd f0,152(r1)
24766: 	REX_STORE_U64(ctx.r1.u32 + 152, ctx.f0.u64);
24767: 	// lfs f0,864(r1)
24768: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 864);
24769: 	ctx.f0.f64 = double(temp.f32);
24770: 	// fctiwz f0,f0
24771: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
24772: 	// stfd f0,120(r1)
24773: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
24774: 	// lwz r4,156(r1)
24775: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 156);
24776: 	// lwz r5,124(r1)
24777: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
24778: 	// bl 0x823c3150
24779: 	ctx.lr = 0x822467C4;
24780: 	sub_823C3150(ctx, base);
24781: 	// mr r5,r3
24782: 	ctx.r5.u64 = ctx.r3.u64;
24783: loc_822467C8:
24784: 	// lfs f0,168(r31)
24785: 	ctx.fpscr.disableFlushMode();
24786: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
24787: 	ctx.f0.f64 = double(temp.f32);
24788: 	// lwz r7,4(r31)
24789: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
24790: 	// fctidz f0,f0
24791: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
24792: 	// stfd f0,120(r1)
24793: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
24794: 	// lfs f1,520(r31)
24795: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
24796: 	ctx.f1.f64 = double(temp.f32);
24797: 	// lwz r8,124(r1)
24798: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);

=== DIRECT +124 LOAD CANDIDATE in sub_82245AF8 harmonyrecomp_recomp.1.cpp:24797 (lines 24775-24819) ===
24775: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 156);
24776: 	// lwz r5,124(r1)
24777: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
24778: 	// bl 0x823c3150
24779: 	ctx.lr = 0x822467C4;
24780: 	sub_823C3150(ctx, base);
24781: 	// mr r5,r3
24782: 	ctx.r5.u64 = ctx.r3.u64;
24783: loc_822467C8:
24784: 	// lfs f0,168(r31)
24785: 	ctx.fpscr.disableFlushMode();
24786: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
24787: 	ctx.f0.f64 = double(temp.f32);
24788: 	// lwz r7,4(r31)
24789: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
24790: 	// fctidz f0,f0
24791: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
24792: 	// stfd f0,120(r1)
24793: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
24794: 	// lfs f1,520(r31)
24795: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
24796: 	ctx.f1.f64 = double(temp.f32);
24797: 	// lwz r8,124(r1)
24798: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
24799: 	// mr r11,r19
24800: 	ctx.r11.u64 = ctx.r19.u64;
24801: 	// cmplwi cr6,r30,0
24802: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
24803: 	// beq cr6,0x82246808
24804: 	if (ctx.cr6.eq) goto loc_82246808;
24805: 	// stw r20,84(r1)
24806: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r20.u32);
24807: 	// mr r10,r21
24808: 	ctx.r10.u64 = ctx.r21.u64;
24809: 	// mr r6,r7
24810: 	ctx.r6.u64 = ctx.r7.u64;
24811: 	// mr r4,r29
24812: 	ctx.r4.u64 = ctx.r29.u64;
24813: 	// addi r3,r1,1184
24814: 	ctx.r3.s64 = ctx.r1.s64 + 1184;
24815: 	// bl 0x823c4c40
24816: 	ctx.lr = 0x82246804;
24817: 	sub_823C4C40(ctx, base);
24818: 	// mr r11,r3
24819: 	ctx.r11.u64 = ctx.r3.u64;

=== DIRECT +124 LOAD CANDIDATE in sub_82245AF8 harmonyrecomp_recomp.1.cpp:25256 (lines 25234-25278) ===
25234: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
25235: 	// beq cr6,0x82246ac4
25236: 	if (ctx.cr6.eq) goto loc_82246AC4;
25237: 	// lfs f0,976(r1)
25238: 	ctx.fpscr.disableFlushMode();
25239: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 976);
25240: 	ctx.f0.f64 = double(temp.f32);
25241: 	// mr r3,r29
25242: 	ctx.r3.u64 = ctx.r29.u64;
25243: 	// fctiwz f0,f0
25244: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
25245: 	// stfd f0,152(r1)
25246: 	REX_STORE_U64(ctx.r1.u32 + 152, ctx.f0.u64);
25247: 	// lfs f0,1248(r1)
25248: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 1248);
25249: 	ctx.f0.f64 = double(temp.f32);
25250: 	// lwz r5,156(r1)
25251: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 156);
25252: 	// fctiwz f0,f0
25253: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
25254: 	// stfd f0,120(r1)
25255: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
25256: 	// lwz r4,124(r1)
25257: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
25258: 	// bl 0x823c3150
25259: 	ctx.lr = 0x82246AC0;
25260: 	sub_823C3150(ctx, base);
25261: 	// mr r5,r3
25262: 	ctx.r5.u64 = ctx.r3.u64;
25263: loc_82246AC4:
25264: 	// lfs f0,168(r31)
25265: 	ctx.fpscr.disableFlushMode();
25266: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
25267: 	ctx.f0.f64 = double(temp.f32);
25268: 	// lwz r7,4(r31)
25269: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
25270: 	// fctidz f0,f0
25271: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
25272: 	// stfd f0,120(r1)
25273: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
25274: 	// lfs f1,520(r31)
25275: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
25276: 	ctx.f1.f64 = double(temp.f32);
25277: 	// lwz r8,124(r1)
25278: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);

=== DIRECT +124 LOAD CANDIDATE in sub_82245AF8 harmonyrecomp_recomp.1.cpp:25277 (lines 25255-25299) ===
25255: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
25256: 	// lwz r4,124(r1)
25257: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
25258: 	// bl 0x823c3150
25259: 	ctx.lr = 0x82246AC0;
25260: 	sub_823C3150(ctx, base);
25261: 	// mr r5,r3
25262: 	ctx.r5.u64 = ctx.r3.u64;
25263: loc_82246AC4:
25264: 	// lfs f0,168(r31)
25265: 	ctx.fpscr.disableFlushMode();
25266: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
25267: 	ctx.f0.f64 = double(temp.f32);
25268: 	// lwz r7,4(r31)
25269: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
25270: 	// fctidz f0,f0
25271: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
25272: 	// stfd f0,120(r1)
25273: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
25274: 	// lfs f1,520(r31)
25275: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
25276: 	ctx.f1.f64 = double(temp.f32);
25277: 	// lwz r8,124(r1)
25278: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
25279: 	// mr r11,r19
25280: 	ctx.r11.u64 = ctx.r19.u64;
25281: 	// cmplwi cr6,r29,0
25282: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
25283: 	// beq cr6,0x82246b04
25284: 	if (ctx.cr6.eq) goto loc_82246B04;
25285: 	// stw r20,84(r1)
25286: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r20.u32);
25287: 	// mr r10,r21
25288: 	ctx.r10.u64 = ctx.r21.u64;
25289: 	// mr r6,r7
25290: 	ctx.r6.u64 = ctx.r7.u64;
25291: 	// mr r4,r28
25292: 	ctx.r4.u64 = ctx.r28.u64;
25293: 	// addi r3,r1,1216
25294: 	ctx.r3.s64 = ctx.r1.s64 + 1216;
25295: 	// bl 0x823c4c40
25296: 	ctx.lr = 0x82246B00;
25297: 	sub_823C4C40(ctx, base);
25298: 	// mr r11,r3
25299: 	ctx.r11.u64 = ctx.r3.u64;

=== DIRECT +124 LOAD CANDIDATE in sub_82245AF8 harmonyrecomp_recomp.1.cpp:25717 (lines 25695-25739) ===
25695: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r17.u32 + -9960);
25696: 	// cmplwi cr6,r3,0
25697: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
25698: 	// beq cr6,0x82246dcc
25699: 	if (ctx.cr6.eq) goto loc_82246DCC;
25700: 	// lfs f0,880(r1)
25701: 	ctx.fpscr.disableFlushMode();
25702: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 880);
25703: 	ctx.f0.f64 = double(temp.f32);
25704: 	// fctiwz f0,f0
25705: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
25706: 	// stfd f0,152(r1)
25707: 	REX_STORE_U64(ctx.r1.u32 + 152, ctx.f0.u64);
25708: 	// lfs f0,1040(r1)
25709: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 1040);
25710: 	ctx.f0.f64 = double(temp.f32);
25711: 	// fctiwz f0,f0
25712: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
25713: 	// stfd f0,120(r1)
25714: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
25715: 	// lwz r5,156(r1)
25716: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 156);
25717: 	// lwz r4,124(r1)
25718: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
25719: 	// bl 0x823c3150
25720: 	ctx.lr = 0x82246D98;
25721: 	sub_823C3150(ctx, base);
25722: 	// lfs f0,168(r31)
25723: 	ctx.fpscr.disableFlushMode();
25724: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
25725: 	ctx.f0.f64 = double(temp.f32);
25726: 	// lwz r6,4(r31)
25727: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
25728: 	// fctidz f0,f0
25729: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
25730: 	// stfd f0,120(r1)
25731: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
25732: 	// mr r5,r3
25733: 	ctx.r5.u64 = ctx.r3.u64;
25734: 	// lfs f1,520(r31)
25735: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
25736: 	ctx.f1.f64 = double(temp.f32);
25737: 	// mr r10,r21
25738: 	ctx.r10.u64 = ctx.r21.u64;
25739: 	// stw r20,84(r1)

=== DIRECT +124 LOAD CANDIDATE in sub_82245AF8 harmonyrecomp_recomp.1.cpp:25747 (lines 25725-25769) ===
25725: 	ctx.f0.f64 = double(temp.f32);
25726: 	// lwz r6,4(r31)
25727: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
25728: 	// fctidz f0,f0
25729: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
25730: 	// stfd f0,120(r1)
25731: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
25732: 	// mr r5,r3
25733: 	ctx.r5.u64 = ctx.r3.u64;
25734: 	// lfs f1,520(r31)
25735: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
25736: 	ctx.f1.f64 = double(temp.f32);
25737: 	// mr r10,r21
25738: 	ctx.r10.u64 = ctx.r21.u64;
25739: 	// stw r20,84(r1)
25740: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r20.u32);
25741: 	// mr r7,r6
25742: 	ctx.r7.u64 = ctx.r6.u64;
25743: 	// mr r4,r30
25744: 	ctx.r4.u64 = ctx.r30.u64;
25745: 	// addi r3,r1,1264
25746: 	ctx.r3.s64 = ctx.r1.s64 + 1264;
25747: 	// lwz r8,124(r1)
25748: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
25749: 	// bl 0x823c4c40
25750: 	ctx.lr = 0x82246DCC;
25751: 	sub_823C4C40(ctx, base);
25752: loc_82246DCC:
25753: 	// stw r18,1264(r1)
25754: 	REX_STORE_U32(ctx.r1.u32 + 1264, ctx.r18.u32);
25755: loc_82246DD0:
25756: 	// mr r29,r24
25757: 	ctx.r29.u64 = ctx.r24.u64;
25758: loc_82246DD4:
25759: 	// clrlwi. r11,r29,24
25760: 	ctx.r11.u64 = ctx.r29.u32 & 0xFF;
25761: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25762: 	// bne 0x82246de8
25763: 	if (!ctx.cr0.eq) goto loc_82246DE8;
25764: loc_82246DDC:
25765: 	// addi r27,r27,4
25766: 	ctx.r27.s64 = ctx.r27.s64 + 4;
25767: loc_82246DE0:
25768: 	// cmplw cr6,r27,r26
25769: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, ctx.r26.u32, ctx.xer);

=== DIRECT +124 LOAD CANDIDATE in sub_82246DF0 harmonyrecomp_recomp.1.cpp:26837 (lines 26815-26859) ===
26815: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
26816: 	// addi r29,r29,4
26817: 	ctx.r29.s64 = ctx.r29.s64 + 4;
26818: 	// subf r11,r10,r11
26819: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
26820: 	// srawi r11,r11,2
26821: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
26822: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
26823: 	// cmplw cr6,r28,r11
26824: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r11.u32, ctx.xer);
26825: 	// blt cr6,0x82247484
26826: 	if (ctx.cr6.lt) goto loc_82247484;
26827: loc_822474E0:
26828: 	// fctiwz f0,f31
26829: 	ctx.fpscr.disableFlushMode();
26830: 	ctx.f0.s64 = std::isnan(ctx.f31.f64) ? int64_t(0x80000000U) : (ctx.f31.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f31.f64));
26831: 	// stfd f0,120(r1)
26832: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
26833: 	// mr r4,r21
26834: 	ctx.r4.u64 = ctx.r21.u64;
26835: 	// addi r3,r1,96
26836: 	ctx.r3.s64 = ctx.r1.s64 + 96;
26837: 	// lwz r29,124(r1)
26838: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
26839: 	// bl 0x823c70a8
26840: 	ctx.lr = 0x822474F8;
26841: 	sub_823C70A8(ctx, base);
26842: 	// cmplwi cr6,r23,0
26843: 	ctx.cr6.compare<uint32_t>(ctx.r23.u32, 0, ctx.xer);
26844: 	// beq cr6,0x82247508
26845: 	if (ctx.cr6.eq) goto loc_82247508;
26846: 	// ld r11,96(r1)
26847: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 96);
26848: 	// std r11,444(r31)
26849: 	REX_STORE_U64(ctx.r31.u32 + 444, ctx.r11.u64);
26850: loc_82247508:
26851: 	// cmpwi cr6,r29,0
26852: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
26853: 	// beq cr6,0x8224763c
26854: 	if (ctx.cr6.eq) goto loc_8224763C;
26855: 	// lis r11,-32224
26856: 	ctx.r11.s64 = -2111832064;
26857: 	// lfs f0,100(r1)
26858: 	ctx.fpscr.disableFlushMode();
26859: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 100);

=== DIRECT +124 LOAD CANDIDATE in sub_822483F8 harmonyrecomp_recomp.1.cpp:29202 (lines 29180-29224) ===
29180: 	ctx.r29.s64 = ctx.r3.s64 + 4448;
29181: 	// li r26,255
29182: 	ctx.r26.s64 = 255;
29183: 	// lis r25,-32226
29184: 	ctx.r25.s64 = -2111963136;
29185: loc_82248438:
29186: 	// lbz r11,-3852(r29)
29187: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r29.u32 + -3852);
29188: 	// cmplwi r11,0
29189: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
29190: 	// beq 0x82248688
29191: 	if (ctx.cr0.eq) goto loc_82248688;
29192: 	// lwz r11,-3848(r29)
29193: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -3848);
29194: 	// lwz r10,248(r30)
29195: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 248);
29196: 	// rlwinm r28,r11,2,0,29
29197: 	ctx.r28.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
29198: 	// lwzx r3,r28,r10
29199: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + ctx.r10.u32);
29200: 	// lwz r11,0(r3)
29201: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
29202: 	// lwz r11,124(r11)
29203: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
29204: 	// mtctr r11
29205: 	ctx.ctr.u64 = ctx.r11.u64;
29206: 	// bctrl 
29207: 	ctx.lr = 0x82248464;
29208: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
29209: 	// lbz r11,148(r30)
29210: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 148);
29211: 	// lfs f0,-7164(r25)
29212: 	ctx.fpscr.disableFlushMode();
29213: 	temp.u32 = REX_LOAD_U32(ctx.r25.u32 + -7164);
29214: 	ctx.f0.f64 = double(temp.f32);
29215: 	// fmr f29,f1
29216: 	ctx.f29.f64 = ctx.f1.f64;
29217: 	// cmplwi r11,0
29218: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
29219: 	// beq 0x82248498
29220: 	if (ctx.cr0.eq) goto loc_82248498;
29221: 	// lhz r11,6(r30)
29222: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r30.u32 + 6);
29223: 	// extsw r11,r11
29224: 	ctx.r11.s64 = ctx.r11.s32;

=== DIRECT +124 LOAD CANDIDATE in sub_8224ECC8 harmonyrecomp_recomp.1.cpp:45173 (lines 45151-45195) ===
45151: 	ctx.r7.s64 = ctx.r5.s64 + 256;
45152: 	// li r8,3
45153: 	ctx.r8.s64 = 3;
45154: 	// mr r4,r6
45155: 	ctx.r4.u64 = ctx.r6.u64;
45156: 	// addi r3,r1,112
45157: 	ctx.r3.s64 = ctx.r1.s64 + 112;
45158: 	// bl 0x823c37d0
45159: 	ctx.lr = 0x8224ED5C;
45160: 	sub_823C37D0(ctx, base);
45161: loc_8224ED5C:
45162: 	// clrlwi. r11,r3,24
45163: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
45164: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
45165: 	// beq 0x8224ee2c
45166: 	if (ctx.cr0.eq) goto loc_8224EE2C;
45167: 	// lfs f0,120(r1)
45168: 	ctx.fpscr.disableFlushMode();
45169: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 120);
45170: 	ctx.f0.f64 = double(temp.f32);
45171: 	// mr r3,r31
45172: 	ctx.r3.u64 = ctx.r31.u64;
45173: 	// lfs f13,124(r1)
45174: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
45175: 	ctx.f13.f64 = double(temp.f32);
45176: 	// fctiwz f0,f0
45177: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
45178: 	// fctiwz f13,f13
45179: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
45180: 	// stfd f0,80(r1)
45181: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
45182: 	// stfd f13,96(r1)
45183: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f13.u64);
45184: 	// cmplwi cr6,r30,0
45185: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
45186: 	// lwz r31,100(r1)
45187: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
45188: 	// lwz r30,84(r1)
45189: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
45190: 	// beq cr6,0x8224eda4
45191: 	if (ctx.cr6.eq) goto loc_8224EDA4;
45192: 	// li r6,0
45193: 	ctx.r6.s64 = 0;
45194: 	// li r5,0
45195: 	ctx.r5.s64 = 0;

=== DIRECT +124 LOAD CANDIDATE in sub_82250020 harmonyrecomp_recomp.1.cpp:48280 (lines 48258-48302) ===
48258: 	ctx.cr6.compare(ctx.f9.f64, ctx.f7.f64);
48259: 	// bge cr6,0x822500ac
48260: 	if (!ctx.cr6.lt) goto loc_822500AC;
48261: 	// fmr f9,f7
48262: 	ctx.f9.f64 = ctx.f7.f64;
48263: 	// b 0x822500b8
48264: 	goto loc_822500B8;
48265: loc_822500AC:
48266: 	// fcmpu cr6,f9,f8
48267: 	ctx.fpscr.disableFlushMode();
48268: 	ctx.cr6.compare(ctx.f9.f64, ctx.f8.f64);
48269: 	// ble cr6,0x822500b8
48270: 	if (!ctx.cr6.gt) goto loc_822500B8;
48271: 	// fmr f9,f8
48272: 	ctx.f9.f64 = ctx.f8.f64;
48273: loc_822500B8:
48274: 	// lfs f0,120(r31)
48275: 	ctx.fpscr.disableFlushMode();
48276: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 120);
48277: 	ctx.f0.f64 = double(temp.f32);
48278: 	// fsubs f6,f8,f9
48279: 	ctx.f6.f64 = double(float(ctx.f8.f64 - ctx.f9.f64));
48280: 	// lfs f13,124(r31)
48281: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
48282: 	ctx.f13.f64 = double(temp.f32);
48283: 	// mr r3,r31
48284: 	ctx.r3.u64 = ctx.r31.u64;
48285: 	// fmadds f0,f13,f11,f0
48286: 	ctx.f0.f64 = double(float(std::fma(ctx.f13.f64, ctx.f11.f64, ctx.f0.f64)));
48287: 	// lfs f13,60(r31)
48288: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 60);
48289: 	ctx.f13.f64 = double(temp.f32);
48290: 	// stfs f0,120(r31)
48291: 	temp.f32 = float(ctx.f0.f64);
48292: 	REX_STORE_U32(ctx.r31.u32 + 120, temp.u32);
48293: 	// lfs f12,112(r31)
48294: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 112);
48295: 	ctx.f12.f64 = double(temp.f32);
48296: 	// fmuls f12,f12,f9
48297: 	ctx.f12.f64 = double(float(ctx.f12.f64 * ctx.f9.f64));
48298: 	// lfs f10,108(r31)
48299: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 108);
48300: 	ctx.f10.f64 = double(temp.f32);
48301: 	// fmadds f0,f0,f11,f13
48302: 	ctx.f0.f64 = double(float(std::fma(ctx.f0.f64, ctx.f11.f64, ctx.f13.f64)));

=== DIRECT +124 LOAD CANDIDATE in sub_82253D50 harmonyrecomp_recomp.1.cpp:57491 (lines 57469-57513) ===
57469: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
57470: 	// addi r30,r31,244
57471: 	ctx.r30.s64 = ctx.r31.s64 + 244;
57472: 	// stw r8,96(r1)
57473: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r8.u32);
57474: 	// ori r27,r7,62424
57475: 	ctx.r27.u64 = ctx.r7.u64 | 62424;
57476: 	// lis r26,-32226
57477: 	ctx.r26.s64 = -2111963136;
57478: 	// beq 0x82253fd8
57479: 	if (ctx.cr0.eq) goto loc_82253FD8;
57480: 	// add r29,r31,r27
57481: 	ctx.r29.u64 = ctx.r31.u64 + ctx.r27.u64;
57482: loc_82253DC4:
57483: 	// lwz r10,248(r31)
57484: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
57485: 	// rlwinm r11,r11,2,0,29
57486: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
57487: 	// lwzx r3,r11,r10
57488: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
57489: 	// lwz r11,0(r3)
57490: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
57491: 	// lwz r11,124(r11)
57492: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
57493: 	// mtctr r11
57494: 	ctx.ctr.u64 = ctx.r11.u64;
57495: 	// bctrl 
57496: 	ctx.lr = 0x82253DE0;
57497: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57498: 	// lhz r11,6(r31)
57499: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r31.u32 + 6);
57500: 	// lfs f0,-7164(r26)
57501: 	ctx.fpscr.disableFlushMode();
57502: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + -7164);
57503: 	ctx.f0.f64 = double(temp.f32);
57504: 	// lwz r10,80(r1)
57505: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
57506: 	// fmr f30,f1
57507: 	ctx.f30.f64 = ctx.f1.f64;
57508: 	// extsw r11,r11
57509: 	ctx.r11.s64 = ctx.r11.s32;
57510: 	// lwz r9,248(r31)
57511: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
57512: 	// rlwinm r10,r10,2,0,29
57513: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;

=== DIRECT +124 LOAD CANDIDATE in sub_82253D50 harmonyrecomp_recomp.1.cpp:57835 (lines 57813-57857) ===
57813: 	// li r5,1
57814: 	ctx.r5.s64 = 1;
57815: 	// lwz r4,88(r1)
57816: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
57817: 	// mr r3,r31
57818: 	ctx.r3.u64 = ctx.r31.u64;
57819: 	// bl 0x8225a480
57820: 	ctx.lr = 0x82254028;
57821: 	sub_8225A480(ctx, base);
57822: 	// b 0x82254208
57823: 	goto loc_82254208;
57824: loc_8225402C:
57825: 	// lwz r11,88(r1)
57826: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
57827: 	// lwz r10,264(r31)
57828: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
57829: 	// rlwinm r11,r11,2,0,29
57830: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
57831: 	// lwzx r3,r11,r10
57832: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
57833: 	// lwz r11,0(r3)
57834: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
57835: 	// lwz r11,124(r11)
57836: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
57837: 	// mtctr r11
57838: 	ctx.ctr.u64 = ctx.r11.u64;
57839: 	// bctrl 
57840: 	ctx.lr = 0x8225404C;
57841: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57842: 	// lhz r11,6(r31)
57843: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r31.u32 + 6);
57844: 	// lfs f0,-7164(r26)
57845: 	ctx.fpscr.disableFlushMode();
57846: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + -7164);
57847: 	ctx.f0.f64 = double(temp.f32);
57848: 	// lwz r10,88(r1)
57849: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
57850: 	// fmr f30,f1
57851: 	ctx.f30.f64 = ctx.f1.f64;
57852: 	// extsw r11,r11
57853: 	ctx.r11.s64 = ctx.r11.s32;
57854: 	// lwz r9,264(r31)
57855: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
57856: 	// rlwinm r10,r10,2,0,29
57857: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;

=== DIRECT +124 LOAD CANDIDATE in sub_82253D50 harmonyrecomp_recomp.1.cpp:57866 (lines 57844-57888) ===
57844: 	// lfs f0,-7164(r26)
57845: 	ctx.fpscr.disableFlushMode();
57846: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + -7164);
57847: 	ctx.f0.f64 = double(temp.f32);
57848: 	// lwz r10,88(r1)
57849: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
57850: 	// fmr f30,f1
57851: 	ctx.f30.f64 = ctx.f1.f64;
57852: 	// extsw r11,r11
57853: 	ctx.r11.s64 = ctx.r11.s32;
57854: 	// lwz r9,264(r31)
57855: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
57856: 	// rlwinm r10,r10,2,0,29
57857: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
57858: 	// std r11,104(r1)
57859: 	REX_STORE_U64(ctx.r1.u32 + 104, ctx.r11.u64);
57860: 	// lwzx r29,r10,r9
57861: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r9.u32);
57862: 	// mr r3,r29
57863: 	ctx.r3.u64 = ctx.r29.u64;
57864: 	// lwz r27,0(r29)
57865: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
57866: 	// lwz r11,124(r27)
57867: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 124);
57868: 	// mtctr r11
57869: 	ctx.ctr.u64 = ctx.r11.u64;
57870: 	// lfd f13,104(r1)
57871: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 104);
57872: 	// fcfid f13,f13
57873: 	ctx.f13.f64 = double(ctx.f13.s64);
57874: 	// frsp f13,f13
57875: 	ctx.f13.f64 = double(float(ctx.f13.f64));
57876: 	// fmuls f29,f13,f0
57877: 	ctx.f29.f64 = double(float(ctx.f13.f64 * ctx.f0.f64));
57878: 	// bctrl 
57879: 	ctx.lr = 0x82254094;
57880: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
57881: 	// fadds f0,f1,f29
57882: 	ctx.fpscr.disableFlushMode();
57883: 	ctx.f0.f64 = double(float(ctx.f1.f64 + ctx.f29.f64));
57884: 	// lwz r11,120(r27)
57885: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 120);
57886: 	// mr r3,r29
57887: 	ctx.r3.u64 = ctx.r29.u64;
57888: 	// mtctr r11

=== DIRECT +124 LOAD CANDIDATE in sub_822544C0 harmonyrecomp_recomp.1.cpp:58562 (lines 58540-58584) ===
58540: 	ctx.r4.s64 = -1;
58541: 	// cmplwi cr6,r30,0
58542: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
58543: 	// beq cr6,0x82254518
58544: 	if (ctx.cr6.eq) goto loc_82254518;
58545: 	// lwz r11,4(r30)
58546: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
58547: 	// cmplwi cr6,r11,0
58548: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
58549: 	// beq cr6,0x82254518
58550: 	if (ctx.cr6.eq) goto loc_82254518;
58551: 	// lwz r4,0(r11)
58552: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
58553: loc_82254518:
58554: 	// lis r11,0
58555: 	ctx.r11.s64 = 0;
58556: 	// ori r11,r11,62424
58557: 	ctx.r11.u64 = ctx.r11.u64 | 62424;
58558: 	// lwzx r3,r31,r11
58559: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + ctx.r11.u32);
58560: 	// lwz r11,0(r3)
58561: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
58562: 	// lwz r11,124(r11)
58563: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
58564: 	// mtctr r11
58565: 	ctx.ctr.u64 = ctx.r11.u64;
58566: 	// bctrl 
58567: 	ctx.lr = 0x82254534;
58568: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
58569: 	// mr r3,r31
58570: 	ctx.r3.u64 = ctx.r31.u64;
58571: 	// bl 0x82254750
58572: 	ctx.lr = 0x8225453C;
58573: 	sub_82254750(ctx, base);
58574: 	// li r4,2
58575: 	ctx.r4.s64 = 2;
58576: 	// mr r3,r31
58577: 	ctx.r3.u64 = ctx.r31.u64;
58578: 	// bl 0x822555b8
58579: 	ctx.lr = 0x82254548;
58580: 	sub_822555B8(ctx, base);
58581: 	// li r4,2
58582: 	ctx.r4.s64 = 2;
58583: 	// mr r3,r31
58584: 	ctx.r3.u64 = ctx.r31.u64;

=== DIRECT +124 LOAD CANDIDATE in sub_82254F80 harmonyrecomp_recomp.1.cpp:60508 (lines 60486-60530) ===
60486: 	// stfs f0,80(r1)
60487: 	temp.f32 = float(ctx.f0.f64);
60488: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
60489: 	// addi r5,r1,84
60490: 	ctx.r5.s64 = ctx.r1.s64 + 84;
60491: 	// lfs f13,440(r30)
60492: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 440);
60493: 	ctx.f13.f64 = double(temp.f32);
60494: 	// addi r4,r1,80
60495: 	ctx.r4.s64 = ctx.r1.s64 + 80;
60496: 	// stfs f13,84(r1)
60497: 	temp.f32 = float(ctx.f13.f64);
60498: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
60499: 	// lwz r11,0(r3)
60500: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
60501: 	// lwz r11,532(r11)
60502: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 532);
60503: 	// mtctr r11
60504: 	ctx.ctr.u64 = ctx.r11.u64;
60505: 	// bctrl 
60506: 	ctx.lr = 0x82255270;
60507: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
60508: 	// lfs f0,124(r30)
60509: 	ctx.fpscr.disableFlushMode();
60510: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 124);
60511: 	ctx.f0.f64 = double(temp.f32);
60512: 	// lwz r3,0(r31)
60513: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
60514: 	// stfs f0,84(r1)
60515: 	temp.f32 = float(ctx.f0.f64);
60516: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
60517: 	// addi r5,r1,84
60518: 	ctx.r5.s64 = ctx.r1.s64 + 84;
60519: 	// lfs f0,120(r30)
60520: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 120);
60521: 	ctx.f0.f64 = double(temp.f32);
60522: 	// addi r4,r1,80
60523: 	ctx.r4.s64 = ctx.r1.s64 + 80;
60524: 	// stfs f0,80(r1)
60525: 	temp.f32 = float(ctx.f0.f64);
60526: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
60527: 	// lwz r11,0(r3)
60528: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
60529: 	// lwz r11,528(r11)
60530: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 528);

=== DIRECT +124 LOAD CANDIDATE in sub_822555B8 harmonyrecomp_recomp.1.cpp:61683 (lines 61661-61705) ===
61661: 	REX_STORE_U32(ctx.r31.u32 + 220, ctx.r11.u32);
61662: 	// lhz r11,122(r1)
61663: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r1.u32 + 122);
61664: 	// extsh. r10,r11
61665: 	ctx.r10.s64 = ctx.r11.s16;
61666: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
61667: 	// sth r11,206(r31)
61668: 	REX_STORE_U16(ctx.r31.u32 + 206, ctx.r11.u16);
61669: 	// lwz r11,220(r31)
61670: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 220);
61671: 	// ble 0x82255a04
61672: 	if (!ctx.cr0.gt) goto loc_82255A04;
61673: 	// ori r11,r11,1024
61674: 	ctx.r11.u64 = ctx.r11.u64 | 1024;
61675: 	// b 0x82255a08
61676: 	goto loc_82255A08;
61677: loc_82255A04:
61678: 	// rlwinm r11,r11,0,22,20
61679: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFFFFFFFBFF;
61680: loc_82255A08:
61681: 	// stw r11,220(r31)
61682: 	REX_STORE_U32(ctx.r31.u32 + 220, ctx.r11.u32);
61683: 	// lhz r11,124(r1)
61684: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r1.u32 + 124);
61685: 	// extsh. r10,r11
61686: 	ctx.r10.s64 = ctx.r11.s16;
61687: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
61688: 	// sth r11,208(r31)
61689: 	REX_STORE_U16(ctx.r31.u32 + 208, ctx.r11.u16);
61690: 	// lwz r11,220(r31)
61691: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 220);
61692: 	// ble 0x82255a28
61693: 	if (!ctx.cr0.gt) goto loc_82255A28;
61694: 	// ori r11,r11,2048
61695: 	ctx.r11.u64 = ctx.r11.u64 | 2048;
61696: 	// b 0x82255a2c
61697: 	goto loc_82255A2C;
61698: loc_82255A28:
61699: 	// rlwinm r11,r11,0,21,19
61700: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFFFFFFF7FF;
61701: loc_82255A2C:
61702: 	// stw r11,220(r31)
61703: 	REX_STORE_U32(ctx.r31.u32 + 220, ctx.r11.u32);
61704: 	// lhz r11,126(r1)
61705: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r1.u32 + 126);

=== DIRECT +124 LOAD CANDIDATE in sub_82328DF0 harmonyrecomp_recomp.10.cpp:1336 (lines 1314-1358) ===
1314: 	ctx.r4.u64 = ctx.r30.u64;
1315: 	// addi r3,r1,320
1316: 	ctx.r3.s64 = ctx.r1.s64 + 320;
1317: 	// lwzx r9,r30,r26
1318: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + ctx.r26.u32);
1319: 	// stw r9,0(r10)
1320: 	REX_STORE_U32(ctx.r10.u32 + 0, ctx.r9.u32);
1321: 	// lwz r11,4(r11)
1322: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
1323: 	// stw r11,4(r10)
1324: 	REX_STORE_U32(ctx.r10.u32 + 4, ctx.r11.u32);
1325: 	// bl 0x823284e8
1326: 	ctx.lr = 0x82328FD4;
1327: 	sub_823284E8(ctx, base);
1328: 	// addis r25,r31,1
1329: 	ctx.r25.s64 = ctx.r31.s64 + 65536;
1330: 	// lwz r11,0(r3)
1331: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
1332: 	// lis r24,-32226
1333: 	ctx.r24.s64 = -2111963136;
1334: 	// addi r25,r25,-3056
1335: 	ctx.r25.s64 = ctx.r25.s64 + -3056;
1336: 	// lfs f29,124(r1)
1337: 	ctx.fpscr.disableFlushMode();
1338: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
1339: 	ctx.f29.f64 = double(temp.f32);
1340: 	// lis r22,-32110
1341: 	ctx.r22.s64 = -2104360960;
1342: 	// lfs f6,-25548(r24)
1343: 	temp.u32 = REX_LOAD_U32(ctx.r24.u32 + -25548);
1344: 	ctx.f6.f64 = double(temp.f32);
1345: 	// stw r11,0(r25)
1346: 	REX_STORE_U32(ctx.r25.u32 + 0, ctx.r11.u32);
1347: 	// lwz r11,4(r3)
1348: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
1349: 	// stw r11,4(r25)
1350: 	REX_STORE_U32(ctx.r25.u32 + 4, ctx.r11.u32);
1351: loc_82328FFC:
1352: 	// lwz r11,0(r27)
1353: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 0);
1354: 	// lwz r10,172(r23)
1355: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r23.u32 + 172);
1356: 	// addi r9,r11,15593
1357: 	ctx.r9.s64 = ctx.r11.s64 + 15593;
1358: 	// rlwinm r9,r9,2,0,29

=== DIRECT +124 LOAD CANDIDATE in sub_8233A008 harmonyrecomp_recomp.10.cpp:45916 (lines 45894-45938) ===
45894: 	ctx.f11.f64 = double(temp.f32);
45895: 	// stfs f11,144(r1)
45896: 	temp.f32 = float(ctx.f11.f64);
45897: 	REX_STORE_U32(ctx.r1.u32 + 144, temp.u32);
45898: 	// ld r11,144(r1)
45899: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 144);
45900: 	// std r11,976(r1)
45901: 	REX_STORE_U64(ctx.r1.u32 + 976, ctx.r11.u64);
45902: 	// beq cr6,0x8233aa60
45903: 	if (ctx.cr6.eq) goto loc_8233AA60;
45904: 	// fctiwz f0,f0
45905: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
45906: 	// stfd f0,120(r1)
45907: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
45908: 	// fctiwz f0,f13
45909: 	ctx.f0.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
45910: 	// mr r3,r30
45911: 	ctx.r3.u64 = ctx.r30.u64;
45912: 	// stfd f0,136(r1)
45913: 	REX_STORE_U64(ctx.r1.u32 + 136, ctx.f0.u64);
45914: 	// lwz r4,140(r1)
45915: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 140);
45916: 	// lwz r5,124(r1)
45917: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
45918: 	// bl 0x823c3150
45919: 	ctx.lr = 0x8233AA5C;
45920: 	sub_823C3150(ctx, base);
45921: 	// mr r5,r3
45922: 	ctx.r5.u64 = ctx.r3.u64;
45923: loc_8233AA60:
45924: 	// lfs f0,168(r31)
45925: 	ctx.fpscr.disableFlushMode();
45926: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
45927: 	ctx.f0.f64 = double(temp.f32);
45928: 	// lwz r7,4(r31)
45929: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
45930: 	// fctidz f0,f0
45931: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
45932: 	// stfd f0,120(r1)
45933: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
45934: 	// lfs f1,520(r31)
45935: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
45936: 	ctx.f1.f64 = double(temp.f32);
45937: 	// lwz r8,124(r1)
45938: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);

=== DIRECT +124 LOAD CANDIDATE in sub_8233A008 harmonyrecomp_recomp.10.cpp:45937 (lines 45915-45959) ===
45915: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 140);
45916: 	// lwz r5,124(r1)
45917: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
45918: 	// bl 0x823c3150
45919: 	ctx.lr = 0x8233AA5C;
45920: 	sub_823C3150(ctx, base);
45921: 	// mr r5,r3
45922: 	ctx.r5.u64 = ctx.r3.u64;
45923: loc_8233AA60:
45924: 	// lfs f0,168(r31)
45925: 	ctx.fpscr.disableFlushMode();
45926: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
45927: 	ctx.f0.f64 = double(temp.f32);
45928: 	// lwz r7,4(r31)
45929: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
45930: 	// fctidz f0,f0
45931: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
45932: 	// stfd f0,120(r1)
45933: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
45934: 	// lfs f1,520(r31)
45935: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
45936: 	ctx.f1.f64 = double(temp.f32);
45937: 	// lwz r8,124(r1)
45938: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
45939: 	// mr r11,r19
45940: 	ctx.r11.u64 = ctx.r19.u64;
45941: 	// cmplwi cr6,r30,0
45942: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
45943: 	// beq cr6,0x8233aaa4
45944: 	if (ctx.cr6.eq) goto loc_8233AAA4;
45945: 	// lis r4,16384
45946: 	ctx.r4.s64 = 1073741824;
45947: 	// stw r26,84(r1)
45948: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r26.u32);
45949: 	// mr r10,r22
45950: 	ctx.r10.u64 = ctx.r22.u64;
45951: 	// mr r6,r7
45952: 	ctx.r6.u64 = ctx.r7.u64;
45953: 	// ori r4,r4,16
45954: 	ctx.r4.u64 = ctx.r4.u64 | 16;
45955: 	// addi r3,r1,960
45956: 	ctx.r3.s64 = ctx.r1.s64 + 960;
45957: 	// bl 0x823c4c40
45958: 	ctx.lr = 0x8233AAA0;
45959: 	sub_823C4C40(ctx, base);

=== DIRECT +124 LOAD CANDIDATE in sub_8233A008 harmonyrecomp_recomp.10.cpp:46291 (lines 46269-46313) ===
46269: 	temp.f32 = float(ctx.f12.f64);
46270: 	REX_STORE_U32(ctx.r1.u32 + 172, temp.u32);
46271: 	// ld r10,152(r1)
46272: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 152);
46273: 	// ld r11,168(r1)
46274: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 168);
46275: 	// std r11,1016(r1)
46276: 	REX_STORE_U64(ctx.r1.u32 + 1016, ctx.r11.u64);
46277: 	// std r10,1024(r1)
46278: 	REX_STORE_U64(ctx.r1.u32 + 1024, ctx.r10.u64);
46279: 	// beq cr6,0x8233acc4
46280: 	if (ctx.cr6.eq) goto loc_8233ACC4;
46281: 	// fctiwz f13,f13
46282: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
46283: 	// stfd f13,136(r1)
46284: 	REX_STORE_U64(ctx.r1.u32 + 136, ctx.f13.u64);
46285: 	// mr r3,r29
46286: 	ctx.r3.u64 = ctx.r29.u64;
46287: 	// fctiwz f0,f0
46288: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
46289: 	// stfd f0,120(r1)
46290: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
46291: 	// lwz r5,124(r1)
46292: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
46293: 	// lwz r4,140(r1)
46294: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 140);
46295: 	// bl 0x823c3150
46296: 	ctx.lr = 0x8233ACC0;
46297: 	sub_823C3150(ctx, base);
46298: 	// mr r5,r3
46299: 	ctx.r5.u64 = ctx.r3.u64;
46300: loc_8233ACC4:
46301: 	// lfs f0,168(r31)
46302: 	ctx.fpscr.disableFlushMode();
46303: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
46304: 	ctx.f0.f64 = double(temp.f32);
46305: 	// lwz r7,4(r31)
46306: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
46307: 	// fctidz f0,f0
46308: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
46309: 	// stfd f0,120(r1)
46310: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
46311: 	// lfs f1,520(r31)
46312: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
46313: 	ctx.f1.f64 = double(temp.f32);

=== DIRECT +124 LOAD CANDIDATE in sub_8233A008 harmonyrecomp_recomp.10.cpp:46318 (lines 46296-46340) ===
46296: 	ctx.lr = 0x8233ACC0;
46297: 	sub_823C3150(ctx, base);
46298: 	// mr r5,r3
46299: 	ctx.r5.u64 = ctx.r3.u64;
46300: loc_8233ACC4:
46301: 	// lfs f0,168(r31)
46302: 	ctx.fpscr.disableFlushMode();
46303: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
46304: 	ctx.f0.f64 = double(temp.f32);
46305: 	// lwz r7,4(r31)
46306: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
46307: 	// fctidz f0,f0
46308: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
46309: 	// stfd f0,120(r1)
46310: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
46311: 	// lfs f1,520(r31)
46312: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
46313: 	ctx.f1.f64 = double(temp.f32);
46314: 	// mr r11,r19
46315: 	ctx.r11.u64 = ctx.r19.u64;
46316: 	// cmplwi cr6,r29,0
46317: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
46318: 	// lwz r8,124(r1)
46319: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
46320: 	// beq cr6,0x8233ad08
46321: 	if (ctx.cr6.eq) goto loc_8233AD08;
46322: 	// stw r26,84(r1)
46323: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r26.u32);
46324: 	// lis r4,16384
46325: 	ctx.r4.s64 = 1073741824;
46326: 	// mr r10,r22
46327: 	ctx.r10.u64 = ctx.r22.u64;
46328: 	// mr r6,r7
46329: 	ctx.r6.u64 = ctx.r7.u64;
46330: 	// ori r4,r4,8
46331: 	ctx.r4.u64 = ctx.r4.u64 | 8;
46332: 	// addi r3,r1,1008
46333: 	ctx.r3.s64 = ctx.r1.s64 + 1008;
46334: 	// bl 0x823c4c40
46335: 	ctx.lr = 0x8233AD04;
46336: 	sub_823C4C40(ctx, base);
46337: 	// mr r11,r3
46338: 	ctx.r11.u64 = ctx.r3.u64;
46339: loc_8233AD08:
46340: 	// stw r11,452(r31)

=== DIRECT +124 LOAD CANDIDATE in sub_8233A008 harmonyrecomp_recomp.10.cpp:46653 (lines 46631-46675) ===
46631: 	ctx.f12.f64 = double(temp.f32);
46632: 	// stfs f12,176(r1)
46633: 	temp.f32 = float(ctx.f12.f64);
46634: 	REX_STORE_U32(ctx.r1.u32 + 176, temp.u32);
46635: 	// ld r10,184(r1)
46636: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 184);
46637: 	// ld r11,176(r1)
46638: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 176);
46639: 	// std r11,1064(r1)
46640: 	REX_STORE_U64(ctx.r1.u32 + 1064, ctx.r11.u64);
46641: 	// std r10,1072(r1)
46642: 	REX_STORE_U64(ctx.r1.u32 + 1072, ctx.r10.u64);
46643: 	// beq cr6,0x8233af38
46644: 	if (ctx.cr6.eq) goto loc_8233AF38;
46645: 	// fctiwz f0,f0
46646: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
46647: 	// stfd f0,120(r1)
46648: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
46649: 	// fctiwz f0,f13
46650: 	ctx.f0.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
46651: 	// stfd f0,136(r1)
46652: 	REX_STORE_U64(ctx.r1.u32 + 136, ctx.f0.u64);
46653: 	// lwz r5,124(r1)
46654: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
46655: 	// lwz r4,140(r1)
46656: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 140);
46657: 	// bl 0x823c3150
46658: 	ctx.lr = 0x8233AF00;
46659: 	sub_823C3150(ctx, base);
46660: 	// lfs f0,168(r31)
46661: 	ctx.fpscr.disableFlushMode();
46662: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
46663: 	ctx.f0.f64 = double(temp.f32);
46664: 	// stw r26,84(r1)
46665: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r26.u32);
46666: 	// fctidz f0,f0
46667: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
46668: 	// stfd f0,120(r1)
46669: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
46670: 	// lwz r8,124(r1)
46671: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
46672: 	// lis r4,16384
46673: 	ctx.r4.s64 = 1073741824;
46674: 	// lwz r6,4(r31)
46675: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);

=== DIRECT +124 LOAD CANDIDATE in sub_8233A008 harmonyrecomp_recomp.10.cpp:46670 (lines 46648-46692) ===
46648: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
46649: 	// fctiwz f0,f13
46650: 	ctx.f0.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
46651: 	// stfd f0,136(r1)
46652: 	REX_STORE_U64(ctx.r1.u32 + 136, ctx.f0.u64);
46653: 	// lwz r5,124(r1)
46654: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
46655: 	// lwz r4,140(r1)
46656: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 140);
46657: 	// bl 0x823c3150
46658: 	ctx.lr = 0x8233AF00;
46659: 	sub_823C3150(ctx, base);
46660: 	// lfs f0,168(r31)
46661: 	ctx.fpscr.disableFlushMode();
46662: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
46663: 	ctx.f0.f64 = double(temp.f32);
46664: 	// stw r26,84(r1)
46665: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r26.u32);
46666: 	// fctidz f0,f0
46667: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
46668: 	// stfd f0,120(r1)
46669: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
46670: 	// lwz r8,124(r1)
46671: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
46672: 	// lis r4,16384
46673: 	ctx.r4.s64 = 1073741824;
46674: 	// lwz r6,4(r31)
46675: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
46676: 	// mr r5,r3
46677: 	ctx.r5.u64 = ctx.r3.u64;
46678: 	// mr r10,r22
46679: 	ctx.r10.u64 = ctx.r22.u64;
46680: 	// lfs f1,520(r31)
46681: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
46682: 	ctx.f1.f64 = double(temp.f32);
46683: 	// mr r7,r6
46684: 	ctx.r7.u64 = ctx.r6.u64;
46685: 	// ori r4,r4,1
46686: 	ctx.r4.u64 = ctx.r4.u64 | 1;
46687: 	// addi r3,r1,1056
46688: 	ctx.r3.s64 = ctx.r1.s64 + 1056;
46689: 	// bl 0x823c4c40
46690: 	ctx.lr = 0x8233AF38;
46691: 	sub_823C4C40(ctx, base);
46692: loc_8233AF38:

=== DIRECT +124 LOAD CANDIDATE in sub_8233C2C8 harmonyrecomp_recomp.10.cpp:50454 (lines 50432-50476) ===
50432: 	// lwz r11,80(r1)
50433: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
50434: 	// lfs f0,80(r11)
50435: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 80);
50436: 	ctx.f0.f64 = double(temp.f32);
50437: 	// fadds f0,f0,f12
50438: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f12.f64));
50439: 	// stfs f0,80(r11)
50440: 	temp.f32 = float(ctx.f0.f64);
50441: 	REX_STORE_U32(ctx.r11.u32 + 80, temp.u32);
50442: 	// lwz r11,80(r1)
50443: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
50444: 	// lfs f0,120(r11)
50445: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 120);
50446: 	ctx.f0.f64 = double(temp.f32);
50447: 	// fsubs f0,f0,f12
50448: 	ctx.f0.f64 = double(float(ctx.f0.f64 - ctx.f12.f64));
50449: 	// stfs f0,120(r11)
50450: 	temp.f32 = float(ctx.f0.f64);
50451: 	REX_STORE_U32(ctx.r11.u32 + 120, temp.u32);
50452: 	// lwz r11,80(r1)
50453: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
50454: 	// lfs f0,124(r11)
50455: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
50456: 	ctx.f0.f64 = double(temp.f32);
50457: 	// lfs f13,4(r11)
50458: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 4);
50459: 	ctx.f13.f64 = double(temp.f32);
50460: 	// fcmpu cr6,f13,f0
50461: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);
50462: 	// bge cr6,0x8233c6cc
50463: 	if (!ctx.cr6.lt) goto loc_8233C6CC;
50464: 	// stfs f0,4(r11)
50465: 	temp.f32 = float(ctx.f0.f64);
50466: 	REX_STORE_U32(ctx.r11.u32 + 4, temp.u32);
50467: 	// lwz r11,80(r1)
50468: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
50469: 	// lfs f0,84(r11)
50470: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 84);
50471: 	ctx.f0.f64 = double(temp.f32);
50472: 	// stfs f0,44(r11)
50473: 	temp.f32 = float(ctx.f0.f64);
50474: 	REX_STORE_U32(ctx.r11.u32 + 44, temp.u32);
50475: 	// b 0x8233c6cc
50476: 	goto loc_8233C6CC;

=== DIRECT +124 LOAD CANDIDATE in sub_8233C768 harmonyrecomp_recomp.10.cpp:50700 (lines 50678-50722) ===
50678: 	ctx.ctr.u64 = ctx.r11.u64;
50679: 	// bctrl 
50680: 	ctx.lr = 0x8233C824;
50681: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
50682: 	// clrlwi. r11,r3,24
50683: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
50684: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
50685: 	// beq 0x8233ca50
50686: 	if (ctx.cr0.eq) goto loc_8233CA50;
50687: 	// lwz r11,0(r31)
50688: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
50689: 	// mr r4,r31
50690: 	ctx.r4.u64 = ctx.r31.u64;
50691: 	// addi r3,r1,120
50692: 	ctx.r3.s64 = ctx.r1.s64 + 120;
50693: 	// lwz r11,72(r11)
50694: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 72);
50695: 	// mtctr r11
50696: 	ctx.ctr.u64 = ctx.r11.u64;
50697: 	// bctrl 
50698: 	ctx.lr = 0x8233C844;
50699: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
50700: 	// lfs f0,124(r1)
50701: 	ctx.fpscr.disableFlushMode();
50702: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
50703: 	ctx.f0.f64 = double(temp.f32);
50704: 	// addi r11,r1,208
50705: 	ctx.r11.s64 = ctx.r1.s64 + 208;
50706: 	// stfs f0,220(r1)
50707: 	temp.f32 = float(ctx.f0.f64);
50708: 	REX_STORE_U32(ctx.r1.u32 + 220, temp.u32);
50709: 	// li r7,1
50710: 	ctx.r7.s64 = 1;
50711: 	// stfs f0,216(r1)
50712: 	temp.f32 = float(ctx.f0.f64);
50713: 	REX_STORE_U32(ctx.r1.u32 + 216, temp.u32);
50714: 	// addi r10,r1,176
50715: 	ctx.r10.s64 = ctx.r1.s64 + 176;
50716: 	// stfs f0,212(r1)
50717: 	temp.f32 = float(ctx.f0.f64);
50718: 	REX_STORE_U32(ctx.r1.u32 + 212, temp.u32);
50719: 	// stw r7,292(r1)
50720: 	REX_STORE_U32(ctx.r1.u32 + 292, ctx.r7.u32);
50721: 	// stfs f0,208(r1)
50722: 	temp.f32 = float(ctx.f0.f64);

=== DIRECT +124 LOAD CANDIDATE in sub_82343068 harmonyrecomp_recomp.11.cpp:2159 (lines 2137-2181) ===
2137: 	ctx.r12.u64 = ctx.lr;
2138: 	// bl 0x827566b0
2139: 	ctx.lr = 0x82343070;
2140: 	__savegprlr_26(ctx, base);
2141: 	// stfd f31,-64(r1)
2142: 	ctx.fpscr.disableFlushMode();
2143: 	REX_STORE_U64(ctx.r1.u32 + -64, ctx.f31.u64);
2144: 	// stwu r1,-160(r1)
2145: 	ea = -160 + ctx.r1.u32;
2146: 	REX_STORE_U32(ea, ctx.r1.u32);
2147: 	ctx.r1.u32 = ea;
2148: 	// li r4,0
2149: 	ctx.r4.s64 = 0;
2150: 	// mr r31,r3
2151: 	ctx.r31.u64 = ctx.r3.u64;
2152: 	// bl 0x82243b08
2153: 	ctx.lr = 0x82343084;
2154: 	sub_82243B08(ctx, base);
2155: 	// lis r8,-32240
2156: 	ctx.r8.s64 = -2112880640;
2157: 	// addis r11,r31,1
2158: 	ctx.r11.s64 = ctx.r31.s64 + 65536;
2159: 	// lwz r7,124(r31)
2160: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
2161: 	// addi r10,r1,80
2162: 	ctx.r10.s64 = ctx.r1.s64 + 80;
2163: 	// addi r11,r11,10216
2164: 	ctx.r11.s64 = ctx.r11.s64 + 10216;
2165: 	// addi r9,r1,80
2166: 	ctx.r9.s64 = ctx.r1.s64 + 80;
2167: 	// lfs f0,12484(r8)
2168: 	ctx.fpscr.disableFlushMode();
2169: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 12484);
2170: 	ctx.f0.f64 = double(temp.f32);
2171: 	// stw r7,4(r11)
2172: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r7.u32);
2173: 	// lwz r8,120(r31)
2174: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r31.u32 + 120);
2175: 	// stw r8,0(r11)
2176: 	REX_STORE_U32(ctx.r11.u32 + 0, ctx.r8.u32);
2177: 	// lfs f13,0(r11)
2178: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 0);
2179: 	ctx.f13.f64 = double(temp.f32);
2180: 	// stfs f13,92(r1)
2181: 	temp.f32 = float(ctx.f13.f64);

=== DIRECT +124 LOAD CANDIDATE in sub_82347AA8 harmonyrecomp_recomp.11.cpp:13759 (lines 13737-13781) ===
13737: 	REX_STORE_U32(ea, ctx.r1.u32);
13738: 	ctx.r1.u32 = ea;
13739: 	// ld r11,88(r3)
13740: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r3.u32 + 88);
13741: 	// addi r10,r1,128
13742: 	ctx.r10.s64 = ctx.r1.s64 + 128;
13743: 	// addi r8,r1,128
13744: 	ctx.r8.s64 = ctx.r1.s64 + 128;
13745: 	// mr r9,r11
13746: 	ctx.r9.u64 = ctx.r11.u64;
13747: 	// lis r7,-32224
13748: 	ctx.r7.s64 = -2111832064;
13749: 	// addi r6,r1,144
13750: 	ctx.r6.s64 = ctx.r1.s64 + 144;
13751: 	// std r11,120(r1)
13752: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.r11.u64);
13753: 	// lfs f0,120(r1)
13754: 	ctx.fpscr.disableFlushMode();
13755: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 120);
13756: 	ctx.f0.f64 = double(temp.f32);
13757: 	// std r11,120(r1)
13758: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.r11.u64);
13759: 	// lfs f13,124(r1)
13760: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
13761: 	ctx.f13.f64 = double(temp.f32);
13762: 	// stfs f13,140(r1)
13763: 	temp.f32 = float(ctx.f13.f64);
13764: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
13765: 	// addi r9,r1,144
13766: 	ctx.r9.s64 = ctx.r1.s64 + 144;
13767: 	// stfs f13,136(r1)
13768: 	temp.f32 = float(ctx.f13.f64);
13769: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
13770: 	// addi r7,r7,-26752
13771: 	ctx.r7.s64 = ctx.r7.s64 + -26752;
13772: 	// stfs f13,132(r1)
13773: 	temp.f32 = float(ctx.f13.f64);
13774: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
13775: 	// lis r11,0
13776: 	ctx.r11.s64 = 0;
13777: 	// stfs f13,128(r1)
13778: 	temp.f32 = float(ctx.f13.f64);
13779: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
13780: 	// mr r28,r3
13781: 	ctx.r28.u64 = ctx.r3.u64;

=== DIRECT +124 LOAD CANDIDATE in sub_8235A178 harmonyrecomp_recomp.11.cpp:60745 (lines 60723-60767) ===
60723: 	// mtctr r11
60724: 	ctx.ctr.u64 = ctx.r11.u64;
60725: 	// bctrl 
60726: 	ctx.lr = 0x8235A310;
60727: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
60728: 	// li r29,0
60729: 	ctx.r29.s64 = 0;
60730: 	// li r30,9
60731: 	ctx.r30.s64 = 9;
60732: loc_8235A318:
60733: 	// lwz r11,264(r31)
60734: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
60735: 	// lwz r10,248(r31)
60736: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
60737: 	// lwz r3,0(r11)
60738: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
60739: 	// lwzx r25,r29,r10
60740: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r29.u32 + ctx.r10.u32);
60741: 	// lwz r11,0(r3)
60742: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
60743: 	// lwz r27,0(r25)
60744: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
60745: 	// lwz r11,124(r11)
60746: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
60747: 	// mtctr r11
60748: 	ctx.ctr.u64 = ctx.r11.u64;
60749: 	// bctrl 
60750: 	ctx.lr = 0x8235A33C;
60751: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
60752: 	// extsw r11,r30
60753: 	ctx.r11.s64 = ctx.r30.s32;
60754: 	// lfs f0,23812(r26)
60755: 	ctx.fpscr.disableFlushMode();
60756: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 23812);
60757: 	ctx.f0.f64 = double(temp.f32);
60758: 	// lwz r10,120(r27)
60759: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 120);
60760: 	// mr r3,r25
60761: 	ctx.r3.u64 = ctx.r25.u64;
60762: 	// std r11,80(r1)
60763: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
60764: 	// lfd f13,80(r1)
60765: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
60766: 	// fcfid f13,f13
60767: 	ctx.f13.f64 = double(ctx.f13.s64);

=== DIRECT +124 LOAD CANDIDATE in sub_8235AC58 harmonyrecomp_recomp.11.cpp:62895 (lines 62873-62917) ===
62873: 	ctx.f10.f64 = double(float(ctx.f30.f64 - ctx.f0.f64));
62874: 	// stb r27,89(r1)
62875: 	REX_STORE_U8(ctx.r1.u32 + 89, ctx.r27.u8);
62876: 	// stb r28,90(r1)
62877: 	REX_STORE_U8(ctx.r1.u32 + 90, ctx.r28.u8);
62878: 	// stb r29,92(r1)
62879: 	REX_STORE_U8(ctx.r1.u32 + 92, ctx.r29.u8);
62880: 	// lfs f9,0(r11)
62881: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 0);
62882: 	ctx.f9.f64 = double(temp.f32);
62883: 	// stb r27,93(r1)
62884: 	REX_STORE_U8(ctx.r1.u32 + 93, ctx.r27.u8);
62885: 	// lfs f8,120(r11)
62886: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 120);
62887: 	ctx.f8.f64 = double(temp.f32);
62888: 	// stb r28,94(r1)
62889: 	REX_STORE_U8(ctx.r1.u32 + 94, ctx.r28.u8);
62890: 	// fadds f8,f8,f9
62891: 	ctx.f8.f64 = double(float(ctx.f8.f64 + ctx.f9.f64));
62892: 	// lfs f6,4(r11)
62893: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 4);
62894: 	ctx.f6.f64 = double(temp.f32);
62895: 	// lfs f7,124(r11)
62896: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
62897: 	ctx.f7.f64 = double(temp.f32);
62898: 	// stb r29,84(r1)
62899: 	REX_STORE_U8(ctx.r1.u32 + 84, ctx.r29.u8);
62900: 	// fadds f7,f7,f6
62901: 	ctx.f7.f64 = double(float(ctx.f7.f64 + ctx.f6.f64));
62902: 	// stb r27,85(r1)
62903: 	REX_STORE_U8(ctx.r1.u32 + 85, ctx.r27.u8);
62904: 	// stb r28,86(r1)
62905: 	REX_STORE_U8(ctx.r1.u32 + 86, ctx.r28.u8);
62906: 	// fmuls f6,f11,f29
62907: 	ctx.f6.f64 = double(float(ctx.f11.f64 * ctx.f29.f64));
62908: 	// stb r29,96(r1)
62909: 	REX_STORE_U8(ctx.r1.u32 + 96, ctx.r29.u8);
62910: 	// fmuls f5,f11,f29
62911: 	ctx.f5.f64 = double(float(ctx.f11.f64 * ctx.f29.f64));
62912: 	// stb r27,97(r1)
62913: 	REX_STORE_U8(ctx.r1.u32 + 97, ctx.r27.u8);
62914: 	// fmuls f4,f10,f29
62915: 	ctx.f4.f64 = double(float(ctx.f10.f64 * ctx.f29.f64));
62916: 	// stb r28,98(r1)
62917: 	REX_STORE_U8(ctx.r1.u32 + 98, ctx.r28.u8);

=== DIRECT +124 LOAD CANDIDATE in sub_8235AC58 harmonyrecomp_recomp.11.cpp:62993 (lines 62971-63015) ===
62971: 	// lwz r10,88(r1)
62972: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
62973: 	// lfs f9,4(r11)
62974: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 4);
62975: 	ctx.f9.f64 = double(temp.f32);
62976: 	// fmadds f9,f11,f9,f12
62977: 	ctx.f9.f64 = double(float(std::fma(ctx.f11.f64, ctx.f9.f64, ctx.f12.f64)));
62978: 	// stfs f9,4(r11)
62979: 	temp.f32 = float(ctx.f9.f64);
62980: 	REX_STORE_U32(ctx.r11.u32 + 4, temp.u32);
62981: 	// lwz r11,80(r1)
62982: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
62983: 	// lfs f9,120(r11)
62984: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 120);
62985: 	ctx.f9.f64 = double(temp.f32);
62986: 	// fmadds f9,f9,f11,f8
62987: 	ctx.f9.f64 = double(float(std::fma(ctx.f9.f64, ctx.f11.f64, ctx.f8.f64)));
62988: 	// stfs f9,120(r11)
62989: 	temp.f32 = float(ctx.f9.f64);
62990: 	REX_STORE_U32(ctx.r11.u32 + 120, temp.u32);
62991: 	// lwz r11,80(r1)
62992: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
62993: 	// lfs f9,124(r11)
62994: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
62995: 	ctx.f9.f64 = double(temp.f32);
62996: 	// fmadds f12,f9,f11,f12
62997: 	ctx.f12.f64 = double(float(std::fma(ctx.f9.f64, ctx.f11.f64, ctx.f12.f64)));
62998: 	// stfs f12,124(r11)
62999: 	temp.f32 = float(ctx.f12.f64);
63000: 	REX_STORE_U32(ctx.r11.u32 + 124, temp.u32);
63001: 	// lwz r11,80(r1)
63002: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63003: 	// stw r10,28(r11)
63004: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r10.u32);
63005: 	// lwz r11,80(r1)
63006: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63007: 	// stw r9,148(r11)
63008: 	REX_STORE_U32(ctx.r11.u32 + 148, ctx.r9.u32);
63009: 	// lwz r11,80(r1)
63010: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63011: 	// lfs f12,44(r11)
63012: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 44);
63013: 	ctx.f12.f64 = double(temp.f32);
63014: 	// lfs f8,84(r11)
63015: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 84);

=== DIRECT +124 LOAD CANDIDATE in sub_8235AC58 harmonyrecomp_recomp.11.cpp:63143 (lines 63121-63165) ===
63121: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 0);
63122: 	ctx.f13.f64 = double(temp.f32);
63123: 	// addi r6,r1,80
63124: 	ctx.r6.s64 = ctx.r1.s64 + 80;
63125: 	// lfs f12,-808(r30)
63126: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + -808);
63127: 	ctx.f12.f64 = double(temp.f32);
63128: 	// li r5,1
63129: 	ctx.r5.s64 = 1;
63130: 	// lfs f11,0(r30)
63131: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 0);
63132: 	ctx.f11.f64 = double(temp.f32);
63133: 	// li r4,1
63134: 	ctx.r4.s64 = 1;
63135: 	// fsubs f0,f10,f0
63136: 	ctx.f0.f64 = double(float(ctx.f10.f64 - ctx.f0.f64));
63137: 	// fmuls f13,f0,f13
63138: 	ctx.f13.f64 = double(float(ctx.f0.f64 * ctx.f13.f64));
63139: 	// fctidz f13,f13
63140: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f13.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f13.f64));
63141: 	// stfd f13,120(r1)
63142: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f13.u64);
63143: 	// lwz r11,124(r1)
63144: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
63145: 	// subfic r11,r11,1
63146: 	ctx.xer.ca = ctx.r11.u32 <= 1;
63147: 	ctx.r11.u64 = static_cast<uint64_t>(1) - ctx.r11.u64;
63148: 	// addi r9,r11,-1
63149: 	ctx.r9.s64 = ctx.r11.s64 + -1;
63150: 	// subfic r25,r11,9
63151: 	ctx.xer.ca = ctx.r11.u32 <= 9;
63152: 	ctx.r25.u64 = static_cast<uint64_t>(9) - ctx.r11.u64;
63153: 	// extsw r11,r9
63154: 	ctx.r11.s64 = ctx.r9.s32;
63155: 	// rlwinm r9,r25,2,0,29
63156: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r25.u32 | (ctx.r25.u64 << 32), 2) & 0xFFFFFFFC;
63157: 	// std r11,120(r1)
63158: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.r11.u64);
63159: 	// lfd f13,120(r1)
63160: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 120);
63161: 	// fcfid f13,f13
63162: 	ctx.f13.f64 = double(ctx.f13.s64);
63163: 	// frsp f13,f13
63164: 	ctx.f13.f64 = double(float(ctx.f13.f64));
63165: 	// lwzx r3,r9,r10

=== DIRECT +124 LOAD CANDIDATE in sub_8235AC58 harmonyrecomp_recomp.11.cpp:63390 (lines 63368-63412) ===
63368: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63369: 	// stw r9,28(r11)
63370: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r9.u32);
63371: 	// lwz r11,80(r1)
63372: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63373: 	// stw r10,68(r11)
63374: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r10.u32);
63375: 	// lwz r11,80(r1)
63376: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63377: 	// lfs f11,80(r11)
63378: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 80);
63379: 	ctx.f11.f64 = double(temp.f32);
63380: 	// lfs f9,120(r11)
63381: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 120);
63382: 	ctx.f9.f64 = double(temp.f32);
63383: 	// fadds f9,f9,f11
63384: 	ctx.f9.f64 = double(float(ctx.f9.f64 + ctx.f11.f64));
63385: 	// fmuls f9,f9,f13
63386: 	ctx.f9.f64 = double(float(ctx.f9.f64 * ctx.f13.f64));
63387: 	// lfs f12,84(r11)
63388: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 84);
63389: 	ctx.f12.f64 = double(temp.f32);
63390: 	// lfs f8,124(r11)
63391: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
63392: 	ctx.f8.f64 = double(temp.f32);
63393: 	// fadds f12,f8,f12
63394: 	ctx.f12.f64 = double(float(ctx.f8.f64 + ctx.f12.f64));
63395: 	// fmuls f9,f9,f0
63396: 	ctx.f9.f64 = double(float(ctx.f9.f64 * ctx.f0.f64));
63397: 	// fmuls f13,f12,f13
63398: 	ctx.f13.f64 = double(float(ctx.f12.f64 * ctx.f13.f64));
63399: 	// fmadds f12,f10,f11,f9
63400: 	ctx.f12.f64 = double(float(std::fma(ctx.f10.f64, ctx.f11.f64, ctx.f9.f64)));
63401: 	// stfs f12,80(r11)
63402: 	temp.f32 = float(ctx.f12.f64);
63403: 	REX_STORE_U32(ctx.r11.u32 + 80, temp.u32);
63404: 	// fmuls f0,f13,f0
63405: 	ctx.f0.f64 = double(float(ctx.f13.f64 * ctx.f0.f64));
63406: 	// lwz r11,80(r1)
63407: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63408: 	// lfs f13,84(r11)
63409: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 84);
63410: 	ctx.f13.f64 = double(temp.f32);
63411: 	// stb r8,87(r1)
63412: 	REX_STORE_U8(ctx.r1.u32 + 87, ctx.r8.u8);

=== DIRECT +124 LOAD CANDIDATE in sub_8235AC58 harmonyrecomp_recomp.11.cpp:63432 (lines 63410-63454) ===
63410: 	ctx.f13.f64 = double(temp.f32);
63411: 	// stb r8,87(r1)
63412: 	REX_STORE_U8(ctx.r1.u32 + 87, ctx.r8.u8);
63413: 	// fmadds f13,f13,f10,f0
63414: 	ctx.f13.f64 = double(float(std::fma(ctx.f13.f64, ctx.f10.f64, ctx.f0.f64)));
63415: 	// stfs f13,84(r11)
63416: 	temp.f32 = float(ctx.f13.f64);
63417: 	REX_STORE_U32(ctx.r11.u32 + 84, temp.u32);
63418: 	// lwz r11,80(r1)
63419: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63420: 	// lwz r10,84(r1)
63421: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
63422: 	// lfs f13,120(r11)
63423: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 120);
63424: 	ctx.f13.f64 = double(temp.f32);
63425: 	// fmadds f13,f13,f10,f9
63426: 	ctx.f13.f64 = double(float(std::fma(ctx.f13.f64, ctx.f10.f64, ctx.f9.f64)));
63427: 	// stfs f13,120(r11)
63428: 	temp.f32 = float(ctx.f13.f64);
63429: 	REX_STORE_U32(ctx.r11.u32 + 120, temp.u32);
63430: 	// lwz r11,80(r1)
63431: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63432: 	// lfs f13,124(r11)
63433: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
63434: 	ctx.f13.f64 = double(temp.f32);
63435: 	// fmadds f0,f13,f10,f0
63436: 	ctx.f0.f64 = double(float(std::fma(ctx.f13.f64, ctx.f10.f64, ctx.f0.f64)));
63437: 	// stfs f0,124(r11)
63438: 	temp.f32 = float(ctx.f0.f64);
63439: 	REX_STORE_U32(ctx.r11.u32 + 124, temp.u32);
63440: 	// lwz r11,80(r1)
63441: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63442: 	// stw r7,108(r11)
63443: 	REX_STORE_U32(ctx.r11.u32 + 108, ctx.r7.u32);
63444: 	// lwz r11,80(r1)
63445: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63446: 	// stw r10,148(r11)
63447: 	REX_STORE_U32(ctx.r11.u32 + 148, ctx.r10.u32);
63448: 	// ble cr6,0x8235b684
63449: 	if (!ctx.cr6.gt) goto loc_8235B684;
63450: 	// li r29,0
63451: 	ctx.r29.s64 = 0;
63452: loc_8235B4BC:
63453: 	// lwz r11,248(r31)
63454: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);

=== DIRECT +124 LOAD CANDIDATE in sub_8235AC58 harmonyrecomp_recomp.11.cpp:63582 (lines 63560-63604) ===
63560: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
63561: 	// fsubs f11,f30,f13
63562: 	ctx.fpscr.disableFlushMode();
63563: 	ctx.f11.f64 = double(float(ctx.f30.f64 - ctx.f13.f64));
63564: 	// fsubs f10,f30,f0
63565: 	ctx.f10.f64 = double(float(ctx.f30.f64 - ctx.f0.f64));
63566: 	// stb r29,92(r1)
63567: 	REX_STORE_U8(ctx.r1.u32 + 92, ctx.r29.u8);
63568: 	// stb r27,93(r1)
63569: 	REX_STORE_U8(ctx.r1.u32 + 93, ctx.r27.u8);
63570: 	// lfs f12,-712(r30)
63571: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + -712);
63572: 	ctx.f12.f64 = double(temp.f32);
63573: 	// stb r28,94(r1)
63574: 	REX_STORE_U8(ctx.r1.u32 + 94, ctx.r28.u8);
63575: 	// stb r29,88(r1)
63576: 	REX_STORE_U8(ctx.r1.u32 + 88, ctx.r29.u8);
63577: 	// lfs f9,4(r11)
63578: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 4);
63579: 	ctx.f9.f64 = double(temp.f32);
63580: 	// stb r27,89(r1)
63581: 	REX_STORE_U8(ctx.r1.u32 + 89, ctx.r27.u8);
63582: 	// lfs f8,124(r11)
63583: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
63584: 	ctx.f8.f64 = double(temp.f32);
63585: 	// stb r28,90(r1)
63586: 	REX_STORE_U8(ctx.r1.u32 + 90, ctx.r28.u8);
63587: 	// fsubs f8,f8,f9
63588: 	ctx.f8.f64 = double(float(ctx.f8.f64 - ctx.f9.f64));
63589: 	// stb r29,96(r1)
63590: 	REX_STORE_U8(ctx.r1.u32 + 96, ctx.r29.u8);
63591: 	// stb r27,97(r1)
63592: 	REX_STORE_U8(ctx.r1.u32 + 97, ctx.r27.u8);
63593: 	// stb r29,84(r1)
63594: 	REX_STORE_U8(ctx.r1.u32 + 84, ctx.r29.u8);
63595: 	// fmuls f7,f11,f29
63596: 	ctx.f7.f64 = double(float(ctx.f11.f64 * ctx.f29.f64));
63597: 	// stb r27,85(r1)
63598: 	REX_STORE_U8(ctx.r1.u32 + 85, ctx.r27.u8);
63599: 	// fmuls f11,f11,f29
63600: 	ctx.f11.f64 = double(float(ctx.f11.f64 * ctx.f29.f64));
63601: 	// stb r28,86(r1)
63602: 	REX_STORE_U8(ctx.r1.u32 + 86, ctx.r28.u8);
63603: 	// fmuls f6,f10,f29
63604: 	ctx.f6.f64 = double(float(ctx.f10.f64 * ctx.f29.f64));

=== DIRECT +124 LOAD CANDIDATE in sub_8235B8F8 harmonyrecomp_recomp.12.cpp:52 (lines 30-74) ===
30: 	ctx.r31.u64 = ctx.r3.u64;
31: 	// addi r18,r18,-3140
32: 	ctx.r18.s64 = ctx.r18.s64 + -3140;
33: 	// mr r3,r18
34: 	ctx.r3.u64 = ctx.r18.u64;
35: 	// bl 0x824f6238
36: 	ctx.lr = 0x8235B92C;
37: 	sub_824F6238(ctx, base);
38: 	// lis r19,-32110
39: 	ctx.r19.s64 = -2104360960;
40: 	// addis r27,r31,1
41: 	ctx.r27.s64 = ctx.r31.s64 + 65536;
42: 	// ld r11,88(r31)
43: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r31.u32 + 88);
44: 	// li r21,0
45: 	ctx.r21.s64 = 0;
46: 	// addi r27,r27,-3116
47: 	ctx.r27.s64 = ctx.r27.s64 + -3116;
48: 	// mr r26,r21
49: 	ctx.r26.u64 = ctx.r21.u64;
50: 	// std r11,120(r1)
51: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.r11.u64);
52: 	// lfs f31,124(r1)
53: 	ctx.fpscr.disableFlushMode();
54: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
55: 	ctx.f31.f64 = double(temp.f32);
56: 	// lfs f30,120(r1)
57: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 120);
58: 	ctx.f30.f64 = double(temp.f32);
59: 	// stw r25,0(r27)
60: 	REX_STORE_U32(ctx.r27.u32 + 0, ctx.r25.u32);
61: 	// lwz r30,-9960(r19)
62: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r19.u32 + -9960);
63: 	// cmplwi cr6,r30,0
64: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
65: 	// beq cr6,0x8235b988
66: 	if (ctx.cr6.eq) goto loc_8235B988;
67: 	// fctiwz f0,f30
68: 	ctx.f0.s64 = std::isnan(ctx.f30.f64) ? int64_t(0x80000000U) : (ctx.f30.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f30.f64));
69: 	// stfd f0,128(r1)
70: 	REX_STORE_U64(ctx.r1.u32 + 128, ctx.f0.u64);
71: 	// lwz r4,132(r1)
72: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 132);
73: 	// fctiwz f0,f31
74: 	ctx.f0.s64 = std::isnan(ctx.f31.f64) ? int64_t(0x80000000U) : (ctx.f31.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f31.f64));

=== DIRECT +124 LOAD CANDIDATE in sub_8235B8F8 harmonyrecomp_recomp.12.cpp:961 (lines 939-983) ===
939: 	ctx.f11.f64 = double(temp.f32);
940: 	// std r11,496(r1)
941: 	REX_STORE_U64(ctx.r1.u32 + 496, ctx.r11.u64);
942: 	// stfs f11,128(r1)
943: 	temp.f32 = float(ctx.f11.f64);
944: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
945: 	// ld r11,128(r1)
946: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 128);
947: 	// std r11,488(r1)
948: 	REX_STORE_U64(ctx.r1.u32 + 488, ctx.r11.u64);
949: 	// beq cr6,0x8235bef8
950: 	if (ctx.cr6.eq) goto loc_8235BEF8;
951: 	// fctiwz f0,f0
952: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
953: 	// stfd f0,96(r1)
954: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
955: 	// mr r3,r30
956: 	ctx.r3.u64 = ctx.r30.u64;
957: 	// fctiwz f13,f13
958: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
959: 	// stfd f13,120(r1)
960: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f13.u64);
961: 	// lwz r4,124(r1)
962: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
963: 	// lwz r5,100(r1)
964: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
965: 	// bl 0x823c3150
966: 	ctx.lr = 0x8235BEF4;
967: 	sub_823C3150(ctx, base);
968: 	// mr r5,r3
969: 	ctx.r5.u64 = ctx.r3.u64;
970: loc_8235BEF8:
971: 	// lfs f0,168(r31)
972: 	ctx.fpscr.disableFlushMode();
973: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
974: 	ctx.f0.f64 = double(temp.f32);
975: 	// lwz r7,4(r31)
976: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
977: 	// fctidz f0,f0
978: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
979: 	// stfd f0,96(r1)
980: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
981: 	// lfs f1,520(r31)
982: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
983: 	ctx.f1.f64 = double(temp.f32);

=== DIRECT +124 LOAD CANDIDATE in sub_8235B8F8 harmonyrecomp_recomp.12.cpp:1403 (lines 1381-1425) ===
1381: 	ctx.f12.f64 = double(temp.f32);
1382: 	// stfs f12,116(r1)
1383: 	temp.f32 = float(ctx.f12.f64);
1384: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
1385: 	// ld r10,112(r1)
1386: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 112);
1387: 	// std r10,544(r1)
1388: 	REX_STORE_U64(ctx.r1.u32 + 544, ctx.r10.u64);
1389: 	// std r11,536(r1)
1390: 	REX_STORE_U64(ctx.r1.u32 + 536, ctx.r11.u64);
1391: 	// beq cr6,0x8235c1c8
1392: 	if (ctx.cr6.eq) goto loc_8235C1C8;
1393: 	// fctiwz f13,f13
1394: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
1395: 	// stfd f13,120(r1)
1396: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f13.u64);
1397: 	// fctiwz f0,f0
1398: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
1399: 	// stfd f0,240(r1)
1400: 	REX_STORE_U64(ctx.r1.u32 + 240, ctx.f0.u64);
1401: 	// mr r3,r30
1402: 	ctx.r3.u64 = ctx.r30.u64;
1403: 	// lwz r4,124(r1)
1404: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
1405: 	// lwz r5,244(r1)
1406: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 244);
1407: 	// bl 0x823c3150
1408: 	ctx.lr = 0x8235C1C4;
1409: 	sub_823C3150(ctx, base);
1410: 	// mr r5,r3
1411: 	ctx.r5.u64 = ctx.r3.u64;
1412: loc_8235C1C8:
1413: 	// lfs f0,168(r31)
1414: 	ctx.fpscr.disableFlushMode();
1415: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 168);
1416: 	ctx.f0.f64 = double(temp.f32);
1417: 	// lwz r7,4(r31)
1418: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
1419: 	// fctidz f0,f0
1420: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f0.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f0.f64));
1421: 	// stfd f0,240(r1)
1422: 	REX_STORE_U64(ctx.r1.u32 + 240, ctx.f0.u64);
1423: 	// lfs f1,520(r31)
1424: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 520);
1425: 	ctx.f1.f64 = double(temp.f32);

=== DIRECT +124 LOAD CANDIDATE in sub_8235D090 harmonyrecomp_recomp.12.cpp:4111 (lines 4089-4133) ===
4089: 	// mr r28,r11
4090: 	ctx.r28.u64 = ctx.r11.u64;
4091: 	// cmplwi cr6,r29,32
4092: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 32, ctx.xer);
4093: 	// blt cr6,0x8235d220
4094: 	if (ctx.cr6.lt) goto loc_8235D220;
4095: 	// lfs f0,116(r1)
4096: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 116);
4097: 	ctx.f0.f64 = double(temp.f32);
4098: 	// addi r3,r1,240
4099: 	ctx.r3.s64 = ctx.r1.s64 + 240;
4100: 	// lfs f13,120(r1)
4101: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 120);
4102: 	ctx.f13.f64 = double(temp.f32);
4103: 	// fctiwz f0,f0
4104: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
4105: 	// fctiwz f13,f13
4106: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
4107: 	// stfd f0,120(r1)
4108: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
4109: 	// stfd f13,112(r1)
4110: 	REX_STORE_U64(ctx.r1.u32 + 112, ctx.f13.u64);
4111: 	// lwz r5,124(r1)
4112: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
4113: 	// lwz r4,116(r1)
4114: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
4115: 	// bl 0x82515898
4116: 	ctx.lr = 0x8235D38C;
4117: 	sub_82515898(ctx, base);
4118: 	// addi r4,r1,240
4119: 	ctx.r4.s64 = ctx.r1.s64 + 240;
4120: 	// li r5,64
4121: 	ctx.r5.s64 = 64;
4122: 	// mr r3,r30
4123: 	ctx.r3.u64 = ctx.r30.u64;
4124: 	// bl 0x827567d0
4125: 	ctx.lr = 0x8235D39C;
4126: 	rexcrt_memcpy(ctx, base);
4127: 	// stw r27,208(r30)
4128: 	REX_STORE_U32(ctx.r30.u32 + 208, ctx.r27.u32);
4129: 	// stfs f30,88(r1)
4130: 	ctx.fpscr.disableFlushMode();
4131: 	temp.f32 = float(ctx.f30.f64);
4132: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
4133: 	// lwz r11,248(r31)

=== DIRECT +124 LOAD CANDIDATE in sub_8235D090 harmonyrecomp_recomp.12.cpp:4283 (lines 4261-4305) ===
4261: 	// ld r8,16(r6)
4262: 	ctx.r8.u64 = REX_LOAD_U64(ctx.r6.u32 + 16);
4263: 	// ld r11,24(r6)
4264: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r6.u32 + 24);
4265: 	// std r11,104(r30)
4266: 	REX_STORE_U64(ctx.r30.u32 + 104, ctx.r11.u64);
4267: 	// std r8,96(r30)
4268: 	REX_STORE_U64(ctx.r30.u32 + 96, ctx.r8.u64);
4269: 	// std r9,88(r30)
4270: 	REX_STORE_U64(ctx.r30.u32 + 88, ctx.r9.u64);
4271: 	// std r10,80(r30)
4272: 	REX_STORE_U64(ctx.r30.u32 + 80, ctx.r10.u64);
4273: 	// sth r5,72(r30)
4274: 	REX_STORE_U16(ctx.r30.u32 + 72, ctx.r5.u16);
4275: 	// stw r3,228(r30)
4276: 	REX_STORE_U32(ctx.r30.u32 + 228, ctx.r3.u32);
4277: 	// lwz r11,264(r31)
4278: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
4279: 	// lwz r3,0(r11)
4280: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
4281: 	// lwz r11,0(r3)
4282: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
4283: 	// lwz r11,124(r11)
4284: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
4285: 	// mtctr r11
4286: 	ctx.ctr.u64 = ctx.r11.u64;
4287: 	// bctrl 
4288: 	ctx.lr = 0x8235D4C4;
4289: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
4290: 	// lis r11,-32226
4291: 	ctx.r11.s64 = -2111963136;
4292: 	// lfs f0,-7164(r11)
4293: 	ctx.fpscr.disableFlushMode();
4294: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -7164);
4295: 	ctx.f0.f64 = double(temp.f32);
4296: 	// li r5,0
4297: 	ctx.r5.s64 = 0;
4298: 	// fsubs f0,f1,f0
4299: 	ctx.f0.f64 = double(float(ctx.f1.f64 - ctx.f0.f64));
4300: 	// stfs f0,412(r30)
4301: 	temp.f32 = float(ctx.f0.f64);
4302: 	REX_STORE_U32(ctx.r30.u32 + 412, temp.u32);
4303: 	// li r4,5
4304: 	ctx.r4.s64 = 5;
4305: 	// mr r3,r30

=== DIRECT +124 LOAD CANDIDATE in sub_82363A40 harmonyrecomp_recomp.12.cpp:20530 (lines 20508-20552) ===
20508: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 32);
20509: 	ctx.f13.f64 = double(temp.f32);
20510: 	// lfs f0,21708(r29)
20511: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 21708);
20512: 	ctx.f0.f64 = double(temp.f32);
20513: 	// addi r10,r29,-2392
20514: 	ctx.r10.s64 = ctx.r29.s64 + -2392;
20515: 	// li r9,0
20516: 	ctx.r9.s64 = 0;
20517: 	// li r7,0
20518: 	ctx.r7.s64 = 0;
20519: 	// stfs f13,40(r11)
20520: 	temp.f32 = float(ctx.f13.f64);
20521: 	REX_STORE_U32(ctx.r11.u32 + 40, temp.u32);
20522: 	// lwz r11,60(r31)
20523: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
20524: 	// lfs f13,128(r31)
20525: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 128);
20526: 	ctx.f13.f64 = double(temp.f32);
20527: 	// lfs f12,120(r31)
20528: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 120);
20529: 	ctx.f12.f64 = double(temp.f32);
20530: 	// lfs f11,124(r31)
20531: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
20532: 	ctx.f11.f64 = double(temp.f32);
20533: 	// fsubs f11,f11,f12
20534: 	ctx.f11.f64 = double(float(ctx.f11.f64 - ctx.f12.f64));
20535: 	// fmadds f13,f11,f13,f12
20536: 	ctx.f13.f64 = double(float(std::fma(ctx.f11.f64, ctx.f13.f64, ctx.f12.f64)));
20537: 	// stfs f13,44(r11)
20538: 	temp.f32 = float(ctx.f13.f64);
20539: 	REX_STORE_U32(ctx.r11.u32 + 44, temp.u32);
20540: 	// lwz r11,60(r31)
20541: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
20542: 	// lfs f13,28(r30)
20543: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 28);
20544: 	ctx.f13.f64 = double(temp.f32);
20545: 	// stfs f13,56(r11)
20546: 	temp.f32 = float(ctx.f13.f64);
20547: 	REX_STORE_U32(ctx.r11.u32 + 56, temp.u32);
20548: 	// lwz r11,60(r31)
20549: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
20550: 	// lfs f13,132(r31)
20551: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 132);
20552: 	ctx.f13.f64 = double(temp.f32);

=== DIRECT +124 LOAD CANDIDATE in sub_82363A40 harmonyrecomp_recomp.12.cpp:20627 (lines 20605-20649) ===
20605: 	ctx.fpscr.disableFlushMode();
20606: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 132);
20607: 	ctx.f0.f64 = double(temp.f32);
20608: 	// addi r11,r29,-2392
20609: 	ctx.r11.s64 = ctx.r29.s64 + -2392;
20610: 	// li r9,0
20611: 	ctx.r9.s64 = 0;
20612: 	// li r7,0
20613: 	ctx.r7.s64 = 0;
20614: 	// stfs f0,96(r10)
20615: 	temp.f32 = float(ctx.f0.f64);
20616: 	REX_STORE_U32(ctx.r10.u32 + 96, temp.u32);
20617: 	// lfs f13,128(r31)
20618: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 128);
20619: 	ctx.f13.f64 = double(temp.f32);
20620: 	// lfs f12,120(r31)
20621: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 120);
20622: 	ctx.f12.f64 = double(temp.f32);
20623: 	// fmuls f11,f12,f29
20624: 	ctx.f11.f64 = double(float(ctx.f12.f64 * ctx.f29.f64));
20625: 	// lwz r10,60(r31)
20626: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
20627: 	// lfs f0,124(r31)
20628: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
20629: 	ctx.f0.f64 = double(temp.f32);
20630: 	// fsubs f0,f0,f12
20631: 	ctx.f0.f64 = double(float(ctx.f0.f64 - ctx.f12.f64));
20632: 	// fmadds f0,f0,f13,f11
20633: 	ctx.f0.f64 = double(float(std::fma(ctx.f0.f64, ctx.f13.f64, ctx.f11.f64)));
20634: 	// stfs f0,44(r10)
20635: 	temp.f32 = float(ctx.f0.f64);
20636: 	REX_STORE_U32(ctx.r10.u32 + 44, temp.u32);
20637: 	// lfs f0,12(r30)
20638: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 12);
20639: 	ctx.f0.f64 = double(temp.f32);
20640: 	// lbz r10,36(r30)
20641: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r30.u32 + 36);
20642: 	// lfs f13,8(r30)
20643: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 8);
20644: 	ctx.f13.f64 = double(temp.f32);
20645: 	// lwz r3,60(r31)
20646: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
20647: 	// lfs f12,128(r31)
20648: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 128);
20649: 	ctx.f12.f64 = double(temp.f32);

=== DIRECT +124 LOAD CANDIDATE in sub_82372418 harmonyrecomp_recomp.12.cpp:57329 (lines 57307-57351) ===
57307: 	// addi r29,r30,148
57308: 	ctx.r29.s64 = ctx.r30.s64 + 148;
57309: 	// stw r31,8(r28)
57310: 	REX_STORE_U32(ctx.r28.u32 + 8, ctx.r31.u32);
57311: 	// lwz r3,152(r30)
57312: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 152);
57313: 	// cmplwi cr6,r3,0
57314: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
57315: 	// beq cr6,0x823724b8
57316: 	if (ctx.cr6.eq) goto loc_823724B8;
57317: 	// bl 0x825fc588
57318: 	ctx.lr = 0x823724B8;
57319: 	sub_825FC588(ctx, base);
57320: loc_823724B8:
57321: 	// stw r31,12(r29)
57322: 	REX_STORE_U32(ctx.r29.u32 + 12, ctx.r31.u32);
57323: 	// addi r11,r30,96
57324: 	ctx.r11.s64 = ctx.r30.s64 + 96;
57325: 	// stw r31,8(r29)
57326: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r31.u32);
57327: 	// stw r31,4(r29)
57328: 	REX_STORE_U32(ctx.r29.u32 + 4, ctx.r31.u32);
57329: 	// lbz r10,124(r30)
57330: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r30.u32 + 124);
57331: 	// cmplwi r10,0
57332: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
57333: 	// beq 0x823724d8
57334: 	if (ctx.cr0.eq) goto loc_823724D8;
57335: 	// stb r31,28(r11)
57336: 	REX_STORE_U8(ctx.r11.u32 + 28, ctx.r31.u8);
57337: loc_823724D8:
57338: 	// bl 0x825fc6d0
57339: 	ctx.lr = 0x823724DC;
57340: 	sub_825FC6D0(ctx, base);
57341: 	// lwz r3,84(r30)
57342: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 84);
57343: 	// addi r29,r30,80
57344: 	ctx.r29.s64 = ctx.r30.s64 + 80;
57345: 	// cmplwi cr6,r3,0
57346: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
57347: 	// beq cr6,0x823724f0
57348: 	if (ctx.cr6.eq) goto loc_823724F0;
57349: 	// bl 0x825fc588
57350: 	ctx.lr = 0x823724F0;
57351: 	sub_825FC588(ctx, base);

=== DIRECT +124 LOAD CANDIDATE in sub_82372628 harmonyrecomp_recomp.12.cpp:57555 (lines 57533-57577) ===
57533: loc_8237261C:
57534: 	// clrlwi r3,r11,24
57535: 	ctx.r3.u64 = ctx.r11.u32 & 0xFF;
57536: 	// blr 
57537: 	return;
57538: }
57539: 
57540: DEFINE_REX_FUNC(sub_82372628) {
57541: 	REX_FUNC_PROLOGUE();
57542: 	uint32_t ea{};
57543: 	// mflr r12
57544: 	ctx.r12.u64 = ctx.lr;
57545: 	// stw r12,-8(r1)
57546: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
57547: 	// std r30,-24(r1)
57548: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
57549: 	// std r31,-16(r1)
57550: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
57551: 	// stwu r1,-112(r1)
57552: 	ea = -112 + ctx.r1.u32;
57553: 	REX_STORE_U32(ea, ctx.r1.u32);
57554: 	ctx.r1.u32 = ea;
57555: 	// lbz r11,124(r3)
57556: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57557: 	// mr r30,r3
57558: 	ctx.r30.u64 = ctx.r3.u64;
57559: 	// addi r31,r3,96
57560: 	ctx.r31.s64 = ctx.r3.s64 + 96;
57561: 	// cmplwi r11,0
57562: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57563: 	// beq 0x82372658
57564: 	if (ctx.cr0.eq) goto loc_82372658;
57565: 	// mr r3,r31
57566: 	ctx.r3.u64 = ctx.r31.u64;
57567: 	// bl 0x82872dfc
57568: 	ctx.lr = 0x82372658;
57569: 	__imp__RtlEnterCriticalSection(ctx, base);
57570: loc_82372658:
57571: 	// lbz r11,28(r31)
57572: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
57573: 	// lwz r30,128(r30)
57574: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r30.u32 + 128);
57575: 	// cmplwi r11,0
57576: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57577: 	// beq 0x82372670

=== POSSIBLE +96/+28 ALIAS in sub_82372628; addi line 57559 harmonyrecomp_recomp.12.cpp:57571 (lines 57549-57593) ===
57549: 	// std r31,-16(r1)
57550: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
57551: 	// stwu r1,-112(r1)
57552: 	ea = -112 + ctx.r1.u32;
57553: 	REX_STORE_U32(ea, ctx.r1.u32);
57554: 	ctx.r1.u32 = ea;
57555: 	// lbz r11,124(r3)
57556: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57557: 	// mr r30,r3
57558: 	ctx.r30.u64 = ctx.r3.u64;
57559: 	// addi r31,r3,96
57560: 	ctx.r31.s64 = ctx.r3.s64 + 96;
57561: 	// cmplwi r11,0
57562: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57563: 	// beq 0x82372658
57564: 	if (ctx.cr0.eq) goto loc_82372658;
57565: 	// mr r3,r31
57566: 	ctx.r3.u64 = ctx.r31.u64;
57567: 	// bl 0x82872dfc
57568: 	ctx.lr = 0x82372658;
57569: 	__imp__RtlEnterCriticalSection(ctx, base);
57570: loc_82372658:
57571: 	// lbz r11,28(r31)
57572: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
57573: 	// lwz r30,128(r30)
57574: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r30.u32 + 128);
57575: 	// cmplwi r11,0
57576: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57577: 	// beq 0x82372670
57578: 	if (ctx.cr0.eq) goto loc_82372670;
57579: 	// mr r3,r31
57580: 	ctx.r3.u64 = ctx.r31.u64;
57581: 	// bl 0x82872dec
57582: 	ctx.lr = 0x82372670;
57583: 	__imp__RtlLeaveCriticalSection(ctx, base);
57584: loc_82372670:
57585: 	// clrlwi r3,r30,31
57586: 	ctx.r3.u64 = ctx.r30.u32 & 0x1;
57587: 	// addi r1,r1,112
57588: 	ctx.r1.s64 = ctx.r1.s64 + 112;
57589: 	// lwz r12,-8(r1)
57590: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
57591: 	// mtlr r12
57592: 	ctx.lr = ctx.r12.u64;
57593: 	// ld r30,-24(r1)

=== DIRECT +124 LOAD CANDIDATE in sub_82372690 harmonyrecomp_recomp.12.cpp:57616 (lines 57594-57638) ===
57594: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
57595: 	// ld r31,-16(r1)
57596: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
57597: 	// blr 
57598: 	return;
57599: }
57600: 
57601: DEFINE_REX_FUNC(sub_82372690) {
57602: 	REX_FUNC_PROLOGUE();
57603: 	uint32_t ea{};
57604: 	// mflr r12
57605: 	ctx.r12.u64 = ctx.lr;
57606: 	// stw r12,-8(r1)
57607: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
57608: 	// std r30,-24(r1)
57609: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
57610: 	// std r31,-16(r1)
57611: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
57612: 	// stwu r1,-112(r1)
57613: 	ea = -112 + ctx.r1.u32;
57614: 	REX_STORE_U32(ea, ctx.r1.u32);
57615: 	ctx.r1.u32 = ea;
57616: 	// lbz r11,124(r3)
57617: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57618: 	// mr r30,r3
57619: 	ctx.r30.u64 = ctx.r3.u64;
57620: 	// addi r31,r3,96
57621: 	ctx.r31.s64 = ctx.r3.s64 + 96;
57622: 	// cmplwi r11,0
57623: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57624: 	// beq 0x823726c0
57625: 	if (ctx.cr0.eq) goto loc_823726C0;
57626: 	// mr r3,r31
57627: 	ctx.r3.u64 = ctx.r31.u64;
57628: 	// bl 0x82872dfc
57629: 	ctx.lr = 0x823726C0;
57630: 	__imp__RtlEnterCriticalSection(ctx, base);
57631: loc_823726C0:
57632: 	// lbz r11,28(r31)
57633: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
57634: 	// lwz r30,128(r30)
57635: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r30.u32 + 128);
57636: 	// cmplwi r11,0
57637: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57638: 	// beq 0x823726d8

=== POSSIBLE +96/+28 ALIAS in sub_82372690; addi line 57620 harmonyrecomp_recomp.12.cpp:57632 (lines 57610-57654) ===
57610: 	// std r31,-16(r1)
57611: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
57612: 	// stwu r1,-112(r1)
57613: 	ea = -112 + ctx.r1.u32;
57614: 	REX_STORE_U32(ea, ctx.r1.u32);
57615: 	ctx.r1.u32 = ea;
57616: 	// lbz r11,124(r3)
57617: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57618: 	// mr r30,r3
57619: 	ctx.r30.u64 = ctx.r3.u64;
57620: 	// addi r31,r3,96
57621: 	ctx.r31.s64 = ctx.r3.s64 + 96;
57622: 	// cmplwi r11,0
57623: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57624: 	// beq 0x823726c0
57625: 	if (ctx.cr0.eq) goto loc_823726C0;
57626: 	// mr r3,r31
57627: 	ctx.r3.u64 = ctx.r31.u64;
57628: 	// bl 0x82872dfc
57629: 	ctx.lr = 0x823726C0;
57630: 	__imp__RtlEnterCriticalSection(ctx, base);
57631: loc_823726C0:
57632: 	// lbz r11,28(r31)
57633: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
57634: 	// lwz r30,128(r30)
57635: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r30.u32 + 128);
57636: 	// cmplwi r11,0
57637: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57638: 	// beq 0x823726d8
57639: 	if (ctx.cr0.eq) goto loc_823726D8;
57640: 	// mr r3,r31
57641: 	ctx.r3.u64 = ctx.r31.u64;
57642: 	// bl 0x82872dec
57643: 	ctx.lr = 0x823726D8;
57644: 	__imp__RtlLeaveCriticalSection(ctx, base);
57645: loc_823726D8:
57646: 	// rlwinm r3,r30,31,31,31
57647: 	ctx.r3.u64 = __builtin_rotateleft64(ctx.r30.u32 | (ctx.r30.u64 << 32), 31) & 0x1;
57648: 	// addi r1,r1,112
57649: 	ctx.r1.s64 = ctx.r1.s64 + 112;
57650: 	// lwz r12,-8(r1)
57651: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
57652: 	// mtlr r12
57653: 	ctx.lr = ctx.r12.u64;
57654: 	// ld r30,-24(r1)

=== DIRECT +124 LOAD CANDIDATE in sub_823726F8 harmonyrecomp_recomp.12.cpp:57677 (lines 57655-57699) ===
57655: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
57656: 	// ld r31,-16(r1)
57657: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
57658: 	// blr 
57659: 	return;
57660: }
57661: 
57662: DEFINE_REX_FUNC(sub_823726F8) {
57663: 	REX_FUNC_PROLOGUE();
57664: 	uint32_t ea{};
57665: 	// mflr r12
57666: 	ctx.r12.u64 = ctx.lr;
57667: 	// stw r12,-8(r1)
57668: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
57669: 	// std r30,-24(r1)
57670: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
57671: 	// std r31,-16(r1)
57672: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
57673: 	// stwu r1,-112(r1)
57674: 	ea = -112 + ctx.r1.u32;
57675: 	REX_STORE_U32(ea, ctx.r1.u32);
57676: 	ctx.r1.u32 = ea;
57677: 	// lbz r11,124(r3)
57678: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57679: 	// mr r30,r3
57680: 	ctx.r30.u64 = ctx.r3.u64;
57681: 	// addi r31,r3,96
57682: 	ctx.r31.s64 = ctx.r3.s64 + 96;
57683: 	// cmplwi r11,0
57684: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57685: 	// beq 0x82372728
57686: 	if (ctx.cr0.eq) goto loc_82372728;
57687: 	// mr r3,r31
57688: 	ctx.r3.u64 = ctx.r31.u64;
57689: 	// bl 0x82872dfc
57690: 	ctx.lr = 0x82372728;
57691: 	__imp__RtlEnterCriticalSection(ctx, base);
57692: loc_82372728:
57693: 	// lbz r11,28(r31)
57694: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
57695: 	// lwz r30,128(r30)
57696: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r30.u32 + 128);
57697: 	// cmplwi r11,0
57698: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57699: 	// beq 0x82372740

=== POSSIBLE +96/+28 ALIAS in sub_823726F8; addi line 57681 harmonyrecomp_recomp.12.cpp:57693 (lines 57671-57715) ===
57671: 	// std r31,-16(r1)
57672: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
57673: 	// stwu r1,-112(r1)
57674: 	ea = -112 + ctx.r1.u32;
57675: 	REX_STORE_U32(ea, ctx.r1.u32);
57676: 	ctx.r1.u32 = ea;
57677: 	// lbz r11,124(r3)
57678: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57679: 	// mr r30,r3
57680: 	ctx.r30.u64 = ctx.r3.u64;
57681: 	// addi r31,r3,96
57682: 	ctx.r31.s64 = ctx.r3.s64 + 96;
57683: 	// cmplwi r11,0
57684: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57685: 	// beq 0x82372728
57686: 	if (ctx.cr0.eq) goto loc_82372728;
57687: 	// mr r3,r31
57688: 	ctx.r3.u64 = ctx.r31.u64;
57689: 	// bl 0x82872dfc
57690: 	ctx.lr = 0x82372728;
57691: 	__imp__RtlEnterCriticalSection(ctx, base);
57692: loc_82372728:
57693: 	// lbz r11,28(r31)
57694: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
57695: 	// lwz r30,128(r30)
57696: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r30.u32 + 128);
57697: 	// cmplwi r11,0
57698: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57699: 	// beq 0x82372740
57700: 	if (ctx.cr0.eq) goto loc_82372740;
57701: 	// mr r3,r31
57702: 	ctx.r3.u64 = ctx.r31.u64;
57703: 	// bl 0x82872dec
57704: 	ctx.lr = 0x82372740;
57705: 	__imp__RtlLeaveCriticalSection(ctx, base);
57706: loc_82372740:
57707: 	// rlwinm r3,r30,30,31,31
57708: 	ctx.r3.u64 = __builtin_rotateleft64(ctx.r30.u32 | (ctx.r30.u64 << 32), 30) & 0x1;
57709: 	// addi r1,r1,112
57710: 	ctx.r1.s64 = ctx.r1.s64 + 112;
57711: 	// lwz r12,-8(r1)
57712: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
57713: 	// mtlr r12
57714: 	ctx.lr = ctx.r12.u64;
57715: 	// ld r30,-24(r1)

=== DIRECT +124 LOAD CANDIDATE in sub_82372760 harmonyrecomp_recomp.12.cpp:57738 (lines 57716-57760) ===
57716: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
57717: 	// ld r31,-16(r1)
57718: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
57719: 	// blr 
57720: 	return;
57721: }
57722: 
57723: DEFINE_REX_FUNC(sub_82372760) {
57724: 	REX_FUNC_PROLOGUE();
57725: 	uint32_t ea{};
57726: 	// mflr r12
57727: 	ctx.r12.u64 = ctx.lr;
57728: 	// stw r12,-8(r1)
57729: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
57730: 	// std r30,-24(r1)
57731: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
57732: 	// std r31,-16(r1)
57733: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
57734: 	// stwu r1,-112(r1)
57735: 	ea = -112 + ctx.r1.u32;
57736: 	REX_STORE_U32(ea, ctx.r1.u32);
57737: 	ctx.r1.u32 = ea;
57738: 	// lbz r11,124(r3)
57739: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57740: 	// mr r30,r3
57741: 	ctx.r30.u64 = ctx.r3.u64;
57742: 	// addi r31,r3,96
57743: 	ctx.r31.s64 = ctx.r3.s64 + 96;
57744: 	// cmplwi r11,0
57745: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57746: 	// beq 0x82372790
57747: 	if (ctx.cr0.eq) goto loc_82372790;
57748: 	// mr r3,r31
57749: 	ctx.r3.u64 = ctx.r31.u64;
57750: 	// bl 0x82872dfc
57751: 	ctx.lr = 0x82372790;
57752: 	__imp__RtlEnterCriticalSection(ctx, base);
57753: loc_82372790:
57754: 	// lwz r11,128(r30)
57755: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 128);
57756: 	// rlwinm r11,r11,0,0,30
57757: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFE;
57758: 	// stw r11,128(r30)
57759: 	REX_STORE_U32(ctx.r30.u32 + 128, ctx.r11.u32);
57760: 	// lbz r11,28(r31)

=== POSSIBLE +96/+28 ALIAS in sub_82372760; addi line 57742 harmonyrecomp_recomp.12.cpp:57760 (lines 57738-57782) ===
57738: 	// lbz r11,124(r3)
57739: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57740: 	// mr r30,r3
57741: 	ctx.r30.u64 = ctx.r3.u64;
57742: 	// addi r31,r3,96
57743: 	ctx.r31.s64 = ctx.r3.s64 + 96;
57744: 	// cmplwi r11,0
57745: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57746: 	// beq 0x82372790
57747: 	if (ctx.cr0.eq) goto loc_82372790;
57748: 	// mr r3,r31
57749: 	ctx.r3.u64 = ctx.r31.u64;
57750: 	// bl 0x82872dfc
57751: 	ctx.lr = 0x82372790;
57752: 	__imp__RtlEnterCriticalSection(ctx, base);
57753: loc_82372790:
57754: 	// lwz r11,128(r30)
57755: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 128);
57756: 	// rlwinm r11,r11,0,0,30
57757: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFE;
57758: 	// stw r11,128(r30)
57759: 	REX_STORE_U32(ctx.r30.u32 + 128, ctx.r11.u32);
57760: 	// lbz r11,28(r31)
57761: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
57762: 	// cmplwi r11,0
57763: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57764: 	// beq 0x823727b0
57765: 	if (ctx.cr0.eq) goto loc_823727B0;
57766: 	// mr r3,r31
57767: 	ctx.r3.u64 = ctx.r31.u64;
57768: 	// bl 0x82872dec
57769: 	ctx.lr = 0x823727B0;
57770: 	__imp__RtlLeaveCriticalSection(ctx, base);
57771: loc_823727B0:
57772: 	// addi r1,r1,112
57773: 	ctx.r1.s64 = ctx.r1.s64 + 112;
57774: 	// lwz r12,-8(r1)
57775: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
57776: 	// mtlr r12
57777: 	ctx.lr = ctx.r12.u64;
57778: 	// ld r30,-24(r1)
57779: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
57780: 	// ld r31,-16(r1)
57781: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
57782: 	// blr 

=== DIRECT +124 LOAD CANDIDATE in sub_823727C8 harmonyrecomp_recomp.12.cpp:57801 (lines 57779-57823) ===
57779: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
57780: 	// ld r31,-16(r1)
57781: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
57782: 	// blr 
57783: 	return;
57784: }
57785: 
57786: DEFINE_REX_FUNC(sub_823727C8) {
57787: 	REX_FUNC_PROLOGUE();
57788: 	uint32_t ea{};
57789: 	// mflr r12
57790: 	ctx.r12.u64 = ctx.lr;
57791: 	// stw r12,-8(r1)
57792: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
57793: 	// std r30,-24(r1)
57794: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
57795: 	// std r31,-16(r1)
57796: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
57797: 	// stwu r1,-112(r1)
57798: 	ea = -112 + ctx.r1.u32;
57799: 	REX_STORE_U32(ea, ctx.r1.u32);
57800: 	ctx.r1.u32 = ea;
57801: 	// lbz r11,124(r3)
57802: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57803: 	// mr r30,r3
57804: 	ctx.r30.u64 = ctx.r3.u64;
57805: 	// addi r31,r3,96
57806: 	ctx.r31.s64 = ctx.r3.s64 + 96;
57807: 	// cmplwi r11,0
57808: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57809: 	// beq 0x823727f8
57810: 	if (ctx.cr0.eq) goto loc_823727F8;
57811: 	// mr r3,r31
57812: 	ctx.r3.u64 = ctx.r31.u64;
57813: 	// bl 0x82872dfc
57814: 	ctx.lr = 0x823727F8;
57815: 	__imp__RtlEnterCriticalSection(ctx, base);
57816: loc_823727F8:
57817: 	// lwz r11,128(r30)
57818: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 128);
57819: 	// ori r11,r11,2
57820: 	ctx.r11.u64 = ctx.r11.u64 | 2;
57821: 	// stw r11,128(r30)
57822: 	REX_STORE_U32(ctx.r30.u32 + 128, ctx.r11.u32);
57823: 	// lbz r11,28(r31)

=== POSSIBLE +96/+28 ALIAS in sub_823727C8; addi line 57805 harmonyrecomp_recomp.12.cpp:57823 (lines 57801-57845) ===
57801: 	// lbz r11,124(r3)
57802: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57803: 	// mr r30,r3
57804: 	ctx.r30.u64 = ctx.r3.u64;
57805: 	// addi r31,r3,96
57806: 	ctx.r31.s64 = ctx.r3.s64 + 96;
57807: 	// cmplwi r11,0
57808: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57809: 	// beq 0x823727f8
57810: 	if (ctx.cr0.eq) goto loc_823727F8;
57811: 	// mr r3,r31
57812: 	ctx.r3.u64 = ctx.r31.u64;
57813: 	// bl 0x82872dfc
57814: 	ctx.lr = 0x823727F8;
57815: 	__imp__RtlEnterCriticalSection(ctx, base);
57816: loc_823727F8:
57817: 	// lwz r11,128(r30)
57818: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 128);
57819: 	// ori r11,r11,2
57820: 	ctx.r11.u64 = ctx.r11.u64 | 2;
57821: 	// stw r11,128(r30)
57822: 	REX_STORE_U32(ctx.r30.u32 + 128, ctx.r11.u32);
57823: 	// lbz r11,28(r31)
57824: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 28);
57825: 	// cmplwi r11,0
57826: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57827: 	// beq 0x82372818
57828: 	if (ctx.cr0.eq) goto loc_82372818;
57829: 	// mr r3,r31
57830: 	ctx.r3.u64 = ctx.r31.u64;
57831: 	// bl 0x82872dec
57832: 	ctx.lr = 0x82372818;
57833: 	__imp__RtlLeaveCriticalSection(ctx, base);
57834: loc_82372818:
57835: 	// addi r1,r1,112
57836: 	ctx.r1.s64 = ctx.r1.s64 + 112;
57837: 	// lwz r12,-8(r1)
57838: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
57839: 	// mtlr r12
57840: 	ctx.lr = ctx.r12.u64;
57841: 	// ld r30,-24(r1)
57842: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
57843: 	// ld r31,-16(r1)
57844: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
57845: 	// blr 

=== DIRECT +124 LOAD CANDIDATE in sub_82372830 harmonyrecomp_recomp.12.cpp:57864 (lines 57842-57886) ===
57842: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
57843: 	// ld r31,-16(r1)
57844: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
57845: 	// blr 
57846: 	return;
57847: }
57848: 
57849: DEFINE_REX_FUNC(sub_82372830) {
57850: 	REX_FUNC_PROLOGUE();
57851: 	uint32_t ea{};
57852: 	// mflr r12
57853: 	ctx.r12.u64 = ctx.lr;
57854: 	// stw r12,-8(r1)
57855: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
57856: 	// std r30,-24(r1)
57857: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
57858: 	// std r31,-16(r1)
57859: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
57860: 	// stwu r1,-112(r1)
57861: 	ea = -112 + ctx.r1.u32;
57862: 	REX_STORE_U32(ea, ctx.r1.u32);
57863: 	ctx.r1.u32 = ea;
57864: 	// lbz r11,124(r3)
57865: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57866: 	// mr r31,r3
57867: 	ctx.r31.u64 = ctx.r3.u64;
57868: 	// addi r30,r3,96
57869: 	ctx.r30.s64 = ctx.r3.s64 + 96;
57870: 	// cmplwi r11,0
57871: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57872: 	// beq 0x82372860
57873: 	if (ctx.cr0.eq) goto loc_82372860;
57874: 	// mr r3,r30
57875: 	ctx.r3.u64 = ctx.r30.u64;
57876: 	// bl 0x82872dfc
57877: 	ctx.lr = 0x82372860;
57878: 	__imp__RtlEnterCriticalSection(ctx, base);
57879: loc_82372860:
57880: 	// lwz r10,128(r31)
57881: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
57882: 	// lwz r11,132(r31)
57883: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 132);
57884: 	// ori r10,r10,4
57885: 	ctx.r10.u64 = ctx.r10.u64 | 4;
57886: 	// addi r11,r11,1

=== POSSIBLE +96/+28 ALIAS in sub_82372830; addi line 57868 harmonyrecomp_recomp.12.cpp:57892 (lines 57864-57920) ===
57864: 	// lbz r11,124(r3)
57865: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57866: 	// mr r31,r3
57867: 	ctx.r31.u64 = ctx.r3.u64;
57868: 	// addi r30,r3,96
57869: 	ctx.r30.s64 = ctx.r3.s64 + 96;
57870: 	// cmplwi r11,0
57871: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57872: 	// beq 0x82372860
57873: 	if (ctx.cr0.eq) goto loc_82372860;
57874: 	// mr r3,r30
57875: 	ctx.r3.u64 = ctx.r30.u64;
57876: 	// bl 0x82872dfc
57877: 	ctx.lr = 0x82372860;
57878: 	__imp__RtlEnterCriticalSection(ctx, base);
57879: loc_82372860:
57880: 	// lwz r10,128(r31)
57881: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
57882: 	// lwz r11,132(r31)
57883: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 132);
57884: 	// ori r10,r10,4
57885: 	ctx.r10.u64 = ctx.r10.u64 | 4;
57886: 	// addi r11,r11,1
57887: 	ctx.r11.s64 = ctx.r11.s64 + 1;
57888: 	// stw r10,128(r31)
57889: 	REX_STORE_U32(ctx.r31.u32 + 128, ctx.r10.u32);
57890: 	// stw r11,132(r31)
57891: 	REX_STORE_U32(ctx.r31.u32 + 132, ctx.r11.u32);
57892: 	// lbz r11,28(r30)
57893: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 28);
57894: 	// cmplwi r11,0
57895: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57896: 	// beq 0x8237288c
57897: 	if (ctx.cr0.eq) goto loc_8237288C;
57898: 	// mr r3,r30
57899: 	ctx.r3.u64 = ctx.r30.u64;
57900: 	// bl 0x82872dec
57901: 	ctx.lr = 0x8237288C;
57902: 	__imp__RtlLeaveCriticalSection(ctx, base);
57903: loc_8237288C:
57904: 	// addi r1,r1,112
57905: 	ctx.r1.s64 = ctx.r1.s64 + 112;
57906: 	// lwz r12,-8(r1)
57907: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
57908: 	// mtlr r12
57909: 	ctx.lr = ctx.r12.u64;
57910: 	// ld r30,-24(r1)
57911: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
57912: 	// ld r31,-16(r1)
57913: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
57914: 	// blr 
57915: 	return;
57916: }
57917: 
57918: DEFINE_REX_FUNC(sub_823728A8) {
57919: 	REX_FUNC_PROLOGUE();
57920: 	uint32_t ea{};

=== DIRECT +124 LOAD CANDIDATE in sub_823728A8 harmonyrecomp_recomp.12.cpp:57933 (lines 57911-57955) ===
57911: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
57912: 	// ld r31,-16(r1)
57913: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
57914: 	// blr 
57915: 	return;
57916: }
57917: 
57918: DEFINE_REX_FUNC(sub_823728A8) {
57919: 	REX_FUNC_PROLOGUE();
57920: 	uint32_t ea{};
57921: 	// mflr r12
57922: 	ctx.r12.u64 = ctx.lr;
57923: 	// stw r12,-8(r1)
57924: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
57925: 	// std r30,-24(r1)
57926: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
57927: 	// std r31,-16(r1)
57928: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
57929: 	// stwu r1,-112(r1)
57930: 	ea = -112 + ctx.r1.u32;
57931: 	REX_STORE_U32(ea, ctx.r1.u32);
57932: 	ctx.r1.u32 = ea;
57933: 	// lbz r11,124(r3)
57934: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57935: 	// mr r31,r3
57936: 	ctx.r31.u64 = ctx.r3.u64;
57937: 	// addi r30,r3,96
57938: 	ctx.r30.s64 = ctx.r3.s64 + 96;
57939: 	// cmplwi r11,0
57940: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57941: 	// beq 0x823728d8
57942: 	if (ctx.cr0.eq) goto loc_823728D8;
57943: 	// mr r3,r30
57944: 	ctx.r3.u64 = ctx.r30.u64;
57945: 	// bl 0x82872dfc
57946: 	ctx.lr = 0x823728D8;
57947: 	__imp__RtlEnterCriticalSection(ctx, base);
57948: loc_823728D8:
57949: 	// lwz r11,132(r31)
57950: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 132);
57951: 	// addic. r11,r11,-1
57952: 	ctx.xer.ca = ctx.r11.u32 > 0;
57953: 	ctx.r11.s64 = ctx.r11.s64 + -1;
57954: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
57955: 	// stw r11,132(r31)

=== POSSIBLE +96/+28 ALIAS in sub_823728A8; addi line 57937 harmonyrecomp_recomp.12.cpp:57970 (lines 57933-58007) ===
57933: 	// lbz r11,124(r3)
57934: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 124);
57935: 	// mr r31,r3
57936: 	ctx.r31.u64 = ctx.r3.u64;
57937: 	// addi r30,r3,96
57938: 	ctx.r30.s64 = ctx.r3.s64 + 96;
57939: 	// cmplwi r11,0
57940: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57941: 	// beq 0x823728d8
57942: 	if (ctx.cr0.eq) goto loc_823728D8;
57943: 	// mr r3,r30
57944: 	ctx.r3.u64 = ctx.r30.u64;
57945: 	// bl 0x82872dfc
57946: 	ctx.lr = 0x823728D8;
57947: 	__imp__RtlEnterCriticalSection(ctx, base);
57948: loc_823728D8:
57949: 	// lwz r11,132(r31)
57950: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 132);
57951: 	// addic. r11,r11,-1
57952: 	ctx.xer.ca = ctx.r11.u32 > 0;
57953: 	ctx.r11.s64 = ctx.r11.s64 + -1;
57954: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
57955: 	// stw r11,132(r31)
57956: 	REX_STORE_U32(ctx.r31.u32 + 132, ctx.r11.u32);
57957: 	// bgt 0x823728fc
57958: 	if (ctx.cr0.gt) goto loc_823728FC;
57959: 	// lwz r11,128(r31)
57960: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
57961: 	// li r10,0
57962: 	ctx.r10.s64 = 0;
57963: 	// rlwinm r11,r11,0,30,28
57964: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFFFFFFFFFB;
57965: 	// stw r10,132(r31)
57966: 	REX_STORE_U32(ctx.r31.u32 + 132, ctx.r10.u32);
57967: 	// stw r11,128(r31)
57968: 	REX_STORE_U32(ctx.r31.u32 + 128, ctx.r11.u32);
57969: loc_823728FC:
57970: 	// lbz r11,28(r30)
57971: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 28);
57972: 	// cmplwi r11,0
57973: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57974: 	// beq 0x82372910
57975: 	if (ctx.cr0.eq) goto loc_82372910;
57976: 	// mr r3,r30
57977: 	ctx.r3.u64 = ctx.r30.u64;
57978: 	// bl 0x82872dec
57979: 	ctx.lr = 0x82372910;
57980: 	__imp__RtlLeaveCriticalSection(ctx, base);
57981: loc_82372910:
57982: 	// addi r1,r1,112
57983: 	ctx.r1.s64 = ctx.r1.s64 + 112;
57984: 	// lwz r12,-8(r1)
57985: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
57986: 	// mtlr r12
57987: 	ctx.lr = ctx.r12.u64;
57988: 	// ld r30,-24(r1)
57989: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
57990: 	// ld r31,-16(r1)
57991: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
57992: 	// blr 
57993: 	return;
57994: }
57995: 
57996: DEFINE_REX_FUNC(sub_82372928) {
57997: 	REX_FUNC_PROLOGUE();
57998: 	uint32_t ea{};
57999: 	// mflr r12
58000: 	ctx.r12.u64 = ctx.lr;
58001: 	// stw r12,-8(r1)
58002: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
58003: 	// stwu r1,-112(r1)
58004: 	ea = -112 + ctx.r1.u32;
58005: 	REX_STORE_U32(ea, ctx.r1.u32);
58006: 	ctx.r1.u32 = ea;
58007: 	// lwz r11,4(r3)

=== DIRECT +124 LOAD CANDIDATE in sub_82374ED0 harmonyrecomp_recomp.13.cpp:836 (lines 814-858) ===
814: 	goto loc_82375410;
815: loc_8237540C:
816: 	// mr r3,r31
817: 	ctx.r3.u64 = ctx.r31.u64;
818: loc_82375410:
819: 	// bl 0x825becc0
820: 	ctx.lr = 0x82375414;
821: 	sub_825BECC0(ctx, base);
822: 	// cmpwi cr6,r26,0
823: 	ctx.cr6.compare<int32_t>(ctx.r26.s32, 0, ctx.xer);
824: 	// blt cr6,0x8237542c
825: 	if (ctx.cr6.lt) goto loc_8237542C;
826: 	// mr r5,r23
827: 	ctx.r5.u64 = ctx.r23.u64;
828: 	// mr r4,r24
829: 	ctx.r4.u64 = ctx.r24.u64;
830: 	// mr r3,r26
831: 	ctx.r3.u64 = ctx.r26.u64;
832: 	// bl 0x82250ad8
833: 	ctx.lr = 0x8237542C;
834: 	sub_82250AD8(ctx, base);
835: loc_8237542C:
836: 	// lwz r11,124(r28)
837: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 124);
838: 	// cmplwi cr6,r11,0
839: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
840: 	// beq cr6,0x82374eec
841: 	if (ctx.cr6.eq) goto loc_82374EEC;
842: 	// li r5,0
843: 	ctx.r5.s64 = 0;
844: 	// lwz r3,44(r27)
845: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 44);
846: 	// li r4,24
847: 	ctx.r4.s64 = 24;
848: 	// bl 0x825fc4b0
849: 	ctx.lr = 0x82375448;
850: 	sub_825FC4B0(ctx, base);
851: 	// cmplwi r3,0
852: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
853: 	// beq 0x82375484
854: 	if (ctx.cr0.eq) goto loc_82375484;
855: 	// li r11,535
856: 	ctx.r11.s64 = 535;
857: 	// lwz r10,4(r28)
858: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);

=== DIRECT +124 LOAD CANDIDATE in sub_82374ED0 harmonyrecomp_recomp.13.cpp:859 (lines 837-881) ===
837: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 124);
838: 	// cmplwi cr6,r11,0
839: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
840: 	// beq cr6,0x82374eec
841: 	if (ctx.cr6.eq) goto loc_82374EEC;
842: 	// li r5,0
843: 	ctx.r5.s64 = 0;
844: 	// lwz r3,44(r27)
845: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 44);
846: 	// li r4,24
847: 	ctx.r4.s64 = 24;
848: 	// bl 0x825fc4b0
849: 	ctx.lr = 0x82375448;
850: 	sub_825FC4B0(ctx, base);
851: 	// cmplwi r3,0
852: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
853: 	// beq 0x82375484
854: 	if (ctx.cr0.eq) goto loc_82375484;
855: 	// li r11,535
856: 	ctx.r11.s64 = 535;
857: 	// lwz r10,4(r28)
858: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
859: 	// lwz r9,124(r28)
860: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r28.u32 + 124);
861: 	// lis r8,-32226
862: 	ctx.r8.s64 = -2111963136;
863: 	// lwz r7,44(r28)
864: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
865: 	// stw r11,4(r3)
866: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r11.u32);
867: 	// addi r11,r8,22424
868: 	ctx.r11.s64 = ctx.r8.s64 + 22424;
869: 	// stw r31,16(r3)
870: 	REX_STORE_U32(ctx.r3.u32 + 16, ctx.r31.u32);
871: 	// stw r11,0(r3)
872: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
873: 	// stw r10,8(r3)
874: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r10.u32);
875: 	// stw r9,12(r3)
876: 	REX_STORE_U32(ctx.r3.u32 + 12, ctx.r9.u32);
877: 	// stw r7,20(r3)
878: 	REX_STORE_U32(ctx.r3.u32 + 20, ctx.r7.u32);
879: 	// b 0x82375488
880: 	goto loc_82375488;
881: loc_82375484:

=== DIRECT +124 LOAD CANDIDATE in sub_823772F0 harmonyrecomp_recomp.13.cpp:5662 (lines 5640-5684) ===
5640: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 100);
5641: 	// li r31,0
5642: 	ctx.r31.s64 = 0;
5643: 	// cmplwi cr6,r28,1
5644: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 1, ctx.xer);
5645: 	// blt cr6,0x8237737c
5646: 	if (ctx.cr6.lt) goto loc_8237737C;
5647: 	// bne cr6,0x823773b0
5648: 	if (!ctx.cr6.eq) goto loc_823773B0;
5649: 	// cmpwi cr6,r10,3
5650: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 3, ctx.xer);
5651: 	// beq cr6,0x8237735c
5652: 	if (ctx.cr6.eq) goto loc_8237735C;
5653: 	// cmpwi cr6,r10,2
5654: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 2, ctx.xer);
5655: 	// bne cr6,0x823773b0
5656: 	if (!ctx.cr6.eq) goto loc_823773B0;
5657: loc_8237735C:
5658: 	// lwz r10,120(r11)
5659: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 120);
5660: 	// stw r10,0(r30)
5661: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r10.u32);
5662: 	// lwz r10,124(r11)
5663: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
5664: 	// stw r10,4(r30)
5665: 	REX_STORE_U32(ctx.r30.u32 + 4, ctx.r10.u32);
5666: 	// lwz r10,128(r11)
5667: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 128);
5668: 	// stw r10,0(r29)
5669: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r10.u32);
5670: 	// lwz r10,132(r11)
5671: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 132);
5672: 	// b 0x823773a8
5673: 	goto loc_823773A8;
5674: loc_8237737C:
5675: 	// cmpwi cr6,r10,1
5676: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 1, ctx.xer);
5677: 	// beq cr6,0x8237738c
5678: 	if (ctx.cr6.eq) goto loc_8237738C;
5679: 	// cmpwi cr6,r10,2
5680: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 2, ctx.xer);
5681: 	// bne cr6,0x823773b0
5682: 	if (!ctx.cr6.eq) goto loc_823773B0;
5683: loc_8237738C:
5684: 	// lwz r10,104(r11)

=== DIRECT +124 LOAD CANDIDATE in sub_82379C78 harmonyrecomp_recomp.13.cpp:12699 (lines 12677-12721) ===
12677: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 304);
12678: 	ctx.f11.f64 = double(temp.f32);
12679: 	// stfs f11,132(r1)
12680: 	temp.f32 = float(ctx.f11.f64);
12681: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
12682: 	// lfs f13,224(r1)
12683: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 224);
12684: 	ctx.f13.f64 = double(temp.f32);
12685: 	// stfs f13,128(r1)
12686: 	temp.f32 = float(ctx.f13.f64);
12687: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
12688: 	// ld r11,128(r1)
12689: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 128);
12690: 	// std r11,88(r1)
12691: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.r11.u64);
12692: 	// bne cr6,0x8237a0ac
12693: 	if (!ctx.cr6.eq) goto loc_8237A0AC;
12694: 	// mr r11,r23
12695: 	ctx.r11.u64 = ctx.r23.u64;
12696: 	// b 0x8237a0b8
12697: 	goto loc_8237A0B8;
12698: loc_8237A0AC:
12699: 	// lwz r11,124(r1)
12700: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
12701: 	// subf r11,r24,r11
12702: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r24.u64;
12703: 	// srawi r11,r11,4
12704: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0xF) != 0);
12705: 	ctx.r11.s64 = ctx.r11.s32 >> 4;
12706: loc_8237A0B8:
12707: 	// subf r10,r24,r28
12708: 	ctx.r10.u64 = ctx.r28.u64 - ctx.r24.u64;
12709: 	// srawi r10,r10,4
12710: 	ctx.xer.ca = (ctx.r10.s32 < 0) & ((ctx.r10.u32 & 0xF) != 0);
12711: 	ctx.r10.s64 = ctx.r10.s32 >> 4;
12712: 	// cmplw cr6,r10,r11
12713: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
12714: 	// bge cr6,0x8237a100
12715: 	if (!ctx.cr6.lt) goto loc_8237A100;
12716: 	// cmplwi cr6,r28,0
12717: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 0, ctx.xer);
12718: 	// beq cr6,0x8237a0f4
12719: 	if (ctx.cr6.eq) goto loc_8237A0F4;
12720: 	// addi r11,r1,80
12721: 	ctx.r11.s64 = ctx.r1.s64 + 80;

=== DIRECT +124 LOAD CANDIDATE in sub_82381638 harmonyrecomp_recomp.13.cpp:31128 (lines 31106-31150) ===
31106: 	// lfs f0,-1908(r11)
31107: 	ctx.fpscr.disableFlushMode();
31108: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -1908);
31109: 	ctx.f0.f64 = double(temp.f32);
31110: 	// stfs f0,12(r30)
31111: 	temp.f32 = float(ctx.f0.f64);
31112: 	REX_STORE_U32(ctx.r30.u32 + 12, temp.u32);
31113: 	// stw r9,228(r31)
31114: 	REX_STORE_U32(ctx.r31.u32 + 228, ctx.r9.u32);
31115: 	// b 0x82381b94
31116: 	goto loc_82381B94;
31117: loc_823816D8:
31118: 	// lbz r11,240(r31)
31119: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 240);
31120: 	// cmplwi r11,0
31121: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
31122: 	// beq 0x82381b94
31123: 	if (ctx.cr0.eq) goto loc_82381B94;
31124: 	// lwz r11,0(r31)
31125: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
31126: 	// mr r3,r31
31127: 	ctx.r3.u64 = ctx.r31.u64;
31128: 	// lwz r11,124(r11)
31129: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
31130: 	// mtctr r11
31131: 	ctx.ctr.u64 = ctx.r11.u64;
31132: 	// bctrl 
31133: 	ctx.lr = 0x823816F8;
31134: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
31135: 	// lwz r11,292(r31)
31136: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 292);
31137: 	// li r3,264
31138: 	ctx.r3.s64 = 264;
31139: 	// cmplwi cr6,r11,1
31140: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 1, ctx.xer);
31141: 	// beq cr6,0x82381728
31142: 	if (ctx.cr6.eq) goto loc_82381728;
31143: 	// cmplwi cr6,r11,2
31144: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 2, ctx.xer);
31145: 	// beq cr6,0x82381720
31146: 	if (ctx.cr6.eq) goto loc_82381720;
31147: 	// cmplwi cr6,r11,3
31148: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 3, ctx.xer);
31149: 	// bne cr6,0x8238172c
31150: 	if (!ctx.cr6.eq) goto loc_8238172C;

=== DIRECT +124 LOAD CANDIDATE in sub_82386328 harmonyrecomp_recomp.13.cpp:43151 (lines 43129-43173) ===
43129: 	REX_STORE_U32(ea, ctx.r1.u32);
43130: 	ctx.r1.u32 = ea;
43131: 	// lis r11,-32226
43132: 	ctx.r11.s64 = -2111963136;
43133: 	// lwz r9,268(r3)
43134: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r3.u32 + 268);
43135: 	// lfs f0,272(r3)
43136: 	ctx.fpscr.disableFlushMode();
43137: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + 272);
43138: 	ctx.f0.f64 = double(temp.f32);
43139: 	// lis r10,-32240
43140: 	ctx.r10.s64 = -2112880640;
43141: 	// addi r25,r11,-8400
43142: 	ctx.r25.s64 = ctx.r11.s64 + -8400;
43143: 	// fctiwz f0,f0
43144: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
43145: 	// rlwinm r9,r9,3,0,28
43146: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 3) & 0xFFFFFFF8;
43147: 	// stfd f0,120(r1)
43148: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
43149: 	// addi r11,r25,-28264
43150: 	ctx.r11.s64 = ctx.r25.s64 + -28264;
43151: 	// lwz r28,124(r1)
43152: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
43153: 	// addi r29,r10,12484
43154: 	ctx.r29.s64 = ctx.r10.s64 + 12484;
43155: 	// lfs f13,276(r3)
43156: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + 276);
43157: 	ctx.f13.f64 = double(temp.f32);
43158: 	// addi r11,r11,1
43159: 	ctx.r11.s64 = ctx.r11.s64 + 1;
43160: 	// fctiwz f13,f13
43161: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
43162: 	// lwz r8,260(r3)
43163: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r3.u32 + 260);
43164: 	// stfd f13,128(r1)
43165: 	REX_STORE_U64(ctx.r1.u32 + 128, ctx.f13.u64);
43166: 	// li r10,0
43167: 	ctx.r10.s64 = 0;
43168: 	// lwz r27,132(r1)
43169: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r1.u32 + 132);
43170: 	// mr r30,r3
43171: 	ctx.r30.u64 = ctx.r3.u64;
43172: 	// lfs f0,2408(r29)
43173: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 2408);

=== DIRECT +124 LOAD CANDIDATE in sub_8238E498 harmonyrecomp_recomp.14.cpp:252 (lines 230-274) ===
230: 	// bl 0x823c37d0
231: 	ctx.lr = 0x8238E610;
232: 	sub_823C37D0(ctx, base);
233: 	// mr r10,r3
234: 	ctx.r10.u64 = ctx.r3.u64;
235: loc_8238E614:
236: 	// lis r11,-32225
237: 	ctx.r11.s64 = -2111897600;
238: 	// lfs f14,-2408(r23)
239: 	ctx.fpscr.disableFlushMode();
240: 	temp.u32 = REX_LOAD_U32(ctx.r23.u32 + -2408);
241: 	ctx.f14.f64 = double(temp.f32);
242: 	// clrlwi. r10,r10,24
243: 	ctx.r10.u64 = ctx.r10.u32 & 0xFF;
244: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
245: 	// lfs f15,-6280(r11)
246: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -6280);
247: 	ctx.f15.f64 = double(temp.f32);
248: 	// beq 0x8238ec58
249: 	if (ctx.cr0.eq) goto loc_8238EC58;
250: 	// addi r11,r1,96
251: 	ctx.r11.s64 = ctx.r1.s64 + 96;
252: 	// lfs f13,124(r1)
253: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
254: 	ctx.f13.f64 = double(temp.f32);
255: 	// addi r10,r1,96
256: 	ctx.r10.s64 = ctx.r1.s64 + 96;
257: 	// stfs f13,108(r1)
258: 	temp.f32 = float(ctx.f13.f64);
259: 	REX_STORE_U32(ctx.r1.u32 + 108, temp.u32);
260: 	// addi r9,r1,96
261: 	ctx.r9.s64 = ctx.r1.s64 + 96;
262: 	// stfs f13,104(r1)
263: 	temp.f32 = float(ctx.f13.f64);
264: 	REX_STORE_U32(ctx.r1.u32 + 104, temp.u32);
265: 	// stfs f13,100(r1)
266: 	temp.f32 = float(ctx.f13.f64);
267: 	REX_STORE_U32(ctx.r1.u32 + 100, temp.u32);
268: 	// addi r8,r1,80
269: 	ctx.r8.s64 = ctx.r1.s64 + 80;
270: 	// stfs f13,96(r1)
271: 	temp.f32 = float(ctx.f13.f64);
272: 	REX_STORE_U32(ctx.r1.u32 + 96, temp.u32);
273: 	// mr r3,r27
274: 	ctx.r3.u64 = ctx.r27.u64;

=== DIRECT +124 LOAD CANDIDATE in sub_8239D2B8 harmonyrecomp_recomp.14.cpp:37300 (lines 37278-37322) ===
37278: 	temp.f32 = float(ctx.f0.f64);
37279: 	REX_STORE_U32(ctx.r31.u32 + 232, temp.u32);
37280: 	// fcmpu cr6,f0,f13
37281: 	ctx.cr6.compare(ctx.f0.f64, ctx.f13.f64);
37282: 	// blt cr6,0x8239d40c
37283: 	if (ctx.cr6.lt) goto loc_8239D40C;
37284: loc_8239D404:
37285: 	// li r11,1
37286: 	ctx.r11.s64 = 1;
37287: 	// stb r11,324(r31)
37288: 	REX_STORE_U8(ctx.r31.u32 + 324, ctx.r11.u8);
37289: loc_8239D40C:
37290: 	// lbz r11,324(r31)
37291: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 324);
37292: 	// cmplwi r11,0
37293: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
37294: 	// beq 0x8239d620
37295: 	if (ctx.cr0.eq) goto loc_8239D620;
37296: 	// lwz r11,0(r31)
37297: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
37298: 	// mr r3,r31
37299: 	ctx.r3.u64 = ctx.r31.u64;
37300: 	// lwz r11,124(r11)
37301: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
37302: 	// mtctr r11
37303: 	ctx.ctr.u64 = ctx.r11.u64;
37304: 	// bctrl 
37305: 	ctx.lr = 0x8239D42C;
37306: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
37307: 	// li r10,3
37308: 	ctx.r10.s64 = 3;
37309: loc_8239D430:
37310: 	// lis r11,-32240
37311: 	ctx.r11.s64 = -2112880640;
37312: 	// stw r10,228(r31)
37313: 	REX_STORE_U32(ctx.r31.u32 + 228, ctx.r10.u32);
37314: 	// lfs f0,12484(r11)
37315: 	ctx.fpscr.disableFlushMode();
37316: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12484);
37317: 	ctx.f0.f64 = double(temp.f32);
37318: 	// stfs f0,232(r31)
37319: 	temp.f32 = float(ctx.f0.f64);
37320: 	REX_STORE_U32(ctx.r31.u32 + 232, temp.u32);
37321: 	// stfs f0,276(r31)
37322: 	temp.f32 = float(ctx.f0.f64);

=== DIRECT +124 LOAD CANDIDATE in sub_823AEBF8 harmonyrecomp_recomp.15.cpp:15749 (lines 15727-15771) ===
15727: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r1.u32 + 136);
15728: 	// stfs f30,216(r1)
15729: 	temp.f32 = float(ctx.f30.f64);
15730: 	REX_STORE_U32(ctx.r1.u32 + 216, temp.u32);
15731: 	// stw r10,116(r3)
15732: 	REX_STORE_U32(ctx.r3.u32 + 116, ctx.r10.u32);
15733: 	// stfs f31,140(r1)
15734: 	temp.f32 = float(ctx.f31.f64);
15735: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
15736: 	// stw r9,120(r3)
15737: 	REX_STORE_U32(ctx.r3.u32 + 120, ctx.r9.u32);
15738: 	// stw r8,124(r3)
15739: 	REX_STORE_U32(ctx.r3.u32 + 124, ctx.r8.u32);
15740: 	// stfs f30,220(r1)
15741: 	temp.f32 = float(ctx.f30.f64);
15742: 	REX_STORE_U32(ctx.r1.u32 + 220, temp.u32);
15743: 	// sth r25,72(r3)
15744: 	REX_STORE_U16(ctx.r3.u32 + 72, ctx.r25.u16);
15745: 	// stw r6,136(r5)
15746: 	REX_STORE_U32(ctx.r5.u32 + 136, ctx.r6.u32);
15747: 	// lwz r4,120(r1)
15748: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 120);
15749: 	// lwz r31,124(r1)
15750: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
15751: 	// lwz r29,128(r1)
15752: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r1.u32 + 128);
15753: 	// lwz r21,184(r1)
15754: 	ctx.r21.u64 = REX_LOAD_U32(ctx.r1.u32 + 184);
15755: 	// lwz r8,220(r1)
15756: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 220);
15757: 	// stw r4,16(r5)
15758: 	REX_STORE_U32(ctx.r5.u32 + 16, ctx.r4.u32);
15759: 	// stw r31,20(r5)
15760: 	REX_STORE_U32(ctx.r5.u32 + 20, ctx.r31.u32);
15761: 	// stw r29,24(r5)
15762: 	REX_STORE_U32(ctx.r5.u32 + 24, ctx.r29.u32);
15763: 	// stw r21,56(r5)
15764: 	REX_STORE_U32(ctx.r5.u32 + 56, ctx.r21.u32);
15765: 	// stw r7,104(r5)
15766: 	REX_STORE_U32(ctx.r5.u32 + 104, ctx.r7.u32);
15767: 	// stw r8,100(r5)
15768: 	REX_STORE_U32(ctx.r5.u32 + 100, ctx.r8.u32);
15769: 	// lwz r11,144(r1)
15770: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 144);
15771: 	// lwz r10,192(r1)

=== DIRECT +124 LOAD CANDIDATE in sub_823BD540 harmonyrecomp_recomp.15.cpp:51448 (lines 51426-51470) ===
51426: 	simde_mm_store_si128((simde__m128i*)ctx.v61.u32, simde_mm_unpacklo_epi32(simde_mm_load_si128((simde__m128i*)ctx.v13.u32), simde_mm_load_si128((simde__m128i*)ctx.v8.u32)));
51427: 	// vmrglw128 v60,v9,v0
51428: 	simde_mm_store_si128((simde__m128i*)ctx.v60.u32, simde_mm_unpacklo_epi32(simde_mm_load_si128((simde__m128i*)ctx.v0.u32), simde_mm_load_si128((simde__m128i*)ctx.v9.u32)));
51429: 	// vmrghw128 v59,v63,v62
51430: 	simde_mm_store_si128((simde__m128i*)ctx.v59.u32, simde_mm_unpackhi_epi32(simde_mm_load_si128((simde__m128i*)ctx.v62.u32), simde_mm_load_si128((simde__m128i*)ctx.v63.u32)));
51431: 	// vmrglw128 v63,v63,v62
51432: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u32, simde_mm_unpacklo_epi32(simde_mm_load_si128((simde__m128i*)ctx.v62.u32), simde_mm_load_si128((simde__m128i*)ctx.v63.u32)));
51433: 	// vmrghw128 v62,v61,v60
51434: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u32, simde_mm_unpackhi_epi32(simde_mm_load_si128((simde__m128i*)ctx.v60.u32), simde_mm_load_si128((simde__m128i*)ctx.v61.u32)));
51435: 	// stvx128 v59,r0,r7
51436: 	ea = (ctx.r7.u32) & ~0xF;
51437: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v59.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
51438: 	// stvx128 v63,r0,r11
51439: 	ea = (ctx.r11.u32) & ~0xF;
51440: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
51441: 	// stvx128 v62,r0,r10
51442: 	ea = (ctx.r10.u32) & ~0xF;
51443: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v62.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
51444: 	// lfs f13,108(r1)
51445: 	ctx.fpscr.disableFlushModeUnconditional();
51446: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 108);
51447: 	ctx.f13.f64 = double(temp.f32);
51448: 	// lfs f12,124(r1)
51449: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
51450: 	ctx.f12.f64 = double(temp.f32);
51451: 	// lfs f0,140(r1)
51452: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 140);
51453: 	ctx.f0.f64 = double(temp.f32);
51454: 	// stfs f0,88(r1)
51455: 	temp.f32 = float(ctx.f0.f64);
51456: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
51457: 	// stfs f12,84(r1)
51458: 	temp.f32 = float(ctx.f12.f64);
51459: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
51460: 	// stfs f13,80(r1)
51461: 	temp.f32 = float(ctx.f13.f64);
51462: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
51463: 	// lwz r11,8(r9)
51464: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + 8);
51465: 	// lwz r10,12(r9)
51466: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r9.u32 + 12);
51467: 	// lwz r8,0(r9)
51468: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r9.u32 + 0);
51469: 	// lwz r9,4(r9)
51470: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r9.u32 + 4);

=== DIRECT +124 LOAD CANDIDATE in sub_823C5098 harmonyrecomp_recomp.16.cpp:7335 (lines 7313-7357) ===
7313: 	// lwzx r30,r11,r10
7314: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
7315: 	// lwz r23,116(r1)
7316: 	ctx.r23.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
7317: 	// lwz r31,4(r30)
7318: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
7319: loc_823C5154:
7320: 	// lwz r11,8(r30)
7321: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
7322: 	// cmplw cr6,r31,r11
7323: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r11.u32, ctx.xer);
7324: 	// beq cr6,0x823c51b4
7325: 	if (ctx.cr6.eq) goto loc_823C51B4;
7326: 	// cmplwi cr6,r23,0
7327: 	ctx.cr6.compare<uint32_t>(ctx.r23.u32, 0, ctx.xer);
7328: 	// bne cr6,0x823c5170
7329: 	if (!ctx.cr6.eq) goto loc_823C5170;
7330: 	// mr r11,r24
7331: 	ctx.r11.u64 = ctx.r24.u64;
7332: 	// b 0x823c5178
7333: 	goto loc_823C5178;
7334: loc_823C5170:
7335: 	// lwz r11,124(r1)
7336: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
7337: 	// subf r11,r23,r11
7338: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r23.u64;
7339: loc_823C5178:
7340: 	// subf r10,r23,r4
7341: 	ctx.r10.u64 = ctx.r4.u64 - ctx.r23.u64;
7342: 	// cmplw cr6,r10,r11
7343: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
7344: 	// bge cr6,0x823c5198
7345: 	if (!ctx.cr6.lt) goto loc_823C5198;
7346: 	// lbz r11,0(r31)
7347: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 0);
7348: 	// stb r11,0(r4)
7349: 	REX_STORE_U8(ctx.r4.u32 + 0, ctx.r11.u8);
7350: 	// addi r4,r4,1
7351: 	ctx.r4.s64 = ctx.r4.s64 + 1;
7352: 	// stw r4,120(r1)
7353: 	REX_STORE_U32(ctx.r1.u32 + 120, ctx.r4.u32);
7354: 	// b 0x823c51ac
7355: 	goto loc_823C51AC;
7356: loc_823C5198:
7357: 	// mr r5,r31

=== DIRECT +124 LOAD CANDIDATE in sub_823C5098 harmonyrecomp_recomp.16.cpp:7385 (lines 7363-7407) ===
7363: 	sub_823C6368(ctx, base);
7364: 	// lwz r4,120(r1)
7365: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 120);
7366: 	// lwz r23,116(r1)
7367: 	ctx.r23.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
7368: loc_823C51AC:
7369: 	// addi r31,r31,1
7370: 	ctx.r31.s64 = ctx.r31.s64 + 1;
7371: 	// b 0x823c5154
7372: 	goto loc_823C5154;
7373: loc_823C51B4:
7374: 	// cmplwi cr6,r23,0
7375: 	ctx.cr6.compare<uint32_t>(ctx.r23.u32, 0, ctx.xer);
7376: 	// stb r24,80(r1)
7377: 	REX_STORE_U8(ctx.r1.u32 + 80, ctx.r24.u8);
7378: 	// bne cr6,0x823c51c8
7379: 	if (!ctx.cr6.eq) goto loc_823C51C8;
7380: 	// mr r11,r24
7381: 	ctx.r11.u64 = ctx.r24.u64;
7382: 	// b 0x823c51d0
7383: 	goto loc_823C51D0;
7384: loc_823C51C8:
7385: 	// lwz r11,124(r1)
7386: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
7387: 	// subf r11,r23,r11
7388: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r23.u64;
7389: loc_823C51D0:
7390: 	// subf r10,r23,r4
7391: 	ctx.r10.u64 = ctx.r4.u64 - ctx.r23.u64;
7392: 	// cmplw cr6,r10,r11
7393: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
7394: 	// bge cr6,0x823c51e8
7395: 	if (!ctx.cr6.lt) goto loc_823C51E8;
7396: 	// stb r24,0(r4)
7397: 	REX_STORE_U8(ctx.r4.u32 + 0, ctx.r24.u8);
7398: 	// addi r26,r4,1
7399: 	ctx.r26.s64 = ctx.r4.s64 + 1;
7400: 	// b 0x823c51fc
7401: 	goto loc_823C51FC;
7402: loc_823C51E8:
7403: 	// addi r5,r1,80
7404: 	ctx.r5.s64 = ctx.r1.s64 + 80;
7405: 	// addi r3,r1,112
7406: 	ctx.r3.s64 = ctx.r1.s64 + 112;
7407: 	// bl 0x823c6368

=== DIRECT +124 LOAD CANDIDATE in sub_823D13F8 harmonyrecomp_recomp.16.cpp:37056 (lines 37034-37078) ===
37034: 	REX_STORE_U32(ea, ctx.r1.u32);
37035: 	ctx.r1.u32 = ea;
37036: 	// mr r31,r3
37037: 	ctx.r31.u64 = ctx.r3.u64;
37038: 	// mr r28,r4
37039: 	ctx.r28.u64 = ctx.r4.u64;
37040: 	// mr r27,r5
37041: 	ctx.r27.u64 = ctx.r5.u64;
37042: 	// mr r29,r7
37043: 	ctx.r29.u64 = ctx.r7.u64;
37044: 	// cmpwi cr6,r4,0
37045: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
37046: 	// blt cr6,0x823d15a0
37047: 	if (ctx.cr6.lt) goto loc_823D15A0;
37048: 	// lwz r9,140(r3)
37049: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r3.u32 + 140);
37050: 	// lbz r11,44(r9)
37051: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r9.u32 + 44);
37052: 	// cmpw cr6,r4,r11
37053: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, ctx.r11.s32, ctx.xer);
37054: 	// bge cr6,0x823d15a0
37055: 	if (!ctx.cr6.lt) goto loc_823D15A0;
37056: 	// lwz r11,124(r3)
37057: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 124);
37058: 	// cmpw cr6,r11,r4
37059: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r4.s32, ctx.xer);
37060: 	// beq cr6,0x823d1474
37061: 	if (ctx.cr6.eq) goto loc_823D1474;
37062: 	// lwz r11,164(r3)
37063: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 164);
37064: 	// cmpwi cr6,r4,0
37065: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 0, ctx.xer);
37066: 	// stw r4,124(r3)
37067: 	REX_STORE_U32(ctx.r3.u32 + 124, ctx.r4.u32);
37068: 	// ble cr6,0x823d1460
37069: 	if (!ctx.cr6.gt) goto loc_823D1460;
37070: 	// mtctr r4
37071: 	ctx.ctr.u64 = ctx.r4.u64;
37072: loc_823D144C:
37073: 	// lbz r10,0(r11)
37074: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
37075: 	// mulli r10,r10,3
37076: 	ctx.r10.s64 = static_cast<int64_t>(ctx.r10.u64 * static_cast<uint64_t>(3));
37077: 	// add r11,r10,r11
37078: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;

=== DIRECT +124 LOAD CANDIDATE in sub_823D2648 harmonyrecomp_recomp.16.cpp:39838 (lines 39816-39860) ===
39816: 	// sth r28,120(r1)
39817: 	REX_STORE_U16(ctx.r1.u32 + 120, ctx.r28.u16);
39818: 	// sth r26,122(r1)
39819: 	REX_STORE_U16(ctx.r1.u32 + 122, ctx.r26.u16);
39820: 	// sth r24,126(r1)
39821: 	REX_STORE_U16(ctx.r1.u32 + 126, ctx.r24.u16);
39822: 	// b 0x823d2718
39823: 	goto loc_823D2718;
39824: loc_823D26F4:
39825: 	// addi r6,r1,120
39826: 	ctx.r6.s64 = ctx.r1.s64 + 120;
39827: 	// mr r5,r29
39828: 	ctx.r5.u64 = ctx.r29.u64;
39829: 	// mr r4,r22
39830: 	ctx.r4.u64 = ctx.r22.u64;
39831: 	// mr r3,r31
39832: 	ctx.r3.u64 = ctx.r31.u64;
39833: 	// bl 0x823d17d0
39834: 	ctx.lr = 0x823D2708;
39835: 	sub_823D17D0(ctx, base);
39836: 	// lhz r24,126(r1)
39837: 	ctx.r24.u64 = REX_LOAD_U16(ctx.r1.u32 + 126);
39838: 	// lhz r23,124(r1)
39839: 	ctx.r23.u64 = REX_LOAD_U16(ctx.r1.u32 + 124);
39840: 	// lhz r26,122(r1)
39841: 	ctx.r26.u64 = REX_LOAD_U16(ctx.r1.u32 + 122);
39842: 	// lhz r28,120(r1)
39843: 	ctx.r28.u64 = REX_LOAD_U16(ctx.r1.u32 + 120);
39844: loc_823D2718:
39845: 	// lbz r11,164(r31)
39846: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 164);
39847: 	// cmplwi r11,0
39848: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
39849: 	// bne 0x823d2738
39850: 	if (!ctx.cr0.eq) goto loc_823D2738;
39851: 	// lwz r11,160(r31)
39852: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 160);
39853: 	// cmplwi cr6,r11,0
39854: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
39855: 	// beq cr6,0x823d2738
39856: 	if (ctx.cr6.eq) goto loc_823D2738;
39857: 	// mr r30,r11
39858: 	ctx.r30.u64 = ctx.r11.u64;
39859: 	// b 0x823d2770
39860: 	goto loc_823D2770;

=== DIRECT +124 LOAD CANDIDATE in sub_823D46C8 harmonyrecomp_recomp.16.cpp:44768 (lines 44746-44790) ===
44746: 	// stw r21,0(r27)
44747: 	REX_STORE_U32(ctx.r27.u32 + 0, ctx.r21.u32);
44748: loc_823D4834:
44749: 	// lhz r6,126(r1)
44750: 	ctx.r6.u64 = REX_LOAD_U16(ctx.r1.u32 + 126);
44751: 	// rlwinm. r9,r26,0,30,30
44752: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r26.u32 | (ctx.r26.u64 << 32), 0) & 0x2;
44753: 	ctx.cr0.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
44754: 	// std r6,80(r1)
44755: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r6.u64);
44756: 	// clrlwi r10,r26,24
44757: 	ctx.r10.u64 = ctx.r26.u32 & 0xFF;
44758: 	// lha r8,120(r1)
44759: 	ctx.r8.s64 = int16_t(REX_LOAD_U16(ctx.r1.u32 + 120));
44760: 	// lha r11,33(r28)
44761: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r28.u32 + 33));
44762: 	// lha r7,116(r25)
44763: 	ctx.r7.s64 = int16_t(REX_LOAD_U16(ctx.r25.u32 + 116));
44764: 	// subf r11,r11,r8
44765: 	ctx.r11.u64 = ctx.r8.u64 - ctx.r11.u64;
44766: 	// subf r11,r7,r11
44767: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r7.u64;
44768: 	// lhz r5,124(r1)
44769: 	ctx.r5.u64 = REX_LOAD_U16(ctx.r1.u32 + 124);
44770: 	// lfd f0,80(r1)
44771: 	ctx.fpscr.disableFlushMode();
44772: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
44773: 	// mr r8,r6
44774: 	ctx.r8.u64 = ctx.r6.u64;
44775: 	// extsw r11,r11
44776: 	ctx.r11.s64 = ctx.r11.s32;
44777: 	// fcfid f0,f0
44778: 	ctx.f0.f64 = double(ctx.f0.s64);
44779: 	// std r11,80(r1)
44780: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
44781: 	// lfd f13,80(r1)
44782: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
44783: 	// std r5,80(r1)
44784: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r5.u64);
44785: 	// lfd f12,80(r1)
44786: 	ctx.f12.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
44787: 	// fcfid f12,f12
44788: 	ctx.f12.f64 = double(ctx.f12.s64);
44789: 	// mr r11,r5
44790: 	ctx.r11.u64 = ctx.r5.u64;

=== DIRECT +124 LOAD CANDIDATE in sub_823DA700 harmonyrecomp_recomp.16.cpp:59693 (lines 59671-59715) ===
59671: 	// lis r10,-32228
59672: 	ctx.r10.s64 = -2112094208;
59673: 	// lwz r3,0(r11)
59674: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
59675: 	// lfs f28,26568(r10)
59676: 	ctx.fpscr.disableFlushMode();
59677: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 26568);
59678: 	ctx.f28.f64 = double(temp.f32);
59679: 	// lwz r11,0(r3)
59680: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
59681: 	// lwz r10,4(r3)
59682: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
59683: 	// lwz r11,16(r11)
59684: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
59685: 	// lfs f0,48(r10)
59686: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 48);
59687: 	ctx.f0.f64 = double(temp.f32);
59688: 	// lwz r30,120(r10)
59689: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r10.u32 + 120);
59690: 	// lfs f13,52(r10)
59691: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 52);
59692: 	ctx.f13.f64 = double(temp.f32);
59693: 	// lwz r28,124(r10)
59694: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r10.u32 + 124);
59695: 	// fmuls f25,f0,f28
59696: 	ctx.f25.f64 = double(float(ctx.f0.f64 * ctx.f28.f64));
59697: 	// fmuls f24,f13,f28
59698: 	ctx.f24.f64 = double(float(ctx.f13.f64 * ctx.f28.f64));
59699: 	// mtctr r11
59700: 	ctx.ctr.u64 = ctx.r11.u64;
59701: 	// bctrl 
59702: 	ctx.lr = 0x823DA760;
59703: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
59704: 	// lwz r11,16(r29)
59705: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 16);
59706: 	// fmuls f26,f1,f28
59707: 	ctx.fpscr.disableFlushMode();
59708: 	ctx.f26.f64 = double(float(ctx.f1.f64 * ctx.f28.f64));
59709: 	// lwz r3,0(r11)
59710: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
59711: 	// lwz r11,0(r3)
59712: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
59713: 	// lwz r11,20(r11)
59714: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 20);
59715: 	// mtctr r11

=== DIRECT +124 LOAD CANDIDATE in sub_823E4428 harmonyrecomp_recomp.17.cpp:15676 (lines 15654-15698) ===
15654: 	// lbz r11,4039(r3)
15655: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15656: 	// cmplwi r11,0
15657: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15658: 	// beq 0x823e444c
15659: 	if (ctx.cr0.eq) goto loc_823E444C;
15660: 	// li r3,0
15661: 	ctx.r3.s64 = 0;
15662: 	// b 0x823e4454
15663: 	goto loc_823E4454;
15664: loc_823E444C:
15665: 	// bl 0x82223348
15666: 	ctx.lr = 0x823E4450;
15667: 	sub_82223348(ctx, base);
15668: 	// lbz r3,4033(r3)
15669: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
15670: loc_823E4454:
15671: 	// addi r4,r1,96
15672: 	ctx.r4.s64 = ctx.r1.s64 + 96;
15673: 	// bl 0x8245d9a0
15674: 	ctx.lr = 0x823E445C;
15675: 	sub_8245D9A0(ctx, base);
15676: 	// lfs f0,124(r1)
15677: 	ctx.fpscr.disableFlushMode();
15678: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
15679: 	ctx.f0.f64 = double(temp.f32);
15680: 	// fctiwz f0,f0
15681: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
15682: 	// stfd f0,80(r1)
15683: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
15684: 	// lwz r3,84(r1)
15685: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
15686: 	// addi r1,r1,432
15687: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15688: 	// lwz r12,-8(r1)
15689: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15690: 	// mtlr r12
15691: 	ctx.lr = ctx.r12.u64;
15692: 	// blr 
15693: 	return;
15694: }
15695: 
15696: DEFINE_REX_FUNC(sub_823E4480) {
15697: 	REX_FUNC_PROLOGUE();
15698: 	PPCRegister temp{};

=== DIRECT +124 LOAD CANDIDATE in sub_823E6D20 harmonyrecomp_recomp.17.cpp:21884 (lines 21862-21906) ===
21862: 
21863: DEFINE_REX_FUNC(sub_823E6D20) {
21864: 	REX_FUNC_PROLOGUE();
21865: 	uint32_t ea{};
21866: 	// mflr r12
21867: 	ctx.r12.u64 = ctx.lr;
21868: 	// stw r12,-8(r1)
21869: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
21870: 	// std r31,-16(r1)
21871: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
21872: 	// stwu r1,-96(r1)
21873: 	ea = -96 + ctx.r1.u32;
21874: 	REX_STORE_U32(ea, ctx.r1.u32);
21875: 	ctx.r1.u32 = ea;
21876: 	// lwz r31,156(r3)
21877: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r3.u32 + 156);
21878: 	// lbz r11,133(r31)
21879: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 133);
21880: 	// cmplwi r11,0
21881: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21882: 	// beq 0x823e6d78
21883: 	if (ctx.cr0.eq) goto loc_823E6D78;
21884: 	// lwz r4,124(r31)
21885: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
21886: 	// lwz r3,0(r31)
21887: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
21888: 	// bl 0x823da700
21889: 	ctx.lr = 0x823E6D4C;
21890: 	sub_823DA700(ctx, base);
21891: 	// lwz r11,144(r31)
21892: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 144);
21893: 	// cmplwi cr6,r11,0
21894: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21895: 	// beq cr6,0x823e6d78
21896: 	if (ctx.cr6.eq) goto loc_823E6D78;
21897: 	// lwz r10,12(r11)
21898: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
21899: 	// cmplwi cr6,r10,0
21900: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
21901: 	// beq cr6,0x823e6d78
21902: 	if (ctx.cr6.eq) goto loc_823E6D78;
21903: 	// lwz r11,0(r11)
21904: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
21905: 	// cmpwi cr6,r11,1
21906: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);

=== DIRECT +124 LOAD CANDIDATE in sub_823FF438 harmonyrecomp_recomp.18.cpp:5813 (lines 5791-5835) ===
5791: 	temp.f32 = float(ctx.f13.f64);
5792: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
5793: 	// addi r6,r1,112
5794: 	ctx.r6.s64 = ctx.r1.s64 + 112;
5795: 	// li r5,10
5796: 	ctx.r5.s64 = 10;
5797: 	// lfs f1,-21632(r11)
5798: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -21632);
5799: 	ctx.f1.f64 = double(temp.f32);
5800: 	// mr r3,r23
5801: 	ctx.r3.u64 = ctx.r23.u64;
5802: 	// bl 0x823da4f8
5803: 	ctx.lr = 0x823FF87C;
5804: 	sub_823DA4F8(ctx, base);
5805: 	// lfs f0,64(r25)
5806: 	ctx.fpscr.disableFlushMode();
5807: 	temp.u32 = REX_LOAD_U32(ctx.r25.u32 + 64);
5808: 	ctx.f0.f64 = double(temp.f32);
5809: 	// fctiwz f0,f0
5810: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
5811: 	// stfd f0,120(r1)
5812: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
5813: 	// lwz r11,124(r1)
5814: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
5815: 	// not r11,r11
5816: 	ctx.r11.u64 = ~ctx.r11.u64;
5817: 	// clrlwi. r11,r11,31
5818: 	ctx.r11.u64 = ctx.r11.u32 & 0x1;
5819: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
5820: 	// li r4,256
5821: 	ctx.r4.s64 = 256;
5822: 	// addi r3,r1,144
5823: 	ctx.r3.s64 = ctx.r1.s64 + 144;
5824: 	// beq 0x823ff8ac
5825: 	if (ctx.cr0.eq) goto loc_823FF8AC;
5826: 	// lwz r5,96(r25)
5827: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r25.u32 + 96);
5828: 	// bl 0x823dc200
5829: 	ctx.lr = 0x823FF8A8;
5830: 	sub_823DC200(ctx, base);
5831: 	// b 0x823ff8e0
5832: 	goto loc_823FF8E0;
5833: loc_823FF8AC:
5834: 	// lis r10,16
5835: 	ctx.r10.s64 = 1048576;

=== DIRECT +124 LOAD CANDIDATE in sub_82400140 harmonyrecomp_recomp.18.cpp:7607 (lines 7585-7629) ===
7585: 	sub_82441CB0(ctx, base);
7586: 	// lwz r11,4(r28)
7587: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
7588: 	// addi r4,r1,80
7589: 	ctx.r4.s64 = ctx.r1.s64 + 80;
7590: 	// lwz r11,0(r11)
7591: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
7592: 	// addi r3,r11,120
7593: 	ctx.r3.s64 = ctx.r11.s64 + 120;
7594: 	// bl 0x822491d0
7595: 	ctx.lr = 0x8240041C;
7596: 	sub_822491D0(ctx, base);
7597: 	// lwz r3,32(r24)
7598: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r24.u32 + 32);
7599: 	// cmplwi cr6,r3,0
7600: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
7601: 	// beq cr6,0x82400460
7602: 	if (ctx.cr6.eq) goto loc_82400460;
7603: 	// lwz r11,0(r3)
7604: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
7605: 	// mr r4,r31
7606: 	ctx.r4.u64 = ctx.r31.u64;
7607: 	// lwz r11,124(r11)
7608: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
7609: 	// mtctr r11
7610: 	ctx.ctr.u64 = ctx.r11.u64;
7611: 	// bctrl 
7612: 	ctx.lr = 0x8240043C;
7613: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
7614: 	// cmplwi r3,0
7615: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
7616: 	// beq 0x82400460
7617: 	if (ctx.cr0.eq) goto loc_82400460;
7618: 	// lwz r11,0(r3)
7619: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
7620: 	// lwz r11,48(r11)
7621: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 48);
7622: 	// mtctr r11
7623: 	ctx.ctr.u64 = ctx.r11.u64;
7624: 	// bctrl 
7625: 	ctx.lr = 0x82400454;
7626: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
7627: 	// addic r11,r3,-1
7628: 	ctx.xer.ca = ctx.r3.u32 > 0;
7629: 	ctx.r11.s64 = ctx.r3.s64 + -1;

=== DIRECT +124 LOAD CANDIDATE in sub_82400140 harmonyrecomp_recomp.18.cpp:7818 (lines 7796-7840) ===
7796: 	// b 0x82400584
7797: 	goto loc_82400584;
7798: loc_8240057C:
7799: 	// lwz r3,32(r24)
7800: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r24.u32 + 32);
7801: loc_82400580:
7802: 	// mr r11,r25
7803: 	ctx.r11.u64 = ctx.r25.u64;
7804: loc_82400584:
7805: 	// clrlwi. r11,r11,24
7806: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
7807: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
7808: 	// bne 0x824005dc
7809: 	if (!ctx.cr0.eq) goto loc_824005DC;
7810: 	// cmplwi cr6,r3,0
7811: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
7812: 	// beq cr6,0x824005cc
7813: 	if (ctx.cr6.eq) goto loc_824005CC;
7814: 	// lwz r11,0(r3)
7815: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
7816: 	// mr r4,r31
7817: 	ctx.r4.u64 = ctx.r31.u64;
7818: 	// lwz r11,124(r11)
7819: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
7820: 	// mtctr r11
7821: 	ctx.ctr.u64 = ctx.r11.u64;
7822: 	// bctrl 
7823: 	ctx.lr = 0x824005A8;
7824: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
7825: 	// cmplwi r3,0
7826: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
7827: 	// beq 0x824005cc
7828: 	if (ctx.cr0.eq) goto loc_824005CC;
7829: 	// lwz r11,0(r3)
7830: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
7831: 	// lwz r11,60(r11)
7832: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 60);
7833: 	// mtctr r11
7834: 	ctx.ctr.u64 = ctx.r11.u64;
7835: 	// bctrl 
7836: 	ctx.lr = 0x824005C0;
7837: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
7838: 	// addic r11,r3,-1
7839: 	ctx.xer.ca = ctx.r3.u32 > 0;
7840: 	ctx.r11.s64 = ctx.r3.s64 + -1;

=== DIRECT +124 LOAD CANDIDATE in sub_82400140 harmonyrecomp_recomp.18.cpp:7878 (lines 7856-7900) ===
7856: 	// beq 0x824005e0
7857: 	if (ctx.cr0.eq) goto loc_824005E0;
7858: loc_824005DC:
7859: 	// mr r11,r23
7860: 	ctx.r11.u64 = ctx.r23.u64;
7861: loc_824005E0:
7862: 	// lwz r10,4(r28)
7863: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
7864: 	// lwz r10,0(r10)
7865: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
7866: 	// stb r11,112(r10)
7867: 	REX_STORE_U8(ctx.r10.u32 + 112, ctx.r11.u8);
7868: 	// lwz r3,32(r24)
7869: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r24.u32 + 32);
7870: 	// cmplwi cr6,r3,0
7871: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
7872: 	// beq cr6,0x82400628
7873: 	if (ctx.cr6.eq) goto loc_82400628;
7874: 	// lwz r11,0(r3)
7875: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
7876: 	// mr r4,r31
7877: 	ctx.r4.u64 = ctx.r31.u64;
7878: 	// lwz r11,124(r11)
7879: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
7880: 	// mtctr r11
7881: 	ctx.ctr.u64 = ctx.r11.u64;
7882: 	// bctrl 
7883: 	ctx.lr = 0x8240060C;
7884: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
7885: 	// cmplwi r3,0
7886: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
7887: 	// beq 0x82400628
7888: 	if (ctx.cr0.eq) goto loc_82400628;
7889: 	// lwz r11,0(r3)
7890: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
7891: 	// lwz r11,32(r11)
7892: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
7893: 	// mtctr r11
7894: 	ctx.ctr.u64 = ctx.r11.u64;
7895: 	// bctrl 
7896: 	ctx.lr = 0x82400624;
7897: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
7898: 	// b 0x8240062c
7899: 	goto loc_8240062C;
7900: loc_82400628:

=== DIRECT +124 LOAD CANDIDATE in sub_82400CF0 harmonyrecomp_recomp.18.cpp:9289 (lines 9267-9311) ===
9267: 	if (ctx.cr0.eq) goto loc_82400FBC;
9268: 	// lwz r3,44(r31)
9269: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
9270: 	// bl 0x82441b70
9271: 	ctx.lr = 0x82400F48;
9272: 	sub_82441B70(ctx, base);
9273: 	// lis r11,-32112
9274: 	ctx.r11.s64 = -2104492032;
9275: 	// mr r4,r3
9276: 	ctx.r4.u64 = ctx.r3.u64;
9277: 	// addi r11,r11,13536
9278: 	ctx.r11.s64 = ctx.r11.s64 + 13536;
9279: 	// lwz r11,32(r11)
9280: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
9281: 	// cmplwi cr6,r11,0
9282: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
9283: 	// beq cr6,0x82400f94
9284: 	if (ctx.cr6.eq) goto loc_82400F94;
9285: 	// lwz r10,0(r11)
9286: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
9287: 	// mr r3,r11
9288: 	ctx.r3.u64 = ctx.r11.u64;
9289: 	// lwz r11,124(r10)
9290: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 124);
9291: 	// mtctr r11
9292: 	ctx.ctr.u64 = ctx.r11.u64;
9293: 	// bctrl 
9294: 	ctx.lr = 0x82400F74;
9295: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
9296: 	// cmplwi r3,0
9297: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
9298: 	// beq 0x82400f94
9299: 	if (ctx.cr0.eq) goto loc_82400F94;
9300: 	// lwz r11,0(r3)
9301: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
9302: 	// lwz r11,0(r11)
9303: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
9304: 	// mtctr r11
9305: 	ctx.ctr.u64 = ctx.r11.u64;
9306: 	// bctrl 
9307: 	ctx.lr = 0x82400F8C;
9308: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
9309: 	// mr r31,r3
9310: 	ctx.r31.u64 = ctx.r3.u64;
9311: 	// b 0x82400f98

=== DIRECT +124 LOAD CANDIDATE in sub_824033A8 harmonyrecomp_recomp.18.cpp:14837 (lines 14815-14859) ===
14815: 	return;
14816: }
14817: 
14818: DEFINE_REX_FUNC(sub_824033A0) {
14819: 	REX_FUNC_PROLOGUE();
14820: 	// lwz r3,156(r3)
14821: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 156);
14822: 	// b 0x82403af8
14823: 	sub_82403AF8(ctx, base);
14824: 	return;
14825: }
14826: 
14827: DEFINE_REX_FUNC(sub_824033A8) {
14828: 	REX_FUNC_PROLOGUE();
14829: 	// lwz r11,156(r3)
14830: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 156);
14831: 	// lbz r10,133(r11)
14832: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 133);
14833: 	// cmplwi r10,0
14834: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
14835: 	// beqlr 
14836: 	if (ctx.cr0.eq) return;
14837: 	// lwz r4,124(r11)
14838: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
14839: 	// lwz r3,0(r11)
14840: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
14841: 	// b 0x823da700
14842: 	sub_823DA700(ctx, base);
14843: 	return;
14844: }
14845: 
14846: DEFINE_REX_FUNC(sub_824033C4) {
14847: 	REX_FUNC_PROLOGUE();
14848: 	// blr 
14849: 	return;
14850: }
14851: 
14852: DEFINE_REX_FUNC(sub_824033C8) {
14853: 	REX_FUNC_PROLOGUE();
14854: 	PPCRegister temp{};
14855: 	uint32_t ea{};
14856: 	// mflr r12
14857: 	ctx.r12.u64 = ctx.lr;
14858: 	// bl 0x827566b4
14859: 	ctx.lr = 0x824033D0;

=== DIRECT +124 LOAD CANDIDATE in sub_82404D00 harmonyrecomp_recomp.18.cpp:18884 (lines 18862-18906) ===
18862: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 0);
18863: 	ctx.f13.f64 = double(temp.f32);
18864: 	// addi r11,r11,19088
18865: 	ctx.r11.s64 = ctx.r11.s64 + 19088;
18866: 	// lfs f12,22540(r27)
18867: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 22540);
18868: 	ctx.f12.f64 = double(temp.f32);
18869: 	// addi r29,r1,96
18870: 	ctx.r29.s64 = ctx.r1.s64 + 96;
18871: 	// lfs f9,0(r27)
18872: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 0);
18873: 	ctx.f9.f64 = double(temp.f32);
18874: 	// addi r31,r1,112
18875: 	ctx.r31.s64 = ctx.r1.s64 + 112;
18876: 	// stfs f12,124(r1)
18877: 	temp.f32 = float(ctx.f12.f64);
18878: 	REX_STORE_U32(ctx.r1.u32 + 124, temp.u32);
18879: 	// li r30,2
18880: 	ctx.r30.s64 = 2;
18881: 	// lfs f11,120(r10)
18882: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 120);
18883: 	ctx.f11.f64 = double(temp.f32);
18884: 	// lfs f10,124(r10)
18885: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 124);
18886: 	ctx.f10.f64 = double(temp.f32);
18887: 	// fsubs f8,f11,f0
18888: 	ctx.f8.f64 = double(float(ctx.f11.f64 - ctx.f0.f64));
18889: 	// fsubs f7,f10,f13
18890: 	ctx.f7.f64 = double(float(ctx.f10.f64 - ctx.f13.f64));
18891: 	// lfs f11,128(r10)
18892: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 128);
18893: 	ctx.f11.f64 = double(temp.f32);
18894: 	// lfs f10,132(r10)
18895: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 132);
18896: 	ctx.f10.f64 = double(temp.f32);
18897: 	// lis r10,-32110
18898: 	ctx.r10.s64 = -2104360960;
18899: 	// fsubs f11,f11,f0
18900: 	ctx.f11.f64 = double(float(ctx.f11.f64 - ctx.f0.f64));
18901: 	// lfs f0,-21128(r11)
18902: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -21128);
18903: 	ctx.f0.f64 = double(temp.f32);
18904: 	// fsubs f10,f10,f13
18905: 	ctx.f10.f64 = double(float(ctx.f10.f64 - ctx.f13.f64));
18906: 	// lfs f13,-18284(r11)

=== DIRECT +124 LOAD CANDIDATE in sub_82405AD0 harmonyrecomp_recomp.18.cpp:20921 (lines 20899-20943) ===
20899: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 107);
20900: 	// cmplwi r11,0
20901: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
20902: 	// beq 0x82405b7c
20903: 	if (ctx.cr0.eq) goto loc_82405B7C;
20904: 	// lwz r11,76(r31)
20905: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 76);
20906: 	// b 0x82405b80
20907: 	goto loc_82405B80;
20908: loc_82405B7C:
20909: 	// lwz r11,80(r31)
20910: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 80);
20911: loc_82405B80:
20912: 	// lwz r11,0(r11)
20913: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
20914: 	// lbz r11,17(r11)
20915: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r11.u32 + 17);
20916: 	// clrlwi. r11,r11,24
20917: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
20918: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
20919: 	// beq 0x824061d8
20920: 	if (ctx.cr0.eq) goto loc_824061D8;
20921: 	// lwz r11,124(r31)
20922: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
20923: 	// li r10,1
20924: 	ctx.r10.s64 = 1;
20925: 	// li r3,6
20926: 	ctx.r3.s64 = 6;
20927: 	// stb r10,153(r11)
20928: 	REX_STORE_U8(ctx.r11.u32 + 153, ctx.r10.u8);
20929: 	// b 0x824061d4
20930: 	goto loc_824061D4;
20931: loc_82405BA4:
20932: 	// lwz r3,32(r30)
20933: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 32);
20934: 	// li r28,1
20935: 	ctx.r28.s64 = 1;
20936: 	// cmplwi cr6,r3,0
20937: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
20938: 	// beq cr6,0x82405bd8
20939: 	if (ctx.cr6.eq) goto loc_82405BD8;
20940: 	// lwz r11,0(r3)
20941: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
20942: 	// lwz r11,104(r11)
20943: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 104);

=== DIRECT +124 LOAD CANDIDATE in sub_82405AD0 harmonyrecomp_recomp.18.cpp:20968 (lines 20946-20990) ===
20946: 	// bctrl 
20947: 	ctx.lr = 0x82405BC4;
20948: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
20949: 	// cmpwi cr6,r3,4
20950: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 4, ctx.xer);
20951: 	// blt cr6,0x82405bd8
20952: 	if (ctx.cr6.lt) goto loc_82405BD8;
20953: 	// cmpwi cr6,r3,6
20954: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 6, ctx.xer);
20955: 	// mr r11,r28
20956: 	ctx.r11.u64 = ctx.r28.u64;
20957: 	// ble cr6,0x82405bdc
20958: 	if (!ctx.cr6.gt) goto loc_82405BDC;
20959: loc_82405BD8:
20960: 	// mr r11,r29
20961: 	ctx.r11.u64 = ctx.r29.u64;
20962: loc_82405BDC:
20963: 	// clrlwi. r11,r11,24
20964: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
20965: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
20966: 	// beq 0x82405c3c
20967: 	if (ctx.cr0.eq) goto loc_82405C3C;
20968: 	// lwz r11,124(r31)
20969: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
20970: 	// li r10,34
20971: 	ctx.r10.s64 = 34;
20972: 	// stw r29,84(r1)
20973: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r29.u32);
20974: 	// li r3,6
20975: 	ctx.r3.s64 = 6;
20976: 	// stw r10,80(r1)
20977: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r10.u32);
20978: 	// ld r10,80(r1)
20979: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
20980: 	// stb r28,153(r11)
20981: 	REX_STORE_U8(ctx.r11.u32 + 153, ctx.r28.u8);
20982: 	// lwz r11,124(r31)
20983: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
20984: 	// std r10,136(r11)
20985: 	REX_STORE_U64(ctx.r11.u32 + 136, ctx.r10.u64);
20986: 	// bl 0x823dc270
20987: 	ctx.lr = 0x82405C0C;
20988: 	sub_823DC270(ctx, base);
20989: 	// li r4,0
20990: 	ctx.r4.s64 = 0;

=== DIRECT +124 LOAD CANDIDATE in sub_82405AD0 harmonyrecomp_recomp.18.cpp:20982 (lines 20960-21004) ===
20960: 	// mr r11,r29
20961: 	ctx.r11.u64 = ctx.r29.u64;
20962: loc_82405BDC:
20963: 	// clrlwi. r11,r11,24
20964: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
20965: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
20966: 	// beq 0x82405c3c
20967: 	if (ctx.cr0.eq) goto loc_82405C3C;
20968: 	// lwz r11,124(r31)
20969: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
20970: 	// li r10,34
20971: 	ctx.r10.s64 = 34;
20972: 	// stw r29,84(r1)
20973: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r29.u32);
20974: 	// li r3,6
20975: 	ctx.r3.s64 = 6;
20976: 	// stw r10,80(r1)
20977: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r10.u32);
20978: 	// ld r10,80(r1)
20979: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
20980: 	// stb r28,153(r11)
20981: 	REX_STORE_U8(ctx.r11.u32 + 153, ctx.r28.u8);
20982: 	// lwz r11,124(r31)
20983: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
20984: 	// std r10,136(r11)
20985: 	REX_STORE_U64(ctx.r11.u32 + 136, ctx.r10.u64);
20986: 	// bl 0x823dc270
20987: 	ctx.lr = 0x82405C0C;
20988: 	sub_823DC270(ctx, base);
20989: 	// li r4,0
20990: 	ctx.r4.s64 = 0;
20991: 	// mr r3,r31
20992: 	ctx.r3.u64 = ctx.r31.u64;
20993: 	// bl 0x824068c8
20994: 	ctx.lr = 0x82405C18;
20995: 	sub_824068C8(ctx, base);
20996: 	// lwz r11,120(r31)
20997: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 120);
20998: 	// cmplwi cr6,r11,0
20999: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
21000: 	// beq cr6,0x82405c2c
21001: 	if (ctx.cr6.eq) goto loc_82405C2C;
21002: 	// lwz r11,0(r11)
21003: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
21004: 	// stb r29,8(r11)

=== DIRECT +124 LOAD CANDIDATE in sub_82405AD0 harmonyrecomp_recomp.18.cpp:21492 (lines 21470-21514) ===
21470: 	if (ctx.cr6.eq) goto loc_82405FD8;
21471: 	// cmplwi cr6,r11,3
21472: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 3, ctx.xer);
21473: 	// blt cr6,0x82405f90
21474: 	if (ctx.cr6.lt) goto loc_82405F90;
21475: 	// bne cr6,0x82406138
21476: 	if (!ctx.cr6.eq) goto loc_82406138;
21477: 	// stb r28,106(r31)
21478: 	REX_STORE_U8(ctx.r31.u32 + 106, ctx.r28.u8);
21479: 	// lis r11,-32240
21480: 	ctx.r11.s64 = -2112880640;
21481: 	// stb r29,107(r31)
21482: 	REX_STORE_U8(ctx.r31.u32 + 107, ctx.r29.u8);
21483: 	// lwz r3,80(r31)
21484: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 80);
21485: 	// lfs f1,12488(r11)
21486: 	ctx.fpscr.disableFlushMode();
21487: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12488);
21488: 	ctx.f1.f64 = double(temp.f32);
21489: 	// bl 0x823dca50
21490: 	ctx.lr = 0x82405F5C;
21491: 	sub_823DCA50(ctx, base);
21492: 	// lwz r10,124(r31)
21493: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
21494: 	// li r30,59
21495: 	ctx.r30.s64 = 59;
21496: 	// stw r29,84(r1)
21497: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r29.u32);
21498: 	// li r3,4
21499: 	ctx.r3.s64 = 4;
21500: 	// stw r30,80(r1)
21501: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r30.u32);
21502: 	// ld r11,80(r1)
21503: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
21504: 	// std r11,136(r10)
21505: 	REX_STORE_U64(ctx.r10.u32 + 136, ctx.r11.u64);
21506: 	// bl 0x823dc270
21507: 	ctx.lr = 0x82405F7C;
21508: 	sub_823DC270(ctx, base);
21509: 	// bl 0x82223348
21510: 	ctx.lr = 0x82405F80;
21511: 	sub_82223348(ctx, base);
21512: 	// lwz r11,19228(r3)
21513: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
21514: 	// cmplwi cr6,r11,0

=== DIRECT +124 LOAD CANDIDATE in sub_82405AD0 harmonyrecomp_recomp.18.cpp:21544 (lines 21522-21566) ===
21522: 	REX_STORE_U8(ctx.r31.u32 + 106, ctx.r28.u8);
21523: 	// lis r11,-32240
21524: 	ctx.r11.s64 = -2112880640;
21525: 	// stb r29,107(r31)
21526: 	REX_STORE_U8(ctx.r31.u32 + 107, ctx.r29.u8);
21527: 	// lwz r3,80(r31)
21528: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 80);
21529: 	// lfs f1,12488(r11)
21530: 	ctx.fpscr.disableFlushMode();
21531: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12488);
21532: 	ctx.f1.f64 = double(temp.f32);
21533: 	// bl 0x823dca50
21534: 	ctx.lr = 0x82405FA8;
21535: 	sub_823DCA50(ctx, base);
21536: 	// li r30,17
21537: 	ctx.r30.s64 = 17;
21538: 	// stw r29,84(r1)
21539: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r29.u32);
21540: 	// li r3,4
21541: 	ctx.r3.s64 = 4;
21542: 	// stw r30,80(r1)
21543: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r30.u32);
21544: 	// lwz r11,124(r31)
21545: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
21546: 	// ld r10,80(r1)
21547: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
21548: 	// std r10,136(r11)
21549: 	REX_STORE_U64(ctx.r11.u32 + 136, ctx.r10.u64);
21550: 	// bl 0x823dc270
21551: 	ctx.lr = 0x82405FC8;
21552: 	sub_823DC270(ctx, base);
21553: 	// bl 0x82223348
21554: 	ctx.lr = 0x82405FCC;
21555: 	sub_82223348(ctx, base);
21556: 	// lwz r11,19228(r3)
21557: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
21558: loc_82405FD0:
21559: 	// stw r30,0(r11)
21560: 	REX_STORE_U32(ctx.r11.u32 + 0, ctx.r30.u32);
21561: 	// b 0x82406138
21562: 	goto loc_82406138;
21563: loc_82405FD8:
21564: 	// stb r28,106(r31)
21565: 	REX_STORE_U8(ctx.r31.u32 + 106, ctx.r28.u8);
21566: 	// lis r11,-32240

=== DIRECT +124 LOAD CANDIDATE in sub_82405AD0 harmonyrecomp_recomp.18.cpp:21606 (lines 21584-21628) ===
21584: 	// stb r28,106(r31)
21585: 	REX_STORE_U8(ctx.r31.u32 + 106, ctx.r28.u8);
21586: 	// lis r11,-32240
21587: 	ctx.r11.s64 = -2112880640;
21588: 	// stb r29,107(r31)
21589: 	REX_STORE_U8(ctx.r31.u32 + 107, ctx.r29.u8);
21590: 	// lwz r3,80(r31)
21591: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 80);
21592: 	// lfs f1,12488(r11)
21593: 	ctx.fpscr.disableFlushMode();
21594: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12488);
21595: 	ctx.f1.f64 = double(temp.f32);
21596: 	// bl 0x823dca50
21597: 	ctx.lr = 0x82406010;
21598: 	sub_823DCA50(ctx, base);
21599: 	// li r11,30
21600: 	ctx.r11.s64 = 30;
21601: loc_82406014:
21602: 	// stw r11,80(r1)
21603: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
21604: 	// li r3,4
21605: 	ctx.r3.s64 = 4;
21606: 	// lwz r11,124(r31)
21607: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
21608: 	// stw r29,84(r1)
21609: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r29.u32);
21610: 	// ld r10,80(r1)
21611: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
21612: 	// std r10,136(r11)
21613: 	REX_STORE_U64(ctx.r11.u32 + 136, ctx.r10.u64);
21614: 	// b 0x82406074
21615: 	goto loc_82406074;
21616: loc_82406030:
21617: 	// bl 0x82223348
21618: 	ctx.lr = 0x82406034;
21619: 	sub_82223348(ctx, base);
21620: 	// mr r11,r3
21621: 	ctx.r11.u64 = ctx.r3.u64;
21622: 	// li r3,14
21623: 	ctx.r3.s64 = 14;
21624: 	// lwz r4,4(r11)
21625: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
21626: 	// bl 0x82445228
21627: 	ctx.lr = 0x82406044;
21628: 	sub_82445228(ctx, base);

=== DIRECT +124 LOAD CANDIDATE in sub_824061E0 harmonyrecomp_recomp.18.cpp:21950 (lines 21928-21972) ===
21928: 	ctx.r11.u64 = ctx.r11.u32 == 0 ? 32 : __builtin_clz(ctx.r11.u32);
21929: 	// rlwinm r11,r11,27,31,31
21930: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 27) & 0x1;
21931: 	// stb r11,140(r3)
21932: 	REX_STORE_U8(ctx.r3.u32 + 140, ctx.r11.u8);
21933: loc_82406230:
21934: 	// lwz r3,76(r31)
21935: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 76);
21936: 	// fmr f1,f31
21937: 	ctx.fpscr.disableFlushMode();
21938: 	ctx.f1.f64 = ctx.f31.f64;
21939: 	// bl 0x823dcb20
21940: 	ctx.lr = 0x8240623C;
21941: 	sub_823DCB20(ctx, base);
21942: 	// lwz r3,80(r31)
21943: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 80);
21944: 	// fmr f1,f31
21945: 	ctx.fpscr.disableFlushMode();
21946: 	ctx.f1.f64 = ctx.f31.f64;
21947: 	// bl 0x823dcb20
21948: 	ctx.lr = 0x82406248;
21949: 	sub_823DCB20(ctx, base);
21950: 	// lwz r9,124(r31)
21951: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
21952: 	// li r30,1
21953: 	ctx.r30.s64 = 1;
21954: 	// li r28,0
21955: 	ctx.r28.s64 = 0;
21956: 	// lwz r11,8(r9)
21957: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + 8);
21958: 	// lwz r10,52(r11)
21959: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 52);
21960: 	// cmpwi cr6,r10,0
21961: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
21962: 	// bne cr6,0x82406274
21963: 	if (!ctx.cr6.eq) goto loc_82406274;
21964: 	// lfs f13,44(r11)
21965: 	ctx.fpscr.disableFlushMode();
21966: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 44);
21967: 	ctx.f13.f64 = double(temp.f32);
21968: 	// lfs f0,3188(r27)
21969: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 3188);
21970: 	ctx.f0.f64 = double(temp.f32);
21971: 	// fcmpu cr6,f13,f0
21972: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);

=== DIRECT +124 LOAD CANDIDATE in sub_824061E0 harmonyrecomp_recomp.18.cpp:22066 (lines 22044-22088) ===
22044: 	// beq cr6,0x82406378
22045: 	if (ctx.cr6.eq) goto loc_82406378;
22046: 	// cmplwi cr6,r11,3
22047: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 3, ctx.xer);
22048: 	// blt cr6,0x8240634c
22049: 	if (ctx.cr6.lt) goto loc_8240634C;
22050: 	// beq cr6,0x824063a0
22051: 	if (ctx.cr6.eq) goto loc_824063A0;
22052: 	// cmplwi cr6,r11,5
22053: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 5, ctx.xer);
22054: 	// bge cr6,0x824063d8
22055: 	if (!ctx.cr6.lt) goto loc_824063D8;
22056: 	// li r11,3
22057: 	ctx.r11.s64 = 3;
22058: 	// stb r30,153(r9)
22059: 	REX_STORE_U8(ctx.r9.u32 + 153, ctx.r30.u8);
22060: 	// stw r30,84(r1)
22061: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r30.u32);
22062: 	// li r3,6
22063: 	ctx.r3.s64 = 6;
22064: 	// stw r11,80(r1)
22065: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
22066: 	// lwz r11,124(r31)
22067: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
22068: 	// ld r10,80(r1)
22069: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
22070: 	// std r10,136(r11)
22071: 	REX_STORE_U64(ctx.r11.u32 + 136, ctx.r10.u64);
22072: 	// bl 0x823dc270
22073: 	ctx.lr = 0x82406328;
22074: 	sub_823DC270(ctx, base);
22075: 	// bl 0x82223348
22076: 	ctx.lr = 0x8240632C;
22077: 	sub_82223348(ctx, base);
22078: 	// lwz r3,19228(r3)
22079: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
22080: 	// bl 0x82402278
22081: 	ctx.lr = 0x82406334;
22082: 	sub_82402278(ctx, base);
22083: 	// li r11,5
22084: 	ctx.r11.s64 = 5;
22085: 	// b 0x824063a4
22086: 	goto loc_824063A4;
22087: loc_8240633C:
22088: 	// lis r11,-32228

=== DIRECT +124 LOAD CANDIDATE in sub_824070F8 harmonyrecomp_recomp.18.cpp:24196 (lines 24174-24218) ===
24174: 	// stwu r1,-144(r1)
24175: 	ea = -144 + ctx.r1.u32;
24176: 	REX_STORE_U32(ea, ctx.r1.u32);
24177: 	ctx.r1.u32 = ea;
24178: 	// lis r11,-32225
24179: 	ctx.r11.s64 = -2111897600;
24180: 	// lwz r31,156(r3)
24181: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r3.u32 + 156);
24182: 	// mr r26,r3
24183: 	ctx.r26.u64 = ctx.r3.u64;
24184: 	// addi r11,r11,-31252
24185: 	ctx.r11.s64 = ctx.r11.s64 + -31252;
24186: 	// mr r25,r4
24187: 	ctx.r25.u64 = ctx.r4.u64;
24188: 	// li r28,0
24189: 	ctx.r28.s64 = 0;
24190: 	// stw r11,0(r3)
24191: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
24192: 	// cmplwi cr6,r31,0
24193: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
24194: 	// beq cr6,0x824071b4
24195: 	if (ctx.cr6.eq) goto loc_824071B4;
24196: 	// lwz r3,124(r31)
24197: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
24198: 	// cmplwi cr6,r3,0
24199: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
24200: 	// beq cr6,0x82407138
24201: 	if (ctx.cr6.eq) goto loc_82407138;
24202: 	// bl 0x823dbb88
24203: 	ctx.lr = 0x82407138;
24204: 	sub_823DBB88(ctx, base);
24205: loc_82407138:
24206: 	// lwz r3,136(r31)
24207: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
24208: 	// stw r28,124(r31)
24209: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r28.u32);
24210: 	// cmplwi cr6,r3,0
24211: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
24212: 	// beq cr6,0x8240714c
24213: 	if (ctx.cr6.eq) goto loc_8240714C;
24214: 	// bl 0x82405a80
24215: 	ctx.lr = 0x8240714C;
24216: 	sub_82405A80(ctx, base);
24217: loc_8240714C:
24218: 	// stw r28,136(r31)

=== DIRECT +124 LOAD CANDIDATE in sub_824071F8 harmonyrecomp_recomp.18.cpp:24365 (lines 24343-24387) ===
24343: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
24344: 	// std r31,-16(r1)
24345: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
24346: 	// stwu r1,-96(r1)
24347: 	ea = -96 + ctx.r1.u32;
24348: 	REX_STORE_U32(ea, ctx.r1.u32);
24349: 	ctx.r1.u32 = ea;
24350: 	// lwz r31,156(r3)
24351: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r3.u32 + 156);
24352: 	// lbz r11,109(r31)
24353: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 109);
24354: 	// cmplwi r11,0
24355: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
24356: 	// beq 0x8240724c
24357: 	if (ctx.cr0.eq) goto loc_8240724C;
24358: 	// lwz r4,88(r31)
24359: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 88);
24360: 	// lwz r3,0(r31)
24361: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
24362: 	// bl 0x823da700
24363: 	ctx.lr = 0x82407224;
24364: 	sub_823DA700(ctx, base);
24365: 	// lwz r11,124(r31)
24366: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
24367: 	// cmplwi cr6,r11,0
24368: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
24369: 	// beq cr6,0x82407238
24370: 	if (ctx.cr6.eq) goto loc_82407238;
24371: 	// lwz r3,0(r11)
24372: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
24373: 	// bl 0x823dcd28
24374: 	ctx.lr = 0x82407238;
24375: 	sub_823DCD28(ctx, base);
24376: loc_82407238:
24377: 	// lwz r11,136(r31)
24378: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
24379: 	// cmplwi cr6,r11,0
24380: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
24381: 	// beq cr6,0x8240724c
24382: 	if (ctx.cr6.eq) goto loc_8240724C;
24383: 	// lwz r3,0(r11)
24384: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
24385: 	// bl 0x823ddde0
24386: 	ctx.lr = 0x8240724C;
24387: 	sub_823DDDE0(ctx, base);

=== DIRECT +124 LOAD CANDIDATE in sub_824077B8 harmonyrecomp_recomp.18.cpp:26544 (lines 26522-26566) ===
26522: 	// li r3,1
26523: 	ctx.r3.s64 = 1;
26524: loc_824080A0:
26525: 	// bl 0x823dc270
26526: 	ctx.lr = 0x824080A4;
26527: 	sub_823DC270(ctx, base);
26528: 	// b 0x82408200
26529: 	goto loc_82408200;
26530: loc_824080A8:
26531: 	// lbz r11,128(r31)
26532: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 128);
26533: 	// cmplwi r11,0
26534: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26535: 	// beq 0x8240815c
26536: 	if (ctx.cr0.eq) goto loc_8240815C;
26537: 	// lbz r3,121(r31)
26538: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r31.u32 + 121);
26539: 	// bl 0x82441be0
26540: 	ctx.lr = 0x824080BC;
26541: 	sub_82441BE0(ctx, base);
26542: 	// cmpwi cr6,r3,-1
26543: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, -1, ctx.xer);
26544: 	// lwz r3,124(r31)
26545: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26546: 	// bne cr6,0x824080e0
26547: 	if (!ctx.cr6.eq) goto loc_824080E0;
26548: loc_824080C8:
26549: 	// cmplwi cr6,r3,0
26550: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26551: 	// beq cr6,0x824080d4
26552: 	if (ctx.cr6.eq) goto loc_824080D4;
26553: 	// bl 0x823dbb88
26554: 	ctx.lr = 0x824080D4;
26555: 	sub_823DBB88(ctx, base);
26556: loc_824080D4:
26557: 	// li r11,0
26558: 	ctx.r11.s64 = 0;
26559: 	// stw r11,124(r31)
26560: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r11.u32);
26561: 	// b 0x8240814c
26562: 	goto loc_8240814C;
26563: loc_824080E0:
26564: 	// bl 0x823ddc70
26565: 	ctx.lr = 0x824080E4;
26566: 	sub_823DDC70(ctx, base);

=== DIRECT +124 LOAD CANDIDATE in sub_824077B8 harmonyrecomp_recomp.18.cpp:26575 (lines 26553-26597) ===
26553: 	// bl 0x823dbb88
26554: 	ctx.lr = 0x824080D4;
26555: 	sub_823DBB88(ctx, base);
26556: loc_824080D4:
26557: 	// li r11,0
26558: 	ctx.r11.s64 = 0;
26559: 	// stw r11,124(r31)
26560: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r11.u32);
26561: 	// b 0x8240814c
26562: 	goto loc_8240814C;
26563: loc_824080E0:
26564: 	// bl 0x823ddc70
26565: 	ctx.lr = 0x824080E4;
26566: 	sub_823DDC70(ctx, base);
26567: 	// cmpwi cr6,r3,1
26568: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
26569: 	// beq cr6,0x824080fc
26570: 	if (ctx.cr6.eq) goto loc_824080FC;
26571: 	// cmpwi cr6,r3,2
26572: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
26573: 	// bne cr6,0x82408200
26574: 	if (!ctx.cr6.eq) goto loc_82408200;
26575: 	// lwz r3,124(r31)
26576: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26577: 	// b 0x824080c8
26578: 	goto loc_824080C8;
26579: loc_824080FC:
26580: 	// lwz r3,124(r31)
26581: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26582: 	// cmplwi cr6,r3,0
26583: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26584: 	// beq cr6,0x8240810c
26585: 	if (ctx.cr6.eq) goto loc_8240810C;
26586: 	// bl 0x823dbb88
26587: 	ctx.lr = 0x8240810C;
26588: 	sub_823DBB88(ctx, base);
26589: loc_8240810C:
26590: 	// li r11,0
26591: 	ctx.r11.s64 = 0;
26592: 	// lbz r4,121(r31)
26593: 	ctx.r4.u64 = REX_LOAD_U8(ctx.r31.u32 + 121);
26594: 	// stw r11,124(r31)
26595: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r11.u32);
26596: 	// lwz r3,32(r27)
26597: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 32);

=== DIRECT +124 LOAD CANDIDATE in sub_824077B8 harmonyrecomp_recomp.18.cpp:26580 (lines 26558-26602) ===
26558: 	ctx.r11.s64 = 0;
26559: 	// stw r11,124(r31)
26560: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r11.u32);
26561: 	// b 0x8240814c
26562: 	goto loc_8240814C;
26563: loc_824080E0:
26564: 	// bl 0x823ddc70
26565: 	ctx.lr = 0x824080E4;
26566: 	sub_823DDC70(ctx, base);
26567: 	// cmpwi cr6,r3,1
26568: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
26569: 	// beq cr6,0x824080fc
26570: 	if (ctx.cr6.eq) goto loc_824080FC;
26571: 	// cmpwi cr6,r3,2
26572: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
26573: 	// bne cr6,0x82408200
26574: 	if (!ctx.cr6.eq) goto loc_82408200;
26575: 	// lwz r3,124(r31)
26576: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26577: 	// b 0x824080c8
26578: 	goto loc_824080C8;
26579: loc_824080FC:
26580: 	// lwz r3,124(r31)
26581: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26582: 	// cmplwi cr6,r3,0
26583: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26584: 	// beq cr6,0x8240810c
26585: 	if (ctx.cr6.eq) goto loc_8240810C;
26586: 	// bl 0x823dbb88
26587: 	ctx.lr = 0x8240810C;
26588: 	sub_823DBB88(ctx, base);
26589: loc_8240810C:
26590: 	// li r11,0
26591: 	ctx.r11.s64 = 0;
26592: 	// lbz r4,121(r31)
26593: 	ctx.r4.u64 = REX_LOAD_U8(ctx.r31.u32 + 121);
26594: 	// stw r11,124(r31)
26595: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r11.u32);
26596: 	// lwz r3,32(r27)
26597: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 32);
26598: 	// cmplwi cr6,r3,0
26599: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26600: 	// beq cr6,0x8240814c
26601: 	if (ctx.cr6.eq) goto loc_8240814C;
26602: 	// lwz r11,0(r3)

=== DIRECT +124 LOAD CANDIDATE in sub_824077B8 harmonyrecomp_recomp.18.cpp:26604 (lines 26582-26626) ===
26582: 	// cmplwi cr6,r3,0
26583: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26584: 	// beq cr6,0x8240810c
26585: 	if (ctx.cr6.eq) goto loc_8240810C;
26586: 	// bl 0x823dbb88
26587: 	ctx.lr = 0x8240810C;
26588: 	sub_823DBB88(ctx, base);
26589: loc_8240810C:
26590: 	// li r11,0
26591: 	ctx.r11.s64 = 0;
26592: 	// lbz r4,121(r31)
26593: 	ctx.r4.u64 = REX_LOAD_U8(ctx.r31.u32 + 121);
26594: 	// stw r11,124(r31)
26595: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r11.u32);
26596: 	// lwz r3,32(r27)
26597: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 32);
26598: 	// cmplwi cr6,r3,0
26599: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26600: 	// beq cr6,0x8240814c
26601: 	if (ctx.cr6.eq) goto loc_8240814C;
26602: 	// lwz r11,0(r3)
26603: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26604: 	// lwz r11,124(r11)
26605: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
26606: 	// mtctr r11
26607: 	ctx.ctr.u64 = ctx.r11.u64;
26608: 	// bctrl 
26609: 	ctx.lr = 0x82408134;
26610: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26611: 	// cmplwi r3,0
26612: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26613: 	// beq 0x8240814c
26614: 	if (ctx.cr0.eq) goto loc_8240814C;
26615: 	// lwz r11,0(r3)
26616: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26617: 	// lwz r11,80(r11)
26618: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 80);
26619: 	// mtctr r11
26620: 	ctx.ctr.u64 = ctx.r11.u64;
26621: 	// bctrl 
26622: 	ctx.lr = 0x8240814C;
26623: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26624: loc_8240814C:
26625: 	// mr r3,r31
26626: 	ctx.r3.u64 = ctx.r31.u64;

=== DIRECT +124 LOAD CANDIDATE in sub_824077B8 harmonyrecomp_recomp.18.cpp:26635 (lines 26613-26657) ===
26613: 	// beq 0x8240814c
26614: 	if (ctx.cr0.eq) goto loc_8240814C;
26615: 	// lwz r11,0(r3)
26616: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
26617: 	// lwz r11,80(r11)
26618: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 80);
26619: 	// mtctr r11
26620: 	ctx.ctr.u64 = ctx.r11.u64;
26621: 	// bctrl 
26622: 	ctx.lr = 0x8240814C;
26623: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26624: loc_8240814C:
26625: 	// mr r3,r31
26626: 	ctx.r3.u64 = ctx.r31.u64;
26627: 	// lwz r4,104(r31)
26628: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 104);
26629: 	// bl 0x824089d0
26630: 	ctx.lr = 0x82408158;
26631: 	sub_824089D0(ctx, base);
26632: 	// b 0x82408200
26633: 	goto loc_82408200;
26634: loc_8240815C:
26635: 	// lwz r3,124(r31)
26636: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26637: 	// bl 0x823ddc70
26638: 	ctx.lr = 0x82408164;
26639: 	sub_823DDC70(ctx, base);
26640: 	// cmpwi cr6,r3,1
26641: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
26642: 	// beq cr6,0x824081b4
26643: 	if (ctx.cr6.eq) goto loc_824081B4;
26644: 	// cmpwi cr6,r3,2
26645: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
26646: 	// bne cr6,0x82408200
26647: 	if (!ctx.cr6.eq) goto loc_82408200;
26648: 	// lwz r3,124(r31)
26649: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26650: 	// cmplwi cr6,r3,0
26651: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26652: 	// beq cr6,0x82408184
26653: 	if (ctx.cr6.eq) goto loc_82408184;
26654: 	// bl 0x823dbb88
26655: 	ctx.lr = 0x82408184;
26656: 	sub_823DBB88(ctx, base);
26657: loc_82408184:

=== DIRECT +124 LOAD CANDIDATE in sub_824077B8 harmonyrecomp_recomp.18.cpp:26648 (lines 26626-26670) ===
26626: 	ctx.r3.u64 = ctx.r31.u64;
26627: 	// lwz r4,104(r31)
26628: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 104);
26629: 	// bl 0x824089d0
26630: 	ctx.lr = 0x82408158;
26631: 	sub_824089D0(ctx, base);
26632: 	// b 0x82408200
26633: 	goto loc_82408200;
26634: loc_8240815C:
26635: 	// lwz r3,124(r31)
26636: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26637: 	// bl 0x823ddc70
26638: 	ctx.lr = 0x82408164;
26639: 	sub_823DDC70(ctx, base);
26640: 	// cmpwi cr6,r3,1
26641: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
26642: 	// beq cr6,0x824081b4
26643: 	if (ctx.cr6.eq) goto loc_824081B4;
26644: 	// cmpwi cr6,r3,2
26645: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 2, ctx.xer);
26646: 	// bne cr6,0x82408200
26647: 	if (!ctx.cr6.eq) goto loc_82408200;
26648: 	// lwz r3,124(r31)
26649: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26650: 	// cmplwi cr6,r3,0
26651: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26652: 	// beq cr6,0x82408184
26653: 	if (ctx.cr6.eq) goto loc_82408184;
26654: 	// bl 0x823dbb88
26655: 	ctx.lr = 0x82408184;
26656: 	sub_823DBB88(ctx, base);
26657: loc_82408184:
26658: 	// lwz r4,92(r31)
26659: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 92);
26660: 	// li r30,0
26661: 	ctx.r30.s64 = 0;
26662: 	// stw r30,124(r31)
26663: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r30.u32);
26664: 	// cmpwi cr6,r4,-1
26665: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, -1, ctx.xer);
26666: 	// beq cr6,0x824081a0
26667: 	if (ctx.cr6.eq) goto loc_824081A0;
26668: 	// mr r3,r31
26669: 	ctx.r3.u64 = ctx.r31.u64;
26670: 	// bl 0x82408a90

=== DIRECT +124 LOAD CANDIDATE in sub_824077B8 harmonyrecomp_recomp.18.cpp:26686 (lines 26664-26708) ===
26664: 	// cmpwi cr6,r4,-1
26665: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, -1, ctx.xer);
26666: 	// beq cr6,0x824081a0
26667: 	if (ctx.cr6.eq) goto loc_824081A0;
26668: 	// mr r3,r31
26669: 	ctx.r3.u64 = ctx.r31.u64;
26670: 	// bl 0x82408a90
26671: 	ctx.lr = 0x824081A0;
26672: 	sub_82408A90(ctx, base);
26673: loc_824081A0:
26674: 	// lwz r11,76(r31)
26675: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 76);
26676: 	// lwz r3,0(r11)
26677: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26678: 	// bl 0x823dc940
26679: 	ctx.lr = 0x824081AC;
26680: 	sub_823DC940(ctx, base);
26681: 	// stw r30,100(r31)
26682: 	REX_STORE_U32(ctx.r31.u32 + 100, ctx.r30.u32);
26683: 	// b 0x82408200
26684: 	goto loc_82408200;
26685: loc_824081B4:
26686: 	// lwz r3,124(r31)
26687: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26688: 	// cmplwi cr6,r3,0
26689: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26690: 	// beq cr6,0x824081c4
26691: 	if (ctx.cr6.eq) goto loc_824081C4;
26692: 	// bl 0x823dbb88
26693: 	ctx.lr = 0x824081C4;
26694: 	sub_823DBB88(ctx, base);
26695: loc_824081C4:
26696: 	// li r30,0
26697: 	ctx.r30.s64 = 0;
26698: 	// stw r30,124(r31)
26699: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r30.u32);
26700: 	// bl 0x82479758
26701: 	ctx.lr = 0x824081D0;
26702: 	sub_82479758(ctx, base);
26703: 	// mr r3,r27
26704: 	ctx.r3.u64 = ctx.r27.u64;
26705: 	// li r4,0
26706: 	ctx.r4.s64 = 0;
26707: 	// bl 0x826147c8
26708: 	ctx.lr = 0x824081DC;

=== DIRECT +124 LOAD CANDIDATE in sub_82408208 harmonyrecomp_recomp.18.cpp:26917 (lines 26895-26939) ===
26895: 	// stw r11,80(r1)
26896: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
26897: 	// stw r8,84(r1)
26898: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r8.u32);
26899: 	// lwz r11,132(r31)
26900: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 132);
26901: 	// ld r10,80(r1)
26902: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
26903: 	// std r10,136(r11)
26904: 	REX_STORE_U64(ctx.r11.u32 + 136, ctx.r10.u64);
26905: 	// bl 0x823dc270
26906: 	ctx.lr = 0x82408328;
26907: 	sub_823DC270(ctx, base);
26908: 	// bl 0x82223348
26909: 	ctx.lr = 0x8240832C;
26910: 	sub_82223348(ctx, base);
26911: 	// lwz r3,19228(r3)
26912: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
26913: 	// bl 0x82402278
26914: 	ctx.lr = 0x82408334;
26915: 	sub_82402278(ctx, base);
26916: loc_82408334:
26917: 	// lwz r3,124(r31)
26918: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
26919: 	// cmplwi cr6,r3,0
26920: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
26921: 	// beq cr6,0x82408348
26922: 	if (ctx.cr6.eq) goto loc_82408348;
26923: 	// fmr f1,f31
26924: 	ctx.fpscr.disableFlushMode();
26925: 	ctx.f1.f64 = ctx.f31.f64;
26926: 	// bl 0x823ddc08
26927: 	ctx.lr = 0x82408348;
26928: 	sub_823DDC08(ctx, base);
26929: loc_82408348:
26930: 	// lwz r11,136(r31)
26931: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
26932: 	// cmplwi cr6,r11,0
26933: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26934: 	// beq cr6,0x82408398
26935: 	if (ctx.cr6.eq) goto loc_82408398;
26936: 	// lfs f0,140(r31)
26937: 	ctx.fpscr.disableFlushMode();
26938: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 140);
26939: 	ctx.f0.f64 = double(temp.f32);

=== DIRECT +124 LOAD CANDIDATE in sub_824091D8 harmonyrecomp_recomp.18.cpp:29116 (lines 29094-29138) ===
29094: loc_824091D0:
29095: 	// addi r1,r1,448
29096: 	ctx.r1.s64 = ctx.r1.s64 + 448;
29097: 	// b 0x827566f8
29098: 	__restgprlr_24(ctx, base);
29099: 	return;
29100: }
29101: 
29102: DEFINE_REX_FUNC(sub_824091D8) {
29103: 	REX_FUNC_PROLOGUE();
29104: 	uint32_t ea{};
29105: 	// mflr r12
29106: 	ctx.r12.u64 = ctx.lr;
29107: 	// bl 0x827566bc
29108: 	ctx.lr = 0x824091E0;
29109: 	__savegprlr_29(ctx, base);
29110: 	// stwu r1,-112(r1)
29111: 	ea = -112 + ctx.r1.u32;
29112: 	REX_STORE_U32(ea, ctx.r1.u32);
29113: 	ctx.r1.u32 = ea;
29114: 	// mr r31,r3
29115: 	ctx.r31.u64 = ctx.r3.u64;
29116: 	// lwz r3,124(r3)
29117: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 124);
29118: 	// mr r30,r4
29119: 	ctx.r30.u64 = ctx.r4.u64;
29120: 	// mr r29,r5
29121: 	ctx.r29.u64 = ctx.r5.u64;
29122: 	// cmplwi cr6,r3,0
29123: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
29124: 	// beq cr6,0x82409200
29125: 	if (ctx.cr6.eq) goto loc_82409200;
29126: 	// bl 0x823dbb88
29127: 	ctx.lr = 0x82409200;
29128: 	sub_823DBB88(ctx, base);
29129: loc_82409200:
29130: 	// li r11,0
29131: 	ctx.r11.s64 = 0;
29132: 	// lis r10,-32113
29133: 	ctx.r10.s64 = -2104557568;
29134: 	// stw r11,124(r31)
29135: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r11.u32);
29136: 	// li r5,0
29137: 	ctx.r5.s64 = 0;
29138: 	// addi r11,r10,22392

=== DIRECT +124 LOAD CANDIDATE in sub_824091D8 harmonyrecomp_recomp.18.cpp:29170 (lines 29148-29192) ===
29148: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
29149: 	// beq 0x82409230
29150: 	if (ctx.cr0.eq) goto loc_82409230;
29151: 	// bl 0x823ddba0
29152: 	ctx.lr = 0x8240922C;
29153: 	sub_823DDBA0(ctx, base);
29154: 	// b 0x82409234
29155: 	goto loc_82409234;
29156: loc_82409230:
29157: 	// li r3,0
29158: 	ctx.r3.s64 = 0;
29159: loc_82409234:
29160: 	// stw r3,124(r31)
29161: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r3.u32);
29162: 	// li r11,1
29163: 	ctx.r11.s64 = 1;
29164: 	// lwz r10,0(r3)
29165: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
29166: 	// lwz r9,84(r31)
29167: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
29168: 	// stw r9,12(r10)
29169: 	REX_STORE_U32(ctx.r10.u32 + 12, ctx.r9.u32);
29170: 	// lwz r10,124(r31)
29171: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
29172: 	// lwz r10,0(r10)
29173: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
29174: 	// stw r30,0(r10)
29175: 	REX_STORE_U32(ctx.r10.u32 + 0, ctx.r30.u32);
29176: 	// stw r29,24(r10)
29177: 	REX_STORE_U32(ctx.r10.u32 + 24, ctx.r29.u32);
29178: 	// stb r11,8(r10)
29179: 	REX_STORE_U8(ctx.r10.u32 + 8, ctx.r11.u8);
29180: 	// addi r1,r1,112
29181: 	ctx.r1.s64 = ctx.r1.s64 + 112;
29182: 	// b 0x8275670c
29183: 	__restgprlr_29(ctx, base);
29184: 	return;
29185: }
29186: 
29187: DEFINE_REX_FUNC(sub_82409268) {
29188: 	REX_FUNC_PROLOGUE();
29189: 	PPCRegister temp{};
29190: 	uint32_t ea{};
29191: 	// mflr r12
29192: 	ctx.r12.u64 = ctx.lr;

=== DIRECT +124 LOAD CANDIDATE in sub_8240B700 harmonyrecomp_recomp.18.cpp:35778 (lines 35756-35800) ===
35756: loc_8240BD00:
35757: 	// lwz r4,84(r30)
35758: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 84);
35759: 	// cmpw cr6,r4,r29
35760: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, ctx.r29.s32, ctx.xer);
35761: 	// beq cr6,0x8240be5c
35762: 	if (ctx.cr6.eq) goto loc_8240BE5C;
35763: 	// mr r3,r30
35764: 	ctx.r3.u64 = ctx.r30.u64;
35765: 	// bl 0x8240c8b0
35766: 	ctx.lr = 0x8240BD14;
35767: 	sub_8240C8B0(ctx, base);
35768: loc_8240BD14:
35769: 	// li r3,1
35770: 	ctx.r3.s64 = 1;
35771: loc_8240BD18:
35772: 	// bl 0x823dc270
35773: 	ctx.lr = 0x8240BD1C;
35774: 	sub_823DC270(ctx, base);
35775: 	// b 0x8240be5c
35776: 	goto loc_8240BE5C;
35777: loc_8240BD20:
35778: 	// lbz r11,124(r30)
35779: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 124);
35780: 	// cmplwi r11,0
35781: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
35782: 	// beq 0x8240bdd4
35783: 	if (ctx.cr0.eq) goto loc_8240BDD4;
35784: 	// lbz r3,109(r30)
35785: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r30.u32 + 109);
35786: 	// bl 0x82441be0
35787: 	ctx.lr = 0x8240BD34;
35788: 	sub_82441BE0(ctx, base);
35789: 	// cmpwi cr6,r3,-1
35790: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, -1, ctx.xer);
35791: 	// lwz r3,112(r30)
35792: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 112);
35793: 	// bne cr6,0x8240bd58
35794: 	if (!ctx.cr6.eq) goto loc_8240BD58;
35795: loc_8240BD40:
35796: 	// cmplwi cr6,r3,0
35797: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
35798: 	// beq cr6,0x8240bd4c
35799: 	if (ctx.cr6.eq) goto loc_8240BD4C;
35800: 	// bl 0x823dbb88

=== DIRECT +124 LOAD CANDIDATE in sub_8240B700 harmonyrecomp_recomp.18.cpp:35851 (lines 35829-35873) ===
35829: 	// cmplwi cr6,r3,0
35830: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
35831: 	// beq cr6,0x8240bd84
35832: 	if (ctx.cr6.eq) goto loc_8240BD84;
35833: 	// bl 0x823dbb88
35834: 	ctx.lr = 0x8240BD84;
35835: 	sub_823DBB88(ctx, base);
35836: loc_8240BD84:
35837: 	// li r11,0
35838: 	ctx.r11.s64 = 0;
35839: 	// lbz r4,109(r30)
35840: 	ctx.r4.u64 = REX_LOAD_U8(ctx.r30.u32 + 109);
35841: 	// stw r11,112(r30)
35842: 	REX_STORE_U32(ctx.r30.u32 + 112, ctx.r11.u32);
35843: 	// lwz r3,32(r29)
35844: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + 32);
35845: 	// cmplwi cr6,r3,0
35846: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
35847: 	// beq cr6,0x8240bdc4
35848: 	if (ctx.cr6.eq) goto loc_8240BDC4;
35849: 	// lwz r11,0(r3)
35850: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
35851: 	// lwz r11,124(r11)
35852: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
35853: 	// mtctr r11
35854: 	ctx.ctr.u64 = ctx.r11.u64;
35855: 	// bctrl 
35856: 	ctx.lr = 0x8240BDAC;
35857: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
35858: 	// cmplwi r3,0
35859: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
35860: 	// beq 0x8240bdc4
35861: 	if (ctx.cr0.eq) goto loc_8240BDC4;
35862: 	// lwz r11,0(r3)
35863: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
35864: 	// lwz r11,80(r11)
35865: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 80);
35866: 	// mtctr r11
35867: 	ctx.ctr.u64 = ctx.r11.u64;
35868: 	// bctrl 
35869: 	ctx.lr = 0x8240BDC4;
35870: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
35871: loc_8240BDC4:
35872: 	// mr r3,r30
35873: 	ctx.r3.u64 = ctx.r30.u64;

=== DIRECT +124 LOAD CANDIDATE in sub_8240C088 harmonyrecomp_recomp.18.cpp:36519 (lines 36497-36541) ===
36497: 	// lis r11,-32112
36498: 	ctx.r11.s64 = -2104492032;
36499: 	// lis r10,-32110
36500: 	ctx.r10.s64 = -2104360960;
36501: 	// clrlwi. r7,r26,24
36502: 	ctx.r7.u64 = ctx.r26.u32 & 0xFF;
36503: 	ctx.cr0.compare<int32_t>(ctx.r7.s32, 0, ctx.xer);
36504: 	// lfs f12,112(r8)
36505: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 112);
36506: 	ctx.f12.f64 = double(temp.f32);
36507: 	// li r28,-1
36508: 	ctx.r28.s64 = -1;
36509: 	// lfs f11,116(r8)
36510: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 116);
36511: 	ctx.f11.f64 = double(temp.f32);
36512: 	// fsubs f10,f12,f0
36513: 	ctx.f10.f64 = double(float(ctx.f12.f64 - ctx.f0.f64));
36514: 	// fsubs f9,f11,f13
36515: 	ctx.f9.f64 = double(float(ctx.f11.f64 - ctx.f13.f64));
36516: 	// lfs f12,120(r8)
36517: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 120);
36518: 	ctx.f12.f64 = double(temp.f32);
36519: 	// lfs f11,124(r8)
36520: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 124);
36521: 	ctx.f11.f64 = double(temp.f32);
36522: 	// fsubs f0,f12,f0
36523: 	ctx.f0.f64 = double(float(ctx.f12.f64 - ctx.f0.f64));
36524: 	// fsubs f13,f11,f13
36525: 	ctx.f13.f64 = double(float(ctx.f11.f64 - ctx.f13.f64));
36526: 	// lfs f31,19088(r9)
36527: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 19088);
36528: 	ctx.f31.f64 = double(temp.f32);
36529: 	// stfs f10,96(r1)
36530: 	temp.f32 = float(ctx.f10.f64);
36531: 	REX_STORE_U32(ctx.r1.u32 + 96, temp.u32);
36532: 	// addi r31,r11,-18904
36533: 	ctx.r31.s64 = ctx.r11.s64 + -18904;
36534: 	// stfs f9,100(r1)
36535: 	temp.f32 = float(ctx.f9.f64);
36536: 	REX_STORE_U32(ctx.r1.u32 + 100, temp.u32);
36537: 	// addi r29,r10,-7664
36538: 	ctx.r29.s64 = ctx.r10.s64 + -7664;
36539: 	// stfs f0,104(r1)
36540: 	temp.f32 = float(ctx.f0.f64);
36541: 	REX_STORE_U32(ctx.r1.u32 + 104, temp.u32);

=== DIRECT +124 LOAD CANDIDATE in sub_8240C668 harmonyrecomp_recomp.18.cpp:37254 (lines 37232-37276) ===
37232: 	sub_8240C8B0(ctx, base);
37233: loc_8240C6C8:
37234: 	// lwz r11,68(r31)
37235: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 68);
37236: 	// lwz r3,0(r11)
37237: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
37238: 	// bl 0x823dc940
37239: 	ctx.lr = 0x8240C6D4;
37240: 	sub_823DC940(ctx, base);
37241: 	// lwz r11,88(r31)
37242: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 88);
37243: 	// cmplwi cr6,r11,0
37244: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
37245: 	// bne cr6,0x8240c708
37246: 	if (!ctx.cr6.eq) goto loc_8240C708;
37247: 	// b 0x8240c6f8
37248: 	goto loc_8240C6F8;
37249: loc_8240C6E4:
37250: 	// cmplwi cr6,r30,2
37251: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 2, ctx.xer);
37252: 	// bne cr6,0x8240c708
37253: 	if (!ctx.cr6.eq) goto loc_8240C708;
37254: 	// lbz r11,124(r31)
37255: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 124);
37256: 	// cmplwi r11,0
37257: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
37258: 	// bne 0x8240c708
37259: 	if (!ctx.cr0.eq) goto loc_8240C708;
37260: loc_8240C6F8:
37261: 	// lis r11,-32240
37262: 	ctx.r11.s64 = -2112880640;
37263: 	// lwz r3,64(r31)
37264: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 64);
37265: 	// lfs f1,12488(r11)
37266: 	ctx.fpscr.disableFlushMode();
37267: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12488);
37268: 	ctx.f1.f64 = double(temp.f32);
37269: 	// bl 0x823dca50
37270: 	ctx.lr = 0x8240C708;
37271: 	sub_823DCA50(ctx, base);
37272: loc_8240C708:
37273: 	// stw r30,88(r31)
37274: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r30.u32);
37275: 	// addi r1,r1,112
37276: 	ctx.r1.s64 = ctx.r1.s64 + 112;

=== DIRECT +124 LOAD CANDIDATE in sub_82415010 harmonyrecomp_recomp.18.cpp:58464 (lines 58442-58486) ===
58442: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + -76);
58443: 	ctx.f0.f64 = double(temp.f32);
58444: 	// lis r11,-32112
58445: 	ctx.r11.s64 = -2104492032;
58446: 	// lfs f13,0(r26)
58447: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 0);
58448: 	ctx.f13.f64 = double(temp.f32);
58449: 	// addi r10,r10,-17576
58450: 	ctx.r10.s64 = ctx.r10.s64 + -17576;
58451: 	// addi r25,r11,-17288
58452: 	ctx.r25.s64 = ctx.r11.s64 + -17288;
58453: 	// lis r11,-32110
58454: 	ctx.r11.s64 = -2104360960;
58455: 	// addi r28,r1,96
58456: 	ctx.r28.s64 = ctx.r1.s64 + 96;
58457: 	// mr r30,r25
58458: 	ctx.r30.u64 = ctx.r25.u64;
58459: 	// lfs f12,120(r10)
58460: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 120);
58461: 	ctx.f12.f64 = double(temp.f32);
58462: 	// li r29,2
58463: 	ctx.r29.s64 = 2;
58464: 	// lfs f11,124(r10)
58465: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 124);
58466: 	ctx.f11.f64 = double(temp.f32);
58467: 	// fsubs f10,f12,f0
58468: 	ctx.f10.f64 = double(float(ctx.f12.f64 - ctx.f0.f64));
58469: 	// fsubs f9,f11,f13
58470: 	ctx.f9.f64 = double(float(ctx.f11.f64 - ctx.f13.f64));
58471: 	// lfs f12,128(r10)
58472: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 128);
58473: 	ctx.f12.f64 = double(temp.f32);
58474: 	// lfs f11,132(r10)
58475: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 132);
58476: 	ctx.f11.f64 = double(temp.f32);
58477: 	// fsubs f0,f12,f0
58478: 	ctx.f0.f64 = double(float(ctx.f12.f64 - ctx.f0.f64));
58479: 	// fsubs f13,f11,f13
58480: 	ctx.f13.f64 = double(float(ctx.f11.f64 - ctx.f13.f64));
58481: 	// stfs f10,96(r1)
58482: 	temp.f32 = float(ctx.f10.f64);
58483: 	REX_STORE_U32(ctx.r1.u32 + 96, temp.u32);
58484: 	// stfs f9,100(r1)
58485: 	temp.f32 = float(ctx.f9.f64);
58486: 	REX_STORE_U32(ctx.r1.u32 + 100, temp.u32);

=== DIRECT +124 LOAD CANDIDATE in sub_82417CF8 harmonyrecomp_recomp.18.cpp:64957 (lines 64935-64979) ===
64935: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
64936: 	// beq cr6,0x82417d64
64937: 	if (ctx.cr6.eq) goto loc_82417D64;
64938: 	// lfs f3,18400(r30)
64939: 	ctx.fpscr.disableFlushMode();
64940: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 18400);
64941: 	ctx.f3.f64 = double(temp.f32);
64942: 	// lwz r5,4(r31)
64943: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
64944: 	// lfs f2,-10916(r28)
64945: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + -10916);
64946: 	ctx.f2.f64 = double(temp.f32);
64947: 	// fmr f5,f31
64948: 	ctx.f5.f64 = ctx.f31.f64;
64949: 	// fmr f4,f31
64950: 	ctx.f4.f64 = ctx.f31.f64;
64951: 	// fmr f1,f30
64952: 	ctx.f1.f64 = ctx.f30.f64;
64953: 	// bl 0x823da0c8
64954: 	ctx.lr = 0x82417D64;
64955: 	sub_823DA0C8(ctx, base);
64956: loc_82417D64:
64957: 	// lwz r3,124(r31)
64958: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
64959: 	// cmplwi cr6,r3,0
64960: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
64961: 	// beq cr6,0x82417d8c
64962: 	if (ctx.cr6.eq) goto loc_82417D8C;
64963: 	// lfs f2,-31544(r29)
64964: 	ctx.fpscr.disableFlushMode();
64965: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + -31544);
64966: 	ctx.f2.f64 = double(temp.f32);
64967: 	// lwz r5,4(r31)
64968: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
64969: 	// lfs f3,18400(r30)
64970: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 18400);
64971: 	ctx.f3.f64 = double(temp.f32);
64972: 	// fmr f5,f31
64973: 	ctx.f5.f64 = ctx.f31.f64;
64974: 	// fmr f4,f31
64975: 	ctx.f4.f64 = ctx.f31.f64;
64976: 	// fmr f1,f30
64977: 	ctx.f1.f64 = ctx.f30.f64;
64978: 	// bl 0x823da0c8
64979: 	ctx.lr = 0x82417D8C;

=== DIRECT +124 LOAD CANDIDATE in sub_8241EF18 harmonyrecomp_recomp.19.cpp:7976 (lines 7954-7998) ===
7954: 	// lfs f0,152(r11)
7955: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 152);
7956: 	ctx.f0.f64 = double(temp.f32);
7957: loc_8241F404:
7958: 	// fcmpu cr6,f13,f0
7959: 	ctx.fpscr.disableFlushMode();
7960: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);
7961: 	// ble cr6,0x8241f410
7962: 	if (!ctx.cr6.gt) goto loc_8241F410;
7963: 	// fmr f13,f0
7964: 	ctx.f13.f64 = ctx.f0.f64;
7965: loc_8241F410:
7966: 	// lfs f0,0(r19)
7967: 	ctx.fpscr.disableFlushMode();
7968: 	temp.u32 = REX_LOAD_U32(ctx.r19.u32 + 0);
7969: 	ctx.f0.f64 = double(temp.f32);
7970: 	// fmuls f0,f13,f0
7971: 	ctx.f0.f64 = double(float(ctx.f13.f64 * ctx.f0.f64));
7972: 	// fctiwz f0,f0
7973: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
7974: 	// stfd f0,120(r1)
7975: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.f0.u64);
7976: 	// lwz r11,124(r1)
7977: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
7978: loc_8241F424:
7979: 	// li r9,6000
7980: 	ctx.r9.s64 = 6000;
7981: 	// li r10,100
7982: 	ctx.r10.s64 = 100;
7983: 	// divw r8,r11,r9
7984: 	ctx.r8.u64 = uint32_t((ctx.r9.s32 && !(ctx.r11.s32 == INT32_MIN && ctx.r9.s32 == -1)) ? ctx.r11.s32 / ctx.r9.s32 : 0);
7985: 	// divw r5,r11,r9
7986: 	ctx.r5.u64 = uint32_t((ctx.r9.s32 && !(ctx.r11.s32 == INT32_MIN && ctx.r9.s32 == -1)) ? ctx.r11.s32 / ctx.r9.s32 : 0);
7987: 	// mulli r8,r8,6000
7988: 	ctx.r8.s64 = static_cast<int64_t>(ctx.r8.u64 * static_cast<uint64_t>(6000));
7989: 	// subf r8,r8,r11
7990: 	ctx.r8.u64 = ctx.r11.u64 - ctx.r8.u64;
7991: 	// lis r7,-32225
7992: 	ctx.r7.s64 = -2111897600;
7993: 	// divw r11,r8,r10
7994: 	ctx.r11.u64 = uint32_t((ctx.r10.s32 && !(ctx.r8.s32 == INT32_MIN && ctx.r10.s32 == -1)) ? ctx.r8.s32 / ctx.r10.s32 : 0);
7995: 	// addi r4,r7,-31684
7996: 	ctx.r4.s64 = ctx.r7.s64 + -31684;
7997: 	// mulli r11,r11,100
7998: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(100));

=== DIRECT +124 LOAD CANDIDATE in sub_8241F9D0 harmonyrecomp_recomp.19.cpp:9189 (lines 9167-9211) ===
9167: 	sub_82223348(ctx, base);
9168: 	// mr r4,r31
9169: 	ctx.r4.u64 = ctx.r31.u64;
9170: 	// lwz r3,19228(r3)
9171: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
9172: 	// bl 0x82402160
9173: 	ctx.lr = 0x8241FC24;
9174: 	sub_82402160(ctx, base);
9175: 	// cmpwi r3,0
9176: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
9177: 	// bge 0x8241fc64
9178: 	if (!ctx.cr0.lt) goto loc_8241FC64;
9179: 	// lwz r3,32(r29)
9180: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + 32);
9181: 	// cmplwi cr6,r3,0
9182: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
9183: 	// beq cr6,0x8241fc68
9184: 	if (ctx.cr6.eq) goto loc_8241FC68;
9185: 	// lwz r11,0(r3)
9186: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
9187: 	// mr r4,r31
9188: 	ctx.r4.u64 = ctx.r31.u64;
9189: 	// lwz r11,124(r11)
9190: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
9191: 	// mtctr r11
9192: 	ctx.ctr.u64 = ctx.r11.u64;
9193: 	// bctrl 
9194: 	ctx.lr = 0x8241FC4C;
9195: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
9196: 	// cmplwi r3,0
9197: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
9198: 	// beq 0x8241fc64
9199: 	if (ctx.cr0.eq) goto loc_8241FC64;
9200: 	// lwz r11,0(r3)
9201: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
9202: 	// lwz r11,80(r11)
9203: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 80);
9204: 	// mtctr r11
9205: 	ctx.ctr.u64 = ctx.r11.u64;
9206: 	// bctrl 
9207: 	ctx.lr = 0x8241FC64;
9208: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
9209: loc_8241FC64:
9210: 	// lwz r3,32(r29)
9211: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + 32);

=== DIRECT +124 LOAD CANDIDATE in sub_8242DBB8 harmonyrecomp_recomp.19.cpp:43102 (lines 43080-43124) ===
43080: 	ctx.r10.s64 = 0;
43081: 	// lwz r11,-9784(r11)
43082: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9784);
43083: 	// cmplwi cr6,r11,0
43084: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
43085: 	// beq cr6,0x8242dc04
43086: 	if (ctx.cr6.eq) goto loc_8242DC04;
43087: 	// lwz r10,208(r11)
43088: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 208);
43089: 	// lwz r11,204(r11)
43090: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 204);
43091: 	// subf r11,r11,r10
43092: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
43093: 	// srawi r10,r11,2
43094: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
43095: 	ctx.r10.s64 = ctx.r11.s32 >> 2;
43096: loc_8242DC04:
43097: 	// stw r10,124(r31)
43098: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r10.u32);
43099: 	// bl 0x82223348
43100: 	ctx.lr = 0x8242DC0C;
43101: 	sub_82223348(ctx, base);
43102: 	// lwz r10,124(r31)
43103: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
43104: 	// lbz r11,3(r3)
43105: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 3);
43106: 	// addi r9,r10,-1
43107: 	ctx.r9.s64 = ctx.r10.s64 + -1;
43108: 	// cmpwi r11,0
43109: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
43110: 	// bge 0x8242dc28
43111: 	if (!ctx.cr0.lt) goto loc_8242DC28;
43112: 	// li r9,0
43113: 	ctx.r9.s64 = 0;
43114: 	// b 0x8242dc34
43115: 	goto loc_8242DC34;
43116: loc_8242DC28:
43117: 	// cmpw cr6,r11,r9
43118: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r9.s32, ctx.xer);
43119: 	// bgt cr6,0x8242dc34
43120: 	if (ctx.cr6.gt) goto loc_8242DC34;
43121: 	// mr r9,r11
43122: 	ctx.r9.u64 = ctx.r11.u64;
43123: loc_8242DC34:
43124: 	// addi r11,r10,-7

=== DIRECT +124 LOAD CANDIDATE in sub_8242DBB8 harmonyrecomp_recomp.19.cpp:43260 (lines 43238-43282) ===
43238: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
43239: 	// stw r10,8(r11)
43240: 	REX_STORE_U32(ctx.r11.u32 + 8, ctx.r10.u32);
43241: 	// lwz r4,128(r31)
43242: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
43243: 	// bl 0x8242ee40
43244: 	ctx.lr = 0x8242DD08;
43245: 	sub_8242EE40(ctx, base);
43246: 	// lwz r11,136(r31)
43247: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
43248: 	// li r10,7
43249: 	ctx.r10.s64 = 7;
43250: 	// lwz r9,108(r31)
43251: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 108);
43252: 	// stw r9,24(r11)
43253: 	REX_STORE_U32(ctx.r11.u32 + 24, ctx.r9.u32);
43254: 	// lwz r11,136(r31)
43255: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
43256: 	// stw r10,16(r11)
43257: 	REX_STORE_U32(ctx.r11.u32 + 16, ctx.r10.u32);
43258: 	// lwz r11,136(r31)
43259: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
43260: 	// lwz r10,124(r31)
43261: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
43262: 	// stw r10,12(r11)
43263: 	REX_STORE_U32(ctx.r11.u32 + 12, ctx.r10.u32);
43264: 	// lwz r11,136(r31)
43265: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
43266: 	// lwz r10,128(r31)
43267: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
43268: 	// stw r10,20(r11)
43269: 	REX_STORE_U32(ctx.r11.u32 + 20, ctx.r10.u32);
43270: 	// lwz r11,116(r31)
43271: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 116);
43272: 	// cmpwi cr6,r11,-1
43273: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, -1, ctx.xer);
43274: 	// beq cr6,0x8242ddb4
43275: 	if (ctx.cr6.eq) goto loc_8242DDB4;
43276: 	// cmpwi cr6,r11,0
43277: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
43278: 	// blt cr6,0x8242ddb4
43279: 	if (ctx.cr6.lt) goto loc_8242DDB4;
43280: 	// cmpwi cr6,r11,4
43281: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 4, ctx.xer);
43282: 	// bge cr6,0x8242ddb4

=== DIRECT +124 LOAD CANDIDATE in sub_8242DDF0 harmonyrecomp_recomp.19.cpp:43837 (lines 43815-43859) ===
43815: 	ctx.r4.u64 = ctx.r30.u64;
43816: 	// bl 0x82445228
43817: 	ctx.lr = 0x8242E0D8;
43818: 	sub_82445228(ctx, base);
43819: 	// clrlwi. r11,r3,24
43820: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
43821: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
43822: 	// bne 0x8242e0ec
43823: 	if (!ctx.cr0.eq) goto loc_8242E0EC;
43824: 	// mr r4,r30
43825: 	ctx.r4.u64 = ctx.r30.u64;
43826: 	// li r3,17
43827: 	ctx.r3.s64 = 17;
43828: 	// bl 0x82445228
43829: 	ctx.lr = 0x8242E0EC;
43830: 	sub_82445228(ctx, base);
43831: loc_8242E0EC:
43832: 	// clrlwi. r11,r3,24
43833: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
43834: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
43835: 	// beq 0x8242e370
43836: 	if (ctx.cr0.eq) goto loc_8242E370;
43837: 	// lwz r11,124(r31)
43838: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
43839: 	// addi r10,r11,-1
43840: 	ctx.r10.s64 = ctx.r11.s64 + -1;
43841: 	// cmpwi cr6,r11,7
43842: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 7, ctx.xer);
43843: 	// stw r10,120(r31)
43844: 	REX_STORE_U32(ctx.r31.u32 + 120, ctx.r10.u32);
43845: 	// ble cr6,0x8242e114
43846: 	if (!ctx.cr6.gt) goto loc_8242E114;
43847: 	// addi r4,r11,-7
43848: 	ctx.r4.s64 = ctx.r11.s64 + -7;
43849: loc_8242E10C:
43850: 	// mr r3,r31
43851: 	ctx.r3.u64 = ctx.r31.u64;
43852: 	// bl 0x8242ee40
43853: 	ctx.lr = 0x8242E114;
43854: 	sub_8242EE40(ctx, base);
43855: loc_8242E114:
43856: 	// lwz r4,120(r31)
43857: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 120);
43858: 	// b 0x8242e364
43859: 	goto loc_8242E364;

=== DIRECT +124 LOAD CANDIDATE in sub_8242DDF0 harmonyrecomp_recomp.19.cpp:43932 (lines 43910-43954) ===
43910: 	goto loc_8242E114;
43911: loc_8242E174:
43912: 	// li r3,2
43913: 	ctx.r3.s64 = 2;
43914: 	// bl 0x823dc490
43915: 	ctx.lr = 0x8242E17C;
43916: 	sub_823DC490(ctx, base);
43917: 	// clrlwi. r11,r3,24
43918: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
43919: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
43920: 	// beq 0x8242e210
43921: 	if (ctx.cr0.eq) goto loc_8242E210;
43922: 	// li r3,2
43923: 	ctx.r3.s64 = 2;
43924: 	// bl 0x823dc528
43925: 	ctx.lr = 0x8242E18C;
43926: 	sub_823DC528(ctx, base);
43927: 	// clrlwi. r11,r3,24
43928: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
43929: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
43930: 	// beq 0x8242e370
43931: 	if (ctx.cr0.eq) goto loc_8242E370;
43932: 	// lwz r9,124(r31)
43933: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
43934: 	// lwz r10,120(r31)
43935: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 120);
43936: 	// addi r11,r9,-1
43937: 	ctx.r11.s64 = ctx.r9.s64 + -1;
43938: 	// cmpw cr6,r10,r11
43939: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r11.s32, ctx.xer);
43940: 	// bne cr6,0x8242e1c8
43941: 	if (!ctx.cr6.eq) goto loc_8242E1C8;
43942: 	// li r3,2
43943: 	ctx.r3.s64 = 2;
43944: 	// bl 0x823dc3f8
43945: 	ctx.lr = 0x8242E1B0;
43946: 	sub_823DC3F8(ctx, base);
43947: 	// clrlwi. r11,r3,24
43948: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
43949: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
43950: 	// beq 0x8242e370
43951: 	if (ctx.cr0.eq) goto loc_8242E370;
43952: 	// li r11,0
43953: 	ctx.r11.s64 = 0;
43954: 	// li r4,0

=== DIRECT +124 LOAD CANDIDATE in sub_8242DDF0 harmonyrecomp_recomp.19.cpp:44116 (lines 44094-44138) ===
44094: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
44095: 	// beq 0x8242e370
44096: 	if (ctx.cr0.eq) goto loc_8242E370;
44097: 	// bl 0x82223348
44098: 	ctx.lr = 0x8242E2B4;
44099: 	sub_82223348(ctx, base);
44100: 	// mr r11,r3
44101: 	ctx.r11.u64 = ctx.r3.u64;
44102: 	// li r3,10
44103: 	ctx.r3.s64 = 10;
44104: 	// lwz r4,4(r11)
44105: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
44106: 	// bl 0x824452a0
44107: 	ctx.lr = 0x8242E2C4;
44108: 	sub_824452A0(ctx, base);
44109: 	// clrlwi. r11,r3,24
44110: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
44111: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
44112: 	// beq 0x8242e370
44113: 	if (ctx.cr0.eq) goto loc_8242E370;
44114: 	// lwz r10,120(r31)
44115: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 120);
44116: 	// lwz r11,124(r31)
44117: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
44118: 	// addi r10,r10,6
44119: 	ctx.r10.s64 = ctx.r10.s64 + 6;
44120: 	// addi r9,r11,-1
44121: 	ctx.r9.s64 = ctx.r11.s64 + -1;
44122: 	// stw r10,120(r31)
44123: 	REX_STORE_U32(ctx.r31.u32 + 120, ctx.r10.u32);
44124: 	// cmpw cr6,r10,r9
44125: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, ctx.r9.s32, ctx.xer);
44126: 	// ble cr6,0x8242e2ec
44127: 	if (!ctx.cr6.gt) goto loc_8242E2EC;
44128: 	// stw r9,120(r31)
44129: 	REX_STORE_U32(ctx.r31.u32 + 120, ctx.r9.u32);
44130: loc_8242E2EC:
44131: 	// addi r11,r11,-7
44132: 	ctx.r11.s64 = ctx.r11.s64 + -7;
44133: 	// lwz r9,128(r31)
44134: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
44135: 	// li r10,0
44136: 	ctx.r10.s64 = 0;
44137: 	// addi r9,r9,6
44138: 	ctx.r9.s64 = ctx.r9.s64 + 6;

=== DIRECT +124 LOAD CANDIDATE in sub_8242E5E8 harmonyrecomp_recomp.19.cpp:44717 (lines 44695-44739) ===
44695: 	// li r11,1
44696: 	ctx.r11.s64 = 1;
44697: 	// bne 0x8242e6a4
44698: 	if (!ctx.cr0.eq) goto loc_8242E6A4;
44699: loc_8242E6A0:
44700: 	// li r11,0
44701: 	ctx.r11.s64 = 0;
44702: loc_8242E6A4:
44703: 	// lwz r9,136(r31)
44704: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
44705: 	// li r8,7
44706: 	ctx.r8.s64 = 7;
44707: 	// stb r11,134(r31)
44708: 	REX_STORE_U8(ctx.r31.u32 + 134, ctx.r11.u8);
44709: 	// lbz r11,152(r10)
44710: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r10.u32 + 152);
44711: 	// stb r11,133(r31)
44712: 	REX_STORE_U8(ctx.r31.u32 + 133, ctx.r11.u8);
44713: 	// stw r8,16(r9)
44714: 	REX_STORE_U32(ctx.r9.u32 + 16, ctx.r8.u32);
44715: 	// lwz r11,136(r31)
44716: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
44717: 	// lwz r10,124(r31)
44718: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
44719: 	// stw r10,12(r11)
44720: 	REX_STORE_U32(ctx.r11.u32 + 12, ctx.r10.u32);
44721: 	// lwz r11,136(r31)
44722: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
44723: 	// lwz r10,128(r31)
44724: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
44725: 	// stw r10,20(r11)
44726: 	REX_STORE_U32(ctx.r11.u32 + 20, ctx.r10.u32);
44727: 	// lwz r11,136(r31)
44728: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
44729: 	// lwz r3,36(r11)
44730: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 36);
44731: 	// bl 0x823d2520
44732: 	ctx.lr = 0x8242E6E0;
44733: 	sub_823D2520(ctx, base);
44734: 	// lwz r3,140(r31)
44735: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 140);
44736: 	// cmplwi cr6,r3,0
44737: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
44738: 	// beq cr6,0x8242e6f4
44739: 	if (ctx.cr6.eq) goto loc_8242E6F4;

=== DIRECT +124 LOAD CANDIDATE in sub_8242E710 harmonyrecomp_recomp.19.cpp:45118 (lines 45096-45140) ===
45096: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 132);
45097: 	// cmplwi r11,0
45098: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
45099: 	// beq 0x8242e938
45100: 	if (ctx.cr0.eq) goto loc_8242E938;
45101: 	// lwz r3,100(r31)
45102: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 100);
45103: 	// bl 0x823dcbc0
45104: 	ctx.lr = 0x8242E938;
45105: 	sub_823DCBC0(ctx, base);
45106: loc_8242E938:
45107: 	// cmplwi cr6,r24,0
45108: 	ctx.cr6.compare<uint32_t>(ctx.r24.u32, 0, ctx.xer);
45109: 	// beq cr6,0x8242e98c
45110: 	if (ctx.cr6.eq) goto loc_8242E98C;
45111: 	// lwz r3,136(r31)
45112: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 136);
45113: 	// bl 0x823dfa40
45114: 	ctx.lr = 0x8242E948;
45115: 	sub_823DFA40(ctx, base);
45116: 	// lwz r11,128(r31)
45117: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
45118: 	// lwz r10,124(r31)
45119: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
45120: 	// neg r9,r11
45121: 	ctx.r9.s64 = static_cast<int64_t>(-ctx.r11.u64);
45122: 	// cmpwi cr6,r10,7
45123: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 7, ctx.xer);
45124: 	// andc r9,r9,r11
45125: 	ctx.r9.u64 = ctx.r9.u64 & ~ctx.r11.u64;
45126: 	// rlwinm r9,r9,1,31,31
45127: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 1) & 0x1;
45128: 	// ble cr6,0x8242e974
45129: 	if (!ctx.cr6.gt) goto loc_8242E974;
45130: 	// addi r10,r10,-7
45131: 	ctx.r10.s64 = ctx.r10.s64 + -7;
45132: 	// cmpw cr6,r11,r10
45133: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r10.s32, ctx.xer);
45134: 	// li r11,1
45135: 	ctx.r11.s64 = 1;
45136: 	// blt cr6,0x8242e978
45137: 	if (ctx.cr6.lt) goto loc_8242E978;
45138: loc_8242E974:
45139: 	// li r11,0
45140: 	ctx.r11.s64 = 0;

=== DIRECT +124 LOAD CANDIDATE in sub_8242EE40 harmonyrecomp_recomp.19.cpp:45880 (lines 45858-45902) ===
45858: 	ctx.r1.s64 = ctx.r1.s64 + 128;
45859: 	// b 0x8275670c
45860: 	__restgprlr_29(ctx, base);
45861: 	return;
45862: }
45863: 
45864: DEFINE_REX_FUNC(sub_8242EE40) {
45865: 	REX_FUNC_PROLOGUE();
45866: 	uint32_t ea{};
45867: 	// mflr r12
45868: 	ctx.r12.u64 = ctx.lr;
45869: 	// bl 0x827566b0
45870: 	ctx.lr = 0x8242EE48;
45871: 	__savegprlr_26(ctx, base);
45872: 	// stwu r1,-400(r1)
45873: 	ea = -400 + ctx.r1.u32;
45874: 	REX_STORE_U32(ea, ctx.r1.u32);
45875: 	ctx.r1.u32 = ea;
45876: 	// stw r4,128(r3)
45877: 	REX_STORE_U32(ctx.r3.u32 + 128, ctx.r4.u32);
45878: 	// mr r27,r3
45879: 	ctx.r27.u64 = ctx.r3.u64;
45880: 	// lwz r11,124(r3)
45881: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 124);
45882: 	// cmpwi cr6,r11,7
45883: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 7, ctx.xer);
45884: 	// li r26,7
45885: 	ctx.r26.s64 = 7;
45886: 	// bgt cr6,0x8242ee68
45887: 	if (ctx.cr6.gt) goto loc_8242EE68;
45888: 	// mr r26,r11
45889: 	ctx.r26.u64 = ctx.r11.u64;
45890: loc_8242EE68:
45891: 	// lis r11,-32227
45892: 	ctx.r11.s64 = -2112028672;
45893: 	// li r31,0
45894: 	ctx.r31.s64 = 0;
45895: 	// addi r29,r11,-17244
45896: 	ctx.r29.s64 = ctx.r11.s64 + -17244;
45897: 	// mr r30,r29
45898: 	ctx.r30.u64 = ctx.r29.u64;
45899: loc_8242EE78:
45900: 	// lwz r28,0(r30)
45901: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
45902: 	// cmpw cr6,r31,r26

=== DIRECT +124 LOAD CANDIDATE in sub_8225A480 harmonyrecomp_recomp.2.cpp:5740 (lines 5718-5762) ===
5718: 	// lbz r10,0(r11)
5719: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
5720: 	// cmplwi r10,0
5721: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
5722: 	// bne 0x8225a50c
5723: 	if (!ctx.cr0.eq) goto loc_8225A50C;
5724: loc_8225A4F8:
5725: 	// addi r31,r31,1
5726: 	ctx.r31.s64 = ctx.r31.s64 + 1;
5727: 	// addi r11,r11,3856
5728: 	ctx.r11.s64 = ctx.r11.s64 + 3856;
5729: 	// cmplwi cr6,r31,8
5730: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 8, ctx.xer);
5731: 	// blt cr6,0x8225a4e0
5732: 	if (ctx.cr6.lt) goto loc_8225A4E0;
5733: 	// b 0x8225a840
5734: 	goto loc_8225A840;
5735: loc_8225A50C:
5736: 	// lwz r11,0(r30)
5737: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
5738: 	// mr r3,r30
5739: 	ctx.r3.u64 = ctx.r30.u64;
5740: 	// lwz r11,124(r11)
5741: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
5742: 	// mtctr r11
5743: 	ctx.ctr.u64 = ctx.r11.u64;
5744: 	// bctrl 
5745: 	ctx.lr = 0x8225A520;
5746: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
5747: 	// lhz r11,6(r29)
5748: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r29.u32 + 6);
5749: 	// lis r24,-32226
5750: 	ctx.r24.s64 = -2111963136;
5751: 	// lwz r10,0(r30)
5752: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
5753: 	// addi r5,r1,96
5754: 	ctx.r5.s64 = ctx.r1.s64 + 96;
5755: 	// extsw r11,r11
5756: 	ctx.r11.s64 = ctx.r11.s32;
5757: 	// fmr f30,f1
5758: 	ctx.fpscr.disableFlushMode();
5759: 	ctx.f30.f64 = ctx.f1.f64;
5760: 	// addi r4,r1,84
5761: 	ctx.r4.s64 = ctx.r1.s64 + 84;
5762: 	// std r11,88(r1)

=== DIRECT +124 LOAD CANDIDATE in sub_8225E178 harmonyrecomp_recomp.2.cpp:15314 (lines 15292-15336) ===
15292: 	// lwz r10,0(r11)
15293: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
15294: 	// cmplw cr6,r10,r9
15295: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
15296: 	// bne cr6,0x8225e1e0
15297: 	if (!ctx.cr6.eq) goto loc_8225E1E0;
15298: 	// lwz r3,4(r11)
15299: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
15300: loc_8225E1E0:
15301: 	// stw r3,20(r31)
15302: 	REX_STORE_U32(ctx.r31.u32 + 20, ctx.r3.u32);
15303: 	// cmplwi cr6,r3,0
15304: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15305: 	// beq cr6,0x8225e2f0
15306: 	if (ctx.cr6.eq) goto loc_8225E2F0;
15307: 	// addi r4,r31,28
15308: 	ctx.r4.s64 = ctx.r31.s64 + 28;
15309: 	// bl 0x82448730
15310: 	ctx.lr = 0x8225E1F4;
15311: 	sub_82448730(ctx, base);
15312: 	// lis r11,-32218
15313: 	ctx.r11.s64 = -2111438848;
15314: 	// lwz r10,124(r31)
15315: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
15316: 	// addi r11,r11,-7336
15317: 	ctx.r11.s64 = ctx.r11.s64 + -7336;
15318: 	// cmplw cr6,r10,r11
15319: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
15320: 	// beq cr6,0x8225e234
15321: 	if (ctx.cr6.eq) goto loc_8225E234;
15322: 	// lwz r3,16(r31)
15323: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 16);
15324: 	// bl 0x8245cd58
15325: 	ctx.lr = 0x8225E210;
15326: 	sub_8245CD58(ctx, base);
15327: 	// cmplwi r3,0
15328: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15329: 	// bne 0x8225e234
15330: 	if (!ctx.cr0.eq) goto loc_8225E234;
15331: 	// lis r11,-32240
15332: 	ctx.r11.s64 = -2112880640;
15333: 	// stb r29,128(r31)
15334: 	REX_STORE_U8(ctx.r31.u32 + 128, ctx.r29.u8);
15335: 	// lis r10,-32218
15336: 	ctx.r10.s64 = -2111438848;

=== DIRECT +124 LOAD CANDIDATE in sub_8225E178 harmonyrecomp_recomp.2.cpp:15447 (lines 15425-15469) ===
15425: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
15426: 	// lfs f13,80(r1)
15427: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
15428: 	ctx.f13.f64 = double(temp.f32);
15429: 	// stfs f13,80(r1)
15430: 	temp.f32 = float(ctx.f13.f64);
15431: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
15432: 	// stfs f0,84(r1)
15433: 	temp.f32 = float(ctx.f0.f64);
15434: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
15435: 	// beq cr6,0x8225e2d4
15436: 	if (ctx.cr6.eq) goto loc_8225E2D4;
15437: 	// addi r4,r1,80
15438: 	ctx.r4.s64 = ctx.r1.s64 + 80;
15439: 	// bl 0x82448730
15440: 	ctx.lr = 0x8225E2D4;
15441: 	sub_82448730(ctx, base);
15442: loc_8225E2D4:
15443: 	// ld r11,80(r1)
15444: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
15445: 	// mr r3,r31
15446: 	ctx.r3.u64 = ctx.r31.u64;
15447: 	// lwz r10,124(r31)
15448: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
15449: 	// fmr f1,f31
15450: 	ctx.fpscr.disableFlushMode();
15451: 	ctx.f1.f64 = ctx.f31.f64;
15452: 	// std r11,36(r31)
15453: 	REX_STORE_U64(ctx.r31.u32 + 36, ctx.r11.u64);
15454: 	// mtctr r10
15455: 	ctx.ctr.u64 = ctx.r10.u64;
15456: 	// bctrl 
15457: 	ctx.lr = 0x8225E2F0;
15458: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
15459: loc_8225E2F0:
15460: 	// addi r1,r1,144
15461: 	ctx.r1.s64 = ctx.r1.s64 + 144;
15462: 	// lfd f31,-40(r1)
15463: 	ctx.fpscr.disableFlushMode();
15464: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -40);
15465: 	// b 0x8275670c
15466: 	__restgprlr_29(ctx, base);
15467: 	return;
15468: }
15469: 

=== DIRECT +124 LOAD CANDIDATE in sub_8225F0A8 harmonyrecomp_recomp.2.cpp:18296 (lines 18274-18318) ===
18274: 	goto loc_8225F570;
18275: loc_8225F51C:
18276: 	// lwz r11,108(r1)
18277: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 108);
18278: 	// b 0x8225f570
18279: 	goto loc_8225F570;
18280: loc_8225F524:
18281: 	// lwz r11,112(r1)
18282: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 112);
18283: 	// b 0x8225f570
18284: 	goto loc_8225F570;
18285: loc_8225F52C:
18286: 	// lwz r11,116(r1)
18287: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
18288: 	// b 0x8225f570
18289: 	goto loc_8225F570;
18290: loc_8225F534:
18291: 	// lwz r11,120(r1)
18292: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 120);
18293: 	// b 0x8225f570
18294: 	goto loc_8225F570;
18295: loc_8225F53C:
18296: 	// lwz r11,124(r1)
18297: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
18298: 	// b 0x8225f570
18299: 	goto loc_8225F570;
18300: loc_8225F544:
18301: 	// lwz r11,128(r1)
18302: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 128);
18303: 	// b 0x8225f570
18304: 	goto loc_8225F570;
18305: loc_8225F54C:
18306: 	// mr r11,r19
18307: 	ctx.r11.u64 = ctx.r19.u64;
18308: 	// b 0x8225f570
18309: 	goto loc_8225F570;
18310: loc_8225F554:
18311: 	// mr r11,r18
18312: 	ctx.r11.u64 = ctx.r18.u64;
18313: 	// b 0x8225f570
18314: 	goto loc_8225F570;
18315: loc_8225F55C:
18316: 	// mr r11,r14
18317: 	ctx.r11.u64 = ctx.r14.u64;
18318: 	// b 0x8225f570

=== DIRECT +124 LOAD CANDIDATE in sub_82260FF0 harmonyrecomp_recomp.2.cpp:22464 (lines 22442-22486) ===
22442: 	ctx.r11.s64 = -2112880640;
22443: 	// addi r10,r11,12252
22444: 	ctx.r10.s64 = ctx.r11.s64 + 12252;
22445: 	// lfs f29,80(r29)
22446: 	ctx.fpscr.disableFlushMode();
22447: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 80);
22448: 	ctx.f29.f64 = double(temp.f32);
22449: 	// lfs f0,0(r30)
22450: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 0);
22451: 	ctx.f0.f64 = double(temp.f32);
22452: 	// fmuls f0,f0,f29
22453: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f29.f64));
22454: 	// lfs f30,12252(r11)
22455: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12252);
22456: 	ctx.f30.f64 = double(temp.f32);
22457: 	// lfs f31,232(r10)
22458: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 232);
22459: 	ctx.f31.f64 = double(temp.f32);
22460: 	// lwz r11,80(r1)
22461: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
22462: 	// fcmpu cr6,f0,f31
22463: 	ctx.cr6.compare(ctx.f0.f64, ctx.f31.f64);
22464: 	// lfs f13,124(r11)
22465: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
22466: 	ctx.f13.f64 = double(temp.f32);
22467: 	// lfs f12,4(r11)
22468: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 4);
22469: 	ctx.f12.f64 = double(temp.f32);
22470: 	// fsubs f13,f12,f13
22471: 	ctx.f13.f64 = double(float(ctx.f12.f64 - ctx.f13.f64));
22472: 	// bge cr6,0x82261120
22473: 	if (!ctx.cr6.lt) goto loc_82261120;
22474: 	// fmr f0,f31
22475: 	ctx.f0.f64 = ctx.f31.f64;
22476: 	// b 0x8226112c
22477: 	goto loc_8226112C;
22478: loc_82261120:
22479: 	// fcmpu cr6,f0,f30
22480: 	ctx.fpscr.disableFlushMode();
22481: 	ctx.cr6.compare(ctx.f0.f64, ctx.f30.f64);
22482: 	// ble cr6,0x8226112c
22483: 	if (!ctx.cr6.gt) goto loc_8226112C;
22484: 	// fmr f0,f30
22485: 	ctx.f0.f64 = ctx.f30.f64;
22486: loc_8226112C:

=== DIRECT +124 LOAD CANDIDATE in sub_82260FF0 harmonyrecomp_recomp.2.cpp:22553 (lines 22531-22575) ===
22531: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 20);
22532: 	// mtctr r11
22533: 	ctx.ctr.u64 = ctx.r11.u64;
22534: 	// bctrl 
22535: 	ctx.lr = 0x82261180;
22536: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
22537: 	// lis r10,-32228
22538: 	ctx.r10.s64 = -2112094208;
22539: 	// lfs f12,0(r30)
22540: 	ctx.fpscr.disableFlushMode();
22541: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 0);
22542: 	ctx.f12.f64 = double(temp.f32);
22543: 	// lfs f13,2924(r29)
22544: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 2924);
22545: 	ctx.f13.f64 = double(temp.f32);
22546: 	// lwz r11,80(r1)
22547: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
22548: 	// lfs f0,1808(r10)
22549: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 1808);
22550: 	ctx.f0.f64 = double(temp.f32);
22551: 	// fsubs f0,f12,f0
22552: 	ctx.f0.f64 = double(float(ctx.f12.f64 - ctx.f0.f64));
22553: 	// lfs f12,124(r11)
22554: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
22555: 	ctx.f12.f64 = double(temp.f32);
22556: 	// lfs f11,4(r11)
22557: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 4);
22558: 	ctx.f11.f64 = double(temp.f32);
22559: 	// fsubs f12,f11,f12
22560: 	ctx.f12.f64 = double(float(ctx.f11.f64 - ctx.f12.f64));
22561: 	// fmuls f0,f0,f13
22562: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f13.f64));
22563: 	// fcmpu cr6,f0,f31
22564: 	ctx.cr6.compare(ctx.f0.f64, ctx.f31.f64);
22565: 	// bge cr6,0x822611b8
22566: 	if (!ctx.cr6.lt) goto loc_822611B8;
22567: 	// fmr f0,f31
22568: 	ctx.f0.f64 = ctx.f31.f64;
22569: 	// b 0x822611c4
22570: 	goto loc_822611C4;
22571: loc_822611B8:
22572: 	// fcmpu cr6,f0,f30
22573: 	ctx.fpscr.disableFlushMode();
22574: 	ctx.cr6.compare(ctx.f0.f64, ctx.f30.f64);
22575: 	// ble cr6,0x822611c4

=== DIRECT +124 LOAD CANDIDATE in sub_82260FF0 harmonyrecomp_recomp.2.cpp:22638 (lines 22616-22660) ===
22616: 	REX_STORE_U32(ctx.r11.u32 + 76, temp.u32);
22617: 	// lwz r3,0(r28)
22618: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
22619: 	// lwz r11,0(r3)
22620: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
22621: 	// lwz r11,20(r11)
22622: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 20);
22623: 	// mtctr r11
22624: 	ctx.ctr.u64 = ctx.r11.u64;
22625: 	// bctrl 
22626: 	ctx.lr = 0x82261214;
22627: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
22628: 	// lis r10,0
22629: 	ctx.r10.s64 = 0;
22630: 	// lwz r11,80(r1)
22631: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
22632: 	// ori r10,r10,62656
22633: 	ctx.r10.u64 = ctx.r10.u64 | 62656;
22634: 	// lfs f13,4(r11)
22635: 	ctx.fpscr.disableFlushMode();
22636: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 4);
22637: 	ctx.f13.f64 = double(temp.f32);
22638: 	// lfs f12,124(r11)
22639: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
22640: 	ctx.f12.f64 = double(temp.f32);
22641: 	// lfsx f0,r31,r10
22642: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + ctx.r10.u32);
22643: 	ctx.f0.f64 = double(temp.f32);
22644: 	// fsubs f13,f13,f12
22645: 	ctx.f13.f64 = double(float(ctx.f13.f64 - ctx.f12.f64));
22646: 	// fmuls f0,f0,f29
22647: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f29.f64));
22648: 	// fcmpu cr6,f0,f31
22649: 	ctx.cr6.compare(ctx.f0.f64, ctx.f31.f64);
22650: 	// bge cr6,0x82261244
22651: 	if (!ctx.cr6.lt) goto loc_82261244;
22652: 	// fmr f0,f31
22653: 	ctx.f0.f64 = ctx.f31.f64;
22654: 	// b 0x82261250
22655: 	goto loc_82261250;
22656: loc_82261244:
22657: 	// fcmpu cr6,f0,f30
22658: 	ctx.fpscr.disableFlushMode();
22659: 	ctx.cr6.compare(ctx.f0.f64, ctx.f30.f64);
22660: 	// ble cr6,0x82261250

=== DIRECT +124 LOAD CANDIDATE in sub_82260FF0 harmonyrecomp_recomp.2.cpp:22668 (lines 22646-22690) ===
22646: 	// fmuls f0,f0,f29
22647: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f29.f64));
22648: 	// fcmpu cr6,f0,f31
22649: 	ctx.cr6.compare(ctx.f0.f64, ctx.f31.f64);
22650: 	// bge cr6,0x82261244
22651: 	if (!ctx.cr6.lt) goto loc_82261244;
22652: 	// fmr f0,f31
22653: 	ctx.f0.f64 = ctx.f31.f64;
22654: 	// b 0x82261250
22655: 	goto loc_82261250;
22656: loc_82261244:
22657: 	// fcmpu cr6,f0,f30
22658: 	ctx.fpscr.disableFlushMode();
22659: 	ctx.cr6.compare(ctx.f0.f64, ctx.f30.f64);
22660: 	// ble cr6,0x82261250
22661: 	if (!ctx.cr6.gt) goto loc_82261250;
22662: 	// fmr f0,f30
22663: 	ctx.f0.f64 = ctx.f30.f64;
22664: loc_82261250:
22665: 	// fsubs f12,f30,f0
22666: 	ctx.fpscr.disableFlushMode();
22667: 	ctx.f12.f64 = double(float(ctx.f30.f64 - ctx.f0.f64));
22668: 	// lfs f11,124(r11)
22669: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
22670: 	ctx.f11.f64 = double(temp.f32);
22671: 	// fmadds f11,f12,f13,f11
22672: 	ctx.f11.f64 = double(float(std::fma(ctx.f12.f64, ctx.f13.f64, ctx.f11.f64)));
22673: 	// stfs f11,124(r11)
22674: 	temp.f32 = float(ctx.f11.f64);
22675: 	REX_STORE_U32(ctx.r11.u32 + 124, temp.u32);
22676: 	// lwz r11,80(r1)
22677: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
22678: 	// lfs f11,84(r11)
22679: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 84);
22680: 	ctx.f11.f64 = double(temp.f32);
22681: 	// fmadds f13,f12,f13,f11
22682: 	ctx.f13.f64 = double(float(std::fma(ctx.f12.f64, ctx.f13.f64, ctx.f11.f64)));
22683: 	// stfs f13,84(r11)
22684: 	temp.f32 = float(ctx.f13.f64);
22685: 	REX_STORE_U32(ctx.r11.u32 + 84, temp.u32);
22686: 	// lwz r11,80(r1)
22687: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
22688: 	// stfs f0,156(r11)
22689: 	temp.f32 = float(ctx.f0.f64);
22690: 	REX_STORE_U32(ctx.r11.u32 + 156, temp.u32);

=== DIRECT +124 LOAD CANDIDATE in sub_82260FF0 harmonyrecomp_recomp.2.cpp:22865 (lines 22843-22887) ===
22843: 	REX_STORE_U64(ctx.r1.u32 + 208, ctx.f13.u64);
22844: 	// lwz r10,160(r10)
22845: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 160);
22846: 	// stfd f0,216(r1)
22847: 	REX_STORE_U64(ctx.r1.u32 + 216, ctx.f0.u64);
22848: 	// lhz r5,214(r1)
22849: 	ctx.r5.u64 = REX_LOAD_U16(ctx.r1.u32 + 214);
22850: 	// lhz r4,222(r1)
22851: 	ctx.r4.u64 = REX_LOAD_U16(ctx.r1.u32 + 222);
22852: 	// stb r9,83(r1)
22853: 	REX_STORE_U8(ctx.r1.u32 + 83, ctx.r9.u8);
22854: 	// mtctr r10
22855: 	ctx.ctr.u64 = ctx.r10.u64;
22856: 	// bctrl 
22857: 	ctx.lr = 0x82261388;
22858: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
22859: 	// lwz r11,248(r31)
22860: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
22861: 	// lwzx r3,r11,r24
22862: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r24.u32);
22863: 	// lwz r11,0(r3)
22864: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
22865: 	// lwz r11,124(r11)
22866: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
22867: 	// mtctr r11
22868: 	ctx.ctr.u64 = ctx.r11.u64;
22869: 	// bctrl 
22870: 	ctx.lr = 0x822613A0;
22871: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
22872: 	// clrldi r11,r28,32
22873: 	ctx.r11.u64 = ctx.r28.u64 & 0xFFFFFFFF;
22874: 	// lwz r10,248(r31)
22875: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
22876: 	// lfs f0,-7164(r27)
22877: 	ctx.fpscr.disableFlushMode();
22878: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + -7164);
22879: 	ctx.f0.f64 = double(temp.f32);
22880: 	// std r11,96(r1)
22881: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.r11.u64);
22882: 	// lfd f13,96(r1)
22883: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 96);
22884: 	// fcfid f13,f13
22885: 	ctx.f13.f64 = double(ctx.f13.s64);
22886: 	// lwzx r3,r10,r24
22887: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r24.u32);

=== DIRECT +124 LOAD CANDIDATE in sub_82260FF0 harmonyrecomp_recomp.2.cpp:23224 (lines 23202-23246) ===
23202: 	// stfd f0,216(r1)
23203: 	REX_STORE_U64(ctx.r1.u32 + 216, ctx.f0.u64);
23204: 	// lfs f0,240(r1)
23205: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 240);
23206: 	ctx.f0.f64 = double(temp.f32);
23207: 	// fctiwz f0,f0
23208: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
23209: 	// stfd f0,96(r1)
23210: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
23211: 	// lhz r5,102(r1)
23212: 	ctx.r5.u64 = REX_LOAD_U16(ctx.r1.u32 + 102);
23213: 	// lhz r4,222(r1)
23214: 	ctx.r4.u64 = REX_LOAD_U16(ctx.r1.u32 + 222);
23215: 	// bctrl 
23216: 	ctx.lr = 0x822615C4;
23217: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
23218: 	// lwz r11,248(r31)
23219: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
23220: 	// lwzx r3,r11,r24
23221: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r24.u32);
23222: 	// lwz r11,0(r3)
23223: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
23224: 	// lwz r11,124(r11)
23225: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
23226: 	// mtctr r11
23227: 	ctx.ctr.u64 = ctx.r11.u64;
23228: 	// bctrl 
23229: 	ctx.lr = 0x822615DC;
23230: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
23231: 	// clrldi r11,r28,32
23232: 	ctx.r11.u64 = ctx.r28.u64 & 0xFFFFFFFF;
23233: 	// lwz r10,248(r31)
23234: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
23235: 	// lfs f0,-7164(r27)
23236: 	ctx.fpscr.disableFlushMode();
23237: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + -7164);
23238: 	ctx.f0.f64 = double(temp.f32);
23239: 	// std r11,208(r1)
23240: 	REX_STORE_U64(ctx.r1.u32 + 208, ctx.r11.u64);
23241: 	// lfd f13,208(r1)
23242: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 208);
23243: 	// fcfid f13,f13
23244: 	ctx.f13.f64 = double(ctx.f13.s64);
23245: 	// lwzx r3,r10,r24
23246: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r24.u32);

=== DIRECT +124 LOAD CANDIDATE in sub_82265148 harmonyrecomp_recomp.2.cpp:32506 (lines 32484-32528) ===
32484: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);
32485: 	// bge cr6,0x82265404
32486: 	if (!ctx.cr6.lt) goto loc_82265404;
32487: 	// lfsx f0,r31,r29
32488: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + ctx.r29.u32);
32489: 	ctx.f0.f64 = double(temp.f32);
32490: 	// add r28,r31,r29
32491: 	ctx.r28.u64 = ctx.r31.u64 + ctx.r29.u64;
32492: 	// fadds f13,f0,f26
32493: 	ctx.f13.f64 = double(float(ctx.f0.f64 + ctx.f26.f64));
32494: 	// lfs f0,-1008(r27)
32495: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + -1008);
32496: 	ctx.f0.f64 = double(temp.f32);
32497: 	// stfsx f13,r31,r29
32498: 	temp.f32 = float(ctx.f13.f64);
32499: 	REX_STORE_U32(ctx.r31.u32 + ctx.r29.u32, temp.u32);
32500: 	// fcmpu cr6,f13,f0
32501: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);
32502: 	// ble cr6,0x822653f4
32503: 	if (!ctx.cr6.gt) goto loc_822653F4;
32504: 	// lis r10,-32228
32505: 	ctx.r10.s64 = -2112094208;
32506: 	// lfs f30,124(r11)
32507: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 124);
32508: 	ctx.f30.f64 = double(temp.f32);
32509: 	// lfs f28,0(r11)
32510: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 0);
32511: 	ctx.f28.f64 = double(temp.f32);
32512: 	// lis r11,-32113
32513: 	ctx.r11.s64 = -2104557568;
32514: 	// addi r29,r10,-6620
32515: 	ctx.r29.s64 = ctx.r10.s64 + -6620;
32516: 	// lfs f27,0(r27)
32517: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 0);
32518: 	ctx.f27.f64 = double(temp.f32);
32519: 	// lis r10,-32226
32520: 	ctx.r10.s64 = -2111963136;
32521: 	// lis r24,-32110
32522: 	ctx.r24.s64 = -2104360960;
32523: 	// addi r26,r11,22392
32524: 	ctx.r26.s64 = ctx.r11.s64 + 22392;
32525: 	// addi r25,r10,7088
32526: 	ctx.r25.s64 = ctx.r10.s64 + 7088;
32527: 	// lfs f31,0(r29)
32528: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 0);

=== DIRECT +124 LOAD CANDIDATE in sub_82267720 harmonyrecomp_recomp.2.cpp:39934 (lines 39912-39956) ===
39912: 	// std r10,120(r1)
39913: 	REX_STORE_U64(ctx.r1.u32 + 120, ctx.r10.u64);
39914: 	// addi r10,r1,96
39915: 	ctx.r10.s64 = ctx.r1.s64 + 96;
39916: 	// lfs f0,27796(r9)
39917: 	ctx.fpscr.disableFlushMode();
39918: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 27796);
39919: 	ctx.f0.f64 = double(temp.f32);
39920: 	// addi r9,r1,208
39921: 	ctx.r9.s64 = ctx.r1.s64 + 208;
39922: 	// lfsx f13,r31,r11
39923: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + ctx.r11.u32);
39924: 	ctx.f13.f64 = double(temp.f32);
39925: 	// lis r11,-32224
39926: 	ctx.r11.s64 = -2111832064;
39927: 	// fmuls f12,f13,f0
39928: 	ctx.f12.f64 = double(float(ctx.f13.f64 * ctx.f0.f64));
39929: 	// lfs f0,12484(r8)
39930: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 12484);
39931: 	ctx.f0.f64 = double(temp.f32);
39932: 	// fmuls f13,f13,f0
39933: 	ctx.f13.f64 = double(float(ctx.f13.f64 * ctx.f0.f64));
39934: 	// lfs f0,124(r1)
39935: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
39936: 	ctx.f0.f64 = double(temp.f32);
39937: 	// stfs f12,212(r1)
39938: 	temp.f32 = float(ctx.f12.f64);
39939: 	REX_STORE_U32(ctx.r1.u32 + 212, temp.u32);
39940: 	// addi r8,r1,160
39941: 	ctx.r8.s64 = ctx.r1.s64 + 160;
39942: 	// stfs f12,220(r1)
39943: 	temp.f32 = float(ctx.f12.f64);
39944: 	REX_STORE_U32(ctx.r1.u32 + 220, temp.u32);
39945: 	// addi r11,r11,-29408
39946: 	ctx.r11.s64 = ctx.r11.s64 + -29408;
39947: 	// stfs f12,208(r1)
39948: 	temp.f32 = float(ctx.f12.f64);
39949: 	REX_STORE_U32(ctx.r1.u32 + 208, temp.u32);
39950: 	// addi r29,r1,192
39951: 	ctx.r29.s64 = ctx.r1.s64 + 192;
39952: 	// stfs f12,216(r1)
39953: 	temp.f32 = float(ctx.f12.f64);
39954: 	REX_STORE_U32(ctx.r1.u32 + 216, temp.u32);
39955: 	// addi r28,r1,96
39956: 	ctx.r28.s64 = ctx.r1.s64 + 96;

=== DIRECT +124 LOAD CANDIDATE in sub_82268368 harmonyrecomp_recomp.2.cpp:40841 (lines 40819-40863) ===
40819: 	// lis r24,0
40820: 	ctx.r24.s64 = 0;
40821: 	// lbz r27,81(r1)
40822: 	ctx.r27.u64 = REX_LOAD_U8(ctx.r1.u32 + 81);
40823: 	// stfsx f31,r11,r29
40824: 	temp.f32 = float(ctx.f31.f64);
40825: 	REX_STORE_U32(ctx.r11.u32 + ctx.r29.u32, temp.u32);
40826: 	// stw r5,112(r1)
40827: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r5.u32);
40828: 	// ori r24,r24,62756
40829: 	ctx.r24.u64 = ctx.r24.u64 | 62756;
40830: 	// stfsx f31,r11,r26
40831: 	temp.f32 = float(ctx.f31.f64);
40832: 	REX_STORE_U32(ctx.r11.u32 + ctx.r26.u32, temp.u32);
40833: 	// lwz r26,92(r1)
40834: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
40835: 	// stw r10,92(r1)
40836: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r10.u32);
40837: 	// lbz r31,80(r1)
40838: 	ctx.r31.u64 = REX_LOAD_U8(ctx.r1.u32 + 80);
40839: 	// lbz r5,83(r1)
40840: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r1.u32 + 83);
40841: 	// lwz r10,124(r1)
40842: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
40843: 	// lwz r29,140(r1)
40844: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r1.u32 + 140);
40845: 	// lwz r8,184(r1)
40846: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r1.u32 + 184);
40847: 	// stbx r27,r11,r23
40848: 	REX_STORE_U8(ctx.r11.u32 + ctx.r23.u32, ctx.r27.u8);
40849: 	// ld r17,160(r1)
40850: 	ctx.r17.u64 = REX_LOAD_U64(ctx.r1.u32 + 160);
40851: 	// lwz r27,144(r1)
40852: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r1.u32 + 144);
40853: 	// lbz r19,82(r1)
40854: 	ctx.r19.u64 = REX_LOAD_U8(ctx.r1.u32 + 82);
40855: 	// stbx r5,r11,r26
40856: 	REX_STORE_U8(ctx.r11.u32 + ctx.r26.u32, ctx.r5.u8);
40857: 	// stwx r8,r11,r29
40858: 	REX_STORE_U32(ctx.r11.u32 + ctx.r29.u32, ctx.r8.u32);
40859: 	// stbx r31,r11,r15
40860: 	REX_STORE_U8(ctx.r11.u32 + ctx.r15.u32, ctx.r31.u8);
40861: 	// stdx r17,r11,r10
40862: 	REX_STORE_U64(ctx.r11.u32 + ctx.r10.u32, ctx.r17.u64);
40863: 	// lvx128 v63,r0,r27

=== DIRECT +124 LOAD CANDIDATE in sub_82270958 harmonyrecomp_recomp.2.cpp:61263 (lines 61241-61285) ===
61241: 	if (ctx.cr0.eq) goto loc_822709E4;
61242: 	// mr r3,r30
61243: 	ctx.r3.u64 = ctx.r30.u64;
61244: 	// bl 0x82872dec
61245: 	ctx.lr = 0x822709E4;
61246: 	__imp__RtlLeaveCriticalSection(ctx, base);
61247: loc_822709E4:
61248: 	// lbz r11,112(r1)
61249: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r1.u32 + 112);
61250: 	// lis r10,0
61251: 	ctx.r10.s64 = 0;
61252: 	// ori r28,r10,62380
61253: 	ctx.r28.u64 = ctx.r10.u64 | 62380;
61254: 	// cmplwi r11,0
61255: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61256: 	// beq 0x82270aec
61257: 	if (ctx.cr0.eq) goto loc_82270AEC;
61258: 	// lbz r3,121(r1)
61259: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r1.u32 + 121);
61260: 	// bl 0x82440ec0
61261: 	ctx.lr = 0x82270A00;
61262: 	sub_82440EC0(ctx, base);
61263: 	// lwz r11,124(r1)
61264: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
61265: 	// lis r9,-32240
61266: 	ctx.r9.s64 = -2112880640;
61267: 	// lwz r10,136(r1)
61268: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 136);
61269: 	// lis r8,-32226
61270: 	ctx.r8.s64 = -2111963136;
61271: 	// rlwinm r7,r11,16,16,31
61272: 	ctx.r7.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF;
61273: 	// lwz r6,116(r1)
61274: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
61275: 	// rlwinm r4,r10,16,16,31
61276: 	ctx.r4.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 16) & 0xFFFF;
61277: 	// lbz r5,120(r1)
61278: 	ctx.r5.u64 = REX_LOAD_U8(ctx.r1.u32 + 120);
61279: 	// clrlwi r10,r10,16
61280: 	ctx.r10.u64 = ctx.r10.u32 & 0xFFFF;
61281: 	// std r7,88(r1)
61282: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.r7.u64);
61283: 	// lfd f11,88(r1)
61284: 	ctx.fpscr.disableFlushMode();
61285: 	ctx.f11.u64 = REX_LOAD_U64(ctx.r1.u32 + 88);

=== DIRECT +124 LOAD CANDIDATE in sub_82271C80 harmonyrecomp_recomp.2.cpp:64155 (lines 64133-64177) ===
64133: 	REX_STORE_U32(ea, ctx.r1.u32);
64134: 	ctx.r1.u32 = ea;
64135: 	// mr r31,r3
64136: 	ctx.r31.u64 = ctx.r3.u64;
64137: 	// bl 0x82233740
64138: 	ctx.lr = 0x82271C98;
64139: 	sub_82233740(ctx, base);
64140: 	// lis r11,-32240
64141: 	ctx.r11.s64 = -2112880640;
64142: 	// lfs f13,8(r31)
64143: 	ctx.fpscr.disableFlushMode();
64144: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 8);
64145: 	ctx.f13.f64 = double(temp.f32);
64146: 	// addi r11,r11,12252
64147: 	ctx.r11.s64 = ctx.r11.s64 + 12252;
64148: 	// lfs f12,232(r11)
64149: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 232);
64150: 	ctx.f12.f64 = double(temp.f32);
64151: 	// fcmpu cr6,f13,f12
64152: 	ctx.cr6.compare(ctx.f13.f64, ctx.f12.f64);
64153: 	// beq cr6,0x82271d64
64154: 	if (ctx.cr6.eq) goto loc_82271D64;
64155: 	// lfs f0,124(r31)
64156: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
64157: 	ctx.f0.f64 = double(temp.f32);
64158: 	// lis r10,-32226
64159: 	ctx.r10.s64 = -2111963136;
64160: 	// fadds f11,f0,f13
64161: 	ctx.f11.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
64162: 	// lfs f10,116(r31)
64163: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 116);
64164: 	ctx.f10.f64 = double(temp.f32);
64165: 	// addi r10,r10,-2512
64166: 	ctx.r10.s64 = ctx.r10.s64 + -2512;
64167: 	// lwz r9,108(r31)
64168: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 108);
64169: 	// lfs f0,0(r11)
64170: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 0);
64171: 	ctx.f0.f64 = double(temp.f32);
64172: 	// lwz r11,60(r31)
64173: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
64174: 	// stfs f0,72(r31)
64175: 	temp.f32 = float(ctx.f0.f64);
64176: 	REX_STORE_U32(ctx.r31.u32 + 72, temp.u32);
64177: 	// stfs f11,124(r31)

=== DIRECT +124 LOAD CANDIDATE in sub_82271C80 harmonyrecomp_recomp.2.cpp:64229 (lines 64207-64251) ===
64207: 	// lwz r11,60(r31)
64208: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
64209: 	// stfs f13,44(r11)
64210: 	temp.f32 = float(ctx.f13.f64);
64211: 	REX_STORE_U32(ctx.r11.u32 + 44, temp.u32);
64212: loc_82271D0C:
64213: 	// lis r10,-32226
64214: 	ctx.r10.s64 = -2111963136;
64215: 	// lwz r9,60(r31)
64216: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
64217: 	// li r8,1
64218: 	ctx.r8.s64 = 1;
64219: 	// addi r7,r10,-21760
64220: 	ctx.r7.s64 = ctx.r10.s64 + -21760;
64221: 	// li r11,0
64222: 	ctx.r11.s64 = 0;
64223: 	// lfs f13,-21760(r10)
64224: 	ctx.fpscr.disableFlushMode();
64225: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -21760);
64226: 	ctx.f13.f64 = double(temp.f32);
64227: 	// stb r8,140(r9)
64228: 	REX_STORE_U8(ctx.r9.u32 + 140, ctx.r8.u8);
64229: 	// lfs f11,124(r31)
64230: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
64231: 	ctx.f11.f64 = double(temp.f32);
64232: 	// lfs f0,3464(r7)
64233: 	temp.u32 = REX_LOAD_U32(ctx.r7.u32 + 3464);
64234: 	ctx.f0.f64 = double(temp.f32);
64235: 	// fnmsubs f0,f11,f0,f13
64236: 	ctx.f0.f64 = double(float(-std::fma(ctx.f11.f64, ctx.f0.f64, -ctx.f13.f64)));
64237: 	// fcmpu cr6,f0,f12
64238: 	ctx.cr6.compare(ctx.f0.f64, ctx.f12.f64);
64239: 	// bgt cr6,0x82271d40
64240: 	if (ctx.cr6.gt) goto loc_82271D40;
64241: 	// mr r3,r11
64242: 	ctx.r3.u64 = ctx.r11.u64;
64243: loc_82271D40:
64244: 	// lwz r10,84(r31)
64245: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 84);
64246: 	// stb r11,81(r1)
64247: 	REX_STORE_U8(ctx.r1.u32 + 81, ctx.r11.u8);
64248: 	// stb r11,82(r1)
64249: 	REX_STORE_U8(ctx.r1.u32 + 82, ctx.r11.u8);
64250: 	// stb r11,83(r1)
64251: 	REX_STORE_U8(ctx.r1.u32 + 83, ctx.r11.u8);

=== DIRECT +124 LOAD CANDIDATE in sub_82271D78 harmonyrecomp_recomp.2.cpp:64335 (lines 64313-64357) ===
64313: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 108);
64314: 	// li r8,2
64315: 	ctx.r8.s64 = 2;
64316: 	// li r7,1
64317: 	ctx.r7.s64 = 1;
64318: 	// lhz r4,128(r3)
64319: 	ctx.r4.u64 = REX_LOAD_U16(ctx.r3.u32 + 128);
64320: 	// clrlwi r10,r10,24
64321: 	ctx.r10.u64 = ctx.r10.u32 & 0xFF;
64322: 	// stw r11,84(r1)
64323: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r11.u32);
64324: 	// mr r31,r3
64325: 	ctx.r31.u64 = ctx.r3.u64;
64326: 	// lwz r3,60(r3)
64327: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 60);
64328: 	// bl 0x823d46c8
64329: 	ctx.lr = 0x82271DD4;
64330: 	sub_823D46C8(ctx, base);
64331: 	// li r11,0
64332: 	ctx.r11.s64 = 0;
64333: 	// lis r7,-32228
64334: 	ctx.r7.s64 = -2112094208;
64335: 	// lfs f8,124(r31)
64336: 	ctx.fpscr.disableFlushMode();
64337: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 124);
64338: 	ctx.f8.f64 = double(temp.f32);
64339: 	// stb r11,97(r1)
64340: 	REX_STORE_U8(ctx.r1.u32 + 97, ctx.r11.u8);
64341: 	// lis r9,-32240
64342: 	ctx.r9.s64 = -2112880640;
64343: 	// stb r11,98(r1)
64344: 	REX_STORE_U8(ctx.r1.u32 + 98, ctx.r11.u8);
64345: 	// li r10,255
64346: 	ctx.r10.s64 = 255;
64347: 	// stb r11,99(r1)
64348: 	REX_STORE_U8(ctx.r1.u32 + 99, ctx.r11.u8);
64349: 	// lis r8,-32226
64350: 	ctx.r8.s64 = -2111963136;
64351: 	// stb r11,105(r1)
64352: 	REX_STORE_U8(ctx.r1.u32 + 105, ctx.r11.u8);
64353: 	// lfs f7,8(r31)
64354: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 8);
64355: 	ctx.f7.f64 = double(temp.f32);
64356: 	// stb r11,106(r1)
64357: 	REX_STORE_U8(ctx.r1.u32 + 106, ctx.r11.u8);

=== DIRECT +124 LOAD CANDIDATE in sub_82273288 harmonyrecomp_recomp.2.cpp:67764 (lines 67742-67786) ===
67742: 	temp.f32 = float(ctx.f13.f64);
67743: 	REX_STORE_U32(ctx.r1.u32 + 196, temp.u32);
67744: 	// std r30,408(r1)
67745: 	REX_STORE_U64(ctx.r1.u32 + 408, ctx.r30.u64);
67746: 	// stfs f13,192(r1)
67747: 	temp.f32 = float(ctx.f13.f64);
67748: 	REX_STORE_U32(ctx.r1.u32 + 192, temp.u32);
67749: 	// addi r11,r1,208
67750: 	ctx.r11.s64 = ctx.r1.s64 + 208;
67751: 	// lfd f13,416(r1)
67752: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 416);
67753: 	// addi r5,r1,240
67754: 	ctx.r5.s64 = ctx.r1.s64 + 240;
67755: 	// fcfid f13,f13
67756: 	ctx.f13.f64 = double(ctx.f13.s64);
67757: 	// lvx128 v60,r0,r9
67758: 	ea = (ctx.r9.u32) & ~0xF;
67759: 	simde_mm_store_si128((simde__m128i*)ctx.v60.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
67760: 	// lfd f12,432(r1)
67761: 	ctx.f12.u64 = REX_LOAD_U64(ctx.r1.u32 + 432);
67762: 	// addi r10,r1,272
67763: 	ctx.r10.s64 = ctx.r1.s64 + 272;
67764: 	// lfs f0,124(r1)
67765: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
67766: 	ctx.f0.f64 = double(temp.f32);
67767: 	// addi r7,r1,544
67768: 	ctx.r7.s64 = ctx.r1.s64 + 544;
67769: 	// stfs f0,220(r1)
67770: 	temp.f32 = float(ctx.f0.f64);
67771: 	REX_STORE_U32(ctx.r1.u32 + 220, temp.u32);
67772: 	// addi r6,r1,560
67773: 	ctx.r6.s64 = ctx.r1.s64 + 560;
67774: 	// stfs f0,216(r1)
67775: 	temp.f32 = float(ctx.f0.f64);
67776: 	REX_STORE_U32(ctx.r1.u32 + 216, temp.u32);
67777: 	// mr r4,r30
67778: 	ctx.r4.u64 = ctx.r30.u64;
67779: 	// stfs f0,212(r1)
67780: 	temp.f32 = float(ctx.f0.f64);
67781: 	REX_STORE_U32(ctx.r1.u32 + 212, temp.u32);
67782: 	// mr r3,r17
67783: 	ctx.r3.u64 = ctx.r17.u64;
67784: 	// stfs f0,208(r1)
67785: 	temp.f32 = float(ctx.f0.f64);
67786: 	REX_STORE_U32(ctx.r1.u32 + 208, temp.u32);

=== DIRECT +124 LOAD CANDIDATE in sub_8243D108 harmonyrecomp_recomp.20.cpp:4344 (lines 4322-4366) ===
4322: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 0);
4323: 	ctx.f13.f64 = double(temp.f32);
4324: 	// addi r11,r11,19088
4325: 	ctx.r11.s64 = ctx.r11.s64 + 19088;
4326: 	// lfs f12,22540(r27)
4327: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 22540);
4328: 	ctx.f12.f64 = double(temp.f32);
4329: 	// addi r29,r1,96
4330: 	ctx.r29.s64 = ctx.r1.s64 + 96;
4331: 	// lfs f9,0(r27)
4332: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 0);
4333: 	ctx.f9.f64 = double(temp.f32);
4334: 	// addi r31,r1,112
4335: 	ctx.r31.s64 = ctx.r1.s64 + 112;
4336: 	// stfs f12,124(r1)
4337: 	temp.f32 = float(ctx.f12.f64);
4338: 	REX_STORE_U32(ctx.r1.u32 + 124, temp.u32);
4339: 	// li r30,2
4340: 	ctx.r30.s64 = 2;
4341: 	// lfs f11,120(r10)
4342: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 120);
4343: 	ctx.f11.f64 = double(temp.f32);
4344: 	// lfs f10,124(r10)
4345: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 124);
4346: 	ctx.f10.f64 = double(temp.f32);
4347: 	// fsubs f8,f11,f0
4348: 	ctx.f8.f64 = double(float(ctx.f11.f64 - ctx.f0.f64));
4349: 	// fsubs f7,f10,f13
4350: 	ctx.f7.f64 = double(float(ctx.f10.f64 - ctx.f13.f64));
4351: 	// lfs f11,128(r10)
4352: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 128);
4353: 	ctx.f11.f64 = double(temp.f32);
4354: 	// lfs f10,132(r10)
4355: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 132);
4356: 	ctx.f10.f64 = double(temp.f32);
4357: 	// lis r10,-32110
4358: 	ctx.r10.s64 = -2104360960;
4359: 	// fsubs f11,f11,f0
4360: 	ctx.f11.f64 = double(float(ctx.f11.f64 - ctx.f0.f64));
4361: 	// lfs f0,-21128(r11)
4362: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -21128);
4363: 	ctx.f0.f64 = double(temp.f32);
4364: 	// fsubs f10,f10,f13
4365: 	ctx.f10.f64 = double(float(ctx.f10.f64 - ctx.f13.f64));
4366: 	// lfs f13,-18284(r11)

=== DIRECT +124 LOAD CANDIDATE in sub_8243DEE8 harmonyrecomp_recomp.20.cpp:6741 (lines 6719-6763) ===
6719: loc_8243E230:
6720: 	// mr r30,r28
6721: 	ctx.r30.u64 = ctx.r28.u64;
6722: loc_8243E234:
6723: 	// li r4,4
6724: 	ctx.r4.s64 = 4;
6725: 	// li r3,15104
6726: 	ctx.r3.s64 = 15104;
6727: 	// bl 0x82656210
6728: 	ctx.lr = 0x8243E240;
6729: 	sub_82656210(ctx, base);
6730: 	// cmpld cr6,r3,r30
6731: 	ctx.cr6.compare<uint64_t>(ctx.r3.u64, ctx.r30.u64, ctx.xer);
6732: 	// ble cr6,0x8243e0a0
6733: 	if (!ctx.cr6.gt) goto loc_8243E0A0;
6734: 	// lis r4,16
6735: 	ctx.r4.s64 = 1048576;
6736: 	// ori r4,r4,389
6737: 	ctx.r4.u64 = ctx.r4.u64 | 389;
6738: 	// b 0x8243e744
6739: 	goto loc_8243E744;
6740: loc_8243E254:
6741: 	// lbz r11,124(r31)
6742: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 124);
6743: 	// cmplwi r11,0
6744: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
6745: 	// bne 0x8243e41c
6746: 	if (!ctx.cr0.eq) goto loc_8243E41C;
6747: 	// lwz r30,120(r31)
6748: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 120);
6749: 	// li r29,1
6750: 	ctx.r29.s64 = 1;
6751: 	// cmpwi cr6,r30,-1
6752: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, -1, ctx.xer);
6753: 	// beq cr6,0x8243e2ac
6754: 	if (ctx.cr6.eq) goto loc_8243E2AC;
6755: 	// stw r30,80(r1)
6756: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r30.u32);
6757: 	// addi r3,r1,80
6758: 	ctx.r3.s64 = ctx.r1.s64 + 80;
6759: 	// bl 0x825a6a08
6760: 	ctx.lr = 0x8243E27C;
6761: 	sub_825A6A08(ctx, base);
6762: 	// clrlwi. r11,r3,24
6763: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;

=== DIRECT +124 LOAD CANDIDATE in sub_82441CB0 harmonyrecomp_recomp.20.cpp:15316 (lines 15294-15338) ===
15294: 	// stwu r1,-112(r1)
15295: 	ea = -112 + ctx.r1.u32;
15296: 	REX_STORE_U32(ea, ctx.r1.u32);
15297: 	ctx.r1.u32 = ea;
15298: 	// lis r11,-32112
15299: 	ctx.r11.s64 = -2104492032;
15300: 	// mr r30,r4
15301: 	ctx.r30.u64 = ctx.r4.u64;
15302: 	// addi r11,r11,13536
15303: 	ctx.r11.s64 = ctx.r11.s64 + 13536;
15304: 	// lwz r11,32(r11)
15305: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
15306: 	// cmplwi cr6,r11,0
15307: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15308: 	// beq cr6,0x82441d14
15309: 	if (ctx.cr6.eq) goto loc_82441D14;
15310: 	// lwz r10,0(r11)
15311: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
15312: 	// mr r4,r3
15313: 	ctx.r4.u64 = ctx.r3.u64;
15314: 	// mr r3,r11
15315: 	ctx.r3.u64 = ctx.r11.u64;
15316: 	// lwz r11,124(r10)
15317: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 124);
15318: 	// mtctr r11
15319: 	ctx.ctr.u64 = ctx.r11.u64;
15320: 	// bctrl 
15321: 	ctx.lr = 0x82441CF4;
15322: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
15323: 	// cmplwi r3,0
15324: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
15325: 	// beq 0x82441d14
15326: 	if (ctx.cr0.eq) goto loc_82441D14;
15327: 	// lwz r11,0(r3)
15328: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
15329: 	// lwz r11,20(r11)
15330: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 20);
15331: 	// mtctr r11
15332: 	ctx.ctr.u64 = ctx.r11.u64;
15333: 	// bctrl 
15334: 	ctx.lr = 0x82441D0C;
15335: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
15336: 	// mr r31,r3
15337: 	ctx.r31.u64 = ctx.r3.u64;
15338: 	// b 0x82441d18

=== DIRECT +124 LOAD CANDIDATE in sub_82441D88 harmonyrecomp_recomp.20.cpp:15436 (lines 15414-15458) ===
15414: 	// std r31,-16(r1)
15415: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
15416: 	// stwu r1,-96(r1)
15417: 	ea = -96 + ctx.r1.u32;
15418: 	REX_STORE_U32(ea, ctx.r1.u32);
15419: 	ctx.r1.u32 = ea;
15420: 	// lis r11,-32112
15421: 	ctx.r11.s64 = -2104492032;
15422: 	// mr r4,r3
15423: 	ctx.r4.u64 = ctx.r3.u64;
15424: 	// addi r11,r11,13536
15425: 	ctx.r11.s64 = ctx.r11.s64 + 13536;
15426: 	// lwz r11,32(r11)
15427: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
15428: 	// cmplwi cr6,r11,0
15429: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15430: 	// beq cr6,0x82441e2c
15431: 	if (ctx.cr6.eq) goto loc_82441E2C;
15432: 	// lwz r10,0(r11)
15433: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
15434: 	// mr r3,r11
15435: 	ctx.r3.u64 = ctx.r11.u64;
15436: 	// lwz r11,124(r10)
15437: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 124);
15438: 	// mtctr r11
15439: 	ctx.ctr.u64 = ctx.r11.u64;
15440: 	// bctrl 
15441: 	ctx.lr = 0x82441DC4;
15442: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
15443: 	// mr. r31,r3
15444: 	ctx.r31.u64 = ctx.r3.u64;
15445: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
15446: 	// beq 0x82441e2c
15447: 	if (ctx.cr0.eq) goto loc_82441E2C;
15448: 	// lwz r11,0(r31)
15449: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
15450: 	// mr r3,r31
15451: 	ctx.r3.u64 = ctx.r31.u64;
15452: 	// lwz r11,48(r11)
15453: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 48);
15454: 	// mtctr r11
15455: 	ctx.ctr.u64 = ctx.r11.u64;
15456: 	// bctrl 
15457: 	ctx.lr = 0x82441DE0;
15458: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);

=== DIRECT +124 LOAD CANDIDATE in sub_82441F48 harmonyrecomp_recomp.20.cpp:15697 (lines 15675-15719) ===
15675: 	// stw r12,-8(r1)
15676: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15677: 	// stwu r1,-96(r1)
15678: 	ea = -96 + ctx.r1.u32;
15679: 	REX_STORE_U32(ea, ctx.r1.u32);
15680: 	ctx.r1.u32 = ea;
15681: 	// lis r11,-32112
15682: 	ctx.r11.s64 = -2104492032;
15683: 	// mr r4,r3
15684: 	ctx.r4.u64 = ctx.r3.u64;
15685: 	// addi r11,r11,13536
15686: 	ctx.r11.s64 = ctx.r11.s64 + 13536;
15687: 	// lwz r11,32(r11)
15688: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
15689: 	// cmplwi cr6,r11,0
15690: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15691: 	// beq cr6,0x82441f9c
15692: 	if (ctx.cr6.eq) goto loc_82441F9C;
15693: 	// lwz r10,0(r11)
15694: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
15695: 	// mr r3,r11
15696: 	ctx.r3.u64 = ctx.r11.u64;
15697: 	// lwz r11,124(r10)
15698: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 124);
15699: 	// mtctr r11
15700: 	ctx.ctr.u64 = ctx.r11.u64;
15701: 	// bctrl 
15702: 	ctx.lr = 0x82441F80;
15703: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
15704: 	// lwz r11,0(r3)
15705: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
15706: 	// lwz r11,40(r11)
15707: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 40);
15708: 	// mtctr r11
15709: 	ctx.ctr.u64 = ctx.r11.u64;
15710: 	// bctrl 
15711: 	ctx.lr = 0x82441F90;
15712: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
15713: 	// addic r11,r3,-1
15714: 	ctx.xer.ca = ctx.r3.u32 > 0;
15715: 	ctx.r11.s64 = ctx.r3.s64 + -1;
15716: 	// subfe r3,r11,r3
15717: 	temp.u8 = (~ctx.r11.u32 + ctx.r3.u32 < ~ctx.r11.u32) | (~ctx.r11.u32 + ctx.r3.u32 + ctx.xer.ca < ctx.xer.ca);
15718: 	ctx.r3.u64 = ~ctx.r11.u64 + ctx.r3.u64 + ctx.xer.ca;
15719: 	ctx.xer.ca = temp.u8;

=== DIRECT +124 LOAD CANDIDATE in sub_8244A450 harmonyrecomp_recomp.20.cpp:37210 (lines 37188-37232) ===
37188: loc_8244AC78:
37189: 	// mr r7,r11
37190: 	ctx.r7.u64 = ctx.r11.u64;
37191: 	// b 0x8244aafc
37192: 	goto loc_8244AAFC;
37193: loc_8244AC80:
37194: 	// subf r10,r11,r21
37195: 	ctx.r10.u64 = ctx.r21.u64 - ctx.r11.u64;
37196: 	// subfic r10,r10,0
37197: 	ctx.xer.ca = ctx.r10.u32 <= 0;
37198: 	ctx.r10.u64 = static_cast<uint64_t>(0) - ctx.r10.u64;
37199: 	// subfe r10,r10,r10
37200: 	temp.u8 = (~ctx.r10.u32 + ctx.r10.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r10.u32 + ctx.xer.ca < ctx.xer.ca);
37201: 	ctx.r10.u64 = ~ctx.r10.u64 + ctx.r10.u64 + ctx.xer.ca;
37202: 	ctx.xer.ca = temp.u8;
37203: 	// and r11,r10,r11
37204: 	ctx.r11.u64 = ctx.r10.u64 & ctx.r11.u64;
37205: 	// stw r11,24(r31)
37206: 	REX_STORE_U32(ctx.r31.u32 + 24, ctx.r11.u32);
37207: loc_8244AC94:
37208: 	// addi r9,r1,224
37209: 	ctx.r9.s64 = ctx.r1.s64 + 224;
37210: 	// lfs f13,124(r1)
37211: 	ctx.fpscr.disableFlushMode();
37212: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
37213: 	ctx.f13.f64 = double(temp.f32);
37214: 	// stfs f13,224(r1)
37215: 	temp.f32 = float(ctx.f13.f64);
37216: 	REX_STORE_U32(ctx.r1.u32 + 224, temp.u32);
37217: 	// addi r10,r1,464
37218: 	ctx.r10.s64 = ctx.r1.s64 + 464;
37219: 	// stfs f13,236(r1)
37220: 	temp.f32 = float(ctx.f13.f64);
37221: 	REX_STORE_U32(ctx.r1.u32 + 236, temp.u32);
37222: 	// addi r7,r1,816
37223: 	ctx.r7.s64 = ctx.r1.s64 + 816;
37224: 	// stfs f13,232(r1)
37225: 	temp.f32 = float(ctx.f13.f64);
37226: 	REX_STORE_U32(ctx.r1.u32 + 232, temp.u32);
37227: 	// addi r8,r1,752
37228: 	ctx.r8.s64 = ctx.r1.s64 + 752;
37229: 	// lfs f0,128(r1)
37230: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
37231: 	ctx.f0.f64 = double(temp.f32);
37232: 	// lwz r6,4(r31)

=== DIRECT +124 LOAD CANDIDATE in sub_8244F0E8 harmonyrecomp_recomp.20.cpp:47966 (lines 47944-47988) ===
47944: 	if (ctx.cr6.eq) goto loc_8244F214;
47945: 	// lwz r3,4(r3)
47946: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
47947: 	// bl 0x82440e68
47948: 	ctx.lr = 0x8244F110;
47949: 	sub_82440E68(ctx, base);
47950: 	// lis r11,-32112
47951: 	ctx.r11.s64 = -2104492032;
47952: 	// mr r4,r3
47953: 	ctx.r4.u64 = ctx.r3.u64;
47954: 	// addi r11,r11,13536
47955: 	ctx.r11.s64 = ctx.r11.s64 + 13536;
47956: 	// lwz r11,32(r11)
47957: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
47958: 	// cmplwi cr6,r11,0
47959: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
47960: 	// beq cr6,0x8244f15c
47961: 	if (ctx.cr6.eq) goto loc_8244F15C;
47962: 	// lwz r10,0(r11)
47963: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
47964: 	// mr r3,r11
47965: 	ctx.r3.u64 = ctx.r11.u64;
47966: 	// lwz r11,124(r10)
47967: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 124);
47968: 	// mtctr r11
47969: 	ctx.ctr.u64 = ctx.r11.u64;
47970: 	// bctrl 
47971: 	ctx.lr = 0x8244F13C;
47972: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47973: 	// cmplwi r3,0
47974: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
47975: 	// beq 0x8244f15c
47976: 	if (ctx.cr0.eq) goto loc_8244F15C;
47977: 	// lwz r11,0(r3)
47978: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47979: 	// lwz r11,20(r11)
47980: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 20);
47981: 	// mtctr r11
47982: 	ctx.ctr.u64 = ctx.r11.u64;
47983: 	// bctrl 
47984: 	ctx.lr = 0x8244F154;
47985: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47986: 	// mr r4,r3
47987: 	ctx.r4.u64 = ctx.r3.u64;
47988: 	// b 0x8244f160

=== DISPATCHER CALL in sub_8245ABE8 harmonyrecomp_recomp.21.cpp:6395 (lines 6335-6455) ===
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
6417: 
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

=== DIRECT +124 LOAD CANDIDATE in sub_8245B008 harmonyrecomp_recomp.21.cpp:6989 (lines 6967-7011) ===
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

=== DISPATCHER CALL in sub_8245D9A0 harmonyrecomp_recomp.21.cpp:13295 (lines 13235-13355) ===
13235: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 16, ctx.xer);
13236: 	// bge cr6,0x8245dae4
13237: 	if (!ctx.cr6.lt) goto loc_8245DAE4;
13238: 	// cmplwi cr6,r30,15
13239: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 15, ctx.xer);
13240: 	// bge cr6,0x8245dae4
13241: 	if (!ctx.cr6.lt) goto loc_8245DAE4;
13242: 	// mulli r11,r26,15
13243: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r26.u64 * static_cast<uint64_t>(15));
13244: 	// add r11,r11,r30
13245: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r30.u64;
13246: 	// addi r11,r11,-5
13247: 	ctx.r11.s64 = ctx.r11.s64 + -5;
13248: 	// rlwinm r11,r11,2,0,29
13249: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
13250: 	// lwzx r3,r11,r10
13251: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
13252: 	// cmplwi cr6,r3,0
13253: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
13254: 	// beq cr6,0x8245dae4
13255: 	if (ctx.cr6.eq) goto loc_8245DAE4;
13256: 	// li r6,0
13257: 	ctx.r6.s64 = 0;
13258: 	// addi r11,r23,4
13259: 	ctx.r11.s64 = ctx.r23.s64 + 4;
13260: loc_8245DAA4:
13261: 	// lwz r10,0(r11)
13262: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
13263: 	// cmplw cr6,r3,r10
13264: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r10.u32, ctx.xer);
13265: 	// blt cr6,0x8245dac4
13266: 	if (ctx.cr6.lt) goto loc_8245DAC4;
13267: 	// addi r6,r6,1
13268: 	ctx.r6.s64 = ctx.r6.s64 + 1;
13269: 	// addi r11,r11,4
13270: 	ctx.r11.s64 = ctx.r11.s64 + 4;
13271: 	// cmplwi cr6,r6,16
13272: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 16, ctx.xer);
13273: 	// blt cr6,0x8245daa4
13274: 	if (ctx.cr6.lt) goto loc_8245DAA4;
13275: 	// li r6,0
13276: 	ctx.r6.s64 = 0;
13277: loc_8245DAC4:
13278: 	// bl 0x823c8be8
13279: 	ctx.lr = 0x8245DAC8;
13280: 	sub_823C8BE8(ctx, base);
13281: 	// mr r7,r3
13282: 	ctx.r7.u64 = ctx.r3.u64;
13283: 	// mr r5,r30
13284: 	ctx.r5.u64 = ctx.r30.u64;
13285: 	// li r4,1
13286: 	ctx.r4.s64 = 1;
13287: 	// mr r3,r26
13288: 	ctx.r3.u64 = ctx.r26.u64;
13289: 	// mr r8,r29
13290: 	ctx.r8.u64 = ctx.r29.u64;
13291: 	// mr r9,r31
13292: 	ctx.r9.u64 = ctx.r31.u64;
13293: 	// bl 0x8245df78
13294: 	ctx.lr = 0x8245DAE4;
13295: 	sub_8245DF78(ctx, base);
13296: loc_8245DAE4:
13297: 	// addi r30,r30,1
13298: 	ctx.r30.s64 = ctx.r30.s64 + 1;
13299: 	// cmpwi cr6,r30,15
13300: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 15, ctx.xer);
13301: 	// blt cr6,0x8245da68
13302: 	if (ctx.cr6.lt) goto loc_8245DA68;
13303: 	// addi r25,r31,16
13304: 	ctx.r25.s64 = ctx.r31.s64 + 16;
13305: 	// li r11,0
13306: 	ctx.r11.s64 = 0;
13307: 	// li r10,1
13308: 	ctx.r10.s64 = 1;
13309: 	// stw r11,120(r1)
13310: 	REX_STORE_U32(ctx.r1.u32 + 120, ctx.r11.u32);
13311: 	// addi r28,r1,120
13312: 	ctx.r28.s64 = ctx.r1.s64 + 120;
13313: 	// stw r10,124(r1)
13314: 	REX_STORE_U32(ctx.r1.u32 + 124, ctx.r10.u32);
13315: 	// mr r29,r25
13316: 	ctx.r29.u64 = ctx.r25.u64;
13317: 	// li r27,2
13318: 	ctx.r27.s64 = 2;
13319: loc_8245DB10:
13320: 	// bl 0x82223348
13321: 	ctx.lr = 0x8245DB14;
13322: 	sub_82223348(ctx, base);
13323: 	// lwz r10,0(r28)
13324: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
13325: 	// addi r9,r3,4120
13326: 	ctx.r9.s64 = ctx.r3.s64 + 4120;
13327: 	// cmplwi cr6,r26,16
13328: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 16, ctx.xer);
13329: 	// bge cr6,0x8245dbc0
13330: 	if (!ctx.cr6.lt) goto loc_8245DBC0;
13331: 	// cmplwi cr6,r10,15
13332: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 15, ctx.xer);
13333: 	// bge cr6,0x8245dbc0
13334: 	if (!ctx.cr6.lt) goto loc_8245DBC0;
13335: 	// mulli r11,r26,15
13336: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r26.u64 * static_cast<uint64_t>(15));
13337: 	// add r11,r11,r10
13338: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
13339: 	// addi r11,r11,-5
13340: 	ctx.r11.s64 = ctx.r11.s64 + -5;
13341: 	// rlwinm r11,r11,2,0,29
13342: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
13343: 	// lwzx r3,r11,r9
13344: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r9.u32);
13345: 	// cmplwi cr6,r3,0
13346: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
13347: 	// beq cr6,0x8245dbc0
13348: 	if (ctx.cr6.eq) goto loc_8245DBC0;
13349: 	// li r11,0
13350: 	ctx.r11.s64 = 0;
13351: 	// addi r10,r23,4
13352: 	ctx.r10.s64 = ctx.r23.s64 + 4;
13353: loc_8245DB50:
13354: 	// lwz r9,0(r10)
13355: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);

=== DISPATCHER DEFINITION sub_8245DF78 harmonyrecomp_recomp.21.cpp:14033-14515 ===
14033: DEFINE_REX_FUNC(sub_8245DF78) {
14034: 	REX_FUNC_PROLOGUE();
14035: 	PPCRegister temp{};
14036: 	uint32_t ea{};
14037: 	// mflr r12
14038: 	ctx.r12.u64 = ctx.lr;
14039: 	// bl 0x827566bc
14040: 	ctx.lr = 0x8245DF80;
14041: 	__savegprlr_29(ctx, base);
14042: 	// stwu r1,-128(r1)
14043: 	ea = -128 + ctx.r1.u32;
14044: 	REX_STORE_U32(ea, ctx.r1.u32);
14045: 	ctx.r1.u32 = ea;
14046: 	// mr r31,r5
14047: 	ctx.r31.u64 = ctx.r5.u64;
14048: 	// mr r30,r7
14049: 	ctx.r30.u64 = ctx.r7.u64;
14050: 	// mr r29,r9
14051: 	ctx.r29.u64 = ctx.r9.u64;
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
14113: 	// beq cr6,0x8245e018
14114: 	if (ctx.cr6.eq) goto loc_8245E018;
14115: 	// li r6,150
14116: 	ctx.r6.s64 = 150;
14117: 	// mr r5,r30
14118: 	ctx.r5.u64 = ctx.r30.u64;
14119: 	// addi r4,r11,12
14120: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14121: 	// bl 0x8246d8e8
14122: 	ctx.lr = 0x8245E010;
14123: 	sub_8246D8E8(ctx, base);
14124: 	// lwz r11,-9872(r31)
14125: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
14126: 	// b 0x8245e01c
14127: 	goto loc_8245E01C;
14128: loc_8245E018:
14129: 	// li r3,0
14130: 	ctx.r3.s64 = 0;
14131: loc_8245E01C:
14132: 	// cmplwi cr6,r3,0
14133: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14134: 	// beq cr6,0x8245e02c
14135: 	if (ctx.cr6.eq) goto loc_8245E02C;
14136: 	// lha r10,14(r3)
14137: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 14));
14138: 	// b 0x8245e030
14139: 	goto loc_8245E030;
14140: loc_8245E02C:
14141: 	// li r10,0
14142: 	ctx.r10.s64 = 0;
14143: loc_8245E030:
14144: 	// extsw r10,r10
14145: 	ctx.r10.s64 = ctx.r10.s32;
14146: 	// lfs f0,28(r29)
14147: 	ctx.fpscr.disableFlushMode();
14148: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 28);
14149: 	ctx.f0.f64 = double(temp.f32);
14150: 	// cmplwi cr6,r11,0
14151: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14152: 	// std r10,80(r1)
14153: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14154: 	// lfd f13,80(r1)
14155: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14156: 	// fcfid f13,f13
14157: 	ctx.f13.f64 = double(ctx.f13.s64);
14158: 	// frsp f13,f13
14159: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14160: 	// fadds f0,f13,f0
14161: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14162: 	// stfs f0,28(r29)
14163: 	temp.f32 = float(ctx.f0.f64);
14164: 	REX_STORE_U32(ctx.r29.u32 + 28, temp.u32);
14165: 	// beq cr6,0x8245e07c
14166: 	if (ctx.cr6.eq) goto loc_8245E07C;
14167: 	// lwz r3,4(r11)
14168: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14169: 	// cmplwi cr6,r3,0
14170: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14171: 	// beq cr6,0x8245e07c
14172: 	if (ctx.cr6.eq) goto loc_8245E07C;
14173: 	// li r6,150
14174: 	ctx.r6.s64 = 150;
14175: 	// mr r5,r30
14176: 	ctx.r5.u64 = ctx.r30.u64;
14177: 	// addi r4,r11,12
14178: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14179: 	// bl 0x8246d8e8
14180: 	ctx.lr = 0x8245E074;
14181: 	sub_8246D8E8(ctx, base);
14182: 	// lwz r11,-9872(r31)
14183: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
14184: 	// b 0x8245e080
14185: 	goto loc_8245E080;
14186: loc_8245E07C:
14187: 	// li r3,0
14188: 	ctx.r3.s64 = 0;
14189: loc_8245E080:
14190: 	// cmplwi cr6,r3,0
14191: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14192: 	// beq cr6,0x8245e090
14193: 	if (ctx.cr6.eq) goto loc_8245E090;
14194: 	// lha r10,16(r3)
14195: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 16));
14196: 	// b 0x8245e094
14197: 	goto loc_8245E094;
14198: loc_8245E090:
14199: 	// li r10,0
14200: 	ctx.r10.s64 = 0;
14201: loc_8245E094:
14202: 	// extsw r10,r10
14203: 	ctx.r10.s64 = ctx.r10.s32;
14204: 	// lfs f0,32(r29)
14205: 	ctx.fpscr.disableFlushMode();
14206: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 32);
14207: 	ctx.f0.f64 = double(temp.f32);
14208: 	// cmplwi cr6,r11,0
14209: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14210: 	// std r10,80(r1)
14211: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14212: 	// lfd f13,80(r1)
14213: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14214: 	// fcfid f13,f13
14215: 	ctx.f13.f64 = double(ctx.f13.s64);
14216: 	// frsp f13,f13
14217: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14218: 	// fadds f0,f13,f0
14219: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14220: 	// stfs f0,32(r29)
14221: 	temp.f32 = float(ctx.f0.f64);
14222: 	REX_STORE_U32(ctx.r29.u32 + 32, temp.u32);
14223: 	// beq cr6,0x8245e0e0
14224: 	if (ctx.cr6.eq) goto loc_8245E0E0;
14225: 	// lwz r3,4(r11)
14226: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14227: 	// cmplwi cr6,r3,0
14228: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14229: 	// beq cr6,0x8245e0e0
14230: 	if (ctx.cr6.eq) goto loc_8245E0E0;
14231: 	// li r6,150
14232: 	ctx.r6.s64 = 150;
14233: 	// mr r5,r30
14234: 	ctx.r5.u64 = ctx.r30.u64;
14235: 	// addi r4,r11,12
14236: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14237: 	// bl 0x8246d8e8
14238: 	ctx.lr = 0x8245E0D8;
14239: 	sub_8246D8E8(ctx, base);
14240: 	// lwz r11,-9872(r31)
14241: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
14242: 	// b 0x8245e0e4
14243: 	goto loc_8245E0E4;
14244: loc_8245E0E0:
14245: 	// li r3,0
14246: 	ctx.r3.s64 = 0;
14247: loc_8245E0E4:
14248: 	// cmplwi cr6,r3,0
14249: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14250: 	// beq cr6,0x8245e0f4
14251: 	if (ctx.cr6.eq) goto loc_8245E0F4;
14252: 	// lha r10,18(r3)
14253: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 18));
14254: 	// b 0x8245e0f8
14255: 	goto loc_8245E0F8;
14256: loc_8245E0F4:
14257: 	// li r10,0
14258: 	ctx.r10.s64 = 0;
14259: loc_8245E0F8:
14260: 	// extsw r10,r10
14261: 	ctx.r10.s64 = ctx.r10.s32;
14262: 	// lfs f0,36(r29)
14263: 	ctx.fpscr.disableFlushMode();
14264: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 36);
14265: 	ctx.f0.f64 = double(temp.f32);
14266: 	// cmplwi cr6,r11,0
14267: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14268: 	// std r10,80(r1)
14269: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14270: 	// lfd f13,80(r1)
14271: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14272: 	// fcfid f13,f13
14273: 	ctx.f13.f64 = double(ctx.f13.s64);
14274: 	// frsp f13,f13
14275: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14276: 	// fadds f0,f13,f0
14277: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14278: 	// stfs f0,36(r29)
14279: 	temp.f32 = float(ctx.f0.f64);
14280: 	REX_STORE_U32(ctx.r29.u32 + 36, temp.u32);
14281: 	// beq cr6,0x8245e144
14282: 	if (ctx.cr6.eq) goto loc_8245E144;
14283: 	// lwz r3,4(r11)
14284: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14285: 	// cmplwi cr6,r3,0
14286: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14287: 	// beq cr6,0x8245e144
14288: 	if (ctx.cr6.eq) goto loc_8245E144;
14289: 	// li r6,150
14290: 	ctx.r6.s64 = 150;
14291: 	// mr r5,r30
14292: 	ctx.r5.u64 = ctx.r30.u64;
14293: 	// addi r4,r11,12
14294: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14295: 	// bl 0x8246d8e8
14296: 	ctx.lr = 0x8245E13C;
14297: 	sub_8246D8E8(ctx, base);
14298: 	// lwz r11,-9872(r31)
14299: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
14300: 	// b 0x8245e148
14301: 	goto loc_8245E148;
14302: loc_8245E144:
14303: 	// li r3,0
14304: 	ctx.r3.s64 = 0;
14305: loc_8245E148:
14306: 	// cmplwi cr6,r3,0
14307: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14308: 	// beq cr6,0x8245e158
14309: 	if (ctx.cr6.eq) goto loc_8245E158;
14310: 	// lha r10,20(r3)
14311: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 20));
14312: 	// b 0x8245e15c
14313: 	goto loc_8245E15C;
14314: loc_8245E158:
14315: 	// li r10,0
14316: 	ctx.r10.s64 = 0;
14317: loc_8245E15C:
14318: 	// extsw r10,r10
14319: 	ctx.r10.s64 = ctx.r10.s32;
14320: 	// lfs f0,40(r29)
14321: 	ctx.fpscr.disableFlushMode();
14322: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 40);
14323: 	ctx.f0.f64 = double(temp.f32);
14324: 	// cmplwi cr6,r11,0
14325: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14326: 	// std r10,80(r1)
14327: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14328: 	// lfd f13,80(r1)
14329: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14330: 	// fcfid f13,f13
14331: 	ctx.f13.f64 = double(ctx.f13.s64);
14332: 	// frsp f13,f13
14333: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14334: 	// fadds f0,f13,f0
14335: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14336: 	// stfs f0,40(r29)
14337: 	temp.f32 = float(ctx.f0.f64);
14338: 	REX_STORE_U32(ctx.r29.u32 + 40, temp.u32);
14339: 	// beq cr6,0x8245e1a8
14340: 	if (ctx.cr6.eq) goto loc_8245E1A8;
14341: 	// lwz r3,4(r11)
14342: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14343: 	// cmplwi cr6,r3,0
14344: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14345: 	// beq cr6,0x8245e1a8
14346: 	if (ctx.cr6.eq) goto loc_8245E1A8;
14347: 	// li r6,150
14348: 	ctx.r6.s64 = 150;
14349: 	// mr r5,r30
14350: 	ctx.r5.u64 = ctx.r30.u64;
14351: 	// addi r4,r11,12
14352: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14353: 	// bl 0x8246d8e8
14354: 	ctx.lr = 0x8245E1A0;
14355: 	sub_8246D8E8(ctx, base);
14356: 	// lwz r11,-9872(r31)
14357: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
14358: 	// b 0x8245e1ac
14359: 	goto loc_8245E1AC;
14360: loc_8245E1A8:
14361: 	// li r3,0
14362: 	ctx.r3.s64 = 0;
14363: loc_8245E1AC:
14364: 	// cmplwi cr6,r3,0
14365: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14366: 	// beq cr6,0x8245e1bc
14367: 	if (ctx.cr6.eq) goto loc_8245E1BC;
14368: 	// lha r10,22(r3)
14369: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 22));
14370: 	// b 0x8245e1c0
14371: 	goto loc_8245E1C0;
14372: loc_8245E1BC:
14373: 	// li r10,0
14374: 	ctx.r10.s64 = 0;
14375: loc_8245E1C0:
14376: 	// extsw r10,r10
14377: 	ctx.r10.s64 = ctx.r10.s32;
14378: 	// lfs f0,44(r29)
14379: 	ctx.fpscr.disableFlushMode();
14380: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 44);
14381: 	ctx.f0.f64 = double(temp.f32);
14382: 	// cmplwi cr6,r11,0
14383: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14384: 	// std r10,80(r1)
14385: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14386: 	// lfd f13,80(r1)
14387: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14388: 	// fcfid f13,f13
14389: 	ctx.f13.f64 = double(ctx.f13.s64);
14390: 	// frsp f13,f13
14391: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14392: 	// fadds f0,f13,f0
14393: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14394: 	// stfs f0,44(r29)
14395: 	temp.f32 = float(ctx.f0.f64);
14396: 	REX_STORE_U32(ctx.r29.u32 + 44, temp.u32);
14397: 	// beq cr6,0x8245e20c
14398: 	if (ctx.cr6.eq) goto loc_8245E20C;
14399: 	// lwz r3,4(r11)
14400: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14401: 	// cmplwi cr6,r3,0
14402: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14403: 	// beq cr6,0x8245e20c
14404: 	if (ctx.cr6.eq) goto loc_8245E20C;
14405: 	// li r6,150
14406: 	ctx.r6.s64 = 150;
14407: 	// mr r5,r30
14408: 	ctx.r5.u64 = ctx.r30.u64;
14409: 	// addi r4,r11,12
14410: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14411: 	// bl 0x8246d8e8
14412: 	ctx.lr = 0x8245E204;
14413: 	sub_8246D8E8(ctx, base);
14414: 	// lwz r11,-9872(r31)
14415: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9872);
14416: 	// b 0x8245e210
14417: 	goto loc_8245E210;
14418: loc_8245E20C:
14419: 	// li r3,0
14420: 	ctx.r3.s64 = 0;
14421: loc_8245E210:
14422: 	// cmplwi cr6,r3,0
14423: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14424: 	// beq cr6,0x8245e220
14425: 	if (ctx.cr6.eq) goto loc_8245E220;
14426: 	// lha r10,24(r3)
14427: 	ctx.r10.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 24));
14428: 	// b 0x8245e224
14429: 	goto loc_8245E224;
14430: loc_8245E220:
14431: 	// li r10,0
14432: 	ctx.r10.s64 = 0;
14433: loc_8245E224:
14434: 	// extsw r10,r10
14435: 	ctx.r10.s64 = ctx.r10.s32;
14436: 	// lfs f0,8(r29)
14437: 	ctx.fpscr.disableFlushMode();
14438: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 8);
14439: 	ctx.f0.f64 = double(temp.f32);
14440: 	// cmplwi cr6,r11,0
14441: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14442: 	// std r10,80(r1)
14443: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
14444: 	// lfd f13,80(r1)
14445: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14446: 	// fcfid f13,f13
14447: 	ctx.f13.f64 = double(ctx.f13.s64);
14448: 	// frsp f13,f13
14449: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14450: 	// fadds f0,f13,f0
14451: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14452: 	// stfs f0,8(r29)
14453: 	temp.f32 = float(ctx.f0.f64);
14454: 	REX_STORE_U32(ctx.r29.u32 + 8, temp.u32);
14455: 	// beq cr6,0x8245e26c
14456: 	if (ctx.cr6.eq) goto loc_8245E26C;
14457: 	// lwz r3,4(r11)
14458: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14459: 	// cmplwi cr6,r3,0
14460: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14461: 	// beq cr6,0x8245e26c
14462: 	if (ctx.cr6.eq) goto loc_8245E26C;
14463: 	// li r6,150
14464: 	ctx.r6.s64 = 150;
14465: 	// mr r5,r30
14466: 	ctx.r5.u64 = ctx.r30.u64;
14467: 	// addi r4,r11,12
14468: 	ctx.r4.s64 = ctx.r11.s64 + 12;
14469: 	// bl 0x8246d8e8
14470: 	ctx.lr = 0x8245E268;
14471: 	sub_8246D8E8(ctx, base);
14472: 	// b 0x8245e270
14473: 	goto loc_8245E270;
14474: loc_8245E26C:
14475: 	// li r3,0
14476: 	ctx.r3.s64 = 0;
14477: loc_8245E270:
14478: 	// cmplwi cr6,r3,0
14479: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14480: 	// beq cr6,0x8245e280
14481: 	if (ctx.cr6.eq) goto loc_8245E280;
14482: 	// lha r11,26(r3)
14483: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 26));
14484: 	// b 0x8245e284
14485: 	goto loc_8245E284;
14486: loc_8245E280:
14487: 	// li r11,0
14488: 	ctx.r11.s64 = 0;
14489: loc_8245E284:
14490: 	// extsw r11,r11
14491: 	ctx.r11.s64 = ctx.r11.s32;
14492: 	// lfs f0,12(r29)
14493: 	ctx.fpscr.disableFlushMode();
14494: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 12);
14495: 	ctx.f0.f64 = double(temp.f32);
14496: 	// std r11,80(r1)
14497: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
14498: 	// lfd f13,80(r1)
14499: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
14500: 	// fcfid f13,f13
14501: 	ctx.f13.f64 = double(ctx.f13.s64);
14502: 	// frsp f13,f13
14503: 	ctx.f13.f64 = double(float(ctx.f13.f64));
14504: 	// fadds f0,f13,f0
14505: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
14506: 	// stfs f0,12(r29)
14507: 	temp.f32 = float(ctx.f0.f64);
14508: 	REX_STORE_U32(ctx.r29.u32 + 12, temp.u32);
14509: loc_8245E2A4:
14510: 	// addi r1,r1,128
14511: 	ctx.r1.s64 = ctx.r1.s64 + 128;
14512: 	// b 0x8275670c
14513: 	__restgprlr_29(ctx, base);
14514: 	return;
14515: }

=== DIRECT +124 LOAD CANDIDATE in sub_8246C098 harmonyrecomp_recomp.21.cpp:49266 (lines 49244-49288) ===
49244: 	// stw r11,128(r31)
49245: 	REX_STORE_U32(ctx.r31.u32 + 128, ctx.r11.u32);
49246: 	// lwz r11,0(r30)
49247: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
49248: 	// lwz r11,164(r11)
49249: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 164);
49250: 	// mtctr r11
49251: 	ctx.ctr.u64 = ctx.r11.u64;
49252: 	// bctrl 
49253: 	ctx.lr = 0x8246C174;
49254: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
49255: 	// clrlwi r11,r3,16
49256: 	ctx.r11.u64 = ctx.r3.u32 & 0xFFFF;
49257: 	// b 0x8246c250
49258: 	goto loc_8246C250;
49259: loc_8246C17C:
49260: 	// cmplwi cr6,r29,0
49261: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
49262: 	// beq cr6,0x8246c1ac
49263: 	if (ctx.cr6.eq) goto loc_8246C1AC;
49264: 	// lwz r11,128(r31)
49265: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
49266: 	// lwz r10,124(r31)
49267: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
49268: 	// lwz r9,116(r31)
49269: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 116);
49270: 	// subf r11,r10,r11
49271: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
49272: 	// add r11,r11,r27
49273: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r27.u64;
49274: 	// add r11,r11,r29
49275: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r29.u64;
49276: 	// addi r11,r11,-1
49277: 	ctx.r11.s64 = ctx.r11.s64 + -1;
49278: 	// cmplw cr6,r11,r9
49279: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r9.u32, ctx.xer);
49280: 	// bge cr6,0x8246c1ac
49281: 	if (!ctx.cr6.lt) goto loc_8246C1AC;
49282: 	// stw r11,116(r31)
49283: 	REX_STORE_U32(ctx.r31.u32 + 116, ctx.r11.u32);
49284: loc_8246C1AC:
49285: 	// lwz r11,128(r31)
49286: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
49287: 	// lwz r10,124(r31)
49288: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);

=== DIRECT +124 LOAD CANDIDATE in sub_8246C098 harmonyrecomp_recomp.21.cpp:49287 (lines 49265-49309) ===
49265: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
49266: 	// lwz r10,124(r31)
49267: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
49268: 	// lwz r9,116(r31)
49269: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 116);
49270: 	// subf r11,r10,r11
49271: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
49272: 	// add r11,r11,r27
49273: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r27.u64;
49274: 	// add r11,r11,r29
49275: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r29.u64;
49276: 	// addi r11,r11,-1
49277: 	ctx.r11.s64 = ctx.r11.s64 + -1;
49278: 	// cmplw cr6,r11,r9
49279: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r9.u32, ctx.xer);
49280: 	// bge cr6,0x8246c1ac
49281: 	if (!ctx.cr6.lt) goto loc_8246C1AC;
49282: 	// stw r11,116(r31)
49283: 	REX_STORE_U32(ctx.r31.u32 + 116, ctx.r11.u32);
49284: loc_8246C1AC:
49285: 	// lwz r11,128(r31)
49286: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
49287: 	// lwz r10,124(r31)
49288: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
49289: 	// subf r11,r10,r11
49290: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
49291: 	// add r11,r11,r28
49292: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r28.u64;
49293: 	// b 0x8246c250
49294: 	goto loc_8246C250;
49295: loc_8246C1C0:
49296: 	// lwz r11,-9744(r30)
49297: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9744);
49298: 	// lwz r9,44(r31)
49299: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 44);
49300: 	// rlwinm r10,r9,4,12,27
49301: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 4) & 0xFFFF0;
49302: 	// lwz r11,172(r11)
49303: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 172);
49304: 	// add r11,r11,r10
49305: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
49306: 	// lwz r10,0(r11)
49307: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
49308: 	// cmplw cr6,r10,r9
49309: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);

=== DIRECT +124 LOAD CANDIDATE in sub_8246D3D0 harmonyrecomp_recomp.21.cpp:52290 (lines 52268-52312) ===
52268: 	ctx.lr = 0x8246D3D8;
52269: 	__savegprlr_28(ctx, base);
52270: 	// stwu r1,-192(r1)
52271: 	ea = -192 + ctx.r1.u32;
52272: 	REX_STORE_U32(ea, ctx.r1.u32);
52273: 	ctx.r1.u32 = ea;
52274: 	// lwz r31,4(r3)
52275: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
52276: 	// mr r28,r3
52277: 	ctx.r28.u64 = ctx.r3.u64;
52278: 	// lwz r29,8(r3)
52279: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r3.u32 + 8);
52280: 	// b 0x8246d430
52281: 	goto loc_8246D430;
52282: loc_8246D3EC:
52283: 	// mr r4,r31
52284: 	ctx.r4.u64 = ctx.r31.u64;
52285: 	// addi r3,r1,80
52286: 	ctx.r3.s64 = ctx.r1.s64 + 80;
52287: 	// bl 0x8246d4a8
52288: 	ctx.lr = 0x8246D3F8;
52289: 	sub_8246D4A8(ctx, base);
52290: 	// lwz r3,124(r1)
52291: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
52292: 	// cmplwi cr6,r3,0
52293: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
52294: 	// mr r30,r3
52295: 	ctx.r30.u64 = ctx.r3.u64;
52296: 	// beq cr6,0x8246d414
52297: 	if (ctx.cr6.eq) goto loc_8246D414;
52298: 	// bl 0x8259c830
52299: 	ctx.lr = 0x8246D40C;
52300: 	sub_8259C830(ctx, base);
52301: 	// mr r3,r30
52302: 	ctx.r3.u64 = ctx.r30.u64;
52303: 	// bl 0x825fc588
52304: 	ctx.lr = 0x8246D414;
52305: 	sub_825FC588(ctx, base);
52306: loc_8246D414:
52307: 	// li r11,0
52308: 	ctx.r11.s64 = 0;
52309: 	// li r5,0
52310: 	ctx.r5.s64 = 0;
52311: 	// stw r11,124(r1)
52312: 	REX_STORE_U32(ctx.r1.u32 + 124, ctx.r11.u32);

=== DIRECT +124 LOAD CANDIDATE in sub_8246D6A8 harmonyrecomp_recomp.21.cpp:52736 (lines 52714-52758) ===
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

=== DIRECT +124 LOAD CANDIDATE in sub_8246D740 harmonyrecomp_recomp.21.cpp:52830 (lines 52808-52852) ===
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

=== DIRECT +124 LOAD CANDIDATE in sub_8246D800 harmonyrecomp_recomp.21.cpp:52955 (lines 52933-52977) ===
52933: 	if (!ctx.cr6.lt) goto loc_8246D854;
52934: 	// li r11,0
52935: 	ctx.r11.s64 = 0;
52936: 	// stw r11,0(r6)
52937: 	REX_STORE_U32(ctx.r6.u32 + 0, ctx.r11.u32);
52938: 	// b 0x8246d8dc
52939: 	goto loc_8246D8DC;
52940: loc_8246D854:
52941: 	// lwz r31,4(r4)
52942: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r4.u32 + 4);
52943: 	// lwz r30,8(r4)
52944: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r4.u32 + 8);
52945: 	// b 0x8246d8a4
52946: 	goto loc_8246D8A4;
52947: loc_8246D860:
52948: 	// mr r4,r31
52949: 	ctx.r4.u64 = ctx.r31.u64;
52950: 	// addi r3,r1,80
52951: 	ctx.r3.s64 = ctx.r1.s64 + 80;
52952: 	// bl 0x8246d4a8
52953: 	ctx.lr = 0x8246D86C;
52954: 	sub_8246D4A8(ctx, base);
52955: 	// lwz r11,124(r1)
52956: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 124);
52957: 	// cmplwi cr6,r11,0
52958: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
52959: 	// beq cr6,0x8246d890
52960: 	if (ctx.cr6.eq) goto loc_8246D890;
52961: 	// lwz r11,112(r1)
52962: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 112);
52963: 	// cmplw cr6,r11,r28
52964: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r28.u32, ctx.xer);
52965: 	// bgt cr6,0x8246d890
52966: 	if (ctx.cr6.gt) goto loc_8246D890;
52967: 	// lwz r11,116(r1)
52968: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
52969: 	// cmplw cr6,r28,r11
52970: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r11.u32, ctx.xer);
52971: 	// ble cr6,0x8246d8b0
52972: 	if (!ctx.cr6.gt) goto loc_8246D8B0;
52973: loc_8246D890:
52974: 	// li r5,0
52975: 	ctx.r5.s64 = 0;
52976: 	// li r4,1
52977: 	ctx.r4.s64 = 1;

=== DIRECT +124 LOAD CANDIDATE in sub_8246D8E8 harmonyrecomp_recomp.21.cpp:53086 (lines 53064-53108) ===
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

=== DIRECT +124 LOAD CANDIDATE in sub_8246DE50 harmonyrecomp_recomp.21.cpp:54005 (lines 53983-54027) ===
53983: 	// mtctr r11
53984: 	ctx.ctr.u64 = ctx.r11.u64;
53985: 	// bctrl 
53986: 	ctx.lr = 0x8246DF54;
53987: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
53988: 	// clrlwi. r11,r3,24
53989: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
53990: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
53991: 	// beq 0x8246e04c
53992: 	if (ctx.cr0.eq) goto loc_8246E04C;
53993: 	// lbz r11,356(r31)
53994: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 356);
53995: 	// cmplwi r11,0
53996: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
53997: 	// beq 0x8246e04c
53998: 	if (ctx.cr0.eq) goto loc_8246E04C;
53999: 	// lwz r11,216(r31)
54000: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 216);
54001: 	// lwzx r3,r11,r30
54002: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r30.u32);
54003: 	// lwz r11,0(r3)
54004: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
54005: 	// lwz r11,124(r11)
54006: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
54007: 	// mtctr r11
54008: 	ctx.ctr.u64 = ctx.r11.u64;
54009: 	// bctrl 
54010: 	ctx.lr = 0x8246DF80;
54011: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
54012: 	// lwz r11,216(r31)
54013: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 216);
54014: 	// fmr f29,f1
54015: 	ctx.fpscr.disableFlushMode();
54016: 	ctx.f29.f64 = ctx.f1.f64;
54017: 	// lwzx r26,r11,r30
54018: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r30.u32);
54019: 	// mr r3,r26
54020: 	ctx.r3.u64 = ctx.r26.u64;
54021: 	// lwz r25,0(r26)
54022: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
54023: 	// lwz r11,124(r25)
54024: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 124);
54025: 	// mtctr r11
54026: 	ctx.ctr.u64 = ctx.r11.u64;
54027: 	// bctrl 

=== DIRECT +124 LOAD CANDIDATE in sub_8246DE50 harmonyrecomp_recomp.21.cpp:54023 (lines 54001-54045) ===
54001: 	// lwzx r3,r11,r30
54002: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r30.u32);
54003: 	// lwz r11,0(r3)
54004: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
54005: 	// lwz r11,124(r11)
54006: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
54007: 	// mtctr r11
54008: 	ctx.ctr.u64 = ctx.r11.u64;
54009: 	// bctrl 
54010: 	ctx.lr = 0x8246DF80;
54011: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
54012: 	// lwz r11,216(r31)
54013: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 216);
54014: 	// fmr f29,f1
54015: 	ctx.fpscr.disableFlushMode();
54016: 	ctx.f29.f64 = ctx.f1.f64;
54017: 	// lwzx r26,r11,r30
54018: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r30.u32);
54019: 	// mr r3,r26
54020: 	ctx.r3.u64 = ctx.r26.u64;
54021: 	// lwz r25,0(r26)
54022: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
54023: 	// lwz r11,124(r25)
54024: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 124);
54025: 	// mtctr r11
54026: 	ctx.ctr.u64 = ctx.r11.u64;
54027: 	// bctrl 
54028: 	ctx.lr = 0x8246DFA0;
54029: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
54030: 	// lwz r11,120(r25)
54031: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 120);
54032: 	// mr r3,r26
54033: 	ctx.r3.u64 = ctx.r26.u64;
54034: 	// fadds f1,f1,f31
54035: 	ctx.fpscr.disableFlushMode();
54036: 	ctx.f1.f64 = double(float(ctx.f1.f64 + ctx.f31.f64));
54037: 	// mtctr r11
54038: 	ctx.ctr.u64 = ctx.r11.u64;
54039: 	// bctrl 
54040: 	ctx.lr = 0x8246DFB4;
54041: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
54042: 	// lwz r11,216(r31)
54043: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 216);
54044: 	// lwz r4,340(r31)
54045: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 340);

=== DIRECT +124 LOAD CANDIDATE in sub_82475F70 harmonyrecomp_recomp.22.cpp:5025 (lines 5003-5047) ===
5003: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 108);
5004: 	// cmplwi cr6,r3,0
5005: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
5006: 	// beq cr6,0x82475f90
5007: 	if (ctx.cr6.eq) goto loc_82475F90;
5008: 	// bl 0x826270d8
5009: 	ctx.lr = 0x82475F90;
5010: 	sub_826270D8(ctx, base);
5011: loc_82475F90:
5012: 	// lwz r11,128(r27)
5013: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 128);
5014: 	// li r25,0
5015: 	ctx.r25.s64 = 0;
5016: 	// clrlwi. r11,r11,31
5017: 	ctx.r11.u64 = ctx.r11.u32 & 0x1;
5018: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
5019: 	// beq 0x82476024
5020: 	if (ctx.cr0.eq) goto loc_82476024;
5021: 	// lwz r11,96(r27)
5022: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 96);
5023: 	// mr r26,r25
5024: 	ctx.r26.u64 = ctx.r25.u64;
5025: 	// lwz r31,124(r27)
5026: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r27.u32 + 124);
5027: 	// lwz r11,48(r11)
5028: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 48);
5029: 	// cmplwi cr6,r11,0
5030: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
5031: 	// ble cr6,0x82476024
5032: 	if (!ctx.cr6.gt) goto loc_82476024;
5033: loc_82475FB8:
5034: 	// mr r30,r25
5035: 	ctx.r30.u64 = ctx.r25.u64;
5036: 	// addi r28,r31,8
5037: 	ctx.r28.s64 = ctx.r31.s64 + 8;
5038: loc_82475FC0:
5039: 	// li r11,1
5040: 	ctx.r11.s64 = 1;
5041: 	// lhz r10,4(r31)
5042: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r31.u32 + 4);
5043: 	// slw r29,r11,r30
5044: 	ctx.r29.u64 = ctx.r30.u8 & 0x20 ? 0 : (ctx.r11.u32 << (ctx.r30.u8 & 0x3F));
5045: 	// and. r11,r10,r29
5046: 	ctx.r11.u64 = ctx.r10.u64 & ctx.r29.u64;
5047: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);

=== DIRECT +124 LOAD CANDIDATE in sub_824766A0 harmonyrecomp_recomp.22.cpp:6159 (lines 6137-6181) ===
6137: 	// cmplw cr6,r10,r9
6138: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
6139: 	// mr r10,r11
6140: 	ctx.r10.u64 = ctx.r11.u64;
6141: 	// blt cr6,0x82476704
6142: 	if (ctx.cr6.lt) goto loc_82476704;
6143: loc_82476700:
6144: 	// li r10,1
6145: 	ctx.r10.s64 = 1;
6146: loc_82476704:
6147: 	// clrlwi. r10,r10,24
6148: 	ctx.r10.u64 = ctx.r10.u32 & 0xFF;
6149: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
6150: 	// bne 0x82476714
6151: 	if (!ctx.cr0.eq) goto loc_82476714;
6152: 	// li r3,4
6153: 	ctx.r3.s64 = 4;
6154: 	// b 0x82476790
6155: 	goto loc_82476790;
6156: loc_82476714:
6157: 	// li r10,34
6158: 	ctx.r10.s64 = 34;
6159: 	// lwz r9,124(r31)
6160: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 124);
6161: 	// lwz r7,128(r31)
6162: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 128);
6163: 	// addi r8,r31,-4
6164: 	ctx.r8.s64 = ctx.r31.s64 + -4;
6165: 	// lwz r6,132(r31)
6166: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r31.u32 + 132);
6167: 	// stw r11,124(r31)
6168: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r11.u32);
6169: 	// stw r11,128(r31)
6170: 	REX_STORE_U32(ctx.r31.u32 + 128, ctx.r11.u32);
6171: 	// mtctr r10
6172: 	ctx.ctr.u64 = ctx.r10.u64;
6173: 	// stw r11,132(r31)
6174: 	REX_STORE_U32(ctx.r31.u32 + 132, ctx.r11.u32);
6175: loc_82476738:
6176: 	// lwzu r10,4(r8)
6177: 	ea = 4 + ctx.r8.u32;
6178: 	ctx.r10.u64 = REX_LOAD_U32(ea);
6179: 	ctx.r8.u32 = ea;
6180: 	// add r11,r10,r11
6181: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;

=== DIRECT +124 LOAD CANDIDATE in sub_82478AE8 harmonyrecomp_recomp.22.cpp:11522 (lines 11500-11544) ===
11500: 	if (ctx.cr6.eq) goto loc_82478B34;
11501: 	// lis r10,1
11502: 	ctx.r10.s64 = 65536;
11503: 	// ori r10,r10,1
11504: 	ctx.r10.u64 = ctx.r10.u64 | 1;
11505: 	// cmplw cr6,r11,r10
11506: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
11507: 	// mr r11,r28
11508: 	ctx.r11.u64 = ctx.r28.u64;
11509: 	// blt cr6,0x82478b38
11510: 	if (ctx.cr6.lt) goto loc_82478B38;
11511: loc_82478B34:
11512: 	// li r11,1
11513: 	ctx.r11.s64 = 1;
11514: loc_82478B38:
11515: 	// clrlwi. r11,r11,24
11516: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
11517: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
11518: 	// beq 0x82478c58
11519: 	if (ctx.cr0.eq) goto loc_82478C58;
11520: 	// li r11,34
11521: 	ctx.r11.s64 = 34;
11522: 	// lwz r8,124(r6)
11523: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r6.u32 + 124);
11524: 	// lwz r7,128(r6)
11525: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r6.u32 + 128);
11526: 	// mr r5,r28
11527: 	ctx.r5.u64 = ctx.r28.u64;
11528: 	// lwz r29,132(r6)
11529: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r6.u32 + 132);
11530: 	// addi r10,r6,-4
11531: 	ctx.r10.s64 = ctx.r6.s64 + -4;
11532: 	// stw r28,124(r6)
11533: 	REX_STORE_U32(ctx.r6.u32 + 124, ctx.r28.u32);
11534: 	// stw r28,128(r6)
11535: 	REX_STORE_U32(ctx.r6.u32 + 128, ctx.r28.u32);
11536: 	// mtctr r11
11537: 	ctx.ctr.u64 = ctx.r11.u64;
11538: 	// stw r28,132(r6)
11539: 	REX_STORE_U32(ctx.r6.u32 + 132, ctx.r28.u32);
11540: loc_82478B68:
11541: 	// lwzu r11,4(r10)
11542: 	ea = 4 + ctx.r10.u32;
11543: 	ctx.r11.u64 = REX_LOAD_U32(ea);
11544: 	ctx.r10.u32 = ea;

=== DIRECT +124 LOAD CANDIDATE in sub_82478CD8 harmonyrecomp_recomp.22.cpp:12611 (lines 12589-12633) ===
12589: 	// lwz r10,-9744(r10)
12590: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + -9744);
12591: 	// lwz r10,172(r10)
12592: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 172);
12593: 	// add r10,r9,r10
12594: 	ctx.r10.u64 = ctx.r9.u64 + ctx.r10.u64;
12595: 	// lwz r9,0(r10)
12596: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
12597: 	// cmplw cr6,r9,r11
12598: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
12599: 	// bne cr6,0x82479254
12600: 	if (!ctx.cr6.eq) goto loc_82479254;
12601: 	// lwz r3,4(r10)
12602: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
12603: 	// cmplwi cr6,r3,0
12604: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
12605: 	// beq cr6,0x82479254
12606: 	if (ctx.cr6.eq) goto loc_82479254;
12607: 	// lwz r11,0(r3)
12608: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
12609: 	// addi r4,r1,80
12610: 	ctx.r4.s64 = ctx.r1.s64 + 80;
12611: 	// lwz r11,124(r11)
12612: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
12613: 	// mtctr r11
12614: 	ctx.ctr.u64 = ctx.r11.u64;
12615: 	// bctrl 
12616: 	ctx.lr = 0x8247924C;
12617: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
12618: 	// li r11,1
12619: 	ctx.r11.s64 = 1;
12620: 	// b 0x82479258
12621: 	goto loc_82479258;
12622: loc_82479254:
12623: 	// li r11,0
12624: 	ctx.r11.s64 = 0;
12625: loc_82479258:
12626: 	// clrlwi. r11,r11,24
12627: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
12628: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
12629: 	// beq 0x8247928c
12630: 	if (ctx.cr0.eq) goto loc_8247928C;
12631: 	// stfs f31,40(r31)
12632: 	ctx.fpscr.disableFlushMode();
12633: 	temp.f32 = float(ctx.f31.f64);

=== DIRECT +124 LOAD CANDIDATE in sub_82479998 harmonyrecomp_recomp.22.cpp:16392 (lines 16370-16414) ===
16370: 	// stb r20,16(r11)
16371: 	REX_STORE_U8(ctx.r11.u32 + 16, ctx.r20.u8);
16372: loc_8247AAE0:
16373: 	// bl 0x82441b00
16374: 	ctx.lr = 0x8247AAE4;
16375: 	sub_82441B00(ctx, base);
16376: 	// mr r4,r3
16377: 	ctx.r4.u64 = ctx.r3.u64;
16378: 	// mr r3,r21
16379: 	ctx.r3.u64 = ctx.r21.u64;
16380: 	// addi r5,r1,80
16381: 	ctx.r5.s64 = ctx.r1.s64 + 80;
16382: 	// bl 0x8247bd18
16383: 	ctx.lr = 0x8247AAF4;
16384: 	sub_8247BD18(ctx, base);
16385: 	// mr r23,r3
16386: 	ctx.r23.u64 = ctx.r3.u64;
16387: 	// bl 0x825fcf60
16388: 	ctx.lr = 0x8247AAFC;
16389: 	sub_825FCF60(ctx, base);
16390: 	// lwz r11,128(r21)
16391: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r21.u32 + 128);
16392: 	// lwz r10,124(r21)
16393: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r21.u32 + 124);
16394: 	// mr r25,r3
16395: 	ctx.r25.u64 = ctx.r3.u64;
16396: 	// subf r11,r11,r3
16397: 	ctx.r11.u64 = ctx.r3.u64 - ctx.r11.u64;
16398: 	// subf r27,r10,r3
16399: 	ctx.r27.u64 = ctx.r3.u64 - ctx.r10.u64;
16400: 	// cmplwi cr6,r11,64
16401: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 64, ctx.xer);
16402: 	// ble cr6,0x8247abb4
16403: 	if (!ctx.cr6.gt) goto loc_8247ABB4;
16404: 	// addi r4,r1,88
16405: 	ctx.r4.s64 = ctx.r1.s64 + 88;
16406: 	// mr r3,r23
16407: 	ctx.r3.u64 = ctx.r23.u64;
16408: 	// bl 0x82448730
16409: 	ctx.lr = 0x8247AB24;
16410: 	sub_82448730(ctx, base);
16411: 	// ld r11,88(r1)
16412: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 88);
16413: 	// std r11,96(r1)
16414: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.r11.u64);

=== DIRECT +124 LOAD CANDIDATE in sub_8247D240 harmonyrecomp_recomp.22.cpp:22457 (lines 22435-22479) ===
22435: 	// bl 0x82441f48
22436: 	ctx.lr = 0x8247D2F4;
22437: 	sub_82441F48(ctx, base);
22438: 	// clrlwi. r11,r3,24
22439: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
22440: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
22441: 	// beq 0x8247d384
22442: 	if (ctx.cr0.eq) goto loc_8247D384;
22443: 	// lis r11,-32112
22444: 	ctx.r11.s64 = -2104492032;
22445: 	// addi r11,r11,13536
22446: 	ctx.r11.s64 = ctx.r11.s64 + 13536;
22447: 	// lwz r3,32(r11)
22448: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
22449: 	// cmplwi cr6,r3,0
22450: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
22451: 	// beq cr6,0x8247d340
22452: 	if (ctx.cr6.eq) goto loc_8247D340;
22453: 	// lwz r11,0(r3)
22454: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
22455: 	// mr r4,r31
22456: 	ctx.r4.u64 = ctx.r31.u64;
22457: 	// lwz r11,124(r11)
22458: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
22459: 	// mtctr r11
22460: 	ctx.ctr.u64 = ctx.r11.u64;
22461: 	// bctrl 
22462: 	ctx.lr = 0x8247D324;
22463: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
22464: 	// cmplwi r3,0
22465: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
22466: 	// beq 0x8247d340
22467: 	if (ctx.cr0.eq) goto loc_8247D340;
22468: 	// lwz r11,0(r3)
22469: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
22470: 	// lwz r11,32(r11)
22471: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
22472: 	// mtctr r11
22473: 	ctx.ctr.u64 = ctx.r11.u64;
22474: 	// bctrl 
22475: 	ctx.lr = 0x8247D33C;
22476: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
22477: 	// b 0x8247d344
22478: 	goto loc_8247D344;
22479: loc_8247D340:

=== DIRECT +124 LOAD CANDIDATE in sub_824802F8 harmonyrecomp_recomp.22.cpp:30609 (lines 30587-30631) ===
30587: 	if (ctx.cr6.eq) goto loc_824808D0;
30588: 	// cmpwi cr6,r11,-1
30589: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, -1, ctx.xer);
30590: 	// bne cr6,0x82480ef8
30591: 	if (!ctx.cr6.eq) goto loc_82480EF8;
30592: loc_824808D0:
30593: 	// bl 0x82223348
30594: 	ctx.lr = 0x824808D4;
30595: 	sub_82223348(ctx, base);
30596: 	// addi r3,r3,4120
30597: 	ctx.r3.s64 = ctx.r3.s64 + 4120;
30598: 	// bl 0x82224608
30599: 	ctx.lr = 0x824808DC;
30600: 	sub_82224608(ctx, base);
30601: 	// mr r3,r28
30602: 	ctx.r3.u64 = ctx.r28.u64;
30603: 	// bl 0x824811c8
30604: 	ctx.lr = 0x824808E4;
30605: 	sub_824811C8(ctx, base);
30606: 	// b 0x82480ef8
30607: 	goto loc_82480EF8;
30608: loc_824808E8:
30609: 	// lfs f0,124(r28)
30610: 	ctx.fpscr.disableFlushMode();
30611: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 124);
30612: 	ctx.f0.f64 = double(temp.f32);
30613: 	// fadds f0,f31,f0
30614: 	ctx.f0.f64 = double(float(ctx.f31.f64 + ctx.f0.f64));
30615: 	// stfs f0,124(r28)
30616: 	temp.f32 = float(ctx.f0.f64);
30617: 	REX_STORE_U32(ctx.r28.u32 + 124, temp.u32);
30618: 	// bl 0x8259e438
30619: 	ctx.lr = 0x824808F8;
30620: 	sub_8259E438(ctx, base);
30621: 	// clrlwi. r11,r3,24
30622: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
30623: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
30624: 	// bne 0x82480ef8
30625: 	if (!ctx.cr0.eq) goto loc_82480EF8;
30626: 	// lfs f0,124(r28)
30627: 	ctx.fpscr.disableFlushMode();
30628: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 124);
30629: 	ctx.f0.f64 = double(temp.f32);
30630: 	// lfs f13,0(r30)
30631: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 0);

=== DIRECT +124 LOAD CANDIDATE in sub_824802F8 harmonyrecomp_recomp.22.cpp:30626 (lines 30604-30648) ===
30604: 	ctx.lr = 0x824808E4;
30605: 	sub_824811C8(ctx, base);
30606: 	// b 0x82480ef8
30607: 	goto loc_82480EF8;
30608: loc_824808E8:
30609: 	// lfs f0,124(r28)
30610: 	ctx.fpscr.disableFlushMode();
30611: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 124);
30612: 	ctx.f0.f64 = double(temp.f32);
30613: 	// fadds f0,f31,f0
30614: 	ctx.f0.f64 = double(float(ctx.f31.f64 + ctx.f0.f64));
30615: 	// stfs f0,124(r28)
30616: 	temp.f32 = float(ctx.f0.f64);
30617: 	REX_STORE_U32(ctx.r28.u32 + 124, temp.u32);
30618: 	// bl 0x8259e438
30619: 	ctx.lr = 0x824808F8;
30620: 	sub_8259E438(ctx, base);
30621: 	// clrlwi. r11,r3,24
30622: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
30623: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
30624: 	// bne 0x82480ef8
30625: 	if (!ctx.cr0.eq) goto loc_82480EF8;
30626: 	// lfs f0,124(r28)
30627: 	ctx.fpscr.disableFlushMode();
30628: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 124);
30629: 	ctx.f0.f64 = double(temp.f32);
30630: 	// lfs f13,0(r30)
30631: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 0);
30632: 	ctx.f13.f64 = double(temp.f32);
30633: 	// fcmpu cr6,f0,f13
30634: 	ctx.cr6.compare(ctx.f0.f64, ctx.f13.f64);
30635: 	// blt cr6,0x82480ef8
30636: 	if (ctx.cr6.lt) goto loc_82480EF8;
30637: 	// lis r11,-32109
30638: 	ctx.r11.s64 = -2104295424;
30639: 	// addi r11,r11,7864
30640: 	ctx.r11.s64 = ctx.r11.s64 + 7864;
30641: 	// lwz r11,32(r11)
30642: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
30643: 	// cmplwi cr6,r11,0
30644: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
30645: 	// beq cr6,0x82480a94
30646: 	if (ctx.cr6.eq) goto loc_82480A94;
30647: 	// cmplwi cr6,r11,21
30648: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 21, ctx.xer);

=== DIRECT +124 LOAD CANDIDATE in sub_824802F8 harmonyrecomp_recomp.22.cpp:31042 (lines 31020-31064) ===
31020: 	ctx.r11.s64 = -2104360960;
31021: 	// lwz r11,-10004(r11)
31022: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -10004);
31023: 	// cmplwi cr6,r11,0
31024: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
31025: 	// beq cr6,0x82480bbc
31026: 	if (ctx.cr6.eq) goto loc_82480BBC;
31027: 	// lwz r11,40(r11)
31028: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 40);
31029: 	// b 0x82480bc0
31030: 	goto loc_82480BC0;
31031: loc_82480BBC:
31032: 	// mr r11,r27
31033: 	ctx.r11.u64 = ctx.r27.u64;
31034: loc_82480BC0:
31035: 	// cmpwi cr6,r11,-2
31036: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, -2, ctx.xer);
31037: 	// beq cr6,0x82480ef8
31038: 	if (ctx.cr6.eq) goto loc_82480EF8;
31039: 	// b 0x82480b2c
31040: 	goto loc_82480B2C;
31041: loc_82480BCC:
31042: 	// lfs f0,124(r28)
31043: 	ctx.fpscr.disableFlushMode();
31044: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 124);
31045: 	ctx.f0.f64 = double(temp.f32);
31046: 	// lwz r11,112(r28)
31047: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 112);
31048: 	// fadds f0,f31,f0
31049: 	ctx.f0.f64 = double(float(ctx.f31.f64 + ctx.f0.f64));
31050: 	// stfs f0,124(r28)
31051: 	temp.f32 = float(ctx.f0.f64);
31052: 	REX_STORE_U32(ctx.r28.u32 + 124, temp.u32);
31053: 	// lwz r11,4(r11)
31054: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
31055: 	// cmplwi cr6,r11,0
31056: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
31057: 	// bne cr6,0x82480ef8
31058: 	if (!ctx.cr6.eq) goto loc_82480EF8;
31059: 	// lfs f13,0(r30)
31060: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 0);
31061: 	ctx.f13.f64 = double(temp.f32);
31062: 	// fcmpu cr6,f0,f13
31063: 	ctx.cr6.compare(ctx.f0.f64, ctx.f13.f64);
31064: 	// blt cr6,0x82480ef8

=== DIRECT +124 LOAD CANDIDATE in sub_824827F0 harmonyrecomp_recomp.22.cpp:35587 (lines 35565-35609) ===
35565: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r9.u64;
35566: 	// li r28,0
35567: 	ctx.r28.s64 = 0;
35568: 	// lfs f31,12484(r10)
35569: 	ctx.fpscr.disableFlushMode();
35570: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 12484);
35571: 	ctx.f31.f64 = double(temp.f32);
35572: 	// srawi. r11,r11,2
35573: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
35574: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
35575: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
35576: 	// beq 0x824829d8
35577: 	if (ctx.cr0.eq) goto loc_824829D8;
35578: 	// li r30,0
35579: 	ctx.r30.s64 = 0;
35580: loc_82482924:
35581: 	// lwz r11,200(r31)
35582: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 200);
35583: 	// lwzx r3,r11,r30
35584: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r30.u32);
35585: 	// lwz r11,0(r3)
35586: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
35587: 	// lwz r11,124(r11)
35588: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
35589: 	// mtctr r11
35590: 	ctx.ctr.u64 = ctx.r11.u64;
35591: 	// bctrl 
35592: 	ctx.lr = 0x8248293C;
35593: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
35594: 	// lhz r11,6(r31)
35595: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r31.u32 + 6);
35596: 	// lfs f0,-7164(r27)
35597: 	ctx.fpscr.disableFlushMode();
35598: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + -7164);
35599: 	ctx.f0.f64 = double(temp.f32);
35600: 	// lwz r10,200(r31)
35601: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 200);
35602: 	// fmr f30,f1
35603: 	ctx.f30.f64 = ctx.f1.f64;
35604: 	// extsw r11,r11
35605: 	ctx.r11.s64 = ctx.r11.s32;
35606: 	// std r11,80(r1)
35607: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
35608: 	// lfd f13,80(r1)
35609: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);

=== DIRECT +124 LOAD CANDIDATE in sub_824827F0 harmonyrecomp_recomp.22.cpp:35707 (lines 35685-35729) ===
35685: 	ctx.r29.s64 = ctx.r31.s64 + 212;
35686: 	// lwz r10,216(r31)
35687: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 216);
35688: 	// li r28,0
35689: 	ctx.r28.s64 = 0;
35690: 	// subf r11,r10,r11
35691: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
35692: 	// srawi. r11,r11,2
35693: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
35694: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
35695: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
35696: 	// beq 0x82482aac
35697: 	if (ctx.cr0.eq) goto loc_82482AAC;
35698: 	// li r30,0
35699: 	ctx.r30.s64 = 0;
35700: loc_824829F8:
35701: 	// lwz r11,216(r31)
35702: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 216);
35703: 	// lwzx r3,r30,r11
35704: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + ctx.r11.u32);
35705: 	// lwz r11,0(r3)
35706: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
35707: 	// lwz r11,124(r11)
35708: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 124);
35709: 	// mtctr r11
35710: 	ctx.ctr.u64 = ctx.r11.u64;
35711: 	// bctrl 
35712: 	ctx.lr = 0x82482A10;
35713: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
35714: 	// lhz r11,6(r31)
35715: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r31.u32 + 6);
35716: 	// lfs f0,-7164(r27)
35717: 	ctx.fpscr.disableFlushMode();
35718: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + -7164);
35719: 	ctx.f0.f64 = double(temp.f32);
35720: 	// lwz r10,216(r31)
35721: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 216);
35722: 	// fmr f30,f1
35723: 	ctx.f30.f64 = ctx.f1.f64;
35724: 	// extsw r11,r11
35725: 	ctx.r11.s64 = ctx.r11.s32;
35726: 	// std r11,80(r1)
35727: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
35728: 	// lfd f13,80(r1)
35729: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);

=== DIRECT +124 LOAD CANDIDATE in sub_82484918 harmonyrecomp_recomp.22.cpp:40641 (lines 40619-40663) ===
40619: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
40620: 	// beq 0x82484bac
40621: 	if (ctx.cr0.eq) goto loc_82484BAC;
40622: 	// lwz r11,0(r5)
40623: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r5.u32 + 0);
40624: 	// lwz r10,4(r11)
40625: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
40626: 	// rlwinm. r9,r10,0,27,27
40627: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0x10;
40628: 	ctx.cr0.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
40629: 	// beq 0x82484960
40630: 	if (ctx.cr0.eq) goto loc_82484960;
40631: loc_82484948:
40632: 	// mr r4,r30
40633: 	ctx.r4.u64 = ctx.r30.u64;
40634: 	// addi r3,r1,112
40635: 	ctx.r3.s64 = ctx.r1.s64 + 112;
40636: 	// bl 0x823c7010
40637: 	ctx.lr = 0x82484954;
40638: 	sub_823C7010(ctx, base);
40639: 	// lwz r10,0(r31)
40640: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
40641: 	// lwz r10,124(r10)
40642: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 124);
40643: 	// b 0x82484c00
40644: 	goto loc_82484C00;
40645: loc_82484960:
40646: 	// lwz r9,4(r30)
40647: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
40648: 	// lwz r9,4(r9)
40649: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r9.u32 + 4);
40650: 	// rlwinm. r9,r9,0,28,28
40651: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r9.u32 | (ctx.r9.u64 << 32), 0) & 0x8;
40652: 	ctx.cr0.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
40653: 	// beq 0x82484c20
40654: 	if (ctx.cr0.eq) goto loc_82484C20;
40655: 	// clrlwi. r10,r10,29
40656: 	ctx.r10.u64 = ctx.r10.u32 & 0x7;
40657: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
40658: 	// beq 0x82484c20
40659: 	if (ctx.cr0.eq) goto loc_82484C20;
40660: 	// lis r9,-32110
40661: 	ctx.r9.s64 = -2104360960;
40662: 	// lwz r8,16(r11)
40663: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);

=== POSSIBLE +96/+28 ALIAS in sub_825A3E98; addi line 4293 harmonyrecomp_recomp.34.cpp:4373 (lines 4289-4457) ===
4289: 	// stfs f0,84(r1)
4290: 	temp.f32 = float(ctx.f0.f64);
4291: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
4292: loc_825A3F54:
4293: 	// addi r9,r1,96
4294: 	ctx.r9.s64 = ctx.r1.s64 + 96;
4295: 	// ld r8,80(r1)
4296: 	ctx.r8.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
4297: 	// addi r7,r11,-32
4298: 	ctx.r7.s64 = ctx.r11.s64 + -32;
4299: 	// stw r29,-4(r11)
4300: 	REX_STORE_U32(ctx.r11.u32 + -4, ctx.r29.u32);
4301: 	// addic. r10,r10,-1
4302: 	ctx.xer.ca = ctx.r10.u32 > 0;
4303: 	ctx.r10.s64 = ctx.r10.s64 + -1;
4304: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
4305: 	// lwz r6,0(r9)
4306: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r9.u32 + 0);
4307: 	// lwz r5,4(r9)
4308: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r9.u32 + 4);
4309: 	// lwz r4,8(r9)
4310: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r9.u32 + 8);
4311: 	// lwz r9,12(r9)
4312: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r9.u32 + 12);
4313: 	// std r8,0(r11)
4314: 	REX_STORE_U64(ctx.r11.u32 + 0, ctx.r8.u64);
4315: 	// addi r11,r11,40
4316: 	ctx.r11.s64 = ctx.r11.s64 + 40;
4317: 	// stw r6,0(r7)
4318: 	REX_STORE_U32(ctx.r7.u32 + 0, ctx.r6.u32);
4319: 	// stw r5,4(r7)
4320: 	REX_STORE_U32(ctx.r7.u32 + 4, ctx.r5.u32);
4321: 	// stw r4,8(r7)
4322: 	REX_STORE_U32(ctx.r7.u32 + 8, ctx.r4.u32);
4323: 	// stw r9,12(r7)
4324: 	REX_STORE_U32(ctx.r7.u32 + 12, ctx.r9.u32);
4325: 	// bne 0x825a3f54
4326: 	if (!ctx.cr0.eq) goto loc_825A3F54;
4327: 	// lwz r11,80(r30)
4328: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 80);
4329: 	// lis r9,-32112
4330: 	ctx.r9.s64 = -2104492032;
4331: 	// li r10,1
4332: 	ctx.r10.s64 = 1;
4333: 	// vspltisw128 v63,0
4334: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u32, simde_mm_set1_epi32(int(0x0)));
4335: 	// lis r7,-32224
4336: 	ctx.r7.s64 = -2111832064;
4337: 	// lis r8,-32109
4338: 	ctx.r8.s64 = -2104295424;
4339: 	// addi r5,r1,144
4340: 	ctx.r5.s64 = ctx.r1.s64 + 144;
4341: 	// stw r11,76(r31)
4342: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
4343: 	// lfs f0,10744(r9)
4344: 	ctx.fpscr.disableFlushMode();
4345: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 10744);
4346: 	ctx.f0.f64 = double(temp.f32);
4347: 	// stb r10,71(r31)
4348: 	REX_STORE_U8(ctx.r31.u32 + 71, ctx.r10.u8);
4349: 	// vupkd3d128 v59,v63,4
4350: 	temp.f32 = 3.0f;
4351: 	temp.s32 += ctx.v63.s16[1];
4352: 	vTemp.f32[3] = temp.f32;
4353: 	temp.f32 = 3.0f;
4354: 	temp.s32 += ctx.v63.s16[0];
4355: 	vTemp.f32[2] = temp.f32;
4356: 	vTemp.f32[1] = 0.0f;
4357: 	vTemp.f32[0] = 1.0f;
4358: 	ctx.v59 = vTemp;
4359: 	// stw r28,208(r31)
4360: 	REX_STORE_U32(ctx.r31.u32 + 208, ctx.r28.u32);
4361: 	// addi r11,r7,-28672
4362: 	ctx.r11.s64 = ctx.r7.s64 + -28672;
4363: 	// lwz r9,8(r30)
4364: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
4365: 	// addi r4,r1,160
4366: 	ctx.r4.s64 = ctx.r1.s64 + 160;
4367: 	// lwz r10,408(r31)
4368: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 408);
4369: 	// ori r10,r10,4
4370: 	ctx.r10.u64 = ctx.r10.u64 | 4;
4371: 	// vpermwi128 v62,v59,186
4372: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x45));
4373: 	// lfs f13,28(r9)
4374: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 28);
4375: 	ctx.f13.f64 = double(temp.f32);
4376: 	// vpermwi128 v63,v59,234
4377: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x15));
4378: 	// lfs f12,24(r9)
4379: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 24);
4380: 	ctx.f12.f64 = double(temp.f32);
4381: 	// vpermwi128 v61,v59,174
4382: 	simde_mm_store_si128((simde__m128i*)ctx.v61.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x51));
4383: 	// fadds f13,f13,f12
4384: 	ctx.f13.f64 = double(float(ctx.f13.f64 + ctx.f12.f64));
4385: 	// vpermwi128 v58,v59,234
4386: 	simde_mm_store_si128((simde__m128i*)ctx.v58.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x15));
4387: 	// fadds f0,f13,f0
4388: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
4389: 	// vspltw128 v57,v62,0
4390: 	simde_mm_store_si128((simde__m128i*)ctx.v57.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v62.u32), 0xFF));
4391: 	// lvx128 v0,r0,r11
4392: 	ea = (ctx.r11.u32) & ~0xF;
4393: 	simde_mm_store_si128((simde__m128i*)ctx.v0.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
4394: 	// vpermwi128 v60,v59,171
4395: 	simde_mm_store_si128((simde__m128i*)ctx.v60.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x54));
4396: 	// stw r10,408(r31)
4397: 	REX_STORE_U32(ctx.r31.u32 + 408, ctx.r10.u32);
4398: 	// vspltw128 v56,v63,0
4399: 	simde_mm_store_si128((simde__m128i*)ctx.v56.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v63.u32), 0xFF));
4400: 	// stfs f0,412(r31)
4401: 	temp.f32 = float(ctx.f0.f64);
4402: 	REX_STORE_U32(ctx.r31.u32 + 412, temp.u32);
4403: 	// vspltw128 v55,v61,0
4404: 	simde_mm_store_si128((simde__m128i*)ctx.v55.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v61.u32), 0xFF));
4405: 	// lwz r11,6988(r8)
4406: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r8.u32 + 6988);
4407: 	// vmulfp128 v1,v57,v58
4408: 	ctx.fpscr.enableFlushModeUnconditional();
4409: 	simde_mm_store_ps(ctx.v1.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v57.f32), simde_mm_load_ps(ctx.v58.f32)));
4410: 	// vpermwi128 v13,v59,186
4411: 	simde_mm_store_si128((simde__m128i*)ctx.v13.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x45));
4412: 	// vspltw128 v57,v60,0
4413: 	simde_mm_store_si128((simde__m128i*)ctx.v57.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v60.u32), 0xFF));
4414: 	// stw r11,368(r31)
4415: 	REX_STORE_U32(ctx.r31.u32 + 368, ctx.r11.u32);
4416: 	// vmulfp128 v10,v56,v58
4417: 	simde_mm_store_ps(ctx.v10.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v56.f32), simde_mm_load_ps(ctx.v58.f32)));
4418: 	// vspltw128 v2,v62,1
4419: 	simde_mm_store_si128((simde__m128i*)ctx.v2.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v62.u32), 0xAA));
4420: 	// vmulfp128 v30,v55,v58
4421: 	simde_mm_store_ps(ctx.v30.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v55.f32), simde_mm_load_ps(ctx.v58.f32)));
4422: 	// vspltw128 v11,v63,1
4423: 	simde_mm_store_si128((simde__m128i*)ctx.v11.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v63.u32), 0xAA));
4424: 	// vmulfp128 v28,v57,v58
4425: 	simde_mm_store_ps(ctx.v28.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v57.f32), simde_mm_load_ps(ctx.v58.f32)));
4426: 	// vspltw128 v31,v61,1
4427: 	simde_mm_store_si128((simde__m128i*)ctx.v31.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v61.u32), 0xAA));
4428: 	// vspltw128 v29,v60,1
4429: 	simde_mm_store_si128((simde__m128i*)ctx.v29.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v60.u32), 0xAA));
4430: 	// addi r6,r1,112
4431: 	ctx.r6.s64 = ctx.r1.s64 + 112;
4432: 	// vmaddfp v2,v2,v13,v1
4433: 	simde_mm_store_ps(ctx.v2.f32, simde_mm_add_ps(simde_mm_mul_ps(simde_mm_load_ps(ctx.v2.f32), simde_mm_load_ps(ctx.v13.f32)), simde_mm_load_ps(ctx.v1.f32)));
4434: 	// vpermwi128 v12,v59,174
4435: 	simde_mm_store_si128((simde__m128i*)ctx.v12.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x51));
4436: 	// vspltw128 v4,v63,2
4437: 	simde_mm_store_si128((simde__m128i*)ctx.v4.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v63.u32), 0x55));
4438: 	// addi r7,r1,128
4439: 	ctx.r7.s64 = ctx.r1.s64 + 128;
4440: 	// vspltw128 v5,v62,2
4441: 	simde_mm_store_si128((simde__m128i*)ctx.v5.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v62.u32), 0x55));
4442: 	// lwz r11,408(r31)
4443: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 408);
4444: 	// vspltw128 v6,v61,2
4445: 	simde_mm_store_si128((simde__m128i*)ctx.v6.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v61.u32), 0x55));
4446: 	// ori r11,r11,1472
4447: 	ctx.r11.u64 = ctx.r11.u64 | 1472;
4448: 	// vmaddfp v3,v11,v13,v10
4449: 	simde_mm_store_ps(ctx.v3.f32, simde_mm_add_ps(simde_mm_mul_ps(simde_mm_load_ps(ctx.v11.f32), simde_mm_load_ps(ctx.v13.f32)), simde_mm_load_ps(ctx.v10.f32)));
4450: 	// vspltw128 v7,v60,2
4451: 	simde_mm_store_si128((simde__m128i*)ctx.v7.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v60.u32), 0x55));
4452: 	// vmaddfp v1,v31,v13,v30
4453: 	simde_mm_store_ps(ctx.v1.f32, simde_mm_add_ps(simde_mm_mul_ps(simde_mm_load_ps(ctx.v31.f32), simde_mm_load_ps(ctx.v13.f32)), simde_mm_load_ps(ctx.v30.f32)));
4454: 	// vspltw128 v8,v63,3
4455: 	simde_mm_store_si128((simde__m128i*)ctx.v8.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v63.u32), 0x0));
4456: 	// vmaddfp v31,v29,v13,v28
4457: 	simde_mm_store_ps(ctx.v31.f32, simde_mm_add_ps(simde_mm_mul_ps(simde_mm_load_ps(ctx.v29.f32), simde_mm_load_ps(ctx.v13.f32)), simde_mm_load_ps(ctx.v28.f32)));

=== POSSIBLE +96/+28 ALIAS in sub_825A4100; addi line 4661 harmonyrecomp_recomp.34.cpp:4741 (lines 4657-4825) ===
4657: 	// stfs f0,84(r1)
4658: 	temp.f32 = float(ctx.f0.f64);
4659: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
4660: loc_825A41BC:
4661: 	// addi r9,r1,96
4662: 	ctx.r9.s64 = ctx.r1.s64 + 96;
4663: 	// ld r8,80(r1)
4664: 	ctx.r8.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
4665: 	// addi r7,r11,-32
4666: 	ctx.r7.s64 = ctx.r11.s64 + -32;
4667: 	// stw r29,-4(r11)
4668: 	REX_STORE_U32(ctx.r11.u32 + -4, ctx.r29.u32);
4669: 	// addic. r10,r10,-1
4670: 	ctx.xer.ca = ctx.r10.u32 > 0;
4671: 	ctx.r10.s64 = ctx.r10.s64 + -1;
4672: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
4673: 	// lwz r6,0(r9)
4674: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r9.u32 + 0);
4675: 	// lwz r5,4(r9)
4676: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r9.u32 + 4);
4677: 	// lwz r4,8(r9)
4678: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r9.u32 + 8);
4679: 	// lwz r9,12(r9)
4680: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r9.u32 + 12);
4681: 	// std r8,0(r11)
4682: 	REX_STORE_U64(ctx.r11.u32 + 0, ctx.r8.u64);
4683: 	// addi r11,r11,40
4684: 	ctx.r11.s64 = ctx.r11.s64 + 40;
4685: 	// stw r6,0(r7)
4686: 	REX_STORE_U32(ctx.r7.u32 + 0, ctx.r6.u32);
4687: 	// stw r5,4(r7)
4688: 	REX_STORE_U32(ctx.r7.u32 + 4, ctx.r5.u32);
4689: 	// stw r4,8(r7)
4690: 	REX_STORE_U32(ctx.r7.u32 + 8, ctx.r4.u32);
4691: 	// stw r9,12(r7)
4692: 	REX_STORE_U32(ctx.r7.u32 + 12, ctx.r9.u32);
4693: 	// bne 0x825a41bc
4694: 	if (!ctx.cr0.eq) goto loc_825A41BC;
4695: 	// lwz r11,80(r30)
4696: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 80);
4697: 	// lis r9,-32112
4698: 	ctx.r9.s64 = -2104492032;
4699: 	// li r10,1
4700: 	ctx.r10.s64 = 1;
4701: 	// vspltisw128 v63,0
4702: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u32, simde_mm_set1_epi32(int(0x0)));
4703: 	// lis r7,-32224
4704: 	ctx.r7.s64 = -2111832064;
4705: 	// lis r8,-32109
4706: 	ctx.r8.s64 = -2104295424;
4707: 	// addi r5,r1,144
4708: 	ctx.r5.s64 = ctx.r1.s64 + 144;
4709: 	// stw r11,76(r31)
4710: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r11.u32);
4711: 	// lfs f0,10744(r9)
4712: 	ctx.fpscr.disableFlushMode();
4713: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 10744);
4714: 	ctx.f0.f64 = double(temp.f32);
4715: 	// stb r10,71(r31)
4716: 	REX_STORE_U8(ctx.r31.u32 + 71, ctx.r10.u8);
4717: 	// vupkd3d128 v59,v63,4
4718: 	temp.f32 = 3.0f;
4719: 	temp.s32 += ctx.v63.s16[1];
4720: 	vTemp.f32[3] = temp.f32;
4721: 	temp.f32 = 3.0f;
4722: 	temp.s32 += ctx.v63.s16[0];
4723: 	vTemp.f32[2] = temp.f32;
4724: 	vTemp.f32[1] = 0.0f;
4725: 	vTemp.f32[0] = 1.0f;
4726: 	ctx.v59 = vTemp;
4727: 	// stw r28,208(r31)
4728: 	REX_STORE_U32(ctx.r31.u32 + 208, ctx.r28.u32);
4729: 	// addi r11,r7,-28672
4730: 	ctx.r11.s64 = ctx.r7.s64 + -28672;
4731: 	// lwz r9,8(r30)
4732: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
4733: 	// addi r4,r1,160
4734: 	ctx.r4.s64 = ctx.r1.s64 + 160;
4735: 	// lwz r10,408(r31)
4736: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 408);
4737: 	// ori r10,r10,4
4738: 	ctx.r10.u64 = ctx.r10.u64 | 4;
4739: 	// vpermwi128 v62,v59,186
4740: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x45));
4741: 	// lfs f13,28(r9)
4742: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 28);
4743: 	ctx.f13.f64 = double(temp.f32);
4744: 	// vpermwi128 v63,v59,234
4745: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x15));
4746: 	// lfs f12,24(r9)
4747: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 24);
4748: 	ctx.f12.f64 = double(temp.f32);
4749: 	// vpermwi128 v61,v59,174
4750: 	simde_mm_store_si128((simde__m128i*)ctx.v61.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x51));
4751: 	// fadds f13,f13,f12
4752: 	ctx.f13.f64 = double(float(ctx.f13.f64 + ctx.f12.f64));
4753: 	// vpermwi128 v58,v59,234
4754: 	simde_mm_store_si128((simde__m128i*)ctx.v58.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x15));
4755: 	// fadds f0,f13,f0
4756: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
4757: 	// vspltw128 v57,v62,0
4758: 	simde_mm_store_si128((simde__m128i*)ctx.v57.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v62.u32), 0xFF));
4759: 	// lvx128 v0,r0,r11
4760: 	ea = (ctx.r11.u32) & ~0xF;
4761: 	simde_mm_store_si128((simde__m128i*)ctx.v0.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
4762: 	// vpermwi128 v60,v59,171
4763: 	simde_mm_store_si128((simde__m128i*)ctx.v60.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x54));
4764: 	// stw r10,408(r31)
4765: 	REX_STORE_U32(ctx.r31.u32 + 408, ctx.r10.u32);
4766: 	// vspltw128 v56,v63,0
4767: 	simde_mm_store_si128((simde__m128i*)ctx.v56.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v63.u32), 0xFF));
4768: 	// stfs f0,412(r31)
4769: 	temp.f32 = float(ctx.f0.f64);
4770: 	REX_STORE_U32(ctx.r31.u32 + 412, temp.u32);
4771: 	// vspltw128 v55,v61,0
4772: 	simde_mm_store_si128((simde__m128i*)ctx.v55.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v61.u32), 0xFF));
4773: 	// lwz r11,6988(r8)
4774: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r8.u32 + 6988);
4775: 	// vmulfp128 v1,v57,v58
4776: 	ctx.fpscr.enableFlushModeUnconditional();
4777: 	simde_mm_store_ps(ctx.v1.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v57.f32), simde_mm_load_ps(ctx.v58.f32)));
4778: 	// vpermwi128 v13,v59,186
4779: 	simde_mm_store_si128((simde__m128i*)ctx.v13.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x45));
4780: 	// vspltw128 v57,v60,0
4781: 	simde_mm_store_si128((simde__m128i*)ctx.v57.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v60.u32), 0xFF));
4782: 	// stw r11,368(r31)
4783: 	REX_STORE_U32(ctx.r31.u32 + 368, ctx.r11.u32);
4784: 	// vmulfp128 v10,v56,v58
4785: 	simde_mm_store_ps(ctx.v10.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v56.f32), simde_mm_load_ps(ctx.v58.f32)));
4786: 	// vspltw128 v2,v62,1
4787: 	simde_mm_store_si128((simde__m128i*)ctx.v2.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v62.u32), 0xAA));
4788: 	// vmulfp128 v30,v55,v58
4789: 	simde_mm_store_ps(ctx.v30.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v55.f32), simde_mm_load_ps(ctx.v58.f32)));
4790: 	// vspltw128 v11,v63,1
4791: 	simde_mm_store_si128((simde__m128i*)ctx.v11.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v63.u32), 0xAA));
4792: 	// vmulfp128 v28,v57,v58
4793: 	simde_mm_store_ps(ctx.v28.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v57.f32), simde_mm_load_ps(ctx.v58.f32)));
4794: 	// vspltw128 v31,v61,1
4795: 	simde_mm_store_si128((simde__m128i*)ctx.v31.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v61.u32), 0xAA));
4796: 	// vspltw128 v29,v60,1
4797: 	simde_mm_store_si128((simde__m128i*)ctx.v29.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v60.u32), 0xAA));
4798: 	// addi r6,r1,112
4799: 	ctx.r6.s64 = ctx.r1.s64 + 112;
4800: 	// vmaddfp v2,v2,v13,v1
4801: 	simde_mm_store_ps(ctx.v2.f32, simde_mm_add_ps(simde_mm_mul_ps(simde_mm_load_ps(ctx.v2.f32), simde_mm_load_ps(ctx.v13.f32)), simde_mm_load_ps(ctx.v1.f32)));
4802: 	// vpermwi128 v12,v59,174
4803: 	simde_mm_store_si128((simde__m128i*)ctx.v12.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v59.u32), 0x51));
4804: 	// vspltw128 v4,v63,2
4805: 	simde_mm_store_si128((simde__m128i*)ctx.v4.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v63.u32), 0x55));
4806: 	// addi r7,r1,128
4807: 	ctx.r7.s64 = ctx.r1.s64 + 128;
4808: 	// vspltw128 v5,v62,2
4809: 	simde_mm_store_si128((simde__m128i*)ctx.v5.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v62.u32), 0x55));
4810: 	// lwz r11,408(r31)
4811: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 408);
4812: 	// vspltw128 v6,v61,2
4813: 	simde_mm_store_si128((simde__m128i*)ctx.v6.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v61.u32), 0x55));
4814: 	// ori r11,r11,448
4815: 	ctx.r11.u64 = ctx.r11.u64 | 448;
4816: 	// vmaddfp v3,v11,v13,v10
4817: 	simde_mm_store_ps(ctx.v3.f32, simde_mm_add_ps(simde_mm_mul_ps(simde_mm_load_ps(ctx.v11.f32), simde_mm_load_ps(ctx.v13.f32)), simde_mm_load_ps(ctx.v10.f32)));
4818: 	// vspltw128 v7,v60,2
4819: 	simde_mm_store_si128((simde__m128i*)ctx.v7.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v60.u32), 0x55));
4820: 	// vmaddfp v1,v31,v13,v30
4821: 	simde_mm_store_ps(ctx.v1.f32, simde_mm_add_ps(simde_mm_mul_ps(simde_mm_load_ps(ctx.v31.f32), simde_mm_load_ps(ctx.v13.f32)), simde_mm_load_ps(ctx.v30.f32)));
4822: 	// vspltw128 v8,v63,3
4823: 	simde_mm_store_si128((simde__m128i*)ctx.v8.u32, simde_mm_shuffle_epi32(simde_mm_load_si128((simde__m128i*)ctx.v63.u32), 0x0));
4824: 	// vmaddfp v31,v29,v13,v28
4825: 	simde_mm_store_ps(ctx.v31.f32, simde_mm_add_ps(simde_mm_mul_ps(simde_mm_load_ps(ctx.v29.f32), simde_mm_load_ps(ctx.v13.f32)), simde_mm_load_ps(ctx.v28.f32)));

=== SUMMARY ===
Definition matches: 1; printed: 1; cap: 1
Caller matches: 2; printed: 2; cap: 80
Direct matches: 616; printed: 180; cap: 180
WARNING: Direct output capped; later matches were counted but their contexts were not printed.
Alias matches: 10; printed: 10; cap: 120
Possibly incomplete/unclosed detected functions: 0
Negative results do not rule out consumers. Verify pointer provenance, call arguments and any scaling before drawing conclusions.

`````
<!-- END TRANSCRIPT boot-accumulator-readers-20261128-214150-596.txt -->

## boot-buffer-consumer-20261128-214408-047.txt

- Original project path: `harmonyrecomp/research/boot-buffer-consumer-20261128-214408-047.txt`
- SHA-256 of project-exported bytes: `281b7e84346779ce2d325db7afd0448e9c2105423720ea13e68576bf9dd78ba1`
- Export size: 177490 bytes

<!-- BEGIN TRANSCRIPT boot-buffer-consumer-20261128-214408-047.txt -->
`````text
READ-ONLY BOOT EFFECT BUFFER CONSUMER TRACE
Only this new timestamped report is written. No game files, saves, packages, archives or settings are modified.
Paths can reveal the Windows username. Generated code is static evidence, not runtime measurements.
In sub_8245ABE8, dispatcher argument r9 is stack+80 and the same buffer is passed as r4 to sub_8245AD10.
If the selector-1 path executes, its candidate buffer field is +124 (caller stack+204). Object and movement semantics remain unverified.
Full bounded definitions plus direct caller contexts are included; contexts can cross function boundaries.
Direct calls can miss indirect calls; no pointer liveness, dataflow or runtime behavior is automatically proved.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Numbered files: 66

=== DIRECT CALL to sub_8245D9A0 in sub_823E4348 harmonyrecomp_recomp.17.cpp:15536 (lines 15491-15581) ===
15491: 	// b 0x82756704
15492: 	__restgprlr_27(ctx, base);
15493: 	return;
15494: }
15495: 
15496: DEFINE_REX_FUNC(sub_823E4348) {
15497: 	REX_FUNC_PROLOGUE();
15498: 	PPCRegister temp{};
15499: 	uint32_t ea{};
15500: 	// mflr r12
15501: 	ctx.r12.u64 = ctx.lr;
15502: 	// stw r12,-8(r1)
15503: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15504: 	// std r31,-16(r1)
15505: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
15506: 	// stwu r1,-432(r1)
15507: 	ea = -432 + ctx.r1.u32;
15508: 	REX_STORE_U32(ea, ctx.r1.u32);
15509: 	ctx.r1.u32 = ea;
15510: 	// mr r31,r3
15511: 	ctx.r31.u64 = ctx.r3.u64;
15512: 	// bl 0x82223348
15513: 	ctx.lr = 0x823E4360;
15514: 	sub_82223348(ctx, base);
15515: 	// lbz r11,4039(r3)
15516: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15517: 	// cmplwi r11,0
15518: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15519: 	// beq 0x823e4374
15520: 	if (ctx.cr0.eq) goto loc_823E4374;
15521: 	// li r3,0
15522: 	ctx.r3.s64 = 0;
15523: 	// b 0x823e437c
15524: 	goto loc_823E437C;
15525: loc_823E4374:
15526: 	// bl 0x82223348
15527: 	ctx.lr = 0x823E4378;
15528: 	sub_82223348(ctx, base);
15529: 	// lbz r3,4033(r3)
15530: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
15531: loc_823E437C:
15532: 	// addi r4,r1,96
15533: 	ctx.r4.s64 = ctx.r1.s64 + 96;
15534: 	// bl 0x8245d9a0
15535: 	ctx.lr = 0x823E4384;
15536: 	sub_8245D9A0(ctx, base);
15537: 	// lfs f0,112(r1)
15538: 	ctx.fpscr.disableFlushMode();
15539: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 112);
15540: 	ctx.f0.f64 = double(temp.f32);
15541: 	// lfs f13,116(r1)
15542: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 116);
15543: 	ctx.f13.f64 = double(temp.f32);
15544: 	// fctiwz f0,f0
15545: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
15546: 	// fctiwz f13,f13
15547: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
15548: 	// stfd f0,88(r1)
15549: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.f0.u64);
15550: 	// stfd f13,80(r1)
15551: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f13.u64);
15552: 	// lwz r11,92(r1)
15553: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
15554: 	// lwz r3,84(r1)
15555: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
15556: 	// cmplwi cr6,r31,1
15557: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 1, ctx.xer);
15558: 	// blt cr6,0x823e43b8
15559: 	if (ctx.cr6.lt) goto loc_823E43B8;
15560: 	// beq cr6,0x823e43bc
15561: 	if (ctx.cr6.eq) goto loc_823E43BC;
15562: 	// cmpw cr6,r11,r3
15563: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r3.s32, ctx.xer);
15564: 	// ble cr6,0x823e43bc
15565: 	if (!ctx.cr6.gt) goto loc_823E43BC;
15566: loc_823E43B8:
15567: 	// mr r3,r11
15568: 	ctx.r3.u64 = ctx.r11.u64;
15569: loc_823E43BC:
15570: 	// addi r1,r1,432
15571: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15572: 	// lwz r12,-8(r1)
15573: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15574: 	// mtlr r12
15575: 	ctx.lr = ctx.r12.u64;
15576: 	// ld r31,-16(r1)
15577: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
15578: 	// blr 
15579: 	return;
15580: }
15581: 

=== DIRECT CALL to sub_8245D9A0 in sub_823E43D0 harmonyrecomp_recomp.17.cpp:15618 (lines 15573-15663) ===
15573: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15574: 	// mtlr r12
15575: 	ctx.lr = ctx.r12.u64;
15576: 	// ld r31,-16(r1)
15577: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
15578: 	// blr 
15579: 	return;
15580: }
15581: 
15582: DEFINE_REX_FUNC(sub_823E43D0) {
15583: 	REX_FUNC_PROLOGUE();
15584: 	PPCRegister temp{};
15585: 	uint32_t ea{};
15586: 	// mflr r12
15587: 	ctx.r12.u64 = ctx.lr;
15588: 	// stw r12,-8(r1)
15589: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15590: 	// stwu r1,-432(r1)
15591: 	ea = -432 + ctx.r1.u32;
15592: 	REX_STORE_U32(ea, ctx.r1.u32);
15593: 	ctx.r1.u32 = ea;
15594: 	// bl 0x82223348
15595: 	ctx.lr = 0x823E43E0;
15596: 	sub_82223348(ctx, base);
15597: 	// lbz r11,4039(r3)
15598: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15599: 	// cmplwi r11,0
15600: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15601: 	// beq 0x823e43f4
15602: 	if (ctx.cr0.eq) goto loc_823E43F4;
15603: 	// li r3,0
15604: 	ctx.r3.s64 = 0;
15605: 	// b 0x823e43fc
15606: 	goto loc_823E43FC;
15607: loc_823E43F4:
15608: 	// bl 0x82223348
15609: 	ctx.lr = 0x823E43F8;
15610: 	sub_82223348(ctx, base);
15611: 	// lbz r3,4033(r3)
15612: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
15613: loc_823E43FC:
15614: 	// addi r4,r1,96
15615: 	ctx.r4.s64 = ctx.r1.s64 + 96;
15616: 	// bl 0x8245d9a0
15617: 	ctx.lr = 0x823E4404;
15618: 	sub_8245D9A0(ctx, base);
15619: 	// lfs f0,120(r1)
15620: 	ctx.fpscr.disableFlushMode();
15621: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 120);
15622: 	ctx.f0.f64 = double(temp.f32);
15623: 	// fctiwz f0,f0
15624: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
15625: 	// stfd f0,80(r1)
15626: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
15627: 	// lwz r3,84(r1)
15628: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
15629: 	// addi r1,r1,432
15630: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15631: 	// lwz r12,-8(r1)
15632: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15633: 	// mtlr r12
15634: 	ctx.lr = ctx.r12.u64;
15635: 	// blr 
15636: 	return;
15637: }
15638: 
15639: DEFINE_REX_FUNC(sub_823E4428) {
15640: 	REX_FUNC_PROLOGUE();
15641: 	PPCRegister temp{};
15642: 	uint32_t ea{};
15643: 	// mflr r12
15644: 	ctx.r12.u64 = ctx.lr;
15645: 	// stw r12,-8(r1)
15646: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15647: 	// stwu r1,-432(r1)
15648: 	ea = -432 + ctx.r1.u32;
15649: 	REX_STORE_U32(ea, ctx.r1.u32);
15650: 	ctx.r1.u32 = ea;
15651: 	// bl 0x82223348
15652: 	ctx.lr = 0x823E4438;
15653: 	sub_82223348(ctx, base);
15654: 	// lbz r11,4039(r3)
15655: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15656: 	// cmplwi r11,0
15657: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15658: 	// beq 0x823e444c
15659: 	if (ctx.cr0.eq) goto loc_823E444C;
15660: 	// li r3,0
15661: 	ctx.r3.s64 = 0;
15662: 	// b 0x823e4454
15663: 	goto loc_823E4454;

=== DIRECT CALL to sub_8245D9A0 in sub_823E4428 harmonyrecomp_recomp.17.cpp:15675 (lines 15630-15720) ===
15630: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15631: 	// lwz r12,-8(r1)
15632: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15633: 	// mtlr r12
15634: 	ctx.lr = ctx.r12.u64;
15635: 	// blr 
15636: 	return;
15637: }
15638: 
15639: DEFINE_REX_FUNC(sub_823E4428) {
15640: 	REX_FUNC_PROLOGUE();
15641: 	PPCRegister temp{};
15642: 	uint32_t ea{};
15643: 	// mflr r12
15644: 	ctx.r12.u64 = ctx.lr;
15645: 	// stw r12,-8(r1)
15646: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15647: 	// stwu r1,-432(r1)
15648: 	ea = -432 + ctx.r1.u32;
15649: 	REX_STORE_U32(ea, ctx.r1.u32);
15650: 	ctx.r1.u32 = ea;
15651: 	// bl 0x82223348
15652: 	ctx.lr = 0x823E4438;
15653: 	sub_82223348(ctx, base);
15654: 	// lbz r11,4039(r3)
15655: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15656: 	// cmplwi r11,0
15657: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15658: 	// beq 0x823e444c
15659: 	if (ctx.cr0.eq) goto loc_823E444C;
15660: 	// li r3,0
15661: 	ctx.r3.s64 = 0;
15662: 	// b 0x823e4454
15663: 	goto loc_823E4454;
15664: loc_823E444C:
15665: 	// bl 0x82223348
15666: 	ctx.lr = 0x823E4450;
15667: 	sub_82223348(ctx, base);
15668: 	// lbz r3,4033(r3)
15669: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
15670: loc_823E4454:
15671: 	// addi r4,r1,96
15672: 	ctx.r4.s64 = ctx.r1.s64 + 96;
15673: 	// bl 0x8245d9a0
15674: 	ctx.lr = 0x823E445C;
15675: 	sub_8245D9A0(ctx, base);
15676: 	// lfs f0,124(r1)
15677: 	ctx.fpscr.disableFlushMode();
15678: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 124);
15679: 	ctx.f0.f64 = double(temp.f32);
15680: 	// fctiwz f0,f0
15681: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
15682: 	// stfd f0,80(r1)
15683: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
15684: 	// lwz r3,84(r1)
15685: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
15686: 	// addi r1,r1,432
15687: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15688: 	// lwz r12,-8(r1)
15689: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15690: 	// mtlr r12
15691: 	ctx.lr = ctx.r12.u64;
15692: 	// blr 
15693: 	return;
15694: }
15695: 
15696: DEFINE_REX_FUNC(sub_823E4480) {
15697: 	REX_FUNC_PROLOGUE();
15698: 	PPCRegister temp{};
15699: 	uint32_t ea{};
15700: 	// mflr r12
15701: 	ctx.r12.u64 = ctx.lr;
15702: 	// stw r12,-8(r1)
15703: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15704: 	// stwu r1,-432(r1)
15705: 	ea = -432 + ctx.r1.u32;
15706: 	REX_STORE_U32(ea, ctx.r1.u32);
15707: 	ctx.r1.u32 = ea;
15708: 	// bl 0x82223348
15709: 	ctx.lr = 0x823E4490;
15710: 	sub_82223348(ctx, base);
15711: 	// lbz r11,4039(r3)
15712: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15713: 	// cmplwi r11,0
15714: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15715: 	// beq 0x823e44a4
15716: 	if (ctx.cr0.eq) goto loc_823E44A4;
15717: 	// li r3,0
15718: 	ctx.r3.s64 = 0;
15719: 	// b 0x823e44ac
15720: 	goto loc_823E44AC;

=== DIRECT CALL to sub_8245D9A0 in sub_823E4480 harmonyrecomp_recomp.17.cpp:15732 (lines 15687-15777) ===
15687: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15688: 	// lwz r12,-8(r1)
15689: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15690: 	// mtlr r12
15691: 	ctx.lr = ctx.r12.u64;
15692: 	// blr 
15693: 	return;
15694: }
15695: 
15696: DEFINE_REX_FUNC(sub_823E4480) {
15697: 	REX_FUNC_PROLOGUE();
15698: 	PPCRegister temp{};
15699: 	uint32_t ea{};
15700: 	// mflr r12
15701: 	ctx.r12.u64 = ctx.lr;
15702: 	// stw r12,-8(r1)
15703: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15704: 	// stwu r1,-432(r1)
15705: 	ea = -432 + ctx.r1.u32;
15706: 	REX_STORE_U32(ea, ctx.r1.u32);
15707: 	ctx.r1.u32 = ea;
15708: 	// bl 0x82223348
15709: 	ctx.lr = 0x823E4490;
15710: 	sub_82223348(ctx, base);
15711: 	// lbz r11,4039(r3)
15712: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15713: 	// cmplwi r11,0
15714: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15715: 	// beq 0x823e44a4
15716: 	if (ctx.cr0.eq) goto loc_823E44A4;
15717: 	// li r3,0
15718: 	ctx.r3.s64 = 0;
15719: 	// b 0x823e44ac
15720: 	goto loc_823E44AC;
15721: loc_823E44A4:
15722: 	// bl 0x82223348
15723: 	ctx.lr = 0x823E44A8;
15724: 	sub_82223348(ctx, base);
15725: 	// lbz r3,4033(r3)
15726: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
15727: loc_823E44AC:
15728: 	// addi r4,r1,96
15729: 	ctx.r4.s64 = ctx.r1.s64 + 96;
15730: 	// bl 0x8245d9a0
15731: 	ctx.lr = 0x823E44B4;
15732: 	sub_8245D9A0(ctx, base);
15733: 	// lfs f0,132(r1)
15734: 	ctx.fpscr.disableFlushMode();
15735: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 132);
15736: 	ctx.f0.f64 = double(temp.f32);
15737: 	// fctiwz f0,f0
15738: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
15739: 	// stfd f0,80(r1)
15740: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
15741: 	// lwz r3,84(r1)
15742: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
15743: 	// addi r1,r1,432
15744: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15745: 	// lwz r12,-8(r1)
15746: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15747: 	// mtlr r12
15748: 	ctx.lr = ctx.r12.u64;
15749: 	// blr 
15750: 	return;
15751: }
15752: 
15753: DEFINE_REX_FUNC(sub_823E44D8) {
15754: 	REX_FUNC_PROLOGUE();
15755: 	PPCRegister temp{};
15756: 	uint32_t ea{};
15757: 	// mflr r12
15758: 	ctx.r12.u64 = ctx.lr;
15759: 	// stw r12,-8(r1)
15760: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15761: 	// stwu r1,-432(r1)
15762: 	ea = -432 + ctx.r1.u32;
15763: 	REX_STORE_U32(ea, ctx.r1.u32);
15764: 	ctx.r1.u32 = ea;
15765: 	// bl 0x82223348
15766: 	ctx.lr = 0x823E44E8;
15767: 	sub_82223348(ctx, base);
15768: 	// lbz r11,4039(r3)
15769: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15770: 	// cmplwi r11,0
15771: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15772: 	// beq 0x823e44fc
15773: 	if (ctx.cr0.eq) goto loc_823E44FC;
15774: 	// li r3,0
15775: 	ctx.r3.s64 = 0;
15776: 	// b 0x823e4504
15777: 	goto loc_823E4504;

=== DIRECT CALL to sub_8245D9A0 in sub_823E44D8 harmonyrecomp_recomp.17.cpp:15789 (lines 15744-15834) ===
15744: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15745: 	// lwz r12,-8(r1)
15746: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15747: 	// mtlr r12
15748: 	ctx.lr = ctx.r12.u64;
15749: 	// blr 
15750: 	return;
15751: }
15752: 
15753: DEFINE_REX_FUNC(sub_823E44D8) {
15754: 	REX_FUNC_PROLOGUE();
15755: 	PPCRegister temp{};
15756: 	uint32_t ea{};
15757: 	// mflr r12
15758: 	ctx.r12.u64 = ctx.lr;
15759: 	// stw r12,-8(r1)
15760: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15761: 	// stwu r1,-432(r1)
15762: 	ea = -432 + ctx.r1.u32;
15763: 	REX_STORE_U32(ea, ctx.r1.u32);
15764: 	ctx.r1.u32 = ea;
15765: 	// bl 0x82223348
15766: 	ctx.lr = 0x823E44E8;
15767: 	sub_82223348(ctx, base);
15768: 	// lbz r11,4039(r3)
15769: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15770: 	// cmplwi r11,0
15771: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15772: 	// beq 0x823e44fc
15773: 	if (ctx.cr0.eq) goto loc_823E44FC;
15774: 	// li r3,0
15775: 	ctx.r3.s64 = 0;
15776: 	// b 0x823e4504
15777: 	goto loc_823E4504;
15778: loc_823E44FC:
15779: 	// bl 0x82223348
15780: 	ctx.lr = 0x823E4500;
15781: 	sub_82223348(ctx, base);
15782: 	// lbz r3,4033(r3)
15783: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
15784: loc_823E4504:
15785: 	// addi r4,r1,96
15786: 	ctx.r4.s64 = ctx.r1.s64 + 96;
15787: 	// bl 0x8245d9a0
15788: 	ctx.lr = 0x823E450C;
15789: 	sub_8245D9A0(ctx, base);
15790: 	// lfs f0,128(r1)
15791: 	ctx.fpscr.disableFlushMode();
15792: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
15793: 	ctx.f0.f64 = double(temp.f32);
15794: 	// fctiwz f0,f0
15795: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
15796: 	// stfd f0,80(r1)
15797: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
15798: 	// lwz r3,84(r1)
15799: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
15800: 	// addi r1,r1,432
15801: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15802: 	// lwz r12,-8(r1)
15803: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15804: 	// mtlr r12
15805: 	ctx.lr = ctx.r12.u64;
15806: 	// blr 
15807: 	return;
15808: }
15809: 
15810: DEFINE_REX_FUNC(sub_823E4530) {
15811: 	REX_FUNC_PROLOGUE();
15812: 	PPCRegister temp{};
15813: 	uint32_t ea{};
15814: 	// mflr r12
15815: 	ctx.r12.u64 = ctx.lr;
15816: 	// stw r12,-8(r1)
15817: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15818: 	// stwu r1,-432(r1)
15819: 	ea = -432 + ctx.r1.u32;
15820: 	REX_STORE_U32(ea, ctx.r1.u32);
15821: 	ctx.r1.u32 = ea;
15822: 	// bl 0x82223348
15823: 	ctx.lr = 0x823E4540;
15824: 	sub_82223348(ctx, base);
15825: 	// lbz r11,4039(r3)
15826: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15827: 	// cmplwi r11,0
15828: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15829: 	// beq 0x823e4554
15830: 	if (ctx.cr0.eq) goto loc_823E4554;
15831: 	// li r3,0
15832: 	ctx.r3.s64 = 0;
15833: 	// b 0x823e455c
15834: 	goto loc_823E455C;

=== DIRECT CALL to sub_8245D9A0 in sub_823E4530 harmonyrecomp_recomp.17.cpp:15846 (lines 15801-15891) ===
15801: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15802: 	// lwz r12,-8(r1)
15803: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15804: 	// mtlr r12
15805: 	ctx.lr = ctx.r12.u64;
15806: 	// blr 
15807: 	return;
15808: }
15809: 
15810: DEFINE_REX_FUNC(sub_823E4530) {
15811: 	REX_FUNC_PROLOGUE();
15812: 	PPCRegister temp{};
15813: 	uint32_t ea{};
15814: 	// mflr r12
15815: 	ctx.r12.u64 = ctx.lr;
15816: 	// stw r12,-8(r1)
15817: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15818: 	// stwu r1,-432(r1)
15819: 	ea = -432 + ctx.r1.u32;
15820: 	REX_STORE_U32(ea, ctx.r1.u32);
15821: 	ctx.r1.u32 = ea;
15822: 	// bl 0x82223348
15823: 	ctx.lr = 0x823E4540;
15824: 	sub_82223348(ctx, base);
15825: 	// lbz r11,4039(r3)
15826: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15827: 	// cmplwi r11,0
15828: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15829: 	// beq 0x823e4554
15830: 	if (ctx.cr0.eq) goto loc_823E4554;
15831: 	// li r3,0
15832: 	ctx.r3.s64 = 0;
15833: 	// b 0x823e455c
15834: 	goto loc_823E455C;
15835: loc_823E4554:
15836: 	// bl 0x82223348
15837: 	ctx.lr = 0x823E4558;
15838: 	sub_82223348(ctx, base);
15839: 	// lbz r3,4033(r3)
15840: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
15841: loc_823E455C:
15842: 	// addi r4,r1,96
15843: 	ctx.r4.s64 = ctx.r1.s64 + 96;
15844: 	// bl 0x8245d9a0
15845: 	ctx.lr = 0x823E4564;
15846: 	sub_8245D9A0(ctx, base);
15847: 	// lfs f0,136(r1)
15848: 	ctx.fpscr.disableFlushMode();
15849: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 136);
15850: 	ctx.f0.f64 = double(temp.f32);
15851: 	// fctiwz f0,f0
15852: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
15853: 	// stfd f0,80(r1)
15854: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
15855: 	// lwz r3,84(r1)
15856: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
15857: 	// addi r1,r1,432
15858: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15859: 	// lwz r12,-8(r1)
15860: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15861: 	// mtlr r12
15862: 	ctx.lr = ctx.r12.u64;
15863: 	// blr 
15864: 	return;
15865: }
15866: 
15867: DEFINE_REX_FUNC(sub_823E4588) {
15868: 	REX_FUNC_PROLOGUE();
15869: 	PPCRegister temp{};
15870: 	uint32_t ea{};
15871: 	// mflr r12
15872: 	ctx.r12.u64 = ctx.lr;
15873: 	// stw r12,-8(r1)
15874: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15875: 	// stwu r1,-432(r1)
15876: 	ea = -432 + ctx.r1.u32;
15877: 	REX_STORE_U32(ea, ctx.r1.u32);
15878: 	ctx.r1.u32 = ea;
15879: 	// bl 0x82223348
15880: 	ctx.lr = 0x823E4598;
15881: 	sub_82223348(ctx, base);
15882: 	// lbz r11,4039(r3)
15883: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15884: 	// cmplwi r11,0
15885: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15886: 	// beq 0x823e45ac
15887: 	if (ctx.cr0.eq) goto loc_823E45AC;
15888: 	// li r3,0
15889: 	ctx.r3.s64 = 0;
15890: 	// b 0x823e45b4
15891: 	goto loc_823E45B4;

=== DIRECT CALL to sub_8245D9A0 in sub_823E4588 harmonyrecomp_recomp.17.cpp:15903 (lines 15858-15948) ===
15858: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15859: 	// lwz r12,-8(r1)
15860: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15861: 	// mtlr r12
15862: 	ctx.lr = ctx.r12.u64;
15863: 	// blr 
15864: 	return;
15865: }
15866: 
15867: DEFINE_REX_FUNC(sub_823E4588) {
15868: 	REX_FUNC_PROLOGUE();
15869: 	PPCRegister temp{};
15870: 	uint32_t ea{};
15871: 	// mflr r12
15872: 	ctx.r12.u64 = ctx.lr;
15873: 	// stw r12,-8(r1)
15874: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15875: 	// stwu r1,-432(r1)
15876: 	ea = -432 + ctx.r1.u32;
15877: 	REX_STORE_U32(ea, ctx.r1.u32);
15878: 	ctx.r1.u32 = ea;
15879: 	// bl 0x82223348
15880: 	ctx.lr = 0x823E4598;
15881: 	sub_82223348(ctx, base);
15882: 	// lbz r11,4039(r3)
15883: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15884: 	// cmplwi r11,0
15885: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15886: 	// beq 0x823e45ac
15887: 	if (ctx.cr0.eq) goto loc_823E45AC;
15888: 	// li r3,0
15889: 	ctx.r3.s64 = 0;
15890: 	// b 0x823e45b4
15891: 	goto loc_823E45B4;
15892: loc_823E45AC:
15893: 	// bl 0x82223348
15894: 	ctx.lr = 0x823E45B0;
15895: 	sub_82223348(ctx, base);
15896: 	// lbz r3,4033(r3)
15897: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
15898: loc_823E45B4:
15899: 	// addi r4,r1,96
15900: 	ctx.r4.s64 = ctx.r1.s64 + 96;
15901: 	// bl 0x8245d9a0
15902: 	ctx.lr = 0x823E45BC;
15903: 	sub_8245D9A0(ctx, base);
15904: 	// lfs f0,140(r1)
15905: 	ctx.fpscr.disableFlushMode();
15906: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 140);
15907: 	ctx.f0.f64 = double(temp.f32);
15908: 	// fctiwz f0,f0
15909: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
15910: 	// stfd f0,80(r1)
15911: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
15912: 	// lwz r3,84(r1)
15913: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
15914: 	// addi r1,r1,432
15915: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15916: 	// lwz r12,-8(r1)
15917: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15918: 	// mtlr r12
15919: 	ctx.lr = ctx.r12.u64;
15920: 	// blr 
15921: 	return;
15922: }
15923: 
15924: DEFINE_REX_FUNC(sub_823E45E0) {
15925: 	REX_FUNC_PROLOGUE();
15926: 	PPCRegister temp{};
15927: 	uint32_t ea{};
15928: 	// mflr r12
15929: 	ctx.r12.u64 = ctx.lr;
15930: 	// stw r12,-8(r1)
15931: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15932: 	// stwu r1,-432(r1)
15933: 	ea = -432 + ctx.r1.u32;
15934: 	REX_STORE_U32(ea, ctx.r1.u32);
15935: 	ctx.r1.u32 = ea;
15936: 	// bl 0x82223348
15937: 	ctx.lr = 0x823E45F0;
15938: 	sub_82223348(ctx, base);
15939: 	// lbz r11,4039(r3)
15940: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15941: 	// cmplwi r11,0
15942: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15943: 	// beq 0x823e4604
15944: 	if (ctx.cr0.eq) goto loc_823E4604;
15945: 	// li r3,0
15946: 	ctx.r3.s64 = 0;
15947: 	// b 0x823e460c
15948: 	goto loc_823E460C;

=== DIRECT CALL to sub_8245D9A0 in sub_823E45E0 harmonyrecomp_recomp.17.cpp:15960 (lines 15915-16005) ===
15915: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15916: 	// lwz r12,-8(r1)
15917: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15918: 	// mtlr r12
15919: 	ctx.lr = ctx.r12.u64;
15920: 	// blr 
15921: 	return;
15922: }
15923: 
15924: DEFINE_REX_FUNC(sub_823E45E0) {
15925: 	REX_FUNC_PROLOGUE();
15926: 	PPCRegister temp{};
15927: 	uint32_t ea{};
15928: 	// mflr r12
15929: 	ctx.r12.u64 = ctx.lr;
15930: 	// stw r12,-8(r1)
15931: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15932: 	// stwu r1,-432(r1)
15933: 	ea = -432 + ctx.r1.u32;
15934: 	REX_STORE_U32(ea, ctx.r1.u32);
15935: 	ctx.r1.u32 = ea;
15936: 	// bl 0x82223348
15937: 	ctx.lr = 0x823E45F0;
15938: 	sub_82223348(ctx, base);
15939: 	// lbz r11,4039(r3)
15940: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15941: 	// cmplwi r11,0
15942: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15943: 	// beq 0x823e4604
15944: 	if (ctx.cr0.eq) goto loc_823E4604;
15945: 	// li r3,0
15946: 	ctx.r3.s64 = 0;
15947: 	// b 0x823e460c
15948: 	goto loc_823E460C;
15949: loc_823E4604:
15950: 	// bl 0x82223348
15951: 	ctx.lr = 0x823E4608;
15952: 	sub_82223348(ctx, base);
15953: 	// lbz r3,4033(r3)
15954: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
15955: loc_823E460C:
15956: 	// addi r4,r1,96
15957: 	ctx.r4.s64 = ctx.r1.s64 + 96;
15958: 	// bl 0x8245d9a0
15959: 	ctx.lr = 0x823E4614;
15960: 	sub_8245D9A0(ctx, base);
15961: 	// lfs f0,148(r1)
15962: 	ctx.fpscr.disableFlushMode();
15963: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 148);
15964: 	ctx.f0.f64 = double(temp.f32);
15965: 	// fctiwz f0,f0
15966: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
15967: 	// stfd f0,80(r1)
15968: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
15969: 	// lwz r3,84(r1)
15970: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
15971: 	// addi r1,r1,432
15972: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15973: 	// lwz r12,-8(r1)
15974: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15975: 	// mtlr r12
15976: 	ctx.lr = ctx.r12.u64;
15977: 	// blr 
15978: 	return;
15979: }
15980: 
15981: DEFINE_REX_FUNC(sub_823E4638) {
15982: 	REX_FUNC_PROLOGUE();
15983: 	PPCRegister temp{};
15984: 	uint32_t ea{};
15985: 	// mflr r12
15986: 	ctx.r12.u64 = ctx.lr;
15987: 	// stw r12,-8(r1)
15988: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15989: 	// stwu r1,-432(r1)
15990: 	ea = -432 + ctx.r1.u32;
15991: 	REX_STORE_U32(ea, ctx.r1.u32);
15992: 	ctx.r1.u32 = ea;
15993: 	// bl 0x82223348
15994: 	ctx.lr = 0x823E4648;
15995: 	sub_82223348(ctx, base);
15996: 	// lbz r11,4039(r3)
15997: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15998: 	// cmplwi r11,0
15999: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16000: 	// beq 0x823e465c
16001: 	if (ctx.cr0.eq) goto loc_823E465C;
16002: 	// li r3,0
16003: 	ctx.r3.s64 = 0;
16004: 	// b 0x823e4664
16005: 	goto loc_823E4664;

=== DIRECT CALL to sub_8245D9A0 in sub_823E4638 harmonyrecomp_recomp.17.cpp:16017 (lines 15972-16062) ===
15972: 	ctx.r1.s64 = ctx.r1.s64 + 432;
15973: 	// lwz r12,-8(r1)
15974: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
15975: 	// mtlr r12
15976: 	ctx.lr = ctx.r12.u64;
15977: 	// blr 
15978: 	return;
15979: }
15980: 
15981: DEFINE_REX_FUNC(sub_823E4638) {
15982: 	REX_FUNC_PROLOGUE();
15983: 	PPCRegister temp{};
15984: 	uint32_t ea{};
15985: 	// mflr r12
15986: 	ctx.r12.u64 = ctx.lr;
15987: 	// stw r12,-8(r1)
15988: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
15989: 	// stwu r1,-432(r1)
15990: 	ea = -432 + ctx.r1.u32;
15991: 	REX_STORE_U32(ea, ctx.r1.u32);
15992: 	ctx.r1.u32 = ea;
15993: 	// bl 0x82223348
15994: 	ctx.lr = 0x823E4648;
15995: 	sub_82223348(ctx, base);
15996: 	// lbz r11,4039(r3)
15997: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
15998: 	// cmplwi r11,0
15999: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16000: 	// beq 0x823e465c
16001: 	if (ctx.cr0.eq) goto loc_823E465C;
16002: 	// li r3,0
16003: 	ctx.r3.s64 = 0;
16004: 	// b 0x823e4664
16005: 	goto loc_823E4664;
16006: loc_823E465C:
16007: 	// bl 0x82223348
16008: 	ctx.lr = 0x823E4660;
16009: 	sub_82223348(ctx, base);
16010: 	// lbz r3,4033(r3)
16011: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16012: loc_823E4664:
16013: 	// addi r4,r1,96
16014: 	ctx.r4.s64 = ctx.r1.s64 + 96;
16015: 	// bl 0x8245d9a0
16016: 	ctx.lr = 0x823E466C;
16017: 	sub_8245D9A0(ctx, base);
16018: 	// lfs f0,156(r1)
16019: 	ctx.fpscr.disableFlushMode();
16020: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 156);
16021: 	ctx.f0.f64 = double(temp.f32);
16022: 	// fctiwz f0,f0
16023: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
16024: 	// stfd f0,80(r1)
16025: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
16026: 	// lwz r3,84(r1)
16027: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
16028: 	// addi r1,r1,432
16029: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16030: 	// lwz r12,-8(r1)
16031: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16032: 	// mtlr r12
16033: 	ctx.lr = ctx.r12.u64;
16034: 	// blr 
16035: 	return;
16036: }
16037: 
16038: DEFINE_REX_FUNC(sub_823E4690) {
16039: 	REX_FUNC_PROLOGUE();
16040: 	PPCRegister temp{};
16041: 	uint32_t ea{};
16042: 	// mflr r12
16043: 	ctx.r12.u64 = ctx.lr;
16044: 	// stw r12,-8(r1)
16045: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16046: 	// stwu r1,-432(r1)
16047: 	ea = -432 + ctx.r1.u32;
16048: 	REX_STORE_U32(ea, ctx.r1.u32);
16049: 	ctx.r1.u32 = ea;
16050: 	// bl 0x82223348
16051: 	ctx.lr = 0x823E46A0;
16052: 	sub_82223348(ctx, base);
16053: 	// lbz r11,4039(r3)
16054: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16055: 	// cmplwi r11,0
16056: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16057: 	// beq 0x823e46b4
16058: 	if (ctx.cr0.eq) goto loc_823E46B4;
16059: 	// li r3,0
16060: 	ctx.r3.s64 = 0;
16061: 	// b 0x823e46bc
16062: 	goto loc_823E46BC;

=== DIRECT CALL to sub_8245D9A0 in sub_823E4690 harmonyrecomp_recomp.17.cpp:16074 (lines 16029-16119) ===
16029: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16030: 	// lwz r12,-8(r1)
16031: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16032: 	// mtlr r12
16033: 	ctx.lr = ctx.r12.u64;
16034: 	// blr 
16035: 	return;
16036: }
16037: 
16038: DEFINE_REX_FUNC(sub_823E4690) {
16039: 	REX_FUNC_PROLOGUE();
16040: 	PPCRegister temp{};
16041: 	uint32_t ea{};
16042: 	// mflr r12
16043: 	ctx.r12.u64 = ctx.lr;
16044: 	// stw r12,-8(r1)
16045: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16046: 	// stwu r1,-432(r1)
16047: 	ea = -432 + ctx.r1.u32;
16048: 	REX_STORE_U32(ea, ctx.r1.u32);
16049: 	ctx.r1.u32 = ea;
16050: 	// bl 0x82223348
16051: 	ctx.lr = 0x823E46A0;
16052: 	sub_82223348(ctx, base);
16053: 	// lbz r11,4039(r3)
16054: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16055: 	// cmplwi r11,0
16056: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16057: 	// beq 0x823e46b4
16058: 	if (ctx.cr0.eq) goto loc_823E46B4;
16059: 	// li r3,0
16060: 	ctx.r3.s64 = 0;
16061: 	// b 0x823e46bc
16062: 	goto loc_823E46BC;
16063: loc_823E46B4:
16064: 	// bl 0x82223348
16065: 	ctx.lr = 0x823E46B8;
16066: 	sub_82223348(ctx, base);
16067: 	// lbz r3,4033(r3)
16068: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16069: loc_823E46BC:
16070: 	// addi r4,r1,96
16071: 	ctx.r4.s64 = ctx.r1.s64 + 96;
16072: 	// bl 0x8245d9a0
16073: 	ctx.lr = 0x823E46C4;
16074: 	sub_8245D9A0(ctx, base);
16075: 	// lfs f0,184(r1)
16076: 	ctx.fpscr.disableFlushMode();
16077: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 184);
16078: 	ctx.f0.f64 = double(temp.f32);
16079: 	// fctiwz f0,f0
16080: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
16081: 	// stfd f0,80(r1)
16082: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
16083: 	// lwz r3,84(r1)
16084: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
16085: 	// addi r1,r1,432
16086: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16087: 	// lwz r12,-8(r1)
16088: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16089: 	// mtlr r12
16090: 	ctx.lr = ctx.r12.u64;
16091: 	// blr 
16092: 	return;
16093: }
16094: 
16095: DEFINE_REX_FUNC(sub_823E46E8) {
16096: 	REX_FUNC_PROLOGUE();
16097: 	PPCRegister temp{};
16098: 	uint32_t ea{};
16099: 	// mflr r12
16100: 	ctx.r12.u64 = ctx.lr;
16101: 	// stw r12,-8(r1)
16102: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16103: 	// stwu r1,-432(r1)
16104: 	ea = -432 + ctx.r1.u32;
16105: 	REX_STORE_U32(ea, ctx.r1.u32);
16106: 	ctx.r1.u32 = ea;
16107: 	// bl 0x82223348
16108: 	ctx.lr = 0x823E46F8;
16109: 	sub_82223348(ctx, base);
16110: 	// lbz r11,4039(r3)
16111: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16112: 	// cmplwi r11,0
16113: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16114: 	// beq 0x823e470c
16115: 	if (ctx.cr0.eq) goto loc_823E470C;
16116: 	// li r3,0
16117: 	ctx.r3.s64 = 0;
16118: 	// b 0x823e4714
16119: 	goto loc_823E4714;

=== DIRECT CALL to sub_8245D9A0 in sub_823E46E8 harmonyrecomp_recomp.17.cpp:16131 (lines 16086-16176) ===
16086: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16087: 	// lwz r12,-8(r1)
16088: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16089: 	// mtlr r12
16090: 	ctx.lr = ctx.r12.u64;
16091: 	// blr 
16092: 	return;
16093: }
16094: 
16095: DEFINE_REX_FUNC(sub_823E46E8) {
16096: 	REX_FUNC_PROLOGUE();
16097: 	PPCRegister temp{};
16098: 	uint32_t ea{};
16099: 	// mflr r12
16100: 	ctx.r12.u64 = ctx.lr;
16101: 	// stw r12,-8(r1)
16102: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16103: 	// stwu r1,-432(r1)
16104: 	ea = -432 + ctx.r1.u32;
16105: 	REX_STORE_U32(ea, ctx.r1.u32);
16106: 	ctx.r1.u32 = ea;
16107: 	// bl 0x82223348
16108: 	ctx.lr = 0x823E46F8;
16109: 	sub_82223348(ctx, base);
16110: 	// lbz r11,4039(r3)
16111: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16112: 	// cmplwi r11,0
16113: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16114: 	// beq 0x823e470c
16115: 	if (ctx.cr0.eq) goto loc_823E470C;
16116: 	// li r3,0
16117: 	ctx.r3.s64 = 0;
16118: 	// b 0x823e4714
16119: 	goto loc_823E4714;
16120: loc_823E470C:
16121: 	// bl 0x82223348
16122: 	ctx.lr = 0x823E4710;
16123: 	sub_82223348(ctx, base);
16124: 	// lbz r3,4033(r3)
16125: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16126: loc_823E4714:
16127: 	// addi r4,r1,96
16128: 	ctx.r4.s64 = ctx.r1.s64 + 96;
16129: 	// bl 0x8245d9a0
16130: 	ctx.lr = 0x823E471C;
16131: 	sub_8245D9A0(ctx, base);
16132: 	// lfs f0,176(r1)
16133: 	ctx.fpscr.disableFlushMode();
16134: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 176);
16135: 	ctx.f0.f64 = double(temp.f32);
16136: 	// fctiwz f0,f0
16137: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
16138: 	// stfd f0,80(r1)
16139: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
16140: 	// lwz r3,84(r1)
16141: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
16142: 	// addi r1,r1,432
16143: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16144: 	// lwz r12,-8(r1)
16145: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16146: 	// mtlr r12
16147: 	ctx.lr = ctx.r12.u64;
16148: 	// blr 
16149: 	return;
16150: }
16151: 
16152: DEFINE_REX_FUNC(sub_823E4740) {
16153: 	REX_FUNC_PROLOGUE();
16154: 	PPCRegister temp{};
16155: 	uint32_t ea{};
16156: 	// mflr r12
16157: 	ctx.r12.u64 = ctx.lr;
16158: 	// stw r12,-8(r1)
16159: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16160: 	// stwu r1,-432(r1)
16161: 	ea = -432 + ctx.r1.u32;
16162: 	REX_STORE_U32(ea, ctx.r1.u32);
16163: 	ctx.r1.u32 = ea;
16164: 	// bl 0x82223348
16165: 	ctx.lr = 0x823E4750;
16166: 	sub_82223348(ctx, base);
16167: 	// lbz r11,4039(r3)
16168: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16169: 	// cmplwi r11,0
16170: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16171: 	// beq 0x823e4764
16172: 	if (ctx.cr0.eq) goto loc_823E4764;
16173: 	// li r3,0
16174: 	ctx.r3.s64 = 0;
16175: 	// b 0x823e476c
16176: 	goto loc_823E476C;

=== DIRECT CALL to sub_8245D9A0 in sub_823E4740 harmonyrecomp_recomp.17.cpp:16188 (lines 16143-16233) ===
16143: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16144: 	// lwz r12,-8(r1)
16145: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16146: 	// mtlr r12
16147: 	ctx.lr = ctx.r12.u64;
16148: 	// blr 
16149: 	return;
16150: }
16151: 
16152: DEFINE_REX_FUNC(sub_823E4740) {
16153: 	REX_FUNC_PROLOGUE();
16154: 	PPCRegister temp{};
16155: 	uint32_t ea{};
16156: 	// mflr r12
16157: 	ctx.r12.u64 = ctx.lr;
16158: 	// stw r12,-8(r1)
16159: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16160: 	// stwu r1,-432(r1)
16161: 	ea = -432 + ctx.r1.u32;
16162: 	REX_STORE_U32(ea, ctx.r1.u32);
16163: 	ctx.r1.u32 = ea;
16164: 	// bl 0x82223348
16165: 	ctx.lr = 0x823E4750;
16166: 	sub_82223348(ctx, base);
16167: 	// lbz r11,4039(r3)
16168: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16169: 	// cmplwi r11,0
16170: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16171: 	// beq 0x823e4764
16172: 	if (ctx.cr0.eq) goto loc_823E4764;
16173: 	// li r3,0
16174: 	ctx.r3.s64 = 0;
16175: 	// b 0x823e476c
16176: 	goto loc_823E476C;
16177: loc_823E4764:
16178: 	// bl 0x82223348
16179: 	ctx.lr = 0x823E4768;
16180: 	sub_82223348(ctx, base);
16181: 	// lbz r3,4033(r3)
16182: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16183: loc_823E476C:
16184: 	// addi r4,r1,96
16185: 	ctx.r4.s64 = ctx.r1.s64 + 96;
16186: 	// bl 0x8245d9a0
16187: 	ctx.lr = 0x823E4774;
16188: 	sub_8245D9A0(ctx, base);
16189: 	// lfs f0,144(r1)
16190: 	ctx.fpscr.disableFlushMode();
16191: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 144);
16192: 	ctx.f0.f64 = double(temp.f32);
16193: 	// fctiwz f0,f0
16194: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
16195: 	// stfd f0,80(r1)
16196: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
16197: 	// lwz r3,84(r1)
16198: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
16199: 	// addi r1,r1,432
16200: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16201: 	// lwz r12,-8(r1)
16202: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16203: 	// mtlr r12
16204: 	ctx.lr = ctx.r12.u64;
16205: 	// blr 
16206: 	return;
16207: }
16208: 
16209: DEFINE_REX_FUNC(sub_823E4798) {
16210: 	REX_FUNC_PROLOGUE();
16211: 	PPCRegister temp{};
16212: 	uint32_t ea{};
16213: 	// mflr r12
16214: 	ctx.r12.u64 = ctx.lr;
16215: 	// stw r12,-8(r1)
16216: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16217: 	// stwu r1,-432(r1)
16218: 	ea = -432 + ctx.r1.u32;
16219: 	REX_STORE_U32(ea, ctx.r1.u32);
16220: 	ctx.r1.u32 = ea;
16221: 	// bl 0x82223348
16222: 	ctx.lr = 0x823E47A8;
16223: 	sub_82223348(ctx, base);
16224: 	// lbz r11,4039(r3)
16225: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16226: 	// cmplwi r11,0
16227: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16228: 	// beq 0x823e47bc
16229: 	if (ctx.cr0.eq) goto loc_823E47BC;
16230: 	// li r3,0
16231: 	ctx.r3.s64 = 0;
16232: 	// b 0x823e47c4
16233: 	goto loc_823E47C4;

=== DIRECT CALL to sub_8245D9A0 in sub_823E4798 harmonyrecomp_recomp.17.cpp:16245 (lines 16200-16290) ===
16200: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16201: 	// lwz r12,-8(r1)
16202: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16203: 	// mtlr r12
16204: 	ctx.lr = ctx.r12.u64;
16205: 	// blr 
16206: 	return;
16207: }
16208: 
16209: DEFINE_REX_FUNC(sub_823E4798) {
16210: 	REX_FUNC_PROLOGUE();
16211: 	PPCRegister temp{};
16212: 	uint32_t ea{};
16213: 	// mflr r12
16214: 	ctx.r12.u64 = ctx.lr;
16215: 	// stw r12,-8(r1)
16216: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16217: 	// stwu r1,-432(r1)
16218: 	ea = -432 + ctx.r1.u32;
16219: 	REX_STORE_U32(ea, ctx.r1.u32);
16220: 	ctx.r1.u32 = ea;
16221: 	// bl 0x82223348
16222: 	ctx.lr = 0x823E47A8;
16223: 	sub_82223348(ctx, base);
16224: 	// lbz r11,4039(r3)
16225: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16226: 	// cmplwi r11,0
16227: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16228: 	// beq 0x823e47bc
16229: 	if (ctx.cr0.eq) goto loc_823E47BC;
16230: 	// li r3,0
16231: 	ctx.r3.s64 = 0;
16232: 	// b 0x823e47c4
16233: 	goto loc_823E47C4;
16234: loc_823E47BC:
16235: 	// bl 0x82223348
16236: 	ctx.lr = 0x823E47C0;
16237: 	sub_82223348(ctx, base);
16238: 	// lbz r3,4033(r3)
16239: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16240: loc_823E47C4:
16241: 	// addi r4,r1,96
16242: 	ctx.r4.s64 = ctx.r1.s64 + 96;
16243: 	// bl 0x8245d9a0
16244: 	ctx.lr = 0x823E47CC;
16245: 	sub_8245D9A0(ctx, base);
16246: 	// lfs f0,160(r1)
16247: 	ctx.fpscr.disableFlushMode();
16248: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 160);
16249: 	ctx.f0.f64 = double(temp.f32);
16250: 	// fctiwz f0,f0
16251: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
16252: 	// stfd f0,80(r1)
16253: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
16254: 	// lwz r3,84(r1)
16255: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
16256: 	// addi r1,r1,432
16257: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16258: 	// lwz r12,-8(r1)
16259: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16260: 	// mtlr r12
16261: 	ctx.lr = ctx.r12.u64;
16262: 	// blr 
16263: 	return;
16264: }
16265: 
16266: DEFINE_REX_FUNC(sub_823E47F0) {
16267: 	REX_FUNC_PROLOGUE();
16268: 	PPCRegister temp{};
16269: 	uint32_t ea{};
16270: 	// mflr r12
16271: 	ctx.r12.u64 = ctx.lr;
16272: 	// stw r12,-8(r1)
16273: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16274: 	// stwu r1,-432(r1)
16275: 	ea = -432 + ctx.r1.u32;
16276: 	REX_STORE_U32(ea, ctx.r1.u32);
16277: 	ctx.r1.u32 = ea;
16278: 	// bl 0x82223348
16279: 	ctx.lr = 0x823E4800;
16280: 	sub_82223348(ctx, base);
16281: 	// lbz r11,4039(r3)
16282: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16283: 	// cmplwi r11,0
16284: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16285: 	// beq 0x823e4814
16286: 	if (ctx.cr0.eq) goto loc_823E4814;
16287: 	// li r3,0
16288: 	ctx.r3.s64 = 0;
16289: 	// b 0x823e481c
16290: 	goto loc_823E481C;

=== DIRECT CALL to sub_8245D9A0 in sub_823E47F0 harmonyrecomp_recomp.17.cpp:16302 (lines 16257-16347) ===
16257: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16258: 	// lwz r12,-8(r1)
16259: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16260: 	// mtlr r12
16261: 	ctx.lr = ctx.r12.u64;
16262: 	// blr 
16263: 	return;
16264: }
16265: 
16266: DEFINE_REX_FUNC(sub_823E47F0) {
16267: 	REX_FUNC_PROLOGUE();
16268: 	PPCRegister temp{};
16269: 	uint32_t ea{};
16270: 	// mflr r12
16271: 	ctx.r12.u64 = ctx.lr;
16272: 	// stw r12,-8(r1)
16273: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16274: 	// stwu r1,-432(r1)
16275: 	ea = -432 + ctx.r1.u32;
16276: 	REX_STORE_U32(ea, ctx.r1.u32);
16277: 	ctx.r1.u32 = ea;
16278: 	// bl 0x82223348
16279: 	ctx.lr = 0x823E4800;
16280: 	sub_82223348(ctx, base);
16281: 	// lbz r11,4039(r3)
16282: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16283: 	// cmplwi r11,0
16284: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16285: 	// beq 0x823e4814
16286: 	if (ctx.cr0.eq) goto loc_823E4814;
16287: 	// li r3,0
16288: 	ctx.r3.s64 = 0;
16289: 	// b 0x823e481c
16290: 	goto loc_823E481C;
16291: loc_823E4814:
16292: 	// bl 0x82223348
16293: 	ctx.lr = 0x823E4818;
16294: 	sub_82223348(ctx, base);
16295: 	// lbz r3,4033(r3)
16296: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16297: loc_823E481C:
16298: 	// addi r4,r1,96
16299: 	ctx.r4.s64 = ctx.r1.s64 + 96;
16300: 	// bl 0x8245d9a0
16301: 	ctx.lr = 0x823E4824;
16302: 	sub_8245D9A0(ctx, base);
16303: 	// lfs f0,168(r1)
16304: 	ctx.fpscr.disableFlushMode();
16305: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 168);
16306: 	ctx.f0.f64 = double(temp.f32);
16307: 	// fctiwz f0,f0
16308: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
16309: 	// stfd f0,80(r1)
16310: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
16311: 	// lwz r3,84(r1)
16312: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
16313: 	// addi r1,r1,432
16314: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16315: 	// lwz r12,-8(r1)
16316: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16317: 	// mtlr r12
16318: 	ctx.lr = ctx.r12.u64;
16319: 	// blr 
16320: 	return;
16321: }
16322: 
16323: DEFINE_REX_FUNC(sub_823E4848) {
16324: 	REX_FUNC_PROLOGUE();
16325: 	PPCRegister temp{};
16326: 	uint32_t ea{};
16327: 	// mflr r12
16328: 	ctx.r12.u64 = ctx.lr;
16329: 	// stw r12,-8(r1)
16330: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16331: 	// stwu r1,-432(r1)
16332: 	ea = -432 + ctx.r1.u32;
16333: 	REX_STORE_U32(ea, ctx.r1.u32);
16334: 	ctx.r1.u32 = ea;
16335: 	// bl 0x82223348
16336: 	ctx.lr = 0x823E4858;
16337: 	sub_82223348(ctx, base);
16338: 	// lbz r11,4039(r3)
16339: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16340: 	// cmplwi r11,0
16341: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16342: 	// beq 0x823e486c
16343: 	if (ctx.cr0.eq) goto loc_823E486C;
16344: 	// li r3,0
16345: 	ctx.r3.s64 = 0;
16346: 	// b 0x823e4874
16347: 	goto loc_823E4874;

=== DIRECT CALL to sub_8245D9A0 in sub_823E4848 harmonyrecomp_recomp.17.cpp:16359 (lines 16314-16404) ===
16314: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16315: 	// lwz r12,-8(r1)
16316: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16317: 	// mtlr r12
16318: 	ctx.lr = ctx.r12.u64;
16319: 	// blr 
16320: 	return;
16321: }
16322: 
16323: DEFINE_REX_FUNC(sub_823E4848) {
16324: 	REX_FUNC_PROLOGUE();
16325: 	PPCRegister temp{};
16326: 	uint32_t ea{};
16327: 	// mflr r12
16328: 	ctx.r12.u64 = ctx.lr;
16329: 	// stw r12,-8(r1)
16330: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16331: 	// stwu r1,-432(r1)
16332: 	ea = -432 + ctx.r1.u32;
16333: 	REX_STORE_U32(ea, ctx.r1.u32);
16334: 	ctx.r1.u32 = ea;
16335: 	// bl 0x82223348
16336: 	ctx.lr = 0x823E4858;
16337: 	sub_82223348(ctx, base);
16338: 	// lbz r11,4039(r3)
16339: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16340: 	// cmplwi r11,0
16341: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16342: 	// beq 0x823e486c
16343: 	if (ctx.cr0.eq) goto loc_823E486C;
16344: 	// li r3,0
16345: 	ctx.r3.s64 = 0;
16346: 	// b 0x823e4874
16347: 	goto loc_823E4874;
16348: loc_823E486C:
16349: 	// bl 0x82223348
16350: 	ctx.lr = 0x823E4870;
16351: 	sub_82223348(ctx, base);
16352: 	// lbz r3,4033(r3)
16353: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16354: loc_823E4874:
16355: 	// addi r4,r1,96
16356: 	ctx.r4.s64 = ctx.r1.s64 + 96;
16357: 	// bl 0x8245d9a0
16358: 	ctx.lr = 0x823E487C;
16359: 	sub_8245D9A0(ctx, base);
16360: 	// lfs f0,180(r1)
16361: 	ctx.fpscr.disableFlushMode();
16362: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 180);
16363: 	ctx.f0.f64 = double(temp.f32);
16364: 	// fctiwz f0,f0
16365: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
16366: 	// stfd f0,80(r1)
16367: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
16368: 	// lwz r3,84(r1)
16369: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
16370: 	// addi r1,r1,432
16371: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16372: 	// lwz r12,-8(r1)
16373: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16374: 	// mtlr r12
16375: 	ctx.lr = ctx.r12.u64;
16376: 	// blr 
16377: 	return;
16378: }
16379: 
16380: DEFINE_REX_FUNC(sub_823E48A0) {
16381: 	REX_FUNC_PROLOGUE();
16382: 	PPCRegister temp{};
16383: 	uint32_t ea{};
16384: 	// mflr r12
16385: 	ctx.r12.u64 = ctx.lr;
16386: 	// stw r12,-8(r1)
16387: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16388: 	// stwu r1,-432(r1)
16389: 	ea = -432 + ctx.r1.u32;
16390: 	REX_STORE_U32(ea, ctx.r1.u32);
16391: 	ctx.r1.u32 = ea;
16392: 	// bl 0x82223348
16393: 	ctx.lr = 0x823E48B0;
16394: 	sub_82223348(ctx, base);
16395: 	// lbz r11,4039(r3)
16396: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16397: 	// cmplwi r11,0
16398: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16399: 	// beq 0x823e48c4
16400: 	if (ctx.cr0.eq) goto loc_823E48C4;
16401: 	// li r3,0
16402: 	ctx.r3.s64 = 0;
16403: 	// b 0x823e48cc
16404: 	goto loc_823E48CC;

=== DIRECT CALL to sub_8245D9A0 in sub_823E48A0 harmonyrecomp_recomp.17.cpp:16416 (lines 16371-16461) ===
16371: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16372: 	// lwz r12,-8(r1)
16373: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16374: 	// mtlr r12
16375: 	ctx.lr = ctx.r12.u64;
16376: 	// blr 
16377: 	return;
16378: }
16379: 
16380: DEFINE_REX_FUNC(sub_823E48A0) {
16381: 	REX_FUNC_PROLOGUE();
16382: 	PPCRegister temp{};
16383: 	uint32_t ea{};
16384: 	// mflr r12
16385: 	ctx.r12.u64 = ctx.lr;
16386: 	// stw r12,-8(r1)
16387: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16388: 	// stwu r1,-432(r1)
16389: 	ea = -432 + ctx.r1.u32;
16390: 	REX_STORE_U32(ea, ctx.r1.u32);
16391: 	ctx.r1.u32 = ea;
16392: 	// bl 0x82223348
16393: 	ctx.lr = 0x823E48B0;
16394: 	sub_82223348(ctx, base);
16395: 	// lbz r11,4039(r3)
16396: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16397: 	// cmplwi r11,0
16398: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16399: 	// beq 0x823e48c4
16400: 	if (ctx.cr0.eq) goto loc_823E48C4;
16401: 	// li r3,0
16402: 	ctx.r3.s64 = 0;
16403: 	// b 0x823e48cc
16404: 	goto loc_823E48CC;
16405: loc_823E48C4:
16406: 	// bl 0x82223348
16407: 	ctx.lr = 0x823E48C8;
16408: 	sub_82223348(ctx, base);
16409: 	// lbz r3,4033(r3)
16410: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16411: loc_823E48CC:
16412: 	// addi r4,r1,96
16413: 	ctx.r4.s64 = ctx.r1.s64 + 96;
16414: 	// bl 0x8245d9a0
16415: 	ctx.lr = 0x823E48D4;
16416: 	sub_8245D9A0(ctx, base);
16417: 	// lfs f0,152(r1)
16418: 	ctx.fpscr.disableFlushMode();
16419: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 152);
16420: 	ctx.f0.f64 = double(temp.f32);
16421: 	// fctiwz f0,f0
16422: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
16423: 	// stfd f0,80(r1)
16424: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
16425: 	// lwz r3,84(r1)
16426: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
16427: 	// addi r1,r1,432
16428: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16429: 	// lwz r12,-8(r1)
16430: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16431: 	// mtlr r12
16432: 	ctx.lr = ctx.r12.u64;
16433: 	// blr 
16434: 	return;
16435: }
16436: 
16437: DEFINE_REX_FUNC(sub_823E48F8) {
16438: 	REX_FUNC_PROLOGUE();
16439: 	PPCRegister temp{};
16440: 	uint32_t ea{};
16441: 	// mflr r12
16442: 	ctx.r12.u64 = ctx.lr;
16443: 	// stw r12,-8(r1)
16444: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16445: 	// stwu r1,-432(r1)
16446: 	ea = -432 + ctx.r1.u32;
16447: 	REX_STORE_U32(ea, ctx.r1.u32);
16448: 	ctx.r1.u32 = ea;
16449: 	// bl 0x82223348
16450: 	ctx.lr = 0x823E4908;
16451: 	sub_82223348(ctx, base);
16452: 	// lbz r11,4039(r3)
16453: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16454: 	// cmplwi r11,0
16455: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16456: 	// beq 0x823e491c
16457: 	if (ctx.cr0.eq) goto loc_823E491C;
16458: 	// li r3,0
16459: 	ctx.r3.s64 = 0;
16460: 	// b 0x823e4924
16461: 	goto loc_823E4924;

=== DIRECT CALL to sub_8245D9A0 in sub_823E48F8 harmonyrecomp_recomp.17.cpp:16473 (lines 16428-16518) ===
16428: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16429: 	// lwz r12,-8(r1)
16430: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16431: 	// mtlr r12
16432: 	ctx.lr = ctx.r12.u64;
16433: 	// blr 
16434: 	return;
16435: }
16436: 
16437: DEFINE_REX_FUNC(sub_823E48F8) {
16438: 	REX_FUNC_PROLOGUE();
16439: 	PPCRegister temp{};
16440: 	uint32_t ea{};
16441: 	// mflr r12
16442: 	ctx.r12.u64 = ctx.lr;
16443: 	// stw r12,-8(r1)
16444: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16445: 	// stwu r1,-432(r1)
16446: 	ea = -432 + ctx.r1.u32;
16447: 	REX_STORE_U32(ea, ctx.r1.u32);
16448: 	ctx.r1.u32 = ea;
16449: 	// bl 0x82223348
16450: 	ctx.lr = 0x823E4908;
16451: 	sub_82223348(ctx, base);
16452: 	// lbz r11,4039(r3)
16453: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16454: 	// cmplwi r11,0
16455: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16456: 	// beq 0x823e491c
16457: 	if (ctx.cr0.eq) goto loc_823E491C;
16458: 	// li r3,0
16459: 	ctx.r3.s64 = 0;
16460: 	// b 0x823e4924
16461: 	goto loc_823E4924;
16462: loc_823E491C:
16463: 	// bl 0x82223348
16464: 	ctx.lr = 0x823E4920;
16465: 	sub_82223348(ctx, base);
16466: 	// lbz r3,4033(r3)
16467: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16468: loc_823E4924:
16469: 	// addi r4,r1,96
16470: 	ctx.r4.s64 = ctx.r1.s64 + 96;
16471: 	// bl 0x8245d9a0
16472: 	ctx.lr = 0x823E492C;
16473: 	sub_8245D9A0(ctx, base);
16474: 	// lfs f0,164(r1)
16475: 	ctx.fpscr.disableFlushMode();
16476: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 164);
16477: 	ctx.f0.f64 = double(temp.f32);
16478: 	// fctiwz f0,f0
16479: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
16480: 	// stfd f0,80(r1)
16481: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
16482: 	// lwz r3,84(r1)
16483: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
16484: 	// addi r1,r1,432
16485: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16486: 	// lwz r12,-8(r1)
16487: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16488: 	// mtlr r12
16489: 	ctx.lr = ctx.r12.u64;
16490: 	// blr 
16491: 	return;
16492: }
16493: 
16494: DEFINE_REX_FUNC(sub_823E4950) {
16495: 	REX_FUNC_PROLOGUE();
16496: 	PPCRegister temp{};
16497: 	uint32_t ea{};
16498: 	// mflr r12
16499: 	ctx.r12.u64 = ctx.lr;
16500: 	// stw r12,-8(r1)
16501: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16502: 	// stwu r1,-432(r1)
16503: 	ea = -432 + ctx.r1.u32;
16504: 	REX_STORE_U32(ea, ctx.r1.u32);
16505: 	ctx.r1.u32 = ea;
16506: 	// bl 0x82223348
16507: 	ctx.lr = 0x823E4960;
16508: 	sub_82223348(ctx, base);
16509: 	// lbz r11,4039(r3)
16510: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16511: 	// cmplwi r11,0
16512: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16513: 	// beq 0x823e4974
16514: 	if (ctx.cr0.eq) goto loc_823E4974;
16515: 	// li r3,0
16516: 	ctx.r3.s64 = 0;
16517: 	// b 0x823e497c
16518: 	goto loc_823E497C;

=== DIRECT CALL to sub_8245D9A0 in sub_823E4950 harmonyrecomp_recomp.17.cpp:16530 (lines 16485-16575) ===
16485: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16486: 	// lwz r12,-8(r1)
16487: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16488: 	// mtlr r12
16489: 	ctx.lr = ctx.r12.u64;
16490: 	// blr 
16491: 	return;
16492: }
16493: 
16494: DEFINE_REX_FUNC(sub_823E4950) {
16495: 	REX_FUNC_PROLOGUE();
16496: 	PPCRegister temp{};
16497: 	uint32_t ea{};
16498: 	// mflr r12
16499: 	ctx.r12.u64 = ctx.lr;
16500: 	// stw r12,-8(r1)
16501: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16502: 	// stwu r1,-432(r1)
16503: 	ea = -432 + ctx.r1.u32;
16504: 	REX_STORE_U32(ea, ctx.r1.u32);
16505: 	ctx.r1.u32 = ea;
16506: 	// bl 0x82223348
16507: 	ctx.lr = 0x823E4960;
16508: 	sub_82223348(ctx, base);
16509: 	// lbz r11,4039(r3)
16510: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
16511: 	// cmplwi r11,0
16512: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16513: 	// beq 0x823e4974
16514: 	if (ctx.cr0.eq) goto loc_823E4974;
16515: 	// li r3,0
16516: 	ctx.r3.s64 = 0;
16517: 	// b 0x823e497c
16518: 	goto loc_823E497C;
16519: loc_823E4974:
16520: 	// bl 0x82223348
16521: 	ctx.lr = 0x823E4978;
16522: 	sub_82223348(ctx, base);
16523: 	// lbz r3,4033(r3)
16524: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
16525: loc_823E497C:
16526: 	// addi r4,r1,96
16527: 	ctx.r4.s64 = ctx.r1.s64 + 96;
16528: 	// bl 0x8245d9a0
16529: 	ctx.lr = 0x823E4984;
16530: 	sub_8245D9A0(ctx, base);
16531: 	// lfs f0,172(r1)
16532: 	ctx.fpscr.disableFlushMode();
16533: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 172);
16534: 	ctx.f0.f64 = double(temp.f32);
16535: 	// fctiwz f0,f0
16536: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
16537: 	// stfd f0,80(r1)
16538: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
16539: 	// lwz r3,84(r1)
16540: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
16541: 	// addi r1,r1,432
16542: 	ctx.r1.s64 = ctx.r1.s64 + 432;
16543: 	// lwz r12,-8(r1)
16544: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
16545: 	// mtlr r12
16546: 	ctx.lr = ctx.r12.u64;
16547: 	// blr 
16548: 	return;
16549: }
16550: 
16551: DEFINE_REX_FUNC(sub_823E49A8) {
16552: 	REX_FUNC_PROLOGUE();
16553: 	uint32_t ea{};
16554: 	// mflr r12
16555: 	ctx.r12.u64 = ctx.lr;
16556: 	// stw r12,-8(r1)
16557: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
16558: 	// std r31,-16(r1)
16559: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
16560: 	// stwu r1,-160(r1)
16561: 	ea = -160 + ctx.r1.u32;
16562: 	REX_STORE_U32(ea, ctx.r1.u32);
16563: 	ctx.r1.u32 = ea;
16564: 	// li r11,1
16565: 	ctx.r11.s64 = 1;
16566: 	// li r10,12
16567: 	ctx.r10.s64 = 12;
16568: 	// li r9,0
16569: 	ctx.r9.s64 = 0;
16570: 	// stw r11,84(r1)
16571: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r11.u32);
16572: 	// stw r10,88(r1)
16573: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
16574: 	// li r11,13
16575: 	ctx.r11.s64 = 13;

=== DIRECT CALL to sub_8245D9A0 in sub_823EE6E0 harmonyrecomp_recomp.17.cpp:41271 (lines 41226-41316) ===
41226: 	ctx.lr = 0x823EEEB0;
41227: 	sub_827551C0(ctx, base);
41228: 	// lwz r11,224(r27)
41229: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 224);
41230: 	// li r5,1
41231: 	ctx.r5.s64 = 1;
41232: 	// addi r4,r1,112
41233: 	ctx.r4.s64 = ctx.r1.s64 + 112;
41234: 	// lwz r11,16(r11)
41235: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
41236: 	// lwz r3,0(r11)
41237: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
41238: 	// lwz r11,0(r3)
41239: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
41240: 	// lwz r11,8(r11)
41241: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
41242: 	// mtctr r11
41243: 	ctx.ctr.u64 = ctx.r11.u64;
41244: 	// bctrl 
41245: 	ctx.lr = 0x823EEED4;
41246: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
41247: 	// bl 0x82223348
41248: 	ctx.lr = 0x823EEED8;
41249: 	sub_82223348(ctx, base);
41250: 	// lbz r11,4039(r3)
41251: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
41252: 	// cmplwi r11,0
41253: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41254: 	// beq 0x823eeeec
41255: 	if (ctx.cr0.eq) goto loc_823EEEEC;
41256: 	// mr r3,r30
41257: 	ctx.r3.u64 = ctx.r30.u64;
41258: 	// b 0x823eeef4
41259: 	goto loc_823EEEF4;
41260: loc_823EEEEC:
41261: 	// bl 0x82223348
41262: 	ctx.lr = 0x823EEEF0;
41263: 	sub_82223348(ctx, base);
41264: 	// lbz r3,4033(r3)
41265: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
41266: loc_823EEEF4:
41267: 	// addi r4,r1,368
41268: 	ctx.r4.s64 = ctx.r1.s64 + 368;
41269: 	// bl 0x8245d9a0
41270: 	ctx.lr = 0x823EEEFC;
41271: 	sub_8245D9A0(ctx, base);
41272: 	// lfs f1,368(r1)
41273: 	ctx.fpscr.disableFlushMode();
41274: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 368);
41275: 	ctx.f1.f64 = double(temp.f32);
41276: 	// bl 0x82755180
41277: 	ctx.lr = 0x823EEF04;
41278: 	sub_82755180(ctx, base);
41279: 	// frsp f0,f1
41280: 	ctx.fpscr.disableFlushMode();
41281: 	ctx.f0.f64 = double(float(ctx.f1.f64));
41282: 	// fctiwz f0,f0
41283: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
41284: 	// stfd f0,88(r1)
41285: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.f0.u64);
41286: 	// lwz r31,92(r1)
41287: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
41288: 	// bl 0x82223348
41289: 	ctx.lr = 0x823EEF18;
41290: 	sub_82223348(ctx, base);
41291: 	// lbz r11,4039(r3)
41292: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
41293: 	// cmplwi r11,0
41294: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41295: 	// beq 0x823eef2c
41296: 	if (ctx.cr0.eq) goto loc_823EEF2C;
41297: 	// mr r3,r30
41298: 	ctx.r3.u64 = ctx.r30.u64;
41299: 	// b 0x823eef34
41300: 	goto loc_823EEF34;
41301: loc_823EEF2C:
41302: 	// bl 0x82223348
41303: 	ctx.lr = 0x823EEF30;
41304: 	sub_82223348(ctx, base);
41305: 	// lbz r3,4033(r3)
41306: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
41307: loc_823EEF34:
41308: 	// addi r4,r1,368
41309: 	ctx.r4.s64 = ctx.r1.s64 + 368;
41310: 	// bl 0x8245d9a0
41311: 	ctx.lr = 0x823EEF3C;
41312: 	sub_8245D9A0(ctx, base);
41313: 	// lfs f1,376(r1)
41314: 	ctx.fpscr.disableFlushMode();
41315: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 376);
41316: 	ctx.f1.f64 = double(temp.f32);

=== DIRECT CALL to sub_8245D9A0 in sub_823EE6E0 harmonyrecomp_recomp.17.cpp:41312 (lines 41267-41357) ===
41267: 	// addi r4,r1,368
41268: 	ctx.r4.s64 = ctx.r1.s64 + 368;
41269: 	// bl 0x8245d9a0
41270: 	ctx.lr = 0x823EEEFC;
41271: 	sub_8245D9A0(ctx, base);
41272: 	// lfs f1,368(r1)
41273: 	ctx.fpscr.disableFlushMode();
41274: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 368);
41275: 	ctx.f1.f64 = double(temp.f32);
41276: 	// bl 0x82755180
41277: 	ctx.lr = 0x823EEF04;
41278: 	sub_82755180(ctx, base);
41279: 	// frsp f0,f1
41280: 	ctx.fpscr.disableFlushMode();
41281: 	ctx.f0.f64 = double(float(ctx.f1.f64));
41282: 	// fctiwz f0,f0
41283: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
41284: 	// stfd f0,88(r1)
41285: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.f0.u64);
41286: 	// lwz r31,92(r1)
41287: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
41288: 	// bl 0x82223348
41289: 	ctx.lr = 0x823EEF18;
41290: 	sub_82223348(ctx, base);
41291: 	// lbz r11,4039(r3)
41292: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
41293: 	// cmplwi r11,0
41294: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41295: 	// beq 0x823eef2c
41296: 	if (ctx.cr0.eq) goto loc_823EEF2C;
41297: 	// mr r3,r30
41298: 	ctx.r3.u64 = ctx.r30.u64;
41299: 	// b 0x823eef34
41300: 	goto loc_823EEF34;
41301: loc_823EEF2C:
41302: 	// bl 0x82223348
41303: 	ctx.lr = 0x823EEF30;
41304: 	sub_82223348(ctx, base);
41305: 	// lbz r3,4033(r3)
41306: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
41307: loc_823EEF34:
41308: 	// addi r4,r1,368
41309: 	ctx.r4.s64 = ctx.r1.s64 + 368;
41310: 	// bl 0x8245d9a0
41311: 	ctx.lr = 0x823EEF3C;
41312: 	sub_8245D9A0(ctx, base);
41313: 	// lfs f1,376(r1)
41314: 	ctx.fpscr.disableFlushMode();
41315: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 376);
41316: 	ctx.f1.f64 = double(temp.f32);
41317: 	// bl 0x82755180
41318: 	ctx.lr = 0x823EEF44;
41319: 	sub_82755180(ctx, base);
41320: 	// frsp f0,f1
41321: 	ctx.fpscr.disableFlushMode();
41322: 	ctx.f0.f64 = double(float(ctx.f1.f64));
41323: 	// fctiwz f0,f0
41324: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
41325: 	// stfd f0,88(r1)
41326: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.f0.u64);
41327: 	// lwz r5,92(r1)
41328: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
41329: 	// cmpwi cr6,r5,0
41330: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 0, ctx.xer);
41331: 	// bge cr6,0x823eef64
41332: 	if (!ctx.cr6.lt) goto loc_823EEF64;
41333: 	// mr r6,r30
41334: 	ctx.r6.u64 = ctx.r30.u64;
41335: 	// b 0x823eef74
41336: 	goto loc_823EEF74;
41337: loc_823EEF64:
41338: 	// cmpwi cr6,r5,9999
41339: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 9999, ctx.xer);
41340: 	// li r6,9999
41341: 	ctx.r6.s64 = 9999;
41342: 	// bgt cr6,0x823eef74
41343: 	if (ctx.cr6.gt) goto loc_823EEF74;
41344: 	// mr r6,r5
41345: 	ctx.r6.u64 = ctx.r5.u64;
41346: loc_823EEF74:
41347: 	// cmpwi cr6,r31,0
41348: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
41349: 	// bge cr6,0x823eef84
41350: 	if (!ctx.cr6.lt) goto loc_823EEF84;
41351: 	// mr r5,r30
41352: 	ctx.r5.u64 = ctx.r30.u64;
41353: 	// b 0x823eef90
41354: 	goto loc_823EEF90;
41355: loc_823EEF84:
41356: 	// cmpw cr6,r31,r5
41357: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, ctx.r5.s32, ctx.xer);

=== DIRECT CALL to sub_8245D9A0 in sub_823EE6E0 harmonyrecomp_recomp.17.cpp:41417 (lines 41372-41462) ===
41372: 	ctx.lr = 0x823EEFA4;
41373: 	sub_827551C0(ctx, base);
41374: 	// lwz r11,244(r27)
41375: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 244);
41376: 	// li r5,1
41377: 	ctx.r5.s64 = 1;
41378: 	// addi r4,r1,112
41379: 	ctx.r4.s64 = ctx.r1.s64 + 112;
41380: 	// lwz r11,16(r11)
41381: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
41382: 	// lwz r3,0(r11)
41383: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
41384: 	// lwz r11,0(r3)
41385: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
41386: 	// lwz r11,8(r11)
41387: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
41388: 	// mtctr r11
41389: 	ctx.ctr.u64 = ctx.r11.u64;
41390: 	// bctrl 
41391: 	ctx.lr = 0x823EEFC8;
41392: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
41393: 	// bl 0x82223348
41394: 	ctx.lr = 0x823EEFCC;
41395: 	sub_82223348(ctx, base);
41396: 	// lbz r11,4039(r3)
41397: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
41398: 	// cmplwi r11,0
41399: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41400: 	// beq 0x823eefe0
41401: 	if (ctx.cr0.eq) goto loc_823EEFE0;
41402: 	// mr r3,r30
41403: 	ctx.r3.u64 = ctx.r30.u64;
41404: 	// b 0x823eefe8
41405: 	goto loc_823EEFE8;
41406: loc_823EEFE0:
41407: 	// bl 0x82223348
41408: 	ctx.lr = 0x823EEFE4;
41409: 	sub_82223348(ctx, base);
41410: 	// lbz r3,4033(r3)
41411: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
41412: loc_823EEFE8:
41413: 	// addi r4,r1,368
41414: 	ctx.r4.s64 = ctx.r1.s64 + 368;
41415: 	// bl 0x8245d9a0
41416: 	ctx.lr = 0x823EEFF0;
41417: 	sub_8245D9A0(ctx, base);
41418: 	// lfs f1,372(r1)
41419: 	ctx.fpscr.disableFlushMode();
41420: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 372);
41421: 	ctx.f1.f64 = double(temp.f32);
41422: 	// bl 0x82755180
41423: 	ctx.lr = 0x823EEFF8;
41424: 	sub_82755180(ctx, base);
41425: 	// frsp f0,f1
41426: 	ctx.fpscr.disableFlushMode();
41427: 	ctx.f0.f64 = double(float(ctx.f1.f64));
41428: 	// fctiwz f0,f0
41429: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
41430: 	// stfd f0,88(r1)
41431: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.f0.u64);
41432: 	// lwz r31,92(r1)
41433: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
41434: 	// bl 0x82223348
41435: 	ctx.lr = 0x823EF00C;
41436: 	sub_82223348(ctx, base);
41437: 	// lbz r11,4039(r3)
41438: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
41439: 	// cmplwi r11,0
41440: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41441: 	// beq 0x823ef020
41442: 	if (ctx.cr0.eq) goto loc_823EF020;
41443: 	// mr r3,r30
41444: 	ctx.r3.u64 = ctx.r30.u64;
41445: 	// b 0x823ef028
41446: 	goto loc_823EF028;
41447: loc_823EF020:
41448: 	// bl 0x82223348
41449: 	ctx.lr = 0x823EF024;
41450: 	sub_82223348(ctx, base);
41451: 	// lbz r3,4033(r3)
41452: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
41453: loc_823EF028:
41454: 	// addi r4,r1,368
41455: 	ctx.r4.s64 = ctx.r1.s64 + 368;
41456: 	// bl 0x8245d9a0
41457: 	ctx.lr = 0x823EF030;
41458: 	sub_8245D9A0(ctx, base);
41459: 	// lfs f1,380(r1)
41460: 	ctx.fpscr.disableFlushMode();
41461: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 380);
41462: 	ctx.f1.f64 = double(temp.f32);

=== DIRECT CALL to sub_8245D9A0 in sub_823EE6E0 harmonyrecomp_recomp.17.cpp:41458 (lines 41413-41503) ===
41413: 	// addi r4,r1,368
41414: 	ctx.r4.s64 = ctx.r1.s64 + 368;
41415: 	// bl 0x8245d9a0
41416: 	ctx.lr = 0x823EEFF0;
41417: 	sub_8245D9A0(ctx, base);
41418: 	// lfs f1,372(r1)
41419: 	ctx.fpscr.disableFlushMode();
41420: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 372);
41421: 	ctx.f1.f64 = double(temp.f32);
41422: 	// bl 0x82755180
41423: 	ctx.lr = 0x823EEFF8;
41424: 	sub_82755180(ctx, base);
41425: 	// frsp f0,f1
41426: 	ctx.fpscr.disableFlushMode();
41427: 	ctx.f0.f64 = double(float(ctx.f1.f64));
41428: 	// fctiwz f0,f0
41429: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
41430: 	// stfd f0,88(r1)
41431: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.f0.u64);
41432: 	// lwz r31,92(r1)
41433: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
41434: 	// bl 0x82223348
41435: 	ctx.lr = 0x823EF00C;
41436: 	sub_82223348(ctx, base);
41437: 	// lbz r11,4039(r3)
41438: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 4039);
41439: 	// cmplwi r11,0
41440: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
41441: 	// beq 0x823ef020
41442: 	if (ctx.cr0.eq) goto loc_823EF020;
41443: 	// mr r3,r30
41444: 	ctx.r3.u64 = ctx.r30.u64;
41445: 	// b 0x823ef028
41446: 	goto loc_823EF028;
41447: loc_823EF020:
41448: 	// bl 0x82223348
41449: 	ctx.lr = 0x823EF024;
41450: 	sub_82223348(ctx, base);
41451: 	// lbz r3,4033(r3)
41452: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
41453: loc_823EF028:
41454: 	// addi r4,r1,368
41455: 	ctx.r4.s64 = ctx.r1.s64 + 368;
41456: 	// bl 0x8245d9a0
41457: 	ctx.lr = 0x823EF030;
41458: 	sub_8245D9A0(ctx, base);
41459: 	// lfs f1,380(r1)
41460: 	ctx.fpscr.disableFlushMode();
41461: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 380);
41462: 	ctx.f1.f64 = double(temp.f32);
41463: 	// bl 0x82755180
41464: 	ctx.lr = 0x823EF038;
41465: 	sub_82755180(ctx, base);
41466: 	// frsp f0,f1
41467: 	ctx.fpscr.disableFlushMode();
41468: 	ctx.f0.f64 = double(float(ctx.f1.f64));
41469: 	// fctiwz f0,f0
41470: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
41471: 	// stfd f0,88(r1)
41472: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.f0.u64);
41473: 	// lwz r5,92(r1)
41474: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
41475: 	// cmpwi cr6,r5,0
41476: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 0, ctx.xer);
41477: 	// bge cr6,0x823ef058
41478: 	if (!ctx.cr6.lt) goto loc_823EF058;
41479: 	// mr r6,r30
41480: 	ctx.r6.u64 = ctx.r30.u64;
41481: 	// b 0x823ef068
41482: 	goto loc_823EF068;
41483: loc_823EF058:
41484: 	// cmpwi cr6,r5,9999
41485: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 9999, ctx.xer);
41486: 	// li r6,9999
41487: 	ctx.r6.s64 = 9999;
41488: 	// bgt cr6,0x823ef068
41489: 	if (ctx.cr6.gt) goto loc_823EF068;
41490: 	// mr r6,r5
41491: 	ctx.r6.u64 = ctx.r5.u64;
41492: loc_823EF068:
41493: 	// cmpwi cr6,r31,0
41494: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
41495: 	// bge cr6,0x823ef078
41496: 	if (!ctx.cr6.lt) goto loc_823EF078;
41497: 	// mr r5,r30
41498: 	ctx.r5.u64 = ctx.r30.u64;
41499: 	// b 0x823ef084
41500: 	goto loc_823EF084;
41501: loc_823EF078:
41502: 	// cmpw cr6,r31,r5
41503: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, ctx.r5.s32, ctx.xer);

=== DIRECT CALL to sub_8245D9A0 in sub_823F7700 harmonyrecomp_recomp.17.cpp:62001 (lines 61956-62046) ===
61956: 	ctx.r11.u64 = ctx.r8.u64 + ctx.r11.u64;
61957: 	// srawi r10,r10,2
61958: 	ctx.xer.ca = (ctx.r10.s32 < 0) & ((ctx.r10.u32 & 0x3) != 0);
61959: 	ctx.r10.s64 = ctx.r10.s32 >> 2;
61960: loc_823F782C:
61961: 	// lwz r8,0(r11)
61962: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
61963: 	// lbz r8,5(r8)
61964: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r8.u32 + 5);
61965: 	// cmplwi r8,0
61966: 	ctx.cr0.compare<uint32_t>(ctx.r8.u32, 0, ctx.xer);
61967: 	// beq 0x823f793c
61968: 	if (ctx.cr0.eq) goto loc_823F793C;
61969: 	// addi r9,r9,1
61970: 	ctx.r9.s64 = ctx.r9.s64 + 1;
61971: 	// addi r11,r11,4
61972: 	ctx.r11.s64 = ctx.r11.s64 + 4;
61973: 	// cmpw cr6,r9,r10
61974: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, ctx.r10.s32, ctx.xer);
61975: 	// blt cr6,0x823f782c
61976: 	if (ctx.cr6.lt) goto loc_823F782C;
61977: loc_823F784C:
61978: 	// mr r11,r6
61979: 	ctx.r11.u64 = ctx.r6.u64;
61980: loc_823F7850:
61981: 	// subf r11,r11,r7
61982: 	ctx.r11.u64 = ctx.r7.u64 - ctx.r11.u64;
61983: 	// addic r10,r11,-1
61984: 	ctx.xer.ca = ctx.r11.u32 > 0;
61985: 	ctx.r10.s64 = ctx.r11.s64 + -1;
61986: 	// subfe r11,r10,r11
61987: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
61988: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
61989: 	ctx.xer.ca = temp.u8;
61990: 	// stb r11,183(r31)
61991: 	REX_STORE_U8(ctx.r31.u32 + 183, ctx.r11.u8);
61992: 	// bl 0x82223348
61993: 	ctx.lr = 0x823F7864;
61994: 	sub_82223348(ctx, base);
61995: 	// addi r4,r1,80
61996: 	ctx.r4.s64 = ctx.r1.s64 + 80;
61997: 	// lbz r3,4033(r3)
61998: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
61999: 	// bl 0x8245d9a0
62000: 	ctx.lr = 0x823F7870;
62001: 	sub_8245D9A0(ctx, base);
62002: 	// lis r11,-32240
62003: 	ctx.r11.s64 = -2112880640;
62004: 	// lfs f13,240(r1)
62005: 	ctx.fpscr.disableFlushMode();
62006: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 240);
62007: 	ctx.f13.f64 = double(temp.f32);
62008: 	// lfs f0,12484(r11)
62009: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12484);
62010: 	ctx.f0.f64 = double(temp.f32);
62011: 	// li r11,1
62012: 	ctx.r11.s64 = 1;
62013: 	// fcmpu cr6,f13,f0
62014: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);
62015: 	// beq cr6,0x823f788c
62016: 	if (ctx.cr6.eq) goto loc_823F788C;
62017: 	// li r11,0
62018: 	ctx.r11.s64 = 0;
62019: loc_823F788C:
62020: 	// stb r11,193(r31)
62021: 	REX_STORE_U8(ctx.r31.u32 + 193, ctx.r11.u8);
62022: 	// mr r3,r31
62023: 	ctx.r3.u64 = ctx.r31.u64;
62024: 	// bl 0x823f8110
62025: 	ctx.lr = 0x823F7898;
62026: 	sub_823F8110(ctx, base);
62027: 	// lwz r11,196(r31)
62028: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 196);
62029: 	// lwz r10,188(r31)
62030: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 188);
62031: 	// rlwinm r10,r10,2,0,29
62032: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
62033: 	// lwz r11,16(r11)
62034: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
62035: 	// lwzx r11,r10,r11
62036: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
62037: 	// lbz r3,4(r11)
62038: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r11.u32 + 4);
62039: 	// bl 0x8224b980
62040: 	ctx.lr = 0x823F78B4;
62041: 	sub_8224B980(ctx, base);
62042: 	// mr r4,r3
62043: 	ctx.r4.u64 = ctx.r3.u64;
62044: 	// addi r3,r31,120
62045: 	ctx.r3.s64 = ctx.r31.s64 + 120;
62046: 	// li r5,0

=== DIRECT CALL to sub_8245D9A0 in sub_823F82A0 harmonyrecomp_recomp.17.cpp:63920 (lines 63875-63965) ===
63875: 	ctx.r11.u64 = ctx.r3.u32 & 0xFFFF;
63876: 	// lwzx r10,r9,r10
63877: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r10.u32);
63878: 	// add. r30,r10,r11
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
63924: 	ctx.f0.f64 = double(temp.f32);
63925: 	// fctiwz f0,f0
63926: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
63927: 	// stfd f0,80(r1)
63928: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
63929: 	// lwz r11,84(r1)
63930: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
63931: 	// add r11,r11,r30
63932: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r30.u64;
63933: 	// addi r3,r1,352
63934: 	ctx.r3.s64 = ctx.r1.s64 + 352;
63935: 	// mulli r4,r11,10
63936: 	ctx.r4.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(10));
63937: 	// bl 0x823fecf0
63938: 	ctx.lr = 0x823F8598;
63939: 	sub_823FECF0(ctx, base);
63940: 	// b 0x823f85c4
63941: 	goto loc_823F85C4;
63942: loc_823F859C:
63943: 	// lwz r11,-31488(r18)
63944: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r18.u32 + -31488);
63945: 	// ld r10,-31484(r19)
63946: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r19.u32 + -31484);
63947: 	// stw r11,96(r1)
63948: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r11.u32);
63949: 	// std r10,352(r1)
63950: 	REX_STORE_U64(ctx.r1.u32 + 352, ctx.r10.u64);
63951: 	// b 0x823f85c4
63952: 	goto loc_823F85C4;
63953: loc_823F85B0:
63954: 	// mr r4,r21
63955: 	ctx.r4.u64 = ctx.r21.u64;
63956: 	// addi r3,r1,96
63957: 	ctx.r3.s64 = ctx.r1.s64 + 96;
63958: 	// li r5,9
63959: 	ctx.r5.s64 = 9;
63960: 	// bl 0x827567d0
63961: 	ctx.lr = 0x823F85C0;
63962: 	rexcrt_memcpy(ctx, base);
63963: 	// stb r17,352(r1)
63964: 	REX_STORE_U8(ctx.r1.u32 + 352, ctx.r17.u8);
63965: loc_823F85C4:

=== DIRECT CALL to sub_8245D9A0 in sub_823F82A0 harmonyrecomp_recomp.17.cpp:64657 (lines 64612-64702) ===
64612: 	ctx.r11.u64 = ctx.r3.u32 & 0xFFFF;
64613: 	// lwzx r10,r9,r10
64614: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r10.u32);
64615: 	// add. r30,r10,r11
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
64661: 	ctx.f0.f64 = double(temp.f32);
64662: 	// fctiwz f0,f0
64663: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
64664: 	// stfd f0,80(r1)
64665: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
64666: 	// lwz r11,84(r1)
64667: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
64668: 	// add r11,r11,r30
64669: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r30.u64;
64670: 	// addi r3,r1,352
64671: 	ctx.r3.s64 = ctx.r1.s64 + 352;
64672: 	// mulli r4,r11,10
64673: 	ctx.r4.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(10));
64674: 	// bl 0x823fecf0
64675: 	ctx.lr = 0x823F8AC0;
64676: 	sub_823FECF0(ctx, base);
64677: 	// b 0x823f8aec
64678: 	goto loc_823F8AEC;
64679: loc_823F8AC4:
64680: 	// lwz r11,-31488(r18)
64681: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r18.u32 + -31488);
64682: 	// ld r10,-31484(r19)
64683: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r19.u32 + -31484);
64684: 	// stw r11,96(r1)
64685: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r11.u32);
64686: 	// std r10,352(r1)
64687: 	REX_STORE_U64(ctx.r1.u32 + 352, ctx.r10.u64);
64688: 	// b 0x823f8aec
64689: 	goto loc_823F8AEC;
64690: loc_823F8AD8:
64691: 	// mr r4,r21
64692: 	ctx.r4.u64 = ctx.r21.u64;
64693: 	// addi r3,r1,96
64694: 	ctx.r3.s64 = ctx.r1.s64 + 96;
64695: 	// li r5,9
64696: 	ctx.r5.s64 = 9;
64697: 	// bl 0x827567d0
64698: 	ctx.lr = 0x823F8AE8;
64699: 	rexcrt_memcpy(ctx, base);
64700: 	// stb r17,352(r1)
64701: 	REX_STORE_U8(ctx.r1.u32 + 352, ctx.r17.u8);
64702: loc_823F8AEC:

=== DIRECT CALL to sub_8245D9A0 in sub_823F8DC8 harmonyrecomp_recomp.17.cpp:65177 (lines 65132-65222) ===
65132: 	ea = -480 + ctx.r1.u32;
65133: 	REX_STORE_U32(ea, ctx.r1.u32);
65134: 	ctx.r1.u32 = ea;
65135: 	// mr r29,r3
65136: 	ctx.r29.u64 = ctx.r3.u64;
65137: 	// mr r3,r5
65138: 	ctx.r3.u64 = ctx.r5.u64;
65139: 	// mr r28,r4
65140: 	ctx.r28.u64 = ctx.r4.u64;
65141: 	// mr r31,r5
65142: 	ctx.r31.u64 = ctx.r5.u64;
65143: 	// mr r30,r6
65144: 	ctx.r30.u64 = ctx.r6.u64;
65145: 	// bl 0x823f9370
65146: 	ctx.lr = 0x823F8DEC;
65147: 	sub_823F9370(ctx, base);
65148: 	// clrlwi. r11,r3,24
65149: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
65150: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
65151: 	// beq 0x823f8ea0
65152: 	if (ctx.cr0.eq) goto loc_823F8EA0;
65153: 	// lis r11,-32227
65154: 	ctx.r11.s64 = -2112028672;
65155: 	// rlwinm r10,r31,18,14,29
65156: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r31.u32 | (ctx.r31.u64 << 32), 18) & 0x3FFFC;
65157: 	// addi r9,r11,18552
65158: 	ctx.r9.s64 = ctx.r11.s64 + 18552;
65159: 	// clrlwi r11,r31,16
65160: 	ctx.r11.u64 = ctx.r31.u32 & 0xFFFF;
65161: 	// lwzx r10,r10,r9
65162: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r9.u32);
65163: 	// add. r11,r10,r11
65164: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
65165: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
65166: 	// beq 0x823f8ea0
65167: 	if (ctx.cr0.eq) goto loc_823F8EA0;
65168: 	// bl 0x82223348
65169: 	ctx.lr = 0x823F8E14;
65170: 	sub_82223348(ctx, base);
65171: 	// addi r4,r1,112
65172: 	ctx.r4.s64 = ctx.r1.s64 + 112;
65173: 	// lbz r3,4033(r3)
65174: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
65175: 	// bl 0x8245d9a0
65176: 	ctx.lr = 0x823F8E20;
65177: 	sub_8245D9A0(ctx, base);
65178: 	// li r11,100
65179: 	ctx.r11.s64 = 100;
65180: 	// lfs f0,156(r1)
65181: 	ctx.fpscr.disableFlushMode();
65182: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 156);
65183: 	ctx.f0.f64 = double(temp.f32);
65184: 	// li r9,1000
65185: 	ctx.r9.s64 = 1000;
65186: 	// stw r11,80(r1)
65187: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
65188: 	// li r11,3000
65189: 	ctx.r11.s64 = 3000;
65190: 	// fctiwz f0,f0
65191: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
65192: 	// stfd f0,96(r1)
65193: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
65194: 	// stw r11,92(r1)
65195: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r11.u32);
65196: 	// li r10,300
65197: 	ctx.r10.s64 = 300;
65198: 	// lwz r11,100(r1)
65199: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
65200: 	// add r11,r11,r30
65201: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r30.u64;
65202: 	// stw r9,88(r1)
65203: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r9.u32);
65204: 	// mulli r9,r11,10
65205: 	ctx.r9.s64 = static_cast<int64_t>(ctx.r11.u64 * static_cast<uint64_t>(10));
65206: 	// stw r10,84(r1)
65207: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r10.u32);
65208: 	// cmpwi cr6,r9,0
65209: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
65210: 	// bgt cr6,0x823f8e68
65211: 	if (ctx.cr6.gt) goto loc_823F8E68;
65212: 	// li r6,0
65213: 	ctx.r6.s64 = 0;
65214: 	// b 0x823f8e90
65215: 	goto loc_823F8E90;
65216: loc_823F8E68:
65217: 	// li r11,0
65218: 	ctx.r11.s64 = 0;
65219: 	// addi r10,r1,80
65220: 	ctx.r10.s64 = ctx.r1.s64 + 80;
65221: loc_823F8E70:
65222: 	// lwz r8,0(r10)

=== DIRECT CALL to sub_8245D9A0 in sub_823FEB30 harmonyrecomp_recomp.18.cpp:3800 (lines 3755-3845) ===
3755: 	// lwz r11,8(r11)
3756: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
3757: 	// mtctr r11
3758: 	ctx.ctr.u64 = ctx.r11.u64;
3759: 	// bctrl 
3760: 	ctx.lr = 0x823FEB1C;
3761: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
3762: 	// addi r31,r31,1
3763: 	ctx.r31.s64 = ctx.r31.s64 + 1;
3764: 	// cmpwi cr6,r31,12
3765: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 12, ctx.xer);
3766: 	// blt cr6,0x823feac8
3767: 	if (ctx.cr6.lt) goto loc_823FEAC8;
3768: 	// addi r1,r1,384
3769: 	ctx.r1.s64 = ctx.r1.s64 + 384;
3770: 	// b 0x82756708
3771: 	__restgprlr_28(ctx, base);
3772: 	return;
3773: }
3774: 
3775: DEFINE_REX_FUNC(sub_823FEB30) {
3776: 	REX_FUNC_PROLOGUE();
3777: 	PPCRegister temp{};
3778: 	uint32_t ea{};
3779: 	// mflr r12
3780: 	ctx.r12.u64 = ctx.lr;
3781: 	// stw r12,-8(r1)
3782: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
3783: 	// std r31,-16(r1)
3784: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
3785: 	// stwu r1,-752(r1)
3786: 	ea = -752 + ctx.r1.u32;
3787: 	REX_STORE_U32(ea, ctx.r1.u32);
3788: 	ctx.r1.u32 = ea;
3789: 	// mr r31,r3
3790: 	ctx.r31.u64 = ctx.r3.u64;
3791: 	// bl 0x82223348
3792: 	ctx.lr = 0x823FEB48;
3793: 	sub_82223348(ctx, base);
3794: 	// addi r4,r1,96
3795: 	ctx.r4.s64 = ctx.r1.s64 + 96;
3796: 	// lbz r3,4033(r3)
3797: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
3798: 	// bl 0x8245d9a0
3799: 	ctx.lr = 0x823FEB54;
3800: 	sub_8245D9A0(ctx, base);
3801: 	// bl 0x82223348
3802: 	ctx.lr = 0x823FEB58;
3803: 	sub_82223348(ctx, base);
3804: 	// addi r4,r1,416
3805: 	ctx.r4.s64 = ctx.r1.s64 + 416;
3806: 	// lbz r3,4033(r3)
3807: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
3808: 	// bl 0x8245d9a0
3809: 	ctx.lr = 0x823FEB64;
3810: 	sub_8245D9A0(ctx, base);
3811: 	// lfs f0,292(r1)
3812: 	ctx.fpscr.disableFlushMode();
3813: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 292);
3814: 	ctx.f0.f64 = double(temp.f32);
3815: 	// fctiwz f0,f0
3816: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
3817: 	// stfd f0,80(r1)
3818: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
3819: 	// lwz r11,84(r1)
3820: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
3821: 	// cmpwi cr6,r11,0
3822: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3823: 	// lfs f0,460(r1)
3824: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 460);
3825: 	ctx.f0.f64 = double(temp.f32);
3826: 	// fctiwz f0,f0
3827: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
3828: 	// stfd f0,80(r1)
3829: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
3830: 	// lwz r10,84(r1)
3831: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
3832: 	// add r10,r10,r31
3833: 	ctx.r10.u64 = ctx.r10.u64 + ctx.r31.u64;
3834: 	// extsw r10,r10
3835: 	ctx.r10.s64 = ctx.r10.s32;
3836: 	// std r10,80(r1)
3837: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
3838: 	// lfd f0,80(r1)
3839: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
3840: 	// fcfid f0,f0
3841: 	ctx.f0.f64 = double(ctx.f0.s64);
3842: 	// frsp f0,f0
3843: 	ctx.f0.f64 = double(float(ctx.f0.f64));
3844: 	// ble cr6,0x823febe4
3845: 	if (!ctx.cr6.gt) goto loc_823FEBE4;

=== DIRECT CALL to sub_8245D9A0 in sub_823FEB30 harmonyrecomp_recomp.18.cpp:3810 (lines 3765-3855) ===
3765: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 12, ctx.xer);
3766: 	// blt cr6,0x823feac8
3767: 	if (ctx.cr6.lt) goto loc_823FEAC8;
3768: 	// addi r1,r1,384
3769: 	ctx.r1.s64 = ctx.r1.s64 + 384;
3770: 	// b 0x82756708
3771: 	__restgprlr_28(ctx, base);
3772: 	return;
3773: }
3774: 
3775: DEFINE_REX_FUNC(sub_823FEB30) {
3776: 	REX_FUNC_PROLOGUE();
3777: 	PPCRegister temp{};
3778: 	uint32_t ea{};
3779: 	// mflr r12
3780: 	ctx.r12.u64 = ctx.lr;
3781: 	// stw r12,-8(r1)
3782: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
3783: 	// std r31,-16(r1)
3784: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
3785: 	// stwu r1,-752(r1)
3786: 	ea = -752 + ctx.r1.u32;
3787: 	REX_STORE_U32(ea, ctx.r1.u32);
3788: 	ctx.r1.u32 = ea;
3789: 	// mr r31,r3
3790: 	ctx.r31.u64 = ctx.r3.u64;
3791: 	// bl 0x82223348
3792: 	ctx.lr = 0x823FEB48;
3793: 	sub_82223348(ctx, base);
3794: 	// addi r4,r1,96
3795: 	ctx.r4.s64 = ctx.r1.s64 + 96;
3796: 	// lbz r3,4033(r3)
3797: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
3798: 	// bl 0x8245d9a0
3799: 	ctx.lr = 0x823FEB54;
3800: 	sub_8245D9A0(ctx, base);
3801: 	// bl 0x82223348
3802: 	ctx.lr = 0x823FEB58;
3803: 	sub_82223348(ctx, base);
3804: 	// addi r4,r1,416
3805: 	ctx.r4.s64 = ctx.r1.s64 + 416;
3806: 	// lbz r3,4033(r3)
3807: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
3808: 	// bl 0x8245d9a0
3809: 	ctx.lr = 0x823FEB64;
3810: 	sub_8245D9A0(ctx, base);
3811: 	// lfs f0,292(r1)
3812: 	ctx.fpscr.disableFlushMode();
3813: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 292);
3814: 	ctx.f0.f64 = double(temp.f32);
3815: 	// fctiwz f0,f0
3816: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
3817: 	// stfd f0,80(r1)
3818: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
3819: 	// lwz r11,84(r1)
3820: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
3821: 	// cmpwi cr6,r11,0
3822: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3823: 	// lfs f0,460(r1)
3824: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 460);
3825: 	ctx.f0.f64 = double(temp.f32);
3826: 	// fctiwz f0,f0
3827: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
3828: 	// stfd f0,80(r1)
3829: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
3830: 	// lwz r10,84(r1)
3831: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
3832: 	// add r10,r10,r31
3833: 	ctx.r10.u64 = ctx.r10.u64 + ctx.r31.u64;
3834: 	// extsw r10,r10
3835: 	ctx.r10.s64 = ctx.r10.s32;
3836: 	// std r10,80(r1)
3837: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
3838: 	// lfd f0,80(r1)
3839: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
3840: 	// fcfid f0,f0
3841: 	ctx.f0.f64 = double(ctx.f0.s64);
3842: 	// frsp f0,f0
3843: 	ctx.f0.f64 = double(float(ctx.f0.f64));
3844: 	// ble cr6,0x823febe4
3845: 	if (!ctx.cr6.gt) goto loc_823FEBE4;
3846: 	// mtctr r11
3847: 	ctx.ctr.u64 = ctx.r11.u64;
3848: 	// lis r11,-32226
3849: 	ctx.r11.s64 = -2111963136;
3850: 	// lis r10,-32228
3851: 	ctx.r10.s64 = -2112094208;
3852: 	// lfs f13,-30976(r11)
3853: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -30976);
3854: 	ctx.f13.f64 = double(temp.f32);
3855: 	// lfs f12,26568(r10)

=== DIRECT CALL to sub_8245D9A0 in sub_823FEC10 harmonyrecomp_recomp.18.cpp:3935 (lines 3890-3980) ===
3890: 	// fmuls f0,f0,f13
3891: 	ctx.f0.f64 = double(float(ctx.f0.f64 * ctx.f13.f64));
3892: 	// fctiwz f0,f0
3893: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
3894: 	// stfd f0,88(r1)
3895: 	REX_STORE_U64(ctx.r1.u32 + 88, ctx.f0.u64);
3896: 	// lwz r3,92(r1)
3897: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 92);
3898: 	// addi r1,r1,752
3899: 	ctx.r1.s64 = ctx.r1.s64 + 752;
3900: 	// lwz r12,-8(r1)
3901: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
3902: 	// mtlr r12
3903: 	ctx.lr = ctx.r12.u64;
3904: 	// ld r31,-16(r1)
3905: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
3906: 	// blr 
3907: 	return;
3908: }
3909: 
3910: DEFINE_REX_FUNC(sub_823FEC10) {
3911: 	REX_FUNC_PROLOGUE();
3912: 	PPCRegister temp{};
3913: 	uint32_t ea{};
3914: 	// mflr r12
3915: 	ctx.r12.u64 = ctx.lr;
3916: 	// stw r12,-8(r1)
3917: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
3918: 	// std r31,-16(r1)
3919: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
3920: 	// stwu r1,-752(r1)
3921: 	ea = -752 + ctx.r1.u32;
3922: 	REX_STORE_U32(ea, ctx.r1.u32);
3923: 	ctx.r1.u32 = ea;
3924: 	// mr r31,r3
3925: 	ctx.r31.u64 = ctx.r3.u64;
3926: 	// bl 0x82223348
3927: 	ctx.lr = 0x823FEC28;
3928: 	sub_82223348(ctx, base);
3929: 	// addi r4,r1,96
3930: 	ctx.r4.s64 = ctx.r1.s64 + 96;
3931: 	// lbz r3,4033(r3)
3932: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
3933: 	// bl 0x8245d9a0
3934: 	ctx.lr = 0x823FEC34;
3935: 	sub_8245D9A0(ctx, base);
3936: 	// bl 0x82223348
3937: 	ctx.lr = 0x823FEC38;
3938: 	sub_82223348(ctx, base);
3939: 	// addi r4,r1,416
3940: 	ctx.r4.s64 = ctx.r1.s64 + 416;
3941: 	// lbz r3,4033(r3)
3942: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
3943: 	// bl 0x8245d9a0
3944: 	ctx.lr = 0x823FEC44;
3945: 	sub_8245D9A0(ctx, base);
3946: 	// lfs f0,276(r1)
3947: 	ctx.fpscr.disableFlushMode();
3948: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 276);
3949: 	ctx.f0.f64 = double(temp.f32);
3950: 	// fctiwz f0,f0
3951: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
3952: 	// stfd f0,80(r1)
3953: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
3954: 	// lwz r11,84(r1)
3955: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
3956: 	// cmpwi cr6,r11,0
3957: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3958: 	// lfs f0,460(r1)
3959: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 460);
3960: 	ctx.f0.f64 = double(temp.f32);
3961: 	// fctiwz f0,f0
3962: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
3963: 	// stfd f0,80(r1)
3964: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
3965: 	// lwz r10,84(r1)
3966: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
3967: 	// add r10,r10,r31
3968: 	ctx.r10.u64 = ctx.r10.u64 + ctx.r31.u64;
3969: 	// extsw r10,r10
3970: 	ctx.r10.s64 = ctx.r10.s32;
3971: 	// std r10,80(r1)
3972: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
3973: 	// lfd f0,80(r1)
3974: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
3975: 	// fcfid f0,f0
3976: 	ctx.f0.f64 = double(ctx.f0.s64);
3977: 	// frsp f0,f0
3978: 	ctx.f0.f64 = double(float(ctx.f0.f64));
3979: 	// ble cr6,0x823fecc4
3980: 	if (!ctx.cr6.gt) goto loc_823FECC4;

=== DIRECT CALL to sub_8245D9A0 in sub_823FEC10 harmonyrecomp_recomp.18.cpp:3945 (lines 3900-3990) ===
3900: 	// lwz r12,-8(r1)
3901: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
3902: 	// mtlr r12
3903: 	ctx.lr = ctx.r12.u64;
3904: 	// ld r31,-16(r1)
3905: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
3906: 	// blr 
3907: 	return;
3908: }
3909: 
3910: DEFINE_REX_FUNC(sub_823FEC10) {
3911: 	REX_FUNC_PROLOGUE();
3912: 	PPCRegister temp{};
3913: 	uint32_t ea{};
3914: 	// mflr r12
3915: 	ctx.r12.u64 = ctx.lr;
3916: 	// stw r12,-8(r1)
3917: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
3918: 	// std r31,-16(r1)
3919: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
3920: 	// stwu r1,-752(r1)
3921: 	ea = -752 + ctx.r1.u32;
3922: 	REX_STORE_U32(ea, ctx.r1.u32);
3923: 	ctx.r1.u32 = ea;
3924: 	// mr r31,r3
3925: 	ctx.r31.u64 = ctx.r3.u64;
3926: 	// bl 0x82223348
3927: 	ctx.lr = 0x823FEC28;
3928: 	sub_82223348(ctx, base);
3929: 	// addi r4,r1,96
3930: 	ctx.r4.s64 = ctx.r1.s64 + 96;
3931: 	// lbz r3,4033(r3)
3932: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
3933: 	// bl 0x8245d9a0
3934: 	ctx.lr = 0x823FEC34;
3935: 	sub_8245D9A0(ctx, base);
3936: 	// bl 0x82223348
3937: 	ctx.lr = 0x823FEC38;
3938: 	sub_82223348(ctx, base);
3939: 	// addi r4,r1,416
3940: 	ctx.r4.s64 = ctx.r1.s64 + 416;
3941: 	// lbz r3,4033(r3)
3942: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
3943: 	// bl 0x8245d9a0
3944: 	ctx.lr = 0x823FEC44;
3945: 	sub_8245D9A0(ctx, base);
3946: 	// lfs f0,276(r1)
3947: 	ctx.fpscr.disableFlushMode();
3948: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 276);
3949: 	ctx.f0.f64 = double(temp.f32);
3950: 	// fctiwz f0,f0
3951: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
3952: 	// stfd f0,80(r1)
3953: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
3954: 	// lwz r11,84(r1)
3955: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
3956: 	// cmpwi cr6,r11,0
3957: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
3958: 	// lfs f0,460(r1)
3959: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 460);
3960: 	ctx.f0.f64 = double(temp.f32);
3961: 	// fctiwz f0,f0
3962: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
3963: 	// stfd f0,80(r1)
3964: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
3965: 	// lwz r10,84(r1)
3966: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
3967: 	// add r10,r10,r31
3968: 	ctx.r10.u64 = ctx.r10.u64 + ctx.r31.u64;
3969: 	// extsw r10,r10
3970: 	ctx.r10.s64 = ctx.r10.s32;
3971: 	// std r10,80(r1)
3972: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
3973: 	// lfd f0,80(r1)
3974: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
3975: 	// fcfid f0,f0
3976: 	ctx.f0.f64 = double(ctx.f0.s64);
3977: 	// frsp f0,f0
3978: 	ctx.f0.f64 = double(float(ctx.f0.f64));
3979: 	// ble cr6,0x823fecc4
3980: 	if (!ctx.cr6.gt) goto loc_823FECC4;
3981: 	// mtctr r11
3982: 	ctx.ctr.u64 = ctx.r11.u64;
3983: 	// lis r11,-32226
3984: 	ctx.r11.s64 = -2111963136;
3985: 	// lis r10,-32228
3986: 	ctx.r10.s64 = -2112094208;
3987: 	// lfs f13,-30976(r11)
3988: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -30976);
3989: 	ctx.f13.f64 = double(temp.f32);
3990: 	// lfs f12,26568(r10)

=== DIRECT CALL to sub_8245AD10 in sub_8244ECE0 harmonyrecomp_recomp.20.cpp:47316 (lines 47271-47361) ===
47271: 	ctx.r1.u32 = ea;
47272: 	// mr r31,r3
47273: 	ctx.r31.u64 = ctx.r3.u64;
47274: 	// lwz r3,2340(r3)
47275: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 2340);
47276: 	// mr r29,r4
47277: 	ctx.r29.u64 = ctx.r4.u64;
47278: 	// clrlwi r30,r4,24
47279: 	ctx.r30.u64 = ctx.r4.u32 & 0xFF;
47280: 	// lwz r11,0(r3)
47281: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47282: 	// lwz r11,168(r11)
47283: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
47284: 	// mtctr r11
47285: 	ctx.ctr.u64 = ctx.r11.u64;
47286: 	// bctrl 
47287: 	ctx.lr = 0x8244ED0C;
47288: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47289: 	// clrlwi r11,r3,24
47290: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
47291: 	// cmplw cr6,r30,r11
47292: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r11.u32, ctx.xer);
47293: 	// beq cr6,0x8244ee0c
47294: 	if (ctx.cr6.eq) goto loc_8244EE0C;
47295: 	// cmplwi cr6,r30,0
47296: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
47297: 	// beq cr6,0x8244ed60
47298: 	if (ctx.cr6.eq) goto loc_8244ED60;
47299: 	// lwz r11,52(r31)
47300: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 52);
47301: 	// addi r3,r1,112
47302: 	ctx.r3.s64 = ctx.r1.s64 + 112;
47303: 	// lwz r30,2504(r31)
47304: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 2504);
47305: 	// stw r11,44(r31)
47306: 	REX_STORE_U32(ctx.r31.u32 + 44, ctx.r11.u32);
47307: 	// bl 0x82459d78
47308: 	ctx.lr = 0x8244ED34;
47309: 	sub_82459D78(ctx, base);
47310: 	// addi r4,r1,112
47311: 	ctx.r4.s64 = ctx.r1.s64 + 112;
47312: 	// mr r3,r30
47313: 	ctx.r3.u64 = ctx.r30.u64;
47314: 	// bl 0x8245ad10
47315: 	ctx.lr = 0x8244ED40;
47316: 	sub_8245AD10(ctx, base);
47317: 	// lis r11,-32228
47318: 	ctx.r11.s64 = -2112094208;
47319: 	// lwz r3,2340(r31)
47320: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
47321: 	// lfs f1,17508(r11)
47322: 	ctx.fpscr.disableFlushMode();
47323: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 17508);
47324: 	ctx.f1.f64 = double(temp.f32);
47325: 	// lwz r11,0(r3)
47326: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47327: 	// lwz r11,84(r11)
47328: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
47329: 	// mtctr r11
47330: 	ctx.ctr.u64 = ctx.r11.u64;
47331: 	// bctrl 
47332: 	ctx.lr = 0x8244ED5C;
47333: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47334: 	// b 0x8244edbc
47335: 	goto loc_8244EDBC;
47336: loc_8244ED60:
47337: 	// lwz r3,2340(r31)
47338: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
47339: 	// cmplwi cr6,r3,0
47340: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
47341: 	// beq cr6,0x8244ed7c
47342: 	if (ctx.cr6.eq) goto loc_8244ED7C;
47343: 	// lwz r11,0(r3)
47344: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47345: 	// lwz r11,576(r11)
47346: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
47347: 	// mtctr r11
47348: 	ctx.ctr.u64 = ctx.r11.u64;
47349: 	// bctrl 
47350: 	ctx.lr = 0x8244ED7C;
47351: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47352: loc_8244ED7C:
47353: 	// addi r4,r1,80
47354: 	ctx.r4.s64 = ctx.r1.s64 + 80;
47355: 	// bl 0x8245c6e8
47356: 	ctx.lr = 0x8244ED84;
47357: 	sub_8245C6E8(ctx, base);
47358: 	// bl 0x8245ce90
47359: 	ctx.lr = 0x8244ED88;
47360: 	sub_8245CE90(ctx, base);
47361: 	// lwz r11,48(r31)

=== DIRECT CALL to sub_8245ABE8 in sub_8244ECE0 harmonyrecomp_recomp.20.cpp:47369 (lines 47324-47414) ===
47324: 	ctx.f1.f64 = double(temp.f32);
47325: 	// lwz r11,0(r3)
47326: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47327: 	// lwz r11,84(r11)
47328: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
47329: 	// mtctr r11
47330: 	ctx.ctr.u64 = ctx.r11.u64;
47331: 	// bctrl 
47332: 	ctx.lr = 0x8244ED5C;
47333: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47334: 	// b 0x8244edbc
47335: 	goto loc_8244EDBC;
47336: loc_8244ED60:
47337: 	// lwz r3,2340(r31)
47338: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
47339: 	// cmplwi cr6,r3,0
47340: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
47341: 	// beq cr6,0x8244ed7c
47342: 	if (ctx.cr6.eq) goto loc_8244ED7C;
47343: 	// lwz r11,0(r3)
47344: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47345: 	// lwz r11,576(r11)
47346: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
47347: 	// mtctr r11
47348: 	ctx.ctr.u64 = ctx.r11.u64;
47349: 	// bctrl 
47350: 	ctx.lr = 0x8244ED7C;
47351: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47352: loc_8244ED7C:
47353: 	// addi r4,r1,80
47354: 	ctx.r4.s64 = ctx.r1.s64 + 80;
47355: 	// bl 0x8245c6e8
47356: 	ctx.lr = 0x8244ED84;
47357: 	sub_8245C6E8(ctx, base);
47358: 	// bl 0x8245ce90
47359: 	ctx.lr = 0x8244ED88;
47360: 	sub_8245CE90(ctx, base);
47361: 	// lwz r11,48(r31)
47362: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 48);
47363: 	// lwz r3,2504(r31)
47364: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2504);
47365: 	// stw r11,44(r31)
47366: 	REX_STORE_U32(ctx.r31.u32 + 44, ctx.r11.u32);
47367: 	// bl 0x8245abe8
47368: 	ctx.lr = 0x8244ED98;
47369: 	sub_8245ABE8(ctx, base);
47370: 	// lwz r3,2340(r31)
47371: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
47372: 	// lfs f1,80(r1)
47373: 	ctx.fpscr.disableFlushMode();
47374: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
47375: 	ctx.f1.f64 = double(temp.f32);
47376: 	// lwz r11,0(r3)
47377: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47378: 	// lwz r11,84(r11)
47379: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 84);
47380: 	// mtctr r11
47381: 	ctx.ctr.u64 = ctx.r11.u64;
47382: 	// bctrl 
47383: 	ctx.lr = 0x8244EDB0;
47384: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47385: 	// lis r11,-32240
47386: 	ctx.r11.s64 = -2112880640;
47387: 	// lfs f0,12252(r11)
47388: 	ctx.fpscr.disableFlushMode();
47389: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12252);
47390: 	ctx.f0.f64 = double(temp.f32);
47391: 	// stfs f0,2860(r31)
47392: 	temp.f32 = float(ctx.f0.f64);
47393: 	REX_STORE_U32(ctx.r31.u32 + 2860, temp.u32);
47394: loc_8244EDBC:
47395: 	// lwz r3,2340(r31)
47396: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
47397: 	// lwz r11,0(r3)
47398: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47399: 	// lwz r11,696(r11)
47400: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 696);
47401: 	// mtctr r11
47402: 	ctx.ctr.u64 = ctx.r11.u64;
47403: 	// bctrl 
47404: 	ctx.lr = 0x8244EDD0;
47405: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47406: 	// lwz r3,2340(r31)
47407: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
47408: 	// lwz r11,0(r3)
47409: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47410: 	// lwz r11,72(r11)
47411: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 72);
47412: 	// mtctr r11
47413: 	ctx.ctr.u64 = ctx.r11.u64;
47414: 	// bctrl 

=== DIRECT CALL to sub_8245ABE8 in sub_8244ECE0 harmonyrecomp_recomp.20.cpp:47439 (lines 47394-47484) ===
47394: loc_8244EDBC:
47395: 	// lwz r3,2340(r31)
47396: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
47397: 	// lwz r11,0(r3)
47398: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47399: 	// lwz r11,696(r11)
47400: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 696);
47401: 	// mtctr r11
47402: 	ctx.ctr.u64 = ctx.r11.u64;
47403: 	// bctrl 
47404: 	ctx.lr = 0x8244EDD0;
47405: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47406: 	// lwz r3,2340(r31)
47407: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
47408: 	// lwz r11,0(r3)
47409: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47410: 	// lwz r11,72(r11)
47411: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 72);
47412: 	// mtctr r11
47413: 	ctx.ctr.u64 = ctx.r11.u64;
47414: 	// bctrl 
47415: 	ctx.lr = 0x8244EDE4;
47416: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47417: 	// mr r3,r31
47418: 	ctx.r3.u64 = ctx.r31.u64;
47419: 	// bl 0x8244e488
47420: 	ctx.lr = 0x8244EDEC;
47421: 	sub_8244E488(ctx, base);
47422: 	// lwz r3,2340(r31)
47423: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
47424: 	// mr r4,r29
47425: 	ctx.r4.u64 = ctx.r29.u64;
47426: 	// lwz r11,0(r3)
47427: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
47428: 	// lwz r11,164(r11)
47429: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 164);
47430: 	// mtctr r11
47431: 	ctx.ctr.u64 = ctx.r11.u64;
47432: 	// bctrl 
47433: 	ctx.lr = 0x8244EE04;
47434: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
47435: 	// lwz r3,2504(r31)
47436: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2504);
47437: 	// bl 0x8245abe8
47438: 	ctx.lr = 0x8244EE0C;
47439: 	sub_8245ABE8(ctx, base);
47440: loc_8244EE0C:
47441: 	// addi r1,r1,464
47442: 	ctx.r1.s64 = ctx.r1.s64 + 464;
47443: 	// b 0x8275670c
47444: 	__restgprlr_29(ctx, base);
47445: 	return;
47446: }
47447: 
47448: DEFINE_REX_FUNC(sub_8244EE18) {
47449: 	REX_FUNC_PROLOGUE();
47450: 	PPCRegister temp{};
47451: 	uint32_t ea{};
47452: 	// mflr r12
47453: 	ctx.r12.u64 = ctx.lr;
47454: 	// bl 0x827566b4
47455: 	ctx.lr = 0x8244EE20;
47456: 	__savegprlr_27(ctx, base);
47457: 	// stfd f31,-56(r1)
47458: 	ctx.fpscr.disableFlushMode();
47459: 	REX_STORE_U64(ctx.r1.u32 + -56, ctx.f31.u64);
47460: 	// stwu r1,-144(r1)
47461: 	ea = -144 + ctx.r1.u32;
47462: 	REX_STORE_U32(ea, ctx.r1.u32);
47463: 	ctx.r1.u32 = ea;
47464: 	// lis r11,-32240
47465: 	ctx.r11.s64 = -2112880640;
47466: 	// li r27,0
47467: 	ctx.r27.s64 = 0;
47468: 	// addi r30,r11,14392
47469: 	ctx.r30.s64 = ctx.r11.s64 + 14392;
47470: 	// stw r27,4(r5)
47471: 	REX_STORE_U32(ctx.r5.u32 + 4, ctx.r27.u32);
47472: 	// mr r29,r3
47473: 	ctx.r29.u64 = ctx.r3.u64;
47474: 	// lwz r11,2340(r3)
47475: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 2340);
47476: 	// mr r28,r4
47477: 	ctx.r28.u64 = ctx.r4.u64;
47478: 	// mr r31,r5
47479: 	ctx.r31.u64 = ctx.r5.u64;
47480: 	// cmplwi cr6,r11,0
47481: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
47482: 	// lfs f31,-1908(r30)
47483: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + -1908);
47484: 	ctx.f31.f64 = double(temp.f32);

=== DIRECT CALL to sub_8245ABE8 in sub_8245A400 harmonyrecomp_recomp.21.cpp:5627 (lines 5582-5672) ===
5582: 	// bne cr6,0x8245a77c
5583: 	if (!ctx.cr6.eq) goto loc_8245A77C;
5584: 	// li r31,0
5585: 	ctx.r31.s64 = 0;
5586: 	// b 0x8245a794
5587: 	goto loc_8245A794;
5588: loc_8245A77C:
5589: 	// lwz r3,2340(r24)
5590: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r24.u32 + 2340);
5591: 	// lwz r11,0(r3)
5592: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
5593: 	// lwz r11,576(r11)
5594: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
5595: 	// mtctr r11
5596: 	ctx.ctr.u64 = ctx.r11.u64;
5597: 	// bctrl 
5598: 	ctx.lr = 0x8245A790;
5599: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
5600: 	// mr r31,r3
5601: 	ctx.r31.u64 = ctx.r3.u64;
5602: loc_8245A794:
5603: 	// bl 0x82223348
5604: 	ctx.lr = 0x8245A798;
5605: 	sub_82223348(ctx, base);
5606: 	// addi r3,r3,4120
5607: 	ctx.r3.s64 = ctx.r3.s64 + 4120;
5608: 	// mr r6,r26
5609: 	ctx.r6.u64 = ctx.r26.u64;
5610: 	// mr r5,r25
5611: 	ctx.r5.u64 = ctx.r25.u64;
5612: 	// mr r4,r31
5613: 	ctx.r4.u64 = ctx.r31.u64;
5614: 	// bl 0x82224948
5615: 	ctx.lr = 0x8245A7AC;
5616: 	sub_82224948(ctx, base);
5617: 	// clrlwi. r11,r3,24
5618: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
5619: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
5620: 	// beq 0x8245a7c4
5621: 	if (ctx.cr0.eq) goto loc_8245A7C4;
5622: loc_8245A7B4:
5623: 	// mr r3,r27
5624: 	ctx.r3.u64 = ctx.r27.u64;
5625: 	// bl 0x8245abe8
5626: 	ctx.lr = 0x8245A7BC;
5627: 	sub_8245ABE8(ctx, base);
5628: 	// li r3,1
5629: 	ctx.r3.s64 = 1;
5630: 	// b 0x8245a7c8
5631: 	goto loc_8245A7C8;
5632: loc_8245A7C4:
5633: 	// li r3,0
5634: 	ctx.r3.s64 = 0;
5635: loc_8245A7C8:
5636: 	// addi r1,r1,160
5637: 	ctx.r1.s64 = ctx.r1.s64 + 160;
5638: 	// b 0x827566f8
5639: 	__restgprlr_24(ctx, base);
5640: 	return;
5641: }
5642: 
5643: DEFINE_REX_FUNC(sub_8245A7D0) {
5644: 	REX_FUNC_PROLOGUE();
5645: 	uint32_t ea{};
5646: 	// mflr r12
5647: 	ctx.r12.u64 = ctx.lr;
5648: 	// bl 0x827566a0
5649: 	ctx.lr = 0x8245A7D8;
5650: 	__savegprlr_22(ctx, base);
5651: 	// stwu r1,-176(r1)
5652: 	ea = -176 + ctx.r1.u32;
5653: 	REX_STORE_U32(ea, ctx.r1.u32);
5654: 	ctx.r1.u32 = ea;
5655: 	// mr r27,r3
5656: 	ctx.r27.u64 = ctx.r3.u64;
5657: 	// mr r24,r4
5658: 	ctx.r24.u64 = ctx.r4.u64;
5659: 	// li r22,0
5660: 	ctx.r22.s64 = 0;
5661: 	// cmpwi cr6,r4,-1
5662: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, -1, ctx.xer);
5663: 	// bne cr6,0x8245a7f8
5664: 	if (!ctx.cr6.eq) goto loc_8245A7F8;
5665: 	// mr r29,r22
5666: 	ctx.r29.u64 = ctx.r22.u64;
5667: 	// b 0x8245a800
5668: 	goto loc_8245A800;
5669: loc_8245A7F8:
5670: 	// rlwinm r11,r24,2,0,29
5671: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r24.u32 | (ctx.r24.u64 << 32), 2) & 0xFFFFFFFC;
5672: 	// lwzx r29,r11,r27

=== DIRECT CALL to sub_8245ABE8 in sub_8245A7D0 harmonyrecomp_recomp.21.cpp:6030 (lines 5985-6075) ===
5985: 	// lwzx r31,r25,r28
5986: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r25.u32 + ctx.r28.u32);
5987: loc_8245AA34:
5988: 	// lwz r11,2340(r26)
5989: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 2340);
5990: 	// cmplwi cr6,r11,0
5991: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
5992: 	// beq cr6,0x8245aa54
5993: 	if (ctx.cr6.eq) goto loc_8245AA54;
5994: 	// rotlwi r3,r11,0
5995: 	ctx.r3.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
5996: 	// lwz r11,0(r3)
5997: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
5998: 	// lwz r11,576(r11)
5999: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
6000: 	// mtctr r11
6001: 	ctx.ctr.u64 = ctx.r11.u64;
6002: 	// bctrl 
6003: 	ctx.lr = 0x8245AA54;
6004: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6005: loc_8245AA54:
6006: 	// li r7,0
6007: 	ctx.r7.s64 = 0;
6008: 	// lwz r3,2544(r26)
6009: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r26.u32 + 2544);
6010: 	// li r6,1
6011: 	ctx.r6.s64 = 1;
6012: 	// li r5,121
6013: 	ctx.r5.s64 = 121;
6014: 	// li r4,1
6015: 	ctx.r4.s64 = 1;
6016: 	// bl 0x8246c4b0
6017: 	ctx.lr = 0x8245AA6C;
6018: 	sub_8246C4B0(ctx, base);
6019: 	// addi r11,r31,20
6020: 	ctx.r11.s64 = ctx.r31.s64 + 20;
6021: 	// rlwinm r11,r11,2,0,29
6022: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
6023: 	// stwx r3,r11,r27
6024: 	REX_STORE_U32(ctx.r11.u32 + ctx.r27.u32, ctx.r3.u32);
6025: loc_8245AA78:
6026: 	// mr r3,r27
6027: 	ctx.r3.u64 = ctx.r27.u64;
6028: 	// bl 0x8245abe8
6029: 	ctx.lr = 0x8245AA80;
6030: 	sub_8245ABE8(ctx, base);
6031: loc_8245AA80:
6032: 	// addi r1,r1,176
6033: 	ctx.r1.s64 = ctx.r1.s64 + 176;
6034: 	// b 0x827566f0
6035: 	__restgprlr_22(ctx, base);
6036: 	return;
6037: }
6038: 
6039: DEFINE_REX_FUNC(sub_8245AA88) {
6040: 	REX_FUNC_PROLOGUE();
6041: 	uint32_t ea{};
6042: 	// mflr r12
6043: 	ctx.r12.u64 = ctx.lr;
6044: 	// stw r12,-8(r1)
6045: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
6046: 	// std r31,-16(r1)
6047: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
6048: 	// stfd f31,-24(r1)
6049: 	ctx.fpscr.disableFlushMode();
6050: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.f31.u64);
6051: 	// stwu r1,-112(r1)
6052: 	ea = -112 + ctx.r1.u32;
6053: 	REX_STORE_U32(ea, ctx.r1.u32);
6054: 	ctx.r1.u32 = ea;
6055: 	// mr r31,r3
6056: 	ctx.r31.u64 = ctx.r3.u64;
6057: 	// lwz r3,4(r3)
6058: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
6059: 	// bl 0x823c8be8
6060: 	ctx.lr = 0x8245AAA8;
6061: 	sub_823C8BE8(ctx, base);
6062: 	// bl 0x8246c8a8
6063: 	ctx.lr = 0x8245AAAC;
6064: 	sub_8246C8A8(ctx, base);
6065: 	// extsw r11,r3
6066: 	ctx.r11.s64 = ctx.r3.s32;
6067: 	// lwz r3,0(r31)
6068: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
6069: 	// std r11,80(r1)
6070: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
6071: 	// lfd f0,80(r1)
6072: 	ctx.fpscr.disableFlushMode();
6073: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
6074: 	// fcfid f0,f0
6075: 	ctx.f0.f64 = double(ctx.f0.s64);

=== DEFINITION sub_8245ABE8 harmonyrecomp_recomp.21.cpp:6247-6416 ===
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

=== DIRECT CALL to sub_8245AD10 in sub_8245ABE8 harmonyrecomp_recomp.21.cpp:6410 (lines 6365-6455) ===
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
6417: 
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

=== DEFINITION sub_8245AD10 harmonyrecomp_recomp.21.cpp:6418-6885 ===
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

=== DEFINITION sub_8245D9A0 harmonyrecomp_recomp.21.cpp:13096-14031 ===
13096: DEFINE_REX_FUNC(sub_8245D9A0) {
13097: 	REX_FUNC_PROLOGUE();
13098: 	PPCRegister temp{};
13099: 	uint32_t ea{};
13100: 	// mflr r12
13101: 	ctx.r12.u64 = ctx.lr;
13102: 	// bl 0x8275669c
13103: 	ctx.lr = 0x8245D9A8;
13104: 	__savegprlr_21(ctx, base);
13105: 	// addi r12,r1,-96
13106: 	ctx.r12.s64 = ctx.r1.s64 + -96;
13107: 	// bl 0x827576c4
13108: 	ctx.lr = 0x8245D9B0;
13109: 	__savefpr_27(ctx, base);
13110: 	// stwu r1,-656(r1)
13111: 	ea = -656 + ctx.r1.u32;
13112: 	REX_STORE_U32(ea, ctx.r1.u32);
13113: 	ctx.r1.u32 = ea;
13114: 	// mr r21,r3
13115: 	ctx.r21.u64 = ctx.r3.u64;
13116: 	// mr r31,r4
13117: 	ctx.r31.u64 = ctx.r4.u64;
13118: 	// li r22,0
13119: 	ctx.r22.s64 = 0;
13120: 	// mr r26,r3
13121: 	ctx.r26.u64 = ctx.r3.u64;
13122: 	// li r29,0
13123: 	ctx.r29.s64 = 0;
13124: 	// cmpwi cr6,r3,0
13125: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
13126: 	// bne cr6,0x8245da08
13127: 	if (!ctx.cr6.eq) goto loc_8245DA08;
13128: 	// bl 0x8245cce8
13129: 	ctx.lr = 0x8245D9D4;
13130: 	sub_8245CCE8(ctx, base);
13131: 	// bl 0x8245cd58
13132: 	ctx.lr = 0x8245D9D8;
13133: 	sub_8245CD58(ctx, base);
13134: 	// mr. r22,r3
13135: 	ctx.r22.u64 = ctx.r3.u64;
13136: 	ctx.cr0.compare<int32_t>(ctx.r22.s32, 0, ctx.xer);
13137: 	// beq 0x8245df64
13138: 	if (ctx.cr0.eq) goto loc_8245DF64;
13139: 	// lwz r11,2340(r22)
13140: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 2340);
13141: 	// cmplwi cr6,r11,0
13142: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13143: 	// beq cr6,0x8245da04
13144: 	if (ctx.cr6.eq) goto loc_8245DA04;
13145: 	// lwz r3,2340(r22)
13146: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r22.u32 + 2340);
13147: 	// lwz r11,0(r3)
13148: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13149: 	// lwz r11,576(r11)
13150: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
13151: 	// mtctr r11
13152: 	ctx.ctr.u64 = ctx.r11.u64;
13153: 	// bctrl 
13154: 	ctx.lr = 0x8245DA00;
13155: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13156: 	// mr r26,r3
13157: 	ctx.r26.u64 = ctx.r3.u64;
13158: loc_8245DA04:
13159: 	// li r29,1
13160: 	ctx.r29.s64 = 1;
13161: loc_8245DA08:
13162: 	// mr r3,r31
13163: 	ctx.r3.u64 = ctx.r31.u64;
13164: 	// bl 0x82459d78
13165: 	ctx.lr = 0x8245DA10;
13166: 	sub_82459D78(ctx, base);
13167: 	// mr r3,r26
13168: 	ctx.r3.u64 = ctx.r26.u64;
13169: 	// bl 0x8245c6e8
13170: 	ctx.lr = 0x8245DA18;
13171: 	sub_8245C6E8(ctx, base);
13172: 	// addi r4,r1,80
13173: 	ctx.r4.s64 = ctx.r1.s64 + 80;
13174: 	// mr r24,r3
13175: 	ctx.r24.u64 = ctx.r3.u64;
13176: 	// bl 0x8245ce90
13177: 	ctx.lr = 0x8245DA24;
13178: 	sub_8245CE90(ctx, base);
13179: 	// lis r11,-32227
13180: 	ctx.r11.s64 = -2112028672;
13181: 	// lfs f0,80(r1)
13182: 	ctx.fpscr.disableFlushMode();
13183: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
13184: 	ctx.f0.f64 = double(temp.f32);
13185: 	// li r30,0
13186: 	ctx.r30.s64 = 0;
13187: 	// stfs f0,8(r31)
13188: 	temp.f32 = float(ctx.f0.f64);
13189: 	REX_STORE_U32(ctx.r31.u32 + 8, temp.u32);
13190: 	// addi r23,r11,18552
13191: 	ctx.r23.s64 = ctx.r11.s64 + 18552;
13192: 	// lfs f13,84(r1)
13193: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 84);
13194: 	ctx.f13.f64 = double(temp.f32);
13195: 	// lfs f12,88(r1)
13196: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 88);
13197: 	ctx.f12.f64 = double(temp.f32);
13198: 	// lfs f11,92(r1)
13199: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 92);
13200: 	ctx.f11.f64 = double(temp.f32);
13201: 	// lfs f10,96(r1)
13202: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 96);
13203: 	ctx.f10.f64 = double(temp.f32);
13204: 	// lfs f9,100(r1)
13205: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 100);
13206: 	ctx.f9.f64 = double(temp.f32);
13207: 	// lfs f8,104(r1)
13208: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 104);
13209: 	ctx.f8.f64 = double(temp.f32);
13210: 	// stfs f13,12(r31)
13211: 	temp.f32 = float(ctx.f13.f64);
13212: 	REX_STORE_U32(ctx.r31.u32 + 12, temp.u32);
13213: 	// stfs f12,28(r31)
13214: 	temp.f32 = float(ctx.f12.f64);
13215: 	REX_STORE_U32(ctx.r31.u32 + 28, temp.u32);
13216: 	// stfs f11,32(r31)
13217: 	temp.f32 = float(ctx.f11.f64);
13218: 	REX_STORE_U32(ctx.r31.u32 + 32, temp.u32);
13219: 	// stfs f10,36(r31)
13220: 	temp.f32 = float(ctx.f10.f64);
13221: 	REX_STORE_U32(ctx.r31.u32 + 36, temp.u32);
13222: 	// stfs f9,40(r31)
13223: 	temp.f32 = float(ctx.f9.f64);
13224: 	REX_STORE_U32(ctx.r31.u32 + 40, temp.u32);
13225: 	// stfs f8,44(r31)
13226: 	temp.f32 = float(ctx.f8.f64);
13227: 	REX_STORE_U32(ctx.r31.u32 + 44, temp.u32);
13228: loc_8245DA68:
13229: 	// bl 0x82223348
13230: 	ctx.lr = 0x8245DA6C;
13231: 	sub_82223348(ctx, base);
13232: 	// addi r10,r3,4120
13233: 	ctx.r10.s64 = ctx.r3.s64 + 4120;
13234: 	// cmplwi cr6,r26,16
13235: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 16, ctx.xer);
13236: 	// bge cr6,0x8245dae4
13237: 	if (!ctx.cr6.lt) goto loc_8245DAE4;
13238: 	// cmplwi cr6,r30,15
13239: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 15, ctx.xer);
13240: 	// bge cr6,0x8245dae4
13241: 	if (!ctx.cr6.lt) goto loc_8245DAE4;
13242: 	// mulli r11,r26,15
13243: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r26.u64 * static_cast<uint64_t>(15));
13244: 	// add r11,r11,r30
13245: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r30.u64;
13246: 	// addi r11,r11,-5
13247: 	ctx.r11.s64 = ctx.r11.s64 + -5;
13248: 	// rlwinm r11,r11,2,0,29
13249: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
13250: 	// lwzx r3,r11,r10
13251: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
13252: 	// cmplwi cr6,r3,0
13253: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
13254: 	// beq cr6,0x8245dae4
13255: 	if (ctx.cr6.eq) goto loc_8245DAE4;
13256: 	// li r6,0
13257: 	ctx.r6.s64 = 0;
13258: 	// addi r11,r23,4
13259: 	ctx.r11.s64 = ctx.r23.s64 + 4;
13260: loc_8245DAA4:
13261: 	// lwz r10,0(r11)
13262: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
13263: 	// cmplw cr6,r3,r10
13264: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r10.u32, ctx.xer);
13265: 	// blt cr6,0x8245dac4
13266: 	if (ctx.cr6.lt) goto loc_8245DAC4;
13267: 	// addi r6,r6,1
13268: 	ctx.r6.s64 = ctx.r6.s64 + 1;
13269: 	// addi r11,r11,4
13270: 	ctx.r11.s64 = ctx.r11.s64 + 4;
13271: 	// cmplwi cr6,r6,16
13272: 	ctx.cr6.compare<uint32_t>(ctx.r6.u32, 16, ctx.xer);
13273: 	// blt cr6,0x8245daa4
13274: 	if (ctx.cr6.lt) goto loc_8245DAA4;
13275: 	// li r6,0
13276: 	ctx.r6.s64 = 0;
13277: loc_8245DAC4:
13278: 	// bl 0x823c8be8
13279: 	ctx.lr = 0x8245DAC8;
13280: 	sub_823C8BE8(ctx, base);
13281: 	// mr r7,r3
13282: 	ctx.r7.u64 = ctx.r3.u64;
13283: 	// mr r5,r30
13284: 	ctx.r5.u64 = ctx.r30.u64;
13285: 	// li r4,1
13286: 	ctx.r4.s64 = 1;
13287: 	// mr r3,r26
13288: 	ctx.r3.u64 = ctx.r26.u64;
13289: 	// mr r8,r29
13290: 	ctx.r8.u64 = ctx.r29.u64;
13291: 	// mr r9,r31
13292: 	ctx.r9.u64 = ctx.r31.u64;
13293: 	// bl 0x8245df78
13294: 	ctx.lr = 0x8245DAE4;
13295: 	sub_8245DF78(ctx, base);
13296: loc_8245DAE4:
13297: 	// addi r30,r30,1
13298: 	ctx.r30.s64 = ctx.r30.s64 + 1;
13299: 	// cmpwi cr6,r30,15
13300: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 15, ctx.xer);
13301: 	// blt cr6,0x8245da68
13302: 	if (ctx.cr6.lt) goto loc_8245DA68;
13303: 	// addi r25,r31,16
13304: 	ctx.r25.s64 = ctx.r31.s64 + 16;
13305: 	// li r11,0
13306: 	ctx.r11.s64 = 0;
13307: 	// li r10,1
13308: 	ctx.r10.s64 = 1;
13309: 	// stw r11,120(r1)
13310: 	REX_STORE_U32(ctx.r1.u32 + 120, ctx.r11.u32);
13311: 	// addi r28,r1,120
13312: 	ctx.r28.s64 = ctx.r1.s64 + 120;
13313: 	// stw r10,124(r1)
13314: 	REX_STORE_U32(ctx.r1.u32 + 124, ctx.r10.u32);
13315: 	// mr r29,r25
13316: 	ctx.r29.u64 = ctx.r25.u64;
13317: 	// li r27,2
13318: 	ctx.r27.s64 = 2;
13319: loc_8245DB10:
13320: 	// bl 0x82223348
13321: 	ctx.lr = 0x8245DB14;
13322: 	sub_82223348(ctx, base);
13323: 	// lwz r10,0(r28)
13324: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
13325: 	// addi r9,r3,4120
13326: 	ctx.r9.s64 = ctx.r3.s64 + 4120;
13327: 	// cmplwi cr6,r26,16
13328: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 16, ctx.xer);
13329: 	// bge cr6,0x8245dbc0
13330: 	if (!ctx.cr6.lt) goto loc_8245DBC0;
13331: 	// cmplwi cr6,r10,15
13332: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 15, ctx.xer);
13333: 	// bge cr6,0x8245dbc0
13334: 	if (!ctx.cr6.lt) goto loc_8245DBC0;
13335: 	// mulli r11,r26,15
13336: 	ctx.r11.s64 = static_cast<int64_t>(ctx.r26.u64 * static_cast<uint64_t>(15));
13337: 	// add r11,r11,r10
13338: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
13339: 	// addi r11,r11,-5
13340: 	ctx.r11.s64 = ctx.r11.s64 + -5;
13341: 	// rlwinm r11,r11,2,0,29
13342: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
13343: 	// lwzx r3,r11,r9
13344: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r9.u32);
13345: 	// cmplwi cr6,r3,0
13346: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
13347: 	// beq cr6,0x8245dbc0
13348: 	if (ctx.cr6.eq) goto loc_8245DBC0;
13349: 	// li r11,0
13350: 	ctx.r11.s64 = 0;
13351: 	// addi r10,r23,4
13352: 	ctx.r10.s64 = ctx.r23.s64 + 4;
13353: loc_8245DB50:
13354: 	// lwz r9,0(r10)
13355: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
13356: 	// cmplw cr6,r3,r9
13357: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
13358: 	// blt cr6,0x8245dd28
13359: 	if (ctx.cr6.lt) goto loc_8245DD28;
13360: 	// addi r11,r11,1
13361: 	ctx.r11.s64 = ctx.r11.s64 + 1;
13362: 	// addi r10,r10,4
13363: 	ctx.r10.s64 = ctx.r10.s64 + 4;
13364: 	// cmplwi cr6,r11,16
13365: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
13366: 	// blt cr6,0x8245db50
13367: 	if (ctx.cr6.lt) goto loc_8245DB50;
13368: 	// li r7,0
13369: 	ctx.r7.s64 = 0;
13370: loc_8245DB70:
13371: 	// bl 0x823c8be8
13372: 	ctx.lr = 0x8245DB74;
13373: 	sub_823C8BE8(ctx, base);
13374: 	// mr r30,r3
13375: 	ctx.r30.u64 = ctx.r3.u64;
13376: 	// cmpwi cr6,r7,3
13377: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 3, ctx.xer);
13378: 	// bne cr6,0x8245dbc0
13379: 	if (!ctx.cr6.eq) goto loc_8245DBC0;
13380: 	// mr r4,r3
13381: 	ctx.r4.u64 = ctx.r3.u64;
13382: 	// lfs f31,0(r29)
13383: 	ctx.fpscr.disableFlushMode();
13384: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 0);
13385: 	ctx.f31.f64 = double(temp.f32);
13386: 	// mr r3,r24
13387: 	ctx.r3.u64 = ctx.r24.u64;
13388: 	// bl 0x8245d178
13389: 	ctx.lr = 0x8245DB90;
13390: 	sub_8245D178(ctx, base);
13391: 	// fadds f0,f1,f31
13392: 	ctx.fpscr.disableFlushMode();
13393: 	ctx.f0.f64 = double(float(ctx.f1.f64 + ctx.f31.f64));
13394: 	// stfs f0,0(r29)
13395: 	temp.f32 = float(ctx.f0.f64);
13396: 	REX_STORE_U32(ctx.r29.u32 + 0, temp.u32);
13397: 	// mr r3,r30
13398: 	ctx.r3.u64 = ctx.r30.u64;
13399: 	// bl 0x8246c8a8
13400: 	ctx.lr = 0x8245DBA0;
13401: 	sub_8246C8A8(ctx, base);
13402: 	// extsw r11,r3
13403: 	ctx.r11.s64 = ctx.r3.s32;
13404: 	// lfs f0,24(r31)
13405: 	ctx.fpscr.disableFlushMode();
13406: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 24);
13407: 	ctx.f0.f64 = double(temp.f32);
13408: 	// std r11,112(r1)
13409: 	REX_STORE_U64(ctx.r1.u32 + 112, ctx.r11.u64);
13410: 	// lfd f13,112(r1)
13411: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 112);
13412: 	// fcfid f13,f13
13413: 	ctx.f13.f64 = double(ctx.f13.s64);
13414: 	// frsp f13,f13
13415: 	ctx.f13.f64 = double(float(ctx.f13.f64));
13416: 	// fadds f0,f13,f0
13417: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
13418: 	// stfs f0,24(r31)
13419: 	temp.f32 = float(ctx.f0.f64);
13420: 	REX_STORE_U32(ctx.r31.u32 + 24, temp.u32);
13421: loc_8245DBC0:
13422: 	// addic. r27,r27,-1
13423: 	ctx.xer.ca = ctx.r27.u32 > 0;
13424: 	ctx.r27.s64 = ctx.r27.s64 + -1;
13425: 	ctx.cr0.compare<int32_t>(ctx.r27.s32, 0, ctx.xer);
13426: 	// addi r28,r28,4
13427: 	ctx.r28.s64 = ctx.r28.s64 + 4;
13428: 	// addi r29,r29,4
13429: 	ctx.r29.s64 = ctx.r29.s64 + 4;
13430: 	// bne 0x8245db10
13431: 	if (!ctx.cr0.eq) goto loc_8245DB10;
13432: 	// addi r30,r1,80
13433: 	ctx.r30.s64 = ctx.r1.s64 + 80;
13434: 	// li r29,6
13435: 	ctx.r29.s64 = 6;
13436: loc_8245DBD8:
13437: 	// li r11,3
13438: 	ctx.r11.s64 = 3;
13439: 	// li r10,4
13440: 	ctx.r10.s64 = 4;
13441: 	// li r9,2
13442: 	ctx.r9.s64 = 2;
13443: 	// stw r11,84(r1)
13444: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r11.u32);
13445: 	// stw r10,88(r1)
13446: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
13447: 	// li r11,5
13448: 	ctx.r11.s64 = 5;
13449: 	// stw r9,80(r1)
13450: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r9.u32);
13451: 	// li r10,7
13452: 	ctx.r10.s64 = 7;
13453: 	// li r9,6
13454: 	ctx.r9.s64 = 6;
13455: 	// stw r11,92(r1)
13456: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r11.u32);
13457: 	// stw r10,100(r1)
13458: 	REX_STORE_U32(ctx.r1.u32 + 100, ctx.r10.u32);
13459: 	// stw r9,96(r1)
13460: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r9.u32);
13461: 	// bl 0x82223348
13462: 	ctx.lr = 0x8245DC0C;
13463: 	sub_82223348(ctx, base);
13464: 	// lwz r11,0(r30)
13465: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
13466: 	// addi r9,r3,4120
13467: 	ctx.r9.s64 = ctx.r3.s64 + 4120;
13468: 	// cmplwi cr6,r26,16
13469: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, 16, ctx.xer);
13470: 	// bge cr6,0x8245dc98
13471: 	if (!ctx.cr6.lt) goto loc_8245DC98;
13472: 	// cmplwi cr6,r11,15
13473: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 15, ctx.xer);
13474: 	// bge cr6,0x8245dc98
13475: 	if (!ctx.cr6.lt) goto loc_8245DC98;
13476: 	// mulli r10,r26,15
13477: 	ctx.r10.s64 = static_cast<int64_t>(ctx.r26.u64 * static_cast<uint64_t>(15));
13478: 	// add r11,r10,r11
13479: 	ctx.r11.u64 = ctx.r10.u64 + ctx.r11.u64;
13480: 	// addi r11,r11,-5
13481: 	ctx.r11.s64 = ctx.r11.s64 + -5;
13482: 	// rlwinm r11,r11,2,0,29
13483: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
13484: 	// lwzx r3,r11,r9
13485: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r9.u32);
13486: 	// cmplwi cr6,r3,0
13487: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
13488: 	// beq cr6,0x8245dc98
13489: 	if (ctx.cr6.eq) goto loc_8245DC98;
13490: 	// li r11,0
13491: 	ctx.r11.s64 = 0;
13492: 	// addi r10,r23,4
13493: 	ctx.r10.s64 = ctx.r23.s64 + 4;
13494: loc_8245DC48:
13495: 	// lwz r9,0(r10)
13496: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
13497: 	// cmplw cr6,r3,r9
13498: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r9.u32, ctx.xer);
13499: 	// blt cr6,0x8245dd30
13500: 	if (ctx.cr6.lt) goto loc_8245DD30;
13501: 	// addi r11,r11,1
13502: 	ctx.r11.s64 = ctx.r11.s64 + 1;
13503: 	// addi r10,r10,4
13504: 	ctx.r10.s64 = ctx.r10.s64 + 4;
13505: 	// cmplwi cr6,r11,16
13506: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
13507: 	// blt cr6,0x8245dc48
13508: 	if (ctx.cr6.lt) goto loc_8245DC48;
13509: 	// li r7,0
13510: 	ctx.r7.s64 = 0;
13511: loc_8245DC68:
13512: 	// bl 0x823c8be8
13513: 	ctx.lr = 0x8245DC6C;
13514: 	sub_823C8BE8(ctx, base);
13515: 	// cmpwi cr6,r7,4
13516: 	ctx.cr6.compare<int32_t>(ctx.r7.s32, 4, ctx.xer);
13517: 	// bne cr6,0x8245dc98
13518: 	if (!ctx.cr6.eq) goto loc_8245DC98;
13519: 	// bl 0x8246e658
13520: 	ctx.lr = 0x8245DC78;
13521: 	sub_8246E658(ctx, base);
13522: 	// extsh r11,r3
13523: 	ctx.r11.s64 = ctx.r3.s16;
13524: 	// lfs f0,24(r31)
13525: 	ctx.fpscr.disableFlushMode();
13526: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 24);
13527: 	ctx.f0.f64 = double(temp.f32);
13528: 	// std r11,112(r1)
13529: 	REX_STORE_U64(ctx.r1.u32 + 112, ctx.r11.u64);
13530: 	// lfd f13,112(r1)
13531: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 112);
13532: 	// fcfid f13,f13
13533: 	ctx.f13.f64 = double(ctx.f13.s64);
13534: 	// frsp f13,f13
13535: 	ctx.f13.f64 = double(float(ctx.f13.f64));
13536: 	// fadds f0,f13,f0
13537: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
13538: 	// stfs f0,24(r31)
13539: 	temp.f32 = float(ctx.f0.f64);
13540: 	REX_STORE_U32(ctx.r31.u32 + 24, temp.u32);
13541: loc_8245DC98:
13542: 	// addic. r29,r29,-1
13543: 	ctx.xer.ca = ctx.r29.u32 > 0;
13544: 	ctx.r29.s64 = ctx.r29.s64 + -1;
13545: 	ctx.cr0.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
13546: 	// addi r30,r30,4
13547: 	ctx.r30.s64 = ctx.r30.s64 + 4;
13548: 	// bne 0x8245dbd8
13549: 	if (!ctx.cr0.eq) goto loc_8245DBD8;
13550: 	// cmpwi cr6,r21,0
13551: 	ctx.cr6.compare<int32_t>(ctx.r21.s32, 0, ctx.xer);
13552: 	// beq cr6,0x8245dd38
13553: 	if (ctx.cr6.eq) goto loc_8245DD38;
13554: 	// lis r11,-32240
13555: 	ctx.r11.s64 = -2112880640;
13556: 	// lis r10,-32226
13557: 	ctx.r10.s64 = -2111963136;
13558: 	// addi r27,r11,12484
13559: 	ctx.r27.s64 = ctx.r11.s64 + 12484;
13560: 	// addi r11,r10,-2512
13561: 	ctx.r11.s64 = ctx.r10.s64 + -2512;
13562: 	// addi r28,r31,96
13563: 	ctx.r28.s64 = ctx.r31.s64 + 96;
13564: 	// addi r30,r25,-4
13565: 	ctx.r30.s64 = ctx.r25.s64 + -4;
13566: 	// li r29,2
13567: 	ctx.r29.s64 = 2;
13568: 	// lfs f30,2408(r27)
13569: 	ctx.fpscr.disableFlushMode();
13570: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 2408);
13571: 	ctx.f30.f64 = double(temp.f32);
13572: 	// lfs f31,224(r11)
13573: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 224);
13574: 	ctx.f31.f64 = double(temp.f32);
13575: loc_8245DCD0:
13576: 	// lfs f0,4(r30)
13577: 	ctx.fpscr.disableFlushMode();
13578: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 4);
13579: 	ctx.f0.f64 = double(temp.f32);
13580: 	// mr r3,r28
13581: 	ctx.r3.u64 = ctx.r28.u64;
13582: 	// fmadds f13,f0,f31,f30
13583: 	ctx.f13.f64 = double(float(std::fma(ctx.f0.f64, ctx.f31.f64, ctx.f30.f64)));
13584: 	// lfs f12,28(r31)
13585: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 28);
13586: 	ctx.f12.f64 = double(temp.f32);
13587: 	// fmadds f0,f13,f12,f0
13588: 	ctx.f0.f64 = double(float(std::fma(ctx.f13.f64, ctx.f12.f64, ctx.f0.f64)));
13589: 	// stfs f0,4(r30)
13590: 	temp.f32 = float(ctx.f0.f64);
13591: 	REX_STORE_U32(ctx.r30.u32 + 4, temp.u32);
13592: 	// fmr f29,f0
13593: 	ctx.f29.f64 = ctx.f0.f64;
13594: 	// bl 0x8245f188
13595: 	ctx.lr = 0x8245DCF0;
13596: 	sub_8245F188(ctx, base);
13597: 	// fadds f0,f1,f29
13598: 	ctx.fpscr.disableFlushMode();
13599: 	ctx.f0.f64 = double(float(ctx.f1.f64 + ctx.f29.f64));
13600: 	// stfsu f0,4(r30)
13601: 	ea = 4 + ctx.r30.u32;
13602: 	temp.f32 = float(ctx.f0.f64);
13603: 	REX_STORE_U32(ea, temp.u32);
13604: 	ctx.r30.u32 = ea;
13605: 	// addic. r29,r29,-1
13606: 	ctx.xer.ca = ctx.r29.u32 > 0;
13607: 	ctx.r29.s64 = ctx.r29.s64 + -1;
13608: 	ctx.cr0.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
13609: 	// bne 0x8245dcd0
13610: 	if (!ctx.cr0.eq) goto loc_8245DCD0;
13611: 	// lfs f13,24(r31)
13612: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 24);
13613: 	ctx.f13.f64 = double(temp.f32);
13614: 	// lfs f12,36(r31)
13615: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 36);
13616: 	ctx.f12.f64 = double(temp.f32);
13617: 	// lfs f0,1908(r27)
13618: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 1908);
13619: 	ctx.f0.f64 = double(temp.f32);
13620: 	// fmadds f0,f12,f0,f13
13621: 	ctx.f0.f64 = double(float(std::fma(ctx.f12.f64, ctx.f0.f64, ctx.f13.f64)));
13622: 	// lfs f11,8(r31)
13623: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 8);
13624: 	ctx.f11.f64 = double(temp.f32);
13625: 	// lfs f13,12(r31)
13626: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 12);
13627: 	ctx.f13.f64 = double(temp.f32);
13628: 	// stfs f11,0(r31)
13629: 	temp.f32 = float(ctx.f11.f64);
13630: 	REX_STORE_U32(ctx.r31.u32 + 0, temp.u32);
13631: 	// stfs f13,4(r31)
13632: 	temp.f32 = float(ctx.f13.f64);
13633: 	REX_STORE_U32(ctx.r31.u32 + 4, temp.u32);
13634: 	// stfs f0,24(r31)
13635: 	temp.f32 = float(ctx.f0.f64);
13636: 	REX_STORE_U32(ctx.r31.u32 + 24, temp.u32);
13637: 	// b 0x8245df64
13638: 	goto loc_8245DF64;
13639: loc_8245DD28:
13640: 	// mr r7,r11
13641: 	ctx.r7.u64 = ctx.r11.u64;
13642: 	// b 0x8245db70
13643: 	goto loc_8245DB70;
13644: loc_8245DD30:
13645: 	// mr r7,r11
13646: 	ctx.r7.u64 = ctx.r11.u64;
13647: 	// b 0x8245dc68
13648: 	goto loc_8245DC68;
13649: loc_8245DD38:
13650: 	// addi r3,r1,192
13651: 	ctx.r3.s64 = ctx.r1.s64 + 192;
13652: 	// bl 0x82459d78
13653: 	ctx.lr = 0x8245DD40;
13654: 	sub_82459D78(ctx, base);
13655: 	// lwz r3,2340(r22)
13656: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r22.u32 + 2340);
13657: 	// addi r4,r1,80
13658: 	ctx.r4.s64 = ctx.r1.s64 + 80;
13659: 	// lwz r11,0(r3)
13660: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13661: 	// lwz r11,852(r11)
13662: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 852);
13663: 	// mtctr r11
13664: 	ctx.ctr.u64 = ctx.r11.u64;
13665: 	// bctrl 
13666: 	ctx.lr = 0x8245DD58;
13667: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13668: 	// lwz r3,2340(r22)
13669: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r22.u32 + 2340);
13670: 	// addi r4,r1,128
13671: 	ctx.r4.s64 = ctx.r1.s64 + 128;
13672: 	// lwz r11,0(r3)
13673: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13674: 	// lwz r11,856(r11)
13675: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 856);
13676: 	// mtctr r11
13677: 	ctx.ctr.u64 = ctx.r11.u64;
13678: 	// lfs f31,80(r1)
13679: 	ctx.fpscr.disableFlushMode();
13680: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
13681: 	ctx.f31.f64 = double(temp.f32);
13682: 	// lfs f30,84(r1)
13683: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 84);
13684: 	ctx.f30.f64 = double(temp.f32);
13685: 	// lfs f29,88(r1)
13686: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 88);
13687: 	ctx.f29.f64 = double(temp.f32);
13688: 	// lfs f28,92(r1)
13689: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 92);
13690: 	ctx.f28.f64 = double(temp.f32);
13691: 	// lfs f27,96(r1)
13692: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 96);
13693: 	ctx.f27.f64 = double(temp.f32);
13694: 	// bctrl 
13695: 	ctx.lr = 0x8245DD84;
13696: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13697: 	// lfs f13,32(r31)
13698: 	ctx.fpscr.disableFlushMode();
13699: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 32);
13700: 	ctx.f13.f64 = double(temp.f32);
13701: 	// addi r28,r31,96
13702: 	ctx.r28.s64 = ctx.r31.s64 + 96;
13703: 	// lfs f12,36(r31)
13704: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 36);
13705: 	ctx.f12.f64 = double(temp.f32);
13706: 	// fadds f13,f13,f30
13707: 	ctx.f13.f64 = double(float(ctx.f13.f64 + ctx.f30.f64));
13708: 	// fadds f12,f12,f29
13709: 	ctx.f12.f64 = double(float(ctx.f12.f64 + ctx.f29.f64));
13710: 	// lfs f9,48(r31)
13711: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 48);
13712: 	ctx.f9.f64 = double(temp.f32);
13713: 	// lfs f8,52(r31)
13714: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 52);
13715: 	ctx.f8.f64 = double(temp.f32);
13716: 	// lfs f7,56(r31)
13717: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 56);
13718: 	ctx.f7.f64 = double(temp.f32);
13719: 	// lfs f6,60(r31)
13720: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 60);
13721: 	ctx.f6.f64 = double(temp.f32);
13722: 	// lfs f5,64(r31)
13723: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 64);
13724: 	ctx.f5.f64 = double(temp.f32);
13725: 	// lfs f4,68(r31)
13726: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 68);
13727: 	ctx.f4.f64 = double(temp.f32);
13728: 	// lfs f0,28(r31)
13729: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 28);
13730: 	ctx.f0.f64 = double(temp.f32);
13731: 	// lfs f3,72(r31)
13732: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 72);
13733: 	ctx.f3.f64 = double(temp.f32);
13734: 	// fadds f0,f0,f31
13735: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f31.f64));
13736: 	// lfs f2,76(r31)
13737: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 76);
13738: 	ctx.f2.f64 = double(temp.f32);
13739: 	// lfs f11,40(r31)
13740: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 40);
13741: 	ctx.f11.f64 = double(temp.f32);
13742: 	// lfs f1,80(r31)
13743: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 80);
13744: 	ctx.f1.f64 = double(temp.f32);
13745: 	// fadds f11,f11,f28
13746: 	ctx.f11.f64 = double(float(ctx.f11.f64 + ctx.f28.f64));
13747: 	// lfs f10,44(r31)
13748: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 44);
13749: 	ctx.f10.f64 = double(temp.f32);
13750: 	// stfs f0,28(r31)
13751: 	temp.f32 = float(ctx.f0.f64);
13752: 	REX_STORE_U32(ctx.r31.u32 + 28, temp.u32);
13753: 	// fadds f10,f10,f27
13754: 	ctx.f10.f64 = double(float(ctx.f10.f64 + ctx.f27.f64));
13755: 	// stfs f13,32(r31)
13756: 	temp.f32 = float(ctx.f13.f64);
13757: 	REX_STORE_U32(ctx.r31.u32 + 32, temp.u32);
13758: 	// stfs f12,36(r31)
13759: 	temp.f32 = float(ctx.f12.f64);
13760: 	REX_STORE_U32(ctx.r31.u32 + 36, temp.u32);
13761: 	// stfs f11,40(r31)
13762: 	temp.f32 = float(ctx.f11.f64);
13763: 	REX_STORE_U32(ctx.r31.u32 + 40, temp.u32);
13764: 	// stfs f10,44(r31)
13765: 	temp.f32 = float(ctx.f10.f64);
13766: 	REX_STORE_U32(ctx.r31.u32 + 44, temp.u32);
13767: 	// lfs f30,128(r1)
13768: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
13769: 	ctx.f30.f64 = double(temp.f32);
13770: 	// lfs f29,132(r1)
13771: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 132);
13772: 	ctx.f29.f64 = double(temp.f32);
13773: 	// fadds f9,f9,f30
13774: 	ctx.f9.f64 = double(float(ctx.f9.f64 + ctx.f30.f64));
13775: 	// fadds f8,f8,f29
13776: 	ctx.f8.f64 = double(float(ctx.f8.f64 + ctx.f29.f64));
13777: 	// lfs f30,136(r1)
13778: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 136);
13779: 	ctx.f30.f64 = double(temp.f32);
13780: 	// lfs f29,140(r1)
13781: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 140);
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
13838: 	ctx.f0.f64 = double(float(ctx.f28.f64 + ctx.f0.f64));
13839: 	// stfs f8,52(r31)
13840: 	temp.f32 = float(ctx.f8.f64);
13841: 	REX_STORE_U32(ctx.r31.u32 + 52, temp.u32);
13842: 	// stfs f7,56(r31)
13843: 	temp.f32 = float(ctx.f7.f64);
13844: 	REX_STORE_U32(ctx.r31.u32 + 56, temp.u32);
13845: 	// stfs f6,60(r31)
13846: 	temp.f32 = float(ctx.f6.f64);
13847: 	REX_STORE_U32(ctx.r31.u32 + 60, temp.u32);
13848: 	// stfs f5,64(r31)
13849: 	temp.f32 = float(ctx.f5.f64);
13850: 	REX_STORE_U32(ctx.r31.u32 + 64, temp.u32);
13851: 	// stfs f4,68(r31)
13852: 	temp.f32 = float(ctx.f4.f64);
13853: 	REX_STORE_U32(ctx.r31.u32 + 68, temp.u32);
13854: 	// stfs f3,72(r31)
13855: 	temp.f32 = float(ctx.f3.f64);
13856: 	REX_STORE_U32(ctx.r31.u32 + 72, temp.u32);
13857: 	// stfs f2,76(r31)
13858: 	temp.f32 = float(ctx.f2.f64);
13859: 	REX_STORE_U32(ctx.r31.u32 + 76, temp.u32);
13860: 	// stfs f1,80(r31)
13861: 	temp.f32 = float(ctx.f1.f64);
13862: 	REX_STORE_U32(ctx.r31.u32 + 80, temp.u32);
13863: 	// stfs f31,84(r31)
13864: 	temp.f32 = float(ctx.f31.f64);
13865: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
13866: 	// lis r11,-32240
13867: 	ctx.r11.s64 = -2112880640;
13868: 	// stfs f30,88(r31)
13869: 	temp.f32 = float(ctx.f30.f64);
13870: 	REX_STORE_U32(ctx.r31.u32 + 88, temp.u32);
13871: 	// lis r10,-32226
13872: 	ctx.r10.s64 = -2111963136;
13873: 	// stfs f0,92(r31)
13874: 	temp.f32 = float(ctx.f0.f64);
13875: 	REX_STORE_U32(ctx.r31.u32 + 92, temp.u32);
13876: 	// addi r27,r11,12484
13877: 	ctx.r27.s64 = ctx.r11.s64 + 12484;
13878: 	// addi r11,r10,-2512
13879: 	ctx.r11.s64 = ctx.r10.s64 + -2512;
13880: 	// addi r30,r25,-4
13881: 	ctx.r30.s64 = ctx.r25.s64 + -4;
13882: 	// li r29,2
13883: 	ctx.r29.s64 = 2;
13884: 	// lfs f30,2408(r27)
13885: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 2408);
13886: 	ctx.f30.f64 = double(temp.f32);
13887: 	// lfs f31,224(r11)
13888: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 224);
13889: 	ctx.f31.f64 = double(temp.f32);
13890: loc_8245DEA4:
13891: 	// lfs f0,4(r30)
13892: 	ctx.fpscr.disableFlushMode();
13893: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 4);
13894: 	ctx.f0.f64 = double(temp.f32);
13895: 	// mr r3,r28
13896: 	ctx.r3.u64 = ctx.r28.u64;
13897: 	// fmadds f13,f0,f31,f30
13898: 	ctx.f13.f64 = double(float(std::fma(ctx.f0.f64, ctx.f31.f64, ctx.f30.f64)));
13899: 	// lfs f12,28(r31)
13900: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 28);
13901: 	ctx.f12.f64 = double(temp.f32);
13902: 	// fmadds f0,f13,f12,f0
13903: 	ctx.f0.f64 = double(float(std::fma(ctx.f13.f64, ctx.f12.f64, ctx.f0.f64)));
13904: 	// stfs f0,4(r30)
13905: 	temp.f32 = float(ctx.f0.f64);
13906: 	REX_STORE_U32(ctx.r30.u32 + 4, temp.u32);
13907: 	// fmr f29,f0
13908: 	ctx.f29.f64 = ctx.f0.f64;
13909: 	// bl 0x8245f188
13910: 	ctx.lr = 0x8245DEC4;
13911: 	sub_8245F188(ctx, base);
13912: 	// fadds f0,f1,f29
13913: 	ctx.fpscr.disableFlushMode();
13914: 	ctx.f0.f64 = double(float(ctx.f1.f64 + ctx.f29.f64));
13915: 	// stfsu f0,4(r30)
13916: 	ea = 4 + ctx.r30.u32;
13917: 	temp.f32 = float(ctx.f0.f64);
13918: 	REX_STORE_U32(ea, temp.u32);
13919: 	ctx.r30.u32 = ea;
13920: 	// addic. r29,r29,-1
13921: 	ctx.xer.ca = ctx.r29.u32 > 0;
13922: 	ctx.r29.s64 = ctx.r29.s64 + -1;
13923: 	ctx.cr0.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
13924: 	// bne 0x8245dea4
13925: 	if (!ctx.cr0.eq) goto loc_8245DEA4;
13926: 	// lfs f13,24(r31)
13927: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 24);
13928: 	ctx.f13.f64 = double(temp.f32);
13929: 	// lfs f12,36(r31)
13930: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 36);
13931: 	ctx.f12.f64 = double(temp.f32);
13932: 	// lfs f0,1908(r27)
13933: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 1908);
13934: 	ctx.f0.f64 = double(temp.f32);
13935: 	// fmadds f0,f12,f0,f13
13936: 	ctx.f0.f64 = double(float(std::fma(ctx.f12.f64, ctx.f0.f64, ctx.f13.f64)));
13937: 	// stfs f0,24(r31)
13938: 	temp.f32 = float(ctx.f0.f64);
13939: 	REX_STORE_U32(ctx.r31.u32 + 24, temp.u32);
13940: 	// lwz r3,2340(r22)
13941: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r22.u32 + 2340);
13942: 	// lfs f31,-232(r27)
13943: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + -232);
13944: 	ctx.f31.f64 = double(temp.f32);
13945: 	// lwz r11,0(r3)
13946: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13947: 	// lfs f30,276(r31)
13948: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 276);
13949: 	ctx.f30.f64 = double(temp.f32);
13950: 	// lwz r11,168(r11)
13951: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
13952: 	// mtctr r11
13953: 	ctx.ctr.u64 = ctx.r11.u64;
13954: 	// bctrl 
13955: 	ctx.lr = 0x8245DF04;
13956: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13957: 	// clrlwi. r11,r3,24
13958: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
13959: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
13960: 	// bne 0x8245df28
13961: 	if (!ctx.cr0.eq) goto loc_8245DF28;
13962: 	// lfs f13,2920(r22)
13963: 	ctx.fpscr.disableFlushMode();
13964: 	temp.u32 = REX_LOAD_U32(ctx.r22.u32 + 2920);
13965: 	ctx.f13.f64 = double(temp.f32);
13966: 	// lfs f0,0(r27)
13967: 	temp.u32 = REX_LOAD_U32(ctx.r27.u32 + 0);
13968: 	ctx.f0.f64 = double(temp.f32);
13969: 	// fcmpu cr6,f13,f0
13970: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);
13971: 	// ble cr6,0x8245df28
13972: 	if (!ctx.cr6.gt) goto loc_8245DF28;
13973: 	// lis r11,-32227
13974: 	ctx.r11.s64 = -2112028672;
13975: 	// lfs f0,-29968(r11)
13976: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -29968);
13977: 	ctx.f0.f64 = double(temp.f32);
13978: 	// fmadds f31,f30,f0,f31
13979: 	ctx.f31.f64 = double(float(std::fma(ctx.f30.f64, ctx.f0.f64, ctx.f31.f64)));
13980: loc_8245DF28:
13981: 	// lfs f0,24(r31)
13982: 	ctx.fpscr.disableFlushMode();
13983: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 24);
13984: 	ctx.f0.f64 = double(temp.f32);
13985: 	// fmuls f0,f31,f0
13986: 	ctx.f0.f64 = double(float(ctx.f31.f64 * ctx.f0.f64));
13987: 	// stfs f0,24(r31)
13988: 	temp.f32 = float(ctx.f0.f64);
13989: 	REX_STORE_U32(ctx.r31.u32 + 24, temp.u32);
13990: 	// lwz r3,2340(r22)
13991: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r22.u32 + 2340);
13992: 	// lwz r11,0(r3)
13993: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13994: 	// lwz r11,660(r11)
13995: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 660);
13996: 	// mtctr r11
13997: 	ctx.ctr.u64 = ctx.r11.u64;
13998: 	// bctrl 
13999: 	ctx.lr = 0x8245DF48;
14000: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14001: 	// stfs f1,0(r31)
14002: 	ctx.fpscr.disableFlushMode();
14003: 	temp.f32 = float(ctx.f1.f64);
14004: 	REX_STORE_U32(ctx.r31.u32 + 0, temp.u32);
14005: 	// lwz r3,2340(r22)
14006: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r22.u32 + 2340);
14007: 	// lwz r11,0(r3)
14008: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14009: 	// lwz r11,664(r11)
14010: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 664);
14011: 	// mtctr r11
14012: 	ctx.ctr.u64 = ctx.r11.u64;
14013: 	// bctrl 
14014: 	ctx.lr = 0x8245DF60;
14015: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14016: 	// stfs f1,4(r31)
14017: 	ctx.fpscr.disableFlushMode();
14018: 	temp.f32 = float(ctx.f1.f64);
14019: 	REX_STORE_U32(ctx.r31.u32 + 4, temp.u32);
14020: loc_8245DF64:
14021: 	// addi r1,r1,656
14022: 	ctx.r1.s64 = ctx.r1.s64 + 656;
14023: 	// addi r12,r1,-96
14024: 	ctx.r12.s64 = ctx.r1.s64 + -96;
14025: 	// bl 0x82757710
14026: 	ctx.lr = 0x8245DF70;
14027: 	__restfpr_27(ctx, base);
14028: 	// b 0x827566ec
14029: 	__restgprlr_21(ctx, base);
14030: 	return;
14031: }

=== DIRECT CALL to sub_8245ABE8 in sub_82460F40 harmonyrecomp_recomp.21.cpp:21730 (lines 21685-21775) ===
21685: 	if (!ctx.cr0.eq) goto loc_824611C4;
21686: 	// stw r25,2684(r28)
21687: 	REX_STORE_U32(ctx.r28.u32 + 2684, ctx.r25.u32);
21688: 	// b 0x824611c4
21689: 	goto loc_824611C4;
21690: loc_824610EC:
21691: 	// mr r11,r27
21692: 	ctx.r11.u64 = ctx.r27.u64;
21693: 	// addi r10,r29,4
21694: 	ctx.r10.s64 = ctx.r29.s64 + 4;
21695: loc_824610F4:
21696: 	// lwz r9,0(r10)
21697: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
21698: 	// cmplw cr6,r30,r9
21699: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r9.u32, ctx.xer);
21700: 	// blt cr6,0x82461114
21701: 	if (ctx.cr6.lt) goto loc_82461114;
21702: 	// addi r11,r11,1
21703: 	ctx.r11.s64 = ctx.r11.s64 + 1;
21704: 	// addi r10,r10,4
21705: 	ctx.r10.s64 = ctx.r10.s64 + 4;
21706: 	// cmplwi cr6,r11,16
21707: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
21708: 	// blt cr6,0x824610f4
21709: 	if (ctx.cr6.lt) goto loc_824610F4;
21710: 	// mr r11,r27
21711: 	ctx.r11.u64 = ctx.r27.u64;
21712: loc_82461114:
21713: 	// cmpwi cr6,r11,1
21714: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);
21715: 	// beq cr6,0x82461138
21716: 	if (ctx.cr6.eq) goto loc_82461138;
21717: 	// li r5,1
21718: 	ctx.r5.s64 = 1;
21719: 	// lwz r3,2508(r28)
21720: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 2508);
21721: 	// mr r4,r30
21722: 	ctx.r4.u64 = ctx.r30.u64;
21723: 	// bl 0x82459050
21724: 	ctx.lr = 0x8246112C;
21725: 	sub_82459050(ctx, base);
21726: 	// lwz r3,2504(r28)
21727: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 2504);
21728: 	// bl 0x8245abe8
21729: 	ctx.lr = 0x82461134;
21730: 	sub_8245ABE8(ctx, base);
21731: 	// b 0x824611c4
21732: 	goto loc_824611C4;
21733: loc_82461138:
21734: 	// mr r3,r30
21735: 	ctx.r3.u64 = ctx.r30.u64;
21736: 	// bl 0x823c9c98
21737: 	ctx.lr = 0x82461140;
21738: 	sub_823C9C98(ctx, base);
21739: 	// mr. r31,r3
21740: 	ctx.r31.u64 = ctx.r3.u64;
21741: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
21742: 	// li r11,10
21743: 	ctx.r11.s64 = 10;
21744: 	// divw r3,r31,r11
21745: 	ctx.r3.u64 = uint32_t((ctx.r11.s32 && !(ctx.r31.s32 == INT32_MIN && ctx.r11.s32 == -1)) ? ctx.r31.s32 / ctx.r11.s32 : 0);
21746: 	// ble 0x8246115c
21747: 	if (!ctx.cr0.gt) goto loc_8246115C;
21748: 	// cmpwi cr6,r3,10
21749: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 10, ctx.xer);
21750: 	// bge cr6,0x8246115c
21751: 	if (!ctx.cr6.lt) goto loc_8246115C;
21752: 	// li r3,10
21753: 	ctx.r3.s64 = 10;
21754: loc_8246115C:
21755: 	// bl 0x82223f68
21756: 	ctx.lr = 0x82461160;
21757: 	sub_82223F68(ctx, base);
21758: 	// bl 0x82223348
21759: 	ctx.lr = 0x82461164;
21760: 	sub_82223348(ctx, base);
21761: 	// addi r11,r3,4120
21762: 	ctx.r11.s64 = ctx.r3.s64 + 4120;
21763: 	// lis r10,1525
21764: 	ctx.r10.s64 = 99942400;
21765: 	// ori r10,r10,57599
21766: 	ctx.r10.u64 = ctx.r10.u64 | 57599;
21767: 	// lwz r9,9332(r11)
21768: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 9332);
21769: 	// add r8,r9,r31
21770: 	ctx.r8.u64 = ctx.r9.u64 + ctx.r31.u64;
21771: 	// cmplw cr6,r8,r10
21772: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, ctx.r10.u32, ctx.xer);
21773: 	// ble cr6,0x82461188
21774: 	if (!ctx.cr6.gt) goto loc_82461188;
21775: 	// stw r10,9332(r11)

=== SUMMARY ===
sub_8245ABE8 definitions: 1; direct calls: 5; caller contexts printed: 5
sub_8245AD10 definitions: 1; direct calls: 2; caller contexts printed: 2
sub_8245D9A0 definitions: 1; direct calls: 30; caller contexts printed: 30
Possibly incomplete/unclosed detected functions: 0
Follow buffer provenance and arithmetic manually; matches and negative results do not establish movement semantics.

`````
<!-- END TRANSCRIPT boot-buffer-consumer-20261128-214408-047.txt -->
