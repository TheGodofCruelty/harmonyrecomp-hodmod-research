# Index-10 descriptor and manager research — report archive

This archive preserves three complete user-supplied static traces: candidate descriptor-global initialization, candidate descriptor users and helpers, and manager loading. It supplements [the research journal](lucky-set/RESEARCH.md) and [the index](README.md). Heuristic instruction matches do not establish pointer provenance, resource identity, runtime behavior, native equivalence or safe patch locations. Each report retains its original source hashes, scope, caps and warnings.

Reports are displayed with LF line endings; project-export filenames, byte lengths, SHA-256 hashes and LF-only line positions are retained below; all remaining line endings were CRLF. These hashes identify project text exports, not independently verified native binaries. Historical journal links may point to removed standalone files; see the index mapping.

The following PowerShell procedure reads an unmodified local copy of this document from `./Research/`, reconstructs the reports and verifies their hashes before writing under `./Research/RecoveredReports/`; it refuses to overwrite files. Independent Python verification byte-compared the reconstruction with project exports. The PowerShell procedure itself has not been run in PowerShell. Keep and check an independent backup before removing original reports.

```powershell
$ErrorActionPreference = 'Stop'
$root = Join-Path (Get-Location).Path 'Research'
$document = Join-Path $root 'INDEX10_DESCRIPTOR_RESEARCH.md'
$outDir = Join-Path $root 'RecoveredReports'
$utf8 = [System.Text.UTF8Encoding]::new($false, $true)
$text = [IO.File]::ReadAllText($document, $utf8).Replace("`r`n", "`n")
$entries = @(
    @{ Id='GLOBAL'; Name='index10-descriptor-global-f986d09e1e12457884259823c6b21af4.txt'; Sha='C947C6F55D74F99AC09F2BD014FAD38DA8FAE31972E8B054314918E6FE374EC0'; LF=@(9,11,13,15,17,19,21,23,25,303,305,307,309,311,313,315,317,319,321,323,325,327,329,331,333,335,337,339,341,343,345,347,349,351,353,355,357,359,361,363,365,367,369,371,373,375,377,379,381,383,385,387,389,391,393,395,397,399,401,403,405,407,409,411,413,415,417) }
    @{ Id='USERS'; Name='index10-descriptor-users-e194e882f9544908bdf07c183d44161a.txt'; Sha='855BE488B62B4445CE1485213E1A2B8BD5BE9A025C56B45AEA08FA9C330B7655'; LF=@(9,11,13,15,17,19,21,23,430,1809,1973,2461,2706,2708,2710,3904,3906,3908,3910,3912,3914,3916,3918,4163,4165,4167,4169,4171,4173,4175,4177,4179,4181,4183,4185,4187,4189,4191,4193,4195,4197,4199,4201,4203,4205,4207,4209,4211,4213,4215,4217,4300,4302,4304,4306,4308,4310,4393,4395,4397,4399,4401,4403,4405,4407,4409,4411) }
    @{ Id='LOADING'; Name='index10-manager-loading-7685561fb8c84b92a32b4b0bc505f043.txt'; Sha='A78F8886A776F2E61125F8F3CDD2125F5FCBB8360F3CEC7E9D5401C75130DC28'; LF=@(8,10,12,14,16,18,20,22,24,591,593,595,597,599,601,1322,1324,1326,1328,1330,1332,1334,1336,1338,1340,1342,1344,1346,1479,1481,1483,1485,1487,1489,1491,1493,1495,1497,1499,1501,1503,1505,1507,1509,1511,1513,1515,1517,1519,1521,1523,1525,1527,1529,1531,1533,1535,1537,1539,1541,1543,1545,1547,1549,1551,1553,1555) }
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

## Global report

Original project filename: `index10-descriptor-global-f986d09e1e12457884259823c6b21af4.txt`  
Project-export SHA-256: `C947C6F55D74F99AC09F2BD014FAD38DA8FAE31972E8B054314918E6FE374EC0`  
Original length: 19015 bytes; UTF-8 without BOM; 352 CRLF and 67 LF line endings.

<!-- REPORT-GLOBAL-BEGIN -->
```text
READ-ONLY TRACE: CANDIDATE INDEX-10 DESCRIPTOR GLOBAL INITIALIZATION
Only a new report under Research is written. No game, source, SDK, save, mod or settings files are modified.
Scope: numbered default generated C++ files only. Paths may expose personal information.
Candidate global: guest 0x8291D994 (lis -32110 plus signed displacement -9836).
Finds PPC-comment stw/stwu at -9836, addi with -9836, ori with 55700/0xD994, and literal 0x8291D994.
All are heuristic: register provenance and actual global identity are unverified. Computed aliases, different encodings, other modules and unnumbered files can be missed.
Contexts can cross branches or function boundaries and may not identify an asset. No soul/item identity, runtime behavior or patch safety is proven.
Root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated; numbered default files: 66; context cap: 80

=== SOURCE default/harmonyrecomp_recomp.0.cpp SHA-256 910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5 ===

=== SOURCE default/harmonyrecomp_recomp.1.cpp SHA-256 C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128 ===

=== SOURCE default/harmonyrecomp_recomp.10.cpp SHA-256 A938845176EA7359A2169081FCFA24CB79BDAD8AF9B00B21A17B751269215B77 ===

=== SOURCE default/harmonyrecomp_recomp.11.cpp SHA-256 AE2C5723030802BB165B51C6E4072972EBB74165C3C06B5936B358368B8CF1CA ===

=== SOURCE default/harmonyrecomp_recomp.12.cpp SHA-256 E5A9D2E1BE837EF2F1AC13CA0C7AC44B8EF35C50D28A8C5A8EBADCD44D1E0989 ===

=== SOURCE default/harmonyrecomp_recomp.13.cpp SHA-256 E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC ===

=== SOURCE default/harmonyrecomp_recomp.14.cpp SHA-256 73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C ===

=== SOURCE default/harmonyrecomp_recomp.15.cpp SHA-256 1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD ===

=== SOURCE default/harmonyrecomp_recomp.16.cpp SHA-256 54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8 ===
CANDIDATE default/harmonyrecomp_recomp.16.cpp:13645 function=sub_823C76A0 : // stw r3,-9836(r29)
--- CONTEXT 13600-13735 ---
13600: 	// bl 0x8246cdb8
13601: 	ctx.lr = 0x823C78BC;
13602: 	sub_8246CDB8(ctx, base);
13603: loc_823C78BC:
13604: 	// lis r29,-32110
13605: 	ctx.r29.s64 = -2104360960;
13606: 	// lwz r11,-9836(r29)
13607: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13608: 	// cmplwi cr6,r11,0
13609: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13610: 	// bne cr6,0x823c7958
13611: 	if (!ctx.cr6.eq) goto loc_823C7958;
13612: 	// li r5,0
13613: 	ctx.r5.s64 = 0;
13614: 	// lwz r3,44(r28)
13615: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
13616: 	// li r4,92
13617: 	ctx.r4.s64 = 92;
13618: 	// bl 0x825fc4b0
13619: 	ctx.lr = 0x823C78DC;
13620: 	sub_825FC4B0(ctx, base);
13621: 	// mr. r30,r3
13622: 	ctx.r30.u64 = ctx.r3.u64;
13623: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
13624: 	// beq 0x823c7900
13625: 	if (ctx.cr0.eq) goto loc_823C7900;
13626: 	// mr r3,r30
13627: 	ctx.r3.u64 = ctx.r30.u64;
13628: 	// bl 0x8246bb68
13629: 	ctx.lr = 0x823C78EC;
13630: 	sub_8246BB68(ctx, base);
13631: 	// lis r11,-32225
13632: 	ctx.r11.s64 = -2111897600;
13633: 	// mr r3,r30
13634: 	ctx.r3.u64 = ctx.r30.u64;
13635: 	// addi r11,r11,-26208
13636: 	ctx.r11.s64 = ctx.r11.s64 + -26208;
13637: 	// stw r11,0(r30)
13638: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r11.u32);
13639: 	// b 0x823c7904
13640: 	goto loc_823C7904;
13641: loc_823C7900:
13642: 	// mr r3,r31
13643: 	ctx.r3.u64 = ctx.r31.u64;
13644: loc_823C7904:
13645: 	// stw r3,-9836(r29)
13646: 	REX_STORE_U32(ctx.r29.u32 + -9836, ctx.r3.u32);
13647: 	// lwz r11,0(r3)
13648: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13649: 	// lwz r11,0(r11)
13650: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
13651: 	// mtctr r11
13652: 	ctx.ctr.u64 = ctx.r11.u64;
13653: 	// bctrl 
13654: 	ctx.lr = 0x823C7918;
13655: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13656: 	// lwz r11,-9836(r29)
13657: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13658: 	// cmplwi cr6,r11,0
13659: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13660: 	// beq cr6,0x823c7968
13661: 	if (ctx.cr6.eq) goto loc_823C7968;
13662: 	// addi r3,r11,12
13663: 	ctx.r3.s64 = ctx.r11.s64 + 12;
13664: 	// bl 0x8246cf38
13665: 	ctx.lr = 0x823C792C;
13666: 	sub_8246CF38(ctx, base);
13667: 	// lwz r11,-9836(r29)
13668: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13669: 	// cmplwi cr6,r11,0
13670: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13671: 	// stw r31,28(r11)
13672: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r31.u32);
13673: 	// stw r31,60(r11)
13674: 	REX_STORE_U32(ctx.r11.u32 + 60, ctx.r31.u32);
13675: 	// stw r31,64(r11)
13676: 	REX_STORE_U32(ctx.r11.u32 + 64, ctx.r31.u32);
13677: 	// stw r31,68(r11)
13678: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r31.u32);
13679: 	// stw r31,72(r11)
13680: 	REX_STORE_U32(ctx.r11.u32 + 72, ctx.r31.u32);
13681: 	// stw r31,76(r11)
13682: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r31.u32);
13683: 	// stw r31,80(r11)
13684: 	REX_STORE_U32(ctx.r11.u32 + 80, ctx.r31.u32);
13685: 	// stb r31,84(r11)
13686: 	REX_STORE_U8(ctx.r11.u32 + 84, ctx.r31.u8);
13687: 	// beq cr6,0x823c7968
13688: 	if (ctx.cr6.eq) goto loc_823C7968;
13689: loc_823C7958:
13690: 	// lis r10,-32225
13691: 	ctx.r10.s64 = -2111897600;
13692: 	// addi r3,r11,4
13693: 	ctx.r3.s64 = ctx.r11.s64 + 4;
13694: 	// addi r4,r10,-26240
13695: 	ctx.r4.s64 = ctx.r10.s64 + -26240;
13696: 	// bl 0x8246cdb8
13697: 	ctx.lr = 0x823C7968;
13698: 	sub_8246CDB8(ctx, base);
13699: loc_823C7968:
13700: 	// lis r29,-32110
13701: 	ctx.r29.s64 = -2104360960;
13702: 	// lwz r11,-9860(r29)
13703: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9860);
13704: 	// cmplwi cr6,r11,0
13705: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13706: 	// bne cr6,0x823c79d0
13707: 	if (!ctx.cr6.eq) goto loc_823C79D0;
13708: 	// li r5,0
13709: 	ctx.r5.s64 = 0;
13710: 	// lwz r3,44(r28)
13711: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
13712: 	// li r4,92
13713: 	ctx.r4.s64 = 92;
13714: 	// bl 0x825fc4b0
13715: 	ctx.lr = 0x823C7988;
13716: 	sub_825FC4B0(ctx, base);
13717: 	// mr. r30,r3
13718: 	ctx.r30.u64 = ctx.r3.u64;
13719: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
13720: 	// beq 0x823c79ac
13721: 	if (ctx.cr0.eq) goto loc_823C79AC;
13722: 	// mr r3,r30
13723: 	ctx.r3.u64 = ctx.r30.u64;
13724: 	// bl 0x8246bb68
13725: 	ctx.lr = 0x823C7998;
13726: 	sub_8246BB68(ctx, base);
13727: 	// lis r11,-32225
13728: 	ctx.r11.s64 = -2111897600;
13729: 	// mr r3,r30
13730: 	ctx.r3.u64 = ctx.r30.u64;
13731: 	// addi r11,r11,-26532
13732: 	ctx.r11.s64 = ctx.r11.s64 + -26532;
13733: 	// stw r11,0(r30)
13734: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r11.u32);
13735: 	// b 0x823c79b0
CANDIDATE default/harmonyrecomp_recomp.16.cpp:14866 function=sub_823C7FC8 : // stw r11,-9836(r30)
--- CONTEXT 14821-14956 ---
14821: 	// bl 0x8246ce48
14822: 	ctx.lr = 0x823C8120;
14823: 	sub_8246CE48(ctx, base);
14824: loc_823C8120:
14825: 	// bl 0x8246ecd8
14826: 	ctx.lr = 0x823C8124;
14827: 	sub_8246ECD8(ctx, base);
14828: 	// lwz r3,-9836(r30)
14829: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14830: 	// lwz r11,0(r3)
14831: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14832: 	// lwz r11,4(r11)
14833: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14834: 	// mtctr r11
14835: 	ctx.ctr.u64 = ctx.r11.u64;
14836: 	// bctrl 
14837: 	ctx.lr = 0x823C8138;
14838: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14839: 	// lwz r31,-9836(r30)
14840: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14841: 	// cmplwi cr6,r31,0
14842: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
14843: 	// beq cr6,0x823c8160
14844: 	if (ctx.cr6.eq) goto loc_823C8160;
14845: 	// lis r11,-32225
14846: 	ctx.r11.s64 = -2111897600;
14847: 	// mr r3,r31
14848: 	ctx.r3.u64 = ctx.r31.u64;
14849: 	// addi r11,r11,-26208
14850: 	ctx.r11.s64 = ctx.r11.s64 + -26208;
14851: 	// stw r11,0(r31)
14852: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
14853: 	// bl 0x8246bbc0
14854: 	ctx.lr = 0x823C8158;
14855: 	sub_8246BBC0(ctx, base);
14856: 	// mr r3,r31
14857: 	ctx.r3.u64 = ctx.r31.u64;
14858: 	// bl 0x825fc588
14859: 	ctx.lr = 0x823C8160;
14860: 	sub_825FC588(ctx, base);
14861: loc_823C8160:
14862: 	// lis r31,-32110
14863: 	ctx.r31.s64 = -2104360960;
14864: 	// li r11,0
14865: 	ctx.r11.s64 = 0;
14866: 	// stw r11,-9836(r30)
14867: 	REX_STORE_U32(ctx.r30.u32 + -9836, ctx.r11.u32);
14868: 	// lwz r3,-9860(r31)
14869: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + -9860);
14870: 	// cmplwi cr6,r3,0
14871: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14872: 	// beq cr6,0x823c8184
14873: 	if (ctx.cr6.eq) goto loc_823C8184;
14874: 	// addi r3,r3,4
14875: 	ctx.r3.s64 = ctx.r3.s64 + 4;
14876: 	// bl 0x8246ce48
14877: 	ctx.lr = 0x823C8180;
14878: 	sub_8246CE48(ctx, base);
14879: 	// lwz r3,-9860(r31)
14880: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + -9860);
14881: loc_823C8184:
14882: 	// lwz r11,0(r3)
14883: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14884: 	// lwz r11,4(r11)
14885: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14886: 	// mtctr r11
14887: 	ctx.ctr.u64 = ctx.r11.u64;
14888: 	// bctrl 
14889: 	ctx.lr = 0x823C8194;
14890: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14891: 	// lwz r30,-9860(r31)
14892: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + -9860);
14893: 	// cmplwi cr6,r30,0
14894: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
14895: 	// beq cr6,0x823c81bc
14896: 	if (ctx.cr6.eq) goto loc_823C81BC;
14897: 	// lis r11,-32225
14898: 	ctx.r11.s64 = -2111897600;
14899: 	// mr r3,r30
14900: 	ctx.r3.u64 = ctx.r30.u64;
14901: 	// addi r11,r11,-26532
14902: 	ctx.r11.s64 = ctx.r11.s64 + -26532;
14903: 	// stw r11,0(r30)
14904: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r11.u32);
14905: 	// bl 0x8246bbc0
14906: 	ctx.lr = 0x823C81B4;
14907: 	sub_8246BBC0(ctx, base);
14908: 	// mr r3,r30
14909: 	ctx.r3.u64 = ctx.r30.u64;
14910: 	// bl 0x825fc588
14911: 	ctx.lr = 0x823C81BC;
14912: 	sub_825FC588(ctx, base);
14913: loc_823C81BC:
14914: 	// lis r30,-32110
14915: 	ctx.r30.s64 = -2104360960;
14916: 	// li r11,0
14917: 	ctx.r11.s64 = 0;
14918: 	// stw r11,-9860(r31)
14919: 	REX_STORE_U32(ctx.r31.u32 + -9860, ctx.r11.u32);
14920: 	// lwz r11,-9848(r30)
14921: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9848);
14922: 	// cmplwi cr6,r11,0
14923: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14924: 	// beq cr6,0x823c81dc
14925: 	if (ctx.cr6.eq) goto loc_823C81DC;
14926: 	// addi r3,r11,4
14927: 	ctx.r3.s64 = ctx.r11.s64 + 4;
14928: 	// bl 0x8246ce48
14929: 	ctx.lr = 0x823C81DC;
14930: 	sub_8246CE48(ctx, base);
14931: loc_823C81DC:
14932: 	// bl 0x8246e810
14933: 	ctx.lr = 0x823C81E0;
14934: 	sub_8246E810(ctx, base);
14935: 	// lwz r3,-9848(r30)
14936: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + -9848);
14937: 	// lwz r11,0(r3)
14938: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14939: 	// lwz r11,4(r11)
14940: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14941: 	// mtctr r11
14942: 	ctx.ctr.u64 = ctx.r11.u64;
14943: 	// bctrl 
14944: 	ctx.lr = 0x823C81F4;
14945: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14946: 	// lwz r31,-9848(r30)
14947: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + -9848);
14948: 	// cmplwi cr6,r31,0
14949: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
14950: 	// beq cr6,0x823c821c
14951: 	if (ctx.cr6.eq) goto loc_823C821C;
14952: 	// lis r11,-32225
14953: 	ctx.r11.s64 = -2111897600;
14954: 	// mr r3,r31
14955: 	ctx.r3.u64 = ctx.r31.u64;
14956: 	// addi r11,r11,-26368

=== SOURCE default/harmonyrecomp_recomp.17.cpp SHA-256 8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD ===

=== SOURCE default/harmonyrecomp_recomp.18.cpp SHA-256 6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6 ===

=== SOURCE default/harmonyrecomp_recomp.19.cpp SHA-256 C66B944B4480BBA4D1D2CBB2EA735D70A4E05CC0BC498DC35F21B68A6219FFCA ===

=== SOURCE default/harmonyrecomp_recomp.2.cpp SHA-256 3776984A7A5CD926770BD1077F528767DCF6296E42509D3037FC72DB73432FA0 ===

=== SOURCE default/harmonyrecomp_recomp.20.cpp SHA-256 C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81 ===

=== SOURCE default/harmonyrecomp_recomp.21.cpp SHA-256 8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD ===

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
Candidate instructions: 2; contexts printed: 2; warnings: 0
```
<!-- REPORT-GLOBAL-END -->

## Users report

Original project filename: `index10-descriptor-users-e194e882f9544908bdf07c183d44161a.txt`  
Project-export SHA-256: `855BE488B62B4445CE1485213E1A2B8BD5BE9A025C56B45AEA08FA9C330B7655`  
Original length: 157108 bytes; UTF-8 without BOM; 4350 CRLF and 67 LF line endings.

<!-- REPORT-USERS-BEGIN -->
```text
READ-ONLY TRACE: CANDIDATE INDEX-10 DESCRIPTOR USERS AND HELPERS
Only this new report is written under Research. Game, saves, mods, SDK, and source files are not modified.
Scope: numbered default generated C++ only. Paths may expose personal information.
Full definitions, subject to line cap: sub_8246BB68, sub_8246CF38, sub_8246CDB8, sub_8246ECD8
Heuristic contexts: PPC-comment lwz/lwzu -9836(base), and addi -26208 or ori 39328/0x99A0 (candidate vtable-address formation).
Displacement matches do NOT prove the base register or pointer identity. Computed aliases, other encodings, indirect calls and other modules can be missed.
Contexts can cross branches or function boundaries. No asset identity, runtime dispatch, gameplay effect or safe patch is proven.
Root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated; files: 66; context cap: 120; definition cap: 8000

=== SOURCE default/harmonyrecomp_recomp.0.cpp SHA-256 910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5 ===

=== SOURCE default/harmonyrecomp_recomp.1.cpp SHA-256 C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128 ===

=== SOURCE default/harmonyrecomp_recomp.10.cpp SHA-256 A938845176EA7359A2169081FCFA24CB79BDAD8AF9B00B21A17B751269215B77 ===

=== SOURCE default/harmonyrecomp_recomp.11.cpp SHA-256 AE2C5723030802BB165B51C6E4072972EBB74165C3C06B5936B358368B8CF1CA ===

=== SOURCE default/harmonyrecomp_recomp.12.cpp SHA-256 E5A9D2E1BE837EF2F1AC13CA0C7AC44B8EF35C50D28A8C5A8EBADCD44D1E0989 ===

=== SOURCE default/harmonyrecomp_recomp.13.cpp SHA-256 E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC ===

=== SOURCE default/harmonyrecomp_recomp.14.cpp SHA-256 73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C ===

=== SOURCE default/harmonyrecomp_recomp.15.cpp SHA-256 1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD ===
CANDIDATE default/harmonyrecomp_recomp.15.cpp:2669 function=sub_823A9CD0 : // lwz r11,-9836(r25)
--- CONTEXT 2641-2719 ---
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
CANDIDATE default/harmonyrecomp_recomp.15.cpp:2701 function=sub_823A9CD0 : // lwz r11,-9836(r25)
--- CONTEXT 2673-2751 ---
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
CANDIDATE default/harmonyrecomp_recomp.15.cpp:2715 function=sub_823A9CD0 : // lwz r11,-9836(r25)
--- CONTEXT 2687-2765 ---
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
CANDIDATE default/harmonyrecomp_recomp.15.cpp:2752 function=sub_823A9CD0 : // lwz r11,-9836(r25)
--- CONTEXT 2724-2802 ---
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
CANDIDATE default/harmonyrecomp_recomp.15.cpp:2766 function=sub_823A9CD0 : // lwz r11,-9836(r25)
--- CONTEXT 2738-2816 ---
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

=== SOURCE default/harmonyrecomp_recomp.16.cpp SHA-256 54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8 ===
CANDIDATE default/harmonyrecomp_recomp.16.cpp:13606 function=sub_823C76A0 : // lwz r11,-9836(r29)
--- CONTEXT 13578-13656 ---
13578: 	REX_STORE_U32(ctx.r11.u32 + 60, ctx.r31.u32);
13579: 	// stw r31,64(r11)
13580: 	REX_STORE_U32(ctx.r11.u32 + 64, ctx.r31.u32);
13581: 	// stw r31,68(r11)
13582: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r31.u32);
13583: 	// stw r31,72(r11)
13584: 	REX_STORE_U32(ctx.r11.u32 + 72, ctx.r31.u32);
13585: 	// stw r31,76(r11)
13586: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r31.u32);
13587: 	// stw r31,80(r11)
13588: 	REX_STORE_U32(ctx.r11.u32 + 80, ctx.r31.u32);
13589: 	// stb r31,84(r11)
13590: 	REX_STORE_U8(ctx.r11.u32 + 84, ctx.r31.u8);
13591: 	// beq cr6,0x823c78bc
13592: 	if (ctx.cr6.eq) goto loc_823C78BC;
13593: loc_823C78AC:
13594: 	// lis r10,-32225
13595: 	ctx.r10.s64 = -2111897600;
13596: 	// addi r3,r11,4
13597: 	ctx.r3.s64 = ctx.r11.s64 + 4;
13598: 	// addi r4,r10,-27144
13599: 	ctx.r4.s64 = ctx.r10.s64 + -27144;
13600: 	// bl 0x8246cdb8
13601: 	ctx.lr = 0x823C78BC;
13602: 	sub_8246CDB8(ctx, base);
13603: loc_823C78BC:
13604: 	// lis r29,-32110
13605: 	ctx.r29.s64 = -2104360960;
13606: 	// lwz r11,-9836(r29)
13607: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13608: 	// cmplwi cr6,r11,0
13609: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13610: 	// bne cr6,0x823c7958
13611: 	if (!ctx.cr6.eq) goto loc_823C7958;
13612: 	// li r5,0
13613: 	ctx.r5.s64 = 0;
13614: 	// lwz r3,44(r28)
13615: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
13616: 	// li r4,92
13617: 	ctx.r4.s64 = 92;
13618: 	// bl 0x825fc4b0
13619: 	ctx.lr = 0x823C78DC;
13620: 	sub_825FC4B0(ctx, base);
13621: 	// mr. r30,r3
13622: 	ctx.r30.u64 = ctx.r3.u64;
13623: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
13624: 	// beq 0x823c7900
13625: 	if (ctx.cr0.eq) goto loc_823C7900;
13626: 	// mr r3,r30
13627: 	ctx.r3.u64 = ctx.r30.u64;
13628: 	// bl 0x8246bb68
13629: 	ctx.lr = 0x823C78EC;
13630: 	sub_8246BB68(ctx, base);
13631: 	// lis r11,-32225
13632: 	ctx.r11.s64 = -2111897600;
13633: 	// mr r3,r30
13634: 	ctx.r3.u64 = ctx.r30.u64;
13635: 	// addi r11,r11,-26208
13636: 	ctx.r11.s64 = ctx.r11.s64 + -26208;
13637: 	// stw r11,0(r30)
13638: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r11.u32);
13639: 	// b 0x823c7904
13640: 	goto loc_823C7904;
13641: loc_823C7900:
13642: 	// mr r3,r31
13643: 	ctx.r3.u64 = ctx.r31.u64;
13644: loc_823C7904:
13645: 	// stw r3,-9836(r29)
13646: 	REX_STORE_U32(ctx.r29.u32 + -9836, ctx.r3.u32);
13647: 	// lwz r11,0(r3)
13648: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13649: 	// lwz r11,0(r11)
13650: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
13651: 	// mtctr r11
13652: 	ctx.ctr.u64 = ctx.r11.u64;
13653: 	// bctrl 
13654: 	ctx.lr = 0x823C7918;
13655: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13656: 	// lwz r11,-9836(r29)
CANDIDATE default/harmonyrecomp_recomp.16.cpp:13635 function=sub_823C76A0 : // addi r11,r11,-26208
--- CONTEXT 13607-13685 ---
13607: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13608: 	// cmplwi cr6,r11,0
13609: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13610: 	// bne cr6,0x823c7958
13611: 	if (!ctx.cr6.eq) goto loc_823C7958;
13612: 	// li r5,0
13613: 	ctx.r5.s64 = 0;
13614: 	// lwz r3,44(r28)
13615: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
13616: 	// li r4,92
13617: 	ctx.r4.s64 = 92;
13618: 	// bl 0x825fc4b0
13619: 	ctx.lr = 0x823C78DC;
13620: 	sub_825FC4B0(ctx, base);
13621: 	// mr. r30,r3
13622: 	ctx.r30.u64 = ctx.r3.u64;
13623: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
13624: 	// beq 0x823c7900
13625: 	if (ctx.cr0.eq) goto loc_823C7900;
13626: 	// mr r3,r30
13627: 	ctx.r3.u64 = ctx.r30.u64;
13628: 	// bl 0x8246bb68
13629: 	ctx.lr = 0x823C78EC;
13630: 	sub_8246BB68(ctx, base);
13631: 	// lis r11,-32225
13632: 	ctx.r11.s64 = -2111897600;
13633: 	// mr r3,r30
13634: 	ctx.r3.u64 = ctx.r30.u64;
13635: 	// addi r11,r11,-26208
13636: 	ctx.r11.s64 = ctx.r11.s64 + -26208;
13637: 	// stw r11,0(r30)
13638: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r11.u32);
13639: 	// b 0x823c7904
13640: 	goto loc_823C7904;
13641: loc_823C7900:
13642: 	// mr r3,r31
13643: 	ctx.r3.u64 = ctx.r31.u64;
13644: loc_823C7904:
13645: 	// stw r3,-9836(r29)
13646: 	REX_STORE_U32(ctx.r29.u32 + -9836, ctx.r3.u32);
13647: 	// lwz r11,0(r3)
13648: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13649: 	// lwz r11,0(r11)
13650: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
13651: 	// mtctr r11
13652: 	ctx.ctr.u64 = ctx.r11.u64;
13653: 	// bctrl 
13654: 	ctx.lr = 0x823C7918;
13655: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13656: 	// lwz r11,-9836(r29)
13657: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13658: 	// cmplwi cr6,r11,0
13659: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13660: 	// beq cr6,0x823c7968
13661: 	if (ctx.cr6.eq) goto loc_823C7968;
13662: 	// addi r3,r11,12
13663: 	ctx.r3.s64 = ctx.r11.s64 + 12;
13664: 	// bl 0x8246cf38
13665: 	ctx.lr = 0x823C792C;
13666: 	sub_8246CF38(ctx, base);
13667: 	// lwz r11,-9836(r29)
13668: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13669: 	// cmplwi cr6,r11,0
13670: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13671: 	// stw r31,28(r11)
13672: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r31.u32);
13673: 	// stw r31,60(r11)
13674: 	REX_STORE_U32(ctx.r11.u32 + 60, ctx.r31.u32);
13675: 	// stw r31,64(r11)
13676: 	REX_STORE_U32(ctx.r11.u32 + 64, ctx.r31.u32);
13677: 	// stw r31,68(r11)
13678: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r31.u32);
13679: 	// stw r31,72(r11)
13680: 	REX_STORE_U32(ctx.r11.u32 + 72, ctx.r31.u32);
13681: 	// stw r31,76(r11)
13682: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r31.u32);
13683: 	// stw r31,80(r11)
13684: 	REX_STORE_U32(ctx.r11.u32 + 80, ctx.r31.u32);
13685: 	// stb r31,84(r11)
CANDIDATE default/harmonyrecomp_recomp.16.cpp:13656 function=sub_823C76A0 : // lwz r11,-9836(r29)
--- CONTEXT 13628-13706 ---
13628: 	// bl 0x8246bb68
13629: 	ctx.lr = 0x823C78EC;
13630: 	sub_8246BB68(ctx, base);
13631: 	// lis r11,-32225
13632: 	ctx.r11.s64 = -2111897600;
13633: 	// mr r3,r30
13634: 	ctx.r3.u64 = ctx.r30.u64;
13635: 	// addi r11,r11,-26208
13636: 	ctx.r11.s64 = ctx.r11.s64 + -26208;
13637: 	// stw r11,0(r30)
13638: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r11.u32);
13639: 	// b 0x823c7904
13640: 	goto loc_823C7904;
13641: loc_823C7900:
13642: 	// mr r3,r31
13643: 	ctx.r3.u64 = ctx.r31.u64;
13644: loc_823C7904:
13645: 	// stw r3,-9836(r29)
13646: 	REX_STORE_U32(ctx.r29.u32 + -9836, ctx.r3.u32);
13647: 	// lwz r11,0(r3)
13648: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13649: 	// lwz r11,0(r11)
13650: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
13651: 	// mtctr r11
13652: 	ctx.ctr.u64 = ctx.r11.u64;
13653: 	// bctrl 
13654: 	ctx.lr = 0x823C7918;
13655: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13656: 	// lwz r11,-9836(r29)
13657: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13658: 	// cmplwi cr6,r11,0
13659: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13660: 	// beq cr6,0x823c7968
13661: 	if (ctx.cr6.eq) goto loc_823C7968;
13662: 	// addi r3,r11,12
13663: 	ctx.r3.s64 = ctx.r11.s64 + 12;
13664: 	// bl 0x8246cf38
13665: 	ctx.lr = 0x823C792C;
13666: 	sub_8246CF38(ctx, base);
13667: 	// lwz r11,-9836(r29)
13668: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13669: 	// cmplwi cr6,r11,0
13670: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13671: 	// stw r31,28(r11)
13672: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r31.u32);
13673: 	// stw r31,60(r11)
13674: 	REX_STORE_U32(ctx.r11.u32 + 60, ctx.r31.u32);
13675: 	// stw r31,64(r11)
13676: 	REX_STORE_U32(ctx.r11.u32 + 64, ctx.r31.u32);
13677: 	// stw r31,68(r11)
13678: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r31.u32);
13679: 	// stw r31,72(r11)
13680: 	REX_STORE_U32(ctx.r11.u32 + 72, ctx.r31.u32);
13681: 	// stw r31,76(r11)
13682: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r31.u32);
13683: 	// stw r31,80(r11)
13684: 	REX_STORE_U32(ctx.r11.u32 + 80, ctx.r31.u32);
13685: 	// stb r31,84(r11)
13686: 	REX_STORE_U8(ctx.r11.u32 + 84, ctx.r31.u8);
13687: 	// beq cr6,0x823c7968
13688: 	if (ctx.cr6.eq) goto loc_823C7968;
13689: loc_823C7958:
13690: 	// lis r10,-32225
13691: 	ctx.r10.s64 = -2111897600;
13692: 	// addi r3,r11,4
13693: 	ctx.r3.s64 = ctx.r11.s64 + 4;
13694: 	// addi r4,r10,-26240
13695: 	ctx.r4.s64 = ctx.r10.s64 + -26240;
13696: 	// bl 0x8246cdb8
13697: 	ctx.lr = 0x823C7968;
13698: 	sub_8246CDB8(ctx, base);
13699: loc_823C7968:
13700: 	// lis r29,-32110
13701: 	ctx.r29.s64 = -2104360960;
13702: 	// lwz r11,-9860(r29)
13703: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9860);
13704: 	// cmplwi cr6,r11,0
13705: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13706: 	// bne cr6,0x823c79d0
CANDIDATE default/harmonyrecomp_recomp.16.cpp:13667 function=sub_823C76A0 : // lwz r11,-9836(r29)
--- CONTEXT 13639-13717 ---
13639: 	// b 0x823c7904
13640: 	goto loc_823C7904;
13641: loc_823C7900:
13642: 	// mr r3,r31
13643: 	ctx.r3.u64 = ctx.r31.u64;
13644: loc_823C7904:
13645: 	// stw r3,-9836(r29)
13646: 	REX_STORE_U32(ctx.r29.u32 + -9836, ctx.r3.u32);
13647: 	// lwz r11,0(r3)
13648: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13649: 	// lwz r11,0(r11)
13650: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
13651: 	// mtctr r11
13652: 	ctx.ctr.u64 = ctx.r11.u64;
13653: 	// bctrl 
13654: 	ctx.lr = 0x823C7918;
13655: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13656: 	// lwz r11,-9836(r29)
13657: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13658: 	// cmplwi cr6,r11,0
13659: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13660: 	// beq cr6,0x823c7968
13661: 	if (ctx.cr6.eq) goto loc_823C7968;
13662: 	// addi r3,r11,12
13663: 	ctx.r3.s64 = ctx.r11.s64 + 12;
13664: 	// bl 0x8246cf38
13665: 	ctx.lr = 0x823C792C;
13666: 	sub_8246CF38(ctx, base);
13667: 	// lwz r11,-9836(r29)
13668: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9836);
13669: 	// cmplwi cr6,r11,0
13670: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13671: 	// stw r31,28(r11)
13672: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r31.u32);
13673: 	// stw r31,60(r11)
13674: 	REX_STORE_U32(ctx.r11.u32 + 60, ctx.r31.u32);
13675: 	// stw r31,64(r11)
13676: 	REX_STORE_U32(ctx.r11.u32 + 64, ctx.r31.u32);
13677: 	// stw r31,68(r11)
13678: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r31.u32);
13679: 	// stw r31,72(r11)
13680: 	REX_STORE_U32(ctx.r11.u32 + 72, ctx.r31.u32);
13681: 	// stw r31,76(r11)
13682: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r31.u32);
13683: 	// stw r31,80(r11)
13684: 	REX_STORE_U32(ctx.r11.u32 + 80, ctx.r31.u32);
13685: 	// stb r31,84(r11)
13686: 	REX_STORE_U8(ctx.r11.u32 + 84, ctx.r31.u8);
13687: 	// beq cr6,0x823c7968
13688: 	if (ctx.cr6.eq) goto loc_823C7968;
13689: loc_823C7958:
13690: 	// lis r10,-32225
13691: 	ctx.r10.s64 = -2111897600;
13692: 	// addi r3,r11,4
13693: 	ctx.r3.s64 = ctx.r11.s64 + 4;
13694: 	// addi r4,r10,-26240
13695: 	ctx.r4.s64 = ctx.r10.s64 + -26240;
13696: 	// bl 0x8246cdb8
13697: 	ctx.lr = 0x823C7968;
13698: 	sub_8246CDB8(ctx, base);
13699: loc_823C7968:
13700: 	// lis r29,-32110
13701: 	ctx.r29.s64 = -2104360960;
13702: 	// lwz r11,-9860(r29)
13703: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9860);
13704: 	// cmplwi cr6,r11,0
13705: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13706: 	// bne cr6,0x823c79d0
13707: 	if (!ctx.cr6.eq) goto loc_823C79D0;
13708: 	// li r5,0
13709: 	ctx.r5.s64 = 0;
13710: 	// lwz r3,44(r28)
13711: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
13712: 	// li r4,92
13713: 	ctx.r4.s64 = 92;
13714: 	// bl 0x825fc4b0
13715: 	ctx.lr = 0x823C7988;
13716: 	sub_825FC4B0(ctx, base);
13717: 	// mr. r30,r3
CANDIDATE default/harmonyrecomp_recomp.16.cpp:14813 function=sub_823C7FC8 : // lwz r11,-9836(r30)
--- CONTEXT 14785-14863 ---
14785: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + -9876);
14786: 	// cmplwi cr6,r30,0
14787: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
14788: 	// beq cr6,0x823c8100
14789: 	if (ctx.cr6.eq) goto loc_823C8100;
14790: 	// lis r11,-32225
14791: 	ctx.r11.s64 = -2111897600;
14792: 	// mr r3,r30
14793: 	ctx.r3.u64 = ctx.r30.u64;
14794: 	// addi r11,r11,-27096
14795: 	ctx.r11.s64 = ctx.r11.s64 + -27096;
14796: 	// stw r11,0(r30)
14797: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r11.u32);
14798: 	// bl 0x8246bbc0
14799: 	ctx.lr = 0x823C80F8;
14800: 	sub_8246BBC0(ctx, base);
14801: 	// mr r3,r30
14802: 	ctx.r3.u64 = ctx.r30.u64;
14803: 	// bl 0x825fc588
14804: 	ctx.lr = 0x823C8100;
14805: 	sub_825FC588(ctx, base);
14806: loc_823C8100:
14807: 	// lis r30,-32110
14808: 	ctx.r30.s64 = -2104360960;
14809: 	// li r11,0
14810: 	ctx.r11.s64 = 0;
14811: 	// stw r11,-9876(r31)
14812: 	REX_STORE_U32(ctx.r31.u32 + -9876, ctx.r11.u32);
14813: 	// lwz r11,-9836(r30)
14814: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14815: 	// cmplwi cr6,r11,0
14816: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14817: 	// beq cr6,0x823c8120
14818: 	if (ctx.cr6.eq) goto loc_823C8120;
14819: 	// addi r3,r11,4
14820: 	ctx.r3.s64 = ctx.r11.s64 + 4;
14821: 	// bl 0x8246ce48
14822: 	ctx.lr = 0x823C8120;
14823: 	sub_8246CE48(ctx, base);
14824: loc_823C8120:
14825: 	// bl 0x8246ecd8
14826: 	ctx.lr = 0x823C8124;
14827: 	sub_8246ECD8(ctx, base);
14828: 	// lwz r3,-9836(r30)
14829: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14830: 	// lwz r11,0(r3)
14831: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14832: 	// lwz r11,4(r11)
14833: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14834: 	// mtctr r11
14835: 	ctx.ctr.u64 = ctx.r11.u64;
14836: 	// bctrl 
14837: 	ctx.lr = 0x823C8138;
14838: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14839: 	// lwz r31,-9836(r30)
14840: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14841: 	// cmplwi cr6,r31,0
14842: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
14843: 	// beq cr6,0x823c8160
14844: 	if (ctx.cr6.eq) goto loc_823C8160;
14845: 	// lis r11,-32225
14846: 	ctx.r11.s64 = -2111897600;
14847: 	// mr r3,r31
14848: 	ctx.r3.u64 = ctx.r31.u64;
14849: 	// addi r11,r11,-26208
14850: 	ctx.r11.s64 = ctx.r11.s64 + -26208;
14851: 	// stw r11,0(r31)
14852: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
14853: 	// bl 0x8246bbc0
14854: 	ctx.lr = 0x823C8158;
14855: 	sub_8246BBC0(ctx, base);
14856: 	// mr r3,r31
14857: 	ctx.r3.u64 = ctx.r31.u64;
14858: 	// bl 0x825fc588
14859: 	ctx.lr = 0x823C8160;
14860: 	sub_825FC588(ctx, base);
14861: loc_823C8160:
14862: 	// lis r31,-32110
14863: 	ctx.r31.s64 = -2104360960;
CANDIDATE default/harmonyrecomp_recomp.16.cpp:14828 function=sub_823C7FC8 : // lwz r3,-9836(r30)
--- CONTEXT 14800-14878 ---
14800: 	sub_8246BBC0(ctx, base);
14801: 	// mr r3,r30
14802: 	ctx.r3.u64 = ctx.r30.u64;
14803: 	// bl 0x825fc588
14804: 	ctx.lr = 0x823C8100;
14805: 	sub_825FC588(ctx, base);
14806: loc_823C8100:
14807: 	// lis r30,-32110
14808: 	ctx.r30.s64 = -2104360960;
14809: 	// li r11,0
14810: 	ctx.r11.s64 = 0;
14811: 	// stw r11,-9876(r31)
14812: 	REX_STORE_U32(ctx.r31.u32 + -9876, ctx.r11.u32);
14813: 	// lwz r11,-9836(r30)
14814: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14815: 	// cmplwi cr6,r11,0
14816: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14817: 	// beq cr6,0x823c8120
14818: 	if (ctx.cr6.eq) goto loc_823C8120;
14819: 	// addi r3,r11,4
14820: 	ctx.r3.s64 = ctx.r11.s64 + 4;
14821: 	// bl 0x8246ce48
14822: 	ctx.lr = 0x823C8120;
14823: 	sub_8246CE48(ctx, base);
14824: loc_823C8120:
14825: 	// bl 0x8246ecd8
14826: 	ctx.lr = 0x823C8124;
14827: 	sub_8246ECD8(ctx, base);
14828: 	// lwz r3,-9836(r30)
14829: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14830: 	// lwz r11,0(r3)
14831: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14832: 	// lwz r11,4(r11)
14833: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14834: 	// mtctr r11
14835: 	ctx.ctr.u64 = ctx.r11.u64;
14836: 	// bctrl 
14837: 	ctx.lr = 0x823C8138;
14838: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14839: 	// lwz r31,-9836(r30)
14840: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14841: 	// cmplwi cr6,r31,0
14842: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
14843: 	// beq cr6,0x823c8160
14844: 	if (ctx.cr6.eq) goto loc_823C8160;
14845: 	// lis r11,-32225
14846: 	ctx.r11.s64 = -2111897600;
14847: 	// mr r3,r31
14848: 	ctx.r3.u64 = ctx.r31.u64;
14849: 	// addi r11,r11,-26208
14850: 	ctx.r11.s64 = ctx.r11.s64 + -26208;
14851: 	// stw r11,0(r31)
14852: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
14853: 	// bl 0x8246bbc0
14854: 	ctx.lr = 0x823C8158;
14855: 	sub_8246BBC0(ctx, base);
14856: 	// mr r3,r31
14857: 	ctx.r3.u64 = ctx.r31.u64;
14858: 	// bl 0x825fc588
14859: 	ctx.lr = 0x823C8160;
14860: 	sub_825FC588(ctx, base);
14861: loc_823C8160:
14862: 	// lis r31,-32110
14863: 	ctx.r31.s64 = -2104360960;
14864: 	// li r11,0
14865: 	ctx.r11.s64 = 0;
14866: 	// stw r11,-9836(r30)
14867: 	REX_STORE_U32(ctx.r30.u32 + -9836, ctx.r11.u32);
14868: 	// lwz r3,-9860(r31)
14869: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + -9860);
14870: 	// cmplwi cr6,r3,0
14871: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14872: 	// beq cr6,0x823c8184
14873: 	if (ctx.cr6.eq) goto loc_823C8184;
14874: 	// addi r3,r3,4
14875: 	ctx.r3.s64 = ctx.r3.s64 + 4;
14876: 	// bl 0x8246ce48
14877: 	ctx.lr = 0x823C8180;
14878: 	sub_8246CE48(ctx, base);
CANDIDATE default/harmonyrecomp_recomp.16.cpp:14839 function=sub_823C7FC8 : // lwz r31,-9836(r30)
--- CONTEXT 14811-14889 ---
14811: 	// stw r11,-9876(r31)
14812: 	REX_STORE_U32(ctx.r31.u32 + -9876, ctx.r11.u32);
14813: 	// lwz r11,-9836(r30)
14814: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14815: 	// cmplwi cr6,r11,0
14816: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14817: 	// beq cr6,0x823c8120
14818: 	if (ctx.cr6.eq) goto loc_823C8120;
14819: 	// addi r3,r11,4
14820: 	ctx.r3.s64 = ctx.r11.s64 + 4;
14821: 	// bl 0x8246ce48
14822: 	ctx.lr = 0x823C8120;
14823: 	sub_8246CE48(ctx, base);
14824: loc_823C8120:
14825: 	// bl 0x8246ecd8
14826: 	ctx.lr = 0x823C8124;
14827: 	sub_8246ECD8(ctx, base);
14828: 	// lwz r3,-9836(r30)
14829: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14830: 	// lwz r11,0(r3)
14831: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14832: 	// lwz r11,4(r11)
14833: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14834: 	// mtctr r11
14835: 	ctx.ctr.u64 = ctx.r11.u64;
14836: 	// bctrl 
14837: 	ctx.lr = 0x823C8138;
14838: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14839: 	// lwz r31,-9836(r30)
14840: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14841: 	// cmplwi cr6,r31,0
14842: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
14843: 	// beq cr6,0x823c8160
14844: 	if (ctx.cr6.eq) goto loc_823C8160;
14845: 	// lis r11,-32225
14846: 	ctx.r11.s64 = -2111897600;
14847: 	// mr r3,r31
14848: 	ctx.r3.u64 = ctx.r31.u64;
14849: 	// addi r11,r11,-26208
14850: 	ctx.r11.s64 = ctx.r11.s64 + -26208;
14851: 	// stw r11,0(r31)
14852: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
14853: 	// bl 0x8246bbc0
14854: 	ctx.lr = 0x823C8158;
14855: 	sub_8246BBC0(ctx, base);
14856: 	// mr r3,r31
14857: 	ctx.r3.u64 = ctx.r31.u64;
14858: 	// bl 0x825fc588
14859: 	ctx.lr = 0x823C8160;
14860: 	sub_825FC588(ctx, base);
14861: loc_823C8160:
14862: 	// lis r31,-32110
14863: 	ctx.r31.s64 = -2104360960;
14864: 	// li r11,0
14865: 	ctx.r11.s64 = 0;
14866: 	// stw r11,-9836(r30)
14867: 	REX_STORE_U32(ctx.r30.u32 + -9836, ctx.r11.u32);
14868: 	// lwz r3,-9860(r31)
14869: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + -9860);
14870: 	// cmplwi cr6,r3,0
14871: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14872: 	// beq cr6,0x823c8184
14873: 	if (ctx.cr6.eq) goto loc_823C8184;
14874: 	// addi r3,r3,4
14875: 	ctx.r3.s64 = ctx.r3.s64 + 4;
14876: 	// bl 0x8246ce48
14877: 	ctx.lr = 0x823C8180;
14878: 	sub_8246CE48(ctx, base);
14879: 	// lwz r3,-9860(r31)
14880: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + -9860);
14881: loc_823C8184:
14882: 	// lwz r11,0(r3)
14883: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14884: 	// lwz r11,4(r11)
14885: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14886: 	// mtctr r11
14887: 	ctx.ctr.u64 = ctx.r11.u64;
14888: 	// bctrl 
14889: 	ctx.lr = 0x823C8194;
CANDIDATE default/harmonyrecomp_recomp.16.cpp:14849 function=sub_823C7FC8 : // addi r11,r11,-26208
--- CONTEXT 14821-14899 ---
14821: 	// bl 0x8246ce48
14822: 	ctx.lr = 0x823C8120;
14823: 	sub_8246CE48(ctx, base);
14824: loc_823C8120:
14825: 	// bl 0x8246ecd8
14826: 	ctx.lr = 0x823C8124;
14827: 	sub_8246ECD8(ctx, base);
14828: 	// lwz r3,-9836(r30)
14829: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14830: 	// lwz r11,0(r3)
14831: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14832: 	// lwz r11,4(r11)
14833: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14834: 	// mtctr r11
14835: 	ctx.ctr.u64 = ctx.r11.u64;
14836: 	// bctrl 
14837: 	ctx.lr = 0x823C8138;
14838: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14839: 	// lwz r31,-9836(r30)
14840: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
14841: 	// cmplwi cr6,r31,0
14842: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
14843: 	// beq cr6,0x823c8160
14844: 	if (ctx.cr6.eq) goto loc_823C8160;
14845: 	// lis r11,-32225
14846: 	ctx.r11.s64 = -2111897600;
14847: 	// mr r3,r31
14848: 	ctx.r3.u64 = ctx.r31.u64;
14849: 	// addi r11,r11,-26208
14850: 	ctx.r11.s64 = ctx.r11.s64 + -26208;
14851: 	// stw r11,0(r31)
14852: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
14853: 	// bl 0x8246bbc0
14854: 	ctx.lr = 0x823C8158;
14855: 	sub_8246BBC0(ctx, base);
14856: 	// mr r3,r31
14857: 	ctx.r3.u64 = ctx.r31.u64;
14858: 	// bl 0x825fc588
14859: 	ctx.lr = 0x823C8160;
14860: 	sub_825FC588(ctx, base);
14861: loc_823C8160:
14862: 	// lis r31,-32110
14863: 	ctx.r31.s64 = -2104360960;
14864: 	// li r11,0
14865: 	ctx.r11.s64 = 0;
14866: 	// stw r11,-9836(r30)
14867: 	REX_STORE_U32(ctx.r30.u32 + -9836, ctx.r11.u32);
14868: 	// lwz r3,-9860(r31)
14869: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + -9860);
14870: 	// cmplwi cr6,r3,0
14871: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
14872: 	// beq cr6,0x823c8184
14873: 	if (ctx.cr6.eq) goto loc_823C8184;
14874: 	// addi r3,r3,4
14875: 	ctx.r3.s64 = ctx.r3.s64 + 4;
14876: 	// bl 0x8246ce48
14877: 	ctx.lr = 0x823C8180;
14878: 	sub_8246CE48(ctx, base);
14879: 	// lwz r3,-9860(r31)
14880: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + -9860);
14881: loc_823C8184:
14882: 	// lwz r11,0(r3)
14883: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14884: 	// lwz r11,4(r11)
14885: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14886: 	// mtctr r11
14887: 	ctx.ctr.u64 = ctx.r11.u64;
14888: 	// bctrl 
14889: 	ctx.lr = 0x823C8194;
14890: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14891: 	// lwz r30,-9860(r31)
14892: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + -9860);
14893: 	// cmplwi cr6,r30,0
14894: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
14895: 	// beq cr6,0x823c81bc
14896: 	if (ctx.cr6.eq) goto loc_823C81BC;
14897: 	// lis r11,-32225
14898: 	ctx.r11.s64 = -2111897600;
14899: 	// mr r3,r30
CANDIDATE default/harmonyrecomp_recomp.16.cpp:15645 function=sub_823C85A0 : // lwz r11,-9836(r28)
--- CONTEXT 15617-15695 ---
15617: 	ctx.r7.s64 = 1;
15618: 	// addi r4,r11,28
15619: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15620: 	// addi r3,r11,4
15621: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15622: 	// bl 0x8246cfb8
15623: 	ctx.lr = 0x823C86A4;
15624: 	sub_8246CFB8(ctx, base);
15625: 	// lwz r11,-9852(r28)
15626: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9852);
15627: 	// addi r5,r29,108
15628: 	ctx.r5.s64 = ctx.r29.s64 + 108;
15629: 	// mr r4,r27
15630: 	ctx.r4.u64 = ctx.r27.u64;
15631: 	// mr r8,r30
15632: 	ctx.r8.u64 = ctx.r30.u64;
15633: 	// mr r7,r31
15634: 	ctx.r7.u64 = ctx.r31.u64;
15635: 	// li r6,1
15636: 	ctx.r6.s64 = 1;
15637: 	// addi r3,r11,12
15638: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15639: 	// bl 0x8246d160
15640: 	ctx.lr = 0x823C86C4;
15641: 	sub_8246D160(ctx, base);
15642: loc_823C86C4:
15643: 	// lis r28,-32110
15644: 	ctx.r28.s64 = -2104360960;
15645: 	// lwz r11,-9836(r28)
15646: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9836);
15647: 	// cmplwi cr6,r11,0
15648: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15649: 	// beq cr6,0x823c871c
15650: 	if (ctx.cr6.eq) goto loc_823C871C;
15651: 	// lis r10,-32225
15652: 	ctx.r10.s64 = -2111897600;
15653: 	// addi r6,r29,36
15654: 	ctx.r6.s64 = ctx.r29.s64 + 36;
15655: 	// addi r27,r10,-26248
15656: 	ctx.r27.s64 = ctx.r10.s64 + -26248;
15657: 	// mr r9,r30
15658: 	ctx.r9.u64 = ctx.r30.u64;
15659: 	// mr r5,r27
15660: 	ctx.r5.u64 = ctx.r27.u64;
15661: 	// mr r8,r31
15662: 	ctx.r8.u64 = ctx.r31.u64;
15663: 	// li r7,1
15664: 	ctx.r7.s64 = 1;
15665: 	// addi r4,r11,28
15666: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15667: 	// addi r3,r11,4
15668: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15669: 	// bl 0x8246cfb8
15670: 	ctx.lr = 0x823C86FC;
15671: 	sub_8246CFB8(ctx, base);
15672: 	// lwz r11,-9836(r28)
15673: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9836);
15674: 	// addi r5,r29,36
15675: 	ctx.r5.s64 = ctx.r29.s64 + 36;
15676: 	// mr r4,r27
15677: 	ctx.r4.u64 = ctx.r27.u64;
15678: 	// mr r8,r30
15679: 	ctx.r8.u64 = ctx.r30.u64;
15680: 	// mr r7,r31
15681: 	ctx.r7.u64 = ctx.r31.u64;
15682: 	// li r6,1
15683: 	ctx.r6.s64 = 1;
15684: 	// addi r3,r11,12
15685: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15686: 	// bl 0x8246d160
15687: 	ctx.lr = 0x823C871C;
15688: 	sub_8246D160(ctx, base);
15689: loc_823C871C:
15690: 	// lis r28,-32110
15691: 	ctx.r28.s64 = -2104360960;
15692: 	// lwz r11,-9848(r28)
15693: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9848);
15694: 	// cmplwi cr6,r11,0
15695: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
CANDIDATE default/harmonyrecomp_recomp.16.cpp:15672 function=sub_823C85A0 : // lwz r11,-9836(r28)
--- CONTEXT 15644-15722 ---
15644: 	ctx.r28.s64 = -2104360960;
15645: 	// lwz r11,-9836(r28)
15646: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9836);
15647: 	// cmplwi cr6,r11,0
15648: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15649: 	// beq cr6,0x823c871c
15650: 	if (ctx.cr6.eq) goto loc_823C871C;
15651: 	// lis r10,-32225
15652: 	ctx.r10.s64 = -2111897600;
15653: 	// addi r6,r29,36
15654: 	ctx.r6.s64 = ctx.r29.s64 + 36;
15655: 	// addi r27,r10,-26248
15656: 	ctx.r27.s64 = ctx.r10.s64 + -26248;
15657: 	// mr r9,r30
15658: 	ctx.r9.u64 = ctx.r30.u64;
15659: 	// mr r5,r27
15660: 	ctx.r5.u64 = ctx.r27.u64;
15661: 	// mr r8,r31
15662: 	ctx.r8.u64 = ctx.r31.u64;
15663: 	// li r7,1
15664: 	ctx.r7.s64 = 1;
15665: 	// addi r4,r11,28
15666: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15667: 	// addi r3,r11,4
15668: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15669: 	// bl 0x8246cfb8
15670: 	ctx.lr = 0x823C86FC;
15671: 	sub_8246CFB8(ctx, base);
15672: 	// lwz r11,-9836(r28)
15673: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9836);
15674: 	// addi r5,r29,36
15675: 	ctx.r5.s64 = ctx.r29.s64 + 36;
15676: 	// mr r4,r27
15677: 	ctx.r4.u64 = ctx.r27.u64;
15678: 	// mr r8,r30
15679: 	ctx.r8.u64 = ctx.r30.u64;
15680: 	// mr r7,r31
15681: 	ctx.r7.u64 = ctx.r31.u64;
15682: 	// li r6,1
15683: 	ctx.r6.s64 = 1;
15684: 	// addi r3,r11,12
15685: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15686: 	// bl 0x8246d160
15687: 	ctx.lr = 0x823C871C;
15688: 	sub_8246D160(ctx, base);
15689: loc_823C871C:
15690: 	// lis r28,-32110
15691: 	ctx.r28.s64 = -2104360960;
15692: 	// lwz r11,-9848(r28)
15693: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9848);
15694: 	// cmplwi cr6,r11,0
15695: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15696: 	// beq cr6,0x823c8774
15697: 	if (ctx.cr6.eq) goto loc_823C8774;
15698: 	// lis r10,-32225
15699: 	ctx.r10.s64 = -2111897600;
15700: 	// addi r6,r29,92
15701: 	ctx.r6.s64 = ctx.r29.s64 + 92;
15702: 	// addi r27,r10,-26416
15703: 	ctx.r27.s64 = ctx.r10.s64 + -26416;
15704: 	// mr r9,r30
15705: 	ctx.r9.u64 = ctx.r30.u64;
15706: 	// mr r5,r27
15707: 	ctx.r5.u64 = ctx.r27.u64;
15708: 	// mr r8,r31
15709: 	ctx.r8.u64 = ctx.r31.u64;
15710: 	// li r7,1
15711: 	ctx.r7.s64 = 1;
15712: 	// addi r4,r11,28
15713: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15714: 	// addi r3,r11,4
15715: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15716: 	// bl 0x8246cfb8
15717: 	ctx.lr = 0x823C8754;
15718: 	sub_8246CFB8(ctx, base);
15719: 	// lwz r11,-9848(r28)
15720: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9848);
15721: 	// addi r5,r29,92
15722: 	ctx.r5.s64 = ctx.r29.s64 + 92;
CANDIDATE default/harmonyrecomp_recomp.16.cpp:16076 function=sub_823C8940 : // lwz r11,-9836(r11)
--- CONTEXT 16048-16126 ---
16048: 	// bne 0x823c8974
16049: 	if (!ctx.cr0.eq) goto loc_823C8974;
16050: 	// lis r11,-32110
16051: 	ctx.r11.s64 = -2104360960;
16052: 	// lwz r11,-9852(r11)
16053: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
16054: 	// cmplwi cr6,r11,0
16055: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16056: 	// bne cr6,0x823c89bc
16057: 	if (!ctx.cr6.eq) goto loc_823C89BC;
16058: 	// li r3,0
16059: 	ctx.r3.s64 = 0;
16060: 	// b 0x823c89c4
16061: 	goto loc_823C89C4;
16062: loc_823C89BC:
16063: 	// addi r3,r11,12
16064: 	ctx.r3.s64 = ctx.r11.s64 + 12;
16065: 	// bl 0x8246d530
16066: 	ctx.lr = 0x823C89C4;
16067: 	sub_8246D530(ctx, base);
16068: loc_823C89C4:
16069: 	// clrlwi. r11,r3,24
16070: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
16071: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
16072: 	// bne 0x823c8974
16073: 	if (!ctx.cr0.eq) goto loc_823C8974;
16074: 	// lis r11,-32110
16075: 	ctx.r11.s64 = -2104360960;
16076: 	// lwz r11,-9836(r11)
16077: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
16078: 	// cmplwi cr6,r11,0
16079: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16080: 	// bne cr6,0x823c89e4
16081: 	if (!ctx.cr6.eq) goto loc_823C89E4;
16082: 	// li r3,0
16083: 	ctx.r3.s64 = 0;
16084: 	// b 0x823c89ec
16085: 	goto loc_823C89EC;
16086: loc_823C89E4:
16087: 	// addi r3,r11,12
16088: 	ctx.r3.s64 = ctx.r11.s64 + 12;
16089: 	// bl 0x8246d530
16090: 	ctx.lr = 0x823C89EC;
16091: 	sub_8246D530(ctx, base);
16092: loc_823C89EC:
16093: 	// clrlwi. r11,r3,24
16094: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
16095: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
16096: 	// bne 0x823c8974
16097: 	if (!ctx.cr0.eq) goto loc_823C8974;
16098: 	// lis r11,-32110
16099: 	ctx.r11.s64 = -2104360960;
16100: 	// lwz r11,-9848(r11)
16101: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9848);
16102: 	// cmplwi cr6,r11,0
16103: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16104: 	// bne cr6,0x823c8a0c
16105: 	if (!ctx.cr6.eq) goto loc_823C8A0C;
16106: 	// li r3,0
16107: 	ctx.r3.s64 = 0;
16108: 	// b 0x823c8a14
16109: 	goto loc_823C8A14;
16110: loc_823C8A0C:
16111: 	// addi r3,r11,12
16112: 	ctx.r3.s64 = ctx.r11.s64 + 12;
16113: 	// bl 0x8246d530
16114: 	ctx.lr = 0x823C8A14;
16115: 	sub_8246D530(ctx, base);
16116: loc_823C8A14:
16117: 	// clrlwi. r11,r3,24
16118: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
16119: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
16120: 	// bne 0x823c8974
16121: 	if (!ctx.cr0.eq) goto loc_823C8974;
16122: 	// lis r11,-32110
16123: 	ctx.r11.s64 = -2104360960;
16124: 	// lwz r11,-9856(r11)
16125: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
16126: 	// cmplwi cr6,r11,0
CANDIDATE default/harmonyrecomp_recomp.16.cpp:16596 function=sub_823C8C40 : // lwz r11,-9836(r11)
--- CONTEXT 16568-16646 ---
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
16641: 
16642: DEFINE_REX_FUNC(sub_823C8D50) {
16643: 	REX_FUNC_PROLOGUE();
16644: 	uint32_t ea{};
16645: 	// mflr r12
16646: 	ctx.r12.u64 = ctx.lr;
CANDIDATE default/harmonyrecomp_recomp.16.cpp:16920 function=sub_823C8D50 : // lwz r11,-9836(r11)
--- CONTEXT 16892-16970 ---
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
CANDIDATE default/harmonyrecomp_recomp.16.cpp:17472 function=sub_823C90C0 : // lwz r11,-9836(r11)
--- CONTEXT 17444-17522 ---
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
CANDIDATE default/harmonyrecomp_recomp.16.cpp:17947 function=sub_823C9448 : // lwz r11,-9836(r11)
--- CONTEXT 17919-17997 ---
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
CANDIDATE default/harmonyrecomp_recomp.16.cpp:18732 function=sub_823C98B0 : // lwz r11,-9836(r11)
--- CONTEXT 18704-18782 ---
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
CANDIDATE default/harmonyrecomp_recomp.16.cpp:19763 function=sub_823C9ED8 : // lwz r11,-9836(r11)
--- CONTEXT 19735-19813 ---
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

=== SOURCE default/harmonyrecomp_recomp.17.cpp SHA-256 8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD ===
CANDIDATE default/harmonyrecomp_recomp.17.cpp:17327 function=sub_823E4E58 : // lwz r11,-9836(r11)
--- CONTEXT 17299-17377 ---
17299: 	ctx.lr = 0x823E4EBC;
17300: 	sub_8246EAB0(ctx, base);
17301: 	// clrlwi r28,r3,16
17302: 	ctx.r28.u64 = ctx.r3.u32 & 0xFFFF;
17303: 	// cmplwi cr6,r28,41
17304: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 41, ctx.xer);
17305: 	// blt cr6,0x823e5040
17306: 	if (ctx.cr6.lt) goto loc_823E5040;
17307: 	// cmplwi cr6,r28,42
17308: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, 42, ctx.xer);
17309: 	// bgt cr6,0x823e5040
17310: 	if (ctx.cr6.gt) goto loc_823E5040;
17311: 	// bl 0x82223348
17312: 	ctx.lr = 0x823E4ED4;
17313: 	sub_82223348(ctx, base);
17314: 	// mr r5,r30
17315: 	ctx.r5.u64 = ctx.r30.u64;
17316: 	// mr r4,r31
17317: 	ctx.r4.u64 = ctx.r31.u64;
17318: 	// lbz r3,4033(r3)
17319: 	ctx.r3.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
17320: 	// bl 0x823ca6d8
17321: 	ctx.lr = 0x823E4EE4;
17322: 	sub_823CA6D8(ctx, base);
17323: 	// lis r11,-32110
17324: 	ctx.r11.s64 = -2104360960;
17325: 	// mr r29,r3
17326: 	ctx.r29.u64 = ctx.r3.u64;
17327: 	// lwz r11,-9836(r11)
17328: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
17329: 	// cmplwi cr6,r11,0
17330: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
17331: 	// beq cr6,0x823e4f20
17332: 	if (ctx.cr6.eq) goto loc_823E4F20;
17333: 	// lwz r3,4(r11)
17334: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
17335: 	// cmplwi cr6,r3,0
17336: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17337: 	// beq cr6,0x823e4f20
17338: 	if (ctx.cr6.eq) goto loc_823E4F20;
17339: 	// li r6,60
17340: 	ctx.r6.s64 = 60;
17341: 	// mr r5,r30
17342: 	ctx.r5.u64 = ctx.r30.u64;
17343: 	// addi r4,r11,12
17344: 	ctx.r4.s64 = ctx.r11.s64 + 12;
17345: 	// bl 0x8246d8e8
17346: 	ctx.lr = 0x823E4F14;
17347: 	sub_8246D8E8(ctx, base);
17348: 	// b 0x823e4f24
17349: 	goto loc_823E4F24;
17350: loc_823E4F18:
17351: 	// mr r31,r10
17352: 	ctx.r31.u64 = ctx.r10.u64;
17353: 	// b 0x823e4ea0
17354: 	goto loc_823E4EA0;
17355: loc_823E4F20:
17356: 	// li r3,0
17357: 	ctx.r3.s64 = 0;
17358: loc_823E4F24:
17359: 	// cmplwi cr6,r3,0
17360: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
17361: 	// beq cr6,0x823e4f34
17362: 	if (ctx.cr6.eq) goto loc_823E4F34;
17363: 	// lhz r11,52(r3)
17364: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 52);
17365: 	// b 0x823e4f38
17366: 	goto loc_823E4F38;
17367: loc_823E4F34:
17368: 	// li r11,0
17369: 	ctx.r11.s64 = 0;
17370: loc_823E4F38:
17371: 	// clrlwi r31,r11,16
17372: 	ctx.r31.u64 = ctx.r11.u32 & 0xFFFF;
17373: 	// mr r3,r29
17374: 	ctx.r3.u64 = ctx.r29.u64;
17375: 	// mr r4,r31
17376: 	ctx.r4.u64 = ctx.r31.u64;
17377: 	// bl 0x823cace0
CANDIDATE default/harmonyrecomp_recomp.17.cpp:74205 function=sub_823FC8A0 : // lwz r11,-9836(r11)
--- CONTEXT 74177-74255 ---
74177: 	REX_STORE_U32(ctx.r1.u32 + 136, ctx.r7.u32);
74178: 	// cmplwi cr6,r11,0
74179: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
74180: 	// stw r8,144(r1)
74181: 	REX_STORE_U32(ctx.r1.u32 + 144, ctx.r8.u32);
74182: 	// stw r10,152(r1)
74183: 	REX_STORE_U32(ctx.r1.u32 + 152, ctx.r10.u32);
74184: 	// beq cr6,0x823fc950
74185: 	if (ctx.cr6.eq) goto loc_823FC950;
74186: 	// addi r4,r11,12
74187: 	ctx.r4.s64 = ctx.r11.s64 + 12;
74188: 	// lwz r3,4(r11)
74189: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
74190: 	// bl 0x8246d6a8
74191: 	ctx.lr = 0x823FC94C;
74192: 	sub_8246D6A8(ctx, base);
74193: 	// b 0x823fc954
74194: 	goto loc_823FC954;
74195: loc_823FC950:
74196: 	// li r3,0
74197: 	ctx.r3.s64 = 0;
74198: loc_823FC954:
74199: 	// lis r11,-32110
74200: 	ctx.r11.s64 = -2104360960;
74201: 	// addi r10,r3,1551
74202: 	ctx.r10.s64 = ctx.r3.s64 + 1551;
74203: 	// stw r10,100(r1)
74204: 	REX_STORE_U32(ctx.r1.u32 + 100, ctx.r10.u32);
74205: 	// lwz r11,-9836(r11)
74206: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
74207: 	// cmplwi cr6,r11,0
74208: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
74209: 	// beq cr6,0x823fc97c
74210: 	if (ctx.cr6.eq) goto loc_823FC97C;
74211: 	// addi r4,r11,12
74212: 	ctx.r4.s64 = ctx.r11.s64 + 12;
74213: 	// lwz r3,4(r11)
74214: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
74215: 	// bl 0x8246d6a8
74216: 	ctx.lr = 0x823FC978;
74217: 	sub_8246D6A8(ctx, base);
74218: 	// b 0x823fc980
74219: 	goto loc_823FC980;
74220: loc_823FC97C:
74221: 	// li r3,0
74222: 	ctx.r3.s64 = 0;
74223: loc_823FC980:
74224: 	// lis r11,-32110
74225: 	ctx.r11.s64 = -2104360960;
74226: 	// lis r31,-32110
74227: 	ctx.r31.s64 = -2104360960;
74228: 	// addi r10,r3,1651
74229: 	ctx.r10.s64 = ctx.r3.s64 + 1651;
74230: 	// stw r10,108(r1)
74231: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r10.u32);
74232: 	// lwz r11,-9860(r11)
74233: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9860);
74234: 	// lwz r10,-9868(r31)
74235: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + -9868);
74236: 	// cmplwi cr6,r11,0
74237: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
74238: 	// beq cr6,0x823fc9c0
74239: 	if (ctx.cr6.eq) goto loc_823FC9C0;
74240: 	// lwz r11,4(r11)
74241: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
74242: 	// cmplwi cr6,r10,0
74243: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
74244: 	// beq cr6,0x823fc9c0
74245: 	if (ctx.cr6.eq) goto loc_823FC9C0;
74246: 	// cmplwi cr6,r11,0
74247: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
74248: 	// beq cr6,0x823fc9c0
74249: 	if (ctx.cr6.eq) goto loc_823FC9C0;
74250: 	// lwz r11,16(r11)
74251: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
74252: 	// lwz r11,8(r11)
74253: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
74254: 	// b 0x823fc9c4
74255: 	goto loc_823FC9C4;

=== SOURCE default/harmonyrecomp_recomp.18.cpp SHA-256 6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6 ===
CANDIDATE default/harmonyrecomp_recomp.18.cpp:700 function=sub_823FD200 : // lwz r11,-9836(r31)
--- CONTEXT 672-750 ---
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
CANDIDATE default/harmonyrecomp_recomp.18.cpp:725 function=sub_823FD200 : // lwz r11,-9836(r31)
--- CONTEXT 697-775 ---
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
CANDIDATE default/harmonyrecomp_recomp.18.cpp:768 function=sub_823FD200 : // lwz r11,-9836(r31)
--- CONTEXT 740-818 ---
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
CANDIDATE default/harmonyrecomp_recomp.18.cpp:811 function=sub_823FD200 : // lwz r11,-9836(r31)
--- CONTEXT 783-861 ---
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
CANDIDATE default/harmonyrecomp_recomp.18.cpp:854 function=sub_823FD200 : // lwz r11,-9836(r31)
--- CONTEXT 826-904 ---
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
CANDIDATE default/harmonyrecomp_recomp.18.cpp:897 function=sub_823FD200 : // lwz r11,-9836(r31)
--- CONTEXT 869-947 ---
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

=== SOURCE default/harmonyrecomp_recomp.19.cpp SHA-256 C66B944B4480BBA4D1D2CBB2EA735D70A4E05CC0BC498DC35F21B68A6219FFCA ===
CANDIDATE default/harmonyrecomp_recomp.19.cpp:62394 function=sub_82435418 : // lwz r11,-9836(r11)
--- CONTEXT 62366-62444 ---
62366: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r10.u32);
62367: 	// lwz r11,-9876(r11)
62368: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
62369: 	// cmplwi cr6,r11,0
62370: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62371: 	// beq cr6,0x82435b50
62372: 	if (ctx.cr6.eq) goto loc_82435B50;
62373: 	// addi r4,r11,12
62374: 	ctx.r4.s64 = ctx.r11.s64 + 12;
62375: 	// lwz r3,4(r11)
62376: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62377: 	// bl 0x8246d6a8
62378: 	ctx.lr = 0x82435B4C;
62379: 	sub_8246D6A8(ctx, base);
62380: 	// b 0x82435b54
62381: 	goto loc_82435B54;
62382: loc_82435B50:
62383: 	// li r3,0
62384: 	ctx.r3.s64 = 0;
62385: loc_82435B54:
62386: 	// lis r11,-32110
62387: 	ctx.r11.s64 = -2104360960;
62388: 	// stw r3,100(r1)
62389: 	REX_STORE_U32(ctx.r1.u32 + 100, ctx.r3.u32);
62390: 	// li r10,1651
62391: 	ctx.r10.s64 = 1651;
62392: 	// stw r10,104(r1)
62393: 	REX_STORE_U32(ctx.r1.u32 + 104, ctx.r10.u32);
62394: 	// lwz r11,-9836(r11)
62395: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
62396: 	// cmplwi cr6,r11,0
62397: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62398: 	// beq cr6,0x82435b80
62399: 	if (ctx.cr6.eq) goto loc_82435B80;
62400: 	// addi r4,r11,12
62401: 	ctx.r4.s64 = ctx.r11.s64 + 12;
62402: 	// lwz r3,4(r11)
62403: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62404: 	// bl 0x8246d6a8
62405: 	ctx.lr = 0x82435B7C;
62406: 	sub_8246D6A8(ctx, base);
62407: 	// b 0x82435b84
62408: 	goto loc_82435B84;
62409: loc_82435B80:
62410: 	// li r3,0
62411: 	ctx.r3.s64 = 0;
62412: loc_82435B84:
62413: 	// lis r11,-32110
62414: 	ctx.r11.s64 = -2104360960;
62415: 	// stw r3,108(r1)
62416: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r3.u32);
62417: 	// lis r31,-32110
62418: 	ctx.r31.s64 = -2104360960;
62419: 	// li r10,1851
62420: 	ctx.r10.s64 = 1851;
62421: 	// stw r10,112(r1)
62422: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r10.u32);
62423: 	// lwz r11,-9860(r11)
62424: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9860);
62425: 	// lwz r10,-9868(r31)
62426: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + -9868);
62427: 	// cmplwi cr6,r11,0
62428: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62429: 	// beq cr6,0x82435bc8
62430: 	if (ctx.cr6.eq) goto loc_82435BC8;
62431: 	// lwz r11,4(r11)
62432: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62433: 	// cmplwi cr6,r10,0
62434: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
62435: 	// beq cr6,0x82435bc8
62436: 	if (ctx.cr6.eq) goto loc_82435BC8;
62437: 	// cmplwi cr6,r11,0
62438: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62439: 	// beq cr6,0x82435bc8
62440: 	if (ctx.cr6.eq) goto loc_82435BC8;
62441: 	// lwz r11,16(r11)
62442: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
62443: 	// lwz r11,8(r11)
62444: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
CANDIDATE default/harmonyrecomp_recomp.19.cpp:67692 function=sub_82437DC8 : // lwz r11,-9836(r11)
--- CONTEXT 67664-67742 ---
67664: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r10.u32);
67665: 	// lwz r11,-9876(r11)
67666: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9876);
67667: 	// cmplwi cr6,r11,0
67668: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67669: 	// beq cr6,0x82437e24
67670: 	if (ctx.cr6.eq) goto loc_82437E24;
67671: 	// addi r4,r11,12
67672: 	ctx.r4.s64 = ctx.r11.s64 + 12;
67673: 	// lwz r3,4(r11)
67674: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
67675: 	// bl 0x8246d6a8
67676: 	ctx.lr = 0x82437E20;
67677: 	sub_8246D6A8(ctx, base);
67678: 	// b 0x82437e28
67679: 	goto loc_82437E28;
67680: loc_82437E24:
67681: 	// li r3,0
67682: 	ctx.r3.s64 = 0;
67683: loc_82437E28:
67684: 	// lis r11,-32110
67685: 	ctx.r11.s64 = -2104360960;
67686: 	// stw r3,84(r1)
67687: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r3.u32);
67688: 	// li r10,1651
67689: 	ctx.r10.s64 = 1651;
67690: 	// stw r10,88(r1)
67691: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r10.u32);
67692: 	// lwz r11,-9836(r11)
67693: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
67694: 	// cmplwi cr6,r11,0
67695: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67696: 	// beq cr6,0x82437e54
67697: 	if (ctx.cr6.eq) goto loc_82437E54;
67698: 	// addi r4,r11,12
67699: 	ctx.r4.s64 = ctx.r11.s64 + 12;
67700: 	// lwz r3,4(r11)
67701: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
67702: 	// bl 0x8246d6a8
67703: 	ctx.lr = 0x82437E50;
67704: 	sub_8246D6A8(ctx, base);
67705: 	// b 0x82437e58
67706: 	goto loc_82437E58;
67707: loc_82437E54:
67708: 	// li r3,0
67709: 	ctx.r3.s64 = 0;
67710: loc_82437E58:
67711: 	// lis r11,-32110
67712: 	ctx.r11.s64 = -2104360960;
67713: 	// stw r3,92(r1)
67714: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r3.u32);
67715: 	// lis r31,-32110
67716: 	ctx.r31.s64 = -2104360960;
67717: 	// li r10,1851
67718: 	ctx.r10.s64 = 1851;
67719: 	// stw r10,96(r1)
67720: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r10.u32);
67721: 	// lwz r11,-9860(r11)
67722: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9860);
67723: 	// lwz r10,-9868(r31)
67724: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + -9868);
67725: 	// cmplwi cr6,r11,0
67726: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67727: 	// beq cr6,0x82437e9c
67728: 	if (ctx.cr6.eq) goto loc_82437E9C;
67729: 	// lwz r11,4(r11)
67730: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
67731: 	// cmplwi cr6,r10,0
67732: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
67733: 	// beq cr6,0x82437e9c
67734: 	if (ctx.cr6.eq) goto loc_82437E9C;
67735: 	// cmplwi cr6,r11,0
67736: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
67737: 	// beq cr6,0x82437e9c
67738: 	if (ctx.cr6.eq) goto loc_82437E9C;
67739: 	// lwz r11,16(r11)
67740: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
67741: 	// lwz r11,8(r11)
67742: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
CANDIDATE default/harmonyrecomp_recomp.19.cpp:68106 function=sub_824380B8 : // lwz r11,-9836(r11)
--- CONTEXT 68078-68156 ---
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

=== SOURCE default/harmonyrecomp_recomp.2.cpp SHA-256 3776984A7A5CD926770BD1077F528767DCF6296E42509D3037FC72DB73432FA0 ===

=== SOURCE default/harmonyrecomp_recomp.20.cpp SHA-256 C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81 ===

=== SOURCE default/harmonyrecomp_recomp.21.cpp SHA-256 8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD ===
CANDIDATE default/harmonyrecomp_recomp.21.cpp:2572 function=sub_82459288 : // lwz r11,-9836(r30)
--- CONTEXT 2544-2622 ---
2544: 	// lbz r11,1000(r11)
2545: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r11.u32 + 1000);
2546: 	// rlwinm r11,r11,28,4,31
2547: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 28) & 0xFFFFFFF;
2548: loc_824593D8:
2549: 	// clrlwi. r5,r11,24
2550: 	ctx.r5.u64 = ctx.r11.u32 & 0xFF;
2551: 	ctx.cr0.compare<int32_t>(ctx.r5.s32, 0, ctx.xer);
2552: 	// beq 0x824593ec
2553: 	if (ctx.cr0.eq) goto loc_824593EC;
2554: 	// mr r4,r31
2555: 	ctx.r4.u64 = ctx.r31.u64;
2556: 	// mr r3,r28
2557: 	ctx.r3.u64 = ctx.r28.u64;
2558: 	// bl 0x82459868
2559: 	ctx.lr = 0x824593EC;
2560: 	sub_82459868(ctx, base);
2561: loc_824593EC:
2562: 	// addi r31,r31,1
2563: 	ctx.r31.s64 = ctx.r31.s64 + 1;
2564: 	// b 0x82459388
2565: 	goto loc_82459388;
2566: loc_824593F4:
2567: 	// li r31,1651
2568: 	ctx.r31.s64 = 1651;
2569: 	// lis r30,-32110
2570: 	ctx.r30.s64 = -2104360960;
2571: loc_824593FC:
2572: 	// lwz r11,-9836(r30)
2573: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -9836);
2574: 	// cmplwi cr6,r11,0
2575: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
2576: 	// beq cr6,0x82459418
2577: 	if (ctx.cr6.eq) goto loc_82459418;
2578: 	// addi r4,r11,12
2579: 	ctx.r4.s64 = ctx.r11.s64 + 12;
2580: 	// lwz r3,4(r11)
2581: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
2582: 	// bl 0x8246d6a8
2583: 	ctx.lr = 0x82459414;
2584: 	sub_8246D6A8(ctx, base);
2585: 	// b 0x8245941c
2586: 	goto loc_8245941C;
2587: loc_82459418:
2588: 	// li r3,0
2589: 	ctx.r3.s64 = 0;
2590: loc_8245941C:
2591: 	// addi r11,r31,-1651
2592: 	ctx.r11.s64 = ctx.r31.s64 + -1651;
2593: 	// cmplw cr6,r11,r3
2594: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r3.u32, ctx.xer);
2595: 	// bge cr6,0x82459468
2596: 	if (!ctx.cr6.lt) goto loc_82459468;
2597: 	// bl 0x82223348
2598: 	ctx.lr = 0x8245942C;
2599: 	sub_82223348(ctx, base);
2600: 	// addi r11,r3,4120
2601: 	ctx.r11.s64 = ctx.r3.s64 + 4120;
2602: 	// cmplwi cr6,r31,8331
2603: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 8331, ctx.xer);
2604: 	// blt cr6,0x82459440
2605: 	if (ctx.cr6.lt) goto loc_82459440;
2606: 	// li r11,0
2607: 	ctx.r11.s64 = 0;
2608: 	// b 0x8245944c
2609: 	goto loc_8245944C;
2610: loc_82459440:
2611: 	// add r11,r31,r11
2612: 	ctx.r11.u64 = ctx.r31.u64 + ctx.r11.u64;
2613: 	// lbz r11,1000(r11)
2614: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r11.u32 + 1000);
2615: 	// rlwinm r11,r11,28,4,31
2616: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 28) & 0xFFFFFFF;
2617: loc_8245944C:
2618: 	// clrlwi. r5,r11,24
2619: 	ctx.r5.u64 = ctx.r11.u32 & 0xFF;
2620: 	ctx.cr0.compare<int32_t>(ctx.r5.s32, 0, ctx.xer);
2621: 	// beq 0x82459460
2622: 	if (ctx.cr0.eq) goto loc_82459460;
CANDIDATE default/harmonyrecomp_recomp.21.cpp:16376 function=sub_8245EDE8 : // lwz r11,-9836(r11)
--- CONTEXT 16348-16426 ---
16348: 	ctx.fpscr.disableFlushMode();
16349: 	REX_STORE_U64(ctx.r1.u32 + -56, ctx.f30.u64);
16350: 	// stfd f31,-48(r1)
16351: 	REX_STORE_U64(ctx.r1.u32 + -48, ctx.f31.u64);
16352: 	// stwu r1,-144(r1)
16353: 	ea = -144 + ctx.r1.u32;
16354: 	REX_STORE_U32(ea, ctx.r1.u32);
16355: 	ctx.r1.u32 = ea;
16356: 	// mr r31,r5
16357: 	ctx.r31.u64 = ctx.r5.u64;
16358: 	// mr r28,r6
16359: 	ctx.r28.u64 = ctx.r6.u64;
16360: 	// li r29,0
16361: 	ctx.r29.s64 = 0;
16362: 	// cmpwi cr6,r4,1
16363: 	ctx.cr6.compare<int32_t>(ctx.r4.s32, 1, ctx.xer);
16364: 	// bne cr6,0x8245ee1c
16365: 	if (!ctx.cr6.eq) goto loc_8245EE1C;
16366: 	// li r4,6
16367: 	ctx.r4.s64 = 6;
16368: 	// bl 0x823ca6d8
16369: 	ctx.lr = 0x8245EE18;
16370: 	sub_823CA6D8(ctx, base);
16371: 	// mr r29,r3
16372: 	ctx.r29.u64 = ctx.r3.u64;
16373: loc_8245EE1C:
16374: 	// lis r11,-32110
16375: 	ctx.r11.s64 = -2104360960;
16376: 	// lwz r11,-9836(r11)
16377: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
16378: 	// cmplwi cr6,r11,0
16379: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16380: 	// beq cr6,0x8245ee4c
16381: 	if (ctx.cr6.eq) goto loc_8245EE4C;
16382: 	// lwz r3,4(r11)
16383: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
16384: 	// cmplwi cr6,r3,0
16385: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16386: 	// beq cr6,0x8245ee4c
16387: 	if (ctx.cr6.eq) goto loc_8245EE4C;
16388: 	// li r6,60
16389: 	ctx.r6.s64 = 60;
16390: 	// mr r5,r31
16391: 	ctx.r5.u64 = ctx.r31.u64;
16392: 	// addi r4,r11,12
16393: 	ctx.r4.s64 = ctx.r11.s64 + 12;
16394: 	// bl 0x8246d8e8
16395: 	ctx.lr = 0x8245EE48;
16396: 	sub_8246D8E8(ctx, base);
16397: 	// b 0x8245ee50
16398: 	goto loc_8245EE50;
16399: loc_8245EE4C:
16400: 	// li r3,0
16401: 	ctx.r3.s64 = 0;
16402: loc_8245EE50:
16403: 	// cmplwi cr6,r3,0
16404: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
16405: 	// beq cr6,0x8245ee60
16406: 	if (ctx.cr6.eq) goto loc_8245EE60;
16407: 	// lhz r11,52(r3)
16408: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 52);
16409: 	// b 0x8245ee64
16410: 	goto loc_8245EE64;
16411: loc_8245EE60:
16412: 	// li r11,0
16413: 	ctx.r11.s64 = 0;
16414: loc_8245EE64:
16415: 	// clrlwi r30,r11,16
16416: 	ctx.r30.u64 = ctx.r11.u32 & 0xFFFF;
16417: 	// mr r3,r29
16418: 	ctx.r3.u64 = ctx.r29.u64;
16419: 	// mr r4,r30
16420: 	ctx.r4.u64 = ctx.r30.u64;
16421: 	// bl 0x823cace0
16422: 	ctx.lr = 0x8245EE74;
16423: 	sub_823CACE0(ctx, base);
16424: 	// mr r29,r3
16425: 	ctx.r29.u64 = ctx.r3.u64;
16426: 	// mr r3,r31
--- DEFINITION sub_8246BB68 lines 48339-48389 ---
48339: DEFINE_REX_FUNC(sub_8246BB68) {
48340: 	REX_FUNC_PROLOGUE();
48341: 	uint32_t ea{};
48342: 	// mflr r12
48343: 	ctx.r12.u64 = ctx.lr;
48344: 	// stw r12,-8(r1)
48345: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
48346: 	// std r31,-16(r1)
48347: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
48348: 	// stwu r1,-96(r1)
48349: 	ea = -96 + ctx.r1.u32;
48350: 	REX_STORE_U32(ea, ctx.r1.u32);
48351: 	ctx.r1.u32 = ea;
48352: 	// mr r31,r3
48353: 	ctx.r31.u64 = ctx.r3.u64;
48354: 	// lis r10,-32225
48355: 	ctx.r10.s64 = -2111897600;
48356: 	// li r11,0
48357: 	ctx.r11.s64 = 0;
48358: 	// addi r10,r10,-27104
48359: 	ctx.r10.s64 = ctx.r10.s64 + -27104;
48360: 	// addi r3,r3,32
48361: 	ctx.r3.s64 = ctx.r3.s64 + 32;
48362: 	// stw r10,0(r31)
48363: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r10.u32);
48364: 	// li r5,0
48365: 	ctx.r5.s64 = 0;
48366: 	// stw r11,16(r31)
48367: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r11.u32);
48368: 	// li r4,0
48369: 	ctx.r4.s64 = 0;
48370: 	// stw r11,20(r31)
48371: 	REX_STORE_U32(ctx.r31.u32 + 20, ctx.r11.u32);
48372: 	// stw r11,24(r31)
48373: 	REX_STORE_U32(ctx.r31.u32 + 24, ctx.r11.u32);
48374: 	// bl 0x82371af8
48375: 	ctx.lr = 0x8246BBA8;
48376: 	sub_82371AF8(ctx, base);
48377: 	// mr r3,r31
48378: 	ctx.r3.u64 = ctx.r31.u64;
48379: 	// addi r1,r1,96
48380: 	ctx.r1.s64 = ctx.r1.s64 + 96;
48381: 	// lwz r12,-8(r1)
48382: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
48383: 	// mtlr r12
48384: 	ctx.lr = ctx.r12.u64;
48385: 	// ld r31,-16(r1)
48386: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
48387: 	// blr 
48388: 	return;
48389: }
--- DEFINITION sub_8246CDB8 lines 51366-51448 ---
51366: DEFINE_REX_FUNC(sub_8246CDB8) {
51367: 	REX_FUNC_PROLOGUE();
51368: 	uint32_t ea{};
51369: 	// mflr r12
51370: 	ctx.r12.u64 = ctx.lr;
51371: 	// stw r12,-8(r1)
51372: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
51373: 	// std r30,-24(r1)
51374: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
51375: 	// std r31,-16(r1)
51376: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
51377: 	// stwu r1,-112(r1)
51378: 	ea = -112 + ctx.r1.u32;
51379: 	REX_STORE_U32(ea, ctx.r1.u32);
51380: 	ctx.r1.u32 = ea;
51381: 	// lwz r11,0(r3)
51382: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
51383: 	// mr r31,r3
51384: 	ctx.r31.u64 = ctx.r3.u64;
51385: 	// mr r30,r4
51386: 	ctx.r30.u64 = ctx.r4.u64;
51387: 	// cmplwi cr6,r11,0
51388: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
51389: 	// bne cr6,0x8246ce30
51390: 	if (!ctx.cr6.eq) goto loc_8246CE30;
51391: 	// lis r11,-32113
51392: 	ctx.r11.s64 = -2104557568;
51393: 	// li r5,0
51394: 	ctx.r5.s64 = 0;
51395: 	// addi r11,r11,22392
51396: 	ctx.r11.s64 = ctx.r11.s64 + 22392;
51397: 	// li r4,20
51398: 	ctx.r4.s64 = 20;
51399: 	// lwz r3,44(r11)
51400: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
51401: 	// bl 0x825fc4b0
51402: 	ctx.lr = 0x8246CDF8;
51403: 	sub_825FC4B0(ctx, base);
51404: 	// cmplwi r3,0
51405: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
51406: 	// beq 0x8246ce20
51407: 	if (ctx.cr0.eq) goto loc_8246CE20;
51408: 	// li r11,0
51409: 	ctx.r11.s64 = 0;
51410: 	// li r10,-1
51411: 	ctx.r10.s64 = -1;
51412: 	// stw r11,4(r3)
51413: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r11.u32);
51414: 	// stw r10,0(r3)
51415: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r10.u32);
51416: 	// stw r11,8(r3)
51417: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r11.u32);
51418: 	// stw r11,12(r3)
51419: 	REX_STORE_U32(ctx.r3.u32 + 12, ctx.r11.u32);
51420: 	// stw r11,16(r3)
51421: 	REX_STORE_U32(ctx.r3.u32 + 16, ctx.r11.u32);
51422: 	// b 0x8246ce24
51423: 	goto loc_8246CE24;
51424: loc_8246CE20:
51425: 	// li r3,0
51426: 	ctx.r3.s64 = 0;
51427: loc_8246CE24:
51428: 	// stw r3,0(r31)
51429: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r3.u32);
51430: 	// mr r4,r30
51431: 	ctx.r4.u64 = ctx.r30.u64;
51432: 	// bl 0x8259c750
51433: 	ctx.lr = 0x8246CE30;
51434: 	sub_8259C750(ctx, base);
51435: loc_8246CE30:
51436: 	// addi r1,r1,112
51437: 	ctx.r1.s64 = ctx.r1.s64 + 112;
51438: 	// lwz r12,-8(r1)
51439: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
51440: 	// mtlr r12
51441: 	ctx.lr = ctx.r12.u64;
51442: 	// ld r30,-24(r1)
51443: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
51444: 	// ld r31,-16(r1)
51445: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
51446: 	// blr 
51447: 	return;
51448: }
--- DEFINITION sub_8246CF38 lines 51594-51672 ---
51594: DEFINE_REX_FUNC(sub_8246CF38) {
51595: 	REX_FUNC_PROLOGUE();
51596: 	uint32_t ea{};
51597: 	// mflr r12
51598: 	ctx.r12.u64 = ctx.lr;
51599: 	// bl 0x827566b8
51600: 	ctx.lr = 0x8246CF40;
51601: 	__savegprlr_28(ctx, base);
51602: 	// stwu r1,-128(r1)
51603: 	ea = -128 + ctx.r1.u32;
51604: 	REX_STORE_U32(ea, ctx.r1.u32);
51605: 	ctx.r1.u32 = ea;
51606: 	// lwz r31,4(r3)
51607: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
51608: 	// mr r28,r3
51609: 	ctx.r28.u64 = ctx.r3.u64;
51610: 	// lwz r30,8(r3)
51611: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r3.u32 + 8);
51612: 	// cmplw cr6,r31,r30
51613: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
51614: 	// beq cr6,0x8246cfb0
51615: 	if (ctx.cr6.eq) goto loc_8246CFB0;
51616: 	// mr r29,r30
51617: 	ctx.r29.u64 = ctx.r30.u64;
51618: 	// cmplw cr6,r30,r30
51619: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r30.u32, ctx.xer);
51620: 	// beq cr6,0x8246cf80
51621: 	if (ctx.cr6.eq) goto loc_8246CF80;
51622: loc_8246CF64:
51623: 	// mr r4,r29
51624: 	ctx.r4.u64 = ctx.r29.u64;
51625: 	// mr r3,r31
51626: 	ctx.r3.u64 = ctx.r31.u64;
51627: 	// bl 0x8246dd40
51628: 	ctx.lr = 0x8246CF70;
51629: 	sub_8246DD40(ctx, base);
51630: 	// addi r29,r29,60
51631: 	ctx.r29.s64 = ctx.r29.s64 + 60;
51632: 	// addi r31,r31,60
51633: 	ctx.r31.s64 = ctx.r31.s64 + 60;
51634: 	// cmplw cr6,r29,r30
51635: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r30.u32, ctx.xer);
51636: 	// bne cr6,0x8246cf64
51637: 	if (!ctx.cr6.eq) goto loc_8246CF64;
51638: loc_8246CF80:
51639: 	// lwz r29,8(r28)
51640: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r28.u32 + 8);
51641: 	// mr r30,r31
51642: 	ctx.r30.u64 = ctx.r31.u64;
51643: 	// cmplw cr6,r31,r29
51644: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
51645: 	// beq cr6,0x8246cfac
51646: 	if (ctx.cr6.eq) goto loc_8246CFAC;
51647: loc_8246CF90:
51648: 	// li r5,0
51649: 	ctx.r5.s64 = 0;
51650: 	// li r4,1
51651: 	ctx.r4.s64 = 1;
51652: 	// addi r3,r30,4
51653: 	ctx.r3.s64 = ctx.r30.s64 + 4;
51654: 	// bl 0x82371af8
51655: 	ctx.lr = 0x8246CFA0;
51656: 	sub_82371AF8(ctx, base);
51657: 	// addi r30,r30,60
51658: 	ctx.r30.s64 = ctx.r30.s64 + 60;
51659: 	// cmplw cr6,r30,r29
51660: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r29.u32, ctx.xer);
51661: 	// bne cr6,0x8246cf90
51662: 	if (!ctx.cr6.eq) goto loc_8246CF90;
51663: loc_8246CFAC:
51664: 	// stw r31,8(r28)
51665: 	REX_STORE_U32(ctx.r28.u32 + 8, ctx.r31.u32);
51666: loc_8246CFB0:
51667: 	// addi r1,r1,128
51668: 	ctx.r1.s64 = ctx.r1.s64 + 128;
51669: 	// b 0x82756708
51670: 	__restgprlr_28(ctx, base);
51671: 	return;
51672: }
CANDIDATE default/harmonyrecomp_recomp.21.cpp:55646 function=sub_8246EA18 : // lwz r11,-9836(r11)
--- CONTEXT 55628-55696 ---
55628: DEFINE_REX_FUNC(sub_8246EA18) {
55629: 	REX_FUNC_PROLOGUE();
55630: 	uint32_t ea{};
55631: 	// mflr r12
55632: 	ctx.r12.u64 = ctx.lr;
55633: 	// stw r12,-8(r1)
55634: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
55635: 	// stwu r1,-96(r1)
55636: 	ea = -96 + ctx.r1.u32;
55637: 	REX_STORE_U32(ea, ctx.r1.u32);
55638: 	ctx.r1.u32 = ea;
55639: 	// bl 0x8246ccf8
55640: 	ctx.lr = 0x8246EA28;
55641: 	sub_8246CCF8(ctx, base);
55642: 	// lis r11,-32110
55643: 	ctx.r11.s64 = -2104360960;
55644: 	// li r10,0
55645: 	ctx.r10.s64 = 0;
55646: 	// lwz r11,-9836(r11)
55647: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
55648: 	// stw r10,4(r11)
55649: 	REX_STORE_U32(ctx.r11.u32 + 4, ctx.r10.u32);
55650: 	// addi r1,r1,96
55651: 	ctx.r1.s64 = ctx.r1.s64 + 96;
55652: 	// lwz r12,-8(r1)
55653: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
55654: 	// mtlr r12
55655: 	ctx.lr = ctx.r12.u64;
55656: 	// blr 
55657: 	return;
55658: }
55659: 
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
CANDIDATE default/harmonyrecomp_recomp.21.cpp:55675 function=sub_8246EA48 : // lwz r11,-9836(r11)
--- CONTEXT 55660-55725 ---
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
55723: 
55724: DEFINE_REX_FUNC(sub_8246EAB0) {
55725: 	REX_FUNC_PROLOGUE();
CANDIDATE default/harmonyrecomp_recomp.21.cpp:55739 function=sub_8246EAB0 : // lwz r11,-9836(r11)
--- CONTEXT 55724-55789 ---
55724: DEFINE_REX_FUNC(sub_8246EAB0) {
55725: 	REX_FUNC_PROLOGUE();
55726: 	uint32_t ea{};
55727: 	// mflr r12
55728: 	ctx.r12.u64 = ctx.lr;
55729: 	// stw r12,-8(r1)
55730: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
55731: 	// stwu r1,-96(r1)
55732: 	ea = -96 + ctx.r1.u32;
55733: 	REX_STORE_U32(ea, ctx.r1.u32);
55734: 	ctx.r1.u32 = ea;
55735: 	// lis r11,-32110
55736: 	ctx.r11.s64 = -2104360960;
55737: 	// mr r5,r3
55738: 	ctx.r5.u64 = ctx.r3.u64;
55739: 	// lwz r11,-9836(r11)
55740: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
55741: 	// cmplwi cr6,r11,0
55742: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55743: 	// beq cr6,0x8246eaf0
55744: 	if (ctx.cr6.eq) goto loc_8246EAF0;
55745: 	// lwz r10,4(r11)
55746: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
55747: 	// cmplwi cr6,r10,0
55748: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
55749: 	// beq cr6,0x8246eaf0
55750: 	if (ctx.cr6.eq) goto loc_8246EAF0;
55751: 	// li r6,60
55752: 	ctx.r6.s64 = 60;
55753: 	// addi r4,r11,12
55754: 	ctx.r4.s64 = ctx.r11.s64 + 12;
55755: 	// mr r3,r10
55756: 	ctx.r3.u64 = ctx.r10.u64;
55757: 	// bl 0x8246d8e8
55758: 	ctx.lr = 0x8246EAEC;
55759: 	sub_8246D8E8(ctx, base);
55760: 	// b 0x8246eaf4
55761: 	goto loc_8246EAF4;
55762: loc_8246EAF0:
55763: 	// li r3,0
55764: 	ctx.r3.s64 = 0;
55765: loc_8246EAF4:
55766: 	// cmplwi cr6,r3,0
55767: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
55768: 	// beq cr6,0x8246eb04
55769: 	if (ctx.cr6.eq) goto loc_8246EB04;
55770: 	// lhz r11,14(r3)
55771: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 14);
55772: 	// b 0x8246eb08
55773: 	goto loc_8246EB08;
55774: loc_8246EB04:
55775: 	// li r11,0
55776: 	ctx.r11.s64 = 0;
55777: loc_8246EB08:
55778: 	// clrlwi r3,r11,16
55779: 	ctx.r3.u64 = ctx.r11.u32 & 0xFFFF;
55780: 	// addi r1,r1,96
55781: 	ctx.r1.s64 = ctx.r1.s64 + 96;
55782: 	// lwz r12,-8(r1)
55783: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
55784: 	// mtlr r12
55785: 	ctx.lr = ctx.r12.u64;
55786: 	// blr 
55787: 	return;
55788: }
55789: 
CANDIDATE default/harmonyrecomp_recomp.21.cpp:55805 function=sub_8246EB20 : // lwz r11,-9836(r11)
--- CONTEXT 55790-55855 ---
55790: DEFINE_REX_FUNC(sub_8246EB20) {
55791: 	REX_FUNC_PROLOGUE();
55792: 	uint32_t ea{};
55793: 	// mflr r12
55794: 	ctx.r12.u64 = ctx.lr;
55795: 	// stw r12,-8(r1)
55796: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
55797: 	// stwu r1,-96(r1)
55798: 	ea = -96 + ctx.r1.u32;
55799: 	REX_STORE_U32(ea, ctx.r1.u32);
55800: 	ctx.r1.u32 = ea;
55801: 	// lis r11,-32110
55802: 	ctx.r11.s64 = -2104360960;
55803: 	// mr r5,r3
55804: 	ctx.r5.u64 = ctx.r3.u64;
55805: 	// lwz r11,-9836(r11)
55806: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
55807: 	// cmplwi cr6,r11,0
55808: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55809: 	// beq cr6,0x8246eb60
55810: 	if (ctx.cr6.eq) goto loc_8246EB60;
55811: 	// lwz r10,4(r11)
55812: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
55813: 	// cmplwi cr6,r10,0
55814: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
55815: 	// beq cr6,0x8246eb60
55816: 	if (ctx.cr6.eq) goto loc_8246EB60;
55817: 	// li r6,60
55818: 	ctx.r6.s64 = 60;
55819: 	// addi r4,r11,12
55820: 	ctx.r4.s64 = ctx.r11.s64 + 12;
55821: 	// mr r3,r10
55822: 	ctx.r3.u64 = ctx.r10.u64;
55823: 	// bl 0x8246d8e8
55824: 	ctx.lr = 0x8246EB5C;
55825: 	sub_8246D8E8(ctx, base);
55826: 	// b 0x8246eb64
55827: 	goto loc_8246EB64;
55828: loc_8246EB60:
55829: 	// li r3,0
55830: 	ctx.r3.s64 = 0;
55831: loc_8246EB64:
55832: 	// cmplwi cr6,r3,0
55833: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
55834: 	// beq cr6,0x8246eb74
55835: 	if (ctx.cr6.eq) goto loc_8246EB74;
55836: 	// lha r11,34(r3)
55837: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 34));
55838: 	// b 0x8246eb78
55839: 	goto loc_8246EB78;
55840: loc_8246EB74:
55841: 	// li r11,0
55842: 	ctx.r11.s64 = 0;
55843: loc_8246EB78:
55844: 	// extsh r3,r11
55845: 	ctx.r3.s64 = ctx.r11.s16;
55846: 	// addi r1,r1,96
55847: 	ctx.r1.s64 = ctx.r1.s64 + 96;
55848: 	// lwz r12,-8(r1)
55849: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
55850: 	// mtlr r12
55851: 	ctx.lr = ctx.r12.u64;
55852: 	// blr 
55853: 	return;
55854: }
55855: 
CANDIDATE default/harmonyrecomp_recomp.21.cpp:55871 function=sub_8246EB90 : // lwz r11,-9836(r11)
--- CONTEXT 55856-55921 ---
55856: DEFINE_REX_FUNC(sub_8246EB90) {
55857: 	REX_FUNC_PROLOGUE();
55858: 	uint32_t ea{};
55859: 	// mflr r12
55860: 	ctx.r12.u64 = ctx.lr;
55861: 	// stw r12,-8(r1)
55862: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
55863: 	// stwu r1,-96(r1)
55864: 	ea = -96 + ctx.r1.u32;
55865: 	REX_STORE_U32(ea, ctx.r1.u32);
55866: 	ctx.r1.u32 = ea;
55867: 	// lis r11,-32110
55868: 	ctx.r11.s64 = -2104360960;
55869: 	// mr r5,r3
55870: 	ctx.r5.u64 = ctx.r3.u64;
55871: 	// lwz r11,-9836(r11)
55872: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
55873: 	// cmplwi cr6,r11,0
55874: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55875: 	// beq cr6,0x8246ebd0
55876: 	if (ctx.cr6.eq) goto loc_8246EBD0;
55877: 	// lwz r10,4(r11)
55878: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
55879: 	// cmplwi cr6,r10,0
55880: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
55881: 	// beq cr6,0x8246ebd0
55882: 	if (ctx.cr6.eq) goto loc_8246EBD0;
55883: 	// li r6,60
55884: 	ctx.r6.s64 = 60;
55885: 	// addi r4,r11,12
55886: 	ctx.r4.s64 = ctx.r11.s64 + 12;
55887: 	// mr r3,r10
55888: 	ctx.r3.u64 = ctx.r10.u64;
55889: 	// bl 0x8246d8e8
55890: 	ctx.lr = 0x8246EBCC;
55891: 	sub_8246D8E8(ctx, base);
55892: 	// b 0x8246ebd4
55893: 	goto loc_8246EBD4;
55894: loc_8246EBD0:
55895: 	// li r3,0
55896: 	ctx.r3.s64 = 0;
55897: loc_8246EBD4:
55898: 	// cmplwi cr6,r3,0
55899: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
55900: 	// beq cr6,0x8246ebe4
55901: 	if (ctx.cr6.eq) goto loc_8246EBE4;
55902: 	// lha r11,36(r3)
55903: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 36));
55904: 	// b 0x8246ebe8
55905: 	goto loc_8246EBE8;
55906: loc_8246EBE4:
55907: 	// li r11,0
55908: 	ctx.r11.s64 = 0;
55909: loc_8246EBE8:
55910: 	// extsh r3,r11
55911: 	ctx.r3.s64 = ctx.r11.s16;
55912: 	// addi r1,r1,96
55913: 	ctx.r1.s64 = ctx.r1.s64 + 96;
55914: 	// lwz r12,-8(r1)
55915: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
55916: 	// mtlr r12
55917: 	ctx.lr = ctx.r12.u64;
55918: 	// blr 
55919: 	return;
55920: }
55921: 
CANDIDATE default/harmonyrecomp_recomp.21.cpp:55937 function=sub_8246EC00 : // lwz r11,-9836(r11)
--- CONTEXT 55922-55987 ---
55922: DEFINE_REX_FUNC(sub_8246EC00) {
55923: 	REX_FUNC_PROLOGUE();
55924: 	uint32_t ea{};
55925: 	// mflr r12
55926: 	ctx.r12.u64 = ctx.lr;
55927: 	// stw r12,-8(r1)
55928: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
55929: 	// stwu r1,-96(r1)
55930: 	ea = -96 + ctx.r1.u32;
55931: 	REX_STORE_U32(ea, ctx.r1.u32);
55932: 	ctx.r1.u32 = ea;
55933: 	// lis r11,-32110
55934: 	ctx.r11.s64 = -2104360960;
55935: 	// mr r5,r3
55936: 	ctx.r5.u64 = ctx.r3.u64;
55937: 	// lwz r11,-9836(r11)
55938: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
55939: 	// cmplwi cr6,r11,0
55940: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
55941: 	// beq cr6,0x8246ec40
55942: 	if (ctx.cr6.eq) goto loc_8246EC40;
55943: 	// lwz r10,4(r11)
55944: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
55945: 	// cmplwi cr6,r10,0
55946: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
55947: 	// beq cr6,0x8246ec40
55948: 	if (ctx.cr6.eq) goto loc_8246EC40;
55949: 	// li r6,60
55950: 	ctx.r6.s64 = 60;
55951: 	// addi r4,r11,12
55952: 	ctx.r4.s64 = ctx.r11.s64 + 12;
55953: 	// mr r3,r10
55954: 	ctx.r3.u64 = ctx.r10.u64;
55955: 	// bl 0x8246d8e8
55956: 	ctx.lr = 0x8246EC3C;
55957: 	sub_8246D8E8(ctx, base);
55958: 	// b 0x8246ec44
55959: 	goto loc_8246EC44;
55960: loc_8246EC40:
55961: 	// li r3,0
55962: 	ctx.r3.s64 = 0;
55963: loc_8246EC44:
55964: 	// cmplwi cr6,r3,0
55965: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
55966: 	// beq cr6,0x8246ec54
55967: 	if (ctx.cr6.eq) goto loc_8246EC54;
55968: 	// lhz r11,42(r3)
55969: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 42);
55970: 	// b 0x8246ec58
55971: 	goto loc_8246EC58;
55972: loc_8246EC54:
55973: 	// li r11,0
55974: 	ctx.r11.s64 = 0;
55975: loc_8246EC58:
55976: 	// clrlwi r3,r11,16
55977: 	ctx.r3.u64 = ctx.r11.u32 & 0xFFFF;
55978: 	// addi r1,r1,96
55979: 	ctx.r1.s64 = ctx.r1.s64 + 96;
55980: 	// lwz r12,-8(r1)
55981: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
55982: 	// mtlr r12
55983: 	ctx.lr = ctx.r12.u64;
55984: 	// blr 
55985: 	return;
55986: }
55987: 
--- DEFINITION sub_8246ECD8 lines 56077-56169 ---
56077: DEFINE_REX_FUNC(sub_8246ECD8) {
56078: 	REX_FUNC_PROLOGUE();
56079: 	uint32_t ea{};
56080: 	// mflr r12
56081: 	ctx.r12.u64 = ctx.lr;
56082: 	// stw r12,-8(r1)
56083: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
56084: 	// std r31,-16(r1)
56085: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
56086: 	// stwu r1,-96(r1)
56087: 	ea = -96 + ctx.r1.u32;
56088: 	REX_STORE_U32(ea, ctx.r1.u32);
56089: 	ctx.r1.u32 = ea;
56090: 	// lis r31,-32110
56091: 	ctx.r31.s64 = -2104360960;
56092: 	// lwz r11,-9836(r31)
56093: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56094: 	// cmplwi cr6,r11,0
56095: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56096: 	// beq cr6,0x8246ed68
56097: 	if (ctx.cr6.eq) goto loc_8246ED68;
56098: 	// addi r3,r11,12
56099: 	ctx.r3.s64 = ctx.r11.s64 + 12;
56100: 	// bl 0x8246d3d0
56101: 	ctx.lr = 0x8246ED00;
56102: 	sub_8246D3D0(ctx, base);
56103: 	// lwz r11,-9836(r31)
56104: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56105: 	// lwz r10,28(r11)
56106: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
56107: 	// cmpwi cr6,r10,0
56108: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
56109: 	// ble cr6,0x8246ed44
56110: 	if (!ctx.cr6.gt) goto loc_8246ED44;
56111: 	// lwz r10,4(r11)
56112: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
56113: 	// addi r3,r11,4
56114: 	ctx.r3.s64 = ctx.r11.s64 + 4;
56115: 	// cmplwi cr6,r10,0
56116: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
56117: 	// beq cr6,0x8246ed44
56118: 	if (ctx.cr6.eq) goto loc_8246ED44;
56119: 	// bl 0x8246ce48
56120: 	ctx.lr = 0x8246ED24;
56121: 	sub_8246CE48(ctx, base);
56122: 	// lwz r11,-9836(r31)
56123: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56124: 	// cmplwi cr6,r11,0
56125: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56126: 	// beq cr6,0x8246ed44
56127: 	if (ctx.cr6.eq) goto loc_8246ED44;
56128: 	// lis r10,-32225
56129: 	ctx.r10.s64 = -2111897600;
56130: 	// addi r3,r11,4
56131: 	ctx.r3.s64 = ctx.r11.s64 + 4;
56132: 	// addi r4,r10,-26240
56133: 	ctx.r4.s64 = ctx.r10.s64 + -26240;
56134: 	// bl 0x8246cdb8
56135: 	ctx.lr = 0x8246ED40;
56136: 	sub_8246CDB8(ctx, base);
56137: 	// lwz r11,-9836(r31)
56138: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56139: loc_8246ED44:
56140: 	// li r10,0
56141: 	ctx.r10.s64 = 0;
56142: 	// stw r10,28(r11)
56143: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r10.u32);
56144: 	// stw r10,60(r11)
56145: 	REX_STORE_U32(ctx.r11.u32 + 60, ctx.r10.u32);
56146: 	// stw r10,64(r11)
56147: 	REX_STORE_U32(ctx.r11.u32 + 64, ctx.r10.u32);
56148: 	// stw r10,68(r11)
56149: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r10.u32);
56150: 	// stw r10,72(r11)
56151: 	REX_STORE_U32(ctx.r11.u32 + 72, ctx.r10.u32);
56152: 	// stw r10,76(r11)
56153: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r10.u32);
56154: 	// stw r10,80(r11)
56155: 	REX_STORE_U32(ctx.r11.u32 + 80, ctx.r10.u32);
56156: 	// stb r10,84(r11)
56157: 	REX_STORE_U8(ctx.r11.u32 + 84, ctx.r10.u8);
56158: loc_8246ED68:
56159: 	// addi r1,r1,96
56160: 	ctx.r1.s64 = ctx.r1.s64 + 96;
56161: 	// lwz r12,-8(r1)
56162: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
56163: 	// mtlr r12
56164: 	ctx.lr = ctx.r12.u64;
56165: 	// ld r31,-16(r1)
56166: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
56167: 	// blr 
56168: 	return;
56169: }
CANDIDATE default/harmonyrecomp_recomp.21.cpp:56092 function=sub_8246ECD8 : // lwz r11,-9836(r31)
--- CONTEXT 56077-56142 ---
56077: DEFINE_REX_FUNC(sub_8246ECD8) {
56078: 	REX_FUNC_PROLOGUE();
56079: 	uint32_t ea{};
56080: 	// mflr r12
56081: 	ctx.r12.u64 = ctx.lr;
56082: 	// stw r12,-8(r1)
56083: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
56084: 	// std r31,-16(r1)
56085: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
56086: 	// stwu r1,-96(r1)
56087: 	ea = -96 + ctx.r1.u32;
56088: 	REX_STORE_U32(ea, ctx.r1.u32);
56089: 	ctx.r1.u32 = ea;
56090: 	// lis r31,-32110
56091: 	ctx.r31.s64 = -2104360960;
56092: 	// lwz r11,-9836(r31)
56093: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56094: 	// cmplwi cr6,r11,0
56095: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56096: 	// beq cr6,0x8246ed68
56097: 	if (ctx.cr6.eq) goto loc_8246ED68;
56098: 	// addi r3,r11,12
56099: 	ctx.r3.s64 = ctx.r11.s64 + 12;
56100: 	// bl 0x8246d3d0
56101: 	ctx.lr = 0x8246ED00;
56102: 	sub_8246D3D0(ctx, base);
56103: 	// lwz r11,-9836(r31)
56104: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56105: 	// lwz r10,28(r11)
56106: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
56107: 	// cmpwi cr6,r10,0
56108: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
56109: 	// ble cr6,0x8246ed44
56110: 	if (!ctx.cr6.gt) goto loc_8246ED44;
56111: 	// lwz r10,4(r11)
56112: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
56113: 	// addi r3,r11,4
56114: 	ctx.r3.s64 = ctx.r11.s64 + 4;
56115: 	// cmplwi cr6,r10,0
56116: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
56117: 	// beq cr6,0x8246ed44
56118: 	if (ctx.cr6.eq) goto loc_8246ED44;
56119: 	// bl 0x8246ce48
56120: 	ctx.lr = 0x8246ED24;
56121: 	sub_8246CE48(ctx, base);
56122: 	// lwz r11,-9836(r31)
56123: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56124: 	// cmplwi cr6,r11,0
56125: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56126: 	// beq cr6,0x8246ed44
56127: 	if (ctx.cr6.eq) goto loc_8246ED44;
56128: 	// lis r10,-32225
56129: 	ctx.r10.s64 = -2111897600;
56130: 	// addi r3,r11,4
56131: 	ctx.r3.s64 = ctx.r11.s64 + 4;
56132: 	// addi r4,r10,-26240
56133: 	ctx.r4.s64 = ctx.r10.s64 + -26240;
56134: 	// bl 0x8246cdb8
56135: 	ctx.lr = 0x8246ED40;
56136: 	sub_8246CDB8(ctx, base);
56137: 	// lwz r11,-9836(r31)
56138: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56139: loc_8246ED44:
56140: 	// li r10,0
56141: 	ctx.r10.s64 = 0;
56142: 	// stw r10,28(r11)
CANDIDATE default/harmonyrecomp_recomp.21.cpp:56103 function=sub_8246ECD8 : // lwz r11,-9836(r31)
--- CONTEXT 56077-56153 ---
56077: DEFINE_REX_FUNC(sub_8246ECD8) {
56078: 	REX_FUNC_PROLOGUE();
56079: 	uint32_t ea{};
56080: 	// mflr r12
56081: 	ctx.r12.u64 = ctx.lr;
56082: 	// stw r12,-8(r1)
56083: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
56084: 	// std r31,-16(r1)
56085: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
56086: 	// stwu r1,-96(r1)
56087: 	ea = -96 + ctx.r1.u32;
56088: 	REX_STORE_U32(ea, ctx.r1.u32);
56089: 	ctx.r1.u32 = ea;
56090: 	// lis r31,-32110
56091: 	ctx.r31.s64 = -2104360960;
56092: 	// lwz r11,-9836(r31)
56093: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56094: 	// cmplwi cr6,r11,0
56095: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56096: 	// beq cr6,0x8246ed68
56097: 	if (ctx.cr6.eq) goto loc_8246ED68;
56098: 	// addi r3,r11,12
56099: 	ctx.r3.s64 = ctx.r11.s64 + 12;
56100: 	// bl 0x8246d3d0
56101: 	ctx.lr = 0x8246ED00;
56102: 	sub_8246D3D0(ctx, base);
56103: 	// lwz r11,-9836(r31)
56104: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56105: 	// lwz r10,28(r11)
56106: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
56107: 	// cmpwi cr6,r10,0
56108: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
56109: 	// ble cr6,0x8246ed44
56110: 	if (!ctx.cr6.gt) goto loc_8246ED44;
56111: 	// lwz r10,4(r11)
56112: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
56113: 	// addi r3,r11,4
56114: 	ctx.r3.s64 = ctx.r11.s64 + 4;
56115: 	// cmplwi cr6,r10,0
56116: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
56117: 	// beq cr6,0x8246ed44
56118: 	if (ctx.cr6.eq) goto loc_8246ED44;
56119: 	// bl 0x8246ce48
56120: 	ctx.lr = 0x8246ED24;
56121: 	sub_8246CE48(ctx, base);
56122: 	// lwz r11,-9836(r31)
56123: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56124: 	// cmplwi cr6,r11,0
56125: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56126: 	// beq cr6,0x8246ed44
56127: 	if (ctx.cr6.eq) goto loc_8246ED44;
56128: 	// lis r10,-32225
56129: 	ctx.r10.s64 = -2111897600;
56130: 	// addi r3,r11,4
56131: 	ctx.r3.s64 = ctx.r11.s64 + 4;
56132: 	// addi r4,r10,-26240
56133: 	ctx.r4.s64 = ctx.r10.s64 + -26240;
56134: 	// bl 0x8246cdb8
56135: 	ctx.lr = 0x8246ED40;
56136: 	sub_8246CDB8(ctx, base);
56137: 	// lwz r11,-9836(r31)
56138: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56139: loc_8246ED44:
56140: 	// li r10,0
56141: 	ctx.r10.s64 = 0;
56142: 	// stw r10,28(r11)
56143: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r10.u32);
56144: 	// stw r10,60(r11)
56145: 	REX_STORE_U32(ctx.r11.u32 + 60, ctx.r10.u32);
56146: 	// stw r10,64(r11)
56147: 	REX_STORE_U32(ctx.r11.u32 + 64, ctx.r10.u32);
56148: 	// stw r10,68(r11)
56149: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r10.u32);
56150: 	// stw r10,72(r11)
56151: 	REX_STORE_U32(ctx.r11.u32 + 72, ctx.r10.u32);
56152: 	// stw r10,76(r11)
56153: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r10.u32);
CANDIDATE default/harmonyrecomp_recomp.21.cpp:56122 function=sub_8246ECD8 : // lwz r11,-9836(r31)
--- CONTEXT 56094-56172 ---
56094: 	// cmplwi cr6,r11,0
56095: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56096: 	// beq cr6,0x8246ed68
56097: 	if (ctx.cr6.eq) goto loc_8246ED68;
56098: 	// addi r3,r11,12
56099: 	ctx.r3.s64 = ctx.r11.s64 + 12;
56100: 	// bl 0x8246d3d0
56101: 	ctx.lr = 0x8246ED00;
56102: 	sub_8246D3D0(ctx, base);
56103: 	// lwz r11,-9836(r31)
56104: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56105: 	// lwz r10,28(r11)
56106: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
56107: 	// cmpwi cr6,r10,0
56108: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
56109: 	// ble cr6,0x8246ed44
56110: 	if (!ctx.cr6.gt) goto loc_8246ED44;
56111: 	// lwz r10,4(r11)
56112: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
56113: 	// addi r3,r11,4
56114: 	ctx.r3.s64 = ctx.r11.s64 + 4;
56115: 	// cmplwi cr6,r10,0
56116: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
56117: 	// beq cr6,0x8246ed44
56118: 	if (ctx.cr6.eq) goto loc_8246ED44;
56119: 	// bl 0x8246ce48
56120: 	ctx.lr = 0x8246ED24;
56121: 	sub_8246CE48(ctx, base);
56122: 	// lwz r11,-9836(r31)
56123: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56124: 	// cmplwi cr6,r11,0
56125: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56126: 	// beq cr6,0x8246ed44
56127: 	if (ctx.cr6.eq) goto loc_8246ED44;
56128: 	// lis r10,-32225
56129: 	ctx.r10.s64 = -2111897600;
56130: 	// addi r3,r11,4
56131: 	ctx.r3.s64 = ctx.r11.s64 + 4;
56132: 	// addi r4,r10,-26240
56133: 	ctx.r4.s64 = ctx.r10.s64 + -26240;
56134: 	// bl 0x8246cdb8
56135: 	ctx.lr = 0x8246ED40;
56136: 	sub_8246CDB8(ctx, base);
56137: 	// lwz r11,-9836(r31)
56138: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56139: loc_8246ED44:
56140: 	// li r10,0
56141: 	ctx.r10.s64 = 0;
56142: 	// stw r10,28(r11)
56143: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r10.u32);
56144: 	// stw r10,60(r11)
56145: 	REX_STORE_U32(ctx.r11.u32 + 60, ctx.r10.u32);
56146: 	// stw r10,64(r11)
56147: 	REX_STORE_U32(ctx.r11.u32 + 64, ctx.r10.u32);
56148: 	// stw r10,68(r11)
56149: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r10.u32);
56150: 	// stw r10,72(r11)
56151: 	REX_STORE_U32(ctx.r11.u32 + 72, ctx.r10.u32);
56152: 	// stw r10,76(r11)
56153: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r10.u32);
56154: 	// stw r10,80(r11)
56155: 	REX_STORE_U32(ctx.r11.u32 + 80, ctx.r10.u32);
56156: 	// stb r10,84(r11)
56157: 	REX_STORE_U8(ctx.r11.u32 + 84, ctx.r10.u8);
56158: loc_8246ED68:
56159: 	// addi r1,r1,96
56160: 	ctx.r1.s64 = ctx.r1.s64 + 96;
56161: 	// lwz r12,-8(r1)
56162: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
56163: 	// mtlr r12
56164: 	ctx.lr = ctx.r12.u64;
56165: 	// ld r31,-16(r1)
56166: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
56167: 	// blr 
56168: 	return;
56169: }
56170: 
56171: DEFINE_REX_FUNC(sub_8246ED80) {
56172: 	REX_FUNC_PROLOGUE();
CANDIDATE default/harmonyrecomp_recomp.21.cpp:56137 function=sub_8246ECD8 : // lwz r11,-9836(r31)
--- CONTEXT 56109-56187 ---
56109: 	// ble cr6,0x8246ed44
56110: 	if (!ctx.cr6.gt) goto loc_8246ED44;
56111: 	// lwz r10,4(r11)
56112: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
56113: 	// addi r3,r11,4
56114: 	ctx.r3.s64 = ctx.r11.s64 + 4;
56115: 	// cmplwi cr6,r10,0
56116: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
56117: 	// beq cr6,0x8246ed44
56118: 	if (ctx.cr6.eq) goto loc_8246ED44;
56119: 	// bl 0x8246ce48
56120: 	ctx.lr = 0x8246ED24;
56121: 	sub_8246CE48(ctx, base);
56122: 	// lwz r11,-9836(r31)
56123: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56124: 	// cmplwi cr6,r11,0
56125: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56126: 	// beq cr6,0x8246ed44
56127: 	if (ctx.cr6.eq) goto loc_8246ED44;
56128: 	// lis r10,-32225
56129: 	ctx.r10.s64 = -2111897600;
56130: 	// addi r3,r11,4
56131: 	ctx.r3.s64 = ctx.r11.s64 + 4;
56132: 	// addi r4,r10,-26240
56133: 	ctx.r4.s64 = ctx.r10.s64 + -26240;
56134: 	// bl 0x8246cdb8
56135: 	ctx.lr = 0x8246ED40;
56136: 	sub_8246CDB8(ctx, base);
56137: 	// lwz r11,-9836(r31)
56138: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9836);
56139: loc_8246ED44:
56140: 	// li r10,0
56141: 	ctx.r10.s64 = 0;
56142: 	// stw r10,28(r11)
56143: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r10.u32);
56144: 	// stw r10,60(r11)
56145: 	REX_STORE_U32(ctx.r11.u32 + 60, ctx.r10.u32);
56146: 	// stw r10,64(r11)
56147: 	REX_STORE_U32(ctx.r11.u32 + 64, ctx.r10.u32);
56148: 	// stw r10,68(r11)
56149: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r10.u32);
56150: 	// stw r10,72(r11)
56151: 	REX_STORE_U32(ctx.r11.u32 + 72, ctx.r10.u32);
56152: 	// stw r10,76(r11)
56153: 	REX_STORE_U32(ctx.r11.u32 + 76, ctx.r10.u32);
56154: 	// stw r10,80(r11)
56155: 	REX_STORE_U32(ctx.r11.u32 + 80, ctx.r10.u32);
56156: 	// stb r10,84(r11)
56157: 	REX_STORE_U8(ctx.r11.u32 + 84, ctx.r10.u8);
56158: loc_8246ED68:
56159: 	// addi r1,r1,96
56160: 	ctx.r1.s64 = ctx.r1.s64 + 96;
56161: 	// lwz r12,-8(r1)
56162: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
56163: 	// mtlr r12
56164: 	ctx.lr = ctx.r12.u64;
56165: 	// ld r31,-16(r1)
56166: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
56167: 	// blr 
56168: 	return;
56169: }
56170: 
56171: DEFINE_REX_FUNC(sub_8246ED80) {
56172: 	REX_FUNC_PROLOGUE();
56173: 	uint32_t ea{};
56174: 	// mflr r12
56175: 	ctx.r12.u64 = ctx.lr;
56176: 	// stw r12,-8(r1)
56177: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
56178: 	// stwu r1,-96(r1)
56179: 	ea = -96 + ctx.r1.u32;
56180: 	REX_STORE_U32(ea, ctx.r1.u32);
56181: 	ctx.r1.u32 = ea;
56182: 	// bl 0x8246ccf8
56183: 	ctx.lr = 0x8246ED90;
56184: 	sub_8246CCF8(ctx, base);
56185: 	// lis r11,-32110
56186: 	ctx.r11.s64 = -2104360960;
56187: 	// li r10,0

=== SOURCE default/harmonyrecomp_recomp.22.cpp SHA-256 BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47 ===

=== SOURCE default/harmonyrecomp_recomp.23.cpp SHA-256 10336D17D151424734569634069E2394C39C29A32082C4F431D05F5188395A01 ===

=== SOURCE default/harmonyrecomp_recomp.24.cpp SHA-256 77D5729CDEBDDCF9014B588F00D8AC3AE2872177493810705BC6D20EF83E92A8 ===

=== SOURCE default/harmonyrecomp_recomp.25.cpp SHA-256 6BE654A41D2AF5276A4102B0DDA38A84C8052F772AC3E55A402D4A06BB9B910B ===

=== SOURCE default/harmonyrecomp_recomp.26.cpp SHA-256 57896275D0397B4FC9EFC493A3616FDE91BFD5D8078950620A88121BFB1A1FE9 ===

=== SOURCE default/harmonyrecomp_recomp.27.cpp SHA-256 4B3C94D063EEBB48C1DDC3D275192169E3BBEBA42FEBDF8F39D2438AF4119826 ===

=== SOURCE default/harmonyrecomp_recomp.28.cpp SHA-256 9F5D516E08F3628C3B21F34AC56AC2293B76DA19723FAF4D2048A7252CD49578 ===

=== SOURCE default/harmonyrecomp_recomp.29.cpp SHA-256 7846C0A84FE5A2DB245042414CA2E2F54D325B9D8F2E63EEEDD087DD68828688 ===
CANDIDATE default/harmonyrecomp_recomp.29.cpp:38285 function=sub_82533088 : // lwz r11,-9836(r11)
--- CONTEXT 38257-38335 ---
38257: 	// mr r5,r30
38258: 	ctx.r5.u64 = ctx.r30.u64;
38259: 	// addi r4,r11,12
38260: 	ctx.r4.s64 = ctx.r11.s64 + 12;
38261: 	// bl 0x8246d8e8
38262: 	ctx.lr = 0x82533164;
38263: 	sub_8246D8E8(ctx, base);
38264: 	// b 0x8253316c
38265: 	goto loc_8253316C;
38266: loc_82533168:
38267: 	// li r3,0
38268: 	ctx.r3.s64 = 0;
38269: loc_8253316C:
38270: 	// cmplwi cr6,r3,0
38271: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
38272: 	// beq cr6,0x8253322c
38273: 	if (ctx.cr6.eq) goto loc_8253322C;
38274: 	// lwz r3,4(r3)
38275: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 4);
38276: 	// b 0x825332ec
38277: 	goto loc_825332EC;
38278: loc_8253317C:
38279: 	// cmpwi cr6,r28,0
38280: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, 0, ctx.xer);
38281: 	// bne cr6,0x825331c8
38282: 	if (!ctx.cr6.eq) goto loc_825331C8;
38283: 	// lis r11,-32110
38284: 	ctx.r11.s64 = -2104360960;
38285: 	// lwz r11,-9836(r11)
38286: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
38287: 	// cmplwi cr6,r11,0
38288: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
38289: 	// beq cr6,0x825331b4
38290: 	if (ctx.cr6.eq) goto loc_825331B4;
38291: 	// lwz r3,4(r11)
38292: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
38293: 	// cmplwi cr6,r3,0
38294: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
38295: 	// beq cr6,0x825331b4
38296: 	if (ctx.cr6.eq) goto loc_825331B4;
38297: 	// li r6,60
38298: 	ctx.r6.s64 = 60;
38299: 	// mr r5,r30
38300: 	ctx.r5.u64 = ctx.r30.u64;
38301: 	// addi r4,r11,12
38302: 	ctx.r4.s64 = ctx.r11.s64 + 12;
38303: 	// bl 0x8246d8e8
38304: 	ctx.lr = 0x825331B0;
38305: 	sub_8246D8E8(ctx, base);
38306: 	// b 0x825331b8
38307: 	goto loc_825331B8;
38308: loc_825331B4:
38309: 	// li r3,0
38310: 	ctx.r3.s64 = 0;
38311: loc_825331B8:
38312: 	// cmplwi cr6,r3,0
38313: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
38314: 	// beq cr6,0x8253322c
38315: 	if (ctx.cr6.eq) goto loc_8253322C;
38316: 	// lhz r3,18(r3)
38317: 	ctx.r3.u64 = REX_LOAD_U16(ctx.r3.u32 + 18);
38318: 	// b 0x825332ec
38319: 	goto loc_825332EC;
38320: loc_825331C8:
38321: 	// cmpwi cr6,r28,2
38322: 	ctx.cr6.compare<int32_t>(ctx.r28.s32, 2, ctx.xer);
38323: 	// bne cr6,0x825331e8
38324: 	if (!ctx.cr6.eq) goto loc_825331E8;
38325: 	// mr r3,r30
38326: 	ctx.r3.u64 = ctx.r30.u64;
38327: 	// bl 0x8246e3b0
38328: 	ctx.lr = 0x825331D8;
38329: 	sub_8246E3B0(ctx, base);
38330: loc_825331D8:
38331: 	// cmplwi r3,0
38332: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
38333: 	// beq 0x8253322c
38334: 	if (ctx.cr0.eq) goto loc_8253322C;
38335: loc_825331E0:
CANDIDATE default/harmonyrecomp_recomp.29.cpp:38723 function=sub_82533418 : // lwz r11,-9836(r11)
--- CONTEXT 38695-38773 ---
38695: 	ctx.lr = 0x82533460;
38696: 	sub_8246D8E8(ctx, base);
38697: 	// b 0x82533468
38698: 	goto loc_82533468;
38699: loc_82533464:
38700: 	// li r3,0
38701: 	ctx.r3.s64 = 0;
38702: loc_82533468:
38703: 	// cmplwi cr6,r3,0
38704: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
38705: 	// beq cr6,0x82533478
38706: 	if (ctx.cr6.eq) goto loc_82533478;
38707: 	// lha r11,8(r3)
38708: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 8));
38709: 	// b 0x825335f0
38710: 	goto loc_825335F0;
38711: loc_82533478:
38712: 	// li r11,0
38713: 	ctx.r11.s64 = 0;
38714: 	// b 0x825335f0
38715: 	goto loc_825335F0;
38716: loc_82533480:
38717: 	// cmpwi cr6,r10,0
38718: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
38719: 	// bne cr6,0x825334c8
38720: 	if (!ctx.cr6.eq) goto loc_825334C8;
38721: 	// lis r11,-32110
38722: 	ctx.r11.s64 = -2104360960;
38723: 	// lwz r11,-9836(r11)
38724: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
38725: 	// cmplwi cr6,r11,0
38726: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
38727: 	// beq cr6,0x825334b4
38728: 	if (ctx.cr6.eq) goto loc_825334B4;
38729: 	// lwz r3,4(r11)
38730: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
38731: 	// cmplwi cr6,r3,0
38732: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
38733: 	// beq cr6,0x825334b4
38734: 	if (ctx.cr6.eq) goto loc_825334B4;
38735: 	// li r6,60
38736: 	ctx.r6.s64 = 60;
38737: 	// addi r4,r11,12
38738: 	ctx.r4.s64 = ctx.r11.s64 + 12;
38739: 	// bl 0x8246d8e8
38740: 	ctx.lr = 0x825334B0;
38741: 	sub_8246D8E8(ctx, base);
38742: 	// b 0x825334b8
38743: 	goto loc_825334B8;
38744: loc_825334B4:
38745: 	// li r3,0
38746: 	ctx.r3.s64 = 0;
38747: loc_825334B8:
38748: 	// cmplwi cr6,r3,0
38749: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
38750: 	// beq cr6,0x825335b0
38751: 	if (ctx.cr6.eq) goto loc_825335B0;
38752: 	// lha r11,16(r3)
38753: 	ctx.r11.s64 = int16_t(REX_LOAD_U16(ctx.r3.u32 + 16));
38754: 	// b 0x825335b4
38755: 	goto loc_825335B4;
38756: loc_825334C8:
38757: 	// cmpwi cr6,r10,2
38758: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 2, ctx.xer);
38759: 	// bne cr6,0x825334dc
38760: 	if (!ctx.cr6.eq) goto loc_825334DC;
38761: 	// mr r3,r5
38762: 	ctx.r3.u64 = ctx.r5.u64;
38763: 	// bl 0x8246e3b0
38764: 	ctx.lr = 0x825334D8;
38765: 	sub_8246E3B0(ctx, base);
38766: 	// b 0x825335cc
38767: 	goto loc_825335CC;
38768: loc_825334DC:
38769: 	// cmpwi cr6,r10,3
38770: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 3, ctx.xer);
38771: 	// bne cr6,0x82533508
38772: 	if (!ctx.cr6.eq) goto loc_82533508;
38773: 	// lis r11,-32110
CANDIDATE default/harmonyrecomp_recomp.29.cpp:40018 function=sub_82533C60 : // lwz r11,-9836(r11)
--- CONTEXT 39990-40068 ---
39990: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
39991: 	// lfd f0,80(r1)
39992: 	ctx.fpscr.disableFlushMode();
39993: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
39994: loc_82533CD8:
39995: 	// fcfid f13,f0
39996: 	ctx.fpscr.disableFlushMode();
39997: 	ctx.f13.f64 = double(ctx.f0.s64);
39998: loc_82533CDC:
39999: 	// frsp f13,f13
40000: 	ctx.fpscr.disableFlushMode();
40001: 	ctx.f13.f64 = double(float(ctx.f13.f64));
40002: 	// lis r10,-32227
40003: 	ctx.r10.s64 = -2112028672;
40004: 	// lfs f0,18504(r10)
40005: 	temp.u32 = REX_LOAD_U32(ctx.r10.u32 + 18504);
40006: 	ctx.f0.f64 = double(temp.f32);
40007: 	// fmuls f31,f13,f0
40008: 	ctx.f31.f64 = double(float(ctx.f13.f64 * ctx.f0.f64));
40009: 	// b 0x82533f84
40010: 	goto loc_82533F84;
40011: loc_82533CF0:
40012: 	// cmpwi cr6,r11,0
40013: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
40014: 	// bne cr6,0x82533d48
40015: 	if (!ctx.cr6.eq) goto loc_82533D48;
40016: 	// lis r11,-32110
40017: 	ctx.r11.s64 = -2104360960;
40018: 	// lwz r11,-9836(r11)
40019: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9836);
40020: 	// cmplwi cr6,r11,0
40021: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
40022: 	// beq cr6,0x82533d28
40023: 	if (ctx.cr6.eq) goto loc_82533D28;
40024: 	// lwz r3,4(r11)
40025: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
40026: 	// cmplwi cr6,r3,0
40027: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
40028: 	// beq cr6,0x82533d28
40029: 	if (ctx.cr6.eq) goto loc_82533D28;
40030: 	// li r6,60
40031: 	ctx.r6.s64 = 60;
40032: 	// mr r5,r31
40033: 	ctx.r5.u64 = ctx.r31.u64;
40034: 	// addi r4,r11,12
40035: 	ctx.r4.s64 = ctx.r11.s64 + 12;
40036: 	// bl 0x8246d8e8
40037: 	ctx.lr = 0x82533D24;
40038: 	sub_8246D8E8(ctx, base);
40039: 	// b 0x82533d2c
40040: 	goto loc_82533D2C;
40041: loc_82533D28:
40042: 	// li r3,0
40043: 	ctx.r3.s64 = 0;
40044: loc_82533D2C:
40045: 	// cmplwi cr6,r3,0
40046: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
40047: 	// beq cr6,0x82533f84
40048: 	if (ctx.cr6.eq) goto loc_82533F84;
40049: 	// lhz r11,46(r3)
40050: 	ctx.r11.u64 = REX_LOAD_U16(ctx.r3.u32 + 46);
40051: 	// extsw r11,r11
40052: 	ctx.r11.s64 = ctx.r11.s32;
40053: 	// std r11,80(r1)
40054: 	REX_STORE_U64(ctx.r1.u32 + 80, ctx.r11.u64);
40055: 	// lfd f0,80(r1)
40056: 	ctx.fpscr.disableFlushMode();
40057: 	ctx.f0.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
40058: 	// b 0x82533cd8
40059: 	goto loc_82533CD8;
40060: loc_82533D48:
40061: 	// cmpwi cr6,r11,2
40062: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
40063: 	// bne cr6,0x82533d74
40064: 	if (!ctx.cr6.eq) goto loc_82533D74;
40065: 	// mr r3,r31
40066: 	ctx.r3.u64 = ctx.r31.u64;
40067: 	// bl 0x8246e3b0
40068: 	ctx.lr = 0x82533D58;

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
CANDIDATE default/harmonyrecomp_recomp.54.cpp:4133 function=sub_827B9F08 : // addi r11,r5,-26208
--- CONTEXT 4105-4183 ---
4105: 	// lis r9,-32132
4106: 	ctx.r9.s64 = -2105802752;
4107: 	// lis r8,-32132
4108: 	ctx.r8.s64 = -2105802752;
4109: 	// stw r11,0(r3)
4110: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
4111: 	// addi r10,r10,-26720
4112: 	ctx.r10.s64 = ctx.r10.s64 + -26720;
4113: 	// addi r9,r9,-29688
4114: 	ctx.r9.s64 = ctx.r9.s64 + -29688;
4115: 	// addi r11,r8,-29552
4116: 	ctx.r11.s64 = ctx.r8.s64 + -29552;
4117: 	// stw r10,4(r3)
4118: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r10.u32);
4119: 	// lis r7,-32132
4120: 	ctx.r7.s64 = -2105802752;
4121: 	// stw r9,8(r3)
4122: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r9.u32);
4123: 	// lis r6,-32132
4124: 	ctx.r6.s64 = -2105802752;
4125: 	// stw r11,12(r3)
4126: 	REX_STORE_U32(ctx.r3.u32 + 12, ctx.r11.u32);
4127: 	// lis r5,-32132
4128: 	ctx.r5.s64 = -2105802752;
4129: 	// addi r10,r7,-29440
4130: 	ctx.r10.s64 = ctx.r7.s64 + -29440;
4131: 	// addi r9,r6,-26320
4132: 	ctx.r9.s64 = ctx.r6.s64 + -26320;
4133: 	// addi r11,r5,-26208
4134: 	ctx.r11.s64 = ctx.r5.s64 + -26208;
4135: 	// stw r10,16(r3)
4136: 	REX_STORE_U32(ctx.r3.u32 + 16, ctx.r10.u32);
4137: 	// lis r4,-32132
4138: 	ctx.r4.s64 = -2105802752;
4139: 	// stw r9,20(r3)
4140: 	REX_STORE_U32(ctx.r3.u32 + 20, ctx.r9.u32);
4141: 	// lis r31,-32132
4142: 	ctx.r31.s64 = -2105802752;
4143: 	// stw r11,24(r3)
4144: 	REX_STORE_U32(ctx.r3.u32 + 24, ctx.r11.u32);
4145: 	// lis r30,-32132
4146: 	ctx.r30.s64 = -2105802752;
4147: 	// addi r10,r4,-29328
4148: 	ctx.r10.s64 = ctx.r4.s64 + -29328;
4149: 	// addi r9,r31,-29288
4150: 	ctx.r9.s64 = ctx.r31.s64 + -29288;
4151: 	// addi r11,r30,-29128
4152: 	ctx.r11.s64 = ctx.r30.s64 + -29128;
4153: 	// stw r10,28(r3)
4154: 	REX_STORE_U32(ctx.r3.u32 + 28, ctx.r10.u32);
4155: 	// lis r29,-32132
4156: 	ctx.r29.s64 = -2105802752;
4157: 	// stw r9,32(r3)
4158: 	REX_STORE_U32(ctx.r3.u32 + 32, ctx.r9.u32);
4159: 	// lis r28,-32132
4160: 	ctx.r28.s64 = -2105802752;
4161: 	// stw r11,36(r3)
4162: 	REX_STORE_U32(ctx.r3.u32 + 36, ctx.r11.u32);
4163: 	// lis r27,-32132
4164: 	ctx.r27.s64 = -2105802752;
4165: 	// addi r10,r29,-26096
4166: 	ctx.r10.s64 = ctx.r29.s64 + -26096;
4167: 	// addi r9,r28,-25832
4168: 	ctx.r9.s64 = ctx.r28.s64 + -25832;
4169: 	// addi r11,r27,-25736
4170: 	ctx.r11.s64 = ctx.r27.s64 + -25736;
4171: 	// stw r10,40(r3)
4172: 	REX_STORE_U32(ctx.r3.u32 + 40, ctx.r10.u32);
4173: 	// lis r26,-32132
4174: 	ctx.r26.s64 = -2105802752;
4175: 	// stw r9,44(r3)
4176: 	REX_STORE_U32(ctx.r3.u32 + 44, ctx.r9.u32);
4177: 	// lis r25,-32132
4178: 	ctx.r25.s64 = -2105802752;
4179: 	// stw r11,48(r3)
4180: 	REX_STORE_U32(ctx.r3.u32 + 48, ctx.r11.u32);
4181: 	// lis r24,-32132
4182: 	ctx.r24.s64 = -2105802752;
4183: 	// addi r10,r26,-29056

=== SOURCE default/harmonyrecomp_recomp.55.cpp SHA-256 7C5CEC90D3B5201819C55E2A472B7B9C684BEE5B1F9344F652F2F65F5148D17B ===

=== SOURCE default/harmonyrecomp_recomp.56.cpp SHA-256 92E1432DFC643D63EB24063741E4022D726FC4E15BBB3F78E0B399CC935826B7 ===

=== SOURCE default/harmonyrecomp_recomp.57.cpp SHA-256 3C31E9F43E931AFA0D4BCA9D50C3F0C3B58BD9E41553074511C846FB6C6A7DC8 ===

=== SOURCE default/harmonyrecomp_recomp.58.cpp SHA-256 12F12C3B6C5C095D48018ACBBCFC9261B94C86E0515673CA4E92998DBE38028C ===

=== SOURCE default/harmonyrecomp_recomp.59.cpp SHA-256 6803E94086EFFA9FE635A52589AA17980DF9A4338AC2B3B14D4BC376E1CD6C50 ===

=== SOURCE default/harmonyrecomp_recomp.6.cpp SHA-256 8650C6DA97E4DAAF39A62BB539F006CFEC6D1546F272A276FCAE49E8FC1F7569 ===
CANDIDATE default/harmonyrecomp_recomp.6.cpp:37159 function=sub_822CFF10 : // addi r11,r8,-26208
--- CONTEXT 37131-37209 ---
37131: 	// lis r11,-32224
37132: 	ctx.r11.s64 = -2111832064;
37133: 	// addi r4,r1,128
37134: 	ctx.r4.s64 = ctx.r1.s64 + 128;
37135: 	// addi r11,r11,-26192
37136: 	ctx.r11.s64 = ctx.r11.s64 + -26192;
37137: 	// addi r3,r1,160
37138: 	ctx.r3.s64 = ctx.r1.s64 + 160;
37139: 	// lvx128 v61,r0,r11
37140: 	ea = (ctx.r11.u32) & ~0xF;
37141: 	simde_mm_store_si128((simde__m128i*)ctx.v61.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
37142: 	// bl 0x82454930
37143: 	ctx.lr = 0x822D05C8;
37144: 	sub_82454930(ctx, base);
37145: 	// addis r7,r31,1
37146: 	ctx.r7.s64 = ctx.r31.s64 + 65536;
37147: 	// ld r11,0(r3)
37148: 	ctx.r11.u64 = REX_LOAD_U64(ctx.r3.u32 + 0);
37149: 	// lis r8,-32224
37150: 	ctx.r8.s64 = -2111832064;
37151: 	// addi r7,r7,-3136
37152: 	ctx.r7.s64 = ctx.r7.s64 + -3136;
37153: 	// addi r10,r1,112
37154: 	ctx.r10.s64 = ctx.r1.s64 + 112;
37155: 	// addi r29,r1,112
37156: 	ctx.r29.s64 = ctx.r1.s64 + 112;
37157: 	// std r11,144(r1)
37158: 	REX_STORE_U64(ctx.r1.u32 + 144, ctx.r11.u64);
37159: 	// addi r11,r8,-26208
37160: 	ctx.r11.s64 = ctx.r8.s64 + -26208;
37161: 	// addi r8,r1,112
37162: 	ctx.r8.s64 = ctx.r1.s64 + 112;
37163: 	// lfs f0,144(r1)
37164: 	ctx.fpscr.disableFlushMode();
37165: 	temp.u32 = REX_LOAD_U32(ctx.r1.u32 + 144);
37166: 	ctx.f0.f64 = double(temp.f32);
37167: 	// addi r27,r1,112
37168: 	ctx.r27.s64 = ctx.r1.s64 + 112;
37169: 	// lfs f12,0(r7)
37170: 	temp.u32 = REX_LOAD_U32(ctx.r7.u32 + 0);
37171: 	ctx.f12.f64 = double(temp.f32);
37172: 	// stfs f12,112(r1)
37173: 	temp.f32 = float(ctx.f12.f64);
37174: 	REX_STORE_U32(ctx.r1.u32 + 112, temp.u32);
37175: 	// addi r9,r1,80
37176: 	ctx.r9.s64 = ctx.r1.s64 + 80;
37177: 	// stfs f12,116(r1)
37178: 	temp.f32 = float(ctx.f12.f64);
37179: 	REX_STORE_U32(ctx.r1.u32 + 116, temp.u32);
37180: 	// addi r6,r1,80
37181: 	ctx.r6.s64 = ctx.r1.s64 + 80;
37182: 	// stfs f12,124(r1)
37183: 	temp.f32 = float(ctx.f12.f64);
37184: 	REX_STORE_U32(ctx.r1.u32 + 124, temp.u32);
37185: 	// addi r5,r1,80
37186: 	ctx.r5.s64 = ctx.r1.s64 + 80;
37187: 	// stfs f12,120(r1)
37188: 	temp.f32 = float(ctx.f12.f64);
37189: 	REX_STORE_U32(ctx.r1.u32 + 120, temp.u32);
37190: 	// addi r25,r1,80
37191: 	ctx.r25.s64 = ctx.r1.s64 + 80;
37192: 	// lfs f11,4(r7)
37193: 	temp.u32 = REX_LOAD_U32(ctx.r7.u32 + 4);
37194: 	ctx.f11.f64 = double(temp.f32);
37195: 	// addi r26,r1,144
37196: 	ctx.r26.s64 = ctx.r1.s64 + 144;
37197: 	// stfs f11,92(r1)
37198: 	temp.f32 = float(ctx.f11.f64);
37199: 	REX_STORE_U32(ctx.r1.u32 + 92, temp.u32);
37200: 	// addi r4,r1,128
37201: 	ctx.r4.s64 = ctx.r1.s64 + 128;
37202: 	// lvx128 v63,r0,r11
37203: 	ea = (ctx.r11.u32) & ~0xF;
37204: 	simde_mm_store_si128((simde__m128i*)ctx.v63.u8, simde_mm_shuffle_epi8(simde_mm_load_si128((simde__m128i*)REX_RAW_ADDR(ea)), simde_mm_load_si128((simde__m128i*)VectorMaskL)));
37205: 	// addi r3,r1,144
37206: 	ctx.r3.s64 = ctx.r1.s64 + 144;
37207: 	// stfs f11,84(r1)
37208: 	temp.f32 = float(ctx.f11.f64);
37209: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);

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
sub_8246BB68 definitions: 1
sub_8246CF38 definitions: 1
sub_8246CDB8 definitions: 1
sub_8246ECD8 definitions: 1
Candidate instructions: 50; contexts printed: 50; warnings: 0
```
<!-- REPORT-USERS-END -->

## Loading report

Original project filename: `index10-manager-loading-7685561fb8c84b92a32b4b0bc505f043.txt`  
Project-export SHA-256: `A78F8886A776F2E61125F8F3CDD2125F5FCBB8360F3CEC7E9D5401C75130DC28`  
Original length: 55827 bytes; UTF-8 without BOM; 1496 CRLF and 67 LF line endings.

<!-- REPORT-LOADING-BEGIN -->
```text
READ-ONLY TRACE: CANDIDATE INDEX-10 MANAGER LOADING
Only this new report is written under Research. No game, save, mod, source, SDK, or settings files are modified.
Static source only: numbered default generated C++ files. Local paths may expose personal information.
Definitions, subject to line cap: sub_823C85A0, sub_8246CFB8, sub_8246D160, sub_8246D8E8, sub_8259C750
Caller search is limited to PPC comment bl/b 0x823C85A0; indirect calls, other encodings, modules and unnumbered files may be missed.
Contexts may cross branches or function boundaries. Guest addresses are not file offsets. No file name, item/soul identity, runtime behavior or patch safety is proven.
Root: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated; files: 66; definition cap: 8000; caller context cap: 16

=== SOURCE default/harmonyrecomp_recomp.0.cpp SHA-256 910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5 ===

=== SOURCE default/harmonyrecomp_recomp.1.cpp SHA-256 C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128 ===

=== SOURCE default/harmonyrecomp_recomp.10.cpp SHA-256 A938845176EA7359A2169081FCFA24CB79BDAD8AF9B00B21A17B751269215B77 ===

=== SOURCE default/harmonyrecomp_recomp.11.cpp SHA-256 AE2C5723030802BB165B51C6E4072972EBB74165C3C06B5936B358368B8CF1CA ===

=== SOURCE default/harmonyrecomp_recomp.12.cpp SHA-256 E5A9D2E1BE837EF2F1AC13CA0C7AC44B8EF35C50D28A8C5A8EBADCD44D1E0989 ===

=== SOURCE default/harmonyrecomp_recomp.13.cpp SHA-256 E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC ===

=== SOURCE default/harmonyrecomp_recomp.14.cpp SHA-256 73968C799DF857AD055E0776E6AF617B8BB986A3C8E3E05F99E648C920ED1F1C ===

=== SOURCE default/harmonyrecomp_recomp.15.cpp SHA-256 1F9AE4A176BB87B3F3AE8156530AB3BB844435240A8E111380A8D2561723D4DD ===

=== SOURCE default/harmonyrecomp_recomp.16.cpp SHA-256 54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8 ===
--- DEFINITION sub_823C85A0 lines 15482-15982 ---
15482: DEFINE_REX_FUNC(sub_823C85A0) {
15483: 	REX_FUNC_PROLOGUE();
15484: 	uint32_t ea{};
15485: 	// mflr r12
15486: 	ctx.r12.u64 = ctx.lr;
15487: 	// bl 0x827566b4
15488: 	ctx.lr = 0x823C85A8;
15489: 	__savegprlr_27(ctx, base);
15490: 	// stwu r1,-128(r1)
15491: 	ea = -128 + ctx.r1.u32;
15492: 	REX_STORE_U32(ea, ctx.r1.u32);
15493: 	ctx.r1.u32 = ea;
15494: 	// lis r28,-32110
15495: 	ctx.r28.s64 = -2104360960;
15496: 	// lis r11,-32227
15497: 	ctx.r11.s64 = -2112028672;
15498: 	// mr r31,r3
15499: 	ctx.r31.u64 = ctx.r3.u64;
15500: 	// addi r29,r11,-24308
15501: 	ctx.r29.s64 = ctx.r11.s64 + -24308;
15502: 	// mr r30,r4
15503: 	ctx.r30.u64 = ctx.r4.u64;
15504: 	// lwz r11,-9872(r28)
15505: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9872);
15506: 	// cmplwi cr6,r11,0
15507: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15508: 	// beq cr6,0x823c8614
15509: 	if (ctx.cr6.eq) goto loc_823C8614;
15510: 	// lis r10,-32225
15511: 	ctx.r10.s64 = -2111897600;
15512: 	// mr r9,r4
15513: 	ctx.r9.u64 = ctx.r4.u64;
15514: 	// addi r27,r10,-26992
15515: 	ctx.r27.s64 = ctx.r10.s64 + -26992;
15516: 	// mr r8,r3
15517: 	ctx.r8.u64 = ctx.r3.u64;
15518: 	// addi r6,r29,212
15519: 	ctx.r6.s64 = ctx.r29.s64 + 212;
15520: 	// mr r5,r27
15521: 	ctx.r5.u64 = ctx.r27.u64;
15522: 	// li r7,3
15523: 	ctx.r7.s64 = 3;
15524: 	// addi r4,r11,28
15525: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15526: 	// addi r3,r11,4
15527: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15528: 	// bl 0x8246cfb8
15529: 	ctx.lr = 0x823C85F4;
15530: 	sub_8246CFB8(ctx, base);
15531: 	// lwz r11,-9872(r28)
15532: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9872);
15533: 	// addi r5,r29,212
15534: 	ctx.r5.s64 = ctx.r29.s64 + 212;
15535: 	// mr r4,r27
15536: 	ctx.r4.u64 = ctx.r27.u64;
15537: 	// mr r8,r30
15538: 	ctx.r8.u64 = ctx.r30.u64;
15539: 	// mr r7,r31
15540: 	ctx.r7.u64 = ctx.r31.u64;
15541: 	// li r6,3
15542: 	ctx.r6.s64 = 3;
15543: 	// addi r3,r11,12
15544: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15545: 	// bl 0x8246d160
15546: 	ctx.lr = 0x823C8614;
15547: 	sub_8246D160(ctx, base);
15548: loc_823C8614:
15549: 	// lis r28,-32110
15550: 	ctx.r28.s64 = -2104360960;
15551: 	// lwz r11,-9876(r28)
15552: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9876);
15553: 	// cmplwi cr6,r11,0
15554: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15555: 	// beq cr6,0x823c866c
15556: 	if (ctx.cr6.eq) goto loc_823C866C;
15557: 	// lis r10,-32225
15558: 	ctx.r10.s64 = -2111897600;
15559: 	// addi r6,r29,304
15560: 	ctx.r6.s64 = ctx.r29.s64 + 304;
15561: 	// addi r27,r10,-27160
15562: 	ctx.r27.s64 = ctx.r10.s64 + -27160;
15563: 	// mr r9,r30
15564: 	ctx.r9.u64 = ctx.r30.u64;
15565: 	// mr r5,r27
15566: 	ctx.r5.u64 = ctx.r27.u64;
15567: 	// mr r8,r31
15568: 	ctx.r8.u64 = ctx.r31.u64;
15569: 	// li r7,3
15570: 	ctx.r7.s64 = 3;
15571: 	// addi r4,r11,28
15572: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15573: 	// addi r3,r11,4
15574: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15575: 	// bl 0x8246cfb8
15576: 	ctx.lr = 0x823C864C;
15577: 	sub_8246CFB8(ctx, base);
15578: 	// lwz r11,-9876(r28)
15579: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9876);
15580: 	// addi r5,r29,304
15581: 	ctx.r5.s64 = ctx.r29.s64 + 304;
15582: 	// mr r4,r27
15583: 	ctx.r4.u64 = ctx.r27.u64;
15584: 	// mr r8,r30
15585: 	ctx.r8.u64 = ctx.r30.u64;
15586: 	// mr r7,r31
15587: 	ctx.r7.u64 = ctx.r31.u64;
15588: 	// li r6,3
15589: 	ctx.r6.s64 = 3;
15590: 	// addi r3,r11,12
15591: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15592: 	// bl 0x8246d160
15593: 	ctx.lr = 0x823C866C;
15594: 	sub_8246D160(ctx, base);
15595: loc_823C866C:
15596: 	// lis r28,-32110
15597: 	ctx.r28.s64 = -2104360960;
15598: 	// lwz r11,-9852(r28)
15599: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9852);
15600: 	// cmplwi cr6,r11,0
15601: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15602: 	// beq cr6,0x823c86c4
15603: 	if (ctx.cr6.eq) goto loc_823C86C4;
15604: 	// lis r10,-32225
15605: 	ctx.r10.s64 = -2111897600;
15606: 	// addi r6,r29,108
15607: 	ctx.r6.s64 = ctx.r29.s64 + 108;
15608: 	// addi r27,r10,-26472
15609: 	ctx.r27.s64 = ctx.r10.s64 + -26472;
15610: 	// mr r9,r30
15611: 	ctx.r9.u64 = ctx.r30.u64;
15612: 	// mr r5,r27
15613: 	ctx.r5.u64 = ctx.r27.u64;
15614: 	// mr r8,r31
15615: 	ctx.r8.u64 = ctx.r31.u64;
15616: 	// li r7,1
15617: 	ctx.r7.s64 = 1;
15618: 	// addi r4,r11,28
15619: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15620: 	// addi r3,r11,4
15621: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15622: 	// bl 0x8246cfb8
15623: 	ctx.lr = 0x823C86A4;
15624: 	sub_8246CFB8(ctx, base);
15625: 	// lwz r11,-9852(r28)
15626: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9852);
15627: 	// addi r5,r29,108
15628: 	ctx.r5.s64 = ctx.r29.s64 + 108;
15629: 	// mr r4,r27
15630: 	ctx.r4.u64 = ctx.r27.u64;
15631: 	// mr r8,r30
15632: 	ctx.r8.u64 = ctx.r30.u64;
15633: 	// mr r7,r31
15634: 	ctx.r7.u64 = ctx.r31.u64;
15635: 	// li r6,1
15636: 	ctx.r6.s64 = 1;
15637: 	// addi r3,r11,12
15638: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15639: 	// bl 0x8246d160
15640: 	ctx.lr = 0x823C86C4;
15641: 	sub_8246D160(ctx, base);
15642: loc_823C86C4:
15643: 	// lis r28,-32110
15644: 	ctx.r28.s64 = -2104360960;
15645: 	// lwz r11,-9836(r28)
15646: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9836);
15647: 	// cmplwi cr6,r11,0
15648: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15649: 	// beq cr6,0x823c871c
15650: 	if (ctx.cr6.eq) goto loc_823C871C;
15651: 	// lis r10,-32225
15652: 	ctx.r10.s64 = -2111897600;
15653: 	// addi r6,r29,36
15654: 	ctx.r6.s64 = ctx.r29.s64 + 36;
15655: 	// addi r27,r10,-26248
15656: 	ctx.r27.s64 = ctx.r10.s64 + -26248;
15657: 	// mr r9,r30
15658: 	ctx.r9.u64 = ctx.r30.u64;
15659: 	// mr r5,r27
15660: 	ctx.r5.u64 = ctx.r27.u64;
15661: 	// mr r8,r31
15662: 	ctx.r8.u64 = ctx.r31.u64;
15663: 	// li r7,1
15664: 	ctx.r7.s64 = 1;
15665: 	// addi r4,r11,28
15666: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15667: 	// addi r3,r11,4
15668: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15669: 	// bl 0x8246cfb8
15670: 	ctx.lr = 0x823C86FC;
15671: 	sub_8246CFB8(ctx, base);
15672: 	// lwz r11,-9836(r28)
15673: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9836);
15674: 	// addi r5,r29,36
15675: 	ctx.r5.s64 = ctx.r29.s64 + 36;
15676: 	// mr r4,r27
15677: 	ctx.r4.u64 = ctx.r27.u64;
15678: 	// mr r8,r30
15679: 	ctx.r8.u64 = ctx.r30.u64;
15680: 	// mr r7,r31
15681: 	ctx.r7.u64 = ctx.r31.u64;
15682: 	// li r6,1
15683: 	ctx.r6.s64 = 1;
15684: 	// addi r3,r11,12
15685: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15686: 	// bl 0x8246d160
15687: 	ctx.lr = 0x823C871C;
15688: 	sub_8246D160(ctx, base);
15689: loc_823C871C:
15690: 	// lis r28,-32110
15691: 	ctx.r28.s64 = -2104360960;
15692: 	// lwz r11,-9848(r28)
15693: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9848);
15694: 	// cmplwi cr6,r11,0
15695: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15696: 	// beq cr6,0x823c8774
15697: 	if (ctx.cr6.eq) goto loc_823C8774;
15698: 	// lis r10,-32225
15699: 	ctx.r10.s64 = -2111897600;
15700: 	// addi r6,r29,92
15701: 	ctx.r6.s64 = ctx.r29.s64 + 92;
15702: 	// addi r27,r10,-26416
15703: 	ctx.r27.s64 = ctx.r10.s64 + -26416;
15704: 	// mr r9,r30
15705: 	ctx.r9.u64 = ctx.r30.u64;
15706: 	// mr r5,r27
15707: 	ctx.r5.u64 = ctx.r27.u64;
15708: 	// mr r8,r31
15709: 	ctx.r8.u64 = ctx.r31.u64;
15710: 	// li r7,1
15711: 	ctx.r7.s64 = 1;
15712: 	// addi r4,r11,28
15713: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15714: 	// addi r3,r11,4
15715: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15716: 	// bl 0x8246cfb8
15717: 	ctx.lr = 0x823C8754;
15718: 	sub_8246CFB8(ctx, base);
15719: 	// lwz r11,-9848(r28)
15720: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9848);
15721: 	// addi r5,r29,92
15722: 	ctx.r5.s64 = ctx.r29.s64 + 92;
15723: 	// mr r4,r27
15724: 	ctx.r4.u64 = ctx.r27.u64;
15725: 	// mr r8,r30
15726: 	ctx.r8.u64 = ctx.r30.u64;
15727: 	// mr r7,r31
15728: 	ctx.r7.u64 = ctx.r31.u64;
15729: 	// li r6,1
15730: 	ctx.r6.s64 = 1;
15731: 	// addi r3,r11,12
15732: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15733: 	// bl 0x8246d160
15734: 	ctx.lr = 0x823C8774;
15735: 	sub_8246D160(ctx, base);
15736: loc_823C8774:
15737: 	// lis r28,-32110
15738: 	ctx.r28.s64 = -2104360960;
15739: 	// lwz r11,-9856(r28)
15740: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9856);
15741: 	// cmplwi cr6,r11,0
15742: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15743: 	// beq cr6,0x823c87cc
15744: 	if (ctx.cr6.eq) goto loc_823C87CC;
15745: 	// lis r10,-32225
15746: 	ctx.r10.s64 = -2111897600;
15747: 	// addi r6,r29,128
15748: 	ctx.r6.s64 = ctx.r29.s64 + 128;
15749: 	// addi r27,r10,-26524
15750: 	ctx.r27.s64 = ctx.r10.s64 + -26524;
15751: 	// mr r9,r30
15752: 	ctx.r9.u64 = ctx.r30.u64;
15753: 	// mr r5,r27
15754: 	ctx.r5.u64 = ctx.r27.u64;
15755: 	// mr r8,r31
15756: 	ctx.r8.u64 = ctx.r31.u64;
15757: 	// li r7,1
15758: 	ctx.r7.s64 = 1;
15759: 	// addi r4,r11,28
15760: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15761: 	// addi r3,r11,4
15762: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15763: 	// bl 0x8246cfb8
15764: 	ctx.lr = 0x823C87AC;
15765: 	sub_8246CFB8(ctx, base);
15766: 	// lwz r11,-9856(r28)
15767: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9856);
15768: 	// addi r5,r29,128
15769: 	ctx.r5.s64 = ctx.r29.s64 + 128;
15770: 	// mr r4,r27
15771: 	ctx.r4.u64 = ctx.r27.u64;
15772: 	// mr r8,r30
15773: 	ctx.r8.u64 = ctx.r30.u64;
15774: 	// mr r7,r31
15775: 	ctx.r7.u64 = ctx.r31.u64;
15776: 	// li r6,1
15777: 	ctx.r6.s64 = 1;
15778: 	// addi r3,r11,12
15779: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15780: 	// bl 0x8246d160
15781: 	ctx.lr = 0x823C87CC;
15782: 	sub_8246D160(ctx, base);
15783: loc_823C87CC:
15784: 	// lis r11,-32110
15785: 	ctx.r11.s64 = -2104360960;
15786: 	// lwz r11,-9820(r11)
15787: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
15788: 	// cmplwi cr6,r11,0
15789: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15790: 	// beq cr6,0x823c87fc
15791: 	if (ctx.cr6.eq) goto loc_823C87FC;
15792: 	// lis r10,-32225
15793: 	ctx.r10.s64 = -2111897600;
15794: 	// addi r5,r29,-364
15795: 	ctx.r5.s64 = ctx.r29.s64 + -364;
15796: 	// addi r4,r10,-26044
15797: 	ctx.r4.s64 = ctx.r10.s64 + -26044;
15798: 	// mr r8,r30
15799: 	ctx.r8.u64 = ctx.r30.u64;
15800: 	// mr r7,r31
15801: 	ctx.r7.u64 = ctx.r31.u64;
15802: 	// li r6,1
15803: 	ctx.r6.s64 = 1;
15804: 	// addi r3,r11,12
15805: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15806: 	// bl 0x8246d160
15807: 	ctx.lr = 0x823C87FC;
15808: 	sub_8246D160(ctx, base);
15809: loc_823C87FC:
15810: 	// lis r28,-32110
15811: 	ctx.r28.s64 = -2104360960;
15812: 	// lwz r11,-9816(r28)
15813: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9816);
15814: 	// cmplwi cr6,r11,0
15815: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15816: 	// beq cr6,0x823c8854
15817: 	if (ctx.cr6.eq) goto loc_823C8854;
15818: 	// lis r10,-32225
15819: 	ctx.r10.s64 = -2111897600;
15820: 	// addi r6,r29,-380
15821: 	ctx.r6.s64 = ctx.r29.s64 + -380;
15822: 	// addi r27,r10,-25996
15823: 	ctx.r27.s64 = ctx.r10.s64 + -25996;
15824: 	// mr r9,r30
15825: 	ctx.r9.u64 = ctx.r30.u64;
15826: 	// mr r5,r27
15827: 	ctx.r5.u64 = ctx.r27.u64;
15828: 	// mr r8,r31
15829: 	ctx.r8.u64 = ctx.r31.u64;
15830: 	// li r7,1
15831: 	ctx.r7.s64 = 1;
15832: 	// addi r4,r11,28
15833: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15834: 	// addi r3,r11,4
15835: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15836: 	// bl 0x8246cfb8
15837: 	ctx.lr = 0x823C8834;
15838: 	sub_8246CFB8(ctx, base);
15839: 	// lwz r11,-9816(r28)
15840: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9816);
15841: 	// addi r5,r29,-380
15842: 	ctx.r5.s64 = ctx.r29.s64 + -380;
15843: 	// mr r4,r27
15844: 	ctx.r4.u64 = ctx.r27.u64;
15845: 	// mr r8,r30
15846: 	ctx.r8.u64 = ctx.r30.u64;
15847: 	// mr r7,r31
15848: 	ctx.r7.u64 = ctx.r31.u64;
15849: 	// li r6,1
15850: 	ctx.r6.s64 = 1;
15851: 	// addi r3,r11,12
15852: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15853: 	// bl 0x8246d160
15854: 	ctx.lr = 0x823C8854;
15855: 	sub_8246D160(ctx, base);
15856: loc_823C8854:
15857: 	// lis r11,-32110
15858: 	ctx.r11.s64 = -2104360960;
15859: 	// lwz r11,-9832(r11)
15860: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9832);
15861: 	// cmplwi cr6,r11,0
15862: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15863: 	// beq cr6,0x823c8884
15864: 	if (ctx.cr6.eq) goto loc_823C8884;
15865: 	// lis r10,-32225
15866: 	ctx.r10.s64 = -2111897600;
15867: 	// addi r5,r29,16
15868: 	ctx.r5.s64 = ctx.r29.s64 + 16;
15869: 	// addi r4,r10,-26200
15870: 	ctx.r4.s64 = ctx.r10.s64 + -26200;
15871: 	// mr r8,r30
15872: 	ctx.r8.u64 = ctx.r30.u64;
15873: 	// mr r7,r31
15874: 	ctx.r7.u64 = ctx.r31.u64;
15875: 	// li r6,1
15876: 	ctx.r6.s64 = 1;
15877: 	// addi r3,r11,12
15878: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15879: 	// bl 0x8246d160
15880: 	ctx.lr = 0x823C8884;
15881: 	sub_8246D160(ctx, base);
15882: loc_823C8884:
15883: 	// lis r28,-32110
15884: 	ctx.r28.s64 = -2104360960;
15885: 	// lwz r11,-9844(r28)
15886: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9844);
15887: 	// cmplwi cr6,r11,0
15888: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15889: 	// beq cr6,0x823c88dc
15890: 	if (ctx.cr6.eq) goto loc_823C88DC;
15891: 	// lis r10,-32225
15892: 	ctx.r10.s64 = -2111897600;
15893: 	// addi r6,r29,72
15894: 	ctx.r6.s64 = ctx.r29.s64 + 72;
15895: 	// addi r27,r10,-26360
15896: 	ctx.r27.s64 = ctx.r10.s64 + -26360;
15897: 	// mr r9,r30
15898: 	ctx.r9.u64 = ctx.r30.u64;
15899: 	// mr r5,r27
15900: 	ctx.r5.u64 = ctx.r27.u64;
15901: 	// mr r8,r31
15902: 	ctx.r8.u64 = ctx.r31.u64;
15903: 	// li r7,1
15904: 	ctx.r7.s64 = 1;
15905: 	// addi r4,r11,28
15906: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15907: 	// addi r3,r11,4
15908: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15909: 	// bl 0x8246cfb8
15910: 	ctx.lr = 0x823C88BC;
15911: 	sub_8246CFB8(ctx, base);
15912: 	// lwz r11,-9844(r28)
15913: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9844);
15914: 	// addi r5,r29,72
15915: 	ctx.r5.s64 = ctx.r29.s64 + 72;
15916: 	// mr r4,r27
15917: 	ctx.r4.u64 = ctx.r27.u64;
15918: 	// mr r8,r30
15919: 	ctx.r8.u64 = ctx.r30.u64;
15920: 	// mr r7,r31
15921: 	ctx.r7.u64 = ctx.r31.u64;
15922: 	// li r6,1
15923: 	ctx.r6.s64 = 1;
15924: 	// addi r3,r11,12
15925: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15926: 	// bl 0x8246d160
15927: 	ctx.lr = 0x823C88DC;
15928: 	sub_8246D160(ctx, base);
15929: loc_823C88DC:
15930: 	// lis r28,-32110
15931: 	ctx.r28.s64 = -2104360960;
15932: 	// lwz r11,-9828(r28)
15933: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9828);
15934: 	// cmplwi cr6,r11,0
15935: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15936: 	// beq cr6,0x823c8934
15937: 	if (ctx.cr6.eq) goto loc_823C8934;
15938: 	// lis r10,-32225
15939: 	ctx.r10.s64 = -2111897600;
15940: 	// mr r6,r29
15941: 	ctx.r6.u64 = ctx.r29.u64;
15942: 	// addi r27,r10,-26144
15943: 	ctx.r27.s64 = ctx.r10.s64 + -26144;
15944: 	// mr r9,r30
15945: 	ctx.r9.u64 = ctx.r30.u64;
15946: 	// mr r5,r27
15947: 	ctx.r5.u64 = ctx.r27.u64;
15948: 	// mr r8,r31
15949: 	ctx.r8.u64 = ctx.r31.u64;
15950: 	// li r7,1
15951: 	ctx.r7.s64 = 1;
15952: 	// addi r4,r11,28
15953: 	ctx.r4.s64 = ctx.r11.s64 + 28;
15954: 	// addi r3,r11,4
15955: 	ctx.r3.s64 = ctx.r11.s64 + 4;
15956: 	// bl 0x8246cfb8
15957: 	ctx.lr = 0x823C8914;
15958: 	sub_8246CFB8(ctx, base);
15959: 	// lwz r11,-9828(r28)
15960: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + -9828);
15961: 	// mr r5,r29
15962: 	ctx.r5.u64 = ctx.r29.u64;
15963: 	// mr r4,r27
15964: 	ctx.r4.u64 = ctx.r27.u64;
15965: 	// mr r8,r30
15966: 	ctx.r8.u64 = ctx.r30.u64;
15967: 	// mr r7,r31
15968: 	ctx.r7.u64 = ctx.r31.u64;
15969: 	// li r6,1
15970: 	ctx.r6.s64 = 1;
15971: 	// addi r3,r11,12
15972: 	ctx.r3.s64 = ctx.r11.s64 + 12;
15973: 	// bl 0x8246d160
15974: 	ctx.lr = 0x823C8934;
15975: 	sub_8246D160(ctx, base);
15976: loc_823C8934:
15977: 	// addi r1,r1,128
15978: 	ctx.r1.s64 = ctx.r1.s64 + 128;
15979: 	// b 0x82756704
15980: 	__restgprlr_27(ctx, base);
15981: 	return;
15982: }
CALL default/harmonyrecomp_recomp.16.cpp:16370 function=sub_823C8AD0 : // bl 0x823c85a0
--- CONTEXT 16335-16395 ---
16335: 	// beq cr6,0x823c8b90
16336: 	if (ctx.cr6.eq) goto loc_823C8B90;
16337: 	// lwz r11,4(r10)
16338: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 4);
16339: 	// lwz r9,8(r10)
16340: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 8);
16341: 	// add r3,r30,r11
16342: 	ctx.r3.u64 = ctx.r30.u64 + ctx.r11.u64;
16343: 	// subf r9,r11,r9
16344: 	ctx.r9.u64 = ctx.r9.u64 - ctx.r11.u64;
16345: 	// divw r9,r9,r27
16346: 	ctx.r9.u64 = uint32_t((ctx.r27.s32 && !(ctx.r9.s32 == INT32_MIN && ctx.r27.s32 == -1)) ? ctx.r9.s32 / ctx.r27.s32 : 0);
16347: 	// cmplw cr6,r9,r31
16348: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r31.u32, ctx.xer);
16349: 	// bgt cr6,0x823c8b94
16350: 	if (ctx.cr6.gt) goto loc_823C8B94;
16351: loc_823C8B90:
16352: 	// li r3,0
16353: 	ctx.r3.s64 = 0;
16354: loc_823C8B94:
16355: 	// lwz r11,8(r3)
16356: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 8);
16357: 	// andi. r11,r11,513
16358: 	ctx.r11.u64 = ctx.r11.u64 & 513;
16359: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
16360: 	// cmplwi r11,0
16361: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
16362: 	// beq 0x823c8bb8
16363: 	if (ctx.cr0.eq) goto loc_823C8BB8;
16364: 	// lwz r4,32(r3)
16365: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r3.u32 + 32);
16366: 	// cmplwi cr6,r4,0
16367: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 0, ctx.xer);
16368: 	// beq cr6,0x823c8bb8
16369: 	if (ctx.cr6.eq) goto loc_823C8BB8;
16370: 	// bl 0x823c85a0
16371: 	ctx.lr = 0x823C8BB4;
16372: 	sub_823C85A0(ctx, base);
16373: 	// lwz r10,-9772(r28)
16374: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + -9772);
16375: loc_823C8BB8:
16376: 	// addi r31,r31,1
16377: 	ctx.r31.s64 = ctx.r31.s64 + 1;
16378: 	// addi r30,r30,36
16379: 	ctx.r30.s64 = ctx.r30.s64 + 36;
16380: 	// cmplw cr6,r31,r29
16381: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
16382: 	// blt cr6,0x823c8b6c
16383: 	if (ctx.cr6.lt) goto loc_823C8B6C;
16384: 	// b 0x823c8bd4
16385: 	goto loc_823C8BD4;
16386: loc_823C8BCC:
16387: 	// li r3,1
16388: 	ctx.r3.s64 = 1;
16389: 	// bl 0x826566d0
16390: 	ctx.lr = 0x823C8BD4;
16391: 	sub_826566D0(ctx, base);
16392: loc_823C8BD4:
16393: 	// bl 0x823c8940
16394: 	ctx.lr = 0x823C8BD8;
16395: 	sub_823C8940(ctx, base);

=== SOURCE default/harmonyrecomp_recomp.17.cpp SHA-256 8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD ===

=== SOURCE default/harmonyrecomp_recomp.18.cpp SHA-256 6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6 ===

=== SOURCE default/harmonyrecomp_recomp.19.cpp SHA-256 C66B944B4480BBA4D1D2CBB2EA735D70A4E05CC0BC498DC35F21B68A6219FFCA ===

=== SOURCE default/harmonyrecomp_recomp.2.cpp SHA-256 3776984A7A5CD926770BD1077F528767DCF6296E42509D3037FC72DB73432FA0 ===

=== SOURCE default/harmonyrecomp_recomp.20.cpp SHA-256 C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81 ===

=== SOURCE default/harmonyrecomp_recomp.21.cpp SHA-256 8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD ===
--- DEFINITION sub_8246CFB8 lines 51674-51910 ---
51674: DEFINE_REX_FUNC(sub_8246CFB8) {
51675: 	REX_FUNC_PROLOGUE();
51676: 	uint32_t ea{};
51677: 	// mflr r12
51678: 	ctx.r12.u64 = ctx.lr;
51679: 	// bl 0x827566a8
51680: 	ctx.lr = 0x8246CFC0;
51681: 	__savegprlr_24(ctx, base);
51682: 	// stwu r1,-224(r1)
51683: 	ea = -224 + ctx.r1.u32;
51684: 	REX_STORE_U32(ea, ctx.r1.u32);
51685: 	ctx.r1.u32 = ea;
51686: 	// lis r11,-32110
51687: 	ctx.r11.s64 = -2104360960;
51688: 	// mr r27,r3
51689: 	ctx.r27.u64 = ctx.r3.u64;
51690: 	// mr r24,r4
51691: 	ctx.r24.u64 = ctx.r4.u64;
51692: 	// mr r31,r5
51693: 	ctx.r31.u64 = ctx.r5.u64;
51694: 	// mr r26,r6
51695: 	ctx.r26.u64 = ctx.r6.u64;
51696: 	// lwz r11,-9868(r11)
51697: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9868);
51698: 	// mr r25,r7
51699: 	ctx.r25.u64 = ctx.r7.u64;
51700: 	// mr r30,r8
51701: 	ctx.r30.u64 = ctx.r8.u64;
51702: 	// mr r28,r9
51703: 	ctx.r28.u64 = ctx.r9.u64;
51704: 	// cmplwi cr6,r11,0
51705: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
51706: 	// beq cr6,0x8246d154
51707: 	if (ctx.cr6.eq) goto loc_8246D154;
51708: 	// lwz r11,0(r4)
51709: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r4.u32 + 0);
51710: 	// cmpw cr6,r9,r11
51711: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, ctx.r11.s32, ctx.xer);
51712: 	// ble cr6,0x8246d154
51713: 	if (!ctx.cr6.gt) goto loc_8246D154;
51714: 	// lis r11,-32225
51715: 	ctx.r11.s64 = -2111897600;
51716: 	// mr r7,r9
51717: 	ctx.r7.u64 = ctx.r9.u64;
51718: 	// addi r6,r11,-26824
51719: 	ctx.r6.s64 = ctx.r11.s64 + -26824;
51720: 	// li r5,-1
51721: 	ctx.r5.s64 = -1;
51722: 	// li r4,32
51723: 	ctx.r4.s64 = 32;
51724: 	// addi r3,r1,112
51725: 	ctx.r3.s64 = ctx.r1.s64 + 112;
51726: 	// bl 0x827552f0
51727: 	ctx.lr = 0x8246D018;
51728: 	sub_827552F0(ctx, base);
51729: 	// mr r4,r30
51730: 	ctx.r4.u64 = ctx.r30.u64;
51731: 	// addi r3,r1,80
51732: 	ctx.r3.s64 = ctx.r1.s64 + 80;
51733: 	// bl 0x82249098
51734: 	ctx.lr = 0x8246D024;
51735: 	sub_82249098(ctx, base);
51736: 	// lis r11,-32225
51737: 	ctx.r11.s64 = -2111897600;
51738: 	// li r5,12
51739: 	ctx.r5.s64 = 12;
51740: 	// addi r4,r11,-26840
51741: 	ctx.r4.s64 = ctx.r11.s64 + -26840;
51742: 	// addi r3,r1,80
51743: 	ctx.r3.s64 = ctx.r1.s64 + 80;
51744: 	// bl 0x822492f8
51745: 	ctx.lr = 0x8246D038;
51746: 	sub_822492F8(ctx, base);
51747: 	// mr r11,r31
51748: 	ctx.r11.u64 = ctx.r31.u64;
51749: loc_8246D03C:
51750: 	// lbz r10,0(r11)
51751: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
51752: 	// addi r11,r11,1
51753: 	ctx.r11.s64 = ctx.r11.s64 + 1;
51754: 	// cmplwi cr6,r10,0
51755: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
51756: 	// bne cr6,0x8246d03c
51757: 	if (!ctx.cr6.eq) goto loc_8246D03C;
51758: 	// subf r11,r31,r11
51759: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r31.u64;
51760: 	// mr r4,r31
51761: 	ctx.r4.u64 = ctx.r31.u64;
51762: 	// addi r11,r11,-1
51763: 	ctx.r11.s64 = ctx.r11.s64 + -1;
51764: 	// addi r3,r1,80
51765: 	ctx.r3.s64 = ctx.r1.s64 + 80;
51766: 	// rotlwi r5,r11,0
51767: 	ctx.r5.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
51768: 	// bl 0x822492f8
51769: 	ctx.lr = 0x8246D064;
51770: 	sub_822492F8(ctx, base);
51771: 	// addi r11,r1,112
51772: 	ctx.r11.s64 = ctx.r1.s64 + 112;
51773: 	// mr r10,r11
51774: 	ctx.r10.u64 = ctx.r11.u64;
51775: loc_8246D06C:
51776: 	// lbz r9,0(r11)
51777: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
51778: 	// addi r11,r11,1
51779: 	ctx.r11.s64 = ctx.r11.s64 + 1;
51780: 	// cmplwi cr6,r9,0
51781: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
51782: 	// bne cr6,0x8246d06c
51783: 	if (!ctx.cr6.eq) goto loc_8246D06C;
51784: 	// subf r11,r10,r11
51785: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
51786: 	// addi r4,r1,112
51787: 	ctx.r4.s64 = ctx.r1.s64 + 112;
51788: 	// addi r11,r11,-1
51789: 	ctx.r11.s64 = ctx.r11.s64 + -1;
51790: 	// addi r3,r1,80
51791: 	ctx.r3.s64 = ctx.r1.s64 + 80;
51792: 	// rotlwi r5,r11,0
51793: 	ctx.r5.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
51794: 	// bl 0x822492f8
51795: 	ctx.lr = 0x8246D094;
51796: 	sub_822492F8(ctx, base);
51797: 	// lis r11,-32113
51798: 	ctx.r11.s64 = -2104557568;
51799: 	// li r5,0
51800: 	ctx.r5.s64 = 0;
51801: 	// addi r11,r11,22392
51802: 	ctx.r11.s64 = ctx.r11.s64 + 22392;
51803: 	// li r4,20
51804: 	ctx.r4.s64 = 20;
51805: 	// lwz r3,44(r11)
51806: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
51807: 	// bl 0x825fc4b0
51808: 	ctx.lr = 0x8246D0AC;
51809: 	sub_825FC4B0(ctx, base);
51810: 	// cmplwi r3,0
51811: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
51812: 	// li r29,0
51813: 	ctx.r29.s64 = 0;
51814: 	// beq 0x8246d0d8
51815: 	if (ctx.cr0.eq) goto loc_8246D0D8;
51816: 	// li r11,-1
51817: 	ctx.r11.s64 = -1;
51818: 	// stw r29,4(r3)
51819: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r29.u32);
51820: 	// mr r30,r3
51821: 	ctx.r30.u64 = ctx.r3.u64;
51822: 	// stw r29,8(r3)
51823: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r29.u32);
51824: 	// stw r11,0(r3)
51825: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
51826: 	// stw r29,12(r3)
51827: 	REX_STORE_U32(ctx.r3.u32 + 12, ctx.r29.u32);
51828: 	// stw r29,16(r3)
51829: 	REX_STORE_U32(ctx.r3.u32 + 16, ctx.r29.u32);
51830: 	// b 0x8246d0dc
51831: 	goto loc_8246D0DC;
51832: loc_8246D0D8:
51833: 	// mr r30,r29
51834: 	ctx.r30.u64 = ctx.r29.u64;
51835: loc_8246D0DC:
51836: 	// lwz r11,104(r1)
51837: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 104);
51838: 	// lwz r4,84(r1)
51839: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
51840: 	// cmplwi cr6,r11,16
51841: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
51842: 	// bge cr6,0x8246d0f0
51843: 	if (!ctx.cr6.lt) goto loc_8246D0F0;
51844: 	// addi r4,r1,84
51845: 	ctx.r4.s64 = ctx.r1.s64 + 84;
51846: loc_8246D0F0:
51847: 	// mr r3,r30
51848: 	ctx.r3.u64 = ctx.r30.u64;
51849: 	// bl 0x8259c750
51850: 	ctx.lr = 0x8246D0F8;
51851: 	sub_8259C750(ctx, base);
51852: 	// lwz r11,16(r30)
51853: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 16);
51854: 	// cmpwi cr6,r11,0
51855: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
51856: 	// beq cr6,0x8246d144
51857: 	if (ctx.cr6.eq) goto loc_8246D144;
51858: 	// mr r5,r25
51859: 	ctx.r5.u64 = ctx.r25.u64;
51860: 	// mr r4,r26
51861: 	ctx.r4.u64 = ctx.r26.u64;
51862: 	// mr r3,r30
51863: 	ctx.r3.u64 = ctx.r30.u64;
51864: 	// bl 0x8246cea0
51865: 	ctx.lr = 0x8246D114;
51866: 	sub_8246CEA0(ctx, base);
51867: 	// cmpwi r3,0
51868: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
51869: 	// bne 0x8246d144
51870: 	if (!ctx.cr0.eq) goto loc_8246D144;
51871: 	// lwz r31,0(r27)
51872: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r27.u32 + 0);
51873: 	// cmplwi cr6,r31,0
51874: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
51875: 	// beq cr6,0x8246d13c
51876: 	if (ctx.cr6.eq) goto loc_8246D13C;
51877: 	// mr r3,r31
51878: 	ctx.r3.u64 = ctx.r31.u64;
51879: 	// bl 0x8259c830
51880: 	ctx.lr = 0x8246D130;
51881: 	sub_8259C830(ctx, base);
51882: 	// mr r3,r31
51883: 	ctx.r3.u64 = ctx.r31.u64;
51884: 	// bl 0x825fc588
51885: 	ctx.lr = 0x8246D138;
51886: 	sub_825FC588(ctx, base);
51887: 	// stw r29,0(r27)
51888: 	REX_STORE_U32(ctx.r27.u32 + 0, ctx.r29.u32);
51889: loc_8246D13C:
51890: 	// stw r28,0(r24)
51891: 	REX_STORE_U32(ctx.r24.u32 + 0, ctx.r28.u32);
51892: 	// stw r30,0(r27)
51893: 	REX_STORE_U32(ctx.r27.u32 + 0, ctx.r30.u32);
51894: loc_8246D144:
51895: 	// li r5,0
51896: 	ctx.r5.s64 = 0;
51897: 	// li r4,1
51898: 	ctx.r4.s64 = 1;
51899: 	// addi r3,r1,80
51900: 	ctx.r3.s64 = ctx.r1.s64 + 80;
51901: 	// bl 0x82371af8
51902: 	ctx.lr = 0x8246D154;
51903: 	sub_82371AF8(ctx, base);
51904: loc_8246D154:
51905: 	// addi r1,r1,224
51906: 	ctx.r1.s64 = ctx.r1.s64 + 224;
51907: 	// b 0x827566f8
51908: 	__restgprlr_24(ctx, base);
51909: 	return;
51910: }
--- DEFINITION sub_8246D160 lines 51912-52260 ---
51912: DEFINE_REX_FUNC(sub_8246D160) {
51913: 	REX_FUNC_PROLOGUE();
51914: 	uint32_t ea{};
51915: 	// mflr r12
51916: 	ctx.r12.u64 = ctx.lr;
51917: 	// bl 0x827566a8
51918: 	ctx.lr = 0x8246D168;
51919: 	__savegprlr_24(ctx, base);
51920: 	// stwu r1,-368(r1)
51921: 	ea = -368 + ctx.r1.u32;
51922: 	REX_STORE_U32(ea, ctx.r1.u32);
51923: 	ctx.r1.u32 = ea;
51924: 	// lis r11,-32110
51925: 	ctx.r11.s64 = -2104360960;
51926: 	// mr r26,r3
51927: 	ctx.r26.u64 = ctx.r3.u64;
51928: 	// mr r31,r4
51929: 	ctx.r31.u64 = ctx.r4.u64;
51930: 	// mr r25,r5
51931: 	ctx.r25.u64 = ctx.r5.u64;
51932: 	// mr r24,r6
51933: 	ctx.r24.u64 = ctx.r6.u64;
51934: 	// lwz r11,-9868(r11)
51935: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9868);
51936: 	// mr r28,r7
51937: 	ctx.r28.u64 = ctx.r7.u64;
51938: 	// mr r27,r8
51939: 	ctx.r27.u64 = ctx.r8.u64;
51940: 	// cmplwi cr6,r11,0
51941: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
51942: 	// beq cr6,0x8246d3c4
51943: 	if (ctx.cr6.eq) goto loc_8246D3C4;
51944: 	// lis r11,-32225
51945: 	ctx.r11.s64 = -2111897600;
51946: 	// li r29,-1
51947: 	ctx.r29.s64 = -1;
51948: 	// mr r7,r8
51949: 	ctx.r7.u64 = ctx.r8.u64;
51950: 	// addi r6,r11,-26804
51951: 	ctx.r6.s64 = ctx.r11.s64 + -26804;
51952: 	// mr r5,r29
51953: 	ctx.r5.u64 = ctx.r29.u64;
51954: 	// li r4,16
51955: 	ctx.r4.s64 = 16;
51956: 	// addi r3,r1,112
51957: 	ctx.r3.s64 = ctx.r1.s64 + 112;
51958: 	// bl 0x827552f0
51959: 	ctx.lr = 0x8246D1B4;
51960: 	sub_827552F0(ctx, base);
51961: 	// mr r4,r28
51962: 	ctx.r4.u64 = ctx.r28.u64;
51963: 	// addi r3,r1,80
51964: 	ctx.r3.s64 = ctx.r1.s64 + 80;
51965: 	// bl 0x82249098
51966: 	ctx.lr = 0x8246D1C0;
51967: 	sub_82249098(ctx, base);
51968: 	// lis r11,-32225
51969: 	ctx.r11.s64 = -2111897600;
51970: 	// li r5,12
51971: 	ctx.r5.s64 = 12;
51972: 	// addi r4,r11,-26840
51973: 	ctx.r4.s64 = ctx.r11.s64 + -26840;
51974: 	// addi r3,r1,80
51975: 	ctx.r3.s64 = ctx.r1.s64 + 80;
51976: 	// bl 0x822492f8
51977: 	ctx.lr = 0x8246D1D4;
51978: 	sub_822492F8(ctx, base);
51979: 	// mr r11,r31
51980: 	ctx.r11.u64 = ctx.r31.u64;
51981: loc_8246D1D8:
51982: 	// lbz r10,0(r11)
51983: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
51984: 	// addi r11,r11,1
51985: 	ctx.r11.s64 = ctx.r11.s64 + 1;
51986: 	// cmplwi cr6,r10,0
51987: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
51988: 	// bne cr6,0x8246d1d8
51989: 	if (!ctx.cr6.eq) goto loc_8246D1D8;
51990: 	// subf r11,r31,r11
51991: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r31.u64;
51992: 	// mr r4,r31
51993: 	ctx.r4.u64 = ctx.r31.u64;
51994: 	// addi r11,r11,-1
51995: 	ctx.r11.s64 = ctx.r11.s64 + -1;
51996: 	// addi r3,r1,80
51997: 	ctx.r3.s64 = ctx.r1.s64 + 80;
51998: 	// rotlwi r5,r11,0
51999: 	ctx.r5.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
52000: 	// bl 0x822492f8
52001: 	ctx.lr = 0x8246D200;
52002: 	sub_822492F8(ctx, base);
52003: 	// addi r11,r1,112
52004: 	ctx.r11.s64 = ctx.r1.s64 + 112;
52005: 	// mr r10,r11
52006: 	ctx.r10.u64 = ctx.r11.u64;
52007: loc_8246D208:
52008: 	// lbz r9,0(r11)
52009: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
52010: 	// addi r11,r11,1
52011: 	ctx.r11.s64 = ctx.r11.s64 + 1;
52012: 	// cmplwi cr6,r9,0
52013: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
52014: 	// bne cr6,0x8246d208
52015: 	if (!ctx.cr6.eq) goto loc_8246D208;
52016: 	// subf r11,r10,r11
52017: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
52018: 	// addi r4,r1,112
52019: 	ctx.r4.s64 = ctx.r1.s64 + 112;
52020: 	// addi r11,r11,-1
52021: 	ctx.r11.s64 = ctx.r11.s64 + -1;
52022: 	// addi r3,r1,80
52023: 	ctx.r3.s64 = ctx.r1.s64 + 80;
52024: 	// rotlwi r5,r11,0
52025: 	ctx.r5.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
52026: 	// bl 0x822492f8
52027: 	ctx.lr = 0x8246D230;
52028: 	sub_822492F8(ctx, base);
52029: 	// lis r11,-32113
52030: 	ctx.r11.s64 = -2104557568;
52031: 	// li r5,0
52032: 	ctx.r5.s64 = 0;
52033: 	// addi r11,r11,22392
52034: 	ctx.r11.s64 = ctx.r11.s64 + 22392;
52035: 	// li r4,20
52036: 	ctx.r4.s64 = 20;
52037: 	// lwz r3,44(r11)
52038: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 44);
52039: 	// bl 0x825fc4b0
52040: 	ctx.lr = 0x8246D248;
52041: 	sub_825FC4B0(ctx, base);
52042: 	// cmplwi r3,0
52043: 	ctx.cr0.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
52044: 	// li r31,0
52045: 	ctx.r31.s64 = 0;
52046: 	// beq 0x8246d274
52047: 	if (ctx.cr0.eq) goto loc_8246D274;
52048: 	// li r11,-1
52049: 	ctx.r11.s64 = -1;
52050: 	// stw r31,4(r3)
52051: 	REX_STORE_U32(ctx.r3.u32 + 4, ctx.r31.u32);
52052: 	// mr r30,r3
52053: 	ctx.r30.u64 = ctx.r3.u64;
52054: 	// stw r31,8(r3)
52055: 	REX_STORE_U32(ctx.r3.u32 + 8, ctx.r31.u32);
52056: 	// stw r11,0(r3)
52057: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
52058: 	// stw r31,12(r3)
52059: 	REX_STORE_U32(ctx.r3.u32 + 12, ctx.r31.u32);
52060: 	// stw r31,16(r3)
52061: 	REX_STORE_U32(ctx.r3.u32 + 16, ctx.r31.u32);
52062: 	// b 0x8246d278
52063: 	goto loc_8246D278;
52064: loc_8246D274:
52065: 	// mr r30,r31
52066: 	ctx.r30.u64 = ctx.r31.u64;
52067: loc_8246D278:
52068: 	// lwz r11,104(r1)
52069: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 104);
52070: 	// lwz r4,84(r1)
52071: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r1.u32 + 84);
52072: 	// cmplwi cr6,r11,16
52073: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
52074: 	// bge cr6,0x8246d28c
52075: 	if (!ctx.cr6.lt) goto loc_8246D28C;
52076: 	// addi r4,r1,84
52077: 	ctx.r4.s64 = ctx.r1.s64 + 84;
52078: loc_8246D28C:
52079: 	// mr r3,r30
52080: 	ctx.r3.u64 = ctx.r30.u64;
52081: 	// bl 0x8259c750
52082: 	ctx.lr = 0x8246D294;
52083: 	sub_8259C750(ctx, base);
52084: 	// lwz r11,16(r30)
52085: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 16);
52086: 	// cmpwi cr6,r11,0
52087: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
52088: 	// beq cr6,0x8246d3b4
52089: 	if (ctx.cr6.eq) goto loc_8246D3B4;
52090: 	// li r5,0
52091: 	ctx.r5.s64 = 0;
52092: 	// li r4,0
52093: 	ctx.r4.s64 = 0;
52094: 	// addi r3,r1,132
52095: 	ctx.r3.s64 = ctx.r1.s64 + 132;
52096: 	// bl 0x82371af8
52097: 	ctx.lr = 0x8246D2B0;
52098: 	sub_82371AF8(ctx, base);
52099: 	// stw r27,128(r1)
52100: 	REX_STORE_U32(ctx.r1.u32 + 128, ctx.r27.u32);
52101: 	// stb r31,184(r1)
52102: 	REX_STORE_U8(ctx.r1.u32 + 184, ctx.r31.u8);
52103: 	// lis r11,-32226
52104: 	ctx.r11.s64 = -2111963136;
52105: 	// addi r3,r1,224
52106: 	ctx.r3.s64 = ctx.r1.s64 + 224;
52107: 	// addi r4,r11,6432
52108: 	ctx.r4.s64 = ctx.r11.s64 + 6432;
52109: 	// bl 0x82249098
52110: 	ctx.lr = 0x8246D2C8;
52111: 	sub_82249098(ctx, base);
52112: 	// mr r27,r3
52113: 	ctx.r27.u64 = ctx.r3.u64;
52114: 	// mr r4,r28
52115: 	ctx.r4.u64 = ctx.r28.u64;
52116: 	// addi r3,r1,256
52117: 	ctx.r3.s64 = ctx.r1.s64 + 256;
52118: 	// bl 0x82249098
52119: 	ctx.lr = 0x8246D2D8;
52120: 	sub_82249098(ctx, base);
52121: 	// mr r6,r29
52122: 	ctx.r6.u64 = ctx.r29.u64;
52123: 	// li r5,0
52124: 	ctx.r5.s64 = 0;
52125: 	// mr r4,r27
52126: 	ctx.r4.u64 = ctx.r27.u64;
52127: 	// bl 0x822495b8
52128: 	ctx.lr = 0x8246D2E8;
52129: 	sub_822495B8(ctx, base);
52130: 	// mr r4,r3
52131: 	ctx.r4.u64 = ctx.r3.u64;
52132: 	// addi r3,r1,192
52133: 	ctx.r3.s64 = ctx.r1.s64 + 192;
52134: 	// bl 0x8225b198
52135: 	ctx.lr = 0x8246D2F4;
52136: 	sub_8225B198(ctx, base);
52137: 	// li r5,0
52138: 	ctx.r5.s64 = 0;
52139: 	// li r4,1
52140: 	ctx.r4.s64 = 1;
52141: 	// addi r3,r1,256
52142: 	ctx.r3.s64 = ctx.r1.s64 + 256;
52143: 	// bl 0x82371af8
52144: 	ctx.lr = 0x8246D304;
52145: 	sub_82371AF8(ctx, base);
52146: 	// mr r6,r29
52147: 	ctx.r6.u64 = ctx.r29.u64;
52148: 	// li r5,0
52149: 	ctx.r5.s64 = 0;
52150: 	// addi r4,r1,192
52151: 	ctx.r4.s64 = ctx.r1.s64 + 192;
52152: 	// addi r3,r1,132
52153: 	ctx.r3.s64 = ctx.r1.s64 + 132;
52154: 	// bl 0x822490e8
52155: 	ctx.lr = 0x8246D318;
52156: 	sub_822490E8(ctx, base);
52157: 	// li r5,0
52158: 	ctx.r5.s64 = 0;
52159: 	// li r4,1
52160: 	ctx.r4.s64 = 1;
52161: 	// addi r3,r1,192
52162: 	ctx.r3.s64 = ctx.r1.s64 + 192;
52163: 	// bl 0x82371af8
52164: 	ctx.lr = 0x8246D328;
52165: 	sub_82371AF8(ctx, base);
52166: 	// li r5,0
52167: 	ctx.r5.s64 = 0;
52168: 	// li r4,1
52169: 	ctx.r4.s64 = 1;
52170: 	// addi r3,r1,224
52171: 	ctx.r3.s64 = ctx.r1.s64 + 224;
52172: 	// bl 0x82371af8
52173: 	ctx.lr = 0x8246D338;
52174: 	sub_82371AF8(ctx, base);
52175: 	// lwz r11,4(r26)
52176: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 4);
52177: 	// stw r30,172(r1)
52178: 	REX_STORE_U32(ctx.r1.u32 + 172, ctx.r30.u32);
52179: 	// li r10,60
52180: 	ctx.r10.s64 = 60;
52181: 	// stw r24,176(r1)
52182: 	REX_STORE_U32(ctx.r1.u32 + 176, ctx.r24.u32);
52183: 	// cmplwi cr6,r11,0
52184: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
52185: 	// stw r25,180(r1)
52186: 	REX_STORE_U32(ctx.r1.u32 + 180, ctx.r25.u32);
52187: 	// beq cr6,0x8246d360
52188: 	if (ctx.cr6.eq) goto loc_8246D360;
52189: 	// lwz r9,12(r26)
52190: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r26.u32 + 12);
52191: 	// subf r9,r11,r9
52192: 	ctx.r9.u64 = ctx.r9.u64 - ctx.r11.u64;
52193: 	// divw r31,r9,r10
52194: 	ctx.r31.u64 = uint32_t((ctx.r10.s32 && !(ctx.r9.s32 == INT32_MIN && ctx.r10.s32 == -1)) ? ctx.r9.s32 / ctx.r10.s32 : 0);
52195: loc_8246D360:
52196: 	// lwz r30,8(r26)
52197: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r26.u32 + 8);
52198: 	// subf r11,r11,r30
52199: 	ctx.r11.u64 = ctx.r30.u64 - ctx.r11.u64;
52200: 	// divw r11,r11,r10
52201: 	ctx.r11.u64 = uint32_t((ctx.r10.s32 && !(ctx.r11.s32 == INT32_MIN && ctx.r10.s32 == -1)) ? ctx.r11.s32 / ctx.r10.s32 : 0);
52202: 	// cmplw cr6,r11,r31
52203: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r31.u32, ctx.xer);
52204: 	// bge cr6,0x8246d394
52205: 	if (!ctx.cr6.lt) goto loc_8246D394;
52206: 	// cmplwi r30,0
52207: 	ctx.cr0.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
52208: 	// beq 0x8246d388
52209: 	if (ctx.cr0.eq) goto loc_8246D388;
52210: 	// addi r4,r1,128
52211: 	ctx.r4.s64 = ctx.r1.s64 + 128;
52212: 	// mr r3,r30
52213: 	ctx.r3.u64 = ctx.r30.u64;
52214: 	// bl 0x8246d4a8
52215: 	ctx.lr = 0x8246D388;
52216: 	sub_8246D4A8(ctx, base);
52217: loc_8246D388:
52218: 	// addi r11,r30,60
52219: 	ctx.r11.s64 = ctx.r30.s64 + 60;
52220: 	// stw r11,8(r26)
52221: 	REX_STORE_U32(ctx.r26.u32 + 8, ctx.r11.u32);
52222: 	// b 0x8246d3a4
52223: 	goto loc_8246D3A4;
52224: loc_8246D394:
52225: 	// addi r5,r1,128
52226: 	ctx.r5.s64 = ctx.r1.s64 + 128;
52227: 	// mr r4,r30
52228: 	ctx.r4.u64 = ctx.r30.u64;
52229: 	// mr r3,r26
52230: 	ctx.r3.u64 = ctx.r26.u64;
52231: 	// bl 0x8246d9c8
52232: 	ctx.lr = 0x8246D3A4;
52233: 	sub_8246D9C8(ctx, base);
52234: loc_8246D3A4:
52235: 	// li r5,0
52236: 	ctx.r5.s64 = 0;
52237: 	// li r4,1
52238: 	ctx.r4.s64 = 1;
52239: 	// addi r3,r1,132
52240: 	ctx.r3.s64 = ctx.r1.s64 + 132;
52241: 	// bl 0x82371af8
52242: 	ctx.lr = 0x8246D3B4;
52243: 	sub_82371AF8(ctx, base);
52244: loc_8246D3B4:
52245: 	// li r5,0
52246: 	ctx.r5.s64 = 0;
52247: 	// li r4,1
52248: 	ctx.r4.s64 = 1;
52249: 	// addi r3,r1,80
52250: 	ctx.r3.s64 = ctx.r1.s64 + 80;
52251: 	// bl 0x82371af8
52252: 	ctx.lr = 0x8246D3C4;
52253: 	sub_82371AF8(ctx, base);
52254: loc_8246D3C4:
52255: 	// addi r1,r1,368
52256: 	ctx.r1.s64 = ctx.r1.s64 + 368;
52257: 	// b 0x827566f8
52258: 	__restgprlr_24(ctx, base);
52259: 	return;
52260: }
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
--- DEFINITION sub_8259C750 lines 53558-53687 ---
53558: DEFINE_REX_FUNC(sub_8259C750) {
53559: 	REX_FUNC_PROLOGUE();
53560: 	uint32_t ea{};
53561: 	// mflr r12
53562: 	ctx.r12.u64 = ctx.lr;
53563: 	// stw r12,-8(r1)
53564: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
53565: 	// std r30,-24(r1)
53566: 	REX_STORE_U64(ctx.r1.u32 + -24, ctx.r30.u64);
53567: 	// std r31,-16(r1)
53568: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
53569: 	// stwu r1,-112(r1)
53570: 	ea = -112 + ctx.r1.u32;
53571: 	REX_STORE_U32(ea, ctx.r1.u32);
53572: 	ctx.r1.u32 = ea;
53573: 	// mr r31,r3
53574: 	ctx.r31.u64 = ctx.r3.u64;
53575: 	// mr r30,r4
53576: 	ctx.r30.u64 = ctx.r4.u64;
53577: 	// bl 0x8259c830
53578: 	ctx.lr = 0x8259C770;
53579: 	sub_8259C830(ctx, base);
53580: 	// li r9,0
53581: 	ctx.r9.s64 = 0;
53582: 	// li r8,128
53583: 	ctx.r8.s64 = 128;
53584: 	// li r7,3
53585: 	ctx.r7.s64 = 3;
53586: 	// li r6,0
53587: 	ctx.r6.s64 = 0;
53588: 	// li r5,0
53589: 	ctx.r5.s64 = 0;
53590: 	// lis r4,-32768
53591: 	ctx.r4.s64 = -2147483648;
53592: 	// mr r3,r30
53593: 	ctx.r3.u64 = ctx.r30.u64;
53594: 	// bl 0x82656e38
53595: 	ctx.lr = 0x8259C790;
53596: 	sub_82656E38(ctx, base);
53597: 	// stw r3,0(r31)
53598: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r3.u32);
53599: 	// cmpwi cr6,r3,-1
53600: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, -1, ctx.xer);
53601: 	// bne cr6,0x8259c7a4
53602: 	if (!ctx.cr6.eq) goto loc_8259C7A4;
53603: loc_8259C79C:
53604: 	// li r3,0
53605: 	ctx.r3.s64 = 0;
53606: 	// b 0x8259c818
53607: 	goto loc_8259C818;
53608: loc_8259C7A4:
53609: 	// li r4,0
53610: 	ctx.r4.s64 = 0;
53611: 	// bl 0x82657030
53612: 	ctx.lr = 0x8259C7AC;
53613: 	sub_82657030(ctx, base);
53614: 	// mr r4,r3
53615: 	ctx.r4.u64 = ctx.r3.u64;
53616: 	// cmpwi cr6,r3,-1
53617: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, -1, ctx.xer);
53618: 	// stw r3,4(r31)
53619: 	REX_STORE_U32(ctx.r31.u32 + 4, ctx.r3.u32);
53620: 	// bne cr6,0x8259c7c8
53621: 	if (!ctx.cr6.eq) goto loc_8259C7C8;
53622: loc_8259C7BC:
53623: 	// mr r3,r31
53624: 	ctx.r3.u64 = ctx.r31.u64;
53625: 	// bl 0x8259c830
53626: 	ctx.lr = 0x8259C7C4;
53627: 	sub_8259C830(ctx, base);
53628: 	// b 0x8259c79c
53629: 	goto loc_8259C79C;
53630: loc_8259C7C8:
53631: 	// lis r11,-32113
53632: 	ctx.r11.s64 = -2104557568;
53633: 	// li r5,32
53634: 	ctx.r5.s64 = 32;
53635: 	// addi r11,r11,22392
53636: 	ctx.r11.s64 = ctx.r11.s64 + 22392;
53637: 	// lwz r3,4(r11)
53638: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
53639: 	// bl 0x825fc4b0
53640: 	ctx.lr = 0x8259C7DC;
53641: 	sub_825FC4B0(ctx, base);
53642: 	// stw r3,16(r31)
53643: 	REX_STORE_U32(ctx.r31.u32 + 16, ctx.r3.u32);
53644: 	// mr r4,r3
53645: 	ctx.r4.u64 = ctx.r3.u64;
53646: 	// li r7,0
53647: 	ctx.r7.s64 = 0;
53648: 	// lwz r5,4(r31)
53649: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
53650: 	// addi r6,r31,8
53651: 	ctx.r6.s64 = ctx.r31.s64 + 8;
53652: 	// lwz r3,0(r31)
53653: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
53654: 	// bl 0x82657128
53655: 	ctx.lr = 0x8259C7F8;
53656: 	sub_82657128(ctx, base);
53657: 	// stw r3,12(r31)
53658: 	REX_STORE_U32(ctx.r31.u32 + 12, ctx.r3.u32);
53659: 	// cmpwi r3,0
53660: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
53661: 	// beq 0x8259c7bc
53662: 	if (ctx.cr0.eq) goto loc_8259C7BC;
53663: 	// lwz r3,0(r31)
53664: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
53665: 	// bl 0x82655cb0
53666: 	ctx.lr = 0x8259C80C;
53667: 	sub_82655CB0(ctx, base);
53668: 	// li r11,-1
53669: 	ctx.r11.s64 = -1;
53670: 	// lwz r3,16(r31)
53671: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 16);
53672: 	// stw r11,0(r31)
53673: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
53674: loc_8259C818:
53675: 	// addi r1,r1,112
53676: 	ctx.r1.s64 = ctx.r1.s64 + 112;
53677: 	// lwz r12,-8(r1)
53678: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
53679: 	// mtlr r12
53680: 	ctx.lr = ctx.r12.u64;
53681: 	// ld r30,-24(r1)
53682: 	ctx.r30.u64 = REX_LOAD_U64(ctx.r1.u32 + -24);
53683: 	// ld r31,-16(r1)
53684: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
53685: 	// blr 
53686: 	return;
53687: }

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
sub_823C85A0 definitions: 1
sub_8246CFB8 definitions: 1
sub_8246D160 definitions: 1
sub_8246D8E8 definitions: 1
sub_8259C750 definitions: 1
0x823C85A0 direct calls: 1; contexts printed: 1
Warnings: 0
```
<!-- REPORT-LOADING-END -->
