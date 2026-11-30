# Shop investigation: searches and follow-up traces

Historical companion to SHOP_FUNCTIONS.md and SHOP_FILTERS.md. These five exports cover early map and binary searches, a generated-source sample, later direct callers of a candidate price-related accessor, and candidate buy-filter/table-pointer tracing. They are static evidence, not runtime traces. Direct-caller and displacement searches may miss indirect calls or alternate addressing; candidates do not prove execution, table identity, pointer provenance or exact gameplay behavior. Read the research journal for later interpretation and corrections.

## Transcript provenance

Each section reproduces the complete text exported by project storage. Project-export SHA-256 describes the exported bytes, not necessarily the user's original local file. CRLF and CR are normalized to LF, and any UTF-8 BOM is retained as a Unicode character. A separate SHA-256 covers the normalized UTF-8 transcript. Original line endings and project revision history are not preserved; retain the independent local backup and relevant scripts, generated sources and screenshots. Paths and timestamps inside transcripts are historical evidence, not instructions.

## shop-map-search-20261128-174744.txt

Historical project path: `harmonyrecomp/research/shop-map-search-20261128-174744.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `a0dedeb4d809f736f995d3ecab5c0ec3995bece30573655508e6a474217788db`  
Normalized transcript SHA-256: `fcdc341ef57deaccb9679961fe19be5403c9eb21abefa4c33d54f06e9e55c2d3`

<!-- BEGIN TRANSCRIPT: shop-map-search-20261128-174744.txt -->
````text
﻿Map: D:\Games\Retro\Recompiles\harmonyrecomp\harmonyrecomp.map
Search: shop, store, buy, sell, purchase, merchant

=== First 25 lines: map format ===
1:  harmonyrecomp
2: 
3:  Timestamp is 6b0aa572 (Sat Nov 28 10:57:06 2026)
4: 
5:  Preferred load address is 0000000140000000
6: 
7:  Start         Length     Name                   Class
8:  0001:00000000 02c262a8H .text                   CODE
9:  0001:02c262b0 0000000cH .text$di                CODE
10:  0001:02c262c0 00004a42H .text$mn                CODE
11:  0001:02c2ad10 00000036H .text$mn$00             CODE
12:  0001:02c2ad50 0000003eH .text$x                 CODE
13:  0001:02c2ad90 00000061H .text$yd                CODE
14:  0002:00000000 0001b100H .rdata                  DATA
15:  0002:0001b100 00000028H .rdata$T                DATA
16:  0002:0001b128 00000074H .rdata$r                DATA
17:  0002:00022a10 00000038H .00cfg                  DATA
18:  0002:00022a48 00000008H .CRT$XCA                DATA
19:  0002:00022a50 00000008H .CRT$XCAA               DATA
20:  0002:00022a58 00000008H .CRT$XCL                DATA
21:  0002:00022a60 00000058H .CRT$XCU                DATA
22:  0002:00022ab8 00000008H .CRT$XCZ                DATA
23:  0002:00022ac0 00000008H .CRT$XIA                DATA
24:  0002:00022ac8 00000008H .CRT$XIAA               DATA
25:  0002:00022ad0 00000008H .CRT$XIAC               DATA

=== Matching lines ===
1091:  0001:00047800       ?StorePeers@OnlineTab@harmony@@AEAAXXZ 0000000140048800     online_menu.cpp.obj
71265:  0001:02c2afc0       ?CheckStore@MMIOHandler@runtime@rex@@QEAA_NII@Z 0000000142c2bfc0     rexruntime:rexruntime.dll
71392:  0001:02c2b7b0       ?XamUserCheckPrivilege_entry@xam@kernel@rex@@YAIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@3@@Z 0000000142c2c7b0     rexruntime:rexruntime.dll
71395:  0001:02c2b7e0       ?XamUserGetXUID_entry@xam@kernel@rex@@YAHIIV?$MappedPtr@U?$endian_store@_K$00@rex@@@3@@Z 0000000142c2c7e0     rexruntime:rexruntime.dll
75365:  0002:00020976       ??_C@_0FO@MKMBNPAA@To?5restore?5a?5backup?0?5quit?5the?5ga@ 0000000142c4e976     graphics_menu.cpp.obj
75659:  0002:00024230       __imp_?CheckStore@MMIOHandler@runtime@rex@@QEAA_NII@Z 0000000142c52230     rexruntime:rexruntime.dll
75786:  0002:00024628       __imp_?XamUserCheckPrivilege_entry@xam@kernel@rex@@YAIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@3@@Z 0000000142c52628     rexruntime:rexruntime.dll
75789:  0002:00024640       __imp_?XamUserGetXUID_entry@xam@kernel@rex@@YAHIIV?$MappedPtr@U?$endian_store@_K$00@rex@@@3@@Z 0000000142c52640     rexruntime:rexruntime.dll
77552:  0001:000479d0       ?dtor$27@?0??StorePeers@OnlineTab@harmony@@AEAAXXZ@4HA 00000001400489d0     online_menu.cpp.obj
77842:  0001:0005d1e0       ??$HostToGuestFunction@$MP6AHIIV?$MappedPtr@U?$endian_store@_K$00@rex@@@rex@@@Z1?XamUserGetXUID@?A0x40B6F4EE@netplay@harmony@@YAHII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 000000014005e1e0     hooks.cpp.obj
77844:  0001:0005d3b0       ??$HostToGuestFunction@$MP6AIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XamUserCheckPrivilege@?A0x40B6F4EE@netplay@harmony@@YAIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 000000014005e3b0     hooks.cpp.obj
77845:  0001:0005d440       ??$HostToGuestFunction@$MP6AIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XamSessionCreateHandle@?A0x40B6F4EE@netplay@harmony@@YAI0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 000000014005e440     hooks.cpp.obj
77846:  0001:0005d4c0       ??$HostToGuestFunction@$MP6AIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XamSessionRefObjByHandle@?A0x40B6F4EE@netplay@harmony@@YAII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 000000014005e4c0     hooks.cpp.obj
77853:  0001:0005dad0       ??$HostToGuestFunction@$MP6AIIV?$MappedPtr@UXNADDR@guest@netplay@harmony@@@rex@@V?$MappedPtr@UXNKID@guest@netplay@harmony@@@2@V?$MappedPtr@U?$endian_store@I$00@rex@@@2@@Z1?XNetXnAddrToInAddr@?A0x40B6F4EE@netplay@harmony@@YAII012@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 000000014005ead0     hooks.cpp.obj
77854:  0001:0005dcd0       ?dtor$24@?0???$HostToGuestFunction@$MP6AIIV?$MappedPtr@UXNADDR@guest@netplay@harmony@@@rex@@V?$MappedPtr@UXNKID@guest@netplay@harmony@@@2@V?$MappedPtr@U?$endian_store@I$00@rex@@@2@@Z1?XNetXnAddrToInAddr@?A0x40B6F4EE@netplay@harmony@@YAII012@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z@4HA 000000014005ecd0     hooks.cpp.obj
77867:  0001:0005e590       ??$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 000000014005f590     hooks.cpp.obj
77868:  0001:0005f220       ?dtor$191@?0???$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z@4HA 0000000140060220     hooks.cpp.obj
77869:  0001:0005f270       ?dtor$192@?0???$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z@4HA 0000000140060270     hooks.cpp.obj
77870:  0001:0005f2b0       ?dtor$193@?0???$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z@4HA 00000001400602b0     hooks.cpp.obj
77871:  0001:0005f300       ?dtor$194@?0???$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z@4HA 0000000140060300     hooks.cpp.obj
77872:  0001:0005f350       ?dtor$195@?0???$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z@4HA 0000000140060350     hooks.cpp.obj
77873:  0001:0005f3a0       ?dtor$198@?0???$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z@4HA 00000001400603a0     hooks.cpp.obj
77874:  0001:0005f3f0       ?dtor$199@?0???$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z@4HA 00000001400603f0     hooks.cpp.obj
77875:  0001:0005f430       ?dtor$200@?0???$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z@4HA 0000000140060430     hooks.cpp.obj
77876:  0001:0005f4a0       ?dtor$204@?0???$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z@4HA 00000001400604a0     hooks.cpp.obj
77883:  0001:0005f970       ??1<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@QEAA@XZ 0000000140060970     hooks.cpp.obj
77884:  0001:0005f9f0       ??1?$vector@UTarget@?1??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@V?$allocator@UTarget@?1??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@@std@@QEAA@XZ 00000001400609f0     hooks.cpp.obj
77885:  0001:0005fa50       ?_Xlength@?$vector@UTarget@?1??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@V?$allocator@UTarget@?1??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@@std@@CAXXZ 0000000140060a50     hooks.cpp.obj
77889:  0001:0005fb10       ??$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z 0000000140060b10     hooks.cpp.obj
77890:  0001:00060420       ?dtor$60@?0???$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z@4HA 0000000140061420     hooks.cpp.obj
77891:  0001:00060460       ?dtor$61@?0???$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z@4HA 0000000140061460     hooks.cpp.obj
77892:  0001:000604a0       ?dtor$62@?0???$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z@4HA 00000001400614a0     hooks.cpp.obj
77893:  0001:000604e0       ?dtor$131@?0???$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z@4HA 00000001400614e0     hooks.cpp.obj
77894:  0001:00060510       ?dtor$132@?0???$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z@4HA 0000000140061510     hooks.cpp.obj
77895:  0001:00060550       ?dtor$133@?0???$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z@4HA 0000000140061550     hooks.cpp.obj
77896:  0001:00060590       ?dtor$135@?0???$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z@4HA 0000000140061590     hooks.cpp.obj
77897:  0001:000605c0       ?dtor$136@?0???$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z@4HA 00000001400615c0     hooks.cpp.obj
77898:  0001:00060600       ?dtor$137@?0???$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z@4HA 0000000140061600     hooks.cpp.obj
77899:  0001:00060640       ?dtor$138@?0???$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z@4HA 0000000140061640     hooks.cpp.obj
77900:  0001:00060680       ??1?$unique_ptr@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@U?$default_delete@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@@2@@std@@QEAA@XZ 0000000140061680     hooks.cpp.obj
80930:  0002:00034de0       $cppxdata$?StorePeers@OnlineTab@harmony@@AEAAXXZ 0000000142c62de0     online_menu.cpp.obj
80931:  0002:00034e08       $stateUnwindMap$?StorePeers@OnlineTab@harmony@@AEAAXXZ 0000000142c62e08     online_menu.cpp.obj
80932:  0002:00034e10       $ip2state$?StorePeers@OnlineTab@harmony@@AEAAXXZ 0000000142c62e10     online_menu.cpp.obj
81140:  0002:00038acc       $cppxdata$??$HostToGuestFunction@$MP6AIIV?$MappedPtr@UXNADDR@guest@netplay@harmony@@@rex@@V?$MappedPtr@UXNKID@guest@netplay@harmony@@@2@V?$MappedPtr@U?$endian_store@I$00@rex@@@2@@Z1?XNetXnAddrToInAddr@?A0x40B6F4EE@netplay@harmony@@YAII012@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 0000000142c66acc     hooks.cpp.obj
81141:  0002:00038af4       $stateUnwindMap$??$HostToGuestFunction@$MP6AIIV?$MappedPtr@UXNADDR@guest@netplay@harmony@@@rex@@V?$MappedPtr@UXNKID@guest@netplay@harmony@@@2@V?$MappedPtr@U?$endian_store@I$00@rex@@@2@@Z1?XNetXnAddrToInAddr@?A0x40B6F4EE@netplay@harmony@@YAII012@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 0000000142c66af4     hooks.cpp.obj
81142:  0002:00038afc       $ip2state$??$HostToGuestFunction@$MP6AIIV?$MappedPtr@UXNADDR@guest@netplay@harmony@@@rex@@V?$MappedPtr@UXNKID@guest@netplay@harmony@@@2@V?$MappedPtr@U?$endian_store@I$00@rex@@@2@@Z1?XNetXnAddrToInAddr@?A0x40B6F4EE@netplay@harmony@@YAII012@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 0000000142c66afc     hooks.cpp.obj
81146:  0002:00038d9c       $cppxdata$??$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 0000000142c66d9c     hooks.cpp.obj
81147:  0002:00038dc4       $stateUnwindMap$??$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 0000000142c66dc4     hooks.cpp.obj
81148:  0002:00038e0c       $ip2state$??$HostToGuestFunction@$MP6AIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z1?XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIII0@Z@ppc@rex@@YAXAEAUPPCContext@@PEAE@Z 0000000142c66e0c     hooks.cpp.obj
81152:  0002:00039120       $cppxdata$??$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z 0000000142c67120     hooks.cpp.obj
81153:  0002:00039148       $stateUnwindMap$??$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z 0000000142c67148     hooks.cpp.obj
81154:  0002:00039198       $ip2state$??$_Invoke@V?$tuple@V<lambda_0>@?0??XNetQosLookup@?A0x40B6F4EE@netplay@harmony@@YAIIIIIIIIIIIIIV?$MappedPtr@U?$endian_store@I$00@rex@@@rex@@@Z@@std@@$0A@@thread@std@@CAIPEAX@Z 0000000142c67198     hooks.cpp.obj

Total lines scanned: 82982
Total matching lines: 52
Matches included: 52

````
<!-- END TRANSCRIPT: shop-map-search-20261128-174744.txt -->

## generated-code-sample-20261128-174857.txt

Historical project path: `harmonyrecomp/research/generated-code-sample-20261128-174857.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `4746a44caf20d55a7b11b7f499bb788197745ecd611f47d994e43bc96593d580`  
Normalized transcript SHA-256: `8e2df4912e98b94186fc63442da218c2931c9b352769511c80d1afa1b5641f1d`

<!-- BEGIN TRANSCRIPT: generated-code-sample-20261128-174857.txt -->
````text
﻿=== Generated source files ===
Matching source files: 68
harmonyrecomp_init.cpp - 1081173 bytes
harmonyrecomp_recomp.0.cpp - 2087559 bytes
harmonyrecomp_recomp.1.cpp - 2096174 bytes
harmonyrecomp_recomp.10.cpp - 2069393 bytes
harmonyrecomp_recomp.11.cpp - 2046185 bytes
harmonyrecomp_recomp.12.cpp - 2075005 bytes
harmonyrecomp_recomp.13.cpp - 2065369 bytes
harmonyrecomp_recomp.14.cpp - 2090625 bytes
harmonyrecomp_recomp.15.cpp - 2096838 bytes
harmonyrecomp_recomp.16.cpp - 2095759 bytes
harmonyrecomp_recomp.17.cpp - 2089874 bytes
harmonyrecomp_recomp.18.cpp - 2093909 bytes
harmonyrecomp_recomp.19.cpp - 2071416 bytes
harmonyrecomp_recomp.2.cpp - 2096157 bytes
harmonyrecomp_recomp.20.cpp - 2096553 bytes
harmonyrecomp_recomp.21.cpp - 2042140 bytes
harmonyrecomp_recomp.22.cpp - 2094981 bytes
harmonyrecomp_recomp.23.cpp - 2095474 bytes
harmonyrecomp_recomp.24.cpp - 2093017 bytes
harmonyrecomp_recomp.25.cpp - 2034407 bytes

=== First 120 lines of: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default\harmonyrecomp_recomp.0.cpp ===
1: #include "harmonyrecomp_init.h"
2: 
3: DEFINE_REX_FUNC(sub_82220000) {
4: 	REX_FUNC_PROLOGUE();
5: 	// cmplwi cr6,r3,0
6: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
7: 	// beqlr cr6
8: 	if (ctx.cr6.eq) return;
9: 	// lwz r11,0(r3)
10: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
11: 	// li r4,1
12: 	ctx.r4.s64 = 1;
13: 	// lwz r11,0(r11)
14: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
15: 	// mtctr r11
16: 	ctx.ctr.u64 = ctx.r11.u64;
17: 	// bctr 
18: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
19: 	return;
20: }
21: 
22: DEFINE_REX_FUNC(sub_82220020) {
23: 	REX_FUNC_PROLOGUE();
24: 	// li r3,1
25: 	ctx.r3.s64 = 1;
26: 	// blr 
27: 	return;
28: }
29: 
30: DEFINE_REX_FUNC(sub_82220028) {
31: 	REX_FUNC_PROLOGUE();
32: 	// cmplwi cr6,r4,1
33: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, 1, ctx.xer);
34: 	// blt cr6,0x82220038
35: 	if (ctx.cr6.lt) goto loc_82220038;
36: 	// li r3,0
37: 	ctx.r3.s64 = 0;
38: 	// bnelr cr6
39: 	if (!ctx.cr6.eq) return;
40: loc_82220038:
41: 	// li r3,1
42: 	ctx.r3.s64 = 1;
43: 	// blr 
44: 	return;
45: }
46: 
47: DEFINE_REX_FUNC(sub_82220040) {
48: 	REX_FUNC_PROLOGUE();
49: 	uint32_t ea{};
50: 	// mflr r12
51: 	ctx.r12.u64 = ctx.lr;
52: 	// stw r12,-8(r1)
53: 	REX_STORE_U32(ctx.r1.u32 + -8, ctx.r12.u32);
54: 	// std r31,-16(r1)
55: 	REX_STORE_U64(ctx.r1.u32 + -16, ctx.r31.u64);
56: 	// stwu r1,-96(r1)
57: 	ea = -96 + ctx.r1.u32;
58: 	REX_STORE_U32(ea, ctx.r1.u32);
59: 	ctx.r1.u32 = ea;
60: 	// lis r11,-32226
61: 	ctx.r11.s64 = -2111963136;
62: 	// mr r31,r3
63: 	ctx.r31.u64 = ctx.r3.u64;
64: 	// addi r11,r11,1052
65: 	ctx.r11.s64 = ctx.r11.s64 + 1052;
66: 	// clrlwi. r10,r4,31
67: 	ctx.r10.u64 = ctx.r4.u32 & 0x1;
68: 	ctx.cr0.compare<int32_t>(ctx.r10.s32, 0, ctx.xer);
69: 	// stw r11,0(r3)
70: 	REX_STORE_U32(ctx.r3.u32 + 0, ctx.r11.u32);
71: 	// beq 0x8222006c
72: 	if (ctx.cr0.eq) goto loc_8222006C;
73: 	// bl 0x825fc588
74: 	ctx.lr = 0x8222006C;
75: 	sub_825FC588(ctx, base);
76: loc_8222006C:
77: 	// mr r3,r31
78: 	ctx.r3.u64 = ctx.r31.u64;
79: 	// addi r1,r1,96
80: 	ctx.r1.s64 = ctx.r1.s64 + 96;
81: 	// lwz r12,-8(r1)
82: 	ctx.r12.u64 = REX_LOAD_U32(ctx.r1.u32 + -8);
83: 	// mtlr r12
84: 	ctx.lr = ctx.r12.u64;
85: 	// ld r31,-16(r1)
86: 	ctx.r31.u64 = REX_LOAD_U64(ctx.r1.u32 + -16);
87: 	// blr 
88: 	return;
89: }
90: 
91: DEFINE_REX_FUNC(sub_82220088) {
92: 	REX_FUNC_PROLOGUE();
93: 	uint32_t ea{};
94: 	// mflr r12
95: 	ctx.r12.u64 = ctx.lr;
96: 	// bl 0x827566b4
97: 	ctx.lr = 0x82220090;
98: 	__savegprlr_27(ctx, base);
99: 	// stwu r1,-288(r1)
100: 	ea = -288 + ctx.r1.u32;
101: 	REX_STORE_U32(ea, ctx.r1.u32);
102: 	ctx.r1.u32 = ea;
103: 	// mr r30,r3
104: 	ctx.r30.u64 = ctx.r3.u64;
105: 	// lwz r3,0(r3)
106: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
107: 	// mr r31,r4
108: 	ctx.r31.u64 = ctx.r4.u64;
109: 	// lwz r11,0(r3)
110: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
111: 	// lwz r11,56(r11)
112: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 56);
113: 	// mtctr r11
114: 	ctx.ctr.u64 = ctx.r11.u64;
115: 	// bctrl 
116: 	ctx.lr = 0x822200B0;
117: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
118: 	// lis r10,-32226
119: 	ctx.r10.s64 = -2111963136;
120: 	// lwz r29,0(r30)

=== Sample generated-looking map symbols ===
1397:  0001:001406d0       sub_82220000               00000001401416d0     harmonyrecomp_recomp.0.cpp.obj
1398:  0001:001406d0       __imp__sub_82220000        00000001401416d0     harmonyrecomp_recomp.0.cpp.obj
1399:  0001:001407c0       sub_82220020               00000001401417c0     harmonyrecomp_recomp.0.cpp.obj
1400:  0001:001407c0       __imp__sub_82220020        00000001401417c0     harmonyrecomp_recomp.0.cpp.obj
1401:  0001:001407d0       sub_82220028               00000001401417d0     harmonyrecomp_recomp.0.cpp.obj
1402:  0001:001407d0       __imp__sub_82220028        00000001401417d0     harmonyrecomp_recomp.0.cpp.obj
1403:  0001:00140810       sub_82220040               0000000140141810     harmonyrecomp_recomp.0.cpp.obj
1404:  0001:00140810       __imp__sub_82220040        0000000140141810     harmonyrecomp_recomp.0.cpp.obj
1405:  0001:00140980       sub_82220088               0000000140141980     harmonyrecomp_recomp.0.cpp.obj
1406:  0001:00140980       __imp__sub_82220088        0000000140141980     harmonyrecomp_recomp.0.cpp.obj
1407:  0001:00141880       sub_822202B8               0000000140142880     harmonyrecomp_recomp.0.cpp.obj
1408:  0001:00141880       __imp__sub_822202B8        0000000140142880     harmonyrecomp_recomp.0.cpp.obj
1409:  0001:00142240       sub_82220498               0000000140143240     harmonyrecomp_recomp.0.cpp.obj
1410:  0001:00142240       __imp__sub_82220498        0000000140143240     harmonyrecomp_recomp.0.cpp.obj
1411:  0001:00142350       sub_822204C8               0000000140143350     harmonyrecomp_recomp.0.cpp.obj
1412:  0001:00142350       __imp__sub_822204C8        0000000140143350     harmonyrecomp_recomp.0.cpp.obj
1413:  0001:00142640       sub_82220558               0000000140143640     harmonyrecomp_recomp.0.cpp.obj
1414:  0001:00142640       __imp__sub_82220558        0000000140143640     harmonyrecomp_recomp.0.cpp.obj
1415:  0001:00142750       sub_82220588               0000000140143750     harmonyrecomp_recomp.0.cpp.obj
1416:  0001:00142750       __imp__sub_82220588        0000000140143750     harmonyrecomp_recomp.0.cpp.obj

````
<!-- END TRANSCRIPT: generated-code-sample-20261128-174857.txt -->

## shop-binary-strings-20261128-174956.txt

Historical project path: `harmonyrecomp/research/shop-binary-strings-20261128-174956.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `d88bed5430914997a4819a65c4853bead195c6c961592ad41134710fbcb9e361`  
Normalized transcript SHA-256: `c509c34389dada9b36f4b3796a24193180a6848367892186d7fa2e682559f7d7`

<!-- BEGIN TRANSCRIPT: shop-binary-strings-20261128-174956.txt -->
````text
﻿Read-only binary string search
Offsets are file offsets, not runtime addresses.

=== assets\default.xex ===
File size: 3448832 bytes

=== assets\default.xexp ===
File size: 720896 bytes

=== harmonyrecomp.exe ===
File size: 48153600 bytes


````
<!-- END TRANSCRIPT: shop-binary-strings-20261128-174956.txt -->

## price-getter-callers-20261128-180319.txt

Historical project path: `harmonyrecomp/research/price-getter-callers-20261128-180319.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `0bde5a2eb900a8180feb49f5d9501a8b4d6a05f0df595167631b207fb10b6ac2`  
Normalized transcript SHA-256: `b0a6beef33b77988ad9af17de868bf6a847ef4d74e056d1d33e80e58fe763d87`

<!-- BEGIN TRANSCRIPT: price-getter-callers-20261128-180319.txt -->
````text
﻿Read-only direct callers of sub_823C9C98
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Indirect calls and runtime behavior are not established.

=== Call 1 in sub_823E2B60 : harmonyrecomp_recomp.17.cpp:11969 ===
11939: 	// bl 0x827566a8
11940: 	ctx.lr = 0x823E2B68;
11941: 	__savegprlr_24(ctx, base);
11942: 	// stwu r1,-160(r1)
11943: 	ea = -160 + ctx.r1.u32;
11944: 	REX_STORE_U32(ea, ctx.r1.u32);
11945: 	ctx.r1.u32 = ea;
11946: 	// mr r26,r3
11947: 	ctx.r26.u64 = ctx.r3.u64;
11948: 	// mr r25,r4
11949: 	ctx.r25.u64 = ctx.r4.u64;
11950: 	// cmplw cr6,r3,r4
11951: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r4.u32, ctx.xer);
11952: 	// beq cr6,0x823e2c1c
11953: 	if (ctx.cr6.eq) goto loc_823E2C1C;
11954: 	// addi r31,r3,4
11955: 	ctx.r31.s64 = ctx.r3.s64 + 4;
11956: 	// b 0x823e2c14
11957: 	goto loc_823E2C14;
11958: loc_823E2B84:
11959: 	// lwz r29,0(r31)
11960: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
11961: 	// mr r28,r31
11962: 	ctx.r28.u64 = ctx.r31.u64;
11963: 	// lwz r30,0(r26)
11964: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
11965: 	// mr r3,r29
11966: 	ctx.r3.u64 = ctx.r29.u64;
11967: 	// bl 0x823c9c98
11968: 	ctx.lr = 0x823E2B98;
11969: 	sub_823C9C98(ctx, base);
11970: 	// mr r27,r3
11971: 	ctx.r27.u64 = ctx.r3.u64;
11972: 	// mr r3,r30
11973: 	ctx.r3.u64 = ctx.r30.u64;
11974: 	// bl 0x823c9c98
11975: 	ctx.lr = 0x823E2BA4;
11976: 	sub_823C9C98(ctx, base);
11977: 	// cmplw cr6,r27,r3
11978: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, ctx.r3.u32, ctx.xer);
11979: 	// ble cr6,0x823e2bd4
11980: 	if (!ctx.cr6.gt) goto loc_823E2BD4;
11981: 	// mr r11,r31
11982: 	ctx.r11.u64 = ctx.r31.u64;
11983: 	// cmplw cr6,r26,r31
11984: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, ctx.r31.u32, ctx.xer);
11985: 	// beq cr6,0x823e2bcc
11986: 	if (ctx.cr6.eq) goto loc_823E2BCC;
11987: 	// li r10,4
11988: 	ctx.r10.s64 = 4;
11989: loc_823E2BBC:
11990: 	// lwzu r9,-4(r11)
11991: 	ea = -4 + ctx.r11.u32;
11992: 	ctx.r9.u64 = REX_LOAD_U32(ea);
11993: 	ctx.r11.u32 = ea;
11994: 	// cmplw cr6,r11,r26
11995: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r26.u32, ctx.xer);
11996: 	// stwx r9,r10,r11
11997: 	REX_STORE_U32(ctx.r10.u32 + ctx.r11.u32, ctx.r9.u32);
11998: 	// bne cr6,0x823e2bbc
11999: 	if (!ctx.cr6.eq) goto loc_823E2BBC;
12000: loc_823E2BCC:
12001: 	// stw r29,0(r26)
12002: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r29.u32);
12003: 	// b 0x823e2c10
12004: 	goto loc_823E2C10;
12005: loc_823E2BD4:
12006: 	// lwz r27,-4(r31)
12007: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r31.u32 + -4);
12008: 	// addi r30,r31,-4
12009: 	ctx.r30.s64 = ctx.r31.s64 + -4;
12010: 	// b 0x823e2bf0
12011: 	goto loc_823E2BF0;
12012: loc_823E2BE0:
12013: 	// lwz r11,0(r30)
12014: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
12015: 	// stw r11,0(r28)
12016: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r11.u32);
12017: 	// mr r28,r30
12018: 	ctx.r28.u64 = ctx.r30.u64;
12019: 	// lwzu r27,-4(r30)
12020: 	ea = -4 + ctx.r30.u32;
12021: 	ctx.r27.u64 = REX_LOAD_U32(ea);
12022: 	ctx.r30.u32 = ea;
12023: loc_823E2BF0:
12024: 	// mr r3,r29
12025: 	ctx.r3.u64 = ctx.r29.u64;
12026: 	// bl 0x823c9c98
12027: 	ctx.lr = 0x823E2BF8;
12028: 	sub_823C9C98(ctx, base);
12029: 	// mr r24,r3

