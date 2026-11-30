# Drop threshold and result-object research — report archive

This archive preserves four complete user-supplied static reports on threshold consumers, candidate identifiers, result handlers and object initialization. It supplements the [research journal](lucky-set/RESEARCH.md) and [research index](README.md); it is not proof of runtime behavior, native binary equivalence, object identity, item or soul semantics, or a safe patch. Each report retains its scope, source hashes, scan caps and warnings.

The reports are normalized to LF for display. Their original project-export filenames, lengths, SHA-256 hashes and LF-only newline positions are recorded below; all other line endings were CRLF. Project-export hashes identify these text exports, not the independently unverified source binaries. The historical journal retains original standalone paths; use the index mapping if those files are removed.

The PowerShell procedure reads an unmodified local copy of this archive from `./Research/`, reconstructs each report, verifies its SHA-256 before writing to `./Research/RecoveredReports/`, and refuses to overwrite existing files. Independent Python reconstruction was byte-compared with project exports; this PowerShell procedure has not been run in PowerShell. Keep and check an independent backup before deleting originals.

```powershell
$ErrorActionPreference = 'Stop'
$root = Join-Path (Get-Location).Path 'Research'
$document = Join-Path $root 'DROP_RESULT_RESEARCH.md'
$outDir = Join-Path $root 'RecoveredReports'
$utf8 = [System.Text.UTF8Encoding]::new($false, $true)
$text = [IO.File]::ReadAllText($document, $utf8).Replace("`r`n", "`n")
$entries = @(
    @{ Id='IDENTIFIERS'; Name='drop-identifiers-e3fa2e13ce70458b9d30f9149e3b91e7.txt'; Sha='2F35D7750E49C6F8C71718F069D0B0C90C6822ED97626637D65EC6832AE95B3F'; LF=@(9,11,951,953,955,957,1105,1107,1109,1111,1113,1115,1117,1119,1121,1187,1189,1191,1193,1195,1197,1199,1201,1203,1278,1280,1282,1284,1286,1288,1290,1292,1294,1296,1298,1300,1302,1304,1306,1308,1310,1312,1314,1316,1318,1320,1322,1324,1326,1328,1330,1491,1493,1495,1497,1499,1501,1503,1622,1624,1626,1628,1630,1632,1634,1636,1638) }
    @{ Id='INITIALIZER'; Name='drop-object-initializer-e2fe6d85e18f4384af3bfcad13b0f7b1.txt'; Sha='9DD919BC1E53FBCC99A83440B6F03842605C72B8C1D046120C5ED275F58588AD'; LF=@(8,10,105,107,109,427,757,861,863,865,867,869,871,873,926,978,1031,1033,1035,1037,1039,1041,1043,1045,1047,1049,1051,1053,1055,1057,1130,1132,1134,1136,1138,1140,1142,1144,1146,1148,1150,1152,1154,1156,1158,1160,1162,1164,1166,1168,1170,1172,1174,1176,1178,1180,1182,1184,1186,1188,1190,1192,1194,1196,1198,1200,1202) }
    @{ Id='HANDLER'; Name='drop-result-handler-5fb22300731f4d7c8bec2d09d660b9b8.txt'; Sha='2DF2FEDB002872EC5D7FDC760B27BA1E62522DC16CB9DF48123D1A1CE4B40BB2'; LF=@(8,96,1143,1145,1147,1149,1624,1755,1843,1845,1847,1849,1851,1853,1898,2031,2033,2035,2037,2039,2041,2043,2045,2047,2049,2051,2053,2055,2057,2059,2061,2063,2065,2067,2069,2071,2073,2075,2077,2079,2081,2083,2085,2087,2089,2091,2093,2095,2097,2099,2101,2103,2105,2107,2109,2111,2113,2115,2117,2119,2121,2123,2125,2127,2129,2131,2133) }
    @{ Id='THRESHOLD'; Name='drop-threshold-context-265141d6f93541cc92570bada04eb80a.txt'; Sha='7BE302503B5D6E2B9E6038AA3D0255B3BE02F1C5BC94E5696E910B4A61234062'; LF=@(8,304,512,514,516,518,520,522,524,960,962,964,966,968,970,1061,1063,1065,1067,1069,1071,1073,1075,1077,1079,1081,1083,1085,1087,1089,1091,1093,1095,1097,1099,1101,1103,1105,1107,1109,1111,1113,1115,1117,1119,1121,1123,1125,1127,1129,1131,1133,1135,1137,1139,1141,1143,1145,1147,1149,1151,1153,1155,1157,1159,1161,1163) }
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

## Identifiers report

Original project filename: `drop-identifiers-e3fa2e13ce70458b9d30f9149e3b91e7.txt`  
Project-export SHA-256: `2F35D7750E49C6F8C71718F069D0B0C90C6822ED97626637D65EC6832AE95B3F`  
Original length: 64119 bytes; UTF-8 without BOM; 1576 CRLF and 67 LF line endings.

<!-- REPORT-IDENTIFIERS-BEGIN -->
```text
READ-ONLY TRACE: THRESHOLD CALLER AND CANDIDATE RESULT IDENTIFIERS
Writes only this report under Research; no game, save, package, source, SDK, or settings files are modified.
Static generated source only. Local paths may reveal personal information. No live execution or source/native equivalence is established.
Scope: numbered default harmonyrecomp_recomp.N.cpp files, not other modules or unnumbered files.
Extracts sub_82247990 and sub_8246EA48. Finds PPC comments containing selected literal 62360/62364 or signed -3176/-3172 offsets, also hexadecimal F398/F39C.
Heuristic literal hits can be unrelated to these objects; contexts may cross branches or function boundaries. Computed offsets and other encodings can be missed.
Neither item nor soul identity, field ownership, control flow, result semantics, patch location or runtime behavior is proved by a match.
Root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated; files: 66; definition cap: 12000; context cap: 100

=== SOURCE default/harmonyrecomp_recomp.0.cpp SHA-256 910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5 ===

=== SOURCE default/harmonyrecomp_recomp.1.cpp SHA-256 C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128 ===
CANDIDATE default/harmonyrecomp_recomp.1.cpp:8397 function=sub_8223FBB0 : // ori r7,r7,62360
--- CONTEXT 8362-8432 ---
8362: 	// bl 0x82371af8
8363: 	ctx.lr = 0x8223FE30;
8364: 	sub_82371AF8(ctx, base);
8365: 	// lis r11,0
8366: 	ctx.r11.s64 = 0;
8367: 	// lis r10,0
8368: 	ctx.r10.s64 = 0;
8369: 	// lwz r3,4(r31)
8370: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
8371: 	// ori r11,r11,62328
8372: 	ctx.r11.u64 = ctx.r11.u64 | 62328;
8373: 	// ori r10,r10,62332
8374: 	ctx.r10.u64 = ctx.r10.u64 | 62332;
8375: 	// lis r9,0
8376: 	ctx.r9.s64 = 0;
8377: 	// lis r8,0
8378: 	ctx.r8.s64 = 0;
8379: 	// ori r9,r9,62340
8380: 	ctx.r9.u64 = ctx.r9.u64 | 62340;
8381: 	// stbx r30,r31,r11
8382: 	REX_STORE_U8(ctx.r31.u32 + ctx.r11.u32, ctx.r30.u8);
8383: 	// lis r11,0
8384: 	ctx.r11.s64 = 0;
8385: 	// lis r7,0
8386: 	ctx.r7.s64 = 0;
8387: 	// ori r25,r11,62352
8388: 	ctx.r25.u64 = ctx.r11.u64 | 62352;
8389: 	// lis r6,0
8390: 	ctx.r6.s64 = 0;
8391: 	// lis r5,0
8392: 	ctx.r5.s64 = 0;
8393: 	// lis r4,0
8394: 	ctx.r4.s64 = 0;
8395: 	// ori r8,r8,62344
8396: 	ctx.r8.u64 = ctx.r8.u64 | 62344;
8397: 	// ori r7,r7,62360
8398: 	ctx.r7.u64 = ctx.r7.u64 | 62360;
8399: 	// ori r6,r6,62364
8400: 	ctx.r6.u64 = ctx.r6.u64 | 62364;
8401: 	// ori r5,r5,62368
8402: 	ctx.r5.u64 = ctx.r5.u64 | 62368;
8403: 	// ori r4,r4,62369
8404: 	ctx.r4.u64 = ctx.r4.u64 | 62369;
8405: 	// ld r11,6848(r29)
8406: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r29.u32 + 6848);
8407: 	// stdx r11,r31,r10
8408: 	REX_STORE_U64(ctx.r31.u32 + ctx.r10.u32, ctx.r11.u64);
8409: 	// stbx r30,r31,r9
8410: 	REX_STORE_U8(ctx.r31.u32 + ctx.r9.u32, ctx.r30.u8);
8411: 	// ld r11,6848(r29)
8412: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r29.u32 + 6848);
8413: 	// stdx r11,r31,r8
8414: 	REX_STORE_U64(ctx.r31.u32 + ctx.r8.u32, ctx.r11.u64);
8415: 	// ld r11,6848(r29)
8416: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r29.u32 + 6848);
8417: 	// stwx r30,r31,r7
8418: 	REX_STORE_U32(ctx.r31.u32 + ctx.r7.u32, ctx.r30.u32);
8419: 	// stwx r30,r31,r6
8420: 	REX_STORE_U32(ctx.r31.u32 + ctx.r6.u32, ctx.r30.u32);
8421: 	// stbx r28,r31,r5
8422: 	REX_STORE_U8(ctx.r31.u32 + ctx.r5.u32, ctx.r28.u8);
8423: 	// stbx r30,r31,r4
8424: 	REX_STORE_U8(ctx.r31.u32 + ctx.r4.u32, ctx.r30.u8);
8425: 	// stdx r11,r31,r25
8426: 	REX_STORE_U64(ctx.r31.u32 + ctx.r25.u32, ctx.r11.u64);
8427: 	// bl 0x825c0558
8428: 	ctx.lr = 0x8223FEB0;
8429: 	sub_825C0558(ctx, base);
8430: 	// lwz r11,-9744(r27)
8431: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + -9744);
8432: 	// lwz r4,4(r31)
CANDIDATE default/harmonyrecomp_recomp.1.cpp:8399 function=sub_8223FBB0 : // ori r6,r6,62364
--- CONTEXT 8364-8434 ---
8364: 	sub_82371AF8(ctx, base);
8365: 	// lis r11,0
8366: 	ctx.r11.s64 = 0;
8367: 	// lis r10,0
8368: 	ctx.r10.s64 = 0;
8369: 	// lwz r3,4(r31)
8370: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
8371: 	// ori r11,r11,62328
8372: 	ctx.r11.u64 = ctx.r11.u64 | 62328;
8373: 	// ori r10,r10,62332
8374: 	ctx.r10.u64 = ctx.r10.u64 | 62332;
8375: 	// lis r9,0
8376: 	ctx.r9.s64 = 0;
8377: 	// lis r8,0
8378: 	ctx.r8.s64 = 0;
8379: 	// ori r9,r9,62340
8380: 	ctx.r9.u64 = ctx.r9.u64 | 62340;
8381: 	// stbx r30,r31,r11
8382: 	REX_STORE_U8(ctx.r31.u32 + ctx.r11.u32, ctx.r30.u8);
8383: 	// lis r11,0
8384: 	ctx.r11.s64 = 0;
8385: 	// lis r7,0
8386: 	ctx.r7.s64 = 0;
8387: 	// ori r25,r11,62352
8388: 	ctx.r25.u64 = ctx.r11.u64 | 62352;
8389: 	// lis r6,0
8390: 	ctx.r6.s64 = 0;
8391: 	// lis r5,0
8392: 	ctx.r5.s64 = 0;
8393: 	// lis r4,0
8394: 	ctx.r4.s64 = 0;
8395: 	// ori r8,r8,62344
8396: 	ctx.r8.u64 = ctx.r8.u64 | 62344;
8397: 	// ori r7,r7,62360
8398: 	ctx.r7.u64 = ctx.r7.u64 | 62360;
8399: 	// ori r6,r6,62364
8400: 	ctx.r6.u64 = ctx.r6.u64 | 62364;
8401: 	// ori r5,r5,62368
8402: 	ctx.r5.u64 = ctx.r5.u64 | 62368;
8403: 	// ori r4,r4,62369
8404: 	ctx.r4.u64 = ctx.r4.u64 | 62369;
8405: 	// ld r11,6848(r29)
8406: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r29.u32 + 6848);
8407: 	// stdx r11,r31,r10
8408: 	REX_STORE_U64(ctx.r31.u32 + ctx.r10.u32, ctx.r11.u64);
8409: 	// stbx r30,r31,r9
8410: 	REX_STORE_U8(ctx.r31.u32 + ctx.r9.u32, ctx.r30.u8);
8411: 	// ld r11,6848(r29)
8412: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r29.u32 + 6848);
8413: 	// stdx r11,r31,r8
8414: 	REX_STORE_U64(ctx.r31.u32 + ctx.r8.u32, ctx.r11.u64);
8415: 	// ld r11,6848(r29)
8416: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r29.u32 + 6848);
8417: 	// stwx r30,r31,r7
8418: 	REX_STORE_U32(ctx.r31.u32 + ctx.r7.u32, ctx.r30.u32);
8419: 	// stwx r30,r31,r6
8420: 	REX_STORE_U32(ctx.r31.u32 + ctx.r6.u32, ctx.r30.u32);
8421: 	// stbx r28,r31,r5
8422: 	REX_STORE_U8(ctx.r31.u32 + ctx.r5.u32, ctx.r28.u8);
8423: 	// stbx r30,r31,r4
8424: 	REX_STORE_U8(ctx.r31.u32 + ctx.r4.u32, ctx.r30.u8);
8425: 	// stdx r11,r31,r25
8426: 	REX_STORE_U64(ctx.r31.u32 + ctx.r25.u32, ctx.r11.u64);
8427: 	// bl 0x825c0558
8428: 	ctx.lr = 0x8223FEB0;
8429: 	sub_825C0558(ctx, base);
8430: 	// lwz r11,-9744(r27)
8431: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + -9744);
8432: 	// lwz r4,4(r31)
8433: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
8434: 	// lwz r11,132(r11)
CANDIDATE default/harmonyrecomp_recomp.1.cpp:10660 function=sub_82240CB0 : // addi r30,r30,-3176
--- CONTEXT 10633-10695 ---
10633: DEFINE_REX_FUNC(sub_82240CB0) {
10634: 	REX_FUNC_PROLOGUE();
10635: 	PPCRegister temp{};
10636: 	uint32_t ea{};
10637: 	// mflr r12
10638: 	ctx.r12.u64 = ctx.lr;
10639: 	// bl 0x827566a4
10640: 	ctx.lr = 0x82240CB8;
10641: 	__savegprlr_23(ctx, base);
10642: 	// stwu r1,-272(r1)
10643: 	ea = -272 + ctx.r1.u32;
10644: 	REX_STORE_U32(ea, ctx.r1.u32);
10645: 	ctx.r1.u32 = ea;
10646: 	// mr r31,r3
10647: 	ctx.r31.u64 = ctx.r3.u64;
10648: 	// bl 0x82242798
10649: 	ctx.lr = 0x82240CC4;
10650: 	sub_82242798(ctx, base);
10651: 	// clrlwi. r11,r3,24
10652: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
10653: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
10654: 	// bne 0x822412f4
10655: 	if (!ctx.cr0.eq) goto loc_822412F4;
10656: 	// addis r30,r31,1
10657: 	ctx.r30.s64 = ctx.r31.s64 + 65536;
10658: 	// li r11,-1
10659: 	ctx.r11.s64 = -1;
10660: 	// addi r30,r30,-3176
10661: 	ctx.r30.s64 = ctx.r30.s64 + -3176;
10662: 	// stw r11,452(r31)
10663: 	REX_STORE_U32(ctx.r31.u32 + 452, ctx.r11.u32);
10664: 	// li r28,0
10665: 	ctx.r28.s64 = 0;
10666: 	// lwz r11,0(r30)
10667: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10668: 	// cmplwi cr6,r11,0
10669: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10670: 	// beq cr6,0x82240d54
10671: 	if (ctx.cr6.eq) goto loc_82240D54;
10672: 	// bl 0x82223348
10673: 	ctx.lr = 0x82240CF0;
10674: 	sub_82223348(ctx, base);
10675: 	// lwz r11,0(r30)
10676: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10677: 	// addi r10,r3,4120
10678: 	ctx.r10.s64 = ctx.r3.s64 + 4120;
10679: 	// cmplwi cr6,r11,8331
10680: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 8331, ctx.xer);
10681: 	// bge cr6,0x82240d14
10682: 	if (!ctx.cr6.lt) goto loc_82240D14;
10683: 	// add r11,r11,r10
10684: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
10685: 	// addi r10,r11,1000
10686: 	ctx.r10.s64 = ctx.r11.s64 + 1000;
10687: 	// lbz r10,1000(r11)
10688: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 1000);
10689: 	// ori r10,r10,1
10690: 	ctx.r10.u64 = ctx.r10.u64 | 1;
10691: 	// stb r10,1000(r11)
10692: 	REX_STORE_U8(ctx.r11.u32 + 1000, ctx.r10.u8);
10693: loc_82240D14:
10694: 	// lis r11,-32110
10695: 	ctx.r11.s64 = -2104360960;
CANDIDATE default/harmonyrecomp_recomp.1.cpp:10734 function=sub_82240CB0 : // addi r30,r30,-3172
--- CONTEXT 10699-10769 ---
10699: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10700: 	// beq cr6,0x82240d50
10701: 	if (ctx.cr6.eq) goto loc_82240D50;
10702: 	// lfs f0,92(r31)
10703: 	ctx.fpscr.disableFlushMode();
10704: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 92);
10705: 	ctx.f0.f64 = double(temp.f32);
10706: 	// li r6,4
10707: 	ctx.r6.s64 = 4;
10708: 	// lfs f13,88(r31)
10709: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
10710: 	ctx.f13.f64 = double(temp.f32);
10711: 	// fctiwz f0,f0
10712: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
10713: 	// fctiwz f13,f13
10714: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
10715: 	// stfd f0,96(r1)
10716: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
10717: 	// stfd f13,80(r1)
10718: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f13.u64);
10719: 	// lwz r5,0(r30)
10720: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10721: 	// lwz r4,100(r1)
10722: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
10723: 	// lwz r3,84(r1)
10724: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
10725: 	// bl 0x82377e78
10726: 	ctx.lr = 0x82240D50;
10727: 	sub_82377E78(ctx, base);
10728: loc_82240D50:
10729: 	// stw r28,0(r30)
10730: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r28.u32);
10731: loc_82240D54:
10732: 	// addis r30,r31,1
10733: 	ctx.r30.s64 = ctx.r31.s64 + 65536;
10734: 	// addi r30,r30,-3172
10735: 	ctx.r30.s64 = ctx.r30.s64 + -3172;
10736: 	// lwz r11,0(r30)
10737: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10738: 	// cmplwi cr6,r11,0
10739: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10740: 	// beq cr6,0x82240d94
10741: 	if (ctx.cr6.eq) goto loc_82240D94;
10742: 	// bl 0x82223348
10743: 	ctx.lr = 0x82240D6C;
10744: 	sub_82223348(ctx, base);
10745: 	// lwz r11,0(r30)
10746: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10747: 	// addi r10,r3,4120
10748: 	ctx.r10.s64 = ctx.r3.s64 + 4120;
10749: 	// cmplwi cr6,r11,8331
10750: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 8331, ctx.xer);
10751: 	// bge cr6,0x82240d90
10752: 	if (!ctx.cr6.lt) goto loc_82240D90;
10753: 	// add r11,r11,r10
10754: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
10755: 	// addi r10,r11,1000
10756: 	ctx.r10.s64 = ctx.r11.s64 + 1000;
10757: 	// lbz r10,1000(r11)
10758: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 1000);
10759: 	// ori r10,r10,1
10760: 	ctx.r10.u64 = ctx.r10.u64 | 1;
10761: 	// stb r10,1000(r11)
10762: 	REX_STORE_U8(ctx.r11.u32 + 1000, ctx.r10.u8);
10763: loc_82240D90:
10764: 	// stw r28,0(r30)
10765: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r28.u32);
10766: loc_82240D94:
10767: 	// lbz r11,466(r31)
10768: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 466);
10769: 	// cmplwi r11,0
CANDIDATE default/harmonyrecomp_recomp.1.cpp:16387 function=sub_82242F18 : // ori r10,r10,62360
--- CONTEXT 16352-16422 ---
16352: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
16353: 	// beq 0x82243234
16354: 	if (ctx.cr0.eq) goto loc_82243234;
16355: 	// cmplw cr6,r27,r28
16356: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, ctx.r28.u32, ctx.xer);
16357: 	// bge cr6,0x82243234
16358: 	if (!ctx.cr6.lt) goto loc_82243234;
16359: 	// lwz r11,192(r26)
16360: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 192);
16361: 	// cmplwi cr6,r11,0
16362: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16363: 	// beq cr6,0x82243234
16364: 	if (ctx.cr6.eq) goto loc_82243234;
16365: 	// lwz r11,28(r11)
16366: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
16367: 	// cmplwi cr6,r11,0
16368: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16369: 	// beq cr6,0x82243234
16370: 	if (ctx.cr6.eq) goto loc_82243234;
16371: 	// rlwinm r9,r11,18,14,29
16372: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 18) & 0x3FFFC;
16373: 	// addi r8,r29,-16008
16374: 	ctx.r8.s64 = ctx.r29.s64 + -16008;
16375: 	// clrlwi r10,r11,16
16376: 	ctx.r10.u64 = ctx.r11.u32 & 0xFFFF;
16377: 	// lwzx r11,r9,r8
16378: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r8.u32);
16379: 	// add. r11,r11,r10
16380: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
16381: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
16382: loc_82243224:
16383: 	// beq 0x82243234
16384: 	if (ctx.cr0.eq) goto loc_82243234;
16385: 	// lis r10,0
16386: 	ctx.r10.s64 = 0;
16387: 	// ori r10,r10,62360
16388: 	ctx.r10.u64 = ctx.r10.u64 | 62360;
16389: 	// stwx r11,r26,r10
16390: 	REX_STORE_U32(ctx.r26.u32 + ctx.r10.u32, ctx.r11.u32);
16391: loc_82243234:
16392: 	// addi r1,r1,176
16393: 	ctx.r1.s64 = ctx.r1.s64 + 176;
16394: 	// lfd f30,-80(r1)
16395: 	ctx.fpscr.disableFlushMode();
16396: 	ctx.f30.u64 = REX_LOAD_U64(ctx.r1.u32 + -80);
16397: 	// lfd f31,-72(r1)
16398: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -72);
16399: 	// b 0x827566fc
16400: 	__restgprlr_25(ctx, base);
16401: 	return;
16402: }
16403: 
16404: DEFINE_REX_FUNC(sub_82243248) {
16405: 	REX_FUNC_PROLOGUE();
16406: 	PPCRegister temp{};
16407: 	uint32_t ea{};
16408: 	// mflr r12
16409: 	ctx.r12.u64 = ctx.lr;
16410: 	// bl 0x827566b4
16411: 	ctx.lr = 0x82243250;
16412: 	__savegprlr_27(ctx, base);
16413: 	// stfd f31,-56(r1)
16414: 	ctx.fpscr.disableFlushMode();
16415: 	REX_STORE_U64(ctx.r1.u32 + -56, ctx.f31.u64);
16416: 	// stwu r1,-160(r1)
16417: 	ea = -160 + ctx.r1.u32;
16418: 	REX_STORE_U32(ea, ctx.r1.u32);
16419: 	ctx.r1.u32 = ea;
16420: 	// lis r11,-32240
16421: 	ctx.r11.s64 = -2112880640;
16422: 	// mr r30,r3
CANDIDATE default/harmonyrecomp_recomp.1.cpp:16778 function=sub_82243248 : // ori r11,r11,62364
--- CONTEXT 16743-16813 ---
16743: 	ctx.ctr.u64 = ctx.r11.u64;
16744: 	// bctrl 
16745: 	ctx.lr = 0x8224349C;
16746: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
16747: 	// mr r4,r31
16748: 	ctx.r4.u64 = ctx.r31.u64;
16749: 	// addi r3,r1,80
16750: 	ctx.r3.s64 = ctx.r1.s64 + 80;
16751: 	// bl 0x822328e8
16752: 	ctx.lr = 0x822434A8;
16753: 	sub_822328E8(ctx, base);
16754: 	// lwz r11,0(r3)
16755: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
16756: 	// cmpwi cr6,r11,-1
16757: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, -1, ctx.xer);
16758: 	// bne cr6,0x822434d0
16759: 	if (!ctx.cr6.eq) goto loc_822434D0;
16760: 	// lwz r11,0(r31)
16761: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
16762: 	// li r4,1
16763: 	ctx.r4.s64 = 1;
16764: 	// mr r3,r31
16765: 	ctx.r3.u64 = ctx.r31.u64;
16766: 	// lwz r11,0(r11)
16767: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
16768: 	// mtctr r11
16769: 	ctx.ctr.u64 = ctx.r11.u64;
16770: 	// bctrl 
16771: 	ctx.lr = 0x822434CC;
16772: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
16773: 	// b 0x822434dc
16774: 	goto loc_822434DC;
16775: loc_822434D0:
16776: 	// lis r11,0
16777: 	ctx.r11.s64 = 0;
16778: 	// ori r11,r11,62364
16779: 	ctx.r11.u64 = ctx.r11.u64 | 62364;
16780: 	// stwx r29,r30,r11
16781: 	REX_STORE_U32(ctx.r30.u32 + ctx.r11.u32, ctx.r29.u32);
16782: loc_822434DC:
16783: 	// addi r1,r1,160
16784: 	ctx.r1.s64 = ctx.r1.s64 + 160;
16785: 	// lfd f31,-56(r1)
16786: 	ctx.fpscr.disableFlushMode();
16787: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -56);
16788: 	// b 0x82756704
16789: 	__restgprlr_27(ctx, base);
16790: 	return;
16791: }
16792: 
16793: DEFINE_REX_FUNC(sub_822434E8) {
16794: 	REX_FUNC_PROLOGUE();
16795: 	PPCRegister temp{};
16796: 	// lwz r11,88(r3)
16797: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 88);
16798: 	// lis r10,-32226
16799: 	ctx.r10.s64 = -2111963136;
16800: 	// stw r11,0(r4)
16801: 	REX_STORE_U32(ctx.r4.u32 + 0, ctx.r11.u32);
16802: 	// lfs f0,-28872(r10)
16803: 	ctx.fpscr.disableFlushMode();
16804: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -28872);
16805: 	ctx.f0.f64 = double(temp.f32);
16806: 	// lwz r11,92(r3)
16807: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 92);
16808: 	// stw r11,4(r4)
16809: 	REX_STORE_U32(ctx.r4.u32 + 4, ctx.r11.u32);
16810: 	// stfs f0,0(r5)
16811: 	temp.f32 = float(ctx.f0.f64);
16812: 	REX_STORE_U32(ctx.r5.u32 + 0, temp.u32);
16813: 	// blr 
--- DEFINITION sub_82247990 lines 27544-28050 ---
27544: DEFINE_REX_FUNC(sub_82247990) {
27545: 	REX_FUNC_PROLOGUE();
27546: 	PPCRegister temp{};
27547: 	uint32_t ea{};
27548: 	// mflr r12
27549: 	ctx.r12.u64 = ctx.lr;
27550: 	// bl 0x827566b0
27551: 	ctx.lr = 0x82247998;
27552: 	__savegprlr_26(ctx, base);
27553: 	// stfd f31,-64(r1)
27554: 	ctx.fpscr.disableFlushMode();
27555: 	REX_STORE_U64(ctx.r1.u32 + -64, ctx.f31.u64);
27556: 	// stwu r1,-160(r1)
27557: 	ea = -160 + ctx.r1.u32;
27558: 	REX_STORE_U32(ea, ctx.r1.u32);
27559: 	ctx.r1.u32 = ea;
27560: 	// mr r31,r3
27561: 	ctx.r31.u64 = ctx.r3.u64;
27562: 	// bl 0x8243f6d0
27563: 	ctx.lr = 0x822479A8;
27564: 	sub_8243F6D0(ctx, base);
27565: 	// lis r11,-32240
27566: 	ctx.r11.s64 = -2112880640;
27567: 	// clrlwi. r10,r3,24
27568: 	ctx.r10.u64 = ctx.r3.u32 & 0xFF;
27569: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
27570: 	// lfs f31,12484(r11)
27571: 	ctx.fpscr.disableFlushMode();
27572: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12484);
27573: 	ctx.f31.f64 = double(temp.f32);
27574: 	// li r27,1
27575: 	ctx.r27.s64 = 1;
27576: 	// beq 0x822479e8
27577: 	if (ctx.cr0.eq) goto loc_822479E8;
27578: 	// lbz r11,554(r31)
27579: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 554);
27580: 	// cmplwi r11,0
27581: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27582: 	// bne 0x822479e8
27583: 	if (!ctx.cr0.eq) goto loc_822479E8;
27584: 	// lhz r11,552(r31)
27585: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r31.u32 + 552);
27586: 	// cmplwi r11,0
27587: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27588: 	// beq 0x822479e8
27589: 	if (ctx.cr0.eq) goto loc_822479E8;
27590: 	// lbz r11,560(r31)
27591: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 560);
27592: 	// stfs f31,556(r31)
27593: 	temp.f32 = float(ctx.f31.f64);
27594: 	REX_STORE_U32(ctx.r31.u32 + 556, temp.u32);
27595: 	// stb r27,554(r31)
27596: 	REX_STORE_U8(ctx.r31.u32 + 554, ctx.r27.u8);
27597: 	// ori r11,r11,128
27598: 	ctx.r11.u64 = ctx.r11.u64 | 128;
27599: 	// stb r11,560(r31)
27600: 	REX_STORE_U8(ctx.r31.u32 + 560, ctx.r11.u8);
27601: loc_822479E8:
27602: 	// lwz r11,548(r31)
27603: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 548);
27604: 	// cmpwi cr6,r11,-1
27605: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, -1, ctx.xer);
27606: 	// beq cr6,0x82247a48
27607: 	if (ctx.cr6.eq) goto loc_82247A48;
27608: 	// stw r11,80(r1)
27609: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
27610: 	// addi r3,r1,80
27611: 	ctx.r3.s64 = ctx.r1.s64 + 80;
27612: 	// bl 0x82232c78
27613: 	ctx.lr = 0x82247A00;
27614: 	sub_82232C78(ctx, base);
27615: 	// clrlwi. r11,r3,24
27616: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
27617: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27618: 	// bne 0x82247a48
27619: 	if (!ctx.cr0.eq) goto loc_82247A48;
27620: 	// lwz r11,548(r31)
27621: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 548);
27622: 	// addi r3,r1,80
27623: 	ctx.r3.s64 = ctx.r1.s64 + 80;
27624: 	// stw r11,80(r1)
27625: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
27626: 	// bl 0x82232ba0
27627: 	ctx.lr = 0x82247A18;
27628: 	sub_82232BA0(ctx, base);
27629: 	// cmplwi r3,0
27630: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
27631: 	// beq 0x82247a30
27632: 	if (ctx.cr0.eq) goto loc_82247A30;
27633: 	// lwz r11,0(r3)
27634: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27635: 	// lwz r11,20(r11)
27636: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 20);
27637: 	// mtctr r11
27638: 	ctx.ctr.u64 = ctx.r11.u64;
27639: 	// bctrl 
27640: 	ctx.lr = 0x82247A30;
27641: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27642: loc_82247A30:
27643: 	// lwz r11,548(r31)
27644: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 548);
27645: 	// addi r3,r1,80
27646: 	ctx.r3.s64 = ctx.r1.s64 + 80;
27647: 	// stw r11,80(r1)
27648: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r11.u32);
27649: 	// bl 0x822329c8
27650: 	ctx.lr = 0x82247A40;
27651: 	sub_822329C8(ctx, base);
27652: 	// li r11,-1
27653: 	ctx.r11.s64 = -1;
27654: 	// stw r11,548(r31)
27655: 	REX_STORE_U32(ctx.r31.u32 + 548, ctx.r11.u32);
27656: loc_82247A48:
27657: 	// lbz r11,544(r31)
27658: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 544);
27659: 	// li r26,0
27660: 	ctx.r26.s64 = 0;
27661: 	// cmplwi r11,0
27662: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27663: 	// beq 0x82247b60
27664: 	if (ctx.cr0.eq) goto loc_82247B60;
27665: 	// stb r26,544(r31)
27666: 	REX_STORE_U8(ctx.r31.u32 + 544, ctx.r26.u8);
27667: 	// addi r30,r31,260
27668: 	ctx.r30.s64 = ctx.r31.s64 + 260;
27669: 	// lwz r11,268(r31)
27670: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 268);
27671: 	// mr r28,r26
27672: 	ctx.r28.u64 = ctx.r26.u64;
27673: 	// lwz r10,264(r31)
27674: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
27675: 	// subf r11,r10,r11
27676: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
27677: 	// srawi. r11,r11,2
27678: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
27679: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
27680: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27681: 	// beq 0x82247ae4
27682: 	if (ctx.cr0.eq) goto loc_82247AE4;
27683: 	// mr r29,r26
27684: 	ctx.r29.u64 = ctx.r26.u64;
27685: loc_82247A7C:
27686: 	// lwz r11,264(r31)
27687: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
27688: 	// lwzx r3,r29,r11
27689: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + ctx.r11.u32);
27690: 	// lwz r11,0(r3)
27691: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27692: 	// lwz r11,36(r11)
27693: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 36);
27694: 	// mtctr r11
27695: 	ctx.ctr.u64 = ctx.r11.u64;
27696: 	// bctrl 
27697: 	ctx.lr = 0x82247A94;
27698: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27699: 	// clrlwi. r11,r3,24
27700: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
27701: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27702: 	// beq 0x82247ac4
27703: 	if (ctx.cr0.eq) goto loc_82247AC4;
27704: 	// lwz r11,264(r31)
27705: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
27706: 	// li r4,0
27707: 	ctx.r4.s64 = 0;
27708: 	// lwzx r11,r29,r11
27709: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + ctx.r11.u32);
27710: 	// stw r27,76(r11)
27711: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r27.u32);
27712: 	// lwz r11,264(r31)
27713: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
27714: 	// lwzx r3,r29,r11
27715: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + ctx.r11.u32);
27716: 	// lwz r11,0(r3)
27717: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27718: 	// lwz r11,148(r11)
27719: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 148);
27720: 	// mtctr r11
27721: 	ctx.ctr.u64 = ctx.r11.u64;
27722: 	// bctrl 
27723: 	ctx.lr = 0x82247AC4;
27724: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27725: loc_82247AC4:
27726: 	// lwz r11,8(r30)
27727: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
27728: 	// addi r28,r28,1
27729: 	ctx.r28.s64 = ctx.r28.s64 + 1;
27730: 	// lwz r10,4(r30)
27731: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
27732: 	// addi r29,r29,4
27733: 	ctx.r29.s64 = ctx.r29.s64 + 4;
27734: 	// subf r11,r10,r11
27735: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
27736: 	// srawi r11,r11,2
27737: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
27738: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
27739: 	// cmplw cr6,r28,r11
27740: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r11.u32, ctx.xer);
27741: 	// blt cr6,0x82247a7c
27742: 	if (ctx.cr6.lt) goto loc_82247A7C;
27743: loc_82247AE4:
27744: 	// lwz r11,252(r31)
27745: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 252);
27746: 	// addi r30,r31,244
27747: 	ctx.r30.s64 = ctx.r31.s64 + 244;
27748: 	// lwz r10,248(r31)
27749: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
27750: 	// mr r28,r26
27751: 	ctx.r28.u64 = ctx.r26.u64;
27752: 	// subf r11,r10,r11
27753: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
27754: 	// srawi. r11,r11,2
27755: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
27756: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
27757: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27758: 	// beq 0x82247b60
27759: 	if (ctx.cr0.eq) goto loc_82247B60;
27760: 	// mr r29,r26
27761: 	ctx.r29.u64 = ctx.r26.u64;
27762: loc_82247B04:
27763: 	// lwz r11,248(r31)
27764: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
27765: 	// lwzx r3,r29,r11
27766: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + ctx.r11.u32);
27767: 	// lwz r11,0(r3)
27768: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27769: 	// lwz r11,36(r11)
27770: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 36);
27771: 	// mtctr r11
27772: 	ctx.ctr.u64 = ctx.r11.u64;
27773: 	// bctrl 
27774: 	ctx.lr = 0x82247B1C;
27775: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27776: 	// clrlwi. r11,r3,24
27777: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
27778: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27779: 	// beq 0x82247b40
27780: 	if (ctx.cr0.eq) goto loc_82247B40;
27781: 	// lwz r11,248(r31)
27782: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
27783: 	// li r4,0
27784: 	ctx.r4.s64 = 0;
27785: 	// lwzx r3,r29,r11
27786: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + ctx.r11.u32);
27787: 	// lwz r11,0(r3)
27788: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27789: 	// lwz r11,148(r11)
27790: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 148);
27791: 	// mtctr r11
27792: 	ctx.ctr.u64 = ctx.r11.u64;
27793: 	// bctrl 
27794: 	ctx.lr = 0x82247B40;
27795: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27796: loc_82247B40:
27797: 	// lwz r11,8(r30)
27798: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
27799: 	// addi r28,r28,1
27800: 	ctx.r28.s64 = ctx.r28.s64 + 1;
27801: 	// lwz r10,4(r30)
27802: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
27803: 	// addi r29,r29,4
27804: 	ctx.r29.s64 = ctx.r29.s64 + 4;
27805: 	// subf r11,r10,r11
27806: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
27807: 	// srawi r11,r11,2
27808: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
27809: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
27810: 	// cmplw cr6,r28,r11
27811: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r11.u32, ctx.xer);
27812: 	// blt cr6,0x82247b04
27813: 	if (ctx.cr6.lt) goto loc_82247B04;
27814: loc_82247B60:
27815: 	// stfs f31,528(r31)
27816: 	ctx.fpscr.disableFlushMode();
27817: 	temp.f32 = float(ctx.f31.f64);
27818: 	REX_STORE_U32(ctx.r31.u32 + 528, temp.u32);
27819: 	// stb r26,524(r31)
27820: 	REX_STORE_U8(ctx.r31.u32 + 524, ctx.r26.u8);
27821: 	// stfs f31,532(r31)
27822: 	temp.f32 = float(ctx.f31.f64);
27823: 	REX_STORE_U32(ctx.r31.u32 + 532, temp.u32);
27824: 	// stb r26,536(r31)
27825: 	REX_STORE_U8(ctx.r31.u32 + 536, ctx.r26.u8);
27826: 	// stfs f31,540(r31)
27827: 	temp.f32 = float(ctx.f31.f64);
27828: 	REX_STORE_U32(ctx.r31.u32 + 540, temp.u32);
27829: 	// mr r3,r31
27830: 	ctx.r3.u64 = ctx.r31.u64;
27831: 	// bl 0x82242f18
27832: 	ctx.lr = 0x82247B7C;
27833: 	sub_82242F18(ctx, base);
27834: 	// mr r3,r31
27835: 	ctx.r3.u64 = ctx.r31.u64;
27836: 	// bl 0x82243248
27837: 	ctx.lr = 0x82247B84;
27838: 	sub_82243248(ctx, base);
27839: 	// lwz r11,192(r31)
27840: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 192);
27841: 	// cmplwi cr6,r11,0
27842: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27843: 	// beq cr6,0x82247bec
27844: 	if (ctx.cr6.eq) goto loc_82247BEC;
27845: 	// addis r11,r31,1
27846: 	ctx.r11.s64 = ctx.r31.s64 + 65536;
27847: 	// addi r11,r11,-3167
27848: 	ctx.r11.s64 = ctx.r11.s64 + -3167;
27849: 	// lbz r10,0(r11)
27850: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
27851: 	// cmplwi r10,0
27852: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
27853: 	// bne 0x82247bec
27854: 	if (!ctx.cr0.eq) goto loc_82247BEC;
27855: 	// stb r27,0(r11)
27856: 	REX_STORE_U8(ctx.r11.u32 + 0, ctx.r27.u8);
27857: 	// bl 0x82223348
27858: 	ctx.lr = 0x82247BAC;
27859: 	sub_82223348(ctx, base);
27860: 	// lwz r11,192(r31)
27861: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 192);
27862: 	// addi r30,r3,4120
27863: 	ctx.r30.s64 = ctx.r3.s64 + 4120;
27864: 	// addi r3,r11,80
27865: 	ctx.r3.s64 = ctx.r11.s64 + 80;
27866: 	// bl 0x8224b910
27867: 	ctx.lr = 0x82247BBC;
27868: 	sub_8224B910(ctx, base);
27869: 	// cmplwi cr6,r3,256
27870: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 256, ctx.xer);
27871: 	// bge cr6,0x82247bec
27872: 	if (!ctx.cr6.lt) goto loc_82247BEC;
27873: 	// addi r11,r3,3520
27874: 	ctx.r11.s64 = ctx.r3.s64 + 3520;
27875: 	// lis r10,15
27876: 	ctx.r10.s64 = 983040;
27877: 	// rlwinm r11,r11,2,0,29
27878: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
27879: 	// ori r9,r10,16959
27880: 	ctx.r9.u64 = ctx.r10.u64 | 16959;
27881: 	// lwzx r10,r11,r30
27882: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r30.u32);
27883: 	// addi r10,r10,1
27884: 	ctx.r10.s64 = ctx.r10.s64 + 1;
27885: 	// stwx r10,r11,r30
27886: 	REX_STORE_U32(ctx.r11.u32 + ctx.r30.u32, ctx.r10.u32);
27887: 	// cmplw cr6,r10,r9
27888: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
27889: 	// ble cr6,0x82247bec
27890: 	if (!ctx.cr6.gt) goto loc_82247BEC;
27891: 	// stwx r9,r11,r30
27892: 	REX_STORE_U32(ctx.r11.u32 + ctx.r30.u32, ctx.r9.u32);
27893: loc_82247BEC:
27894: 	// lbz r11,236(r31)
27895: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 236);
27896: 	// cmplwi r11,0
27897: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27898: 	// beq 0x82247cf0
27899: 	if (ctx.cr0.eq) goto loc_82247CF0;
27900: 	// lis r11,0
27901: 	ctx.r11.s64 = 0;
27902: 	// ori r11,r11,62368
27903: 	ctx.r11.u64 = ctx.r11.u64 | 62368;
27904: 	// lbzx r11,r31,r11
27905: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + ctx.r11.u32);
27906: 	// cmplwi r11,0
27907: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27908: 	// beq 0x82247cf0
27909: 	if (ctx.cr0.eq) goto loc_82247CF0;
27910: 	// lis r27,-32110
27911: 	ctx.r27.s64 = -2104360960;
27912: 	// lwz r8,-9880(r27)
27913: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r27.u32 + -9880);
27914: 	// cmplwi cr6,r8,0
27915: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, 0, ctx.xer);
27916: 	// beq cr6,0x82247c4c
27917: 	if (ctx.cr6.eq) goto loc_82247C4C;
27918: 	// li r11,6
27919: 	ctx.r11.s64 = 6;
27920: 	// lwz r10,20(r8)
27921: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r8.u32 + 20);
27922: 	// mr r9,r26
27923: 	ctx.r9.u64 = ctx.r26.u64;
27924: 	// mtctr r11
27925: 	ctx.ctr.u64 = ctx.r11.u64;
27926: loc_82247C2C:
27927: 	// lwz r11,0(r10)
27928: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
27929: 	// cmplwi cr6,r11,0
27930: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27931: 	// beq cr6,0x82247c3c
27932: 	if (ctx.cr6.eq) goto loc_82247C3C;
27933: 	// addi r9,r9,1
27934: 	ctx.r9.s64 = ctx.r9.s64 + 1;
27935: loc_82247C3C:
27936: 	// addi r10,r10,4
27937: 	ctx.r10.s64 = ctx.r10.s64 + 4;
27938: 	// bdnz 0x82247c2c
27939: 	--ctx.ctr.u64;
27940: 	if (ctx.ctr.u32 != 0) goto loc_82247C2C;
27941: 	// mr r28,r9
27942: 	ctx.r28.u64 = ctx.r9.u64;
27943: 	// b 0x82247c50
27944: 	goto loc_82247C50;
27945: loc_82247C4C:
27946: 	// mr r28,r26
27947: 	ctx.r28.u64 = ctx.r26.u64;
27948: loc_82247C50:
27949: 	// cmplwi cr6,r28,6
27950: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 6, ctx.xer);
27951: 	// blt cr6,0x82247cf0
27952: 	if (ctx.cr6.lt) goto loc_82247CF0;
27953: 	// cmplwi cr6,r8,0
27954: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, 0, ctx.xer);
27955: 	// bne cr6,0x82247c68
27956: 	if (!ctx.cr6.eq) goto loc_82247C68;
27957: 	// mr r11,r26
27958: 	ctx.r11.u64 = ctx.r26.u64;
27959: 	// b 0x82247cdc
27960: 	goto loc_82247CDC;
27961: loc_82247C68:
27962: 	// mr r30,r26
27963: 	ctx.r30.u64 = ctx.r26.u64;
27964: 	// mr r29,r26
27965: 	ctx.r29.u64 = ctx.r26.u64;
27966: loc_82247C70:
27967: 	// lwz r11,20(r8)
27968: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r8.u32 + 20);
27969: 	// lwzx r3,r11,r29
27970: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r29.u32);
27971: 	// cmplwi cr6,r3,0
27972: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
27973: 	// beq cr6,0x82247ccc
27974: 	if (ctx.cr6.eq) goto loc_82247CCC;
27975: 	// bl 0x8245cd58
27976: 	ctx.lr = 0x82247C84;
27977: 	sub_8245CD58(ctx, base);
27978: 	// mr. r31,r3
27979: 	ctx.r31.u64 = ctx.r3.u64;
27980: 	ctx.cr0.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
27981: 	// beq 0x82247ccc
27982: 	if (ctx.cr0.eq) goto loc_82247CCC;
27983: 	// lwz r3,2340(r31)
27984: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
27985: 	// lwz r11,0(r3)
27986: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27987: 	// lwz r11,156(r11)
27988: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
27989: 	// mtctr r11
27990: 	ctx.ctr.u64 = ctx.r11.u64;
27991: 	// bctrl 
27992: 	ctx.lr = 0x82247CA0;
27993: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27994: 	// clrlwi. r11,r3,24
27995: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
27996: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
27997: 	// bne 0x82247cc8
27998: 	if (!ctx.cr0.eq) goto loc_82247CC8;
27999: 	// lwz r3,2340(r31)
28000: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
28001: 	// lwz r11,0(r3)
28002: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
28003: 	// lwz r11,168(r11)
28004: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 168);
28005: 	// mtctr r11
28006: 	ctx.ctr.u64 = ctx.r11.u64;
28007: 	// bctrl 
28008: 	ctx.lr = 0x82247CBC;
28009: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
28010: 	// clrlwi. r11,r3,24
28011: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
28012: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
28013: 	// bne 0x82247cc8
28014: 	if (!ctx.cr0.eq) goto loc_82247CC8;
28015: 	// addi r30,r30,1
28016: 	ctx.r30.s64 = ctx.r30.s64 + 1;
28017: loc_82247CC8:
28018: 	// lwz r8,-9880(r27)
28019: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r27.u32 + -9880);
28020: loc_82247CCC:
28021: 	// addi r29,r29,4
28022: 	ctx.r29.s64 = ctx.r29.s64 + 4;
28023: 	// cmplwi cr6,r29,24
28024: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 24, ctx.xer);
28025: 	// blt cr6,0x82247c70
28026: 	if (ctx.cr6.lt) goto loc_82247C70;
28027: 	// mr r11,r30
28028: 	ctx.r11.u64 = ctx.r30.u64;
28029: loc_82247CDC:
28030: 	// subf r11,r11,r28
28031: 	ctx.r11.u64 = ctx.r28.u64 - ctx.r11.u64;
28032: 	// cmplwi cr6,r11,5
28033: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 5, ctx.xer);
28034: 	// blt cr6,0x82247cf0
28035: 	if (ctx.cr6.lt) goto loc_82247CF0;
28036: 	// li r3,8
28037: 	ctx.r3.s64 = 8;
28038: 	// bl 0x82227480
28039: 	ctx.lr = 0x82247CF0;
28040: 	sub_82227480(ctx, base);
28041: loc_82247CF0:
28042: 	// addi r1,r1,160
28043: 	ctx.r1.s64 = ctx.r1.s64 + 160;
28044: 	// lfd f31,-64(r1)
28045: 	ctx.fpscr.disableFlushMode();
28046: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -64);
28047: 	// b 0x82756700
28048: 	__restgprlr_26(ctx, base);
28049: 	return;
28050: }

=== SOURCE default/harmonyrecomp_recomp.10.cpp SHA-256 A938845176EA7359A2169081FCFA24CB79BDAD8AF9B00B21A17B751269215B77 ===

=== SOURCE default/harmonyrecomp_recomp.11.cpp SHA-256 AE2C5723030802BB165B51C6E4072972EBB74165C3C06B5936B358368B8CF1CA ===

=== SOURCE default/harmonyrecomp_recomp.12.cpp SHA-256 E5A9D2E1BE837EF2F1AC13CA0C7AC44B8EF35C50D28A8C5A8EBADCD44D1E0989 ===

=== SOURCE default/harmonyrecomp_recomp.13.cpp SHA-256 E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC ===
CANDIDATE default/harmonyrecomp_recomp.13.cpp:9697 function=sub_82378DE0 : // lfs f0,-3172(r9)
--- CONTEXT 9662-9732 ---
9662: 	if (ctx.cr0.eq) goto loc_82378E54;
9663: 	// stw r3,0(r11)
9664: 	REX_STORE_U32(ctx.r11.u32 + 0, ctx.r3.u32);
9665: loc_82378E54:
9666: 	// lis r11,-32226
9667: 	ctx.r11.s64 = -2111963136;
9668: 	// stw r3,32(r31)
9669: 	REX_STORE_U32(ctx.r31.u32 + 32, ctx.r3.u32);
9670: 	// lis r10,-32228
9671: 	ctx.r10.s64 = -2112094208;
9672: 	// stw r30,36(r31)
9673: 	REX_STORE_U32(ctx.r31.u32 + 36, ctx.r30.u32);
9674: 	// addi r9,r11,-30976
9675: 	ctx.r9.s64 = ctx.r11.s64 + -30976;
9676: 	// lfs f7,1908(r29)
9677: 	ctx.fpscr.disableFlushMode();
9678: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 1908);
9679: 	ctx.f7.f64 = double(temp.f32);
9680: 	// lis r8,-32113
9681: 	ctx.r8.s64 = -2104557568;
9682: 	// stfs f7,68(r31)
9683: 	temp.f32 = float(ctx.f7.f64);
9684: 	REX_STORE_U32(ctx.r31.u32 + 68, temp.u32);
9685: 	// lis r7,-32113
9686: 	ctx.r7.s64 = -2104557568;
9687: 	// addi r6,r10,-6328
9688: 	ctx.r6.s64 = ctx.r10.s64 + -6328;
9689: 	// lfs f6,-30976(r11)
9690: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -30976);
9691: 	ctx.f6.f64 = double(temp.f32);
9692: 	// lfs f8,-6328(r10)
9693: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -6328);
9694: 	ctx.f8.f64 = double(temp.f32);
9695: 	// mr r3,r31
9696: 	ctx.r3.u64 = ctx.r31.u64;
9697: 	// lfs f0,-3172(r9)
9698: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -3172);
9699: 	ctx.f0.f64 = double(temp.f32);
9700: 	// lfs f13,-8752(r9)
9701: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -8752);
9702: 	ctx.f13.f64 = double(temp.f32);
9703: 	// lfs f12,-3164(r9)
9704: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -3164);
9705: 	ctx.f12.f64 = double(temp.f32);
9706: 	// lfs f11,29752(r8)
9707: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 29752);
9708: 	ctx.f11.f64 = double(temp.f32);
9709: 	// lfs f10,29756(r7)
9710: 	temp.u32 = REX_LOAD_U32(ctx.r7.u32 + 29756);
9711: 	ctx.f10.f64 = double(temp.f32);
9712: 	// lfs f9,23800(r6)
9713: 	temp.u32 = REX_LOAD_U32(ctx.r6.u32 + 23800);
9714: 	ctx.f9.f64 = double(temp.f32);
9715: 	// stfs f0,40(r31)
9716: 	temp.f32 = float(ctx.f0.f64);
9717: 	REX_STORE_U32(ctx.r31.u32 + 40, temp.u32);
9718: 	// stfs f13,44(r31)
9719: 	temp.f32 = float(ctx.f13.f64);
9720: 	REX_STORE_U32(ctx.r31.u32 + 44, temp.u32);
9721: 	// stfs f12,48(r31)
9722: 	temp.f32 = float(ctx.f12.f64);
9723: 	REX_STORE_U32(ctx.r31.u32 + 48, temp.u32);
9724: 	// stfs f11,52(r31)
9725: 	temp.f32 = float(ctx.f11.f64);
9726: 	REX_STORE_U32(ctx.r31.u32 + 52, temp.u32);
9727: 	// stfs f10,56(r31)
9728: 	temp.f32 = float(ctx.f10.f64);
9729: 	REX_STORE_U32(ctx.r31.u32 + 56, temp.u32);
9730: 	// stfs f9,60(r31)
9731: 	temp.f32 = float(ctx.f9.f64);
9732: 	REX_STORE_U32(ctx.r31.u32 + 60, temp.u32);
CANDIDATE default/harmonyrecomp_recomp.13.cpp:11800 function=sub_82379A78 : // lfs f0,-3172(r9)
--- CONTEXT 11765-11835 ---
11765: loc_82379AF4:
11766: 	// lis r11,-32226
11767: 	ctx.r11.s64 = -2111963136;
11768: 	// stw r3,36(r31)
11769: 	REX_STORE_U32(ctx.r31.u32 + 36, ctx.r3.u32);
11770: 	// lis r10,-32228
11771: 	ctx.r10.s64 = -2112094208;
11772: 	// stw r30,40(r31)
11773: 	REX_STORE_U32(ctx.r31.u32 + 40, ctx.r30.u32);
11774: 	// addi r9,r11,-30976
11775: 	ctx.r9.s64 = ctx.r11.s64 + -30976;
11776: 	// lfs f7,1908(r29)
11777: 	ctx.fpscr.disableFlushMode();
11778: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 1908);
11779: 	ctx.f7.f64 = double(temp.f32);
11780: 	// addi r6,r10,-6328
11781: 	ctx.r6.s64 = ctx.r10.s64 + -6328;
11782: 	// stfs f7,72(r31)
11783: 	temp.f32 = float(ctx.f7.f64);
11784: 	REX_STORE_U32(ctx.r31.u32 + 72, temp.u32);
11785: 	// lis r8,-32113
11786: 	ctx.r8.s64 = -2104557568;
11787: 	// stfs f31,84(r31)
11788: 	temp.f32 = float(ctx.f31.f64);
11789: 	REX_STORE_U32(ctx.r31.u32 + 84, temp.u32);
11790: 	// lis r7,-32113
11791: 	ctx.r7.s64 = -2104557568;
11792: 	// lfs f6,-30976(r11)
11793: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -30976);
11794: 	ctx.f6.f64 = double(temp.f32);
11795: 	// li r11,5
11796: 	ctx.r11.s64 = 5;
11797: 	// lfs f8,-6328(r10)
11798: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -6328);
11799: 	ctx.f8.f64 = double(temp.f32);
11800: 	// lfs f0,-3172(r9)
11801: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -3172);
11802: 	ctx.f0.f64 = double(temp.f32);
11803: 	// lis r10,-32110
11804: 	ctx.r10.s64 = -2104360960;
11805: 	// lfs f13,-8752(r9)
11806: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -8752);
11807: 	ctx.f13.f64 = double(temp.f32);
11808: 	// stw r11,80(r31)
11809: 	REX_STORE_U32(ctx.r31.u32 + 80, ctx.r11.u32);
11810: 	// lfs f11,29816(r8)
11811: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 29816);
11812: 	ctx.f11.f64 = double(temp.f32);
11813: 	// lis r11,-32226
11814: 	ctx.r11.s64 = -2111963136;
11815: 	// lfs f10,29820(r7)
11816: 	temp.u32 = REX_LOAD_U32(ctx.r7.u32 + 29820);
11817: 	ctx.f10.f64 = double(temp.f32);
11818: 	// li r4,12
11819: 	ctx.r4.s64 = 12;
11820: 	// lfs f12,-3164(r9)
11821: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -3164);
11822: 	ctx.f12.f64 = double(temp.f32);
11823: 	// addi r3,r11,2968
11824: 	ctx.r3.s64 = ctx.r11.s64 + 2968;
11825: 	// lfs f9,23800(r6)
11826: 	temp.u32 = REX_LOAD_U32(ctx.r6.u32 + 23800);
11827: 	ctx.f9.f64 = double(temp.f32);
11828: 	// lwz r11,-12436(r10)
11829: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + -12436);
11830: 	// stfs f0,44(r31)
11831: 	temp.f32 = float(ctx.f0.f64);
11832: 	REX_STORE_U32(ctx.r31.u32 + 44, temp.u32);
11833: 	// stfs f13,48(r31)
11834: 	temp.f32 = float(ctx.f13.f64);
11835: 	REX_STORE_U32(ctx.r31.u32 + 48, temp.u32);

=== SOURCE default/harmonyrecomp_recomp.14.cpp SHA-256 73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C ===

=== SOURCE default/harmonyrecomp_recomp.15.cpp SHA-256 1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD ===

=== SOURCE default/harmonyrecomp_recomp.16.cpp SHA-256 54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8 ===

=== SOURCE default/harmonyrecomp_recomp.17.cpp SHA-256 8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD ===

=== SOURCE default/harmonyrecomp_recomp.18.cpp SHA-256 6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6 ===

=== SOURCE default/harmonyrecomp_recomp.19.cpp SHA-256 C66B944B4480BBA4D1D2CBB2EA735D70A4E05CC0BC498DC35F21B68A6219FFCA ===

=== SOURCE default/harmonyrecomp_recomp.2.cpp SHA-256 3776984A7A5CD926770BD1077F528767DCF6296E42509D3037FC72DB73432FA0 ===

=== SOURCE default/harmonyrecomp_recomp.20.cpp SHA-256 C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81 ===

=== SOURCE default/harmonyrecomp_recomp.21.cpp SHA-256 8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD ===
--- DEFINITION sub_8246EA48 lines 55660-55722 ---
55660: DEFINE_REX_FUNC(sub_8246EA48) {
55661: 	REX_FUNC_PROLOGUE();
55662: 	uint32_t ea{};
55663: 	// mflr r12
55664: 	ctx.r12.u64 = ctx.lr;
55665: 	// stw r12,-8(r1)
55666: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
55667: 	// stwu r1,-96(r1)
55668: 	ea = -96 + ctx.r1.u32;
55669: 	REX_STORE_U32(ea, ctx.r1.u32);
55670: 	ctx.r1.u32 = ea;
55671: 	// lis r11,-32110
55672: 	ctx.r11.s64 = -2104360960;
55673: 	// mr r5,r3
55674: 	ctx.r5.u64 = ctx.r3.u64;
55675: 	// lwz r11,-9836(r11)
55676: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
55677: 	// cmplwi cr6,r11,0
55678: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55679: 	// beq cr6,0x8246ea88
55680: 	if (ctx.cr6.eq) goto loc_8246EA88;
55681: 	// lwz r10,4(r11)
55682: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
55683: 	// cmplwi cr6,r10,0
55684: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
55685: 	// beq cr6,0x8246ea88
55686: 	if (ctx.cr6.eq) goto loc_8246EA88;
55687: 	// li r6,60
55688: 	ctx.r6.s64 = 60;
55689: 	// addi r4,r11,12
55690: 	ctx.r4.s64 = ctx.r11.s64 + 12;
55691: 	// mr r3,r10
55692: 	ctx.r3.u64 = ctx.r10.u64;
55693: 	// bl 0x8246d8e8
55694: 	ctx.lr = 0x8246EA84;
55695: 	sub_8246D8E8(ctx, base);
55696: 	// b 0x8246ea8c
55697: 	goto loc_8246EA8C;
55698: loc_8246EA88:
55699: 	// li r3,0
55700: 	ctx.r3.s64 = 0;
55701: loc_8246EA8C:
55702: 	// cmplwi cr6,r3,0
55703: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
55704: 	// beq cr6,0x8246ea9c
55705: 	if (ctx.cr6.eq) goto loc_8246EA9C;
55706: 	// lhz r3,12(r3)
55707: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 12);
55708: 	// b 0x8246eaa0
55709: 	goto loc_8246EAA0;
55710: loc_8246EA9C:
55711: 	// li r3,0
55712: 	ctx.r3.s64 = 0;
55713: loc_8246EAA0:
55714: 	// addi r1,r1,96
55715: 	ctx.r1.s64 = ctx.r1.s64 + 96;
55716: 	// lwz r12,-8(r1)
55717: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
55718: 	// mtlr r12
55719: 	ctx.lr = ctx.r12.u64;
55720: 	// blr 
55721: 	return;
55722: }

=== SOURCE default/harmonyrecomp_recomp.22.cpp SHA-256 BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47 ===

=== SOURCE default/harmonyrecomp_recomp.23.cpp SHA-256 10336D17D151424734569634069E2394C39C29A32082C4F431D05F5188395A01 ===

=== SOURCE default/harmonyrecomp_recomp.24.cpp SHA-256 77D5729CDEBDDCF9014B588F00D8AC3AE2872177493810705BC6D20EF83E92A8 ===

=== SOURCE default/harmonyrecomp_recomp.25.cpp SHA-256 6BE654A41D2AF5276A4102B0DDA38A84C8052F772AC3E55A402D4A06BB9B910B ===

=== SOURCE default/harmonyrecomp_recomp.26.cpp SHA-256 57896275D0397B4FC9EFC493A3616FDE91BFD5D8078950620A88121BFB1A1FE9 ===

=== SOURCE default/harmonyrecomp_recomp.27.cpp SHA-256 4B3C94D063EEBB48C1DDC3D275192169E3BBEBA42FEBDF8F39D2438AF4119826 ===

=== SOURCE default/harmonyrecomp_recomp.28.cpp SHA-256 9F5D516E08F3628C3B21F34AC56AC2293B76DA19723FAF4D2048A7252CD49578 ===

=== SOURCE default/harmonyrecomp_recomp.29.cpp SHA-256 7846C0A84FE5A2DB245042414CA2E2F54D325B9D8F2E63EEEDD087DD68828688 ===

=== SOURCE default/harmonyrecomp_recomp.3.cpp SHA-256 00B0612E10D529C3F51A2A4CCE8465EF0F9C91E91B218D60BD9AF1ECD670CBA9 ===
CANDIDATE default/harmonyrecomp_recomp.3.cpp:51000 function=sub_82288018 : // addi r11,r11,-3172
--- CONTEXT 50965-51035 ---
50965: 	ctx.r31.s64 = ctx.r28.s64 + 244;
50966: 	// stbx r20,r28,r11
50967: 	REX_STORE_U8(ctx.r28.u32 + ctx.r11.u32, ctx.r20.u8);
50968: 	// lwz r11,248(r28)
50969: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 248);
50970: 	// lwz r10,252(r28)
50971: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 252);
50972: 	// subf r11,r11,r10
50973: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
50974: 	// srawi. r11,r11,2
50975: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
50976: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
50977: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
50978: 	// beq 0x822884a8
50979: 	if (ctx.cr0.eq) goto loc_822884A8;
50980: 	// lwz r11,248(r28)
50981: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 248);
50982: 	// li r4,0
50983: 	ctx.r4.s64 = 0;
50984: 	// lwz r3,0(r11)
50985: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
50986: 	// lwz r11,0(r3)
50987: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
50988: 	// lwz r11,32(r11)
50989: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 32);
50990: 	// mtctr r11
50991: 	ctx.ctr.u64 = ctx.r11.u64;
50992: 	// bctrl 
50993: 	ctx.lr = 0x822884A8;
50994: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
50995: loc_822884A8:
50996: 	// li r10,3
50997: 	ctx.r10.s64 = 3;
50998: 	// addis r11,r28,1
50999: 	ctx.r11.s64 = ctx.r28.s64 + 65536;
51000: 	// addi r11,r11,-3172
51001: 	ctx.r11.s64 = ctx.r11.s64 + -3172;
51002: 	// mtctr r10
51003: 	ctx.ctr.u64 = ctx.r10.u64;
51004: loc_822884B8:
51005: 	// ld r10,32(r11)
51006: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r11.u32 + 32);
51007: 	// stdu r10,40(r11)
51008: 	ea = 40 + ctx.r11.u32;
51009: 	REX_STORE_U64(ea, ctx.r10.u64);
51010: 	ctx.r11.u32 = ea;
51011: 	// bdnz 0x822884b8
51012: 	--ctx.ctr.u64;
51013: 	if (ctx.ctr.u32 != 0) goto loc_822884B8;
51014: 	// lis r11,0
51015: 	ctx.r11.s64 = 0;
51016: 	// ori r11,r11,63160
51017: 	ctx.r11.u64 = ctx.r11.u64 | 63160;
51018: 	// stbx r20,r28,r11
51019: 	REX_STORE_U8(ctx.r28.u32 + ctx.r11.u32, ctx.r20.u8);
51020: 	// lwz r11,8(r31)
51021: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
51022: 	// lwz r10,4(r31)
51023: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
51024: 	// subf r11,r10,r11
51025: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
51026: 	// srawi r11,r11,2
51027: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
51028: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
51029: 	// cmplwi cr6,r11,2
51030: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 2, ctx.xer);
51031: 	// ble cr6,0x82288504
51032: 	if (!ctx.cr6.gt) goto loc_82288504;
51033: 	// lwz r11,248(r28)
51034: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 248);
51035: 	// li r4,1

=== SOURCE default/harmonyrecomp_recomp.30.cpp SHA-256 82964FD104FA848E73C7A488A3B51757A66DFA34F5682E27978EDD3E17BB9E17 ===

=== SOURCE default/harmonyrecomp_recomp.31.cpp SHA-256 01363A460E46348AF4719A0CE0C8783EDFA40DD37FB88C9E80A909B47EB0B48A ===

=== SOURCE default/harmonyrecomp_recomp.32.cpp SHA-256 8D323CC30231A20B3948B348147E3EE0266B8B533C8EE6F5FF8D9918D814E48E ===

=== SOURCE default/harmonyrecomp_recomp.33.cpp SHA-256 02630488898607FF7902774EF40FBDCBDB5FEF2ED2B002EF06D07252190901DD ===

=== SOURCE default/harmonyrecomp_recomp.34.cpp SHA-256 DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F ===

=== SOURCE default/harmonyrecomp_recomp.35.cpp SHA-256 264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64 ===

=== SOURCE default/harmonyrecomp_recomp.36.cpp SHA-256 02BA875925D569A52F9C1009D8613A2C7E7FB38B84DEEDBB51F5907E86DB9BC0 ===

=== SOURCE default/harmonyrecomp_recomp.37.cpp SHA-256 5945D373E3A48F3BB03FF04DE9A38070BBABE357BE7504006595CE36EA843941 ===

=== SOURCE default/harmonyrecomp_recomp.38.cpp SHA-256 9A1CBFA00838D62777AF8EA329A42403B9C5FE509E976732B2F287350D1FD270 ===

=== SOURCE default/harmonyrecomp_recomp.39.cpp SHA-256 FB5B4A5C5FC551B6BB24C3ABFACFCF3C3E339763E2804043B4CF5EA02EC56B18 ===

=== SOURCE default/harmonyrecomp_recomp.4.cpp SHA-256 CF372DA23DA98D82BAA2D697BFFC8A02D308F984B6B0B6128694BD6CC5D476D2 ===

=== SOURCE default/harmonyrecomp_recomp.40.cpp SHA-256 95AE23059BC3441070D7329FB0E577F513865AC87B3ED03C00A778F6337BD943 ===

=== SOURCE default/harmonyrecomp_recomp.41.cpp SHA-256 A9130CEAE4DF387C090C2FC35D92717F5B9E203384D58C388AB2814D22AE3121 ===

=== SOURCE default/harmonyrecomp_recomp.42.cpp SHA-256 36E2E1DDCF2D330FCBFC611E5BEF076876A3B9180AD1F2648D687CFE77DAE288 ===

=== SOURCE default/harmonyrecomp_recomp.43.cpp SHA-256 E63DF6B8C94E6E5EDA5EAFA03407240FDC9B775BE5A0A903D724F270C890C77C ===

=== SOURCE default/harmonyrecomp_recomp.44.cpp SHA-256 E28D5BB326D8E847859AD5C82CF792253CFC876847B343FB98628058A74F412A ===

=== SOURCE default/harmonyrecomp_recomp.45.cpp SHA-256 7745F7A0730D930C9BDFE1F9CA816AE5F8390043C22347D5C3D8C8A4C1A45396 ===

=== SOURCE default/harmonyrecomp_recomp.46.cpp SHA-256 FB02F92CD101B7DD4B95DEEFF6C91AF6FD5D5A97ADC8ED4F80BE38E83634C4C9 ===

=== SOURCE default/harmonyrecomp_recomp.47.cpp SHA-256 7BF9059F9869464DCF1BF7CE2773DE856FD352C1EDFB774F4861F6A869ED047D ===

=== SOURCE default/harmonyrecomp_recomp.48.cpp SHA-256 C3FC318CB45C12FAFD220DAB550794762A837ED7ADE02E56EC1A9742D93C4758 ===

=== SOURCE default/harmonyrecomp_recomp.49.cpp SHA-256 43DD25C201C02BB0A21BE2167F55CC7C47BC1489067F8BDA51DEF0E76592678C ===

=== SOURCE default/harmonyrecomp_recomp.5.cpp SHA-256 4B05DE70285BC93DE6938289260C13ACF37B812B22DE4A2A5E457DCD70069258 ===

=== SOURCE default/harmonyrecomp_recomp.50.cpp SHA-256 7AF8FDF4208E99B58D5F81CFDDC7AD5271F4BBD2D1B07C1B92672261459B11B3 ===

=== SOURCE default/harmonyrecomp_recomp.51.cpp SHA-256 84E7CFE075785412D92726E05321C3FA691FF9DE34F056CD7A33751F1ED6CD13 ===

=== SOURCE default/harmonyrecomp_recomp.52.cpp SHA-256 81E81DFA876ADFF2F2C43C58D0966A43D2B1B3AA596A373AD473562426605DCD ===

=== SOURCE default/harmonyrecomp_recomp.53.cpp SHA-256 1068A65828E871A4261420910ED29E27552928CF92C206B7894B0BAA374D9F0C ===

=== SOURCE default/harmonyrecomp_recomp.54.cpp SHA-256 548E40722183CAD3D8F8A0BB3ED1A19E39D6F5B041E1A83784507B33AA2DAFF8 ===
CANDIDATE default/harmonyrecomp_recomp.54.cpp:70602 function=sub_827D26D0 : // stfs f0,-3176(r9)
--- CONTEXT 70584-70637 ---
70584: DEFINE_REX_FUNC(sub_827D26D0) {
70585: 	REX_FUNC_PROLOGUE();
70586: 	PPCRegister temp{};
70587: 	// lis r11,-32113
70588: 	ctx.r11.s64 = -2104557568;
70589: 	// lis r10,-32226
70590: 	ctx.r10.s64 = -2111963136;
70591: 	// lis r9,-32110
70592: 	ctx.r9.s64 = -2104360960;
70593: 	// lfs f0,24588(r11)
70594: 	ctx.fpscr.disableFlushMode();
70595: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 24588);
70596: 	ctx.f0.f64 = double(temp.f32);
70597: 	// lfs f13,-15112(r10)
70598: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -15112);
70599: 	ctx.f13.f64 = double(temp.f32);
70600: 	// fadds f0,f0,f13
70601: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
70602: 	// stfs f0,-3176(r9)
70603: 	temp.f32 = float(ctx.f0.f64);
70604: 	REX_STORE_U32(ctx.r9.u32 + -3176, temp.u32);
70605: 	// blr 
70606: 	return;
70607: }
70608: 
70609: DEFINE_REX_FUNC(sub_827D26F0) {
70610: 	REX_FUNC_PROLOGUE();
70611: 	PPCRegister temp{};
70612: 	// lis r11,-32110
70613: 	ctx.r11.s64 = -2104360960;
70614: 	// lis r10,-32226
70615: 	ctx.r10.s64 = -2111963136;
70616: 	// lis r9,-32110
70617: 	ctx.r9.s64 = -2104360960;
70618: 	// lfs f0,-3176(r11)
70619: 	ctx.fpscr.disableFlushMode();
70620: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -3176);
70621: 	ctx.f0.f64 = double(temp.f32);
70622: 	// lfs f13,-15112(r10)
70623: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -15112);
70624: 	ctx.f13.f64 = double(temp.f32);
70625: 	// fadds f0,f0,f13
70626: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
70627: 	// stfs f0,-3172(r9)
70628: 	temp.f32 = float(ctx.f0.f64);
70629: 	REX_STORE_U32(ctx.r9.u32 + -3172, temp.u32);
70630: 	// blr 
70631: 	return;
70632: }
70633: 
70634: DEFINE_REX_FUNC(sub_827D2710) {
70635: 	REX_FUNC_PROLOGUE();
70636: 	PPCRegister temp{};
70637: 	// lis r11,-32113
CANDIDATE default/harmonyrecomp_recomp.54.cpp:70618 function=sub_827D26F0 : // lfs f0,-3176(r11)
--- CONTEXT 70609-70653 ---
70609: DEFINE_REX_FUNC(sub_827D26F0) {
70610: 	REX_FUNC_PROLOGUE();
70611: 	PPCRegister temp{};
70612: 	// lis r11,-32110
70613: 	ctx.r11.s64 = -2104360960;
70614: 	// lis r10,-32226
70615: 	ctx.r10.s64 = -2111963136;
70616: 	// lis r9,-32110
70617: 	ctx.r9.s64 = -2104360960;
70618: 	// lfs f0,-3176(r11)
70619: 	ctx.fpscr.disableFlushMode();
70620: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -3176);
70621: 	ctx.f0.f64 = double(temp.f32);
70622: 	// lfs f13,-15112(r10)
70623: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -15112);
70624: 	ctx.f13.f64 = double(temp.f32);
70625: 	// fadds f0,f0,f13
70626: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
70627: 	// stfs f0,-3172(r9)
70628: 	temp.f32 = float(ctx.f0.f64);
70629: 	REX_STORE_U32(ctx.r9.u32 + -3172, temp.u32);
70630: 	// blr 
70631: 	return;
70632: }
70633: 
70634: DEFINE_REX_FUNC(sub_827D2710) {
70635: 	REX_FUNC_PROLOGUE();
70636: 	PPCRegister temp{};
70637: 	// lis r11,-32113
70638: 	ctx.r11.s64 = -2104557568;
70639: 	// lis r10,-32226
70640: 	ctx.r10.s64 = -2111963136;
70641: 	// lis r9,-32110
70642: 	ctx.r9.s64 = -2104360960;
70643: 	// lfs f0,24592(r11)
70644: 	ctx.fpscr.disableFlushMode();
70645: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 24592);
70646: 	ctx.f0.f64 = double(temp.f32);
70647: 	// lfs f13,-15112(r10)
70648: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -15112);
70649: 	ctx.f13.f64 = double(temp.f32);
70650: 	// fadds f0,f0,f13
70651: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
70652: 	// stfs f0,-3168(r9)
70653: 	temp.f32 = float(ctx.f0.f64);
CANDIDATE default/harmonyrecomp_recomp.54.cpp:70627 function=sub_827D26F0 : // stfs f0,-3172(r9)
--- CONTEXT 70609-70662 ---
70609: DEFINE_REX_FUNC(sub_827D26F0) {
70610: 	REX_FUNC_PROLOGUE();
70611: 	PPCRegister temp{};
70612: 	// lis r11,-32110
70613: 	ctx.r11.s64 = -2104360960;
70614: 	// lis r10,-32226
70615: 	ctx.r10.s64 = -2111963136;
70616: 	// lis r9,-32110
70617: 	ctx.r9.s64 = -2104360960;
70618: 	// lfs f0,-3176(r11)
70619: 	ctx.fpscr.disableFlushMode();
70620: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -3176);
70621: 	ctx.f0.f64 = double(temp.f32);
70622: 	// lfs f13,-15112(r10)
70623: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -15112);
70624: 	ctx.f13.f64 = double(temp.f32);
70625: 	// fadds f0,f0,f13
70626: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
70627: 	// stfs f0,-3172(r9)
70628: 	temp.f32 = float(ctx.f0.f64);
70629: 	REX_STORE_U32(ctx.r9.u32 + -3172, temp.u32);
70630: 	// blr 
70631: 	return;
70632: }
70633: 
70634: DEFINE_REX_FUNC(sub_827D2710) {
70635: 	REX_FUNC_PROLOGUE();
70636: 	PPCRegister temp{};
70637: 	// lis r11,-32113
70638: 	ctx.r11.s64 = -2104557568;
70639: 	// lis r10,-32226
70640: 	ctx.r10.s64 = -2111963136;
70641: 	// lis r9,-32110
70642: 	ctx.r9.s64 = -2104360960;
70643: 	// lfs f0,24592(r11)
70644: 	ctx.fpscr.disableFlushMode();
70645: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 24592);
70646: 	ctx.f0.f64 = double(temp.f32);
70647: 	// lfs f13,-15112(r10)
70648: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -15112);
70649: 	ctx.f13.f64 = double(temp.f32);
70650: 	// fadds f0,f0,f13
70651: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
70652: 	// stfs f0,-3168(r9)
70653: 	temp.f32 = float(ctx.f0.f64);
70654: 	REX_STORE_U32(ctx.r9.u32 + -3168, temp.u32);
70655: 	// blr 
70656: 	return;
70657: }
70658: 
70659: DEFINE_REX_FUNC(sub_827D2730) {
70660: 	REX_FUNC_PROLOGUE();
70661: 	PPCRegister temp{};
70662: 	// lis r11,-32110

=== SOURCE default/harmonyrecomp_recomp.55.cpp SHA-256 7C5CEC90D3B5201819C55E2A472B7B9C684BEE5B1F9344F652F2F65F5148D17B ===

=== SOURCE default/harmonyrecomp_recomp.56.cpp SHA-256 92E1432DFC643D63EB24063741E4022D726FC4E15BBB3F78E0B399CC935826B7 ===

=== SOURCE default/harmonyrecomp_recomp.57.cpp SHA-256 3C31E9F43E931AFA0D4BCA9D50C3F0C3B58BD9E41553074511C846FB6C6A7DC8 ===

=== SOURCE default/harmonyrecomp_recomp.58.cpp SHA-256 12F12C3B6C5C095D48018ACBBCFC9261B94C86E0515673CA4E92998DBE38028C ===

=== SOURCE default/harmonyrecomp_recomp.59.cpp SHA-256 6803E94086EFFA9FE635A52589AA17980DF9A4338AC2B3B14D4BC376E1CD6C50 ===

=== SOURCE default/harmonyrecomp_recomp.6.cpp SHA-256 8650C6DA97E4DAAF39A62BB539F006CFEC6D1546F272A276FCAE49E8FC1F7569 ===

=== SOURCE default/harmonyrecomp_recomp.60.cpp SHA-256 11A36A2AB4F4EBDBE02690FD99872244F1C4BB8CC7C87E6B4A653CD0DC1185EA ===
CANDIDATE default/harmonyrecomp_recomp.60.cpp:33221 function=sub_8285E118 : // stfs f0,-3176(r8)
--- CONTEXT 33198-33256 ---
33198: DEFINE_REX_FUNC(sub_8285E118) {
33199: 	REX_FUNC_PROLOGUE();
33200: 	PPCRegister temp{};
33201: 	// lis r11,-32112
33202: 	ctx.r11.s64 = -2104492032;
33203: 	// lis r10,-32240
33204: 	ctx.r10.s64 = -2112880640;
33205: 	// lis r9,-32109
33206: 	ctx.r9.s64 = -2104295424;
33207: 	// lis r8,-32109
33208: 	ctx.r8.s64 = -2104295424;
33209: 	// lfs f0,7424(r11)
33210: 	ctx.fpscr.disableFlushMode();
33211: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 7424);
33212: 	ctx.f0.f64 = double(temp.f32);
33213: 	// lfs f13,12484(r10)
33214: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 12484);
33215: 	ctx.f13.f64 = double(temp.f32);
33216: 	// lfs f12,-3280(r9)
33217: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -3280);
33218: 	ctx.f12.f64 = double(temp.f32);
33219: 	// fmadds f0,f0,f13,f12
33220: 	ctx.f0.f64 = double(float(std::fma(ctx.f0.f64, ctx.f13.f64, ctx.f12.f64)));
33221: 	// stfs f0,-3176(r8)
33222: 	temp.f32 = float(ctx.f0.f64);
33223: 	REX_STORE_U32(ctx.r8.u32 + -3176, temp.u32);
33224: 	// blr 
33225: 	return;
33226: }
33227: 
33228: DEFINE_REX_FUNC(sub_8285E140) {
33229: 	REX_FUNC_PROLOGUE();
33230: 	PPCRegister temp{};
33231: 	// lis r11,-32112
33232: 	ctx.r11.s64 = -2104492032;
33233: 	// lis r10,-32109
33234: 	ctx.r10.s64 = -2104295424;
33235: 	// lis r9,-32109
33236: 	ctx.r9.s64 = -2104295424;
33237: 	// lfs f0,7424(r11)
33238: 	ctx.fpscr.disableFlushMode();
33239: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 7424);
33240: 	ctx.f0.f64 = double(temp.f32);
33241: 	// lfs f13,-3280(r10)
33242: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -3280);
33243: 	ctx.f13.f64 = double(temp.f32);
33244: 	// fadds f0,f0,f13
33245: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
33246: 	// stfs f0,-3172(r9)
33247: 	temp.f32 = float(ctx.f0.f64);
33248: 	REX_STORE_U32(ctx.r9.u32 + -3172, temp.u32);
33249: 	// blr 
33250: 	return;
33251: }
33252: 
33253: DEFINE_REX_FUNC(sub_8285E160) {
33254: 	REX_FUNC_PROLOGUE();
33255: 	PPCRegister temp{};
33256: 	// lis r11,-32112
CANDIDATE default/harmonyrecomp_recomp.60.cpp:33246 function=sub_8285E140 : // stfs f0,-3172(r9)
--- CONTEXT 33228-33281 ---
33228: DEFINE_REX_FUNC(sub_8285E140) {
33229: 	REX_FUNC_PROLOGUE();
33230: 	PPCRegister temp{};
33231: 	// lis r11,-32112
33232: 	ctx.r11.s64 = -2104492032;
33233: 	// lis r10,-32109
33234: 	ctx.r10.s64 = -2104295424;
33235: 	// lis r9,-32109
33236: 	ctx.r9.s64 = -2104295424;
33237: 	// lfs f0,7424(r11)
33238: 	ctx.fpscr.disableFlushMode();
33239: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 7424);
33240: 	ctx.f0.f64 = double(temp.f32);
33241: 	// lfs f13,-3280(r10)
33242: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -3280);
33243: 	ctx.f13.f64 = double(temp.f32);
33244: 	// fadds f0,f0,f13
33245: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f13.f64));
33246: 	// stfs f0,-3172(r9)
33247: 	temp.f32 = float(ctx.f0.f64);
33248: 	REX_STORE_U32(ctx.r9.u32 + -3172, temp.u32);
33249: 	// blr 
33250: 	return;
33251: }
33252: 
33253: DEFINE_REX_FUNC(sub_8285E160) {
33254: 	REX_FUNC_PROLOGUE();
33255: 	PPCRegister temp{};
33256: 	// lis r11,-32112
33257: 	ctx.r11.s64 = -2104492032;
33258: 	// lis r10,-32226
33259: 	ctx.r10.s64 = -2111963136;
33260: 	// lis r9,-32109
33261: 	ctx.r9.s64 = -2104295424;
33262: 	// lis r8,-32109
33263: 	ctx.r8.s64 = -2104295424;
33264: 	// lfs f0,7424(r11)
33265: 	ctx.fpscr.disableFlushMode();
33266: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 7424);
33267: 	ctx.f0.f64 = double(temp.f32);
33268: 	// lfs f13,-28872(r10)
33269: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -28872);
33270: 	ctx.f13.f64 = double(temp.f32);
33271: 	// lfs f12,-3280(r9)
33272: 	temp.u32 = REX_LOAD_U32(ctx.r9.u32 + -3280);
33273: 	ctx.f12.f64 = double(temp.f32);
33274: 	// fmadds f0,f0,f13,f12
33275: 	ctx.f0.f64 = double(float(std::fma(ctx.f0.f64, ctx.f13.f64, ctx.f12.f64)));
33276: 	// stfs f0,-3168(r8)
33277: 	temp.f32 = float(ctx.f0.f64);
33278: 	REX_STORE_U32(ctx.r8.u32 + -3168, temp.u32);
33279: 	// blr 
33280: 	return;
33281: }

=== SOURCE default/harmonyrecomp_recomp.61.cpp SHA-256 4DE10BF35E8FEE2EDE5464D15AA5613D02487C55DFB867286116C6D924415F27 ===

=== SOURCE default/harmonyrecomp_recomp.62.cpp SHA-256 AC678D839F378306749A07CA66E7ECF269B69234F75E57E1688C3FA7685A0BF0 ===

=== SOURCE default/harmonyrecomp_recomp.63.cpp SHA-256 AFE3AAC9A8D6D3152EAB41E0157971883AAEF0AEDB722CFBBCBCE03EB2F65603 ===

=== SOURCE default/harmonyrecomp_recomp.64.cpp SHA-256 8966181EF1197D9544AB293F782208105CCF8C7C41CCB86FCCB5DE0093B611ED ===

=== SOURCE default/harmonyrecomp_recomp.65.cpp SHA-256 FEBB18FE91838D682D7A1377965183863EDEB9AEE2BF7DB913304228994F79F9 ===

=== SOURCE default/harmonyrecomp_recomp.7.cpp SHA-256 74196838C75C43F71EBD74065555F8CE6B119502E15EFE21A4A8C0066BB6801F ===

=== SOURCE default/harmonyrecomp_recomp.8.cpp SHA-256 3EE19708BE912746E059DA3FEE58321D5279C012284232EFA5FC41AE7CC34A86 ===

=== SOURCE default/harmonyrecomp_recomp.9.cpp SHA-256 2742AB8CC71B27DDA65788C38873946D6B2B7191789AEE623EDC9B4BDF4731ED ===

=== SUMMARY ===
sub_82247990 definitions: 1
sub_8246EA48 definitions: 1
Literal candidates: 14; contexts printed: 14
Warnings: 0
```
<!-- REPORT-IDENTIFIERS-END -->

## Initializer report

Original project filename: `drop-object-initializer-e2fe6d85e18f4384af3bfcad13b0f7b1.txt`  
Project-export SHA-256: `9DD919BC1E53FBCC99A83440B6F03842605C72B8C1D046120C5ED275F58588AD`  
Original length: 46522 bytes; UTF-8 without BOM; 1143 CRLF and 67 LF line endings.

<!-- REPORT-INITIALIZER-BEGIN -->
```text
READ-ONLY TRACE: CANDIDATE RESULT OBJECT INITIALIZER AND HANDLE HELPERS
Writes only this new report under Research; no game, save, mod, source, SDK or settings files are modified.
Static generated source only. Local paths may reveal personal information. No runtime behavior, binary equivalence, item/soul identity or patch safety is proven.
Scope: numbered default generated C++ files only. Indirect calls, other modules and unnumbered files are omitted.
Definitions: sub_82373940, sub_825BEAE8, sub_823781F8
Direct caller scan uses PPC comment bl/b; contexts are capped and can cross branches or function boundaries.
Root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated; files: 66; definition cap: 12000; contexts per target: 12

=== SOURCE default/harmonyrecomp_recomp.0.cpp SHA-256 910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5 ===

=== SOURCE default/harmonyrecomp_recomp.1.cpp SHA-256 C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128 ===
CALL default/harmonyrecomp_recomp.1.cpp:8018 function=sub_8223FBB0 : // bl 0x825beae8
--- CONTEXT 7997-8042 ---
7997: DEFINE_REX_FUNC(sub_8223FBB0) {
7998: 	REX_FUNC_PROLOGUE();
7999: 	PPCRegister temp{};
8000: 	uint32_t ea{};
8001: 	// mflr r12
8002: 	ctx.r12.u64 = ctx.lr;
8003: 	// bl 0x827566a8
8004: 	ctx.lr = 0x8223FBB8;
8005: 	__savegprlr_24(ctx, base);
8006: 	// stwu r1,-192(r1)
8007: 	ea = -192 + ctx.r1.u32;
8008: 	REX_STORE_U32(ea, ctx.r1.u32);
8009: 	ctx.r1.u32 = ea;
8010: 	// lis r27,-32110
8011: 	ctx.r27.s64 = -2104360960;
8012: 	// mr r31,r3
8013: 	ctx.r31.u64 = ctx.r3.u64;
8014: 	// mr r29,r4
8015: 	ctx.r29.u64 = ctx.r4.u64;
8016: 	// lwz r3,-9744(r27)
8017: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + -9744);
8018: 	// bl 0x825beae8
8019: 	ctx.lr = 0x8223FBD0;
8020: 	sub_825BEAE8(ctx, base);
8021: 	// mr r4,r3
8022: 	ctx.r4.u64 = ctx.r3.u64;
8023: 	// mr r3,r31
8024: 	ctx.r3.u64 = ctx.r31.u64;
8025: 	// lis r5,2
8026: 	ctx.r5.s64 = 131072;
8027: 	// bl 0x825bd588
8028: 	ctx.lr = 0x8223FBE0;
8029: 	sub_825BD588(ctx, base);
8030: 	// lis r11,-32226
8031: 	ctx.r11.s64 = -2111963136;
8032: 	// li r30,0
8033: 	ctx.r30.s64 = 0;
8034: 	// stw r29,48(r31)
8035: 	REX_STORE_U32(ctx.r31.u32 + 48, ctx.r29.u32);
8036: 	// addi r11,r11,5376
8037: 	ctx.r11.s64 = ctx.r11.s64 + 5376;
8038: 	// stw r30,44(r31)
8039: 	REX_STORE_U32(ctx.r31.u32 + 44, ctx.r30.u32);
8040: 	// li r5,0
8041: 	ctx.r5.s64 = 0;
8042: 	// stw r11,0(r31)
CALL default/harmonyrecomp_recomp.1.cpp:32240 function=sub_82249798 : // bl 0x825beae8
--- CONTEXT 32222-32264 ---
32222: DEFINE_REX_FUNC(sub_82249798) {
32223: 	REX_FUNC_PROLOGUE();
32224: 	uint32_t ea{};
32225: 	// mflr r12
32226: 	ctx.r12.u64 = ctx.lr;
32227: 	// bl 0x827566bc
32228: 	ctx.lr = 0x822497A0;
32229: 	__savegprlr_29(ctx, base);
32230: 	// stwu r1,-112(r1)
32231: 	ea = -112 + ctx.r1.u32;
32232: 	REX_STORE_U32(ea, ctx.r1.u32);
32233: 	ctx.r1.u32 = ea;
32234: 	// lis r29,-32110
32235: 	ctx.r29.s64 = -2104360960;
32236: 	// mr r31,r3
32237: 	ctx.r31.u64 = ctx.r3.u64;
32238: 	// lwz r3,-9744(r29)
32239: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + -9744);
32240: 	// bl 0x825beae8
32241: 	ctx.lr = 0x822497B4;
32242: 	sub_825BEAE8(ctx, base);
32243: 	// mr r4,r3
32244: 	ctx.r4.u64 = ctx.r3.u64;
32245: 	// mr r3,r31
32246: 	ctx.r3.u64 = ctx.r31.u64;
32247: 	// lis r5,2
32248: 	ctx.r5.s64 = 131072;
32249: 	// bl 0x825bd588
32250: 	ctx.lr = 0x822497C4;
32251: 	sub_825BD588(ctx, base);
32252: 	// lis r10,-32226
32253: 	ctx.r10.s64 = -2111963136;
32254: 	// li r11,0
32255: 	ctx.r11.s64 = 0;
32256: 	// addi r10,r10,5552
32257: 	ctx.r10.s64 = ctx.r10.s64 + 5552;
32258: 	// addi r30,r31,44
32259: 	ctx.r30.s64 = ctx.r31.s64 + 44;
32260: 	// stw r10,0(r31)
32261: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r10.u32);
32262: 	// mr r10,r11
32263: 	ctx.r10.u64 = ctx.r11.u64;
32264: loc_822497DC:

=== SOURCE default/harmonyrecomp_recomp.10.cpp SHA-256 A938845176EA7359A2169081FCFA24CB79BDAD8AF9B00B21A17B751269215B77 ===

=== SOURCE default/harmonyrecomp_recomp.11.cpp SHA-256 AE2C5723030802BB165B51C6E4072972EBB74165C3C06B5936B358368B8CF1CA ===

=== SOURCE default/harmonyrecomp_recomp.12.cpp SHA-256 E5A9D2E1BE837EF2F1AC13CA0C7AC44B8EF35C50D28A8C5A8EBADCD44D1E0989 ===
--- DEFINITION sub_82373940 lines 60530-60844 ---
60530: DEFINE_REX_FUNC(sub_82373940) {
60531: 	REX_FUNC_PROLOGUE();
60532: 	PPCRegister temp{};
60533: 	uint32_t ea{};
60534: 	// mflr r12
60535: 	ctx.r12.u64 = ctx.lr;
60536: 	// bl 0x827566b4
60537: 	ctx.lr = 0x82373948;
60538: 	__savegprlr_27(ctx, base);
60539: 	// stwu r1,-128(r1)
60540: 	ea = -128 + ctx.r1.u32;
60541: 	REX_STORE_U32(ea, ctx.r1.u32);
60542: 	ctx.r1.u32 = ea;
60543: 	// mr r30,r4
60544: 	ctx.r30.u64 = ctx.r4.u64;
60545: 	// mr r4,r5
60546: 	ctx.r4.u64 = ctx.r5.u64;
60547: 	// lis r5,1
60548: 	ctx.r5.s64 = 65536;
60549: 	// mr r31,r3
60550: 	ctx.r31.u64 = ctx.r3.u64;
60551: 	// mr r29,r6
60552: 	ctx.r29.u64 = ctx.r6.u64;
60553: 	// mr r28,r7
60554: 	ctx.r28.u64 = ctx.r7.u64;
60555: 	// mr r27,r8
60556: 	ctx.r27.u64 = ctx.r8.u64;
60557: 	// bl 0x825bd588
60558: 	ctx.lr = 0x8237396C;
60559: 	sub_825BD588(ctx, base);
60560: 	// lis r10,-32240
60561: 	ctx.r10.s64 = -2112880640;
60562: 	// stw r29,64(r31)
60563: 	REX_STORE_U32(ctx.r31.u32 + 64, ctx.r29.u32);
60564: 	// lis r9,-32226
60565: 	ctx.r9.s64 = -2111963136;
60566: 	// stw r30,44(r31)
60567: 	REX_STORE_U32(ctx.r31.u32 + 44, ctx.r30.u32);
60568: 	// addi r8,r10,12252
60569: 	ctx.r8.s64 = ctx.r10.s64 + 12252;
60570: 	// stw r27,48(r31)
60571: 	REX_STORE_U32(ctx.r31.u32 + 48, ctx.r27.u32);
60572: 	// li r11,0
60573: 	ctx.r11.s64 = 0;
60574: 	// addi r9,r9,22432
60575: 	ctx.r9.s64 = ctx.r9.s64 + 22432;
60576: 	// lfs f13,12252(r10)
60577: 	ctx.fpscr.disableFlushMode();
60578: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 12252);
60579: 	ctx.f13.f64 = double(temp.f32);
60580: 	// lis r10,-32225
60581: 	ctx.r10.s64 = -2111897600;
60582: 	// stw r9,0(r31)
60583: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r9.u32);
60584: 	// lis r7,-32226
60585: 	ctx.r7.s64 = -2111963136;
60586: 	// lfs f0,232(r8)
60587: 	temp.u32 = REX_LOAD_U32(ctx.r8.u32 + 232);
60588: 	ctx.f0.f64 = double(temp.f32);
60589: 	// stw r11,52(r31)
60590: 	REX_STORE_U32(ctx.r31.u32 + 52, ctx.r11.u32);
60591: 	// stfs f0,56(r31)
60592: 	temp.f32 = float(ctx.f0.f64);
60593: 	REX_STORE_U32(ctx.r31.u32 + 56, temp.u32);
60594: 	// addi r3,r10,-25044
60595: 	ctx.r3.s64 = ctx.r10.s64 + -25044;
60596: 	// lis r6,-32109
60597: 	ctx.r6.s64 = -2104295424;
60598: 	// addi r7,r7,4288
60599: 	ctx.r7.s64 = ctx.r7.s64 + 4288;
60600: 	// li r5,1
60601: 	ctx.r5.s64 = 1;
60602: 	// lis r4,-32109
60603: 	ctx.r4.s64 = -2104295424;
60604: 	// lis r9,-32227
60605: 	ctx.r9.s64 = -2112028672;
60606: 	// li r29,-1
60607: 	ctx.r29.s64 = -1;
60608: 	// addi r30,r9,18552
60609: 	ctx.r30.s64 = ctx.r9.s64 + 18552;
60610: 	// mr r9,r11
60611: 	ctx.r9.u64 = ctx.r11.u64;
60612: 	// addi r8,r30,4
60613: 	ctx.r8.s64 = ctx.r30.s64 + 4;
60614: 	// lwz r10,0(r28)
60615: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
60616: 	// stw r10,80(r31)
60617: 	REX_STORE_U32(ctx.r31.u32 + 80, ctx.r10.u32);
60618: 	// lwz r10,4(r28)
60619: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
60620: 	// stw r10,84(r31)
60621: 	REX_STORE_U32(ctx.r31.u32 + 84, ctx.r10.u32);
60622: 	// lwz r10,0(r28)
60623: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
60624: 	// stw r10,88(r31)
60625: 	REX_STORE_U32(ctx.r31.u32 + 88, ctx.r10.u32);
60626: 	// lwz r10,4(r28)
60627: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
60628: 	// stfs f0,96(r31)
60629: 	temp.f32 = float(ctx.f0.f64);
60630: 	REX_STORE_U32(ctx.r31.u32 + 96, temp.u32);
60631: 	// stw r10,92(r31)
60632: 	REX_STORE_U32(ctx.r31.u32 + 92, ctx.r10.u32);
60633: 	// stw r5,104(r31)
60634: 	REX_STORE_U32(ctx.r31.u32 + 104, ctx.r5.u32);
60635: 	// stw r7,100(r31)
60636: 	REX_STORE_U32(ctx.r31.u32 + 100, ctx.r7.u32);
60637: 	// ld r10,6848(r6)
60638: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r6.u32 + 6848);
60639: 	// std r10,108(r31)
60640: 	REX_STORE_U64(ctx.r31.u32 + 108, ctx.r10.u64);
60641: 	// ld r10,6520(r4)
60642: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r4.u32 + 6520);
60643: 	// std r10,116(r31)
60644: 	REX_STORE_U64(ctx.r31.u32 + 116, ctx.r10.u64);
60645: 	// stfs f13,132(r31)
60646: 	temp.f32 = float(ctx.f13.f64);
60647: 	REX_STORE_U32(ctx.r31.u32 + 132, temp.u32);
60648: 	// stfs f0,136(r31)
60649: 	temp.f32 = float(ctx.f0.f64);
60650: 	REX_STORE_U32(ctx.r31.u32 + 136, temp.u32);
60651: 	// stw r11,124(r31)
60652: 	REX_STORE_U32(ctx.r31.u32 + 124, ctx.r11.u32);
60653: 	// stb r11,128(r31)
60654: 	REX_STORE_U8(ctx.r31.u32 + 128, ctx.r11.u8);
60655: 	// stb r11,129(r31)
60656: 	REX_STORE_U8(ctx.r31.u32 + 129, ctx.r11.u8);
60657: 	// stb r11,130(r31)
60658: 	REX_STORE_U8(ctx.r31.u32 + 130, ctx.r11.u8);
60659: 	// stb r11,140(r31)
60660: 	REX_STORE_U8(ctx.r31.u32 + 140, ctx.r11.u8);
60661: 	// stw r11,144(r31)
60662: 	REX_STORE_U32(ctx.r31.u32 + 144, ctx.r11.u32);
60663: 	// stw r11,148(r31)
60664: 	REX_STORE_U32(ctx.r31.u32 + 148, ctx.r11.u32);
60665: 	// stw r11,152(r31)
60666: 	REX_STORE_U32(ctx.r31.u32 + 152, ctx.r11.u32);
60667: 	// stw r3,156(r31)
60668: 	REX_STORE_U32(ctx.r31.u32 + 156, ctx.r3.u32);
60669: 	// stw r29,160(r31)
60670: 	REX_STORE_U32(ctx.r31.u32 + 160, ctx.r29.u32);
60671: 	// stw r11,164(r31)
60672: 	REX_STORE_U32(ctx.r31.u32 + 164, ctx.r11.u32);
60673: 	// stw r11,168(r31)
60674: 	REX_STORE_U32(ctx.r31.u32 + 168, ctx.r11.u32);
60675: 	// stfs f0,172(r31)
60676: 	temp.f32 = float(ctx.f0.f64);
60677: 	REX_STORE_U32(ctx.r31.u32 + 172, temp.u32);
60678: 	// lwz r7,64(r31)
60679: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r31.u32 + 64);
60680: 	// stfs f0,176(r31)
60681: 	temp.f32 = float(ctx.f0.f64);
60682: 	REX_STORE_U32(ctx.r31.u32 + 176, temp.u32);
60683: 	// stfs f0,180(r31)
60684: 	temp.f32 = float(ctx.f0.f64);
60685: 	REX_STORE_U32(ctx.r31.u32 + 180, temp.u32);
60686: 	// stw r11,184(r31)
60687: 	REX_STORE_U32(ctx.r31.u32 + 184, ctx.r11.u32);
60688: 	// stw r11,188(r31)
60689: 	REX_STORE_U32(ctx.r31.u32 + 188, ctx.r11.u32);
60690: loc_82373A5C:
60691: 	// lwz r10,0(r8)
60692: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r8.u32 + 0);
60693: 	// cmplw cr6,r7,r10
60694: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r10.u32, ctx.xer);
60695: 	// blt cr6,0x82373a7c
60696: 	if (ctx.cr6.lt) goto loc_82373A7C;
60697: 	// addi r9,r9,1
60698: 	ctx.r9.s64 = ctx.r9.s64 + 1;
60699: 	// addi r8,r8,4
60700: 	ctx.r8.s64 = ctx.r8.s64 + 4;
60701: 	// cmplwi cr6,r9,16
60702: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 16, ctx.xer);
60703: 	// blt cr6,0x82373a5c
60704: 	if (ctx.cr6.lt) goto loc_82373A5C;
60705: 	// b 0x82373a80
60706: 	goto loc_82373A80;
60707: loc_82373A7C:
60708: 	// mr r11,r9
60709: 	ctx.r11.u64 = ctx.r9.u64;
60710: loc_82373A80:
60711: 	// stw r11,68(r31)
60712: 	REX_STORE_U32(ctx.r31.u32 + 68, ctx.r11.u32);
60713: 	// mr r3,r7
60714: 	ctx.r3.u64 = ctx.r7.u64;
60715: 	// bl 0x823c8be8
60716: 	ctx.lr = 0x82373A8C;
60717: 	sub_823C8BE8(ctx, base);
60718: 	// stw r3,72(r31)
60719: 	REX_STORE_U32(ctx.r31.u32 + 72, ctx.r3.u32);
60720: 	// mr r3,r7
60721: 	ctx.r3.u64 = ctx.r7.u64;
60722: 	// bl 0x823c9448
60723: 	ctx.lr = 0x82373A98;
60724: 	sub_823C9448(ctx, base);
60725: 	// lwz r11,48(r31)
60726: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 48);
60727: 	// stw r3,76(r31)
60728: 	REX_STORE_U32(ctx.r31.u32 + 76, ctx.r3.u32);
60729: 	// rlwinm. r10,r11,0,28,28
60730: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x8;
60731: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
60732: 	// beq 0x82373abc
60733: 	if (ctx.cr0.eq) goto loc_82373ABC;
60734: 	// lis r11,-32201
60735: 	ctx.r11.s64 = -2110324736;
60736: 	// lfs f0,588(r30)
60737: 	ctx.fpscr.disableFlushMode();
60738: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 588);
60739: 	ctx.f0.f64 = double(temp.f32);
60740: 	// stfs f0,60(r31)
60741: 	temp.f32 = float(ctx.f0.f64);
60742: 	REX_STORE_U32(ctx.r31.u32 + 60, temp.u32);
60743: 	// addi r11,r11,18784
60744: 	ctx.r11.s64 = ctx.r11.s64 + 18784;
60745: 	// b 0x82373b34
60746: 	goto loc_82373B34;
60747: loc_82373ABC:
60748: 	// rlwinm. r11,r11,0,29,29
60749: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0x4;
60750: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
60751: 	// beq 0x82373ad0
60752: 	if (ctx.cr0.eq) goto loc_82373AD0;
60753: 	// lis r11,-32228
60754: 	ctx.r11.s64 = -2112094208;
60755: 	// lfs f0,-1404(r11)
60756: 	ctx.fpscr.disableFlushMode();
60757: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + -1404);
60758: 	ctx.f0.f64 = double(temp.f32);
60759: 	// b 0x82373ad4
60760: 	goto loc_82373AD4;
60761: loc_82373AD0:
60762: 	// lfs f0,16008(r30)
60763: 	ctx.fpscr.disableFlushMode();
60764: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 16008);
60765: 	ctx.f0.f64 = double(temp.f32);
60766: loc_82373AD4:
60767: 	// lwz r11,68(r31)
60768: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 68);
60769: 	// stfs f0,60(r31)
60770: 	ctx.fpscr.disableFlushMode();
60771: 	temp.f32 = float(ctx.f0.f64);
60772: 	REX_STORE_U32(ctx.r31.u32 + 60, temp.u32);
60773: 	// cmpwi cr6,r11,1
60774: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);
60775: 	// beq cr6,0x82373b2c
60776: 	if (ctx.cr6.eq) goto loc_82373B2C;
60777: 	// cmpwi cr6,r11,2
60778: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
60779: 	// beq cr6,0x82373b14
60780: 	if (ctx.cr6.eq) goto loc_82373B14;
60781: 	// cmpwi cr6,r11,14
60782: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 14, ctx.xer);
60783: 	// bne cr6,0x82373b2c
60784: 	if (!ctx.cr6.eq) goto loc_82373B2C;
60785: 	// lwz r11,64(r31)
60786: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 64);
60787: 	// cmplwi cr6,r11,7321
60788: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 7321, ctx.xer);
60789: 	// beq cr6,0x82373b08
60790: 	if (ctx.cr6.eq) goto loc_82373B08;
60791: 	// cmplwi cr6,r11,7325
60792: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 7325, ctx.xer);
60793: 	// bne cr6,0x82373b38
60794: 	if (!ctx.cr6.eq) goto loc_82373B38;
60795: loc_82373B08:
60796: 	// lis r11,-32201
60797: 	ctx.r11.s64 = -2110324736;
60798: 	// addi r11,r11,19384
60799: 	ctx.r11.s64 = ctx.r11.s64 + 19384;
60800: 	// b 0x82373b34
60801: 	goto loc_82373B34;
60802: loc_82373B14:
60803: 	// lwz r11,72(r31)
60804: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 72);
60805: 	// cmplwi cr6,r11,0
60806: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
60807: 	// bne cr6,0x82373b2c
60808: 	if (!ctx.cr6.eq) goto loc_82373B2C;
60809: 	// lis r11,-32201
60810: 	ctx.r11.s64 = -2110324736;
60811: 	// addi r11,r11,17472
60812: 	ctx.r11.s64 = ctx.r11.s64 + 17472;
60813: 	// b 0x82373b34
60814: 	goto loc_82373B34;
60815: loc_82373B2C:
60816: 	// lis r11,-32201
60817: 	ctx.r11.s64 = -2110324736;
60818: 	// addi r11,r11,18200
60819: 	ctx.r11.s64 = ctx.r11.s64 + 18200;
60820: loc_82373B34:
60821: 	// stw r11,144(r31)
60822: 	REX_STORE_U32(ctx.r31.u32 + 144, ctx.r11.u32);
60823: loc_82373B38:
60824: 	// lwz r11,144(r31)
60825: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 144);
60826: 	// cmplwi cr6,r11,0
60827: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
60828: 	// bne cr6,0x82373b50
60829: 	if (!ctx.cr6.eq) goto loc_82373B50;
60830: 	// lis r11,-32201
60831: 	ctx.r11.s64 = -2110324736;
60832: 	// addi r11,r11,18200
60833: 	ctx.r11.s64 = ctx.r11.s64 + 18200;
60834: 	// stw r11,144(r31)
60835: 	REX_STORE_U32(ctx.r31.u32 + 144, ctx.r11.u32);
60836: loc_82373B50:
60837: 	// mr r3,r31
60838: 	ctx.r3.u64 = ctx.r31.u64;
60839: 	// addi r1,r1,128
60840: 	ctx.r1.s64 = ctx.r1.s64 + 128;
60841: 	// b 0x82756704
60842: 	__restgprlr_27(ctx, base);
60843: 	return;
60844: }

=== SOURCE default/harmonyrecomp_recomp.13.cpp SHA-256 E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC ===
CALL default/harmonyrecomp_recomp.13.cpp:6401 function=sub_82377770 : // bl 0x825beae8
--- CONTEXT 6377-6425 ---
6377: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
6378: 	// lwz r10,8(r31)
6379: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
6380: 	// cmplw cr6,r11,r10
6381: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
6382: 	// beq cr6,0x8237796c
6383: 	if (ctx.cr6.eq) goto loc_8237796C;
6384: 	// lwz r9,24(r31)
6385: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 24);
6386: 	// lis r10,-32110
6387: 	ctx.r10.s64 = -2104360960;
6388: 	// lwz r8,20(r31)
6389: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r31.u32 + 20);
6390: 	// addi r30,r31,16
6391: 	ctx.r30.s64 = ctx.r31.s64 + 16;
6392: 	// lwz r22,16(r11)
6393: 	ctx.r22.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
6394: 	// subf r11,r8,r9
6395: 	ctx.r11.u64 = ctx.r9.u64 - ctx.r8.u64;
6396: 	// lwz r3,-9744(r10)
6397: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + -9744);
6398: 	// srawi r29,r11,2
6399: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
6400: 	ctx.r29.s64 = ctx.r11.s32 >> 2;
6401: 	// bl 0x825beae8
6402: 	ctx.lr = 0x82377860;
6403: 	sub_825BEAE8(ctx, base);
6404: 	// mr r4,r3
6405: 	ctx.r4.u64 = ctx.r3.u64;
6406: 	// mr r5,r29
6407: 	ctx.r5.u64 = ctx.r29.u64;
6408: 	// mtctr r22
6409: 	ctx.ctr.u64 = ctx.r22.u64;
6410: 	// mr r3,r31
6411: 	ctx.r3.u64 = ctx.r31.u64;
6412: 	// bctrl 
6413: 	ctx.lr = 0x82377874;
6414: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
6415: 	// mr. r29,r3
6416: 	ctx.r29.u64 = ctx.r3.u64;
6417: 	ctx.cr0.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
6418: 	// stw r29,80(r1)
6419: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r29.u32);
6420: 	// beq 0x8237796c
6421: 	if (ctx.cr0.eq) goto loc_8237796C;
6422: 	// stw r28,136(r29)
6423: 	REX_STORE_U32(ctx.r29.u32 + 136, ctx.r28.u32);
6424: 	// li r28,0
6425: 	ctx.r28.s64 = 0;
CALL default/harmonyrecomp_recomp.13.cpp:7559 function=sub_82377E78 : // bl 0x825beae8
--- CONTEXT 7535-7583 ---
7535: 	// li r9,1
7536: 	ctx.r9.s64 = 1;
7537: 	// lis r8,-32110
7538: 	ctx.r8.s64 = -2104360960;
7539: 	// clrlwi r7,r30,16
7540: 	ctx.r7.u64 = ctx.r30.u32 & 0xFFFF;
7541: 	// lwzx r31,r10,r11
7542: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
7543: 	// lwz r3,-9744(r8)
7544: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r8.u32 + -9744);
7545: 	// lhz r11,2(r31)
7546: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r31.u32 + 2);
7547: 	// sth r9,0(r31)
7548: 	REX_STORE_U16(ctx.r31.u32 + 0, ctx.r9.u16);
7549: 	// addi r11,r11,1
7550: 	ctx.r11.s64 = ctx.r11.s64 + 1;
7551: 	// clrlwi r11,r11,16
7552: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
7553: 	// sth r11,2(r31)
7554: 	REX_STORE_U16(ctx.r31.u32 + 2, ctx.r11.u16);
7555: 	// rlwinm r11,r11,16,0,15
7556: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF0000;
7557: 	// or r29,r11,r7
7558: 	ctx.r29.u64 = ctx.r11.u64 | ctx.r7.u64;
7559: 	// bl 0x825beae8
7560: 	ctx.lr = 0x8237803C;
7561: 	sub_825BEAE8(ctx, base);
7562: 	// extsw r10,r27
7563: 	ctx.r10.s64 = ctx.r27.s32;
7564: 	// extsw r9,r26
7565: 	ctx.r9.s64 = ctx.r26.s32;
7566: 	// lwz r11,44(r28)
7567: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
7568: 	// std r10,80(r1)
7569: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
7570: 	// lfd f0,80(r1)
7571: 	ctx.fpscr.disableFlushMode();
7572: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
7573: 	// std r9,80(r1)
7574: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r9.u64);
7575: 	// lfd f13,80(r1)
7576: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
7577: 	// addi r10,r1,80
7578: 	ctx.r10.s64 = ctx.r1.s64 + 80;
7579: 	// fcfid f0,f0
7580: 	ctx.f0.f64 = double(ctx.f0.s64);
7581: 	// fcfid f13,f13
7582: 	ctx.f13.f64 = double(ctx.f13.s64);
7583: 	// addi r9,r1,80
CALL default/harmonyrecomp_recomp.13.cpp:7666 function=sub_82377E78 : // bl 0x82373940
--- CONTEXT 7642-7690 ---
7642: 	ctx.f0.f64 = double(temp.f32);
7643: 	// stfs f0,84(r1)
7644: 	temp.f32 = float(ctx.f0.f64);
7645: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
7646: 	// stfs f13,80(r1)
7647: 	temp.f32 = float(ctx.f13.f64);
7648: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
7649: 	// bl 0x825fc4b0
7650: 	ctx.lr = 0x823780CC;
7651: 	sub_825FC4B0(ctx, base);
7652: 	// cmplwi r3,0
7653: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
7654: 	// beq 0x823780ec
7655: 	if (ctx.cr0.eq) goto loc_823780EC;
7656: 	// mr r8,r24
7657: 	ctx.r8.u64 = ctx.r24.u64;
7658: 	// addi r7,r1,80
7659: 	ctx.r7.s64 = ctx.r1.s64 + 80;
7660: 	// mr r6,r23
7661: 	ctx.r6.u64 = ctx.r23.u64;
7662: 	// mr r5,r30
7663: 	ctx.r5.u64 = ctx.r30.u64;
7664: 	// mr r4,r29
7665: 	ctx.r4.u64 = ctx.r29.u64;
7666: 	// bl 0x82373940
7667: 	ctx.lr = 0x823780EC;
7668: 	sub_82373940(ctx, base);
7669: loc_823780EC:
7670: 	// stw r30,4(r31)
7671: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r30.u32);
7672: 	// lbz r11,28(r25)
7673: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r25.u32 + 28);
7674: 	// cmplwi r11,0
7675: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
7676: 	// beq 0x82378104
7677: 	if (ctx.cr0.eq) goto loc_82378104;
7678: 	// mr r3,r25
7679: 	ctx.r3.u64 = ctx.r25.u64;
7680: 	// bl 0x82872dec
7681: 	ctx.lr = 0x82378104;
7682: 	__imp__RtlLeaveCriticalSection(ctx, base);
7683: loc_82378104:
7684: 	// mr r3,r29
7685: 	ctx.r3.u64 = ctx.r29.u64;
7686: loc_82378108:
7687: 	// addi r1,r1,192
7688: 	ctx.r1.s64 = ctx.r1.s64 + 192;
7689: 	// b 0x827566f4
7690: 	__restgprlr_23(ctx, base);
--- DEFINITION sub_823781F8 lines 7826-7948 ---
7826: DEFINE_REX_FUNC(sub_823781F8) {
7827: 	REX_FUNC_PROLOGUE();
7828: 	uint32_t ea{};
7829: 	// mflr r12
7830: 	ctx.r12.u64 = ctx.lr;
7831: 	// bl 0x827566b4
7832: 	ctx.lr = 0x82378200;
7833: 	__savegprlr_27(ctx, base);
7834: 	// stwu r1,-128(r1)
7835: 	ea = -128 + ctx.r1.u32;
7836: 	REX_STORE_U32(ea, ctx.r1.u32);
7837: 	ctx.r1.u32 = ea;
7838: 	// lis r11,-32110
7839: 	ctx.r11.s64 = -2104360960;
7840: 	// cmpwi cr6,r3,-1
7841: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, -1, ctx.xer);
7842: 	// lwz r31,-9988(r11)
7843: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r11.u32 + -9988);
7844: 	// bne cr6,0x8237821c
7845: 	if (!ctx.cr6.eq) goto loc_8237821C;
7846: 	// li r3,0
7847: 	ctx.r3.s64 = 0;
7848: 	// b 0x823782c8
7849: 	goto loc_823782C8;
7850: loc_8237821C:
7851: 	// lbz r11,200(r31)
7852: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 200);
7853: 	// addi r28,r31,172
7854: 	ctx.r28.s64 = ctx.r31.s64 + 172;
7855: 	// li r27,0
7856: 	ctx.r27.s64 = 0;
7857: 	// rlwinm r29,r3,16,16,31
7858: 	ctx.r29.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 16) & 0xFFFF;
7859: 	// clrlwi r30,r3,16
7860: 	ctx.r30.u64 = ctx.r3.u32 & 0xFFFF;
7861: 	// cmplwi r11,0
7862: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
7863: 	// beq 0x82378240
7864: 	if (ctx.cr0.eq) goto loc_82378240;
7865: 	// mr r3,r28
7866: 	ctx.r3.u64 = ctx.r28.u64;
7867: 	// bl 0x82872dfc
7868: 	ctx.lr = 0x82378240;
7869: 	__imp__RtlEnterCriticalSection(ctx, base);
7870: loc_82378240:
7871: 	// lwz r11,208(r31)
7872: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 208);
7873: 	// rlwinm r10,r30,2,14,29
7874: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r30.u32 | (ctx.r30.u64 << 32), 2) & 0x3FFFC;
7875: 	// lwzx r11,r10,r11
7876: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
7877: 	// lhz r10,0(r11)
7878: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r11.u32 + 0);
7879: 	// cmplwi r10,0
7880: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
7881: 	// beq 0x823782b0
7882: 	if (ctx.cr0.eq) goto loc_823782B0;
7883: 	// lhz r10,2(r11)
7884: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r11.u32 + 2);
7885: 	// clrlwi r9,r29,16
7886: 	ctx.r9.u64 = ctx.r29.u32 & 0xFFFF;
7887: 	// cmplw cr6,r10,r9
7888: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r9.u32, ctx.xer);
7889: 	// bne cr6,0x823782b0
7890: 	if (!ctx.cr6.eq) goto loc_823782B0;
7891: 	// lwz r11,4(r11)
7892: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
7893: 	// cmplwi cr6,r11,0
7894: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
7895: 	// beq cr6,0x823782b0
7896: 	if (ctx.cr6.eq) goto loc_823782B0;
7897: 	// lis r10,-32110
7898: 	ctx.r10.s64 = -2104360960;
7899: 	// rlwinm r9,r11,4,12,27
7900: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 4) & 0xFFFF0;
7901: 	// lwz r10,-9744(r10)
7902: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + -9744);
7903: 	// lwz r10,172(r10)
7904: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 172);
7905: 	// add r10,r10,r9
7906: 	ctx.r10.u64 = ctx.r10.u64 + ctx.r9.u64;
7907: 	// lwz r9,0(r10)
7908: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
7909: 	// cmplw cr6,r9,r11
7910: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
7911: 	// bne cr6,0x823782b0
7912: 	if (!ctx.cr6.eq) goto loc_823782B0;
7913: 	// lwz r11,4(r10)
7914: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
7915: 	// cmplwi cr6,r11,0
7916: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
7917: 	// beq cr6,0x823782b0
7918: 	if (ctx.cr6.eq) goto loc_823782B0;
7919: 	// lbz r10,23(r11)
7920: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 23);
7921: 	// cmplwi r10,0
7922: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
7923: 	// bne 0x823782b0
7924: 	if (!ctx.cr0.eq) goto loc_823782B0;
7925: 	// mr r27,r11
7926: 	ctx.r27.u64 = ctx.r11.u64;
7927: loc_823782B0:
7928: 	// lbz r11,28(r28)
7929: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r28.u32 + 28);
7930: 	// cmplwi r11,0
7931: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
7932: 	// beq 0x823782c4
7933: 	if (ctx.cr0.eq) goto loc_823782C4;
7934: 	// mr r3,r28
7935: 	ctx.r3.u64 = ctx.r28.u64;
7936: 	// bl 0x82872dec
7937: 	ctx.lr = 0x823782C4;
7938: 	__imp__RtlLeaveCriticalSection(ctx, base);
7939: loc_823782C4:
7940: 	// mr r3,r27
7941: 	ctx.r3.u64 = ctx.r27.u64;
7942: loc_823782C8:
7943: 	// addi r1,r1,128
7944: 	ctx.r1.s64 = ctx.r1.s64 + 128;
7945: 	// b 0x82756704
7946: 	__restgprlr_27(ctx, base);
7947: 	return;
7948: }
CALL default/harmonyrecomp_recomp.13.cpp:8339 function=sub_823784C8 : // bl 0x825beae8
--- CONTEXT 8315-8363 ---
8315: 	// beq cr6,0x8237856c
8316: 	if (ctx.cr6.eq) goto loc_8237856C;
8317: 	// rotlwi r3,r11,0
8318: 	ctx.r3.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
8319: 	// lwz r11,0(r3)
8320: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
8321: 	// lwz r11,576(r11)
8322: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 576);
8323: 	// mtctr r11
8324: 	ctx.ctr.u64 = ctx.r11.u64;
8325: 	// bctrl 
8326: 	ctx.lr = 0x82378560;
8327: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
8328: 	// cmpwi cr6,r3,11
8329: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 11, ctx.xer);
8330: 	// bne cr6,0x8237856c
8331: 	if (!ctx.cr6.eq) goto loc_8237856C;
8332: 	// li r27,1
8333: 	ctx.r27.s64 = 1;
8334: loc_8237856C:
8335: 	// lis r11,-32110
8336: 	ctx.r11.s64 = -2104360960;
8337: 	// lwz r3,-9744(r11)
8338: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + -9744);
8339: 	// bl 0x825beae8
8340: 	ctx.lr = 0x82378578;
8341: 	sub_825BEAE8(ctx, base);
8342: 	// lis r11,-32113
8343: 	ctx.r11.s64 = -2104557568;
8344: 	// li r5,0
8345: 	ctx.r5.s64 = 0;
8346: 	// addi r29,r11,22392
8347: 	ctx.r29.s64 = ctx.r11.s64 + 22392;
8348: 	// li r4,408
8349: 	ctx.r4.s64 = 408;
8350: 	// mr r31,r3
8351: 	ctx.r31.u64 = ctx.r3.u64;
8352: 	// lwz r3,44(r29)
8353: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + 44);
8354: 	// bl 0x825fc4b0
8355: 	ctx.lr = 0x82378594;
8356: 	sub_825FC4B0(ctx, base);
8357: 	// cmplwi r3,0
8358: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
8359: 	// beq 0x823785b4
8360: 	if (ctx.cr0.eq) goto loc_823785B4;
8361: 	// mr r8,r27
8362: 	ctx.r8.u64 = ctx.r27.u64;
8363: 	// mr r7,r25

=== SOURCE default/harmonyrecomp_recomp.14.cpp SHA-256 73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C ===
CALL default/harmonyrecomp_recomp.14.cpp:62703 function=sub_823A76C8 : // bl 0x823781f8
--- CONTEXT 62679-62727 ---
62679: 	// mr r3,r29
62680: 	ctx.r3.u64 = ctx.r29.u64;
62681: 	// lwz r11,-9988(r30)
62682: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9988);
62683: 	// cmplwi cr6,r11,0
62684: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62685: 	// beq cr6,0x823a7720
62686: 	if (ctx.cr6.eq) goto loc_823A7720;
62687: 	// li r6,1
62688: 	ctx.r6.s64 = 1;
62689: 	// mr r3,r10
62690: 	ctx.r3.u64 = ctx.r10.u64;
62691: 	// bl 0x82377e78
62692: 	ctx.lr = 0x823A771C;
62693: 	sub_82377E78(ctx, base);
62694: 	// lwz r11,-9988(r30)
62695: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9988);
62696: loc_823A7720:
62697: 	// cmplwi cr6,r11,0
62698: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62699: 	// stw r3,252(r31)
62700: 	REX_STORE_U32(ctx.r31.u32 + 252, ctx.r3.u32);
62701: 	// beq cr6,0x823a7738
62702: 	if (ctx.cr6.eq) goto loc_823A7738;
62703: 	// bl 0x823781f8
62704: 	ctx.lr = 0x823A7730;
62705: 	sub_823781F8(ctx, base);
62706: 	// cmplwi r3,0
62707: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
62708: 	// bne 0x823a7740
62709: 	if (!ctx.cr0.eq) goto loc_823A7740;
62710: loc_823A7738:
62711: 	// stw r29,252(r31)
62712: 	REX_STORE_U32(ctx.r31.u32 + 252, ctx.r29.u32);
62713: 	// b 0x823a7748
62714: 	goto loc_823A7748;
62715: loc_823A7740:
62716: 	// lwz r11,4(r31)
62717: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
62718: 	// stw r11,124(r3)
62719: 	REX_STORE_U32(ctx.r3.u32 + 124, ctx.r11.u32);
62720: loc_823A7748:
62721: 	// addi r1,r1,112
62722: 	ctx.r1.s64 = ctx.r1.s64 + 112;
62723: 	// b 0x8275670c
62724: 	__restgprlr_29(ctx, base);
62725: 	return;
62726: }
62727: 
CALL default/harmonyrecomp_recomp.14.cpp:62860 function=sub_823A7750 : // bl 0x823781f8
--- CONTEXT 62836-62884 ---
62836: 	if (ctx.cr0.eq) goto loc_823A78F0;
62837: loc_823A7804:
62838: 	// li r29,0
62839: 	ctx.r29.s64 = 0;
62840: 	// cmplwi cr6,r11,0
62841: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62842: 	// beq cr6,0x823a781c
62843: 	if (ctx.cr6.eq) goto loc_823A781C;
62844: 	// mr r3,r31
62845: 	ctx.r3.u64 = ctx.r31.u64;
62846: 	// bl 0x823a7948
62847: 	ctx.lr = 0x823A7818;
62848: 	sub_823A7948(ctx, base);
62849: 	// b 0x823a788c
62850: 	goto loc_823A788C;
62851: loc_823A781C:
62852: 	// lis r11,-32110
62853: 	ctx.r11.s64 = -2104360960;
62854: 	// lwz r11,-9988(r11)
62855: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9988);
62856: 	// cmplwi cr6,r11,0
62857: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62858: 	// beq cr6,0x823a788c
62859: 	if (ctx.cr6.eq) goto loc_823A788C;
62860: 	// bl 0x823781f8
62861: 	ctx.lr = 0x823A7830;
62862: 	sub_823781F8(ctx, base);
62863: 	// mr. r30,r3
62864: 	ctx.r30.u64 = ctx.r3.u64;
62865: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
62866: 	// beq 0x823a788c
62867: 	if (ctx.cr0.eq) goto loc_823A788C;
62868: 	// lis r11,-32113
62869: 	ctx.r11.s64 = -2104557568;
62870: 	// li r5,0
62871: 	ctx.r5.s64 = 0;
62872: 	// addi r11,r11,22392
62873: 	ctx.r11.s64 = ctx.r11.s64 + 22392;
62874: 	// li r4,20
62875: 	ctx.r4.s64 = 20;
62876: 	// lwz r3,44(r11)
62877: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
62878: 	// bl 0x825fc4b0
62879: 	ctx.lr = 0x823A7850;
62880: 	sub_825FC4B0(ctx, base);
62881: 	// cmplwi r3,0
62882: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
62883: 	// beq 0x823a7884
62884: 	if (ctx.cr0.eq) goto loc_823A7884;

=== SOURCE default/harmonyrecomp_recomp.15.cpp SHA-256 1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD ===

=== SOURCE default/harmonyrecomp_recomp.16.cpp SHA-256 54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8 ===

=== SOURCE default/harmonyrecomp_recomp.17.cpp SHA-256 8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD ===

=== SOURCE default/harmonyrecomp_recomp.18.cpp SHA-256 6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6 ===

=== SOURCE default/harmonyrecomp_recomp.19.cpp SHA-256 C66B944B4480BBA4D1D2CBB2EA735D70A4E05CC0BC498DC35F21B68A6219FFCA ===

=== SOURCE default/harmonyrecomp_recomp.2.cpp SHA-256 3776984A7A5CD926770BD1077F528767DCF6296E42509D3037FC72DB73432FA0 ===

=== SOURCE default/harmonyrecomp_recomp.20.cpp SHA-256 C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81 ===
CALL default/harmonyrecomp_recomp.20.cpp:24119 function=sub_824457B8 : // bl 0x825beae8
--- CONTEXT 24095-24143 ---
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

=== SOURCE default/harmonyrecomp_recomp.21.cpp SHA-256 8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD ===
CALL default/harmonyrecomp_recomp.21.cpp:48691 function=sub_8246BD90 : // bl 0x825beae8
--- CONTEXT 48668-48715 ---
48668: DEFINE_REX_FUNC(sub_8246BD90) {
48669: 	REX_FUNC_PROLOGUE();
48670: 	PPCRegister temp{};
48671: 	uint32_t ea{};
48672: 	// mflr r12
48673: 	ctx.r12.u64 = ctx.lr;
48674: 	// bl 0x827566bc
48675: 	ctx.lr = 0x8246BD98;
48676: 	__savegprlr_29(ctx, base);
48677: 	// stwu r1,-112(r1)
48678: 	ea = -112 + ctx.r1.u32;
48679: 	REX_STORE_U32(ea, ctx.r1.u32);
48680: 	ctx.r1.u32 = ea;
48681: 	// lis r11,-32110
48682: 	ctx.r11.s64 = -2104360960;
48683: 	// mr r31,r3
48684: 	ctx.r31.u64 = ctx.r3.u64;
48685: 	// mr r30,r4
48686: 	ctx.r30.u64 = ctx.r4.u64;
48687: 	// mr r29,r5
48688: 	ctx.r29.u64 = ctx.r5.u64;
48689: 	// lwz r3,-9744(r11)
48690: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + -9744);
48691: 	// bl 0x825beae8
48692: 	ctx.lr = 0x8246BDB4;
48693: 	sub_825BEAE8(ctx, base);
48694: 	// mr r4,r3
48695: 	ctx.r4.u64 = ctx.r3.u64;
48696: 	// mr r3,r31
48697: 	ctx.r3.u64 = ctx.r31.u64;
48698: 	// lis r5,-32768
48699: 	ctx.r5.s64 = -2147483648;
48700: 	// bl 0x825bd588
48701: 	ctx.lr = 0x8246BDC4;
48702: 	sub_825BD588(ctx, base);
48703: 	// lis r10,-32225
48704: 	ctx.r10.s64 = -2111897600;
48705: 	// lis r8,-32109
48706: 	ctx.r8.s64 = -2104295424;
48707: 	// stw r30,44(r31)
48708: 	REX_STORE_U32(ctx.r31.u32 + 44, ctx.r30.u32);
48709: 	// li r11,0
48710: 	ctx.r11.s64 = 0;
48711: 	// addi r10,r10,-27088
48712: 	ctx.r10.s64 = ctx.r10.s64 + -27088;
48713: 	// li r9,1
48714: 	ctx.r9.s64 = 1;
48715: 	// stb r11,48(r31)

=== SOURCE default/harmonyrecomp_recomp.22.cpp SHA-256 BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47 ===
CALL default/harmonyrecomp_recomp.22.cpp:33757 function=sub_82481D60 : // bl 0x825beae8
--- CONTEXT 33733-33781 ---
33733: 	__savegprlr_24(ctx, base);
33734: 	// stfd f30,-88(r1)
33735: 	ctx.fpscr.disableFlushMode();
33736: 	REX_STORE_U64(ctx.r1.u32 + -88, ctx.f30.u64);
33737: 	// stfd f31,-80(r1)
33738: 	REX_STORE_U64(ctx.r1.u32 + -80, ctx.f31.u64);
33739: 	// stwu r1,-192(r1)
33740: 	ea = -192 + ctx.r1.u32;
33741: 	REX_STORE_U32(ea, ctx.r1.u32);
33742: 	ctx.r1.u32 = ea;
33743: 	// lis r11,-32110
33744: 	ctx.r11.s64 = -2104360960;
33745: 	// stw r4,220(r1)
33746: 	REX_STORE_U32(ctx.r1.u32 + 220, ctx.r4.u32);
33747: 	// mr r31,r3
33748: 	ctx.r31.u64 = ctx.r3.u64;
33749: 	// stw r5,88(r1)
33750: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r5.u32);
33751: 	// stw r6,236(r1)
33752: 	REX_STORE_U32(ctx.r1.u32 + 236, ctx.r6.u32);
33753: 	// stw r11,92(r1)
33754: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r11.u32);
33755: 	// lwz r3,-9744(r11)
33756: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + -9744);
33757: 	// bl 0x825beae8
33758: 	ctx.lr = 0x82481D94;
33759: 	sub_825BEAE8(ctx, base);
33760: 	// mr r4,r3
33761: 	ctx.r4.u64 = ctx.r3.u64;
33762: 	// mr r3,r31
33763: 	ctx.r3.u64 = ctx.r31.u64;
33764: 	// lis r5,3
33765: 	ctx.r5.s64 = 196608;
33766: 	// bl 0x825bd588
33767: 	ctx.lr = 0x82481DA4;
33768: 	sub_825BD588(ctx, base);
33769: 	// li r11,0
33770: 	ctx.r11.s64 = 0;
33771: 	// lis r8,-32240
33772: 	ctx.r8.s64 = -2112880640;
33773: 	// lwz r25,88(r1)
33774: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r1.u32 + 88);
33775: 	// sth r11,82(r1)
33776: 	REX_STORE_U16(ctx.r1.u32 + 82, ctx.r11.u16);
33777: 	// clrlwi r6,r11,16
33778: 	ctx.r6.u64 = ctx.r11.u32 & 0xFFFF;
33779: 	// sth r11,84(r1)
33780: 	REX_STORE_U16(ctx.r1.u32 + 84, ctx.r11.u16);
33781: 	// lis r10,-32225

=== SOURCE default/harmonyrecomp_recomp.23.cpp SHA-256 10336D17D151424734569634069E2394C39C29A32082C4F431D05F5188395A01 ===

=== SOURCE default/harmonyrecomp_recomp.24.cpp SHA-256 77D5729CDEBDDCF9014B588F00D8AC3AE2872177493810705BC6D20EF83E92A8 ===

=== SOURCE default/harmonyrecomp_recomp.25.cpp SHA-256 6BE654A41D2AF5276A4102B0DDA38A84C8052F772AC3E55A402D4A06BB9B910B ===

=== SOURCE default/harmonyrecomp_recomp.26.cpp SHA-256 57896275D0397B4FC9EFC493A3616FDE91BFD5D8078950620A88121BFB1A1FE9 ===

=== SOURCE default/harmonyrecomp_recomp.27.cpp SHA-256 4B3C94D063EEBB48C1DDC3D275192169E3BBEBA42FEBDF8F39D2438AF4119826 ===

=== SOURCE default/harmonyrecomp_recomp.28.cpp SHA-256 9F5D516E08F3628C3B21F34AC56AC2293B76DA19723FAF4D2048A7252CD49578 ===

=== SOURCE default/harmonyrecomp_recomp.29.cpp SHA-256 7846C0A84FE5A2DB245042414CA2E2F54D325B9D8F2E63EEEDD087DD68828688 ===

=== SOURCE default/harmonyrecomp_recomp.3.cpp SHA-256 00B0612E10D529C3F51A2A4CCE8465EF0F9C91E91B218D60BD9AF1ECD670CBA9 ===

=== SOURCE default/harmonyrecomp_recomp.30.cpp SHA-256 82964FD104FA848E73C7A488A3B51757A66DFA34F5682E27978EDD3E17BB9E17 ===

=== SOURCE default/harmonyrecomp_recomp.31.cpp SHA-256 01363A460E46348AF4719A0CE0C8783EDFA40DD37FB88C9E80A909B47EB0B48A ===

=== SOURCE default/harmonyrecomp_recomp.32.cpp SHA-256 8D323CC30231A20B3948B348147E3EE0266B8B533C8EE6F5FF8D9918D814E48E ===

=== SOURCE default/harmonyrecomp_recomp.33.cpp SHA-256 02630488898607FF7902774EF40FBDCBDB5FEF2ED2B002EF06D07252190901DD ===

=== SOURCE default/harmonyrecomp_recomp.34.cpp SHA-256 DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F ===

=== SOURCE default/harmonyrecomp_recomp.35.cpp SHA-256 264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64 ===
--- DEFINITION sub_825BEAE8 lines 205-274 ---
205: DEFINE_REX_FUNC(sub_825BEAE8) {
206: 	REX_FUNC_PROLOGUE();
207: 	uint32_t ea{};
208: 	// mflr r12
209: 	ctx.r12.u64 = ctx.lr;
210: 	// stw r12,-8(r1)
211: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
212: 	// std r30,-24(r1)
213: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
214: 	// std r31,-16(r1)
215: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
216: 	// stwu r1,-112(r1)
217: 	ea = -112 + ctx.r1.u32;
218: 	REX_STORE_U32(ea, ctx.r1.u32);
219: 	ctx.r1.u32 = ea;
220: 	// lbz r11,164(r3)
221: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 164);
222: 	// mr r31,r3
223: 	ctx.r31.u64 = ctx.r3.u64;
224: 	// addi r30,r3,136
225: 	ctx.r30.s64 = ctx.r3.s64 + 136;
226: 	// cmplwi r11,0
227: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
228: 	// beq 0x825beb18
229: 	if (ctx.cr0.eq) goto loc_825BEB18;
230: 	// mr r3,r30
231: 	ctx.r3.u64 = ctx.r30.u64;
232: 	// bl 0x82872dfc
233: 	ctx.lr = 0x825BEB18;
234: 	__imp__RtlEnterCriticalSection(ctx, base);
235: loc_825BEB18:
236: 	// lwz r11,184(r31)
237: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 184);
238: 	// li r10,0
239: 	ctx.r10.s64 = 0;
240: 	// lwz r9,12(r11)
241: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
242: 	// stw r9,184(r31)
243: 	REX_STORE_U32(ctx.r31.u32 + 184, ctx.r9.u32);
244: 	// stw r10,12(r11)
245: 	REX_STORE_U32(ctx.r11.u32 + 12, ctx.r10.u32);
246: 	// lbz r10,28(r30)
247: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r30.u32 + 28);
248: 	// cmplwi r10,0
249: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
250: 	// lwz r31,0(r11)
251: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
252: 	// beq 0x825beb44
253: 	if (ctx.cr0.eq) goto loc_825BEB44;
254: 	// mr r3,r30
255: 	ctx.r3.u64 = ctx.r30.u64;
256: 	// bl 0x82872dec
257: 	ctx.lr = 0x825BEB44;
258: 	__imp__RtlLeaveCriticalSection(ctx, base);
259: loc_825BEB44:
260: 	// mr r3,r31
261: 	ctx.r3.u64 = ctx.r31.u64;
262: 	// addi r1,r1,112
263: 	ctx.r1.s64 = ctx.r1.s64 + 112;
264: 	// lwz r12,-8(r1)
265: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
266: 	// mtlr r12
267: 	ctx.lr = ctx.r12.u64;
268: 	// ld r30,-24(r1)
269: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
270: 	// ld r31,-16(r1)
271: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
272: 	// blr 
273: 	return;
274: }

=== SOURCE default/harmonyrecomp_recomp.36.cpp SHA-256 02BA875925D569A52F9C1009D8613A2C7E7FB38B84DEEDBB51F5907E86DB9BC0 ===

=== SOURCE default/harmonyrecomp_recomp.37.cpp SHA-256 5945D373E3A48F3BB03FF04DE9A38070BBABE357BE7504006595CE36EA843941 ===

=== SOURCE default/harmonyrecomp_recomp.38.cpp SHA-256 9A1CBFA00838D62777AF8EA329A42403B9C5FE509E976732B2F287350D1FD270 ===

=== SOURCE default/harmonyrecomp_recomp.39.cpp SHA-256 FB5B4A5C5FC551B6BB24C3ABFACFCF3C3E339763E2804043B4CF5EA02EC56B18 ===

=== SOURCE default/harmonyrecomp_recomp.4.cpp SHA-256 CF372DA23DA98D82BAA2D697BFFC8A02D308F984B6B0B6128694BD6CC5D476D2 ===

=== SOURCE default/harmonyrecomp_recomp.40.cpp SHA-256 95AE23059BC3441070D7329FB0E577F513865AC87B3ED03C00A778F6337BD943 ===

=== SOURCE default/harmonyrecomp_recomp.41.cpp SHA-256 A9130CEAE4DF387C090C2FC35D92717F5B9E203384D58C388AB2814D22AE3121 ===

=== SOURCE default/harmonyrecomp_recomp.42.cpp SHA-256 36E2E1DDCF2D330FCBFC611E5BEF076876A3B9180AD1F2648D687CFE77DAE288 ===

=== SOURCE default/harmonyrecomp_recomp.43.cpp SHA-256 E63DF6B8C94E6E5EDA5EAFA03407240FDC9B775BE5A0A903D724F270C890C77C ===

=== SOURCE default/harmonyrecomp_recomp.44.cpp SHA-256 E28D5BB326D8E847859AD5C82CF792253CFC876847B343FB98628058A74F412A ===

=== SOURCE default/harmonyrecomp_recomp.45.cpp SHA-256 7745F7A0730D930C9BDFE1F9CA816AE5F8390043C22347D5C3D8C8A4C1A45396 ===

=== SOURCE default/harmonyrecomp_recomp.46.cpp SHA-256 FB02F92CD101B7DD4B95DEEFF6C91AF6FD5D5A97ADC8ED4F80BE38E83634C4C9 ===

=== SOURCE default/harmonyrecomp_recomp.47.cpp SHA-256 7BF9059F9869464DCF1BF7CE2773DE856FD352C1EDFB774F4861F6A869ED047D ===

=== SOURCE default/harmonyrecomp_recomp.48.cpp SHA-256 C3FC318CB45C12FAFD220DAB550794762A837ED7ADE02E56EC1A9742D93C4758 ===

=== SOURCE default/harmonyrecomp_recomp.49.cpp SHA-256 43DD25C201C02BB0A21BE2167F55CC7C47BC1489067F8BDA51DEF0E76592678C ===

=== SOURCE default/harmonyrecomp_recomp.5.cpp SHA-256 4B05DE70285BC93DE6938289260C13ACF37B812B22DE4A2A5E457DCD70069258 ===

=== SOURCE default/harmonyrecomp_recomp.50.cpp SHA-256 7AF8FDF4208E99B58D5F81CFDDC7AD5271F4BBD2D1B07C1B92672261459B11B3 ===

=== SOURCE default/harmonyrecomp_recomp.51.cpp SHA-256 84E7CFE075785412D92726E05321C3FA691FF9DE34F056CD7A33751F1ED6CD13 ===

=== SOURCE default/harmonyrecomp_recomp.52.cpp SHA-256 81E81DFA876ADFF2F2C43C58D0966A43D2B1B3AA596A373AD473562426605DCD ===

=== SOURCE default/harmonyrecomp_recomp.53.cpp SHA-256 1068A65828E871A4261420910ED29E27552928CF92C206B7894B0BAA374D9F0C ===

=== SOURCE default/harmonyrecomp_recomp.54.cpp SHA-256 548E40722183CAD3D8F8A0BB3ED1A19E39D6F5B041E1A83784507B33AA2DAFF8 ===

=== SOURCE default/harmonyrecomp_recomp.55.cpp SHA-256 7C5CEC90D3B5201819C55E2A472B7B9C684BEE5B1F9344F652F2F65F5148D17B ===

=== SOURCE default/harmonyrecomp_recomp.56.cpp SHA-256 92E1432DFC643D63EB24063741E4022D726FC4E15BBB3F78E0B399CC935826B7 ===

=== SOURCE default/harmonyrecomp_recomp.57.cpp SHA-256 3C31E9F43E931AFA0D4BCA9D50C3F0C3B58BD9E41553074511C846FB6C6A7DC8 ===

=== SOURCE default/harmonyrecomp_recomp.58.cpp SHA-256 12F12C3B6C5C095D48018ACBBCFC9261B94C86E0515673CA4E92998DBE38028C ===

=== SOURCE default/harmonyrecomp_recomp.59.cpp SHA-256 6803E94086EFFA9FE635A52589AA17980DF9A4338AC2B3B14D4BC376E1CD6C50 ===

=== SOURCE default/harmonyrecomp_recomp.6.cpp SHA-256 8650C6DA97E4DAAF39A62BB539F006CFEC6D1546F272A276FCAE49E8FC1F7569 ===

=== SOURCE default/harmonyrecomp_recomp.60.cpp SHA-256 11A36A2AB4F4EBDBE02690FD99872244F1C4BB8CC7C87E6B4A653CD0DC1185EA ===

=== SOURCE default/harmonyrecomp_recomp.61.cpp SHA-256 4DE10BF35E8FEE2EDE5464D15AA5613D02487C55DFB867286116C6D924415F27 ===

=== SOURCE default/harmonyrecomp_recomp.62.cpp SHA-256 AC678D839F378306749A07CA66E7ECF269B69234F75E57E1688C3FA7685A0BF0 ===

=== SOURCE default/harmonyrecomp_recomp.63.cpp SHA-256 AFE3AAC9A8D6D3152EAB41E0157971883AAEF0AEDB722CFBBCBCE03EB2F65603 ===

=== SOURCE default/harmonyrecomp_recomp.64.cpp SHA-256 8966181EF1197D9544AB293F782208105CCF8C7C41CCB86FCCB5DE0093B611ED ===

=== SOURCE default/harmonyrecomp_recomp.65.cpp SHA-256 FEBB18FE91838D682D7A1377965183863EDEB9AEE2BF7DB913304228994F79F9 ===

=== SOURCE default/harmonyrecomp_recomp.7.cpp SHA-256 74196838C75C43F71EBD74065555F8CE6B119502E15EFE21A4A8C0066BB6801F ===

=== SOURCE default/harmonyrecomp_recomp.8.cpp SHA-256 3EE19708BE912746E059DA3FEE58321D5279C012284232EFA5FC41AE7CC34A86 ===

=== SOURCE default/harmonyrecomp_recomp.9.cpp SHA-256 2742AB8CC71B27DDA65788C38873946D6B2B7191789AEE623EDC9B4BDF4731ED ===

=== SUMMARY ===
sub_82373940 definitions: 1
sub_825BEAE8 definitions: 1
sub_823781F8 definitions: 1
0x82373940: direct caller hits 1; contexts printed 1
0x825beae8: direct caller hits 8; contexts printed 8
0x823781f8: direct caller hits 2; contexts printed 2
Warnings: 0
```
<!-- REPORT-INITIALIZER-END -->

## Handler report

Original project filename: `drop-result-handler-5fb22300731f4d7c8bec2d09d660b9b8.txt`  
Project-export SHA-256: `2DF2FEDB002872EC5D7FDC760B27BA1E62522DC16CB9DF48123D1A1CE4B40BB2`  
Original length: 88997 bytes; UTF-8 without BOM; 2073 CRLF and 67 LF line endings.

<!-- REPORT-HANDLER-BEGIN -->
```text
READ-ONLY TRACE: CANDIDATE RESULT HANDLER AND LOOKUPS
Only this new report is written under Research. Game, saves, mods, source, SDK and settings are not modified.
Static generated source only. Local paths may reveal personal information. No live behavior, binary equivalence, identity, or patch safety is proven.
Scope: numbered default generated C++ files; indirect calls, unnumbered sources and other modules are omitted.
Definitions: sub_82240CB0, sub_82377E78, sub_82223348, sub_8246D8E8
Caller scan: PPC comment direct bl/b to 0x82377e78; context may cross function boundaries and is capped.
Root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated; files: 66; definition cap: 12000; caller context cap: 25

=== SOURCE default/harmonyrecomp_recomp.0.cpp SHA-256 910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5 ===
--- DEFINITION sub_82223348 lines 7839-7923 ---
7839: DEFINE_REX_FUNC(sub_82223348) {
7840: 	REX_FUNC_PROLOGUE();
7841: 	uint32_t ea{};
7842: 	// mflr r12
7843: 	ctx.r12.u64 = ctx.lr;
7844: 	// stw r12,-8(r1)
7845: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
7846: 	// std r31,-16(r1)
7847: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
7848: 	// stwu r1,-96(r1)
7849: 	ea = -96 + ctx.r1.u32;
7850: 	REX_STORE_U32(ea, ctx.r1.u32);
7851: 	ctx.r1.u32 = ea;
7852: 	// lis r8,-32108
7853: 	ctx.r8.s64 = -2104229888;
7854: 	// lis r11,-32109
7855: 	ctx.r11.s64 = -2104295424;
7856: 	// addi r31,r11,13704
7857: 	ctx.r31.s64 = ctx.r11.s64 + 13704;
7858: 	// lwz r11,-27768(r8)
7859: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r8.u32 + -27768);
7860: 	// clrlwi. r10,r11,31
7861: 	ctx.r10.u64 = ctx.r11.u32 & 0x1;
7862: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
7863: 	// bne 0x822233c0
7864: 	if (!ctx.cr0.eq) goto loc_822233C0;
7865: 	// ori r11,r11,1
7866: 	ctx.r11.u64 = ctx.r11.u64 | 1;
7867: 	// li r10,0
7868: 	ctx.r10.s64 = 0;
7869: 	// stw r11,-27768(r8)
7870: 	REX_STORE_U32(ctx.r8.u32 + -27768, ctx.r11.u32);
7871: 	// li r9,0
7872: 	ctx.r9.s64 = 0;
7873: 	// li r11,0
7874: 	ctx.r11.s64 = 0;
7875: 	// stb r10,0(r31)
7876: 	REX_STORE_U8(ctx.r31.u32 + 0, ctx.r10.u8);
7877: 	// stb r9,1(r31)
7878: 	REX_STORE_U8(ctx.r31.u32 + 1, ctx.r9.u8);
7879: 	// addi r3,r31,19292
7880: 	ctx.r3.s64 = ctx.r31.s64 + 19292;
7881: 	// stb r11,2(r31)
7882: 	REX_STORE_U8(ctx.r31.u32 + 2, ctx.r11.u8);
7883: 	// stb r10,3(r31)
7884: 	REX_STORE_U8(ctx.r31.u32 + 3, ctx.r10.u8);
7885: 	// bl 0x822232d8
7886: 	ctx.lr = 0x8222339C;
7887: 	sub_822232D8(ctx, base);
7888: 	// addi r3,r31,19328
7889: 	ctx.r3.s64 = ctx.r31.s64 + 19328;
7890: 	// bl 0x822232d8
7891: 	ctx.lr = 0x822233A4;
7892: 	sub_822232D8(ctx, base);
7893: 	// addi r3,r31,19364
7894: 	ctx.r3.s64 = ctx.r31.s64 + 19364;
7895: 	// bl 0x822232d8
7896: 	ctx.lr = 0x822233AC;
7897: 	sub_822232D8(ctx, base);
7898: 	// addi r3,r31,19456
7899: 	ctx.r3.s64 = ctx.r31.s64 + 19456;
7900: 	// bl 0x822232d8
7901: 	ctx.lr = 0x822233B4;
7902: 	sub_822232D8(ctx, base);
7903: 	// lis r11,-32121
7904: 	ctx.r11.s64 = -2105081856;
7905: 	// addi r3,r11,10088
7906: 	ctx.r3.s64 = ctx.r11.s64 + 10088;
7907: 	// bl 0x82754f80
7908: 	ctx.lr = 0x822233C0;
7909: 	sub_82754F80(ctx, base);
7910: loc_822233C0:
7911: 	// mr r3,r31
7912: 	ctx.r3.u64 = ctx.r31.u64;
7913: 	// addi r1,r1,96
7914: 	ctx.r1.s64 = ctx.r1.s64 + 96;
7915: 	// lwz r12,-8(r1)
7916: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
7917: 	// mtlr r12
7918: 	ctx.lr = ctx.r12.u64;
7919: 	// ld r31,-16(r1)
7920: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
7921: 	// blr 
7922: 	return;
7923: }

=== SOURCE default/harmonyrecomp_recomp.1.cpp SHA-256 C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128 ===
--- DEFINITION sub_82240CB0 lines 10633-11633 ---
10633: DEFINE_REX_FUNC(sub_82240CB0) {
10634: 	REX_FUNC_PROLOGUE();
10635: 	PPCRegister temp{};
10636: 	uint32_t ea{};
10637: 	// mflr r12
10638: 	ctx.r12.u64 = ctx.lr;
10639: 	// bl 0x827566a4
10640: 	ctx.lr = 0x82240CB8;
10641: 	__savegprlr_23(ctx, base);
10642: 	// stwu r1,-272(r1)
10643: 	ea = -272 + ctx.r1.u32;
10644: 	REX_STORE_U32(ea, ctx.r1.u32);
10645: 	ctx.r1.u32 = ea;
10646: 	// mr r31,r3
10647: 	ctx.r31.u64 = ctx.r3.u64;
10648: 	// bl 0x82242798
10649: 	ctx.lr = 0x82240CC4;
10650: 	sub_82242798(ctx, base);
10651: 	// clrlwi. r11,r3,24
10652: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
10653: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
10654: 	// bne 0x822412f4
10655: 	if (!ctx.cr0.eq) goto loc_822412F4;
10656: 	// addis r30,r31,1
10657: 	ctx.r30.s64 = ctx.r31.s64 + 65536;
10658: 	// li r11,-1
10659: 	ctx.r11.s64 = -1;
10660: 	// addi r30,r30,-3176
10661: 	ctx.r30.s64 = ctx.r30.s64 + -3176;
10662: 	// stw r11,452(r31)
10663: 	REX_STORE_U32(ctx.r31.u32 + 452, ctx.r11.u32);
10664: 	// li r28,0
10665: 	ctx.r28.s64 = 0;
10666: 	// lwz r11,0(r30)
10667: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10668: 	// cmplwi cr6,r11,0
10669: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10670: 	// beq cr6,0x82240d54
10671: 	if (ctx.cr6.eq) goto loc_82240D54;
10672: 	// bl 0x82223348
10673: 	ctx.lr = 0x82240CF0;
10674: 	sub_82223348(ctx, base);
10675: 	// lwz r11,0(r30)
10676: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10677: 	// addi r10,r3,4120
10678: 	ctx.r10.s64 = ctx.r3.s64 + 4120;
10679: 	// cmplwi cr6,r11,8331
10680: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 8331, ctx.xer);
10681: 	// bge cr6,0x82240d14
10682: 	if (!ctx.cr6.lt) goto loc_82240D14;
10683: 	// add r11,r11,r10
10684: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
10685: 	// addi r10,r11,1000
10686: 	ctx.r10.s64 = ctx.r11.s64 + 1000;
10687: 	// lbz r10,1000(r11)
10688: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 1000);
10689: 	// ori r10,r10,1
10690: 	ctx.r10.u64 = ctx.r10.u64 | 1;
10691: 	// stb r10,1000(r11)
10692: 	REX_STORE_U8(ctx.r11.u32 + 1000, ctx.r10.u8);
10693: loc_82240D14:
10694: 	// lis r11,-32110
10695: 	ctx.r11.s64 = -2104360960;
10696: 	// lwz r11,-9988(r11)
10697: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9988);
10698: 	// cmplwi cr6,r11,0
10699: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10700: 	// beq cr6,0x82240d50
10701: 	if (ctx.cr6.eq) goto loc_82240D50;
10702: 	// lfs f0,92(r31)
10703: 	ctx.fpscr.disableFlushMode();
10704: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 92);
10705: 	ctx.f0.f64 = double(temp.f32);
10706: 	// li r6,4
10707: 	ctx.r6.s64 = 4;
10708: 	// lfs f13,88(r31)
10709: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
10710: 	ctx.f13.f64 = double(temp.f32);
10711: 	// fctiwz f0,f0
10712: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
10713: 	// fctiwz f13,f13
10714: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
10715: 	// stfd f0,96(r1)
10716: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
10717: 	// stfd f13,80(r1)
10718: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f13.u64);
10719: 	// lwz r5,0(r30)
10720: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10721: 	// lwz r4,100(r1)
10722: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
10723: 	// lwz r3,84(r1)
10724: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
10725: 	// bl 0x82377e78
10726: 	ctx.lr = 0x82240D50;
10727: 	sub_82377E78(ctx, base);
10728: loc_82240D50:
10729: 	// stw r28,0(r30)
10730: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r28.u32);
10731: loc_82240D54:
10732: 	// addis r30,r31,1
10733: 	ctx.r30.s64 = ctx.r31.s64 + 65536;
10734: 	// addi r30,r30,-3172
10735: 	ctx.r30.s64 = ctx.r30.s64 + -3172;
10736: 	// lwz r11,0(r30)
10737: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10738: 	// cmplwi cr6,r11,0
10739: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10740: 	// beq cr6,0x82240d94
10741: 	if (ctx.cr6.eq) goto loc_82240D94;
10742: 	// bl 0x82223348
10743: 	ctx.lr = 0x82240D6C;
10744: 	sub_82223348(ctx, base);
10745: 	// lwz r11,0(r30)
10746: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10747: 	// addi r10,r3,4120
10748: 	ctx.r10.s64 = ctx.r3.s64 + 4120;
10749: 	// cmplwi cr6,r11,8331
10750: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 8331, ctx.xer);
10751: 	// bge cr6,0x82240d90
10752: 	if (!ctx.cr6.lt) goto loc_82240D90;
10753: 	// add r11,r11,r10
10754: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r10.u64;
10755: 	// addi r10,r11,1000
10756: 	ctx.r10.s64 = ctx.r11.s64 + 1000;
10757: 	// lbz r10,1000(r11)
10758: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 1000);
10759: 	// ori r10,r10,1
10760: 	ctx.r10.u64 = ctx.r10.u64 | 1;
10761: 	// stb r10,1000(r11)
10762: 	REX_STORE_U8(ctx.r11.u32 + 1000, ctx.r10.u8);
10763: loc_82240D90:
10764: 	// stw r28,0(r30)
10765: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r28.u32);
10766: loc_82240D94:
10767: 	// lbz r11,466(r31)
10768: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 466);
10769: 	// cmplwi r11,0
10770: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10771: 	// bne 0x822412f4
10772: 	if (!ctx.cr0.eq) goto loc_822412F4;
10773: 	// lis r11,-32240
10774: 	ctx.r11.s64 = -2112880640;
10775: 	// lbz r10,278(r31)
10776: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r31.u32 + 278);
10777: 	// mr r30,r28
10778: 	ctx.r30.u64 = ctx.r28.u64;
10779: 	// addi r26,r11,14392
10780: 	ctx.r26.s64 = ctx.r11.s64 + 14392;
10781: 	// cmplwi r10,0
10782: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
10783: 	// lfs f0,-1908(r26)
10784: 	ctx.fpscr.disableFlushMode();
10785: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + -1908);
10786: 	ctx.f0.f64 = double(temp.f32);
10787: 	// stfs f0,240(r31)
10788: 	temp.f32 = float(ctx.f0.f64);
10789: 	REX_STORE_U32(ctx.r31.u32 + 240, temp.u32);
10790: 	// bne 0x822411a0
10791: 	if (!ctx.cr0.eq) goto loc_822411A0;
10792: 	// mr r3,r31
10793: 	ctx.r3.u64 = ctx.r31.u64;
10794: 	// bl 0x82242798
10795: 	ctx.lr = 0x82240DC8;
10796: 	sub_82242798(ctx, base);
10797: 	// clrlwi. r11,r3,24
10798: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
10799: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
10800: 	// bne 0x822411a0
10801: 	if (!ctx.cr0.eq) goto loc_822411A0;
10802: 	// lbz r11,281(r31)
10803: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 281);
10804: 	// li r27,1
10805: 	ctx.r27.s64 = 1;
10806: 	// cmplwi r11,0
10807: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10808: 	// bne 0x82240e04
10809: 	if (!ctx.cr0.eq) goto loc_82240E04;
10810: 	// mr r3,r31
10811: 	ctx.r3.u64 = ctx.r31.u64;
10812: 	// bl 0x82243508
10813: 	ctx.lr = 0x82240DE8;
10814: 	sub_82243508(ctx, base);
10815: 	// mr r3,r31
10816: 	ctx.r3.u64 = ctx.r31.u64;
10817: 	// bl 0x82243640
10818: 	ctx.lr = 0x82240DF0;
10819: 	sub_82243640(ctx, base);
10820: 	// mr r3,r31
10821: 	ctx.r3.u64 = ctx.r31.u64;
10822: 	// bl 0x82243710
10823: 	ctx.lr = 0x82240DF8;
10824: 	sub_82243710(ctx, base);
10825: 	// mr r3,r31
10826: 	ctx.r3.u64 = ctx.r31.u64;
10827: 	// bl 0x822437e0
10828: 	ctx.lr = 0x82240E00;
10829: 	sub_822437E0(ctx, base);
10830: 	// stb r27,281(r31)
10831: 	REX_STORE_U8(ctx.r31.u32 + 281, ctx.r27.u8);
10832: loc_82240E04:
10833: 	// stb r27,278(r31)
10834: 	REX_STORE_U8(ctx.r31.u32 + 278, ctx.r27.u8);
10835: 	// mr r3,r31
10836: 	ctx.r3.u64 = ctx.r31.u64;
10837: 	// lwz r11,0(r31)
10838: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
10839: 	// lwz r11,104(r11)
10840: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 104);
10841: 	// mtctr r11
10842: 	ctx.ctr.u64 = ctx.r11.u64;
10843: 	// bctrl 
10844: 	ctx.lr = 0x82240E1C;
10845: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
10846: 	// lbz r11,285(r31)
10847: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 285);
10848: 	// cmplwi r11,0
10849: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10850: 	// beq 0x8224119c
10851: 	if (ctx.cr0.eq) goto loc_8224119C;
10852: 	// lwz r11,432(r31)
10853: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 432);
10854: 	// cmplwi cr6,r11,0
10855: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10856: 	// beq cr6,0x8224119c
10857: 	if (ctx.cr6.eq) goto loc_8224119C;
10858: 	// addi r10,r1,128
10859: 	ctx.r10.s64 = ctx.r1.s64 + 128;
10860: 	// lfs f0,92(r31)
10861: 	ctx.fpscr.disableFlushMode();
10862: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 92);
10863: 	ctx.f0.f64 = double(temp.f32);
10864: 	// rlwinm r11,r11,2,21,28
10865: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0x7F8;
10866: 	// stfs f0,140(r1)
10867: 	temp.f32 = float(ctx.f0.f64);
10868: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
10869: 	// lis r9,-32224
10870: 	ctx.r9.s64 = -2111832064;
10871: 	// stfs f0,136(r1)
10872: 	temp.f32 = float(ctx.f0.f64);
10873: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
10874: 	// add r30,r11,r31
10875: 	ctx.r30.u64 = ctx.r11.u64 + ctx.r31.u64;
10876: 	// addi r11,r1,128
10877: 	ctx.r11.s64 = ctx.r1.s64 + 128;
10878: 	// stfs f0,132(r1)
10879: 	temp.f32 = float(ctx.f0.f64);
10880: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
10881: 	// stfs f0,128(r1)
10882: 	temp.f32 = float(ctx.f0.f64);
10883: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
10884: 	// addi r8,r1,128
10885: 	ctx.r8.s64 = ctx.r1.s64 + 128;
10886: 	// lvx128 v63,r0,r10
10887: 	ea = (ctx.r10.u32) & ~0xF;
10888: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
10889: 	// addi r10,r9,-30032
10890: 	ctx.r10.s64 = ctx.r9.s64 + -30032;
10891: 	// addi r9,r1,128
10892: 	ctx.r9.s64 = ctx.r1.s64 + 128;
10893: 	// lfs f0,88(r31)
10894: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
10895: 	ctx.f0.f64 = double(temp.f32);
10896: 	// addi r5,r1,128
10897: 	ctx.r5.s64 = ctx.r1.s64 + 128;
10898: 	// lfs f13,404(r30)
10899: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 404);
10900: 	ctx.f13.f64 = double(temp.f32);
10901: 	// stfs f13,140(r1)
10902: 	temp.f32 = float(ctx.f13.f64);
10903: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
10904: 	// lis r6,-32224
10905: 	ctx.r6.s64 = -2111832064;
10906: 	// stfs f13,136(r1)
10907: 	temp.f32 = float(ctx.f13.f64);
10908: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
10909: 	// addi r6,r6,-30000
10910: 	ctx.r6.s64 = ctx.r6.s64 + -30000;
10911: 	// stfs f13,132(r1)
10912: 	temp.f32 = float(ctx.f13.f64);
10913: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
10914: 	// addi r29,r1,128
10915: 	ctx.r29.s64 = ctx.r1.s64 + 128;
10916: 	// stfs f13,128(r1)
10917: 	temp.f32 = float(ctx.f13.f64);
10918: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
10919: 	// addi r24,r1,128
10920: 	ctx.r24.s64 = ctx.r1.s64 + 128;
10921: 	// lvx128 v62,r0,r11
10922: 	ea = (ctx.r11.u32) & ~0xF;
10923: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
10924: 	// addi r11,r1,128
10925: 	ctx.r11.s64 = ctx.r1.s64 + 128;
10926: 	// lvx128 v61,r0,r10
10927: 	ea = (ctx.r10.u32) & ~0xF;
10928: 	simde_mm_store_si128((simde__m128i*)ctx.v61.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
10929: 	// addi r7,r1,112
10930: 	ctx.r7.s64 = ctx.r1.s64 + 112;
10931: 	// stvx128 v61,r0,r8
10932: 	ea = (ctx.r8.u32) & ~0xF;
10933: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v61.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
10934: 	// addi r8,r1,128
10935: 	ctx.r8.s64 = ctx.r1.s64 + 128;
10936: 	// lfs f13,128(r1)
10937: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
10938: 	ctx.f13.f64 = double(temp.f32);
10939: 	// addi r10,r1,112
10940: 	ctx.r10.s64 = ctx.r1.s64 + 112;
10941: 	// stfs f0,128(r1)
10942: 	temp.f32 = float(ctx.f0.f64);
10943: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
10944: 	// addi r23,r1,112
10945: 	ctx.r23.s64 = ctx.r1.s64 + 112;
10946: 	// stfs f0,140(r1)
10947: 	temp.f32 = float(ctx.f0.f64);
10948: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
10949: 	// vsubfp128 v63,v63,v62
10950: 	ctx.fpscr.enableFlushModeUnconditional();
10951: 	simde_mm_store_ps(ctx.v63.f32, simde_mm_sub_ps(simde_mm_load_ps(ctx.v63.f32), simde_mm_load_ps(ctx.v62.f32)));
10952: 	// stfs f0,136(r1)
10953: 	ctx.fpscr.disableFlushModeUnconditional();
10954: 	temp.f32 = float(ctx.f0.f64);
10955: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
10956: 	// lis r4,-32224
10957: 	ctx.r4.s64 = -2111832064;
10958: 	// stfs f0,132(r1)
10959: 	temp.f32 = float(ctx.f0.f64);
10960: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
10961: 	// addi r3,r1,96
10962: 	ctx.r3.s64 = ctx.r1.s64 + 96;
10963: 	// lvx128 v61,r0,r5
10964: 	ea = (ctx.r5.u32) & ~0xF;
10965: 	simde_mm_store_si128((simde__m128i*)ctx.v61.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
10966: 	// addi r25,r4,-28912
10967: 	ctx.r25.s64 = ctx.r4.s64 + -28912;
10968: 	// lvx128 v60,r0,r6
10969: 	ea = (ctx.r6.u32) & ~0xF;
10970: 	simde_mm_store_si128((simde__m128i*)ctx.v60.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
10971: 	// addi r5,r1,112
10972: 	ctx.r5.s64 = ctx.r1.s64 + 112;
10973: 	// stvx128 v60,r0,r11
10974: 	ea = (ctx.r11.u32) & ~0xF;
10975: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v60.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
10976: 	// addi r11,r1,128
10977: 	ctx.r11.s64 = ctx.r1.s64 + 128;
10978: 	// lfs f12,128(r1)
10979: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
10980: 	ctx.f12.f64 = double(temp.f32);
10981: 	// addi r4,r1,80
10982: 	ctx.r4.s64 = ctx.r1.s64 + 80;
10983: 	// stfs f12,128(r1)
10984: 	temp.f32 = float(ctx.f12.f64);
10985: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
10986: 	// stvx128 v61,r0,r10
10987: 	ea = (ctx.r10.u32) & ~0xF;
10988: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v61.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
10989: 	// stfs f12,140(r1)
10990: 	temp.f32 = float(ctx.f12.f64);
10991: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
10992: 	// stfs f12,136(r1)
10993: 	temp.f32 = float(ctx.f12.f64);
10994: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
10995: 	// stfs f12,132(r1)
10996: 	temp.f32 = float(ctx.f12.f64);
10997: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
10998: 	// lvx128 v61,r0,r29
10999: 	ea = (ctx.r29.u32) & ~0xF;
11000: 	simde_mm_store_si128((simde__m128i*)ctx.v61.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11001: 	// stvx128 v63,r0,r9
11002: 	ea = (ctx.r9.u32) & ~0xF;
11003: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11004: 	// lfs f0,128(r1)
11005: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
11006: 	ctx.f0.f64 = double(temp.f32);
11007: 	// stfs f0,92(r31)
11008: 	temp.f32 = float(ctx.f0.f64);
11009: 	REX_STORE_U32(ctx.r31.u32 + 92, temp.u32);
11010: 	// lfs f12,404(r30)
11011: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 404);
11012: 	ctx.f12.f64 = double(temp.f32);
11013: 	// stfs f12,124(r1)
11014: 	temp.f32 = float(ctx.f12.f64);
11015: 	REX_STORE_U32(ctx.r1.u32 + 124, temp.u32);
11016: 	// lfs f11,112(r1)
11017: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 112);
11018: 	ctx.f11.f64 = double(temp.f32);
11019: 	// stfs f0,128(r1)
11020: 	temp.f32 = float(ctx.f0.f64);
11021: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
11022: 	// fmr f3,f11
11023: 	ctx.f3.f64 = ctx.f11.f64;
11024: 	// stfs f0,140(r1)
11025: 	temp.f32 = float(ctx.f0.f64);
11026: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
11027: 	// stfs f0,136(r1)
11028: 	temp.f32 = float(ctx.f0.f64);
11029: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
11030: 	// stfs f0,132(r1)
11031: 	temp.f32 = float(ctx.f0.f64);
11032: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
11033: 	// stfs f12,120(r1)
11034: 	temp.f32 = float(ctx.f12.f64);
11035: 	REX_STORE_U32(ctx.r1.u32 + 120, temp.u32);
11036: 	// stfs f12,116(r1)
11037: 	temp.f32 = float(ctx.f12.f64);
11038: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
11039: 	// stfs f12,112(r1)
11040: 	temp.f32 = float(ctx.f12.f64);
11041: 	REX_STORE_U32(ctx.r1.u32 + 112, temp.u32);
11042: 	// lvx128 v63,r0,r8
11043: 	ea = (ctx.r8.u32) & ~0xF;
11044: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11045: 	// lvx128 v60,r0,r7
11046: 	ea = (ctx.r7.u32) & ~0xF;
11047: 	simde_mm_store_si128((simde__m128i*)ctx.v60.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11048: 	// vaddfp128 v63,v63,v60
11049: 	ctx.fpscr.enableFlushModeUnconditional();
11050: 	simde_mm_store_ps(ctx.v63.f32, simde_mm_add_ps(simde_mm_load_ps(ctx.v63.f32), simde_mm_load_ps(ctx.v60.f32)));
11051: 	// lvx128 v62,r0,r25
11052: 	ea = (ctx.r25.u32) & ~0xF;
11053: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11054: 	// stvx128 v63,r0,r24
11055: 	ea = (ctx.r24.u32) & ~0xF;
11056: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11057: 	// vmulfp128 v61,v61,v62
11058: 	simde_mm_store_ps(ctx.v61.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v61.f32), simde_mm_load_ps(ctx.v62.f32)));
11059: 	// lfs f6,128(r1)
11060: 	ctx.fpscr.disableFlushModeUnconditional();
11061: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
11062: 	ctx.f6.f64 = double(temp.f32);
11063: 	// stfs f11,80(r1)
11064: 	temp.f32 = float(ctx.f11.f64);
11065: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
11066: 	// stfs f13,140(r1)
11067: 	temp.f32 = float(ctx.f13.f64);
11068: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
11069: 	// stfs f13,136(r1)
11070: 	temp.f32 = float(ctx.f13.f64);
11071: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
11072: 	// stfs f13,132(r1)
11073: 	temp.f32 = float(ctx.f13.f64);
11074: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
11075: 	// stfs f13,128(r1)
11076: 	temp.f32 = float(ctx.f13.f64);
11077: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
11078: 	// lvx128 v63,r0,r11
11079: 	ea = (ctx.r11.u32) & ~0xF;
11080: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11081: 	// addi r10,r1,128
11082: 	ctx.r10.s64 = ctx.r1.s64 + 128;
11083: 	// stfs f6,84(r1)
11084: 	temp.f32 = float(ctx.f6.f64);
11085: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
11086: 	// ld r11,80(r1)
11087: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
11088: 	// vmulfp128 v63,v63,v62
11089: 	ctx.fpscr.enableFlushModeUnconditional();
11090: 	simde_mm_store_ps(ctx.v63.f32, simde_mm_mul_ps(simde_mm_load_ps(ctx.v63.f32), simde_mm_load_ps(ctx.v62.f32)));
11091: 	// stvx128 v61,r0,r23
11092: 	ea = (ctx.r23.u32) & ~0xF;
11093: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v61.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11094: 	// stvx128 v63,r0,r10
11095: 	ea = (ctx.r10.u32) & ~0xF;
11096: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11097: 	// lfs f0,112(r1)
11098: 	ctx.fpscr.disableFlushModeUnconditional();
11099: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 112);
11100: 	ctx.f0.f64 = double(temp.f32);
11101: 	// stfs f0,96(r1)
11102: 	temp.f32 = float(ctx.f0.f64);
11103: 	REX_STORE_U32(ctx.r1.u32 + 96, temp.u32);
11104: 	// std r11,80(r1)
11105: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
11106: 	// lfs f0,128(r1)
11107: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
11108: 	ctx.f0.f64 = double(temp.f32);
11109: 	// stfs f0,100(r1)
11110: 	temp.f32 = float(ctx.f0.f64);
11111: 	REX_STORE_U32(ctx.r1.u32 + 100, temp.u32);
11112: 	// ld r11,96(r1)
11113: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 96);
11114: 	// std r11,112(r1)
11115: 	REX_STORE_U64(ctx.r1.u32 + 112, ctx.r11.u64);
11116: 	// bl 0x824d3cb8
11117: 	ctx.lr = 0x82240FB4;
11118: 	sub_824D3CB8(ctx, base);
11119: 	// lis r11,-32113
11120: 	ctx.r11.s64 = -2104557568;
11121: 	// vspltisw128 v63,-1
11122: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u32, simde_mm_set1_epi32(int(0xFFFFFFFF)));
11123: 	// lis r10,-32109
11124: 	ctx.r10.s64 = -2104295424;
11125: 	// addi r9,r11,23952
11126: 	ctx.r9.s64 = ctx.r11.s64 + 23952;
11127: 	// stw r28,144(r1)
11128: 	REX_STORE_U32(ctx.r1.u32 + 144, ctx.r28.u32);
11129: 	// lis r8,-32110
11130: 	ctx.r8.s64 = -2104360960;
11131: 	// stw r28,148(r1)
11132: 	REX_STORE_U32(ctx.r1.u32 + 148, ctx.r28.u32);
11133: 	// addi r7,r1,160
11134: 	ctx.r7.s64 = ctx.r1.s64 + 160;
11135: 	// vslw128 v62,v63,v63
11136: 	{
11137: 		simde__m128i a = simde_mm_load_si128((simde__m128i*)ctx.v63.u8);
11138: 		simde__m128i b = simde_mm_load_si128((simde__m128i*)ctx.v63.u8);
11139: 		simde__m128i shift = simde_mm_and_si128(b, simde_mm_set1_epi32(0x1F));
11140: 		simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_sllv_epi32(a, shift));
11141: 	}
11142: 	// mr r3,r28
11143: 	ctx.r3.u64 = ctx.r28.u64;
11144: 	// ld r11,6848(r10)
11145: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r10.u32 + 6848);
11146: 	// lvx128 v63,r0,r9
11147: 	ea = (ctx.r9.u32) & ~0xF;
11148: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11149: 	// lwz r29,-9960(r8)
11150: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r8.u32 + -9960);
11151: 	// vxor128 v63,v63,v62
11152: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_xor_si128(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)ctx.v62.u8)));
11153: 	// cmplwi cr6,r29,0
11154: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
11155: 	// stvx128 v63,r0,r7
11156: 	ea = (ctx.r7.u32) & ~0xF;
11157: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11158: 	// stw r28,176(r1)
11159: 	REX_STORE_U32(ctx.r1.u32 + 176, ctx.r28.u32);
11160: 	// std r11,152(r1)
11161: 	REX_STORE_U64(ctx.r1.u32 + 152, ctx.r11.u64);
11162: 	// lfs f5,100(r1)
11163: 	ctx.fpscr.disableFlushMode();
11164: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 100);
11165: 	ctx.f5.f64 = double(temp.f32);
11166: 	// lfs f4,96(r1)
11167: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 96);
11168: 	ctx.f4.f64 = double(temp.f32);
11169: 	// beq cr6,0x82241044
11170: 	if (ctx.cr6.eq) goto loc_82241044;
11171: 	// fctiwz f0,f11
11172: 	ctx.f0.s64 = std::isnan(ctx.f11.f64) ? int64_t(0x80000000U) : (ctx.f11.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f11.f64));
11173: 	// stfd f0,96(r1)
11174: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
11175: 	// fctiwz f0,f5
11176: 	ctx.f0.s64 = std::isnan(ctx.f5.f64) ? int64_t(0x80000000U) : (ctx.f5.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f5.f64));
11177: 	// stfd f0,80(r1)
11178: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
11179: 	// fctiwz f0,f6
11180: 	ctx.f0.s64 = std::isnan(ctx.f6.f64) ? int64_t(0x80000000U) : (ctx.f6.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f6.f64));
11181: 	// stfd f0,128(r1)
11182: 	REX_STORE_U64(ctx.r1.u32 + 128, ctx.f0.u64);
11183: 	// fctiwz f0,f4
11184: 	ctx.f0.s64 = std::isnan(ctx.f4.f64) ? int64_t(0x80000000U) : (ctx.f4.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f4.f64));
11185: 	// li r8,3
11186: 	ctx.r8.s64 = 3;
11187: 	// addi r3,r1,144
11188: 	ctx.r3.s64 = ctx.r1.s64 + 144;
11189: 	// stfd f0,112(r1)
11190: 	REX_STORE_U64(ctx.r1.u32 + 112, ctx.f0.u64);
11191: 	// lwz r6,116(r1)
11192: 	ctx.r6.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
11193: 	// lwz r4,100(r1)
11194: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
11195: 	// lwz r7,84(r1)
11196: 	ctx.r7.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
11197: 	// lwz r5,132(r1)
11198: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r1.u32 + 132);
11199: 	// bl 0x823c37d0
11200: 	ctx.lr = 0x82241044;
11201: 	sub_823C37D0(ctx, base);
11202: loc_82241044:
11203: 	// clrlwi. r11,r3,24
11204: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
11205: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
11206: 	// addi r11,r1,128
11207: 	ctx.r11.s64 = ctx.r1.s64 + 128;
11208: 	// beq 0x82241128
11209: 	if (ctx.cr0.eq) goto loc_82241128;
11210: 	// stfs f6,136(r1)
11211: 	ctx.fpscr.disableFlushMode();
11212: 	temp.f32 = float(ctx.f6.f64);
11213: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
11214: 	// addi r10,r1,160
11215: 	ctx.r10.s64 = ctx.r1.s64 + 160;
11216: 	// addi r9,r1,128
11217: 	ctx.r9.s64 = ctx.r1.s64 + 128;
11218: 	// stfs f6,140(r1)
11219: 	temp.f32 = float(ctx.f6.f64);
11220: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
11221: 	// stfs f6,132(r1)
11222: 	temp.f32 = float(ctx.f6.f64);
11223: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
11224: 	// mr r3,r28
11225: 	ctx.r3.u64 = ctx.r28.u64;
11226: 	// stfs f6,128(r1)
11227: 	temp.f32 = float(ctx.f6.f64);
11228: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
11229: 	// cmplwi cr6,r29,0
11230: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 0, ctx.xer);
11231: 	// lvx128 v63,r0,r10
11232: 	ea = (ctx.r10.u32) & ~0xF;
11233: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11234: 	// lvx128 v62,r0,r11
11235: 	ea = (ctx.r11.u32) & ~0xF;
11236: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11237: 	// vaddfp128 v63,v62,v63
11238: 	ctx.fpscr.enableFlushModeUnconditional();
11239: 	simde_mm_store_ps(ctx.v63.f32, simde_mm_add_ps(simde_mm_load_ps(ctx.v62.f32), simde_mm_load_ps(ctx.v63.f32)));
11240: 	// stvx128 v63,r0,r9
11241: 	ea = (ctx.r9.u32) & ~0xF;
11242: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11243: 	// lfs f6,128(r1)
11244: 	ctx.fpscr.disableFlushModeUnconditional();
11245: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
11246: 	ctx.f6.f64 = double(temp.f32);
11247: 	// beq cr6,0x822410ac
11248: 	if (ctx.cr6.eq) goto loc_822410AC;
11249: 	// fctiwz f0,f6
11250: 	ctx.f0.s64 = std::isnan(ctx.f6.f64) ? int64_t(0x80000000U) : (ctx.f6.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f6.f64));
11251: 	// stfd f0,112(r1)
11252: 	REX_STORE_U64(ctx.r1.u32 + 112, ctx.f0.u64);
11253: 	// fctiwz f0,f3
11254: 	ctx.f0.s64 = std::isnan(ctx.f3.f64) ? int64_t(0x80000000U) : (ctx.f3.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f3.f64));
11255: 	// li r6,0
11256: 	ctx.r6.s64 = 0;
11257: 	// li r5,0
11258: 	ctx.r5.s64 = 0;
11259: 	// stfd f0,128(r1)
11260: 	REX_STORE_U64(ctx.r1.u32 + 128, ctx.f0.u64);
11261: 	// lwz r3,132(r1)
11262: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 132);
11263: 	// lwz r4,116(r1)
11264: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
11265: 	// bl 0x823c2d80
11266: 	ctx.lr = 0x822410AC;
11267: 	sub_823C2D80(ctx, base);
11268: loc_822410AC:
11269: 	// extsw r11,r3
11270: 	ctx.r11.s64 = ctx.r3.s32;
11271: 	// lfs f0,404(r30)
11272: 	ctx.fpscr.disableFlushMode();
11273: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 404);
11274: 	ctx.f0.f64 = double(temp.f32);
11275: 	// addi r10,r1,128
11276: 	ctx.r10.s64 = ctx.r1.s64 + 128;
11277: 	// stfs f6,116(r1)
11278: 	temp.f32 = float(ctx.f6.f64);
11279: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
11280: 	// std r11,128(r1)
11281: 	REX_STORE_U64(ctx.r1.u32 + 128, ctx.r11.u64);
11282: 	// addi r9,r1,128
11283: 	ctx.r9.s64 = ctx.r1.s64 + 128;
11284: 	// addi r8,r1,128
11285: 	ctx.r8.s64 = ctx.r1.s64 + 128;
11286: 	// stfs f0,140(r1)
11287: 	temp.f32 = float(ctx.f0.f64);
11288: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
11289: 	// addi r11,r1,112
11290: 	ctx.r11.s64 = ctx.r1.s64 + 112;
11291: 	// stfs f0,136(r1)
11292: 	temp.f32 = float(ctx.f0.f64);
11293: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
11294: 	// stfs f6,112(r1)
11295: 	temp.f32 = float(ctx.f6.f64);
11296: 	REX_STORE_U32(ctx.r1.u32 + 112, temp.u32);
11297: 	// stfs f6,124(r1)
11298: 	temp.f32 = float(ctx.f6.f64);
11299: 	REX_STORE_U32(ctx.r1.u32 + 124, temp.u32);
11300: 	// stfs f6,120(r1)
11301: 	temp.f32 = float(ctx.f6.f64);
11302: 	REX_STORE_U32(ctx.r1.u32 + 120, temp.u32);
11303: 	// lvx128 v63,r0,r11
11304: 	ea = (ctx.r11.u32) & ~0xF;
11305: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11306: 	// lfd f13,128(r1)
11307: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 128);
11308: 	// stfs f0,128(r1)
11309: 	temp.f32 = float(ctx.f0.f64);
11310: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
11311: 	// stfs f0,132(r1)
11312: 	temp.f32 = float(ctx.f0.f64);
11313: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
11314: 	// fcfid f0,f13
11315: 	ctx.f0.f64 = double(ctx.f13.s64);
11316: 	// frsp f0,f0
11317: 	ctx.f0.f64 = double(float(ctx.f0.f64));
11318: 	// lvx128 v62,r0,r9
11319: 	ea = (ctx.r9.u32) & ~0xF;
11320: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11321: 	// vsubfp128 v63,v63,v62
11322: 	ctx.fpscr.enableFlushModeUnconditional();
11323: 	simde_mm_store_ps(ctx.v63.f32, simde_mm_sub_ps(simde_mm_load_ps(ctx.v63.f32), simde_mm_load_ps(ctx.v62.f32)));
11324: 	// stfs f0,132(r1)
11325: 	ctx.fpscr.disableFlushModeUnconditional();
11326: 	temp.f32 = float(ctx.f0.f64);
11327: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
11328: 	// stfs f0,128(r1)
11329: 	temp.f32 = float(ctx.f0.f64);
11330: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
11331: 	// stfs f0,140(r1)
11332: 	temp.f32 = float(ctx.f0.f64);
11333: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
11334: 	// stfs f0,136(r1)
11335: 	temp.f32 = float(ctx.f0.f64);
11336: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
11337: 	// lvx128 v62,r0,r10
11338: 	ea = (ctx.r10.u32) & ~0xF;
11339: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11340: 	// vaddfp128 v63,v63,v62
11341: 	ctx.fpscr.enableFlushModeUnconditional();
11342: 	simde_mm_store_ps(ctx.v63.f32, simde_mm_add_ps(simde_mm_load_ps(ctx.v63.f32), simde_mm_load_ps(ctx.v62.f32)));
11343: 	// stvx128 v63,r0,r8
11344: 	ea = (ctx.r8.u32) & ~0xF;
11345: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11346: 	// lfs f0,128(r1)
11347: 	ctx.fpscr.disableFlushModeUnconditional();
11348: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
11349: 	ctx.f0.f64 = double(temp.f32);
11350: 	// stfs f0,92(r31)
11351: 	temp.f32 = float(ctx.f0.f64);
11352: 	REX_STORE_U32(ctx.r31.u32 + 92, temp.u32);
11353: 	// b 0x8224119c
11354: 	goto loc_8224119C;
11355: loc_82241128:
11356: 	// stfs f4,128(r1)
11357: 	ctx.fpscr.disableFlushMode();
11358: 	temp.f32 = float(ctx.f4.f64);
11359: 	REX_STORE_U32(ctx.r1.u32 + 128, temp.u32);
11360: 	// addi r8,r1,128
11361: 	ctx.r8.s64 = ctx.r1.s64 + 128;
11362: 	// stfs f4,136(r1)
11363: 	temp.f32 = float(ctx.f4.f64);
11364: 	REX_STORE_U32(ctx.r1.u32 + 136, temp.u32);
11365: 	// addi r10,r1,112
11366: 	ctx.r10.s64 = ctx.r1.s64 + 112;
11367: 	// stfs f4,132(r1)
11368: 	temp.f32 = float(ctx.f4.f64);
11369: 	REX_STORE_U32(ctx.r1.u32 + 132, temp.u32);
11370: 	// addi r7,r1,112
11371: 	ctx.r7.s64 = ctx.r1.s64 + 112;
11372: 	// stfs f4,140(r1)
11373: 	temp.f32 = float(ctx.f4.f64);
11374: 	REX_STORE_U32(ctx.r1.u32 + 140, temp.u32);
11375: 	// addi r9,r1,96
11376: 	ctx.r9.s64 = ctx.r1.s64 + 96;
11377: 	// lvx128 v63,r0,r11
11378: 	ea = (ctx.r11.u32) & ~0xF;
11379: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11380: 	// stvx128 v63,r0,r8
11381: 	ea = (ctx.r8.u32) & ~0xF;
11382: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11383: 	// lfs f0,404(r30)
11384: 	temp.u32 = REX_LOAD_U32(ctx.r30.u32 + 404);
11385: 	ctx.f0.f64 = double(temp.f32);
11386: 	// stfs f0,112(r1)
11387: 	temp.f32 = float(ctx.f0.f64);
11388: 	REX_STORE_U32(ctx.r1.u32 + 112, temp.u32);
11389: 	// stfs f0,120(r1)
11390: 	temp.f32 = float(ctx.f0.f64);
11391: 	REX_STORE_U32(ctx.r1.u32 + 120, temp.u32);
11392: 	// stfs f0,116(r1)
11393: 	temp.f32 = float(ctx.f0.f64);
11394: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
11395: 	// stfs f0,124(r1)
11396: 	temp.f32 = float(ctx.f0.f64);
11397: 	REX_STORE_U32(ctx.r1.u32 + 124, temp.u32);
11398: 	// lfs f0,128(r1)
11399: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 128);
11400: 	ctx.f0.f64 = double(temp.f32);
11401: 	// stfs f5,100(r1)
11402: 	temp.f32 = float(ctx.f5.f64);
11403: 	REX_STORE_U32(ctx.r1.u32 + 100, temp.u32);
11404: 	// stfs f5,96(r1)
11405: 	temp.f32 = float(ctx.f5.f64);
11406: 	REX_STORE_U32(ctx.r1.u32 + 96, temp.u32);
11407: 	// stfs f5,108(r1)
11408: 	temp.f32 = float(ctx.f5.f64);
11409: 	REX_STORE_U32(ctx.r1.u32 + 108, temp.u32);
11410: 	// stfs f5,104(r1)
11411: 	temp.f32 = float(ctx.f5.f64);
11412: 	REX_STORE_U32(ctx.r1.u32 + 104, temp.u32);
11413: 	// lvx128 v62,r0,r10
11414: 	ea = (ctx.r10.u32) & ~0xF;
11415: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11416: 	// lvx128 v61,r0,r9
11417: 	ea = (ctx.r9.u32) & ~0xF;
11418: 	simde_mm_store_si128((simde__m128i*)ctx.v61.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11419: 	// vsubfp128 v62,v61,v62
11420: 	ctx.fpscr.enableFlushModeUnconditional();
11421: 	simde_mm_store_ps(ctx.v62.f32, simde_mm_sub_ps(simde_mm_load_ps(ctx.v61.f32), simde_mm_load_ps(ctx.v62.f32)));
11422: 	// stvx128 v62,r0,r7
11423: 	ea = (ctx.r7.u32) & ~0xF;
11424: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v62.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
11425: 	// lfs f13,112(r1)
11426: 	ctx.fpscr.disableFlushModeUnconditional();
11427: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 112);
11428: 	ctx.f13.f64 = double(temp.f32);
11429: 	// stfs f0,96(r1)
11430: 	temp.f32 = float(ctx.f0.f64);
11431: 	REX_STORE_U32(ctx.r1.u32 + 96, temp.u32);
11432: 	// stfs f13,100(r1)
11433: 	temp.f32 = float(ctx.f13.f64);
11434: 	REX_STORE_U32(ctx.r1.u32 + 100, temp.u32);
11435: 	// ld r11,96(r1)
11436: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r1.u32 + 96);
11437: 	// std r11,88(r31)
11438: 	REX_STORE_U64(ctx.r31.u32 + 88, ctx.r11.u64);
11439: loc_8224119C:
11440: 	// mr r30,r27
11441: 	ctx.r30.u64 = ctx.r27.u64;
11442: loc_822411A0:
11443: 	// lbz r11,278(r31)
11444: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 278);
11445: 	// cmplwi r11,0
11446: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
11447: 	// beq 0x822412f4
11448: 	if (ctx.cr0.eq) goto loc_822412F4;
11449: 	// lbz r11,466(r31)
11450: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 466);
11451: 	// cmplwi r11,0
11452: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
11453: 	// bne 0x822412f4
11454: 	if (!ctx.cr0.eq) goto loc_822412F4;
11455: 	// lbz r11,465(r31)
11456: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 465);
11457: 	// cmplwi r11,0
11458: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
11459: 	// beq 0x822411c8
11460: 	if (ctx.cr0.eq) goto loc_822411C8;
11461: 	// stb r28,465(r31)
11462: 	REX_STORE_U8(ctx.r31.u32 + 465, ctx.r28.u8);
11463: loc_822411C8:
11464: 	// clrlwi. r11,r30,24
11465: 	ctx.r11.u64 = ctx.r30.u32 & 0xFF;
11466: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
11467: 	// bne 0x822411f0
11468: 	if (!ctx.cr0.eq) goto loc_822411F0;
11469: 	// lbz r11,279(r31)
11470: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 279);
11471: 	// cmplwi r11,0
11472: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
11473: 	// beq 0x822411f0
11474: 	if (ctx.cr0.eq) goto loc_822411F0;
11475: 	// lwz r11,0(r31)
11476: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
11477: 	// mr r3,r31
11478: 	ctx.r3.u64 = ctx.r31.u64;
11479: 	// lwz r11,156(r11)
11480: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 156);
11481: 	// mtctr r11
11482: 	ctx.ctr.u64 = ctx.r11.u64;
11483: 	// bctrl 
11484: 	ctx.lr = 0x822411F0;
11485: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
11486: loc_822411F0:
11487: 	// lis r11,0
11488: 	ctx.r11.s64 = 0;
11489: 	// ori r11,r11,62328
11490: 	ctx.r11.u64 = ctx.r11.u64 | 62328;
11491: 	// lbzx r11,r31,r11
11492: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + ctx.r11.u32);
11493: 	// cmplwi r11,0
11494: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
11495: 	// bne 0x822412f4
11496: 	if (!ctx.cr0.eq) goto loc_822412F4;
11497: 	// addis r10,r31,1
11498: 	ctx.r10.s64 = ctx.r31.s64 + 65536;
11499: 	// lwz r11,88(r31)
11500: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 88);
11501: 	// lwz r9,92(r31)
11502: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 92);
11503: 	// addi r10,r10,-3204
11504: 	ctx.r10.s64 = ctx.r10.s64 + -3204;
11505: 	// stw r28,128(r1)
11506: 	REX_STORE_U32(ctx.r1.u32 + 128, ctx.r28.u32);
11507: 	// stw r28,132(r1)
11508: 	REX_STORE_U32(ctx.r1.u32 + 132, ctx.r28.u32);
11509: 	// stw r28,140(r1)
11510: 	REX_STORE_U32(ctx.r1.u32 + 140, ctx.r28.u32);
11511: 	// stw r28,136(r1)
11512: 	REX_STORE_U32(ctx.r1.u32 + 136, ctx.r28.u32);
11513: 	// stw r11,0(r10)
11514: 	REX_STORE_U32(ctx.r10.u32 + 0, ctx.r11.u32);
11515: 	// stw r9,4(r10)
11516: 	REX_STORE_U32(ctx.r10.u32 + 4, ctx.r9.u32);
11517: 	// lwz r11,268(r31)
11518: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 268);
11519: 	// lwz r10,264(r31)
11520: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 264);
11521: 	// subf r11,r10,r11
11522: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
11523: 	// rlwinm. r11,r11,0,0,29
11524: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFC;
11525: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
11526: 	// beq 0x8224126c
11527: 	if (ctx.cr0.eq) goto loc_8224126C;
11528: 	// rotlwi r11,r10,0
11529: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
11530: 	// li r7,0
11531: 	ctx.r7.s64 = 0;
11532: 	// li r6,0
11533: 	ctx.r6.s64 = 0;
11534: 	// li r5,0
11535: 	ctx.r5.s64 = 0;
11536: 	// addi r4,r1,128
11537: 	ctx.r4.s64 = ctx.r1.s64 + 128;
11538: 	// lwz r3,0(r11)
11539: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
11540: 	// lwz r11,0(r3)
11541: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
11542: 	// lwz r11,228(r11)
11543: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 228);
11544: 	// mtctr r11
11545: 	ctx.ctr.u64 = ctx.r11.u64;
11546: 	// bctrl 
11547: 	ctx.lr = 0x82241268;
11548: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
11549: 	// b 0x822412a4
11550: 	goto loc_822412A4;
11551: loc_8224126C:
11552: 	// lwz r11,252(r31)
11553: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 252);
11554: 	// lwz r10,248(r31)
11555: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
11556: 	// subf r11,r10,r11
11557: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
11558: 	// rlwinm. r11,r11,0,0,29
11559: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFC;
11560: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
11561: 	// beq 0x822412a4
11562: 	if (ctx.cr0.eq) goto loc_822412A4;
11563: 	// rotlwi r11,r10,0
11564: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r10.u32, 0);
11565: 	// li r6,0
11566: 	ctx.r6.s64 = 0;
11567: 	// li r5,0
11568: 	ctx.r5.s64 = 0;
11569: 	// addi r4,r1,128
11570: 	ctx.r4.s64 = ctx.r1.s64 + 128;
11571: 	// lwz r3,0(r11)
11572: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
11573: 	// lwz r11,0(r3)
11574: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
11575: 	// lwz r11,132(r11)
11576: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 132);
11577: 	// mtctr r11
11578: 	ctx.ctr.u64 = ctx.r11.u64;
11579: 	// bctrl 
11580: 	ctx.lr = 0x822412A4;
11581: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
11582: loc_822412A4:
11583: 	// lwz r11,132(r1)
11584: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 132);
11585: 	// lfs f13,92(r31)
11586: 	ctx.fpscr.disableFlushMode();
11587: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 92);
11588: 	ctx.f13.f64 = double(temp.f32);
11589: 	// lwz r10,140(r1)
11590: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r1.u32 + 140);
11591: 	// lfs f0,0(r26)
11592: 	temp.u32 = REX_LOAD_U32(ctx.r26.u32 + 0);
11593: 	ctx.f0.f64 = double(temp.f32);
11594: 	// extsw r9,r11
11595: 	ctx.r9.s64 = ctx.r11.s32;
11596: 	// subf r11,r11,r10
11597: 	ctx.r11.u64 = ctx.r10.u64 - ctx.r11.u64;
11598: 	// std r9,128(r1)
11599: 	REX_STORE_U64(ctx.r1.u32 + 128, ctx.r9.u64);
11600: 	// extsw r11,r11
11601: 	ctx.r11.s64 = ctx.r11.s32;
11602: 	// lfd f12,128(r1)
11603: 	ctx.f12.u64 = REX_LOAD_U64(ctx.r1.u32 + 128);
11604: 	// std r11,128(r1)
11605: 	REX_STORE_U64(ctx.r1.u32 + 128, ctx.r11.u64);
11606: 	// fcfid f12,f12
11607: 	ctx.f12.f64 = double(ctx.f12.s64);
11608: 	// lis r11,0
11609: 	ctx.r11.s64 = 0;
11610: 	// ori r11,r11,62336
11611: 	ctx.r11.u64 = ctx.r11.u64 | 62336;
11612: 	// frsp f12,f12
11613: 	ctx.f12.f64 = double(float(ctx.f12.f64));
11614: 	// lfd f11,128(r1)
11615: 	ctx.f11.u64 = REX_LOAD_U64(ctx.r1.u32 + 128);
11616: 	// fcfid f11,f11
11617: 	ctx.f11.f64 = double(ctx.f11.s64);
11618: 	// frsp f11,f11
11619: 	ctx.f11.f64 = double(float(ctx.f11.f64));
11620: 	// fmadds f0,f11,f0,f13
11621: 	ctx.f0.f64 = double(float(std::fma(ctx.f11.f64, ctx.f0.f64, ctx.f13.f64)));
11622: 	// fadds f0,f0,f12
11623: 	ctx.f0.f64 = double(float(ctx.f0.f64 + ctx.f12.f64));
11624: 	// stfsx f0,r31,r11
11625: 	temp.f32 = float(ctx.f0.f64);
11626: 	REX_STORE_U32(ctx.r31.u32 + ctx.r11.u32, temp.u32);
11627: loc_822412F4:
11628: 	// addi r1,r1,272
11629: 	ctx.r1.s64 = ctx.r1.s64 + 272;
11630: 	// b 0x827566f4
11631: 	__restgprlr_23(ctx, base);
11632: 	return;
11633: }
CALL default/harmonyrecomp_recomp.1.cpp:10725 function=sub_82240CB0 : // bl 0x82377e78
--- CONTEXT 10705-10745 ---
10705: 	ctx.f0.f64 = double(temp.f32);
10706: 	// li r6,4
10707: 	ctx.r6.s64 = 4;
10708: 	// lfs f13,88(r31)
10709: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 88);
10710: 	ctx.f13.f64 = double(temp.f32);
10711: 	// fctiwz f0,f0
10712: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
10713: 	// fctiwz f13,f13
10714: 	ctx.f13.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
10715: 	// stfd f0,96(r1)
10716: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
10717: 	// stfd f13,80(r1)
10718: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f13.u64);
10719: 	// lwz r5,0(r30)
10720: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10721: 	// lwz r4,100(r1)
10722: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
10723: 	// lwz r3,84(r1)
10724: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
10725: 	// bl 0x82377e78
10726: 	ctx.lr = 0x82240D50;
10727: 	sub_82377E78(ctx, base);
10728: loc_82240D50:
10729: 	// stw r28,0(r30)
10730: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r28.u32);
10731: loc_82240D54:
10732: 	// addis r30,r31,1
10733: 	ctx.r30.s64 = ctx.r31.s64 + 65536;
10734: 	// addi r30,r30,-3172
10735: 	ctx.r30.s64 = ctx.r30.s64 + -3172;
10736: 	// lwz r11,0(r30)
10737: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
10738: 	// cmplwi cr6,r11,0
10739: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
10740: 	// beq cr6,0x82240d94
10741: 	if (ctx.cr6.eq) goto loc_82240D94;
10742: 	// bl 0x82223348
10743: 	ctx.lr = 0x82240D6C;
10744: 	sub_82223348(ctx, base);
10745: 	// lwz r11,0(r30)

=== SOURCE default/harmonyrecomp_recomp.10.cpp SHA-256 A938845176EA7359A2169081FCFA24CB79BDAD8AF9B00B21A17B751269215B77 ===

=== SOURCE default/harmonyrecomp_recomp.11.cpp SHA-256 AE2C5723030802BB165B51C6E4072972EBB74165C3C06B5936B358368B8CF1CA ===

=== SOURCE default/harmonyrecomp_recomp.12.cpp SHA-256 E5A9D2E1BE837EF2F1AC13CA0C7AC44B8EF35C50D28A8C5A8EBADCD44D1E0989 ===

=== SOURCE default/harmonyrecomp_recomp.13.cpp SHA-256 E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC ===
--- DEFINITION sub_82377E78 lines 7307-7692 ---
7307: DEFINE_REX_FUNC(sub_82377E78) {
7308: 	REX_FUNC_PROLOGUE();
7309: 	PPCRegister temp{};
7310: 	uint32_t ea{};
7311: 	// mflr r12
7312: 	ctx.r12.u64 = ctx.lr;
7313: 	// bl 0x827566a4
7314: 	ctx.lr = 0x82377E80;
7315: 	__savegprlr_23(ctx, base);
7316: 	// stwu r1,-192(r1)
7317: 	ea = -192 + ctx.r1.u32;
7318: 	REX_STORE_U32(ea, ctx.r1.u32);
7319: 	ctx.r1.u32 = ea;
7320: 	// lis r11,-32110
7321: 	ctx.r11.s64 = -2104360960;
7322: 	// mr r26,r3
7323: 	ctx.r26.u64 = ctx.r3.u64;
7324: 	// mr r27,r4
7325: 	ctx.r27.u64 = ctx.r4.u64;
7326: 	// mr r23,r5
7327: 	ctx.r23.u64 = ctx.r5.u64;
7328: 	// mr r24,r6
7329: 	ctx.r24.u64 = ctx.r6.u64;
7330: 	// lwz r29,-9988(r11)
7331: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r11.u32 + -9988);
7332: 	// rlwinm. r10,r6,0,27,27
7333: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r6.u32 | (ctx.r6.u64 << 32), 0) & 0x10;
7334: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
7335: 	// bne 0x82377eec
7336: 	if (!ctx.cr0.eq) goto loc_82377EEC;
7337: 	// lis r11,-32110
7338: 	ctx.r11.s64 = -2104360960;
7339: 	// lwz r11,-9960(r11)
7340: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9960);
7341: 	// cmplwi cr6,r11,0
7342: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
7343: 	// beq cr6,0x82377eec
7344: 	if (ctx.cr6.eq) goto loc_82377EEC;
7345: 	// li r6,0
7346: 	ctx.r6.s64 = 0;
7347: 	// li r5,0
7348: 	ctx.r5.s64 = 0;
7349: 	// bl 0x823c2d80
7350: 	ctx.lr = 0x82377EC0;
7351: 	sub_823C2D80(ctx, base);
7352: 	// cmpwi r3,0
7353: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
7354: 	// beq 0x82377eec
7355: 	if (ctx.cr0.eq) goto loc_82377EEC;
7356: 	// cmpwi cr6,r3,-16
7357: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, -16, ctx.xer);
7358: 	// bge cr6,0x82377ee8
7359: 	if (!ctx.cr6.lt) goto loc_82377EE8;
7360: 	// li r5,0
7361: 	ctx.r5.s64 = 0;
7362: 	// mr r4,r27
7363: 	ctx.r4.u64 = ctx.r27.u64;
7364: 	// mr r3,r26
7365: 	ctx.r3.u64 = ctx.r26.u64;
7366: 	// bl 0x823c29c8
7367: 	ctx.lr = 0x82377EE0;
7368: 	sub_823C29C8(ctx, base);
7369: 	// cmpwi cr6,r3,16
7370: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 16, ctx.xer);
7371: 	// bge cr6,0x82377f60
7372: 	if (!ctx.cr6.lt) goto loc_82377F60;
7373: loc_82377EE8:
7374: 	// add r27,r3,r27
7375: 	ctx.r27.u64 = ctx.r3.u64 + ctx.r27.u64;
7376: loc_82377EEC:
7377: 	// lbz r11,200(r29)
7378: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r29.u32 + 200);
7379: 	// addi r25,r29,172
7380: 	ctx.r25.s64 = ctx.r29.s64 + 172;
7381: 	// cmplwi r11,0
7382: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
7383: 	// beq 0x82377f04
7384: 	if (ctx.cr0.eq) goto loc_82377F04;
7385: 	// mr r3,r25
7386: 	ctx.r3.u64 = ctx.r25.u64;
7387: 	// bl 0x82872dfc
7388: 	ctx.lr = 0x82377F04;
7389: 	__imp__RtlEnterCriticalSection(ctx, base);
7390: loc_82377F04:
7391: 	// lwz r10,228(r29)
7392: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r29.u32 + 228);
7393: 	// lis r11,-32113
7394: 	ctx.r11.s64 = -2104557568;
7395: 	// cmplwi cr6,r10,0
7396: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
7397: 	// addi r28,r11,22392
7398: 	ctx.r28.s64 = ctx.r11.s64 + 22392;
7399: 	// beq cr6,0x82377f68
7400: 	if (ctx.cr6.eq) goto loc_82377F68;
7401: 	// lwz r11,224(r29)
7402: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 224);
7403: 	// addi r31,r29,220
7404: 	ctx.r31.s64 = ctx.r29.s64 + 220;
7405: 	// mr r10,r11
7406: 	ctx.r10.u64 = ctx.r11.u64;
7407: 	// lwz r11,0(r11)
7408: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
7409: 	// lwz r3,0(r10)
7410: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
7411: 	// cmplw cr6,r3,r10
7412: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r10.u32, ctx.xer);
7413: 	// lhz r30,8(r11)
7414: 	ctx.r30.u64 = REX_LOAD_U16(ctx.r11.u32 + 8);
7415: 	// beq cr6,0x82378000
7416: 	if (ctx.cr6.eq) goto loc_82378000;
7417: 	// lwz r11,4(r3)
7418: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
7419: 	// lwz r10,0(r3)
7420: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
7421: 	// stw r10,0(r11)
7422: 	REX_STORE_U32(ctx.r11.u32 + 0, ctx.r10.u32);
7423: 	// lwz r11,0(r3)
7424: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
7425: 	// lwz r10,4(r3)
7426: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
7427: 	// stw r10,4(r11)
7428: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r10.u32);
7429: 	// bl 0x825fc588
7430: 	ctx.lr = 0x82377F54;
7431: 	sub_825FC588(ctx, base);
7432: 	// lwz r11,8(r31)
7433: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
7434: 	// addi r11,r11,-1
7435: 	ctx.r11.s64 = ctx.r11.s64 + -1;
7436: 	// b 0x82377fec
7437: 	goto loc_82377FEC;
7438: loc_82377F60:
7439: 	// li r3,-1
7440: 	ctx.r3.s64 = -1;
7441: 	// b 0x82378108
7442: 	goto loc_82378108;
7443: loc_82377F68:
7444: 	// lwz r11,212(r29)
7445: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 212);
7446: 	// li r5,0
7447: 	ctx.r5.s64 = 0;
7448: 	// lwz r10,208(r29)
7449: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r29.u32 + 208);
7450: 	// li r4,8
7451: 	ctx.r4.s64 = 8;
7452: 	// lwz r3,44(r28)
7453: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
7454: 	// addi r31,r29,204
7455: 	ctx.r31.s64 = ctx.r29.s64 + 204;
7456: 	// subf r11,r10,r11
7457: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
7458: 	// srawi r11,r11,2
7459: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
7460: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
7461: 	// clrlwi r30,r11,16
7462: 	ctx.r30.u64 = ctx.r11.u32 & 0xFFFF;
7463: 	// bl 0x825fc4b0
7464: 	ctx.lr = 0x82377F90;
7465: 	sub_825FC4B0(ctx, base);
7466: 	// cmplwi r3,0
7467: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
7468: 	// li r11,0
7469: 	ctx.r11.s64 = 0;
7470: 	// beq 0x82377fb0
7471: 	if (ctx.cr0.eq) goto loc_82377FB0;
7472: 	// mr r9,r3
7473: 	ctx.r9.u64 = ctx.r3.u64;
7474: 	// sth r11,0(r3)
7475: 	REX_STORE_U16(ctx.r3.u32 + 0, ctx.r11.u16);
7476: 	// sth r11,2(r3)
7477: 	REX_STORE_U16(ctx.r3.u32 + 2, ctx.r11.u16);
7478: 	// stw r11,4(r3)
7479: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r11.u32);
7480: 	// b 0x82377fb4
7481: 	goto loc_82377FB4;
7482: loc_82377FB0:
7483: 	// mr r9,r11
7484: 	ctx.r9.u64 = ctx.r11.u64;
7485: loc_82377FB4:
7486: 	// lwz r10,4(r31)
7487: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
7488: 	// stw r9,80(r1)
7489: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r9.u32);
7490: 	// cmplwi cr6,r10,0
7491: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
7492: 	// beq cr6,0x82377fd0
7493: 	if (ctx.cr6.eq) goto loc_82377FD0;
7494: 	// lwz r11,12(r31)
7495: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 12);
7496: 	// subf r11,r10,r11
7497: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
7498: 	// srawi r11,r11,2
7499: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
7500: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
7501: loc_82377FD0:
7502: 	// lwz r4,8(r31)
7503: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
7504: 	// subf r10,r10,r4
7505: 	ctx.r10.u64 = ctx.r4.u64 - ctx.r10.u64;
7506: 	// srawi r10,r10,2
7507: 	ctx.xer.ca = (ctx.r10.s32 < 0) & ((ctx.r10.u32 & 0x3) != 0);
7508: 	ctx.r10.s64 = ctx.r10.s32 >> 2;
7509: 	// cmplw cr6,r10,r11
7510: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
7511: 	// bge cr6,0x82377ff4
7512: 	if (!ctx.cr6.lt) goto loc_82377FF4;
7513: 	// addi r11,r4,4
7514: 	ctx.r11.s64 = ctx.r4.s64 + 4;
7515: 	// stw r9,0(r4)
7516: 	REX_STORE_U32(ctx.r4.u32 + 0, ctx.r9.u32);
7517: loc_82377FEC:
7518: 	// stw r11,8(r31)
7519: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r11.u32);
7520: 	// b 0x82378000
7521: 	goto loc_82378000;
7522: loc_82377FF4:
7523: 	// addi r5,r1,80
7524: 	ctx.r5.s64 = ctx.r1.s64 + 80;
7525: 	// mr r3,r31
7526: 	ctx.r3.u64 = ctx.r31.u64;
7527: 	// bl 0x823916c0
7528: 	ctx.lr = 0x82378000;
7529: 	sub_823916C0(ctx, base);
7530: loc_82378000:
7531: 	// lwz r11,208(r29)
7532: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + 208);
7533: 	// rlwinm r10,r30,2,14,29
7534: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r30.u32 | (ctx.r30.u64 << 32), 2) & 0x3FFFC;
7535: 	// li r9,1
7536: 	ctx.r9.s64 = 1;
7537: 	// lis r8,-32110
7538: 	ctx.r8.s64 = -2104360960;
7539: 	// clrlwi r7,r30,16
7540: 	ctx.r7.u64 = ctx.r30.u32 & 0xFFFF;
7541: 	// lwzx r31,r10,r11
7542: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r11.u32);
7543: 	// lwz r3,-9744(r8)
7544: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r8.u32 + -9744);
7545: 	// lhz r11,2(r31)
7546: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r31.u32 + 2);
7547: 	// sth r9,0(r31)
7548: 	REX_STORE_U16(ctx.r31.u32 + 0, ctx.r9.u16);
7549: 	// addi r11,r11,1
7550: 	ctx.r11.s64 = ctx.r11.s64 + 1;
7551: 	// clrlwi r11,r11,16
7552: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
7553: 	// sth r11,2(r31)
7554: 	REX_STORE_U16(ctx.r31.u32 + 2, ctx.r11.u16);
7555: 	// rlwinm r11,r11,16,0,15
7556: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 16) & 0xFFFF0000;
7557: 	// or r29,r11,r7
7558: 	ctx.r29.u64 = ctx.r11.u64 | ctx.r7.u64;
7559: 	// bl 0x825beae8
7560: 	ctx.lr = 0x8237803C;
7561: 	sub_825BEAE8(ctx, base);
7562: 	// extsw r10,r27
7563: 	ctx.r10.s64 = ctx.r27.s32;
7564: 	// extsw r9,r26
7565: 	ctx.r9.s64 = ctx.r26.s32;
7566: 	// lwz r11,44(r28)
7567: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
7568: 	// std r10,80(r1)
7569: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
7570: 	// lfd f0,80(r1)
7571: 	ctx.fpscr.disableFlushMode();
7572: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
7573: 	// std r9,80(r1)
7574: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r9.u64);
7575: 	// lfd f13,80(r1)
7576: 	ctx.f13.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
7577: 	// addi r10,r1,80
7578: 	ctx.r10.s64 = ctx.r1.s64 + 80;
7579: 	// fcfid f0,f0
7580: 	ctx.f0.f64 = double(ctx.f0.s64);
7581: 	// fcfid f13,f13
7582: 	ctx.f13.f64 = double(ctx.f13.s64);
7583: 	// addi r9,r1,80
7584: 	ctx.r9.s64 = ctx.r1.s64 + 80;
7585: 	// addi r8,r1,80
7586: 	ctx.r8.s64 = ctx.r1.s64 + 80;
7587: 	// frsp f0,f0
7588: 	ctx.f0.f64 = double(float(ctx.f0.f64));
7589: 	// mr r30,r3
7590: 	ctx.r30.u64 = ctx.r3.u64;
7591: 	// li r5,0
7592: 	ctx.r5.s64 = 0;
7593: 	// li r4,192
7594: 	ctx.r4.s64 = 192;
7595: 	// mr r3,r11
7596: 	ctx.r3.u64 = ctx.r11.u64;
7597: 	// frsp f13,f13
7598: 	ctx.f13.f64 = double(float(ctx.f13.f64));
7599: 	// stfs f13,92(r1)
7600: 	temp.f32 = float(ctx.f13.f64);
7601: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
7602: 	// stfs f13,88(r1)
7603: 	temp.f32 = float(ctx.f13.f64);
7604: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
7605: 	// stfs f13,84(r1)
7606: 	temp.f32 = float(ctx.f13.f64);
7607: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
7608: 	// stfs f13,80(r1)
7609: 	temp.f32 = float(ctx.f13.f64);
7610: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
7611: 	// lvx128 v63,r0,r10
7612: 	ea = (ctx.r10.u32) & ~0xF;
7613: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
7614: 	// addi r10,r1,96
7615: 	ctx.r10.s64 = ctx.r1.s64 + 96;
7616: 	// stfs f0,84(r1)
7617: 	temp.f32 = float(ctx.f0.f64);
7618: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
7619: 	// stfs f0,80(r1)
7620: 	temp.f32 = float(ctx.f0.f64);
7621: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
7622: 	// stfs f0,92(r1)
7623: 	temp.f32 = float(ctx.f0.f64);
7624: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
7625: 	// stfs f0,88(r1)
7626: 	temp.f32 = float(ctx.f0.f64);
7627: 	REX_STORE_U32(ctx.r1.u32 + 88, temp.u32);
7628: 	// stvx128 v63,r0,r10
7629: 	ea = (ctx.r10.u32) & ~0xF;
7630: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v63.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
7631: 	// lfs f13,96(r1)
7632: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 96);
7633: 	ctx.f13.f64 = double(temp.f32);
7634: 	// lvx128 v62,r0,r9
7635: 	ea = (ctx.r9.u32) & ~0xF;
7636: 	simde_mm_store_si128((simde__m128i*)ctx.v62.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
7637: 	// stvx128 v62,r0,r8
7638: 	ea = (ctx.r8.u32) & ~0xF;
7639: 	simde_mm_store_si128((simde__m128i*)REX_RAW_ADDR(ea), simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)ctx.v62.u8), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
7640: 	// lfs f0,80(r1)
7641: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
7642: 	ctx.f0.f64 = double(temp.f32);
7643: 	// stfs f0,84(r1)
7644: 	temp.f32 = float(ctx.f0.f64);
7645: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
7646: 	// stfs f13,80(r1)
7647: 	temp.f32 = float(ctx.f13.f64);
7648: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
7649: 	// bl 0x825fc4b0
7650: 	ctx.lr = 0x823780CC;
7651: 	sub_825FC4B0(ctx, base);
7652: 	// cmplwi r3,0
7653: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
7654: 	// beq 0x823780ec
7655: 	if (ctx.cr0.eq) goto loc_823780EC;
7656: 	// mr r8,r24
7657: 	ctx.r8.u64 = ctx.r24.u64;
7658: 	// addi r7,r1,80
7659: 	ctx.r7.s64 = ctx.r1.s64 + 80;
7660: 	// mr r6,r23
7661: 	ctx.r6.u64 = ctx.r23.u64;
7662: 	// mr r5,r30
7663: 	ctx.r5.u64 = ctx.r30.u64;
7664: 	// mr r4,r29
7665: 	ctx.r4.u64 = ctx.r29.u64;
7666: 	// bl 0x82373940
7667: 	ctx.lr = 0x823780EC;
7668: 	sub_82373940(ctx, base);
7669: loc_823780EC:
7670: 	// stw r30,4(r31)
7671: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r30.u32);
7672: 	// lbz r11,28(r25)
7673: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r25.u32 + 28);
7674: 	// cmplwi r11,0
7675: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
7676: 	// beq 0x82378104
7677: 	if (ctx.cr0.eq) goto loc_82378104;
7678: 	// mr r3,r25
7679: 	ctx.r3.u64 = ctx.r25.u64;
7680: 	// bl 0x82872dec
7681: 	ctx.lr = 0x82378104;
7682: 	__imp__RtlLeaveCriticalSection(ctx, base);
7683: loc_82378104:
7684: 	// mr r3,r29
7685: 	ctx.r3.u64 = ctx.r29.u64;
7686: loc_82378108:
7687: 	// addi r1,r1,192
7688: 	ctx.r1.s64 = ctx.r1.s64 + 192;
7689: 	// b 0x827566f4
7690: 	__restgprlr_23(ctx, base);
7691: 	return;
7692: }
CALL default/harmonyrecomp_recomp.13.cpp:17057 function=sub_8237BA10 : // bl 0x82377e78
--- CONTEXT 17037-17077 ---
17037: 	// lwz r5,268(r27)
17038: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r27.u32 + 268);
17039: 	// cmplwi cr6,r5,0
17040: 	ctx.cr6.compare<uint32_t>(ctx.r5.u32, 0, ctx.xer);
17041: 	// beq cr6,0x8237bc60
17042: 	if (ctx.cr6.eq) goto loc_8237BC60;
17043: 	// lis r11,-32110
17044: 	ctx.r11.s64 = -2104360960;
17045: 	// lwz r11,-9988(r11)
17046: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9988);
17047: 	// cmplwi cr6,r11,0
17048: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17049: 	// beq cr6,0x8237bc60
17050: 	if (ctx.cr6.eq) goto loc_8237BC60;
17051: 	// li r6,0
17052: 	ctx.r6.s64 = 0;
17053: 	// lwz r4,264(r27)
17054: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r27.u32 + 264);
17055: 	// lwz r3,260(r27)
17056: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r27.u32 + 260);
17057: 	// bl 0x82377e78
17058: 	ctx.lr = 0x8237BC60;
17059: 	sub_82377E78(ctx, base);
17060: loc_8237BC60:
17061: 	// addi r1,r1,176
17062: 	ctx.r1.s64 = ctx.r1.s64 + 176;
17063: 	// b 0x827566fc
17064: 	__restgprlr_25(ctx, base);
17065: 	return;
17066: }
17067: 
17068: DEFINE_REX_FUNC(sub_8237BC68) {
17069: 	REX_FUNC_PROLOGUE();
17070: 	PPCRegister temp{};
17071: 	uint32_t ea{};
17072: 	// mflr r12
17073: 	ctx.r12.u64 = ctx.lr;
17074: 	// bl 0x827566b0
17075: 	ctx.lr = 0x8237BC70;
17076: 	__savegprlr_26(ctx, base);
17077: 	// stfd f30,-72(r1)
CALL default/harmonyrecomp_recomp.13.cpp:30912 function=sub_823814D8 : // bl 0x82377e78
--- CONTEXT 30892-30932 ---
30892: 	// lfs f0,96(r1)
30893: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 96);
30894: 	ctx.f0.f64 = double(temp.f32);
30895: 	// li r6,0
30896: 	ctx.r6.s64 = 0;
30897: 	// lfs f13,80(r1)
30898: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 80);
30899: 	ctx.f13.f64 = double(temp.f32);
30900: 	// fctiwz f0,f0
30901: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
30902: 	// stfd f0,80(r1)
30903: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
30904: 	// fctiwz f0,f13
30905: 	ctx.f0.s64 = std::isnan(ctx.f13.f64) ? int64_t(0x80000000U) : (ctx.f13.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f13.f64));
30906: 	// stfd f0,96(r1)
30907: 	REX_STORE_U64(ctx.r1.u32 + 96, ctx.f0.u64);
30908: 	// lwz r4,84(r1)
30909: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
30910: 	// lwz r3,100(r1)
30911: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 100);
30912: 	// bl 0x82377e78
30913: 	ctx.lr = 0x82381584;
30914: 	sub_82377E78(ctx, base);
30915: loc_82381584:
30916: 	// stw r30,356(r31)
30917: 	REX_STORE_U32(ctx.r31.u32 + 356, ctx.r30.u32);
30918: loc_82381588:
30919: 	// lbz r11,260(r31)
30920: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 260);
30921: 	// cmplwi r11,0
30922: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
30923: 	// beq 0x82381618
30924: 	if (ctx.cr0.eq) goto loc_82381618;
30925: 	// stb r30,260(r31)
30926: 	REX_STORE_U8(ctx.r31.u32 + 260, ctx.r30.u8);
30927: 	// stb r30,261(r31)
30928: 	REX_STORE_U8(ctx.r31.u32 + 261, ctx.r30.u8);
30929: 	// bl 0x8245cce8
30930: 	ctx.lr = 0x823815A0;
30931: 	sub_8245CCE8(ctx, base);
30932: 	// cmplwi r3,0

=== SOURCE default/harmonyrecomp_recomp.14.cpp SHA-256 73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C ===
CALL default/harmonyrecomp_recomp.14.cpp:56155 function=sub_823A4BD8 : // bl 0x82377e78
--- CONTEXT 56135-56175 ---
56135: 	// lwz r5,272(r31)
56136: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r31.u32 + 272);
56137: 	// cmplwi cr6,r5,0
56138: 	ctx.cr6.compare<uint32_t>(ctx.r5.u32, 0, ctx.xer);
56139: 	// beq cr6,0x823a4d44
56140: 	if (ctx.cr6.eq) goto loc_823A4D44;
56141: 	// lis r11,-32110
56142: 	ctx.r11.s64 = -2104360960;
56143: 	// lwz r11,-9988(r11)
56144: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9988);
56145: 	// cmplwi cr6,r11,0
56146: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56147: 	// beq cr6,0x823a4d3c
56148: 	if (ctx.cr6.eq) goto loc_823A4D3C;
56149: 	// li r6,17
56150: 	ctx.r6.s64 = 17;
56151: 	// lwz r4,280(r31)
56152: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 280);
56153: 	// lwz r3,276(r31)
56154: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 276);
56155: 	// bl 0x82377e78
56156: 	ctx.lr = 0x823A4D3C;
56157: 	sub_82377E78(ctx, base);
56158: loc_823A4D3C:
56159: 	// li r11,0
56160: 	ctx.r11.s64 = 0;
56161: 	// stb r11,284(r31)
56162: 	REX_STORE_U8(ctx.r31.u32 + 284, ctx.r11.u8);
56163: loc_823A4D44:
56164: 	// addi r1,r1,96
56165: 	ctx.r1.s64 = ctx.r1.s64 + 96;
56166: 	// lwz r12,-8(r1)
56167: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
56168: 	// mtlr r12
56169: 	ctx.lr = ctx.r12.u64;
56170: 	// ld r31,-16(r1)
56171: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
56172: 	// blr 
56173: 	return;
56174: }
56175: 
CALL default/harmonyrecomp_recomp.14.cpp:56555 function=sub_823A4F88 : // bl 0x82377e78
--- CONTEXT 56535-56575 ---
56535: 	ctx.r11.u64 = ctx.r11.u32 & 0xFFFF;
56536: 	// lwzx r10,r10,r30
56537: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + ctx.r30.u32);
56538: 	// add. r5,r10,r11
56539: 	ctx.r5.u64 = ctx.r10.u64 + ctx.r11.u64;
56540: 	ctx.cr0.compare<int32_t>(ctx.r5.s32, 0, ctx.xer);
56541: 	// beq 0x823a4fe8
56542: 	if (ctx.cr0.eq) goto loc_823A4FE8;
56543: 	// lwz r11,-9988(r28)
56544: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9988);
56545: 	// cmplwi cr6,r11,0
56546: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56547: 	// beq cr6,0x823a4fe8
56548: 	if (ctx.cr6.eq) goto loc_823A4FE8;
56549: 	// li r6,1
56550: 	ctx.r6.s64 = 1;
56551: 	// lwz r3,-4(r31)
56552: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + -4);
56553: 	// lwz r4,0(r31)
56554: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
56555: 	// bl 0x82377e78
56556: 	ctx.lr = 0x823A4FE8;
56557: 	sub_82377E78(ctx, base);
56558: loc_823A4FE8:
56559: 	// addic. r29,r29,-1
56560: 	ctx.xer.ca = ctx.r29.u32 > 0;
56561: 	ctx.r29.s64 = ctx.r29.s64 + -1;
56562: 	ctx.cr0.compare<int32_t>(ctx.r29.s32, 0, ctx.xer);
56563: 	// addi r31,r31,12
56564: 	ctx.r31.s64 = ctx.r31.s64 + 12;
56565: 	// bne 0x823a4fb4
56566: 	if (!ctx.cr0.eq) goto loc_823A4FB4;
56567: loc_823A4FF4:
56568: 	// addi r1,r1,128
56569: 	ctx.r1.s64 = ctx.r1.s64 + 128;
56570: 	// b 0x82756708
56571: 	__restgprlr_28(ctx, base);
56572: 	return;
56573: }
56574: 
56575: DEFINE_REX_FUNC(sub_823A5000) {
CALL default/harmonyrecomp_recomp.14.cpp:62691 function=sub_823A76C8 : // bl 0x82377e78
--- CONTEXT 62671-62711 ---
62671: 	// lwz r4,264(r3)
62672: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r3.u32 + 264);
62673: 	// li r29,-1
62674: 	ctx.r29.s64 = -1;
62675: 	// lwz r10,260(r3)
62676: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r3.u32 + 260);
62677: 	// stb r11,268(r31)
62678: 	REX_STORE_U8(ctx.r31.u32 + 268, ctx.r11.u8);
62679: 	// mr r3,r29
62680: 	ctx.r3.u64 = ctx.r29.u64;
62681: 	// lwz r11,-9988(r30)
62682: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9988);
62683: 	// cmplwi cr6,r11,0
62684: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62685: 	// beq cr6,0x823a7720
62686: 	if (ctx.cr6.eq) goto loc_823A7720;
62687: 	// li r6,1
62688: 	ctx.r6.s64 = 1;
62689: 	// mr r3,r10
62690: 	ctx.r3.u64 = ctx.r10.u64;
62691: 	// bl 0x82377e78
62692: 	ctx.lr = 0x823A771C;
62693: 	sub_82377E78(ctx, base);
62694: 	// lwz r11,-9988(r30)
62695: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9988);
62696: loc_823A7720:
62697: 	// cmplwi cr6,r11,0
62698: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62699: 	// stw r3,252(r31)
62700: 	REX_STORE_U32(ctx.r31.u32 + 252, ctx.r3.u32);
62701: 	// beq cr6,0x823a7738
62702: 	if (ctx.cr6.eq) goto loc_823A7738;
62703: 	// bl 0x823781f8
62704: 	ctx.lr = 0x823A7730;
62705: 	sub_823781F8(ctx, base);
62706: 	// cmplwi r3,0
62707: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
62708: 	// bne 0x823a7740
62709: 	if (!ctx.cr0.eq) goto loc_823A7740;
62710: loc_823A7738:
62711: 	// stw r29,252(r31)

=== SOURCE default/harmonyrecomp_recomp.15.cpp SHA-256 1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD ===
CALL default/harmonyrecomp_recomp.15.cpp:1283 function=sub_823A8F78 : // bl 0x82377e78
--- CONTEXT 1263-1303 ---
1263: 	ctx.r6.s64 = 8;
1264: 	// fctiwz f0,f0
1265: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
1266: 	// stfd f0,80(r1)
1267: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
1268: 	// lfs f0,232(r31)
1269: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 232);
1270: 	ctx.f0.f64 = double(temp.f32);
1271: 	// mr r5,r28
1272: 	ctx.r5.u64 = ctx.r28.u64;
1273: 	// fctiwz f0,f0
1274: 	ctx.f0.s64 = std::isnan(ctx.f0.f64) ? int64_t(0x80000000U) : (ctx.f0.f64 > double(INT_MAX)) ? INT_MAX : simde_mm_cvttsd_si32(simde_mm_load_sd(&ctx.f0.f64));
1275: 	// stfd f0,112(r1)
1276: 	REX_STORE_U64(ctx.r1.u32 + 112, ctx.f0.u64);
1277: 	// lwz r3,116(r1)
1278: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 116);
1279: 	// lwz r11,84(r1)
1280: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
1281: 	// addi r4,r11,-16
1282: 	ctx.r4.s64 = ctx.r11.s64 + -16;
1283: 	// bl 0x82377e78
1284: 	ctx.lr = 0x823A97C8;
1285: 	sub_82377E78(ctx, base);
1286: loc_823A97C8:
1287: 	// li r3,38
1288: 	ctx.r3.s64 = 38;
1289: 	// cmpwi cr6,r27,1
1290: 	ctx.cr6.compare<int32_t>(ctx.r27.s32, 1, ctx.xer);
1291: 	// beq cr6,0x823a97fc
1292: 	if (ctx.cr6.eq) goto loc_823A97FC;
1293: 	// cmpwi cr6,r27,2
1294: 	ctx.cr6.compare<int32_t>(ctx.r27.s32, 2, ctx.xer);
1295: 	// ble cr6,0x823a9800
1296: 	if (!ctx.cr6.gt) goto loc_823A9800;
1297: 	// cmpwi cr6,r27,4
1298: 	ctx.cr6.compare<int32_t>(ctx.r27.s32, 4, ctx.xer);
1299: 	// ble cr6,0x823a97f4
1300: 	if (!ctx.cr6.gt) goto loc_823A97F4;
1301: 	// cmpwi cr6,r27,12
1302: 	ctx.cr6.compare<int32_t>(ctx.r27.s32, 12, ctx.xer);
1303: 	// bgt cr6,0x823a9800
CALL default/harmonyrecomp_recomp.15.cpp:37676 function=sub_823B7D60 : // bl 0x82377e78
--- CONTEXT 37656-37696 ---
37656: 	// cmplwi r11,0
37657: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
37658: 	// beq 0x823b7dc0
37659: 	if (ctx.cr0.eq) goto loc_823B7DC0;
37660: 	// lis r11,-32110
37661: 	ctx.r11.s64 = -2104360960;
37662: 	// lwz r11,-9988(r11)
37663: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9988);
37664: 	// cmplwi cr6,r11,0
37665: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
37666: 	// beq cr6,0x823b7db0
37667: 	if (ctx.cr6.eq) goto loc_823B7DB0;
37668: 	// lwz r5,232(r3)
37669: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r3.u32 + 232);
37670: 	// li r6,1
37671: 	ctx.r6.s64 = 1;
37672: 	// li r4,1400
37673: 	ctx.r4.s64 = 1400;
37674: 	// li r3,2162
37675: 	ctx.r3.s64 = 2162;
37676: 	// bl 0x82377e78
37677: 	ctx.lr = 0x823B7DB0;
37678: 	sub_82377E78(ctx, base);
37679: loc_823B7DB0:
37680: 	// li r5,1400
37681: 	ctx.r5.s64 = 1400;
37682: 	// li r4,2162
37683: 	ctx.r4.s64 = 2162;
37684: 	// li r3,372
37685: 	ctx.r3.s64 = 372;
37686: 	// bl 0x82250ad8
37687: 	ctx.lr = 0x823B7DC0;
37688: 	sub_82250AD8(ctx, base);
37689: loc_823B7DC0:
37690: 	// lwz r11,12(r31)
37691: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 12);
37692: 	// rlwinm r11,r11,0,31,29
37693: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFFFFFFFFFD;
37694: 	// stw r11,12(r31)
37695: 	REX_STORE_U32(ctx.r31.u32 + 12, ctx.r11.u32);
37696: 	// addi r1,r1,96

=== SOURCE default/harmonyrecomp_recomp.16.cpp SHA-256 54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8 ===

=== SOURCE default/harmonyrecomp_recomp.17.cpp SHA-256 8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD ===

=== SOURCE default/harmonyrecomp_recomp.18.cpp SHA-256 6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6 ===

=== SOURCE default/harmonyrecomp_recomp.19.cpp SHA-256 C66B944B4480BBA4D1D2CBB2EA735D70A4E05CC0BC498DC35F21B68A6219FFCA ===

=== SOURCE default/harmonyrecomp_recomp.2.cpp SHA-256 3776984A7A5CD926770BD1077F528767DCF6296E42509D3037FC72DB73432FA0 ===

=== SOURCE default/harmonyrecomp_recomp.20.cpp SHA-256 C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81 ===
CALL default/harmonyrecomp_recomp.20.cpp:57355 function=sub_82452DF0 : // bl 0x82377e78
--- CONTEXT 57335-57375 ---
57335: 	if (ctx.r11.s32 == 0 || ctx.r11.u32 < 0u) ppc_trap(ctx, base, 0);
57336: 	// divwu r11,r29,r11
57337: 	ctx.r11.u64 = uint32_t(ctx.r11.u32 ? ctx.r29.u32 / ctx.r11.u32 : 0);
57338: 	// subf r11,r27,r11
57339: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r27.u64;
57340: 	// add r30,r11,r28
57341: 	ctx.r30.u64 = ctx.r11.u64 + ctx.r28.u64;
57342: loc_82452E94:
57343: 	// lwz r11,-9988(r23)
57344: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r23.u32 + -9988);
57345: 	// cmplwi cr6,r11,0
57346: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
57347: 	// beq cr6,0x82452eb0
57348: 	if (ctx.cr6.eq) goto loc_82452EB0;
57349: 	// li r6,2
57350: 	ctx.r6.s64 = 2;
57351: 	// li r5,1
57352: 	ctx.r5.s64 = 1;
57353: 	// mr r3,r30
57354: 	ctx.r3.u64 = ctx.r30.u64;
57355: 	// bl 0x82377e78
57356: 	ctx.lr = 0x82452EB0;
57357: 	sub_82377E78(ctx, base);
57358: loc_82452EB0:
57359: 	// lwz r11,2928(r31)
57360: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 2928);
57361: 	// addi r26,r26,1
57362: 	ctx.r26.s64 = ctx.r26.s64 + 1;
57363: 	// add r29,r25,r29
57364: 	ctx.r29.u64 = ctx.r25.u64 + ctx.r29.u64;
57365: 	// cmplw cr6,r26,r11
57366: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, ctx.r11.u32, ctx.xer);
57367: 	// blt cr6,0x82452e5c
57368: 	if (ctx.cr6.lt) goto loc_82452E5C;
57369: loc_82452EC4:
57370: 	// addi r1,r1,176
57371: 	ctx.r1.s64 = ctx.r1.s64 + 176;
57372: 	// b 0x827566f4
57373: 	__restgprlr_23(ctx, base);
57374: 	return;
57375: }

=== SOURCE default/harmonyrecomp_recomp.21.cpp SHA-256 8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD ===
--- DEFINITION sub_8246D8E8 lines 53025-53154 ---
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

=== SOURCE default/harmonyrecomp_recomp.22.cpp SHA-256 BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47 ===

=== SOURCE default/harmonyrecomp_recomp.23.cpp SHA-256 10336D17D151424734569634069E2394C39C29A32082C4F431D05F5188395A01 ===

=== SOURCE default/harmonyrecomp_recomp.24.cpp SHA-256 77D5729CDEBDDCF9014B588F00D8AC3AE2872177493810705BC6D20EF83E92A8 ===

=== SOURCE default/harmonyrecomp_recomp.25.cpp SHA-256 6BE654A41D2AF5276A4102B0DDA38A84C8052F772AC3E55A402D4A06BB9B910B ===

=== SOURCE default/harmonyrecomp_recomp.26.cpp SHA-256 57896275D0397B4FC9EFC493A3616FDE91BFD5D8078950620A88121BFB1A1FE9 ===

=== SOURCE default/harmonyrecomp_recomp.27.cpp SHA-256 4B3C94D063EEBB48C1DDC3D275192169E3BBEBA42FEBDF8F39D2438AF4119826 ===

=== SOURCE default/harmonyrecomp_recomp.28.cpp SHA-256 9F5D516E08F3628C3B21F34AC56AC2293B76DA19723FAF4D2048A7252CD49578 ===

=== SOURCE default/harmonyrecomp_recomp.29.cpp SHA-256 7846C0A84FE5A2DB245042414CA2E2F54D325B9D8F2E63EEEDD087DD68828688 ===

=== SOURCE default/harmonyrecomp_recomp.3.cpp SHA-256 00B0612E10D529C3F51A2A4CCE8465EF0F9C91E91B218D60BD9AF1ECD670CBA9 ===

=== SOURCE default/harmonyrecomp_recomp.30.cpp SHA-256 82964FD104FA848E73C7A488A3B51757A66DFA34F5682E27978EDD3E17BB9E17 ===

=== SOURCE default/harmonyrecomp_recomp.31.cpp SHA-256 01363A460E46348AF4719A0CE0C8783EDFA40DD37FB88C9E80A909B47EB0B48A ===

=== SOURCE default/harmonyrecomp_recomp.32.cpp SHA-256 8D323CC30231A20B3948B348147E3EE0266B8B533C8EE6F5FF8D9918D814E48E ===

=== SOURCE default/harmonyrecomp_recomp.33.cpp SHA-256 02630488898607FF7902774EF40FBDCBDB5FEF2ED2B002EF06D07252190901DD ===

=== SOURCE default/harmonyrecomp_recomp.34.cpp SHA-256 DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F ===

=== SOURCE default/harmonyrecomp_recomp.35.cpp SHA-256 264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64 ===

=== SOURCE default/harmonyrecomp_recomp.36.cpp SHA-256 02BA875925D569A52F9C1009D8613A2C7E7FB38B84DEEDBB51F5907E86DB9BC0 ===

=== SOURCE default/harmonyrecomp_recomp.37.cpp SHA-256 5945D373E3A48F3BB03FF04DE9A38070BBABE357BE7504006595CE36EA843941 ===

=== SOURCE default/harmonyrecomp_recomp.38.cpp SHA-256 9A1CBFA00838D62777AF8EA329A42403B9C5FE509E976732B2F287350D1FD270 ===

=== SOURCE default/harmonyrecomp_recomp.39.cpp SHA-256 FB5B4A5C5FC551B6BB24C3ABFACFCF3C3E339763E2804043B4CF5EA02EC56B18 ===

=== SOURCE default/harmonyrecomp_recomp.4.cpp SHA-256 CF372DA23DA98D82BAA2D697BFFC8A02D308F984B6B0B6128694BD6CC5D476D2 ===

=== SOURCE default/harmonyrecomp_recomp.40.cpp SHA-256 95AE23059BC3441070D7329FB0E577F513865AC87B3ED03C00A778F6337BD943 ===

=== SOURCE default/harmonyrecomp_recomp.41.cpp SHA-256 A9130CEAE4DF387C090C2FC35D92717F5B9E203384D58C388AB2814D22AE3121 ===

=== SOURCE default/harmonyrecomp_recomp.42.cpp SHA-256 36E2E1DDCF2D330FCBFC611E5BEF076876A3B9180AD1F2648D687CFE77DAE288 ===

=== SOURCE default/harmonyrecomp_recomp.43.cpp SHA-256 E63DF6B8C94E6E5EDA5EAFA03407240FDC9B775BE5A0A903D724F270C890C77C ===

=== SOURCE default/harmonyrecomp_recomp.44.cpp SHA-256 E28D5BB326D8E847859AD5C82CF792253CFC876847B343FB98628058A74F412A ===

=== SOURCE default/harmonyrecomp_recomp.45.cpp SHA-256 7745F7A0730D930C9BDFE1F9CA816AE5F8390043C22347D5C3D8C8A4C1A45396 ===

=== SOURCE default/harmonyrecomp_recomp.46.cpp SHA-256 FB02F92CD101B7DD4B95DEEFF6C91AF6FD5D5A97ADC8ED4F80BE38E83634C4C9 ===

=== SOURCE default/harmonyrecomp_recomp.47.cpp SHA-256 7BF9059F9869464DCF1BF7CE2773DE856FD352C1EDFB774F4861F6A869ED047D ===

=== SOURCE default/harmonyrecomp_recomp.48.cpp SHA-256 C3FC318CB45C12FAFD220DAB550794762A837ED7ADE02E56EC1A9742D93C4758 ===

=== SOURCE default/harmonyrecomp_recomp.49.cpp SHA-256 43DD25C201C02BB0A21BE2167F55CC7C47BC1489067F8BDA51DEF0E76592678C ===

=== SOURCE default/harmonyrecomp_recomp.5.cpp SHA-256 4B05DE70285BC93DE6938289260C13ACF37B812B22DE4A2A5E457DCD70069258 ===

=== SOURCE default/harmonyrecomp_recomp.50.cpp SHA-256 7AF8FDF4208E99B58D5F81CFDDC7AD5271F4BBD2D1B07C1B92672261459B11B3 ===

=== SOURCE default/harmonyrecomp_recomp.51.cpp SHA-256 84E7CFE075785412D92726E05321C3FA691FF9DE34F056CD7A33751F1ED6CD13 ===

=== SOURCE default/harmonyrecomp_recomp.52.cpp SHA-256 81E81DFA876ADFF2F2C43C58D0966A43D2B1B3AA596A373AD473562426605DCD ===

=== SOURCE default/harmonyrecomp_recomp.53.cpp SHA-256 1068A65828E871A4261420910ED29E27552928CF92C206B7894B0BAA374D9F0C ===

=== SOURCE default/harmonyrecomp_recomp.54.cpp SHA-256 548E40722183CAD3D8F8A0BB3ED1A19E39D6F5B041E1A83784507B33AA2DAFF8 ===

=== SOURCE default/harmonyrecomp_recomp.55.cpp SHA-256 7C5CEC90D3B5201819C55E2A472B7B9C684BEE5B1F9344F652F2F65F5148D17B ===

=== SOURCE default/harmonyrecomp_recomp.56.cpp SHA-256 92E1432DFC643D63EB24063741E4022D726FC4E15BBB3F78E0B399CC935826B7 ===

=== SOURCE default/harmonyrecomp_recomp.57.cpp SHA-256 3C31E9F43E931AFA0D4BCA9D50C3F0C3B58BD9E41553074511C846FB6C6A7DC8 ===

=== SOURCE default/harmonyrecomp_recomp.58.cpp SHA-256 12F12C3B6C5C095D48018ACBBCFC9261B94C86E0515673CA4E92998DBE38028C ===

=== SOURCE default/harmonyrecomp_recomp.59.cpp SHA-256 6803E94086EFFA9FE635A52589AA17980DF9A4338AC2B3B14D4BC376E1CD6C50 ===

=== SOURCE default/harmonyrecomp_recomp.6.cpp SHA-256 8650C6DA97E4DAAF39A62BB539F006CFEC6D1546F272A276FCAE49E8FC1F7569 ===

=== SOURCE default/harmonyrecomp_recomp.60.cpp SHA-256 11A36A2AB4F4EBDBE02690FD99872244F1C4BB8CC7C87E6B4A653CD0DC1185EA ===

=== SOURCE default/harmonyrecomp_recomp.61.cpp SHA-256 4DE10BF35E8FEE2EDE5464D15AA5613D02487C55DFB867286116C6D924415F27 ===

=== SOURCE default/harmonyrecomp_recomp.62.cpp SHA-256 AC678D839F378306749A07CA66E7ECF269B69234F75E57E1688C3FA7685A0BF0 ===

=== SOURCE default/harmonyrecomp_recomp.63.cpp SHA-256 AFE3AAC9A8D6D3152EAB41E0157971883AAEF0AEDB722CFBBCBCE03EB2F65603 ===

=== SOURCE default/harmonyrecomp_recomp.64.cpp SHA-256 8966181EF1197D9544AB293F782208105CCF8C7C41CCB86FCCB5DE0093B611ED ===

=== SOURCE default/harmonyrecomp_recomp.65.cpp SHA-256 FEBB18FE91838D682D7A1377965183863EDEB9AEE2BF7DB913304228994F79F9 ===

=== SOURCE default/harmonyrecomp_recomp.7.cpp SHA-256 74196838C75C43F71EBD74065555F8CE6B119502E15EFE21A4A8C0066BB6801F ===

=== SOURCE default/harmonyrecomp_recomp.8.cpp SHA-256 3EE19708BE912746E059DA3FEE58321D5279C012284232EFA5FC41AE7CC34A86 ===

=== SOURCE default/harmonyrecomp_recomp.9.cpp SHA-256 2742AB8CC71B27DDA65788C38873946D6B2B7191789AEE623EDC9B4BDF4731ED ===

=== SUMMARY ===
sub_82240CB0 definitions: 1
sub_82377E78 definitions: 1
sub_82223348 definitions: 1
sub_8246D8E8 definitions: 1
Direct caller hits: 9; contexts printed: 9
Warnings: 0
```
<!-- REPORT-HANDLER-END -->

## Threshold report

Original project filename: `drop-threshold-context-265141d6f93541cc92570bada04eb80a.txt`  
Project-export SHA-256: `7BE302503B5D6E2B9E6038AA3D0255B3BE02F1C5BC94E5696E910B4A61234062`  
Original length: 44874 bytes; UTF-8 without BOM; 1103 CRLF and 67 LF line endings.

<!-- REPORT-THRESHOLD-BEGIN -->
```text
READ-ONLY TRACE: INDEX-10/14 THRESHOLD CONTEXT
Writes only this new report under Research. No game, save, source, package, SDK or settings files are modified.
Static generated source only: no runtime behavior, receiver type, formula, or source/binary equivalence is proven.
Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Local paths may reveal personal information.
Extracts four helper definitions and searches PPC comment bl/b instructions for calls to the two threshold consumers.
Indirect calls, alternate branches, unnumbered files and other modules are missed. Contexts can cross branches or function boundaries.
Root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated; files: 66; definition cap: 6000; caller context cap: 60

=== SOURCE default/harmonyrecomp_recomp.0.cpp SHA-256 910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5 ===
--- DEFINITION sub_822300F0 lines 39774-39832 ---
39774: DEFINE_REX_FUNC(sub_822300F0) {
39775: 	REX_FUNC_PROLOGUE();
39776: 	uint32_t ea{};
39777: 	// mflr r12
39778: 	ctx.r12.u64 = ctx.lr;
39779: 	// stw r12,-8(r1)
39780: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
39781: 	// std r31,-16(r1)
39782: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
39783: 	// stfd f31,-24(r1)
39784: 	ctx.fpscr.disableFlushMode();
39785: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.f31.u64);
39786: 	// stwu r1,-112(r1)
39787: 	ea = -112 + ctx.r1.u32;
39788: 	REX_STORE_U32(ea, ctx.r1.u32);
39789: 	ctx.r1.u32 = ea;
39790: 	// mr r31,r3
39791: 	ctx.r31.u64 = ctx.r3.u64;
39792: 	// lwz r3,2340(r3)
39793: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 2340);
39794: 	// lwz r11,0(r3)
39795: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
39796: 	// lwz r11,796(r11)
39797: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 796);
39798: 	// mtctr r11
39799: 	ctx.ctr.u64 = ctx.r11.u64;
39800: 	// bctrl 
39801: 	ctx.lr = 0x8223011C;
39802: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
39803: 	// lwz r3,2340(r31)
39804: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 2340);
39805: 	// fmr f31,f1
39806: 	ctx.fpscr.disableFlushMode();
39807: 	ctx.f31.f64 = ctx.f1.f64;
39808: 	// lwz r11,0(r3)
39809: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
39810: 	// lwz r11,724(r11)
39811: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 724);
39812: 	// mtctr r11
39813: 	ctx.ctr.u64 = ctx.r11.u64;
39814: 	// bctrl 
39815: 	ctx.lr = 0x82230134;
39816: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
39817: 	// fadds f1,f1,f31
39818: 	ctx.fpscr.disableFlushMode();
39819: 	ctx.f1.f64 = double(float(ctx.f1.f64 + ctx.f31.f64));
39820: 	// addi r1,r1,112
39821: 	ctx.r1.s64 = ctx.r1.s64 + 112;
39822: 	// lwz r12,-8(r1)
39823: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
39824: 	// mtlr r12
39825: 	ctx.lr = ctx.r12.u64;
39826: 	// lfd f31,-24(r1)
39827: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
39828: 	// ld r31,-16(r1)
39829: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
39830: 	// blr 
39831: 	return;
39832: }
--- DEFINITION sub_82239560 lines 63118-63350 ---
63118: DEFINE_REX_FUNC(sub_82239560) {
63119: 	REX_FUNC_PROLOGUE();
63120: 	PPCRegister temp{};
63121: 	uint32_t ea{};
63122: 	// mflr r12
63123: 	ctx.r12.u64 = ctx.lr;
63124: 	// bl 0x827566ac
63125: 	ctx.lr = 0x82239568;
63126: 	__savegprlr_25(ctx, base);
63127: 	// stfd f31,-72(r1)
63128: 	ctx.fpscr.disableFlushMode();
63129: 	REX_STORE_U64(ctx.r1.u32 + -72, ctx.f31.u64);
63130: 	// stwu r1,-160(r1)
63131: 	ea = -160 + ctx.r1.u32;
63132: 	REX_STORE_U32(ea, ctx.r1.u32);
63133: 	ctx.r1.u32 = ea;
63134: 	// lis r11,-32226
63135: 	ctx.r11.s64 = -2111963136;
63136: 	// fmr f31,f1
63137: 	ctx.f31.f64 = ctx.f1.f64;
63138: 	// lis r10,-32226
63139: 	ctx.r10.s64 = -2111963136;
63140: 	// addi r11,r11,-2512
63141: 	ctx.r11.s64 = ctx.r11.s64 + -2512;
63142: 	// mr r28,r4
63143: 	ctx.r28.u64 = ctx.r4.u64;
63144: 	// addi r4,r10,2940
63145: 	ctx.r4.s64 = ctx.r10.s64 + 2940;
63146: 	// mr r31,r3
63147: 	ctx.r31.u64 = ctx.r3.u64;
63148: 	// mr r27,r5
63149: 	ctx.r27.u64 = ctx.r5.u64;
63150: 	// lfs f1,244(r11)
63151: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 244);
63152: 	ctx.f1.f64 = double(temp.f32);
63153: 	// mr r26,r6
63154: 	ctx.r26.u64 = ctx.r6.u64;
63155: 	// mr r25,r7
63156: 	ctx.r25.u64 = ctx.r7.u64;
63157: 	// bl 0x822334a8
63158: 	ctx.lr = 0x822395A0;
63159: 	sub_822334A8(ctx, base);
63160: 	// lis r10,-32226
63161: 	ctx.r10.s64 = -2111963136;
63162: 	// fctidz f0,f31
63163: 	ctx.fpscr.disableFlushMode();
63164: 	ctx.f0.s64 = std::isnan(ctx.f31.f64) ? int64_t(0x8000000000000000ULL) : (ctx.f31.f64 > double(LLONG_MAX)) ? LLONG_MAX : simde_mm_cvttsd_si64(simde_mm_load_sd(&ctx.f31.f64));
63165: 	// lis r11,-32226
63166: 	ctx.r11.s64 = -2111963136;
63167: 	// stfd f0,80(r1)
63168: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.f0.u64);
63169: 	// addi r10,r10,2396
63170: 	ctx.r10.s64 = ctx.r10.s64 + 2396;
63171: 	// lhz r9,86(r1)
63172: 	ctx.r9.u64 = REX_LOAD_U16(ctx.r1.u32 + 86);
63173: 	// addi r11,r11,2728
63174: 	ctx.r11.s64 = ctx.r11.s64 + 2728;
63175: 	// stw r11,0(r31)
63176: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
63177: 	// li r30,0
63178: 	ctx.r30.s64 = 0;
63179: 	// sth r9,96(r31)
63180: 	REX_STORE_U16(ctx.r31.u32 + 96, ctx.r9.u16);
63181: 	// stw r10,100(r31)
63182: 	REX_STORE_U32(ctx.r31.u32 + 100, ctx.r10.u32);
63183: 	// lis r11,-32113
63184: 	ctx.r11.s64 = -2104557568;
63185: 	// stw r30,112(r31)
63186: 	REX_STORE_U32(ctx.r31.u32 + 112, ctx.r30.u32);
63187: 	// li r5,0
63188: 	ctx.r5.s64 = 0;
63189: 	// addi r11,r11,22392
63190: 	ctx.r11.s64 = ctx.r11.s64 + 22392;
63191: 	// li r4,12
63192: 	ctx.r4.s64 = 12;
63193: 	// addi r29,r31,100
63194: 	ctx.r29.s64 = ctx.r31.s64 + 100;
63195: 	// lwz r3,48(r11)
63196: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 48);
63197: 	// bl 0x825fc4b0
63198: 	ctx.lr = 0x822395EC;
63199: 	sub_825FC4B0(ctx, base);
63200: 	// cmplwi r3,0
63201: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
63202: 	// beq 0x822395f8
63203: 	if (ctx.cr0.eq) goto loc_822395F8;
63204: 	// stw r3,0(r3)
63205: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r3.u32);
63206: loc_822395F8:
63207: 	// addic. r11,r3,4
63208: 	ctx.xer.ca = ctx.r3.u32 > 4294967291;
63209: 	ctx.r11.s64 = ctx.r3.s64 + 4;
63210: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
63211: 	// beq 0x82239604
63212: 	if (ctx.cr0.eq) goto loc_82239604;
63213: 	// stw r3,0(r11)
63214: 	REX_STORE_U32(ctx.r11.u32 + 0, ctx.r3.u32);
63215: loc_82239604:
63216: 	// lis r11,-32240
63217: 	ctx.r11.s64 = -2112880640;
63218: 	// stw r3,8(r29)
63219: 	REX_STORE_U32(ctx.r29.u32 + 8, ctx.r3.u32);
63220: 	// lis r9,-32226
63221: 	ctx.r9.s64 = -2111963136;
63222: 	// stw r26,148(r31)
63223: 	REX_STORE_U32(ctx.r31.u32 + 148, ctx.r26.u32);
63224: 	// lis r10,-32226
63225: 	ctx.r10.s64 = -2111963136;
63226: 	// stw r30,144(r31)
63227: 	REX_STORE_U32(ctx.r31.u32 + 144, ctx.r30.u32);
63228: 	// addi r7,r11,12484
63229: 	ctx.r7.s64 = ctx.r11.s64 + 12484;
63230: 	// stb r30,152(r31)
63231: 	REX_STORE_U8(ctx.r31.u32 + 152, ctx.r30.u8);
63232: 	// lis r8,-32109
63233: 	ctx.r8.s64 = -2104295424;
63234: 	// stw r27,128(r31)
63235: 	REX_STORE_U32(ctx.r31.u32 + 128, ctx.r27.u32);
63236: 	// lfs f0,12484(r11)
63237: 	ctx.fpscr.disableFlushMode();
63238: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12484);
63239: 	ctx.f0.f64 = double(temp.f32);
63240: 	// addi r11,r9,4532
63241: 	ctx.r11.s64 = ctx.r9.s64 + 4532;
63242: 	// addi r10,r10,4464
63243: 	ctx.r10.s64 = ctx.r10.s64 + 4464;
63244: 	// stfs f0,132(r31)
63245: 	temp.f32 = float(ctx.f0.f64);
63246: 	REX_STORE_U32(ctx.r31.u32 + 132, temp.u32);
63247: 	// stfs f0,136(r31)
63248: 	temp.f32 = float(ctx.f0.f64);
63249: 	REX_STORE_U32(ctx.r31.u32 + 136, temp.u32);
63250: 	// stw r11,0(r29)
63251: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r11.u32);
63252: 	// stw r10,0(r31)
63253: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r10.u32);
63254: 	// lfs f13,1908(r7)
63255: 	temp.u32 = REX_LOAD_U32(ctx.r7.u32 + 1908);
63256: 	ctx.f13.f64 = double(temp.f32);
63257: 	// stw r30,116(r31)
63258: 	REX_STORE_U32(ctx.r31.u32 + 116, ctx.r30.u32);
63259: 	// lis r9,-32109
63260: 	ctx.r9.s64 = -2104295424;
63261: 	// stw r30,120(r31)
63262: 	REX_STORE_U32(ctx.r31.u32 + 120, ctx.r30.u32);
63263: 	// lis r10,-32226
63264: 	ctx.r10.s64 = -2111963136;
63265: 	// stb r30,124(r31)
63266: 	REX_STORE_U8(ctx.r31.u32 + 124, ctx.r30.u8);
63267: 	// stb r30,140(r31)
63268: 	REX_STORE_U8(ctx.r31.u32 + 140, ctx.r30.u8);
63269: 	// ld r11,6272(r8)
63270: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r8.u32 + 6272);
63271: 	// stfs f13,168(r31)
63272: 	temp.f32 = float(ctx.f13.f64);
63273: 	REX_STORE_U32(ctx.r31.u32 + 168, temp.u32);
63274: 	// stfs f0,164(r31)
63275: 	temp.f32 = float(ctx.f0.f64);
63276: 	REX_STORE_U32(ctx.r31.u32 + 164, temp.u32);
63277: 	// std r11,156(r31)
63278: 	REX_STORE_U64(ctx.r31.u32 + 156, ctx.r11.u64);
63279: 	// ld r11,6848(r9)
63280: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r9.u32 + 6848);
63281: 	// lfs f0,-7164(r10)
63282: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + -7164);
63283: 	ctx.f0.f64 = double(temp.f32);
63284: 	// std r11,172(r31)
63285: 	REX_STORE_U64(ctx.r31.u32 + 172, ctx.r11.u64);
63286: 	// stw r25,180(r31)
63287: 	REX_STORE_U32(ctx.r31.u32 + 180, ctx.r25.u32);
63288: 	// stw r30,188(r31)
63289: 	REX_STORE_U32(ctx.r31.u32 + 188, ctx.r30.u32);
63290: 	// stw r30,192(r31)
63291: 	REX_STORE_U32(ctx.r31.u32 + 192, ctx.r30.u32);
63292: 	// stw r30,196(r31)
63293: 	REX_STORE_U32(ctx.r31.u32 + 196, ctx.r30.u32);
63294: 	// stw r30,204(r31)
63295: 	REX_STORE_U32(ctx.r31.u32 + 204, ctx.r30.u32);
63296: 	// stw r30,208(r31)
63297: 	REX_STORE_U32(ctx.r31.u32 + 208, ctx.r30.u32);
63298: 	// stw r30,212(r31)
63299: 	REX_STORE_U32(ctx.r31.u32 + 212, ctx.r30.u32);
63300: 	// lfs f13,4(r31)
63301: 	temp.u32 = REX_LOAD_U32(ctx.r31.u32 + 4);
63302: 	ctx.f13.f64 = double(temp.f32);
63303: 	// lhz r10,58(r31)
63304: 	ctx.r10.u64 = REX_LOAD_U16(ctx.r31.u32 + 58);
63305: 	// lwz r11,60(r31)
63306: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 60);
63307: 	// lwz r9,0(r28)
63308: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
63309: 	// stw r9,16(r31)
63310: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r9.u32);
63311: 	// extsw r10,r10
63312: 	ctx.r10.s64 = ctx.r10.s32;
63313: 	// lwz r9,4(r28)
63314: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r28.u32 + 4);
63315: 	// stw r9,20(r31)
63316: 	REX_STORE_U32(ctx.r31.u32 + 20, ctx.r9.u32);
63317: 	// cmplwi cr6,r11,0
63318: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63319: 	// std r10,80(r1)
63320: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r10.u64);
63321: 	// lfd f12,80(r1)
63322: 	ctx.f12.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
63323: 	// fcfid f12,f12
63324: 	ctx.f12.f64 = double(ctx.f12.s64);
63325: 	// frsp f12,f12
63326: 	ctx.f12.f64 = double(float(ctx.f12.f64));
63327: 	// fmadds f0,f12,f0,f13
63328: 	ctx.f0.f64 = double(float(std::fma(ctx.f12.f64, ctx.f0.f64, ctx.f13.f64)));
63329: 	// stfs f0,4(r31)
63330: 	temp.f32 = float(ctx.f0.f64);
63331: 	REX_STORE_U32(ctx.r31.u32 + 4, temp.u32);
63332: 	// beq cr6,0x822396e0
63333: 	if (ctx.cr6.eq) goto loc_822396E0;
63334: 	// stfs f0,96(r11)
63335: 	temp.f32 = float(ctx.f0.f64);
63336: 	REX_STORE_U32(ctx.r11.u32 + 96, temp.u32);
63337: loc_822396E0:
63338: 	// mr r3,r31
63339: 	ctx.r3.u64 = ctx.r31.u64;
63340: 	// stb r30,87(r31)
63341: 	REX_STORE_U8(ctx.r31.u32 + 87, ctx.r30.u8);
63342: 	// addi r1,r1,160
63343: 	ctx.r1.s64 = ctx.r1.s64 + 160;
63344: 	// lfd f31,-72(r1)
63345: 	ctx.fpscr.disableFlushMode();
63346: 	ctx.f31.u64 = REX_LOAD_U64(ctx.r1.u32 + -72);
63347: 	// b 0x827566fc
63348: 	__restgprlr_25(ctx, base);
63349: 	return;
63350: }

=== SOURCE default/harmonyrecomp_recomp.1.cpp SHA-256 C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128 ===
CANDIDATE default/harmonyrecomp_recomp.1.cpp:27831 function=sub_82247990 opcode=bl target=0x82242F18
--- CONTEXT 27781-27881 ---
27781: 	// lwz r11,248(r31)
27782: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 248);
27783: 	// li r4,0
27784: 	ctx.r4.s64 = 0;
27785: 	// lwzx r3,r29,r11
27786: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + ctx.r11.u32);
27787: 	// lwz r11,0(r3)
27788: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27789: 	// lwz r11,148(r11)
27790: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 148);
27791: 	// mtctr r11
27792: 	ctx.ctr.u64 = ctx.r11.u64;
27793: 	// bctrl 
27794: 	ctx.lr = 0x82247B40;
27795: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27796: loc_82247B40:
27797: 	// lwz r11,8(r30)
27798: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
27799: 	// addi r28,r28,1
27800: 	ctx.r28.s64 = ctx.r28.s64 + 1;
27801: 	// lwz r10,4(r30)
27802: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
27803: 	// addi r29,r29,4
27804: 	ctx.r29.s64 = ctx.r29.s64 + 4;
27805: 	// subf r11,r10,r11
27806: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
27807: 	// srawi r11,r11,2
27808: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
27809: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
27810: 	// cmplw cr6,r28,r11
27811: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r11.u32, ctx.xer);
27812: 	// blt cr6,0x82247b04
27813: 	if (ctx.cr6.lt) goto loc_82247B04;
27814: loc_82247B60:
27815: 	// stfs f31,528(r31)
27816: 	ctx.fpscr.disableFlushMode();
27817: 	temp.f32 = float(ctx.f31.f64);
27818: 	REX_STORE_U32(ctx.r31.u32 + 528, temp.u32);
27819: 	// stb r26,524(r31)
27820: 	REX_STORE_U8(ctx.r31.u32 + 524, ctx.r26.u8);
27821: 	// stfs f31,532(r31)
27822: 	temp.f32 = float(ctx.f31.f64);
27823: 	REX_STORE_U32(ctx.r31.u32 + 532, temp.u32);
27824: 	// stb r26,536(r31)
27825: 	REX_STORE_U8(ctx.r31.u32 + 536, ctx.r26.u8);
27826: 	// stfs f31,540(r31)
27827: 	temp.f32 = float(ctx.f31.f64);
27828: 	REX_STORE_U32(ctx.r31.u32 + 540, temp.u32);
27829: 	// mr r3,r31
27830: 	ctx.r3.u64 = ctx.r31.u64;
27831: 	// bl 0x82242f18
27832: 	ctx.lr = 0x82247B7C;
27833: 	sub_82242F18(ctx, base);
27834: 	// mr r3,r31
27835: 	ctx.r3.u64 = ctx.r31.u64;
27836: 	// bl 0x82243248
27837: 	ctx.lr = 0x82247B84;
27838: 	sub_82243248(ctx, base);
27839: 	// lwz r11,192(r31)
27840: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 192);
27841: 	// cmplwi cr6,r11,0
27842: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27843: 	// beq cr6,0x82247bec
27844: 	if (ctx.cr6.eq) goto loc_82247BEC;
27845: 	// addis r11,r31,1
27846: 	ctx.r11.s64 = ctx.r31.s64 + 65536;
27847: 	// addi r11,r11,-3167
27848: 	ctx.r11.s64 = ctx.r11.s64 + -3167;
27849: 	// lbz r10,0(r11)
27850: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
27851: 	// cmplwi r10,0
27852: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
27853: 	// bne 0x82247bec
27854: 	if (!ctx.cr0.eq) goto loc_82247BEC;
27855: 	// stb r27,0(r11)
27856: 	REX_STORE_U8(ctx.r11.u32 + 0, ctx.r27.u8);
27857: 	// bl 0x82223348
27858: 	ctx.lr = 0x82247BAC;
27859: 	sub_82223348(ctx, base);
27860: 	// lwz r11,192(r31)
27861: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 192);
27862: 	// addi r30,r3,4120
27863: 	ctx.r30.s64 = ctx.r3.s64 + 4120;
27864: 	// addi r3,r11,80
27865: 	ctx.r3.s64 = ctx.r11.s64 + 80;
27866: 	// bl 0x8224b910
27867: 	ctx.lr = 0x82247BBC;
27868: 	sub_8224B910(ctx, base);
27869: 	// cmplwi cr6,r3,256
27870: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 256, ctx.xer);
27871: 	// bge cr6,0x82247bec
27872: 	if (!ctx.cr6.lt) goto loc_82247BEC;
27873: 	// addi r11,r3,3520
27874: 	ctx.r11.s64 = ctx.r3.s64 + 3520;
27875: 	// lis r10,15
27876: 	ctx.r10.s64 = 983040;
27877: 	// rlwinm r11,r11,2,0,29
27878: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
27879: 	// ori r9,r10,16959
27880: 	ctx.r9.u64 = ctx.r10.u64 | 16959;
27881: 	// lwzx r10,r11,r30
CANDIDATE default/harmonyrecomp_recomp.1.cpp:27836 function=sub_82247990 opcode=bl target=0x82243248
--- CONTEXT 27786-27886 ---
27786: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r29.u32 + ctx.r11.u32);
27787: 	// lwz r11,0(r3)
27788: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
27789: 	// lwz r11,148(r11)
27790: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 148);
27791: 	// mtctr r11
27792: 	ctx.ctr.u64 = ctx.r11.u64;
27793: 	// bctrl 
27794: 	ctx.lr = 0x82247B40;
27795: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
27796: loc_82247B40:
27797: 	// lwz r11,8(r30)
27798: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 8);
27799: 	// addi r28,r28,1
27800: 	ctx.r28.s64 = ctx.r28.s64 + 1;
27801: 	// lwz r10,4(r30)
27802: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 4);
27803: 	// addi r29,r29,4
27804: 	ctx.r29.s64 = ctx.r29.s64 + 4;
27805: 	// subf r11,r10,r11
27806: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
27807: 	// srawi r11,r11,2
27808: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
27809: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
27810: 	// cmplw cr6,r28,r11
27811: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r11.u32, ctx.xer);
27812: 	// blt cr6,0x82247b04
27813: 	if (ctx.cr6.lt) goto loc_82247B04;
27814: loc_82247B60:
27815: 	// stfs f31,528(r31)
27816: 	ctx.fpscr.disableFlushMode();
27817: 	temp.f32 = float(ctx.f31.f64);
27818: 	REX_STORE_U32(ctx.r31.u32 + 528, temp.u32);
27819: 	// stb r26,524(r31)
27820: 	REX_STORE_U8(ctx.r31.u32 + 524, ctx.r26.u8);
27821: 	// stfs f31,532(r31)
27822: 	temp.f32 = float(ctx.f31.f64);
27823: 	REX_STORE_U32(ctx.r31.u32 + 532, temp.u32);
27824: 	// stb r26,536(r31)
27825: 	REX_STORE_U8(ctx.r31.u32 + 536, ctx.r26.u8);
27826: 	// stfs f31,540(r31)
27827: 	temp.f32 = float(ctx.f31.f64);
27828: 	REX_STORE_U32(ctx.r31.u32 + 540, temp.u32);
27829: 	// mr r3,r31
27830: 	ctx.r3.u64 = ctx.r31.u64;
27831: 	// bl 0x82242f18
27832: 	ctx.lr = 0x82247B7C;
27833: 	sub_82242F18(ctx, base);
27834: 	// mr r3,r31
27835: 	ctx.r3.u64 = ctx.r31.u64;
27836: 	// bl 0x82243248
27837: 	ctx.lr = 0x82247B84;
27838: 	sub_82243248(ctx, base);
27839: 	// lwz r11,192(r31)
27840: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 192);
27841: 	// cmplwi cr6,r11,0
27842: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
27843: 	// beq cr6,0x82247bec
27844: 	if (ctx.cr6.eq) goto loc_82247BEC;
27845: 	// addis r11,r31,1
27846: 	ctx.r11.s64 = ctx.r31.s64 + 65536;
27847: 	// addi r11,r11,-3167
27848: 	ctx.r11.s64 = ctx.r11.s64 + -3167;
27849: 	// lbz r10,0(r11)
27850: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
27851: 	// cmplwi r10,0
27852: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
27853: 	// bne 0x82247bec
27854: 	if (!ctx.cr0.eq) goto loc_82247BEC;
27855: 	// stb r27,0(r11)
27856: 	REX_STORE_U8(ctx.r11.u32 + 0, ctx.r27.u8);
27857: 	// bl 0x82223348
27858: 	ctx.lr = 0x82247BAC;
27859: 	sub_82223348(ctx, base);
27860: 	// lwz r11,192(r31)
27861: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 192);
27862: 	// addi r30,r3,4120
27863: 	ctx.r30.s64 = ctx.r3.s64 + 4120;
27864: 	// addi r3,r11,80
27865: 	ctx.r3.s64 = ctx.r11.s64 + 80;
27866: 	// bl 0x8224b910
27867: 	ctx.lr = 0x82247BBC;
27868: 	sub_8224B910(ctx, base);
27869: 	// cmplwi cr6,r3,256
27870: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 256, ctx.xer);
27871: 	// bge cr6,0x82247bec
27872: 	if (!ctx.cr6.lt) goto loc_82247BEC;
27873: 	// addi r11,r3,3520
27874: 	ctx.r11.s64 = ctx.r3.s64 + 3520;
27875: 	// lis r10,15
27876: 	ctx.r10.s64 = 983040;
27877: 	// rlwinm r11,r11,2,0,29
27878: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
27879: 	// ori r9,r10,16959
27880: 	ctx.r9.u64 = ctx.r10.u64 | 16959;
27881: 	// lwzx r10,r11,r30
27882: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r30.u32);
27883: 	// addi r10,r10,1
27884: 	ctx.r10.s64 = ctx.r10.s64 + 1;
27885: 	// stwx r10,r11,r30
27886: 	REX_STORE_U32(ctx.r11.u32 + ctx.r30.u32, ctx.r10.u32);

=== SOURCE default/harmonyrecomp_recomp.10.cpp SHA-256 A938845176EA7359A2169081FCFA24CB79BDAD8AF9B00B21A17B751269215B77 ===

=== SOURCE default/harmonyrecomp_recomp.11.cpp SHA-256 AE2C5723030802BB165B51C6E4072972EBB74165C3C06B5936B358368B8CF1CA ===

=== SOURCE default/harmonyrecomp_recomp.12.cpp SHA-256 E5A9D2E1BE837EF2F1AC13CA0C7AC44B8EF35C50D28A8C5A8EBADCD44D1E0989 ===

=== SOURCE default/harmonyrecomp_recomp.13.cpp SHA-256 E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC ===

=== SOURCE default/harmonyrecomp_recomp.14.cpp SHA-256 73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C ===

=== SOURCE default/harmonyrecomp_recomp.15.cpp SHA-256 1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD ===

=== SOURCE default/harmonyrecomp_recomp.16.cpp SHA-256 54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8 ===
--- DEFINITION sub_823C98B0 lines 18487-18919 ---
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

=== SOURCE default/harmonyrecomp_recomp.17.cpp SHA-256 8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD ===

=== SOURCE default/harmonyrecomp_recomp.18.cpp SHA-256 6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6 ===

=== SOURCE default/harmonyrecomp_recomp.19.cpp SHA-256 C66B944B4480BBA4D1D2CBB2EA735D70A4E05CC0BC498DC35F21B68A6219FFCA ===

=== SOURCE default/harmonyrecomp_recomp.2.cpp SHA-256 3776984A7A5CD926770BD1077F528767DCF6296E42509D3037FC72DB73432FA0 ===

=== SOURCE default/harmonyrecomp_recomp.20.cpp SHA-256 C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81 ===

=== SOURCE default/harmonyrecomp_recomp.21.cpp SHA-256 8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD ===
--- DEFINITION sub_8246EC70 lines 55988-56075 ---
55988: DEFINE_REX_FUNC(sub_8246EC70) {
55989: 	REX_FUNC_PROLOGUE();
55990: 	uint32_t ea{};
55991: 	// mflr r12
55992: 	ctx.r12.u64 = ctx.lr;
55993: 	// stw r12,-8(r1)
55994: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
55995: 	// stwu r1,-96(r1)
55996: 	ea = -96 + ctx.r1.u32;
55997: 	REX_STORE_U32(ea, ctx.r1.u32);
55998: 	ctx.r1.u32 = ea;
55999: 	// bl 0x8246ea48
56000: 	ctx.lr = 0x8246EC80;
56001: 	sub_8246EA48(ctx, base);
56002: 	// addi r11,r3,-3
56003: 	ctx.r11.s64 = ctx.r3.s64 + -3;
56004: 	// cmplwi cr6,r11,11
56005: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 11, ctx.xer);
56006: 	// bgt cr6,0x8246ecc4
56007: 	if (ctx.cr6.gt) goto loc_8246ECC4;
56008: 	// lis r12,-32226
56009: 	ctx.r12.s64 = -2111963136;
56010: 	// addi r12,r12,-4752
56011: 	ctx.r12.s64 = ctx.r12.s64 + -4752;
56012: 	// lbzx r0,r12,r11
56013: 	ctx.r0.u64 = REX_LOAD_U8(ctx.r12.u32 + ctx.r11.u32);
56014: 	// lis r12,-32185
56015: 	ctx.r12.s64 = -2109276160;
56016: 	// nop 
56017: 	// addi r12,r12,-4940
56018: 	ctx.r12.s64 = ctx.r12.s64 + -4940;
56019: 	// nop 
56020: 	// add r12,r12,r0
56021: 	ctx.r12.u64 = ctx.r12.u64 + ctx.r0.u64;
56022: 	// mtctr r12
56023: 	ctx.ctr.u64 = ctx.r12.u64;
56024: 	// bctr 
56025: 	switch (ctx.r11.u32) {
56026: 	case 0:
56027: 		goto loc_8246ECBC;
56028: 	case 1:
56029: 		goto loc_8246ECBC;
56030: 	case 2:
56031: 		goto loc_8246ECB4;
56032: 	case 3:
56033: 		goto loc_8246ECBC;
56034: 	case 4:
56035: 		goto loc_8246ECBC;
56036: 	case 5:
56037: 		goto loc_8246ECBC;
56038: 	case 6:
56039: 		goto loc_8246ECB4;
56040: 	case 7:
56041: 		goto loc_8246ECB4;
56042: 	case 8:
56043: 		goto loc_8246ECBC;
56044: 	case 9:
56045: 		goto loc_8246ECBC;
56046: 	case 10:
56047: 		goto loc_8246ECB4;
56048: 	case 11:
56049: 		goto loc_8246ECB4;
56050: 	default:
56051: 		__builtin_trap(); // Switch case out of range
56052: 	}
56053: loc_8246ECB4:
56054: 	// li r3,1
56055: 	ctx.r3.s64 = 1;
56056: 	// b 0x8246ecc8
56057: 	goto loc_8246ECC8;
56058: loc_8246ECBC:
56059: 	// li r3,2
56060: 	ctx.r3.s64 = 2;
56061: 	// b 0x8246ecc8
56062: 	goto loc_8246ECC8;
56063: loc_8246ECC4:
56064: 	// li r3,0
56065: 	ctx.r3.s64 = 0;
56066: loc_8246ECC8:
56067: 	// addi r1,r1,96
56068: 	ctx.r1.s64 = ctx.r1.s64 + 96;
56069: 	// lwz r12,-8(r1)
56070: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
56071: 	// mtlr r12
56072: 	ctx.lr = ctx.r12.u64;
56073: 	// blr 
56074: 	return;
56075: }

=== SOURCE default/harmonyrecomp_recomp.22.cpp SHA-256 BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47 ===

=== SOURCE default/harmonyrecomp_recomp.23.cpp SHA-256 10336D17D151424734569634069E2394C39C29A32082C4F431D05F5188395A01 ===

=== SOURCE default/harmonyrecomp_recomp.24.cpp SHA-256 77D5729CDEBDDCF9014B588F00D8AC3AE2872177493810705BC6D20EF83E92A8 ===

=== SOURCE default/harmonyrecomp_recomp.25.cpp SHA-256 6BE654A41D2AF5276A4102B0DDA38A84C8052F772AC3E55A402D4A06BB9B910B ===

=== SOURCE default/harmonyrecomp_recomp.26.cpp SHA-256 57896275D0397B4FC9EFC493A3616FDE91BFD5D8078950620A88121BFB1A1FE9 ===

=== SOURCE default/harmonyrecomp_recomp.27.cpp SHA-256 4B3C94D063EEBB48C1DDC3D275192169E3BBEBA42FEBDF8F39D2438AF4119826 ===

=== SOURCE default/harmonyrecomp_recomp.28.cpp SHA-256 9F5D516E08F3628C3B21F34AC56AC2293B76DA19723FAF4D2048A7252CD49578 ===

=== SOURCE default/harmonyrecomp_recomp.29.cpp SHA-256 7846C0A84FE5A2DB245042414CA2E2F54D325B9D8F2E63EEEDD087DD68828688 ===

=== SOURCE default/harmonyrecomp_recomp.3.cpp SHA-256 00B0612E10D529C3F51A2A4CCE8465EF0F9C91E91B218D60BD9AF1ECD670CBA9 ===

=== SOURCE default/harmonyrecomp_recomp.30.cpp SHA-256 82964FD104FA848E73C7A488A3B51757A66DFA34F5682E27978EDD3E17BB9E17 ===

=== SOURCE default/harmonyrecomp_recomp.31.cpp SHA-256 01363A460E46348AF4719A0CE0C8783EDFA40DD37FB88C9E80A909B47EB0B48A ===

=== SOURCE default/harmonyrecomp_recomp.32.cpp SHA-256 8D323CC30231A20B3948B348147E3EE0266B8B533C8EE6F5FF8D9918D814E48E ===

=== SOURCE default/harmonyrecomp_recomp.33.cpp SHA-256 02630488898607FF7902774EF40FBDCBDB5FEF2ED2B002EF06D07252190901DD ===

=== SOURCE default/harmonyrecomp_recomp.34.cpp SHA-256 DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F ===

=== SOURCE default/harmonyrecomp_recomp.35.cpp SHA-256 264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64 ===

=== SOURCE default/harmonyrecomp_recomp.36.cpp SHA-256 02BA875925D569A52F9C1009D8613A2C7E7FB38B84DEEDBB51F5907E86DB9BC0 ===

=== SOURCE default/harmonyrecomp_recomp.37.cpp SHA-256 5945D373E3A48F3BB03FF04DE9A38070BBABE357BE7504006595CE36EA843941 ===

=== SOURCE default/harmonyrecomp_recomp.38.cpp SHA-256 9A1CBFA00838D62777AF8EA329A42403B9C5FE509E976732B2F287350D1FD270 ===

=== SOURCE default/harmonyrecomp_recomp.39.cpp SHA-256 FB5B4A5C5FC551B6BB24C3ABFACFCF3C3E339763E2804043B4CF5EA02EC56B18 ===

=== SOURCE default/harmonyrecomp_recomp.4.cpp SHA-256 CF372DA23DA98D82BAA2D697BFFC8A02D308F984B6B0B6128694BD6CC5D476D2 ===

=== SOURCE default/harmonyrecomp_recomp.40.cpp SHA-256 95AE23059BC3441070D7329FB0E577F513865AC87B3ED03C00A778F6337BD943 ===

=== SOURCE default/harmonyrecomp_recomp.41.cpp SHA-256 A9130CEAE4DF387C090C2FC35D92717F5B9E203384D58C388AB2814D22AE3121 ===

=== SOURCE default/harmonyrecomp_recomp.42.cpp SHA-256 36E2E1DDCF2D330FCBFC611E5BEF076876A3B9180AD1F2648D687CFE77DAE288 ===

=== SOURCE default/harmonyrecomp_recomp.43.cpp SHA-256 E63DF6B8C94E6E5EDA5EAFA03407240FDC9B775BE5A0A903D724F270C890C77C ===

=== SOURCE default/harmonyrecomp_recomp.44.cpp SHA-256 E28D5BB326D8E847859AD5C82CF792253CFC876847B343FB98628058A74F412A ===

=== SOURCE default/harmonyrecomp_recomp.45.cpp SHA-256 7745F7A0730D930C9BDFE1F9CA816AE5F8390043C22347D5C3D8C8A4C1A45396 ===

=== SOURCE default/harmonyrecomp_recomp.46.cpp SHA-256 FB02F92CD101B7DD4B95DEEFF6C91AF6FD5D5A97ADC8ED4F80BE38E83634C4C9 ===

=== SOURCE default/harmonyrecomp_recomp.47.cpp SHA-256 7BF9059F9869464DCF1BF7CE2773DE856FD352C1EDFB774F4861F6A869ED047D ===

=== SOURCE default/harmonyrecomp_recomp.48.cpp SHA-256 C3FC318CB45C12FAFD220DAB550794762A837ED7ADE02E56EC1A9742D93C4758 ===

=== SOURCE default/harmonyrecomp_recomp.49.cpp SHA-256 43DD25C201C02BB0A21BE2167F55CC7C47BC1489067F8BDA51DEF0E76592678C ===

=== SOURCE default/harmonyrecomp_recomp.5.cpp SHA-256 4B05DE70285BC93DE6938289260C13ACF37B812B22DE4A2A5E457DCD70069258 ===

=== SOURCE default/harmonyrecomp_recomp.50.cpp SHA-256 7AF8FDF4208E99B58D5F81CFDDC7AD5271F4BBD2D1B07C1B92672261459B11B3 ===

=== SOURCE default/harmonyrecomp_recomp.51.cpp SHA-256 84E7CFE075785412D92726E05321C3FA691FF9DE34F056CD7A33751F1ED6CD13 ===

=== SOURCE default/harmonyrecomp_recomp.52.cpp SHA-256 81E81DFA876ADFF2F2C43C58D0966A43D2B1B3AA596A373AD473562426605DCD ===

=== SOURCE default/harmonyrecomp_recomp.53.cpp SHA-256 1068A65828E871A4261420910ED29E27552928CF92C206B7894B0BAA374D9F0C ===

=== SOURCE default/harmonyrecomp_recomp.54.cpp SHA-256 548E40722183CAD3D8F8A0BB3ED1A19E39D6F5B041E1A83784507B33AA2DAFF8 ===

=== SOURCE default/harmonyrecomp_recomp.55.cpp SHA-256 7C5CEC90D3B5201819C55E2A472B7B9C684BEE5B1F9344F652F2F65F5148D17B ===

=== SOURCE default/harmonyrecomp_recomp.56.cpp SHA-256 92E1432DFC643D63EB24063741E4022D726FC4E15BBB3F78E0B399CC935826B7 ===

=== SOURCE default/harmonyrecomp_recomp.57.cpp SHA-256 3C31E9F43E931AFA0D4BCA9D50C3F0C3B58BD9E41553074511C846FB6C6A7DC8 ===

=== SOURCE default/harmonyrecomp_recomp.58.cpp SHA-256 12F12C3B6C5C095D48018ACBBCFC9261B94C86E0515673CA4E92998DBE38028C ===

=== SOURCE default/harmonyrecomp_recomp.59.cpp SHA-256 6803E94086EFFA9FE635A52589AA17980DF9A4338AC2B3B14D4BC376E1CD6C50 ===

=== SOURCE default/harmonyrecomp_recomp.6.cpp SHA-256 8650C6DA97E4DAAF39A62BB539F006CFEC6D1546F272A276FCAE49E8FC1F7569 ===

=== SOURCE default/harmonyrecomp_recomp.60.cpp SHA-256 11A36A2AB4F4EBDBE02690FD99872244F1C4BB8CC7C87E6B4A653CD0DC1185EA ===

=== SOURCE default/harmonyrecomp_recomp.61.cpp SHA-256 4DE10BF35E8FEE2EDE5464D15AA5613D02487C55DFB867286116C6D924415F27 ===

=== SOURCE default/harmonyrecomp_recomp.62.cpp SHA-256 AC678D839F378306749A07CA66E7ECF269B69234F75E57E1688C3FA7685A0BF0 ===

=== SOURCE default/harmonyrecomp_recomp.63.cpp SHA-256 AFE3AAC9A8D6D3152EAB41E0157971883AAEF0AEDB722CFBBCBCE03EB2F65603 ===

=== SOURCE default/harmonyrecomp_recomp.64.cpp SHA-256 8966181EF1197D9544AB293F782208105CCF8C7C41CCB86FCCB5DE0093B611ED ===

=== SOURCE default/harmonyrecomp_recomp.65.cpp SHA-256 FEBB18FE91838D682D7A1377965183863EDEB9AEE2BF7DB913304228994F79F9 ===

=== SOURCE default/harmonyrecomp_recomp.7.cpp SHA-256 74196838C75C43F71EBD74065555F8CE6B119502E15EFE21A4A8C0066BB6801F ===

=== SOURCE default/harmonyrecomp_recomp.8.cpp SHA-256 3EE19708BE912746E059DA3FEE58321D5279C012284232EFA5FC41AE7CC34A86 ===

=== SOURCE default/harmonyrecomp_recomp.9.cpp SHA-256 2742AB8CC71B27DDA65788C38873946D6B2B7191789AEE623EDC9B4BDF4731ED ===

=== SUMMARY ===
sub_822300F0 definitions: 1
sub_82239560 definitions: 1
sub_823C98B0 definitions: 1
sub_8246EC70 definitions: 1
Direct-branch candidates: 2; contexts printed: 2
Warnings: 0
```
<!-- REPORT-THRESHOLD-END -->
