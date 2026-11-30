# Generated function research — menu report archive

This archive supplements [FUNCTIONS.md](FUNCTIONS.md) and [FUNCTIONS_CONTINUED.md](FUNCTIONS_CONTINUED.md). It preserves three complete static reports from the equipment-menu investigation; it is not a complete function inventory or proof of runtime behavior. Because this archive is near the full-write limit, use the smaller continuation for new checked function findings and the [research journal continuation](lucky-set/RESEARCH_CONTINUED.md) for chronological observations.

Use the [research index](README.md) to locate related subject references, raw reports and scripts. Distinguish static traces, user-reported observations and independent runtime confirmation. Guest addresses, host addresses and file offsets are different coordinate systems.

## Handoff: equipment-menu investigation

The [original function reference](FUNCTIONS.md#candidate-equipment-menu-factory-and-object-2026-11-29) summarizes the candidate object, factory, manager-provenance trace and a user-reported live snapshot. The four manager positions inspected in that snapshot contained no entry tagged 24; this is a result for that capture and the diagnostic's assumptions, not proof that the candidate object is absent elsewhere or was never active. The user reported that the baseline screen was Soma's Defensive Gear slot list with Gambler Glasses equipped and highlighted in the head slot. The diagnostic did not independently read that equipment or establish a slot association.

A live menu-object identity, its association with an equipment slot and execution of the type-24 factory branch remain unresolved. Historical process IDs and addresses must not be treated as current without a new validated capture.

## Consolidated menu-report archive — 2026-11-29

The three complete user-supplied static reports below are normalized to LF for display. Their original project-export filenames, byte lengths, SHA-256 hashes and LF-only newline positions are retained below. All other newlines were CRLF. Source-file hashes, scan scope, context limits and warnings are preserved inside the reports. These are static reports, not proof of live execution or equipment-slot identity. A report's project-export hash identifies that text export, not the independently unverified original generated source.

The following PowerShell recovery procedure reads a locally downloaded, unmodified copy of this document from `./Research/`, reconstructs each report's exact project-export bytes, checks the recorded SHA-256 before writing, and refuses to overwrite existing files. It writes only to a new `./Research/RecoveredReports/` folder. The reports were independently reconstructed and byte-checked against their project copies; this PowerShell procedure has not been executed in a PowerShell environment. Keep an independent backup before removing standalone project copies.

```powershell
$ErrorActionPreference = 'Stop'
$root = Join-Path (Get-Location).Path 'Research'
$document = Join-Path $root 'FUNCTIONS_CONTINUED-2.md'
$outDir = Join-Path $root 'RecoveredReports'
$utf8 = [System.Text.UTF8Encoding]::new($false, $true)
$text = [IO.File]::ReadAllText($document, $utf8).Replace("`r`n", "`n")
$entries = @(
    @{ Id='OBJECT'; Name='menu-object-callers-1e6607f97a9640eca2e076551724a72c.txt'; Sha='069E534202E847642F54B2578B3CC5B418B71FED81142814A61A2B561FDCF974'; LF=@(8,10,12,14,16,18,20,22,24,26,344,502,504,506,508,510,512,514,516,518,520,522,524,526,528,530,532,534,536,538,540,542,544,546,548,550,552,554,556,558,560,562,564,566,568,570,572,574,576,578,580,582,584,586,588,590,592,594,596,598,600,602,604,606,608,610,612) }
    @{ Id='MANAGER'; Name='menu-manager-provenance-5aa7455a5d8c4071803290ccdf4d0ac3.txt'; Sha='CA3E7E7F3584B5BE74F247C6C74CD58100FC273F9FBED85AEA3B22CDAE17D773'; LF=@(7,9,11,13,15,17,19,21,23,25,27,893,895,897,899,901,1727,1729,1731,1733,1735,1737,1739,1741,1743,1745,1747,1749,1751,1753,1755,1757,1759,1761,1763,1765,1767,1769,1771,1773,1775,1777,1779,1781,1783,1785,1787,1789,1791,1793,1795,1797,1799,1801,1803,1805,1807,1809,1811,1813,1815,1817,1819,1821,1823,1825,1827) }
    @{ Id='FACTORY'; Name='menu-factory-callers-d853bb5af02b4943b6315c7584f9040d.txt'; Sha='95BEFD1EAB59EA51F5385735D3DF9675BB91DA2F9FB2EDBC0618185912A9EE9B'; LF=@(7,9,11,13,15,17,19,21,23,25,27,4073,4075,4077,4079,4081,4083,4085,4087,4089,4091,4093,4095,4097,4099,4101,4103,4105,4107,4109,4111,4113,4115,4117,4119,4121,4123,4125,4127,4129,4131,4133,4135,4137,4139,4141,4143,4145,4147,4149,4151,4153,4155,4157,4159,4161,4163,4165,4167,4169,4171,4173,4175,4177,4179,4181,4183) }
)
$prepared = @()
foreach ($e in $entries) {
    $fence = ([string][char]96) * 3
    $start = "<!-- REPORT-$($e.Id)-BEGIN -->`n$($fence)text`n"
    $end = "$($fence)`n<!-- REPORT-$($e.Id)-END -->"
    $a = $text.IndexOf($start, [StringComparison]::Ordinal)
    if ($a -lt 0 -or $a -ne $text.LastIndexOf($start, [StringComparison]::Ordinal)) { throw "Missing or duplicate start marker: $($e.Id)" }
    $a += $start.Length
    $z = $text.IndexOf($end, $a, [StringComparison]::Ordinal)
    if ($z -lt 0 -or $z -ne $text.LastIndexOf($end, [StringComparison]::Ordinal)) { throw "Missing or duplicate end marker: $($e.Id)" }
    $body = $text.Substring($a, $z - $a)
    $lines = $body.Split([char]10)
    if ($lines[-1] -ne '' -or $body.Contains("`r")) { throw "Unexpected line endings: $($e.Id)" }
    $lf = @{}; foreach ($n in $e.LF) { $lf[[int]$n] = $true }
    $builder = [Text.StringBuilder]::new()
    for ($i = 0; $i -lt ($lines.Length - 1); $i++) {
        [void]$builder.Append($lines[$i])
        if ($lf.ContainsKey($i + 1)) { [void]$builder.Append("`n") } else { [void]$builder.Append("`r`n") }
    }
    $bytes = $utf8.GetBytes($builder.ToString())
    $sha = [Security.Cryptography.SHA256]::Create()
    try { $hash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '') } finally { $sha.Dispose() }
    if ($hash -ne $e.Sha) { throw "Hash mismatch for $($e.Name): $hash" }
    $path = Join-Path $outDir $e.Name
    if (Test-Path -LiteralPath $path) { throw "Refusing to overwrite $path" }
    $prepared += [pscustomobject]@{ Path=$path; Bytes=$bytes; Sha=$hash }
}
[IO.Directory]::CreateDirectory($outDir) | Out-Null
foreach ($item in $prepared) {
    $stream = [IO.File]::Open($item.Path, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
    try { $stream.Write($item.Bytes, 0, $item.Bytes.Length) } finally { $stream.Dispose() }
    $actual = (Get-FileHash -LiteralPath $item.Path -Algorithm SHA256).Hash
    if ($actual -ne $item.Sha) { throw "Written file hash mismatch: $($item.Path)" }
    Write-Host "Verified $actual  $($item.Path)"
}
```

## Object report

Original project filename: `menu-object-callers-1e6607f97a9640eca2e076551724a72c.txt`  
Project-export SHA-256: `069E534202E847642F54B2578B3CC5B418B71FED81142814A61A2B561FDCF974`  
Original length: 26583 bytes; UTF-8 without BOM; 552 CRLF and 67 LF line endings.

<!-- REPORT-OBJECT-BEGIN -->
```text
READ-ONLY STATIC TRACE: CANDIDATE EQUIPMENT-MENU OBJECT CALLERS
Reads numbered default generated C++ files only and writes this report only; no process memory, injection, build, launch, game, assets or saves are touched.
Paths may contain personal information. Direct calls, textual references, matching offsets and source code do not prove live execution or object identity.
Does not resolve indirect dispatch, split numeric addresses, other modules or runtime equipment state. Printed contexts can cross function boundaries.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Numbered source count: 66; targets: sub_823E7FC8, sub_823E8100, sub_823E8500, sub_823EBCC8
Full contexts capped at 20 per target and reference category; all matching lines are listed.

=== SOURCE harmonyrecomp_recomp.0.cpp; SHA-256 before/after: 910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5 ===

=== SOURCE harmonyrecomp_recomp.1.cpp; SHA-256 before/after: C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128 ===

=== SOURCE harmonyrecomp_recomp.10.cpp; SHA-256 before/after: A938845176EA7359A2169081FCFA24CB79BDAD8AF9B00B21A17B751269215B77 ===

=== SOURCE harmonyrecomp_recomp.11.cpp; SHA-256 before/after: AE2C5723030802BB165B51C6E4072972EBB74165C3C06B5936B358368B8CF1CA ===

=== SOURCE harmonyrecomp_recomp.12.cpp; SHA-256 before/after: E5A9D2E1BE837EF2F1AC13CA0C7AC44B8EF35C50D28A8C5A8EBADCD44D1E0989 ===

=== SOURCE harmonyrecomp_recomp.13.cpp; SHA-256 before/after: E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC ===

=== SOURCE harmonyrecomp_recomp.14.cpp; SHA-256 before/after: 73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C ===

=== SOURCE harmonyrecomp_recomp.15.cpp; SHA-256 before/after: 1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD ===

=== SOURCE harmonyrecomp_recomp.16.cpp; SHA-256 before/after: 54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8 ===

=== SOURCE harmonyrecomp_recomp.17.cpp; SHA-256 before/after: 8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD ===
Call sub_823E8500 harmonyrecomp_recomp.17.cpp:24574 function=sub_823E7F00 : sub_823E8500(ctx, base);
--- CONTEXT 24524-24599 ---
24524: 	// cmplwi cr6,r30,0
24525: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
24526: 	// stw r11,0(r3)
24527: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
24528: 	// beq cr6,0x823e7ed0
24529: 	if (ctx.cr6.eq) goto loc_823E7ED0;
24530: 	// mr r3,r30
24531: 	ctx.r3.u64 = ctx.r30.u64;
24532: 	// bl 0x823e82f8
24533: 	ctx.lr = 0x823E7EC8;
24534: 	sub_823E82F8(ctx, base);
24535: 	// mr r3,r30
24536: 	ctx.r3.u64 = ctx.r30.u64;
24537: 	// bl 0x825fc588
24538: 	ctx.lr = 0x823E7ED0;
24539: 	sub_825FC588(ctx, base);
24540: loc_823E7ED0:
24541: 	// li r11,0
24542: 	ctx.r11.s64 = 0;
24543: 	// li r3,6
24544: 	ctx.r3.s64 = 6;
24545: 	// stw r11,156(r31)
24546: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r11.u32);
24547: 	// bl 0x8241a118
24548: 	ctx.lr = 0x823E7EE0;
24549: 	sub_8241A118(ctx, base);
24550: 	// mr r3,r31
24551: 	ctx.r3.u64 = ctx.r31.u64;
24552: 	// bl 0x823d8988
24553: 	ctx.lr = 0x823E7EE8;
24554: 	sub_823D8988(ctx, base);
24555: 	// addi r1,r1,112
24556: 	ctx.r1.s64 = ctx.r1.s64 + 112;
24557: 	// lwz r12,-8(r1)
24558: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
24559: 	// mtlr r12
24560: 	ctx.lr = ctx.r12.u64;
24561: 	// ld r30,-24(r1)
24562: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
24563: 	// ld r31,-16(r1)
24564: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
24565: 	// blr 
24566: 	return;
24567: }
24568: 
24569: DEFINE_REX_FUNC(sub_823E7F00) {
24570: 	REX_FUNC_PROLOGUE();
24571: 	// lwz r3,156(r3)
24572: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 156);
24573: 	// b 0x823e8500
24574: 	sub_823E8500(ctx, base);
24575: 	return;
24576: }
24577: 
24578: DEFINE_REX_FUNC(sub_823E7F08) {
24579: 	REX_FUNC_PROLOGUE();
24580: 	// lwz r3,156(r3)
24581: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 156);
24582: 	// b 0x823e8d60
24583: 	sub_823E8D60(ctx, base);
24584: 	return;
24585: }
24586: 
24587: DEFINE_REX_FUNC(sub_823E7F10) {
24588: 	REX_FUNC_PROLOGUE();
24589: 	// lwz r3,156(r3)
24590: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 156);
24591: 	// b 0x823e8f50
24592: 	sub_823E8F50(ctx, base);
24593: 	return;
24594: }
24595: 
24596: DEFINE_REX_FUNC(sub_823E7F18) {
24597: 	REX_FUNC_PROLOGUE();
24598: 	PPCRegister temp{};
24599: 	uint32_t ea{};
Definition sub_823E7FC8 harmonyrecomp_recomp.17.cpp:24699 function=sub_823E7FC8 : DEFINE_REX_FUNC(sub_823E7FC8) {
Definition sub_823E8100 harmonyrecomp_recomp.17.cpp:24884 function=sub_823E8100 : DEFINE_REX_FUNC(sub_823E8100) {
Definition sub_823E8500 harmonyrecomp_recomp.17.cpp:25504 function=sub_823E8500 : DEFINE_REX_FUNC(sub_823E8500) {
Call sub_823EBCC8 harmonyrecomp_recomp.17.cpp:25632 function=sub_823E8500 : sub_823EBCC8(ctx, base);
--- CONTEXT 25582-25657 ---
25582: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25583: 	// beq 0x823e8d58
25584: 	if (ctx.cr0.eq) goto loc_823E8D58;
25585: 	// lwz r3,512(r31)
25586: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 512);
25587: 	// cmplwi cr6,r3,0
25588: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
25589: 	// beq cr6,0x823e8598
25590: 	if (ctx.cr6.eq) goto loc_823E8598;
25591: 	// bl 0x823e8470
25592: 	ctx.lr = 0x823E8598;
25593: 	sub_823E8470(ctx, base);
25594: loc_823E8598:
25595: 	// lwz r11,80(r1)
25596: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
25597: 	// stw r27,512(r31)
25598: 	REX_STORE_U32(ctx.r31.u32 + 512, ctx.r27.u32);
25599: 	// cmplwi cr6,r11,0
25600: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25601: 	// bne cr6,0x823e85b0
25602: 	if (!ctx.cr6.eq) goto loc_823E85B0;
25603: 	// li r3,0
25604: 	ctx.r3.s64 = 0;
25605: 	// b 0x823e85ec
25606: 	goto loc_823E85EC;
25607: loc_823E85B0:
25608: 	// cmplwi cr6,r11,9
25609: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 9, ctx.xer);
25610: 	// bgt cr6,0x823e85e8
25611: 	if (ctx.cr6.gt) goto loc_823E85E8;
25612: 	// stw r11,520(r31)
25613: 	REX_STORE_U32(ctx.r31.u32 + 520, ctx.r11.u32);
25614: 	// mr r3,r31
25615: 	ctx.r3.u64 = ctx.r31.u64;
25616: 	// lwz r11,348(r31)
25617: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 348);
25618: 	// lwz r10,424(r31)
25619: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 424);
25620: 	// addi r11,r11,88
25621: 	ctx.r11.s64 = ctx.r11.s64 + 88;
25622: 	// rlwinm r11,r11,2,0,29
25623: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
25624: 	// lwzx r11,r11,r31
25625: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
25626: 	// rlwinm r11,r11,2,0,29
25627: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
25628: 	// lwzx r4,r11,r10
25629: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
25630: 	// bl 0x823ebcc8
25631: 	ctx.lr = 0x823E85E0;
25632: 	sub_823EBCC8(ctx, base);
25633: 	// li r3,4
25634: 	ctx.r3.s64 = 4;
25635: 	// b 0x823e85ec
25636: 	goto loc_823E85EC;
25637: loc_823E85E8:
25638: 	// li r3,3
25639: 	ctx.r3.s64 = 3;
25640: loc_823E85EC:
25641: 	// bl 0x823dc270
25642: 	ctx.lr = 0x823E85F0;
25643: 	sub_823DC270(ctx, base);
25644: 	// stb r27,516(r31)
25645: 	REX_STORE_U8(ctx.r31.u32 + 516, ctx.r27.u8);
25646: 	// lwz r11,332(r31)
25647: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 332);
25648: 	// lwz r3,0(r11)
25649: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
25650: 	// bl 0x823dc940
25651: 	ctx.lr = 0x823E8600;
25652: 	sub_823DC940(ctx, base);
25653: 	// b 0x823e8d58
25654: 	goto loc_823E8D58;
25655: loc_823E8604:
25656: 	// lwz r11,348(r31)
25657: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 348);
Call sub_823EBCC8 harmonyrecomp_recomp.17.cpp:25844 function=sub_823E8500 : sub_823EBCC8(ctx, base);
--- CONTEXT 25794-25869 ---
25794: 	ctx.r10.u64 = ctx.r11.u32 & 0x1;
25795: 	// b 0x823e8708
25796: 	goto loc_823E8708;
25797: loc_823E8704:
25798: 	// mr r10,r27
25799: 	ctx.r10.u64 = ctx.r27.u64;
25800: loc_823E8708:
25801: 	// clrlwi. r11,r10,24
25802: 	ctx.r11.u64 = ctx.r10.u32 & 0xFF;
25803: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25804: 	// beq 0x823e8764
25805: 	if (ctx.cr0.eq) goto loc_823E8764;
25806: 	// lwz r11,348(r31)
25807: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 348);
25808: 	// mr r3,r31
25809: 	ctx.r3.u64 = ctx.r31.u64;
25810: 	// cmpwi cr6,r11,14
25811: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 14, ctx.xer);
25812: 	// bne cr6,0x823e8738
25813: 	if (!ctx.cr6.eq) goto loc_823E8738;
25814: 	// stb r30,516(r31)
25815: 	REX_STORE_U8(ctx.r31.u32 + 516, ctx.r30.u8);
25816: 	// mr r4,r29
25817: 	ctx.r4.u64 = ctx.r29.u64;
25818: 	// bl 0x823ebe60
25819: 	ctx.lr = 0x823E872C;
25820: 	sub_823EBE60(ctx, base);
25821: 	// lis r11,-32240
25822: 	ctx.r11.s64 = -2112880640;
25823: 	// lfs f1,12488(r11)
25824: 	ctx.fpscr.disableFlushMode();
25825: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12488);
25826: 	ctx.f1.f64 = double(temp.f32);
25827: 	// b 0x823e8758
25828: 	goto loc_823E8758;
25829: loc_823E8738:
25830: 	// addi r11,r11,88
25831: 	ctx.r11.s64 = ctx.r11.s64 + 88;
25832: 	// lwz r10,424(r31)
25833: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 424);
25834: 	// rlwinm r11,r11,2,0,29
25835: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
25836: 	// lwzx r11,r11,r31
25837: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
25838: 	// rlwinm r11,r11,2,0,29
25839: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
25840: 	// lwzx r4,r11,r10
25841: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
25842: 	// bl 0x823ebcc8
25843: 	ctx.lr = 0x823E8754;
25844: 	sub_823EBCC8(ctx, base);
25845: 	// lfs f1,0(r28)
25846: 	ctx.fpscr.disableFlushMode();
25847: 	temp.u32 = REX_LOAD_U32(ctx.r28.u32 + 0);
25848: 	ctx.f1.f64 = double(temp.f32);
25849: loc_823E8758:
25850: 	// lwz r3,332(r31)
25851: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 332);
25852: 	// bl 0x823dca50
25853: 	ctx.lr = 0x823E8760;
25854: 	sub_823DCA50(ctx, base);
25855: 	// b 0x823e8884
25856: 	goto loc_823E8884;
25857: loc_823E8764:
25858: 	// li r3,3
25859: 	ctx.r3.s64 = 3;
25860: 	// b 0x823e8888
25861: 	goto loc_823E8888;
25862: loc_823E876C:
25863: 	// bl 0x82223348
25864: 	ctx.lr = 0x823E8770;
25865: 	sub_82223348(ctx, base);
25866: 	// mr r11,r3
25867: 	ctx.r11.u64 = ctx.r3.u64;
25868: 	// li r3,14
25869: 	ctx.r3.s64 = 14;
Call sub_823EBCC8 harmonyrecomp_recomp.17.cpp:26018 function=sub_823E8500 : sub_823EBCC8(ctx, base);
--- CONTEXT 25968-26043 ---
25968: 	// b 0x823e8884
25969: 	goto loc_823E8884;
25970: loc_823E882C:
25971: 	// bl 0x82223348
25972: 	ctx.lr = 0x823E8830;
25973: 	sub_82223348(ctx, base);
25974: 	// mr r11,r3
25975: 	ctx.r11.u64 = ctx.r3.u64;
25976: 	// li r3,16
25977: 	ctx.r3.s64 = 16;
25978: 	// lwz r4,4(r11)
25979: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
25980: 	// bl 0x82445228
25981: 	ctx.lr = 0x823E8840;
25982: 	sub_82445228(ctx, base);
25983: 	// clrlwi. r11,r3,24
25984: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
25985: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25986: 	// beq 0x823e8890
25987: 	if (ctx.cr0.eq) goto loc_823E8890;
25988: 	// lwz r11,412(r31)
25989: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 412);
25990: 	// cmpwi cr6,r11,0
25991: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25992: 	// ble cr6,0x823e8d14
25993: 	if (!ctx.cr6.gt) goto loc_823E8D14;
25994: 	// lwz r11,348(r31)
25995: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 348);
25996: 	// lwz r10,424(r31)
25997: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 424);
25998: 	// addi r11,r11,88
25999: 	ctx.r11.s64 = ctx.r11.s64 + 88;
26000: 	// rlwinm r11,r11,2,0,29
26001: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
26002: 	// lwzx r11,r11,r31
26003: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
26004: 	// rlwinm r11,r11,2,0,29
26005: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
26006: 	// lwzx r11,r11,r10
26007: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
26008: 	// cmplwi cr6,r11,0
26009: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26010: 	// beq cr6,0x823e8764
26011: 	if (ctx.cr6.eq) goto loc_823E8764;
26012: 	// li r4,0
26013: 	ctx.r4.s64 = 0;
26014: 	// mr r3,r31
26015: 	ctx.r3.u64 = ctx.r31.u64;
26016: 	// bl 0x823ebcc8
26017: 	ctx.lr = 0x823E8884;
26018: 	sub_823EBCC8(ctx, base);
26019: loc_823E8884:
26020: 	// li r3,4
26021: 	ctx.r3.s64 = 4;
26022: loc_823E8888:
26023: 	// bl 0x823dc270
26024: 	ctx.lr = 0x823E888C;
26025: 	sub_823DC270(ctx, base);
26026: 	// b 0x823e8d14
26027: 	goto loc_823E8D14;
26028: loc_823E8890:
26029: 	// bl 0x82223348
26030: 	ctx.lr = 0x823E8894;
26031: 	sub_82223348(ctx, base);
26032: 	// mr r11,r3
26033: 	ctx.r11.u64 = ctx.r3.u64;
26034: 	// li r3,1
26035: 	ctx.r3.s64 = 1;
26036: 	// lwz r30,4(r11)
26037: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
26038: 	// mr r4,r30
26039: 	ctx.r4.u64 = ctx.r30.u64;
26040: 	// bl 0x824451b0
26041: 	ctx.lr = 0x823E88A8;
26042: 	sub_824451B0(ctx, base);
26043: 	// clrlwi. r11,r3,24
Definition sub_823EBCC8 harmonyrecomp_recomp.17.cpp:33726 function=sub_823EBCC8 : DEFINE_REX_FUNC(sub_823EBCC8) {

=== SOURCE harmonyrecomp_recomp.18.cpp; SHA-256 before/after: 6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6 ===
Call sub_823E7FC8 harmonyrecomp_recomp.18.cpp:65704 function=sub_82417E48 : sub_823E7FC8(ctx, base);
--- CONTEXT 65654-65729 ---
65654: 	// mr. r31,r3
65655: 	ctx.r31.u64 = ctx.r3.u64;
65656: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
65657: 	// beq 0x824180e0
65658: 	if (ctx.cr0.eq) goto loc_824180E0;
65659: 	// mr r7,r25
65660: 	ctx.r7.u64 = ctx.r25.u64;
65661: 	// lwz r27,900(r22)
65662: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
65663: 	// mr r6,r24
65664: 	ctx.r6.u64 = ctx.r24.u64;
65665: 	// mr r5,r28
65666: 	ctx.r5.u64 = ctx.r28.u64;
65667: 	// mr r4,r29
65668: 	ctx.r4.u64 = ctx.r29.u64;
65669: 	// mr r3,r31
65670: 	ctx.r3.u64 = ctx.r31.u64;
65671: 	// bl 0x823d9de8
65672: 	ctx.lr = 0x82418150;
65673: 	sub_823D9DE8(ctx, base);
65674: 	// lis r11,-32225
65675: 	ctx.r11.s64 = -2111897600;
65676: 	// stw r23,156(r31)
65677: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
65678: 	// li r3,6
65679: 	ctx.r3.s64 = 6;
65680: 	// addi r11,r11,-31768
65681: 	ctx.r11.s64 = ctx.r11.s64 + -31768;
65682: 	// stw r11,0(r31)
65683: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
65684: 	// bl 0x82419f88
65685: 	ctx.lr = 0x82418168;
65686: 	sub_82419F88(ctx, base);
65687: 	// li r5,0
65688: 	ctx.r5.s64 = 0;
65689: 	// li r4,532
65690: 	ctx.r4.s64 = 532;
65691: 	// lwz r3,4(r30)
65692: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65693: 	// bl 0x825fc4b0
65694: 	ctx.lr = 0x82418178;
65695: 	sub_825FC4B0(ctx, base);
65696: 	// cmplwi r3,0
65697: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65698: 	// beq 0x8241818c
65699: 	if (ctx.cr0.eq) goto loc_8241818C;
65700: 	// mr r4,r31
65701: 	ctx.r4.u64 = ctx.r31.u64;
65702: 	// bl 0x823e7fc8
65703: 	ctx.lr = 0x82418188;
65704: 	sub_823E7FC8(ctx, base);
65705: 	// b 0x82418190
65706: 	goto loc_82418190;
65707: loc_8241818C:
65708: 	// mr r3,r23
65709: 	ctx.r3.u64 = ctx.r23.u64;
65710: loc_82418190:
65711: 	// stw r3,156(r31)
65712: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
65713: 	// mr r4,r27
65714: 	ctx.r4.u64 = ctx.r27.u64;
65715: 	// stw r28,340(r3)
65716: 	REX_STORE_U32(ctx.r3.u32 + 340, ctx.r28.u32);
65717: 	// lwz r3,156(r31)
65718: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
65719: 	// bl 0x823e8100
65720: 	ctx.lr = 0x824181A4;
65721: 	sub_823E8100(ctx, base);
65722: 	// b 0x824194e4
65723: 	goto loc_824194E4;
65724: loc_824181A8:
65725: 	// li r5,0
65726: 	ctx.r5.s64 = 0;
65727: 	// lwz r3,4(r30)
65728: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65729: 	// li r4,160
Call sub_823E8100 harmonyrecomp_recomp.18.cpp:65721 function=sub_82417E48 : sub_823E8100(ctx, base);
--- CONTEXT 65671-65746 ---
65671: 	// bl 0x823d9de8
65672: 	ctx.lr = 0x82418150;
65673: 	sub_823D9DE8(ctx, base);
65674: 	// lis r11,-32225
65675: 	ctx.r11.s64 = -2111897600;
65676: 	// stw r23,156(r31)
65677: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
65678: 	// li r3,6
65679: 	ctx.r3.s64 = 6;
65680: 	// addi r11,r11,-31768
65681: 	ctx.r11.s64 = ctx.r11.s64 + -31768;
65682: 	// stw r11,0(r31)
65683: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
65684: 	// bl 0x82419f88
65685: 	ctx.lr = 0x82418168;
65686: 	sub_82419F88(ctx, base);
65687: 	// li r5,0
65688: 	ctx.r5.s64 = 0;
65689: 	// li r4,532
65690: 	ctx.r4.s64 = 532;
65691: 	// lwz r3,4(r30)
65692: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65693: 	// bl 0x825fc4b0
65694: 	ctx.lr = 0x82418178;
65695: 	sub_825FC4B0(ctx, base);
65696: 	// cmplwi r3,0
65697: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65698: 	// beq 0x8241818c
65699: 	if (ctx.cr0.eq) goto loc_8241818C;
65700: 	// mr r4,r31
65701: 	ctx.r4.u64 = ctx.r31.u64;
65702: 	// bl 0x823e7fc8
65703: 	ctx.lr = 0x82418188;
65704: 	sub_823E7FC8(ctx, base);
65705: 	// b 0x82418190
65706: 	goto loc_82418190;
65707: loc_8241818C:
65708: 	// mr r3,r23
65709: 	ctx.r3.u64 = ctx.r23.u64;
65710: loc_82418190:
65711: 	// stw r3,156(r31)
65712: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
65713: 	// mr r4,r27
65714: 	ctx.r4.u64 = ctx.r27.u64;
65715: 	// stw r28,340(r3)
65716: 	REX_STORE_U32(ctx.r3.u32 + 340, ctx.r28.u32);
65717: 	// lwz r3,156(r31)
65718: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
65719: 	// bl 0x823e8100
65720: 	ctx.lr = 0x824181A4;
65721: 	sub_823E8100(ctx, base);
65722: 	// b 0x824194e4
65723: 	goto loc_824194E4;
65724: loc_824181A8:
65725: 	// li r5,0
65726: 	ctx.r5.s64 = 0;
65727: 	// lwz r3,4(r30)
65728: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65729: 	// li r4,160
65730: 	ctx.r4.s64 = 160;
65731: 	// bl 0x825fc4b0
65732: 	ctx.lr = 0x824181B8;
65733: 	sub_825FC4B0(ctx, base);
65734: 	// cmplwi r3,0
65735: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65736: 	// beq 0x824180e0
65737: 	if (ctx.cr0.eq) goto loc_824180E0;
65738: 	// mr r8,r25
65739: 	ctx.r8.u64 = ctx.r25.u64;
65740: 	// lwz r4,900(r22)
65741: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
65742: 	// mr r7,r24
65743: 	ctx.r7.u64 = ctx.r24.u64;
65744: 	// mr r6,r28
65745: 	ctx.r6.u64 = ctx.r28.u64;
65746: 	// mr r5,r29

=== SOURCE harmonyrecomp_recomp.19.cpp; SHA-256 before/after: C66B944B4480BBA4D1D2CBB2EA735D70A4E05CC0BC498DC35F21B68A6219FFCA ===

=== SOURCE harmonyrecomp_recomp.2.cpp; SHA-256 before/after: 3776984A7A5CD926770BD1077F528767DCF6296E42509D3037FC72DB73432FA0 ===

=== SOURCE harmonyrecomp_recomp.20.cpp; SHA-256 before/after: C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81 ===

=== SOURCE harmonyrecomp_recomp.21.cpp; SHA-256 before/after: 8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD ===

=== SOURCE harmonyrecomp_recomp.22.cpp; SHA-256 before/after: BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47 ===

=== SOURCE harmonyrecomp_recomp.23.cpp; SHA-256 before/after: 10336D17D151424734569634069E2394C39C29A32082C4F431D05F5188395A01 ===

=== SOURCE harmonyrecomp_recomp.24.cpp; SHA-256 before/after: 77D5729CDEBDDCF9014B588F00D8AC3AE2872177493810705BC6D20EF83E92A8 ===

=== SOURCE harmonyrecomp_recomp.25.cpp; SHA-256 before/after: 6BE654A41D2AF5276A4102B0DDA38A84C8052F772AC3E55A402D4A06BB9B910B ===

=== SOURCE harmonyrecomp_recomp.26.cpp; SHA-256 before/after: 57896275D0397B4FC9EFC493A3616FDE91BFD5D8078950620A88121BFB1A1FE9 ===

=== SOURCE harmonyrecomp_recomp.27.cpp; SHA-256 before/after: 4B3C94D063EEBB48C1DDC3D275192169E3BBEBA42FEBDF8F39D2438AF4119826 ===

=== SOURCE harmonyrecomp_recomp.28.cpp; SHA-256 before/after: 9F5D516E08F3628C3B21F34AC56AC2293B76DA19723FAF4D2048A7252CD49578 ===

=== SOURCE harmonyrecomp_recomp.29.cpp; SHA-256 before/after: 7846C0A84FE5A2DB245042414CA2E2F54D325B9D8F2E63EEEDD087DD68828688 ===

=== SOURCE harmonyrecomp_recomp.3.cpp; SHA-256 before/after: 00B0612E10D529C3F51A2A4CCE8465EF0F9C91E91B218D60BD9AF1ECD670CBA9 ===

=== SOURCE harmonyrecomp_recomp.30.cpp; SHA-256 before/after: 82964FD104FA848E73C7A488A3B51757A66DFA34F5682E27978EDD3E17BB9E17 ===

=== SOURCE harmonyrecomp_recomp.31.cpp; SHA-256 before/after: 01363A460E46348AF4719A0CE0C8783EDFA40DD37FB88C9E80A909B47EB0B48A ===

=== SOURCE harmonyrecomp_recomp.32.cpp; SHA-256 before/after: 8D323CC30231A20B3948B348147E3EE0266B8B533C8EE6F5FF8D9918D814E48E ===

=== SOURCE harmonyrecomp_recomp.33.cpp; SHA-256 before/after: 02630488898607FF7902774EF40FBDCBDB5FEF2ED2B002EF06D07252190901DD ===

=== SOURCE harmonyrecomp_recomp.34.cpp; SHA-256 before/after: DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F ===

=== SOURCE harmonyrecomp_recomp.35.cpp; SHA-256 before/after: 264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64 ===

=== SOURCE harmonyrecomp_recomp.36.cpp; SHA-256 before/after: 02BA875925D569A52F9C1009D8613A2C7E7FB38B84DEEDBB51F5907E86DB9BC0 ===

=== SOURCE harmonyrecomp_recomp.37.cpp; SHA-256 before/after: 5945D373E3A48F3BB03FF04DE9A38070BBABE357BE7504006595CE36EA843941 ===

=== SOURCE harmonyrecomp_recomp.38.cpp; SHA-256 before/after: 9A1CBFA00838D62777AF8EA329A42403B9C5FE509E976732B2F287350D1FD270 ===

=== SOURCE harmonyrecomp_recomp.39.cpp; SHA-256 before/after: FB5B4A5C5FC551B6BB24C3ABFACFCF3C3E339763E2804043B4CF5EA02EC56B18 ===

=== SOURCE harmonyrecomp_recomp.4.cpp; SHA-256 before/after: CF372DA23DA98D82BAA2D697BFFC8A02D308F984B6B0B6128694BD6CC5D476D2 ===

=== SOURCE harmonyrecomp_recomp.40.cpp; SHA-256 before/after: 95AE23059BC3441070D7329FB0E577F513865AC87B3ED03C00A778F6337BD943 ===

=== SOURCE harmonyrecomp_recomp.41.cpp; SHA-256 before/after: A9130CEAE4DF387C090C2FC35D92717F5B9E203384D58C388AB2814D22AE3121 ===

=== SOURCE harmonyrecomp_recomp.42.cpp; SHA-256 before/after: 36E2E1DDCF2D330FCBFC611E5BEF076876A3B9180AD1F2648D687CFE77DAE288 ===

=== SOURCE harmonyrecomp_recomp.43.cpp; SHA-256 before/after: E63DF6B8C94E6E5EDA5EAFA03407240FDC9B775BE5A0A903D724F270C890C77C ===

=== SOURCE harmonyrecomp_recomp.44.cpp; SHA-256 before/after: E28D5BB326D8E847859AD5C82CF792253CFC876847B343FB98628058A74F412A ===

=== SOURCE harmonyrecomp_recomp.45.cpp; SHA-256 before/after: 7745F7A0730D930C9BDFE1F9CA816AE5F8390043C22347D5C3D8C8A4C1A45396 ===

=== SOURCE harmonyrecomp_recomp.46.cpp; SHA-256 before/after: FB02F92CD101B7DD4B95DEEFF6C91AF6FD5D5A97ADC8ED4F80BE38E83634C4C9 ===

=== SOURCE harmonyrecomp_recomp.47.cpp; SHA-256 before/after: 7BF9059F9869464DCF1BF7CE2773DE856FD352C1EDFB774F4861F6A869ED047D ===

=== SOURCE harmonyrecomp_recomp.48.cpp; SHA-256 before/after: C3FC318CB45C12FAFD220DAB550794762A837ED7ADE02E56EC1A9742D93C4758 ===

=== SOURCE harmonyrecomp_recomp.49.cpp; SHA-256 before/after: 43DD25C201C02BB0A21BE2167F55CC7C47BC1489067F8BDA51DEF0E76592678C ===

=== SOURCE harmonyrecomp_recomp.5.cpp; SHA-256 before/after: 4B05DE70285BC93DE6938289260C13ACF37B812B22DE4A2A5E457DCD70069258 ===

=== SOURCE harmonyrecomp_recomp.50.cpp; SHA-256 before/after: 7AF8FDF4208E99B58D5F81CFDDC7AD5271F4BBD2D1B07C1B92672261459B11B3 ===

=== SOURCE harmonyrecomp_recomp.51.cpp; SHA-256 before/after: 84E7CFE075785412D92726E05321C3FA691FF9DE34F056CD7A33751F1ED6CD13 ===

=== SOURCE harmonyrecomp_recomp.52.cpp; SHA-256 before/after: 81E81DFA876ADFF2F2C43C58D0966A43D2B1B3AA596A373AD473562426605DCD ===

=== SOURCE harmonyrecomp_recomp.53.cpp; SHA-256 before/after: 1068A65828E871A4261420910ED29E27552928CF92C206B7894B0BAA374D9F0C ===

=== SOURCE harmonyrecomp_recomp.54.cpp; SHA-256 before/after: 548E40722183CAD3D8F8A0BB3ED1A19E39D6F5B041E1A83784507B33AA2DAFF8 ===

=== SOURCE harmonyrecomp_recomp.55.cpp; SHA-256 before/after: 7C5CEC90D3B5201819C55E2A472B7B9C684BEE5B1F9344F652F2F65F5148D17B ===

=== SOURCE harmonyrecomp_recomp.56.cpp; SHA-256 before/after: 92E1432DFC643D63EB24063741E4022D726FC4E15BBB3F78E0B399CC935826B7 ===

=== SOURCE harmonyrecomp_recomp.57.cpp; SHA-256 before/after: 3C31E9F43E931AFA0D4BCA9D50C3F0C3B58BD9E41553074511C846FB6C6A7DC8 ===

=== SOURCE harmonyrecomp_recomp.58.cpp; SHA-256 before/after: 12F12C3B6C5C095D48018ACBBCFC9261B94C86E0515673CA4E92998DBE38028C ===

=== SOURCE harmonyrecomp_recomp.59.cpp; SHA-256 before/after: 6803E94086EFFA9FE635A52589AA17980DF9A4338AC2B3B14D4BC376E1CD6C50 ===

=== SOURCE harmonyrecomp_recomp.6.cpp; SHA-256 before/after: 8650C6DA97E4DAAF39A62BB539F006CFEC6D1546F272A276FCAE49E8FC1F7569 ===

=== SOURCE harmonyrecomp_recomp.60.cpp; SHA-256 before/after: 11A36A2AB4F4EBDBE02690FD99872244F1C4BB8CC7C87E6B4A653CD0DC1185EA ===

=== SOURCE harmonyrecomp_recomp.61.cpp; SHA-256 before/after: 4DE10BF35E8FEE2EDE5464D15AA5613D02487C55DFB867286116C6D924415F27 ===

=== SOURCE harmonyrecomp_recomp.62.cpp; SHA-256 before/after: AC678D839F378306749A07CA66E7ECF269B69234F75E57E1688C3FA7685A0BF0 ===

=== SOURCE harmonyrecomp_recomp.63.cpp; SHA-256 before/after: AFE3AAC9A8D6D3152EAB41E0157971883AAEF0AEDB722CFBBCBCE03EB2F65603 ===

=== SOURCE harmonyrecomp_recomp.64.cpp; SHA-256 before/after: 8966181EF1197D9544AB293F782208105CCF8C7C41CCB86FCCB5DE0093B611ED ===

=== SOURCE harmonyrecomp_recomp.65.cpp; SHA-256 before/after: FEBB18FE91838D682D7A1377965183863EDEB9AEE2BF7DB913304228994F79F9 ===

=== SOURCE harmonyrecomp_recomp.7.cpp; SHA-256 before/after: 74196838C75C43F71EBD74065555F8CE6B119502E15EFE21A4A8C0066BB6801F ===

=== SOURCE harmonyrecomp_recomp.8.cpp; SHA-256 before/after: 3EE19708BE912746E059DA3FEE58321D5279C012284232EFA5FC41AE7CC34A86 ===

=== SOURCE harmonyrecomp_recomp.9.cpp; SHA-256 before/after: 2742AB8CC71B27DDA65788C38873946D6B2B7191789AEE623EDC9B4BDF4731ED ===

=== SUMMARY ===
sub_823E7FC8 : definitions=1, direct calls=1, other text references=0; contexts printed: calls=1, other=0
sub_823E8100 : definitions=1, direct calls=1, other text references=0; contexts printed: calls=1, other=0
sub_823E8500 : definitions=1, direct calls=1, other text references=0; contexts printed: calls=1, other=0
sub_823EBCC8 : definitions=1, direct calls=3, other text references=0; contexts printed: calls=3, other=0
Warnings: 0
END OF COMPLETE SCAN. An interrupted or failed report without this marker is incomplete.
```
<!-- REPORT-OBJECT-END -->

## Manager report

Original project filename: `menu-manager-provenance-5aa7455a5d8c4071803290ccdf4d0ac3.txt`  
Project-export SHA-256: `CA3E7E7F3584B5BE74F247C6C74CD58100FC273F9FBED85AEA3B22CDAE17D773`  
Original length: 71260 bytes; UTF-8 without BOM; 1766 CRLF and 67 LF line endings.

<!-- REPORT-MANAGER-BEGIN -->
```text
READ-ONLY STATIC TRACE: CANDIDATE MENU MANAGER PROVENANCE
Reads numbered default generated C++ files and writes only this report; no process memory, injection, build, launch, game, assets or saves are touched.
Paths may contain personal information. Matches and source control flow do not prove live execution, object identity, manager reachability or equipment-slot behavior.
The scan does not resolve indirect dispatch, split numeric addresses, other modules or runtime state. Contexts may cross function boundaries.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default; numbered source count: 66
Targets: sub_82416FC8, sub_82417900, sub_82417A60; complete definitions plus direct-call and other-reference contexts capped at 12 per target per category. All matching lines are listed.

=== SOURCE harmonyrecomp_recomp.0.cpp; SHA-256 before/after: 910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5 ===

=== SOURCE harmonyrecomp_recomp.1.cpp; SHA-256 before/after: C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128 ===

=== SOURCE harmonyrecomp_recomp.10.cpp; SHA-256 before/after: A938845176EA7359A2169081FCFA24CB79BDAD8AF9B00B21A17B751269215B77 ===

=== SOURCE harmonyrecomp_recomp.11.cpp; SHA-256 before/after: AE2C5723030802BB165B51C6E4072972EBB74165C3C06B5936B358368B8CF1CA ===

=== SOURCE harmonyrecomp_recomp.12.cpp; SHA-256 before/after: E5A9D2E1BE837EF2F1AC13CA0C7AC44B8EF35C50D28A8C5A8EBADCD44D1E0989 ===

=== SOURCE harmonyrecomp_recomp.13.cpp; SHA-256 before/after: E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC ===

=== SOURCE harmonyrecomp_recomp.14.cpp; SHA-256 before/after: 73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C ===

=== SOURCE harmonyrecomp_recomp.15.cpp; SHA-256 before/after: 1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD ===

=== SOURCE harmonyrecomp_recomp.16.cpp; SHA-256 before/after: 54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8 ===

=== SOURCE harmonyrecomp_recomp.17.cpp; SHA-256 before/after: 8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD ===

=== SOURCE harmonyrecomp_recomp.18.cpp; SHA-256 before/after: 6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6 ===
Definition sub_82416FC8 harmonyrecomp_recomp.18.cpp:62874 function=sub_82416FC8 : DEFINE_REX_FUNC(sub_82416FC8) {
--- COMPLETE DEFINITION lines 62874-63022 ---
62874: DEFINE_REX_FUNC(sub_82416FC8) {
62875: 	REX_FUNC_PROLOGUE();
62876: 	uint32_t ea{};
62877: 	// mflr r12
62878: 	ctx.r12.u64 = ctx.lr;
62879: 	// bl 0x827566bc
62880: 	ctx.lr = 0x82416FD0;
62881: 	__savegprlr_29(ctx, base);
62882: 	// stwu r1,-112(r1)
62883: 	ea = -112 + ctx.r1.u32;
62884: 	REX_STORE_U32(ea, ctx.r1.u32);
62885: 	ctx.r1.u32 = ea;
62886: 	// li r30,1
62887: 	ctx.r30.s64 = 1;
62888: 	// mr r29,r3
62889: 	ctx.r29.u64 = ctx.r3.u64;
62890: 	// stb r30,925(r3)
62891: 	REX_STORE_U8(ctx.r3.u32 + 925, ctx.r30.u8);
62892: 	// bl 0x8245cce8
62893: 	ctx.lr = 0x82416FE4;
62894: 	sub_8245CCE8(ctx, base);
62895: 	// stw r3,928(r29)
62896: 	REX_STORE_U32(ctx.r29.u32 + 928, ctx.r3.u32);
62897: 	// lis r11,-32110
62898: 	ctx.r11.s64 = -2104360960;
62899: 	// lis r10,-32110
62900: 	ctx.r10.s64 = -2104360960;
62901: 	// lwz r6,-9668(r11)
62902: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r11.u32 + -9668);
62903: 	// lwz r4,-13188(r10)
62904: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r10.u32 + -13188);
62905: 	// lwz r3,12(r6)
62906: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r6.u32 + 12);
62907: 	// bl 0x826178b0
62908: 	ctx.lr = 0x82417000;
62909: 	sub_826178B0(ctx, base);
62910: 	// li r5,101
62911: 	ctx.r5.s64 = 101;
62912: 	// lwz r3,0(r6)
62913: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r6.u32 + 0);
62914: 	// bl 0x826177a8
62915: 	ctx.lr = 0x8241700C;
62916: 	sub_826177A8(ctx, base);
62917: 	// li r31,0
62918: 	ctx.r31.s64 = 0;
62919: 	// stw r31,912(r29)
62920: 	REX_STORE_U32(ctx.r29.u32 + 912, ctx.r31.u32);
62921: 	// bl 0x82223348
62922: 	ctx.lr = 0x82417018;
62923: 	sub_82223348(ctx, base);
62924: 	// mr r11,r3
62925: 	ctx.r11.u64 = ctx.r3.u64;
62926: 	// lis r10,-32110
62927: 	ctx.r10.s64 = -2104360960;
62928: 	// li r9,500
62929: 	ctx.r9.s64 = 500;
62930: 	// li r8,100
62931: 	ctx.r8.s64 = 100;
62932: 	// mr r3,r29
62933: 	ctx.r3.u64 = ctx.r29.u64;
62934: 	// lwz r7,4(r11)
62935: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62936: 	// lwz r11,-9696(r10)
62937: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + -9696);
62938: 	// rlwinm r10,r7,2,0,29
62939: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r7.u32 | (ctx.r7.u64 << 32), 2) & 0xFFFFFFFC;
62940: 	// lwzx r11,r10,r11
62941: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
62942: 	// stw r9,24(r11)
62943: 	REX_STORE_U32(ctx.r11.u32 + 24, ctx.r9.u32);
62944: 	// stw r8,28(r11)
62945: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r8.u32);
62946: 	// bl 0x82419b78
62947: 	ctx.lr = 0x82417048;
62948: 	sub_82419B78(ctx, base);
62949: 	// lwz r9,900(r29)
62950: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r29.u32 + 900);
62951: 	// li r11,-1
62952: 	ctx.r11.s64 = -1;
62953: 	// li r10,2
62954: 	ctx.r10.s64 = 2;
62955: 	// li r6,1
62956: 	ctx.r6.s64 = 1;
62957: 	// li r5,0
62958: 	ctx.r5.s64 = 0;
62959: 	// stw r31,0(r9)
62960: 	REX_STORE_U32(ctx.r9.u32 + 0, ctx.r31.u32);
62961: 	// mr r3,r29
62962: 	ctx.r3.u64 = ctx.r29.u64;
62963: 	// stw r31,4(r9)
62964: 	REX_STORE_U32(ctx.r9.u32 + 4, ctx.r31.u32);
62965: 	// stw r31,16(r9)
62966: 	REX_STORE_U32(ctx.r9.u32 + 16, ctx.r31.u32);
62967: 	// stb r30,20(r9)
62968: 	REX_STORE_U8(ctx.r9.u32 + 20, ctx.r30.u8);
62969: 	// stb r30,21(r9)
62970: 	REX_STORE_U8(ctx.r9.u32 + 21, ctx.r30.u8);
62971: 	// stb r31,22(r9)
62972: 	REX_STORE_U8(ctx.r9.u32 + 22, ctx.r31.u8);
62973: 	// stw r31,24(r9)
62974: 	REX_STORE_U32(ctx.r9.u32 + 24, ctx.r31.u32);
62975: 	// stw r11,8(r9)
62976: 	REX_STORE_U32(ctx.r9.u32 + 8, ctx.r11.u32);
62977: 	// stw r11,12(r9)
62978: 	REX_STORE_U32(ctx.r9.u32 + 12, ctx.r11.u32);
62979: 	// lwz r8,928(r29)
62980: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r29.u32 + 928);
62981: 	// lwz r9,900(r29)
62982: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r29.u32 + 900);
62983: 	// stw r8,0(r9)
62984: 	REX_STORE_U32(ctx.r9.u32 + 0, ctx.r8.u32);
62985: 	// lwz r9,900(r29)
62986: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r29.u32 + 900);
62987: 	// stw r30,8(r9)
62988: 	REX_STORE_U32(ctx.r9.u32 + 8, ctx.r30.u32);
62989: 	// lwz r9,900(r29)
62990: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r29.u32 + 900);
62991: 	// stw r10,12(r9)
62992: 	REX_STORE_U32(ctx.r9.u32 + 12, ctx.r10.u32);
62993: 	// lwz r10,904(r29)
62994: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r29.u32 + 904);
62995: 	// stw r31,0(r10)
62996: 	REX_STORE_U32(ctx.r10.u32 + 0, ctx.r31.u32);
62997: 	// stw r11,4(r10)
62998: 	REX_STORE_U32(ctx.r10.u32 + 4, ctx.r11.u32);
62999: 	// stw r11,8(r10)
63000: 	REX_STORE_U32(ctx.r10.u32 + 8, ctx.r11.u32);
63001: 	// lwz r10,908(r29)
63002: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r29.u32 + 908);
63003: 	// stw r11,0(r10)
63004: 	REX_STORE_U32(ctx.r10.u32 + 0, ctx.r11.u32);
63005: 	// stw r11,4(r10)
63006: 	REX_STORE_U32(ctx.r10.u32 + 4, ctx.r11.u32);
63007: 	// lwz r4,920(r29)
63008: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r29.u32 + 920);
63009: 	// bl 0x82417e48
63010: 	ctx.lr = 0x824170C4;
63011: 	sub_82417E48(ctx, base);
63012: 	// li r3,6
63013: 	ctx.r3.s64 = 6;
63014: 	// bl 0x823dc270
63015: 	ctx.lr = 0x824170CC;
63016: 	sub_823DC270(ctx, base);
63017: 	// addi r1,r1,112
63018: 	ctx.r1.s64 = ctx.r1.s64 + 112;
63019: 	// b 0x8275670c
63020: 	__restgprlr_29(ctx, base);
63021: 	return;
63022: }
Direct call or tail-call sub_82416FC8 harmonyrecomp_recomp.18.cpp:63807 function=sub_824172F8 : sub_82416FC8(ctx, base);
--- CONTEXT 63747-63847 ---
63747: 	// cmplwi cr6,r9,0
63748: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
63749: 	// beq cr6,0x8241783c
63750: 	if (ctx.cr6.eq) goto loc_8241783C;
63751: 	// li r10,6
63752: 	ctx.r10.s64 = 6;
63753: 	// mr r11,r9
63754: 	ctx.r11.u64 = ctx.r9.u64;
63755: 	// mtctr r10
63756: 	ctx.ctr.u64 = ctx.r10.u64;
63757: loc_824175A4:
63758: 	// lwzu r10,4(r11)
63759: 	ea = 4 + ctx.r11.u32;
63760: 	ctx.r10.u64 = REX_LOAD_U32(ea);
63761: 	ctx.r11.u32 = ea;
63762: 	// lwz r10,0(r10)
63763: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
63764: 	// stb r23,85(r10)
63765: 	REX_STORE_U8(ctx.r10.u32 + 85, ctx.r23.u8);
63766: 	// bdnz 0x824175a4
63767: 	--ctx.ctr.u64;
63768: 	if (ctx.ctr.u32 != 0) goto loc_824175A4;
63769: 	// stw r24,32(r9)
63770: 	REX_STORE_U32(ctx.r9.u32 + 32, ctx.r24.u32);
63771: 	// b 0x8241783c
63772: 	goto loc_8241783C;
63773: loc_824175BC:
63774: 	// lfs f0,12(r31)
63775: 	ctx.fpscr.disableFlushMode();
63776: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 12);
63777: 	ctx.f0.f64 = double(temp.f32);
63778: 	// lis r11,-32240
63779: 	ctx.r11.s64 = -2112880640;
63780: 	// fadds f13,f0,f22
63781: 	ctx.f13.f64 = double(float(ctx.f0.f64 + ctx.f22.f64));
63782: 	// stfs f13,12(r31)
63783: 	temp.f32 = float(ctx.f13.f64);
63784: 	REX_STORE_U32(ctx.r31.u32 + 12, temp.u32);
63785: 	// addi r11,r11,14496
63786: 	ctx.r11.s64 = ctx.r11.s64 + 14496;
63787: 	// lfs f0,396(r11)
63788: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 396);
63789: 	ctx.f0.f64 = double(temp.f32);
63790: 	// fcmpu cr6,f13,f0
63791: 	ctx.cr6.compare(ctx.f13.f64, ctx.f0.f64);
63792: 	// blt cr6,0x8241783c
63793: 	if (ctx.cr6.lt) goto loc_8241783C;
63794: 	// lbz r11,796(r31)
63795: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 796);
63796: 	// stfs f0,12(r31)
63797: 	temp.f32 = float(ctx.f0.f64);
63798: 	REX_STORE_U32(ctx.r31.u32 + 12, temp.u32);
63799: 	// cmplwi r11,0
63800: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63801: 	// bne 0x8241783c
63802: 	if (!ctx.cr0.eq) goto loc_8241783C;
63803: 	// mr r3,r31
63804: 	ctx.r3.u64 = ctx.r31.u64;
63805: 	// bl 0x82416fc8
63806: 	ctx.lr = 0x824175F4;
63807: 	sub_82416FC8(ctx, base);
63808: 	// li r11,5
63809: 	ctx.r11.s64 = 5;
63810: 	// b 0x824174e8
63811: 	goto loc_824174E8;
63812: loc_824175FC:
63813: 	// lwz r3,928(r31)
63814: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 928);
63815: 	// mr r30,r24
63816: 	ctx.r30.u64 = ctx.r24.u64;
63817: 	// cmplwi cr6,r3,0
63818: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
63819: 	// beq cr6,0x82417638
63820: 	if (ctx.cr6.eq) goto loc_82417638;
63821: 	// bl 0x8245cd58
63822: 	ctx.lr = 0x82417610;
63823: 	sub_8245CD58(ctx, base);
63824: 	// cmplwi r3,0
63825: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
63826: 	// beq 0x82417638
63827: 	if (ctx.cr0.eq) goto loc_82417638;
63828: 	// lwz r3,2340(r3)
63829: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 2340);
63830: 	// lwz r11,0(r3)
63831: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
63832: 	// lwz r11,156(r11)
63833: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
63834: 	// mtctr r11
63835: 	ctx.ctr.u64 = ctx.r11.u64;
63836: 	// bctrl 
63837: 	ctx.lr = 0x8241762C;
63838: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
63839: 	// clrlwi. r11,r3,24
63840: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
63841: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
63842: 	// beq 0x82417638
63843: 	if (ctx.cr0.eq) goto loc_82417638;
63844: 	// mr r30,r23
63845: 	ctx.r30.u64 = ctx.r23.u64;
63846: loc_82417638:
63847: 	// lbz r11,918(r31)
Direct call or tail-call sub_82417A60 harmonyrecomp_recomp.18.cpp:63867 function=sub_824172F8 : sub_82417A60(ctx, base);
--- CONTEXT 63807-63907 ---
63807: 	sub_82416FC8(ctx, base);
63808: 	// li r11,5
63809: 	ctx.r11.s64 = 5;
63810: 	// b 0x824174e8
63811: 	goto loc_824174E8;
63812: loc_824175FC:
63813: 	// lwz r3,928(r31)
63814: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 928);
63815: 	// mr r30,r24
63816: 	ctx.r30.u64 = ctx.r24.u64;
63817: 	// cmplwi cr6,r3,0
63818: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
63819: 	// beq cr6,0x82417638
63820: 	if (ctx.cr6.eq) goto loc_82417638;
63821: 	// bl 0x8245cd58
63822: 	ctx.lr = 0x82417610;
63823: 	sub_8245CD58(ctx, base);
63824: 	// cmplwi r3,0
63825: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
63826: 	// beq 0x82417638
63827: 	if (ctx.cr0.eq) goto loc_82417638;
63828: 	// lwz r3,2340(r3)
63829: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 2340);
63830: 	// lwz r11,0(r3)
63831: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
63832: 	// lwz r11,156(r11)
63833: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
63834: 	// mtctr r11
63835: 	ctx.ctr.u64 = ctx.r11.u64;
63836: 	// bctrl 
63837: 	ctx.lr = 0x8241762C;
63838: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
63839: 	// clrlwi. r11,r3,24
63840: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
63841: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
63842: 	// beq 0x82417638
63843: 	if (ctx.cr0.eq) goto loc_82417638;
63844: 	// mr r30,r23
63845: 	ctx.r30.u64 = ctx.r23.u64;
63846: loc_82417638:
63847: 	// lbz r11,918(r31)
63848: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 918);
63849: 	// cmplwi r11,0
63850: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63851: 	// beq 0x8241764c
63852: 	if (ctx.cr0.eq) goto loc_8241764C;
63853: 	// mr r30,r23
63854: 	ctx.r30.u64 = ctx.r23.u64;
63855: 	// stb r24,918(r31)
63856: 	REX_STORE_U8(ctx.r31.u32 + 918, ctx.r24.u8);
63857: loc_8241764C:
63858: 	// clrlwi. r11,r30,24
63859: 	ctx.r11.u64 = ctx.r30.u32 & 0xFF;
63860: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
63861: 	// bne 0x82417668
63862: 	if (!ctx.cr0.eq) goto loc_82417668;
63863: 	// mr r3,r31
63864: 	ctx.r3.u64 = ctx.r31.u64;
63865: 	// bl 0x82417a60
63866: 	ctx.lr = 0x8241765C;
63867: 	sub_82417A60(ctx, base);
63868: 	// clrlwi r11,r3,24
63869: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
63870: 	// cntlzw r11,r11
63871: 	ctx.r11.u64 = ctx.r11.u32 == 0 ? 32 : __builtin_clz(ctx.r11.u32);
63872: 	// rlwinm r30,r11,27,31,31
63873: 	ctx.r30.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 27) & 0x1;
63874: loc_82417668:
63875: 	// clrlwi. r11,r30,24
63876: 	ctx.r11.u64 = ctx.r30.u32 & 0xFF;
63877: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
63878: 	// beq 0x8241783c
63879: 	if (ctx.cr0.eq) goto loc_8241783C;
63880: 	// lis r10,-32240
63881: 	ctx.r10.s64 = -2112880640;
63882: 	// lwz r11,832(r31)
63883: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 832);
63884: 	// li r9,6
63885: 	ctx.r9.s64 = 6;
63886: 	// stb r24,917(r31)
63887: 	REX_STORE_U8(ctx.r31.u32 + 917, ctx.r24.u8);
63888: 	// addi r10,r10,14496
63889: 	ctx.r10.s64 = ctx.r10.s64 + 14496;
63890: 	// cmpwi cr6,r11,0
63891: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
63892: 	// stb r9,916(r31)
63893: 	REX_STORE_U8(ctx.r31.u32 + 916, ctx.r9.u8);
63894: 	// lfs f0,-2012(r10)
63895: 	ctx.fpscr.disableFlushMode();
63896: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -2012);
63897: 	ctx.f0.f64 = double(temp.f32);
63898: 	// stfs f0,12(r31)
63899: 	temp.f32 = float(ctx.f0.f64);
63900: 	REX_STORE_U32(ctx.r31.u32 + 12, temp.u32);
63901: 	// blt cr6,0x824176b8
63902: 	if (ctx.cr6.lt) goto loc_824176B8;
63903: 	// cmplwi cr6,r11,4
63904: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 4, ctx.xer);
63905: 	// bge cr6,0x824176b8
63906: 	if (!ctx.cr6.lt) goto loc_824176B8;
63907: 	// addi r11,r11,100
Direct call or tail-call sub_82417A60 harmonyrecomp_recomp.18.cpp:63955 function=sub_824172F8 : sub_82417A60(ctx, base);
--- CONTEXT 63895-63995 ---
63895: 	ctx.fpscr.disableFlushMode();
63896: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -2012);
63897: 	ctx.f0.f64 = double(temp.f32);
63898: 	// stfs f0,12(r31)
63899: 	temp.f32 = float(ctx.f0.f64);
63900: 	REX_STORE_U32(ctx.r31.u32 + 12, temp.u32);
63901: 	// blt cr6,0x824176b8
63902: 	if (ctx.cr6.lt) goto loc_824176B8;
63903: 	// cmplwi cr6,r11,4
63904: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 4, ctx.xer);
63905: 	// bge cr6,0x824176b8
63906: 	if (!ctx.cr6.lt) goto loc_824176B8;
63907: 	// addi r11,r11,100
63908: 	ctx.r11.s64 = ctx.r11.s64 + 100;
63909: 	// rlwinm r11,r11,3,0,28
63910: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 3) & 0xFFFFFFF8;
63911: 	// lwzx r11,r11,r31
63912: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
63913: 	// cmplwi cr6,r11,0
63914: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63915: 	// beq cr6,0x824176b8
63916: 	if (ctx.cr6.eq) goto loc_824176B8;
63917: 	// stb r23,153(r11)
63918: 	REX_STORE_U8(ctx.r11.u32 + 153, ctx.r23.u8);
63919: loc_824176B8:
63920: 	// lwz r11,-9904(r29)
63921: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9904);
63922: 	// cmplwi cr6,r11,0
63923: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63924: 	// beq cr6,0x8241783c
63925: 	if (ctx.cr6.eq) goto loc_8241783C;
63926: 	// rotlwi r11,r11,0
63927: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
63928: 	// lwz r11,0(r11)
63929: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
63930: 	// cmplwi cr6,r11,0
63931: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63932: 	// beq cr6,0x8241783c
63933: 	if (ctx.cr6.eq) goto loc_8241783C;
63934: 	// li r10,-1
63935: 	ctx.r10.s64 = -1;
63936: 	// stw r24,36(r11)
63937: 	REX_STORE_U32(ctx.r11.u32 + 36, ctx.r24.u32);
63938: 	// stb r23,52(r11)
63939: 	REX_STORE_U8(ctx.r11.u32 + 52, ctx.r23.u8);
63940: 	// stw r10,44(r11)
63941: 	REX_STORE_U32(ctx.r11.u32 + 44, ctx.r10.u32);
63942: 	// stw r10,48(r11)
63943: 	REX_STORE_U32(ctx.r11.u32 + 48, ctx.r10.u32);
63944: 	// stb r24,53(r11)
63945: 	REX_STORE_U8(ctx.r11.u32 + 53, ctx.r24.u8);
63946: 	// stw r23,32(r11)
63947: 	REX_STORE_U32(ctx.r11.u32 + 32, ctx.r23.u32);
63948: 	// b 0x8241783c
63949: 	goto loc_8241783C;
63950: loc_824176F4:
63951: 	// mr r3,r31
63952: 	ctx.r3.u64 = ctx.r31.u64;
63953: 	// bl 0x82417a60
63954: 	ctx.lr = 0x824176FC;
63955: 	sub_82417A60(ctx, base);
63956: 	// lis r11,-32240
63957: 	ctx.r11.s64 = -2112880640;
63958: 	// lis r10,-32226
63959: 	ctx.r10.s64 = -2111963136;
63960: 	// addi r29,r11,14496
63961: 	ctx.r29.s64 = ctx.r11.s64 + 14496;
63962: 	// addi r10,r10,-2512
63963: 	ctx.r10.s64 = ctx.r10.s64 + -2512;
63964: 	// lis r9,-32228
63965: 	ctx.r9.s64 = -2112094208;
63966: 	// lis r8,-32226
63967: 	ctx.r8.s64 = -2111963136;
63968: 	// lfs f27,14496(r11)
63969: 	ctx.fpscr.disableFlushMode();
63970: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 14496);
63971: 	ctx.f27.f64 = double(temp.f32);
63972: 	// addi r28,r31,800
63973: 	ctx.r28.s64 = ctx.r31.s64 + 800;
63974: 	// lfs f30,-2012(r29)
63975: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + -2012);
63976: 	ctx.f30.f64 = double(temp.f32);
63977: 	// li r26,4
63978: 	ctx.r26.s64 = 4;
63979: 	// lfs f23,-104(r29)
63980: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + -104);
63981: 	ctx.f23.f64 = double(temp.f32);
63982: 	// lis r27,-32112
63983: 	ctx.r27.s64 = -2104492032;
63984: 	// lfs f25,1804(r9)
63985: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + 1804);
63986: 	ctx.f25.f64 = double(temp.f32);
63987: 	// lfs f29,-2244(r29)
63988: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + -2244);
63989: 	ctx.f29.f64 = double(temp.f32);
63990: 	// lfs f26,3016(r10)
63991: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 3016);
63992: 	ctx.f26.f64 = double(temp.f32);
63993: 	// lfd f24,432(r10)
63994: 	ctx.f24.u64 = REX_LOAD_U64(ctx.r10.u32 + 432);
63995: 	// lfs f28,-8400(r8)
Definition sub_82417900 harmonyrecomp_recomp.18.cpp:64278 function=sub_82417900 : DEFINE_REX_FUNC(sub_82417900) {
--- COMPLETE DEFINITION lines 64278-64477 ---
64278: DEFINE_REX_FUNC(sub_82417900) {
64279: 	REX_FUNC_PROLOGUE();
64280: 	uint32_t ea{};
64281: 	// mflr r12
64282: 	ctx.r12.u64 = ctx.lr;
64283: 	// bl 0x827566b8
64284: 	ctx.lr = 0x82417908;
64285: 	__savegprlr_28(ctx, base);
64286: 	// stwu r1,-128(r1)
64287: 	ea = -128 + ctx.r1.u32;
64288: 	REX_STORE_U32(ea, ctx.r1.u32);
64289: 	ctx.r1.u32 = ea;
64290: 	// mr r31,r3
64291: 	ctx.r31.u64 = ctx.r3.u64;
64292: 	// mr r30,r4
64293: 	ctx.r30.u64 = ctx.r4.u64;
64294: 	// cmplwi cr6,r4,1
64295: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 1, ctx.xer);
64296: 	// blt cr6,0x82417930
64297: 	if (ctx.cr6.lt) goto loc_82417930;
64298: 	// beq cr6,0x824179f0
64299: 	if (ctx.cr6.eq) goto loc_824179F0;
64300: 	// cmplwi cr6,r4,3
64301: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 3, ctx.xer);
64302: 	// blt cr6,0x824179bc
64303: 	if (ctx.cr6.lt) goto loc_824179BC;
64304: 	// beq cr6,0x824179b4
64305: 	if (ctx.cr6.eq) goto loc_824179B4;
64306: 	// li r30,0
64307: 	ctx.r30.s64 = 0;
64308: loc_82417930:
64309: 	// li r28,41
64310: 	ctx.r28.s64 = 41;
64311: loc_82417934:
64312: 	// lbz r11,916(r31)
64313: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 916);
64314: 	// li r8,1
64315: 	ctx.r8.s64 = 1;
64316: 	// mr r29,r8
64317: 	ctx.r29.u64 = ctx.r8.u64;
64318: 	// cmplwi cr6,r11,5
64319: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 5, ctx.xer);
64320: 	// bne cr6,0x82417a48
64321: 	if (!ctx.cr6.eq) goto loc_82417A48;
64322: 	// lwz r9,832(r31)
64323: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 832);
64324: 	// li r11,0
64325: 	ctx.r11.s64 = 0;
64326: 	// cmpwi cr6,r9,0
64327: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
64328: 	// blt cr6,0x824179a0
64329: 	if (ctx.cr6.lt) goto loc_824179A0;
64330: 	// cmplwi cr6,r9,4
64331: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 4, ctx.xer);
64332: 	// bge cr6,0x824179a0
64333: 	if (!ctx.cr6.lt) goto loc_824179A0;
64334: 	// addi r10,r9,100
64335: 	ctx.r10.s64 = ctx.r9.s64 + 100;
64336: 	// rlwinm r10,r10,3,0,28
64337: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 3) & 0xFFFFFFF8;
64338: 	// lwzx r10,r10,r31
64339: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r31.u32);
64340: 	// cmplwi cr6,r10,0
64341: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
64342: 	// beq cr6,0x824179a0
64343: 	if (ctx.cr6.eq) goto loc_824179A0;
64344: 	// lwz r11,128(r10)
64345: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 128);
64346: 	// cmpwi cr6,r11,42
64347: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 42, ctx.xer);
64348: 	// beq cr6,0x82417a00
64349: 	if (ctx.cr6.eq) goto loc_82417A00;
64350: 	// cmpwi cr6,r11,41
64351: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 41, ctx.xer);
64352: 	// beq cr6,0x82417a00
64353: 	if (ctx.cr6.eq) goto loc_82417A00;
64354: 	// cmpwi cr6,r11,44
64355: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 44, ctx.xer);
64356: 	// beq cr6,0x824179f8
64357: 	if (ctx.cr6.eq) goto loc_824179F8;
64358: 	// cmpwi cr6,r11,43
64359: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 43, ctx.xer);
64360: 	// beq cr6,0x824179f8
64361: 	if (ctx.cr6.eq) goto loc_824179F8;
64362: 	// cmpwi cr6,r11,4
64363: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 4, ctx.xer);
64364: 	// beq cr6,0x82417a00
64365: 	if (ctx.cr6.eq) goto loc_82417A00;
64366: loc_824179A0:
64367: 	// cmpwi cr6,r28,39
64368: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, 39, ctx.xer);
64369: 	// bne cr6,0x82417a04
64370: 	if (!ctx.cr6.eq) goto loc_82417A04;
64371: 	// cmpwi cr6,r11,39
64372: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 39, ctx.xer);
64373: 	// bne cr6,0x82417a04
64374: 	if (!ctx.cr6.eq) goto loc_82417A04;
64375: 	// b 0x82417a00
64376: 	goto loc_82417A00;
64377: loc_824179B4:
64378: 	// li r28,39
64379: 	ctx.r28.s64 = 39;
64380: 	// b 0x824179e4
64381: 	goto loc_824179E4;
64382: loc_824179BC:
64383: 	// li r28,4
64384: 	ctx.r28.s64 = 4;
64385: 	// bl 0x82223348
64386: 	ctx.lr = 0x824179C4;
64387: 	sub_82223348(ctx, base);
64388: 	// lwz r11,19776(r3)
64389: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 19776);
64390: 	// rlwinm r11,r11,0,29,27
64391: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFFFFFFFFF7;
64392: 	// stw r11,19776(r3)
64393: 	REX_STORE_U32(ctx.r3.u32 + 19776, ctx.r11.u32);
64394: 	// bl 0x82223348
64395: 	ctx.lr = 0x824179D4;
64396: 	sub_82223348(ctx, base);
64397: 	// lwz r10,19776(r3)
64398: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 19776);
64399: 	// mr r11,r3
64400: 	ctx.r11.u64 = ctx.r3.u64;
64401: 	// rlwinm r10,r10,0,28,26
64402: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0xFFFFFFFFFFFFFFEF;
64403: 	// stw r10,19776(r3)
64404: 	REX_STORE_U32(ctx.r3.u32 + 19776, ctx.r10.u32);
64405: loc_824179E4:
64406: 	// li r3,0
64407: 	ctx.r3.s64 = 0;
64408: 	// bl 0x82223e18
64409: 	ctx.lr = 0x824179EC;
64410: 	sub_82223E18(ctx, base);
64411: 	// b 0x82417934
64412: 	goto loc_82417934;
64413: loc_824179F0:
64414: 	// li r28,43
64415: 	ctx.r28.s64 = 43;
64416: 	// b 0x82417934
64417: 	goto loc_82417934;
64418: loc_824179F8:
64419: 	// cmpwi cr6,r30,0
64420: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
64421: 	// beq cr6,0x82417a04
64422: 	if (ctx.cr6.eq) goto loc_82417A04;
64423: loc_82417A00:
64424: 	// li r29,0
64425: 	ctx.r29.s64 = 0;
64426: loc_82417A04:
64427: 	// clrlwi. r11,r29,24
64428: 	ctx.r11.u64 = ctx.r29.u32 & 0xFF;
64429: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
64430: 	// beq 0x82417a50
64431: 	if (ctx.cr0.eq) goto loc_82417A50;
64432: 	// li r11,0
64433: 	ctx.r11.s64 = 0;
64434: 	// cmpwi cr6,r9,0
64435: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
64436: 	// blt cr6,0x82417a2c
64437: 	if (ctx.cr6.lt) goto loc_82417A2C;
64438: 	// cmplwi cr6,r9,4
64439: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 4, ctx.xer);
64440: 	// bge cr6,0x82417a2c
64441: 	if (!ctx.cr6.lt) goto loc_82417A2C;
64442: 	// addi r11,r9,100
64443: 	ctx.r11.s64 = ctx.r9.s64 + 100;
64444: 	// rlwinm r11,r11,3,0,28
64445: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 3) & 0xFFFFFFF8;
64446: 	// lwzx r11,r11,r31
64447: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
64448: loc_82417A2C:
64449: 	// stb r8,153(r11)
64450: 	REX_STORE_U8(ctx.r11.u32 + 153, ctx.r8.u8);
64451: 	// li r6,0
64452: 	ctx.r6.s64 = 0;
64453: 	// li r5,0
64454: 	ctx.r5.s64 = 0;
64455: 	// mr r4,r28
64456: 	ctx.r4.u64 = ctx.r28.u64;
64457: 	// mr r3,r31
64458: 	ctx.r3.u64 = ctx.r31.u64;
64459: 	// bl 0x82417e48
64460: 	ctx.lr = 0x82417A44;
64461: 	sub_82417E48(ctx, base);
64462: 	// b 0x82417a50
64463: 	goto loc_82417A50;
64464: loc_82417A48:
64465: 	// stw r28,920(r31)
64466: 	REX_STORE_U32(ctx.r31.u32 + 920, ctx.r28.u32);
64467: 	// stb r8,917(r31)
64468: 	REX_STORE_U8(ctx.r31.u32 + 917, ctx.r8.u8);
64469: loc_82417A50:
64470: 	// mr r3,r29
64471: 	ctx.r3.u64 = ctx.r29.u64;
64472: 	// addi r1,r1,128
64473: 	ctx.r1.s64 = ctx.r1.s64 + 128;
64474: 	// b 0x82756708
64475: 	__restgprlr_28(ctx, base);
64476: 	return;
64477: }
Definition sub_82417A60 harmonyrecomp_recomp.18.cpp:64479 function=sub_82417A60 : DEFINE_REX_FUNC(sub_82417A60) {
--- COMPLETE DEFINITION lines 64479-64678 ---
64479: DEFINE_REX_FUNC(sub_82417A60) {
64480: 	REX_FUNC_PROLOGUE();
64481: 	PPCRegister temp{};
64482: 	uint32_t ea{};
64483: 	// mflr r12
64484: 	ctx.r12.u64 = ctx.lr;
64485: 	// bl 0x827566b4
64486: 	ctx.lr = 0x82417A68;
64487: 	__savegprlr_27(ctx, base);
64488: 	// stwu r1,-128(r1)
64489: 	ea = -128 + ctx.r1.u32;
64490: 	REX_STORE_U32(ea, ctx.r1.u32);
64491: 	ctx.r1.u32 = ea;
64492: 	// lfs f0,8(r3)
64493: 	ctx.fpscr.disableFlushMode();
64494: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + 8);
64495: 	ctx.f0.f64 = double(temp.f32);
64496: 	// mr r31,r3
64497: 	ctx.r31.u64 = ctx.r3.u64;
64498: 	// lfs f13,4(r3)
64499: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + 4);
64500: 	ctx.f13.f64 = double(temp.f32);
64501: 	// li r27,1
64502: 	ctx.r27.s64 = 1;
64503: 	// fadds f0,f13,f0
64504: 	ctx.f0.f64 = double(float(ctx.f13.f64 + ctx.f0.f64));
64505: 	// stfs f0,8(r3)
64506: 	temp.f32 = float(ctx.f0.f64);
64507: 	REX_STORE_U32(ctx.r3.u32 + 8, temp.u32);
64508: 	// li r30,0
64509: 	ctx.r30.s64 = 0;
64510: 	// addi r28,r3,800
64511: 	ctx.r28.s64 = ctx.r3.s64 + 800;
64512: loc_82417A8C:
64513: 	// lwz r29,0(r28)
64514: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
64515: 	// cmplwi cr6,r29,0
64516: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
64517: 	// beq cr6,0x82417b10
64518: 	if (ctx.cr6.eq) goto loc_82417B10;
64519: 	// mr r3,r29
64520: 	ctx.r3.u64 = ctx.r29.u64;
64521: 	// lfs f2,8(r31)
64522: 	ctx.fpscr.disableFlushMode();
64523: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 8);
64524: 	ctx.f2.f64 = double(temp.f32);
64525: 	// lfs f1,4(r31)
64526: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 4);
64527: 	ctx.f1.f64 = double(temp.f32);
64528: 	// bl 0x823d9fb0
64529: 	ctx.lr = 0x82417AA8;
64530: 	sub_823D9FB0(ctx, base);
64531: 	// lbz r11,154(r29)
64532: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r29.u32 + 154);
64533: 	// cmplwi r11,0
64534: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
64535: 	// beq 0x82417ac0
64536: 	if (ctx.cr0.eq) goto loc_82417AC0;
64537: 	// lbz r11,153(r29)
64538: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r29.u32 + 153);
64539: 	// cmplwi r11,0
64540: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
64541: 	// bne 0x82417b04
64542: 	if (!ctx.cr0.eq) goto loc_82417B04;
64543: loc_82417AC0:
64544: 	// lwz r11,832(r31)
64545: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 832);
64546: 	// cmplw cr6,r30,r11
64547: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r11.u32, ctx.xer);
64548: 	// beq cr6,0x82417b10
64549: 	if (ctx.cr6.eq) goto loc_82417B10;
64550: 	// lwz r11,836(r31)
64551: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 836);
64552: 	// cmplw cr6,r30,r11
64553: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r11.u32, ctx.xer);
64554: 	// beq cr6,0x82417b10
64555: 	if (ctx.cr6.eq) goto loc_82417B10;
64556: 	// lwz r11,840(r31)
64557: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 840);
64558: 	// cmpwi cr6,r11,0
64559: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
64560: 	// bne cr6,0x82417af0
64561: 	if (!ctx.cr6.eq) goto loc_82417AF0;
64562: 	// lwz r10,844(r31)
64563: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 844);
64564: 	// cmpwi cr6,r10,1
64565: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 1, ctx.xer);
64566: 	// beq cr6,0x82417b04
64567: 	if (ctx.cr6.eq) goto loc_82417B04;
64568: loc_82417AF0:
64569: 	// cmpwi cr6,r11,1
64570: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);
64571: 	// bne cr6,0x82417b10
64572: 	if (!ctx.cr6.eq) goto loc_82417B10;
64573: 	// lwz r11,844(r31)
64574: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 844);
64575: 	// cmpwi cr6,r11,0
64576: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
64577: 	// bne cr6,0x82417b10
64578: 	if (!ctx.cr6.eq) goto loc_82417B10;
64579: loc_82417B04:
64580: 	// mr r4,r30
64581: 	ctx.r4.u64 = ctx.r30.u64;
64582: 	// mr r3,r31
64583: 	ctx.r3.u64 = ctx.r31.u64;
64584: 	// bl 0x82417de0
64585: 	ctx.lr = 0x82417B10;
64586: 	sub_82417DE0(ctx, base);
64587: loc_82417B10:
64588: 	// addi r30,r30,1
64589: 	ctx.r30.s64 = ctx.r30.s64 + 1;
64590: 	// addi r28,r28,8
64591: 	ctx.r28.s64 = ctx.r28.s64 + 8;
64592: 	// cmplwi cr6,r30,4
64593: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 4, ctx.xer);
64594: 	// blt cr6,0x82417a8c
64595: 	if (ctx.cr6.lt) goto loc_82417A8C;
64596: 	// lwz r11,832(r31)
64597: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 832);
64598: 	// cmpwi cr6,r11,0
64599: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
64600: 	// blt cr6,0x82417ba4
64601: 	if (ctx.cr6.lt) goto loc_82417BA4;
64602: 	// cmplwi cr6,r11,4
64603: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 4, ctx.xer);
64604: 	// bge cr6,0x82417ba4
64605: 	if (!ctx.cr6.lt) goto loc_82417BA4;
64606: 	// addi r11,r11,100
64607: 	ctx.r11.s64 = ctx.r11.s64 + 100;
64608: 	// rlwinm r11,r11,3,0,28
64609: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 3) & 0xFFFFFFF8;
64610: 	// lwzx r30,r11,r31
64611: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
64612: 	// cmplwi cr6,r30,0
64613: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
64614: 	// beq cr6,0x82417ba4
64615: 	if (ctx.cr6.eq) goto loc_82417BA4;
64616: 	// lwz r11,0(r30)
64617: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
64618: 	// mr r3,r30
64619: 	ctx.r3.u64 = ctx.r30.u64;
64620: 	// lfs f1,4(r31)
64621: 	ctx.fpscr.disableFlushMode();
64622: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 4);
64623: 	ctx.f1.f64 = double(temp.f32);
64624: 	// lwz r11,12(r11)
64625: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
64626: 	// mtctr r11
64627: 	ctx.ctr.u64 = ctx.r11.u64;
64628: 	// bctrl 
64629: 	ctx.lr = 0x82417B60;
64630: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
64631: 	// lbz r11,153(r30)
64632: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 153);
64633: 	// cmplwi r11,0
64634: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
64635: 	// beq 0x82417ba4
64636: 	if (ctx.cr0.eq) goto loc_82417BA4;
64637: 	// lwz r11,832(r31)
64638: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 832);
64639: 	// lfs f0,8(r31)
64640: 	ctx.fpscr.disableFlushMode();
64641: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 8);
64642: 	ctx.f0.f64 = double(temp.f32);
64643: 	// rlwinm r11,r11,3,0,28
64644: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 3) & 0xFFFFFFF8;
64645: 	// add r11,r11,r31
64646: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r31.u64;
64647: 	// stfs f0,804(r11)
64648: 	temp.f32 = float(ctx.f0.f64);
64649: 	REX_STORE_U32(ctx.r11.u32 + 804, temp.u32);
64650: 	// lwz r4,136(r30)
64651: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 136);
64652: 	// cmpwi cr6,r4,1
64653: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 1, ctx.xer);
64654: 	// bne cr6,0x82417b94
64655: 	if (!ctx.cr6.eq) goto loc_82417B94;
64656: 	// li r27,0
64657: 	ctx.r27.s64 = 0;
64658: 	// b 0x82417ba4
64659: 	goto loc_82417BA4;
64660: loc_82417B94:
64661: 	// li r6,0
64662: 	ctx.r6.s64 = 0;
64663: 	// lwz r5,140(r30)
64664: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 140);
64665: 	// mr r3,r31
64666: 	ctx.r3.u64 = ctx.r31.u64;
64667: 	// bl 0x82417e48
64668: 	ctx.lr = 0x82417BA4;
64669: 	sub_82417E48(ctx, base);
64670: loc_82417BA4:
64671: 	// mr r3,r27
64672: 	ctx.r3.u64 = ctx.r27.u64;
64673: 	// addi r1,r1,128
64674: 	ctx.r1.s64 = ctx.r1.s64 + 128;
64675: 	// b 0x82756704
64676: 	__restgprlr_27(ctx, base);
64677: 	return;
64678: }

=== SOURCE harmonyrecomp_recomp.19.cpp; SHA-256 before/after: C66B944B4480BBA4D1D2CBB2EA735D70A4E05CC0BC498DC35F21B68A6219FFCA ===

=== SOURCE harmonyrecomp_recomp.2.cpp; SHA-256 before/after: 3776984A7A5CD926770BD1077F528767DCF6296E42509D3037FC72DB73432FA0 ===

=== SOURCE harmonyrecomp_recomp.20.cpp; SHA-256 before/after: C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81 ===

=== SOURCE harmonyrecomp_recomp.21.cpp; SHA-256 before/after: 8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD ===

=== SOURCE harmonyrecomp_recomp.22.cpp; SHA-256 before/after: BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47 ===
Direct call or tail-call sub_82417900 harmonyrecomp_recomp.22.cpp:25709 function=sub_8247E680 : sub_82417900(ctx, base);
--- CONTEXT 25649-25749 ---
25649: 	// li r11,0
25650: 	ctx.r11.s64 = 0;
25651: loc_8247E878:
25652: 	// clrlwi. r11,r11,24
25653: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
25654: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25655: 	// beq 0x8247e6fc
25656: 	if (ctx.cr0.eq) goto loc_8247E6FC;
25657: 	// lbz r11,84(r30)
25658: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 84);
25659: 	// cmplwi r11,0
25660: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25661: 	// bne 0x8247eb10
25662: 	if (!ctx.cr0.eq) goto loc_8247EB10;
25663: 	// bl 0x82223348
25664: 	ctx.lr = 0x8247E890;
25665: 	sub_82223348(ctx, base);
25666: 	// lbz r11,64(r3)
25667: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 64);
25668: 	// cmplwi r11,0
25669: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25670: 	// bne 0x8247e98c
25671: 	if (!ctx.cr0.eq) goto loc_8247E98C;
25672: 	// bl 0x82223348
25673: 	ctx.lr = 0x8247E8A0;
25674: 	sub_82223348(ctx, base);
25675: 	// lbz r11,159(r3)
25676: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 159);
25677: 	// cmplwi r11,0
25678: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25679: 	// beq 0x8247e94c
25680: 	if (ctx.cr0.eq) goto loc_8247E94C;
25681: 	// bl 0x82223348
25682: 	ctx.lr = 0x8247E8B0;
25683: 	sub_82223348(ctx, base);
25684: 	// addi r28,r3,160
25685: 	ctx.r28.s64 = ctx.r3.s64 + 160;
25686: 	// bl 0x82223348
25687: 	ctx.lr = 0x8247E8B8;
25688: 	sub_82223348(ctx, base);
25689: 	// lwz r11,4(r3)
25690: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
25691: 	// lwz r10,0(r28)
25692: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
25693: 	// cmpw cr6,r11,r10
25694: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r10.s32, ctx.xer);
25695: 	// lwz r11,-9900(r31)
25696: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9900);
25697: 	// bne cr6,0x8247e930
25698: 	if (!ctx.cr6.eq) goto loc_8247E930;
25699: 	// cmplwi cr6,r11,0
25700: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25701: 	// beq cr6,0x8247e8e0
25702: 	if (ctx.cr6.eq) goto loc_8247E8E0;
25703: 	// li r4,2
25704: 	ctx.r4.s64 = 2;
25705: 	// lwz r3,0(r11)
25706: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
25707: 	// bl 0x82417900
25708: 	ctx.lr = 0x8247E8E0;
25709: 	sub_82417900(ctx, base);
25710: loc_8247E8E0:
25711: 	// li r6,0
25712: 	ctx.r6.s64 = 0;
25713: 	// lwz r3,4(r30)
25714: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
25715: 	// li r5,3
25716: 	ctx.r5.s64 = 3;
25717: 	// li r4,513
25718: 	ctx.r4.s64 = 513;
25719: 	// bl 0x825fbf90
25720: 	ctx.lr = 0x8247E8F4;
25721: 	sub_825FBF90(ctx, base);
25722: 	// lwz r10,16(r30)
25723: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 16);
25724: 	// andi. r11,r10,36
25725: 	ctx.r11.u64 = ctx.r10.u64 & 36;
25726: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25727: 	// cmplwi r11,0
25728: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25729: 	// bne 0x8247eb10
25730: 	if (!ctx.cr0.eq) goto loc_8247EB10;
25731: 	// ori r10,r10,4
25732: 	ctx.r10.u64 = ctx.r10.u64 | 4;
25733: 	// lwz r11,4(r30)
25734: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
25735: 	// stw r10,16(r30)
25736: 	REX_STORE_U32(ctx.r30.u32 + 16, ctx.r10.u32);
25737: 	// b 0x8247e924
25738: 	goto loc_8247E924;
25739: loc_8247E914:
25740: 	// lwz r10,16(r11)
25741: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
25742: 	// ori r10,r10,8
25743: 	ctx.r10.u64 = ctx.r10.u64 | 8;
25744: 	// stw r10,16(r11)
25745: 	REX_STORE_U32(ctx.r11.u32 + 16, ctx.r10.u32);
25746: 	// lwz r11,4(r11)
25747: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
25748: loc_8247E924:
25749: 	// cmplwi cr6,r11,0
Direct call or tail-call sub_82417900 harmonyrecomp_recomp.22.cpp:25803 function=sub_8247E680 : sub_82417900(ctx, base);
--- CONTEXT 25743-25843 ---
25743: 	ctx.r10.u64 = ctx.r10.u64 | 8;
25744: 	// stw r10,16(r11)
25745: 	REX_STORE_U32(ctx.r11.u32 + 16, ctx.r10.u32);
25746: 	// lwz r11,4(r11)
25747: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
25748: loc_8247E924:
25749: 	// cmplwi cr6,r11,0
25750: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25751: 	// bne cr6,0x8247e914
25752: 	if (!ctx.cr6.eq) goto loc_8247E914;
25753: 	// b 0x8247eb10
25754: 	goto loc_8247EB10;
25755: loc_8247E930:
25756: 	// cmplwi cr6,r11,0
25757: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25758: 	// beq cr6,0x8247e940
25759: 	if (ctx.cr6.eq) goto loc_8247E940;
25760: 	// lwz r11,0(r11)
25761: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
25762: 	// stb r29,918(r11)
25763: 	REX_STORE_U8(ctx.r11.u32 + 918, ctx.r29.u8);
25764: loc_8247E940:
25765: 	// li r11,2
25766: 	ctx.r11.s64 = 2;
25767: 	// stb r29,84(r30)
25768: 	REX_STORE_U8(ctx.r30.u32 + 84, ctx.r29.u8);
25769: 	// b 0x8247eb0c
25770: 	goto loc_8247EB0C;
25771: loc_8247E94C:
25772: 	// bl 0x82223348
25773: 	ctx.lr = 0x8247E950;
25774: 	sub_82223348(ctx, base);
25775: 	// lbz r11,66(r3)
25776: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 66);
25777: 	// cmplwi r11,0
25778: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25779: 	// bne 0x8247e96c
25780: 	if (!ctx.cr0.eq) goto loc_8247E96C;
25781: 	// bl 0x82223348
25782: 	ctx.lr = 0x8247E960;
25783: 	sub_82223348(ctx, base);
25784: 	// lbz r11,19278(r3)
25785: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 19278);
25786: 	// cmplwi r11,0
25787: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25788: 	// beq 0x8247e98c
25789: 	if (ctx.cr0.eq) goto loc_8247E98C;
25790: loc_8247E96C:
25791: 	// lwz r11,-9900(r31)
25792: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9900);
25793: 	// cmplwi cr6,r11,0
25794: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25795: 	// beq cr6,0x8247e984
25796: 	if (ctx.cr6.eq) goto loc_8247E984;
25797: 	// li r4,0
25798: 	ctx.r4.s64 = 0;
25799: 	// lwz r3,0(r11)
25800: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
25801: 	// bl 0x82417900
25802: 	ctx.lr = 0x8247E984;
25803: 	sub_82417900(ctx, base);
25804: loc_8247E984:
25805: 	// li r11,7
25806: 	ctx.r11.s64 = 7;
25807: 	// b 0x8247eb0c
25808: 	goto loc_8247EB0C;
25809: loc_8247E98C:
25810: 	// lwz r11,-9900(r31)
25811: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9900);
25812: 	// lwz r10,0(r11)
25813: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
25814: 	// lwz r11,832(r10)
25815: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 832);
25816: 	// cmpwi cr6,r11,0
25817: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
25818: 	// blt cr6,0x8247eb10
25819: 	if (ctx.cr6.lt) goto loc_8247EB10;
25820: 	// cmplwi cr6,r11,4
25821: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 4, ctx.xer);
25822: 	// bge cr6,0x8247eb10
25823: 	if (!ctx.cr6.lt) goto loc_8247EB10;
25824: 	// addi r11,r11,100
25825: 	ctx.r11.s64 = ctx.r11.s64 + 100;
25826: 	// rlwinm r11,r11,3,0,28
25827: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 3) & 0xFFFFFFF8;
25828: 	// lwzx r11,r11,r10
25829: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
25830: 	// cmplwi cr6,r11,0
25831: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
25832: 	// beq cr6,0x8247eb10
25833: 	if (ctx.cr6.eq) goto loc_8247EB10;
25834: 	// lwz r11,128(r11)
25835: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 128);
25836: 	// cmplwi cr6,r11,2
25837: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 2, ctx.xer);
25838: 	// beq cr6,0x8247ea78
25839: 	if (ctx.cr6.eq) goto loc_8247EA78;
25840: 	// cmplwi cr6,r11,40
25841: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 40, ctx.xer);
25842: 	// beq cr6,0x8247ea28
25843: 	if (ctx.cr6.eq) goto loc_8247EA28;
Direct call or tail-call sub_82417900 harmonyrecomp_recomp.22.cpp:26734 function=sub_8247EE40 : sub_82417900(ctx, base);
--- CONTEXT 26674-26774 ---
26674: 	// cmplwi cr6,r11,0
26675: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26676: 	// beq cr6,0x8247ef4c
26677: 	if (ctx.cr6.eq) goto loc_8247EF4C;
26678: loc_8247EF30:
26679: 	// li r11,7
26680: 	ctx.r11.s64 = 7;
26681: 	// b 0x8247ef3c
26682: 	goto loc_8247EF3C;
26683: loc_8247EF38:
26684: 	// li r11,6
26685: 	ctx.r11.s64 = 6;
26686: loc_8247EF3C:
26687: 	// stb r29,20(r31)
26688: 	REX_STORE_U8(ctx.r31.u32 + 20, ctx.r29.u8);
26689: loc_8247EF40:
26690: 	// li r3,1
26691: 	ctx.r3.s64 = 1;
26692: 	// stw r11,8(r31)
26693: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
26694: 	// b 0x8247f1a0
26695: 	goto loc_8247F1A0;
26696: loc_8247EF4C:
26697: 	// bl 0x82223348
26698: 	ctx.lr = 0x8247EF50;
26699: 	sub_82223348(ctx, base);
26700: 	// lbz r11,159(r3)
26701: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 159);
26702: 	// cmplwi r11,0
26703: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26704: 	// beq 0x8247efe4
26705: 	if (ctx.cr0.eq) goto loc_8247EFE4;
26706: 	// bl 0x82223348
26707: 	ctx.lr = 0x8247EF60;
26708: 	sub_82223348(ctx, base);
26709: 	// addi r28,r3,160
26710: 	ctx.r28.s64 = ctx.r3.s64 + 160;
26711: 	// bl 0x82223348
26712: 	ctx.lr = 0x8247EF68;
26713: 	sub_82223348(ctx, base);
26714: 	// lwz r11,4(r3)
26715: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
26716: 	// lwz r10,0(r28)
26717: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
26718: 	// cmpw cr6,r11,r10
26719: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r10.s32, ctx.xer);
26720: 	// bne cr6,0x8247ef98
26721: 	if (!ctx.cr6.eq) goto loc_8247EF98;
26722: 	// lwz r11,-9900(r30)
26723: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9900);
26724: 	// cmplwi cr6,r11,0
26725: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26726: 	// beq cr6,0x8247ef90
26727: 	if (ctx.cr6.eq) goto loc_8247EF90;
26728: 	// li r4,3
26729: 	ctx.r4.s64 = 3;
26730: 	// lwz r3,0(r11)
26731: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26732: 	// bl 0x82417900
26733: 	ctx.lr = 0x8247EF90;
26734: 	sub_82417900(ctx, base);
26735: loc_8247EF90:
26736: 	// li r11,7
26737: 	ctx.r11.s64 = 7;
26738: 	// b 0x8247efbc
26739: 	goto loc_8247EFBC;
26740: loc_8247EF98:
26741: 	// lis r11,-32240
26742: 	ctx.r11.s64 = -2112880640;
26743: 	// lfs f1,12484(r11)
26744: 	ctx.fpscr.disableFlushMode();
26745: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12484);
26746: 	ctx.f1.f64 = double(temp.f32);
26747: 	// bl 0x825a24b8
26748: 	ctx.lr = 0x8247EFA4;
26749: 	sub_825A24B8(ctx, base);
26750: 	// lwz r11,-9900(r30)
26751: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9900);
26752: 	// cmplwi cr6,r11,0
26753: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26754: 	// beq cr6,0x8247efb8
26755: 	if (ctx.cr6.eq) goto loc_8247EFB8;
26756: 	// lwz r11,0(r11)
26757: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26758: 	// stb r29,918(r11)
26759: 	REX_STORE_U8(ctx.r11.u32 + 918, ctx.r29.u8);
26760: loc_8247EFB8:
26761: 	// li r11,6
26762: 	ctx.r11.s64 = 6;
26763: loc_8247EFBC:
26764: 	// stw r11,16(r31)
26765: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r11.u32);
26766: 	// lis r11,-32112
26767: 	ctx.r11.s64 = -2104492032;
26768: 	// addi r3,r11,13376
26769: 	ctx.r3.s64 = ctx.r11.s64 + 13376;
26770: 	// lwz r11,13376(r11)
26771: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 13376);
26772: 	// lwz r11,16(r11)
26773: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
26774: 	// mtctr r11
Direct call or tail-call sub_82417900 harmonyrecomp_recomp.22.cpp:26837 function=sub_8247EE40 : sub_82417900(ctx, base);
--- CONTEXT 26777-26877 ---
26777: 	ctx.lr = 0x8247EFD8;
26778: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26779: 	// li r11,10
26780: 	ctx.r11.s64 = 10;
26781: 	// stb r29,21(r31)
26782: 	REX_STORE_U8(ctx.r31.u32 + 21, ctx.r29.u8);
26783: 	// b 0x8247ef40
26784: 	goto loc_8247EF40;
26785: loc_8247EFE4:
26786: 	// mr r3,r31
26787: 	ctx.r3.u64 = ctx.r31.u64;
26788: 	// bl 0x8247f1a8
26789: 	ctx.lr = 0x8247EFEC;
26790: 	sub_8247F1A8(ctx, base);
26791: 	// mr r30,r3
26792: 	ctx.r30.u64 = ctx.r3.u64;
26793: 	// b 0x8247f19c
26794: 	goto loc_8247F19C;
26795: loc_8247EFF4:
26796: 	// lis r11,-32110
26797: 	ctx.r11.s64 = -2104360960;
26798: 	// lwz r11,-9900(r11)
26799: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
26800: 	// cmplwi cr6,r11,0
26801: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26802: 	// beq cr6,0x8247f01c
26803: 	if (ctx.cr6.eq) goto loc_8247F01C;
26804: 	// lwz r11,0(r11)
26805: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26806: 	// li r10,37
26807: 	ctx.r10.s64 = 37;
26808: 	// li r3,1
26809: 	ctx.r3.s64 = 1;
26810: 	// stb r29,917(r11)
26811: 	REX_STORE_U8(ctx.r11.u32 + 917, ctx.r29.u8);
26812: 	// stw r10,920(r11)
26813: 	REX_STORE_U32(ctx.r11.u32 + 920, ctx.r10.u32);
26814: 	// bl 0x82401300
26815: 	ctx.lr = 0x8247F01C;
26816: 	sub_82401300(ctx, base);
26817: loc_8247F01C:
26818: 	// li r11,2
26819: 	ctx.r11.s64 = 2;
26820: 	// b 0x8247f198
26821: 	goto loc_8247F198;
26822: loc_8247F024:
26823: 	// lis r11,-32110
26824: 	ctx.r11.s64 = -2104360960;
26825: 	// lwz r11,-9900(r11)
26826: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
26827: 	// cmplwi cr6,r11,0
26828: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26829: 	// beq cr6,0x8247f040
26830: 	if (ctx.cr6.eq) goto loc_8247F040;
26831: 	// li r4,0
26832: 	ctx.r4.s64 = 0;
26833: 	// lwz r3,0(r11)
26834: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26835: 	// bl 0x82417900
26836: 	ctx.lr = 0x8247F040;
26837: 	sub_82417900(ctx, base);
26838: loc_8247F040:
26839: 	// li r11,9
26840: 	ctx.r11.s64 = 9;
26841: loc_8247F044:
26842: 	// stb r29,20(r31)
26843: 	REX_STORE_U8(ctx.r31.u32 + 20, ctx.r29.u8);
26844: 	// b 0x8247f198
26845: 	goto loc_8247F198;
26846: loc_8247F04C:
26847: 	// lis r11,-32110
26848: 	ctx.r11.s64 = -2104360960;
26849: 	// lwz r11,-9900(r11)
26850: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
26851: 	// cmplwi cr6,r11,0
26852: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26853: 	// beq cr6,0x8247f068
26854: 	if (ctx.cr6.eq) goto loc_8247F068;
26855: 	// li r4,1
26856: 	ctx.r4.s64 = 1;
26857: 	// lwz r3,0(r11)
26858: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26859: 	// bl 0x82417900
26860: 	ctx.lr = 0x8247F068;
26861: 	sub_82417900(ctx, base);
26862: loc_8247F068:
26863: 	// li r11,2
26864: 	ctx.r11.s64 = 2;
26865: 	// b 0x8247f044
26866: 	goto loc_8247F044;
26867: loc_8247F070:
26868: 	// li r10,6
26869: 	ctx.r10.s64 = 6;
26870: 	// lis r11,-32112
26871: 	ctx.r11.s64 = -2104492032;
26872: 	// stw r10,16(r31)
26873: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r10.u32);
26874: 	// addi r3,r11,13376
26875: 	ctx.r3.s64 = ctx.r11.s64 + 13376;
26876: 	// lwz r11,13376(r11)
26877: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 13376);
Direct call or tail-call sub_82417900 harmonyrecomp_recomp.22.cpp:26861 function=sub_8247EE40 : sub_82417900(ctx, base);
--- CONTEXT 26801-26901 ---
26801: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26802: 	// beq cr6,0x8247f01c
26803: 	if (ctx.cr6.eq) goto loc_8247F01C;
26804: 	// lwz r11,0(r11)
26805: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26806: 	// li r10,37
26807: 	ctx.r10.s64 = 37;
26808: 	// li r3,1
26809: 	ctx.r3.s64 = 1;
26810: 	// stb r29,917(r11)
26811: 	REX_STORE_U8(ctx.r11.u32 + 917, ctx.r29.u8);
26812: 	// stw r10,920(r11)
26813: 	REX_STORE_U32(ctx.r11.u32 + 920, ctx.r10.u32);
26814: 	// bl 0x82401300
26815: 	ctx.lr = 0x8247F01C;
26816: 	sub_82401300(ctx, base);
26817: loc_8247F01C:
26818: 	// li r11,2
26819: 	ctx.r11.s64 = 2;
26820: 	// b 0x8247f198
26821: 	goto loc_8247F198;
26822: loc_8247F024:
26823: 	// lis r11,-32110
26824: 	ctx.r11.s64 = -2104360960;
26825: 	// lwz r11,-9900(r11)
26826: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
26827: 	// cmplwi cr6,r11,0
26828: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26829: 	// beq cr6,0x8247f040
26830: 	if (ctx.cr6.eq) goto loc_8247F040;
26831: 	// li r4,0
26832: 	ctx.r4.s64 = 0;
26833: 	// lwz r3,0(r11)
26834: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26835: 	// bl 0x82417900
26836: 	ctx.lr = 0x8247F040;
26837: 	sub_82417900(ctx, base);
26838: loc_8247F040:
26839: 	// li r11,9
26840: 	ctx.r11.s64 = 9;
26841: loc_8247F044:
26842: 	// stb r29,20(r31)
26843: 	REX_STORE_U8(ctx.r31.u32 + 20, ctx.r29.u8);
26844: 	// b 0x8247f198
26845: 	goto loc_8247F198;
26846: loc_8247F04C:
26847: 	// lis r11,-32110
26848: 	ctx.r11.s64 = -2104360960;
26849: 	// lwz r11,-9900(r11)
26850: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
26851: 	// cmplwi cr6,r11,0
26852: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
26853: 	// beq cr6,0x8247f068
26854: 	if (ctx.cr6.eq) goto loc_8247F068;
26855: 	// li r4,1
26856: 	ctx.r4.s64 = 1;
26857: 	// lwz r3,0(r11)
26858: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
26859: 	// bl 0x82417900
26860: 	ctx.lr = 0x8247F068;
26861: 	sub_82417900(ctx, base);
26862: loc_8247F068:
26863: 	// li r11,2
26864: 	ctx.r11.s64 = 2;
26865: 	// b 0x8247f044
26866: 	goto loc_8247F044;
26867: loc_8247F070:
26868: 	// li r10,6
26869: 	ctx.r10.s64 = 6;
26870: 	// lis r11,-32112
26871: 	ctx.r11.s64 = -2104492032;
26872: 	// stw r10,16(r31)
26873: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r10.u32);
26874: 	// addi r3,r11,13376
26875: 	ctx.r3.s64 = ctx.r11.s64 + 13376;
26876: 	// lwz r11,13376(r11)
26877: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 13376);
26878: 	// lwz r11,16(r11)
26879: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
26880: 	// mtctr r11
26881: 	ctx.ctr.u64 = ctx.r11.u64;
26882: 	// bctrl 
26883: 	ctx.lr = 0x8247F090;
26884: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
26885: 	// li r11,10
26886: 	ctx.r11.s64 = 10;
26887: 	// stb r29,21(r31)
26888: 	REX_STORE_U8(ctx.r31.u32 + 21, ctx.r29.u8);
26889: 	// b 0x8247f198
26890: 	goto loc_8247F198;
26891: loc_8247F09C:
26892: 	// lis r11,-32110
26893: 	ctx.r11.s64 = -2104360960;
26894: 	// lwz r10,-9900(r11)
26895: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
26896: 	// cmplwi cr6,r10,0
26897: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
26898: 	// beq cr6,0x8247f0c8
26899: 	if (ctx.cr6.eq) goto loc_8247F0C8;
26900: 	// lwz r11,0(r10)
26901: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
Direct call or tail-call sub_82417900 harmonyrecomp_recomp.22.cpp:28323 function=sub_8247F938 : sub_82417900(ctx, base);
--- CONTEXT 28263-28363 ---
28263: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28264: 	// bne 0x8247fa30
28265: 	if (!ctx.cr0.eq) goto loc_8247FA30;
28266: 	// bl 0x82223348
28267: 	ctx.lr = 0x8247F9C0;
28268: 	sub_82223348(ctx, base);
28269: 	// lbz r11,66(r3)
28270: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 66);
28271: 	// cmplwi r11,0
28272: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28273: 	// bne 0x8247faa0
28274: 	if (!ctx.cr0.eq) goto loc_8247FAA0;
28275: 	// bl 0x82223348
28276: 	ctx.lr = 0x8247F9D0;
28277: 	sub_82223348(ctx, base);
28278: 	// lbz r11,19278(r3)
28279: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 19278);
28280: 	// cmplwi r11,0
28281: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28282: 	// bne 0x8247faa0
28283: 	if (!ctx.cr0.eq) goto loc_8247FAA0;
28284: 	// bl 0x82223348
28285: 	ctx.lr = 0x8247F9E0;
28286: 	sub_82223348(ctx, base);
28287: 	// lbz r11,159(r3)
28288: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 159);
28289: 	// cmplwi r11,0
28290: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28291: 	// beq 0x8247fa30
28292: 	if (ctx.cr0.eq) goto loc_8247FA30;
28293: 	// bl 0x82223348
28294: 	ctx.lr = 0x8247F9F0;
28295: 	sub_82223348(ctx, base);
28296: 	// addi r27,r3,160
28297: 	ctx.r27.s64 = ctx.r3.s64 + 160;
28298: 	// bl 0x82223348
28299: 	ctx.lr = 0x8247F9F8;
28300: 	sub_82223348(ctx, base);
28301: 	// lwz r11,4(r3)
28302: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
28303: 	// lwz r10,0(r27)
28304: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 0);
28305: 	// cmpw cr6,r11,r10
28306: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r10.s32, ctx.xer);
28307: 	// lwz r11,-9900(r31)
28308: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9900);
28309: 	// bne cr6,0x8247fa78
28310: 	if (!ctx.cr6.eq) goto loc_8247FA78;
28311: 	// cmplwi cr6,r11,0
28312: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28313: 	// beq cr6,0x8247fa24
28314: 	if (ctx.cr6.eq) goto loc_8247FA24;
28315: 	// rotlwi r11,r11,0
28316: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
28317: 	// li r4,2
28318: 	ctx.r4.s64 = 2;
28319: 	// lwz r3,0(r11)
28320: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
28321: 	// bl 0x82417900
28322: 	ctx.lr = 0x8247FA24;
28323: 	sub_82417900(ctx, base);
28324: loc_8247FA24:
28325: 	// li r11,7
28326: 	ctx.r11.s64 = 7;
28327: 	// li r28,0
28328: 	ctx.r28.s64 = 0;
28329: 	// stw r11,16(r30)
28330: 	REX_STORE_U32(ctx.r30.u32 + 16, ctx.r11.u32);
28331: loc_8247FA30:
28332: 	// lwz r11,-9900(r31)
28333: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9900);
28334: 	// lwz r10,0(r11)
28335: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
28336: 	// lwz r11,832(r10)
28337: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 832);
28338: 	// cmpwi cr6,r11,0
28339: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
28340: 	// blt cr6,0x8247fac4
28341: 	if (ctx.cr6.lt) goto loc_8247FAC4;
28342: 	// cmplwi cr6,r11,4
28343: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 4, ctx.xer);
28344: 	// bge cr6,0x8247fac4
28345: 	if (!ctx.cr6.lt) goto loc_8247FAC4;
28346: 	// addi r11,r11,100
28347: 	ctx.r11.s64 = ctx.r11.s64 + 100;
28348: 	// rlwinm r11,r11,3,0,28
28349: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 3) & 0xFFFFFFF8;
28350: 	// lwzx r11,r11,r10
28351: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
28352: 	// cmplwi cr6,r11,0
28353: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28354: 	// beq cr6,0x8247fac4
28355: 	if (ctx.cr6.eq) goto loc_8247FAC4;
28356: 	// lwz r31,128(r11)
28357: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r11.u32 + 128);
28358: 	// cmplwi cr6,r31,39
28359: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 39, ctx.xer);
28360: 	// bne cr6,0x8247fab4
28361: 	if (!ctx.cr6.eq) goto loc_8247FAB4;
28362: 	// li r28,0
28363: 	ctx.r28.s64 = 0;
Direct call or tail-call sub_82417900 harmonyrecomp_recomp.22.cpp:28606 function=sub_8247F938 : sub_82417900(ctx, base);
--- CONTEXT 28546-28646 ---
28546: 	sub_824793C8(ctx, base);
28547: 	// mr r4,r3
28548: 	ctx.r4.u64 = ctx.r3.u64;
28549: 	// b 0x8247fbb8
28550: 	goto loc_8247FBB8;
28551: loc_8247FBB4:
28552: 	// li r4,0
28553: 	ctx.r4.s64 = 0;
28554: loc_8247FBB8:
28555: 	// stw r4,4(r30)
28556: 	REX_STORE_U32(ctx.r30.u32 + 4, ctx.r4.u32);
28557: 	// lwz r3,0(r30)
28558: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
28559: 	// bl 0x825cbc20
28560: 	ctx.lr = 0x8247FBC4;
28561: 	sub_825CBC20(ctx, base);
28562: 	// b 0x8247fce8
28563: 	goto loc_8247FCE8;
28564: loc_8247FBC8:
28565: 	// lis r11,-32110
28566: 	ctx.r11.s64 = -2104360960;
28567: 	// lwz r11,-9900(r11)
28568: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
28569: 	// cmplwi cr6,r11,0
28570: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28571: 	// beq cr6,0x8247fbf0
28572: 	if (ctx.cr6.eq) goto loc_8247FBF0;
28573: 	// lwz r11,0(r11)
28574: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
28575: 	// li r10,37
28576: 	ctx.r10.s64 = 37;
28577: 	// li r3,1
28578: 	ctx.r3.s64 = 1;
28579: 	// stb r29,917(r11)
28580: 	REX_STORE_U8(ctx.r11.u32 + 917, ctx.r29.u8);
28581: 	// stw r10,920(r11)
28582: 	REX_STORE_U32(ctx.r11.u32 + 920, ctx.r10.u32);
28583: 	// bl 0x82401300
28584: 	ctx.lr = 0x8247FBF0;
28585: 	sub_82401300(ctx, base);
28586: loc_8247FBF0:
28587: 	// li r11,2
28588: 	ctx.r11.s64 = 2;
28589: 	// b 0x8247fce4
28590: 	goto loc_8247FCE4;
28591: loc_8247FBF8:
28592: 	// lis r11,-32110
28593: 	ctx.r11.s64 = -2104360960;
28594: 	// lwz r11,-9900(r11)
28595: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
28596: 	// cmplwi cr6,r11,0
28597: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28598: 	// beq cr6,0x8247fc14
28599: 	if (ctx.cr6.eq) goto loc_8247FC14;
28600: 	// li r4,0
28601: 	ctx.r4.s64 = 0;
28602: 	// lwz r3,0(r11)
28603: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
28604: 	// bl 0x82417900
28605: 	ctx.lr = 0x8247FC14;
28606: 	sub_82417900(ctx, base);
28607: loc_8247FC14:
28608: 	// li r11,9
28609: 	ctx.r11.s64 = 9;
28610: 	// b 0x8247fce4
28611: 	goto loc_8247FCE4;
28612: loc_8247FC1C:
28613: 	// lis r11,-32110
28614: 	ctx.r11.s64 = -2104360960;
28615: 	// lwz r11,-9900(r11)
28616: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
28617: 	// cmplwi cr6,r11,0
28618: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28619: 	// beq cr6,0x8247fbf0
28620: 	if (ctx.cr6.eq) goto loc_8247FBF0;
28621: 	// li r4,1
28622: 	ctx.r4.s64 = 1;
28623: 	// lwz r3,0(r11)
28624: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
28625: 	// bl 0x82417900
28626: 	ctx.lr = 0x8247FC38;
28627: 	sub_82417900(ctx, base);
28628: 	// b 0x8247fbf0
28629: 	goto loc_8247FBF0;
28630: loc_8247FC3C:
28631: 	// lis r11,-32110
28632: 	ctx.r11.s64 = -2104360960;
28633: 	// lwz r10,-9900(r11)
28634: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
28635: 	// cmplwi cr6,r10,0
28636: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
28637: 	// beq cr6,0x8247fc68
28638: 	if (ctx.cr6.eq) goto loc_8247FC68;
28639: 	// lwz r11,0(r10)
28640: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
28641: 	// lbz r11,916(r11)
28642: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r11.u32 + 916);
28643: 	// cmplwi cr6,r11,4
28644: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 4, ctx.xer);
28645: 	// blt cr6,0x8247fc68
28646: 	if (ctx.cr6.lt) goto loc_8247FC68;
Direct call or tail-call sub_82417900 harmonyrecomp_recomp.22.cpp:28627 function=sub_8247F938 : sub_82417900(ctx, base);
--- CONTEXT 28567-28667 ---
28567: 	// lwz r11,-9900(r11)
28568: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
28569: 	// cmplwi cr6,r11,0
28570: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28571: 	// beq cr6,0x8247fbf0
28572: 	if (ctx.cr6.eq) goto loc_8247FBF0;
28573: 	// lwz r11,0(r11)
28574: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
28575: 	// li r10,37
28576: 	ctx.r10.s64 = 37;
28577: 	// li r3,1
28578: 	ctx.r3.s64 = 1;
28579: 	// stb r29,917(r11)
28580: 	REX_STORE_U8(ctx.r11.u32 + 917, ctx.r29.u8);
28581: 	// stw r10,920(r11)
28582: 	REX_STORE_U32(ctx.r11.u32 + 920, ctx.r10.u32);
28583: 	// bl 0x82401300
28584: 	ctx.lr = 0x8247FBF0;
28585: 	sub_82401300(ctx, base);
28586: loc_8247FBF0:
28587: 	// li r11,2
28588: 	ctx.r11.s64 = 2;
28589: 	// b 0x8247fce4
28590: 	goto loc_8247FCE4;
28591: loc_8247FBF8:
28592: 	// lis r11,-32110
28593: 	ctx.r11.s64 = -2104360960;
28594: 	// lwz r11,-9900(r11)
28595: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
28596: 	// cmplwi cr6,r11,0
28597: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28598: 	// beq cr6,0x8247fc14
28599: 	if (ctx.cr6.eq) goto loc_8247FC14;
28600: 	// li r4,0
28601: 	ctx.r4.s64 = 0;
28602: 	// lwz r3,0(r11)
28603: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
28604: 	// bl 0x82417900
28605: 	ctx.lr = 0x8247FC14;
28606: 	sub_82417900(ctx, base);
28607: loc_8247FC14:
28608: 	// li r11,9
28609: 	ctx.r11.s64 = 9;
28610: 	// b 0x8247fce4
28611: 	goto loc_8247FCE4;
28612: loc_8247FC1C:
28613: 	// lis r11,-32110
28614: 	ctx.r11.s64 = -2104360960;
28615: 	// lwz r11,-9900(r11)
28616: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
28617: 	// cmplwi cr6,r11,0
28618: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
28619: 	// beq cr6,0x8247fbf0
28620: 	if (ctx.cr6.eq) goto loc_8247FBF0;
28621: 	// li r4,1
28622: 	ctx.r4.s64 = 1;
28623: 	// lwz r3,0(r11)
28624: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
28625: 	// bl 0x82417900
28626: 	ctx.lr = 0x8247FC38;
28627: 	sub_82417900(ctx, base);
28628: 	// b 0x8247fbf0
28629: 	goto loc_8247FBF0;
28630: loc_8247FC3C:
28631: 	// lis r11,-32110
28632: 	ctx.r11.s64 = -2104360960;
28633: 	// lwz r10,-9900(r11)
28634: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
28635: 	// cmplwi cr6,r10,0
28636: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
28637: 	// beq cr6,0x8247fc68
28638: 	if (ctx.cr6.eq) goto loc_8247FC68;
28639: 	// lwz r11,0(r10)
28640: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
28641: 	// lbz r11,916(r11)
28642: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r11.u32 + 916);
28643: 	// cmplwi cr6,r11,4
28644: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 4, ctx.xer);
28645: 	// blt cr6,0x8247fc68
28646: 	if (ctx.cr6.lt) goto loc_8247FC68;
28647: 	// cmplwi cr6,r11,6
28648: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 6, ctx.xer);
28649: 	// mr r11,r29
28650: 	ctx.r11.u64 = ctx.r29.u64;
28651: 	// ble cr6,0x8247fc6c
28652: 	if (!ctx.cr6.gt) goto loc_8247FC6C;
28653: loc_8247FC68:
28654: 	// li r11,0
28655: 	ctx.r11.s64 = 0;
28656: loc_8247FC6C:
28657: 	// clrlwi. r11,r11,24
28658: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
28659: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
28660: 	// bne 0x8247fce8
28661: 	if (!ctx.cr0.eq) goto loc_8247FCE8;
28662: 	// cmplwi cr6,r10,0
28663: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
28664: 	// beq cr6,0x8247fc88
28665: 	if (ctx.cr6.eq) goto loc_8247FC88;
28666: 	// lwz r11,0(r10)
28667: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);

=== SOURCE harmonyrecomp_recomp.23.cpp; SHA-256 before/after: 10336D17D151424734569634069E2394C39C29A32082C4F431D05F5188395A01 ===

=== SOURCE harmonyrecomp_recomp.24.cpp; SHA-256 before/after: 77D5729CDEBDDCF9014B588F00D8AC3AE2872177493810705BC6D20EF83E92A8 ===

=== SOURCE harmonyrecomp_recomp.25.cpp; SHA-256 before/after: 6BE654A41D2AF5276A4102B0DDA38A84C8052F772AC3E55A402D4A06BB9B910B ===

=== SOURCE harmonyrecomp_recomp.26.cpp; SHA-256 before/after: 57896275D0397B4FC9EFC493A3616FDE91BFD5D8078950620A88121BFB1A1FE9 ===

=== SOURCE harmonyrecomp_recomp.27.cpp; SHA-256 before/after: 4B3C94D063EEBB48C1DDC3D275192169E3BBEBA42FEBDF8F39D2438AF4119826 ===

=== SOURCE harmonyrecomp_recomp.28.cpp; SHA-256 before/after: 9F5D516E08F3628C3B21F34AC56AC2293B76DA19723FAF4D2048A7252CD49578 ===

=== SOURCE harmonyrecomp_recomp.29.cpp; SHA-256 before/after: 7846C0A84FE5A2DB245042414CA2E2F54D325B9D8F2E63EEEDD087DD68828688 ===

=== SOURCE harmonyrecomp_recomp.3.cpp; SHA-256 before/after: 00B0612E10D529C3F51A2A4CCE8465EF0F9C91E91B218D60BD9AF1ECD670CBA9 ===

=== SOURCE harmonyrecomp_recomp.30.cpp; SHA-256 before/after: 82964FD104FA848E73C7A488A3B51757A66DFA34F5682E27978EDD3E17BB9E17 ===

=== SOURCE harmonyrecomp_recomp.31.cpp; SHA-256 before/after: 01363A460E46348AF4719A0CE0C8783EDFA40DD37FB88C9E80A909B47EB0B48A ===

=== SOURCE harmonyrecomp_recomp.32.cpp; SHA-256 before/after: 8D323CC30231A20B3948B348147E3EE0266B8B533C8EE6F5FF8D9918D814E48E ===

=== SOURCE harmonyrecomp_recomp.33.cpp; SHA-256 before/after: 02630488898607FF7902774EF40FBDCBDB5FEF2ED2B002EF06D07252190901DD ===

=== SOURCE harmonyrecomp_recomp.34.cpp; SHA-256 before/after: DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F ===

=== SOURCE harmonyrecomp_recomp.35.cpp; SHA-256 before/after: 264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64 ===

=== SOURCE harmonyrecomp_recomp.36.cpp; SHA-256 before/after: 02BA875925D569A52F9C1009D8613A2C7E7FB38B84DEEDBB51F5907E86DB9BC0 ===

=== SOURCE harmonyrecomp_recomp.37.cpp; SHA-256 before/after: 5945D373E3A48F3BB03FF04DE9A38070BBABE357BE7504006595CE36EA843941 ===

=== SOURCE harmonyrecomp_recomp.38.cpp; SHA-256 before/after: 9A1CBFA00838D62777AF8EA329A42403B9C5FE509E976732B2F287350D1FD270 ===

=== SOURCE harmonyrecomp_recomp.39.cpp; SHA-256 before/after: FB5B4A5C5FC551B6BB24C3ABFACFCF3C3E339763E2804043B4CF5EA02EC56B18 ===

=== SOURCE harmonyrecomp_recomp.4.cpp; SHA-256 before/after: CF372DA23DA98D82BAA2D697BFFC8A02D308F984B6B0B6128694BD6CC5D476D2 ===

=== SOURCE harmonyrecomp_recomp.40.cpp; SHA-256 before/after: 95AE23059BC3441070D7329FB0E577F513865AC87B3ED03C00A778F6337BD943 ===

=== SOURCE harmonyrecomp_recomp.41.cpp; SHA-256 before/after: A9130CEAE4DF387C090C2FC35D92717F5B9E203384D58C388AB2814D22AE3121 ===

=== SOURCE harmonyrecomp_recomp.42.cpp; SHA-256 before/after: 36E2E1DDCF2D330FCBFC611E5BEF076876A3B9180AD1F2648D687CFE77DAE288 ===

=== SOURCE harmonyrecomp_recomp.43.cpp; SHA-256 before/after: E63DF6B8C94E6E5EDA5EAFA03407240FDC9B775BE5A0A903D724F270C890C77C ===

=== SOURCE harmonyrecomp_recomp.44.cpp; SHA-256 before/after: E28D5BB326D8E847859AD5C82CF792253CFC876847B343FB98628058A74F412A ===

=== SOURCE harmonyrecomp_recomp.45.cpp; SHA-256 before/after: 7745F7A0730D930C9BDFE1F9CA816AE5F8390043C22347D5C3D8C8A4C1A45396 ===

=== SOURCE harmonyrecomp_recomp.46.cpp; SHA-256 before/after: FB02F92CD101B7DD4B95DEEFF6C91AF6FD5D5A97ADC8ED4F80BE38E83634C4C9 ===

=== SOURCE harmonyrecomp_recomp.47.cpp; SHA-256 before/after: 7BF9059F9869464DCF1BF7CE2773DE856FD352C1EDFB774F4861F6A869ED047D ===

=== SOURCE harmonyrecomp_recomp.48.cpp; SHA-256 before/after: C3FC318CB45C12FAFD220DAB550794762A837ED7ADE02E56EC1A9742D93C4758 ===

=== SOURCE harmonyrecomp_recomp.49.cpp; SHA-256 before/after: 43DD25C201C02BB0A21BE2167F55CC7C47BC1489067F8BDA51DEF0E76592678C ===

=== SOURCE harmonyrecomp_recomp.5.cpp; SHA-256 before/after: 4B05DE70285BC93DE6938289260C13ACF37B812B22DE4A2A5E457DCD70069258 ===

=== SOURCE harmonyrecomp_recomp.50.cpp; SHA-256 before/after: 7AF8FDF4208E99B58D5F81CFDDC7AD5271F4BBD2D1B07C1B92672261459B11B3 ===

=== SOURCE harmonyrecomp_recomp.51.cpp; SHA-256 before/after: 84E7CFE075785412D92726E05321C3FA691FF9DE34F056CD7A33751F1ED6CD13 ===

=== SOURCE harmonyrecomp_recomp.52.cpp; SHA-256 before/after: 81E81DFA876ADFF2F2C43C58D0966A43D2B1B3AA596A373AD473562426605DCD ===

=== SOURCE harmonyrecomp_recomp.53.cpp; SHA-256 before/after: 1068A65828E871A4261420910ED29E27552928CF92C206B7894B0BAA374D9F0C ===

=== SOURCE harmonyrecomp_recomp.54.cpp; SHA-256 before/after: 548E40722183CAD3D8F8A0BB3ED1A19E39D6F5B041E1A83784507B33AA2DAFF8 ===

=== SOURCE harmonyrecomp_recomp.55.cpp; SHA-256 before/after: 7C5CEC90D3B5201819C55E2A472B7B9C684BEE5B1F9344F652F2F65F5148D17B ===

=== SOURCE harmonyrecomp_recomp.56.cpp; SHA-256 before/after: 92E1432DFC643D63EB24063741E4022D726FC4E15BBB3F78E0B399CC935826B7 ===

=== SOURCE harmonyrecomp_recomp.57.cpp; SHA-256 before/after: 3C31E9F43E931AFA0D4BCA9D50C3F0C3B58BD9E41553074511C846FB6C6A7DC8 ===

=== SOURCE harmonyrecomp_recomp.58.cpp; SHA-256 before/after: 12F12C3B6C5C095D48018ACBBCFC9261B94C86E0515673CA4E92998DBE38028C ===

=== SOURCE harmonyrecomp_recomp.59.cpp; SHA-256 before/after: 6803E94086EFFA9FE635A52589AA17980DF9A4338AC2B3B14D4BC376E1CD6C50 ===

=== SOURCE harmonyrecomp_recomp.6.cpp; SHA-256 before/after: 8650C6DA97E4DAAF39A62BB539F006CFEC6D1546F272A276FCAE49E8FC1F7569 ===

=== SOURCE harmonyrecomp_recomp.60.cpp; SHA-256 before/after: 11A36A2AB4F4EBDBE02690FD99872244F1C4BB8CC7C87E6B4A653CD0DC1185EA ===

=== SOURCE harmonyrecomp_recomp.61.cpp; SHA-256 before/after: 4DE10BF35E8FEE2EDE5464D15AA5613D02487C55DFB867286116C6D924415F27 ===

=== SOURCE harmonyrecomp_recomp.62.cpp; SHA-256 before/after: AC678D839F378306749A07CA66E7ECF269B69234F75E57E1688C3FA7685A0BF0 ===

=== SOURCE harmonyrecomp_recomp.63.cpp; SHA-256 before/after: AFE3AAC9A8D6D3152EAB41E0157971883AAEF0AEDB722CFBBCBCE03EB2F65603 ===

=== SOURCE harmonyrecomp_recomp.64.cpp; SHA-256 before/after: 8966181EF1197D9544AB293F782208105CCF8C7C41CCB86FCCB5DE0093B611ED ===

=== SOURCE harmonyrecomp_recomp.65.cpp; SHA-256 before/after: FEBB18FE91838D682D7A1377965183863EDEB9AEE2BF7DB913304228994F79F9 ===

=== SOURCE harmonyrecomp_recomp.7.cpp; SHA-256 before/after: 74196838C75C43F71EBD74065555F8CE6B119502E15EFE21A4A8C0066BB6801F ===

=== SOURCE harmonyrecomp_recomp.8.cpp; SHA-256 before/after: 3EE19708BE912746E059DA3FEE58321D5279C012284232EFA5FC41AE7CC34A86 ===

=== SOURCE harmonyrecomp_recomp.9.cpp; SHA-256 before/after: 2742AB8CC71B27DDA65788C38873946D6B2B7191789AEE623EDC9B4BDF4731ED ===

=== SUMMARY ===
sub_82416FC8 : definitions=1; direct calls or tail-calls=1 (contexts=1); other references=0 (contexts=0)
sub_82417900 : definitions=1; direct calls or tail-calls=8 (contexts=8); other references=0 (contexts=0)
sub_82417A60 : definitions=1; direct calls or tail-calls=2 (contexts=2); other references=0 (contexts=0)
Warnings: 0
END OF COMPLETE SCAN. An interrupted or failed report without this marker is incomplete.
```
<!-- REPORT-MANAGER-END -->

## Factory report

Original project filename: `menu-factory-callers-d853bb5af02b4943b6315c7584f9040d.txt`  
Project-export SHA-256: `95BEFD1EAB59EA51F5385735D3DF9675BB91DA2F9FB2EDBC0618185912A9EE9B`  
Original length: 140976 bytes; UTF-8 without BOM; 4119 CRLF and 67 LF line endings.

<!-- REPORT-FACTORY-BEGIN -->
```text
READ-ONLY STATIC TRACE: CANDIDATE MENU FACTORY AND CALLERS
Reads numbered default generated C++ files and writes only this report; no process memory, injection, build, launch, game, assets or saves are touched.
Paths may contain personal information. Static matches do not prove live execution, object identity or slot behavior.
Does not resolve indirect dispatch, split numeric addresses, other modules or runtime state. Contexts can cross function boundaries.
Source directory: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default; numbered source count: 66; target: sub_82417E48
Full call and other-reference contexts capped at 25 each; all matching lines are listed.

=== SOURCE harmonyrecomp_recomp.0.cpp; SHA-256 before/after: 910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5 ===

=== SOURCE harmonyrecomp_recomp.1.cpp; SHA-256 before/after: C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128 ===

=== SOURCE harmonyrecomp_recomp.10.cpp; SHA-256 before/after: A938845176EA7359A2169081FCFA24CB79BDAD8AF9B00B21A17B751269215B77 ===

=== SOURCE harmonyrecomp_recomp.11.cpp; SHA-256 before/after: AE2C5723030802BB165B51C6E4072972EBB74165C3C06B5936B358368B8CF1CA ===

=== SOURCE harmonyrecomp_recomp.12.cpp; SHA-256 before/after: E5A9D2E1BE837EF2F1AC13CA0C7AC44B8EF35C50D28A8C5A8EBADCD44D1E0989 ===

=== SOURCE harmonyrecomp_recomp.13.cpp; SHA-256 before/after: E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC ===

=== SOURCE harmonyrecomp_recomp.14.cpp; SHA-256 before/after: 73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C ===

=== SOURCE harmonyrecomp_recomp.15.cpp; SHA-256 before/after: 1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD ===

=== SOURCE harmonyrecomp_recomp.16.cpp; SHA-256 before/after: 54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8 ===

=== SOURCE harmonyrecomp_recomp.17.cpp; SHA-256 before/after: 8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD ===

=== SOURCE harmonyrecomp_recomp.18.cpp; SHA-256 before/after: 6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6 ===
Call harmonyrecomp_recomp.18.cpp:63011 function=sub_82416FC8 : sub_82417E48(ctx, base);
--- CONTEXT 62951-63051 ---
62951: 	// li r11,-1
62952: 	ctx.r11.s64 = -1;
62953: 	// li r10,2
62954: 	ctx.r10.s64 = 2;
62955: 	// li r6,1
62956: 	ctx.r6.s64 = 1;
62957: 	// li r5,0
62958: 	ctx.r5.s64 = 0;
62959: 	// stw r31,0(r9)
62960: 	REX_STORE_U32(ctx.r9.u32 + 0, ctx.r31.u32);
62961: 	// mr r3,r29
62962: 	ctx.r3.u64 = ctx.r29.u64;
62963: 	// stw r31,4(r9)
62964: 	REX_STORE_U32(ctx.r9.u32 + 4, ctx.r31.u32);
62965: 	// stw r31,16(r9)
62966: 	REX_STORE_U32(ctx.r9.u32 + 16, ctx.r31.u32);
62967: 	// stb r30,20(r9)
62968: 	REX_STORE_U8(ctx.r9.u32 + 20, ctx.r30.u8);
62969: 	// stb r30,21(r9)
62970: 	REX_STORE_U8(ctx.r9.u32 + 21, ctx.r30.u8);
62971: 	// stb r31,22(r9)
62972: 	REX_STORE_U8(ctx.r9.u32 + 22, ctx.r31.u8);
62973: 	// stw r31,24(r9)
62974: 	REX_STORE_U32(ctx.r9.u32 + 24, ctx.r31.u32);
62975: 	// stw r11,8(r9)
62976: 	REX_STORE_U32(ctx.r9.u32 + 8, ctx.r11.u32);
62977: 	// stw r11,12(r9)
62978: 	REX_STORE_U32(ctx.r9.u32 + 12, ctx.r11.u32);
62979: 	// lwz r8,928(r29)
62980: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r29.u32 + 928);
62981: 	// lwz r9,900(r29)
62982: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r29.u32 + 900);
62983: 	// stw r8,0(r9)
62984: 	REX_STORE_U32(ctx.r9.u32 + 0, ctx.r8.u32);
62985: 	// lwz r9,900(r29)
62986: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r29.u32 + 900);
62987: 	// stw r30,8(r9)
62988: 	REX_STORE_U32(ctx.r9.u32 + 8, ctx.r30.u32);
62989: 	// lwz r9,900(r29)
62990: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r29.u32 + 900);
62991: 	// stw r10,12(r9)
62992: 	REX_STORE_U32(ctx.r9.u32 + 12, ctx.r10.u32);
62993: 	// lwz r10,904(r29)
62994: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r29.u32 + 904);
62995: 	// stw r31,0(r10)
62996: 	REX_STORE_U32(ctx.r10.u32 + 0, ctx.r31.u32);
62997: 	// stw r11,4(r10)
62998: 	REX_STORE_U32(ctx.r10.u32 + 4, ctx.r11.u32);
62999: 	// stw r11,8(r10)
63000: 	REX_STORE_U32(ctx.r10.u32 + 8, ctx.r11.u32);
63001: 	// lwz r10,908(r29)
63002: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r29.u32 + 908);
63003: 	// stw r11,0(r10)
63004: 	REX_STORE_U32(ctx.r10.u32 + 0, ctx.r11.u32);
63005: 	// stw r11,4(r10)
63006: 	REX_STORE_U32(ctx.r10.u32 + 4, ctx.r11.u32);
63007: 	// lwz r4,920(r29)
63008: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r29.u32 + 920);
63009: 	// bl 0x82417e48
63010: 	ctx.lr = 0x824170C4;
63011: 	sub_82417E48(ctx, base);
63012: 	// li r3,6
63013: 	ctx.r3.s64 = 6;
63014: 	// bl 0x823dc270
63015: 	ctx.lr = 0x824170CC;
63016: 	sub_823DC270(ctx, base);
63017: 	// addi r1,r1,112
63018: 	ctx.r1.s64 = ctx.r1.s64 + 112;
63019: 	// b 0x8275670c
63020: 	__restgprlr_29(ctx, base);
63021: 	return;
63022: }
63023: 
63024: DEFINE_REX_FUNC(sub_824170D8) {
63025: 	REX_FUNC_PROLOGUE();
63026: 	uint32_t ea{};
63027: 	// mflr r12
63028: 	ctx.r12.u64 = ctx.lr;
63029: 	// bl 0x827566b0
63030: 	ctx.lr = 0x824170E0;
63031: 	__savegprlr_26(ctx, base);
63032: 	// stwu r1,-144(r1)
63033: 	ea = -144 + ctx.r1.u32;
63034: 	REX_STORE_U32(ea, ctx.r1.u32);
63035: 	ctx.r1.u32 = ea;
63036: 	// lbz r11,925(r3)
63037: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 925);
63038: 	// mr r28,r3
63039: 	ctx.r28.u64 = ctx.r3.u64;
63040: 	// cmplwi r11,0
63041: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63042: 	// beq 0x824170f8
63043: 	if (ctx.cr0.eq) goto loc_824170F8;
63044: 	// bl 0x82417208
63045: 	ctx.lr = 0x824170F8;
63046: 	sub_82417208(ctx, base);
63047: loc_824170F8:
63048: 	// lwz r3,908(r28)
63049: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 908);
63050: 	// cmplwi cr6,r3,0
63051: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
Call harmonyrecomp_recomp.18.cpp:64461 function=sub_82417900 : sub_82417E48(ctx, base);
--- CONTEXT 64401-64501 ---
64401: 	// rlwinm r10,r10,0,28,26
64402: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 0) & 0xFFFFFFFFFFFFFFEF;
64403: 	// stw r10,19776(r3)
64404: 	REX_STORE_U32(ctx.r3.u32 + 19776, ctx.r10.u32);
64405: loc_824179E4:
64406: 	// li r3,0
64407: 	ctx.r3.s64 = 0;
64408: 	// bl 0x82223e18
64409: 	ctx.lr = 0x824179EC;
64410: 	sub_82223E18(ctx, base);
64411: 	// b 0x82417934
64412: 	goto loc_82417934;
64413: loc_824179F0:
64414: 	// li r28,43
64415: 	ctx.r28.s64 = 43;
64416: 	// b 0x82417934
64417: 	goto loc_82417934;
64418: loc_824179F8:
64419: 	// cmpwi cr6,r30,0
64420: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
64421: 	// beq cr6,0x82417a04
64422: 	if (ctx.cr6.eq) goto loc_82417A04;
64423: loc_82417A00:
64424: 	// li r29,0
64425: 	ctx.r29.s64 = 0;
64426: loc_82417A04:
64427: 	// clrlwi. r11,r29,24
64428: 	ctx.r11.u64 = ctx.r29.u32 & 0xFF;
64429: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
64430: 	// beq 0x82417a50
64431: 	if (ctx.cr0.eq) goto loc_82417A50;
64432: 	// li r11,0
64433: 	ctx.r11.s64 = 0;
64434: 	// cmpwi cr6,r9,0
64435: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
64436: 	// blt cr6,0x82417a2c
64437: 	if (ctx.cr6.lt) goto loc_82417A2C;
64438: 	// cmplwi cr6,r9,4
64439: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 4, ctx.xer);
64440: 	// bge cr6,0x82417a2c
64441: 	if (!ctx.cr6.lt) goto loc_82417A2C;
64442: 	// addi r11,r9,100
64443: 	ctx.r11.s64 = ctx.r9.s64 + 100;
64444: 	// rlwinm r11,r11,3,0,28
64445: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 3) & 0xFFFFFFF8;
64446: 	// lwzx r11,r11,r31
64447: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
64448: loc_82417A2C:
64449: 	// stb r8,153(r11)
64450: 	REX_STORE_U8(ctx.r11.u32 + 153, ctx.r8.u8);
64451: 	// li r6,0
64452: 	ctx.r6.s64 = 0;
64453: 	// li r5,0
64454: 	ctx.r5.s64 = 0;
64455: 	// mr r4,r28
64456: 	ctx.r4.u64 = ctx.r28.u64;
64457: 	// mr r3,r31
64458: 	ctx.r3.u64 = ctx.r31.u64;
64459: 	// bl 0x82417e48
64460: 	ctx.lr = 0x82417A44;
64461: 	sub_82417E48(ctx, base);
64462: 	// b 0x82417a50
64463: 	goto loc_82417A50;
64464: loc_82417A48:
64465: 	// stw r28,920(r31)
64466: 	REX_STORE_U32(ctx.r31.u32 + 920, ctx.r28.u32);
64467: 	// stb r8,917(r31)
64468: 	REX_STORE_U8(ctx.r31.u32 + 917, ctx.r8.u8);
64469: loc_82417A50:
64470: 	// mr r3,r29
64471: 	ctx.r3.u64 = ctx.r29.u64;
64472: 	// addi r1,r1,128
64473: 	ctx.r1.s64 = ctx.r1.s64 + 128;
64474: 	// b 0x82756708
64475: 	__restgprlr_28(ctx, base);
64476: 	return;
64477: }
64478: 
64479: DEFINE_REX_FUNC(sub_82417A60) {
64480: 	REX_FUNC_PROLOGUE();
64481: 	PPCRegister temp{};
64482: 	uint32_t ea{};
64483: 	// mflr r12
64484: 	ctx.r12.u64 = ctx.lr;
64485: 	// bl 0x827566b4
64486: 	ctx.lr = 0x82417A68;
64487: 	__savegprlr_27(ctx, base);
64488: 	// stwu r1,-128(r1)
64489: 	ea = -128 + ctx.r1.u32;
64490: 	REX_STORE_U32(ea, ctx.r1.u32);
64491: 	ctx.r1.u32 = ea;
64492: 	// lfs f0,8(r3)
64493: 	ctx.fpscr.disableFlushMode();
64494: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + 8);
64495: 	ctx.f0.f64 = double(temp.f32);
64496: 	// mr r31,r3
64497: 	ctx.r31.u64 = ctx.r3.u64;
64498: 	// lfs f13,4(r3)
64499: 	temp.u32 = REX_LOAD_U32(ctx.r3.u32 + 4);
64500: 	ctx.f13.f64 = double(temp.f32);
64501: 	// li r27,1
Call harmonyrecomp_recomp.18.cpp:64669 function=sub_82417A60 : sub_82417E48(ctx, base);
--- CONTEXT 64609-64709 ---
64609: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 3) & 0xFFFFFFF8;
64610: 	// lwzx r30,r11,r31
64611: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
64612: 	// cmplwi cr6,r30,0
64613: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
64614: 	// beq cr6,0x82417ba4
64615: 	if (ctx.cr6.eq) goto loc_82417BA4;
64616: 	// lwz r11,0(r30)
64617: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
64618: 	// mr r3,r30
64619: 	ctx.r3.u64 = ctx.r30.u64;
64620: 	// lfs f1,4(r31)
64621: 	ctx.fpscr.disableFlushMode();
64622: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 4);
64623: 	ctx.f1.f64 = double(temp.f32);
64624: 	// lwz r11,12(r11)
64625: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
64626: 	// mtctr r11
64627: 	ctx.ctr.u64 = ctx.r11.u64;
64628: 	// bctrl 
64629: 	ctx.lr = 0x82417B60;
64630: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
64631: 	// lbz r11,153(r30)
64632: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r30.u32 + 153);
64633: 	// cmplwi r11,0
64634: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
64635: 	// beq 0x82417ba4
64636: 	if (ctx.cr0.eq) goto loc_82417BA4;
64637: 	// lwz r11,832(r31)
64638: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 832);
64639: 	// lfs f0,8(r31)
64640: 	ctx.fpscr.disableFlushMode();
64641: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 8);
64642: 	ctx.f0.f64 = double(temp.f32);
64643: 	// rlwinm r11,r11,3,0,28
64644: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 3) & 0xFFFFFFF8;
64645: 	// add r11,r11,r31
64646: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r31.u64;
64647: 	// stfs f0,804(r11)
64648: 	temp.f32 = float(ctx.f0.f64);
64649: 	REX_STORE_U32(ctx.r11.u32 + 804, temp.u32);
64650: 	// lwz r4,136(r30)
64651: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r30.u32 + 136);
64652: 	// cmpwi cr6,r4,1
64653: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 1, ctx.xer);
64654: 	// bne cr6,0x82417b94
64655: 	if (!ctx.cr6.eq) goto loc_82417B94;
64656: 	// li r27,0
64657: 	ctx.r27.s64 = 0;
64658: 	// b 0x82417ba4
64659: 	goto loc_82417BA4;
64660: loc_82417B94:
64661: 	// li r6,0
64662: 	ctx.r6.s64 = 0;
64663: 	// lwz r5,140(r30)
64664: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 140);
64665: 	// mr r3,r31
64666: 	ctx.r3.u64 = ctx.r31.u64;
64667: 	// bl 0x82417e48
64668: 	ctx.lr = 0x82417BA4;
64669: 	sub_82417E48(ctx, base);
64670: loc_82417BA4:
64671: 	// mr r3,r27
64672: 	ctx.r3.u64 = ctx.r27.u64;
64673: 	// addi r1,r1,128
64674: 	ctx.r1.s64 = ctx.r1.s64 + 128;
64675: 	// b 0x82756704
64676: 	__restgprlr_27(ctx, base);
64677: 	return;
64678: }
64679: 
64680: DEFINE_REX_FUNC(sub_82417BB0) {
64681: 	REX_FUNC_PROLOGUE();
64682: 	PPCRegister temp{};
64683: 	uint32_t ea{};
64684: 	// mflr r12
64685: 	ctx.r12.u64 = ctx.lr;
64686: 	// bl 0x827566bc
64687: 	ctx.lr = 0x82417BB8;
64688: 	__savegprlr_29(ctx, base);
64689: 	// stfd f31,-40(r1)
64690: 	ctx.fpscr.disableFlushMode();
64691: 	REX_STORE_U64(ctx.r1.u32 + -40, ctx.f31.u64);
64692: 	// stwu r1,-128(r1)
64693: 	ea = -128 + ctx.r1.u32;
64694: 	REX_STORE_U32(ea, ctx.r1.u32);
64695: 	ctx.r1.u32 = ea;
64696: 	// lwz r10,940(r3)
64697: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 940);
64698: 	// lis r11,-32228
64699: 	ctx.r11.s64 = -2112094208;
64700: 	// mr r30,r3
64701: 	ctx.r30.u64 = ctx.r3.u64;
64702: 	// fmr f31,f1
64703: 	ctx.f31.f64 = ctx.f1.f64;
64704: 	// addi r29,r11,1804
64705: 	ctx.r29.s64 = ctx.r11.s64 + 1804;
64706: 	// cmplwi cr6,r10,0
64707: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
64708: 	// bne cr6,0x82417c28
64709: 	if (!ctx.cr6.eq) goto loc_82417C28;
Definition harmonyrecomp_recomp.18.cpp:65097 function=sub_82417E48 : DEFINE_REX_FUNC(sub_82417E48) {
--- COMPLETE DEFINITION lines 65097-68829 ---
65097: DEFINE_REX_FUNC(sub_82417E48) {
65098: 	REX_FUNC_PROLOGUE();
65099: 	PPCRegister temp{};
65100: 	uint32_t ea{};
65101: 	// mflr r12
65102: 	ctx.r12.u64 = ctx.lr;
65103: 	// bl 0x82756680
65104: 	ctx.lr = 0x82417E50;
65105: 	__savegprlr_14(ctx, base);
65106: 	// stfd f31,-160(r1)
65107: 	ctx.fpscr.disableFlushMode();
65108: 	REX_STORE_U64(ctx.r1.u32 + -160, ctx.f31.u64);
65109: 	// stwu r1,-288(r1)
65110: 	ea = -288 + ctx.r1.u32;
65111: 	REX_STORE_U32(ea, ctx.r1.u32);
65112: 	ctx.r1.u32 = ea;
65113: 	// lis r11,-32240
65114: 	ctx.r11.s64 = -2112880640;
65115: 	// li r23,0
65116: 	ctx.r23.s64 = 0;
65117: 	// addi r16,r11,12488
65118: 	ctx.r16.s64 = ctx.r11.s64 + 12488;
65119: 	// mr r22,r3
65120: 	ctx.r22.u64 = ctx.r3.u64;
65121: 	// mr r15,r4
65122: 	ctx.r15.u64 = ctx.r4.u64;
65123: 	// mr r14,r5
65124: 	ctx.r14.u64 = ctx.r5.u64;
65125: 	// clrlwi. r10,r6,24
65126: 	ctx.r10.u64 = ctx.r6.u32 & 0xFF;
65127: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
65128: 	// lfs f31,-4(r16)
65129: 	temp.u32 = REX_LOAD_U32(ctx.r16.u32 + -4);
65130: 	ctx.f31.f64 = double(temp.f32);
65131: 	// mr r18,r23
65132: 	ctx.r18.u64 = ctx.r23.u64;
65133: 	// mr r17,r23
65134: 	ctx.r17.u64 = ctx.r23.u64;
65135: 	// li r21,1
65136: 	ctx.r21.s64 = 1;
65137: 	// beq 0x82417f3c
65138: 	if (ctx.cr0.eq) goto loc_82417F3C;
65139: 	// mr r29,r23
65140: 	ctx.r29.u64 = ctx.r23.u64;
65141: 	// cmpwi cr6,r5,1
65142: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 1, ctx.xer);
65143: 	// beq cr6,0x82417ea0
65144: 	if (ctx.cr6.eq) goto loc_82417EA0;
65145: 	// mr r26,r23
65146: 	ctx.r26.u64 = ctx.r23.u64;
65147: 	// mr r31,r21
65148: 	ctx.r31.u64 = ctx.r21.u64;
65149: 	// b 0x82417ea8
65150: 	goto loc_82417EA8;
65151: loc_82417EA0:
65152: 	// mr r31,r23
65153: 	ctx.r31.u64 = ctx.r23.u64;
65154: 	// mr r26,r21
65155: 	ctx.r26.u64 = ctx.r21.u64;
65156: loc_82417EA8:
65157: 	// lis r11,-32113
65158: 	ctx.r11.s64 = -2104557568;
65159: 	// li r5,0
65160: 	ctx.r5.s64 = 0;
65161: 	// addi r30,r11,22392
65162: 	ctx.r30.s64 = ctx.r11.s64 + 22392;
65163: 	// li r4,56
65164: 	ctx.r4.s64 = 56;
65165: 	// lwz r3,4(r30)
65166: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65167: 	// bl 0x825fc4b0
65168: 	ctx.lr = 0x82417EC0;
65169: 	sub_825FC4B0(ctx, base);
65170: 	// cmplwi r3,0
65171: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65172: 	// beq 0x82417ed8
65173: 	if (ctx.cr0.eq) goto loc_82417ED8;
65174: 	// mr r4,r31
65175: 	ctx.r4.u64 = ctx.r31.u64;
65176: 	// bl 0x823d8a48
65177: 	ctx.lr = 0x82417ED0;
65178: 	sub_823D8A48(ctx, base);
65179: 	// mr r24,r3
65180: 	ctx.r24.u64 = ctx.r3.u64;
65181: 	// b 0x82417edc
65182: 	goto loc_82417EDC;
65183: loc_82417ED8:
65184: 	// mr r24,r23
65185: 	ctx.r24.u64 = ctx.r23.u64;
65186: loc_82417EDC:
65187: 	// mr r17,r21
65188: 	ctx.r17.u64 = ctx.r21.u64;
65189: 	// cmpwi cr6,r26,0
65190: 	ctx.cr6.compare<int32_t>(ctx.r26.s32, 0, ctx.xer);
65191: 	// bne cr6,0x82417ef4
65192: 	if (!ctx.cr6.eq) goto loc_82417EF4;
65193: 	// li r4,0
65194: 	ctx.r4.s64 = 0;
65195: 	// mr r3,r24
65196: 	ctx.r3.u64 = ctx.r24.u64;
65197: 	// bl 0x823d8cf0
65198: 	ctx.lr = 0x82417EF4;
65199: 	sub_823D8CF0(ctx, base);
65200: loc_82417EF4:
65201: 	// li r5,0
65202: 	ctx.r5.s64 = 0;
65203: 	// lwz r3,4(r30)
65204: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65205: 	// li r4,56
65206: 	ctx.r4.s64 = 56;
65207: 	// bl 0x825fc4b0
65208: 	ctx.lr = 0x82417F04;
65209: 	sub_825FC4B0(ctx, base);
65210: 	// cmplwi r3,0
65211: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65212: 	// beq 0x82417f1c
65213: 	if (ctx.cr0.eq) goto loc_82417F1C;
65214: 	// mr r4,r31
65215: 	ctx.r4.u64 = ctx.r31.u64;
65216: 	// bl 0x823d8a48
65217: 	ctx.lr = 0x82417F14;
65218: 	sub_823D8A48(ctx, base);
65219: 	// mr r25,r3
65220: 	ctx.r25.u64 = ctx.r3.u64;
65221: 	// b 0x82417f20
65222: 	goto loc_82417F20;
65223: loc_82417F1C:
65224: 	// mr r25,r23
65225: 	ctx.r25.u64 = ctx.r23.u64;
65226: loc_82417F20:
65227: 	// mr r18,r21
65228: 	ctx.r18.u64 = ctx.r21.u64;
65229: 	// cmpwi cr6,r26,1
65230: 	ctx.cr6.compare<int32_t>(ctx.r26.s32, 1, ctx.xer);
65231: 	// bne cr6,0x82418024
65232: 	if (!ctx.cr6.eq) goto loc_82418024;
65233: 	// li r4,1
65234: 	ctx.r4.s64 = 1;
65235: 	// mr r3,r25
65236: 	ctx.r3.u64 = ctx.r25.u64;
65237: 	// bl 0x823d8cf0
65238: 	ctx.lr = 0x82417F38;
65239: 	sub_823D8CF0(ctx, base);
65240: 	// b 0x82418024
65241: 	goto loc_82418024;
65242: loc_82417F3C:
65243: 	// cmplwi cr6,r14,1
65244: 	ctx.cr6.compare<uint32_t>(ctx.r14.u32, 1, ctx.xer);
65245: 	// mr r26,r21
65246: 	ctx.r26.u64 = ctx.r21.u64;
65247: 	// beq cr6,0x82417f4c
65248: 	if (ctx.cr6.eq) goto loc_82417F4C;
65249: 	// mr r26,r23
65250: 	ctx.r26.u64 = ctx.r23.u64;
65251: loc_82417F4C:
65252: 	// lwz r11,832(r22)
65253: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 832);
65254: 	// mr r4,r26
65255: 	ctx.r4.u64 = ctx.r26.u64;
65256: 	// addi r11,r11,100
65257: 	ctx.r11.s64 = ctx.r11.s64 + 100;
65258: 	// rlwinm r11,r11,3,0,28
65259: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 3) & 0xFFFFFFF8;
65260: 	// lwzx r7,r11,r22
65261: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r22.u32);
65262: 	// stb r23,152(r7)
65263: 	REX_STORE_U8(ctx.r7.u32 + 152, ctx.r23.u8);
65264: 	// lwz r29,128(r7)
65265: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r7.u32 + 128);
65266: 	// lwz r3,8(r7)
65267: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r7.u32 + 8);
65268: 	// bl 0x823d8cf0
65269: 	ctx.lr = 0x82417F70;
65270: 	sub_823D8CF0(ctx, base);
65271: 	// lwz r3,64(r7)
65272: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r7.u32 + 64);
65273: 	// bl 0x823d8cf0
65274: 	ctx.lr = 0x82417F78;
65275: 	sub_823D8CF0(ctx, base);
65276: 	// lis r11,-32113
65277: 	ctx.r11.s64 = -2104557568;
65278: 	// cmpwi cr6,r26,0
65279: 	ctx.cr6.compare<int32_t>(ctx.r26.s32, 0, ctx.xer);
65280: 	// addi r30,r11,22392
65281: 	ctx.r30.s64 = ctx.r11.s64 + 22392;
65282: 	// lwz r28,8(r7)
65283: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r7.u32 + 8);
65284: 	// bne cr6,0x82417fcc
65285: 	if (!ctx.cr6.eq) goto loc_82417FCC;
65286: 	// lwz r24,64(r7)
65287: 	ctx.r24.u64 = REX_LOAD_U32(ctx.r7.u32 + 64);
65288: loc_82417F90:
65289: 	// li r5,0
65290: 	ctx.r5.s64 = 0;
65291: 	// lwz r3,4(r30)
65292: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65293: 	// li r4,56
65294: 	ctx.r4.s64 = 56;
65295: 	// bl 0x825fc4b0
65296: 	ctx.lr = 0x82417FA0;
65297: 	sub_825FC4B0(ctx, base);
65298: 	// mr. r31,r3
65299: 	ctx.r31.u64 = ctx.r3.u64;
65300: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
65301: 	// beq 0x8241801c
65302: 	if (ctx.cr0.eq) goto loc_8241801C;
65303: 	// lfs f0,-236(r16)
65304: 	ctx.fpscr.disableFlushMode();
65305: 	temp.u32 = REX_LOAD_U32(ctx.r16.u32 + -236);
65306: 	ctx.f0.f64 = double(temp.f32);
65307: 	// stw r21,0(r31)
65308: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r21.u32);
65309: 	// stfs f0,44(r31)
65310: 	temp.f32 = float(ctx.f0.f64);
65311: 	REX_STORE_U32(ctx.r31.u32 + 44, temp.u32);
65312: 	// stw r21,52(r31)
65313: 	REX_STORE_U32(ctx.r31.u32 + 52, ctx.r21.u32);
65314: 	// li r4,1
65315: 	ctx.r4.s64 = 1;
65316: 	// mr r3,r31
65317: 	ctx.r3.u64 = ctx.r31.u64;
65318: 	// bl 0x823d8e40
65319: 	ctx.lr = 0x82417FC4;
65320: 	sub_823D8E40(ctx, base);
65321: 	// mr r25,r31
65322: 	ctx.r25.u64 = ctx.r31.u64;
65323: 	// b 0x82418020
65324: 	goto loc_82418020;
65325: loc_82417FCC:
65326: 	// li r5,0
65327: 	ctx.r5.s64 = 0;
65328: 	// lwz r3,4(r30)
65329: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65330: 	// li r4,56
65331: 	ctx.r4.s64 = 56;
65332: 	// bl 0x825fc4b0
65333: 	ctx.lr = 0x82417FDC;
65334: 	sub_825FC4B0(ctx, base);
65335: 	// mr. r31,r3
65336: 	ctx.r31.u64 = ctx.r3.u64;
65337: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
65338: 	// beq 0x82418004
65339: 	if (ctx.cr0.eq) goto loc_82418004;
65340: 	// stfs f31,44(r31)
65341: 	ctx.fpscr.disableFlushMode();
65342: 	temp.f32 = float(ctx.f31.f64);
65343: 	REX_STORE_U32(ctx.r31.u32 + 44, temp.u32);
65344: 	// stw r21,0(r31)
65345: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r21.u32);
65346: 	// stw r23,52(r31)
65347: 	REX_STORE_U32(ctx.r31.u32 + 52, ctx.r23.u32);
65348: 	// li r4,1
65349: 	ctx.r4.s64 = 1;
65350: 	// mr r3,r31
65351: 	ctx.r3.u64 = ctx.r31.u64;
65352: 	// bl 0x823d8e40
65353: 	ctx.lr = 0x82417FFC;
65354: 	sub_823D8E40(ctx, base);
65355: 	// mr r24,r31
65356: 	ctx.r24.u64 = ctx.r31.u64;
65357: 	// b 0x82418008
65358: 	goto loc_82418008;
65359: loc_82418004:
65360: 	// mr r24,r23
65361: 	ctx.r24.u64 = ctx.r23.u64;
65362: loc_82418008:
65363: 	// mr r17,r21
65364: 	ctx.r17.u64 = ctx.r21.u64;
65365: 	// cmpwi cr6,r26,1
65366: 	ctx.cr6.compare<int32_t>(ctx.r26.s32, 1, ctx.xer);
65367: 	// bne cr6,0x82417f90
65368: 	if (!ctx.cr6.eq) goto loc_82417F90;
65369: 	// mr r25,r28
65370: 	ctx.r25.u64 = ctx.r28.u64;
65371: 	// b 0x82418024
65372: 	goto loc_82418024;
65373: loc_8241801C:
65374: 	// mr r25,r23
65375: 	ctx.r25.u64 = ctx.r23.u64;
65376: loc_82418020:
65377: 	// mr r18,r21
65378: 	ctx.r18.u64 = ctx.r21.u64;
65379: loc_82418024:
65380: 	// lis r11,-32110
65381: 	ctx.r11.s64 = -2104360960;
65382: 	// lwz r10,848(r22)
65383: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r22.u32 + 848);
65384: 	// lwz r11,-9808(r11)
65385: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9808);
65386: 	// lbzx r9,r10,r11
65387: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r10.u32 + ctx.r11.u32);
65388: 	// cmplwi r9,0
65389: 	ctx.cr0.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
65390: 	// beq 0x82418040
65391: 	if (ctx.cr0.eq) goto loc_82418040;
65392: 	// stbx r23,r10,r11
65393: 	REX_STORE_U8(ctx.r10.u32 + ctx.r11.u32, ctx.r23.u8);
65394: loc_82418040:
65395: 	// addic. r28,r10,1
65396: 	ctx.xer.ca = ctx.r10.u32 > 4294967294;
65397: 	ctx.r28.s64 = ctx.r10.s64 + 1;
65398: 	ctx.cr0.compare<int32_t>(ctx.r28.s32, 0, ctx.xer);
65399: 	// blt 0x82418054
65400: 	if (ctx.cr0.lt) goto loc_82418054;
65401: 	// lwz r10,52(r11)
65402: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 52);
65403: 	// cmpw cr6,r28,r10
65404: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, ctx.r10.s32, ctx.xer);
65405: 	// blt cr6,0x82418058
65406: 	if (ctx.cr6.lt) goto loc_82418058;
65407: loc_82418054:
65408: 	// mr r28,r23
65409: 	ctx.r28.u64 = ctx.r23.u64;
65410: loc_82418058:
65411: 	// lbzx r10,r28,r11
65412: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r28.u32 + ctx.r11.u32);
65413: 	// cmplwi r10,0
65414: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
65415: 	// bne 0x82418068
65416: 	if (!ctx.cr0.eq) goto loc_82418068;
65417: 	// stbx r21,r28,r11
65418: 	REX_STORE_U8(ctx.r28.u32 + ctx.r11.u32, ctx.r21.u8);
65419: loc_82418068:
65420: 	// addi r11,r15,-2
65421: 	ctx.r11.s64 = ctx.r15.s64 + -2;
65422: 	// stw r28,848(r22)
65423: 	REX_STORE_U32(ctx.r22.u32 + 848, ctx.r28.u32);
65424: 	// li r19,5
65425: 	ctx.r19.s64 = 5;
65426: 	// li r20,2
65427: 	ctx.r20.s64 = 2;
65428: 	// cmplwi cr6,r11,61
65429: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 61, ctx.xer);
65430: 	// bgt cr6,0x82419488
65431: 	if (ctx.cr6.gt) goto loc_82419488;
65432: 	// lis r12,-32226
65433: 	ctx.r12.s64 = -2111963136;
65434: 	// rlwinm r0,r11,1,0,30
65435: 	ctx.r0.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 1) & 0xFFFFFFFE;
65436: 	// addi r12,r12,-3152
65437: 	ctx.r12.s64 = ctx.r12.s64 + -3152;
65438: 	// lhzx r0,r12,r0
65439: 	ctx.r0.u64 = REX_LOAD_U16(ctx.r12.u32 + ctx.r0.u32);
65440: 	// lis r12,-32190
65441: 	ctx.r12.s64 = -2109603840;
65442: 	// addi r12,r12,-32600
65443: 	ctx.r12.s64 = ctx.r12.s64 + -32600;
65444: 	// nop 
65445: 	// add r12,r12,r0
65446: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
65447: 	// mtctr r12
65448: 	ctx.ctr.u64 = ctx.r12.u64;
65449: 	// bctr 
65450: 	switch (ctx.r11.u32) {
65451: 	case 0:
65452: 		goto loc_82418494;
65453: 	case 1:
65454: 		goto loc_824184CC;
65455: 	case 2:
65456: 		goto loc_8241855C;
65457: 	case 3:
65458: 		goto loc_82418570;
65459: 	case 4:
65460: 		goto loc_824184FC;
65461: 	case 5:
65462: 		goto loc_8241852C;
65463: 	case 6:
65464: 		goto loc_8241857C;
65465: 	case 7:
65466: 		goto loc_8241862C;
65467: 	case 8:
65468: 		goto loc_824186A8;
65469: 	case 9:
65470: 		goto loc_8241873C;
65471: 	case 10:
65472: 		goto loc_824187E4;
65473: 	case 11:
65474: 		goto loc_8241888C;
65475: 	case 12:
65476: 		goto loc_8241876C;
65477: 	case 13:
65478: 		goto loc_824187A8;
65479: 	case 14:
65480: 		goto loc_8241891C;
65481: 	case 15:
65482: 		goto loc_82419488;
65483: 	case 16:
65484: 		goto loc_824180A8;
65485: 	case 17:
65486: 		goto loc_824180E8;
65487: 	case 18:
65488: 		goto loc_824181A8;
65489: 	case 19:
65490: 		goto loc_824181DC;
65491: 	case 20:
65492: 		goto loc_82418260;
65493: 	case 21:
65494: 		goto loc_82418294;
65495: 	case 22:
65496: 		goto loc_8241811C;
65497: 	case 23:
65498: 		goto loc_824182C4;
65499: 	case 24:
65500: 		goto loc_824182F8;
65501: 	case 25:
65502: 		goto loc_8241832C;
65503: 	case 26:
65504: 		goto loc_824183C0;
65505: 	case 27:
65506: 		goto loc_8241844C;
65507: 	case 28:
65508: 		goto loc_824189F0;
65509: 	case 29:
65510: 		goto loc_82418A74;
65511: 	case 30:
65512: 		goto loc_82418AA8;
65513: 	case 31:
65514: 		goto loc_82418B24;
65515: 	case 32:
65516: 		goto loc_82418B54;
65517: 	case 33:
65518: 		goto loc_82418B54;
65519: 	case 34:
65520: 		goto loc_82418BB0;
65521: 	case 35:
65522: 		goto loc_82418BE0;
65523: 	case 36:
65524: 		goto loc_82418C10;
65525: 	case 37:
65526: 		goto loc_82418CA8;
65527: 	case 38:
65528: 		goto loc_82418CE0;
65529: 	case 39:
65530: 		goto loc_82418D1C;
65531: 	case 40:
65532: 		goto loc_82418D50;
65533: 	case 41:
65534: 		goto loc_82418D80;
65535: 	case 42:
65536: 		goto loc_82418DA0;
65537: 	case 43:
65538: 		goto loc_824193B4;
65539: 	case 44:
65540: 		goto loc_824193E8;
65541: 	case 45:
65542: 		goto loc_82419408;
65543: 	case 46:
65544: 		goto loc_82418E4C;
65545: 	case 47:
65546: 		goto loc_82418ED4;
65547: 	case 48:
65548: 		goto loc_82418F50;
65549: 	case 49:
65550: 		goto loc_82418F80;
65551: 	case 50:
65552: 		goto loc_82418FB0;
65553: 	case 51:
65554: 		goto loc_82419010;
65555: 	case 52:
65556: 		goto loc_82419040;
65557: 	case 53:
65558: 		goto loc_82419070;
65559: 	case 54:
65560: 		goto loc_82419128;
65561: 	case 55:
65562: 		goto loc_82419458;
65563: 	case 56:
65564: 		goto loc_82419428;
65565: 	case 57:
65566: 		goto loc_82419158;
65567: 	case 58:
65568: 		goto loc_824191DC;
65569: 	case 59:
65570: 		goto loc_82419260;
65571: 	case 60:
65572: 		goto loc_824192E4;
65573: 	case 61:
65574: 		goto loc_82419384;
65575: 	default:
65576: 		__builtin_trap(); // Switch case out of range
65577: 	}
65578: loc_824180A8:
65579: 	// li r5,0
65580: 	ctx.r5.s64 = 0;
65581: 	// lwz r3,4(r30)
65582: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65583: 	// li r4,160
65584: 	ctx.r4.s64 = 160;
65585: 	// bl 0x825fc4b0
65586: 	ctx.lr = 0x824180B8;
65587: 	sub_825FC4B0(ctx, base);
65588: 	// cmplwi r3,0
65589: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65590: 	// beq 0x824180e0
65591: 	if (ctx.cr0.eq) goto loc_824180E0;
65592: 	// mr r8,r25
65593: 	ctx.r8.u64 = ctx.r25.u64;
65594: 	// lwz r4,900(r22)
65595: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
65596: 	// mr r7,r24
65597: 	ctx.r7.u64 = ctx.r24.u64;
65598: 	// mr r6,r28
65599: 	ctx.r6.u64 = ctx.r28.u64;
65600: 	// mr r5,r29
65601: 	ctx.r5.u64 = ctx.r29.u64;
65602: 	// bl 0x823f3010
65603: 	ctx.lr = 0x824180D8;
65604: 	sub_823F3010(ctx, base);
65605: loc_824180D8:
65606: 	// mr r31,r3
65607: 	ctx.r31.u64 = ctx.r3.u64;
65608: 	// b 0x824194e4
65609: 	goto loc_824194E4;
65610: loc_824180E0:
65611: 	// mr r31,r23
65612: 	ctx.r31.u64 = ctx.r23.u64;
65613: 	// b 0x824194e4
65614: 	goto loc_824194E4;
65615: loc_824180E8:
65616: 	// li r5,0
65617: 	ctx.r5.s64 = 0;
65618: 	// lwz r3,4(r30)
65619: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65620: 	// li r4,160
65621: 	ctx.r4.s64 = 160;
65622: 	// bl 0x825fc4b0
65623: 	ctx.lr = 0x824180F8;
65624: 	sub_825FC4B0(ctx, base);
65625: 	// cmplwi r3,0
65626: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65627: 	// beq 0x824180e0
65628: 	if (ctx.cr0.eq) goto loc_824180E0;
65629: 	// mr r8,r25
65630: 	ctx.r8.u64 = ctx.r25.u64;
65631: 	// lwz r4,900(r22)
65632: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
65633: 	// mr r7,r24
65634: 	ctx.r7.u64 = ctx.r24.u64;
65635: 	// mr r6,r28
65636: 	ctx.r6.u64 = ctx.r28.u64;
65637: 	// mr r5,r29
65638: 	ctx.r5.u64 = ctx.r29.u64;
65639: 	// bl 0x823e5260
65640: 	ctx.lr = 0x82418118;
65641: 	sub_823E5260(ctx, base);
65642: 	// b 0x824180d8
65643: 	goto loc_824180D8;
65644: loc_8241811C:
65645: 	// li r5,0
65646: 	ctx.r5.s64 = 0;
65647: 	// lwz r3,4(r30)
65648: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65649: 	// li r4,160
65650: 	ctx.r4.s64 = 160;
65651: 	// bl 0x825fc4b0
65652: 	ctx.lr = 0x8241812C;
65653: 	sub_825FC4B0(ctx, base);
65654: 	// mr. r31,r3
65655: 	ctx.r31.u64 = ctx.r3.u64;
65656: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
65657: 	// beq 0x824180e0
65658: 	if (ctx.cr0.eq) goto loc_824180E0;
65659: 	// mr r7,r25
65660: 	ctx.r7.u64 = ctx.r25.u64;
65661: 	// lwz r27,900(r22)
65662: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
65663: 	// mr r6,r24
65664: 	ctx.r6.u64 = ctx.r24.u64;
65665: 	// mr r5,r28
65666: 	ctx.r5.u64 = ctx.r28.u64;
65667: 	// mr r4,r29
65668: 	ctx.r4.u64 = ctx.r29.u64;
65669: 	// mr r3,r31
65670: 	ctx.r3.u64 = ctx.r31.u64;
65671: 	// bl 0x823d9de8
65672: 	ctx.lr = 0x82418150;
65673: 	sub_823D9DE8(ctx, base);
65674: 	// lis r11,-32225
65675: 	ctx.r11.s64 = -2111897600;
65676: 	// stw r23,156(r31)
65677: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
65678: 	// li r3,6
65679: 	ctx.r3.s64 = 6;
65680: 	// addi r11,r11,-31768
65681: 	ctx.r11.s64 = ctx.r11.s64 + -31768;
65682: 	// stw r11,0(r31)
65683: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
65684: 	// bl 0x82419f88
65685: 	ctx.lr = 0x82418168;
65686: 	sub_82419F88(ctx, base);
65687: 	// li r5,0
65688: 	ctx.r5.s64 = 0;
65689: 	// li r4,532
65690: 	ctx.r4.s64 = 532;
65691: 	// lwz r3,4(r30)
65692: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65693: 	// bl 0x825fc4b0
65694: 	ctx.lr = 0x82418178;
65695: 	sub_825FC4B0(ctx, base);
65696: 	// cmplwi r3,0
65697: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65698: 	// beq 0x8241818c
65699: 	if (ctx.cr0.eq) goto loc_8241818C;
65700: 	// mr r4,r31
65701: 	ctx.r4.u64 = ctx.r31.u64;
65702: 	// bl 0x823e7fc8
65703: 	ctx.lr = 0x82418188;
65704: 	sub_823E7FC8(ctx, base);
65705: 	// b 0x82418190
65706: 	goto loc_82418190;
65707: loc_8241818C:
65708: 	// mr r3,r23
65709: 	ctx.r3.u64 = ctx.r23.u64;
65710: loc_82418190:
65711: 	// stw r3,156(r31)
65712: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
65713: 	// mr r4,r27
65714: 	ctx.r4.u64 = ctx.r27.u64;
65715: 	// stw r28,340(r3)
65716: 	REX_STORE_U32(ctx.r3.u32 + 340, ctx.r28.u32);
65717: 	// lwz r3,156(r31)
65718: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
65719: 	// bl 0x823e8100
65720: 	ctx.lr = 0x824181A4;
65721: 	sub_823E8100(ctx, base);
65722: 	// b 0x824194e4
65723: 	goto loc_824194E4;
65724: loc_824181A8:
65725: 	// li r5,0
65726: 	ctx.r5.s64 = 0;
65727: 	// lwz r3,4(r30)
65728: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65729: 	// li r4,160
65730: 	ctx.r4.s64 = 160;
65731: 	// bl 0x825fc4b0
65732: 	ctx.lr = 0x824181B8;
65733: 	sub_825FC4B0(ctx, base);
65734: 	// cmplwi r3,0
65735: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65736: 	// beq 0x824180e0
65737: 	if (ctx.cr0.eq) goto loc_824180E0;
65738: 	// mr r8,r25
65739: 	ctx.r8.u64 = ctx.r25.u64;
65740: 	// lwz r4,900(r22)
65741: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
65742: 	// mr r7,r24
65743: 	ctx.r7.u64 = ctx.r24.u64;
65744: 	// mr r6,r28
65745: 	ctx.r6.u64 = ctx.r28.u64;
65746: 	// mr r5,r29
65747: 	ctx.r5.u64 = ctx.r29.u64;
65748: 	// bl 0x823ec468
65749: 	ctx.lr = 0x824181D8;
65750: 	sub_823EC468(ctx, base);
65751: 	// b 0x824180d8
65752: 	goto loc_824180D8;
65753: loc_824181DC:
65754: 	// li r5,0
65755: 	ctx.r5.s64 = 0;
65756: 	// lwz r3,4(r30)
65757: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65758: 	// li r4,160
65759: 	ctx.r4.s64 = 160;
65760: 	// bl 0x825fc4b0
65761: 	ctx.lr = 0x824181EC;
65762: 	sub_825FC4B0(ctx, base);
65763: 	// mr. r31,r3
65764: 	ctx.r31.u64 = ctx.r3.u64;
65765: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
65766: 	// beq 0x824180e0
65767: 	if (ctx.cr0.eq) goto loc_824180E0;
65768: 	// mr r7,r25
65769: 	ctx.r7.u64 = ctx.r25.u64;
65770: 	// lwz r27,900(r22)
65771: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
65772: 	// mr r6,r24
65773: 	ctx.r6.u64 = ctx.r24.u64;
65774: 	// mr r5,r28
65775: 	ctx.r5.u64 = ctx.r28.u64;
65776: 	// mr r4,r29
65777: 	ctx.r4.u64 = ctx.r29.u64;
65778: 	// mr r3,r31
65779: 	ctx.r3.u64 = ctx.r31.u64;
65780: 	// bl 0x823d9de8
65781: 	ctx.lr = 0x82418210;
65782: 	sub_823D9DE8(ctx, base);
65783: 	// lis r11,-32225
65784: 	ctx.r11.s64 = -2111897600;
65785: 	// stw r23,156(r31)
65786: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
65787: 	// li r5,0
65788: 	ctx.r5.s64 = 0;
65789: 	// addi r11,r11,-31604
65790: 	ctx.r11.s64 = ctx.r11.s64 + -31604;
65791: 	// li r4,728
65792: 	ctx.r4.s64 = 728;
65793: 	// stw r11,0(r31)
65794: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
65795: 	// lwz r3,4(r30)
65796: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65797: 	// bl 0x825fc4b0
65798: 	ctx.lr = 0x82418230;
65799: 	sub_825FC4B0(ctx, base);
65800: 	// cmplwi r3,0
65801: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65802: 	// beq 0x82418244
65803: 	if (ctx.cr0.eq) goto loc_82418244;
65804: 	// mr r4,r31
65805: 	ctx.r4.u64 = ctx.r31.u64;
65806: 	// bl 0x823ef7f0
65807: 	ctx.lr = 0x82418240;
65808: 	sub_823EF7F0(ctx, base);
65809: 	// b 0x82418248
65810: 	goto loc_82418248;
65811: loc_82418244:
65812: 	// mr r3,r23
65813: 	ctx.r3.u64 = ctx.r23.u64;
65814: loc_82418248:
65815: 	// stw r3,156(r31)
65816: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
65817: 	// mr r4,r27
65818: 	ctx.r4.u64 = ctx.r27.u64;
65819: 	// stw r28,240(r3)
65820: 	REX_STORE_U32(ctx.r3.u32 + 240, ctx.r28.u32);
65821: 	// lwz r3,156(r31)
65822: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
65823: 	// bl 0x823ef8f0
65824: 	ctx.lr = 0x8241825C;
65825: 	sub_823EF8F0(ctx, base);
65826: 	// b 0x824194e4
65827: 	goto loc_824194E4;
65828: loc_82418260:
65829: 	// li r5,0
65830: 	ctx.r5.s64 = 0;
65831: 	// lwz r3,4(r30)
65832: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65833: 	// li r4,160
65834: 	ctx.r4.s64 = 160;
65835: 	// bl 0x825fc4b0
65836: 	ctx.lr = 0x82418270;
65837: 	sub_825FC4B0(ctx, base);
65838: 	// cmplwi r3,0
65839: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65840: 	// beq 0x824180e0
65841: 	if (ctx.cr0.eq) goto loc_824180E0;
65842: 	// mr r8,r25
65843: 	ctx.r8.u64 = ctx.r25.u64;
65844: 	// lwz r4,900(r22)
65845: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
65846: 	// mr r7,r24
65847: 	ctx.r7.u64 = ctx.r24.u64;
65848: 	// mr r6,r28
65849: 	ctx.r6.u64 = ctx.r28.u64;
65850: 	// mr r5,r29
65851: 	ctx.r5.u64 = ctx.r29.u64;
65852: 	// bl 0x823f4c50
65853: 	ctx.lr = 0x82418290;
65854: 	sub_823F4C50(ctx, base);
65855: 	// b 0x824180d8
65856: 	goto loc_824180D8;
65857: loc_82418294:
65858: 	// li r5,0
65859: 	ctx.r5.s64 = 0;
65860: 	// lwz r3,4(r30)
65861: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65862: 	// li r4,160
65863: 	ctx.r4.s64 = 160;
65864: 	// bl 0x825fc4b0
65865: 	ctx.lr = 0x824182A4;
65866: 	sub_825FC4B0(ctx, base);
65867: 	// cmplwi r3,0
65868: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65869: 	// beq 0x824180e0
65870: 	if (ctx.cr0.eq) goto loc_824180E0;
65871: 	// mr r7,r25
65872: 	ctx.r7.u64 = ctx.r25.u64;
65873: 	// mr r6,r24
65874: 	ctx.r6.u64 = ctx.r24.u64;
65875: 	// mr r5,r28
65876: 	ctx.r5.u64 = ctx.r28.u64;
65877: 	// mr r4,r29
65878: 	ctx.r4.u64 = ctx.r29.u64;
65879: 	// bl 0x823e6af8
65880: 	ctx.lr = 0x824182C0;
65881: 	sub_823E6AF8(ctx, base);
65882: 	// b 0x824180d8
65883: 	goto loc_824180D8;
65884: loc_824182C4:
65885: 	// li r5,0
65886: 	ctx.r5.s64 = 0;
65887: 	// lwz r3,4(r30)
65888: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65889: 	// li r4,160
65890: 	ctx.r4.s64 = 160;
65891: 	// bl 0x825fc4b0
65892: 	ctx.lr = 0x824182D4;
65893: 	sub_825FC4B0(ctx, base);
65894: 	// cmplwi r3,0
65895: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65896: 	// beq 0x824180e0
65897: 	if (ctx.cr0.eq) goto loc_824180E0;
65898: 	// mr r8,r25
65899: 	ctx.r8.u64 = ctx.r25.u64;
65900: 	// lwz r4,904(r22)
65901: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r22.u32 + 904);
65902: 	// mr r7,r24
65903: 	ctx.r7.u64 = ctx.r24.u64;
65904: 	// mr r6,r28
65905: 	ctx.r6.u64 = ctx.r28.u64;
65906: 	// mr r5,r29
65907: 	ctx.r5.u64 = ctx.r29.u64;
65908: 	// bl 0x823f93d8
65909: 	ctx.lr = 0x824182F4;
65910: 	sub_823F93D8(ctx, base);
65911: 	// b 0x824180d8
65912: 	goto loc_824180D8;
65913: loc_824182F8:
65914: 	// li r5,0
65915: 	ctx.r5.s64 = 0;
65916: 	// lwz r3,4(r30)
65917: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65918: 	// li r4,160
65919: 	ctx.r4.s64 = 160;
65920: 	// bl 0x825fc4b0
65921: 	ctx.lr = 0x82418308;
65922: 	sub_825FC4B0(ctx, base);
65923: 	// cmplwi r3,0
65924: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65925: 	// beq 0x824180e0
65926: 	if (ctx.cr0.eq) goto loc_824180E0;
65927: 	// mr r8,r25
65928: 	ctx.r8.u64 = ctx.r25.u64;
65929: 	// lwz r4,904(r22)
65930: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r22.u32 + 904);
65931: 	// mr r7,r24
65932: 	ctx.r7.u64 = ctx.r24.u64;
65933: 	// mr r6,r28
65934: 	ctx.r6.u64 = ctx.r28.u64;
65935: 	// mr r5,r29
65936: 	ctx.r5.u64 = ctx.r29.u64;
65937: 	// bl 0x823f7340
65938: 	ctx.lr = 0x82418328;
65939: 	sub_823F7340(ctx, base);
65940: 	// b 0x824180d8
65941: 	goto loc_824180D8;
65942: loc_8241832C:
65943: 	// li r5,0
65944: 	ctx.r5.s64 = 0;
65945: 	// lwz r3,4(r30)
65946: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
65947: 	// li r4,160
65948: 	ctx.r4.s64 = 160;
65949: 	// bl 0x825fc4b0
65950: 	ctx.lr = 0x8241833C;
65951: 	sub_825FC4B0(ctx, base);
65952: 	// cmplwi r3,0
65953: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
65954: 	// beq 0x82418360
65955: 	if (ctx.cr0.eq) goto loc_82418360;
65956: 	// mr r7,r25
65957: 	ctx.r7.u64 = ctx.r25.u64;
65958: 	// mr r6,r24
65959: 	ctx.r6.u64 = ctx.r24.u64;
65960: 	// mr r5,r28
65961: 	ctx.r5.u64 = ctx.r28.u64;
65962: 	// mr r4,r29
65963: 	ctx.r4.u64 = ctx.r29.u64;
65964: 	// bl 0x823fa5a8
65965: 	ctx.lr = 0x82418358;
65966: 	sub_823FA5A8(ctx, base);
65967: 	// mr r31,r3
65968: 	ctx.r31.u64 = ctx.r3.u64;
65969: 	// b 0x82418364
65970: 	goto loc_82418364;
65971: loc_82418360:
65972: 	// mr r31,r23
65973: 	ctx.r31.u64 = ctx.r23.u64;
65974: loc_82418364:
65975: 	// lwz r11,156(r31)
65976: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
65977: 	// cntlzw r10,r26
65978: 	ctx.r10.u64 = ctx.r26.u32 == 0 ? 32 : __builtin_clz(ctx.r26.u32);
65979: 	// li r29,8
65980: 	ctx.r29.s64 = 8;
65981: 	// rlwinm r27,r10,27,31,31
65982: 	ctx.r27.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 27) & 0x1;
65983: 	// addi r30,r11,120
65984: 	ctx.r30.s64 = ctx.r11.s64 + 120;
65985: 	// stw r26,984(r11)
65986: 	REX_STORE_U32(ctx.r11.u32 + 984, ctx.r26.u32);
65987: loc_8241837C:
65988: 	// lwz r3,0(r30)
65989: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
65990: 	// cmpwi cr6,r27,0
65991: 	ctx.cr6.compare<int32_t>(ctx.r27.s32, 0, ctx.xer);
65992: 	// stw r27,52(r3)
65993: 	REX_STORE_U32(ctx.r3.u32 + 52, ctx.r27.u32);
65994: 	// bne cr6,0x82418394
65995: 	if (!ctx.cr6.eq) goto loc_82418394;
65996: 	// stfs f31,44(r3)
65997: 	ctx.fpscr.disableFlushMode();
65998: 	temp.f32 = float(ctx.f31.f64);
65999: 	REX_STORE_U32(ctx.r3.u32 + 44, temp.u32);
66000: 	// b 0x8241839c
66001: 	goto loc_8241839C;
66002: loc_82418394:
66003: 	// lfs f0,-236(r16)
66004: 	ctx.fpscr.disableFlushMode();
66005: 	temp.u32 = REX_LOAD_U32(ctx.r16.u32 + -236);
66006: 	ctx.f0.f64 = double(temp.f32);
66007: 	// stfs f0,44(r3)
66008: 	temp.f32 = float(ctx.f0.f64);
66009: 	REX_STORE_U32(ctx.r3.u32 + 44, temp.u32);
66010: loc_8241839C:
66011: 	// li r4,1
66012: 	ctx.r4.s64 = 1;
66013: 	// bl 0x823d8e40
66014: 	ctx.lr = 0x824183A4;
66015: 	sub_823D8E40(ctx, base);
66016: 	// addic. r29,r29,-1
66017: 	ctx.xer.ca = ctx.r29.u32 > 0;
66018: 	ctx.r29.s64 = ctx.r29.s64 + -1;
66019: 	ctx.cr0.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
66020: 	// addi r30,r30,120
66021: 	ctx.r30.s64 = ctx.r30.s64 + 120;
66022: 	// bne 0x8241837c
66023: 	if (!ctx.cr0.eq) goto loc_8241837C;
66024: 	// li r10,25
66025: 	ctx.r10.s64 = 25;
66026: loc_824183B4:
66027: 	// lwz r11,156(r31)
66028: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
66029: 	// stw r10,988(r11)
66030: 	REX_STORE_U32(ctx.r11.u32 + 988, ctx.r10.u32);
66031: 	// b 0x824194e4
66032: 	goto loc_824194E4;
66033: loc_824183C0:
66034: 	// li r5,0
66035: 	ctx.r5.s64 = 0;
66036: 	// lwz r3,4(r30)
66037: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66038: 	// li r4,160
66039: 	ctx.r4.s64 = 160;
66040: 	// bl 0x825fc4b0
66041: 	ctx.lr = 0x824183D0;
66042: 	sub_825FC4B0(ctx, base);
66043: 	// cmplwi r3,0
66044: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66045: 	// beq 0x824183f4
66046: 	if (ctx.cr0.eq) goto loc_824183F4;
66047: 	// mr r7,r25
66048: 	ctx.r7.u64 = ctx.r25.u64;
66049: 	// mr r6,r24
66050: 	ctx.r6.u64 = ctx.r24.u64;
66051: 	// mr r5,r28
66052: 	ctx.r5.u64 = ctx.r28.u64;
66053: 	// mr r4,r29
66054: 	ctx.r4.u64 = ctx.r29.u64;
66055: 	// bl 0x823fa5a8
66056: 	ctx.lr = 0x824183EC;
66057: 	sub_823FA5A8(ctx, base);
66058: 	// mr r31,r3
66059: 	ctx.r31.u64 = ctx.r3.u64;
66060: 	// b 0x824183f8
66061: 	goto loc_824183F8;
66062: loc_824183F4:
66063: 	// mr r31,r23
66064: 	ctx.r31.u64 = ctx.r23.u64;
66065: loc_824183F8:
66066: 	// lwz r11,156(r31)
66067: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
66068: 	// cntlzw r10,r26
66069: 	ctx.r10.u64 = ctx.r26.u32 == 0 ? 32 : __builtin_clz(ctx.r26.u32);
66070: 	// li r29,8
66071: 	ctx.r29.s64 = 8;
66072: 	// rlwinm r27,r10,27,31,31
66073: 	ctx.r27.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 27) & 0x1;
66074: 	// addi r30,r11,120
66075: 	ctx.r30.s64 = ctx.r11.s64 + 120;
66076: 	// stw r26,984(r11)
66077: 	REX_STORE_U32(ctx.r11.u32 + 984, ctx.r26.u32);
66078: loc_82418410:
66079: 	// lwz r3,0(r30)
66080: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
66081: 	// cmpwi cr6,r27,0
66082: 	ctx.cr6.compare<int32_t>(ctx.r27.s32, 0, ctx.xer);
66083: 	// stw r27,52(r3)
66084: 	REX_STORE_U32(ctx.r3.u32 + 52, ctx.r27.u32);
66085: 	// bne cr6,0x82418428
66086: 	if (!ctx.cr6.eq) goto loc_82418428;
66087: 	// stfs f31,44(r3)
66088: 	ctx.fpscr.disableFlushMode();
66089: 	temp.f32 = float(ctx.f31.f64);
66090: 	REX_STORE_U32(ctx.r3.u32 + 44, temp.u32);
66091: 	// b 0x82418430
66092: 	goto loc_82418430;
66093: loc_82418428:
66094: 	// lfs f0,-236(r16)
66095: 	ctx.fpscr.disableFlushMode();
66096: 	temp.u32 = REX_LOAD_U32(ctx.r16.u32 + -236);
66097: 	ctx.f0.f64 = double(temp.f32);
66098: 	// stfs f0,44(r3)
66099: 	temp.f32 = float(ctx.f0.f64);
66100: 	REX_STORE_U32(ctx.r3.u32 + 44, temp.u32);
66101: loc_82418430:
66102: 	// li r4,1
66103: 	ctx.r4.s64 = 1;
66104: 	// bl 0x823d8e40
66105: 	ctx.lr = 0x82418438;
66106: 	sub_823D8E40(ctx, base);
66107: 	// addic. r29,r29,-1
66108: 	ctx.xer.ca = ctx.r29.u32 > 0;
66109: 	ctx.r29.s64 = ctx.r29.s64 + -1;
66110: 	ctx.cr0.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
66111: 	// addi r30,r30,120
66112: 	ctx.r30.s64 = ctx.r30.s64 + 120;
66113: 	// bne 0x82418410
66114: 	if (!ctx.cr0.eq) goto loc_82418410;
66115: 	// li r10,26
66116: 	ctx.r10.s64 = 26;
66117: 	// b 0x824183b4
66118: 	goto loc_824183B4;
66119: loc_8241844C:
66120: 	// li r5,0
66121: 	ctx.r5.s64 = 0;
66122: 	// lwz r3,4(r30)
66123: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66124: 	// li r4,160
66125: 	ctx.r4.s64 = 160;
66126: 	// bl 0x825fc4b0
66127: 	ctx.lr = 0x8241845C;
66128: 	sub_825FC4B0(ctx, base);
66129: 	// cmplwi r3,0
66130: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66131: 	// beq 0x82418480
66132: 	if (ctx.cr0.eq) goto loc_82418480;
66133: 	// mr r7,r25
66134: 	ctx.r7.u64 = ctx.r25.u64;
66135: 	// mr r6,r24
66136: 	ctx.r6.u64 = ctx.r24.u64;
66137: 	// mr r5,r28
66138: 	ctx.r5.u64 = ctx.r28.u64;
66139: 	// mr r4,r29
66140: 	ctx.r4.u64 = ctx.r29.u64;
66141: 	// bl 0x823fadf0
66142: 	ctx.lr = 0x82418478;
66143: 	sub_823FADF0(ctx, base);
66144: 	// mr r31,r3
66145: 	ctx.r31.u64 = ctx.r3.u64;
66146: 	// b 0x82418484
66147: 	goto loc_82418484;
66148: loc_82418480:
66149: 	// mr r31,r23
66150: 	ctx.r31.u64 = ctx.r23.u64;
66151: loc_82418484:
66152: 	// mr r3,r31
66153: 	ctx.r3.u64 = ctx.r31.u64;
66154: 	// lwz r4,908(r22)
66155: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r22.u32 + 908);
66156: 	// bl 0x823fb078
66157: 	ctx.lr = 0x82418490;
66158: 	sub_823FB078(ctx, base);
66159: 	// b 0x824194e4
66160: 	goto loc_824194E4;
66161: loc_82418494:
66162: 	// li r3,1
66163: 	ctx.r3.s64 = 1;
66164: 	// bl 0x82419f08
66165: 	ctx.lr = 0x8241849C;
66166: 	sub_82419F08(ctx, base);
66167: 	// li r5,0
66168: 	ctx.r5.s64 = 0;
66169: 	// li r4,160
66170: 	ctx.r4.s64 = 160;
66171: 	// lwz r3,4(r30)
66172: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66173: 	// bl 0x825fc4b0
66174: 	ctx.lr = 0x824184AC;
66175: 	sub_825FC4B0(ctx, base);
66176: 	// cmplwi r3,0
66177: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66178: 	// beq 0x824180e0
66179: 	if (ctx.cr0.eq) goto loc_824180E0;
66180: 	// mr r7,r25
66181: 	ctx.r7.u64 = ctx.r25.u64;
66182: 	// mr r6,r24
66183: 	ctx.r6.u64 = ctx.r24.u64;
66184: 	// mr r5,r28
66185: 	ctx.r5.u64 = ctx.r28.u64;
66186: 	// mr r4,r29
66187: 	ctx.r4.u64 = ctx.r29.u64;
66188: 	// bl 0x82409320
66189: 	ctx.lr = 0x824184C8;
66190: 	sub_82409320(ctx, base);
66191: 	// b 0x824180d8
66192: 	goto loc_824180D8;
66193: loc_824184CC:
66194: 	// li r5,0
66195: 	ctx.r5.s64 = 0;
66196: 	// lwz r3,4(r30)
66197: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66198: 	// li r4,160
66199: 	ctx.r4.s64 = 160;
66200: 	// bl 0x825fc4b0
66201: 	ctx.lr = 0x824184DC;
66202: 	sub_825FC4B0(ctx, base);
66203: 	// cmplwi r3,0
66204: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66205: 	// beq 0x824180e0
66206: 	if (ctx.cr0.eq) goto loc_824180E0;
66207: 	// mr r7,r25
66208: 	ctx.r7.u64 = ctx.r25.u64;
66209: 	// mr r6,r24
66210: 	ctx.r6.u64 = ctx.r24.u64;
66211: 	// mr r5,r28
66212: 	ctx.r5.u64 = ctx.r28.u64;
66213: 	// mr r4,r29
66214: 	ctx.r4.u64 = ctx.r29.u64;
66215: 	// bl 0x8240cc50
66216: 	ctx.lr = 0x824184F8;
66217: 	sub_8240CC50(ctx, base);
66218: 	// b 0x824180d8
66219: 	goto loc_824180D8;
66220: loc_824184FC:
66221: 	// li r5,0
66222: 	ctx.r5.s64 = 0;
66223: 	// lwz r3,4(r30)
66224: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66225: 	// li r4,160
66226: 	ctx.r4.s64 = 160;
66227: 	// bl 0x825fc4b0
66228: 	ctx.lr = 0x8241850C;
66229: 	sub_825FC4B0(ctx, base);
66230: 	// cmplwi r3,0
66231: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66232: 	// beq 0x824180e0
66233: 	if (ctx.cr0.eq) goto loc_824180E0;
66234: 	// mr r7,r25
66235: 	ctx.r7.u64 = ctx.r25.u64;
66236: 	// mr r6,r24
66237: 	ctx.r6.u64 = ctx.r24.u64;
66238: 	// mr r5,r28
66239: 	ctx.r5.u64 = ctx.r28.u64;
66240: 	// mr r4,r29
66241: 	ctx.r4.u64 = ctx.r29.u64;
66242: 	// bl 0x82404480
66243: 	ctx.lr = 0x82418528;
66244: 	sub_82404480(ctx, base);
66245: 	// b 0x824180d8
66246: 	goto loc_824180D8;
66247: loc_8241852C:
66248: 	// li r5,0
66249: 	ctx.r5.s64 = 0;
66250: 	// lwz r3,4(r30)
66251: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66252: 	// li r4,160
66253: 	ctx.r4.s64 = 160;
66254: 	// bl 0x825fc4b0
66255: 	ctx.lr = 0x8241853C;
66256: 	sub_825FC4B0(ctx, base);
66257: 	// cmplwi r3,0
66258: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66259: 	// beq 0x824180e0
66260: 	if (ctx.cr0.eq) goto loc_824180E0;
66261: 	// mr r7,r25
66262: 	ctx.r7.u64 = ctx.r25.u64;
66263: 	// mr r6,r24
66264: 	ctx.r6.u64 = ctx.r24.u64;
66265: 	// mr r5,r28
66266: 	ctx.r5.u64 = ctx.r28.u64;
66267: 	// mr r4,r29
66268: 	ctx.r4.u64 = ctx.r29.u64;
66269: 	// bl 0x824031d8
66270: 	ctx.lr = 0x82418558;
66271: 	sub_824031D8(ctx, base);
66272: 	// b 0x824180d8
66273: 	goto loc_824180D8;
66274: loc_8241855C:
66275: 	// li r3,1
66276: 	ctx.r3.s64 = 1;
66277: 	// bl 0x82419f08
66278: 	ctx.lr = 0x82418564;
66279: 	sub_82419F08(ctx, base);
66280: 	// bl 0x82223348
66281: 	ctx.lr = 0x82418568;
66282: 	sub_82223348(ctx, base);
66283: 	// lwz r11,19228(r3)
66284: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
66285: 	// stb r21,228(r11)
66286: 	REX_STORE_U8(ctx.r11.u32 + 228, ctx.r21.u8);
66287: loc_82418570:
66288: 	// bl 0x82223348
66289: 	ctx.lr = 0x82418574;
66290: 	sub_82223348(ctx, base);
66291: 	// lwz r11,19228(r3)
66292: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
66293: 	// stb r21,229(r11)
66294: 	REX_STORE_U8(ctx.r11.u32 + 229, ctx.r21.u8);
66295: loc_8241857C:
66296: 	// li r5,0
66297: 	ctx.r5.s64 = 0;
66298: 	// lwz r3,4(r30)
66299: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66300: 	// li r4,164
66301: 	ctx.r4.s64 = 164;
66302: 	// bl 0x825fc4b0
66303: 	ctx.lr = 0x8241858C;
66304: 	sub_825FC4B0(ctx, base);
66305: 	// mr. r31,r3
66306: 	ctx.r31.u64 = ctx.r3.u64;
66307: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
66308: 	// beq 0x824180e0
66309: 	if (ctx.cr0.eq) goto loc_824180E0;
66310: 	// mr r7,r25
66311: 	ctx.r7.u64 = ctx.r25.u64;
66312: 	// mr r6,r24
66313: 	ctx.r6.u64 = ctx.r24.u64;
66314: 	// mr r5,r28
66315: 	ctx.r5.u64 = ctx.r28.u64;
66316: 	// mr r4,r29
66317: 	ctx.r4.u64 = ctx.r29.u64;
66318: 	// mr r3,r31
66319: 	ctx.r3.u64 = ctx.r31.u64;
66320: 	// bl 0x8240f2a8
66321: 	ctx.lr = 0x824185AC;
66322: 	sub_8240F2A8(ctx, base);
66323: 	// lis r11,-32225
66324: 	ctx.r11.s64 = -2111897600;
66325: 	// stw r23,160(r31)
66326: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r23.u32);
66327: 	// li r5,0
66328: 	ctx.r5.s64 = 0;
66329: 	// addi r11,r11,-31028
66330: 	ctx.r11.s64 = ctx.r11.s64 + -31028;
66331: 	// li r4,28
66332: 	ctx.r4.s64 = 28;
66333: 	// stw r11,0(r31)
66334: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
66335: 	// lwz r3,4(r30)
66336: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66337: 	// bl 0x825fc4b0
66338: 	ctx.lr = 0x824185CC;
66339: 	sub_825FC4B0(ctx, base);
66340: 	// mr. r30,r3
66341: 	ctx.r30.u64 = ctx.r3.u64;
66342: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
66343: 	// beq 0x82418614
66344: 	if (ctx.cr0.eq) goto loc_82418614;
66345: 	// stw r31,24(r30)
66346: 	REX_STORE_U32(ctx.r30.u32 + 24, ctx.r31.u32);
66347: 	// stw r23,0(r30)
66348: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r23.u32);
66349: 	// stw r23,12(r30)
66350: 	REX_STORE_U32(ctx.r30.u32 + 12, ctx.r23.u32);
66351: 	// stb r23,16(r30)
66352: 	REX_STORE_U8(ctx.r30.u32 + 16, ctx.r23.u8);
66353: 	// stb r23,17(r30)
66354: 	REX_STORE_U8(ctx.r30.u32 + 17, ctx.r23.u8);
66355: 	// stw r23,20(r30)
66356: 	REX_STORE_U32(ctx.r30.u32 + 20, ctx.r23.u32);
66357: 	// bl 0x82223348
66358: 	ctx.lr = 0x824185F0;
66359: 	sub_82223348(ctx, base);
66360: 	// lwz r10,19228(r3)
66361: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
66362: 	// li r9,8
66363: 	ctx.r9.s64 = 8;
66364: 	// mr r11,r30
66365: 	ctx.r11.u64 = ctx.r30.u64;
66366: 	// lbz r8,228(r10)
66367: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r10.u32 + 228);
66368: 	// stw r9,0(r10)
66369: 	REX_STORE_U32(ctx.r10.u32 + 0, ctx.r9.u32);
66370: 	// stb r23,232(r10)
66371: 	REX_STORE_U8(ctx.r10.u32 + 232, ctx.r23.u8);
66372: 	// stb r23,231(r10)
66373: 	REX_STORE_U8(ctx.r10.u32 + 231, ctx.r23.u8);
66374: 	// stb r8,18(r30)
66375: 	REX_STORE_U8(ctx.r30.u32 + 18, ctx.r8.u8);
66376: 	// b 0x82418618
66377: 	goto loc_82418618;
66378: loc_82418614:
66379: 	// mr r11,r23
66380: 	ctx.r11.u64 = ctx.r23.u64;
66381: loc_82418618:
66382: 	// stw r11,160(r31)
66383: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r11.u32);
66384: 	// stw r28,4(r11)
66385: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r28.u32);
66386: 	// bl 0x82223348
66387: 	ctx.lr = 0x82418624;
66388: 	sub_82223348(ctx, base);
66389: 	// stb r21,64(r3)
66390: 	REX_STORE_U8(ctx.r3.u32 + 64, ctx.r21.u8);
66391: 	// b 0x824194e4
66392: 	goto loc_824194E4;
66393: loc_8241862C:
66394: 	// li r5,0
66395: 	ctx.r5.s64 = 0;
66396: 	// lwz r3,4(r30)
66397: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66398: 	// li r4,160
66399: 	ctx.r4.s64 = 160;
66400: 	// bl 0x825fc4b0
66401: 	ctx.lr = 0x8241863C;
66402: 	sub_825FC4B0(ctx, base);
66403: 	// mr. r31,r3
66404: 	ctx.r31.u64 = ctx.r3.u64;
66405: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
66406: 	// beq 0x824180e0
66407: 	if (ctx.cr0.eq) goto loc_824180E0;
66408: 	// mr r7,r25
66409: 	ctx.r7.u64 = ctx.r25.u64;
66410: 	// mr r6,r24
66411: 	ctx.r6.u64 = ctx.r24.u64;
66412: 	// mr r5,r28
66413: 	ctx.r5.u64 = ctx.r28.u64;
66414: 	// mr r4,r29
66415: 	ctx.r4.u64 = ctx.r29.u64;
66416: 	// mr r3,r31
66417: 	ctx.r3.u64 = ctx.r31.u64;
66418: 	// bl 0x823d9de8
66419: 	ctx.lr = 0x8241865C;
66420: 	sub_823D9DE8(ctx, base);
66421: 	// lis r11,-32225
66422: 	ctx.r11.s64 = -2111897600;
66423: 	// stw r23,156(r31)
66424: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
66425: 	// li r5,0
66426: 	ctx.r5.s64 = 0;
66427: 	// addi r11,r11,-31112
66428: 	ctx.r11.s64 = ctx.r11.s64 + -31112;
66429: 	// li r4,172
66430: 	ctx.r4.s64 = 172;
66431: 	// stw r11,0(r31)
66432: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
66433: 	// lwz r3,4(r30)
66434: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66435: 	// bl 0x825fc4b0
66436: 	ctx.lr = 0x8241867C;
66437: 	sub_825FC4B0(ctx, base);
66438: 	// cmplwi r3,0
66439: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66440: 	// beq 0x82418690
66441: 	if (ctx.cr0.eq) goto loc_82418690;
66442: 	// mr r4,r31
66443: 	ctx.r4.u64 = ctx.r31.u64;
66444: 	// bl 0x8240d7b8
66445: 	ctx.lr = 0x8241868C;
66446: 	sub_8240D7B8(ctx, base);
66447: 	// b 0x82418694
66448: 	goto loc_82418694;
66449: loc_82418690:
66450: 	// mr r3,r23
66451: 	ctx.r3.u64 = ctx.r23.u64;
66452: loc_82418694:
66453: 	// stw r3,156(r31)
66454: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
66455: 	// stw r28,60(r3)
66456: 	REX_STORE_U32(ctx.r3.u32 + 60, ctx.r28.u32);
66457: 	// lwz r3,156(r31)
66458: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
66459: 	// bl 0x8240d890
66460: 	ctx.lr = 0x824186A4;
66461: 	sub_8240D890(ctx, base);
66462: 	// b 0x824194e4
66463: 	goto loc_824194E4;
66464: loc_824186A8:
66465: 	// li r5,0
66466: 	ctx.r5.s64 = 0;
66467: 	// lwz r3,4(r30)
66468: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66469: 	// li r4,164
66470: 	ctx.r4.s64 = 164;
66471: 	// bl 0x825fc4b0
66472: 	ctx.lr = 0x824186B8;
66473: 	sub_825FC4B0(ctx, base);
66474: 	// mr. r31,r3
66475: 	ctx.r31.u64 = ctx.r3.u64;
66476: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
66477: 	// beq 0x824180e0
66478: 	if (ctx.cr0.eq) goto loc_824180E0;
66479: 	// mr r7,r25
66480: 	ctx.r7.u64 = ctx.r25.u64;
66481: 	// mr r6,r24
66482: 	ctx.r6.u64 = ctx.r24.u64;
66483: 	// mr r5,r28
66484: 	ctx.r5.u64 = ctx.r28.u64;
66485: 	// mr r4,r29
66486: 	ctx.r4.u64 = ctx.r29.u64;
66487: 	// mr r3,r31
66488: 	ctx.r3.u64 = ctx.r31.u64;
66489: 	// bl 0x8240f2a8
66490: 	ctx.lr = 0x824186D8;
66491: 	sub_8240F2A8(ctx, base);
66492: 	// lis r11,-32225
66493: 	ctx.r11.s64 = -2111897600;
66494: 	// stw r23,160(r31)
66495: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r23.u32);
66496: 	// li r5,0
66497: 	ctx.r5.s64 = 0;
66498: 	// addi r11,r11,-31000
66499: 	ctx.r11.s64 = ctx.r11.s64 + -31000;
66500: 	// li r4,24
66501: 	ctx.r4.s64 = 24;
66502: 	// stw r11,0(r31)
66503: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
66504: 	// lwz r3,4(r30)
66505: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66506: 	// bl 0x825fc4b0
66507: 	ctx.lr = 0x824186F8;
66508: 	sub_825FC4B0(ctx, base);
66509: 	// mr. r30,r3
66510: 	ctx.r30.u64 = ctx.r3.u64;
66511: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
66512: 	// beq 0x8241872c
66513: 	if (ctx.cr0.eq) goto loc_8241872C;
66514: 	// stw r31,20(r30)
66515: 	REX_STORE_U32(ctx.r30.u32 + 20, ctx.r31.u32);
66516: 	// stw r23,0(r30)
66517: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r23.u32);
66518: 	// stb r23,12(r30)
66519: 	REX_STORE_U8(ctx.r30.u32 + 12, ctx.r23.u8);
66520: 	// stw r23,16(r30)
66521: 	REX_STORE_U32(ctx.r30.u32 + 16, ctx.r23.u32);
66522: 	// bl 0x82223348
66523: 	ctx.lr = 0x82418714;
66524: 	sub_82223348(ctx, base);
66525: 	// lwz r11,19228(r3)
66526: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
66527: 	// li r10,10
66528: 	ctx.r10.s64 = 10;
66529: 	// stw r10,0(r11)
66530: 	REX_STORE_U32(ctx.r11.u32 + 0, ctx.r10.u32);
66531: 	// stb r23,232(r11)
66532: 	REX_STORE_U8(ctx.r11.u32 + 232, ctx.r23.u8);
66533: 	// stb r23,231(r11)
66534: 	REX_STORE_U8(ctx.r11.u32 + 231, ctx.r23.u8);
66535: 	// b 0x82418730
66536: 	goto loc_82418730;
66537: loc_8241872C:
66538: 	// mr r30,r23
66539: 	ctx.r30.u64 = ctx.r23.u64;
66540: loc_82418730:
66541: 	// stw r30,160(r31)
66542: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r30.u32);
66543: 	// stw r28,4(r30)
66544: 	REX_STORE_U32(ctx.r30.u32 + 4, ctx.r28.u32);
66545: 	// b 0x824194e4
66546: 	goto loc_824194E4;
66547: loc_8241873C:
66548: 	// li r5,0
66549: 	ctx.r5.s64 = 0;
66550: 	// lwz r3,4(r30)
66551: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66552: 	// li r4,176
66553: 	ctx.r4.s64 = 176;
66554: 	// bl 0x825fc4b0
66555: 	ctx.lr = 0x8241874C;
66556: 	sub_825FC4B0(ctx, base);
66557: 	// cmplwi r3,0
66558: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66559: 	// beq 0x824180e0
66560: 	if (ctx.cr0.eq) goto loc_824180E0;
66561: 	// mr r7,r25
66562: 	ctx.r7.u64 = ctx.r25.u64;
66563: 	// mr r6,r24
66564: 	ctx.r6.u64 = ctx.r24.u64;
66565: 	// mr r5,r28
66566: 	ctx.r5.u64 = ctx.r28.u64;
66567: 	// mr r4,r29
66568: 	ctx.r4.u64 = ctx.r29.u64;
66569: 	// bl 0x8240f870
66570: 	ctx.lr = 0x82418768;
66571: 	sub_8240F870(ctx, base);
66572: 	// b 0x824180d8
66573: 	goto loc_824180D8;
66574: loc_8241876C:
66575: 	// bl 0x82223348
66576: 	ctx.lr = 0x82418770;
66577: 	sub_82223348(ctx, base);
66578: 	// lwz r11,19228(r3)
66579: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
66580: 	// li r5,0
66581: 	ctx.r5.s64 = 0;
66582: 	// li r4,160
66583: 	ctx.r4.s64 = 160;
66584: 	// stb r21,230(r11)
66585: 	REX_STORE_U8(ctx.r11.u32 + 230, ctx.r21.u8);
66586: 	// lwz r3,4(r30)
66587: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66588: 	// bl 0x825fc4b0
66589: 	ctx.lr = 0x82418788;
66590: 	sub_825FC4B0(ctx, base);
66591: 	// cmplwi r3,0
66592: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66593: 	// beq 0x824180e0
66594: 	if (ctx.cr0.eq) goto loc_824180E0;
66595: 	// mr r7,r25
66596: 	ctx.r7.u64 = ctx.r25.u64;
66597: 	// mr r6,r24
66598: 	ctx.r6.u64 = ctx.r24.u64;
66599: 	// mr r5,r28
66600: 	ctx.r5.u64 = ctx.r28.u64;
66601: 	// mr r4,r29
66602: 	ctx.r4.u64 = ctx.r29.u64;
66603: 	// bl 0x8240b2a0
66604: 	ctx.lr = 0x824187A4;
66605: 	sub_8240B2A0(ctx, base);
66606: 	// b 0x824180d8
66607: 	goto loc_824180D8;
66608: loc_824187A8:
66609: 	// bl 0x82223348
66610: 	ctx.lr = 0x824187AC;
66611: 	sub_82223348(ctx, base);
66612: 	// lwz r11,19228(r3)
66613: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
66614: 	// li r5,0
66615: 	ctx.r5.s64 = 0;
66616: 	// li r4,160
66617: 	ctx.r4.s64 = 160;
66618: 	// stb r23,230(r11)
66619: 	REX_STORE_U8(ctx.r11.u32 + 230, ctx.r23.u8);
66620: 	// lwz r3,4(r30)
66621: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66622: 	// bl 0x825fc4b0
66623: 	ctx.lr = 0x824187C4;
66624: 	sub_825FC4B0(ctx, base);
66625: 	// cmplwi r3,0
66626: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66627: 	// beq 0x824180e0
66628: 	if (ctx.cr0.eq) goto loc_824180E0;
66629: 	// mr r7,r25
66630: 	ctx.r7.u64 = ctx.r25.u64;
66631: 	// mr r6,r24
66632: 	ctx.r6.u64 = ctx.r24.u64;
66633: 	// mr r5,r28
66634: 	ctx.r5.u64 = ctx.r28.u64;
66635: 	// mr r4,r29
66636: 	ctx.r4.u64 = ctx.r29.u64;
66637: 	// bl 0x82409dd0
66638: 	ctx.lr = 0x824187E0;
66639: 	sub_82409DD0(ctx, base);
66640: 	// b 0x824180d8
66641: 	goto loc_824180D8;
66642: loc_824187E4:
66643: 	// li r3,1
66644: 	ctx.r3.s64 = 1;
66645: 	// bl 0x82419f08
66646: 	ctx.lr = 0x824187EC;
66647: 	sub_82419F08(ctx, base);
66648: 	// bl 0x82223348
66649: 	ctx.lr = 0x824187F0;
66650: 	sub_82223348(ctx, base);
66651: 	// lwz r11,19228(r3)
66652: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
66653: 	// li r5,0
66654: 	ctx.r5.s64 = 0;
66655: 	// li r4,160
66656: 	ctx.r4.s64 = 160;
66657: 	// stb r21,230(r11)
66658: 	REX_STORE_U8(ctx.r11.u32 + 230, ctx.r21.u8);
66659: 	// lwz r3,4(r30)
66660: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66661: 	// bl 0x825fc4b0
66662: 	ctx.lr = 0x82418808;
66663: 	sub_825FC4B0(ctx, base);
66664: 	// mr. r31,r3
66665: 	ctx.r31.u64 = ctx.r3.u64;
66666: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
66667: 	// beq 0x82418874
66668: 	if (ctx.cr0.eq) goto loc_82418874;
66669: 	// mr r7,r25
66670: 	ctx.r7.u64 = ctx.r25.u64;
66671: 	// mr r6,r24
66672: 	ctx.r6.u64 = ctx.r24.u64;
66673: 	// mr r5,r28
66674: 	ctx.r5.u64 = ctx.r28.u64;
66675: 	// mr r4,r29
66676: 	ctx.r4.u64 = ctx.r29.u64;
66677: 	// mr r3,r31
66678: 	ctx.r3.u64 = ctx.r31.u64;
66679: 	// bl 0x823d9de8
66680: 	ctx.lr = 0x82418828;
66681: 	sub_823D9DE8(ctx, base);
66682: 	// lis r11,-32225
66683: 	ctx.r11.s64 = -2111897600;
66684: 	// stw r23,156(r31)
66685: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
66686: 	// li r5,0
66687: 	ctx.r5.s64 = 0;
66688: 	// addi r11,r11,-31252
66689: 	ctx.r11.s64 = ctx.r11.s64 + -31252;
66690: 	// li r4,144
66691: 	ctx.r4.s64 = 144;
66692: 	// stw r11,0(r31)
66693: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
66694: 	// lwz r3,4(r30)
66695: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66696: 	// bl 0x825fc4b0
66697: 	ctx.lr = 0x82418848;
66698: 	sub_825FC4B0(ctx, base);
66699: 	// cmplwi r3,0
66700: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66701: 	// beq 0x8241885c
66702: 	if (ctx.cr0.eq) goto loc_8241885C;
66703: 	// mr r4,r31
66704: 	ctx.r4.u64 = ctx.r31.u64;
66705: 	// bl 0x82407260
66706: 	ctx.lr = 0x82418858;
66707: 	sub_82407260(ctx, base);
66708: 	// b 0x82418860
66709: 	goto loc_82418860;
66710: loc_8241885C:
66711: 	// mr r3,r23
66712: 	ctx.r3.u64 = ctx.r23.u64;
66713: loc_82418860:
66714: 	// stw r3,156(r31)
66715: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
66716: 	// stw r28,84(r3)
66717: 	REX_STORE_U32(ctx.r3.u32 + 84, ctx.r28.u32);
66718: 	// lwz r3,156(r31)
66719: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
66720: 	// bl 0x824073a0
66721: 	ctx.lr = 0x82418870;
66722: 	sub_824073A0(ctx, base);
66723: 	// b 0x82418878
66724: 	goto loc_82418878;
66725: loc_82418874:
66726: 	// mr r31,r23
66727: 	ctx.r31.u64 = ctx.r23.u64;
66728: loc_82418878:
66729: 	// lwz r11,900(r22)
66730: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
66731: 	// stw r15,8(r11)
66732: 	REX_STORE_U32(ctx.r11.u32 + 8, ctx.r15.u32);
66733: 	// lwz r11,900(r22)
66734: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
66735: 	// stw r21,12(r11)
66736: 	REX_STORE_U32(ctx.r11.u32 + 12, ctx.r21.u32);
66737: 	// b 0x824194e4
66738: 	goto loc_824194E4;
66739: loc_8241888C:
66740: 	// li r3,1
66741: 	ctx.r3.s64 = 1;
66742: 	// bl 0x82419f08
66743: 	ctx.lr = 0x82418894;
66744: 	sub_82419F08(ctx, base);
66745: 	// bl 0x82223348
66746: 	ctx.lr = 0x82418898;
66747: 	sub_82223348(ctx, base);
66748: 	// lwz r11,19228(r3)
66749: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 19228);
66750: 	// li r5,0
66751: 	ctx.r5.s64 = 0;
66752: 	// li r4,160
66753: 	ctx.r4.s64 = 160;
66754: 	// stb r23,230(r11)
66755: 	REX_STORE_U8(ctx.r11.u32 + 230, ctx.r23.u8);
66756: 	// lwz r3,4(r30)
66757: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66758: 	// bl 0x825fc4b0
66759: 	ctx.lr = 0x824188B0;
66760: 	sub_825FC4B0(ctx, base);
66761: 	// mr. r31,r3
66762: 	ctx.r31.u64 = ctx.r3.u64;
66763: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
66764: 	// beq 0x82418874
66765: 	if (ctx.cr0.eq) goto loc_82418874;
66766: 	// mr r7,r25
66767: 	ctx.r7.u64 = ctx.r25.u64;
66768: 	// mr r6,r24
66769: 	ctx.r6.u64 = ctx.r24.u64;
66770: 	// mr r5,r28
66771: 	ctx.r5.u64 = ctx.r28.u64;
66772: 	// mr r4,r29
66773: 	ctx.r4.u64 = ctx.r29.u64;
66774: 	// mr r3,r31
66775: 	ctx.r3.u64 = ctx.r31.u64;
66776: 	// bl 0x823d9de8
66777: 	ctx.lr = 0x824188D0;
66778: 	sub_823D9DE8(ctx, base);
66779: 	// lis r11,-32225
66780: 	ctx.r11.s64 = -2111897600;
66781: 	// stw r23,156(r31)
66782: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
66783: 	// li r5,0
66784: 	ctx.r5.s64 = 0;
66785: 	// addi r11,r11,-31280
66786: 	ctx.r11.s64 = ctx.r11.s64 + -31280;
66787: 	// li r4,144
66788: 	ctx.r4.s64 = 144;
66789: 	// stw r11,0(r31)
66790: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
66791: 	// lwz r3,4(r30)
66792: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66793: 	// bl 0x825fc4b0
66794: 	ctx.lr = 0x824188F0;
66795: 	sub_825FC4B0(ctx, base);
66796: 	// cmplwi r3,0
66797: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66798: 	// beq 0x82418904
66799: 	if (ctx.cr0.eq) goto loc_82418904;
66800: 	// mr r4,r31
66801: 	ctx.r4.u64 = ctx.r31.u64;
66802: 	// bl 0x824057e0
66803: 	ctx.lr = 0x82418900;
66804: 	sub_824057E0(ctx, base);
66805: 	// b 0x82418908
66806: 	goto loc_82418908;
66807: loc_82418904:
66808: 	// mr r3,r23
66809: 	ctx.r3.u64 = ctx.r23.u64;
66810: loc_82418908:
66811: 	// stw r3,156(r31)
66812: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
66813: 	// stw r28,84(r3)
66814: 	REX_STORE_U32(ctx.r3.u32 + 84, ctx.r28.u32);
66815: 	// lwz r3,156(r31)
66816: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
66817: 	// bl 0x82405928
66818: 	ctx.lr = 0x82418918;
66819: 	sub_82405928(ctx, base);
66820: 	// b 0x82418878
66821: 	goto loc_82418878;
66822: loc_8241891C:
66823: 	// li r5,0
66824: 	ctx.r5.s64 = 0;
66825: 	// lwz r3,4(r30)
66826: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66827: 	// li r4,164
66828: 	ctx.r4.s64 = 164;
66829: 	// bl 0x825fc4b0
66830: 	ctx.lr = 0x8241892C;
66831: 	sub_825FC4B0(ctx, base);
66832: 	// mr. r31,r3
66833: 	ctx.r31.u64 = ctx.r3.u64;
66834: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
66835: 	// beq 0x824189a0
66836: 	if (ctx.cr0.eq) goto loc_824189A0;
66837: 	// mr r7,r25
66838: 	ctx.r7.u64 = ctx.r25.u64;
66839: 	// mr r6,r24
66840: 	ctx.r6.u64 = ctx.r24.u64;
66841: 	// mr r5,r28
66842: 	ctx.r5.u64 = ctx.r28.u64;
66843: 	// mr r4,r29
66844: 	ctx.r4.u64 = ctx.r29.u64;
66845: 	// mr r3,r31
66846: 	ctx.r3.u64 = ctx.r31.u64;
66847: 	// bl 0x8240f2a8
66848: 	ctx.lr = 0x8241894C;
66849: 	sub_8240F2A8(ctx, base);
66850: 	// lis r11,-32225
66851: 	ctx.r11.s64 = -2111897600;
66852: 	// stw r23,160(r31)
66853: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r23.u32);
66854: 	// li r5,0
66855: 	ctx.r5.s64 = 0;
66856: 	// addi r11,r11,-30972
66857: 	ctx.r11.s64 = ctx.r11.s64 + -30972;
66858: 	// li r4,16
66859: 	ctx.r4.s64 = 16;
66860: 	// stw r11,0(r31)
66861: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
66862: 	// lwz r3,4(r30)
66863: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66864: 	// bl 0x825fc4b0
66865: 	ctx.lr = 0x8241896C;
66866: 	sub_825FC4B0(ctx, base);
66867: 	// cmplwi r3,0
66868: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66869: 	// beq 0x82418988
66870: 	if (ctx.cr0.eq) goto loc_82418988;
66871: 	// stw r31,0(r3)
66872: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r31.u32);
66873: 	// mr r11,r3
66874: 	ctx.r11.u64 = ctx.r3.u64;
66875: 	// stw r23,8(r3)
66876: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r23.u32);
66877: 	// stw r23,12(r3)
66878: 	REX_STORE_U32(ctx.r3.u32 + 12, ctx.r23.u32);
66879: 	// b 0x8241898c
66880: 	goto loc_8241898C;
66881: loc_82418988:
66882: 	// mr r11,r23
66883: 	ctx.r11.u64 = ctx.r23.u64;
66884: loc_8241898C:
66885: 	// stw r11,160(r31)
66886: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r11.u32);
66887: 	// stw r29,4(r11)
66888: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r29.u32);
66889: 	// bl 0x82223348
66890: 	ctx.lr = 0x82418998;
66891: 	sub_82223348(ctx, base);
66892: 	// stb r21,64(r3)
66893: 	REX_STORE_U8(ctx.r3.u32 + 64, ctx.r21.u8);
66894: 	// b 0x824189a4
66895: 	goto loc_824189A4;
66896: loc_824189A0:
66897: 	// mr r31,r23
66898: 	ctx.r31.u64 = ctx.r23.u64;
66899: loc_824189A4:
66900: 	// lwz r30,156(r31)
66901: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
66902: 	// li r27,8
66903: 	ctx.r27.s64 = 8;
66904: 	// addi r29,r30,116
66905: 	ctx.r29.s64 = ctx.r30.s64 + 116;
66906: 	// stw r21,980(r30)
66907: 	REX_STORE_U32(ctx.r30.u32 + 980, ctx.r21.u32);
66908: loc_824189B4:
66909: 	// lwz r11,980(r30)
66910: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 980);
66911: 	// lwz r3,0(r29)
66912: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
66913: 	// cmpwi cr6,r11,0
66914: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
66915: 	// stw r11,52(r3)
66916: 	REX_STORE_U32(ctx.r3.u32 + 52, ctx.r11.u32);
66917: 	// bne cr6,0x824189d0
66918: 	if (!ctx.cr6.eq) goto loc_824189D0;
66919: 	// stfs f31,44(r3)
66920: 	ctx.fpscr.disableFlushMode();
66921: 	temp.f32 = float(ctx.f31.f64);
66922: 	REX_STORE_U32(ctx.r3.u32 + 44, temp.u32);
66923: 	// b 0x824189d8
66924: 	goto loc_824189D8;
66925: loc_824189D0:
66926: 	// lfs f0,-236(r16)
66927: 	ctx.fpscr.disableFlushMode();
66928: 	temp.u32 = REX_LOAD_U32(ctx.r16.u32 + -236);
66929: 	ctx.f0.f64 = double(temp.f32);
66930: 	// stfs f0,44(r3)
66931: 	temp.f32 = float(ctx.f0.f64);
66932: 	REX_STORE_U32(ctx.r3.u32 + 44, temp.u32);
66933: loc_824189D8:
66934: 	// li r4,1
66935: 	ctx.r4.s64 = 1;
66936: 	// bl 0x823d8e40
66937: 	ctx.lr = 0x824189E0;
66938: 	sub_823D8E40(ctx, base);
66939: 	// addic. r27,r27,-1
66940: 	ctx.xer.ca = ctx.r27.u32 > 0;
66941: 	ctx.r27.s64 = ctx.r27.s64 + -1;
66942: 	ctx.cr0.compare<int32_t>(ctx.r27.s32, 0, ctx.xer);
66943: 	// addi r29,r29,120
66944: 	ctx.r29.s64 = ctx.r29.s64 + 120;
66945: 	// bne 0x824189b4
66946: 	if (!ctx.cr0.eq) goto loc_824189B4;
66947: 	// b 0x824194e4
66948: 	goto loc_824194E4;
66949: loc_824189F0:
66950: 	// li r5,0
66951: 	ctx.r5.s64 = 0;
66952: 	// lwz r3,4(r30)
66953: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66954: 	// li r4,160
66955: 	ctx.r4.s64 = 160;
66956: 	// bl 0x825fc4b0
66957: 	ctx.lr = 0x82418A00;
66958: 	sub_825FC4B0(ctx, base);
66959: 	// mr. r31,r3
66960: 	ctx.r31.u64 = ctx.r3.u64;
66961: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
66962: 	// beq 0x824180e0
66963: 	if (ctx.cr0.eq) goto loc_824180E0;
66964: 	// mr r7,r25
66965: 	ctx.r7.u64 = ctx.r25.u64;
66966: 	// lwz r27,900(r22)
66967: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
66968: 	// mr r6,r24
66969: 	ctx.r6.u64 = ctx.r24.u64;
66970: 	// mr r5,r28
66971: 	ctx.r5.u64 = ctx.r28.u64;
66972: 	// mr r4,r29
66973: 	ctx.r4.u64 = ctx.r29.u64;
66974: 	// mr r3,r31
66975: 	ctx.r3.u64 = ctx.r31.u64;
66976: 	// bl 0x823d9de8
66977: 	ctx.lr = 0x82418A24;
66978: 	sub_823D9DE8(ctx, base);
66979: 	// lis r11,-32225
66980: 	ctx.r11.s64 = -2111897600;
66981: 	// stw r23,156(r31)
66982: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
66983: 	// li r5,0
66984: 	ctx.r5.s64 = 0;
66985: 	// addi r11,r11,-30896
66986: 	ctx.r11.s64 = ctx.r11.s64 + -30896;
66987: 	// li r4,360
66988: 	ctx.r4.s64 = 360;
66989: 	// stw r11,0(r31)
66990: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
66991: 	// lwz r3,4(r30)
66992: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
66993: 	// bl 0x825fc4b0
66994: 	ctx.lr = 0x82418A44;
66995: 	sub_825FC4B0(ctx, base);
66996: 	// cmplwi r3,0
66997: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
66998: 	// beq 0x82418a58
66999: 	if (ctx.cr0.eq) goto loc_82418A58;
67000: 	// mr r4,r31
67001: 	ctx.r4.u64 = ctx.r31.u64;
67002: 	// bl 0x824115a8
67003: 	ctx.lr = 0x82418A54;
67004: 	sub_824115A8(ctx, base);
67005: 	// b 0x82418a5c
67006: 	goto loc_82418A5C;
67007: loc_82418A58:
67008: 	// mr r3,r23
67009: 	ctx.r3.u64 = ctx.r23.u64;
67010: loc_82418A5C:
67011: 	// stw r3,156(r31)
67012: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
67013: 	// mr r4,r27
67014: 	ctx.r4.u64 = ctx.r27.u64;
67015: 	// stw r28,296(r3)
67016: 	REX_STORE_U32(ctx.r3.u32 + 296, ctx.r28.u32);
67017: 	// lwz r3,156(r31)
67018: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
67019: 	// bl 0x82411668
67020: 	ctx.lr = 0x82418A70;
67021: 	sub_82411668(ctx, base);
67022: 	// b 0x824194e4
67023: 	goto loc_824194E4;
67024: loc_82418A74:
67025: 	// li r5,0
67026: 	ctx.r5.s64 = 0;
67027: 	// lwz r3,4(r30)
67028: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67029: 	// li r4,160
67030: 	ctx.r4.s64 = 160;
67031: 	// bl 0x825fc4b0
67032: 	ctx.lr = 0x82418A84;
67033: 	sub_825FC4B0(ctx, base);
67034: 	// cmplwi r3,0
67035: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67036: 	// beq 0x824180e0
67037: 	if (ctx.cr0.eq) goto loc_824180E0;
67038: 	// mr r8,r25
67039: 	ctx.r8.u64 = ctx.r25.u64;
67040: 	// lwz r4,900(r22)
67041: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
67042: 	// mr r7,r24
67043: 	ctx.r7.u64 = ctx.r24.u64;
67044: 	// mr r6,r28
67045: 	ctx.r6.u64 = ctx.r28.u64;
67046: 	// mr r5,r29
67047: 	ctx.r5.u64 = ctx.r29.u64;
67048: 	// bl 0x824137a0
67049: 	ctx.lr = 0x82418AA4;
67050: 	sub_824137A0(ctx, base);
67051: 	// b 0x824180d8
67052: 	goto loc_824180D8;
67053: loc_82418AA8:
67054: 	// li r5,0
67055: 	ctx.r5.s64 = 0;
67056: 	// lwz r3,4(r30)
67057: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67058: 	// li r4,160
67059: 	ctx.r4.s64 = 160;
67060: 	// bl 0x825fc4b0
67061: 	ctx.lr = 0x82418AB8;
67062: 	sub_825FC4B0(ctx, base);
67063: 	// mr. r31,r3
67064: 	ctx.r31.u64 = ctx.r3.u64;
67065: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
67066: 	// beq 0x824180e0
67067: 	if (ctx.cr0.eq) goto loc_824180E0;
67068: 	// mr r7,r25
67069: 	ctx.r7.u64 = ctx.r25.u64;
67070: 	// mr r6,r24
67071: 	ctx.r6.u64 = ctx.r24.u64;
67072: 	// mr r5,r28
67073: 	ctx.r5.u64 = ctx.r28.u64;
67074: 	// mr r4,r29
67075: 	ctx.r4.u64 = ctx.r29.u64;
67076: 	// mr r3,r31
67077: 	ctx.r3.u64 = ctx.r31.u64;
67078: 	// bl 0x823d9de8
67079: 	ctx.lr = 0x82418AD8;
67080: 	sub_823D9DE8(ctx, base);
67081: 	// lis r11,-32225
67082: 	ctx.r11.s64 = -2111897600;
67083: 	// stw r23,156(r31)
67084: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
67085: 	// li r5,0
67086: 	ctx.r5.s64 = 0;
67087: 	// addi r11,r11,-30824
67088: 	ctx.r11.s64 = ctx.r11.s64 + -30824;
67089: 	// li r4,924
67090: 	ctx.r4.s64 = 924;
67091: 	// stw r11,0(r31)
67092: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
67093: 	// lwz r3,4(r30)
67094: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67095: 	// bl 0x825fc4b0
67096: 	ctx.lr = 0x82418AF8;
67097: 	sub_825FC4B0(ctx, base);
67098: 	// cmplwi r3,0
67099: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67100: 	// beq 0x82418b0c
67101: 	if (ctx.cr0.eq) goto loc_82418B0C;
67102: 	// mr r4,r31
67103: 	ctx.r4.u64 = ctx.r31.u64;
67104: 	// bl 0x824142b0
67105: 	ctx.lr = 0x82418B08;
67106: 	sub_824142B0(ctx, base);
67107: 	// b 0x82418b10
67108: 	goto loc_82418B10;
67109: loc_82418B0C:
67110: 	// mr r3,r23
67111: 	ctx.r3.u64 = ctx.r23.u64;
67112: loc_82418B10:
67113: 	// stw r3,156(r31)
67114: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
67115: 	// stw r28,84(r3)
67116: 	REX_STORE_U32(ctx.r3.u32 + 84, ctx.r28.u32);
67117: 	// lwz r3,156(r31)
67118: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
67119: 	// bl 0x82414380
67120: 	ctx.lr = 0x82418B20;
67121: 	sub_82414380(ctx, base);
67122: 	// b 0x824194e4
67123: 	goto loc_824194E4;
67124: loc_82418B24:
67125: 	// li r5,0
67126: 	ctx.r5.s64 = 0;
67127: 	// lwz r3,4(r30)
67128: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67129: 	// li r4,160
67130: 	ctx.r4.s64 = 160;
67131: 	// bl 0x825fc4b0
67132: 	ctx.lr = 0x82418B34;
67133: 	sub_825FC4B0(ctx, base);
67134: 	// cmplwi r3,0
67135: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67136: 	// beq 0x824180e0
67137: 	if (ctx.cr0.eq) goto loc_824180E0;
67138: 	// mr r7,r25
67139: 	ctx.r7.u64 = ctx.r25.u64;
67140: 	// mr r6,r24
67141: 	ctx.r6.u64 = ctx.r24.u64;
67142: 	// mr r5,r28
67143: 	ctx.r5.u64 = ctx.r28.u64;
67144: 	// mr r4,r29
67145: 	ctx.r4.u64 = ctx.r29.u64;
67146: 	// bl 0x824163f8
67147: 	ctx.lr = 0x82418B50;
67148: 	sub_824163F8(ctx, base);
67149: 	// b 0x824180d8
67150: 	goto loc_824180D8;
67151: loc_82418B54:
67152: 	// li r10,5763
67153: 	ctx.r10.s64 = 5763;
67154: 	// stw r19,80(r1)
67155: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r19.u32);
67156: 	// lis r11,-32110
67157: 	ctx.r11.s64 = -2104360960;
67158: 	// stw r10,84(r1)
67159: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r10.u32);
67160: 	// li r9,1000
67161: 	ctx.r9.s64 = 1000;
67162: 	// li r5,0
67163: 	ctx.r5.s64 = 0;
67164: 	// li r4,164
67165: 	ctx.r4.s64 = 164;
67166: 	// lwz r11,-9900(r11)
67167: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9900);
67168: 	// lwz r11,0(r11)
67169: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
67170: 	// stw r20,1312(r11)
67171: 	REX_STORE_U32(ctx.r11.u32 + 1312, ctx.r20.u32);
67172: 	// stw r9,1336(r11)
67173: 	REX_STORE_U32(ctx.r11.u32 + 1336, ctx.r9.u32);
67174: 	// ld r10,80(r1)
67175: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
67176: 	// std r10,1316(r11)
67177: 	REX_STORE_U64(ctx.r11.u32 + 1316, ctx.r10.u64);
67178: 	// lwz r3,4(r30)
67179: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67180: 	// bl 0x825fc4b0
67181: 	ctx.lr = 0x82418B90;
67182: 	sub_825FC4B0(ctx, base);
67183: 	// cmplwi r3,0
67184: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67185: 	// beq 0x824180e0
67186: 	if (ctx.cr0.eq) goto loc_824180E0;
67187: 	// mr r7,r25
67188: 	ctx.r7.u64 = ctx.r25.u64;
67189: 	// mr r6,r24
67190: 	ctx.r6.u64 = ctx.r24.u64;
67191: 	// mr r5,r28
67192: 	ctx.r5.u64 = ctx.r28.u64;
67193: 	// mr r4,r29
67194: 	ctx.r4.u64 = ctx.r29.u64;
67195: 	// bl 0x82422a10
67196: 	ctx.lr = 0x82418BAC;
67197: 	sub_82422A10(ctx, base);
67198: 	// b 0x824180d8
67199: 	goto loc_824180D8;
67200: loc_82418BB0:
67201: 	// li r5,0
67202: 	ctx.r5.s64 = 0;
67203: 	// lwz r3,4(r30)
67204: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67205: 	// li r4,160
67206: 	ctx.r4.s64 = 160;
67207: 	// bl 0x825fc4b0
67208: 	ctx.lr = 0x82418BC0;
67209: 	sub_825FC4B0(ctx, base);
67210: 	// cmplwi r3,0
67211: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67212: 	// beq 0x824180e0
67213: 	if (ctx.cr0.eq) goto loc_824180E0;
67214: 	// mr r7,r25
67215: 	ctx.r7.u64 = ctx.r25.u64;
67216: 	// mr r6,r24
67217: 	ctx.r6.u64 = ctx.r24.u64;
67218: 	// mr r5,r28
67219: 	ctx.r5.u64 = ctx.r28.u64;
67220: 	// mr r4,r29
67221: 	ctx.r4.u64 = ctx.r29.u64;
67222: 	// bl 0x82421e78
67223: 	ctx.lr = 0x82418BDC;
67224: 	sub_82421E78(ctx, base);
67225: 	// b 0x824180d8
67226: 	goto loc_824180D8;
67227: loc_82418BE0:
67228: 	// li r5,0
67229: 	ctx.r5.s64 = 0;
67230: 	// lwz r3,4(r30)
67231: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67232: 	// li r4,164
67233: 	ctx.r4.s64 = 164;
67234: 	// bl 0x825fc4b0
67235: 	ctx.lr = 0x82418BF0;
67236: 	sub_825FC4B0(ctx, base);
67237: 	// cmplwi r3,0
67238: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67239: 	// beq 0x824180e0
67240: 	if (ctx.cr0.eq) goto loc_824180E0;
67241: 	// mr r7,r25
67242: 	ctx.r7.u64 = ctx.r25.u64;
67243: 	// mr r6,r24
67244: 	ctx.r6.u64 = ctx.r24.u64;
67245: 	// mr r5,r28
67246: 	ctx.r5.u64 = ctx.r28.u64;
67247: 	// mr r4,r29
67248: 	ctx.r4.u64 = ctx.r29.u64;
67249: 	// bl 0x8241f778
67250: 	ctx.lr = 0x82418C0C;
67251: 	sub_8241F778(ctx, base);
67252: 	// b 0x824180d8
67253: 	goto loc_824180D8;
67254: loc_82418C10:
67255: 	// li r5,0
67256: 	ctx.r5.s64 = 0;
67257: 	// lwz r3,4(r30)
67258: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67259: 	// li r4,160
67260: 	ctx.r4.s64 = 160;
67261: 	// bl 0x825fc4b0
67262: 	ctx.lr = 0x82418C20;
67263: 	sub_825FC4B0(ctx, base);
67264: 	// mr. r31,r3
67265: 	ctx.r31.u64 = ctx.r3.u64;
67266: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
67267: 	// beq 0x824180e0
67268: 	if (ctx.cr0.eq) goto loc_824180E0;
67269: 	// mr r7,r25
67270: 	ctx.r7.u64 = ctx.r25.u64;
67271: 	// mr r6,r24
67272: 	ctx.r6.u64 = ctx.r24.u64;
67273: 	// mr r5,r28
67274: 	ctx.r5.u64 = ctx.r28.u64;
67275: 	// mr r4,r29
67276: 	ctx.r4.u64 = ctx.r29.u64;
67277: 	// mr r3,r31
67278: 	ctx.r3.u64 = ctx.r31.u64;
67279: 	// bl 0x823d9de8
67280: 	ctx.lr = 0x82418C40;
67281: 	sub_823D9DE8(ctx, base);
67282: 	// lis r11,-32225
67283: 	ctx.r11.s64 = -2111897600;
67284: 	// stw r23,156(r31)
67285: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
67286: 	// li r5,0
67287: 	ctx.r5.s64 = 0;
67288: 	// addi r11,r11,-29044
67289: 	ctx.r11.s64 = ctx.r11.s64 + -29044;
67290: 	// li r4,380
67291: 	ctx.r4.s64 = 380;
67292: 	// stw r11,0(r31)
67293: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
67294: 	// lwz r3,4(r30)
67295: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67296: 	// bl 0x825fc4b0
67297: 	ctx.lr = 0x82418C60;
67298: 	sub_825FC4B0(ctx, base);
67299: 	// cmplwi r3,0
67300: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67301: 	// beq 0x82418c74
67302: 	if (ctx.cr0.eq) goto loc_82418C74;
67303: 	// mr r4,r31
67304: 	ctx.r4.u64 = ctx.r31.u64;
67305: 	// bl 0x8241e538
67306: 	ctx.lr = 0x82418C70;
67307: 	sub_8241E538(ctx, base);
67308: 	// b 0x82418c78
67309: 	goto loc_82418C78;
67310: loc_82418C74:
67311: 	// mr r3,r23
67312: 	ctx.r3.u64 = ctx.r23.u64;
67313: loc_82418C78:
67314: 	// stw r3,156(r31)
67315: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
67316: 	// stw r28,104(r3)
67317: 	REX_STORE_U32(ctx.r3.u32 + 104, ctx.r28.u32);
67318: 	// lwz r30,156(r31)
67319: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
67320: 	// lwz r3,104(r30)
67321: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 104);
67322: 	// bl 0x82470c18
67323: 	ctx.lr = 0x82418C8C;
67324: 	sub_82470C18(ctx, base);
67325: 	// bl 0x82619bf0
67326: 	ctx.lr = 0x82418C90;
67327: 	sub_82619BF0(ctx, base);
67328: 	// stw r3,108(r30)
67329: 	REX_STORE_U32(ctx.r30.u32 + 108, ctx.r3.u32);
67330: 	// mr r3,r30
67331: 	ctx.r3.u64 = ctx.r30.u64;
67332: 	// bl 0x8241ef18
67333: 	ctx.lr = 0x82418C9C;
67334: 	sub_8241EF18(ctx, base);
67335: 	// li r3,1
67336: 	ctx.r3.s64 = 1;
67337: 	// bl 0x82401300
67338: 	ctx.lr = 0x82418CA4;
67339: 	sub_82401300(ctx, base);
67340: 	// b 0x824194e4
67341: 	goto loc_824194E4;
67342: loc_82418CA8:
67343: 	// li r3,0
67344: 	ctx.r3.s64 = 0;
67345: 	// bl 0x82419f08
67346: 	ctx.lr = 0x82418CB0;
67347: 	sub_82419F08(ctx, base);
67348: 	// li r5,0
67349: 	ctx.r5.s64 = 0;
67350: 	// li r4,160
67351: 	ctx.r4.s64 = 160;
67352: 	// lwz r3,4(r30)
67353: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67354: 	// bl 0x825fc4b0
67355: 	ctx.lr = 0x82418CC0;
67356: 	sub_825FC4B0(ctx, base);
67357: 	// cmplwi r3,0
67358: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67359: 	// beq 0x824180e0
67360: 	if (ctx.cr0.eq) goto loc_824180E0;
67361: 	// mr r7,r25
67362: 	ctx.r7.u64 = ctx.r25.u64;
67363: 	// mr r6,r24
67364: 	ctx.r6.u64 = ctx.r24.u64;
67365: 	// mr r5,r28
67366: 	ctx.r5.u64 = ctx.r28.u64;
67367: 	// mr r4,r29
67368: 	ctx.r4.u64 = ctx.r29.u64;
67369: 	// bl 0x8243d938
67370: 	ctx.lr = 0x82418CDC;
67371: 	sub_8243D938(ctx, base);
67372: 	// b 0x824180d8
67373: 	goto loc_824180D8;
67374: loc_82418CE0:
67375: 	// li r3,0
67376: 	ctx.r3.s64 = 0;
67377: 	// bl 0x82419f08
67378: 	ctx.lr = 0x82418CE8;
67379: 	sub_82419F08(ctx, base);
67380: 	// li r5,0
67381: 	ctx.r5.s64 = 0;
67382: 	// li r4,160
67383: 	ctx.r4.s64 = 160;
67384: 	// lwz r3,4(r30)
67385: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67386: 	// bl 0x825fc4b0
67387: 	ctx.lr = 0x82418CF8;
67388: 	sub_825FC4B0(ctx, base);
67389: 	// cmplwi r3,0
67390: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67391: 	// beq 0x82418874
67392: 	if (ctx.cr0.eq) goto loc_82418874;
67393: 	// mr r7,r25
67394: 	ctx.r7.u64 = ctx.r25.u64;
67395: 	// mr r6,r24
67396: 	ctx.r6.u64 = ctx.r24.u64;
67397: 	// mr r5,r28
67398: 	ctx.r5.u64 = ctx.r28.u64;
67399: 	// mr r4,r29
67400: 	ctx.r4.u64 = ctx.r29.u64;
67401: 	// bl 0x8243cad0
67402: 	ctx.lr = 0x82418D14;
67403: 	sub_8243CAD0(ctx, base);
67404: 	// mr r31,r3
67405: 	ctx.r31.u64 = ctx.r3.u64;
67406: 	// b 0x82418878
67407: 	goto loc_82418878;
67408: loc_82418D1C:
67409: 	// li r5,0
67410: 	ctx.r5.s64 = 0;
67411: 	// lwz r3,4(r30)
67412: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67413: 	// li r4,160
67414: 	ctx.r4.s64 = 160;
67415: 	// bl 0x825fc4b0
67416: 	ctx.lr = 0x82418D2C;
67417: 	sub_825FC4B0(ctx, base);
67418: 	// cmplwi r3,0
67419: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67420: 	// beq 0x824180e0
67421: 	if (ctx.cr0.eq) goto loc_824180E0;
67422: 	// li r4,42
67423: 	ctx.r4.s64 = 42;
67424: loc_82418D38:
67425: 	// mr r5,r29
67426: 	ctx.r5.u64 = ctx.r29.u64;
67427: 	// mr r6,r28
67428: 	ctx.r6.u64 = ctx.r28.u64;
67429: 	// mr r7,r24
67430: 	ctx.r7.u64 = ctx.r24.u64;
67431: 	// mr r8,r25
67432: 	ctx.r8.u64 = ctx.r25.u64;
67433: 	// bl 0x823db4c0
67434: 	ctx.lr = 0x82418D4C;
67435: 	sub_823DB4C0(ctx, base);
67436: 	// b 0x824180d8
67437: 	goto loc_824180D8;
67438: loc_82418D50:
67439: 	// li r5,0
67440: 	ctx.r5.s64 = 0;
67441: 	// lwz r3,4(r30)
67442: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67443: 	// li r4,160
67444: 	ctx.r4.s64 = 160;
67445: 	// bl 0x825fc4b0
67446: 	ctx.lr = 0x82418D60;
67447: 	sub_825FC4B0(ctx, base);
67448: 	// cmplwi r3,0
67449: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67450: 	// beq 0x824180e0
67451: 	if (ctx.cr0.eq) goto loc_824180E0;
67452: 	// mr r7,r25
67453: 	ctx.r7.u64 = ctx.r25.u64;
67454: 	// mr r6,r24
67455: 	ctx.r6.u64 = ctx.r24.u64;
67456: 	// mr r5,r28
67457: 	ctx.r5.u64 = ctx.r28.u64;
67458: 	// mr r4,r29
67459: 	ctx.r4.u64 = ctx.r29.u64;
67460: 	// bl 0x8241dd60
67461: 	ctx.lr = 0x82418D7C;
67462: 	sub_8241DD60(ctx, base);
67463: 	// b 0x824180d8
67464: 	goto loc_824180D8;
67465: loc_82418D80:
67466: 	// li r5,0
67467: 	ctx.r5.s64 = 0;
67468: 	// lwz r3,4(r30)
67469: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67470: 	// li r4,160
67471: 	ctx.r4.s64 = 160;
67472: 	// bl 0x825fc4b0
67473: 	ctx.lr = 0x82418D90;
67474: 	sub_825FC4B0(ctx, base);
67475: 	// cmplwi r3,0
67476: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67477: 	// beq 0x824180e0
67478: 	if (ctx.cr0.eq) goto loc_824180E0;
67479: 	// li r4,44
67480: 	ctx.r4.s64 = 44;
67481: 	// b 0x82418d38
67482: 	goto loc_82418D38;
67483: loc_82418DA0:
67484: 	// li r5,0
67485: 	ctx.r5.s64 = 0;
67486: 	// lwz r3,4(r30)
67487: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67488: 	// li r4,160
67489: 	ctx.r4.s64 = 160;
67490: 	// bl 0x825fc4b0
67491: 	ctx.lr = 0x82418DB0;
67492: 	sub_825FC4B0(ctx, base);
67493: 	// mr. r31,r3
67494: 	ctx.r31.u64 = ctx.r3.u64;
67495: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
67496: 	// beq 0x824180e0
67497: 	if (ctx.cr0.eq) goto loc_824180E0;
67498: 	// mr r7,r25
67499: 	ctx.r7.u64 = ctx.r25.u64;
67500: 	// mr r6,r24
67501: 	ctx.r6.u64 = ctx.r24.u64;
67502: 	// mr r5,r28
67503: 	ctx.r5.u64 = ctx.r28.u64;
67504: 	// mr r4,r29
67505: 	ctx.r4.u64 = ctx.r29.u64;
67506: 	// mr r3,r31
67507: 	ctx.r3.u64 = ctx.r31.u64;
67508: 	// bl 0x823d9de8
67509: 	ctx.lr = 0x82418DD0;
67510: 	sub_823D9DE8(ctx, base);
67511: 	// lis r11,-32225
67512: 	ctx.r11.s64 = -2111897600;
67513: 	// stw r23,156(r31)
67514: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
67515: 	// li r5,0
67516: 	ctx.r5.s64 = 0;
67517: 	// addi r11,r11,-29104
67518: 	ctx.r11.s64 = ctx.r11.s64 + -29104;
67519: 	// li r4,36
67520: 	ctx.r4.s64 = 36;
67521: 	// stw r11,0(r31)
67522: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
67523: 	// lwz r3,4(r30)
67524: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67525: 	// bl 0x825fc4b0
67526: 	ctx.lr = 0x82418DF0;
67527: 	sub_825FC4B0(ctx, base);
67528: 	// mr. r30,r3
67529: 	ctx.r30.u64 = ctx.r3.u64;
67530: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
67531: 	// beq 0x82418e34
67532: 	if (ctx.cr0.eq) goto loc_82418E34;
67533: 	// stw r31,28(r30)
67534: 	REX_STORE_U32(ctx.r30.u32 + 28, ctx.r31.u32);
67535: 	// stw r23,16(r30)
67536: 	REX_STORE_U32(ctx.r30.u32 + 16, ctx.r23.u32);
67537: 	// stw r23,20(r30)
67538: 	REX_STORE_U32(ctx.r30.u32 + 20, ctx.r23.u32);
67539: 	// stb r23,24(r30)
67540: 	REX_STORE_U8(ctx.r30.u32 + 24, ctx.r23.u8);
67541: 	// stb r23,25(r30)
67542: 	REX_STORE_U8(ctx.r30.u32 + 25, ctx.r23.u8);
67543: 	// stw r23,32(r30)
67544: 	REX_STORE_U32(ctx.r30.u32 + 32, ctx.r23.u32);
67545: 	// stw r23,0(r30)
67546: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r23.u32);
67547: 	// stw r23,4(r30)
67548: 	REX_STORE_U32(ctx.r30.u32 + 4, ctx.r23.u32);
67549: 	// stw r23,8(r30)
67550: 	REX_STORE_U32(ctx.r30.u32 + 8, ctx.r23.u32);
67551: 	// stw r23,12(r30)
67552: 	REX_STORE_U32(ctx.r30.u32 + 12, ctx.r23.u32);
67553: 	// bl 0x82223348
67554: 	ctx.lr = 0x82418E24;
67555: 	sub_82223348(ctx, base);
67556: 	// stb r23,159(r3)
67557: 	REX_STORE_U8(ctx.r3.u32 + 159, ctx.r23.u8);
67558: 	// bl 0x82223348
67559: 	ctx.lr = 0x82418E2C;
67560: 	sub_82223348(ctx, base);
67561: 	// stb r23,156(r3)
67562: 	REX_STORE_U8(ctx.r3.u32 + 156, ctx.r23.u8);
67563: 	// b 0x82418e38
67564: 	goto loc_82418E38;
67565: loc_82418E34:
67566: 	// mr r30,r23
67567: 	ctx.r30.u64 = ctx.r23.u64;
67568: loc_82418E38:
67569: 	// stw r30,156(r31)
67570: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r30.u32);
67571: 	// stw r28,16(r30)
67572: 	REX_STORE_U32(ctx.r30.u32 + 16, ctx.r28.u32);
67573: 	// lwz r3,156(r31)
67574: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
67575: 	// bl 0x8241dac0
67576: 	ctx.lr = 0x82418E48;
67577: 	sub_8241DAC0(ctx, base);
67578: 	// b 0x824194e4
67579: 	goto loc_824194E4;
67580: loc_82418E4C:
67581: 	// bl 0x82223348
67582: 	ctx.lr = 0x82418E50;
67583: 	sub_82223348(ctx, base);
67584: 	// li r11,39
67585: 	ctx.r11.s64 = 39;
67586: 	// li r5,0
67587: 	ctx.r5.s64 = 0;
67588: 	// stb r11,1(r3)
67589: 	REX_STORE_U8(ctx.r3.u32 + 1, ctx.r11.u8);
67590: 	// li r4,160
67591: 	ctx.r4.s64 = 160;
67592: 	// lwz r3,4(r30)
67593: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67594: 	// bl 0x825fc4b0
67595: 	ctx.lr = 0x82418E68;
67596: 	sub_825FC4B0(ctx, base);
67597: 	// mr. r31,r3
67598: 	ctx.r31.u64 = ctx.r3.u64;
67599: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
67600: 	// beq 0x824180e0
67601: 	if (ctx.cr0.eq) goto loc_824180E0;
67602: 	// mr r7,r25
67603: 	ctx.r7.u64 = ctx.r25.u64;
67604: 	// mr r6,r24
67605: 	ctx.r6.u64 = ctx.r24.u64;
67606: 	// mr r5,r28
67607: 	ctx.r5.u64 = ctx.r28.u64;
67608: 	// mr r4,r29
67609: 	ctx.r4.u64 = ctx.r29.u64;
67610: 	// mr r3,r31
67611: 	ctx.r3.u64 = ctx.r31.u64;
67612: 	// bl 0x823d9de8
67613: 	ctx.lr = 0x82418E88;
67614: 	sub_823D9DE8(ctx, base);
67615: 	// lis r11,-32225
67616: 	ctx.r11.s64 = -2111897600;
67617: 	// stw r23,156(r31)
67618: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
67619: 	// li r5,0
67620: 	ctx.r5.s64 = 0;
67621: 	// addi r11,r11,-28672
67622: 	ctx.r11.s64 = ctx.r11.s64 + -28672;
67623: 	// li r4,76
67624: 	ctx.r4.s64 = 76;
67625: 	// stw r11,0(r31)
67626: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
67627: 	// lwz r3,4(r30)
67628: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67629: 	// bl 0x825fc4b0
67630: 	ctx.lr = 0x82418EA8;
67631: 	sub_825FC4B0(ctx, base);
67632: 	// cmplwi r3,0
67633: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67634: 	// beq 0x82418ebc
67635: 	if (ctx.cr0.eq) goto loc_82418EBC;
67636: 	// mr r4,r31
67637: 	ctx.r4.u64 = ctx.r31.u64;
67638: 	// bl 0x8242cdb0
67639: 	ctx.lr = 0x82418EB8;
67640: 	sub_8242CDB0(ctx, base);
67641: 	// b 0x82418ec0
67642: 	goto loc_82418EC0;
67643: loc_82418EBC:
67644: 	// mr r3,r23
67645: 	ctx.r3.u64 = ctx.r23.u64;
67646: loc_82418EC0:
67647: 	// stw r3,156(r31)
67648: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
67649: 	// stw r28,44(r3)
67650: 	REX_STORE_U32(ctx.r3.u32 + 44, ctx.r28.u32);
67651: 	// lwz r3,156(r31)
67652: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
67653: 	// bl 0x8242ce88
67654: 	ctx.lr = 0x82418ED0;
67655: 	sub_8242CE88(ctx, base);
67656: 	// b 0x824194e4
67657: 	goto loc_824194E4;
67658: loc_82418ED4:
67659: 	// li r5,0
67660: 	ctx.r5.s64 = 0;
67661: 	// lwz r3,4(r30)
67662: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67663: 	// li r4,160
67664: 	ctx.r4.s64 = 160;
67665: 	// bl 0x825fc4b0
67666: 	ctx.lr = 0x82418EE4;
67667: 	sub_825FC4B0(ctx, base);
67668: 	// mr. r31,r3
67669: 	ctx.r31.u64 = ctx.r3.u64;
67670: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
67671: 	// beq 0x824180e0
67672: 	if (ctx.cr0.eq) goto loc_824180E0;
67673: 	// mr r7,r25
67674: 	ctx.r7.u64 = ctx.r25.u64;
67675: 	// mr r6,r24
67676: 	ctx.r6.u64 = ctx.r24.u64;
67677: 	// mr r5,r28
67678: 	ctx.r5.u64 = ctx.r28.u64;
67679: 	// mr r4,r29
67680: 	ctx.r4.u64 = ctx.r29.u64;
67681: 	// mr r3,r31
67682: 	ctx.r3.u64 = ctx.r31.u64;
67683: 	// bl 0x823d9de8
67684: 	ctx.lr = 0x82418F04;
67685: 	sub_823D9DE8(ctx, base);
67686: 	// lis r11,-32225
67687: 	ctx.r11.s64 = -2111897600;
67688: 	// stw r23,156(r31)
67689: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
67690: 	// li r5,0
67691: 	ctx.r5.s64 = 0;
67692: 	// addi r11,r11,-28644
67693: 	ctx.r11.s64 = ctx.r11.s64 + -28644;
67694: 	// li r4,152
67695: 	ctx.r4.s64 = 152;
67696: 	// stw r11,0(r31)
67697: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
67698: 	// lwz r3,4(r30)
67699: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67700: 	// bl 0x825fc4b0
67701: 	ctx.lr = 0x82418F24;
67702: 	sub_825FC4B0(ctx, base);
67703: 	// cmplwi r3,0
67704: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67705: 	// beq 0x82418f38
67706: 	if (ctx.cr0.eq) goto loc_82418F38;
67707: 	// mr r4,r31
67708: 	ctx.r4.u64 = ctx.r31.u64;
67709: 	// bl 0x8242da68
67710: 	ctx.lr = 0x82418F34;
67711: 	sub_8242DA68(ctx, base);
67712: 	// b 0x82418f3c
67713: 	goto loc_82418F3C;
67714: loc_82418F38:
67715: 	// mr r3,r23
67716: 	ctx.r3.u64 = ctx.r23.u64;
67717: loc_82418F3C:
67718: 	// stw r3,156(r31)
67719: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
67720: 	// stw r28,108(r3)
67721: 	REX_STORE_U32(ctx.r3.u32 + 108, ctx.r28.u32);
67722: 	// lwz r3,156(r31)
67723: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
67724: 	// bl 0x8242dbb8
67725: 	ctx.lr = 0x82418F4C;
67726: 	sub_8242DBB8(ctx, base);
67727: 	// b 0x824194e4
67728: 	goto loc_824194E4;
67729: loc_82418F50:
67730: 	// li r5,0
67731: 	ctx.r5.s64 = 0;
67732: 	// lwz r3,4(r30)
67733: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67734: 	// li r4,160
67735: 	ctx.r4.s64 = 160;
67736: 	// bl 0x825fc4b0
67737: 	ctx.lr = 0x82418F60;
67738: 	sub_825FC4B0(ctx, base);
67739: 	// cmplwi r3,0
67740: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67741: 	// beq 0x824180e0
67742: 	if (ctx.cr0.eq) goto loc_824180E0;
67743: 	// mr r7,r25
67744: 	ctx.r7.u64 = ctx.r25.u64;
67745: 	// mr r6,r24
67746: 	ctx.r6.u64 = ctx.r24.u64;
67747: 	// mr r5,r28
67748: 	ctx.r5.u64 = ctx.r28.u64;
67749: 	// mr r4,r29
67750: 	ctx.r4.u64 = ctx.r29.u64;
67751: 	// bl 0x8242efc0
67752: 	ctx.lr = 0x82418F7C;
67753: 	sub_8242EFC0(ctx, base);
67754: 	// b 0x824180d8
67755: 	goto loc_824180D8;
67756: loc_82418F80:
67757: 	// li r5,0
67758: 	ctx.r5.s64 = 0;
67759: 	// lwz r3,4(r30)
67760: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67761: 	// li r4,160
67762: 	ctx.r4.s64 = 160;
67763: 	// bl 0x825fc4b0
67764: 	ctx.lr = 0x82418F90;
67765: 	sub_825FC4B0(ctx, base);
67766: 	// cmplwi r3,0
67767: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67768: 	// beq 0x824180e0
67769: 	if (ctx.cr0.eq) goto loc_824180E0;
67770: 	// mr r7,r25
67771: 	ctx.r7.u64 = ctx.r25.u64;
67772: 	// mr r6,r24
67773: 	ctx.r6.u64 = ctx.r24.u64;
67774: 	// mr r5,r28
67775: 	ctx.r5.u64 = ctx.r28.u64;
67776: 	// mr r4,r29
67777: 	ctx.r4.u64 = ctx.r29.u64;
67778: 	// bl 0x824297d0
67779: 	ctx.lr = 0x82418FAC;
67780: 	sub_824297D0(ctx, base);
67781: 	// b 0x824180d8
67782: 	goto loc_824180D8;
67783: loc_82418FB0:
67784: 	// lis r11,-32110
67785: 	ctx.r11.s64 = -2104360960;
67786: 	// lwz r11,-9784(r11)
67787: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9784);
67788: 	// cmplwi cr6,r11,0
67789: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67790: 	// beq cr6,0x82418fcc
67791: 	if (ctx.cr6.eq) goto loc_82418FCC;
67792: 	// lwz r11,8(r11)
67793: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
67794: 	// rlwinm r11,r11,26,31,31
67795: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 26) & 0x1;
67796: 	// b 0x82418fd0
67797: 	goto loc_82418FD0;
67798: loc_82418FCC:
67799: 	// mr r11,r23
67800: 	ctx.r11.u64 = ctx.r23.u64;
67801: loc_82418FD0:
67802: 	// clrlwi. r11,r11,24
67803: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
67804: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
67805: 	// bne 0x82418fe0
67806: 	if (!ctx.cr0.eq) goto loc_82418FE0;
67807: 	// li r3,2
67808: 	ctx.r3.s64 = 2;
67809: 	// bl 0x82419f08
67810: 	ctx.lr = 0x82418FE0;
67811: 	sub_82419F08(ctx, base);
67812: loc_82418FE0:
67813: 	// li r5,0
67814: 	ctx.r5.s64 = 0;
67815: 	// lwz r3,4(r30)
67816: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67817: 	// li r4,160
67818: 	ctx.r4.s64 = 160;
67819: 	// bl 0x825fc4b0
67820: 	ctx.lr = 0x82418FF0;
67821: 	sub_825FC4B0(ctx, base);
67822: 	// cmplwi r3,0
67823: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67824: 	// beq 0x824194c0
67825: 	if (ctx.cr0.eq) goto loc_824194C0;
67826: 	// mr r7,r25
67827: 	ctx.r7.u64 = ctx.r25.u64;
67828: 	// mr r6,r24
67829: 	ctx.r6.u64 = ctx.r24.u64;
67830: 	// mr r5,r28
67831: 	ctx.r5.u64 = ctx.r28.u64;
67832: 	// mr r4,r29
67833: 	ctx.r4.u64 = ctx.r29.u64;
67834: 	// bl 0x82426c78
67835: 	ctx.lr = 0x8241900C;
67836: 	sub_82426C78(ctx, base);
67837: 	// b 0x824194b8
67838: 	goto loc_824194B8;
67839: loc_82419010:
67840: 	// li r5,0
67841: 	ctx.r5.s64 = 0;
67842: 	// lwz r3,4(r30)
67843: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67844: 	// li r4,160
67845: 	ctx.r4.s64 = 160;
67846: 	// bl 0x825fc4b0
67847: 	ctx.lr = 0x82419020;
67848: 	sub_825FC4B0(ctx, base);
67849: 	// cmplwi r3,0
67850: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67851: 	// beq 0x824180e0
67852: 	if (ctx.cr0.eq) goto loc_824180E0;
67853: 	// mr r7,r25
67854: 	ctx.r7.u64 = ctx.r25.u64;
67855: 	// mr r6,r24
67856: 	ctx.r6.u64 = ctx.r24.u64;
67857: 	// mr r5,r28
67858: 	ctx.r5.u64 = ctx.r28.u64;
67859: 	// mr r4,r29
67860: 	ctx.r4.u64 = ctx.r29.u64;
67861: 	// bl 0x82423868
67862: 	ctx.lr = 0x8241903C;
67863: 	sub_82423868(ctx, base);
67864: 	// b 0x824180d8
67865: 	goto loc_824180D8;
67866: loc_82419040:
67867: 	// li r5,0
67868: 	ctx.r5.s64 = 0;
67869: 	// lwz r3,4(r30)
67870: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67871: 	// li r4,160
67872: 	ctx.r4.s64 = 160;
67873: 	// bl 0x825fc4b0
67874: 	ctx.lr = 0x82419050;
67875: 	sub_825FC4B0(ctx, base);
67876: 	// cmplwi r3,0
67877: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67878: 	// beq 0x824180e0
67879: 	if (ctx.cr0.eq) goto loc_824180E0;
67880: 	// mr r7,r25
67881: 	ctx.r7.u64 = ctx.r25.u64;
67882: 	// mr r6,r24
67883: 	ctx.r6.u64 = ctx.r24.u64;
67884: 	// mr r5,r28
67885: 	ctx.r5.u64 = ctx.r28.u64;
67886: 	// mr r4,r29
67887: 	ctx.r4.u64 = ctx.r29.u64;
67888: 	// bl 0x82422d00
67889: 	ctx.lr = 0x8241906C;
67890: 	sub_82422D00(ctx, base);
67891: 	// b 0x824180d8
67892: 	goto loc_824180D8;
67893: loc_82419070:
67894: 	// li r5,0
67895: 	ctx.r5.s64 = 0;
67896: 	// lwz r3,4(r30)
67897: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67898: 	// li r4,160
67899: 	ctx.r4.s64 = 160;
67900: 	// bl 0x825fc4b0
67901: 	ctx.lr = 0x82419080;
67902: 	sub_825FC4B0(ctx, base);
67903: 	// mr. r31,r3
67904: 	ctx.r31.u64 = ctx.r3.u64;
67905: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
67906: 	// beq 0x824180e0
67907: 	if (ctx.cr0.eq) goto loc_824180E0;
67908: 	// mr r7,r25
67909: 	ctx.r7.u64 = ctx.r25.u64;
67910: 	// mr r6,r24
67911: 	ctx.r6.u64 = ctx.r24.u64;
67912: 	// mr r5,r28
67913: 	ctx.r5.u64 = ctx.r28.u64;
67914: 	// mr r4,r29
67915: 	ctx.r4.u64 = ctx.r29.u64;
67916: 	// mr r3,r31
67917: 	ctx.r3.u64 = ctx.r31.u64;
67918: 	// bl 0x823d9de8
67919: 	ctx.lr = 0x824190A0;
67920: 	sub_823D9DE8(ctx, base);
67921: 	// lis r11,-32225
67922: 	ctx.r11.s64 = -2111897600;
67923: 	// stw r23,156(r31)
67924: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
67925: 	// li r3,3
67926: 	ctx.r3.s64 = 3;
67927: 	// addi r11,r11,-28824
67928: 	ctx.r11.s64 = ctx.r11.s64 + -28824;
67929: 	// stw r11,0(r31)
67930: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
67931: 	// bl 0x82419f88
67932: 	ctx.lr = 0x824190B8;
67933: 	sub_82419F88(ctx, base);
67934: 	// li r5,0
67935: 	ctx.r5.s64 = 0;
67936: 	// li r4,84
67937: 	ctx.r4.s64 = 84;
67938: 	// lwz r3,4(r30)
67939: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
67940: 	// bl 0x825fc4b0
67941: 	ctx.lr = 0x824190C8;
67942: 	sub_825FC4B0(ctx, base);
67943: 	// cmplwi r3,0
67944: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
67945: 	// beq 0x824190fc
67946: 	if (ctx.cr0.eq) goto loc_824190FC;
67947: 	// li r11,17
67948: 	ctx.r11.s64 = 17;
67949: 	// stw r31,80(r3)
67950: 	REX_STORE_U32(ctx.r3.u32 + 80, ctx.r31.u32);
67951: 	// stw r23,68(r3)
67952: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r23.u32);
67953: 	// addi r10,r3,-4
67954: 	ctx.r10.s64 = ctx.r3.s64 + -4;
67955: 	// stb r23,76(r3)
67956: 	REX_STORE_U8(ctx.r3.u32 + 76, ctx.r23.u8);
67957: 	// mr r9,r23
67958: 	ctx.r9.u64 = ctx.r23.u64;
67959: 	// stb r23,77(r3)
67960: 	REX_STORE_U8(ctx.r3.u32 + 77, ctx.r23.u8);
67961: 	// mtctr r11
67962: 	ctx.ctr.u64 = ctx.r11.u64;
67963: loc_824190F0:
67964: 	// stwu r9,4(r10)
67965: 	ea = 4 + ctx.r10.u32;
67966: 	REX_STORE_U32(ea, ctx.r9.u32);
67967: 	ctx.r10.u32 = ea;
67968: 	// bdnz 0x824190f0
67969: 	--ctx.ctr.u64;
67970: 	if (ctx.ctr.u32 != 0) goto loc_824190F0;
67971: 	// b 0x82419100
67972: 	goto loc_82419100;
67973: loc_824190FC:
67974: 	// mr r3,r23
67975: 	ctx.r3.u64 = ctx.r23.u64;
67976: loc_82419100:
67977: 	// stw r3,156(r31)
67978: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
67979: 	// stw r28,68(r3)
67980: 	REX_STORE_U32(ctx.r3.u32 + 68, ctx.r28.u32);
67981: 	// lwz r30,156(r31)
67982: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
67983: 	// lwz r3,68(r30)
67984: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 68);
67985: 	// bl 0x82470c18
67986: 	ctx.lr = 0x82419114;
67987: 	sub_82470C18(ctx, base);
67988: 	// bl 0x82619bf0
67989: 	ctx.lr = 0x82419118;
67990: 	sub_82619BF0(ctx, base);
67991: 	// stw r3,72(r30)
67992: 	REX_STORE_U32(ctx.r30.u32 + 72, ctx.r3.u32);
67993: 	// mr r3,r30
67994: 	ctx.r3.u64 = ctx.r30.u64;
67995: 	// bl 0x824269c0
67996: 	ctx.lr = 0x82419124;
67997: 	sub_824269C0(ctx, base);
67998: 	// b 0x824194e4
67999: 	goto loc_824194E4;
68000: loc_82419128:
68001: 	// li r5,0
68002: 	ctx.r5.s64 = 0;
68003: 	// lwz r3,4(r30)
68004: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68005: 	// li r4,160
68006: 	ctx.r4.s64 = 160;
68007: 	// bl 0x825fc4b0
68008: 	ctx.lr = 0x82419138;
68009: 	sub_825FC4B0(ctx, base);
68010: 	// cmplwi r3,0
68011: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68012: 	// beq 0x824180e0
68013: 	if (ctx.cr0.eq) goto loc_824180E0;
68014: 	// mr r7,r25
68015: 	ctx.r7.u64 = ctx.r25.u64;
68016: 	// mr r6,r24
68017: 	ctx.r6.u64 = ctx.r24.u64;
68018: 	// mr r5,r28
68019: 	ctx.r5.u64 = ctx.r28.u64;
68020: 	// mr r4,r29
68021: 	ctx.r4.u64 = ctx.r29.u64;
68022: 	// bl 0x82428b20
68023: 	ctx.lr = 0x82419154;
68024: 	sub_82428B20(ctx, base);
68025: 	// b 0x824180d8
68026: 	goto loc_824180D8;
68027: loc_82419158:
68028: 	// li r5,0
68029: 	ctx.r5.s64 = 0;
68030: 	// lwz r3,4(r30)
68031: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68032: 	// li r4,160
68033: 	ctx.r4.s64 = 160;
68034: 	// bl 0x825fc4b0
68035: 	ctx.lr = 0x82419168;
68036: 	sub_825FC4B0(ctx, base);
68037: 	// mr. r31,r3
68038: 	ctx.r31.u64 = ctx.r3.u64;
68039: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
68040: 	// beq 0x824180e0
68041: 	if (ctx.cr0.eq) goto loc_824180E0;
68042: 	// mr r7,r25
68043: 	ctx.r7.u64 = ctx.r25.u64;
68044: 	// lwz r27,900(r22)
68045: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
68046: 	// mr r6,r24
68047: 	ctx.r6.u64 = ctx.r24.u64;
68048: 	// mr r5,r28
68049: 	ctx.r5.u64 = ctx.r28.u64;
68050: 	// mr r4,r29
68051: 	ctx.r4.u64 = ctx.r29.u64;
68052: 	// mr r3,r31
68053: 	ctx.r3.u64 = ctx.r31.u64;
68054: 	// bl 0x823d9de8
68055: 	ctx.lr = 0x8241918C;
68056: 	sub_823D9DE8(ctx, base);
68057: 	// lis r11,-32225
68058: 	ctx.r11.s64 = -2111897600;
68059: 	// stw r23,156(r31)
68060: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
68061: 	// li r5,0
68062: 	ctx.r5.s64 = 0;
68063: 	// addi r11,r11,-28396
68064: 	ctx.r11.s64 = ctx.r11.s64 + -28396;
68065: 	// li r4,200
68066: 	ctx.r4.s64 = 200;
68067: 	// stw r11,0(r31)
68068: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
68069: 	// lwz r3,4(r30)
68070: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68071: 	// bl 0x825fc4b0
68072: 	ctx.lr = 0x824191AC;
68073: 	sub_825FC4B0(ctx, base);
68074: 	// cmplwi r3,0
68075: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68076: 	// beq 0x824191c0
68077: 	if (ctx.cr0.eq) goto loc_824191C0;
68078: 	// mr r4,r31
68079: 	ctx.r4.u64 = ctx.r31.u64;
68080: 	// bl 0x82436990
68081: 	ctx.lr = 0x824191BC;
68082: 	sub_82436990(ctx, base);
68083: 	// b 0x824191c4
68084: 	goto loc_824191C4;
68085: loc_824191C0:
68086: 	// mr r3,r23
68087: 	ctx.r3.u64 = ctx.r23.u64;
68088: loc_824191C4:
68089: 	// stw r3,156(r31)
68090: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
68091: 	// mr r4,r27
68092: 	ctx.r4.u64 = ctx.r27.u64;
68093: 	// stw r28,164(r3)
68094: 	REX_STORE_U32(ctx.r3.u32 + 164, ctx.r28.u32);
68095: 	// lwz r3,156(r31)
68096: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
68097: 	// bl 0x82436a88
68098: 	ctx.lr = 0x824191D8;
68099: 	sub_82436A88(ctx, base);
68100: 	// b 0x824194e4
68101: 	goto loc_824194E4;
68102: loc_824191DC:
68103: 	// li r5,0
68104: 	ctx.r5.s64 = 0;
68105: 	// lwz r3,4(r30)
68106: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68107: 	// li r4,160
68108: 	ctx.r4.s64 = 160;
68109: 	// bl 0x825fc4b0
68110: 	ctx.lr = 0x824191EC;
68111: 	sub_825FC4B0(ctx, base);
68112: 	// mr. r31,r3
68113: 	ctx.r31.u64 = ctx.r3.u64;
68114: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
68115: 	// beq 0x824180e0
68116: 	if (ctx.cr0.eq) goto loc_824180E0;
68117: 	// mr r7,r25
68118: 	ctx.r7.u64 = ctx.r25.u64;
68119: 	// lwz r27,900(r22)
68120: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
68121: 	// mr r6,r24
68122: 	ctx.r6.u64 = ctx.r24.u64;
68123: 	// mr r5,r28
68124: 	ctx.r5.u64 = ctx.r28.u64;
68125: 	// mr r4,r29
68126: 	ctx.r4.u64 = ctx.r29.u64;
68127: 	// mr r3,r31
68128: 	ctx.r3.u64 = ctx.r31.u64;
68129: 	// bl 0x823d9de8
68130: 	ctx.lr = 0x82419210;
68131: 	sub_823D9DE8(ctx, base);
68132: 	// lis r11,-32225
68133: 	ctx.r11.s64 = -2111897600;
68134: 	// stw r23,156(r31)
68135: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
68136: 	// li r5,0
68137: 	ctx.r5.s64 = 0;
68138: 	// addi r11,r11,-28424
68139: 	ctx.r11.s64 = ctx.r11.s64 + -28424;
68140: 	// li r4,552
68141: 	ctx.r4.s64 = 552;
68142: 	// stw r11,0(r31)
68143: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
68144: 	// lwz r3,4(r30)
68145: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68146: 	// bl 0x825fc4b0
68147: 	ctx.lr = 0x82419230;
68148: 	sub_825FC4B0(ctx, base);
68149: 	// cmplwi r3,0
68150: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68151: 	// beq 0x82419244
68152: 	if (ctx.cr0.eq) goto loc_82419244;
68153: 	// mr r4,r31
68154: 	ctx.r4.u64 = ctx.r31.u64;
68155: 	// bl 0x82438580
68156: 	ctx.lr = 0x82419240;
68157: 	sub_82438580(ctx, base);
68158: 	// b 0x82419248
68159: 	goto loc_82419248;
68160: loc_82419244:
68161: 	// mr r3,r23
68162: 	ctx.r3.u64 = ctx.r23.u64;
68163: loc_82419248:
68164: 	// stw r3,156(r31)
68165: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
68166: 	// mr r4,r27
68167: 	ctx.r4.u64 = ctx.r27.u64;
68168: 	// stw r28,348(r3)
68169: 	REX_STORE_U32(ctx.r3.u32 + 348, ctx.r28.u32);
68170: 	// lwz r3,156(r31)
68171: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
68172: 	// bl 0x824326f0
68173: 	ctx.lr = 0x8241925C;
68174: 	sub_824326F0(ctx, base);
68175: 	// b 0x824194e4
68176: 	goto loc_824194E4;
68177: loc_82419260:
68178: 	// li r5,0
68179: 	ctx.r5.s64 = 0;
68180: 	// lwz r3,4(r30)
68181: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68182: 	// li r4,160
68183: 	ctx.r4.s64 = 160;
68184: 	// bl 0x825fc4b0
68185: 	ctx.lr = 0x82419270;
68186: 	sub_825FC4B0(ctx, base);
68187: 	// mr. r31,r3
68188: 	ctx.r31.u64 = ctx.r3.u64;
68189: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
68190: 	// beq 0x824180e0
68191: 	if (ctx.cr0.eq) goto loc_824180E0;
68192: 	// mr r7,r25
68193: 	ctx.r7.u64 = ctx.r25.u64;
68194: 	// lwz r27,900(r22)
68195: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
68196: 	// mr r6,r24
68197: 	ctx.r6.u64 = ctx.r24.u64;
68198: 	// mr r5,r28
68199: 	ctx.r5.u64 = ctx.r28.u64;
68200: 	// mr r4,r29
68201: 	ctx.r4.u64 = ctx.r29.u64;
68202: 	// mr r3,r31
68203: 	ctx.r3.u64 = ctx.r31.u64;
68204: 	// bl 0x823d9de8
68205: 	ctx.lr = 0x82419294;
68206: 	sub_823D9DE8(ctx, base);
68207: 	// lis r11,-32225
68208: 	ctx.r11.s64 = -2111897600;
68209: 	// stw r23,156(r31)
68210: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r23.u32);
68211: 	// li r5,0
68212: 	ctx.r5.s64 = 0;
68213: 	// addi r11,r11,-28368
68214: 	ctx.r11.s64 = ctx.r11.s64 + -28368;
68215: 	// li r4,552
68216: 	ctx.r4.s64 = 552;
68217: 	// stw r11,0(r31)
68218: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
68219: 	// lwz r3,4(r30)
68220: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68221: 	// bl 0x825fc4b0
68222: 	ctx.lr = 0x824192B4;
68223: 	sub_825FC4B0(ctx, base);
68224: 	// cmplwi r3,0
68225: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68226: 	// beq 0x824192c8
68227: 	if (ctx.cr0.eq) goto loc_824192C8;
68228: 	// mr r4,r31
68229: 	ctx.r4.u64 = ctx.r31.u64;
68230: 	// bl 0x82438580
68231: 	ctx.lr = 0x824192C4;
68232: 	sub_82438580(ctx, base);
68233: 	// b 0x824192cc
68234: 	goto loc_824192CC;
68235: loc_824192C8:
68236: 	// mr r3,r23
68237: 	ctx.r3.u64 = ctx.r23.u64;
68238: loc_824192CC:
68239: 	// stw r3,156(r31)
68240: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
68241: 	// mr r4,r27
68242: 	ctx.r4.u64 = ctx.r27.u64;
68243: 	// stw r28,348(r3)
68244: 	REX_STORE_U32(ctx.r3.u32 + 348, ctx.r28.u32);
68245: 	// lwz r3,156(r31)
68246: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 156);
68247: 	// bl 0x824386e8
68248: 	ctx.lr = 0x824192E0;
68249: 	sub_824386E8(ctx, base);
68250: 	// b 0x824194e4
68251: 	goto loc_824194E4;
68252: loc_824192E4:
68253: 	// li r11,5763
68254: 	ctx.r11.s64 = 5763;
68255: 	// stw r19,80(r1)
68256: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r19.u32);
68257: 	// lis r10,-32110
68258: 	ctx.r10.s64 = -2104360960;
68259: 	// stw r11,84(r1)
68260: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r11.u32);
68261: 	// li r9,1000
68262: 	ctx.r9.s64 = 1000;
68263: 	// li r5,0
68264: 	ctx.r5.s64 = 0;
68265: 	// li r4,164
68266: 	ctx.r4.s64 = 164;
68267: 	// lwz r11,-9900(r10)
68268: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + -9900);
68269: 	// lwz r11,0(r11)
68270: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
68271: 	// stw r20,1312(r11)
68272: 	REX_STORE_U32(ctx.r11.u32 + 1312, ctx.r20.u32);
68273: 	// stw r9,1336(r11)
68274: 	REX_STORE_U32(ctx.r11.u32 + 1336, ctx.r9.u32);
68275: 	// ld r10,80(r1)
68276: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
68277: 	// std r10,1316(r11)
68278: 	REX_STORE_U64(ctx.r11.u32 + 1316, ctx.r10.u64);
68279: 	// lwz r3,4(r30)
68280: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68281: 	// bl 0x825fc4b0
68282: 	ctx.lr = 0x82419320;
68283: 	sub_825FC4B0(ctx, base);
68284: 	// mr. r31,r3
68285: 	ctx.r31.u64 = ctx.r3.u64;
68286: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
68287: 	// beq 0x824180e0
68288: 	if (ctx.cr0.eq) goto loc_824180E0;
68289: 	// mr r8,r25
68290: 	ctx.r8.u64 = ctx.r25.u64;
68291: 	// mr r7,r24
68292: 	ctx.r7.u64 = ctx.r24.u64;
68293: 	// mr r6,r28
68294: 	ctx.r6.u64 = ctx.r28.u64;
68295: 	// mr r5,r29
68296: 	ctx.r5.u64 = ctx.r29.u64;
68297: 	// li r4,63
68298: 	ctx.r4.s64 = 63;
68299: 	// mr r3,r31
68300: 	ctx.r3.u64 = ctx.r31.u64;
68301: 	// bl 0x823db4c0
68302: 	ctx.lr = 0x82419344;
68303: 	sub_823DB4C0(ctx, base);
68304: 	// lis r11,-32225
68305: 	ctx.r11.s64 = -2111897600;
68306: 	// stw r23,160(r31)
68307: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r23.u32);
68308: 	// li r5,0
68309: 	ctx.r5.s64 = 0;
68310: 	// addi r11,r11,-29136
68311: 	ctx.r11.s64 = ctx.r11.s64 + -29136;
68312: 	// li r4,16
68313: 	ctx.r4.s64 = 16;
68314: 	// stw r11,0(r31)
68315: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
68316: 	// lwz r3,4(r30)
68317: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68318: 	// bl 0x825fc4b0
68319: 	ctx.lr = 0x82419364;
68320: 	sub_825FC4B0(ctx, base);
68321: 	// cmplwi r3,0
68322: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68323: 	// beq 0x82419378
68324: 	if (ctx.cr0.eq) goto loc_82419378;
68325: 	// mr r4,r31
68326: 	ctx.r4.u64 = ctx.r31.u64;
68327: 	// bl 0x8241d208
68328: 	ctx.lr = 0x82419374;
68329: 	sub_8241D208(ctx, base);
68330: 	// b 0x8241937c
68331: 	goto loc_8241937C;
68332: loc_82419378:
68333: 	// mr r3,r23
68334: 	ctx.r3.u64 = ctx.r23.u64;
68335: loc_8241937C:
68336: 	// stw r3,160(r31)
68337: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r3.u32);
68338: 	// b 0x824194e4
68339: 	goto loc_824194E4;
68340: loc_82419384:
68341: 	// li r5,0
68342: 	ctx.r5.s64 = 0;
68343: 	// lwz r3,4(r30)
68344: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68345: 	// li r4,160
68346: 	ctx.r4.s64 = 160;
68347: 	// bl 0x825fc4b0
68348: 	ctx.lr = 0x82419394;
68349: 	sub_825FC4B0(ctx, base);
68350: 	// cmplwi r3,0
68351: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68352: 	// beq 0x824180e0
68353: 	if (ctx.cr0.eq) goto loc_824180E0;
68354: 	// mr r7,r25
68355: 	ctx.r7.u64 = ctx.r25.u64;
68356: 	// mr r6,r24
68357: 	ctx.r6.u64 = ctx.r24.u64;
68358: 	// mr r5,r28
68359: 	ctx.r5.u64 = ctx.r28.u64;
68360: 	// mr r4,r29
68361: 	ctx.r4.u64 = ctx.r29.u64;
68362: 	// bl 0x8241c560
68363: 	ctx.lr = 0x824193B0;
68364: 	sub_8241C560(ctx, base);
68365: 	// b 0x824180d8
68366: 	goto loc_824180D8;
68367: loc_824193B4:
68368: 	// li r5,0
68369: 	ctx.r5.s64 = 0;
68370: 	// lwz r3,4(r30)
68371: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68372: 	// li r4,160
68373: 	ctx.r4.s64 = 160;
68374: 	// bl 0x825fc4b0
68375: 	ctx.lr = 0x824193C4;
68376: 	sub_825FC4B0(ctx, base);
68377: 	// cmplwi r3,0
68378: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68379: 	// beq 0x824180e0
68380: 	if (ctx.cr0.eq) goto loc_824180E0;
68381: 	// li r4,0
68382: 	ctx.r4.s64 = 0;
68383: loc_824193D0:
68384: 	// mr r8,r25
68385: 	ctx.r8.u64 = ctx.r25.u64;
68386: 	// mr r7,r24
68387: 	ctx.r7.u64 = ctx.r24.u64;
68388: 	// mr r6,r28
68389: 	ctx.r6.u64 = ctx.r28.u64;
68390: 	// mr r5,r29
68391: 	ctx.r5.u64 = ctx.r29.u64;
68392: 	// bl 0x82432310
68393: 	ctx.lr = 0x824193E4;
68394: 	sub_82432310(ctx, base);
68395: 	// b 0x824180d8
68396: 	goto loc_824180D8;
68397: loc_824193E8:
68398: 	// li r5,0
68399: 	ctx.r5.s64 = 0;
68400: 	// lwz r3,4(r30)
68401: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68402: 	// li r4,160
68403: 	ctx.r4.s64 = 160;
68404: 	// bl 0x825fc4b0
68405: 	ctx.lr = 0x824193F8;
68406: 	sub_825FC4B0(ctx, base);
68407: 	// cmplwi r3,0
68408: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68409: 	// beq 0x824180e0
68410: 	if (ctx.cr0.eq) goto loc_824180E0;
68411: 	// li r4,1
68412: 	ctx.r4.s64 = 1;
68413: 	// b 0x824193d0
68414: 	goto loc_824193D0;
68415: loc_82419408:
68416: 	// li r5,0
68417: 	ctx.r5.s64 = 0;
68418: 	// lwz r3,4(r30)
68419: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68420: 	// li r4,160
68421: 	ctx.r4.s64 = 160;
68422: 	// bl 0x825fc4b0
68423: 	ctx.lr = 0x82419418;
68424: 	sub_825FC4B0(ctx, base);
68425: 	// cmplwi r3,0
68426: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68427: 	// beq 0x824180e0
68428: 	if (ctx.cr0.eq) goto loc_824180E0;
68429: 	// li r4,2
68430: 	ctx.r4.s64 = 2;
68431: 	// b 0x824193d0
68432: 	goto loc_824193D0;
68433: loc_82419428:
68434: 	// li r5,0
68435: 	ctx.r5.s64 = 0;
68436: 	// lwz r3,4(r30)
68437: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68438: 	// li r4,376
68439: 	ctx.r4.s64 = 376;
68440: 	// bl 0x825fc4b0
68441: 	ctx.lr = 0x82419438;
68442: 	sub_825FC4B0(ctx, base);
68443: 	// cmplwi r3,0
68444: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68445: 	// beq 0x824180e0
68446: 	if (ctx.cr0.eq) goto loc_824180E0;
68447: 	// mr r7,r25
68448: 	ctx.r7.u64 = ctx.r25.u64;
68449: 	// mr r6,r24
68450: 	ctx.r6.u64 = ctx.r24.u64;
68451: 	// mr r5,r28
68452: 	ctx.r5.u64 = ctx.r28.u64;
68453: 	// mr r4,r29
68454: 	ctx.r4.u64 = ctx.r29.u64;
68455: 	// bl 0x824244f0
68456: 	ctx.lr = 0x82419454;
68457: 	sub_824244F0(ctx, base);
68458: 	// b 0x824180d8
68459: 	goto loc_824180D8;
68460: loc_82419458:
68461: 	// li r5,0
68462: 	ctx.r5.s64 = 0;
68463: 	// lwz r3,4(r30)
68464: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68465: 	// li r4,244
68466: 	ctx.r4.s64 = 244;
68467: 	// bl 0x825fc4b0
68468: 	ctx.lr = 0x82419468;
68469: 	sub_825FC4B0(ctx, base);
68470: 	// cmplwi r3,0
68471: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68472: 	// beq 0x824180e0
68473: 	if (ctx.cr0.eq) goto loc_824180E0;
68474: 	// mr r7,r25
68475: 	ctx.r7.u64 = ctx.r25.u64;
68476: 	// mr r6,r24
68477: 	ctx.r6.u64 = ctx.r24.u64;
68478: 	// mr r5,r28
68479: 	ctx.r5.u64 = ctx.r28.u64;
68480: 	// mr r4,r29
68481: 	ctx.r4.u64 = ctx.r29.u64;
68482: 	// bl 0x82427bd8
68483: 	ctx.lr = 0x82419484;
68484: 	sub_82427BD8(ctx, base);
68485: 	// b 0x824180d8
68486: 	goto loc_824180D8;
68487: loc_82419488:
68488: 	// li r5,0
68489: 	ctx.r5.s64 = 0;
68490: 	// lwz r3,4(r30)
68491: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
68492: 	// li r4,160
68493: 	ctx.r4.s64 = 160;
68494: 	// bl 0x825fc4b0
68495: 	ctx.lr = 0x82419498;
68496: 	sub_825FC4B0(ctx, base);
68497: 	// cmplwi r3,0
68498: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
68499: 	// beq 0x824194c0
68500: 	if (ctx.cr0.eq) goto loc_824194C0;
68501: 	// mr r8,r25
68502: 	ctx.r8.u64 = ctx.r25.u64;
68503: 	// lwz r4,900(r22)
68504: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r22.u32 + 900);
68505: 	// mr r7,r24
68506: 	ctx.r7.u64 = ctx.r24.u64;
68507: 	// mr r6,r28
68508: 	ctx.r6.u64 = ctx.r28.u64;
68509: 	// mr r5,r29
68510: 	ctx.r5.u64 = ctx.r29.u64;
68511: 	// bl 0x823ed5a8
68512: 	ctx.lr = 0x824194B8;
68513: 	sub_823ED5A8(ctx, base);
68514: loc_824194B8:
68515: 	// mr r31,r3
68516: 	ctx.r31.u64 = ctx.r3.u64;
68517: 	// b 0x824194c4
68518: 	goto loc_824194C4;
68519: loc_824194C0:
68520: 	// mr r31,r23
68521: 	ctx.r31.u64 = ctx.r23.u64;
68522: loc_824194C4:
68523: 	// lwz r11,904(r22)
68524: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 904);
68525: 	// stw r15,4(r11)
68526: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r15.u32);
68527: 	// lwz r11,904(r22)
68528: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 904);
68529: 	// stw r21,8(r11)
68530: 	REX_STORE_U32(ctx.r11.u32 + 8, ctx.r21.u32);
68531: 	// lwz r11,908(r22)
68532: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 908);
68533: 	// stw r15,0(r11)
68534: 	REX_STORE_U32(ctx.r11.u32 + 0, ctx.r15.u32);
68535: 	// lwz r11,908(r22)
68536: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 908);
68537: 	// stw r21,4(r11)
68538: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r21.u32);
68539: loc_824194E4:
68540: 	// clrlwi. r11,r17,24
68541: 	ctx.r11.u64 = ctx.r17.u32 & 0xFF;
68542: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
68543: 	// beq 0x82419504
68544: 	if (ctx.cr0.eq) goto loc_82419504;
68545: 	// lwz r11,0(r24)
68546: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r24.u32 + 0);
68547: 	// addic. r11,r11,-1
68548: 	ctx.xer.ca = ctx.r11.u32 > 0;
68549: 	ctx.r11.s64 = ctx.r11.s64 + -1;
68550: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
68551: 	// stw r11,0(r24)
68552: 	REX_STORE_U32(ctx.r24.u32 + 0, ctx.r11.u32);
68553: 	// bgt 0x82419504
68554: 	if (ctx.cr0.gt) goto loc_82419504;
68555: 	// mr r3,r24
68556: 	ctx.r3.u64 = ctx.r24.u64;
68557: 	// bl 0x825fc588
68558: 	ctx.lr = 0x82419504;
68559: 	sub_825FC588(ctx, base);
68560: loc_82419504:
68561: 	// clrlwi. r11,r18,24
68562: 	ctx.r11.u64 = ctx.r18.u32 & 0xFF;
68563: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
68564: 	// beq 0x82419524
68565: 	if (ctx.cr0.eq) goto loc_82419524;
68566: 	// lwz r11,0(r25)
68567: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r25.u32 + 0);
68568: 	// addic. r11,r11,-1
68569: 	ctx.xer.ca = ctx.r11.u32 > 0;
68570: 	ctx.r11.s64 = ctx.r11.s64 + -1;
68571: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
68572: 	// stw r11,0(r25)
68573: 	REX_STORE_U32(ctx.r25.u32 + 0, ctx.r11.u32);
68574: 	// bgt 0x82419524
68575: 	if (ctx.cr0.gt) goto loc_82419524;
68576: 	// mr r3,r25
68577: 	ctx.r3.u64 = ctx.r25.u64;
68578: 	// bl 0x825fc588
68579: 	ctx.lr = 0x82419524;
68580: 	sub_825FC588(ctx, base);
68581: loc_82419524:
68582: 	// lfs f31,0(r16)
68583: 	ctx.fpscr.disableFlushMode();
68584: 	temp.u32 = REX_LOAD_U32(ctx.r16.u32 + 0);
68585: 	ctx.f31.f64 = double(temp.f32);
68586: 	// li r29,-1
68587: 	ctx.r29.s64 = -1;
68588: 	// fmr f0,f31
68589: 	ctx.f0.f64 = ctx.f31.f64;
68590: 	// mr r11,r23
68591: 	ctx.r11.u64 = ctx.r23.u64;
68592: 	// addi r10,r22,804
68593: 	ctx.r10.s64 = ctx.r22.s64 + 804;
68594: loc_82419538:
68595: 	// lwz r9,-4(r10)
68596: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + -4);
68597: 	// cmplwi cr6,r9,0
68598: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
68599: 	// beq cr6,0x824196d8
68600: 	if (ctx.cr6.eq) goto loc_824196D8;
68601: 	// lwz r9,832(r22)
68602: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r22.u32 + 832);
68603: 	// cmpw cr6,r11,r9
68604: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r9.s32, ctx.xer);
68605: 	// beq cr6,0x8241956c
68606: 	if (ctx.cr6.eq) goto loc_8241956C;
68607: 	// lfs f13,0(r10)
68608: 	ctx.fpscr.disableFlushMode();
68609: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 0);
68610: 	ctx.f13.f64 = double(temp.f32);
68611: 	// cmpwi cr6,r29,0
68612: 	ctx.cr6.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
68613: 	// blt cr6,0x82419564
68614: 	if (ctx.cr6.lt) goto loc_82419564;
68615: 	// fcmpu cr6,f0,f13
68616: 	ctx.cr6.compare(ctx.f0.f64, ctx.f13.f64);
68617: 	// ble cr6,0x8241956c
68618: 	if (!ctx.cr6.gt) goto loc_8241956C;
68619: loc_82419564:
68620: 	// mr r29,r11
68621: 	ctx.r29.u64 = ctx.r11.u64;
68622: 	// fmr f0,f13
68623: 	ctx.fpscr.disableFlushMode();
68624: 	ctx.f0.f64 = ctx.f13.f64;
68625: loc_8241956C:
68626: 	// addi r11,r11,1
68627: 	ctx.r11.s64 = ctx.r11.s64 + 1;
68628: 	// addi r10,r10,8
68629: 	ctx.r10.s64 = ctx.r10.s64 + 8;
68630: 	// cmplwi cr6,r11,4
68631: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 4, ctx.xer);
68632: 	// blt cr6,0x82419538
68633: 	if (ctx.cr6.lt) goto loc_82419538;
68634: 	// mr r4,r29
68635: 	ctx.r4.u64 = ctx.r29.u64;
68636: 	// mr r3,r22
68637: 	ctx.r3.u64 = ctx.r22.u64;
68638: 	// bl 0x82417de0
68639: 	ctx.lr = 0x82419588;
68640: 	sub_82417DE0(ctx, base);
68641: loc_82419588:
68642: 	// rlwinm r11,r29,3,0,28
68643: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 3) & 0xFFFFFFF8;
68644: 	// addi r10,r29,100
68645: 	ctx.r10.s64 = ctx.r29.s64 + 100;
68646: 	// add r11,r11,r22
68647: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r22.u64;
68648: 	// rlwinm r10,r10,3,0,28
68649: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 3) & 0xFFFFFFF8;
68650: 	// lis r9,-32110
68651: 	ctx.r9.s64 = -2104360960;
68652: 	// lis r8,-32110
68653: 	ctx.r8.s64 = -2104360960;
68654: 	// stfs f31,804(r11)
68655: 	ctx.fpscr.disableFlushMode();
68656: 	temp.f32 = float(ctx.f31.f64);
68657: 	REX_STORE_U32(ctx.r11.u32 + 804, temp.u32);
68658: 	// stwx r31,r10,r22
68659: 	REX_STORE_U32(ctx.r10.u32 + ctx.r22.u32, ctx.r31.u32);
68660: 	// lwz r6,-9668(r9)
68661: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r9.u32 + -9668);
68662: 	// lwz r4,-13188(r8)
68663: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r8.u32 + -13188);
68664: 	// lwz r3,0(r6)
68665: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r6.u32 + 0);
68666: 	// bl 0x826178b0
68667: 	ctx.lr = 0x824195B8;
68668: 	sub_826178B0(ctx, base);
68669: 	// lis r11,-32227
68670: 	ctx.r11.s64 = -2112028672;
68671: 	// rlwinm r10,r28,2,0,29
68672: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r28.u32 | (ctx.r28.u64 << 32), 2) & 0xFFFFFFFC;
68673: 	// addi r11,r11,1484
68674: 	ctx.r11.s64 = ctx.r11.s64 + 1484;
68675: 	// lwzx r5,r10,r11
68676: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
68677: 	// lwz r3,0(r6)
68678: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r6.u32 + 0);
68679: 	// bl 0x826177a8
68680: 	ctx.lr = 0x824195D0;
68681: 	sub_826177A8(ctx, base);
68682: 	// stw r28,912(r22)
68683: 	REX_STORE_U32(ctx.r22.u32 + 912, ctx.r28.u32);
68684: 	// li r11,3
68685: 	ctx.r11.s64 = 3;
68686: 	// stw r23,80(r1)
68687: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r23.u32);
68688: 	// li r10,4
68689: 	ctx.r10.s64 = 4;
68690: 	// li r9,6
68691: 	ctx.r9.s64 = 6;
68692: 	// stw r21,104(r1)
68693: 	REX_STORE_U32(ctx.r1.u32 + 104, ctx.r21.u32);
68694: 	// addi r3,r1,80
68695: 	ctx.r3.s64 = ctx.r1.s64 + 80;
68696: 	// stw r20,108(r1)
68697: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r20.u32);
68698: 	// stw r11,112(r1)
68699: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r11.u32);
68700: 	// stw r10,88(r1)
68701: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
68702: 	// stw r19,92(r1)
68703: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r19.u32);
68704: 	// stw r9,96(r1)
68705: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r9.u32);
68706: 	// bl 0x825c09a8
68707: 	ctx.lr = 0x82419604;
68708: 	sub_825C09A8(ctx, base);
68709: 	// lwz r3,0(r3)
68710: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
68711: 	// lwz r11,0(r3)
68712: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
68713: 	// lwz r11,16(r11)
68714: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
68715: 	// mtctr r11
68716: 	ctx.ctr.u64 = ctx.r11.u64;
68717: 	// bctrl 
68718: 	ctx.lr = 0x82419618;
68719: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
68720: 	// srawi r11,r3,8
68721: 	ctx.xer.ca = (ctx.r3.s32 < 0) & ((ctx.r3.u32 & 0xFF) != 0);
68722: 	ctx.r11.s64 = ctx.r3.s32 >> 8;
68723: 	// lbz r10,1306(r22)
68724: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r22.u32 + 1306);
68725: 	// clrlwi r30,r11,31
68726: 	ctx.r30.u64 = ctx.r11.u32 & 0x1;
68727: 	// cmplw cr6,r30,r10
68728: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r10.u32, ctx.xer);
68729: 	// blt cr6,0x82419630
68730: 	if (ctx.cr6.lt) goto loc_82419630;
68731: 	// addi r30,r30,1
68732: 	ctx.r30.s64 = ctx.r30.s64 + 1;
68733: loc_82419630:
68734: 	// stw r23,80(r1)
68735: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r23.u32);
68736: 	// addi r3,r1,80
68737: 	ctx.r3.s64 = ctx.r1.s64 + 80;
68738: 	// stb r30,1306(r22)
68739: 	REX_STORE_U8(ctx.r22.u32 + 1306, ctx.r30.u8);
68740: 	// bl 0x825c09a8
68741: 	ctx.lr = 0x82419640;
68742: 	sub_825C09A8(ctx, base);
68743: 	// lwz r3,0(r3)
68744: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
68745: 	// lwz r11,0(r3)
68746: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
68747: 	// lwz r11,16(r11)
68748: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
68749: 	// mtctr r11
68750: 	ctx.ctr.u64 = ctx.r11.u64;
68751: 	// bctrl 
68752: 	ctx.lr = 0x82419654;
68753: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
68754: 	// srawi r11,r3,8
68755: 	ctx.xer.ca = (ctx.r3.s32 < 0) & ((ctx.r3.u32 & 0xFF) != 0);
68756: 	ctx.r11.s64 = ctx.r3.s32 >> 8;
68757: 	// lbz r10,1307(r22)
68758: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r22.u32 + 1307);
68759: 	// clrlwi r11,r11,31
68760: 	ctx.r11.u64 = ctx.r11.u32 & 0x1;
68761: 	// cmplw cr6,r11,r10
68762: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
68763: 	// blt cr6,0x8241966c
68764: 	if (ctx.cr6.lt) goto loc_8241966C;
68765: 	// addi r11,r11,1
68766: 	ctx.r11.s64 = ctx.r11.s64 + 1;
68767: loc_8241966C:
68768: 	// mr r10,r11
68769: 	ctx.r10.u64 = ctx.r11.u64;
68770: 	// rlwinm r11,r11,2,0,29
68771: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
68772: 	// stb r10,1307(r22)
68773: 	REX_STORE_U8(ctx.r22.u32 + 1307, ctx.r10.u8);
68774: 	// addi r10,r1,88
68775: 	ctx.r10.s64 = ctx.r1.s64 + 88;
68776: 	// rlwinm r9,r30,2,0,29
68777: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r30.u32 | (ctx.r30.u64 << 32), 2) & 0xFFFFFFFC;
68778: 	// addi r8,r1,104
68779: 	ctx.r8.s64 = ctx.r1.s64 + 104;
68780: 	// lwzx r11,r11,r10
68781: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
68782: 	// addi r11,r11,98
68783: 	ctx.r11.s64 = ctx.r11.s64 + 98;
68784: 	// lwzx r10,r9,r8
68785: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r8.u32);
68786: 	// rlwinm r11,r11,2,0,29
68787: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
68788: 	// addi r10,r10,98
68789: 	ctx.r10.s64 = ctx.r10.s64 + 98;
68790: 	// rlwinm r10,r10,2,0,29
68791: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r10.u32 | (ctx.r10.u64 << 32), 2) & 0xFFFFFFFC;
68792: 	// lwzx r10,r10,r22
68793: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r22.u32);
68794: 	// lwzx r11,r11,r22
68795: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r22.u32);
68796: 	// stb r21,152(r31)
68797: 	REX_STORE_U8(ctx.r31.u32 + 152, ctx.r21.u8);
68798: 	// stw r15,128(r31)
68799: 	REX_STORE_U32(ctx.r31.u32 + 128, ctx.r15.u32);
68800: 	// stw r10,120(r31)
68801: 	REX_STORE_U32(ctx.r31.u32 + 120, ctx.r10.u32);
68802: 	// stw r11,124(r31)
68803: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r11.u32);
68804: 	// lwz r10,840(r22)
68805: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r22.u32 + 840);
68806: 	// lwz r11,832(r22)
68807: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 832);
68808: 	// stw r29,832(r22)
68809: 	REX_STORE_U32(ctx.r22.u32 + 832, ctx.r29.u32);
68810: 	// stw r11,836(r22)
68811: 	REX_STORE_U32(ctx.r22.u32 + 836, ctx.r11.u32);
68812: 	// stw r10,844(r22)
68813: 	REX_STORE_U32(ctx.r22.u32 + 844, ctx.r10.u32);
68814: 	// stw r14,840(r22)
68815: 	REX_STORE_U32(ctx.r22.u32 + 840, ctx.r14.u32);
68816: 	// addi r1,r1,288
68817: 	ctx.r1.s64 = ctx.r1.s64 + 288;
68818: 	// lfd f31,-160(r1)
68819: 	ctx.fpscr.disableFlushMode();
68820: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -160);
68821: 	// b 0x827566d0
68822: 	__restgprlr_14(ctx, base);
68823: 	return;
68824: loc_824196D8:
68825: 	// mr r29,r11
68826: 	ctx.r29.u64 = ctx.r11.u64;
68827: 	// b 0x82419588
68828: 	goto loc_82419588;
68829: }

=== SOURCE harmonyrecomp_recomp.19.cpp; SHA-256 before/after: C66B944B4480BBA4D1D2CBB2EA735D70A4E05CC0BC498DC35F21B68A6219FFCA ===

=== SOURCE harmonyrecomp_recomp.2.cpp; SHA-256 before/after: 3776984A7A5CD926770BD1077F528767DCF6296E42509D3037FC72DB73432FA0 ===

=== SOURCE harmonyrecomp_recomp.20.cpp; SHA-256 before/after: C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81 ===

=== SOURCE harmonyrecomp_recomp.21.cpp; SHA-256 before/after: 8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD ===

=== SOURCE harmonyrecomp_recomp.22.cpp; SHA-256 before/after: BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47 ===

=== SOURCE harmonyrecomp_recomp.23.cpp; SHA-256 before/after: 10336D17D151424734569634069E2394C39C29A32082C4F431D05F5188395A01 ===

=== SOURCE harmonyrecomp_recomp.24.cpp; SHA-256 before/after: 77D5729CDEBDDCF9014B588F00D8AC3AE2872177493810705BC6D20EF83E92A8 ===

=== SOURCE harmonyrecomp_recomp.25.cpp; SHA-256 before/after: 6BE654A41D2AF5276A4102B0DDA38A84C8052F772AC3E55A402D4A06BB9B910B ===

=== SOURCE harmonyrecomp_recomp.26.cpp; SHA-256 before/after: 57896275D0397B4FC9EFC493A3616FDE91BFD5D8078950620A88121BFB1A1FE9 ===

=== SOURCE harmonyrecomp_recomp.27.cpp; SHA-256 before/after: 4B3C94D063EEBB48C1DDC3D275192169E3BBEBA42FEBDF8F39D2438AF4119826 ===

=== SOURCE harmonyrecomp_recomp.28.cpp; SHA-256 before/after: 9F5D516E08F3628C3B21F34AC56AC2293B76DA19723FAF4D2048A7252CD49578 ===

=== SOURCE harmonyrecomp_recomp.29.cpp; SHA-256 before/after: 7846C0A84FE5A2DB245042414CA2E2F54D325B9D8F2E63EEEDD087DD68828688 ===

=== SOURCE harmonyrecomp_recomp.3.cpp; SHA-256 before/after: 00B0612E10D529C3F51A2A4CCE8465EF0F9C91E91B218D60BD9AF1ECD670CBA9 ===

=== SOURCE harmonyrecomp_recomp.30.cpp; SHA-256 before/after: 82964FD104FA848E73C7A488A3B51757A66DFA34F5682E27978EDD3E17BB9E17 ===

=== SOURCE harmonyrecomp_recomp.31.cpp; SHA-256 before/after: 01363A460E46348AF4719A0CE0C8783EDFA40DD37FB88C9E80A909B47EB0B48A ===

=== SOURCE harmonyrecomp_recomp.32.cpp; SHA-256 before/after: 8D323CC30231A20B3948B348147E3EE0266B8B533C8EE6F5FF8D9918D814E48E ===

=== SOURCE harmonyrecomp_recomp.33.cpp; SHA-256 before/after: 02630488898607FF7902774EF40FBDCBDB5FEF2ED2B002EF06D07252190901DD ===

=== SOURCE harmonyrecomp_recomp.34.cpp; SHA-256 before/after: DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F ===

=== SOURCE harmonyrecomp_recomp.35.cpp; SHA-256 before/after: 264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64 ===

=== SOURCE harmonyrecomp_recomp.36.cpp; SHA-256 before/after: 02BA875925D569A52F9C1009D8613A2C7E7FB38B84DEEDBB51F5907E86DB9BC0 ===

=== SOURCE harmonyrecomp_recomp.37.cpp; SHA-256 before/after: 5945D373E3A48F3BB03FF04DE9A38070BBABE357BE7504006595CE36EA843941 ===

=== SOURCE harmonyrecomp_recomp.38.cpp; SHA-256 before/after: 9A1CBFA00838D62777AF8EA329A42403B9C5FE509E976732B2F287350D1FD270 ===

=== SOURCE harmonyrecomp_recomp.39.cpp; SHA-256 before/after: FB5B4A5C5FC551B6BB24C3ABFACFCF3C3E339763E2804043B4CF5EA02EC56B18 ===

=== SOURCE harmonyrecomp_recomp.4.cpp; SHA-256 before/after: CF372DA23DA98D82BAA2D697BFFC8A02D308F984B6B0B6128694BD6CC5D476D2 ===

=== SOURCE harmonyrecomp_recomp.40.cpp; SHA-256 before/after: 95AE23059BC3441070D7329FB0E577F513865AC87B3ED03C00A778F6337BD943 ===

=== SOURCE harmonyrecomp_recomp.41.cpp; SHA-256 before/after: A9130CEAE4DF387C090C2FC35D92717F5B9E203384D58C388AB2814D22AE3121 ===

=== SOURCE harmonyrecomp_recomp.42.cpp; SHA-256 before/after: 36E2E1DDCF2D330FCBFC611E5BEF076876A3B9180AD1F2648D687CFE77DAE288 ===

=== SOURCE harmonyrecomp_recomp.43.cpp; SHA-256 before/after: E63DF6B8C94E6E5EDA5EAFA03407240FDC9B775BE5A0A903D724F270C890C77C ===

=== SOURCE harmonyrecomp_recomp.44.cpp; SHA-256 before/after: E28D5BB326D8E847859AD5C82CF792253CFC876847B343FB98628058A74F412A ===

=== SOURCE harmonyrecomp_recomp.45.cpp; SHA-256 before/after: 7745F7A0730D930C9BDFE1F9CA816AE5F8390043C22347D5C3D8C8A4C1A45396 ===

=== SOURCE harmonyrecomp_recomp.46.cpp; SHA-256 before/after: FB02F92CD101B7DD4B95DEEFF6C91AF6FD5D5A97ADC8ED4F80BE38E83634C4C9 ===

=== SOURCE harmonyrecomp_recomp.47.cpp; SHA-256 before/after: 7BF9059F9869464DCF1BF7CE2773DE856FD352C1EDFB774F4861F6A869ED047D ===

=== SOURCE harmonyrecomp_recomp.48.cpp; SHA-256 before/after: C3FC318CB45C12FAFD220DAB550794762A837ED7ADE02E56EC1A9742D93C4758 ===

=== SOURCE harmonyrecomp_recomp.49.cpp; SHA-256 before/after: 43DD25C201C02BB0A21BE2167F55CC7C47BC1489067F8BDA51DEF0E76592678C ===

=== SOURCE harmonyrecomp_recomp.5.cpp; SHA-256 before/after: 4B05DE70285BC93DE6938289260C13ACF37B812B22DE4A2A5E457DCD70069258 ===

=== SOURCE harmonyrecomp_recomp.50.cpp; SHA-256 before/after: 7AF8FDF4208E99B58D5F81CFDDC7AD5271F4BBD2D1B07C1B92672261459B11B3 ===

=== SOURCE harmonyrecomp_recomp.51.cpp; SHA-256 before/after: 84E7CFE075785412D92726E05321C3FA691FF9DE34F056CD7A33751F1ED6CD13 ===

=== SOURCE harmonyrecomp_recomp.52.cpp; SHA-256 before/after: 81E81DFA876ADFF2F2C43C58D0966A43D2B1B3AA596A373AD473562426605DCD ===

=== SOURCE harmonyrecomp_recomp.53.cpp; SHA-256 before/after: 1068A65828E871A4261420910ED29E27552928CF92C206B7894B0BAA374D9F0C ===

=== SOURCE harmonyrecomp_recomp.54.cpp; SHA-256 before/after: 548E40722183CAD3D8F8A0BB3ED1A19E39D6F5B041E1A83784507B33AA2DAFF8 ===

=== SOURCE harmonyrecomp_recomp.55.cpp; SHA-256 before/after: 7C5CEC90D3B5201819C55E2A472B7B9C684BEE5B1F9344F652F2F65F5148D17B ===

=== SOURCE harmonyrecomp_recomp.56.cpp; SHA-256 before/after: 92E1432DFC643D63EB24063741E4022D726FC4E15BBB3F78E0B399CC935826B7 ===

=== SOURCE harmonyrecomp_recomp.57.cpp; SHA-256 before/after: 3C31E9F43E931AFA0D4BCA9D50C3F0C3B58BD9E41553074511C846FB6C6A7DC8 ===

=== SOURCE harmonyrecomp_recomp.58.cpp; SHA-256 before/after: 12F12C3B6C5C095D48018ACBBCFC9261B94C86E0515673CA4E92998DBE38028C ===

=== SOURCE harmonyrecomp_recomp.59.cpp; SHA-256 before/after: 6803E94086EFFA9FE635A52589AA17980DF9A4338AC2B3B14D4BC376E1CD6C50 ===

=== SOURCE harmonyrecomp_recomp.6.cpp; SHA-256 before/after: 8650C6DA97E4DAAF39A62BB539F006CFEC6D1546F272A276FCAE49E8FC1F7569 ===

=== SOURCE harmonyrecomp_recomp.60.cpp; SHA-256 before/after: 11A36A2AB4F4EBDBE02690FD99872244F1C4BB8CC7C87E6B4A653CD0DC1185EA ===

=== SOURCE harmonyrecomp_recomp.61.cpp; SHA-256 before/after: 4DE10BF35E8FEE2EDE5464D15AA5613D02487C55DFB867286116C6D924415F27 ===

=== SOURCE harmonyrecomp_recomp.62.cpp; SHA-256 before/after: AC678D839F378306749A07CA66E7ECF269B69234F75E57E1688C3FA7685A0BF0 ===

=== SOURCE harmonyrecomp_recomp.63.cpp; SHA-256 before/after: AFE3AAC9A8D6D3152EAB41E0157971883AAEF0AEDB722CFBBCBCE03EB2F65603 ===

=== SOURCE harmonyrecomp_recomp.64.cpp; SHA-256 before/after: 8966181EF1197D9544AB293F782208105CCF8C7C41CCB86FCCB5DE0093B611ED ===

=== SOURCE harmonyrecomp_recomp.65.cpp; SHA-256 before/after: FEBB18FE91838D682D7A1377965183863EDEB9AEE2BF7DB913304228994F79F9 ===

=== SOURCE harmonyrecomp_recomp.7.cpp; SHA-256 before/after: 74196838C75C43F71EBD74065555F8CE6B119502E15EFE21A4A8C0066BB6801F ===

=== SOURCE harmonyrecomp_recomp.8.cpp; SHA-256 before/after: 3EE19708BE912746E059DA3FEE58321D5279C012284232EFA5FC41AE7CC34A86 ===

=== SOURCE harmonyrecomp_recomp.9.cpp; SHA-256 before/after: 2742AB8CC71B27DDA65788C38873946D6B2B7191789AEE623EDC9B4BDF4731ED ===

=== SUMMARY ===
Definitions: 1; direct calls: 3 (contexts 3); other references: 0 (contexts 0); warnings: 0
END OF COMPLETE SCAN. An interrupted or failed report without this marker is incomplete.
```
<!-- REPORT-FACTORY-END -->