=== Call 2 in sub_823E2B60 : harmonyrecomp_recomp.17.cpp:11976 ===
11946: 	// mr r26,r3
11947: 	ctx.r26.u64 = ctx.r3.u64;
11948: 	// mr r25,r4
11949: 	ctx.r25.u64 = ctx.r4.u64;
11950: 	// cmplw cr6,r3,r4
11951: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, ctx.r4.u32, ctx.xer);
11952: 	// beq cr6,0x823e2c1c
11953: 	if (ctx.cr6.eq) goto loc_823E2C1C;
11954: 	// addi r31,r3,4
11955: 	ctx.r31.s64 = ctx.r3.s64 + 4;
11956: 	// b 0x823e2c14
11957: 	goto loc_823E2C14;
11958: loc_823E2B84:
11959: 	// lwz r29,0(r31)
11960: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
11961: 	// mr r28,r31
11962: 	ctx.r28.u64 = ctx.r31.u64;
11963: 	// lwz r30,0(r26)
11964: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
11965: 	// mr r3,r29
11966: 	ctx.r3.u64 = ctx.r29.u64;
11967: 	// bl 0x823c9c98
11968: 	ctx.lr = 0x823E2B98;
11969: 	sub_823C9C98(ctx, base);
11970: 	// mr r27,r3
11971: 	ctx.r27.u64 = ctx.r3.u64;
11972: 	// mr r3,r30
11973: 	ctx.r3.u64 = ctx.r30.u64;
11974: 	// bl 0x823c9c98
11975: 	ctx.lr = 0x823E2BA4;
11976: 	sub_823C9C98(ctx, base);
11977: 	// cmplw cr6,r27,r3
11978: 	ctx.cr6.compare<uint32_t>(ctx.r27.u32, ctx.r3.u32, ctx.xer);
11979: 	// ble cr6,0x823e2bd4
11980: 	if (!ctx.cr6.gt) goto loc_823E2BD4;
11981: 	// mr r11,r31
11982: 	ctx.r11.u64 = ctx.r31.u64;
11983: 	// cmplw cr6,r26,r31
11984: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, ctx.r31.u32, ctx.xer);
11985: 	// beq cr6,0x823e2bcc
11986: 	if (ctx.cr6.eq) goto loc_823E2BCC;
11987: 	// li r10,4
11988: 	ctx.r10.s64 = 4;
11989: loc_823E2BBC:
11990: 	// lwzu r9,-4(r11)
11991: 	ea = -4 + ctx.r11.u32;
11992: 	ctx.r9.u64 = REX_LOAD_U32(ea);
11993: 	ctx.r11.u32 = ea;
11994: 	// cmplw cr6,r11,r26
11995: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r26.u32, ctx.xer);
11996: 	// stwx r9,r10,r11
11997: 	REX_STORE_U32(ctx.r10.u32 + ctx.r11.u32, ctx.r9.u32);
11998: 	// bne cr6,0x823e2bbc
11999: 	if (!ctx.cr6.eq) goto loc_823E2BBC;
12000: loc_823E2BCC:
12001: 	// stw r29,0(r26)
12002: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r29.u32);
12003: 	// b 0x823e2c10
12004: 	goto loc_823E2C10;
12005: loc_823E2BD4:
12006: 	// lwz r27,-4(r31)
12007: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r31.u32 + -4);
12008: 	// addi r30,r31,-4
12009: 	ctx.r30.s64 = ctx.r31.s64 + -4;
12010: 	// b 0x823e2bf0
12011: 	goto loc_823E2BF0;
12012: loc_823E2BE0:
12013: 	// lwz r11,0(r30)
12014: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
12015: 	// stw r11,0(r28)
12016: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r11.u32);
12017: 	// mr r28,r30
12018: 	ctx.r28.u64 = ctx.r30.u64;
12019: 	// lwzu r27,-4(r30)
12020: 	ea = -4 + ctx.r30.u32;
12021: 	ctx.r27.u64 = REX_LOAD_U32(ea);
12022: 	ctx.r30.u32 = ea;
12023: loc_823E2BF0:
12024: 	// mr r3,r29
12025: 	ctx.r3.u64 = ctx.r29.u64;
12026: 	// bl 0x823c9c98
12027: 	ctx.lr = 0x823E2BF8;
12028: 	sub_823C9C98(ctx, base);
12029: 	// mr r24,r3
12030: 	ctx.r24.u64 = ctx.r3.u64;
12031: 	// mr r3,r27
12032: 	ctx.r3.u64 = ctx.r27.u64;
12033: 	// bl 0x823c9c98
12034: 	ctx.lr = 0x823E2C04;
12035: 	sub_823C9C98(ctx, base);
12036: 	// cmplw cr6,r24,r3

=== Call 3 in sub_823E2B60 : harmonyrecomp_recomp.17.cpp:12028 ===
11998: 	// bne cr6,0x823e2bbc
11999: 	if (!ctx.cr6.eq) goto loc_823E2BBC;
12000: loc_823E2BCC:
12001: 	// stw r29,0(r26)
12002: 	REX_STORE_U32(ctx.r26.u32 + 0, ctx.r29.u32);
12003: 	// b 0x823e2c10
12004: 	goto loc_823E2C10;
12005: loc_823E2BD4:
12006: 	// lwz r27,-4(r31)
12007: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r31.u32 + -4);
12008: 	// addi r30,r31,-4
12009: 	ctx.r30.s64 = ctx.r31.s64 + -4;
12010: 	// b 0x823e2bf0
12011: 	goto loc_823E2BF0;
12012: loc_823E2BE0:
12013: 	// lwz r11,0(r30)
12014: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
12015: 	// stw r11,0(r28)
12016: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r11.u32);
12017: 	// mr r28,r30
12018: 	ctx.r28.u64 = ctx.r30.u64;
12019: 	// lwzu r27,-4(r30)
12020: 	ea = -4 + ctx.r30.u32;
12021: 	ctx.r27.u64 = REX_LOAD_U32(ea);
12022: 	ctx.r30.u32 = ea;
12023: loc_823E2BF0:
12024: 	// mr r3,r29
12025: 	ctx.r3.u64 = ctx.r29.u64;
12026: 	// bl 0x823c9c98
12027: 	ctx.lr = 0x823E2BF8;
12028: 	sub_823C9C98(ctx, base);
12029: 	// mr r24,r3
12030: 	ctx.r24.u64 = ctx.r3.u64;
12031: 	// mr r3,r27
12032: 	ctx.r3.u64 = ctx.r27.u64;
12033: 	// bl 0x823c9c98
12034: 	ctx.lr = 0x823E2C04;
12035: 	sub_823C9C98(ctx, base);
12036: 	// cmplw cr6,r24,r3
12037: 	ctx.cr6.compare<uint32_t>(ctx.r24.u32, ctx.r3.u32, ctx.xer);
12038: 	// bgt cr6,0x823e2be0
12039: 	if (ctx.cr6.gt) goto loc_823E2BE0;
12040: 	// stw r29,0(r28)
12041: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r29.u32);
12042: loc_823E2C10:
12043: 	// addi r31,r31,4
12044: 	ctx.r31.s64 = ctx.r31.s64 + 4;
12045: loc_823E2C14:
12046: 	// cmplw cr6,r31,r25
12047: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r25.u32, ctx.xer);
12048: 	// bne cr6,0x823e2b84
12049: 	if (!ctx.cr6.eq) goto loc_823E2B84;
12050: loc_823E2C1C:
12051: 	// addi r1,r1,160
12052: 	ctx.r1.s64 = ctx.r1.s64 + 160;
12053: 	// b 0x827566f8
12054: 	__restgprlr_24(ctx, base);
12055: 	return;
12056: }
12057: 
12058: DEFINE_REX_FUNC(sub_823E2C28) {
12059: 	REX_FUNC_PROLOGUE();
12060: 	uint32_t ea{};
12061: 	// mflr r12
12062: 	ctx.r12.u64 = ctx.lr;
12063: 	// bl 0x82756698
12064: 	ctx.lr = 0x823E2C30;
12065: 	__savegprlr_20(ctx, base);
12066: 	// stwu r1,-224(r1)
12067: 	ea = -224 + ctx.r1.u32;
12068: 	REX_STORE_U32(ea, ctx.r1.u32);
12069: 	ctx.r1.u32 = ea;
12070: 	// mr r21,r3
12071: 	ctx.r21.u64 = ctx.r3.u64;
12072: 	// mr r20,r4
12073: 	ctx.r20.u64 = ctx.r4.u64;
12074: 	// mr r28,r5
12075: 	ctx.r28.u64 = ctx.r5.u64;
12076: 	// mr r22,r6
12077: 	ctx.r22.u64 = ctx.r6.u64;
12078: 	// mr r26,r7
12079: 	ctx.r26.u64 = ctx.r7.u64;
12080: 	// cmpwi cr6,r5,32
12081: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 32, ctx.xer);
12082: 	// blt cr6,0x823e2c70
12083: 	if (ctx.cr6.lt) goto loc_823E2C70;
12084: 	// rlwinm r31,r5,27,5,31
12085: 	ctx.r31.u64 = __builtin_rotateleft64(ctx.r5.u32 | (ctx.r5.u64 << 32), 27) & 0x7FFFFFF;
12086: loc_823E2C54:
12087: 	// addi r30,r3,128
12088: 	ctx.r30.s64 = ctx.r3.s64 + 128;

=== Call 4 in sub_823E2B60 : harmonyrecomp_recomp.17.cpp:12035 ===
12005: loc_823E2BD4:
12006: 	// lwz r27,-4(r31)
12007: 	ctx.r27.u64 = REX_LOAD_U32(ctx.r31.u32 + -4);
12008: 	// addi r30,r31,-4
12009: 	ctx.r30.s64 = ctx.r31.s64 + -4;
12010: 	// b 0x823e2bf0
12011: 	goto loc_823E2BF0;
12012: loc_823E2BE0:
12013: 	// lwz r11,0(r30)
12014: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
12015: 	// stw r11,0(r28)
12016: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r11.u32);
12017: 	// mr r28,r30
12018: 	ctx.r28.u64 = ctx.r30.u64;
12019: 	// lwzu r27,-4(r30)
12020: 	ea = -4 + ctx.r30.u32;
12021: 	ctx.r27.u64 = REX_LOAD_U32(ea);
12022: 	ctx.r30.u32 = ea;
12023: loc_823E2BF0:
12024: 	// mr r3,r29
12025: 	ctx.r3.u64 = ctx.r29.u64;
12026: 	// bl 0x823c9c98
12027: 	ctx.lr = 0x823E2BF8;
12028: 	sub_823C9C98(ctx, base);
12029: 	// mr r24,r3
12030: 	ctx.r24.u64 = ctx.r3.u64;
12031: 	// mr r3,r27
12032: 	ctx.r3.u64 = ctx.r27.u64;
12033: 	// bl 0x823c9c98
12034: 	ctx.lr = 0x823E2C04;
12035: 	sub_823C9C98(ctx, base);
12036: 	// cmplw cr6,r24,r3
12037: 	ctx.cr6.compare<uint32_t>(ctx.r24.u32, ctx.r3.u32, ctx.xer);
12038: 	// bgt cr6,0x823e2be0
12039: 	if (ctx.cr6.gt) goto loc_823E2BE0;
12040: 	// stw r29,0(r28)
12041: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r29.u32);
12042: loc_823E2C10:
12043: 	// addi r31,r31,4
12044: 	ctx.r31.s64 = ctx.r31.s64 + 4;
12045: loc_823E2C14:
12046: 	// cmplw cr6,r31,r25
12047: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r25.u32, ctx.xer);
12048: 	// bne cr6,0x823e2b84
12049: 	if (!ctx.cr6.eq) goto loc_823E2B84;
12050: loc_823E2C1C:
12051: 	// addi r1,r1,160
12052: 	ctx.r1.s64 = ctx.r1.s64 + 160;
12053: 	// b 0x827566f8
12054: 	__restgprlr_24(ctx, base);
12055: 	return;
12056: }
12057: 
12058: DEFINE_REX_FUNC(sub_823E2C28) {
12059: 	REX_FUNC_PROLOGUE();
12060: 	uint32_t ea{};
12061: 	// mflr r12
12062: 	ctx.r12.u64 = ctx.lr;
12063: 	// bl 0x82756698
12064: 	ctx.lr = 0x823E2C30;
12065: 	__savegprlr_20(ctx, base);
12066: 	// stwu r1,-224(r1)
12067: 	ea = -224 + ctx.r1.u32;
12068: 	REX_STORE_U32(ea, ctx.r1.u32);
12069: 	ctx.r1.u32 = ea;
12070: 	// mr r21,r3
12071: 	ctx.r21.u64 = ctx.r3.u64;
12072: 	// mr r20,r4
12073: 	ctx.r20.u64 = ctx.r4.u64;
12074: 	// mr r28,r5
12075: 	ctx.r28.u64 = ctx.r5.u64;
12076: 	// mr r22,r6
12077: 	ctx.r22.u64 = ctx.r6.u64;
12078: 	// mr r26,r7
12079: 	ctx.r26.u64 = ctx.r7.u64;
12080: 	// cmpwi cr6,r5,32
12081: 	ctx.cr6.compare<int32_t>(ctx.r5.s32, 32, ctx.xer);
12082: 	// blt cr6,0x823e2c70
12083: 	if (ctx.cr6.lt) goto loc_823E2C70;
12084: 	// rlwinm r31,r5,27,5,31
12085: 	ctx.r31.u64 = __builtin_rotateleft64(ctx.r5.u32 | (ctx.r5.u64 << 32), 27) & 0x7FFFFFF;
12086: loc_823E2C54:
12087: 	// addi r30,r3,128
12088: 	ctx.r30.s64 = ctx.r3.s64 + 128;
12089: 	// mr r5,r26
12090: 	ctx.r5.u64 = ctx.r26.u64;
12091: 	// mr r4,r30
12092: 	ctx.r4.u64 = ctx.r30.u64;
12093: 	// bl 0x823e2b60
12094: 	ctx.lr = 0x823E2C64;
12095: 	sub_823E2B60(ctx, base);

=== Call 5 in sub_823E2D88 : harmonyrecomp_recomp.17.cpp:12355 ===
12325: 	// srawi. r30,r10,2
12326: 	ctx.xer.ca = (ctx.r10.s32 < 0) & ((ctx.r10.u32 & 0x3) != 0);
12327: 	ctx.r30.s64 = ctx.r10.s32 >> 2;
12328: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
12329: 	// rlwinm r11,r25,2,0,29
12330: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r25.u32 | (ctx.r25.u64 << 32), 2) & 0xFFFFFFFC;
12331: 	// mr r26,r31
12332: 	ctx.r26.u64 = ctx.r31.u64;
12333: 	// add r27,r11,r28
12334: 	ctx.r27.u64 = ctx.r11.u64 + ctx.r28.u64;
12335: 	// ble 0x823e2e54
12336: 	if (!ctx.cr0.gt) goto loc_823E2E54;
12337: loc_823E2E08:
12338: 	// srawi r11,r30,1
12339: 	ctx.xer.ca = (ctx.r30.s32 < 0) & ((ctx.r30.u32 & 0x1) != 0);
12340: 	ctx.r11.s64 = ctx.r30.s32 >> 1;
12341: 	// lwz r18,0(r27)
12342: 	ctx.r18.u64 = REX_LOAD_U32(ctx.r27.u32 + 0);
12343: 	// addze r29,r11
12344: 	temp.s64 = ctx.r11.s64 + ctx.xer.ca;
12345: 	ctx.xer.ca = temp.u32 < ctx.r11.u32;
12346: 	ctx.r29.s64 = temp.s64;
12347: 	// rlwinm r11,r29,2,0,29
12348: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 2) & 0xFFFFFFFC;
12349: 	// add r23,r11,r26
12350: 	ctx.r23.u64 = ctx.r11.u64 + ctx.r26.u64;
12351: 	// lwzx r3,r11,r26
12352: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r26.u32);
12353: 	// bl 0x823c9c98
12354: 	ctx.lr = 0x823E2E24;
12355: 	sub_823C9C98(ctx, base);
12356: 	// mr r17,r3
12357: 	ctx.r17.u64 = ctx.r3.u64;
12358: 	// mr r3,r18
12359: 	ctx.r3.u64 = ctx.r18.u64;
12360: 	// bl 0x823c9c98
12361: 	ctx.lr = 0x823E2E30;
12362: 	sub_823C9C98(ctx, base);
12363: 	// cmplw cr6,r17,r3
12364: 	ctx.cr6.compare<uint32_t>(ctx.r17.u32, ctx.r3.u32, ctx.xer);
12365: 	// ble cr6,0x823e2e48
12366: 	if (!ctx.cr6.gt) goto loc_823E2E48;
12367: 	// subf r11,r29,r30
12368: 	ctx.r11.u64 = ctx.r30.u64 - ctx.r29.u64;
12369: 	// addi r26,r23,4
12370: 	ctx.r26.s64 = ctx.r23.s64 + 4;
12371: 	// addi r30,r11,-1
12372: 	ctx.r30.s64 = ctx.r11.s64 + -1;
12373: 	// b 0x823e2e4c
12374: 	goto loc_823E2E4C;
12375: loc_823E2E48:
12376: 	// mr r30,r29
12377: 	ctx.r30.u64 = ctx.r29.u64;
12378: loc_823E2E4C:
12379: 	// cmpwi cr6,r30,0
12380: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
12381: 	// bgt cr6,0x823e2e08
12382: 	if (ctx.cr6.gt) goto loc_823E2E08;
12383: loc_823E2E54:
12384: 	// subf r11,r31,r26
12385: 	ctx.r11.u64 = ctx.r26.u64 - ctx.r31.u64;
12386: 	// srawi r29,r11,2
12387: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
12388: 	ctx.r29.s64 = ctx.r11.s32 >> 2;
12389: 	// b 0x823e2ed4
12390: 	goto loc_823E2ED4;
12391: loc_823E2E60:
12392: 	// srawi r11,r24,1
12393: 	ctx.xer.ca = (ctx.r24.s32 < 0) & ((ctx.r24.u32 & 0x1) != 0);
12394: 	ctx.r11.s64 = ctx.r24.s32 >> 1;
12395: 	// subf r10,r28,r31
12396: 	ctx.r10.u64 = ctx.r31.u64 - ctx.r28.u64;
12397: 	// addze r29,r11
12398: 	temp.s64 = ctx.r11.s64 + ctx.xer.ca;
12399: 	ctx.xer.ca = temp.u32 < ctx.r11.u32;
12400: 	ctx.r29.s64 = temp.s64;
12401: 	// srawi. r30,r10,2
12402: 	ctx.xer.ca = (ctx.r10.s32 < 0) & ((ctx.r10.u32 & 0x3) != 0);
12403: 	ctx.r30.s64 = ctx.r10.s32 >> 2;
12404: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
12405: 	// rlwinm r11,r29,2,0,29
12406: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 2) & 0xFFFFFFFC;
12407: 	// mr r27,r28
12408: 	ctx.r27.u64 = ctx.r28.u64;
12409: 	// add r26,r11,r31
12410: 	ctx.r26.u64 = ctx.r11.u64 + ctx.r31.u64;
12411: 	// ble 0x823e2ecc
12412: 	if (!ctx.cr0.gt) goto loc_823E2ECC;
12413: loc_823E2E80:
12414: 	// srawi r11,r30,1
12415: 	ctx.xer.ca = (ctx.r30.s32 < 0) & ((ctx.r30.u32 & 0x1) != 0);

=== Call 6 in sub_823E2D88 : harmonyrecomp_recomp.17.cpp:12362 ===
12332: 	ctx.r26.u64 = ctx.r31.u64;
12333: 	// add r27,r11,r28
12334: 	ctx.r27.u64 = ctx.r11.u64 + ctx.r28.u64;
12335: 	// ble 0x823e2e54
12336: 	if (!ctx.cr0.gt) goto loc_823E2E54;
12337: loc_823E2E08:
12338: 	// srawi r11,r30,1
12339: 	ctx.xer.ca = (ctx.r30.s32 < 0) & ((ctx.r30.u32 & 0x1) != 0);
12340: 	ctx.r11.s64 = ctx.r30.s32 >> 1;
12341: 	// lwz r18,0(r27)
12342: 	ctx.r18.u64 = REX_LOAD_U32(ctx.r27.u32 + 0);
12343: 	// addze r29,r11
12344: 	temp.s64 = ctx.r11.s64 + ctx.xer.ca;
12345: 	ctx.xer.ca = temp.u32 < ctx.r11.u32;
12346: 	ctx.r29.s64 = temp.s64;
12347: 	// rlwinm r11,r29,2,0,29
12348: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 2) & 0xFFFFFFFC;
12349: 	// add r23,r11,r26
12350: 	ctx.r23.u64 = ctx.r11.u64 + ctx.r26.u64;
12351: 	// lwzx r3,r11,r26
12352: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r26.u32);
12353: 	// bl 0x823c9c98
12354: 	ctx.lr = 0x823E2E24;
12355: 	sub_823C9C98(ctx, base);
12356: 	// mr r17,r3
12357: 	ctx.r17.u64 = ctx.r3.u64;
12358: 	// mr r3,r18
12359: 	ctx.r3.u64 = ctx.r18.u64;
12360: 	// bl 0x823c9c98
12361: 	ctx.lr = 0x823E2E30;
12362: 	sub_823C9C98(ctx, base);
12363: 	// cmplw cr6,r17,r3
12364: 	ctx.cr6.compare<uint32_t>(ctx.r17.u32, ctx.r3.u32, ctx.xer);
12365: 	// ble cr6,0x823e2e48
12366: 	if (!ctx.cr6.gt) goto loc_823E2E48;
12367: 	// subf r11,r29,r30
12368: 	ctx.r11.u64 = ctx.r30.u64 - ctx.r29.u64;
12369: 	// addi r26,r23,4
12370: 	ctx.r26.s64 = ctx.r23.s64 + 4;
12371: 	// addi r30,r11,-1
12372: 	ctx.r30.s64 = ctx.r11.s64 + -1;
12373: 	// b 0x823e2e4c
12374: 	goto loc_823E2E4C;
12375: loc_823E2E48:
12376: 	// mr r30,r29
12377: 	ctx.r30.u64 = ctx.r29.u64;
12378: loc_823E2E4C:
12379: 	// cmpwi cr6,r30,0
12380: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
12381: 	// bgt cr6,0x823e2e08
12382: 	if (ctx.cr6.gt) goto loc_823E2E08;
12383: loc_823E2E54:
12384: 	// subf r11,r31,r26
12385: 	ctx.r11.u64 = ctx.r26.u64 - ctx.r31.u64;
12386: 	// srawi r29,r11,2
12387: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
12388: 	ctx.r29.s64 = ctx.r11.s32 >> 2;
12389: 	// b 0x823e2ed4
12390: 	goto loc_823E2ED4;
12391: loc_823E2E60:
12392: 	// srawi r11,r24,1
12393: 	ctx.xer.ca = (ctx.r24.s32 < 0) & ((ctx.r24.u32 & 0x1) != 0);
12394: 	ctx.r11.s64 = ctx.r24.s32 >> 1;
12395: 	// subf r10,r28,r31
12396: 	ctx.r10.u64 = ctx.r31.u64 - ctx.r28.u64;
12397: 	// addze r29,r11
12398: 	temp.s64 = ctx.r11.s64 + ctx.xer.ca;
12399: 	ctx.xer.ca = temp.u32 < ctx.r11.u32;
12400: 	ctx.r29.s64 = temp.s64;
12401: 	// srawi. r30,r10,2
12402: 	ctx.xer.ca = (ctx.r10.s32 < 0) & ((ctx.r10.u32 & 0x3) != 0);
12403: 	ctx.r30.s64 = ctx.r10.s32 >> 2;
12404: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
12405: 	// rlwinm r11,r29,2,0,29
12406: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 2) & 0xFFFFFFFC;
12407: 	// mr r27,r28
12408: 	ctx.r27.u64 = ctx.r28.u64;
12409: 	// add r26,r11,r31
12410: 	ctx.r26.u64 = ctx.r11.u64 + ctx.r31.u64;
12411: 	// ble 0x823e2ecc
12412: 	if (!ctx.cr0.gt) goto loc_823E2ECC;
12413: loc_823E2E80:
12414: 	// srawi r11,r30,1
12415: 	ctx.xer.ca = (ctx.r30.s32 < 0) & ((ctx.r30.u32 & 0x1) != 0);
12416: 	ctx.r11.s64 = ctx.r30.s32 >> 1;
12417: 	// lwz r3,0(r26)
12418: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
12419: 	// addze r25,r11
12420: 	temp.s64 = ctx.r11.s64 + ctx.xer.ca;
12421: 	ctx.xer.ca = temp.u32 < ctx.r11.u32;
12422: 	ctx.r25.s64 = temp.s64;

=== Call 7 in sub_823E2D88 : harmonyrecomp_recomp.17.cpp:12431 ===
12401: 	// srawi. r30,r10,2
12402: 	ctx.xer.ca = (ctx.r10.s32 < 0) & ((ctx.r10.u32 & 0x3) != 0);
12403: 	ctx.r30.s64 = ctx.r10.s32 >> 2;
12404: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
12405: 	// rlwinm r11,r29,2,0,29
12406: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r29.u32 | (ctx.r29.u64 << 32), 2) & 0xFFFFFFFC;
12407: 	// mr r27,r28
12408: 	ctx.r27.u64 = ctx.r28.u64;
12409: 	// add r26,r11,r31
12410: 	ctx.r26.u64 = ctx.r11.u64 + ctx.r31.u64;
12411: 	// ble 0x823e2ecc
12412: 	if (!ctx.cr0.gt) goto loc_823E2ECC;
12413: loc_823E2E80:
12414: 	// srawi r11,r30,1
12415: 	ctx.xer.ca = (ctx.r30.s32 < 0) & ((ctx.r30.u32 & 0x1) != 0);
12416: 	ctx.r11.s64 = ctx.r30.s32 >> 1;
12417: 	// lwz r3,0(r26)
12418: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
12419: 	// addze r25,r11
12420: 	temp.s64 = ctx.r11.s64 + ctx.xer.ca;
12421: 	ctx.xer.ca = temp.u32 < ctx.r11.u32;
12422: 	ctx.r25.s64 = temp.s64;
12423: 	// rlwinm r11,r25,2,0,29
12424: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r25.u32 | (ctx.r25.u64 << 32), 2) & 0xFFFFFFFC;
12425: 	// add r23,r11,r27
12426: 	ctx.r23.u64 = ctx.r11.u64 + ctx.r27.u64;
12427: 	// lwzx r18,r11,r27
12428: 	ctx.r18.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r27.u32);
12429: 	// bl 0x823c9c98
12430: 	ctx.lr = 0x823E2E9C;
12431: 	sub_823C9C98(ctx, base);
12432: 	// mr r17,r3
12433: 	ctx.r17.u64 = ctx.r3.u64;
12434: 	// mr r3,r18
12435: 	ctx.r3.u64 = ctx.r18.u64;
12436: 	// bl 0x823c9c98
12437: 	ctx.lr = 0x823E2EA8;
12438: 	sub_823C9C98(ctx, base);
12439: 	// cmplw cr6,r17,r3
12440: 	ctx.cr6.compare<uint32_t>(ctx.r17.u32, ctx.r3.u32, ctx.xer);
12441: 	// bgt cr6,0x823e2ec0
12442: 	if (ctx.cr6.gt) goto loc_823E2EC0;
12443: 	// subf r11,r25,r30
12444: 	ctx.r11.u64 = ctx.r30.u64 - ctx.r25.u64;
12445: 	// addi r27,r23,4
12446: 	ctx.r27.s64 = ctx.r23.s64 + 4;
12447: 	// addi r30,r11,-1
12448: 	ctx.r30.s64 = ctx.r11.s64 + -1;
12449: 	// b 0x823e2ec4
12450: 	goto loc_823E2EC4;
12451: loc_823E2EC0:
12452: 	// mr r30,r25
12453: 	ctx.r30.u64 = ctx.r25.u64;
12454: loc_823E2EC4:
12455: 	// cmpwi cr6,r30,0
12456: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
12457: 	// bgt cr6,0x823e2e80
12458: 	if (ctx.cr6.gt) goto loc_823E2E80;
12459: loc_823E2ECC:
12460: 	// subf r11,r28,r27
12461: 	ctx.r11.u64 = ctx.r27.u64 - ctx.r28.u64;
12462: 	// srawi r25,r11,2
12463: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
12464: 	ctx.r25.s64 = ctx.r11.s32 >> 2;
12465: loc_823E2ED4:
12466: 	// subf r30,r25,r21
12467: 	ctx.r30.u64 = ctx.r21.u64 - ctx.r25.u64;
12468: 	// mr r9,r22
12469: 	ctx.r9.u64 = ctx.r22.u64;
12470: 	// mr r8,r29
12471: 	ctx.r8.u64 = ctx.r29.u64;
12472: 	// mr r7,r30
12473: 	ctx.r7.u64 = ctx.r30.u64;
12474: 	// mr r6,r26
12475: 	ctx.r6.u64 = ctx.r26.u64;
12476: 	// mr r5,r31
12477: 	ctx.r5.u64 = ctx.r31.u64;
12478: 	// mr r4,r27
12479: 	ctx.r4.u64 = ctx.r27.u64;
12480: 	// addi r3,r1,80
12481: 	ctx.r3.s64 = ctx.r1.s64 + 80;
12482: 	// bl 0x823e32f0
12483: 	ctx.lr = 0x823E2EF8;
12484: 	sub_823E32F0(ctx, base);
12485: 	// mr r3,r28
12486: 	ctx.r3.u64 = ctx.r28.u64;
12487: 	// mr r9,r19
12488: 	ctx.r9.u64 = ctx.r19.u64;
12489: 	// mr r8,r22
12490: 	ctx.r8.u64 = ctx.r22.u64;
12491: 	// mr r7,r29

=== Call 8 in sub_823E2D88 : harmonyrecomp_recomp.17.cpp:12438 ===
12408: 	ctx.r27.u64 = ctx.r28.u64;
12409: 	// add r26,r11,r31
12410: 	ctx.r26.u64 = ctx.r11.u64 + ctx.r31.u64;
12411: 	// ble 0x823e2ecc
12412: 	if (!ctx.cr0.gt) goto loc_823E2ECC;
12413: loc_823E2E80:
12414: 	// srawi r11,r30,1
12415: 	ctx.xer.ca = (ctx.r30.s32 < 0) & ((ctx.r30.u32 & 0x1) != 0);
12416: 	ctx.r11.s64 = ctx.r30.s32 >> 1;
12417: 	// lwz r3,0(r26)
12418: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r26.u32 + 0);
12419: 	// addze r25,r11
12420: 	temp.s64 = ctx.r11.s64 + ctx.xer.ca;
12421: 	ctx.xer.ca = temp.u32 < ctx.r11.u32;
12422: 	ctx.r25.s64 = temp.s64;
12423: 	// rlwinm r11,r25,2,0,29
12424: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r25.u32 | (ctx.r25.u64 << 32), 2) & 0xFFFFFFFC;
12425: 	// add r23,r11,r27
12426: 	ctx.r23.u64 = ctx.r11.u64 + ctx.r27.u64;
12427: 	// lwzx r18,r11,r27
12428: 	ctx.r18.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r27.u32);
12429: 	// bl 0x823c9c98
12430: 	ctx.lr = 0x823E2E9C;
12431: 	sub_823C9C98(ctx, base);
12432: 	// mr r17,r3
12433: 	ctx.r17.u64 = ctx.r3.u64;
12434: 	// mr r3,r18
12435: 	ctx.r3.u64 = ctx.r18.u64;
12436: 	// bl 0x823c9c98
12437: 	ctx.lr = 0x823E2EA8;
12438: 	sub_823C9C98(ctx, base);
12439: 	// cmplw cr6,r17,r3
12440: 	ctx.cr6.compare<uint32_t>(ctx.r17.u32, ctx.r3.u32, ctx.xer);
12441: 	// bgt cr6,0x823e2ec0
12442: 	if (ctx.cr6.gt) goto loc_823E2EC0;
12443: 	// subf r11,r25,r30
12444: 	ctx.r11.u64 = ctx.r30.u64 - ctx.r25.u64;
12445: 	// addi r27,r23,4
12446: 	ctx.r27.s64 = ctx.r23.s64 + 4;
12447: 	// addi r30,r11,-1
12448: 	ctx.r30.s64 = ctx.r11.s64 + -1;
12449: 	// b 0x823e2ec4
12450: 	goto loc_823E2EC4;
12451: loc_823E2EC0:
12452: 	// mr r30,r25
12453: 	ctx.r30.u64 = ctx.r25.u64;
12454: loc_823E2EC4:
12455: 	// cmpwi cr6,r30,0
12456: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
12457: 	// bgt cr6,0x823e2e80
12458: 	if (ctx.cr6.gt) goto loc_823E2E80;
12459: loc_823E2ECC:
12460: 	// subf r11,r28,r27
12461: 	ctx.r11.u64 = ctx.r27.u64 - ctx.r28.u64;
12462: 	// srawi r25,r11,2
12463: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
12464: 	ctx.r25.s64 = ctx.r11.s32 >> 2;
12465: loc_823E2ED4:
12466: 	// subf r30,r25,r21
12467: 	ctx.r30.u64 = ctx.r21.u64 - ctx.r25.u64;
12468: 	// mr r9,r22
12469: 	ctx.r9.u64 = ctx.r22.u64;
12470: 	// mr r8,r29
12471: 	ctx.r8.u64 = ctx.r29.u64;
12472: 	// mr r7,r30
12473: 	ctx.r7.u64 = ctx.r30.u64;
12474: 	// mr r6,r26
12475: 	ctx.r6.u64 = ctx.r26.u64;
12476: 	// mr r5,r31
12477: 	ctx.r5.u64 = ctx.r31.u64;
12478: 	// mr r4,r27
12479: 	ctx.r4.u64 = ctx.r27.u64;
12480: 	// addi r3,r1,80
12481: 	ctx.r3.s64 = ctx.r1.s64 + 80;
12482: 	// bl 0x823e32f0
12483: 	ctx.lr = 0x823E2EF8;
12484: 	sub_823E32F0(ctx, base);
12485: 	// mr r3,r28
12486: 	ctx.r3.u64 = ctx.r28.u64;
12487: 	// mr r9,r19
12488: 	ctx.r9.u64 = ctx.r19.u64;
12489: 	// mr r8,r22
12490: 	ctx.r8.u64 = ctx.r22.u64;
12491: 	// mr r7,r29
12492: 	ctx.r7.u64 = ctx.r29.u64;
12493: 	// mr r6,r25
12494: 	ctx.r6.u64 = ctx.r25.u64;
12495: 	// mr r4,r27
12496: 	ctx.r4.u64 = ctx.r27.u64;
12497: 	// lwz r28,80(r1)
12498: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);

=== Call 9 in sub_823E2D88 : harmonyrecomp_recomp.17.cpp:12523 ===
12493: 	// mr r6,r25
12494: 	ctx.r6.u64 = ctx.r25.u64;
12495: 	// mr r4,r27
12496: 	ctx.r4.u64 = ctx.r27.u64;
12497: 	// lwz r28,80(r1)
12498: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r1.u32 + 80);
12499: 	// mr r5,r28
12500: 	ctx.r5.u64 = ctx.r28.u64;
12501: 	// bl 0x823e2d88
12502: 	ctx.lr = 0x823E2F1C;
12503: 	sub_823E2D88(ctx, base);
12504: 	// subf r24,r29,r24
12505: 	ctx.r24.u64 = ctx.r24.u64 - ctx.r29.u64;
12506: 	// mr r21,r30
12507: 	ctx.r21.u64 = ctx.r30.u64;
12508: 	// add r11,r30,r24
12509: 	ctx.r11.u64 = ctx.r30.u64 + ctx.r24.u64;
12510: 	// mr r31,r26
12511: 	ctx.r31.u64 = ctx.r26.u64;
12512: loc_823E2F2C:
12513: 	// cmpwi cr6,r11,2
12514: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
12515: 	// bne cr6,0x823e2db8
12516: 	if (!ctx.cr6.eq) goto loc_823E2DB8;
12517: 	// lwz r3,0(r31)
12518: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
12519: 	// lwz r30,0(r28)
12520: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
12521: 	// bl 0x823c9c98
12522: 	ctx.lr = 0x823E2F40;
12523: 	sub_823C9C98(ctx, base);
12524: 	// mr r29,r3
12525: 	ctx.r29.u64 = ctx.r3.u64;
12526: 	// mr r3,r30
12527: 	ctx.r3.u64 = ctx.r30.u64;
12528: 	// bl 0x823c9c98
12529: 	ctx.lr = 0x823E2F4C;
12530: 	sub_823C9C98(ctx, base);
12531: 	// cmplw cr6,r29,r3
12532: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r3.u32, ctx.xer);
12533: 	// ble cr6,0x823e30d0
12534: 	if (!ctx.cr6.gt) goto loc_823E30D0;
12535: 	// cmplw cr6,r28,r31
12536: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r31.u32, ctx.xer);
12537: 	// beq cr6,0x823e30d0
12538: 	if (ctx.cr6.eq) goto loc_823E30D0;
12539: 	// lwz r11,0(r31)
12540: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
12541: 	// lwz r10,0(r28)
12542: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
12543: 	// stw r11,0(r28)
12544: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r11.u32);
12545: 	// stw r10,0(r31)
12546: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r10.u32);
12547: 	// b 0x823e30d0
12548: 	goto loc_823E30D0;
12549: loc_823E2F70:
12550: 	// lwz r10,16(r22)
12551: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r22.u32 + 16);
12552: 	// li r11,0
12553: 	ctx.r11.s64 = 0;
12554: 	// addi r6,r1,96
12555: 	ctx.r6.s64 = ctx.r1.s64 + 96;
12556: 	// stw r11,96(r1)
12557: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r11.u32);
12558: 	// mr r5,r31
12559: 	ctx.r5.u64 = ctx.r31.u64;
12560: 	// stw r11,100(r1)
12561: 	REX_STORE_U32(ctx.r1.u32 + 100, ctx.r11.u32);
12562: 	// mr r4,r28
12563: 	ctx.r4.u64 = ctx.r28.u64;
12564: 	// stw r11,104(r1)
12565: 	REX_STORE_U32(ctx.r1.u32 + 104, ctx.r11.u32);
12566: 	// addi r3,r1,128
12567: 	ctx.r3.s64 = ctx.r1.s64 + 128;
12568: 	// lwz r9,0(r10)
12569: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
12570: 	// stw r11,108(r1)
12571: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r11.u32);
12572: 	// stw r9,4(r10)
12573: 	REX_STORE_U32(ctx.r10.u32 + 4, ctx.r9.u32);
12574: 	// lwz r11,16(r22)
12575: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 16);
12576: 	// stw r11,112(r1)
12577: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r11.u32);
12578: 	// bl 0x823e3268
12579: 	ctx.lr = 0x823E2FAC;
12580: 	sub_823E3268(ctx, base);
12581: 	// lwz r3,128(r1)
12582: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 128);
12583: 	// cmplwi cr6,r3,0

=== Call 10 in sub_823E2D88 : harmonyrecomp_recomp.17.cpp:12530 ===
12500: 	ctx.r5.u64 = ctx.r28.u64;
12501: 	// bl 0x823e2d88
12502: 	ctx.lr = 0x823E2F1C;
12503: 	sub_823E2D88(ctx, base);
12504: 	// subf r24,r29,r24
12505: 	ctx.r24.u64 = ctx.r24.u64 - ctx.r29.u64;
12506: 	// mr r21,r30
12507: 	ctx.r21.u64 = ctx.r30.u64;
12508: 	// add r11,r30,r24
12509: 	ctx.r11.u64 = ctx.r30.u64 + ctx.r24.u64;
12510: 	// mr r31,r26
12511: 	ctx.r31.u64 = ctx.r26.u64;
12512: loc_823E2F2C:
12513: 	// cmpwi cr6,r11,2
12514: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 2, ctx.xer);
12515: 	// bne cr6,0x823e2db8
12516: 	if (!ctx.cr6.eq) goto loc_823E2DB8;
12517: 	// lwz r3,0(r31)
12518: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
12519: 	// lwz r30,0(r28)
12520: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
12521: 	// bl 0x823c9c98
12522: 	ctx.lr = 0x823E2F40;
12523: 	sub_823C9C98(ctx, base);
12524: 	// mr r29,r3
12525: 	ctx.r29.u64 = ctx.r3.u64;
12526: 	// mr r3,r30
12527: 	ctx.r3.u64 = ctx.r30.u64;
12528: 	// bl 0x823c9c98
12529: 	ctx.lr = 0x823E2F4C;
12530: 	sub_823C9C98(ctx, base);
12531: 	// cmplw cr6,r29,r3
12532: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r3.u32, ctx.xer);
12533: 	// ble cr6,0x823e30d0
12534: 	if (!ctx.cr6.gt) goto loc_823E30D0;
12535: 	// cmplw cr6,r28,r31
12536: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r31.u32, ctx.xer);
12537: 	// beq cr6,0x823e30d0
12538: 	if (ctx.cr6.eq) goto loc_823E30D0;
12539: 	// lwz r11,0(r31)
12540: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
12541: 	// lwz r10,0(r28)
12542: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
12543: 	// stw r11,0(r28)
12544: 	REX_STORE_U32(ctx.r28.u32 + 0, ctx.r11.u32);
12545: 	// stw r10,0(r31)
12546: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r10.u32);
12547: 	// b 0x823e30d0
12548: 	goto loc_823E30D0;
12549: loc_823E2F70:
12550: 	// lwz r10,16(r22)
12551: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r22.u32 + 16);
12552: 	// li r11,0
12553: 	ctx.r11.s64 = 0;
12554: 	// addi r6,r1,96
12555: 	ctx.r6.s64 = ctx.r1.s64 + 96;
12556: 	// stw r11,96(r1)
12557: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r11.u32);
12558: 	// mr r5,r31
12559: 	ctx.r5.u64 = ctx.r31.u64;
12560: 	// stw r11,100(r1)
12561: 	REX_STORE_U32(ctx.r1.u32 + 100, ctx.r11.u32);
12562: 	// mr r4,r28
12563: 	ctx.r4.u64 = ctx.r28.u64;
12564: 	// stw r11,104(r1)
12565: 	REX_STORE_U32(ctx.r1.u32 + 104, ctx.r11.u32);
12566: 	// addi r3,r1,128
12567: 	ctx.r3.s64 = ctx.r1.s64 + 128;
12568: 	// lwz r9,0(r10)
12569: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
12570: 	// stw r11,108(r1)
12571: 	REX_STORE_U32(ctx.r1.u32 + 108, ctx.r11.u32);
12572: 	// stw r9,4(r10)
12573: 	REX_STORE_U32(ctx.r10.u32 + 4, ctx.r9.u32);
12574: 	// lwz r11,16(r22)
12575: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 16);
12576: 	// stw r11,112(r1)
12577: 	REX_STORE_U32(ctx.r1.u32 + 112, ctx.r11.u32);
12578: 	// bl 0x823e3268
12579: 	ctx.lr = 0x823E2FAC;
12580: 	sub_823E3268(ctx, base);
12581: 	// lwz r3,128(r1)
12582: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r1.u32 + 128);
12583: 	// cmplwi cr6,r3,0
12584: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 0, ctx.xer);
12585: 	// beq cr6,0x823e2fbc
12586: 	if (ctx.cr6.eq) goto loc_823E2FBC;
12587: 	// bl 0x825fc588
12588: 	ctx.lr = 0x823E2FBC;
12589: 	sub_825FC588(ctx, base);
12590: loc_823E2FBC:

=== Call 11 in sub_823E2D88 : harmonyrecomp_recomp.17.cpp:12679 ===
12649: 	if (ctx.cr6.eq) goto loc_823E3030;
12650: 	// bl 0x825fc588
12651: 	ctx.lr = 0x823E3030;
12652: 	sub_825FC588(ctx, base);
12653: loc_823E3030:
12654: 	// lwz r11,16(r22)
12655: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r22.u32 + 16);
12656: 	// mr r29,r20
12657: 	ctx.r29.u64 = ctx.r20.u64;
12658: 	// lwz r26,0(r11)
12659: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
12660: 	// lwz r30,4(r11)
12661: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
12662: 	// b 0x823e3084
12663: 	goto loc_823E3084;
12664: loc_823E3044:
12665: 	// cmplw cr6,r26,r30
12666: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, ctx.r30.u32, ctx.xer);
12667: 	// beq cr6,0x823e30b0
12668: 	if (ctx.cr6.eq) goto loc_823E30B0;
12669: 	// lwzu r3,-4(r30)
12670: 	ea = -4 + ctx.r30.u32;
12671: 	ctx.r3.u64 = REX_LOAD_U32(ea);
12672: 	ctx.r30.u32 = ea;
12673: 	// lwzu r27,-4(r31)
12674: 	ea = -4 + ctx.r31.u32;
12675: 	ctx.r27.u64 = REX_LOAD_U32(ea);
12676: 	ctx.r31.u32 = ea;
12677: 	// bl 0x823c9c98
12678: 	ctx.lr = 0x823E3058;
12679: 	sub_823C9C98(ctx, base);
12680: 	// mr r25,r3
12681: 	ctx.r25.u64 = ctx.r3.u64;
12682: 	// mr r3,r27
12683: 	ctx.r3.u64 = ctx.r27.u64;
12684: 	// bl 0x823c9c98
12685: 	ctx.lr = 0x823E3064;
12686: 	sub_823C9C98(ctx, base);
12687: 	// cmplw cr6,r25,r3
12688: 	ctx.cr6.compare<uint32_t>(ctx.r25.u32, ctx.r3.u32, ctx.xer);
12689: 	// ble cr6,0x823e3078
12690: 	if (!ctx.cr6.gt) goto loc_823E3078;
12691: 	// lwz r11,0(r31)
12692: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
12693: 	// addi r30,r30,4
12694: 	ctx.r30.s64 = ctx.r30.s64 + 4;
12695: 	// b 0x823e3080
12696: 	goto loc_823E3080;
12697: loc_823E3078:
12698: 	// lwz r11,0(r30)
12699: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
12700: 	// addi r31,r31,4
12701: 	ctx.r31.s64 = ctx.r31.s64 + 4;
12702: loc_823E3080:
12703: 	// stwu r11,-4(r29)
12704: 	ea = -4 + ctx.r29.u32;
12705: 	REX_STORE_U32(ea, ctx.r11.u32);
12706: 	ctx.r29.u32 = ea;
12707: loc_823E3084:
12708: 	// cmplw cr6,r28,r31
12709: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r31.u32, ctx.xer);
12710: 	// bne cr6,0x823e3044
12711: 	if (!ctx.cr6.eq) goto loc_823E3044;
12712: 	// mr r11,r30
12713: 	ctx.r11.u64 = ctx.r30.u64;
12714: 	// cmplw cr6,r26,r30
12715: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, ctx.r30.u32, ctx.xer);
12716: 	// beq cr6,0x823e30d0
12717: 	if (ctx.cr6.eq) goto loc_823E30D0;
12718: 	// subf r10,r30,r29
12719: 	ctx.r10.u64 = ctx.r29.u64 - ctx.r30.u64;
12720: loc_823E309C:
12721: 	// lwzu r9,-4(r11)
12722: 	ea = -4 + ctx.r11.u32;
12723: 	ctx.r9.u64 = REX_LOAD_U32(ea);
12724: 	ctx.r11.u32 = ea;
12725: 	// cmplw cr6,r11,r26
12726: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r26.u32, ctx.xer);
12727: 	// stwx r9,r11,r10
12728: 	REX_STORE_U32(ctx.r11.u32 + ctx.r10.u32, ctx.r9.u32);
12729: 	// bne cr6,0x823e309c
12730: 	if (!ctx.cr6.eq) goto loc_823E309C;
12731: 	// b 0x823e30d0
12732: 	goto loc_823E30D0;
12733: loc_823E30B0:
12734: 	// mr r11,r31
12735: 	ctx.r11.u64 = ctx.r31.u64;
12736: 	// cmplw cr6,r28,r31
12737: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r31.u32, ctx.xer);
12738: 	// beq cr6,0x823e30d0
12739: 	if (ctx.cr6.eq) goto loc_823E30D0;

=== Call 12 in sub_823E2D88 : harmonyrecomp_recomp.17.cpp:12686 ===
12656: 	// mr r29,r20
12657: 	ctx.r29.u64 = ctx.r20.u64;
12658: 	// lwz r26,0(r11)
12659: 	ctx.r26.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
12660: 	// lwz r30,4(r11)
12661: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
12662: 	// b 0x823e3084
12663: 	goto loc_823E3084;
12664: loc_823E3044:
12665: 	// cmplw cr6,r26,r30
12666: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, ctx.r30.u32, ctx.xer);
12667: 	// beq cr6,0x823e30b0
12668: 	if (ctx.cr6.eq) goto loc_823E30B0;
12669: 	// lwzu r3,-4(r30)
12670: 	ea = -4 + ctx.r30.u32;
12671: 	ctx.r3.u64 = REX_LOAD_U32(ea);
12672: 	ctx.r30.u32 = ea;
12673: 	// lwzu r27,-4(r31)
12674: 	ea = -4 + ctx.r31.u32;
12675: 	ctx.r27.u64 = REX_LOAD_U32(ea);
12676: 	ctx.r31.u32 = ea;
12677: 	// bl 0x823c9c98
12678: 	ctx.lr = 0x823E3058;
12679: 	sub_823C9C98(ctx, base);
12680: 	// mr r25,r3
12681: 	ctx.r25.u64 = ctx.r3.u64;
12682: 	// mr r3,r27
12683: 	ctx.r3.u64 = ctx.r27.u64;
12684: 	// bl 0x823c9c98
12685: 	ctx.lr = 0x823E3064;
12686: 	sub_823C9C98(ctx, base);
12687: 	// cmplw cr6,r25,r3
12688: 	ctx.cr6.compare<uint32_t>(ctx.r25.u32, ctx.r3.u32, ctx.xer);
12689: 	// ble cr6,0x823e3078
12690: 	if (!ctx.cr6.gt) goto loc_823E3078;
12691: 	// lwz r11,0(r31)
12692: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
12693: 	// addi r30,r30,4
12694: 	ctx.r30.s64 = ctx.r30.s64 + 4;
12695: 	// b 0x823e3080
12696: 	goto loc_823E3080;
12697: loc_823E3078:
12698: 	// lwz r11,0(r30)
12699: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
12700: 	// addi r31,r31,4
12701: 	ctx.r31.s64 = ctx.r31.s64 + 4;
12702: loc_823E3080:
12703: 	// stwu r11,-4(r29)
12704: 	ea = -4 + ctx.r29.u32;
12705: 	REX_STORE_U32(ea, ctx.r11.u32);
12706: 	ctx.r29.u32 = ea;
12707: loc_823E3084:
12708: 	// cmplw cr6,r28,r31
12709: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r31.u32, ctx.xer);
12710: 	// bne cr6,0x823e3044
12711: 	if (!ctx.cr6.eq) goto loc_823E3044;
12712: 	// mr r11,r30
12713: 	ctx.r11.u64 = ctx.r30.u64;
12714: 	// cmplw cr6,r26,r30
12715: 	ctx.cr6.compare<uint32_t>(ctx.r26.u32, ctx.r30.u32, ctx.xer);
12716: 	// beq cr6,0x823e30d0
12717: 	if (ctx.cr6.eq) goto loc_823E30D0;
12718: 	// subf r10,r30,r29
12719: 	ctx.r10.u64 = ctx.r29.u64 - ctx.r30.u64;
12720: loc_823E309C:
12721: 	// lwzu r9,-4(r11)
12722: 	ea = -4 + ctx.r11.u32;
12723: 	ctx.r9.u64 = REX_LOAD_U32(ea);
12724: 	ctx.r11.u32 = ea;
12725: 	// cmplw cr6,r11,r26
12726: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r26.u32, ctx.xer);
12727: 	// stwx r9,r11,r10
12728: 	REX_STORE_U32(ctx.r11.u32 + ctx.r10.u32, ctx.r9.u32);
12729: 	// bne cr6,0x823e309c
12730: 	if (!ctx.cr6.eq) goto loc_823E309C;
12731: 	// b 0x823e30d0
12732: 	goto loc_823E30D0;
12733: loc_823E30B0:
12734: 	// mr r11,r31
12735: 	ctx.r11.u64 = ctx.r31.u64;
12736: 	// cmplw cr6,r28,r31
12737: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r31.u32, ctx.xer);
12738: 	// beq cr6,0x823e30d0
12739: 	if (ctx.cr6.eq) goto loc_823E30D0;
12740: 	// subf r10,r31,r29
12741: 	ctx.r10.u64 = ctx.r29.u64 - ctx.r31.u64;
12742: loc_823E30C0:
12743: 	// lwzu r9,-4(r11)
12744: 	ea = -4 + ctx.r11.u32;
12745: 	ctx.r9.u64 = REX_LOAD_U32(ea);
12746: 	ctx.r11.u32 = ea;

=== Call 13 in sub_823E40C0 : harmonyrecomp_recomp.17.cpp:15165 ===
15135: 	ctx.r28.u64 = ctx.r6.u64;
15136: 	// stw r31,84(r1)
15137: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r31.u32);
15138: 	// mr r25,r7
15139: 	ctx.r25.u64 = ctx.r7.u64;
15140: 	// stw r31,88(r1)
15141: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r31.u32);
15142: 	// mr r27,r8
15143: 	ctx.r27.u64 = ctx.r8.u64;
15144: 	// stw r26,96(r1)
15145: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r26.u32);
15146: 	// mr r29,r4
15147: 	ctx.r29.u64 = ctx.r4.u64;
15148: 	// stw r31,92(r1)
15149: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r31.u32);
15150: 	// cmplw cr6,r4,r5
15151: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, ctx.r5.u32, ctx.xer);
15152: 	// beq cr6,0x823e4158
15153: 	if (ctx.cr6.eq) goto loc_823E4158;
15154: loc_823E4108:
15155: 	// cmplw cr6,r28,r25
15156: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r25.u32, ctx.xer);
15157: 	// beq cr6,0x823e4158
15158: 	if (ctx.cr6.eq) goto loc_823E4158;
15159: 	// lwz r3,0(r28)
15160: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
15161: 	// lwz r23,0(r29)
15162: 	ctx.r23.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
15163: 	// bl 0x823c9c98
15164: 	ctx.lr = 0x823E411C;
15165: 	sub_823C9C98(ctx, base);
15166: 	// mr r22,r3
15167: 	ctx.r22.u64 = ctx.r3.u64;
15168: 	// mr r3,r23
15169: 	ctx.r3.u64 = ctx.r23.u64;
15170: 	// bl 0x823c9c98
15171: 	ctx.lr = 0x823E4128;
15172: 	sub_823C9C98(ctx, base);
15173: 	// cmplw cr6,r22,r3
15174: 	ctx.cr6.compare<uint32_t>(ctx.r22.u32, ctx.r3.u32, ctx.xer);
15175: 	// addi r3,r1,80
15176: 	ctx.r3.s64 = ctx.r1.s64 + 80;
15177: 	// ble cr6,0x823e4144
15178: 	if (!ctx.cr6.gt) goto loc_823E4144;
15179: 	// mr r4,r28
15180: 	ctx.r4.u64 = ctx.r28.u64;
15181: 	// bl 0x823e3aa0
15182: 	ctx.lr = 0x823E413C;
15183: 	sub_823E3AA0(ctx, base);
15184: 	// addi r28,r28,4
15185: 	ctx.r28.s64 = ctx.r28.s64 + 4;
15186: 	// b 0x823e4150
15187: 	goto loc_823E4150;
15188: loc_823E4144:
15189: 	// mr r4,r29
15190: 	ctx.r4.u64 = ctx.r29.u64;
15191: 	// bl 0x823e3aa0
15192: 	ctx.lr = 0x823E414C;
15193: 	sub_823E3AA0(ctx, base);
15194: 	// addi r29,r29,4
15195: 	ctx.r29.s64 = ctx.r29.s64 + 4;
15196: loc_823E4150:
15197: 	// cmplw cr6,r29,r30
15198: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r30.u32, ctx.xer);
15199: 	// bne cr6,0x823e4108
15200: 	if (!ctx.cr6.eq) goto loc_823E4108;
15201: loc_823E4158:
15202: 	// stw r26,96(r1)
15203: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r26.u32);
15204: 	// addi r6,r1,80
15205: 	ctx.r6.s64 = ctx.r1.s64 + 80;
15206: 	// stw r31,80(r1)
15207: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
15208: 	// mr r5,r30
15209: 	ctx.r5.u64 = ctx.r30.u64;
15210: 	// stw r31,84(r1)
15211: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r31.u32);
15212: 	// mr r4,r29
15213: 	ctx.r4.u64 = ctx.r29.u64;
15214: 	// stw r31,88(r1)
15215: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r31.u32);
15216: 	// addi r3,r1,112
15217: 	ctx.r3.s64 = ctx.r1.s64 + 112;
15218: 	// stw r31,92(r1)
15219: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r31.u32);
15220: 	// bl 0x823e3268
15221: 	ctx.lr = 0x823E4180;
15222: 	sub_823E3268(ctx, base);
15223: 	// lwz r11,112(r1)
15224: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 112);
15225: 	// lwz r30,16(r3)

=== Call 14 in sub_823E40C0 : harmonyrecomp_recomp.17.cpp:15172 ===
15142: 	// mr r27,r8
15143: 	ctx.r27.u64 = ctx.r8.u64;
15144: 	// stw r26,96(r1)
15145: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r26.u32);
15146: 	// mr r29,r4
15147: 	ctx.r29.u64 = ctx.r4.u64;
15148: 	// stw r31,92(r1)
15149: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r31.u32);
15150: 	// cmplw cr6,r4,r5
15151: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, ctx.r5.u32, ctx.xer);
15152: 	// beq cr6,0x823e4158
15153: 	if (ctx.cr6.eq) goto loc_823E4158;
15154: loc_823E4108:
15155: 	// cmplw cr6,r28,r25
15156: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r25.u32, ctx.xer);
15157: 	// beq cr6,0x823e4158
15158: 	if (ctx.cr6.eq) goto loc_823E4158;
15159: 	// lwz r3,0(r28)
15160: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
15161: 	// lwz r23,0(r29)
15162: 	ctx.r23.u64 = REX_LOAD_U32(ctx.r29.u32 + 0);
15163: 	// bl 0x823c9c98
15164: 	ctx.lr = 0x823E411C;
15165: 	sub_823C9C98(ctx, base);
15166: 	// mr r22,r3
15167: 	ctx.r22.u64 = ctx.r3.u64;
15168: 	// mr r3,r23
15169: 	ctx.r3.u64 = ctx.r23.u64;
15170: 	// bl 0x823c9c98
15171: 	ctx.lr = 0x823E4128;
15172: 	sub_823C9C98(ctx, base);
15173: 	// cmplw cr6,r22,r3
15174: 	ctx.cr6.compare<uint32_t>(ctx.r22.u32, ctx.r3.u32, ctx.xer);
15175: 	// addi r3,r1,80
15176: 	ctx.r3.s64 = ctx.r1.s64 + 80;
15177: 	// ble cr6,0x823e4144
15178: 	if (!ctx.cr6.gt) goto loc_823E4144;
15179: 	// mr r4,r28
15180: 	ctx.r4.u64 = ctx.r28.u64;
15181: 	// bl 0x823e3aa0
15182: 	ctx.lr = 0x823E413C;
15183: 	sub_823E3AA0(ctx, base);
15184: 	// addi r28,r28,4
15185: 	ctx.r28.s64 = ctx.r28.s64 + 4;
15186: 	// b 0x823e4150
15187: 	goto loc_823E4150;
15188: loc_823E4144:
15189: 	// mr r4,r29
15190: 	ctx.r4.u64 = ctx.r29.u64;
15191: 	// bl 0x823e3aa0
15192: 	ctx.lr = 0x823E414C;
15193: 	sub_823E3AA0(ctx, base);
15194: 	// addi r29,r29,4
15195: 	ctx.r29.s64 = ctx.r29.s64 + 4;
15196: loc_823E4150:
15197: 	// cmplw cr6,r29,r30
15198: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r30.u32, ctx.xer);
15199: 	// bne cr6,0x823e4108
15200: 	if (!ctx.cr6.eq) goto loc_823E4108;
15201: loc_823E4158:
15202: 	// stw r26,96(r1)
15203: 	REX_STORE_U32(ctx.r1.u32 + 96, ctx.r26.u32);
15204: 	// addi r6,r1,80
15205: 	ctx.r6.s64 = ctx.r1.s64 + 80;
15206: 	// stw r31,80(r1)
15207: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
15208: 	// mr r5,r30
15209: 	ctx.r5.u64 = ctx.r30.u64;
15210: 	// stw r31,84(r1)
15211: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r31.u32);
15212: 	// mr r4,r29
15213: 	ctx.r4.u64 = ctx.r29.u64;
15214: 	// stw r31,88(r1)
15215: 	REX_STORE_U32(ctx.r1.u32 + 88, ctx.r31.u32);
15216: 	// addi r3,r1,112
15217: 	ctx.r3.s64 = ctx.r1.s64 + 112;
15218: 	// stw r31,92(r1)
15219: 	REX_STORE_U32(ctx.r1.u32 + 92, ctx.r31.u32);
15220: 	// bl 0x823e3268
15221: 	ctx.lr = 0x823E4180;
15222: 	sub_823E3268(ctx, base);
15223: 	// lwz r11,112(r1)
15224: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r1.u32 + 112);
15225: 	// lwz r30,16(r3)
15226: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r3.u32 + 16);
15227: 	// cmplwi cr6,r11,0
15228: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
15229: 	// beq cr6,0x823e4198
15230: 	if (ctx.cr6.eq) goto loc_823E4198;
15231: 	// mr r3,r11
15232: 	ctx.r3.u64 = ctx.r11.u64;

=== Call 15 in sub_823E41E0 : harmonyrecomp_recomp.17.cpp:15316 ===
15286: 	ea = -160 + ctx.r1.u32;
15287: 	REX_STORE_U32(ea, ctx.r1.u32);
15288: 	ctx.r1.u32 = ea;
15289: 	// mr r26,r3
15290: 	ctx.r26.u64 = ctx.r3.u64;
15291: 	// mr r30,r5
15292: 	ctx.r30.u64 = ctx.r5.u64;
15293: 	// mr r28,r6
15294: 	ctx.r28.u64 = ctx.r6.u64;
15295: 	// mr r27,r7
15296: 	ctx.r27.u64 = ctx.r7.u64;
15297: 	// mr r29,r8
15298: 	ctx.r29.u64 = ctx.r8.u64;
15299: 	// mr r31,r4
15300: 	ctx.r31.u64 = ctx.r4.u64;
15301: 	// cmplw cr6,r4,r5
15302: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, ctx.r5.u32, ctx.xer);
15303: 	// beq cr6,0x823e4258
15304: 	if (ctx.cr6.eq) goto loc_823E4258;
15305: loc_823E420C:
15306: 	// cmplw cr6,r28,r27
15307: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r27.u32, ctx.xer);
15308: 	// beq cr6,0x823e4258
15309: 	if (ctx.cr6.eq) goto loc_823E4258;
15310: 	// lwz r3,0(r28)
15311: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
15312: 	// lwz r25,0(r31)
15313: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
15314: 	// bl 0x823c9c98
15315: 	ctx.lr = 0x823E4220;
15316: 	sub_823C9C98(ctx, base);
15317: 	// mr r24,r3
15318: 	ctx.r24.u64 = ctx.r3.u64;
15319: 	// mr r3,r25
15320: 	ctx.r3.u64 = ctx.r25.u64;
15321: 	// bl 0x823c9c98
15322: 	ctx.lr = 0x823E422C;
15323: 	sub_823C9C98(ctx, base);
15324: 	// cmplw cr6,r24,r3
15325: 	ctx.cr6.compare<uint32_t>(ctx.r24.u32, ctx.r3.u32, ctx.xer);
15326: 	// ble cr6,0x823e4240
15327: 	if (!ctx.cr6.gt) goto loc_823E4240;
15328: 	// lwz r11,0(r28)
15329: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
15330: 	// addi r28,r28,4
15331: 	ctx.r28.s64 = ctx.r28.s64 + 4;
15332: 	// b 0x823e4248
15333: 	goto loc_823E4248;
15334: loc_823E4240:
15335: 	// lwz r11,0(r31)
15336: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
15337: 	// addi r31,r31,4
15338: 	ctx.r31.s64 = ctx.r31.s64 + 4;
15339: loc_823E4248:
15340: 	// stw r11,0(r29)
15341: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r11.u32);
15342: 	// addi r29,r29,4
15343: 	ctx.r29.s64 = ctx.r29.s64 + 4;
15344: 	// cmplw cr6,r31,r30
15345: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
15346: 	// bne cr6,0x823e420c
15347: 	if (!ctx.cr6.eq) goto loc_823E420C;
15348: loc_823E4258:
15349: 	// mr r11,r31
15350: 	ctx.r11.u64 = ctx.r31.u64;
15351: 	// cmplw cr6,r31,r30
15352: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
15353: 	// beq cr6,0x823e427c
15354: 	if (ctx.cr6.eq) goto loc_823E427C;
15355: loc_823E4264:
15356: 	// lwz r10,0(r11)
15357: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
15358: 	// addi r11,r11,4
15359: 	ctx.r11.s64 = ctx.r11.s64 + 4;
15360: 	// cmplw cr6,r11,r30
15361: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r30.u32, ctx.xer);
15362: 	// stw r10,0(r29)
15363: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r10.u32);
15364: 	// addi r29,r29,4
15365: 	ctx.r29.s64 = ctx.r29.s64 + 4;
15366: 	// bne cr6,0x823e4264
15367: 	if (!ctx.cr6.eq) goto loc_823E4264;
15368: loc_823E427C:
15369: 	// mr r11,r28
15370: 	ctx.r11.u64 = ctx.r28.u64;
15371: 	// cmplw cr6,r28,r27
15372: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r27.u32, ctx.xer);
15373: 	// beq cr6,0x823e42a0
15374: 	if (ctx.cr6.eq) goto loc_823E42A0;
15375: loc_823E4288:
15376: 	// lwz r10,0(r11)

=== Call 16 in sub_823E41E0 : harmonyrecomp_recomp.17.cpp:15323 ===
15293: 	// mr r28,r6
15294: 	ctx.r28.u64 = ctx.r6.u64;
15295: 	// mr r27,r7
15296: 	ctx.r27.u64 = ctx.r7.u64;
15297: 	// mr r29,r8
15298: 	ctx.r29.u64 = ctx.r8.u64;
15299: 	// mr r31,r4
15300: 	ctx.r31.u64 = ctx.r4.u64;
15301: 	// cmplw cr6,r4,r5
15302: 	ctx.cr6.compare<uint32_t>(ctx.r4.u32, ctx.r5.u32, ctx.xer);
15303: 	// beq cr6,0x823e4258
15304: 	if (ctx.cr6.eq) goto loc_823E4258;
15305: loc_823E420C:
15306: 	// cmplw cr6,r28,r27
15307: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r27.u32, ctx.xer);
15308: 	// beq cr6,0x823e4258
15309: 	if (ctx.cr6.eq) goto loc_823E4258;
15310: 	// lwz r3,0(r28)
15311: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
15312: 	// lwz r25,0(r31)
15313: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
15314: 	// bl 0x823c9c98
15315: 	ctx.lr = 0x823E4220;
15316: 	sub_823C9C98(ctx, base);
15317: 	// mr r24,r3
15318: 	ctx.r24.u64 = ctx.r3.u64;
15319: 	// mr r3,r25
15320: 	ctx.r3.u64 = ctx.r25.u64;
15321: 	// bl 0x823c9c98
15322: 	ctx.lr = 0x823E422C;
15323: 	sub_823C9C98(ctx, base);
15324: 	// cmplw cr6,r24,r3
15325: 	ctx.cr6.compare<uint32_t>(ctx.r24.u32, ctx.r3.u32, ctx.xer);
15326: 	// ble cr6,0x823e4240
15327: 	if (!ctx.cr6.gt) goto loc_823E4240;
15328: 	// lwz r11,0(r28)
15329: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r28.u32 + 0);
15330: 	// addi r28,r28,4
15331: 	ctx.r28.s64 = ctx.r28.s64 + 4;
15332: 	// b 0x823e4248
15333: 	goto loc_823E4248;
15334: loc_823E4240:
15335: 	// lwz r11,0(r31)
15336: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 0);
15337: 	// addi r31,r31,4
15338: 	ctx.r31.s64 = ctx.r31.s64 + 4;
15339: loc_823E4248:
15340: 	// stw r11,0(r29)
15341: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r11.u32);
15342: 	// addi r29,r29,4
15343: 	ctx.r29.s64 = ctx.r29.s64 + 4;
15344: 	// cmplw cr6,r31,r30
15345: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
15346: 	// bne cr6,0x823e420c
15347: 	if (!ctx.cr6.eq) goto loc_823E420C;
15348: loc_823E4258:
15349: 	// mr r11,r31
15350: 	ctx.r11.u64 = ctx.r31.u64;
15351: 	// cmplw cr6,r31,r30
15352: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
15353: 	// beq cr6,0x823e427c
15354: 	if (ctx.cr6.eq) goto loc_823E427C;
15355: loc_823E4264:
15356: 	// lwz r10,0(r11)
15357: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
15358: 	// addi r11,r11,4
15359: 	ctx.r11.s64 = ctx.r11.s64 + 4;
15360: 	// cmplw cr6,r11,r30
15361: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r30.u32, ctx.xer);
15362: 	// stw r10,0(r29)
15363: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r10.u32);
15364: 	// addi r29,r29,4
15365: 	ctx.r29.s64 = ctx.r29.s64 + 4;
15366: 	// bne cr6,0x823e4264
15367: 	if (!ctx.cr6.eq) goto loc_823E4264;
15368: loc_823E427C:
15369: 	// mr r11,r28
15370: 	ctx.r11.u64 = ctx.r28.u64;
15371: 	// cmplw cr6,r28,r27
15372: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r27.u32, ctx.xer);
15373: 	// beq cr6,0x823e42a0
15374: 	if (ctx.cr6.eq) goto loc_823E42A0;
15375: loc_823E4288:
15376: 	// lwz r10,0(r11)
15377: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
15378: 	// addi r11,r11,4
15379: 	ctx.r11.s64 = ctx.r11.s64 + 4;
15380: 	// cmplw cr6,r11,r27
15381: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r27.u32, ctx.xer);
15382: 	// stw r10,0(r29)
15383: 	REX_STORE_U32(ctx.r29.u32 + 0, ctx.r10.u32);

=== Call 17 in sub_82432928 : harmonyrecomp_recomp.19.cpp:55090 ===
55060: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 9, ctx.xer);
55061: 	// bgt cr6,0x82432a94
55062: 	if (ctx.cr6.gt) goto loc_82432A94;
55063: 	// lwz r11,356(r31)
55064: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
55065: 	// mr r5,r30
55066: 	ctx.r5.u64 = ctx.r30.u64;
55067: 	// lwz r10,404(r31)
55068: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 404);
55069: 	// addi r11,r11,90
55070: 	ctx.r11.s64 = ctx.r11.s64 + 90;
55071: 	// lwz r3,444(r31)
55072: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
55073: 	// rlwinm r11,r11,2,0,29
55074: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
55075: 	// lwzx r11,r11,r31
55076: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
55077: 	// rlwinm r11,r11,2,0,29
55078: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
55079: 	// lwzx r28,r11,r10
55080: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
55081: 	// mr r4,r28
55082: 	ctx.r4.u64 = ctx.r28.u64;
55083: 	// bl 0x82459050
55084: 	ctx.lr = 0x824329F0;
55085: 	sub_82459050(ctx, base);
55086: 	// mr r3,r28
55087: 	ctx.r3.u64 = ctx.r28.u64;
55088: 	// bl 0x823c9c98
55089: 	ctx.lr = 0x824329F8;
55090: 	sub_823C9C98(ctx, base);
55091: 	// mr r28,r3
55092: 	ctx.r28.u64 = ctx.r3.u64;
55093: 	// bl 0x82223348
55094: 	ctx.lr = 0x82432A00;
55095: 	sub_82223348(ctx, base);
55096: 	// lwz r11,13452(r3)
55097: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 13452);
55098: 	// stw r11,536(r31)
55099: 	REX_STORE_U32(ctx.r31.u32 + 536, ctx.r11.u32);
55100: 	// bl 0x82223348
55101: 	ctx.lr = 0x82432A0C;
55102: 	sub_82223348(ctx, base);
55103: 	// addi r11,r3,4120
55104: 	ctx.r11.s64 = ctx.r3.s64 + 4120;
55105: 	// mullw r10,r28,r30
55106: 	ctx.r10.s64 = int64_t(ctx.r28.s32) * int64_t(ctx.r30.s32);
55107: 	// lwz r8,9332(r11)
55108: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + 9332);
55109: 	// lis r7,1525
55110: 	ctx.r7.s64 = 99942400;
55111: 	// neg r9,r10
55112: 	ctx.r9.s64 = static_cast<int64_t>(-ctx.r10.u64);
55113: 	// ori r10,r7,57599
55114: 	ctx.r10.u64 = ctx.r7.u64 | 57599;
55115: 	// add r7,r9,r8
55116: 	ctx.r7.u64 = ctx.r9.u64 + ctx.r8.u64;
55117: 	// cmplw cr6,r7,r10
55118: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r10.u32, ctx.xer);
55119: 	// ble cr6,0x82432a38
55120: 	if (!ctx.cr6.gt) goto loc_82432A38;
55121: 	// stw r10,9332(r11)
55122: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r10.u32);
55123: 	// b 0x82432a58
55124: 	goto loc_82432A58;
55125: loc_82432A38:
55126: 	// cmpwi cr6,r9,0
55127: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
55128: 	// bge cr6,0x82432a54
55129: 	if (!ctx.cr6.lt) goto loc_82432A54;
55130: 	// neg r10,r9
55131: 	ctx.r10.s64 = static_cast<int64_t>(-ctx.r9.u64);
55132: 	// cmplw cr6,r8,r10
55133: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, ctx.r10.u32, ctx.xer);
55134: 	// bge cr6,0x82432a54
55135: 	if (!ctx.cr6.lt) goto loc_82432A54;
55136: 	// stw r29,9332(r11)
55137: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r29.u32);
55138: 	// b 0x82432a58
55139: 	goto loc_82432A58;
55140: loc_82432A54:
55141: 	// stw r7,9332(r11)
55142: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r7.u32);
55143: loc_82432A58:
55144: 	// lis r10,15
55145: 	ctx.r10.s64 = 983040;
55146: 	// lwz r11,9332(r11)
55147: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 9332);
55148: 	// ori r10,r10,16960
55149: 	ctx.r10.u64 = ctx.r10.u64 | 16960;
55150: 	// cmplw cr6,r11,r10

=== Call 18 in sub_82432928 : harmonyrecomp_recomp.19.cpp:55282 ===
55252: 	// bne 0x82432b20
55253: 	if (!ctx.cr0.eq) goto loc_82432B20;
55254: 	// li r3,3
55255: 	ctx.r3.s64 = 3;
55256: 	// b 0x8243314c
55257: 	goto loc_8243314C;
55258: loc_82432B20:
55259: 	// lwz r11,356(r31)
55260: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
55261: 	// lwz r10,404(r31)
55262: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 404);
55263: 	// addi r11,r11,90
55264: 	ctx.r11.s64 = ctx.r11.s64 + 90;
55265: 	// rlwinm r11,r11,2,0,29
55266: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
55267: 	// lwzx r11,r11,r31
55268: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
55269: 	// rlwinm r11,r11,2,0,29
55270: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
55271: 	// lwzx r30,r11,r10
55272: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
55273: 	// bl 0x82223348
55274: 	ctx.lr = 0x82432B40;
55275: 	sub_82223348(ctx, base);
55276: 	// lwz r29,13452(r3)
55277: 	ctx.r29.u64 = REX_LOAD_U32(ctx.r3.u32 + 13452);
55278: 	// mr r3,r30
55279: 	ctx.r3.u64 = ctx.r30.u64;
55280: 	// bl 0x823c9c98
55281: 	ctx.lr = 0x82432B4C;
55282: 	sub_823C9C98(ctx, base);
55283: 	// cmplw cr6,r29,r3
55284: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, ctx.r3.u32, ctx.xer);
55285: 	// blt cr6,0x82432b68
55286: 	if (ctx.cr6.lt) goto loc_82432B68;
55287: 	// mr r4,r30
55288: 	ctx.r4.u64 = ctx.r30.u64;
55289: 	// lwz r3,444(r31)
55290: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
55291: 	// bl 0x82459238
55292: 	ctx.lr = 0x82432B60;
55293: 	sub_82459238(ctx, base);
55294: 	// cmplwi cr6,r3,9
55295: 	ctx.cr6.compare<uint32_t>(ctx.r3.u32, 9, ctx.xer);
55296: 	// blt cr6,0x82432b70
55297: 	if (ctx.cr6.lt) goto loc_82432B70;
55298: loc_82432B68:
55299: 	// li r3,3
55300: 	ctx.r3.s64 = 3;
55301: 	// b 0x82432c28
55302: 	goto loc_82432C28;
55303: loc_82432B70:
55304: 	// lis r11,-32240
55305: 	ctx.r11.s64 = -2112880640;
55306: 	// lwz r3,340(r31)
55307: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 340);
55308: 	// lfs f1,12488(r11)
55309: 	ctx.fpscr.disableFlushMode();
55310: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 12488);
55311: 	ctx.f1.f64 = double(temp.f32);
55312: 	// bl 0x823dca50
55313: 	ctx.lr = 0x82432B80;
55314: 	sub_823DCA50(ctx, base);
55315: 	// li r11,1
55316: 	ctx.r11.s64 = 1;
55317: 	// stw r11,528(r31)
55318: 	REX_STORE_U32(ctx.r31.u32 + 528, ctx.r11.u32);
55319: 	// b 0x82432c24
55320: 	goto loc_82432C24;
55321: loc_82432B8C:
55322: 	// bl 0x82223348
55323: 	ctx.lr = 0x82432B90;
55324: 	sub_82223348(ctx, base);
55325: 	// mr r11,r3
55326: 	ctx.r11.u64 = ctx.r3.u64;
55327: 	// li r3,14
55328: 	ctx.r3.s64 = 14;
55329: 	// lwz r4,4(r11)
55330: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
55331: 	// bl 0x82445228
55332: 	ctx.lr = 0x82432BA0;
55333: 	sub_82445228(ctx, base);
55334: 	// clrlwi. r11,r3,24
55335: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
55336: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
55337: 	// beq 0x82432be8
55338: 	if (ctx.cr0.eq) goto loc_82432BE8;
55339: 	// li r30,1
55340: 	ctx.r30.s64 = 1;
55341: 	// lwz r11,432(r31)
55342: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 432);

=== Call 19 in sub_82433158 : harmonyrecomp_recomp.19.cpp:56444 ===
56414: 	ctx.fpscr.disableFlushMode();
56415: 	ctx.f1.f64 = ctx.f31.f64;
56416: 	// bl 0x823de668
56417: 	ctx.lr = 0x824332F0;
56418: 	sub_823DE668(ctx, base);
56419: 	// lwz r11,532(r31)
56420: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 532);
56421: 	// lwz r11,0(r11)
56422: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
56423: 	// addi r3,r11,12
56424: 	ctx.r3.s64 = ctx.r11.s64 + 12;
56425: 	// bl 0x824f6238
56426: 	ctx.lr = 0x82433300;
56427: 	sub_824F6238(ctx, base);
56428: 	// lwz r11,356(r31)
56429: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
56430: 	// lwz r10,404(r31)
56431: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 404);
56432: 	// addi r11,r11,90
56433: 	ctx.r11.s64 = ctx.r11.s64 + 90;
56434: 	// rlwinm r11,r11,2,0,29
56435: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
56436: 	// lwzx r11,r11,r31
56437: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
56438: 	// rlwinm r11,r11,2,0,29
56439: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
56440: 	// lwzx r3,r11,r10
56441: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
56442: 	// bl 0x823c9c98
56443: 	ctx.lr = 0x82433320;
56444: 	sub_823C9C98(ctx, base);
56445: 	// lwz r11,532(r31)
56446: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 532);
56447: 	// mr r10,r3
56448: 	ctx.r10.u64 = ctx.r3.u64;
56449: 	// mr r4,r30
56450: 	ctx.r4.u64 = ctx.r30.u64;
56451: 	// addi r3,r1,96
56452: 	ctx.r3.s64 = ctx.r1.s64 + 96;
56453: 	// lwz r11,0(r11)
56454: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
56455: 	// lwz r11,28(r11)
56456: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
56457: 	// mullw r5,r11,r10
56458: 	ctx.r5.s64 = int64_t(ctx.r11.s32) * int64_t(ctx.r10.s32);
56459: 	// bl 0x827551c0
56460: 	ctx.lr = 0x82433340;
56461: 	sub_827551C0(ctx, base);
56462: 	// lwz r11,532(r31)
56463: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 532);
56464: 	// lfs f1,0(r29)
56465: 	ctx.fpscr.disableFlushMode();
56466: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 0);
56467: 	ctx.f1.f64 = double(temp.f32);
56468: 	// lwz r3,0(r11)
56469: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
56470: 	// li r6,2
56471: 	ctx.r6.s64 = 2;
56472: 	// addi r4,r1,96
56473: 	ctx.r4.s64 = ctx.r1.s64 + 96;
56474: 	// bl 0x823de558
56475: 	ctx.lr = 0x82433358;
56476: 	sub_823DE558(ctx, base);
56477: 	// lis r11,-32226
56478: 	ctx.r11.s64 = -2111963136;
56479: 	// lis r10,-32225
56480: 	ctx.r10.s64 = -2111897600;
56481: 	// addi r11,r11,-2512
56482: 	ctx.r11.s64 = ctx.r11.s64 + -2512;
56483: 	// addi r4,r10,-28428
56484: 	ctx.r4.s64 = ctx.r10.s64 + -28428;
56485: 	// li r6,0
56486: 	ctx.r6.s64 = 0;
56487: 	// lfs f1,2680(r11)
56488: 	ctx.fpscr.disableFlushMode();
56489: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 2680);
56490: 	ctx.f1.f64 = double(temp.f32);
56491: 	// lwz r11,532(r31)
56492: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 532);
56493: 	// lwz r3,0(r11)
56494: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
56495: 	// bl 0x823de558
56496: 	ctx.lr = 0x8243337C;
56497: 	sub_823DE558(ctx, base);
56498: loc_8243337C:
56499: 	// lbz r11,540(r31)
56500: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 540);
56501: 	// cmplwi r11,0
56502: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56503: 	// beq 0x824334e8
56504: 	if (ctx.cr0.eq) goto loc_824334E8;

=== Call 20 in sub_82434480 : harmonyrecomp_recomp.19.cpp:59470 ===
59440: loc_82434764:
59441: 	// stb r29,116(r1)
59442: 	REX_STORE_U8(ctx.r1.u32 + 116, ctx.r29.u8);
59443: 	// addi r4,r1,116
59444: 	ctx.r4.s64 = ctx.r1.s64 + 116;
59445: 	// stb r29,117(r1)
59446: 	REX_STORE_U8(ctx.r1.u32 + 117, ctx.r29.u8);
59447: 	// stb r29,118(r1)
59448: 	REX_STORE_U8(ctx.r1.u32 + 118, ctx.r29.u8);
59449: 	// stb r30,119(r1)
59450: 	REX_STORE_U8(ctx.r1.u32 + 119, ctx.r30.u8);
59451: loc_82434778:
59452: 	// lwz r11,0(r3)
59453: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
59454: 	// lwz r11,12(r11)
59455: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
59456: 	// mtctr r11
59457: 	ctx.ctr.u64 = ctx.r11.u64;
59458: 	// bctrl 
59459: 	ctx.lr = 0x82434788;
59460: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
59461: 	// bl 0x82223348
59462: 	ctx.lr = 0x8243478C;
59463: 	sub_82223348(ctx, base);
59464: 	// addi r26,r3,4120
59465: 	ctx.r26.s64 = ctx.r3.s64 + 4120;
59466: 	// mr r3,r28
59467: 	ctx.r3.u64 = ctx.r28.u64;
59468: 	// bl 0x823c9c98
59469: 	ctx.lr = 0x82434798;
59470: 	sub_823C9C98(ctx, base);
59471: 	// lwz r11,9332(r26)
59472: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 9332);
59473: 	// cmplw cr6,r11,r3
59474: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r3.u32, ctx.xer);
59475: 	// lwz r3,196(r31)
59476: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 196);
59477: 	// bge cr6,0x824347c0
59478: 	if (!ctx.cr6.lt) goto loc_824347C0;
59479: 	// stb r30,100(r1)
59480: 	REX_STORE_U8(ctx.r1.u32 + 100, ctx.r30.u8);
59481: 	// addi r4,r1,100
59482: 	ctx.r4.s64 = ctx.r1.s64 + 100;
59483: 	// stb r29,101(r1)
59484: 	REX_STORE_U8(ctx.r1.u32 + 101, ctx.r29.u8);
59485: 	// stb r29,102(r1)
59486: 	REX_STORE_U8(ctx.r1.u32 + 102, ctx.r29.u8);
59487: 	// stb r30,103(r1)
59488: 	REX_STORE_U8(ctx.r1.u32 + 103, ctx.r30.u8);
59489: 	// b 0x824347d4
59490: 	goto loc_824347D4;
59491: loc_824347C0:
59492: 	// stb r29,84(r1)
59493: 	REX_STORE_U8(ctx.r1.u32 + 84, ctx.r29.u8);
59494: 	// addi r4,r1,84
59495: 	ctx.r4.s64 = ctx.r1.s64 + 84;
59496: 	// stb r29,85(r1)
59497: 	REX_STORE_U8(ctx.r1.u32 + 85, ctx.r29.u8);
59498: 	// stb r29,86(r1)
59499: 	REX_STORE_U8(ctx.r1.u32 + 86, ctx.r29.u8);
59500: 	// stb r30,87(r1)
59501: 	REX_STORE_U8(ctx.r1.u32 + 87, ctx.r30.u8);
59502: loc_824347D4:
59503: 	// lwz r11,0(r3)
59504: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
59505: 	// lwz r11,12(r11)
59506: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 12);
59507: 	// mtctr r11
59508: 	ctx.ctr.u64 = ctx.r11.u64;
59509: 	// bctrl 
59510: 	ctx.lr = 0x824347E4;
59511: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
59512: 	// addi r7,r1,81
59513: 	ctx.r7.s64 = ctx.r1.s64 + 81;
59514: 	// addi r6,r1,80
59515: 	ctx.r6.s64 = ctx.r1.s64 + 80;
59516: 	// addi r5,r1,104
59517: 	ctx.r5.s64 = ctx.r1.s64 + 104;
59518: 	// addi r4,r1,96
59519: 	ctx.r4.s64 = ctx.r1.s64 + 96;
59520: 	// mr r3,r28
59521: 	ctx.r3.u64 = ctx.r28.u64;
59522: 	// bl 0x823e4ab0
59523: 	ctx.lr = 0x824347FC;
59524: 	sub_823E4AB0(ctx, base);
59525: 	// stw r3,516(r31)
59526: 	REX_STORE_U32(ctx.r31.u32 + 516, ctx.r3.u32);
59527: 	// cmpwi cr6,r3,1
59528: 	ctx.cr6.compare<int32_t>(ctx.r3.s32, 1, ctx.xer);
59529: 	// beq cr6,0x82434b34
59530: 	if (ctx.cr6.eq) goto loc_82434B34;

=== Call 21 in sub_82434FE8 : harmonyrecomp_recomp.19.cpp:60846 ===
60816: 	// mr r30,r26
60817: 	ctx.r30.u64 = ctx.r26.u64;
60818: 	// addi r28,r11,-31904
60819: 	ctx.r28.s64 = ctx.r11.s64 + -31904;
60820: loc_824350E4:
60821: 	// cmpw cr6,r30,r27
60822: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, ctx.r27.s32, ctx.xer);
60823: 	// bge cr6,0x8243513c
60824: 	if (!ctx.cr6.lt) goto loc_8243513C;
60825: 	// lwz r11,396(r31)
60826: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 396);
60827: 	// lwz r10,404(r31)
60828: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 404);
60829: 	// add r11,r11,r30
60830: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r30.u64;
60831: 	// rlwinm r11,r11,2,0,29
60832: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
60833: 	// lwzx r25,r11,r10
60834: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
60835: 	// mr r3,r25
60836: 	ctx.r3.u64 = ctx.r25.u64;
60837: 	// bl 0x823c8d50
60838: 	ctx.lr = 0x82435108;
60839: 	sub_823C8D50(ctx, base);
60840: 	// mr r24,r3
60841: 	ctx.r24.u64 = ctx.r3.u64;
60842: 	// mr r3,r25
60843: 	ctx.r3.u64 = ctx.r25.u64;
60844: 	// bl 0x823c9c98
60845: 	ctx.lr = 0x82435114;
60846: 	sub_823C9C98(ctx, base);
60847: 	// mr r25,r3
60848: 	ctx.r25.u64 = ctx.r3.u64;
60849: 	// mr r5,r24
60850: 	ctx.r5.u64 = ctx.r24.u64;
60851: 	// li r4,256
60852: 	ctx.r4.s64 = 256;
60853: 	// addi r3,r1,112
60854: 	ctx.r3.s64 = ctx.r1.s64 + 112;
60855: 	// bl 0x823dc188
60856: 	ctx.lr = 0x82435128;
60857: 	sub_823DC188(ctx, base);
60858: 	// mr r4,r28
60859: 	ctx.r4.u64 = ctx.r28.u64;
60860: 	// mr r5,r25
60861: 	ctx.r5.u64 = ctx.r25.u64;
60862: 	// addi r3,r1,80
60863: 	ctx.r3.s64 = ctx.r1.s64 + 80;
60864: 	// bl 0x827551c0
60865: 	ctx.lr = 0x82435138;
60866: 	sub_827551C0(ctx, base);
60867: 	// b 0x82435144
60868: 	goto loc_82435144;
60869: loc_8243513C:
60870: 	// stb r26,112(r1)
60871: 	REX_STORE_U8(ctx.r1.u32 + 112, ctx.r26.u8);
60872: 	// stb r26,80(r1)
60873: 	REX_STORE_U8(ctx.r1.u32 + 80, ctx.r26.u8);
60874: loc_82435144:
60875: 	// lwz r11,-44(r29)
60876: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -44);
60877: 	// li r5,1
60878: 	ctx.r5.s64 = 1;
60879: 	// addi r4,r1,112
60880: 	ctx.r4.s64 = ctx.r1.s64 + 112;
60881: 	// lwz r11,16(r11)
60882: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
60883: 	// lwz r3,0(r11)
60884: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
60885: 	// lwz r11,0(r3)
60886: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
60887: 	// lwz r11,8(r11)
60888: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
60889: 	// mtctr r11
60890: 	ctx.ctr.u64 = ctx.r11.u64;
60891: 	// bctrl 
60892: 	ctx.lr = 0x82435168;
60893: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
60894: 	// lwzu r11,4(r29)
60895: 	ea = 4 + ctx.r29.u32;
60896: 	ctx.r11.u64 = REX_LOAD_U32(ea);
60897: 	ctx.r29.u32 = ea;
60898: 	// li r5,1
60899: 	ctx.r5.s64 = 1;
60900: 	// addi r4,r1,80
60901: 	ctx.r4.s64 = ctx.r1.s64 + 80;
60902: 	// lwz r11,16(r11)
60903: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
60904: 	// lwz r3,0(r11)
60905: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
60906: 	// lwz r11,0(r3)

=== Call 22 in sub_82436690 : harmonyrecomp_recomp.19.cpp:64154 ===
64124: 	goto loc_82436714;
64125: loc_82436710:
64126: 	// mr r11,r27
64127: 	ctx.r11.u64 = ctx.r27.u64;
64128: loc_82436714:
64129: 	// li r29,1
64130: 	ctx.r29.s64 = 1;
64131: 	// stw r11,532(r30)
64132: 	REX_STORE_U32(ctx.r30.u32 + 532, ctx.r11.u32);
64133: 	// lwz r11,0(r11)
64134: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
64135: 	// lis r10,-32225
64136: 	ctx.r10.s64 = -2111897600;
64137: 	// stw r29,32(r11)
64138: 	REX_STORE_U32(ctx.r11.u32 + 32, ctx.r29.u32);
64139: 	// li r5,1
64140: 	ctx.r5.s64 = 1;
64141: 	// stw r29,28(r11)
64142: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r29.u32);
64143: 	// addi r4,r10,-31904
64144: 	ctx.r4.s64 = ctx.r10.s64 + -31904;
64145: 	// addi r3,r11,40
64146: 	ctx.r3.s64 = ctx.r11.s64 + 40;
64147: 	// bl 0x827551c0
64148: 	ctx.lr = 0x8243673C;
64149: 	sub_827551C0(ctx, base);
64150: 	// mr r3,r26
64151: 	ctx.r3.u64 = ctx.r26.u64;
64152: 	// bl 0x823c9c98
64153: 	ctx.lr = 0x82436744;
64154: 	sub_823C9C98(ctx, base);
64155: 	// mr r31,r3
64156: 	ctx.r31.u64 = ctx.r3.u64;
64157: 	// bl 0x82223348
64158: 	ctx.lr = 0x8243674C;
64159: 	sub_82223348(ctx, base);
64160: 	// mr r4,r26
64161: 	ctx.r4.u64 = ctx.r26.u64;
64162: 	// lwz r28,13452(r3)
64163: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r3.u32 + 13452);
64164: 	// lwz r3,444(r30)
64165: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r30.u32 + 444);
64166: 	// bl 0x82459238
64167: 	ctx.lr = 0x8243675C;
64168: 	sub_82459238(ctx, base);
64169: 	// subfic r11,r3,9
64170: 	ctx.xer.ca = ctx.r3.u32 <= 9;
64171: 	ctx.r11.u64 = static_cast<uint64_t>(9) - ctx.r3.u64;
64172: 	// mr r9,r27
64173: 	ctx.r9.u64 = ctx.r27.u64;
64174: 	// mullw r10,r11,r31
64175: 	ctx.r10.s64 = int64_t(ctx.r11.s32) * int64_t(ctx.r31.s32);
64176: loc_82436768:
64177: 	// cmplw cr6,r28,r10
64178: 	ctx.cr6.compare<uint32_t>(ctx.r28.u32, ctx.r10.u32, ctx.xer);
64179: 	// bge cr6,0x8243678c
64180: 	if (!ctx.cr6.lt) goto loc_8243678C;
64181: 	// addi r11,r11,-1
64182: 	ctx.r11.s64 = ctx.r11.s64 + -1;
64183: 	// subf r10,r31,r10
64184: 	ctx.r10.u64 = ctx.r10.u64 - ctx.r31.u64;
64185: 	// cmplwi cr6,r11,1
64186: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 1, ctx.xer);
64187: 	// beq cr6,0x8243678c
64188: 	if (ctx.cr6.eq) goto loc_8243678C;
64189: 	// addi r9,r9,1
64190: 	ctx.r9.s64 = ctx.r9.s64 + 1;
64191: 	// cmplwi cr6,r9,9
64192: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 9, ctx.xer);
64193: 	// blt cr6,0x82436768
64194: 	if (ctx.cr6.lt) goto loc_82436768;
64195: loc_8243678C:
64196: 	// lwz r10,532(r30)
64197: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 532);
64198: 	// cmplwi cr6,r11,1
64199: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 1, ctx.xer);
64200: 	// lwz r10,0(r10)
64201: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
64202: 	// bge cr6,0x824367a4
64203: 	if (!ctx.cr6.lt) goto loc_824367A4;
64204: 	// mr r11,r29
64205: 	ctx.r11.u64 = ctx.r29.u64;
64206: 	// b 0x824367b0
64207: 	goto loc_824367B0;
64208: loc_824367A4:
64209: 	// cmplwi cr6,r11,9
64210: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 9, ctx.xer);
64211: 	// ble cr6,0x824367b0
64212: 	if (!ctx.cr6.gt) goto loc_824367B0;
64213: 	// li r11,9
64214: 	ctx.r11.s64 = 9;

=== Call 23 in sub_824380B8 : harmonyrecomp_recomp.19.cpp:68414 ===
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
68469: 
68470: DEFINE_REX_FUNC(sub_824383A8) {
68471: 	REX_FUNC_PROLOGUE();
68472: 	uint32_t ea{};
68473: 	// mflr r12
68474: 	ctx.r12.u64 = ctx.lr;

=== Call 24 in sub_82438A78 : harmonyrecomp_recomp.19.cpp:69646 ===
69616: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 9, ctx.xer);
69617: 	// bgt cr6,0x82438c64
69618: 	if (ctx.cr6.gt) goto loc_82438C64;
69619: 	// lwz r11,356(r31)
69620: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
69621: 	// mr r5,r30
69622: 	ctx.r5.u64 = ctx.r30.u64;
69623: 	// lwz r10,404(r31)
69624: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 404);
69625: 	// addi r11,r11,90
69626: 	ctx.r11.s64 = ctx.r11.s64 + 90;
69627: 	// lwz r3,444(r31)
69628: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + 444);
69629: 	// rlwinm r11,r11,2,0,29
69630: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
69631: 	// lwzx r11,r11,r31
69632: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
69633: 	// rlwinm r11,r11,2,0,29
69634: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
69635: 	// lwzx r28,r11,r10
69636: 	ctx.r28.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
69637: 	// mr r4,r28
69638: 	ctx.r4.u64 = ctx.r28.u64;
69639: 	// bl 0x82459188
69640: 	ctx.lr = 0x82438B40;
69641: 	sub_82459188(ctx, base);
69642: 	// mr r3,r28
69643: 	ctx.r3.u64 = ctx.r28.u64;
69644: 	// bl 0x823c9c98
69645: 	ctx.lr = 0x82438B48;
69646: 	sub_823C9C98(ctx, base);
69647: 	// rlwinm r28,r3,30,2,31
69648: 	ctx.r28.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 30) & 0x3FFFFFFF;
69649: 	// bl 0x82223348
69650: 	ctx.lr = 0x82438B50;
69651: 	sub_82223348(ctx, base);
69652: 	// lwz r11,13452(r3)
69653: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 13452);
69654: 	// stw r11,536(r31)
69655: 	REX_STORE_U32(ctx.r31.u32 + 536, ctx.r11.u32);
69656: 	// bl 0x82223348
69657: 	ctx.lr = 0x82438B5C;
69658: 	sub_82223348(ctx, base);
69659: 	// addi r11,r3,4120
69660: 	ctx.r11.s64 = ctx.r3.s64 + 4120;
69661: 	// lis r10,1525
69662: 	ctx.r10.s64 = 99942400;
69663: 	// mullw r9,r28,r30
69664: 	ctx.r9.s64 = int64_t(ctx.r28.s32) * int64_t(ctx.r30.s32);
69665: 	// lwz r8,9332(r11)
69666: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r11.u32 + 9332);
69667: 	// ori r10,r10,57599
69668: 	ctx.r10.u64 = ctx.r10.u64 | 57599;
69669: 	// add r7,r9,r8
69670: 	ctx.r7.u64 = ctx.r9.u64 + ctx.r8.u64;
69671: 	// cmplw cr6,r7,r10
69672: 	ctx.cr6.compare<uint32_t>(ctx.r7.u32, ctx.r10.u32, ctx.xer);
69673: 	// ble cr6,0x82438b84
69674: 	if (!ctx.cr6.gt) goto loc_82438B84;
69675: 	// stw r10,9332(r11)
69676: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r10.u32);
69677: 	// b 0x82438ba4
69678: 	goto loc_82438BA4;
69679: loc_82438B84:
69680: 	// cmpwi cr6,r9,0
69681: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, 0, ctx.xer);
69682: 	// bge cr6,0x82438ba0
69683: 	if (!ctx.cr6.lt) goto loc_82438BA0;
69684: 	// neg r10,r9
69685: 	ctx.r10.s64 = static_cast<int64_t>(-ctx.r9.u64);
69686: 	// cmplw cr6,r8,r10
69687: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, ctx.r10.u32, ctx.xer);
69688: 	// bge cr6,0x82438ba0
69689: 	if (!ctx.cr6.lt) goto loc_82438BA0;
69690: 	// stw r29,9332(r11)
69691: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r29.u32);
69692: 	// b 0x82438ba4
69693: 	goto loc_82438BA4;
69694: loc_82438BA0:
69695: 	// stw r7,9332(r11)
69696: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r7.u32);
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

=== Call 25 in sub_824392D8 : harmonyrecomp_recomp.19.cpp:71024 ===
70994: 	ctx.fpscr.disableFlushMode();
70995: 	ctx.f1.f64 = ctx.f31.f64;
70996: 	// bl 0x823de668
70997: 	ctx.lr = 0x82439470;
70998: 	sub_823DE668(ctx, base);
70999: 	// lwz r11,532(r31)
71000: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 532);
71001: 	// lwz r11,0(r11)
71002: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
71003: 	// addi r3,r11,12
71004: 	ctx.r3.s64 = ctx.r11.s64 + 12;
71005: 	// bl 0x824f6238
71006: 	ctx.lr = 0x82439480;
71007: 	sub_824F6238(ctx, base);
71008: 	// lwz r11,356(r31)
71009: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
71010: 	// lwz r10,404(r31)
71011: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 404);
71012: 	// addi r11,r11,90
71013: 	ctx.r11.s64 = ctx.r11.s64 + 90;
71014: 	// rlwinm r11,r11,2,0,29
71015: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
71016: 	// lwzx r11,r11,r31
71017: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
71018: 	// rlwinm r11,r11,2,0,29
71019: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
71020: 	// lwzx r3,r11,r10
71021: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
71022: 	// bl 0x823c9c98
71023: 	ctx.lr = 0x824394A0;
71024: 	sub_823C9C98(ctx, base);
71025: 	// lwz r11,532(r31)
71026: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 532);
71027: 	// rlwinm r10,r3,30,2,31
71028: 	ctx.r10.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 30) & 0x3FFFFFFF;
71029: 	// mr r4,r30
71030: 	ctx.r4.u64 = ctx.r30.u64;
71031: 	// addi r3,r1,96
71032: 	ctx.r3.s64 = ctx.r1.s64 + 96;
71033: 	// lwz r11,0(r11)
71034: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
71035: 	// lwz r11,28(r11)
71036: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 28);
71037: 	// mullw r5,r11,r10
71038: 	ctx.r5.s64 = int64_t(ctx.r11.s32) * int64_t(ctx.r10.s32);
71039: 	// bl 0x827551c0
71040: 	ctx.lr = 0x824394C0;
71041: 	sub_827551C0(ctx, base);
71042: 	// lwz r11,532(r31)
71043: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 532);
71044: 	// lfs f1,0(r29)
71045: 	ctx.fpscr.disableFlushMode();
71046: 	temp.u32 = REX_LOAD_U32(ctx.r29.u32 + 0);
71047: 	ctx.f1.f64 = double(temp.f32);
71048: 	// lwz r3,0(r11)
71049: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
71050: 	// li r6,2
71051: 	ctx.r6.s64 = 2;
71052: 	// addi r4,r1,96
71053: 	ctx.r4.s64 = ctx.r1.s64 + 96;
71054: 	// bl 0x823de558
71055: 	ctx.lr = 0x824394D8;
71056: 	sub_823DE558(ctx, base);
71057: 	// lis r11,-32226
71058: 	ctx.r11.s64 = -2111963136;
71059: 	// lis r10,-32225
71060: 	ctx.r10.s64 = -2111897600;
71061: 	// addi r11,r11,-2512
71062: 	ctx.r11.s64 = ctx.r11.s64 + -2512;
71063: 	// addi r4,r10,-28428
71064: 	ctx.r4.s64 = ctx.r10.s64 + -28428;
71065: 	// li r6,0
71066: 	ctx.r6.s64 = 0;
71067: 	// lfs f1,2680(r11)
71068: 	ctx.fpscr.disableFlushMode();
71069: 	temp.u32 = REX_LOAD_U32(ctx.r11.u32 + 2680);
71070: 	ctx.f1.f64 = double(temp.f32);
71071: 	// lwz r11,532(r31)
71072: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 532);
71073: 	// lwz r3,0(r11)
71074: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
71075: 	// bl 0x823de558
71076: 	ctx.lr = 0x824394FC;
71077: 	sub_823DE558(ctx, base);
71078: loc_824394FC:
71079: 	// lbz r11,540(r31)
71080: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r31.u32 + 540);
71081: 	// cmplwi r11,0
71082: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
71083: 	// beq 0x82439668
71084: 	if (ctx.cr0.eq) goto loc_82439668;

=== Call 26 in sub_8243B110 : harmonyrecomp_recomp.19.cpp:75377 ===
75347: 	// mr r30,r26
75348: 	ctx.r30.u64 = ctx.r26.u64;
75349: 	// addi r28,r11,-31904
75350: 	ctx.r28.s64 = ctx.r11.s64 + -31904;
75351: loc_8243B20C:
75352: 	// cmpw cr6,r30,r27
75353: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, ctx.r27.s32, ctx.xer);
75354: 	// bge cr6,0x8243b264
75355: 	if (!ctx.cr6.lt) goto loc_8243B264;
75356: 	// lwz r11,396(r31)
75357: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 396);
75358: 	// lwz r10,404(r31)
75359: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + 404);
75360: 	// add r11,r11,r30
75361: 	ctx.r11.u64 = ctx.r11.u64 + ctx.r30.u64;
75362: 	// rlwinm r11,r11,2,0,29
75363: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
75364: 	// lwzx r25,r11,r10
75365: 	ctx.r25.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r10.u32);
75366: 	// mr r3,r25
75367: 	ctx.r3.u64 = ctx.r25.u64;
75368: 	// bl 0x823c8d50
75369: 	ctx.lr = 0x8243B230;
75370: 	sub_823C8D50(ctx, base);
75371: 	// mr r24,r3
75372: 	ctx.r24.u64 = ctx.r3.u64;
75373: 	// mr r3,r25
75374: 	ctx.r3.u64 = ctx.r25.u64;
75375: 	// bl 0x823c9c98
75376: 	ctx.lr = 0x8243B23C;
75377: 	sub_823C9C98(ctx, base);
75378: 	// rlwinm r25,r3,30,2,31
75379: 	ctx.r25.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 30) & 0x3FFFFFFF;
75380: 	// mr r5,r24
75381: 	ctx.r5.u64 = ctx.r24.u64;
75382: 	// li r4,256
75383: 	ctx.r4.s64 = 256;
75384: 	// addi r3,r1,112
75385: 	ctx.r3.s64 = ctx.r1.s64 + 112;
75386: 	// bl 0x823dc188
75387: 	ctx.lr = 0x8243B250;
75388: 	sub_823DC188(ctx, base);
75389: 	// mr r4,r28
75390: 	ctx.r4.u64 = ctx.r28.u64;
75391: 	// mr r5,r25
75392: 	ctx.r5.u64 = ctx.r25.u64;
75393: 	// addi r3,r1,80
75394: 	ctx.r3.s64 = ctx.r1.s64 + 80;
75395: 	// bl 0x827551c0
75396: 	ctx.lr = 0x8243B260;
75397: 	sub_827551C0(ctx, base);
75398: 	// b 0x8243b26c
75399: 	goto loc_8243B26C;
75400: loc_8243B264:
75401: 	// stb r26,112(r1)
75402: 	REX_STORE_U8(ctx.r1.u32 + 112, ctx.r26.u8);
75403: 	// stb r26,80(r1)
75404: 	REX_STORE_U8(ctx.r1.u32 + 80, ctx.r26.u8);
75405: loc_8243B26C:
75406: 	// lwz r11,-44(r29)
75407: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -44);
75408: 	// li r5,1
75409: 	ctx.r5.s64 = 1;
75410: 	// addi r4,r1,112
75411: 	ctx.r4.s64 = ctx.r1.s64 + 112;
75412: 	// lwz r11,16(r11)
75413: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
75414: 	// lwz r3,0(r11)
75415: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
75416: 	// lwz r11,0(r3)
75417: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
75418: 	// lwz r11,8(r11)
75419: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
75420: 	// mtctr r11
75421: 	ctx.ctr.u64 = ctx.r11.u64;
75422: 	// bctrl 
75423: 	ctx.lr = 0x8243B290;
75424: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
75425: 	// lwzu r11,4(r29)
75426: 	ea = 4 + ctx.r29.u32;
75427: 	ctx.r11.u64 = REX_LOAD_U32(ea);
75428: 	ctx.r29.u32 = ea;
75429: 	// li r5,1
75430: 	ctx.r5.s64 = 1;
75431: 	// addi r4,r1,80
75432: 	ctx.r4.s64 = ctx.r1.s64 + 80;
75433: 	// lwz r11,16(r11)
75434: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
75435: 	// lwz r3,0(r11)
75436: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
75437: 	// lwz r11,0(r3)

=== Call 27 in sub_8243B5A0 : harmonyrecomp_recomp.20.cpp:152 ===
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

=== Call 28 in sub_8243B5A0 : harmonyrecomp_recomp.20.cpp:288 ===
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

=== Call 29 in sub_8243B5A0 : harmonyrecomp_recomp.20.cpp:466 ===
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

=== Call 30 in sub_8243B5A0 : harmonyrecomp_recomp.20.cpp:600 ===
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

=== Call 31 in sub_8243B5A0 : harmonyrecomp_recomp.20.cpp:734 ===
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

=== Call 32 in sub_8243B5A0 : harmonyrecomp_recomp.20.cpp:868 ===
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

=== Call 33 in sub_8243B5A0 : harmonyrecomp_recomp.20.cpp:1002 ===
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

=== Call 34 in sub_8243B5A0 : harmonyrecomp_recomp.20.cpp:1225 ===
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

=== Call 35 in sub_82459050 : harmonyrecomp_recomp.21.cpp:2084 ===
2054: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 13, ctx.xer);
2055: 	// beq cr6,0x824590c0
2056: 	if (ctx.cr6.eq) goto loc_824590C0;
2057: 	// cmpwi cr6,r10,14
2058: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 14, ctx.xer);
2059: 	// beq cr6,0x824590b8
2060: 	if (ctx.cr6.eq) goto loc_824590B8;
2061: 	// mulli r3,r30,100
2062: 	ctx.r3.s64 = static_cast<int64_t>(ctx.r30.u64 * static_cast<uint64_t>(100));
2063: 	// b 0x824590c4
2064: 	goto loc_824590C4;
2065: loc_824590B8:
2066: 	// mulli r3,r30,5000
2067: 	ctx.r3.s64 = static_cast<int64_t>(ctx.r30.u64 * static_cast<uint64_t>(5000));
2068: 	// b 0x824590c4
2069: 	goto loc_824590C4;
2070: loc_824590C0:
2071: 	// li r3,0
2072: 	ctx.r3.s64 = 0;
2073: loc_824590C4:
2074: 	// bl 0x82224060
2075: 	ctx.lr = 0x824590C8;
2076: 	sub_82224060(ctx, base);
2077: 	// b 0x8245915c
2078: 	goto loc_8245915C;
2079: loc_824590CC:
2080: 	// mr r3,r29
2081: 	ctx.r3.u64 = ctx.r29.u64;
2082: 	// bl 0x823c9c98
2083: 	ctx.lr = 0x824590D4;
2084: 	sub_823C9C98(ctx, base);
2085: 	// li r11,10
2086: 	ctx.r11.s64 = 10;
2087: 	// mullw r31,r3,r30
2088: 	ctx.r31.s64 = int64_t(ctx.r3.s32) * int64_t(ctx.r30.s32);
2089: 	// divw r11,r3,r11
2090: 	ctx.r11.u64 = uint32_t((ctx.r11.s32 && !(ctx.r3.s32 == INT32_MIN && ctx.r11.s32 == -1)) ? ctx.r3.s32 / ctx.r11.s32 : 0);
2091: 	// cmpwi r3,0
2092: 	ctx.cr0.compare<int32_t>(ctx.r3.s32, 0, ctx.xer);
2093: 	// ble 0x824590f4
2094: 	if (!ctx.cr0.gt) goto loc_824590F4;
2095: 	// cmpwi cr6,r11,10
2096: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 10, ctx.xer);
2097: 	// bge cr6,0x824590f4
2098: 	if (!ctx.cr6.lt) goto loc_824590F4;
2099: 	// li r11,10
2100: 	ctx.r11.s64 = 10;
2101: loc_824590F4:
2102: 	// mullw r3,r11,r30
2103: 	ctx.r3.s64 = int64_t(ctx.r11.s32) * int64_t(ctx.r30.s32);
2104: 	// bl 0x82223f68
2105: 	ctx.lr = 0x824590FC;
2106: 	sub_82223F68(ctx, base);
2107: 	// bl 0x82223348
2108: 	ctx.lr = 0x82459100;
2109: 	sub_82223348(ctx, base);
2110: 	// addi r11,r3,4120
2111: 	ctx.r11.s64 = ctx.r3.s64 + 4120;
2112: 	// lis r10,1525
2113: 	ctx.r10.s64 = 99942400;
2114: 	// ori r10,r10,57599
2115: 	ctx.r10.u64 = ctx.r10.u64 | 57599;
2116: 	// lwz r9,9332(r11)
2117: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 9332);
2118: 	// add r8,r9,r31
2119: 	ctx.r8.u64 = ctx.r9.u64 + ctx.r31.u64;
2120: 	// cmplw cr6,r8,r10
2121: 	ctx.cr6.compare<uint32_t>(ctx.r8.u32, ctx.r10.u32, ctx.xer);
2122: 	// bgt cr6,0x82459134
2123: 	if (ctx.cr6.gt) goto loc_82459134;
2124: 	// cmpwi cr6,r31,0
2125: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
2126: 	// bge cr6,0x8245913c
2127: 	if (!ctx.cr6.lt) goto loc_8245913C;
2128: 	// neg r10,r31
2129: 	ctx.r10.s64 = static_cast<int64_t>(-ctx.r31.u64);
2130: 	// cmplw cr6,r9,r10
2131: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r10.u32, ctx.xer);
2132: 	// bge cr6,0x8245913c
2133: 	if (!ctx.cr6.lt) goto loc_8245913C;
2134: 	// li r10,0
2135: 	ctx.r10.s64 = 0;
2136: loc_82459134:
2137: 	// stw r10,9332(r11)
2138: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r10.u32);
2139: 	// b 0x82459140
2140: 	goto loc_82459140;
2141: loc_8245913C:
2142: 	// stw r8,9332(r11)
2143: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r8.u32);
2144: loc_82459140:

=== Call 36 in sub_82460F40 : harmonyrecomp_recomp.21.cpp:21575 ===
21545: 	// mr r11,r27
21546: 	ctx.r11.u64 = ctx.r27.u64;
21547: 	// addi r10,r29,4
21548: 	ctx.r10.s64 = ctx.r29.s64 + 4;
21549: loc_82460FF0:
21550: 	// lwz r9,0(r10)
21551: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
21552: 	// cmplw cr6,r30,r9
21553: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, ctx.r9.u32, ctx.xer);
21554: 	// blt cr6,0x82461010
21555: 	if (ctx.cr6.lt) goto loc_82461010;
21556: 	// addi r11,r11,1
21557: 	ctx.r11.s64 = ctx.r11.s64 + 1;
21558: 	// addi r10,r10,4
21559: 	ctx.r10.s64 = ctx.r10.s64 + 4;
21560: 	// cmplwi cr6,r11,16
21561: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 16, ctx.xer);
21562: 	// blt cr6,0x82460ff0
21563: 	if (ctx.cr6.lt) goto loc_82460FF0;
21564: 	// mr r11,r27
21565: 	ctx.r11.u64 = ctx.r27.u64;
21566: loc_82461010:
21567: 	// cmpwi cr6,r11,1
21568: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 1, ctx.xer);
21569: 	// bne cr6,0x82461088
21570: 	if (!ctx.cr6.eq) goto loc_82461088;
21571: 	// mr r3,r30
21572: 	ctx.r3.u64 = ctx.r30.u64;
21573: 	// bl 0x823c9c98
21574: 	ctx.lr = 0x82461020;
21575: 	sub_823C9C98(ctx, base);
21576: 	// mr. r5,r3
21577: 	ctx.r5.u64 = ctx.r3.u64;
21578: 	ctx.cr0.compare<int32_t>(ctx.r5.s32, 0, ctx.xer);
21579: 	// beq 0x82461088
21580: 	if (ctx.cr0.eq) goto loc_82461088;
21581: 	// lis r11,-32225
21582: 	ctx.r11.s64 = -2111897600;
21583: 	// addi r3,r1,128
21584: 	ctx.r3.s64 = ctx.r1.s64 + 128;
21585: 	// addi r4,r11,-27788
21586: 	ctx.r4.s64 = ctx.r11.s64 + -27788;
21587: 	// li r26,2
21588: 	ctx.r26.s64 = 2;
21589: 	// bl 0x827551c0
21590: 	ctx.lr = 0x8246103C;
21591: 	sub_827551C0(ctx, base);
21592: 	// addi r11,r1,128
21593: 	ctx.r11.s64 = ctx.r1.s64 + 128;
21594: 	// mr r10,r11
21595: 	ctx.r10.u64 = ctx.r11.u64;
21596: loc_82461044:
21597: 	// lbz r9,0(r11)
21598: 	ctx.r9.u64 = REX_LOAD_U8(ctx.r11.u32 + 0);
21599: 	// addi r11,r11,1
21600: 	ctx.r11.s64 = ctx.r11.s64 + 1;
21601: 	// cmplwi cr6,r9,0
21602: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, 0, ctx.xer);
21603: 	// bne cr6,0x82461044
21604: 	if (!ctx.cr6.eq) goto loc_82461044;
21605: 	// subf r11,r10,r11
21606: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
21607: 	// addi r11,r11,-1
21608: 	ctx.r11.s64 = ctx.r11.s64 + -1;
21609: 	// rotlwi r11,r11,0
21610: 	ctx.r11.u64 = __builtin_rotateleft32(ctx.r11.u32, 0);
21611: 	// cmplwi cr6,r11,1024
21612: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 1024, ctx.xer);
21613: 	// bge cr6,0x82461088
21614: 	if (!ctx.cr6.lt) goto loc_82461088;
21615: 	// mr r11,r27
21616: 	ctx.r11.u64 = ctx.r27.u64;
21617: loc_8246106C:
21618: 	// addi r10,r1,128
21619: 	ctx.r10.s64 = ctx.r1.s64 + 128;
21620: 	// addi r9,r1,1408
21621: 	ctx.r9.s64 = ctx.r1.s64 + 1408;
21622: 	// lbzx r10,r11,r10
21623: 	ctx.r10.u64 = REX_LOAD_U8(ctx.r11.u32 + ctx.r10.u32);
21624: 	// cmplwi r10,0
21625: 	ctx.cr0.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
21626: 	// stbx r10,r11,r9
21627: 	REX_STORE_U8(ctx.r11.u32 + ctx.r9.u32, ctx.r10.u8);
21628: 	// addi r11,r11,1
21629: 	ctx.r11.s64 = ctx.r11.s64 + 1;
21630: 	// bne 0x8246106c
21631: 	if (!ctx.cr0.eq) goto loc_8246106C;
21632: loc_82461088:
21633: 	// bl 0x8245cce8
21634: 	ctx.lr = 0x8246108C;
21635: 	sub_8245CCE8(ctx, base);

=== Call 37 in sub_82460F40 : harmonyrecomp_recomp.21.cpp:21738 ===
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
21776: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r10.u32);
21777: 	// b 0x824611a8
21778: 	goto loc_824611A8;
21779: loc_82461188:
21780: 	// cmpwi cr6,r31,0
21781: 	ctx.cr6.compare<int32_t>(ctx.r31.s32, 0, ctx.xer);
21782: 	// bge cr6,0x824611a4
21783: 	if (!ctx.cr6.lt) goto loc_824611A4;
21784: 	// neg r10,r31
21785: 	ctx.r10.s64 = static_cast<int64_t>(-ctx.r31.u64);
21786: 	// cmplw cr6,r9,r10
21787: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r10.u32, ctx.xer);
21788: 	// bge cr6,0x824611a4
21789: 	if (!ctx.cr6.lt) goto loc_824611A4;
21790: 	// stw r27,9332(r11)
21791: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r27.u32);
21792: 	// b 0x824611a8
21793: 	goto loc_824611A8;
21794: loc_824611A4:
21795: 	// stw r8,9332(r11)
21796: 	REX_STORE_U32(ctx.r11.u32 + 9332, ctx.r8.u32);
21797: loc_824611A8:
21798: 	// lis r10,15

Files scanned: 66
Direct call sites found: 37
Contexts included: 37; limit: 60

````
<!-- END TRANSCRIPT: price-getter-callers-20261128-180319.txt -->

## buy-filter-table-trace-20261128-182513.txt

Historical project path: `harmonyrecomp/research/buy-filter-table-trace-20261128-182513.txt`; revision 1, updated 2026-11-28.  
Project-export SHA-256: `f9cad185233ba0df17dd681e79f9e144908342d4452ddc36c7508732d2aa5d43`  
Normalized transcript SHA-256: `5ac3973f0501c2e70502c046c908d9bafce81fe08a3206ed39764ad64105e6e4`

<!-- BEGIN TRANSCRIPT: buy-filter-table-trace-20261128-182513.txt -->
````text
﻿Read-only candidate buy filter and table pointer trace
Source: D:\Games\Retro\Recompiles\harmonyrecomp\.setup\package\src\generated\default
Direct calls and exact displacement stores only; indirect and alternate addressing may be missed.

=== Candidate global store (base unverified) in sub_823C76A0 : harmonyrecomp_recomp.16.cpp:13453 ===
13418: 	// bne cr6,0x823c7800
13419: 	if (!ctx.cr6.eq) goto loc_823C7800;
13420: 	// li r5,0
13421: 	ctx.r5.s64 = 0;
13422: 	// lwz r3,44(r28)
13423: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r28.u32 + 44);
13424: 	// li r4,92
13425: 	ctx.r4.s64 = 92;
13426: 	// bl 0x825fc4b0
13427: 	ctx.lr = 0x823C7784;
13428: 	sub_825FC4B0(ctx, base);
13429: 	// mr. r30,r3
13430: 	ctx.r30.u64 = ctx.r3.u64;
13431: 	ctx.cr0.compare<int32_t>(ctx.r30.s32, 0, ctx.xer);
13432: 	// beq 0x823c77a8
13433: 	if (ctx.cr0.eq) goto loc_823C77A8;
13434: 	// mr r3,r30
13435: 	ctx.r3.u64 = ctx.r30.u64;
13436: 	// bl 0x8246bb68
13437: 	ctx.lr = 0x823C7794;
13438: 	sub_8246BB68(ctx, base);
13439: 	// lis r11,-32225
13440: 	ctx.r11.s64 = -2111897600;
13441: 	// mr r3,r30
13442: 	ctx.r3.u64 = ctx.r30.u64;
13443: 	// addi r11,r11,-26424
13444: 	ctx.r11.s64 = ctx.r11.s64 + -26424;
13445: 	// stw r11,0(r30)
13446: 	REX_STORE_U32(ctx.r30.u32 + 0, ctx.r11.u32);
13447: 	// b 0x823c77ac
13448: 	goto loc_823C77AC;
13449: loc_823C77A8:
13450: 	// mr r3,r31
13451: 	ctx.r3.u64 = ctx.r31.u64;
13452: loc_823C77AC:
13453: 	// stw r3,-9852(r29)
13454: 	REX_STORE_U32(ctx.r29.u32 + -9852, ctx.r3.u32);
13455: 	// lwz r11,0(r3)
13456: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
13457: 	// lwz r11,0(r11)
13458: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
13459: 	// mtctr r11
13460: 	ctx.ctr.u64 = ctx.r11.u64;
13461: 	// bctrl 
13462: 	ctx.lr = 0x823C77C0;
13463: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
13464: 	// lwz r11,-9852(r29)
13465: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
13466: 	// cmplwi cr6,r11,0
13467: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13468: 	// beq cr6,0x823c7810
13469: 	if (ctx.cr6.eq) goto loc_823C7810;
13470: 	// addi r3,r11,12
13471: 	ctx.r3.s64 = ctx.r11.s64 + 12;
13472: 	// bl 0x8246cf38
13473: 	ctx.lr = 0x823C77D4;
13474: 	sub_8246CF38(ctx, base);
13475: 	// lwz r11,-9852(r29)
13476: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r29.u32 + -9852);
13477: 	// cmplwi cr6,r11,0
13478: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
13479: 	// stw r31,28(r11)
13480: 	REX_STORE_U32(ctx.r11.u32 + 28, ctx.r31.u32);
13481: 	// stw r31,60(r11)
13482: 	REX_STORE_U32(ctx.r11.u32 + 60, ctx.r31.u32);
13483: 	// stw r31,64(r11)
13484: 	REX_STORE_U32(ctx.r11.u32 + 64, ctx.r31.u32);
13485: 	// stw r31,68(r11)
13486: 	REX_STORE_U32(ctx.r11.u32 + 68, ctx.r31.u32);
13487: 	// stw r31,72(r11)
13488: 	REX_STORE_U32(ctx.r11.u32 + 72, ctx.r31.u32);

=== Candidate global store (base unverified) in sub_823C7FC8 : harmonyrecomp_recomp.16.cpp:14756 ===
14721: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14722: 	// lwz r11,4(r11)
14723: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14724: 	// mtctr r11
14725: 	ctx.ctr.u64 = ctx.r11.u64;
14726: 	// bctrl 
14727: 	ctx.lr = 0x823C8078;
14728: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14729: 	// lwz r31,-9852(r30)
14730: 	ctx.r31.u64 = REX_LOAD_U32(ctx.r30.u32 + -9852);
14731: 	// cmplwi cr6,r31,0
14732: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, 0, ctx.xer);
14733: 	// beq cr6,0x823c80a0
14734: 	if (ctx.cr6.eq) goto loc_823C80A0;
14735: 	// lis r11,-32225
14736: 	ctx.r11.s64 = -2111897600;
14737: 	// mr r3,r31
14738: 	ctx.r3.u64 = ctx.r31.u64;
14739: 	// addi r11,r11,-26424
14740: 	ctx.r11.s64 = ctx.r11.s64 + -26424;
14741: 	// stw r11,0(r31)
14742: 	REX_STORE_U32(ctx.r31.u32 + 0, ctx.r11.u32);
14743: 	// bl 0x8246bbc0
14744: 	ctx.lr = 0x823C8098;
14745: 	sub_8246BBC0(ctx, base);
14746: 	// mr r3,r31
14747: 	ctx.r3.u64 = ctx.r31.u64;
14748: 	// bl 0x825fc588
14749: 	ctx.lr = 0x823C80A0;
14750: 	sub_825FC588(ctx, base);
14751: loc_823C80A0:
14752: 	// lis r31,-32110
14753: 	ctx.r31.s64 = -2104360960;
14754: 	// li r11,0
14755: 	ctx.r11.s64 = 0;
14756: 	// stw r11,-9852(r30)
14757: 	REX_STORE_U32(ctx.r30.u32 + -9852, ctx.r11.u32);
14758: 	// lwz r11,-9876(r31)
14759: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + -9876);
14760: 	// cmplwi cr6,r11,0
14761: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
14762: 	// beq cr6,0x823c80c0
14763: 	if (ctx.cr6.eq) goto loc_823C80C0;
14764: 	// addi r3,r11,4
14765: 	ctx.r3.s64 = ctx.r11.s64 + 4;
14766: 	// bl 0x8246ce48
14767: 	ctx.lr = 0x823C80C0;
14768: 	sub_8246CE48(ctx, base);
14769: loc_823C80C0:
14770: 	// bl 0x8246bce8
14771: 	ctx.lr = 0x823C80C4;
14772: 	sub_8246BCE8(ctx, base);
14773: 	// lwz r3,-9876(r31)
14774: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r31.u32 + -9876);
14775: 	// lwz r11,0(r3)
14776: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
14777: 	// lwz r11,4(r11)
14778: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
14779: 	// mtctr r11
14780: 	ctx.ctr.u64 = ctx.r11.u64;
14781: 	// bctrl 
14782: 	ctx.lr = 0x823C80D8;
14783: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
14784: 	// lwz r30,-9876(r31)
14785: 	ctx.r30.u64 = REX_LOAD_U32(ctx.r31.u32 + -9876);
14786: 	// cmplwi cr6,r30,0
14787: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 0, ctx.xer);
14788: 	// beq cr6,0x823c8100
14789: 	if (ctx.cr6.eq) goto loc_823C8100;
14790: 	// lis r11,-32225
14791: 	ctx.r11.s64 = -2111897600;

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

=== Buy-filter direct call in sub_824326F0 : harmonyrecomp_recomp.19.cpp:54871 ===
54836: 	REX_STORE_U32(ctx.r31.u32 + 444, ctx.r3.u32);
54837: 	// b 0x82432854
54838: 	goto loc_82432854;
54839: loc_82432848:
54840: 	// li r10,0
54841: 	ctx.r10.s64 = 0;
54842: 	// stw r11,444(r31)
54843: 	REX_STORE_U32(ctx.r31.u32 + 444, ctx.r11.u32);
54844: 	// stb r10,441(r31)
54845: 	REX_STORE_U8(ctx.r31.u32 + 441, ctx.r10.u8);
54846: loc_82432854:
54847: 	// lwz r11,16(r26)
54848: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 16);
54849: 	// cmpwi cr6,r11,0
54850: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
54851: 	// bge cr6,0x82432868
54852: 	if (!ctx.cr6.lt) goto loc_82432868;
54853: 	// li r11,0
54854: 	ctx.r11.s64 = 0;
54855: 	// b 0x82432874
54856: 	goto loc_82432874;
54857: loc_82432868:
54858: 	// cmpwi cr6,r11,7
54859: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 7, ctx.xer);
54860: 	// ble cr6,0x82432874
54861: 	if (!ctx.cr6.gt) goto loc_82432874;
54862: 	// li r11,7
54863: 	ctx.r11.s64 = 7;
54864: loc_82432874:
54865: 	// stw r11,356(r31)
54866: 	REX_STORE_U32(ctx.r31.u32 + 356, ctx.r11.u32);
54867: 	// mr r3,r31
54868: 	ctx.r3.u64 = ctx.r31.u64;
54869: 	// bl 0x82435418
54870: 	ctx.lr = 0x82432880;
54871: 	sub_82435418(ctx, base);
54872: 	// mr r3,r31
54873: 	ctx.r3.u64 = ctx.r31.u64;
54874: 	// bl 0x82434480
54875: 	ctx.lr = 0x82432888;
54876: 	sub_82434480(ctx, base);
54877: 	// mr r3,r31
54878: 	ctx.r3.u64 = ctx.r31.u64;
54879: 	// lwz r4,396(r31)
54880: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r31.u32 + 396);
54881: 	// bl 0x82434fe8
54882: 	ctx.lr = 0x82432894;
54883: 	sub_82434FE8(ctx, base);
54884: 	// lwz r9,436(r31)
54885: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 436);
54886: 	// lwz r8,348(r31)
54887: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r31.u32 + 348);
54888: 	// lfs f0,-8(r25)
54889: 	ctx.fpscr.disableFlushMode();
54890: 	temp.u32 = REX_LOAD_U32(ctx.r25.u32 + -8);
54891: 	ctx.f0.f64 = double(temp.f32);
54892: 	// lfs f13,-4(r25)
54893: 	temp.u32 = REX_LOAD_U32(ctx.r25.u32 + -4);
54894: 	ctx.f13.f64 = double(temp.f32);
54895: 	// li r11,12
54896: 	ctx.r11.s64 = 12;
54897: 	// stfs f0,80(r1)
54898: 	temp.f32 = float(ctx.f0.f64);
54899: 	REX_STORE_U32(ctx.r1.u32 + 80, temp.u32);
54900: 	// stfs f13,84(r1)
54901: 	temp.f32 = float(ctx.f13.f64);
54902: 	REX_STORE_U32(ctx.r1.u32 + 84, temp.u32);
54903: 	// ld r10,80(r1)
54904: 	ctx.r10.u64 = REX_LOAD_U64(ctx.r1.u32 + 80);
54905: 	// lfs f0,0(r25)
54906: 	temp.u32 = REX_LOAD_U32(ctx.r25.u32 + 0);

=== Buy-filter direct call in sub_82432928 : harmonyrecomp_recomp.19.cpp:56121 ===
56086: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
56087: 	// li r29,0
56088: 	ctx.r29.s64 = 0;
56089: 	// addi r11,r11,1
56090: 	ctx.r11.s64 = ctx.r11.s64 + 1;
56091: 	// stw r11,356(r31)
56092: 	REX_STORE_U32(ctx.r31.u32 + 356, ctx.r11.u32);
56093: 	// cmpwi cr6,r11,7
56094: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 7, ctx.xer);
56095: 	// ble cr6,0x824330dc
56096: 	if (!ctx.cr6.gt) goto loc_824330DC;
56097: 	// stw r29,356(r31)
56098: 	REX_STORE_U32(ctx.r31.u32 + 356, ctx.r29.u32);
56099: loc_824330DC:
56100: 	// lwz r11,432(r31)
56101: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 432);
56102: 	// lbz r11,20(r11)
56103: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r11.u32 + 20);
56104: 	// cmplwi r11,0
56105: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
56106: 	// bne 0x824330fc
56107: 	if (!ctx.cr0.eq) goto loc_824330FC;
56108: 	// lwz r11,356(r31)
56109: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
56110: 	// cmpwi cr6,r11,7
56111: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 7, ctx.xer);
56112: 	// bne cr6,0x824330fc
56113: 	if (!ctx.cr6.eq) goto loc_824330FC;
56114: 	// stw r29,356(r31)
56115: 	REX_STORE_U32(ctx.r31.u32 + 356, ctx.r29.u32);
56116: loc_824330FC:
56117: 	// mr r3,r31
56118: 	ctx.r3.u64 = ctx.r31.u64;
56119: 	// bl 0x82435418
56120: 	ctx.lr = 0x82433104;
56121: 	sub_82435418(ctx, base);
56122: loc_82433104:
56123: 	// lwz r11,356(r31)
56124: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
56125: 	// addi r11,r11,90
56126: 	ctx.r11.s64 = ctx.r11.s64 + 90;
56127: 	// rlwinm r11,r11,2,0,29
56128: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
56129: 	// lwzx r4,r11,r31
56130: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
56131: loc_82433114:
56132: 	// mr r3,r31
56133: 	ctx.r3.u64 = ctx.r31.u64;
56134: 	// lwz r5,396(r31)
56135: 	ctx.r5.u64 = REX_LOAD_U32(ctx.r31.u32 + 396);
56136: 	// bl 0x82434bf8
56137: 	ctx.lr = 0x82433120;
56138: 	sub_82434BF8(ctx, base);
56139: loc_82433120:
56140: 	// lwz r11,356(r31)
56141: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 356);
56142: 	// cmpw cr6,r11,r26
56143: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r26.s32, ctx.xer);
56144: 	// bne cr6,0x82433140
56145: 	if (!ctx.cr6.eq) goto loc_82433140;
56146: 	// addi r11,r11,90
56147: 	ctx.r11.s64 = ctx.r11.s64 + 90;
56148: 	// rlwinm r11,r11,2,0,29
56149: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 2) & 0xFFFFFFFC;
56150: 	// lwzx r11,r11,r31
56151: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + ctx.r31.u32);
56152: 	// cmpw cr6,r11,r27
56153: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, ctx.r27.s32, ctx.xer);
56154: 	// beq cr6,0x82433150
56155: 	if (ctx.cr6.eq) goto loc_82433150;
56156: loc_82433140:

=== Definition sub_82435418 : harmonyrecomp_recomp.19.cpp:61297 ===
61297: DEFINE_REX_FUNC(sub_82435418) {
61298: 	REX_FUNC_PROLOGUE();
61299: 	PPCRegister temp{};
61300: 	uint32_t ea{};
61301: 	// mflr r12
61302: 	ctx.r12.u64 = ctx.lr;
61303: 	// bl 0x827566a8
61304: 	ctx.lr = 0x82435420;
61305: 	__savegprlr_24(ctx, base);
61306: 	// stwu r1,-768(r1)
61307: 	ea = -768 + ctx.r1.u32;
61308: 	REX_STORE_U32(ea, ctx.r1.u32);
61309: 	ctx.r1.u32 = ea;
61310: 	// mr r27,r3
61311: 	ctx.r27.u64 = ctx.r3.u64;
61312: 	// li r24,0
61313: 	ctx.r24.s64 = 0;
61314: 	// bl 0x82223348
61315: 	ctx.lr = 0x82435430;
61316: 	sub_82223348(ctx, base);
61317: 	// bl 0x82223348
61318: 	ctx.lr = 0x82435434;
61319: 	sub_82223348(ctx, base);
61320: 	// lbz r11,18142(r3)
61321: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r3.u32 + 18142);
61322: 	// addic r10,r11,-1
61323: 	ctx.xer.ca = ctx.r11.u32 > 0;
61324: 	ctx.r10.s64 = ctx.r11.s64 + -1;
61325: 	// subfe r11,r10,r11
61326: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
61327: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
61328: 	ctx.xer.ca = temp.u8;
61329: 	// clrlwi. r11,r11,24
61330: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
61331: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61332: 	// beq 0x8243544c
61333: 	if (ctx.cr0.eq) goto loc_8243544C;
61334: 	// li r24,1
61335: 	ctx.r24.s64 = 1;
61336: loc_8243544C:
61337: 	// addi r26,r27,400
61338: 	ctx.r26.s64 = ctx.r27.s64 + 400;
61339: 	// mr r3,r26
61340: 	ctx.r3.u64 = ctx.r26.u64;
61341: 	// bl 0x82523e48
61342: 	ctx.lr = 0x82435458;
61343: 	sub_82523E48(ctx, base);
61344: 	// bl 0x82223348
61345: 	ctx.lr = 0x8243545C;
61346: 	sub_82223348(ctx, base);
61347: 	// lwz r11,356(r27)
61348: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 356);
61349: 	// lbz r25,4033(r3)
61350: 	ctx.r25.u64 = REX_LOAD_U8(ctx.r3.u32 + 4033);
61351: 	// cmplwi cr6,r11,7
61352: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 7, ctx.xer);
61353: 	// bgt cr6,0x82435e00
61354: 	if (ctx.cr6.gt) goto loc_82435E00;
61355: 	// mtctr r11
61356: 	ctx.ctr.u64 = ctx.r11.u64;
61357: 	// cmpwi cr6,r11,0
61358: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
61359: 	// bdzf 4*cr6+eq,0x82435568
61360: 	--ctx.ctr.u64;
61361: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_82435568;
61362: 	// bdzf 4*cr6+eq,0x824356a0
61363: 	--ctx.ctr.u64;
61364: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_824356A0;
61365: 	// bdzf 4*cr6+eq,0x82435788
61366: 	--ctx.ctr.u64;
61367: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_82435788;
61368: 	// bdzf 4*cr6+eq,0x82435870
61369: 	--ctx.ctr.u64;
61370: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_82435870;
61371: 	// bdzf 4*cr6+eq,0x82435958
61372: 	--ctx.ctr.u64;
61373: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_82435958;
61374: 	// bdzf 4*cr6+eq,0x82435a40
61375: 	--ctx.ctr.u64;
61376: 	if (ctx.ctr.u32 == 0 && !ctx.cr6.eq) goto loc_82435A40;
61377: 	// bne cr6,0x82435b28
61378: 	if (!ctx.cr6.eq) goto loc_82435B28;
61379: 	// lis r11,-32110
61380: 	ctx.r11.s64 = -2104360960;
61381: 	// lwz r11,-9820(r11)
61382: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9820);
61383: 	// cmplwi cr6,r11,0
61384: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61385: 	// beq cr6,0x824354b0
61386: 	if (ctx.cr6.eq) goto loc_824354B0;
61387: 	// addi r4,r11,12
61388: 	ctx.r4.s64 = ctx.r11.s64 + 12;
61389: 	// lwz r3,4(r11)
61390: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
61391: 	// bl 0x8246d6a8
61392: 	ctx.lr = 0x824354AC;
61393: 	sub_8246D6A8(ctx, base);
61394: 	// b 0x824354b4
61395: 	goto loc_824354B4;
61396: loc_824354B0:
61397: 	// li r3,0
61398: 	ctx.r3.s64 = 0;
61399: loc_824354B4:
61400: 	// addi r30,r3,2321
61401: 	ctx.r30.s64 = ctx.r3.s64 + 2321;
61402: 	// li r31,2321
61403: 	ctx.r31.s64 = 2321;
61404: 	// cmplwi cr6,r30,2321
61405: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 2321, ctx.xer);
61406: 	// stw r31,80(r1)
61407: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
61408: 	// ble cr6,0x82435e00
61409: 	if (!ctx.cr6.gt) goto loc_82435E00;
61410: loc_824354C8:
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
61482: 	// cmplwi r11,0
61483: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61484: 	// beq 0x82435554
61485: 	if (ctx.cr0.eq) goto loc_82435554;
61486: 	// addi r4,r1,80
61487: 	ctx.r4.s64 = ctx.r1.s64 + 80;
61488: 	// mr r3,r26
61489: 	ctx.r3.u64 = ctx.r26.u64;
61490: 	// bl 0x824b96f8
61491: 	ctx.lr = 0x82435554;
61492: 	sub_824B96F8(ctx, base);
61493: loc_82435554:
61494: 	// addi r31,r31,1
61495: 	ctx.r31.s64 = ctx.r31.s64 + 1;
61496: 	// stw r31,80(r1)
61497: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
61498: 	// cmplw cr6,r31,r30
61499: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
61500: 	// blt cr6,0x824354c8
61501: 	if (ctx.cr6.lt) goto loc_824354C8;
61502: 	// b 0x82435e00
61503: 	goto loc_82435E00;
61504: loc_82435568:
61505: 	// addi r28,r27,416
61506: 	ctx.r28.s64 = ctx.r27.s64 + 416;
61507: 	// mr r3,r28
61508: 	ctx.r3.u64 = ctx.r28.u64;
61509: 	// bl 0x824f6238
61510: 	ctx.lr = 0x82435574;
61511: 	sub_824F6238(ctx, base);
61512: 	// lis r11,-32110
61513: 	ctx.r11.s64 = -2104360960;
61514: 	// lwz r11,-9872(r11)
61515: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9872);
61516: 	// cmplwi cr6,r11,0
61517: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61518: 	// beq cr6,0x82435594
61519: 	if (ctx.cr6.eq) goto loc_82435594;
61520: 	// addi r4,r11,12
61521: 	ctx.r4.s64 = ctx.r11.s64 + 12;
61522: 	// lwz r3,4(r11)
61523: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
61524: 	// bl 0x8246d6a8
61525: 	ctx.lr = 0x82435590;
61526: 	sub_8246D6A8(ctx, base);
61527: 	// b 0x82435598
61528: 	goto loc_82435598;
61529: loc_82435594:
61530: 	// li r3,0
61531: 	ctx.r3.s64 = 0;
61532: loc_82435598:
61533: 	// addi r29,r3,51
61534: 	ctx.r29.s64 = ctx.r3.s64 + 51;
61535: 	// li r31,51
61536: 	ctx.r31.s64 = 51;
61537: 	// cmplwi cr6,r29,51
61538: 	ctx.cr6.compare<uint32_t>(ctx.r29.u32, 51, ctx.xer);
61539: 	// stw r31,80(r1)
61540: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
61541: 	// ble cr6,0x82435e00
61542: 	if (!ctx.cr6.gt) goto loc_82435E00;
61543: 	// lis r11,-32227
61544: 	ctx.r11.s64 = -2112028672;
61545: 	// addi r30,r11,-19544
61546: 	ctx.r30.s64 = ctx.r11.s64 + -19544;
61547: loc_824355B4:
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
61619: 	// cmplwi r11,0
61620: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61621: 	// beq 0x8243568c
61622: 	if (ctx.cr0.eq) goto loc_8243568C;
61623: 	// mr r3,r31
61624: 	ctx.r3.u64 = ctx.r31.u64;
61625: 	// bl 0x823e0590
61626: 	ctx.lr = 0x8243563C;
61627: 	sub_823E0590(ctx, base);
61628: 	// rlwinm r9,r3,2,0,29
61629: 	ctx.r9.u64 = __builtin_rotateleft64(ctx.r3.u32 | (ctx.r3.u64 << 32), 2) & 0xFFFFFFFC;
61630: 	// lwz r11,420(r27)
61631: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 420);
61632: 	// lwzx r9,r9,r30
61633: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r9.u32 + ctx.r30.u32);
61634: 	// lwz r10,0(r11)
61635: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
61636: 	// stw r9,84(r1)
61637: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r9.u32);
61638: 	// b 0x82435664
61639: 	goto loc_82435664;
61640: loc_82435654:
61641: 	// lwz r8,8(r10)
61642: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r10.u32 + 8);
61643: 	// cmpw cr6,r8,r9
61644: 	ctx.cr6.compare<int32_t>(ctx.r8.s32, ctx.r9.s32, ctx.xer);
61645: 	// beq cr6,0x8243566c
61646: 	if (ctx.cr6.eq) goto loc_8243566C;
61647: 	// lwz r10,0(r10)
61648: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
61649: loc_82435664:
61650: 	// cmplw cr6,r10,r11
61651: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
61652: 	// bne cr6,0x82435654
61653: 	if (!ctx.cr6.eq) goto loc_82435654;
61654: loc_8243566C:
61655: 	// cmplw cr6,r11,r10
61656: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
61657: 	// bne cr6,0x82435680
61658: 	if (!ctx.cr6.eq) goto loc_82435680;
61659: 	// addi r4,r1,84
61660: 	ctx.r4.s64 = ctx.r1.s64 + 84;
61661: 	// mr r3,r28
61662: 	ctx.r3.u64 = ctx.r28.u64;
61663: 	// bl 0x8228def0
61664: 	ctx.lr = 0x82435680;
61665: 	sub_8228DEF0(ctx, base);
61666: loc_82435680:
61667: 	// addi r4,r1,80
61668: 	ctx.r4.s64 = ctx.r1.s64 + 80;
61669: 	// mr r3,r26
61670: 	ctx.r3.u64 = ctx.r26.u64;
61671: 	// bl 0x824b96f8
61672: 	ctx.lr = 0x8243568C;
61673: 	sub_824B96F8(ctx, base);
61674: loc_8243568C:
61675: 	// addi r31,r31,1
61676: 	ctx.r31.s64 = ctx.r31.s64 + 1;
61677: 	// stw r31,80(r1)
61678: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
61679: 	// cmplw cr6,r31,r29
61680: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
61681: 	// blt cr6,0x824355b4
61682: 	if (ctx.cr6.lt) goto loc_824355B4;
61683: 	// b 0x82435e00
61684: 	goto loc_82435E00;
61685: loc_824356A0:
61686: 	// lis r11,-32110
61687: 	ctx.r11.s64 = -2104360960;
61688: 	// lwz r11,-9852(r11)
61689: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
61690: 	// cmplwi cr6,r11,0
61691: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61692: 	// beq cr6,0x824356c0
61693: 	if (ctx.cr6.eq) goto loc_824356C0;
61694: 	// addi r4,r11,12
61695: 	ctx.r4.s64 = ctx.r11.s64 + 12;
61696: 	// lwz r3,4(r11)
61697: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
61698: 	// bl 0x8246d6a8
61699: 	ctx.lr = 0x824356BC;
61700: 	sub_8246D6A8(ctx, base);
61701: 	// b 0x824356c4
61702: 	goto loc_824356C4;
61703: loc_824356C0:
61704: 	// li r3,0
61705: 	ctx.r3.s64 = 0;
61706: loc_824356C4:
61707: 	// addi r30,r3,551
61708: 	ctx.r30.s64 = ctx.r3.s64 + 551;
61709: 	// li r31,551
61710: 	ctx.r31.s64 = 551;
61711: 	// cmplwi cr6,r30,551
61712: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 551, ctx.xer);
61713: 	// stw r31,80(r1)
61714: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
61715: 	// ble cr6,0x82435e00
61716: 	if (!ctx.cr6.gt) goto loc_82435E00;
61717: loc_824356D8:
61718: 	// mr r4,r25
61719: 	ctx.r4.u64 = ctx.r25.u64;
61720: 	// mr r3,r31
61721: 	ctx.r3.u64 = ctx.r31.u64;
61722: 	// bl 0x823c98b0
61723: 	ctx.lr = 0x824356E4;
61724: 	sub_823C98B0(ctx, base);
61725: 	// clrlwi. r11,r3,24
61726: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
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
61798: 	// cmplwi r11,0
61799: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61800: 	// beq 0x82435774
61801: 	if (ctx.cr0.eq) goto loc_82435774;
61802: 	// addi r4,r1,80
61803: 	ctx.r4.s64 = ctx.r1.s64 + 80;
61804: 	// mr r3,r26
61805: 	ctx.r3.u64 = ctx.r26.u64;
61806: 	// bl 0x824b96f8
61807: 	ctx.lr = 0x82435774;
61808: 	sub_824B96F8(ctx, base);
61809: loc_82435774:
61810: 	// addi r31,r31,1
61811: 	ctx.r31.s64 = ctx.r31.s64 + 1;
61812: 	// stw r31,80(r1)
61813: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
61814: 	// cmplw cr6,r31,r30
61815: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
61816: 	// blt cr6,0x824356d8
61817: 	if (ctx.cr6.lt) goto loc_824356D8;
61818: 	// b 0x82435e00
61819: 	goto loc_82435E00;
61820: loc_82435788:
61821: 	// lis r11,-32110
61822: 	ctx.r11.s64 = -2104360960;
61823: 	// lwz r11,-9852(r11)
61824: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
61825: 	// cmplwi cr6,r11,0
61826: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61827: 	// beq cr6,0x824357a8
61828: 	if (ctx.cr6.eq) goto loc_824357A8;
61829: 	// addi r4,r11,12
61830: 	ctx.r4.s64 = ctx.r11.s64 + 12;
61831: 	// lwz r3,4(r11)
61832: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
61833: 	// bl 0x8246d6a8
61834: 	ctx.lr = 0x824357A4;
61835: 	sub_8246D6A8(ctx, base);
61836: 	// b 0x824357ac
61837: 	goto loc_824357AC;
61838: loc_824357A8:
61839: 	// li r3,0
61840: 	ctx.r3.s64 = 0;
61841: loc_824357AC:
61842: 	// addi r30,r3,551
61843: 	ctx.r30.s64 = ctx.r3.s64 + 551;
61844: 	// li r31,551
61845: 	ctx.r31.s64 = 551;
61846: 	// cmplwi cr6,r30,551
61847: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 551, ctx.xer);
61848: 	// stw r31,80(r1)
61849: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
61850: 	// ble cr6,0x82435e00
61851: 	if (!ctx.cr6.gt) goto loc_82435E00;
61852: loc_824357C0:
61853: 	// mr r4,r25
61854: 	ctx.r4.u64 = ctx.r25.u64;
61855: 	// mr r3,r31
61856: 	ctx.r3.u64 = ctx.r31.u64;
61857: 	// bl 0x823c98b0
61858: 	ctx.lr = 0x824357CC;
61859: 	sub_823C98B0(ctx, base);
61860: 	// clrlwi. r11,r3,24
61861: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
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
61933: 	// cmplwi r11,0
61934: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61935: 	// beq 0x8243585c
61936: 	if (ctx.cr0.eq) goto loc_8243585C;
61937: 	// addi r4,r1,80
61938: 	ctx.r4.s64 = ctx.r1.s64 + 80;
61939: 	// mr r3,r26
61940: 	ctx.r3.u64 = ctx.r26.u64;
61941: 	// bl 0x824b96f8
61942: 	ctx.lr = 0x8243585C;
61943: 	sub_824B96F8(ctx, base);
61944: loc_8243585C:
61945: 	// addi r31,r31,1
61946: 	ctx.r31.s64 = ctx.r31.s64 + 1;
61947: 	// stw r31,80(r1)
61948: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
61949: 	// cmplw cr6,r31,r30
61950: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
61951: 	// blt cr6,0x824357c0
61952: 	if (ctx.cr6.lt) goto loc_824357C0;
61953: 	// b 0x82435e00
61954: 	goto loc_82435E00;
61955: loc_82435870:
61956: 	// lis r11,-32110
61957: 	ctx.r11.s64 = -2104360960;
61958: 	// lwz r11,-9852(r11)
61959: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
61960: 	// cmplwi cr6,r11,0
61961: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
61962: 	// beq cr6,0x82435890
61963: 	if (ctx.cr6.eq) goto loc_82435890;
61964: 	// addi r4,r11,12
61965: 	ctx.r4.s64 = ctx.r11.s64 + 12;
61966: 	// lwz r3,4(r11)
61967: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
61968: 	// bl 0x8246d6a8
61969: 	ctx.lr = 0x8243588C;
61970: 	sub_8246D6A8(ctx, base);
61971: 	// b 0x82435894
61972: 	goto loc_82435894;
61973: loc_82435890:
61974: 	// li r3,0
61975: 	ctx.r3.s64 = 0;
61976: loc_82435894:
61977: 	// addi r30,r3,551
61978: 	ctx.r30.s64 = ctx.r3.s64 + 551;
61979: 	// li r31,551
61980: 	ctx.r31.s64 = 551;
61981: 	// cmplwi cr6,r30,551
61982: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 551, ctx.xer);
61983: 	// stw r31,80(r1)
61984: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
61985: 	// ble cr6,0x82435e00
61986: 	if (!ctx.cr6.gt) goto loc_82435E00;
61987: loc_824358A8:
61988: 	// mr r4,r25
61989: 	ctx.r4.u64 = ctx.r25.u64;
61990: 	// mr r3,r31
61991: 	ctx.r3.u64 = ctx.r31.u64;
61992: 	// bl 0x823c98b0
61993: 	ctx.lr = 0x824358B4;
61994: 	sub_823C98B0(ctx, base);
61995: 	// clrlwi. r11,r3,24
61996: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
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
62068: 	// cmplwi r11,0
62069: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62070: 	// beq 0x82435944
62071: 	if (ctx.cr0.eq) goto loc_82435944;
62072: 	// addi r4,r1,80
62073: 	ctx.r4.s64 = ctx.r1.s64 + 80;
62074: 	// mr r3,r26
62075: 	ctx.r3.u64 = ctx.r26.u64;
62076: 	// bl 0x824b96f8
62077: 	ctx.lr = 0x82435944;
62078: 	sub_824B96F8(ctx, base);
62079: loc_82435944:
62080: 	// addi r31,r31,1
62081: 	ctx.r31.s64 = ctx.r31.s64 + 1;
62082: 	// stw r31,80(r1)
62083: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
62084: 	// cmplw cr6,r31,r30
62085: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
62086: 	// blt cr6,0x824358a8
62087: 	if (ctx.cr6.lt) goto loc_824358A8;
62088: 	// b 0x82435e00
62089: 	goto loc_82435E00;
62090: loc_82435958:
62091: 	// lis r11,-32110
62092: 	ctx.r11.s64 = -2104360960;
62093: 	// lwz r11,-9852(r11)
62094: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
62095: 	// cmplwi cr6,r11,0
62096: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62097: 	// beq cr6,0x82435978
62098: 	if (ctx.cr6.eq) goto loc_82435978;
62099: 	// addi r4,r11,12
62100: 	ctx.r4.s64 = ctx.r11.s64 + 12;
62101: 	// lwz r3,4(r11)
62102: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62103: 	// bl 0x8246d6a8
62104: 	ctx.lr = 0x82435974;
62105: 	sub_8246D6A8(ctx, base);
62106: 	// b 0x8243597c
62107: 	goto loc_8243597C;
62108: loc_82435978:
62109: 	// li r3,0
62110: 	ctx.r3.s64 = 0;
62111: loc_8243597C:
62112: 	// addi r30,r3,551
62113: 	ctx.r30.s64 = ctx.r3.s64 + 551;
62114: 	// li r31,551
62115: 	ctx.r31.s64 = 551;
62116: 	// cmplwi cr6,r30,551
62117: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 551, ctx.xer);
62118: 	// stw r31,80(r1)
62119: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
62120: 	// ble cr6,0x82435e00
62121: 	if (!ctx.cr6.gt) goto loc_82435E00;
62122: loc_82435990:
62123: 	// mr r4,r25
62124: 	ctx.r4.u64 = ctx.r25.u64;
62125: 	// mr r3,r31
62126: 	ctx.r3.u64 = ctx.r31.u64;
62127: 	// bl 0x823c98b0
62128: 	ctx.lr = 0x8243599C;
62129: 	sub_823C98B0(ctx, base);
62130: 	// clrlwi. r11,r3,24
62131: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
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
62203: 	// cmplwi r11,0
62204: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62205: 	// beq 0x82435a2c
62206: 	if (ctx.cr0.eq) goto loc_82435A2C;
62207: 	// addi r4,r1,80
62208: 	ctx.r4.s64 = ctx.r1.s64 + 80;
62209: 	// mr r3,r26
62210: 	ctx.r3.u64 = ctx.r26.u64;
62211: 	// bl 0x824b96f8
62212: 	ctx.lr = 0x82435A2C;
62213: 	sub_824B96F8(ctx, base);
62214: loc_82435A2C:
62215: 	// addi r31,r31,1
62216: 	ctx.r31.s64 = ctx.r31.s64 + 1;
62217: 	// stw r31,80(r1)
62218: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
62219: 	// cmplw cr6,r31,r30
62220: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
62221: 	// blt cr6,0x82435990
62222: 	if (ctx.cr6.lt) goto loc_82435990;
62223: 	// b 0x82435e00
62224: 	goto loc_82435E00;
62225: loc_82435A40:
62226: 	// lis r11,-32110
62227: 	ctx.r11.s64 = -2104360960;
62228: 	// lwz r11,-9852(r11)
62229: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9852);
62230: 	// cmplwi cr6,r11,0
62231: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62232: 	// beq cr6,0x82435a60
62233: 	if (ctx.cr6.eq) goto loc_82435A60;
62234: 	// addi r4,r11,12
62235: 	ctx.r4.s64 = ctx.r11.s64 + 12;
62236: 	// lwz r3,4(r11)
62237: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62238: 	// bl 0x8246d6a8
62239: 	ctx.lr = 0x82435A5C;
62240: 	sub_8246D6A8(ctx, base);
62241: 	// b 0x82435a64
62242: 	goto loc_82435A64;
62243: loc_82435A60:
62244: 	// li r3,0
62245: 	ctx.r3.s64 = 0;
62246: loc_82435A64:
62247: 	// addi r30,r3,551
62248: 	ctx.r30.s64 = ctx.r3.s64 + 551;
62249: 	// li r31,551
62250: 	ctx.r31.s64 = 551;
62251: 	// cmplwi cr6,r30,551
62252: 	ctx.cr6.compare<uint32_t>(ctx.r30.u32, 551, ctx.xer);
62253: 	// stw r31,80(r1)
62254: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
62255: 	// ble cr6,0x82435e00
62256: 	if (!ctx.cr6.gt) goto loc_82435E00;
62257: loc_82435A78:
62258: 	// mr r4,r25
62259: 	ctx.r4.u64 = ctx.r25.u64;
62260: 	// mr r3,r31
62261: 	ctx.r3.u64 = ctx.r31.u64;
62262: 	// bl 0x823c98b0
62263: 	ctx.lr = 0x82435A84;
62264: 	sub_823C98B0(ctx, base);
62265: 	// clrlwi. r11,r3,24
62266: 	ctx.r11.u64 = ctx.r3.u32 & 0xFF;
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
62338: 	// cmplwi r11,0
62339: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62340: 	// beq 0x82435b14
62341: 	if (ctx.cr0.eq) goto loc_82435B14;
62342: 	// addi r4,r1,80
62343: 	ctx.r4.s64 = ctx.r1.s64 + 80;
62344: 	// mr r3,r26
62345: 	ctx.r3.u64 = ctx.r26.u64;
62346: 	// bl 0x824b96f8
62347: 	ctx.lr = 0x82435B14;
62348: 	sub_824B96F8(ctx, base);
62349: loc_82435B14:
62350: 	// addi r31,r31,1
62351: 	ctx.r31.s64 = ctx.r31.s64 + 1;
62352: 	// stw r31,80(r1)
62353: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
62354: 	// cmplw cr6,r31,r30
62355: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r30.u32, ctx.xer);
62356: 	// blt cr6,0x82435a78
62357: 	if (ctx.cr6.lt) goto loc_82435A78;
62358: 	// b 0x82435e00
62359: 	goto loc_82435E00;
62360: loc_82435B28:
62361: 	// lis r11,-32110
62362: 	ctx.r11.s64 = -2104360960;
62363: 	// li r10,1551
62364: 	ctx.r10.s64 = 1551;
62365: 	// stw r10,96(r1)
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
62445: 	// b 0x82435bcc
62446: 	goto loc_82435BCC;
62447: loc_82435BC8:
62448: 	// li r11,0
62449: 	ctx.r11.s64 = 0;
62450: loc_82435BCC:
62451: 	// lis r9,-32110
62452: 	ctx.r9.s64 = -2104360960;
62453: 	// stw r11,116(r1)
62454: 	REX_STORE_U32(ctx.r1.u32 + 116, ctx.r11.u32);
62455: 	// li r11,1861
62456: 	ctx.r11.s64 = 1861;
62457: 	// stw r11,120(r1)
62458: 	REX_STORE_U32(ctx.r1.u32 + 120, ctx.r11.u32);
62459: 	// lwz r11,-9848(r9)
62460: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + -9848);
62461: 	// cmplwi cr6,r11,0
62462: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62463: 	// beq cr6,0x82435bfc
62464: 	if (ctx.cr6.eq) goto loc_82435BFC;
62465: 	// addi r4,r11,12
62466: 	ctx.r4.s64 = ctx.r11.s64 + 12;
62467: 	// lwz r3,4(r11)
62468: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62469: 	// bl 0x8246d6a8
62470: 	ctx.lr = 0x82435BF4;
62471: 	sub_8246D6A8(ctx, base);
62472: 	// lwz r10,-9868(r31)
62473: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + -9868);
62474: 	// b 0x82435c00
62475: 	goto loc_82435C00;
62476: loc_82435BFC:
62477: 	// li r3,0
62478: 	ctx.r3.s64 = 0;
62479: loc_82435C00:
62480: 	// lis r11,-32110
62481: 	ctx.r11.s64 = -2104360960;
62482: 	// stw r3,124(r1)
62483: 	REX_STORE_U32(ctx.r1.u32 + 124, ctx.r3.u32);
62484: 	// li r9,2061
62485: 	ctx.r9.s64 = 2061;
62486: 	// stw r9,128(r1)
62487: 	REX_STORE_U32(ctx.r1.u32 + 128, ctx.r9.u32);
62488: 	// lwz r11,-9856(r11)
62489: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9856);
62490: 	// cmplwi cr6,r11,0
62491: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62492: 	// beq cr6,0x82435c30
62493: 	if (ctx.cr6.eq) goto loc_82435C30;
62494: 	// addi r4,r11,12
62495: 	ctx.r4.s64 = ctx.r11.s64 + 12;
62496: 	// lwz r3,4(r11)
62497: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62498: 	// bl 0x8246d6a8
62499: 	ctx.lr = 0x82435C28;
62500: 	sub_8246D6A8(ctx, base);
62501: 	// lwz r10,-9868(r31)
62502: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r31.u32 + -9868);
62503: 	// b 0x82435c34
62504: 	goto loc_82435C34;
62505: loc_82435C30:
62506: 	// li r3,0
62507: 	ctx.r3.s64 = 0;
62508: loc_82435C34:
62509: 	// lis r11,-32110
62510: 	ctx.r11.s64 = -2104360960;
62511: 	// stw r3,132(r1)
62512: 	REX_STORE_U32(ctx.r1.u32 + 132, ctx.r3.u32);
62513: 	// li r9,2161
62514: 	ctx.r9.s64 = 2161;
62515: 	// stw r9,136(r1)
62516: 	REX_STORE_U32(ctx.r1.u32 + 136, ctx.r9.u32);
62517: 	// lwz r11,-9828(r11)
62518: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + -9828);
62519: 	// cmplwi cr6,r11,0
62520: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62521: 	// beq cr6,0x82435c70
62522: 	if (ctx.cr6.eq) goto loc_82435C70;
62523: 	// lwz r11,4(r11)
62524: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62525: 	// cmplwi cr6,r10,0
62526: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
62527: 	// beq cr6,0x82435c70
62528: 	if (ctx.cr6.eq) goto loc_82435C70;
62529: 	// cmplwi cr6,r11,0
62530: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62531: 	// beq cr6,0x82435c70
62532: 	if (ctx.cr6.eq) goto loc_82435C70;
62533: 	// lwz r11,16(r11)
62534: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
62535: 	// lwz r11,8(r11)
62536: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
62537: 	// b 0x82435c74
62538: 	goto loc_82435C74;
62539: loc_82435C70:
62540: 	// li r11,0
62541: 	ctx.r11.s64 = 0;
62542: loc_82435C74:
62543: 	// lis r9,-32110
62544: 	ctx.r9.s64 = -2104360960;
62545: 	// stw r11,140(r1)
62546: 	REX_STORE_U32(ctx.r1.u32 + 140, ctx.r11.u32);
62547: 	// li r11,2211
62548: 	ctx.r11.s64 = 2211;
62549: 	// stw r11,144(r1)
62550: 	REX_STORE_U32(ctx.r1.u32 + 144, ctx.r11.u32);
62551: 	// lwz r11,-9864(r9)
62552: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + -9864);
62553: 	// cmplwi cr6,r11,0
62554: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62555: 	// beq cr6,0x82435cb0
62556: 	if (ctx.cr6.eq) goto loc_82435CB0;
62557: 	// lwz r11,4(r11)
62558: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62559: 	// cmplwi cr6,r10,0
62560: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
62561: 	// beq cr6,0x82435cb0
62562: 	if (ctx.cr6.eq) goto loc_82435CB0;
62563: 	// cmplwi cr6,r11,0
62564: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62565: 	// beq cr6,0x82435cb0
62566: 	if (ctx.cr6.eq) goto loc_82435CB0;
62567: 	// lwz r11,16(r11)
62568: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
62569: 	// lwz r11,8(r11)
62570: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
62571: 	// b 0x82435cb4
62572: 	goto loc_82435CB4;
62573: loc_82435CB0:
62574: 	// li r11,0
62575: 	ctx.r11.s64 = 0;
62576: loc_82435CB4:
62577: 	// lis r9,-32110
62578: 	ctx.r9.s64 = -2104360960;
62579: 	// stw r11,148(r1)
62580: 	REX_STORE_U32(ctx.r1.u32 + 148, ctx.r11.u32);
62581: 	// li r11,2221
62582: 	ctx.r11.s64 = 2221;
62583: 	// stw r11,152(r1)
62584: 	REX_STORE_U32(ctx.r1.u32 + 152, ctx.r11.u32);
62585: 	// lwz r11,-9844(r9)
62586: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + -9844);
62587: 	// cmplwi cr6,r11,0
62588: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62589: 	// beq cr6,0x82435cf0
62590: 	if (ctx.cr6.eq) goto loc_82435CF0;
62591: 	// lwz r11,4(r11)
62592: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62593: 	// cmplwi cr6,r10,0
62594: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
62595: 	// beq cr6,0x82435cf0
62596: 	if (ctx.cr6.eq) goto loc_82435CF0;
62597: 	// cmplwi cr6,r11,0
62598: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62599: 	// beq cr6,0x82435cf0
62600: 	if (ctx.cr6.eq) goto loc_82435CF0;
62601: 	// lwz r11,16(r11)
62602: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
62603: 	// lwz r11,8(r11)
62604: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
62605: 	// b 0x82435cf4
62606: 	goto loc_82435CF4;
62607: loc_82435CF0:
62608: 	// li r11,0
62609: 	ctx.r11.s64 = 0;
62610: loc_82435CF4:
62611: 	// lis r9,-32110
62612: 	ctx.r9.s64 = -2104360960;
62613: 	// stw r11,156(r1)
62614: 	REX_STORE_U32(ctx.r1.u32 + 156, ctx.r11.u32);
62615: 	// li r11,8321
62616: 	ctx.r11.s64 = 8321;
62617: 	// stw r11,160(r1)
62618: 	REX_STORE_U32(ctx.r1.u32 + 160, ctx.r11.u32);
62619: 	// lwz r11,-9840(r9)
62620: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r9.u32 + -9840);
62621: 	// cmplwi cr6,r11,0
62622: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62623: 	// beq cr6,0x82435d30
62624: 	if (ctx.cr6.eq) goto loc_82435D30;
62625: 	// lwz r11,4(r11)
62626: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 4);
62627: 	// cmplwi cr6,r10,0
62628: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, 0, ctx.xer);
62629: 	// beq cr6,0x82435d30
62630: 	if (ctx.cr6.eq) goto loc_82435D30;
62631: 	// cmplwi cr6,r11,0
62632: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62633: 	// beq cr6,0x82435d30
62634: 	if (ctx.cr6.eq) goto loc_82435D30;
62635: 	// lwz r11,16(r11)
62636: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
62637: 	// lwz r11,8(r11)
62638: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
62639: 	// b 0x82435d34
62640: 	goto loc_82435D34;
62641: loc_82435D30:
62642: 	// li r11,0
62643: 	ctx.r11.s64 = 0;
62644: loc_82435D34:
62645: 	// stw r11,164(r1)
62646: 	REX_STORE_U32(ctx.r1.u32 + 164, ctx.r11.u32);
62647: 	// addi r30,r1,100
62648: 	ctx.r30.s64 = ctx.r1.s64 + 100;
62649: 	// li r28,9
62650: 	ctx.r28.s64 = 9;
62651: loc_82435D40:
62652: 	// lwz r11,-4(r30)
62653: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r30.u32 + -4);
62654: 	// lwz r10,0(r30)
62655: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r30.u32 + 0);
62656: 	// mr r31,r11
62657: 	ctx.r31.u64 = ctx.r11.u64;
62658: 	// add r29,r10,r11
62659: 	ctx.r29.u64 = ctx.r10.u64 + ctx.r11.u64;
62660: 	// cmplw cr6,r11,r29
62661: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r29.u32, ctx.xer);
62662: 	// b 0x82435dec
62663: 	goto loc_82435DEC;
62664: loc_82435D58:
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
62736: 	// cmplwi r11,0
62737: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62738: 	// beq 0x82435de4
62739: 	if (ctx.cr0.eq) goto loc_82435DE4;
62740: 	// addi r4,r1,80
62741: 	ctx.r4.s64 = ctx.r1.s64 + 80;
62742: 	// mr r3,r26
62743: 	ctx.r3.u64 = ctx.r26.u64;
62744: 	// bl 0x824b96f8
62745: 	ctx.lr = 0x82435DE4;
62746: 	sub_824B96F8(ctx, base);
62747: loc_82435DE4:
62748: 	// addi r31,r31,1
62749: 	ctx.r31.s64 = ctx.r31.s64 + 1;
62750: 	// cmplw cr6,r31,r29
62751: 	ctx.cr6.compare<uint32_t>(ctx.r31.u32, ctx.r29.u32, ctx.xer);
62752: loc_82435DEC:
62753: 	// stw r31,80(r1)
62754: 	REX_STORE_U32(ctx.r1.u32 + 80, ctx.r31.u32);
62755: 	// blt cr6,0x82435d58
62756: 	if (ctx.cr6.lt) goto loc_82435D58;
62757: 	// addic. r28,r28,-1
62758: 	ctx.xer.ca = ctx.r28.u32 > 0;
62759: 	ctx.r28.s64 = ctx.r28.s64 + -1;
62760: 	ctx.cr0.compare<int32_t>(ctx.r28.s32, 0, ctx.xer);
62761: 	// addi r30,r30,8
62762: 	ctx.r30.s64 = ctx.r30.s64 + 8;
62763: 	// bne 0x82435d40
62764: 	if (!ctx.cr0.eq) goto loc_82435D40;
62765: loc_82435E00:
62766: 	// lwz r10,4(r26)
62767: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r26.u32 + 4);
62768: 	// addi r31,r27,500
62769: 	ctx.r31.s64 = ctx.r27.s64 + 500;
62770: 	// lwz r11,8(r26)
62771: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 8);
62772: 	// subf r11,r10,r11
62773: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
62774: 	// rlwinm r11,r11,0,0,29
62775: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 0) & 0xFFFFFFFC;
62776: 	// addic r10,r11,-1
62777: 	ctx.xer.ca = ctx.r11.u32 > 0;
62778: 	ctx.r10.s64 = ctx.r11.s64 + -1;
62779: 	// subfe r11,r10,r11
62780: 	temp.u8 = (~ctx.r10.u32 + ctx.r11.u32 < ~ctx.r10.u32) | (~ctx.r10.u32 + ctx.r11.u32 + ctx.xer.ca < ctx.xer.ca);
62781: 	ctx.r11.u64 = ~ctx.r10.u64 + ctx.r11.u64 + ctx.xer.ca;
62782: 	ctx.xer.ca = temp.u8;
62783: 	// stb r11,440(r27)
62784: 	REX_STORE_U8(ctx.r27.u32 + 440, ctx.r11.u8);
62785: 	// lwz r11,8(r26)
62786: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r26.u32 + 8);
62787: 	// lwz r10,4(r26)
62788: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r26.u32 + 4);
62789: 	// subf r11,r10,r11
62790: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r10.u64;
62791: 	// srawi r11,r11,2
62792: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
62793: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
62794: 	// stw r11,392(r27)
62795: 	REX_STORE_U32(ctx.r27.u32 + 392, ctx.r11.u32);
62796: 	// lwz r11,508(r27)
62797: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 508);
62798: 	// lwz r9,504(r27)
62799: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r27.u32 + 504);
62800: 	// cmplw cr6,r9,r11
62801: 	ctx.cr6.compare<uint32_t>(ctx.r9.u32, ctx.r11.u32, ctx.xer);
62802: 	// beq cr6,0x82435e6c
62803: 	if (ctx.cr6.eq) goto loc_82435E6C;
62804: 	// mr r10,r11
62805: 	ctx.r10.u64 = ctx.r11.u64;
62806: 	// cmplw cr6,r11,r11
62807: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r11.u32, ctx.xer);
62808: 	// beq cr6,0x82435e68
62809: 	if (ctx.cr6.eq) goto loc_82435E68;
62810: loc_82435E50:
62811: 	// lwz r8,0(r10)
62812: 	ctx.r8.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
62813: 	// addi r10,r10,4
62814: 	ctx.r10.s64 = ctx.r10.s64 + 4;
62815: 	// cmplw cr6,r10,r11
62816: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
62817: 	// stw r8,0(r9)
62818: 	REX_STORE_U32(ctx.r9.u32 + 0, ctx.r8.u32);
62819: 	// addi r9,r9,4
62820: 	ctx.r9.s64 = ctx.r9.s64 + 4;
62821: 	// bne cr6,0x82435e50
62822: 	if (!ctx.cr6.eq) goto loc_82435E50;
62823: loc_82435E68:
62824: 	// stw r9,8(r31)
62825: 	REX_STORE_U32(ctx.r31.u32 + 8, ctx.r9.u32);
62826: loc_82435E6C:
62827: 	// lbz r11,440(r27)
62828: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r27.u32 + 440);
62829: 	// cmplwi r11,0
62830: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
62831: 	// beq 0x82435f48
62832: 	if (ctx.cr0.eq) goto loc_82435F48;
62833: 	// li r11,0
62834: 	ctx.r11.s64 = 0;
62835: 	// addi r4,r1,84
62836: 	ctx.r4.s64 = ctx.r1.s64 + 84;
62837: 	// stw r11,84(r1)
62838: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r11.u32);
62839: 	// mr r3,r31
62840: 	ctx.r3.u64 = ctx.r31.u64;
62841: 	// bl 0x823ec158
62842: 	ctx.lr = 0x82435E8C;
62843: 	sub_823EC158(ctx, base);
62844: 	// lwz r11,356(r27)
62845: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 356);
62846: 	// li r10,0
62847: 	ctx.r10.s64 = 0;
62848: 	// cmpwi cr6,r11,0
62849: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62850: 	// ble cr6,0x82435eb0
62851: 	if (!ctx.cr6.gt) goto loc_82435EB0;
62852: 	// cmpwi cr6,r11,5
62853: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 5, ctx.xer);
62854: 	// ble cr6,0x82435eac
62855: 	if (!ctx.cr6.gt) goto loc_82435EAC;
62856: 	// cmpwi cr6,r11,7
62857: 	ctx.cr6.compare<int32_t>(ctx.r11.s32, 7, ctx.xer);
62858: 	// bne cr6,0x82435eb0
62859: 	if (!ctx.cr6.eq) goto loc_82435EB0;
62860: loc_82435EAC:
62861: 	// li r10,1
62862: 	ctx.r10.s64 = 1;
62863: loc_82435EB0:
62864: 	// clrlwi. r11,r10,24
62865: 	ctx.r11.u64 = ctx.r10.u32 & 0xFF;
62866: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62867: 	// beq 0x82435ecc
62868: 	if (ctx.cr0.eq) goto loc_82435ECC;
62869: 	// li r11,1
62870: 	ctx.r11.s64 = 1;
62871: 	// addi r4,r1,84
62872: 	ctx.r4.s64 = ctx.r1.s64 + 84;
62873: 	// stw r11,84(r1)
62874: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r11.u32);
62875: 	// mr r3,r31
62876: 	ctx.r3.u64 = ctx.r31.u64;
62877: 	// bl 0x823ec158
62878: 	ctx.lr = 0x82435ECC;
62879: 	sub_823EC158(ctx, base);
62880: loc_82435ECC:
62881: 	// li r11,2
62882: 	ctx.r11.s64 = 2;
62883: 	// addi r4,r1,84
62884: 	ctx.r4.s64 = ctx.r1.s64 + 84;
62885: 	// stw r11,84(r1)
62886: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r11.u32);
62887: 	// mr r3,r31
62888: 	ctx.r3.u64 = ctx.r31.u64;
62889: 	// bl 0x823ec158
62890: 	ctx.lr = 0x82435EE0;
62891: 	sub_823EC158(ctx, base);
62892: 	// lwz r10,356(r27)
62893: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 356);
62894: 	// li r11,0
62895: 	ctx.r11.s64 = 0;
62896: 	// cmpwi cr6,r10,1
62897: 	ctx.cr6.compare<int32_t>(ctx.r10.s32, 1, ctx.xer);
62898: 	// bne cr6,0x82435ef4
62899: 	if (!ctx.cr6.eq) goto loc_82435EF4;
62900: 	// li r11,1
62901: 	ctx.r11.s64 = 1;
62902: loc_82435EF4:
62903: 	// clrlwi. r11,r11,24
62904: 	ctx.r11.u64 = ctx.r11.u32 & 0xFF;
62905: 	ctx.cr0.compare<int32_t>(ctx.r11.s32, 0, ctx.xer);
62906: 	// beq 0x82435f48
62907: 	if (ctx.cr0.eq) goto loc_82435F48;
62908: 	// li r30,3
62909: 	ctx.r30.s64 = 3;
62910: loc_82435F00:
62911: 	// lwz r10,420(r27)
62912: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 420);
62913: 	// lwz r11,0(r10)
62914: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r10.u32 + 0);
62915: 	// b 0x82435f1c
62916: 	goto loc_82435F1C;
62917: loc_82435F0C:
62918: 	// lwz r9,8(r11)
62919: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
62920: 	// cmpw cr6,r9,r30
62921: 	ctx.cr6.compare<int32_t>(ctx.r9.s32, ctx.r30.s32, ctx.xer);
62922: 	// beq cr6,0x82435f24
62923: 	if (ctx.cr6.eq) goto loc_82435F24;
62924: 	// lwz r11,0(r11)
62925: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
62926: loc_82435F1C:
62927: 	// cmplw cr6,r11,r10
62928: 	ctx.cr6.compare<uint32_t>(ctx.r11.u32, ctx.r10.u32, ctx.xer);
62929: 	// bne cr6,0x82435f0c
62930: 	if (!ctx.cr6.eq) goto loc_82435F0C;
62931: loc_82435F24:
62932: 	// cmplw cr6,r10,r11
62933: 	ctx.cr6.compare<uint32_t>(ctx.r10.u32, ctx.r11.u32, ctx.xer);
62934: 	// beq cr6,0x82435f3c
62935: 	if (ctx.cr6.eq) goto loc_82435F3C;
62936: 	// stw r30,84(r1)
62937: 	REX_STORE_U32(ctx.r1.u32 + 84, ctx.r30.u32);
62938: 	// addi r4,r1,84
62939: 	ctx.r4.s64 = ctx.r1.s64 + 84;
62940: 	// mr r3,r31
62941: 	ctx.r3.u64 = ctx.r31.u64;
62942: 	// bl 0x823ec158
62943: 	ctx.lr = 0x82435F3C;
62944: 	sub_823EC158(ctx, base);
62945: loc_82435F3C:
62946: 	// addi r30,r30,1
62947: 	ctx.r30.s64 = ctx.r30.s64 + 1;
62948: 	// cmpwi cr6,r30,20
62949: 	ctx.cr6.compare<int32_t>(ctx.r30.s32, 20, ctx.xer);
62950: 	// ble cr6,0x82435f00
62951: 	if (!ctx.cr6.gt) goto loc_82435F00;
62952: loc_82435F48:
62953: 	// lwz r9,4(r31)
62954: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r31.u32 + 4);
62955: 	// li r10,1
62956: 	ctx.r10.s64 = 1;
62957: 	// lwz r11,8(r31)
62958: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r31.u32 + 8);
62959: 	// lbz r8,440(r27)
62960: 	ctx.r8.u64 = REX_LOAD_U8(ctx.r27.u32 + 440);
62961: 	// subf r11,r9,r11
62962: 	ctx.r11.u64 = ctx.r11.u64 - ctx.r9.u64;
62963: 	// cmplwi r8,0
62964: 	ctx.cr0.compare<uint32_t>(ctx.r8.u32, 0, ctx.xer);
62965: 	// srawi r11,r11,2
62966: 	ctx.xer.ca = (ctx.r11.s32 < 0) & ((ctx.r11.u32 & 0x3) != 0);
62967: 	ctx.r11.s64 = ctx.r11.s32 >> 2;
62968: 	// subfc r9,r11,r10
62969: 	ctx.xer.ca = ctx.r10.u32 >= ctx.r11.u32;
62970: 	ctx.r9.u64 = ctx.r10.u64 - ctx.r11.u64;
62971: 	// stw r11,492(r27)
62972: 	REX_STORE_U32(ctx.r27.u32 + 492, ctx.r11.u32);
62973: 	// eqv r11,r11,r10
62974: 	ctx.r11.u64 = ~(ctx.r11.u64 ^ ctx.r10.u64);
62975: 	// rlwinm r11,r11,1,31,31
62976: 	ctx.r11.u64 = __builtin_rotateleft64(ctx.r11.u32 | (ctx.r11.u64 << 32), 1) & 0x1;
62977: 	// addze r11,r11
62978: 	temp.s64 = ctx.r11.s64 + ctx.xer.ca;
62979: 	ctx.xer.ca = temp.u32 < ctx.r11.u32;
62980: 	ctx.r11.s64 = temp.s64;
62981: 	// clrlwi r11,r11,31
62982: 	ctx.r11.u64 = ctx.r11.u32 & 0x1;
62983: 	// stb r11,449(r27)
62984: 	REX_STORE_U8(ctx.r27.u32 + 449, ctx.r11.u8);
62985: 	// beq 0x82435f94
62986: 	if (ctx.cr0.eq) goto loc_82435F94;
62987: 	// li r4,0
62988: 	ctx.r4.s64 = 0;
62989: 	// mr r3,r27
62990: 	ctx.r3.u64 = ctx.r27.u64;
62991: 	// bl 0x8243c050
62992: 	ctx.lr = 0x82435F90;
62993: 	sub_8243C050(ctx, base);
62994: 	// b 0x82435fc8
62995: 	goto loc_82435FC8;
62996: loc_82435F94:
62997: 	// lis r5,15
62998: 	ctx.r5.s64 = 983040;
62999: 	// li r4,256
63000: 	ctx.r4.s64 = 256;
63001: 	// addi r3,r1,432
63002: 	ctx.r3.s64 = ctx.r1.s64 + 432;
63003: 	// bl 0x823dc188
63004: 	ctx.lr = 0x82435FA4;
63005: 	sub_823DC188(ctx, base);
63006: 	// lwz r11,308(r27)
63007: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 308);
63008: 	// li r5,1
63009: 	ctx.r5.s64 = 1;
63010: 	// addi r4,r1,432
63011: 	ctx.r4.s64 = ctx.r1.s64 + 432;
63012: 	// lwz r11,16(r11)
63013: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 16);
63014: 	// lwz r3,0(r11)
63015: 	ctx.r3.u64 = REX_LOAD_U32(ctx.r11.u32 + 0);
63016: 	// lwz r11,0(r3)
63017: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r3.u32 + 0);
63018: 	// lwz r11,8(r11)
63019: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r11.u32 + 8);
63020: 	// mtctr r11
63021: 	ctx.ctr.u64 = ctx.r11.u64;
63022: 	// bctrl 
63023: 	ctx.lr = 0x82435FC8;
63024: 	REX_CALL_INDIRECT_FUNC(ctx.ctr.u32);
63025: loc_82435FC8:
63026: 	// mr r3,r27
63027: 	ctx.r3.u64 = ctx.r27.u64;
63028: 	// lwz r4,396(r27)
63029: 	ctx.r4.u64 = REX_LOAD_U32(ctx.r27.u32 + 396);
63030: 	// bl 0x82434fe8
63031: 	ctx.lr = 0x82435FD4;
63032: 	sub_82434FE8(ctx, base);
63033: 	// lwz r10,436(r27)
63034: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 436);
63035: 	// li r11,12
63036: 	ctx.r11.s64 = 12;
63037: 	// stw r11,16(r10)
63038: 	REX_STORE_U32(ctx.r10.u32 + 16, ctx.r11.u32);
63039: 	// lbz r11,448(r27)
63040: 	ctx.r11.u64 = REX_LOAD_U8(ctx.r27.u32 + 448);
63041: 	// cmplwi r11,0
63042: 	ctx.cr0.compare<uint32_t>(ctx.r11.u32, 0, ctx.xer);
63043: 	// beq 0x82435ff8
63044: 	if (ctx.cr0.eq) goto loc_82435FF8;
63045: 	// lwz r11,492(r27)
63046: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 492);
63047: 	// lwz r10,456(r27)
63048: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 456);
63049: 	// b 0x82436000
63050: 	goto loc_82436000;
63051: loc_82435FF8:
63052: 	// lwz r11,392(r27)
63053: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 392);
63054: 	// lwz r10,396(r27)
63055: 	ctx.r10.u64 = REX_LOAD_U32(ctx.r27.u32 + 396);
63056: loc_82436000:
63057: 	// lwz r9,436(r27)
63058: 	ctx.r9.u64 = REX_LOAD_U32(ctx.r27.u32 + 436);
63059: 	// stw r11,12(r9)
63060: 	REX_STORE_U32(ctx.r9.u32 + 12, ctx.r11.u32);
63061: 	// lwz r11,436(r27)
63062: 	ctx.r11.u64 = REX_LOAD_U32(ctx.r27.u32 + 436);
63063: 	// stw r10,20(r11)
63064: 	REX_STORE_U32(ctx.r11.u32 + 20, ctx.r10.u32);
63065: 	// addi r1,r1,768
63066: 	ctx.r1.s64 = ctx.r1.s64 + 768;
63067: 	// b 0x827566f8
63068: 	__restgprlr_24(ctx, base);
63069: 	return;
63070: }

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

Files scanned: 66
sub_82435418 definitions found: 1
sub_8246D8E8 definitions found: 1
sub_823C98B0 definitions found: 1
sub_823C8C40 definitions found: 1
Buy-filter direct calls: 2; included up to 30
Candidate displacement stores: 2; included up to 30

````
<!-- END TRANSCRIPT: buy-filter-table-trace-20261128-182513.txt -->

