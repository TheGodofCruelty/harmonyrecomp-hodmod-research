# Harmony PowerShell script collection

93 original project PowerShell scripts and the complete prior 19-script consolidated document are preserved below. Original project paths and filename capitalization are retained. The user keeps and runs local copies; project deletion does not affect those copies. Scripts may rely on other local scripts, generated files or installation-specific paths; preserve those dependencies and read the specific script before recommending it. Some scripts build packages or diagnostics, and not all are safe to execute without review. Diagnostic success does not establish runtime behavior.

`historical` scripts were previously consolidated; their bytes were rechecked against the previous saved document. `standalone-2026-11-29` scripts were separate project files at collection time. The two `*-reconstructed.ps1` scripts are independent reconstructions matching user-reported hashes, not originally uploaded generated scripts. The prior consolidated document is also retained byte-for-byte to preserve its provenance and recovery instructions. Historical project links may stop resolving after removal.

All manifest offsets are byte offsets relative to the first byte after the payload marker. Lengths are in bytes; SHA-256 hashes describe the preserved project copies, not a fresh check of local files. Exact recovery requires unchanged document bytes; editing or newline conversion invalidates offsets. No script has been executed as part of consolidation.

<!-- MANIFEST
[
  {
    "path": "harmonyrecomp/lucky-set/build-lucky-armor-nathan-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 122,
    "length": 4222,
    "sha256": "E7A59FE0F922D5715E6C9BFEB56D34999E52F6887087CBD2FE8F7FAE2932DD76"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-lucky-armor-prototype.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 4470,
    "length": 9683,
    "sha256": "FB83E741F6E41B694BF2E3AF442BBBB733C80C7183515BCEC588D9115E2959B4"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-lucky-armor-speed-100-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 14284,
    "length": 4129,
    "sha256": "10A5788689514E1A844D5606918B62FFEC5EE4782837098E6AB1DBD322014197"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-lucky-armor-speed-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 18540,
    "length": 4499,
    "sha256": "215A58EBA41DDD5D774410081CB7B03BE1621966FE784F73F6766E80097DBDB6"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-lucky-boots-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 23160,
    "length": 5441,
    "sha256": "324FFECEF67BB613C2D5C9DD2920704789EF81E4EAB198026C19E3188AF4DF45"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-mp-selector-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 28722,
    "length": 5814,
    "sha256": "618CC264D30E89EF85A14F5EB09C2B4A8A6A5500CB6C2CF57CB43F02B6865F27"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-soul-eater-magnitude-gate-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 34671,
    "length": 7406,
    "sha256": "17B1C117C10493912388691E0E930638A081B5D0DCA54623E9BD18904B2CD785"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-soul-eater-magnitude-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 42207,
    "length": 4516,
    "sha256": "35F7CA242AC1F35BA5F2126537CD44D462F0548CCADB00C40473C44D34687227"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-soul-eater-row-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 46847,
    "length": 4564,
    "sha256": "439CBA65880E3679076CB054E72ACD8208056C9C3806BE231D3303C2D84AC470"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-surcoat-price-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 51534,
    "length": 3745,
    "sha256": "51551CAA810A33F06152CBB69FD0D49D0881D0A52C2461E607D11E29A23644FA"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-three7s-availability-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 55409,
    "length": 4254,
    "sha256": "C4B8533F0A6A88A3371BDB23C4617CC6260F295C8F30F04D6FDCA0F7564B36E0"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-three7s-field-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 59786,
    "length": 3285,
    "sha256": "640B555C5ADA8B47AE71C37953A12E347439DB016B85D664C29DA368E8FB3147"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-three7s-shop-field-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 63199,
    "length": 4011,
    "sha256": "4B3C49E2C8ACDED061745F9FC9C14524A8141131CEC32BF523C60CBC12710EE5"
  },
  {
    "path": "harmonyrecomp/lucky-set/build-three7s-shop-test.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 67332,
    "length": 3766,
    "sha256": "6D804871E00E087CD8DB5F908B61338CECD89EF67F4F2DF7DA1B8D95F333BBF2"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-drop-constants-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 71228,
    "length": 5627,
    "sha256": "376465E01DFC00B0836E8E79128D8B16DB48F4C395D90846AB75D905E6E03F98"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-equipment-slot-map-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 76989,
    "length": 3697,
    "sha256": "C77674B388865999E7ED8388EEE9D5F4C3A1D68A472A9FE7A4B35ABE64F9EB17"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-index10-equipment-constants-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 80829,
    "length": 3358,
    "sha256": "8FF0521C8D5749AF061182819C479A7333C77E5D1BC5FD7AA42761E9C4DBF93E"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-index10-name-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 84315,
    "length": 3275,
    "sha256": "291AA8660E94DDD93037ED171AC6F38F06BF36DE8BD38C1B50E6C0C3B11344F4"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-main-soma-device-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 87722,
    "length": 2593,
    "sha256": "D1CC71D2CFE049013C6369477B3DC9D29BA611CC720761DD6A0D01BBDABB3CC1"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-main-soma-relative-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 90449,
    "length": 3336,
    "sha256": "620798EF43C396C49007F603B548991846C3E839CF5900956D920C1A6FDE5812"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-main-soma-wide-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 93915,
    "length": 2945,
    "sha256": "17AAC047A622336A7550456BE911C17C7A3A4E8B4B2A245F04E44E46F8E65B40"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-menu-slot-map-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 96989,
    "length": 3163,
    "sha256": "69D22AA91E28E20C3426F455C1A47BA1B449431EE7AFF8B55F547EC9712012DB"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-record-source-name-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 100286,
    "length": 3254,
    "sha256": "BA7F1EF6CD0B68149603D37472F70B7FA42626C3F9A60416618A54012A0AA98D"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-soma-slot-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 103665,
    "length": 9034,
    "sha256": "2D0383440FA84B996942B334D1CA77F69F86CDB001385E1D9E6093A343834EBF"
  },
  {
    "path": "harmonyrecomp/lucky-set/derive-rex-soma-vtable-range-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 112832,
    "length": 4600,
    "sha256": "68437883935D863BE5CEFABDA21ACB6F4CD25BCD56D8275F68D1626E423E4A8B"
  },
  {
    "path": "harmonyrecomp/lucky-set/extract-shop-filter-functions.ps1",
    "origin": "historical",
    "offset": 117549,
    "length": 2758,
    "sha256": "229C35D7A48725E763472ADB81B2AAC4079F871A848489BE3CC3855EB5AFB8CD"
  },
  {
    "path": "harmonyrecomp/lucky-set/inspect-armor-index-and-text.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 120434,
    "length": 6683,
    "sha256": "9EDB811E534DA672AC0FA0ED192041A571A7CC8A9E9A5FDD2FDC09E89F7C4820"
  },
  {
    "path": "harmonyrecomp/lucky-set/inspect-code-build-availability.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 127247,
    "length": 3875,
    "sha256": "1B8091BBAE57DEDE7A7FF6B5971B37E50CBEA6A63C3EAFEA13318CEA1BF45553"
  },
  {
    "path": "harmonyrecomp/lucky-set/inspect-live-menu-manager.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 131246,
    "length": 12279,
    "sha256": "C5C129ADE9532F9FD04E1894A286F7DA226A2FF4307EE4E60731FEE769D4ADCB"
  },
  {
    "path": "harmonyrecomp/lucky-set/inspect-live-selector.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 143645,
    "length": 13322,
    "sha256": "DBB3130AA96D6FD099FE64163A9F672E2494A0A3438A04B8A1BE24F8F11E4916"
  },
  {
    "path": "harmonyrecomp/lucky-set/inspect-package-layout.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 157088,
    "length": 4633,
    "sha256": "BD232C1D9CFFEAD627D2F0B652F68561C3687C2A3EDE0E4F3C034002BB3E5969"
  },
  {
    "path": "harmonyrecomp/lucky-set/inspect-player-module-mapping.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 161849,
    "length": 3921,
    "sha256": "2938CC67957ACCB7F8E70E4A2D85E6A73351E62D610ADC1B335F8436ACB77770"
  },
  {
    "path": "harmonyrecomp/lucky-set/inspect-source-build-config.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 165896,
    "length": 4525,
    "sha256": "CC6BC574C1F739D32884E724BD456A1C9D727B2BB4E0A6680F1C89E036C1D261"
  },
  {
    "path": "harmonyrecomp/lucky-set/inspect-speed-boot-candidates.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 170549,
    "length": 9328,
    "sha256": "275E60B6E7ED847FB359EE23A3C54CF81A651E038DFD3FC9E9EEE3A3A597BEB0"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-cloned-armor-builder.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 180002,
    "length": 8370,
    "sha256": "95D2E50F764CA8F9DDBB134B1E9A8C0B3A309269DC6EA0C7DFD180DF0D259A3B"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-package-builder.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 188492,
    "length": 7876,
    "sha256": "023F9CA12390C1B3C4375E85BB88F545BF16F1811955CECFB31C636C9FF079A4"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-clang-link.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 196487,
    "length": 2609,
    "sha256": "159C5C03E1B721288C013BBF0E66C46EC4ED96E5341B2482650F64B3B83696E8"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-equipment-slot-map-reconstructed.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 199237,
    "length": 17853,
    "sha256": "692916D1C68922368732BABD0452B1E2941916A7A6DF457FA512FF03C8B027AD"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-executable-module-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 217222,
    "length": 6450,
    "sha256": "3127F55C35CD983798022F8D9F3591F395561804AB2256A997251923515271DD"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-index10-name-derived-d61aea51763a4543ab46f55b7893389c.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 223834,
    "length": 18309,
    "sha256": "41B52E87F7E323AD1310D5910B82BBE2056FF26DF6F97ADF1341A72AED910899"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-main-soma-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 242267,
    "length": 10693,
    "sha256": "E6A211A68D8B38FB07360E1693474C9E77D4D3B8A16DCFBF6454114211222906"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-main-soma-logging-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 253092,
    "length": 3413,
    "sha256": "25018B4D32A6975400C01B5D1E356CDCC9B8C468D50EC0F534D5D7CD2291F255"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-main-xex-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 256628,
    "length": 7182,
    "sha256": "842E3993A8E7B22BC79972F630CC70DE6EA365A5C103646CDA5344A9FA1C88C0"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-menu-slot-map-reconstructed.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 263946,
    "length": 17843,
    "sha256": "B530A1F30996EFFF3D254A7027566F67E3125B32884263AA4F04DB7B20A07FA4"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-registry-link.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 281911,
    "length": 3043,
    "sha256": "571F90D20EA58D3C98E515B3E5EC855DA74CCE516A29B7F38AD0788C67EEB515"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-registry-setup.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 285077,
    "length": 5443,
    "sha256": "FA8D0B166A8DC5A80ECB7BA1AD41BFF149EDE933E5C44C13276D7799C88296EF"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-soma-load-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 290644,
    "length": 7516,
    "sha256": "47AF3DE67EE084522A61FF738AEC3D4D9A7BCDD02575CFCDCEFD75F37D2895BC"
  },
  {
    "path": "harmonyrecomp/lucky-set/probe-rex-vfs-path-build.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 298283,
    "length": 8804,
    "sha256": "70073F23F54E13165E45FAD9A383342FCD5204A4552D143427742DDAC14DE6BC"
  },
  {
    "path": "harmonyrecomp/lucky-set/scan-guard-candidates.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 307207,
    "length": 4000,
    "sha256": "84ADC882543436AB84465E841ABF22E50DB55A6733B1A9446F50520B438B4E77"
  },
  {
    "path": "harmonyrecomp/lucky-set/scan-price-code.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 311321,
    "length": 5119,
    "sha256": "6827496AA6C4BB6F76F48E31B498D6BEB99B7EF503F5C677608835FC208CFB1D"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-armor-descriptor-and-eligibility.ps1",
    "origin": "historical",
    "offset": 316566,
    "length": 2641,
    "sha256": "A110AA4072A26DD0AF3977CC7E2075C9FDF5DFBAEAD8E3B68AA7536F95AC71C5"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-armor-enumeration-filters.ps1",
    "origin": "historical",
    "offset": 319326,
    "length": 2630,
    "sha256": "1DD151EA31DB5DFD5C561EE26082B26E3C526AF44E7F10994BDA2F6D0769AE8C"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-armor-text-lookup.ps1",
    "origin": "historical",
    "offset": 322067,
    "length": 4538,
    "sha256": "BD226C89D017AA8B97616FF0510B9B88BB909DB9F86B123701D75175B023BC87"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-accumulator-readers.ps1",
    "origin": "historical",
    "offset": 326723,
    "length": 7536,
    "sha256": "DDE6FD1A35A6700E6C3E448D6D9CFED64649ACEFDD596BFC0631706C81671D3B"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-alternate-buffer.ps1",
    "origin": "historical",
    "offset": 334374,
    "length": 4120,
    "sha256": "03FF1E21F0E74C23C4BCB8F6216D6707C30B23DAB7A787248A6468DF4225549D"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-buffer-consumer.ps1",
    "origin": "historical",
    "offset": 338608,
    "length": 6048,
    "sha256": "8272B8C7376BE7EA3F3F455963792F0E3C5F6A510B4C33DE273B042B9F08D5C2"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-dll-readers.ps1",
    "origin": "historical",
    "offset": 344766,
    "length": 7684,
    "sha256": "102AC14366A77DDE711D3A641719D31CB517FABE5D8ACB282C0A98840D7C491E"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-effect-selector.ps1",
    "origin": "historical",
    "offset": 352564,
    "length": 4245,
    "sha256": "41B26B9A4D9153D9072B3BF8A171323B3120C32959E0FE2EBB365AF7007759F6"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-effect-subbuffer.ps1",
    "origin": "historical",
    "offset": 356924,
    "length": 5121,
    "sha256": "900EA34D9F0D35C89EEF52458560A3A892D4150C0A4B3009B953D48EB63B775D"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-object-factory.ps1",
    "origin": "historical",
    "offset": 362158,
    "length": 5181,
    "sha256": "A62ED777DACD9C5473102A2C4324F3EB2E240922FC8C04083703570FDF0D97CF"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-player-readers.ps1",
    "origin": "historical",
    "offset": 367452,
    "length": 6379,
    "sha256": "2DA63976DCA9D28798FA02BD0DC050F61A9827CB9A1D691EC819F989E3B8FEF4"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-record-110.ps1",
    "origin": "historical",
    "offset": 373940,
    "length": 4889,
    "sha256": "EF830CC28EA7DF580C804907B67B706D0C3CDA4259D6A10F3E901DBB30FA7ACD"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-speed-word.ps1",
    "origin": "historical",
    "offset": 378938,
    "length": 8052,
    "sha256": "D2BE7AF173F8C001476C7CEF54A50048DD61A38A03BAFACA4C3D467FD7AF436D"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-vtable-candidates.ps1",
    "origin": "historical",
    "offset": 387106,
    "length": 8865,
    "sha256": "C905DD18B7C0836D7FBA6962CA140EF8E2370C12EB49C2803B862BF3D78E2FAD"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-buy-filter-and-table.ps1",
    "origin": "historical",
    "offset": 396085,
    "length": 3435,
    "sha256": "2F4297D7C6BD371ADA30660C7D7F9EBCD86318276BD6211C407E3D724C56BABC"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-composite-equipment-effects.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 399652,
    "length": 4244,
    "sha256": "CADE5D9AE5E4F5ECEAF966BA19C3D76803CFBB067B0C961AD2DFD8BD3BEC3FB6"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-drop-identifiers.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 404017,
    "length": 6613,
    "sha256": "7D0E10B1A2BA4542B1617FEA61793E89E084E8F22CE60F7E88532986BDCA4CF8"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-drop-object-initializer.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 410758,
    "length": 6406,
    "sha256": "B301F93442A979FD358109C6739D0F654549EEE860535131BDDFA2804F9206E6"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-drop-result-handler.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 417288,
    "length": 6529,
    "sha256": "EF8B1C15F5D9690283B18142E2E6D2F348B247807534D767B2883CB8C2A66DE3"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-drop-threshold-context.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 423944,
    "length": 6272,
    "sha256": "DFBC91D5BEC6A77CAF47F7AB9B6A9D4CB8BEA3C94602B1DA4012A3E18764C8AB"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-index10-descriptor-global.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 430346,
    "length": 5408,
    "sha256": "7CC4FA99FA415B4508FBB5364D2E4969FACA976983BCD1F73FFF4465BDC28691"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-index10-descriptor-users.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 435883,
    "length": 6598,
    "sha256": "8B13AE56B09339A0AE94D14A4DA1D24C5F91A0EEB4770718F2B4424243B5C07D"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-index10-manager-loading.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 442609,
    "length": 6297,
    "sha256": "B1A7B12EB565BA4BCCFA63615B27CDE8E048B95C3A654E1E7FF53199C7893663"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-menu-factory-callers.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 449031,
    "length": 6239,
    "sha256": "D3231A1EB62FBDE3523DC389ED36A64D083FB27382D94297961360EF03CC5F1A"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-menu-manager-provenance.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 455398,
    "length": 7025,
    "sha256": "137ABFCA8E036A003EA14E9F02A533CD87F57B8927764652F6ED08DB9CB3068B"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-menu-object-callers.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 462547,
    "length": 5933,
    "sha256": "816BFB9F5FFA63A907C2B0796183F60687FB3FC5922DF2D02626ACB870ADCBEB"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-price-accessor.ps1",
    "origin": "historical",
    "offset": 468588,
    "length": 3230,
    "sha256": "AE68FFB3B7C9C1A4CE31A2C8512861C365D92B80978FB7233505AE47B1BAE613"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-shop-side-helpers.ps1",
    "origin": "historical",
    "offset": 471929,
    "length": 4193,
    "sha256": "3752DE746FBE68FCCBE8747232D0B367701138EF7E9D8A349C42055F40839E0D"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soma-index-10-14-functions.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 476253,
    "length": 4690,
    "sha256": "88BA0814D1F78273B87FF5CD008AFC4CA5FEEEF8A75001E92DB028D09EF93876"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soma-index-wrapper-callers.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 481074,
    "length": 5134,
    "sha256": "8704909276BF592FB06C377ECE4C3D1967884D11F2D88899E31B5222713D5D35"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soma-vtable-340-callers.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 486336,
    "length": 6180,
    "sha256": "A4DCFF38CDEF8228421A9CDBFC54B7F1EC2248E4BB4766F783144D8491028BDD"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-332-owner-registration.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 492648,
    "length": 6473,
    "sha256": "7CFE288B54B2F92FD67AE24C74BA81532B08A77312CAED08F1D36B59D3CDEF20"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-332-receiver-provenance.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 499254,
    "length": 7854,
    "sha256": "3CB36515F2332811593444BE3EDCC46F3C3FC3A5F66A7B040B4705A9AE2A3769"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-all-module-readers.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 507236,
    "length": 4806,
    "sha256": "FB0922E6465B2FAB739C237223475CD8944AAE4E216F842E8ECB0DC62BD7A3B5"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-effect-readers.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 512166,
    "length": 6006,
    "sha256": "E0475B27123340EB826103A4620A548F5743B7169A54A5C5579DE2ADA86B6A05"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-equipment-id-provenance.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 518305,
    "length": 7227,
    "sha256": "A28014C01EF9AA22E38E9B388E8E9DEF1F1E248E2DAC1B9827A03D6BF88BD586"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-handle-registry-setup.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 525663,
    "length": 6617,
    "sha256": "FA3B2716438AB8D2A2490EC738DD0C6BDD091C641F7426F20FF414902A3B5E99"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-menu-index-provenance.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 532411,
    "length": 6396,
    "sha256": "5EC7D58039F46E0F5DF26C29C830BB3A5F54B2E7A9DA83145938F654DE48C207"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-menu-index-targets.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 538935,
    "length": 5390,
    "sha256": "6B59B4B88669F7C5908632E77DED5E76A0960849C8876596B730305F0D1A1684"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-object-field.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 544447,
    "length": 5148,
    "sha256": "F531A2BF855498FFC69BE7682A594C557126AB6515BD072DD99E5D9D4A20F567"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-owner-handle-initialization.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 549732,
    "length": 7690,
    "sha256": "68A8E08B8A95DC74845C05E06ED31A80D51847DC6D20EDC47250D086AF74B452"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-soul-registry-init-and-equip-helper.ps1",
    "origin": "standalone-2026-11-29",
    "offset": 557562,
    "length": 5901,
    "sha256": "53DBBC0A53D07AEFED3D5BCD8DE1B7675FFD72F390DBA29DFA7C8B201143A2F2"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-text-id-callers.ps1",
    "origin": "historical",
    "offset": 563572,
    "length": 3643,
    "sha256": "25B62A43E35A9C735C6B9694CC2BB2FC3582C0A655D66A4AF0E766FFAFBABD81"
  },
  {
    "path": "harmonyrecomp/HISTORICAL_TRACE_SCRIPTS.md",
    "origin": "previous-consolidated-document",
    "offset": 567335,
    "length": 102901,
    "sha256": "E70F510BF373BA9165D88067031407C73372327AC77DD1F22E8C91308D518327"
  }
]
-->
<!-- PAYLOAD -->

## harmonyrecomp/lucky-set/build-lucky-armor-nathan-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [switch]$Inspect,
    [string]$PackageDir = '',
    [string]$OriginalBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-prototype.ps1')
)

$ErrorActionPreference = 'Stop'

# Keep the original prototype unchanged. This wrapper derives a temporary builder
# from the original, verifies all expected source snippets, and runs it. Both
# scripts must be in the same folder unless -OriginalBuilder is supplied.
if (-not (Test-Path -LiteralPath $OriginalBuilder -PathType Leaf)) {
    throw "Original builder not found: $OriginalBuilder. Place build-lucky-armor-prototype.ps1 next to this script, or provide -OriginalBuilder."
}
if (-not $Inspect -and $PackageDir) { throw '-PackageDir is only used with -Inspect.' }
if ($Inspect -and -not $PackageDir) { throw 'Supply -PackageDir for the exact generated HoDGameMod_NN folder.' }

$builder = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $OriginalBuilder).ProviderPath)
function Replace-Checked([string]$InputText, [string]$Old, [string]$New, [int]$Count = 1) {
    $found = [regex]::Matches($InputText, [regex]::Escape($Old)).Count
    if ($found -ne $Count) {
        throw "Original builder does not match the expected version: found $found occurrences instead of $Count for: $Old. No derived builder was run."
    }
    return $InputText.Replace($Old, $New)
}

# For a one-row table, recipe +20 maps to runtime row +16 / file +0x24.
# Check the cloned source mask before setting the added Nathan bit.
$builder = Replace-Checked $builder '[8, "u32", 153], [58, "u16", 7]' '[8, "u32", 153], [20, "u32", 2047], [58, "u16", 7]'
$builder = Replace-Checked $builder '[8, "u32", 0], [58, "u16", 99]' '[8, "u32", 0], [20, "u32", 4095], [58, "u16", 99]'

# Independently constructed expected bytes used by -Inspect.
$builder = Replace-Checked $builder '$expected[74] = 0; $expected[75] = 99' '$expected[36] = 0; $expected[37] = 0; $expected[38] = 15; $expected[39] = 255
$expected[74] = 0; $expected[75] = 99'

# Separate mod identity and filenames. Never enable it alongside the original
# prototype or either probe: all target the same candidate index 250.
$builder = Replace-Checked $builder '"id": "lucky-armor-prototype"' '"id": "lucky-armor-nathan-test"' 2
$builder = Replace-Checked $builder 'Lucky Armor - Experimental Prototype' 'Lucky Armor - Nathan Eligibility Test'
$builder = Replace-Checked $builder 'Lucky Armor experimental package' 'Lucky Armor Nathan test package'
$builder = Replace-Checked $builder '"conflicts": ["lucky-clone-builder-probe", "lucky-builder-probe"]' '"conflicts": ["lucky-armor-prototype", "lucky-clone-builder-probe", "lucky-builder-probe"]'
$builder = Replace-Checked $builder 'lucky-armor-prototype-{0}.hodmod' 'lucky-armor-nathan-test-{0}.hodmod'
$builder = Replace-Checked $builder 'lucky-armor-prototype-inspect-{0}.txt' 'lucky-armor-nathan-test-inspect-{0}.txt'
$builder = Replace-Checked $builder 'Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation' 'Lucky Armor Nathan test: static output inspection; NOT runtime or save-safety validation'
$builder = Replace-Checked $builder 'The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.' 'Expected mask: 00 00 0F FF at file +0x24. This differs from the earlier prototype by one bit. Table bytes alone cannot prove active package identity.'
$builder = Replace-Checked $builder 'EXPERIMENTAL. Disable both old probes, import this package and apply/install without starting the game.' 'EXPERIMENTAL. Disable the original prototype and both probes; import this test and apply/install without starting the game.'

$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$tempBuilder = Join-Path $research ('.lucky-nathan-derived-{0}.ps1' -f [guid]::NewGuid().ToString('N'))
try {
    [IO.File]::WriteAllText($tempBuilder, $builder, [Text.UTF8Encoding]::new($false))
    if ($Inspect) {
        & $tempBuilder -Inspect -PackageDir $PackageDir
    } else {
        & $tempBuilder
    }
} finally {
    if (Test-Path -LiteralPath $tempBuilder -PathType Leaf) {
        Remove-Item -LiteralPath $tempBuilder -Force
    }
}

````

## harmonyrecomp/lucky-set/build-lucky-armor-prototype.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [switch]$Inspect,
    [string]$PackageDir = ''
)

$ErrorActionPreference = 'Stop'
$gameRoot = (Get-Location).ProviderPath
$research = Join-Path $gameRoot 'Research'
$base = Join-Path $gameRoot 'assets\data\player\guardset.dat'
$expectedBaseHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$oldCloneBankHash = 'C74DC83C1600ECD54B60E870C77EAFCE5D1729364C75F30AC0CA9C63A6B401DB'

function Hex([byte[]]$Data, [int]$Start, [int]$Count) {
    if ($Count -le 0) { return '' }
    return (($Data[$Start..($Start + $Count - 1)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}

if (-not (Test-Path -LiteralPath $base -PathType Leaf)) {
    throw "Base guard table not found: $base. Run from the game directory."
}
$actualHash = (Get-FileHash -LiteralPath $base -Algorithm SHA256).Hash
if ($actualHash -ne $expectedBaseHash) {
    throw "Base guard table hash mismatch: $actualHash. No output created; disable overlays and investigate."
}
[byte[]]$source = [IO.File]::ReadAllBytes($base)
if ($source.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($source, 0, 4) -ne 'GURD') {
    throw 'Unexpected base table size or magic.'
}
$sourceOffset = 16 + 140 * 78
if ((Hex $source ($sourceOffset + 4) 8) -ne '00 00 00 99 00 00 00 99' -or
    (Hex $source ($sourceOffset + 58) 2) -ne '00 07' -or
    (Hex $source ($sourceOffset + 70) 4) -ne '00 00 00 00') {
    throw 'Source row does not match the expected Three 7s bytes.'
}

# Independent expected output: recipe header + clone with edits + explicit last word.
[byte[]]$expected = New-Object byte[] 98
[byte[]]$header = 0x47,0x55,0x52,0x44,0,0,0,1,0,0,0,1,0,0,0,250
[Array]::Copy($header, 0, $expected, 0, 16)
[Array]::Copy($source, $sourceOffset, $expected, 16, 78)
[Array]::Clear($expected, 16, 12)
$expected[74] = 0; $expected[75] = 99
$expected[86] = 0; $expected[87] = 0; $expected[88] = 4; $expected[89] = 210
$expected[94] = 0; $expected[95] = 1; $expected[96] = 0; $expected[97] = 210

[void](New-Item -ItemType Directory -Path $research -Force)
if (-not $Inspect) {
    if ($PackageDir) { throw '-PackageDir is only used with -Inspect.' }
    Add-Type -AssemblyName System.IO.Compression
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    # English only. These strings, row identity, and availability are experimental.
    $manifest = @'
{
  "format": "hodmod",
  "format_version": 1,
  "id": "lucky-armor-prototype",
  "version": 1,
  "title": "Lucky Armor - Experimental Prototype",
  "summary": "Experimental new chest item. English only. Offline disposable-save testing only; runtime and save safety are unknown.",
  "author": "Lucky Set research",
  "online": "local-only",
  "backup": ["saves"],
  "warning": "Experimental. Back up saves separately. Do not launch until generated output has been inspected; never use a valuable save.",
  "needs": ["packages"],
  "touches": ["lucky-armor-index-250"],
  "conflicts": ["lucky-clone-builder-probe", "lucky-builder-probe"],
  "packages": [{
    "id": "lucky-armor-prototype",
    "title": "Lucky Armor experimental package",
    "built_package": 19,
    "max_package": 63,
    "make": {
      "data/item/guardset_dlc19.dat": {
        "kind": "table-row",
        "params": {
          "from": "data/player/guardset.dat",
          "from_sha256": "E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050",
          "magic": "GURD", "version": 1, "size": 78, "first": 250, "last": 65746,
          "rows": [{
            "row": 140,
            "check": [[4, "u32", 153], [8, "u32", 153], [58, "u16", 7], [70, "u32", 0]],
            "set": [[0, "u32", 0], [4, "u32", 0], [8, "u32", 0], [58, "u16", 99], [70, "u32", 1234]]
          }]
        }
      },
      "data/text/textres19_en.txrc": {
        "kind": "text-bank",
        "params": {
          "lang": "en", "groups": 4,
          "strings": [[2, {"text": "Lucky Armor"}], [3, {"text": "Experimental armor that increases luck."}]]
        }
      }
    }
  }]
}
'@
    $null = $manifest | ConvertFrom-Json
    $destination = Join-Path $research ('lucky-armor-prototype-{0}.hodmod' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
    $file = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite)
    try {
        $zip = [IO.Compression.ZipArchive]::new($file, [IO.Compression.ZipArchiveMode]::Create, $true)
        try {
            $entry = $zip.CreateEntry('hodmod.json')
            $writer = [IO.StreamWriter]::new($entry.Open(), [Text.UTF8Encoding]::new($false))
            try { $writer.Write($manifest) } finally { $writer.Dispose() }
        } finally { $zip.Dispose() }
    } finally { $file.Dispose() }
    Write-Host "Created: $destination"
    Write-Host ("Archive SHA-256: {0}" -f (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)
    Write-Host 'EXPERIMENTAL. Disable both old probes, import this package and apply/install without starting the game.'
    Write-Host 'Then inspect the exact generated HoDGameMod_NN folder; do not launch until reviewed.'
    Write-Host 'The manifest backup option is not a substitute for an independent save backup.'
    return
}

if (-not $PackageDir) {
    throw 'Supply -PackageDir pointing to the exact generated HoDGameMod_NN folder after installation.'
}
if (-not (Test-Path -LiteralPath $PackageDir -PathType Container)) { throw "Package folder not found: $PackageDir" }
$resolved = (Resolve-Path -LiteralPath $PackageDir).ProviderPath
$folder = Split-Path -Leaf $resolved
if ($folder -notmatch '^HoDGameMod_(\d{1,2})$') {
    throw "Expected an exact HoDGameMod_NN package folder, got: $resolved"
}
$number = [int]$Matches[1]
if ($number -lt 1 -or $number -gt 63) { throw "Unexpected package number: $number" }
$suffix = $number.ToString('00')
$table = Join-Path $resolved "data\item\guardset_dlc$suffix.dat"
$bank = Join-Path $resolved "data\text\textres${suffix}_en.txrc"
$output = Join-Path $research ('lucky-armor-prototype-inspect-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$out = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $out.WriteLine('Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation')
    $out.WriteLine("Selected package folder: $resolved")
    $out.WriteLine("Package number inferred from folder and filenames: $number")
    $out.WriteLine("Clean base SHA-256: $actualHash")
    $out.WriteLine('Selection is manual: files could be stale or from another mod. Verify active loader entry separately.')
    $out.WriteLine('The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.')
    $out.WriteLine('')
    if (-not (Test-Path -LiteralPath $table -PathType Leaf)) {
        $out.WriteLine("MISSING table: $table")
    } else {
        [byte[]]$data = [IO.File]::ReadAllBytes($table)
        $out.WriteLine("Table: $table")
        $out.WriteLine(('Table bytes: {0}; SHA-256: {1}' -f $data.Length,(Get-FileHash -LiteralPath $table -Algorithm SHA256).Hash))
        $diff = 0
        $common = [Math]::Min($data.Length, $expected.Length)
        for ($i = 0; $i -lt $common; $i++) {
            if ($data[$i] -ne $expected[$i]) {
                $diff++
                if ($diff -le 24) { $out.WriteLine(('  DIFFERENCE +0x{0:X}: expected {1:X2}, got {2:X2}' -f $i,$expected[$i],$data[$i])) }
            }
        }
        $same = ($data.Length -eq $expected.Length -and $diff -eq 0)
        $out.WriteLine(('Exact expected table: {0}; differing common bytes: {1}; expected length: {2}' -f $same,$diff,$expected.Length))
        for ($i = 0; $i -lt [Math]::Min($data.Length, 128); $i += 16) {
            $out.WriteLine(('{0:X4}: {1}' -f $i,(Hex $data $i ([Math]::Min(16, $data.Length - $i)))))
        }
    }
    $out.WriteLine('')
    if (-not (Test-Path -LiteralPath $bank -PathType Leaf)) {
        $out.WriteLine("MISSING English bank: $bank")
    } else {
        $bankInfo = Get-Item -LiteralPath $bank
        $bankHash = (Get-FileHash -LiteralPath $bank -Algorithm SHA256).Hash
        $out.WriteLine("English bank: $bank")
        $out.WriteLine(('Bank bytes: {0}; SHA-256: {1}' -f $bankInfo.Length,$bankHash))
        $out.WriteLine(('Matches earlier clone-probe bank hash: {0}' -f ($bankHash -eq $oldCloneBankHash)))
        if ($bankInfo.Length -le 1048576) {
            [byte[]]$b = [IO.File]::ReadAllBytes($bank)
            $magic = if ($b.Length -ge 4) { [Text.Encoding]::ASCII.GetString($b, 0, 4) } else { '<short>' }
            $out.WriteLine("Bank magic: $magic")
            $out.WriteLine('Hex prefix (up to 128 bytes); this does not decode or validate strings:')
            for ($i = 0; $i -lt [Math]::Min($b.Length, 128); $i += 16) {
                $out.WriteLine(('{0:X4}: {1}' -f $i,(Hex $b $i ([Math]::Min(16, $b.Length - $i)))))
            }
        } else { $out.WriteLine('Bank too large to dump; prefix omitted.') }
    }
    $out.WriteLine('')
    $out.WriteLine('Manifest requests group 2 index 0: Lucky Armor')
    $out.WriteLine('Manifest requests group 3 index 0: Experimental armor that increases luck.')
    $out.WriteLine('The bank was not decoded. Hash, existence and magic do not prove requested strings or runtime resolution.')
    $out.WriteLine('English only; no other language banks are included.')
    $out.WriteLine('No check here proves package registration, conflict absence, shop behavior, character masks, or save safety.')
} finally { $out.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Upload the report and identify the enabled loader entry. Do not launch yet.'

````

## harmonyrecomp/lucky-set/build-lucky-armor-speed-100-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [switch]$Inspect,
    [string]$PackageDir = '',
    [string]$SpeedBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-speed-test.ps1'),
    [string]$OriginalBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-prototype.ps1')
)

$ErrorActionPreference = 'Stop'

# Keep all three scripts together, or provide explicit paths for both builders.
# Run from the game root. The base table and existing builders are never edited.
foreach ($path in @($SpeedBuilder, $OriginalBuilder)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required builder not found: $path"
    }
}
if (-not $Inspect -and $PackageDir) { throw '-PackageDir is only used with -Inspect.' }
if ($Inspect -and -not $PackageDir) { throw 'Supply -PackageDir for the exact generated HoDGameMod_NN folder.' }

$speedPath = (Resolve-Path -LiteralPath $SpeedBuilder).ProviderPath
$originalPath = (Resolve-Path -LiteralPath $OriginalBuilder).ProviderPath
$builder = [IO.File]::ReadAllText($speedPath)
function Replace-Checked([string]$InputText, [string]$Old, [string]$New, [int]$Count = 1) {
    $found = [regex]::Matches($InputText, [regex]::Escape($Old)).Count
    if ($found -ne $Count) {
        throw "Speed builder does not match the expected version: found $found occurrences instead of $Count for: $Old. No derived builder was run."
    }
    return $InputText.Replace($Old, $New)
}

# Change the one recipe value and the independently constructed expected bytes.
# The meaning of 100 and any resulting movement multiplier remain unverified.
$builder = Replace-Checked $builder '[48, "u16", 60], [58, "u16", 99]' '[48, "u16", 100], [58, "u16", 99]'
$builder = Replace-Checked $builder '$expected[64] = 0; $expected[65] = 60' '$expected[64] = 0; $expected[65] = 100'
$builder = Replace-Checked $builder 'Expected file +0x22: 00 01; +0x24: 00 00 0F FF; +0x40: 00 3C.' 'Expected file +0x22: 00 01; +0x24: 00 00 0F FF; +0x40: 00 64.'

# Distinct loader identity, archive, title and report. All test variants target
# the same item index: enable exactly one of them, regardless of conflict checks.
$builder = Replace-Checked $builder '"id": "lucky-armor-speed-test"' '"id": "lucky-armor-speed-100-test"'
$builder = Replace-Checked $builder 'Lucky Armor - Speed Effect Test' 'Lucky Armor - Speed 100 Test'
$builder = Replace-Checked $builder 'Lucky Armor speed effect test package' 'Lucky Armor speed 100 test package'
$builder = Replace-Checked $builder '"conflicts": ["lucky-armor-prototype", "lucky-armor-nathan-test", "lucky-clone-builder-probe", "lucky-builder-probe"]' '"conflicts": ["lucky-armor-prototype", "lucky-armor-nathan-test", "lucky-armor-speed-test", "lucky-clone-builder-probe", "lucky-builder-probe"]'
$builder = Replace-Checked $builder 'lucky-armor-speed-test-{0}.hodmod' 'lucky-armor-speed-100-test-{0}.hodmod'
$builder = Replace-Checked $builder 'lucky-armor-speed-test-inspect-{0}.txt' 'lucky-armor-speed-100-test-inspect-{0}.txt'
$builder = Replace-Checked $builder 'Lucky Armor speed test: static output inspection; NOT runtime or save-safety validation' 'Lucky Armor speed 100 test: static output inspection; NOT runtime or save-safety validation'
$builder = Replace-Checked $builder 'EXPERIMENTAL. Disable the Nathan test, original prototype and both probes. Import and apply this test without starting the game.' 'EXPERIMENTAL. Disable the speed-60 test, Nathan test, original prototype and both probes. Import and apply this test without starting the game.'

$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$tempBuilder = Join-Path $research ('.lucky-speed-100-wrapper-{0}.ps1' -f [guid]::NewGuid().ToString('N'))
try {
    [IO.File]::WriteAllText($tempBuilder, $builder, [Text.UTF8Encoding]::new($false))
    if ($Inspect) {
        & $tempBuilder -Inspect -PackageDir $PackageDir -OriginalBuilder $originalPath
    } else {
        & $tempBuilder -OriginalBuilder $originalPath
    }
} finally {
    if (Test-Path -LiteralPath $tempBuilder -PathType Leaf) {
        Remove-Item -LiteralPath $tempBuilder -Force
    }
}

````

## harmonyrecomp/lucky-set/build-lucky-armor-speed-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [switch]$Inspect,
    [string]$PackageDir = '',
    [string]$OriginalBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-prototype.ps1')
)

$ErrorActionPreference = 'Stop'

# Derive from the original without modifying it. Keep this file and the original
# builder together, or supply -OriginalBuilder. Run from the game root.
if (-not (Test-Path -LiteralPath $OriginalBuilder -PathType Leaf)) {
    throw "Original builder not found: $OriginalBuilder. Place build-lucky-armor-prototype.ps1 beside this script or supply -OriginalBuilder."
}
if (-not $Inspect -and $PackageDir) { throw '-PackageDir is only used with -Inspect.' }
if ($Inspect -and -not $PackageDir) { throw 'Supply -PackageDir for the exact generated HoDGameMod_NN folder.' }

$builder = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $OriginalBuilder).ProviderPath)
function Replace-Checked([string]$InputText, [string]$Old, [string]$New, [int]$Count = 1) {
    $found = [regex]::Matches($InputText, [regex]::Escape($Old)).Count
    if ($found -ne $Count) {
        throw "Original builder does not match the expected version: found $found occurrences instead of $Count for: $Old. No derived builder was run."
    }
    return $InputText.Replace($Old, $New)
}

# Single-row layout: recipe +18 => runtime row +14 / file +0x22;
# recipe +48 => runtime row +44 / file +0x40; recipe +20 is the mask.
# Match the source values before requesting the edits. 60 is a hypothesis,
# not a proven percentage or a claim that the candidate row is Sonic Boots.
$builder = Replace-Checked $builder '[8, "u32", 153], [58, "u16", 7]' '[8, "u32", 153], [18, "u16", 0], [20, "u32", 2047], [48, "u16", 0], [58, "u16", 7]'
$builder = Replace-Checked $builder '[8, "u32", 0], [58, "u16", 99]' '[8, "u32", 0], [18, "u16", 1], [20, "u32", 4095], [48, "u16", 60], [58, "u16", 99]'

# The original inspector constructs the expected table independently of the
# recipe. Update its full 98-byte expectation, including the Nathan mask.
$expectedEdits = @'
$expected[34] = 0; $expected[35] = 1
$expected[36] = 0; $expected[37] = 0; $expected[38] = 15; $expected[39] = 255
$expected[64] = 0; $expected[65] = 60
$expected[74] = 0; $expected[75] = 99
'@
$builder = Replace-Checked $builder '$expected[74] = 0; $expected[75] = 99' $expectedEdits.TrimEnd()

# This variant and earlier tests target the same item index. Activate only one.
$builder = Replace-Checked $builder '"id": "lucky-armor-prototype"' '"id": "lucky-armor-speed-test"' 2
$builder = Replace-Checked $builder 'Lucky Armor - Experimental Prototype' 'Lucky Armor - Speed Effect Test'
$builder = Replace-Checked $builder 'Lucky Armor experimental package' 'Lucky Armor speed effect test package'
$builder = Replace-Checked $builder '"conflicts": ["lucky-clone-builder-probe", "lucky-builder-probe"]' '"conflicts": ["lucky-armor-prototype", "lucky-armor-nathan-test", "lucky-clone-builder-probe", "lucky-builder-probe"]'
$builder = Replace-Checked $builder 'lucky-armor-prototype-{0}.hodmod' 'lucky-armor-speed-test-{0}.hodmod'
$builder = Replace-Checked $builder 'lucky-armor-prototype-inspect-{0}.txt' 'lucky-armor-speed-test-inspect-{0}.txt'
$builder = Replace-Checked $builder 'Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation' 'Lucky Armor speed test: static output inspection; NOT runtime or save-safety validation'
$builder = Replace-Checked $builder 'The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.' 'Expected file +0x22: 00 01; +0x24: 00 00 0F FF; +0x40: 00 3C. Byte match does not prove active package identity or speed behavior.'
$builder = Replace-Checked $builder 'EXPERIMENTAL. Disable both old probes, import this package and apply/install without starting the game.' 'EXPERIMENTAL. Disable the Nathan test, original prototype and both probes. Import and apply this test without starting the game.'

$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$tempBuilder = Join-Path $research ('.lucky-speed-derived-{0}.ps1' -f [guid]::NewGuid().ToString('N'))
try {
    [IO.File]::WriteAllText($tempBuilder, $builder, [Text.UTF8Encoding]::new($false))
    if ($Inspect) {
        & $tempBuilder -Inspect -PackageDir $PackageDir
    } else {
        & $tempBuilder
    }
} finally {
    if (Test-Path -LiteralPath $tempBuilder -PathType Leaf) {
        Remove-Item -LiteralPath $tempBuilder -Force
    }
}

````

## harmonyrecomp/lucky-set/build-lucky-boots-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [switch]$Inspect,
    [string]$PackageDir = '',
    [string]$OriginalBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-prototype.ps1')
)

$ErrorActionPreference = 'Stop'

# Run from the game root. Keep this script beside the original armor builder.
# Neither the source builder nor the base game table is modified.
if (-not (Test-Path -LiteralPath $OriginalBuilder -PathType Leaf)) {
    throw "Required armor builder not found: $OriginalBuilder"
}
if (-not $Inspect -and $PackageDir) { throw '-PackageDir is only used with -Inspect.' }
if ($Inspect -and -not $PackageDir) { throw 'Supply -PackageDir for the exact generated HoDGameMod_NN folder.' }
$originalPath = (Resolve-Path -LiteralPath $OriginalBuilder).ProviderPath
$builder = [IO.File]::ReadAllText($originalPath)

function Replace-Checked([string]$InputText, [string]$Old, [string]$New, [int]$Count = 1) {
    $found = [regex]::Matches($InputText, [regex]::Escape($Old)).Count
    if ($found -ne $Count) {
        throw "Original builder differs from expected: found $found occurrences instead of $Count for: $Old. No derived builder was run."
    }
    return $InputText.Replace($Old, $New)
}

# Separate candidate index 251: index conflicts, package registration and save
# limits remain unverified. Category 4 is based on the candidate Sonic Boots row,
# not a runtime-confirmed slot mapping. The clone retains Three 7s' other stats.
$builder = Replace-Checked $builder '0,0,0,1,0,0,0,250' '0,0,0,1,0,0,0,251'
$builder = Replace-Checked $builder '"first": 250, "last": 65746' '"first": 251, "last": 65746'
$builder = Replace-Checked $builder '[8, "u32", 153], [58, "u16", 7]' '[8, "u32", 153], [16, "u16", 2], [18, "u16", 0], [20, "u32", 2047], [48, "u16", 0], [58, "u16", 7]'
$builder = Replace-Checked $builder '[8, "u32", 0], [58, "u16", 99]' '[8, "u32", 0], [16, "u16", 4], [18, "u16", 1], [20, "u32", 4095], [48, "u16", 120], [58, "u16", 99]'

# Independent full-table expectation: file offsets are relative to the
# generated single-row table (20-byte runtime-row interpretation).
$expectedEdits = @'
$expected[32] = 0; $expected[33] = 4
$expected[34] = 0; $expected[35] = 1
$expected[36] = 0; $expected[37] = 0; $expected[38] = 15; $expected[39] = 255
$expected[64] = 0; $expected[65] = 120
$expected[74] = 0; $expected[75] = 99
'@
$builder = Replace-Checked $builder '$expected[74] = 0; $expected[75] = 99' $expectedEdits.TrimEnd()

# Keep a distinct identity and index from the armor. The probes remain
# conflicting; the armor may be enabled separately after both outputs are checked.
$builder = Replace-Checked $builder '"id": "lucky-armor-prototype"' '"id": "lucky-boots-test"' 2
$builder = Replace-Checked $builder 'Lucky Armor - Experimental Prototype' 'Lucky Boots - Experimental Test'
$builder = Replace-Checked $builder 'Lucky Armor experimental package' 'Lucky Boots experimental package'
$builder = Replace-Checked $builder 'Experimental new chest item. English only. Offline disposable-save testing only; runtime and save safety are unknown.' 'Experimental new boots. English only. Offline disposable-save testing only; slot, runtime behavior and save safety are unknown.'
$builder = Replace-Checked $builder 'lucky-armor-index-250' 'lucky-boots-index-251'
$builder = Replace-Checked $builder '"text": "Lucky Armor"' '"text": "Lucky Boots"'
$builder = Replace-Checked $builder '"text": "Experimental armor that increases luck."' '"text": "Experimental boots that increase luck and movement speed."'
$builder = Replace-Checked $builder 'lucky-armor-prototype-{0}.hodmod' 'lucky-boots-test-{0}.hodmod'
$builder = Replace-Checked $builder 'lucky-armor-prototype-inspect-{0}.txt' 'lucky-boots-test-inspect-{0}.txt'
$builder = Replace-Checked $builder 'Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation' 'Lucky Boots test: static output inspection; NOT runtime or save-safety validation'
$builder = Replace-Checked $builder 'The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.' 'Expected index 251; file +0x20=00 04 category, +0x22=00 01 selector, +0x24=00 00 0F FF mask, +0x40=00 78 magnitude, +0x4A=00 63 LCK. Category, index safety and speed formula are unverified.'
$builder = Replace-Checked $builder 'Manifest requests group 2 index 0: Lucky Armor' 'Manifest requests group 2 index 0: Lucky Boots'
$builder = Replace-Checked $builder 'Manifest requests group 3 index 0: Experimental armor that increases luck.' 'Manifest requests group 3 index 0: Experimental boots that increase luck and movement speed.'
$builder = Replace-Checked $builder 'EXPERIMENTAL. Disable both old probes, import this package and apply/install without starting the game.' 'EXPERIMENTAL. Disable both old probes, import and apply this package without starting the game. Check index 251 conflicts.'

$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$tempBuilder = Join-Path $research ('.lucky-boots-derived-{0}.ps1' -f [guid]::NewGuid().ToString('N'))
try {
    [IO.File]::WriteAllText($tempBuilder, $builder, [Text.UTF8Encoding]::new($false))
    if ($Inspect) {
        & $tempBuilder -Inspect -PackageDir $PackageDir
    } else {
        & $tempBuilder
    }
} finally {
    if (Test-Path -LiteralPath $tempBuilder -PathType Leaf) {
        Remove-Item -LiteralPath $tempBuilder -Force
    }
}

````

## harmonyrecomp/lucky-set/build-mp-selector-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Effect', 'Control')]
    [string]$Variant,
    [switch]$Inspect,
    [string]$PackageDir = '',
    [string]$OriginalBuilder = (Join-Path $PSScriptRoot 'build-lucky-armor-prototype.ps1')
)

$ErrorActionPreference = 'Stop'

# Run from the game root; keep this script beside the original prototype.
# Both variants use index 250. Enable only ONE index-250 mod at a time.
# This does not alter the source builder, the base table, or working boots.
if (-not (Test-Path -LiteralPath $OriginalBuilder -PathType Leaf)) {
    throw "Original builder not found: $OriginalBuilder"
}
if (-not $Inspect -and $PackageDir) { throw '-PackageDir is only used with -Inspect.' }
if ($Inspect -and -not $PackageDir) { throw 'Supply -PackageDir for the exact generated HoDGameMod_NN folder.' }
$builder = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $OriginalBuilder).ProviderPath)

function Replace-Checked([string]$InputText, [string]$Old, [string]$New, [int]$Count = 1) {
    $found = [regex]::Matches($InputText, [regex]::Escape($Old)).Count
    if ($found -ne $Count) {
        throw "Original builder differs from expected: found $found occurrences instead of $Count for: $Old. No derived builder was run."
    }
    return $InputText.Replace($Old, $New)
}

$selector = if ($Variant -eq 'Effect') { 6 } else { 0 }
$id = if ($Variant -eq 'Effect') { 'mp-selector-6-test' } else { 'mp-selector-0-control' }
$title = if ($Variant -eq 'Effect') { 'MP Selector 6 Test' } else { 'MP Selector 0 Control' }
$itemName = if ($Variant -eq 'Effect') { 'MP Test Effect' } else { 'MP Test Control' }

# The only row difference between the two generated variants is selector +18
# in recipe coordinates (runtime row +14, generated file +0x22). Both set
# magnitude 3, matching the candidate Bishamon row, and use the same clone,
# equip mask, +99 LCK, category, price, and all other stats.
$builder = Replace-Checked $builder '[8, "u32", 153], [58, "u16", 7]' '[8, "u32", 153], [18, "u16", 0], [20, "u32", 2047], [48, "u16", 0], [58, "u16", 7]'
$builder = Replace-Checked $builder '[8, "u32", 0], [58, "u16", 99]' (('[8, "u32", 0], [18, "u16", {0}], [20, "u32", 4095], [48, "u16", 3], [58, "u16", 99]' -f $selector))

# Independent full-table expectation used by the existing inspector.
$expectedEdits = @'
$expected[34] = 0; $expected[35] = SELECTOR_VALUE
$expected[36] = 0; $expected[37] = 0; $expected[38] = 15; $expected[39] = 255
$expected[64] = 0; $expected[65] = 3
$expected[74] = 0; $expected[75] = 99
'@
$expectedEdits = $expectedEdits.Replace('SELECTOR_VALUE', [string]$selector).TrimEnd()
$builder = Replace-Checked $builder '$expected[74] = 0; $expected[75] = 99' $expectedEdits

$builder = Replace-Checked $builder '"id": "lucky-armor-prototype"' ('"id": "' + $id + '"') 2
$builder = Replace-Checked $builder 'Lucky Armor - Experimental Prototype' $title
$builder = Replace-Checked $builder 'Lucky Armor experimental package' ($title + ' package')
$builder = Replace-Checked $builder 'Experimental new chest item. English only. Offline disposable-save testing only; runtime and save safety are unknown.' 'Matched selector experiment. English only. Offline disposable-save testing only; runtime and save safety are unknown.'
$builder = Replace-Checked $builder '"conflicts": ["lucky-clone-builder-probe", "lucky-builder-probe"]' '"conflicts": ["lucky-armor-prototype", "lucky-armor-nathan-test", "lucky-armor-speed-test", "lucky-armor-speed-100-test", "mp-selector-6-test", "mp-selector-0-control", "lucky-clone-builder-probe", "lucky-builder-probe"]'
# Remove this variant's own ID from its conflict list.
$builder = $builder.Replace(('"' + $id + '", '), '')
$builder = $builder.Replace((', "' + $id + '"'), '')
$builder = Replace-Checked $builder '"text": "Lucky Armor"' ('"text": "' + $itemName + '"')
$builder = Replace-Checked $builder '"text": "Experimental armor that increases luck."' '"text": "Experimental MP recovery comparison."'
$builder = Replace-Checked $builder 'lucky-armor-prototype-{0}.hodmod' ($id + '-{0}.hodmod')
$builder = Replace-Checked $builder 'lucky-armor-prototype-inspect-{0}.txt' ($id + '-inspect-{0}.txt')
$builder = Replace-Checked $builder 'Lucky Armor prototype: static output inspection; NOT runtime or save-safety validation' ($title + ': static output inspection; NOT runtime or save-safety validation')
$builder = Replace-Checked $builder 'The table is intentionally byte-identical to the earlier clone probe; table bytes alone cannot identify this mod.' (('Expected file +0x22 selector: {0:X4}; +0x24 mask: 00000FFF; +0x40 magnitude: 0003. Matched variants should differ only at selector byte +0x23.' -f $selector))
$builder = Replace-Checked $builder 'Manifest requests group 2 index 0: Lucky Armor' ('Manifest requests group 2 index 0: ' + $itemName)
$builder = Replace-Checked $builder 'Manifest requests group 3 index 0: Experimental armor that increases luck.' 'Manifest requests group 3 index 0: Experimental MP recovery comparison.'
$builder = Replace-Checked $builder 'EXPERIMENTAL. Disable both old probes, import this package and apply/install without starting the game.' 'EXPERIMENTAL. Enable only ONE index-250 variant; import and apply without starting the game.'

$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$tempBuilder = Join-Path $research ('.mp-selector-derived-{0}.ps1' -f [guid]::NewGuid().ToString('N'))
try {
    [IO.File]::WriteAllText($tempBuilder, $builder, [Text.UTF8Encoding]::new($false))
    if ($Inspect) { & $tempBuilder -Inspect -PackageDir $PackageDir }
    else { & $tempBuilder }
} finally {
    if (Test-Path -LiteralPath $tempBuilder -PathType Leaf) {
        Remove-Item -LiteralPath $tempBuilder -Force
    }
}

````

## harmonyrecomp/lucky-set/build-soul-eater-magnitude-gate-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param()

$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$base = Join-Path $root 'assets\data\player\guardset.dat'
$research = Join-Path $root 'Research'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$rowStart = 20 + 82 * 78
$magnitudeOffset = $rowStart + 44
$lckOffset = $rowStart + 54

if (-not (Test-Path -LiteralPath $base -PathType Leaf)) {
    throw "Base table not found: $base. Run from the game root."
}
[byte[]]$original = [IO.File]::ReadAllBytes($base)
if ($original.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($original, 0, 4) -cne 'GURD') {
    throw 'Unexpected base table format. No packages created.'
}
$sha = [Security.Cryptography.SHA256]::Create()
function Get-BytesHash([byte[]]$Bytes) {
    return ([BitConverter]::ToString($sha.ComputeHash($Bytes))).Replace('-', '')
}
function Check-Bytes([int]$Offset, [byte[]]$Expected, [string]$Label) {
    for ($i = 0; $i -lt $Expected.Length; $i++) {
        if ($original[$Offset + $i] -ne $Expected[$i]) {
            throw "Unexpected $Label at file offset 0x$('{0:X}' -f ($Offset + $i)). No packages created."
        }
    }
}
function Assert-BytesEqual([byte[]]$Actual, [byte[]]$Expected, [string]$Label) {
    if ($Actual.Length -ne $Expected.Length) { throw "$Label length mismatch." }
    for ($i = 0; $i -lt $Expected.Length; $i++) {
        if ($Actual[$i] -ne $Expected[$i]) { throw ("{0} mismatch at 0x{1:X}." -f $Label, $i) }
    }
}

$created = [Collections.Generic.List[string]]::new()
$complete = $false
try {
    $originalHash = Get-BytesHash $original
    if ($originalHash -ne $expectedHash) { throw "Base table hash mismatch: $originalHash. No packages created." }
    Check-Bytes $rowStart ([byte[]](0,0,0,91,0,0,0,91)) 'name/description words'
    Check-Bytes ($rowStart + 12) ([byte[]](0,5,0,10,0,0,0,1)) 'category, selector and mask'
    Check-Bytes $magnitudeOffset ([byte[]](0,1)) 'magnitude'
    Check-Bytes $lckOffset ([byte[]](0,0)) 'LCK'

    [byte[]]$zero = $original.Clone()
    [byte[]]$one = $original.Clone()
    $zero[$magnitudeOffset + 1] = 0
    $zero[$lckOffset + 1] = 20
    $one[$lckOffset + 1] = 20
    $differences = 0
    for ($i = 0; $i -lt $original.Length; $i++) {
        if ($zero[$i] -ne $one[$i]) {
            $differences++
            if ($i -ne $magnitudeOffset + 1) { throw ("Unexpected variant difference at 0x{0:X}." -f $i) }
        }
    }
    if ($differences -ne 1) { throw "Expected one difference between variants; found $differences." }

    [void](New-Item -ItemType Directory -Path $research -Force)
    Add-Type -AssemblyName System.IO.Compression
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $results = [Collections.Generic.List[object]]::new()
    foreach ($value in @(0, 1)) {
        [byte[]]$overlay = if ($value -eq 0) { $zero } else { $one }
        $overlayHash = Get-BytesHash $overlay
        $id = "soul-eater-gate-$value-lck-marker-test"
        $manifest = [ordered]@{
            format = 'hodmod'
            format_version = 1
            id = $id
            version = 1
            title = "Temporary Soul Eater Gate $value LCK Marker Test"
            summary = "Experimental Soul Eater magnitude $value; +20 LCK activation marker. Use only one gate test."
            needs = @('file-overlay')
            online = 'local-only'
            backup = @('saves')
            warning = 'Experimental. Back up saves manually, test offline with a disposable save, and disable after testing.'
            overlays = @(
                [ordered]@{
                    id = 'soul-eater-gate-test'
                    target = 'data/player/guardset.dat'
                    file = 'files/guardset.dat'
                    expect_sha256 = $expectedHash.ToLowerInvariant()
                    sha256 = $overlayHash.ToLowerInvariant()
                }
            )
        }
        $json = ConvertTo-Json -InputObject $manifest -Depth 8
        [byte[]]$jsonBytes = [Text.UTF8Encoding]::new($false).GetBytes($json)
        $output = Join-Path $research ("$id-{0}.hodmod" -f [guid]::NewGuid().ToString('N'))
        $stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite)
        $created.Add($output)
        try {
            $zip = [IO.Compression.ZipArchive]::new($stream, [IO.Compression.ZipArchiveMode]::Create, $true)
            try {
                foreach ($entryData in @(
                    @{ Name = 'hodmod.json'; Bytes = $jsonBytes },
                    @{ Name = 'files/guardset.dat'; Bytes = $overlay }
                )) {
                    $entry = $zip.CreateEntry($entryData.Name)
                    $entryStream = $entry.Open()
                    try { $entryStream.Write($entryData.Bytes, 0, $entryData.Bytes.Length) }
                    finally { $entryStream.Dispose() }
                }
            } finally { $zip.Dispose() }
        } finally { $stream.Dispose() }

        # Reopen the actual archive and check both entries byte-for-byte.
        $archive = [IO.Compression.ZipFile]::OpenRead($output)
        try {
            if ($archive.Entries.Count -ne 2) { throw "Unexpected archive entries: $output" }
            foreach ($entryData in @(
                @{ Name = 'hodmod.json'; Bytes = $jsonBytes },
                @{ Name = 'files/guardset.dat'; Bytes = $overlay }
            )) {
                $matches = @($archive.Entries | Where-Object { $_.FullName -ceq $entryData.Name })
                if ($matches.Count -ne 1) { throw "Missing or duplicated archive entry: $($entryData.Name)" }
                $entryStream = $matches[0].Open()
                $buffer = [IO.MemoryStream]::new()
                try {
                    $entryStream.CopyTo($buffer)
                    [byte[]]$actual = $buffer.ToArray()
                    Assert-BytesEqual $actual $entryData.Bytes "Archive entry $($entryData.Name)"
                } finally { $buffer.Dispose(); $entryStream.Dispose() }
            }
        } finally { $archive.Dispose() }
        $results.Add([pscustomobject]@{
            Magnitude = $value
            Path = $output
            OverlayHash = $overlayHash
            PackageHash = (Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash
        })
    }
    $complete = $true
} finally {
    $sha.Dispose()
    if (-not $complete) {
        foreach ($path in $created) { Remove-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue }
    }
}

Write-Host "Original table SHA-256: $originalHash"
foreach ($result in $results) {
    Write-Host "`nMagnitude $($result.Magnitude) package: $($result.Path)"
    Write-Host "Package SHA-256: $($result.PackageHash)"
    Write-Host "Overlay SHA-256: $($result.OverlayHash)"
    Write-Host "Verified archive entries: hodmod.json and files/guardset.dat"
}
Write-Host ("`nMatched tables differ at exactly file offset 0x{0:X}: magnitude 0 versus 1." -f ($magnitudeOffset + 1))
Write-Host ("Both retain selector 10 and set row 82 LCK 0 -> 20 at file offset 0x{0:X}." -f ($lckOffset + 1))
Write-Host 'Packages were created only; no import, loader setting, game file, or save was changed.'
Write-Host 'Test offline with a backed-up disposable save. Enable only one test and disable other guardset overlays.'
Write-Host 'The shared LCK marker verifies a visible row effect, not the exact active magnitude or true drop rates.'

````

## harmonyrecomp/lucky-set/build-soul-eater-magnitude-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param()

$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$base = Join-Path $root 'assets\data\player\guardset.dat'
$research = Join-Path $root 'Research'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$rowStart = 20 + 82 * 78
$magnitudeOffset = $rowStart + 44
$lckOffset = $rowStart + 54

if (-not (Test-Path -LiteralPath $base -PathType Leaf)) {
    throw "Base table not found: $base. Run from the game root."
}
[byte[]]$original = [IO.File]::ReadAllBytes($base)
$sha = [Security.Cryptography.SHA256]::Create()
try {
    $originalHash = ([BitConverter]::ToString($sha.ComputeHash($original))).Replace('-', '')
    if ($originalHash -ne $expectedHash) { throw "Base table hash mismatch: $originalHash. No mod created." }
    if ($original.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($original, 0, 4) -ne 'GURD') {
        throw 'Unexpected base table format. No mod created.'
    }
    function Check-Bytes([int]$Offset, [byte[]]$Expected, [string]$Label) {
        for ($i = 0; $i -lt $Expected.Length; $i++) {
            if ($original[$Offset + $i] -ne $Expected[$i]) {
                throw "Unexpected $Label at file offset 0x$('{0:X}' -f ($Offset + $i)). No mod created."
            }
        }
    }
    Check-Bytes $rowStart ([byte[]](0,0,0,91,0,0,0,91)) 'name/description words'
    Check-Bytes ($rowStart + 12) ([byte[]](0,5,0,10,0,0,0,1)) 'category, selector and mask'
    Check-Bytes $magnitudeOffset ([byte[]](0,1)) 'magnitude'
    Check-Bytes $lckOffset ([byte[]](0,0)) 'LCK'
    [byte[]]$modified = $original.Clone()
    $modified[$magnitudeOffset + 1] = 20
    $differences = 0
    for ($i = 0; $i -lt $original.Length; $i++) {
        if ($original[$i] -ne $modified[$i]) { $differences++ }
    }
    if ($differences -ne 1) { throw "Expected exactly one changed byte, found $differences. No mod created." }
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($modified))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'soul-eater-magnitude-20-test'
    version = 1
    title = 'Temporary Soul Eater Magnitude 20 Test'
    summary = 'Experimental Soul Eater Ring magnitude 1 to 20; LCK unchanged.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental. Back up saves manually, test offline with a disposable save, and disable after testing.'
    overlays = @(
        [ordered]@{
            id = 'soul-eater-magnitude-test'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
[void](New-Item -ItemType Directory -Path $research -Force)
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$output = Join-Path $research ('soul-eater-magnitude-20-test-{0}.hodmod' -f [guid]::NewGuid().ToString('N'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite)
$complete = $false
try {
    $zip = [IO.Compression.ZipArchive]::new($stream, [IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        $entry = $zip.CreateEntry('hodmod.json')
        $entryStream = $entry.Open()
        try {
            $jsonBytes = [Text.UTF8Encoding]::new($false).GetBytes($json)
            $entryStream.Write($jsonBytes, 0, $jsonBytes.Length)
        } finally { $entryStream.Dispose() }
        $entry = $zip.CreateEntry('files/guardset.dat')
        $entryStream = $entry.Open()
        try { $entryStream.Write($modified, 0, $modified.Length) }
        finally { $entryStream.Dispose() }
    } finally { $zip.Dispose() }
    $complete = $true
} finally {
    $stream.Dispose()
    if (-not $complete) { Remove-Item -LiteralPath $output -Force -ErrorAction SilentlyContinue }
}
Write-Host "Created: $output"
Write-Host "Original SHA-256: $originalHash"
Write-Host "Overlay SHA-256:  $modifiedHash"
Write-Host ("Changed exactly one byte at file offset 0x{0:X}: row 82 magnitude 1 -> 20; LCK remains 0." -f ($magnitudeOffset + 1))
Write-Host 'Base table and loader settings were not changed. Effect behavior and loader activation remain unverified.'
Write-Host 'Back up saves, test offline with a disposable save, and disable every other guardset overlay including the row-identification test.'

````

## harmonyrecomp/lucky-set/build-soul-eater-row-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param()

$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$base = Join-Path $root 'assets\data\player\guardset.dat'
$research = Join-Path $root 'Research'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$ordinal = 82
$rowStart = 20 + $ordinal * 78
$lckOffset = $rowStart + 54

if (-not (Test-Path -LiteralPath $base -PathType Leaf)) {
    throw "Base table not found: $base. Run from the game root."
}
[byte[]]$original = [IO.File]::ReadAllBytes($base)
$sha = [Security.Cryptography.SHA256]::Create()
try {
    $originalHash = ([BitConverter]::ToString($sha.ComputeHash($original))).Replace('-', '')
    if ($originalHash -ne $expectedHash) { throw "Base table hash mismatch: $originalHash. No mod created." }
    if ($original.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($original, 0, 4) -ne 'GURD') {
        throw 'Unexpected base table format. No mod created.'
    }
    function Check-Bytes([int]$Offset, [byte[]]$Expected, [string]$Label) {
        for ($i = 0; $i -lt $Expected.Length; $i++) {
            if ($original[$Offset + $i] -ne $Expected[$i]) {
                throw "Unexpected $Label at offset 0x$('{0:X}' -f ($Offset + $i)). No mod created."
            }
        }
    }
    # Fingerprint only; row identity remains unproven until the preview test.
    Check-Bytes $rowStart ([byte[]](0,0,0,91,0,0,0,91)) 'name/description words'
    Check-Bytes ($rowStart + 12) ([byte[]](0,5,0,10,0,0,0,1)) 'category, selector and mask'
    Check-Bytes ($rowStart + 44) ([byte[]](0,1)) 'magnitude'
    Check-Bytes $lckOffset ([byte[]](0,0)) 'candidate LCK'
    [byte[]]$modified = $original.Clone()
    $modified[$lckOffset + 1] = 20
    $differences = 0
    for ($i = 0; $i -lt $original.Length; $i++) {
        if ($original[$i] -ne $modified[$i]) { $differences++ }
    }
    if ($differences -ne 1) { throw "Expected one changed byte, found $differences. No mod created." }
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($modified))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'soul-eater-row-identification-test'
    version = 1
    title = 'Temporary Soul Eater Row Identification Test'
    summary = 'Candidate row 82 only: temporary +20 LCK preview test. Identity is unconfirmed.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental. Back up saves manually, test offline, and disable after the preview. Do not use a valuable save.'
    overlays = @(
        [ordered]@{
            id = 'candidate-soul-eater-row-test'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
[void](New-Item -ItemType Directory -Path $research -Force)
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$output = Join-Path $research ('soul-eater-row-82-test-{0}.hodmod' -f [guid]::NewGuid().ToString('N'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite)
$complete = $false
try {
    $zip = [IO.Compression.ZipArchive]::new($stream, [IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        $entry = $zip.CreateEntry('hodmod.json')
        $entryStream = $entry.Open()
        try {
            $jsonBytes = [Text.UTF8Encoding]::new($false).GetBytes($json)
            $entryStream.Write($jsonBytes, 0, $jsonBytes.Length)
        } finally { $entryStream.Dispose() }
        $entry = $zip.CreateEntry('files/guardset.dat')
        $entryStream = $entry.Open()
        try { $entryStream.Write($modified, 0, $modified.Length) }
        finally { $entryStream.Dispose() }
    } finally { $zip.Dispose() }
    $complete = $true
} finally {
    $stream.Dispose()
    if (-not $complete) { Remove-Item -LiteralPath $output -Force -ErrorAction SilentlyContinue }
}
Write-Host "Created: $output"
Write-Host "Original SHA-256: $originalHash"
Write-Host "Overlay SHA-256:  $modifiedHash"
Write-Host ("Changed exactly one byte at file offset 0x{0:X}, candidate LCK 0 -> 20." -f ($lckOffset + 1))
Write-Host 'No original files or loader settings were changed. Row identity and loader behavior remain unverified.'
Write-Host 'Back up saves; test offline with conflicting guardset overlays disabled; inspect Soma Soul Eater Ring preview only.'

````

## harmonyrecomp/lucky-set/build-surcoat-price-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [Parameter(Mandatory = $true)]
    [string]$GuardFile
)

$ErrorActionPreference = 'Stop'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$inputPath = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
[byte[]]$bytes = [System.IO.File]::ReadAllBytes($inputPath)
$sha = [System.Security.Cryptography.SHA256]::Create()
try {
    $actualHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
    if ($actualHash -ne $expectedHash) {
        throw "Unexpected guardset.dat SHA-256: $actualHash. No mod written."
    }
    if ($bytes.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') {
        throw 'Unexpected table format. No mod written.'
    }

    # Candidate Surcoat: ordinal 195; +0x46..+0x49 = 00 00 18 38 (6200).
    # Change only the final two bytes to 04 D2 (1234), preserving the upper word.
    # This tests the number whether the field is a u16 at +0x48 or u32 at +0x46;
    # it does not establish the field's width or the item's shop eligibility rules.
    $offset = 0x10 + 195 * 0x4E + 0x46
    if ($bytes[$offset] -ne 0 -or $bytes[$offset + 1] -ne 0 -or
        $bytes[$offset + 2] -ne 0x18 -or $bytes[$offset + 3] -ne 0x38) {
        throw 'Expected candidate price bytes 00 00 18 38 not found. No mod written.'
    }
    $bytes[$offset + 2] = 0x04
    $bytes[$offset + 3] = 0xD2
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'surcoat-price-test'
    version = 1
    title = 'Temporary Surcoat Shop Price Test'
    summary = 'Experimental whole-file armor overlay; checks the Surcoat shop price. Disable after testing.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental test. Back up saves manually, play offline and disable after testing.'
    overlays = @(
        [ordered]@{
            id = 'surcoat-price-test'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
$output = Join-Path (Get-Location).ProviderPath 'surcoat-price-test.hodmod'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$stream = [System.IO.File]::Open($output, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::ReadWrite)
$complete = $false
try {
    $zip = [System.IO.Compression.ZipArchive]::new($stream, [System.IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        $entry = $zip.CreateEntry('hodmod.json')
        $entryStream = $entry.Open()
        try {
            $jsonBytes = [System.Text.UTF8Encoding]::new($false).GetBytes($json)
            $entryStream.Write($jsonBytes, 0, $jsonBytes.Length)
        } finally { $entryStream.Dispose() }
        $entry = $zip.CreateEntry('files/guardset.dat')
        $entryStream = $entry.Open()
        try { $entryStream.Write($bytes, 0, $bytes.Length) }
        finally { $entryStream.Dispose() }
    } finally { $zip.Dispose() }
    $complete = $true
} finally {
    $stream.Dispose()
    if (-not $complete) { Remove-Item -LiteralPath $output -Force -ErrorAction SilentlyContinue }
}
Write-Host "Created: $output"
Write-Host 'Original guardset.dat was read only. This mod has not been loader-tested.'
Write-Host 'Back up saves, play offline, and compare Surcoat in the Chest shop: 6200 -> 1234.'
Write-Host 'This whole-file overlay conflicts with other guardset overlays; disable it after testing.'

````

## harmonyrecomp/lucky-set/build-three7s-availability-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [Parameter(Mandatory = $true)]
    [string]$GuardFile
)

$ErrorActionPreference = 'Stop'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$inputPath = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
[byte[]]$bytes = [System.IO.File]::ReadAllBytes($inputPath)
$sha = [System.Security.Cryptography.SHA256]::Create()
try {
    $actualHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
    if ($actualHash -ne $expectedHash) {
        throw "Unexpected guardset.dat SHA-256: $actualHash. No mod written. Disable overlays and check loader state."
    }
    if ($bytes.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') {
        throw 'Unexpected table format. No mod written.'
    }

    # Competing interpretation: 20-byte header followed by 78-byte records.
    # Old 16-byte-header interpretation treats availability as the first word
    # of the next row. Runtime alignment and field meaning are not yet proven.
    $row = 0x14 + 140 * 0x4E
    $price = $row + 66
    $availability = $row + 74
    if ($price -ne 0x2AFE -or $availability -ne 0x2B06) {
        throw 'Unexpected calculated offsets. No mod written.'
    }
    if ($bytes[$price] -ne 0 -or $bytes[$price + 1] -ne 0 -or
        $bytes[$price + 2] -ne 0 -or $bytes[$price + 3] -ne 0 -or
        $bytes[$availability] -ne 0 -or $bytes[$availability + 1] -ne 0) {
        throw 'Expected original Three 7s price or candidate bytes not found. No mod written.'
    }
    $bytes[$price + 2] = 0x04
    $bytes[$price + 3] = 0xD2
    $bytes[$availability + 1] = 0x01
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'three7s-availability-test'
    version = 1
    title = 'Temporary Three 7s Availability Test'
    summary = 'Experimental whole-file overlay testing a candidate availability value and price.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental test. Back up saves manually, play offline, and disable after testing.'
    overlays = @(
        [ordered]@{
            id = 'three7s-availability'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
$outputDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir 'three7s-availability-test.hodmod'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$stream = [System.IO.File]::Open($output, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::ReadWrite)
$complete = $false
try {
    $zip = [System.IO.Compression.ZipArchive]::new($stream, [System.IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        $entry = $zip.CreateEntry('hodmod.json')
        $entryStream = $entry.Open()
        try {
            $jsonBytes = [System.Text.UTF8Encoding]::new($false).GetBytes($json)
            $entryStream.Write($jsonBytes, 0, $jsonBytes.Length)
        } finally { $entryStream.Dispose() }
        $entry = $zip.CreateEntry('files/guardset.dat')
        $entryStream = $entry.Open()
        try { $entryStream.Write($bytes, 0, $bytes.Length) }
        finally { $entryStream.Dispose() }
    } finally { $zip.Dispose() }
    $complete = $true
} finally {
    $stream.Dispose()
    if (-not $complete) { Remove-Item -LiteralPath $output -Force -ErrorAction SilentlyContinue }
}
Write-Host "Created: $output"
Write-Host 'Input guardset.dat was read only; this test has not been loader-tested.'
Write-Host 'Candidate bytes: 0x2AFE = 00 00 04 D2; 0x2B06 = 00 01.'
Write-Host 'Back up saves, play offline, and compare the same character and complete Chest list.'
Write-Host 'Whole-file overlay: disable other test overlays; armor mods including Nathan may conflict.'
Write-Host 'Disable this test after use and check the installed guardset.dat hash again.'

````

## harmonyrecomp/lucky-set/build-three7s-field-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [Parameter(Mandatory = $true)]
    [string]$GuardFile
)

$ErrorActionPreference = 'Stop'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$inputPath = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
[byte[]]$bytes = [System.IO.File]::ReadAllBytes($inputPath)
$sha = [System.Security.Cryptography.SHA256]::Create()
try {
    $actualHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
    if ($actualHash -ne $expectedHash) { throw "Unexpected guardset.dat SHA-256: $actualHash. No mod written." }
    if ($bytes.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') {
        throw 'Unexpected table format. No mod written.'
    }
    # Record ordinal 140, field +0x3A: change big-endian 7 to 27 in the in-memory copy only.
    $offset = 0x10 + 140 * 0x4E + 0x3A
    if ($bytes[$offset] -ne 0 -or $bytes[$offset + 1] -ne 7) {
        throw 'Expected field value 0007 not found. No mod written.'
    }
    $bytes[$offset + 1] = 27
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'three7s-field-test'
    version = 1
    title = 'Temporary Three 7s Field Test'
    summary = 'Experimental single-field equipment test. Disable after observing the stat preview.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental test. Back up your save manually and play offline. Disable the mod after testing.'
    overlays = @(
        [ordered]@{
            id = 'guard-field-test'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
$output = Join-Path (Get-Location).ProviderPath 'three7s-field-test.hodmod'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$stream = [System.IO.File]::Open($output, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::ReadWrite)
$complete = $false
try {
    $zip = [System.IO.Compression.ZipArchive]::new($stream, [System.IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        $entry = $zip.CreateEntry('hodmod.json')
        $entryStream = $entry.Open()
        try {
            $jsonBytes = [System.Text.UTF8Encoding]::new($false).GetBytes($json)
            $entryStream.Write($jsonBytes, 0, $jsonBytes.Length)
        } finally { $entryStream.Dispose() }
        $entry = $zip.CreateEntry('files/guardset.dat')
        $entryStream = $entry.Open()
        try { $entryStream.Write($bytes, 0, $bytes.Length) }
        finally { $entryStream.Dispose() }
    } finally { $zip.Dispose() }
    $complete = $true
} finally {
    $stream.Dispose()
    if (-not $complete) { Remove-Item -LiteralPath $output -Force -ErrorAction SilentlyContinue }
}
Write-Host "Created: $output"
Write-Host 'Original guardset.dat was read only. This mod has not been loader-tested.'
Write-Host 'Back up your save; enable only this test mod and compare the Three 7s stat preview offline.'

````

## harmonyrecomp/lucky-set/build-three7s-shop-field-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [Parameter(Mandatory = $true)]
    [string]$GuardFile
)

$ErrorActionPreference = 'Stop'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$inputPath = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
[byte[]]$bytes = [System.IO.File]::ReadAllBytes($inputPath)
$sha = [System.Security.Cryptography.SHA256]::Create()
try {
    $actualHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
    if ($actualHash -ne $expectedHash) {
        throw "Unexpected guardset.dat SHA-256: $actualHash. No mod written. Disable overlays and check loader state."
    }
    if ($bytes.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') {
        throw 'Unexpected table format. No mod written.'
    }

    # Three 7s ordinal 140: same price as the previous shop test, plus
    # one unclassified 16-bit word changed from 4 to the Surcoat value 2.
    # The word's meaning is unknown; this does not establish a shop flag.
    $row = 0x10 + 140 * 0x4E
    $price = $row + 0x46
    $field = $row + 0x4C
    if ($bytes[$price] -ne 0 -or $bytes[$price + 1] -ne 0 -or
        $bytes[$price + 2] -ne 0 -or $bytes[$price + 3] -ne 0 -or
        $bytes[$field] -ne 0 -or $bytes[$field + 1] -ne 4) {
        throw 'Expected original Three 7s price or candidate field not found. No mod written.'
    }
    $bytes[$price + 2] = 0x04
    $bytes[$price + 3] = 0xD2
    $bytes[$field + 1] = 0x02
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'three7s-shop-field-test'
    version = 1
    title = 'Temporary Three 7s Shop Field Test'
    summary = 'Experimental whole-file overlay testing an unknown armor field and price.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental test. Back up saves manually, play offline, and disable after testing.'
    overlays = @(
        [ordered]@{
            id = 'three7s-shop-field'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
$outputDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir 'three7s-shop-field-test.hodmod'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$stream = [System.IO.File]::Open($output, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::ReadWrite)
$complete = $false
try {
    $zip = [System.IO.Compression.ZipArchive]::new($stream, [System.IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        $entry = $zip.CreateEntry('hodmod.json')
        $entryStream = $entry.Open()
        try {
            $jsonBytes = [System.Text.UTF8Encoding]::new($false).GetBytes($json)
            $entryStream.Write($jsonBytes, 0, $jsonBytes.Length)
        } finally { $entryStream.Dispose() }
        $entry = $zip.CreateEntry('files/guardset.dat')
        $entryStream = $entry.Open()
        try { $entryStream.Write($bytes, 0, $bytes.Length) }
        finally { $entryStream.Dispose() }
    } finally { $zip.Dispose() }
    $complete = $true
} finally {
    $stream.Dispose()
    if (-not $complete) { Remove-Item -LiteralPath $output -Force -ErrorAction SilentlyContinue }
}
Write-Host "Created: $output"
Write-Host 'Input guardset.dat was read only; this test has not been loader-tested.'
Write-Host 'Back up saves and play offline. Compare the complete Chest shop under the same conditions.'
Write-Host 'Whole-file overlay: disable other test overlays; armor mods including Nathan may conflict.'
Write-Host 'Disable this test after use and check the installed guardset.dat hash again.'

````

## harmonyrecomp/lucky-set/build-three7s-shop-test.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [Parameter(Mandatory = $true)]
    [string]$GuardFile
)

$ErrorActionPreference = 'Stop'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$inputPath = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
[byte[]]$bytes = [System.IO.File]::ReadAllBytes($inputPath)
$sha = [System.Security.Cryptography.SHA256]::Create()
try {
    $actualHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
    if ($actualHash -ne $expectedHash) {
        throw "Unexpected guardset.dat SHA-256: $actualHash. No mod written. Disable test overlays and check loader state."
    }
    if ($bytes.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') {
        throw 'Unexpected table format. No mod written.'
    }

    # Three 7s, ordinal 140: original candidate price bytes +0x46..+0x49
    # are 00 00 00 00. Set only +0x48..+0x49 to 04 D2 (1234).
    # The width and shop-eligibility rules are still unverified.
    $offset = 0x10 + 140 * 0x4E + 0x46
    if ($bytes[$offset] -ne 0 -or $bytes[$offset + 1] -ne 0 -or
        $bytes[$offset + 2] -ne 0 -or $bytes[$offset + 3] -ne 0) {
        throw 'Expected Three 7s candidate price bytes 00 00 00 00 not found. No mod written.'
    }
    $bytes[$offset + 2] = 0x04
    $bytes[$offset + 3] = 0xD2
    $modifiedHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-', '')
} finally { $sha.Dispose() }

$manifest = [ordered]@{
    format = 'hodmod'
    format_version = 1
    id = 'three7s-shop-test'
    version = 1
    title = 'Temporary Three 7s Shop Test'
    summary = 'Experimental whole-file armor overlay; tests whether a price makes Three 7s appear in the shop.'
    needs = @('file-overlay')
    online = 'local-only'
    backup = @('saves')
    warning = 'Experimental test. Back up saves manually, play offline, and disable after testing.'
    overlays = @(
        [ordered]@{
            id = 'three7s-shop-price'
            target = 'data/player/guardset.dat'
            file = 'files/guardset.dat'
            expect_sha256 = $expectedHash.ToLowerInvariant()
            sha256 = $modifiedHash.ToLowerInvariant()
        }
    )
}
$json = ConvertTo-Json -InputObject $manifest -Depth 8
$output = Join-Path (Get-Location).ProviderPath 'three7s-shop-test.hodmod'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$stream = [System.IO.File]::Open($output, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::ReadWrite)
$complete = $false
try {
    $zip = [System.IO.Compression.ZipArchive]::new($stream, [System.IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        $entry = $zip.CreateEntry('hodmod.json')
        $entryStream = $entry.Open()
        try {
            $jsonBytes = [System.Text.UTF8Encoding]::new($false).GetBytes($json)
            $entryStream.Write($jsonBytes, 0, $jsonBytes.Length)
        } finally { $entryStream.Dispose() }
        $entry = $zip.CreateEntry('files/guardset.dat')
        $entryStream = $entry.Open()
        try { $entryStream.Write($bytes, 0, $bytes.Length) }
        finally { $entryStream.Dispose() }
    } finally { $zip.Dispose() }
    $complete = $true
} finally {
    $stream.Dispose()
    if (-not $complete) { Remove-Item -LiteralPath $output -Force -ErrorAction SilentlyContinue }
}
Write-Host "Created: $output"
Write-Host 'Input guardset.dat was read only. This mod has not been loader-tested.'
Write-Host 'Back up saves and play offline. Compare the full Chest shop list before and after enabling.'
Write-Host 'Whole-file overlay: disable other test overlays; it may conflict with other armor mods.'
Write-Host 'Disable this test after use and check the installed guardset.dat hash again.'

````

## harmonyrecomp/lucky-set/derive-rex-drop-constants-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Generate only. This does not compile a builder or initialize or run Rex.
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$original = Join-Path $research 'probe-rex-soma-slot-derived-02a79b9f7d384a9289b19978a0f2bdf5.ps1'
$expected = 'BE6023AB2A619A46617C4BEDA1A7AEABC340F17A222193CBDC177DDF5992063B'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) { throw "Source builder not found: $original" }
$before = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
if ($before -ne $expected) { throw "Source builder hash mismatch: $before; no output written." }
$text = [IO.File]::ReadAllText($original)
$after = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
if ($after -ne $before) { throw 'Source builder changed during read; no output written.' }
Write-Host "Source builder SHA-256: $before"

$headers = @(
    @{ Path = 'rex\system\xmemory.h'; Hash = '20367797CE4FDA5D56DB313E90E7969C6A178838BCE7877CE0202A56977E3A3D' },
    @{ Path = 'rex\memory\utils.h'; Hash = 'DF4E2331FD7631D6FC6FBEC68F7444B9F7B9C298C0B79671015F805ADF1359A5' },
    @{ Path = 'rex\system\user_module.h'; Hash = '5CD8B09A4F08AE946D22758F5436467BACE47EA2EECF7DEE69D4C28FE0B33CDA' },
    @{ Path = 'rex\system\xmodule.h'; Hash = '67EA80DC7EAC97D971888F215C7A7591EE4E5A8F9517BF7CC2BBD75E3B997C33' }
)
foreach ($header in $headers) {
    $path = Join-Path (Join-Path $root '.setup\package\sdk\include') $header.Path
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Required header not found: $path" }
    $actual = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    Write-Host "Header SHA-256 $actual : $path"
    if ($actual -ne $header.Hash) { throw "Header hash mismatch; no output written: $path" }
}

function Replace-Once([string]$source, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($source, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected one $label anchor, found $count; no output written." }
    return $source.Replace($old, $new)
}

$text = Replace-Once $text "'rex-soma-slot-'" "'rex-drop-constants-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-soma-slot-probe'" "-Value 'rex-drop-constants-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-soma-slot-probe"' 'marker != "rex-drop-constants-probe"' 'marker validation'
$text = Replace-Once $text 'static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor) {' 'static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor, std::uint32_t slot) {' 'inspection signature'
$text = Replace-Once $text '    constexpr std::uint32_t slot = 0x83092F9C;' '    // Guest address supplied by the bounded caller below.' 'fixed address'
$text = Replace-Once $text '    constexpr std::uint64_t end = std::uint64_t(slot) + 4;' '    const std::uint64_t end = std::uint64_t(slot) + 4;' 'range end'

$old = '                inspected = InspectCandidate(runtime, module->processor_module());'
$new = @'
                // The addresses below are in the main executable, not Soma.
                // Retain the reference until the bounded reads are complete.
                auto mainImage = kernel->GetExecutableModule();
                if (!mainImage || !mainImage->processor_module()) {
                    std::cerr << "Main executable or processor module unavailable; no read.\n";
                    inspected = false;
                } else {
                    auto* mainProcessor = mainImage->processor_module();
                    inspected = true;
                    constexpr std::uint32_t table = 0x821D4878;
                    for (std::uint32_t i = 0; i <= 16; ++i) {
                        std::cout << "Identifier boundary index " << i << '\n';
                        if (!InspectCandidate(runtime, mainProcessor, table + 4 * i)) {
                            inspected = false;
                            break;
                        }
                    }
                    const std::uint32_t constants[] = {0x821D8700, 0x821C67C8};
                    for (const auto address : constants) {
                        if (!inspected) break;
                        std::cout << "Threshold constant guest address: 0x"
                                  << std::hex << address << std::dec << '\n';
                        if (!InspectCandidate(runtime, mainProcessor, address)) inspected = false;
                    }
                }
'@
$text = Replace-Once $text $old $new 'inspection call'

$destination = Join-Path $research ('probe-rex-drop-constants-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-drop-constants', 'GetExecutableModule\(', 'mainImage->processor_module', '0x821D4878', 'i <= 16', '0x821D8700', '0x821C67C8', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'Generate-only: no build, Rex initialization, or probe execution was performed.'
Write-Host 'Do not build or execute the generated script yet; share this output for review.'

````

## harmonyrecomp/lucky-set/derive-rex-equipment-slot-map-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Generate only: do not build, launch, initialize Rex, or load modules.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$source = Join-Path $research 'probe-rex-index10-name-derived-d61aea51763a4543ab46f55b7893389c.ps1'
$expected = '41B52E87F7E323AD1310D5910B82BBE2056FF26DF6F97ADF1341A72AED910899'
if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw "Source builder not found: $source" }
$before = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($before -ne $expected) { throw "Source builder hash mismatch: $before; no output written." }
$text = [IO.File]::ReadAllText($source)
$after = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($after -ne $before) { throw 'Source builder changed during read; no output written.' }
Write-Host "Source builder SHA-256: $before"

function Replace-Once([string]$value, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($value, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected one $label anchor; found $count. No output written." }
    return $value.Replace($old, $new)
}

$text = Replace-Once $text "'rex-index10-name-'" "'rex-equipment-slot-map-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-index10-name-probe'" "-Value 'rex-equipment-slot-map-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-index10-name-probe"' 'marker != "rex-equipment-slot-map-probe"' 'marker validation'
$text = Replace-Once $text 'constexpr std::uint32_t table = 0x821E9960;' 'constexpr std::uint32_t table = 0x821CA4F0;' 'guest table address'
$text = Replace-Once $text 'i < 16' 'i < 15' 'table word count'
$text = Replace-Once $text 'Name-region word index ' 'Equipment slot-map word index ' 'table label'

# Remove the original unrelated auxiliary-word loop, preserving the 15-word loop.
$pattern = '(?m)^[ \t]*const std::uint32_t constants\[\] = \{0x821CA130, 0x821CA134, 0x821CA138, 0x821CA13C\};\r?\n[ \t]*for \(const auto address : constants\) \{\r?\n[ \t]*if \(!inspected\) break;\r?\n[ \t]*std::cout << "Auxiliary word guest address: 0x"\r?\n[ \t]*<< std::hex << address << std::dec << ''\\n'';\r?\n[ \t]*if \(!InspectCandidate\(runtime, mainProcessor, address\)\) inspected = false;\r?\n[ \t]*\}\r?\n'
$matches = [regex]::Matches($text, $pattern)
if ($matches.Count -ne 1) { throw "Expected one auxiliary loop; found $($matches.Count). No output written." }
$text = ([regex]::new($pattern)).Replace($text, '', 1)

$destination = Join-Path $research ('probe-rex-equipment-slot-map-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-equipment-slot-map', 'GetExecutableModule\(', 'mainImage->processor_module', '0x821CA4F0', 'i < 15', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'If later built and run: inspect 15 four-byte main-image guest words at 0x821CA4F0-0x821CA52B inclusive, subject to image and readability checks.'
Write-Host 'Generate-only: no build, Rex initialization, module loading, or probe execution was performed.'
Write-Host 'Do not build or run the generated script yet; share this output for review.'

````

## harmonyrecomp/lucky-set/derive-rex-index10-equipment-constants-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Generate only. This does not build, initialize Rex, load modules, or run a probe.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$source = Join-Path $research 'probe-rex-index10-name-derived-d61aea51763a4543ab46f55b7893389c.ps1'
$expected = '41B52E87F7E323AD1310D5910B82BBE2056FF26DF6F97ADF1341A72AED910899'
if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw "Source builder not found: $source" }
$before = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($before -ne $expected) { throw "Source builder hash mismatch: $before; no output written." }
$text = [IO.File]::ReadAllText($source)
$after = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($after -ne $before) { throw 'Source builder changed during read; no output written.' }
Write-Host "Source builder SHA-256: $before"

function Replace-Once([string]$value, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($value, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected one $label anchor; found $count. No output written." }
    return $value.Replace($old, $new)
}

$text = Replace-Once $text "'rex-index10-name-'" "'rex-index10-equipment-constants-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-index10-name-probe'" "-Value 'rex-index10-equipment-constants-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-index10-name-probe"' 'marker != "rex-index10-equipment-constants-probe"' 'marker validation'
$text = Replace-Once $text 'constexpr std::uint32_t table = 0x821E9960;' 'constexpr std::uint32_t table = 0x82102FDC;' 'fixed-addend address'
$text = Replace-Once $text 'i < 16' 'i < 1' 'fixed-addend word count'
$text = Replace-Once $text 'Name-region word index ' 'Fixed-addend word index ' 'fixed-addend label'
$text = Replace-Once $text 'const std::uint32_t constants[] = {0x821CA130, 0x821CA134, 0x821CA138, 0x821CA13C};' 'const std::uint32_t constants[] = {0x821030C4};' 'magnitude-gate address'
$text = Replace-Once $text 'Auxiliary word guest address: 0x' 'Magnitude-gate word guest address: 0x' 'magnitude-gate label'

$destination = Join-Path $research ('probe-rex-index10-equipment-constants-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-index10-equipment-constants', 'GetExecutableModule\(', 'mainImage->processor_module', '0x82102FDC', 'i < 1', '0x821030C4', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'Target if later built and run: two four-byte guest-image words, fixed addend 0x82102FDC and magnitude-gate comparison 0x821030C4.'
Write-Host 'Generate-only: no build, Rex initialization, module loading, or probe execution was performed.'
Write-Host 'Do not build or run the generated script yet; share this output for review.'

````

## harmonyrecomp/lucky-set/derive-rex-index10-name-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Generate only: do not compile, initialize Rex, load modules, or run a probe.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$source = Join-Path $research 'probe-rex-drop-constants-derived-038ebdae082a4bc1afb75b9e9872088b.ps1'
$expected = '856D4BBFDC07581E5384B90972D00C7DAE52872A6FF7A4312CFCD80919F9A61A'
if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw "Source builder not found: $source" }
$before = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($before -ne $expected) { throw "Source builder hash mismatch: $before; no output written." }
$text = [IO.File]::ReadAllText($source)
$after = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($after -ne $before) { throw 'Source builder changed during read; no output written.' }
Write-Host "Source builder SHA-256: $before"

function Replace-Once([string]$value, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($value, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected one $label anchor; found $count. No output written." }
    return $value.Replace($old, $new)
}

$text = Replace-Once $text "'rex-drop-constants-'" "'rex-index10-name-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-drop-constants-probe'" "-Value 'rex-index10-name-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-drop-constants-probe"' 'marker != "rex-index10-name-probe"' 'marker validation'
$text = Replace-Once $text 'constexpr std::uint32_t table = 0x821D4878;' 'constexpr std::uint32_t table = 0x821E9960;' 'guest region start'
$text = Replace-Once $text 'i <= 16' 'i < 16' 'region word count'
$text = Replace-Once $text 'Identifier boundary index ' 'Name-region word index ' 'region output label'
$text = Replace-Once $text 'const std::uint32_t constants[] = {0x821D8700, 0x821C67C8};' 'const std::uint32_t constants[] = {0x821CA130, 0x821CA134, 0x821CA138, 0x821CA13C};' 'auxiliary words'
$text = Replace-Once $text 'Threshold constant guest address: 0x' 'Auxiliary word guest address: 0x' 'auxiliary output label'

$destination = Join-Path $research ('probe-rex-index10-name-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-index10-name', 'GetExecutableModule\(', 'mainImage->processor_module', '0x821E9960', 'i < 16', '0x821CA130', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'Target: 16 four-byte words at 0x821E9960-0x821E999F and four at 0x821CA130-0x821CA13F, if later built and run.'
Write-Host 'Generate-only: no build, Rex initialization, module loading, or probe execution was performed.'
Write-Host 'Do not build or execute the generated script yet; share this output for review.'

````

## harmonyrecomp/lucky-set/derive-rex-main-soma-device-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. Generate a NEW build-only script under Research.
# This script does not compile, run the probe, or initialize Rex.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$original = Join-Path $research 'probe-rex-main-soma-relative-derived-8548ac4809f14a8399c80ff837442437.ps1'
$expected = '9BD6A83DFEC0BFD947F0CD357F858398BAEA4BECD2A4E621A454AC30C825BF27'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) {
    throw "Relative-path builder not found: $original"
}
$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Source builder SHA-256: $hash"
if ($hash -ne $expected) { throw 'Source hash mismatch; no file was written.' }

function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No file was written." }
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
$text = Replace-Once $text "'rex-main-soma-relative-'" "'rex-main-soma-device-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-main-soma-relative-probe'" "-Value 'rex-main-soma-device-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-main-soma-relative-probe"' 'marker != "rex-main-soma-device-probe"' 'marker validation'
$text = Replace-Once $text '        constexpr auto loadCandidate = "data\\player_dll\\dllSoma.dll";' '        constexpr auto loadCandidate = "game:\\data\\player_dll\\dllSoma.dll";' 'loader path'

$destination = Join-Path $research ('probe-rex-main-soma-device-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [System.Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'constexpr auto candidate', 'constexpr auto loadCandidate', 'ResolvePath\(', 'Requesting LoadUserModule', 'kernel->LoadUserModule\(', 'rex-main-soma-device' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'No build or probe execution was performed. Do not run the generated script yet.'

````

## harmonyrecomp/lucky-set/derive-rex-main-soma-relative-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. This derives a NEW build-only script under Research.
# It does not build or execute the probe or initialize Rex.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$original = Join-Path $research 'probe-rex-main-soma-logging-derived-1dd72ea52f9a4c32a12db1c7b3440d36.ps1'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) {
    throw "Inspected logging-derived builder not found: $original"
}

$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Source builder full SHA-256: $hash"
# Only this prefix was visible in the user's earlier, truncated table output.
# A prefix check is not an independently verified full-file hash.
if (-not $hash.StartsWith('5E1955A448950C', [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Source hash prefix does not match the inspected listing; no file was written.'
}

function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No file was written." }
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
$text = Replace-Once $text "'rex-main-soma-logging-'" "'rex-main-soma-relative-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-main-soma-logging-probe'" "-Value 'rex-main-soma-relative-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-main-soma-logging-probe"' 'marker != "rex-main-soma-relative-probe"' 'marker validation'

$oldCandidate = '        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";'
$newCandidate = @'
        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";
        constexpr auto loadCandidate = "data\\player_dll\\dllSoma.dll";
'@
$text = Replace-Once $text $oldCandidate $newCandidate 'candidate declaration'
$oldOutput = @'
        std::cout << "Requesting LoadUserModule(call_entry=false): " << candidate << '\n';
'@
$newOutput = @'
        std::cout << "Requesting LoadUserModule(call_entry=false): " << loadCandidate << '\n';
'@
$text = Replace-Once $text $oldOutput $newOutput 'load output'
$text = Replace-Once $text 'kernel->LoadUserModule(candidate, false)' 'kernel->LoadUserModule(loadCandidate, false)' 'module load'

$destination = Join-Path $research ('probe-rex-main-soma-relative-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [System.Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'constexpr auto candidate', 'constexpr auto loadCandidate', 'ResolvePath\(', 'Requesting LoadUserModule', 'kernel->LoadUserModule\(', 'rex-main-soma-relative' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'No build or probe execution was performed. Do not run the generated script yet.'

````

## harmonyrecomp/lucky-set/derive-rex-main-soma-wide-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. Generate a NEW build-only script under Research.
# This script does not compile, run a probe, or initialize Rex.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$original = Join-Path $research 'probe-rex-main-soma-device-derived-af7fc36385134560ad008d252907c97b.ps1'
$expected = '23F7E4FD1CAD58CC5BD75196D4C7B365819A425B7877828B6712A5915473C5AF'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) {
    throw "Device-path builder not found: $original"
}
$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Source builder SHA-256: $hash"
if ($hash -ne $expected) { throw 'Source hash mismatch; no file was written.' }

function Require-Once([string]$text, [string]$anchor, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($anchor)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No file was written." }
}
function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    Require-Once $text $old $label
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
# Preserve the tested device-prefixed loader path and independent VFS control.
Require-Once $text '        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";' 'VFS candidate'
Require-Once $text '        constexpr auto loadCandidate = "game:\\data\\player_dll\\dllSoma.dll";' 'device loader candidate'
Require-Once $text 'kernel->LoadUserModule(loadCandidate, false)' 'Soma load call'

$text = Replace-Once $text "'rex-main-soma-device-'" "'rex-main-soma-wide-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-main-soma-device-probe'" "-Value 'rex-main-soma-wide-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-main-soma-device-probe"' 'marker != "rex-main-soma-wide-probe"' 'marker validation'
$text = Replace-Once $text 'int main() {' 'int wmain() {' 'C++ entry point'

$destination = Join-Path $research ('probe-rex-main-soma-wide-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [System.Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'int wmain\(', 'constexpr auto candidate', 'constexpr auto loadCandidate', 'kernel->LoadUserModule\(', 'rex-main-soma-wide', 'clang.*std=' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'No build or probe execution was performed. Do not run the generated script yet.'

````

## harmonyrecomp/lucky-set/derive-rex-menu-slot-map-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Generate only. Does not compile, initialize Rex, load modules or run the probe.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$source = Join-Path $research 'probe-rex-equipment-slot-map-derived-c49739834bd444909e1f93195f0ccf69.ps1'
$expected = '692916D1C68922368732BABD0452B1E2941916A7A6DF457FA512FF03C8B027AD'
if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw "Source builder not found: $source" }
$before = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($before -ne $expected) { throw "Source builder hash mismatch: $before; no output written." }
$text = [IO.File]::ReadAllText($source)
$after = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($after -ne $before) { throw 'Source builder changed during read; no output written.' }
Write-Host "Source builder SHA-256: $before"

function Replace-Once([string]$value, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($value, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected one $label anchor; found $count. No output written." }
    return $value.Replace($old, $new)
}

$text = Replace-Once $text "'rex-equipment-slot-map-'" "'rex-menu-slot-map-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-equipment-slot-map-probe'" "-Value 'rex-menu-slot-map-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-equipment-slot-map-probe"' 'marker != "rex-menu-slot-map-probe"' 'marker validation'
$text = Replace-Once $text 'constexpr std::uint32_t table = 0x821CA4F0;' 'constexpr std::uint32_t table = 0x821D3C80;' 'guest address'
$text = Replace-Once $text 'Equipment slot-map word index ' 'Candidate menu-slot-map word index ' 'word label'
if ([regex]::Matches($text, [regex]::Escape('i < 15')).Count -ne 1) {
    throw 'Expected exactly one 15-word loop. No output written.'
}

$destination = Join-Path $research ('probe-rex-menu-slot-map-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-menu-slot-map', 'GetExecutableModule\(', 'mainImage->processor_module', '0x821D3C80', 'i < 15', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'If later built and run: bounded reads of 15 words at main-image guest 0x821D3C80-0x821D3CBB, subject to image and readability checks.'
Write-Host 'The 15-word range is a research bound, not proof of the table length or caller index range.'
Write-Host 'Generate-only: no build, Rex initialization, module loading or probe execution was performed.'
Write-Host 'Do not build or run the generated script yet; share this output for review.'

````

## harmonyrecomp/lucky-set/derive-rex-record-source-name-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Generate only: do not compile, initialize Rex, load modules or run a probe.
$research = Join-Path (Get-Location).ProviderPath 'Research'
$source = Join-Path $research 'probe-rex-menu-slot-map-derived-f0b4fcd6332c48139a0cfdbdee2aff5e.ps1'
$expected = 'B530A1F30996EFFF3D254A7027566F67E3125B32884263AA4F04DB7B20A07FA4'

if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
    throw "Source builder not found: $source"
}
$path = (Resolve-Path -LiteralPath $source).ProviderPath
$before = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
if ($before -ne $expected) {
    throw "Source builder hash mismatch: $before; no output written."
}
$text = [IO.File]::ReadAllText($path)
$after = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
if ($after -ne $before) { throw 'Source builder changed during read; no output written.' }
Write-Host "Source builder SHA-256 before and after: $after"

function Replace-Once([string]$value, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($value, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected one $label anchor; found $count. No output written." }
    return $value.Replace($old, $new)
}

$text = Replace-Once $text "'rex-menu-slot-map-'" "'rex-record-source-name-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-menu-slot-map-probe'" "-Value 'rex-record-source-name-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-menu-slot-map-probe"' 'marker != "rex-record-source-name-probe"' 'marker validation'
$text = Replace-Once $text 'constexpr std::uint32_t table = 0x821D3C80;' 'constexpr std::uint32_t table = 0x821E9280;' 'guest address'
$text = Replace-Once $text 'Candidate menu-slot-map word index ' 'Candidate record-source-name word index ' 'word label'
if ([regex]::Matches($text, [regex]::Escape('i < 15')).Count -ne 1) {
    throw 'Expected exactly one 15-word loop. No output written.'
}

$destination = Join-Path $research ('probe-rex-record-source-name-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }

Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-record-source-name', 'GetExecutableModule\(', 'mainImage->processor_module', '0x821E9280', 'i < 15', 'ReadProcessMemory\(', 'InspectCandidate\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'If later built and run: 15 guarded four-byte reads at guest 0x821E9280-0x821E92BB, subject to image and readability checks.'
Write-Host 'This bounded region is not proof of a string, its terminator, resource identity or live file resolution.'
Write-Host 'Generate-only: no build, Rex initialization, module loading or probe execution was performed.'
Write-Host 'Do not build or run the generated script yet; share this output for review.'

````

## harmonyrecomp/lucky-set/derive-rex-soma-slot-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. Generate a separate build-only builder in Research.
# This derivation does not compile, initialize Rex, or execute a probe.
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$original = Join-Path $research 'probe-rex-main-soma-wide-derived-afd7effa9631434b9a9b8ac6613b0933.ps1'
$expected = '263A7F0340CA7900168FF3D32C043F4437FA20758877E78AA3E5E8B783CA8360'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) { throw "Source builder not found: $original" }
$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Source builder SHA-256: $hash"
if ($hash -ne $expected) { throw 'Source builder hash mismatch; no file was written.' }

# Check the exact headers inspected in the user's transcript. This does not
# establish binary/header ABI compatibility or verify every dependency.
$headers = @(
    @{ Path = 'rex\system\xmemory.h'; Hash = '20367797CE4FDA5D56DB313E90E7969C6A178838BCE7877CE0202A56977E3A3D' },
    @{ Path = 'rex\memory\utils.h'; Hash = 'DF4E2331FD7631D6FC6FBEC68F7444B9F7B9C298C0B79671015F805ADF1359A5' },
    @{ Path = 'rex\system\user_module.h'; Hash = '5CD8B09A4F08AE946D22758F5436467BACE47EA2EECF7DEE69D4C28FE0B33CDA' },
    @{ Path = 'rex\system\xmodule.h'; Hash = '67EA80DC7EAC97D971888F215C7A7591EE4E5A8F9517BF7CC2BBD75E3B997C33' }
)
foreach ($header in $headers) {
    $path = Join-Path (Join-Path $root '.setup\package\sdk\include') $header.Path
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Required header not found: $path" }
    $actual = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    Write-Host "Header SHA-256 $actual : $path"
    if ($actual -ne $header.Hash) { throw "Header hash mismatch; no file was written: $path" }
}

function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No file was written." }
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
$text = Replace-Once $text "'rex-main-soma-wide-'" "'rex-soma-slot-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-main-soma-wide-probe'" "-Value 'rex-soma-slot-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-main-soma-wide-probe"' 'marker != "rex-soma-slot-probe"' 'marker validation'
$includes = @'
#include <rex/runtime.h>
#include <rex/system/module.h>
#include <rex/system/xmemory.h>
#include <iomanip>
'@
$text = Replace-Once $text '#include <rex/runtime.h>' $includes 'probe includes'

$inspection = @'
// All addresses below are GUEST addresses except the explicit host pointer.
// Checks are snapshots, not a guarantee against concurrent mapping changes.
static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor) {
    constexpr std::uint32_t slot = 0x83092F9C;
    constexpr std::uint64_t end = std::uint64_t(slot) + 4; // exclusive
    auto* memory = runtime.memory();
    if (!processor || !memory) {
        std::cerr << "Slot skipped: processor or memory is null.\n";
        return false;
    }
    const std::uint64_t base = processor->base_address();
    const std::uint64_t imageSize = processor->image_size();
    const std::uint64_t imageEnd = base + imageSize;
    std::cout << "Processor image: base=0x" << std::hex << base
              << " size=0x" << imageSize << " end(exclusive)=0x" << imageEnd
              << "; candidate=0x" << slot << std::dec << '\n';
    if (!imageSize || imageEnd > 0x100000000ULL || std::uint64_t(slot) < base || end > imageEnd) {
        std::cerr << "Slot skipped: four-byte range is outside processor image.\n";
        return false;
    }

    std::uintptr_t firstHost = 0;
    for (std::uint32_t i = 0; i < 4; ++i) {
        const std::uint32_t guest = slot + i;
        auto* heap = memory->LookupHeap(guest);
        if (!heap || guest < heap->heap_base() ||
            std::uint64_t(guest) - heap->heap_base() >= heap->heap_size()) {
            std::cerr << "Slot skipped: guest byte lacks a valid heap.\n";
            return false;
        }
        rex::memory::HeapAllocationInfo info{};
        if (!heap->QueryRegionInfo(guest, &info)) {
            std::cerr << "Slot skipped: guest region query failed.\n";
            return false;
        }
        std::cout << "Guest 0x" << std::hex << guest << " state=0x" << info.state
                  << " protect=0x" << info.protect << std::dec << '\n';
        if (!(info.state & rex::memory::kMemoryAllocationCommit) ||
            !(info.protect & rex::memory::kMemoryProtectRead)) {
            std::cerr << "Slot skipped: guest byte not committed and readable.\n";
            return false;
        }
        // Translate each byte independently; do not assume a region-size query
        // proves that an unaligned four-byte span is fully committed.
        const auto host = reinterpret_cast<std::uintptr_t>(memory->TranslateVirtual(guest));
        if (!host || (i && (firstHost > UINTPTR_MAX - i || host != firstHost + i))) {
            std::cerr << "Slot skipped: host translation null, overflowed, or noncontiguous.\n";
            return false;
        }
        if (!i) firstHost = host;
        MEMORY_BASIC_INFORMATION mbi{};
        if (VirtualQuery(reinterpret_cast<const void*>(host), &mbi, sizeof(mbi)) != sizeof(mbi)) {
            std::cerr << "Slot skipped: VirtualQuery failed, error=" << GetLastError() << '\n';
            return false;
        }
        const auto regionBase = reinterpret_cast<std::uintptr_t>(mbi.BaseAddress);
        const DWORD p = mbi.Protect;
        const DWORD kind = p & 0xFFu;
        const bool readable = kind == PAGE_READONLY || kind == PAGE_READWRITE ||
            kind == PAGE_WRITECOPY || kind == PAGE_EXECUTE_READ ||
            kind == PAGE_EXECUTE_READWRITE || kind == PAGE_EXECUTE_WRITECOPY;
        std::cout << "Host byte " << i << ": state=0x" << std::hex << mbi.State
                  << " protect=0x" << p << std::dec << '\n';
        if (host < regionBase || host - regionBase >= mbi.RegionSize ||
            mbi.State != MEM_COMMIT || (p & PAGE_GUARD) || !readable) {
            std::cerr << "Slot skipped: host mapping not committed and readable.\n";
            return false;
        }
    }

    unsigned char bytes[4]{};
    SIZE_T read = 0;
    if (!ReadProcessMemory(GetCurrentProcess(), reinterpret_cast<const void*>(firstHost),
                           bytes, sizeof(bytes), &read) || read != sizeof(bytes)) {
        std::cerr << "Slot read failed or was partial; bytes=" << read
                  << " error=" << GetLastError() << '\n';
        return false;
    }
    const std::uint32_t value = (std::uint32_t(bytes[0]) << 24) |
        (std::uint32_t(bytes[1]) << 16) | (std::uint32_t(bytes[2]) << 8) |
        std::uint32_t(bytes[3]);
    std::cout << "Slot raw bytes:" << std::hex << std::uppercase << std::setfill('0');
    for (const auto byte : bytes) std::cout << ' ' << std::setw(2) << unsigned(byte);
    std::cout << "; big-endian u32=0x" << std::setw(8) << value
              << std::dec << std::setfill(' ') << '\n';
    std::cout << "Value is an unverified guest word, not a proven call target.\n";
    return true;
}

int wmain() {
'@
$text = Replace-Once $text 'int wmain() {' $inspection 'wide entry point and inspection'
$text = Replace-Once $text '        bool loaded = false;' "        bool loaded = false;`r`n        bool inspected = false;" 'inspection status'
$old = @'
                          << (module->processor_module() ? "non-null" : "null") << '\n';
'@
$new = @'
                          << (module->processor_module() ? "non-null" : "null") << '\n';
                inspected = InspectCandidate(runtime, module->processor_module());
'@
$text = Replace-Once $text $old $new 'inspection call'
$text = Replace-Once $text '        return loaded ? 0 : 16;' '        return !loaded ? 16 : (inspected ? 0 : 17);' 'probe return status'

$destination = Join-Path $research ('probe-rex-soma-slot-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [System.Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-soma-slot', 'int wmain\(', '0x83092F9C', 'QueryRegionInfo\(', 'VirtualQuery\(', 'ReadProcessMemory\(', 'InspectCandidate\(', 'LoadUserModule\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'No build or probe execution was performed. Do not run the generated script yet.'

````

## harmonyrecomp/lucky-set/derive-rex-soma-vtable-range-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. Generate a separate build-only builder in Research.
# This script does not compile, initialize Rex, or execute any probe.
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$original = Join-Path $research 'probe-rex-soma-slot-derived-02a79b9f7d384a9289b19978a0f2bdf5.ps1'
$expected = 'BE6023AB2A619A46617C4BEDA1A7AEABC340F17A222193CBDC177DDF5992063B'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) {
    throw "Source builder not found: $original"
}
$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Source builder SHA-256: $hash"
if ($hash -ne $expected) { throw 'Source builder hash mismatch; no file was written.' }

$headers = @(
    @{ Path = 'rex\system\xmemory.h'; Hash = '20367797CE4FDA5D56DB313E90E7969C6A178838BCE7877CE0202A56977E3A3D' },
    @{ Path = 'rex\memory\utils.h'; Hash = 'DF4E2331FD7631D6FC6FBEC68F7444B9F7B9C298C0B79671015F805ADF1359A5' },
    @{ Path = 'rex\system\user_module.h'; Hash = '5CD8B09A4F08AE946D22758F5436467BACE47EA2EECF7DEE69D4C28FE0B33CDA' },
    @{ Path = 'rex\system\xmodule.h'; Hash = '67EA80DC7EAC97D971888F215C7A7591EE4E5A8F9517BF7CC2BBD75E3B997C33' }
)
foreach ($header in $headers) {
    $path = Join-Path (Join-Path $root '.setup\package\sdk\include') $header.Path
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Required header not found: $path" }
    $actual = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    Write-Host "Header SHA-256 $actual : $path"
    if ($actual -ne $header.Hash) { throw "Header hash mismatch; no file was written: $path" }
}

function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No file was written." }
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
$text = Replace-Once $text "'rex-soma-slot-'" "'rex-soma-vtable-range-'" 'probe folder'
$text = Replace-Once $text "-Value 'rex-soma-slot-probe'" "-Value 'rex-soma-vtable-range-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-soma-slot-probe"' 'marker != "rex-soma-vtable-range-probe"' 'marker validation'
$text = Replace-Once $text 'static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor) {' 'static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor, std::uint32_t slot) {' 'inspection signature'
$text = Replace-Once $text '    constexpr std::uint32_t slot = 0x83092F9C;' '    // Slot is supplied by the bounded loop below.' 'fixed slot declaration'
$text = Replace-Once $text '    constexpr std::uint64_t end = std::uint64_t(slot) + 4;' '    const std::uint64_t end = std::uint64_t(slot) + 4;' 'runtime slot range end'

$old = '                inspected = InspectCandidate(runtime, module->processor_module());'
$new = @'
                // Candidate factory vtable only; not proof of a live receiver.
                constexpr std::uint32_t table = 0x83092E50;
                inspected = true;
                for (std::uint32_t offset = 328; offset <= 400; offset += 4) {
                    std::cout << "Candidate vtable byte offset: " << offset << '\n';
                    if (!InspectCandidate(runtime, module->processor_module(), table + offset)) {
                        inspected = false;
                        break; // Fail closed; do not read later entries.
                    }
                }
'@
$text = Replace-Once $text $old $new 'inspection call'

$destination = Join-Path $research ('probe-rex-soma-vtable-range-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
$bytes = [System.Text.UTF8Encoding]::new($false).GetBytes($text)
$stream = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
Write-Host "Generated build-only script: $destination"
Write-Host "Generated script SHA-256: $((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash)"
Write-Host 'Relevant generated lines:'
Select-String -LiteralPath $destination -Pattern 'rex-soma-vtable-range', 'InspectCandidate\(', '0x83092E50', 'offset = 328', 'offset <= 400', 'ReadProcessMemory\(', 'int wmain\(' |
    ForEach-Object { '{0}: {1}' -f $_.LineNumber, $_.Line.Trim() }
Write-Host 'No build or probe execution was performed. Do not run the generated script yet.'

````

## harmonyrecomp/lucky-set/extract-shop-filter-functions.ps1

Preserved source: `historical`.

````powershell
$ErrorActionPreference = 'Stop'

$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
$targets = @(
    'sub_823CA840'
    'sub_823C96C8'
    'sub_823C8D50'
    'sub_824380B8'
    'sub_8243B540'
    'sub_8243B5A0'
)

if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated source files found in: $sourceDir" }
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
$output = Join-Path $outputDir ('shop-filter-functions-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$found = @{}
$writer = [System.IO.StreamWriter]::new($output, $false, [System.Text.Encoding]::UTF8)
try {
    $writer.WriteLine('Read-only candidate shop-filter function definitions')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Function purpose and runtime paths are not yet confirmed.')
    $writer.WriteLine('')

    foreach ($file in $files) {
        $lineNumber = 0
        $active = $false
        $activeName = $null
        foreach ($line in [System.IO.File]::ReadLines($file.FullName)) {
            $lineNumber++
            if (-not $active -and $line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $name = $Matches[1]
                if ($targets -contains $name) {
                    $active = $true
                    $activeName = $name
                    if (-not $found.ContainsKey($name)) { $found[$name] = 0 }
                    $found[$name]++
                    $writer.WriteLine("=== $name : $($file.Name):$lineNumber ===")
                }
            }
            if ($active) {
                $writer.WriteLine("${lineNumber}: $line")
                if ($line -match '^\}') {
                    $writer.WriteLine('')
                    $active = $false
                    $activeName = $null
                }
            }
        }
        if ($active) { $writer.WriteLine("[WARNING: $activeName did not end before EOF in $($file.Name).]") }
    }
    $writer.WriteLine("Files scanned: $($files.Count)")
    foreach ($name in $targets) {
        $count = if ($found.ContainsKey($name)) { $found[$name] } else { 0 }
        $writer.WriteLine("$name definitions found: $count")
    }
}
finally { $writer.Dispose() }

Write-Host "Report saved to: $output"
foreach ($name in $targets) {
    $count = if ($found.ContainsKey($name)) { $found[$name] } else { 0 }
    Write-Host "${name}: $count definition(s)"
}

````

## harmonyrecomp/lucky-set/inspect-armor-index-and-text.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$ContentRoot = 'C:\Users\TheGodofCruelty\Documents\harmonyrecomp',
    [string]$DlcRoot = '.\.setup\package\src\assets\dlc',
    [int]$Index = 250
)

$ErrorActionPreference = 'Stop'
if ($Index -lt 0 -or $Index -gt 65535) { throw 'Index must be between 0 and 65535.' }

function Read-U32BE([byte[]]$Data, [int]$Offset) {
    if ($Offset -lt 0 -or $Offset + 4 -gt $Data.Length) { throw 'u32 outside file' }
    return [uint32](([uint64]$Data[$Offset] * 16777216) + ([uint64]$Data[$Offset+1] * 65536) + ([uint64]$Data[$Offset+2] * 256) + [uint64]$Data[$Offset+3])
}
function Hex([byte[]]$Data, [int]$Offset, [int]$Count) {
    if ($Count -le 0 -or $Offset -lt 0 -or $Offset + $Count -gt $Data.Length) { return '[out of bounds]' }
    return (($Data[$Offset..($Offset+$Count-1)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}
function Dump-Bank([string]$Path, [System.IO.StreamWriter]$Out) {
    $item = Get-Item -LiteralPath $Path
    $Out.WriteLine(('English bank: {0}; bytes={1}' -f $item.FullName, $item.Length))
    if ($item.Length -gt 1048576) { $Out.WriteLine('  Bank over 1 MiB; skipped.'); return }
    [byte[]]$data = [IO.File]::ReadAllBytes($item.FullName)
    $Out.WriteLine(('  SHA-256: {0}' -f (Get-FileHash -LiteralPath $item.FullName -Algorithm SHA256).Hash))
    $limit = [Math]::Min($data.Length, 512)
    $Out.WriteLine(('  Hex prefix: {0} of {1} bytes (complete if equal)' -f $limit, $data.Length))
    for ($i = 0; $i -lt $limit; $i += 16) {
        $Out.WriteLine(('  {0:X4}: {1}' -f $i, (Hex $data $i ([Math]::Min(16, $limit-$i)))))
    }
}

$roots = @(
    [pscustomobject]@{ Label = 'Official source DLC'; Path = $DlcRoot },
    [pscustomobject]@{ Label = 'Configured content (may contain stale/disabled packages)'; Path = $ContentRoot }
)
$outputDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('lucky-index-text-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$out = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $out.WriteLine('Lucky Set: loose armor ranges and package text comparison')
    $out.WriteLine(('Candidate index: {0}' -f $Index))
    $out.WriteLine('Read-only: examines matching loose guard tables and sibling English text banks only.')
    $out.WriteLine('Does not inspect archives, overlays, loader activation, runtime registration or save capacity.')
    $out.WriteLine('Content may include stale or disabled generated packages. A probe match is expected if still present.')
    $out.WriteLine('File paths may contain your Windows username.')
    $out.WriteLine('')
    foreach ($root in $roots) {
        $out.WriteLine(('=== {0} ===' -f $root.Label))
        if (-not (Test-Path -LiteralPath $root.Path -PathType Container)) {
            $out.WriteLine(('MISSING ROOT: {0}' -f $root.Path)); $out.WriteLine(''); continue
        }
        $resolved = (Resolve-Path -LiteralPath $root.Path).ProviderPath
        $out.WriteLine(('Root: {0}' -f $resolved))
        $scanErrors = @()
        $files = @(Get-ChildItem -LiteralPath $resolved -Recurse -File -Filter 'guardset*.dat' -ErrorAction SilentlyContinue -ErrorVariable +scanErrors | Sort-Object FullName)
        $out.WriteLine(('Matching loose guard tables: {0}; enumeration errors: {1}' -f $files.Count, $scanErrors.Count))
        foreach ($err in $scanErrors) { $out.WriteLine(('  SCAN ERROR: {0}' -f $err.ToString())) }
        foreach ($file in $files) {
            $out.WriteLine(('--- {0} ---' -f $file.FullName))
            try {
                if ($file.Length -lt 20 -or $file.Length -gt 1048576) { $out.WriteLine(('Skipped unexpected length {0}' -f $file.Length)); continue }
                [byte[]]$data = [IO.File]::ReadAllBytes($file.FullName)
                if ([Text.Encoding]::ASCII.GetString($data, 0, 4) -ne 'GURD') { $out.WriteLine('Not GURD; skipped.'); continue }
                $version = Read-U32BE $data 4
                $count = Read-U32BE $data 8
                $first = Read-U32BE $data 12
                $expected = [uint64]20 + [uint64]$count * 78
                $last = if ($count -gt 0) { [uint64]$first + [uint64]$count - 1 } else { 'none' }
                $contains = $count -gt 0 -and [uint64]$Index -ge $first -and [uint64]$Index -le $last
                $isProbe = $data.Length -ge 24 -and (Hex $data 16 8) -eq '11 22 33 44 55 66 77 88'
                $out.WriteLine(('SHA-256: {0}' -f (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash))
                $out.WriteLine(('Version={0}; first={1}; count={2}; last={3}; bytes={4}; expected={5}; length-match={6}; includes-index={7}; probe-marker={8}' -f $version,$first,$count,$last,$data.Length,$expected,($data.Length -eq $expected),$contains,$isProbe))
                if ($version -eq 1 -and $count -le 10000 -and $expected -eq $data.Length) {
                    $rows = [Math]::Min([int]$count, 5)
                    for ($n = 0; $n -lt $rows; $n++) {
                        $p = 20 + $n * 78
                        $out.WriteLine(('  candidate row {0} index={1} +0..15: {2}' -f $n,([uint64]$first+$n),(Hex $data $p 16)))
                    }
                    if ($count -gt $rows) { $out.WriteLine(('  Remaining rows omitted: {0}' -f ($count-$rows))) }
                } else { $out.WriteLine('  Unexpected layout; row details skipped.') }
                $dataDir = Split-Path -Parent (Split-Path -Parent $file.FullName)
                $textDir = Join-Path $dataDir 'text'
                if (Test-Path -LiteralPath $textDir -PathType Container) {
                    $banks = @(Get-ChildItem -LiteralPath $textDir -File -Filter 'textres*_en.txrc' -ErrorAction Stop)
                    if ($banks.Count -eq 0) { $out.WriteLine('No sibling English bank found.') }
                    foreach ($bank in $banks) { Dump-Bank $bank.FullName $out }
                } else { $out.WriteLine('No sibling data/text directory.') }
            } catch { $out.WriteLine(('FILE ERROR: {0}' -f $_.ToString())) }
            $out.WriteLine('')
        }
    }
    $base = Join-Path (Get-Location).ProviderPath 'assets\data\player\guardset.dat'
    if (Test-Path -LiteralPath $base -PathType Leaf) {
        $out.WriteLine(('Base guardset SHA-256: {0}' -f (Get-FileHash -LiteralPath $base -Algorithm SHA256).Hash))
    } else { $out.WriteLine(('Base guardset not found at {0}' -f $base)) }
} finally { $out.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Do not launch with the diagnostic probe enabled.'

````

## harmonyrecomp/lucky-set/inspect-code-build-availability.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GameRoot = (Get-Location).ProviderPath
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GameRoot).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Game root not found: $GameRoot" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$outPath = Join-Path $outDir ('code-build-availability-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($outPath, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write), [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY CODE BUILD AVAILABILITY INVENTORY')
    $writer.WriteLine('Only this report is written. No build tools run and no game files, saves, packages or settings are changed.')
    $writer.WriteLine('Paths may reveal your Windows username. Findings do not prove build support or source/executable correspondence.')
    $writer.WriteLine("Game root: $root")
    $relativeDirs = @('.', '.setup', '.setup/package', '.setup/package/src', '.setup/package/build', '.setup/build', 'build', 'src')
    foreach ($relative in $relativeDirs) {
        $dir = Join-Path $root $relative
        $writer.WriteLine("`n=== DIRECTORY $relative ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) { $writer.WriteLine('(not present)'); continue }
        try {
            $entries = @(Get-ChildItem -LiteralPath $dir -Force -ErrorAction Stop | Sort-Object Name)
            $writer.WriteLine("Entries: $($entries.Count); showing at most 200, no recursive listing")
            foreach ($entry in ($entries | Select-Object -First 200)) {
                if ($entry.PSIsContainer) { $writer.WriteLine(('DIR  {0}' -f $entry.Name)) }
                else { $writer.WriteLine(('FILE {0} ({1} bytes)' -f $entry.Name, $entry.Length)) }
            }
        } catch { $writer.WriteLine("WARNING: directory listing failed: $($_.Exception.Message)") }
    }
    $writer.WriteLine("`n=== SELECTED FILES AND SHA-256 ===")
    $paths = @('harmonyrecomp.exe', '.setup/package/src/generated/default/harmonyrecomp_recomp.21.cpp', '.setup/package/CMakeLists.txt', '.setup/package/CMakePresets.json', '.setup/package/build/CMakeCache.txt', '.setup/build/CMakeCache.txt', 'CMakeLists.txt', 'CMakePresets.json', 'build/CMakeCache.txt')
    foreach ($relative in $paths) {
        $path = Join-Path $root $relative
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { $writer.WriteLine("$relative : not present"); continue }
        try {
            $item = Get-Item -LiteralPath $path -ErrorAction Stop
            $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash
            $writer.WriteLine(('{0} : size={1} SHA256={2}' -f $relative, $item.Length, $hash))
            if ($relative -match 'CMakeCache\.txt$') {
                $writer.WriteLine('  Selected cache entries (paths may be personal):')
                foreach ($line in (Get-Content -LiteralPath $path -ErrorAction Stop | Where-Object { $_ -match '^(CMAKE_HOME_DIRECTORY|CMAKE_BUILD_TYPE|CMAKE_GENERATOR|CMAKE_CXX_COMPILER):' })) {
                    $writer.WriteLine("  $line")
                }
            }
        } catch { $writer.WriteLine("$relative : WARNING: $($_.Exception.Message)") }
    }
    $writer.WriteLine("`n=== LIMITATIONS ===")
    $writer.WriteLine('Only selected directories and files were checked. Missing entries do not establish that build files or other installation copies are absent.')
    $writer.WriteLine('No attempt was made to check loader version, compiler availability, dependencies, source history, or whether rebuilding is supported.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $outPath"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/inspect-live-menu-manager.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Exploratory read-only snapshot. Run in 64-bit PowerShell from the game root.
# No injection, process writes, suspension, game launch, or asset changes.
if (-not [Environment]::Is64BitProcess) { throw 'Use 64-bit PowerShell.' }
$root = (Get-Location).ProviderPath
$exe = Join-Path $root 'harmonyrecomp.exe'
if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw "Game-root executable not found: $exe" }
$exe = (Resolve-Path -LiteralPath $exe).ProviderPath
$processes = @(Get-Process -Name 'harmonyrecomp' -ErrorAction SilentlyContinue | Where-Object {
    try { [string]::Equals($_.Path, $exe, [StringComparison]::OrdinalIgnoreCase) } catch { $false }
})
if ($processes.Count -ne 1) { throw "Expected one accessible matching process; found $($processes.Count)." }
$process = $processes[0]
$startTime = $process.StartTime.ToString('o')
$exeHash = (Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash
$expectedRuntime = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'
try {
    $modules = @($process.Modules | Where-Object { $_.ModuleName -ieq 'rexruntime.dll' })
    if ($modules.Count -ne 1) { throw "Expected one rexruntime.dll; found $($modules.Count)." }
    $runtimePath = $modules[0].FileName
    $runtimeHash = (Get-FileHash -LiteralPath $runtimePath -Algorithm SHA256).Hash
} catch { throw "Could not verify loaded runtime file: $($_.Exception.Message)" }
if ($runtimeHash -ne $expectedRuntime) { throw 'Runtime disk fingerprint differs from the previously inspected build; no process-memory reads attempted.' }

if (-not ('HarmonyLiveMenuManagerV1' -as [type])) {
    Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Runtime.InteropServices;
using System.Text;

public static class HarmonyLiveMenuManagerV1 {
    const uint Rights = 0x0410; // PROCESS_QUERY_INFORMATION | PROCESS_VM_READ
    const uint MemCommit = 0x1000, PageGuard = 0x100;
    const ulong GuestLimit = 0x100000000UL, HeapEnd = 0x7F000000UL;
    const uint Global = 0x8291D954;
    static readonly uint[] MenuAnchor = { 0, 1, 12, 13, 8, 9, 10, 11, 2, 3, 5, 4, 6, 7, 14 };
    static readonly uint[] EquipAnchor = { 0, 1, 6, 6, 6, 6, 6, 6, 2, 3, 4, 5, 6, 6, 6 };

    [StructLayout(LayoutKind.Sequential)]
    struct MEMORY_BASIC_INFORMATION {
        public IntPtr BaseAddress;
        public IntPtr AllocationBase;
        public uint AllocationProtect;
        public ushort PartitionId;
        public UIntPtr RegionSize;
        public uint State;
        public uint Protect;
        public uint Type;
    }
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern IntPtr OpenProcess(uint access, bool inherit, int pid);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool CloseHandle(IntPtr process);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern UIntPtr VirtualQueryEx(IntPtr process, IntPtr address, out MEMORY_BASIC_INFORMATION info, UIntPtr length);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool ReadProcessMemory(IntPtr process, IntPtr address, [Out] byte[] data, UIntPtr length, out UIntPtr read);

    static bool Readable(uint protection) {
        if ((protection & PageGuard) != 0) return false;
        uint p = protection & 0xFF;
        return p == 0x02 || p == 0x04 || p == 0x08 || p == 0x20 || p == 0x40 || p == 0x80;
    }
    static byte[] ReadHost(IntPtr process, ulong address, int length) {
        if (length < 1 || length > 64 || address > (ulong)long.MaxValue - (ulong)length)
            throw new InvalidOperationException("Invalid host read range.");
        ulong end = address + (ulong)length, cursor = address;
        while (cursor < end) {
            MEMORY_BASIC_INFORMATION mbi;
            UIntPtr size = new UIntPtr((uint)Marshal.SizeOf(typeof(MEMORY_BASIC_INFORMATION)));
            UIntPtr actual = VirtualQueryEx(process, new IntPtr((long)cursor), out mbi, size);
            if (actual.ToUInt64() != size.ToUInt64()) throw new InvalidOperationException("VirtualQueryEx failed at host 0x" + cursor.ToString("X"));
            ulong region = (ulong)mbi.BaseAddress.ToInt64(), span = mbi.RegionSize.ToUInt64();
            if (span == 0 || region > cursor || region > ulong.MaxValue - span || cursor >= region + span || mbi.State != MemCommit || !Readable(mbi.Protect))
                throw new InvalidOperationException("Host range not committed/readable at 0x" + cursor.ToString("X"));
            cursor = Math.Min(end, region + span);
        }
        byte[] bytes = new byte[length];
        UIntPtr read;
        if (!ReadProcessMemory(process, new IntPtr((long)address), bytes, new UIntPtr((uint)length), out read) || read.ToUInt64() != (ulong)length)
            throw new InvalidOperationException("ReadProcessMemory failed or returned a partial read at host 0x" + address.ToString("X"));
        return bytes;
    }
    static byte[] Guest(IntPtr p, ulong b, ulong guest, int size) {
        if (size < 1 || guest >= GuestLimit || (ulong)size > GuestLimit - guest || b > (ulong)long.MaxValue - guest)
            throw new InvalidOperationException("Invalid guest read range.");
        return ReadHost(p, b + guest, size);
    }
    static bool Heap(ulong guest, ulong size) {
        return guest >= 0x10000UL && guest < HeapEnd && size <= HeapEnd - guest && (guest & 3) == 0;
    }
    static uint U32(byte[] x, int i) {
        return ((uint)x[i] << 24) | ((uint)x[i + 1] << 16) | ((uint)x[i + 2] << 8) | x[i + 3];
    }
    static uint Word(IntPtr p, ulong b, ulong addr) { return U32(Guest(p, b, addr, 4), 0); }
    static bool Anchor(IntPtr p, ulong b, uint address, uint[] expected) {
        try {
            byte[] bytes = Guest(p, b, address, expected.Length * 4);
            for (int i = 0; i < expected.Length; i++) if (U32(bytes, i * 4) != expected[i]) return false;
            return true;
        } catch (InvalidOperationException) { return false; }
    }
    static string Hex(uint v) { return "0x" + v.ToString("X8"); }
    static string Capture(IntPtr p, ulong b) {
        StringBuilder s = new StringBuilder();
        uint wrapper = Word(p, b, Global);
        s.AppendLine("Guest global 0x8291D954 -> wrapper=" + Hex(wrapper));
        if (wrapper == 0) { s.AppendLine("Wrapper is null; no manager followed."); return s.ToString(); }
        if (!Heap(wrapper, 4)) throw new InvalidOperationException("Wrapper outside supported aligned normal guest heap; no manager followed.");
        uint manager = Word(p, b, wrapper);
        s.AppendLine("Wrapper +0 -> manager candidate=" + Hex(manager));
        if (manager == 0) { s.AppendLine("Manager candidate is null; no entries followed."); return s.ToString(); }
        if (!Heap(manager, 924)) throw new InvalidOperationException("Manager candidate outside supported aligned normal guest heap.");
        byte[] slots = Guest(p, b, (ulong)manager + 800, 32);
        byte[] indexes = Guest(p, b, (ulong)manager + 832, 16);
        byte[] state = Guest(p, b, (ulong)manager + 916, 8);
        s.AppendLine("Manager +832=" + U32(indexes, 0) + " +836=" + U32(indexes, 4) + " +840=" + U32(indexes, 8) + " +844=" + U32(indexes, 12));
        s.AppendLine("Manager +916..+919 bytes=" + BitConverter.ToString(state, 0, 4) + "; +920=" + U32(state, 4));
        for (int i = 0; i < 4; i++) {
            uint outer = U32(slots, i * 8);
            uint extra = U32(slots, i * 8 + 4);
            s.AppendLine("Entry " + i + ": outer=" + Hex(outer) + "; +4 raw=" + Hex(extra));
            if (outer == 0) continue;
            if (!Heap(outer, 160)) throw new InvalidOperationException("Entry " + i + " outer outside supported aligned normal guest heap.");
            uint tag = Word(p, b, (ulong)outer + 128);
            s.AppendLine("  outer +128 candidate tag=" + tag + " (" + Hex(tag) + ")");
            if (tag != 24) { s.AppendLine("  Not tagged 24; +156 not followed."); continue; }
            uint child = Word(p, b, (ulong)outer + 156);
            s.AppendLine("  outer +156 child candidate=" + Hex(child));
            if (child == 0) { s.AppendLine("  Child is null."); continue; }
            if (!Heap(child, 532)) throw new InvalidOperationException("Entry " + i + " child outside supported aligned normal guest heap.");
            uint back = Word(p, b, (ulong)child + 528);
            s.AppendLine("  child +528 back-pointer=" + Hex(back) + "; matches outer=" + (back == outer));
            if (back != outer) { s.AppendLine("  Back-pointer mismatch; candidate fields not followed."); continue; }
            byte[] data = Guest(p, b, (ulong)child + 348, 64);
            uint index = U32(data, 0);
            s.AppendLine("  child +348 raw index=" + index + " (" + Hex(index) + ")");
            s.Append("  child +352 15 raw words:");
            for (int j = 0; j < 15; j++) s.Append(' ').Append(U32(data, 4 + j * 4));
            s.AppendLine();
            if (index < 15) s.AppendLine("  word at +352[index]=" + U32(data, 4 + (int)index * 4));
            else s.AppendLine("  Index outside 0..14; no indexed interpretation.");
        }
        return s.ToString();
    }
    public static string Inspect(int pid) {
        IntPtr p = OpenProcess(Rights, false, pid);
        if (p == IntPtr.Zero) throw new Win32Exception(Marshal.GetLastWin32Error(), "OpenProcess query/read failed.");
        try {
            List<ulong> candidates = new List<ulong>();
            for (int n = 32; n <= 47; n++) {
                ulong b = 1UL << n;
                if (Anchor(p, b, 0x821D3C80, MenuAnchor) && Anchor(p, b, 0x821CA4F0, EquipAnchor)) candidates.Add(b);
            }
            if (candidates.Count != 1) throw new InvalidOperationException("Expected exactly one mapping matching both anchors; found " + candidates.Count + ". No manager reads performed.");
            ulong baseAddress = candidates[0];
            string first = Capture(p, baseAddress);
            string second = Capture(p, baseAddress);
            if (!String.Equals(first, second, StringComparison.Ordinal)) throw new InvalidOperationException("Consecutive captures differ; no snapshot reported. Keep the menu still and retry.");
            if (!Anchor(p, baseAddress, 0x821D3C80, MenuAnchor) || !Anchor(p, baseAddress, 0x821CA4F0, EquipAnchor))
                throw new InvalidOperationException("A mapping anchor changed; no snapshot reported.");
            return "Both anchor tables matched one host mapping candidate: 0x" + baseAddress.ToString("X") + "\r\n" + first +
                "Two consecutive captures agreed; this is not atomic and cannot prove object identity, lifetime, slot association or execution.\r\n";
        } finally { CloseHandle(p); }
    }
}
'@
}
Write-Host "Target PID: $($process.Id). Reading bounded candidate state; keep the screen still."
$snapshot = [HarmonyLiveMenuManagerV1]::Inspect($process.Id)
$outDir = Join-Path $root 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('live-menu-manager-' + [guid]::NewGuid().ToString('N') + '.txt')
$header = @(
    'READ-ONLY LIVE CANDIDATE MENU MANAGER SNAPSHOT'
    'No process writes, injection, suspension, launch, or changes to game files.'
    'Paths, process details and memory addresses may be sensitive.'
    "Captured UTC: $([DateTime]::UtcNow.ToString('o'))"
    "PID: $($process.Id); process start: $startTime"
    "Executable: $exe; disk SHA-256: $exeHash"
    "Loaded runtime path: $runtimePath; disk SHA-256: $runtimeHash"
    'Disk hashes do not authenticate the process memory or generated sources.'
    ''
) -join [Environment]::NewLine
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
try {
    $writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
    try { $writer.Write($header); $writer.Write($snapshot) } finally { $writer.Dispose() }
} finally { $stream.Dispose() }
Write-Host $snapshot
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host 'Share the complete report and console output. Paths and addresses may be sensitive.'

````

## harmonyrecomp/lucky-set/inspect-live-selector.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root while exactly one matching game process is running.
# Read-only: no game launch, injection, writes, suspension, or asset modification.
# This is an exploratory external reader, not a synchronized in-game snapshot.
if (-not [Environment]::Is64BitProcess) {
    throw 'Use a 64-bit PowerShell process.'
}

$root = (Get-Location).ProviderPath
$exe = Join-Path $root 'harmonyrecomp.exe'
if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) {
    throw "Game-root executable not found: $exe"
}
$exe = (Resolve-Path -LiteralPath $exe).ProviderPath
$expectedRuntime = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'

$matches = @(
    Get-Process -Name 'harmonyrecomp' -ErrorAction SilentlyContinue |
        Where-Object {
            try { [string]::Equals($_.Path, $exe, [StringComparison]::OrdinalIgnoreCase) }
            catch { $false }
        }
)
if ($matches.Count -ne 1) {
    throw "Expected exactly one accessible running process for $exe; found $($matches.Count)."
}
$process = $matches[0]
Write-Host "Target PID: $($process.Id)"
Write-Host "Executable: $exe"
Write-Host "Executable file SHA-256 (disk fingerprint): $((Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash)"
Write-Host "Process start: $($process.StartTime.ToString('o'))"

# Verify the loaded module path and its on-disk file fingerprint. This is not
# a hash of the mapped DLL's in-memory bytes and cannot prove source identity.
try {
    $runtimeModules = @($process.Modules | Where-Object { $_.ModuleName -ieq 'rexruntime.dll' })
    if ($runtimeModules.Count -ne 1) { throw "Expected one rexruntime.dll module; found $($runtimeModules.Count)." }
    $runtimePath = $runtimeModules[0].FileName
    $runtimeHash = (Get-FileHash -LiteralPath $runtimePath -Algorithm SHA256).Hash
} catch {
    throw "Could not verify the loaded runtime module and its file: $($_.Exception.Message)"
}
Write-Host "Loaded runtime path: $runtimePath"
Write-Host "Loaded runtime file SHA-256 (disk fingerprint): $runtimeHash"
if ($runtimeHash -ne $expectedRuntime) {
    throw 'Loaded runtime file fingerprint differs from the previously inspected build; no process-memory reads attempted.'
}

if (-not ('HarmonyLiveSelectorV1' -as [type])) {
    Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Runtime.InteropServices;
using System.Text;

public static class HarmonyLiveSelectorV1 {
    // Only PROCESS_QUERY_INFORMATION | PROCESS_VM_READ; no write or injection rights.
    const uint Rights = 0x0410;
    const uint MEM_COMMIT = 0x1000;
    const uint PAGE_GUARD = 0x100;
    const ulong GuestLimit = 0x100000000UL;
    const ulong NormalHeapEnd = 0x7F000000UL;
    const uint RecordSize = 808;
    const int MaxRecords = 64;
    const uint Selector = 0x82933588;
    const uint CollectionGlobal = 0x8291D968;

    [StructLayout(LayoutKind.Sequential)]
    struct MEMORY_BASIC_INFORMATION {
        public IntPtr BaseAddress;
        public IntPtr AllocationBase;
        public uint AllocationProtect;
        public ushort PartitionId;
        public UIntPtr RegionSize;
        public uint State;
        public uint Protect;
        public uint Type;
    }
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern IntPtr OpenProcess(uint access, bool inherit, int processId);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool CloseHandle(IntPtr handle);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern UIntPtr VirtualQueryEx(IntPtr handle, IntPtr address,
        out MEMORY_BASIC_INFORMATION info, UIntPtr length);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool ReadProcessMemory(IntPtr handle, IntPtr address,
        [Out] byte[] buffer, UIntPtr size, out UIntPtr bytesRead);

    static bool IsReadable(uint protection) {
        if ((protection & PAGE_GUARD) != 0) return false;
        uint p = protection & 0xFF;
        return p == 0x02 || p == 0x04 || p == 0x08 ||
               p == 0x20 || p == 0x40 || p == 0x80;
    }

    // Validate each host region covered; only bounded reads of <= 64 bytes.
    static byte[] ReadHost(IntPtr process, ulong address, int length) {
        if (length < 1 || length > 64 || address > (ulong)long.MaxValue - (ulong)length)
            throw new InvalidOperationException("Invalid host read range.");
        ulong end = address + (ulong)length;
        ulong cursor = address;
        while (cursor < end) {
            MEMORY_BASIC_INFORMATION mbi;
            UIntPtr returned = VirtualQueryEx(process, new IntPtr((long)cursor), out mbi,
                new UIntPtr((uint)Marshal.SizeOf(typeof(MEMORY_BASIC_INFORMATION))));
            if (returned.ToUInt64() != (ulong)Marshal.SizeOf(typeof(MEMORY_BASIC_INFORMATION)))
                throw new InvalidOperationException("VirtualQueryEx failed for host address 0x" + cursor.ToString("X") + ".");
            ulong region = (ulong)mbi.BaseAddress.ToInt64();
            ulong size = mbi.RegionSize.ToUInt64();
            if (size == 0 || region > cursor || region > ulong.MaxValue - size ||
                cursor >= region + size || mbi.State != MEM_COMMIT || !IsReadable(mbi.Protect))
                throw new InvalidOperationException("Host range is not committed and readable at 0x" + cursor.ToString("X") + ".");
            cursor = Math.Min(end, region + size);
        }
        byte[] data = new byte[length];
        UIntPtr read;
        if (!ReadProcessMemory(process, new IntPtr((long)address), data,
            new UIntPtr((uint)length), out read) || read.ToUInt64() != (ulong)length)
            throw new InvalidOperationException("ReadProcessMemory failed or returned a partial read at 0x" + address.ToString("X") + ".");
        return data;
    }

    static byte[] ReadGuest(IntPtr p, ulong baseAddress, ulong guest, int length) {
        if (length < 1 || guest >= GuestLimit || (ulong)length > GuestLimit - guest ||
            baseAddress > (ulong)long.MaxValue - guest)
            throw new InvalidOperationException("Invalid guest range.");
        return ReadHost(p, baseAddress + guest, length);
    }
    static uint BE32(byte[] data, int i) {
        return ((uint)data[i] << 24) | ((uint)data[i + 1] << 16) |
               ((uint)data[i + 2] << 8) | data[i + 3];
    }
    static uint Word(IntPtr p, ulong b, ulong guest) {
        return BE32(ReadGuest(p, b, guest, 4), 0);
    }
    static bool Anchor(IntPtr p, ulong b, uint guest, uint[] expected) {
        try {
            byte[] data = ReadGuest(p, b, guest, expected.Length * 4);
            for (int i = 0; i < expected.Length; i++)
                if (BE32(data, i * 4) != expected[i]) return false;
            return true;
        } catch (InvalidOperationException) { return false; }
    }
    static bool InNormalHeap(ulong guest, ulong size) {
        return guest >= 0x10000UL && guest < NormalHeapEnd && size <= NormalHeapEnd - guest;
    }
    static bool Same(byte[] a, byte[] b) {
        if (a.Length != b.Length) return false;
        for (int i = 0; i < a.Length; i++) if (a[i] != b[i]) return false;
        return true;
    }
    sealed class Snapshot {
        public byte[] SelectorBytes;
        public byte Key17120;
        public uint Collection;
        public uint Start;
        public uint End;
        public uint[] Keys;
        public byte[][] Flags;
    }
    static Snapshot Capture(IntPtr p, ulong b) {
        Snapshot s = new Snapshot();
        s.SelectorBytes = ReadGuest(p, b, (ulong)Selector + 4032, 3);
        s.Key17120 = ReadGuest(p, b, (ulong)Selector + 17120, 1)[0];
        s.Collection = Word(p, b, CollectionGlobal);
        if (s.Collection == 0) throw new InvalidOperationException("Collection global is null; try after entering the character or equipment screen.");
        if (!InNormalHeap(s.Collection, 12)) throw new InvalidOperationException("Collection object is outside the supported normal guest heap range.");
        byte[] header = ReadGuest(p, b, s.Collection, 12);
        s.Start = BE32(header, 4);
        s.End = BE32(header, 8);
        if (s.Start == 0 && s.End == 0) throw new InvalidOperationException("Record collection is empty.");
        if (s.End < s.Start) throw new InvalidOperationException("Record end precedes start; snapshot may be changing.");
        ulong span = (ulong)s.End - s.Start;
        if (span == 0) throw new InvalidOperationException("Record collection is empty.");
        if (span % RecordSize != 0 || span / RecordSize > MaxRecords || !InNormalHeap(s.Start, span))
            throw new InvalidOperationException("Record span is invalid, outside the supported heap, or exceeds the 64-record cap.");
        int count = (int)(span / RecordSize);
        s.Keys = new uint[count];
        s.Flags = new byte[count][];
        for (int i = 0; i < count; i++) {
            ulong record = (ulong)s.Start + (ulong)i * RecordSize;
            s.Keys[i] = Word(p, b, record);
            s.Flags[i] = ReadGuest(p, b, record + 712, 15);
        }
        return s;
    }
    static bool EqualSnapshot(Snapshot a, Snapshot b) {
        if (!Same(a.SelectorBytes, b.SelectorBytes) || a.Key17120 != b.Key17120 ||
            a.Collection != b.Collection || a.Start != b.Start || a.End != b.End ||
            a.Keys.Length != b.Keys.Length) return false;
        for (int i = 0; i < a.Keys.Length; i++)
            if (a.Keys[i] != b.Keys[i] || !Same(a.Flags[i], b.Flags[i])) return false;
        return true;
    }
    public static string Inspect(int pid) {
        IntPtr p = OpenProcess(Rights, false, pid);
        if (p == IntPtr.Zero) throw new Win32Exception(Marshal.GetLastWin32Error(), "OpenProcess with query/read rights failed.");
        try {
            // Candidate search is specific to the inspected Rex implementation:
            // it tried mapping bases 2^32 through 2^63. Restrict to Windows user
            // candidates 2^32..2^47 and require BOTH reduced-probe anchors.
            uint[] menu = { 0, 1, 12, 13, 8, 9, 10, 11, 2, 3, 5, 4, 6, 7, 14 };
            uint[] equip = { 0, 1, 6, 6, 6, 6, 6, 6, 2, 3, 4, 5, 6, 6, 6 };
            List<ulong> candidates = new List<ulong>();
            for (int n = 32; n <= 47; n++) {
                ulong b = 1UL << n;
                if (Anchor(p, b, 0x821D3C80, menu) && Anchor(p, b, 0x821CA4F0, equip))
                    candidates.Add(b);
            }
            if (candidates.Count != 1)
                throw new InvalidOperationException("Expected one mapping candidate matching both anchors; found " + candidates.Count + ". No selector/record reads performed.");
            ulong mappedBase = candidates[0];
            Snapshot first = Capture(p, mappedBase);
            Snapshot second = Capture(p, mappedBase);
            if (!EqualSnapshot(first, second))
                throw new InvalidOperationException("Snapshots differ; no record results reported. Keep the screen still and retry.");
            if (!Anchor(p, mappedBase, 0x821D3C80, menu) || !Anchor(p, mappedBase, 0x821CA4F0, equip))
                throw new InvalidOperationException("An anchor changed during the read; no record results reported.");
            StringBuilder output = new StringBuilder();
            output.AppendLine("Both 15-word anchor tables matched at one candidate host mapping base: 0x" + mappedBase.ToString("X"));
            output.AppendLine("Selector guest 0x82933588: +4032 index=" + first.SelectorBytes[0] +
                ", +4033 key byte=" + first.SelectorBytes[1] + ", +4034=" + first.SelectorBytes[2] +
                ", +17120 key byte=" + first.Key17120);
            output.AppendLine("Collection guest pointer=0x" + first.Collection.ToString("X8") +
                ", start=0x" + first.Start.ToString("X8") + ", end(exclusive)=0x" + first.End.ToString("X8") +
                ", count=" + first.Keys.Length);
            output.AppendLine("Record index | +0 key (u32) | +712..+726 raw bytes");
            for (int i = 0; i < first.Keys.Length; i++) {
                output.Append(i == first.SelectorBytes[0] ? "> " : "  ");
                output.Append(i).Append(" | ").Append(first.Keys[i]).Append(" (0x")
                    .Append(first.Keys[i].ToString("X8")).Append(") | ");
                for (int j = 0; j < first.Flags[i].Length; j++) {
                    if (j != 0) output.Append(' ');
                    output.Append(first.Flags[i][j].ToString("X2"));
                }
                output.AppendLine();
            }
            if (first.SelectorBytes[0] >= first.Keys.Length)
                output.AppendLine("WARNING: selector index is outside the captured collection.");
            output.AppendLine("Two consecutive snapshots agreed. This is not an atomic snapshot or proof of loaded asset provenance.");
            output.AppendLine("The > marker is the reported selector index, not independent proof of character identity.");
            return output.ToString();
        } finally { CloseHandle(p); }
    }
}
'@
}

# The game may change while this runs. No retries, suspension, or writes.
Write-Host "`nReading bounded live-state candidates..."
Write-Host ([HarmonyLiveSelectorV1]::Inspect($process.Id))

````

## harmonyrecomp/lucky-set/inspect-package-layout.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GuardFile = '.\assets\data\player\guardset.dat',
    [string]$DlcRoot = '.\.setup\package\src\assets\dlc'
)

$ErrorActionPreference = 'Stop'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$guardPath = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
$dlcPath = (Resolve-Path -LiteralPath $DlcRoot).ProviderPath
$baseHash = (Get-FileHash -LiteralPath $guardPath -Algorithm SHA256).Hash
if ($baseHash -ne $expectedHash) {
    throw "Base guardset.dat hash differs: $baseHash. Disable test overlays and verify restoration before proceeding. No report written."
}

function Read-U32BE([byte[]]$Data, [int]$Offset) {
    if ($Offset -lt 0 -or $Offset + 4 -gt $Data.Length) { throw 'Out-of-bounds u32 read.' }
    return [uint32](([uint64]$Data[$Offset] * 16777216) + ([uint64]$Data[$Offset + 1] * 65536) + ([uint64]$Data[$Offset + 2] * 256) + [uint64]$Data[$Offset + 3])
}
function Hex-Range([byte[]]$Data, [int]$Offset, [int]$Count) {
    if ($Offset -lt 0 -or $Count -lt 1 -or $Offset + $Count -gt $Data.Length) { return '[out of bounds]' }
    return (($Data[$Offset..($Offset + $Count - 1)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}
function Inspect-Table([string]$Path, [int[]]$Rows, [System.IO.StreamWriter]$Out) {
    [byte[]]$data = [System.IO.File]::ReadAllBytes($Path)
    $Out.WriteLine("=== $Path ===")
    $Out.WriteLine(('SHA-256: {0}' -f (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash))
    if ($data.Length -lt 20 -or [Text.Encoding]::ASCII.GetString($data, 0, 4) -ne 'GURD') {
        $Out.WriteLine('Not a valid minimum-length GURD file; skipped.')
        $Out.WriteLine('')
        return
    }
    $version = Read-U32BE $data 4
    $count = Read-U32BE $data 8
    $first = Read-U32BE $data 12
    $expectedLength = [uint64]20 + ([uint64]$count * 78)
    $Out.WriteLine(('Version={0}; count={1}; first={2}; bytes={3}; expected 20+count*78={4}; matches={5}' -f $version, $count, $first, $data.Length, $expectedLength, ($data.Length -eq $expectedLength)))
    $Out.WriteLine(('First 20 bytes: {0}' -f (Hex-Range $data 0 20)))
    $Out.WriteLine(('Final 4 bytes:  {0}' -f (Hex-Range $data ($data.Length - 4) 4)))
    if ($version -ne 1 -or $count -eq 0 -or $count -gt 10000 -or $expectedLength -ne $data.Length) {
        $Out.WriteLine('Unexpected layout; row details skipped.')
        $Out.WriteLine('')
        return
    }
    foreach ($row in $Rows) {
        if ($row -lt 0 -or [uint64]$row -ge $count) { continue }
        $p16 = 16 + $row * 78
        $p20 = 20 + $row * 78
        $Out.WriteLine(('Row ordinal {0}; global-index candidate {1}; offsets 16-based=0x{2:X}, 20-based=0x{3:X}' -f $row, ([uint64]$first + $row), $p16, $p20))
        $Out.WriteLine(('  16-based first 8:  {0}' -f (Hex-Range $data $p16 8)))
        $Out.WriteLine(('  20-based first 8:  {0}' -f (Hex-Range $data $p20 8)))
        $Out.WriteLine(('  20-based +12..19:  {0}' -f (Hex-Range $data ($p20 + 12) 8)))
        $Out.WriteLine(('  20-based +52..61:  {0}' -f (Hex-Range $data ($p20 + 52) 10)))
        $Out.WriteLine(('  20-based +66..77:  {0}' -f (Hex-Range $data ($p20 + 66) 12)))
    }
    $Out.WriteLine('')
}

$dlcFiles = @(Get-ChildItem -LiteralPath $dlcPath -Recurse -File -Filter 'guardset_dlc*.dat' | Sort-Object FullName)
if ($dlcFiles.Count -eq 0) { throw "No official source DLC guard tables found under $dlcPath. No report written." }
$outputDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('lucky-package-layout-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [System.IO.File]::Open($output, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write)
$writer = [System.IO.StreamWriter]::new($stream, [System.Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Read-only Lucky Set GURD package layout comparison')
    $writer.WriteLine('Both 16-byte/trailer and 20-byte interpretations fit these lengths; row and global-index labels are candidates.')
    $writer.WriteLine('Does not determine text mapping, runtime load behavior, purchase behavior, or safe index ranges.')
    $writer.WriteLine('')
    Inspect-Table $guardPath @(139, 140, 141, 194, 195, 196) $writer
    foreach ($file in $dlcFiles) {
        Inspect-Table $file.FullName @(0, 1, 2) $writer
    }
    $writer.WriteLine(('DLC armor files found: {0}' -f $dlcFiles.Count))
} finally {
    $writer.Dispose()
}
Write-Host "Read-only report saved: $output"
Write-Host 'No game files were modified. Upload the report for the first new-item prototype.'

````

## harmonyrecomp/lucky-set/inspect-player-module-mapping.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'
$root = Join-Path (Get-Location).Path '.setup\package\src\generated'
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Generated source directory not found: $root. Run from the game directory." }
$outDir = Join-Path (Get-Location).Path 'Research'
New-Item -ItemType Directory -Path $outDir -Force | Out-Null
$out = Join-Path $outDir ('player-module-mapping-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff') + '.txt')
$modules = @('dllalucard','dllaxearmor','dllcharlotte','dlljonathan','dllshanoa','dllsoma','dllsimon','dllfuma','dlljulius','dllrichter','dllmaria','dllyoko','dllnathan')
$writer = [System.IO.StreamWriter]::new($out, $false, [System.Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY PLAYER MODULE MAPPING INVENTORY')
    $writer.WriteLine('Writes only this report. No game assets, saves, packages or settings are modified.')
    $writer.WriteLine('Paths may reveal your Windows username. Static clues are not runtime vtable or module identity proof.')
    $writer.WriteLine('Only files directly in each named module folder are inventoried; nested files are not scanned.')
    $writer.WriteLine("Generated root: $root")
    foreach ($module in $modules) {
        $dir = Join-Path $root $module
        $writer.WriteLine("`n=== MODULE $module ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) { $writer.WriteLine('Directory missing; not scanned.'); continue }
        $files = @(Get-ChildItem -LiteralPath $dir -File | Sort-Object Name)
        $writer.WriteLine("Direct files: $($files.Count)")
        foreach ($f in $files) { $writer.WriteLine(('{0} ({1} bytes)' -f $f.Name, $f.Length)) }
        $metadata = @($files | Where-Object { $_.Name -notmatch '^harmonyrecomp_recomp\.\d+\.cpp$' -and $_.Extension -match '^\.(cpp|h|hpp|c|txt|map|json|toml|def)$' })
        foreach ($f in $metadata) {
            $writer.WriteLine("`n--- Metadata: $($f.Name) ---")
            if ($f.Length -gt 10485760) { $writer.WriteLine('Skipped: file exceeds 10 MiB.'); continue }
            $lines = @(Get-Content -LiteralPath $f.FullName)
            $writer.WriteLine("Lines: $($lines.Count); first 100 lines:")
            for ($i = 0; $i -lt [Math]::Min(100, $lines.Count); $i++) { $writer.WriteLine(('{0}: {1}' -f ($i + 1), $lines[$i])) }
            if ($lines.Count -gt 100) {
                $hits = 0
                for ($i = 100; $i -lt $lines.Count; $i++) {
                    if ($lines[$i] -match '(?i)ordinal|export|function.*map|guest.*address|entry.?point') {
                        $hits++
                        if ($hits -le 60) { $writer.WriteLine(('MATCH {0}: {1}' -f ($i + 1), $lines[$i])) }
                    }
                }
                $writer.WriteLine("Additional matching lines: $hits; printed at most 60.")
            }
        }
        if ($metadata.Count -eq 0) { $writer.WriteLine('No selected text metadata files found directly in this directory.') }
    }
    $registry = Join-Path $root 'default\module_registry.cpp'
    $writer.WriteLine("`n=== REGISTRY PLAYER REFERENCES ===")
    if (Test-Path -LiteralPath $registry -PathType Leaf) {
        $lines = @(Get-Content -LiteralPath $registry)
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match '(?i)dll(alucard|axearmor|charlotte|jonathan|shanoa|soma|simon|fuma|julius|richter|maria|yoko|nathan)') {
                for ($j = [Math]::Max(0, $i - 1); $j -le [Math]::Min($lines.Count - 1, $i + 2); $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
            }
        }
    } else { $writer.WriteLine('Registry file missing.') }
    $writer.WriteLine("`n=== LIMITATIONS ===")
    $writer.WriteLine('Does not parse XEX binaries, dump game memory, resolve exports, prove slot +332, or establish a speed formula.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $out"

````

## harmonyrecomp/lucky-set/inspect-source-build-config.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GameRoot = (Get-Location).ProviderPath
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GameRoot).ProviderPath
$src = Join-Path $root '.setup\package\src'
if (-not (Test-Path -LiteralPath $src -PathType Container)) {
    throw "Source directory not found: $src"
}
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$outFile = Join-Path $outDir ('source-build-config-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$w = [IO.StreamWriter]::new([IO.File]::Open($outFile, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write), [Text.UTF8Encoding]::new($false))
try {
    $w.WriteLine('READ-ONLY SOURCE BUILD CONFIGURATION INVENTORY')
    $w.WriteLine('Only this report is written. No build, configuration or game modification is performed.')
    $w.WriteLine('Review before sharing: presets, cache entries and paths can contain personal information or secrets.')
    $w.WriteLine("Game root: $root")
    foreach ($rel in @('CMakePresets.json', 'CMakeLists.txt', 'sdk-pin.txt')) {
        $path = Join-Path $src $rel
        $w.WriteLine("`n=== SOURCE FILE: $rel ===")
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { $w.WriteLine('(not found)'); continue }
        $item = Get-Item -LiteralPath $path
        $w.WriteLine(('Bytes: {0}; SHA-256: {1}' -f $item.Length, (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash))
        if ($item.Length -gt 262144) { $w.WriteLine('(file exceeds 256 KiB; contents omitted)'); continue }
        $w.WriteLine([IO.File]::ReadAllText($path))
    }
    $readme = Join-Path $src 'README.md'
    $w.WriteLine("`n=== README BUILD-RELATED CONTEXT ===")
    if (Test-Path -LiteralPath $readme -PathType Leaf) {
        $lines = @(Get-Content -LiteralPath $readme)
        $selected = New-Object 'System.Collections.Generic.HashSet[int]'
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match '(?i)\b(cmake|build|compile|toolchain|preset|visual studio|ninja)\b') {
                for ($j = [Math]::Max(0, $i - 3); $j -le [Math]::Min($lines.Count - 1, $i + 6); $j++) { [void]$selected.Add($j) }
            }
        }
        foreach ($i in @($selected | Sort-Object | Select-Object -First 500)) { $w.WriteLine(('{0}: {1}' -f ($i + 1), $lines[$i])) }
        if ($selected.Count -gt 500) { $w.WriteLine('(context capped at 500 lines)') }
    } else { $w.WriteLine('(not found)') }
    foreach ($rel in @('.setup\package\src\out', '.setup\toolchain', '.setup\package\sdk')) {
        $dir = Join-Path $root $rel
        $w.WriteLine("`n=== DIRECTORY: $rel (immediate entries only) ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) { $w.WriteLine('(not found)'); continue }
        $entries = @(Get-ChildItem -LiteralPath $dir -Force | Sort-Object Name)
        $w.WriteLine(('Entries: {0}; showing up to 100' -f $entries.Count))
        foreach ($item in ($entries | Select-Object -First 100)) {
            $kind = if ($item.PSIsContainer) { 'DIR ' } else { 'FILE' }
            $w.WriteLine(('{0} {1}' -f $kind, $item.Name))
            if ($rel -eq '.setup\package\src\out' -and $item.PSIsContainer) {
                $cache = Join-Path $item.FullName 'CMakeCache.txt'
                if (Test-Path -LiteralPath $cache -PathType Leaf) {
                    $w.WriteLine(('  CMakeCache.txt SHA-256: {0}' -f (Get-FileHash -LiteralPath $cache -Algorithm SHA256).Hash))
                    foreach ($line in (Get-Content -LiteralPath $cache | Where-Object { $_ -match '^(CMAKE_HOME_DIRECTORY|CMAKE_BUILD_TYPE|CMAKE_GENERATOR|CMAKE_CXX_COMPILER|CMAKE_MAKE_PROGRAM):' })) { $w.WriteLine("  $line") }
                }
            }
        }
    }
    $w.WriteLine("`n=== TOOLS RESOLVED FROM CURRENT POWERSHELL PATH ===")
    foreach ($name in @('cmake.exe', 'ninja.exe', 'cl.exe', 'clang++.exe', 'g++.exe')) {
        $cmd = Get-Command $name -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd) { $w.WriteLine(('{0}: {1}' -f $name, $cmd.Source)) } else { $w.WriteLine("${name}: not found on PATH") }
    }
    $w.WriteLine("`nLimitations: only listed directories and immediate out caches were inspected; toolchain tools may exist outside PATH. No source/executable correspondence or supported build method is established.")
} finally { $w.Dispose() }
Write-Host "Report saved: $outFile"
Write-Host 'Review it for private information before sharing. No build was run.'

````

## harmonyrecomp/lucky-set/inspect-speed-boot-candidates.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GuardFile = '.\assets\data\player\guardset.dat',
    [string]$DlcRoot = '.\.setup\package\src\assets\dlc'
)

$ErrorActionPreference = 'Stop'
$expectedBaseHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
$recordSize = 78
$gameRoot = (Get-Location).ProviderPath

function Read-U16BE([byte[]]$Bytes, [int]$Offset) {
    return ([int]$Bytes[$Offset] * 256) + [int]$Bytes[$Offset + 1]
}
function Read-U32BE([byte[]]$Bytes, [int]$Offset) {
    return [uint32](([uint64]$Bytes[$Offset] * 16777216) +
        ([uint64]$Bytes[$Offset + 1] * 65536) +
        ([uint64]$Bytes[$Offset + 2] * 256) + [uint64]$Bytes[$Offset + 3])
}
function Hex-Row([byte[]]$Bytes, [int]$Offset) {
    return (($Bytes[$Offset..($Offset + 77)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}

$basePath = (Resolve-Path -LiteralPath $GuardFile -ErrorAction Stop).ProviderPath
$baseItem = Get-Item -LiteralPath $basePath
if ($baseItem.PSIsContainer) { throw "GuardFile is not a file: $basePath" }
$baseHash = (Get-FileHash -LiteralPath $basePath -Algorithm SHA256).Hash

$inputs = [System.Collections.Generic.List[object]]::new()
$inputs.Add([pscustomobject]@{ Kind = 'BASE'; Path = $basePath })
$scanErrors = @()
if (Test-Path -LiteralPath $DlcRoot -PathType Container) {
    $dlcFiles = @(Get-ChildItem -LiteralPath $DlcRoot -Recurse -File -Filter 'guardset_dlc*.dat' -ErrorAction SilentlyContinue -ErrorVariable +scanErrors | Sort-Object FullName)
    foreach ($file in $dlcFiles) {
        $inputs.Add([pscustomobject]@{ Kind = 'OFFICIAL SOURCE DLC'; Path = $file.FullName })
    }
} else {
    $dlcFiles = @()
}

$rows = [System.Collections.Generic.List[object]]::new()
$tableInfo = [System.Collections.Generic.List[string]]::new()
foreach ($inputFile in $inputs) {
    try {
        $item = Get-Item -LiteralPath $inputFile.Path
        if ($item.Length -lt 20 -or $item.Length -gt 1048576) {
            throw "Unexpected file size: $($item.Length)"
        }
        [byte[]]$bytes = [IO.File]::ReadAllBytes($inputFile.Path)
        if ([Text.Encoding]::ASCII.GetString($bytes, 0, 4) -ne 'GURD') { throw 'Missing GURD signature' }
        $version = Read-U32BE $bytes 4
        $count = Read-U32BE $bytes 8
        $first = Read-U32BE $bytes 12
        $expectedLength = [uint64]20 + ([uint64]$count * $recordSize)
        if ($version -ne 1 -or $count -gt 10000 -or $expectedLength -ne $bytes.Length) {
            throw "Unexpected layout: version=$version count=$count bytes=$($bytes.Length) expected=$expectedLength"
        }
        $hash = (Get-FileHash -LiteralPath $inputFile.Path -Algorithm SHA256).Hash
        $tableInfo.Add(('{0}: {1} | SHA-256={2} | first={3} count={4} bytes={5}' -f $inputFile.Kind, $inputFile.Path, $hash, $first, $count, $bytes.Length))
        for ($ordinal = 0; $ordinal -lt $count; $ordinal++) {
            # 20-byte runtime-row interpretation, supported for the prototype;
            # individual stat field meanings, other than LCK, remain hypotheses.
            $p = 20 + ($ordinal * $recordSize)
            $str = Read-U16BE $bytes ($p + 46)
            $con = Read-U16BE $bytes ($p + 48)
            $intelligence = Read-U16BE $bytes ($p + 50)
            $mnd = Read-U16BE $bytes ($p + 52)
            $lck = Read-U16BE $bytes ($p + 54)
            $hp = Read-U16BE $bytes ($p + 56)
            $mp = Read-U16BE $bytes ($p + 58)
            $def = Read-U16BE $bytes ($p + 60)
            $score = 0
            if ($str -eq 1) { $score++ }
            if ($con -eq 0) { $score++ }
            if ($intelligence -eq 1) { $score++ }
            if ($mnd -eq 0) { $score++ }
            if ($lck -eq 0) { $score++ }
            if ($hp -eq 5) { $score++ }
            if ($mp -eq 5) { $score++ }
            if ($def -eq 5) { $score++ }
            $rows.Add([pscustomobject]@{
                Source = $inputFile.Kind
                Path = $inputFile.Path
                Ordinal = $ordinal
                GlobalIndexCandidate = ([uint64]$first + [uint64]$ordinal)
                Offset = $p
                NameWord = (Read-U32BE $bytes $p)
                DescriptionWord = (Read-U32BE $bytes ($p + 4))
                CategoryWord = (Read-U16BE $bytes ($p + 12))
                Mask = (Read-U32BE $bytes ($p + 16))
                STR = $str; CON = $con; INT = $intelligence; MND = $mnd
                LCK = $lck; HP = $hp; MP = $mp; DEF = $def
                Score = $score
                Hex = (Hex-Row $bytes $p)
            })
        }
    } catch {
        $tableInfo.Add(('ERROR [{0}] {1}: {2}' -f $inputFile.Kind, $inputFile.Path, $_.Exception.Message))
        if ($inputFile.Kind -eq 'BASE') { throw }
    }
}

$outputDir = Join-Path $gameRoot 'Research'
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('speed-boot-candidates-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY SPEED BOOT CANDIDATE REPORT')
    $writer.WriteLine('Inputs: base guard table and loose official source DLC guard tables only.')
    $writer.WriteLine('No game files, saves, archives, packages, or mod settings are changed.')
    $writer.WriteLine('Paths in this report may include your Windows username.')
    $writer.WriteLine(('Base SHA-256 matches recorded clean hash: {0}' -f ($baseHash -eq $expectedBaseHash)))
    if ($baseHash -ne $expectedBaseHash) {
        $writer.WriteLine('WARNING: base differs from recorded clean hash. Results describe the current file, not necessarily vanilla. Do not restore or modify files based on this report alone.')
    }
    $writer.WriteLine('Runtime row interpretation: file offset 20 + ordinal * 78; candidate global index = first + ordinal.')
    $writer.WriteLine('A global index is not necessarily the item ID used in movement code. Name/description words are not decoded.')
    $writer.WriteLine('Category values, stat offsets, and the row interpretation must not be treated as universal or individually confirmed.')
    $writer.WriteLine('In the tested Three 7s row, +54 is confirmed LCK; other stat labels below are hypotheses based on comparisons.')
    $writer.WriteLine('Stat words are unsigned raw big-endian values; negative bonuses or other encodings may not match the ranking.')
    $writer.WriteLine('Sonic screenshot fingerprint: STR +1, CON 0, INT +1, MND 0, LCK 0, HP +5, MP +5, DEF +5.')
    $writer.WriteLine('Score is the number of these eight hypothesized words that match; a score of 8 does not identify an item or prove speed.')
    $writer.WriteLine('No category filter is applied. A zero/partial match does not exclude an item or an alternate layout.')
    $writer.WriteLine('Reported speed tiers: default 1.0; Mercury 1.2; Retro 1.4; Winged/Fuma 1.5; Sonic 1.6. Not independently verified here.')
    $writer.WriteLine('This is not a runtime capture, a movement-code trace, or an exhaustive scan of mod packages or archives.')
    $writer.WriteLine('')
    $writer.WriteLine('=== INPUT TABLES ===')
    foreach ($line in $tableInfo) { $writer.WriteLine($line) }
    if ($dlcFiles.Count -eq 0) { $writer.WriteLine("No official source DLC tables found under: $DlcRoot") }
    foreach ($err in $scanErrors) { $writer.WriteLine(('DLC enumeration error: {0}' -f $err.ToString())) }
    $writer.WriteLine(('Rows successfully scanned: {0}' -f $rows.Count))
    $writer.WriteLine('')
    $writer.WriteLine('=== TOP SONIC STAT CANDIDATES (up to 30; includes ties only if within limit) ===')
    $ranked = @($rows | Sort-Object -Property @{ Expression = 'Score'; Descending = $true }, @{ Expression = 'GlobalIndexCandidate'; Descending = $false }, @{ Expression = 'Path'; Descending = $false } | Select-Object -First 30)
    foreach ($row in $ranked) {
        $writer.WriteLine(('[{0}/8] {1} index?={2} ordinal={3} file+0x{4:X} category=0x{5:X4} mask=0x{6:X8}' -f $row.Score, $row.Source, $row.GlobalIndexCandidate, $row.Ordinal, $row.Offset, $row.CategoryWord, $row.Mask))
        $writer.WriteLine(('  Source: {0}' -f $row.Path))
        $writer.WriteLine(('  STR={0} CON={1} INT={2} MND={3} LCK={4} HP={5} MP={6} DEF={7}' -f $row.STR, $row.CON, $row.INT, $row.MND, $row.LCK, $row.HP, $row.MP, $row.DEF))
        $writer.WriteLine(('  name-word=0x{0:X8} description-word=0x{1:X8}' -f $row.NameWord, $row.DescriptionWord))
        $writer.WriteLine(('  row: {0}' -f $row.Hex))
    }
    $writer.WriteLine('')
    $writer.WriteLine('=== ALL VALID ROWS (raw bytes for subsequent comparison) ===')
    foreach ($row in $rows) {
        $writer.WriteLine(('{0} | {1} | index?={2} ordinal={3} offset=0x{4:X} category=0x{5:X4} mask=0x{6:X8} score={7}/8' -f $row.Source, $row.Path, $row.GlobalIndexCandidate, $row.Ordinal, $row.Offset, $row.CategoryWord, $row.Mask, $row.Score))
        $writer.WriteLine(('  {0}' -f $row.Hex))
    }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Base matches recorded clean hash: $($baseHash -eq $expectedBaseHash)"
Write-Host "Rows scanned: $($rows.Count); official source DLC tables found: $($dlcFiles.Count)"
Write-Host 'Please upload the report. No game files or saves were modified.'

````

## harmonyrecomp/lucky-set/probe-cloned-armor-builder.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [switch]$Inspect,
    [string]$ContentRoot = 'C:\Users\TheGodofCruelty\Documents\harmonyrecomp'
)

$ErrorActionPreference = 'Stop'
$base = Join-Path (Get-Location).ProviderPath 'assets\data\player\guardset.dat'
$research = Join-Path (Get-Location).ProviderPath 'Research'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
if (-not (Test-Path -LiteralPath $base -PathType Leaf)) { throw "Base table not found: $base. Run from the game directory." }
$actualHash = (Get-FileHash -LiteralPath $base -Algorithm SHA256).Hash
if ($actualHash -ne $expectedHash) { throw "Base table hash mismatch: $actualHash. No package was made; disable overlays and investigate." }
[byte[]]$source = [IO.File]::ReadAllBytes($base)
$sourceOffset = 16 + 140 * 78
if ($source.Length -ne 18038 -or [Text.Encoding]::ASCII.GetString($source, 0, 4) -ne 'GURD') { throw 'Unexpected base table size or magic.' }
function Hex([byte[]]$Data, [int]$Start, [int]$Count) {
    return (($Data[$Start..($Start + $Count - 1)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}
if ((Hex $source ($sourceOffset + 4) 8) -ne '00 00 00 99 00 00 00 99' -or
    (Hex $source ($sourceOffset + 58) 2) -ne '00 07' -or
    (Hex $source ($sourceOffset + 70) 4) -ne '00 00 00 00') {
    throw 'Source row fields did not match the expected Three 7s data.'
}
[void](New-Item -ItemType Directory -Path $research -Force)

# Expected byte sequence is calculated independently of the loader output.
# 16-byte recipe header + cloned 78-byte recipe row + explicit four-byte last.
[byte[]]$expected = New-Object byte[] 98
[byte[]]$header = 0x47,0x55,0x52,0x44, 0,0,0,1, 0,0,0,1, 0,0,0,250
[Array]::Copy($header, 0, $expected, 0, 16)
[Array]::Copy($source, $sourceOffset, $expected, 16, 78)
# Candidate header continuation and package-local name/description indices: zero.
[Array]::Clear($expected, 16, 12)
$expected[16 + 58] = 0; $expected[16 + 59] = 99
$expected[16 + 70] = 0; $expected[16 + 71] = 0
$expected[16 + 72] = 4; $expected[16 + 73] = 210
$expected[94] = 0; $expected[95] = 1; $expected[96] = 0; $expected[97] = 210

if (-not $Inspect) {
    Add-Type -AssemblyName System.IO.Compression
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    # Name/description groups are hypotheses; this package is not safe to play.
    $manifest = @'
{
  "format": "hodmod",
  "format_version": 1,
  "id": "lucky-clone-builder-probe",
  "version": 1,
  "title": "Lucky Clone Probe - DO NOT PLAY",
  "summary": "Non-playable clone and text-layout diagnostic; do not start the game while enabled.",
  "author": "Lucky Set research",
  "online": "local-only",
  "warning": "Experimental data. Do not launch while this probe is enabled.",
  "needs": ["packages"],
  "touches": ["guard-index-250-probe"],
  "packages": [{
    "id": "lucky-clone-probe",
    "title": "Clone probe - do not play",
    "built_package": 19,
    "max_package": 63,
    "make": {
      "data/item/guardset_dlc19.dat": {
        "kind": "table-row",
        "params": {
          "from": "data/player/guardset.dat",
          "from_sha256": "E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050",
          "magic": "GURD", "version": 1, "size": 78, "first": 250, "last": 65746,
          "rows": [{
            "row": 140,
            "check": [[4, "u32", 153], [8, "u32", 153], [58, "u16", 7], [70, "u32", 0]],
            "set": [[0, "u32", 0], [4, "u32", 0], [8, "u32", 0], [58, "u16", 99], [70, "u32", 1234]]
          }]
        }
      },
      "data/text/textres19_en.txrc": {
        "kind": "text-bank",
        "params": {
          "lang": "en", "groups": 4,
          "strings": [[2, {"text": "Lucky Armor Probe"}], [3, {"text": "Experimental clone probe."}]]
        }
      }
    }
  }]
}
'@
    $null = $manifest | ConvertFrom-Json
    $destination = Join-Path $research ('lucky-clone-probe-{0}.hodmod' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
    $file = [IO.File]::Open($destination, [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite)
    try {
        $zip = [IO.Compression.ZipArchive]::new($file, [IO.Compression.ZipArchiveMode]::Create, $true)
        try {
            $entry = $zip.CreateEntry('hodmod.json')
            $writer = [IO.StreamWriter]::new($entry.Open(), [Text.UTF8Encoding]::new($false))
            try { $writer.Write($manifest) } finally { $writer.Dispose() }
        } finally { $zip.Dispose() }
    } finally { $file.Dispose() }
    Write-Host "Created: $destination"
    Write-Host 'DO NOT PLAY. Disable the earlier probe, import this package, enable it, and apply/install without starting the game.'
    Write-Host 'Then run this script with -Inspect. Disable and apply the probe before normal play.'
    return
}

if (-not (Test-Path -LiteralPath $ContentRoot -PathType Container)) { throw "Content root not found: $ContentRoot" }
$resolved = (Resolve-Path -LiteralPath $ContentRoot).ProviderPath
$output = Join-Path $research ('lucky-clone-output-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$out = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $out.WriteLine('Lucky clone probe: read-only comparison; do not launch the game with the probe enabled')
    $out.WriteLine("Content root: $resolved")
    $out.WriteLine("Base SHA-256: $actualHash")
    $out.WriteLine('Expected: cloned source recipe row 140 with requested overrides; one-row GURD first=250.')
    $out.WriteLine('A matching table confirms bytes only, not registration, text lookup, shop behavior or save safety.')
    $errors = @()
    $candidates = @(Get-ChildItem -LiteralPath $resolved -Recurse -File -Filter 'guardset*.dat' -ErrorAction SilentlyContinue -ErrorVariable +errors)
    $out.WriteLine(('Guard table candidates: {0}; enumeration errors: {1}' -f $candidates.Count, $errors.Count))
    foreach ($err in $errors) { $out.WriteLine(('SCAN ERROR: {0}' -f $err.ToString())) }
    $found = 0
    foreach ($candidate in $candidates) {
        if ($candidate.Length -ne 98) { continue }
        try {
            [byte[]]$data = [IO.File]::ReadAllBytes($candidate.FullName)
            if ((Hex $data 0 16) -ne (Hex $expected 0 16)) { continue }
            $found++
            $out.WriteLine('')
            $out.WriteLine(('Candidate: {0}' -f $candidate.FullName))
            $out.WriteLine(('SHA-256: {0}' -f (Get-FileHash -LiteralPath $candidate.FullName -Algorithm SHA256).Hash))
            $differences = New-Object 'System.Collections.Generic.List[string]'
            for ($i = 0; $i -lt 98; $i++) {
                if ($data[$i] -ne $expected[$i]) { $differences.Add(('{0:X2}: expected {1:X2}, found {2:X2}' -f $i,$expected[$i],$data[$i])) }
            }
            $out.WriteLine(('Exact expected clone bytes: {0}; differing bytes: {1}' -f ($differences.Count -eq 0), $differences.Count))
            foreach ($difference in @($differences | Select-Object -First 24)) { $out.WriteLine("  $difference") }
            if ($differences.Count -gt 24) { $out.WriteLine('  Further differences omitted.') }
            for ($i = 0; $i -lt $data.Length; $i += 16) {
                $out.WriteLine(('{0:X4}: {1}' -f $i, (Hex $data $i ([Math]::Min(16, $data.Length - $i)))))
            }
            $dataDir = Split-Path -Parent (Split-Path -Parent $candidate.FullName)
            $textDir = Join-Path $dataDir 'text'
            if (Test-Path -LiteralPath $textDir -PathType Container) {
                foreach ($bank in @(Get-ChildItem -LiteralPath $textDir -File -Filter 'textres*_en.txrc')) {
                    $out.WriteLine(('English bank: {0}; bytes={1}; SHA-256={2}' -f $bank.FullName,$bank.Length,(Get-FileHash -LiteralPath $bank.FullName -Algorithm SHA256).Hash))
                }
            } else { $out.WriteLine('No sibling text directory.') }
        } catch { $out.WriteLine(('FILE ERROR: {0}: {1}' -f $candidate.FullName,$_.ToString())) }
    }
    $out.WriteLine('')
    $out.WriteLine(('First=250 one-row GURD candidates: {0}' -f $found))
    if ($found -eq 0) { $out.WriteLine('No candidate found. Check loader status and whether installation was applied; do not launch.') }
} finally { $out.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Upload the report; disable this diagnostic and apply before normal play.'

````

## harmonyrecomp/lucky-set/probe-package-builder.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [switch]$Inspect,
    [string]$LoaderData = '.\HoD Editor\HoD Editor Files\tools\modloader\loader_data'
)

$ErrorActionPreference = 'Stop'
$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)

# This is an intentionally invalid GAME DATA probe, not an armor mod.
# Never start the game with it enabled. Its marker bytes are not valid item fields.
if (-not $Inspect) {
    Add-Type -AssemblyName System.IO.Compression
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $manifest = @'
{
  "format": "hodmod",
  "format_version": 1,
  "id": "lucky-builder-probe",
  "version": 1,
  "title": "Lucky Builder Probe - DO NOT PLAY",
  "summary": "Non-playable diagnostic for package recipe output. Do not launch the game while enabled.",
  "author": "Lucky Set research",
  "online": "local-only",
  "warning": "Invalid diagnostic item data. Do not start the game while this probe is enabled.",
  "needs": ["packages"],
  "touches": ["guard-index-250-probe"],
  "packages": [
    {
      "id": "lucky-probe",
      "title": "Builder probe - do not play",
      "built_package": 19,
      "max_package": 63,
      "make": {
        "data/item/guardset_dlc19.dat": {
          "kind": "table-row",
          "params": {
            "magic": "GURD",
            "version": 1,
            "size": 78,
            "first": 250,
            "last": 65746,
            "rows": [
              {
                "blank": true,
                "set": [
                  [0, "u32", 287454020],
                  [4, "u32", 1432778632],
                  [8, "u32", 131072],
                  [58, "u16", 99],
                  [70, "u32", 1234]
                ],
                "text_ids": [8]
              }
            ]
          }
        },
        "data/text/textres19_en.txrc": {
          "kind": "text-bank",
          "params": {
            "lang": "en",
            "groups": 4,
            "strings": [
              [2, {"text": "Lucky Probe Name"}],
              [3, {"text": "Lucky Probe Description"}]
            ]
          }
        }
      }
    }
  ]
}
'@
    # Fail locally on malformed JSON. Loader compatibility is a separate test.
    $null = $manifest | ConvertFrom-Json
    $destination = Join-Path $research ('lucky-builder-probe-{0}.hodmod' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
    $file = [System.IO.File]::Open($destination, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::ReadWrite)
    try {
        $zip = [System.IO.Compression.ZipArchive]::new($file, [System.IO.Compression.ZipArchiveMode]::Create, $true)
        try {
            $entry = $zip.CreateEntry('hodmod.json')
            $writer = [System.IO.StreamWriter]::new($entry.Open(), [System.Text.UTF8Encoding]::new($false))
            try { $writer.Write($manifest) } finally { $writer.Dispose() }
        } finally { $zip.Dispose() }
    } finally { $file.Dispose() }
    Write-Host "Created: $destination"
    Write-Host 'DIAGNOSTIC ONLY: import/build if possible, but DO NOT start the game with the probe enabled.'
    Write-Host 'After the loader builds it, run this script again with -Inspect.'
    return
}

function Read-U32BE([byte[]]$Data, [int]$Offset) {
    if ($Offset -lt 0 -or $Offset + 4 -gt $Data.Length) { throw 'Out-of-bounds u32 read.' }
    return [uint32](([uint64]$Data[$Offset] * 16777216) + ([uint64]$Data[$Offset + 1] * 65536) + ([uint64]$Data[$Offset + 2] * 256) + [uint64]$Data[$Offset + 3])
}
function Get-Hex([byte[]]$Data, [int]$Offset, [int]$Count) {
    if ($Offset -lt 0 -or $Count -lt 1 -or $Offset + $Count -gt $Data.Length) { return '[out of bounds]' }
    return (($Data[$Offset..($Offset + $Count - 1)] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}

$resolved = (Resolve-Path -LiteralPath $LoaderData).ProviderPath
$report = Join-Path $research ('lucky-builder-output-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [System.IO.File]::Open($report, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write)
$writer = [System.IO.StreamWriter]::new($stream, [System.Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Lucky builder probe: read-only inspection of generated files')
    $writer.WriteLine(('Loader data: {0}' -f $resolved))
    $writer.WriteLine('Search: guardset_dlc*.dat containing 11 22 33 44 55 66 77 88.')
    $writer.WriteLine('A missing match can mean the loader has not generated output, or writes it elsewhere.')
    $writer.WriteLine('This cannot establish item text lookup or in-game safety.')
    $writer.WriteLine('')
    $matches = 0
    $candidates = @(Get-ChildItem -LiteralPath $resolved -Recurse -File -Filter 'guardset_dlc*.dat' -ErrorAction SilentlyContinue)
    foreach ($candidate in $candidates) {
        # Ignore huge/unexpected files rather than read them into memory.
        if ($candidate.Length -lt 24 -or $candidate.Length -gt 1048576) { continue }
        $data = [System.IO.File]::ReadAllBytes($candidate.FullName)
        $markerAt = -1
        for ($i = 0; $i -le $data.Length - 8; $i++) {
            if ($data[$i] -eq 0x11 -and $data[$i+1] -eq 0x22 -and $data[$i+2] -eq 0x33 -and $data[$i+3] -eq 0x44 -and
                $data[$i+4] -eq 0x55 -and $data[$i+5] -eq 0x66 -and $data[$i+6] -eq 0x77 -and $data[$i+7] -eq 0x88) {
                $markerAt = $i
                break
            }
        }
        if ($markerAt -lt 0) { continue }
        $matches++
        $writer.WriteLine(('=== {0} ===' -f $candidate.FullName))
        $writer.WriteLine(('SHA-256: {0}' -f (Get-FileHash -LiteralPath $candidate.FullName -Algorithm SHA256).Hash))
        $writer.WriteLine(('Length={0}; marker offset=0x{1:X}; first=0x{2:X}' -f $data.Length, $markerAt, (Read-U32BE $data 12)))
        $writer.WriteLine(('Magic={0}; version={1}; count={2}' -f [Text.Encoding]::ASCII.GetString($data, 0, 4), (Read-U32BE $data 4), (Read-U32BE $data 8)))
        $writer.WriteLine(('At recipe row +8:  {0}' -f (Get-Hex $data ($markerAt + 8) 4)))
        $writer.WriteLine(('At recipe row +58: {0}' -f (Get-Hex $data ($markerAt + 58) 2)))
        $writer.WriteLine(('At recipe row +70: {0}' -f (Get-Hex $data ($markerAt + 70) 4)))
        $writer.WriteLine(('Final 4 bytes:     {0}' -f (Get-Hex $data ($data.Length - 4) 4)))
        if ($data.Length -le 512) {
            for ($offset = 0; $offset -lt $data.Length; $offset += 16) {
                $writer.WriteLine(('{0:X4}: {1}' -f $offset, (Get-Hex $data $offset ([Math]::Min(16, $data.Length - $offset)))))
            }
        }
        $textDir = Join-Path (Split-Path -Parent (Split-Path -Parent $candidate.FullName)) 'text'
        if (Test-Path -LiteralPath $textDir -PathType Container) {
            $banks = @(Get-ChildItem -LiteralPath $textDir -File -Filter 'textres*_en.txrc')
            foreach ($bank in $banks) {
                $writer.WriteLine(('Nearby English text bank: {0}; bytes={1}; SHA-256={2}' -f $bank.FullName, $bank.Length, (Get-FileHash -LiteralPath $bank.FullName -Algorithm SHA256).Hash))
            }
            if ($banks.Count -eq 0) { $writer.WriteLine('No English text bank beside this table.') }
        } else { $writer.WriteLine('No sibling data/text folder beside this table.') }
        $writer.WriteLine('')
    }
    $writer.WriteLine(('Guard table candidates scanned: {0}; probe marker matches: {1}' -f $candidates.Count, $matches))
    $guard = Join-Path (Get-Location).ProviderPath 'assets\data\player\guardset.dat'
    if (Test-Path -LiteralPath $guard -PathType Leaf) {
        $writer.WriteLine(('Current base guardset SHA-256: {0}' -f (Get-FileHash -LiteralPath $guard -Algorithm SHA256).Hash))
    }
} finally { $writer.Dispose() }
Write-Host "Report saved: $report"
Write-Host 'Upload the report. If there is no match, also share the loader status/error; do not start the game.'

````

## harmonyrecomp/lucky-set/probe-rex-clang-link.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

$root = (Get-Location).Path
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'

foreach ($path in @($include, $library, $clang, $vsDevCmd)) {
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Required path not found: $path"
    }
}

$research = Join-Path $root 'Research'
$probeDir = Join-Path $research ('rex-clang-link-check-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $probeDir -Force | Out-Null

$source = @'
#include <filesystem>
#include <string_view>
#include <utility>
#include <rex/runtime.h>

// Compile and link only; the build script does not run this program.
int main(int argc, char**) {
    if (argc == 1) return 0;

    rex::Runtime runtime(std::filesystem::path("."));
    rex::RuntimeConfig config;
    config.tool_mode = true;

    auto setupStatus = runtime.Setup(std::move(config));
    auto loadStatus = runtime.LoadXexImage(std::string_view("unused"));
    auto* base = runtime.virtual_membase();
    runtime.Shutdown();
    return static_cast<int>(setupStatus != 0 || loadStatus != 0 || base == nullptr);
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII

# The tested DLL CRT setting plus targeted libcmt exclusion produced a clean link.
# This is a build-only probe; clean linkage does not establish runtime safety.
$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host '=== Compile and link output ==='
Push-Location $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was not run.'

````

## harmonyrecomp/lucky-set/probe-rex-equipment-slot-map-reconstructed.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. This script copies assets and builds only.
# It does not run the executable or initialize the runtime.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$runtimeDll = Join-Path $root 'rexruntime.dll'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $registryObject, $vsDevCmd, $runtimeDll)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}
$runtimeHash = (Get-FileHash -LiteralPath $runtimeDll -Algorithm SHA256).Hash
if ($runtimeHash -ne '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD') {
    throw "Unexpected game-root rexruntime.dll SHA-256: $runtimeHash"
}
Write-Host "Game-root runtime SHA-256: $runtimeHash (actual loaded path must be checked at run time)"

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-equipment-slot-map-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$game = Join-Path $sandbox 'game'
$guestDir = Join-Path $game 'data\player_dll'
foreach ($dir in @($guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}
Set-Content -LiteralPath (Join-Path $sandbox 'probe-sandbox.marker') -Value 'rex-equipment-slot-map-probe' -Encoding ASCII

$copies = @(
    @{ Source = (Join-Path $root 'assets\default.xex'); Target = (Join-Path $game 'default.xex'); Hash = '0D625B8143E6F25ACA7FA483FBD4B649CD01BCD446BB26B78A0EE25B46E66DD8' },
    @{ Source = (Join-Path $root 'assets\default.xexp'); Target = (Join-Path $game 'default.xexp'); Hash = '4228A979F7FF7542F56B337E6606E7B4D2FF6BD228CE480034A54CF7DBD0BD27' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dll'); Target = (Join-Path $guestDir 'dllSoma.dll'); Hash = '2C552BA776432DFB2D23A8A2E0ADD9792D9F62F4093257235153669D895D9AF0' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dllp'); Target = (Join-Path $guestDir 'dllSoma.dllp'); Hash = '01179CC9DDF658FF1EC818554EC62A108537F946B015C79AB368CA072481DD56' },
    @{ Source = (Join-Path $root 'harmonyrecomp_dllSoma.dll'); Target = (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll'); Hash = '379F787D4C9570A2D4B2DF65F2239FE1CFE75EBAC1D2F76D6BA721A967B275C0' }
)
foreach ($copy in $copies) {
    if (-not (Test-Path -LiteralPath $copy.Source -PathType Leaf)) {
        throw "Required source file not found: $($copy.Source)"
    }
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    if ($sourceHash -ne $copy.Hash) {
        throw "Unexpected SHA-256 for $($copy.Source): $sourceHash"
    }
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Target
    $targetHash = (Get-FileHash -LiteralPath $copy.Target -Algorithm SHA256).Hash
    if ($targetHash -ne $copy.Hash) { throw "Copy hash mismatch: $($copy.Target)" }
    Write-Host "Verified SHA-256 $targetHash : $($copy.Target)"
}

$source = @'
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <cstdint>
#include <cstdlib>
#include <exception>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/module.h>
#include <rex/system/xmemory.h>
#include <iomanip>
#include <rex/logging.h>
#include <rex/system/kernel_state.h>
#include <rex/system/user_module.h>

void RegisterRecompiledModules(rex::system::KernelState*);

static void ReportModulePath(const wchar_t* name, const char* label) {
    HMODULE module = GetModuleHandleW(name);
    if (!module) {
        std::cout << label << ": not found by this module name\n";
        return;
    }
    wchar_t path[32768] = {};
    const DWORD length = GetModuleFileNameW(module, path, 32768);
    if (length == 0 || length >= 32768) {
        std::cout << label << ": loaded, but path lookup failed or was truncated\n";
        return;
    }
    std::cout << label << ": " << std::filesystem::path(path) << '\n';
}

// All addresses below are GUEST addresses except the explicit host pointer.
// Checks are snapshots, not a guarantee against concurrent mapping changes.
static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor, std::uint32_t slot) {
    // Guest address supplied by the bounded caller below.
    const std::uint64_t end = std::uint64_t(slot) + 4; // exclusive
    auto* memory = runtime.memory();
    if (!processor || !memory) {
        std::cerr << "Slot skipped: processor or memory is null.\n";
        return false;
    }
    const std::uint64_t base = processor->base_address();
    const std::uint64_t imageSize = processor->image_size();
    const std::uint64_t imageEnd = base + imageSize;
    std::cout << "Processor image: base=0x" << std::hex << base
              << " size=0x" << imageSize << " end(exclusive)=0x" << imageEnd
              << "; candidate=0x" << slot << std::dec << '\n';
    if (!imageSize || imageEnd > 0x100000000ULL || std::uint64_t(slot) < base || end > imageEnd) {
        std::cerr << "Slot skipped: four-byte range is outside processor image.\n";
        return false;
    }

    std::uintptr_t firstHost = 0;
    for (std::uint32_t i = 0; i < 4; ++i) {
        const std::uint32_t guest = slot + i;
        auto* heap = memory->LookupHeap(guest);
        if (!heap || guest < heap->heap_base() ||
            std::uint64_t(guest) - heap->heap_base() >= heap->heap_size()) {
            std::cerr << "Slot skipped: guest byte lacks a valid heap.\n";
            return false;
        }
        rex::memory::HeapAllocationInfo info{};
        if (!heap->QueryRegionInfo(guest, &info)) {
            std::cerr << "Slot skipped: guest region query failed.\n";
            return false;
        }
        std::cout << "Guest 0x" << std::hex << guest << " state=0x" << info.state
                  << " protect=0x" << info.protect << std::dec << '\n';
        if (!(info.state & rex::memory::kMemoryAllocationCommit) ||
            !(info.protect & rex::memory::kMemoryProtectRead)) {
            std::cerr << "Slot skipped: guest byte not committed and readable.\n";
            return false;
        }
        // Translate each byte independently; do not assume a region-size query
        // proves that an unaligned four-byte span is fully committed.
        const auto host = reinterpret_cast<std::uintptr_t>(memory->TranslateVirtual(guest));
        if (!host || (i && (firstHost > UINTPTR_MAX - i || host != firstHost + i))) {
            std::cerr << "Slot skipped: host translation null, overflowed, or noncontiguous.\n";
            return false;
        }
        if (!i) firstHost = host;
        MEMORY_BASIC_INFORMATION mbi{};
        if (VirtualQuery(reinterpret_cast<const void*>(host), &mbi, sizeof(mbi)) != sizeof(mbi)) {
            std::cerr << "Slot skipped: VirtualQuery failed, error=" << GetLastError() << '\n';
            return false;
        }
        const auto regionBase = reinterpret_cast<std::uintptr_t>(mbi.BaseAddress);
        const DWORD p = mbi.Protect;
        const DWORD kind = p & 0xFFu;
        const bool readable = kind == PAGE_READONLY || kind == PAGE_READWRITE ||
            kind == PAGE_WRITECOPY || kind == PAGE_EXECUTE_READ ||
            kind == PAGE_EXECUTE_READWRITE || kind == PAGE_EXECUTE_WRITECOPY;
        std::cout << "Host byte " << i << ": state=0x" << std::hex << mbi.State
                  << " protect=0x" << p << std::dec << '\n';
        if (host < regionBase || host - regionBase >= mbi.RegionSize ||
            mbi.State != MEM_COMMIT || (p & PAGE_GUARD) || !readable) {
            std::cerr << "Slot skipped: host mapping not committed and readable.\n";
            return false;
        }
    }

    unsigned char bytes[4]{};
    SIZE_T read = 0;
    if (!ReadProcessMemory(GetCurrentProcess(), reinterpret_cast<const void*>(firstHost),
                           bytes, sizeof(bytes), &read) || read != sizeof(bytes)) {
        std::cerr << "Slot read failed or was partial; bytes=" << read
                  << " error=" << GetLastError() << '\n';
        return false;
    }
    const std::uint32_t value = (std::uint32_t(bytes[0]) << 24) |
        (std::uint32_t(bytes[1]) << 16) | (std::uint32_t(bytes[2]) << 8) |
        std::uint32_t(bytes[3]);
    std::cout << "Slot raw bytes:" << std::hex << std::uppercase << std::setfill('0');
    for (const auto byte : bytes) std::cout << ' ' << std::setw(2) << unsigned(byte);
    std::cout << "; big-endian u32=0x" << std::setw(8) << value
              << std::dec << std::setfill(' ') << '\n';
    std::cout << "Value is an unverified guest word, not a proven call target.\n";
    return true;
}

int wmain() {
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto cache = sandbox / "cache";
        const auto player = game / "data" / "player_dll";
        std::string marker;
        std::ifstream markerFile(sandbox / "probe-sandbox.marker");
        std::getline(markerFile, marker);
        if (marker != "rex-equipment-slot-map-probe" ||
            !std::filesystem::is_directory(user) || !std::filesystem::is_directory(cache) ||
            !std::filesystem::is_regular_file(game / "default.xex") ||
            !std::filesystem::is_regular_file(game / "default.xexp") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dll") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dllp")) {
            std::cerr << "Run only from the prepared main-Soma sandbox with all required files.\n";
            return 10;
        }
        if (_putenv_s("REX_XEX_APPLY_PATCHES", "1") != 0) {
            std::cerr << "Could not set the process-local patch variable.\n";
            return 11;
        }
        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced tool mode; no PPCImageInfo or game function mappings.\n";
        std::cout << "Patching requested; application is unverified.\n";
        ReportModulePath(L"rexruntime.dll", "Loaded rexruntime.dll");
        ReportModulePath(L"harmonyrecomp_dllSoma.dll", "Native Soma before load");

        // Both game and update roots refer to the isolated copied assets.
        // The file is confined to the selected sandbox working directory.
        // Header declarations do not guarantee that every loader error is logged.
        const auto logPath = (sandbox / "rex-runtime-debug.log").string();
        std::cout << "Requesting debug log: " << logPath << '\n';
        rex::InitLogging(logPath.c_str(), spdlog::level::debug);
        struct LoggingGuard {
            ~LoggingGuard() noexcept {
                try { rex::ShutdownLogging(); } catch (...) {}
            }
        } loggingGuard;
        std::cout << "InitLogging returned.\n";
        rex::Runtime runtime(game, user, game, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto setupStatus = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(setupStatus) << std::dec << '\n';
        if (setupStatus != 0) return 12;
        auto* kernel = runtime.kernel_state();
        if (!kernel) {
            std::cerr << "Kernel state is null.\n";
            runtime.Shutdown();
            return 13;
        }
        RegisterRecompiledModules(kernel);
        const auto registry = kernel->FindRecompiledModule("data/player_dll/dllsoma.dll");
        std::cout << "Exact Soma registry entry: " << (registry ? "present" : "absent") << '\n';
        if (!registry) {
            runtime.Shutdown();
            return 14;
        }
        {
            auto executable = kernel->GetExecutableModule();
            std::cout << "Executable before main load: " << (executable ? "present" : "absent") << '\n';
        }
        std::cout << "Requesting LoadXexImage(game:\\default.xex)...\n";
        const auto mainStatus = runtime.LoadXexImage("game:\\default.xex");
        std::cout << "LoadXexImage status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(mainStatus) << std::dec << '\n';
        bool hasExecutable = false;
        {
            auto executable = kernel->GetExecutableModule();
            hasExecutable = static_cast<bool>(executable);
            std::cout << "Executable after main load: " << (hasExecutable ? "present" : "absent") << '\n';
        }
        if (mainStatus != 0 || !hasExecutable) {
            std::cerr << "Main load failed or executable reference absent; skipping Soma.\n";
            runtime.Shutdown();
            return 15;
        }

        // Candidate path as in the earlier probe. false does not guarantee
        // absence of other guest/native/runtime code execution or side effects.
        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";
        constexpr auto loadCandidate = "game:\\data\\player_dll\\dllSoma.dll";
        // Measure VFS state after the main XEX load; do not explicitly open it.
        auto* vfs = runtime.file_system();
        std::cout << "Post-main VFS: " << (vfs ? "present" : "null") << '\n';
        auto* entry = vfs ? vfs->ResolvePath(candidate) : nullptr;
        std::cout << "Post-main Soma resolution: " << (entry ? "entry" : "null") << '\n';
        if (entry) {
            std::cout << "Post-main entry name: " << entry->name() << '\n'
                      << "Post-main entry path: " << entry->path() << '\n'
                      << "Post-main entry size: " << entry->size() << '\n';
        }
        std::cout << "Requesting LoadUserModule(call_entry=false): " << loadCandidate << '\n';
        bool loaded = false;
        bool inspected = false;
        {
            auto module = kernel->LoadUserModule(loadCandidate, false);
            std::cout << "LoadUserModule returned: " << (module ? "non-null" : "null") << '\n';
            ReportModulePath(L"harmonyrecomp_dllSoma.dll", "Native Soma after load");
            if (module) {
                loaded = true;
                std::cout << "Module name: " << module->name() << '\n';
                std::cout << "Module path: " << module->path() << '\n';
                std::cout << "Processor-module pointer: "
                          << (module->processor_module() ? "non-null" : "null") << '\n';
                // The addresses below are in the main executable, not Soma.
                // Retain the reference until the bounded reads are complete.
                auto mainImage = kernel->GetExecutableModule();
                if (!mainImage || !mainImage->processor_module()) {
                    std::cerr << "Main executable or processor module unavailable; no read.\n";
                    inspected = false;
                } else {
                    auto* mainProcessor = mainImage->processor_module();
                    inspected = true;
                    constexpr std::uint32_t table = 0x821CA4F0;
                    for (std::uint32_t i = 0; i < 15; ++i) {
                        std::cout << "Equipment slot-map word index " << i << '\n';
                        if (!InspectCandidate(runtime, mainProcessor, table + 4 * i)) {
                            inspected = false;
                            break;
                        }
                    }
                }
            }
            // Release our reference before runtime shutdown; no explicit unload.
        }
        std::cout << "No explicit launch or unload requested. Calling Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return !loaded ? 16 : (inspected ? 0 : 17);
    } catch (const std::exception& e) {
        std::cerr << "C++ exception: " << e.what() << '\n';
        return 20;
    } catch (...) {
        std::cerr << "Unknown C++ exception.\n";
        return 21;
    }
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII
$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$registryObject" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host "Sandbox folder: $sandbox"
Write-Host '=== Compile and link output ==='
Push-Location -LiteralPath $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was NOT run. Do not run it yet.'
if ($buildExitCode -ne 0) { throw "Main-Soma probe build failed with exit code $buildExitCode." }

````

## harmonyrecomp/lucky-set/probe-rex-executable-module-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. Builds the diagnostic but does NOT run it.
# A later execution initializes a runtime in a separate sandbox; it does not
# intentionally load default.xex, Soma, or any other guest module.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$guestDll = Join-Path $root 'assets\data\player_dll\dllSoma.dll'
$guestPatch = Join-Path $root 'assets\data\player_dll\dllSoma.dllp'
$nativeDll = Join-Path $root 'harmonyrecomp_dllSoma.dll'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $registryObject, $vsDevCmd, $guestDll, $guestPatch, $nativeDll)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-executable-module-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$guestDir = Join-Path $sandbox 'game\data\player_dll'
foreach ($dir in @($probeDir, $guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'update'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}

# Match the earlier reduced probe's isolated asset layout and capitalization.
$copies = @(
    @{ Source = $guestDll; Target = (Join-Path $guestDir 'dllSoma.dll') },
    @{ Source = $guestPatch; Target = (Join-Path $guestDir 'dllSoma.dllp') },
    @{ Source = $nativeDll; Target = (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll') }
)
foreach ($copy in $copies) {
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Target
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    $targetHash = (Get-FileHash -LiteralPath $copy.Target -Algorithm SHA256).Hash
    if ($sourceHash -ne $targetHash) { throw "Copy hash mismatch: $($copy.Target)" }
    Write-Host "Verified SHA-256 $targetHash : $($copy.Target)"
}

$source = @'
#include <cstdint>
#include <exception>
#include <filesystem>
#include <iomanip>
#include <iostream>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/kernel_state.h>
#include <rex/system/user_module.h>

void RegisterRecompiledModules(rex::system::KernelState*);

int main() {
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        // Execute only with the dedicated sandbox as the working directory.
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto update = sandbox / "update";
        const auto cache = sandbox / "cache";
        for (const auto& dir : {game, user, update, cache}) {
            if (!std::filesystem::is_directory(dir)) {
                std::cerr << "Missing sandbox directory: " << dir << '\n';
                return 10;
            }
        }
        if (!std::filesystem::is_regular_file(game / "data" / "player_dll" / "dllSoma.dll")) {
            std::cerr << "Sandbox Soma guest DLL is missing.\n";
            return 11;
        }

        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced setup: no default.xex and no module load.\n";
        rex::Runtime runtime(game, user, update, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto status = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(status) << std::dec << '\n';
        if (status != 0) return 12;

        auto* kernel = runtime.kernel_state();
        if (!kernel) {
            std::cerr << "Kernel state is null.\n";
            runtime.Shutdown();
            return 13;
        }
        RegisterRecompiledModules(kernel);
        const auto registry = kernel->FindRecompiledModule("data/player_dll/dllsoma.dll");
        std::cout << "Exact Soma registry entry: " << (registry ? "present" : "absent") << '\n';

        // Release the returned reference before shutting down the runtime.
        {
            auto executable = kernel->GetExecutableModule();
            std::cout << "Executable module after reduced setup: "
                      << (executable ? "present" : "absent") << '\n';
        }
        std::cout << "No module load was requested. Calling Runtime::Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return registry ? 0 : 14;
    } catch (const std::exception& e) {
        std::cerr << "C++ exception: " << e.what() << '\n';
        return 20;
    } catch (...) {
        std::cerr << "Unknown C++ exception.\n";
        return 21;
    }
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII
$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$registryObject" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host "Sandbox folder: $sandbox"
Write-Host '=== Compile and link output ==='
Push-Location $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was NOT run. Do not run it yet.'
if ($buildExitCode -ne 0) { throw "Executable-module probe build failed with exit code $buildExitCode." }

````

## harmonyrecomp/lucky-set/probe-rex-index10-name-derived-d61aea51763a4543ab46f55b7893389c.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. This script copies assets and builds only.
# It does not run the executable or initialize the runtime.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$runtimeDll = Join-Path $root 'rexruntime.dll'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $registryObject, $vsDevCmd, $runtimeDll)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}
$runtimeHash = (Get-FileHash -LiteralPath $runtimeDll -Algorithm SHA256).Hash
if ($runtimeHash -ne '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD') {
    throw "Unexpected game-root rexruntime.dll SHA-256: $runtimeHash"
}
Write-Host "Game-root runtime SHA-256: $runtimeHash (actual loaded path must be checked at run time)"

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-index10-name-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$game = Join-Path $sandbox 'game'
$guestDir = Join-Path $game 'data\player_dll'
foreach ($dir in @($guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}
Set-Content -LiteralPath (Join-Path $sandbox 'probe-sandbox.marker') -Value 'rex-index10-name-probe' -Encoding ASCII

$copies = @(
    @{ Source = (Join-Path $root 'assets\default.xex'); Target = (Join-Path $game 'default.xex'); Hash = '0D625B8143E6F25ACA7FA483FBD4B649CD01BCD446BB26B78A0EE25B46E66DD8' },
    @{ Source = (Join-Path $root 'assets\default.xexp'); Target = (Join-Path $game 'default.xexp'); Hash = '4228A979F7FF7542F56B337E6606E7B4D2FF6BD228CE480034A54CF7DBD0BD27' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dll'); Target = (Join-Path $guestDir 'dllSoma.dll'); Hash = '2C552BA776432DFB2D23A8A2E0ADD9792D9F62F4093257235153669D895D9AF0' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dllp'); Target = (Join-Path $guestDir 'dllSoma.dllp'); Hash = '01179CC9DDF658FF1EC818554EC62A108537F946B015C79AB368CA072481DD56' },
    @{ Source = (Join-Path $root 'harmonyrecomp_dllSoma.dll'); Target = (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll'); Hash = '379F787D4C9570A2D4B2DF65F2239FE1CFE75EBAC1D2F76D6BA721A967B275C0' }
)
foreach ($copy in $copies) {
    if (-not (Test-Path -LiteralPath $copy.Source -PathType Leaf)) {
        throw "Required source file not found: $($copy.Source)"
    }
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    if ($sourceHash -ne $copy.Hash) {
        throw "Unexpected SHA-256 for $($copy.Source): $sourceHash"
    }
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Target
    $targetHash = (Get-FileHash -LiteralPath $copy.Target -Algorithm SHA256).Hash
    if ($targetHash -ne $copy.Hash) { throw "Copy hash mismatch: $($copy.Target)" }
    Write-Host "Verified SHA-256 $targetHash : $($copy.Target)"
}

$source = @'
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <cstdint>
#include <cstdlib>
#include <exception>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/module.h>
#include <rex/system/xmemory.h>
#include <iomanip>
#include <rex/logging.h>
#include <rex/system/kernel_state.h>
#include <rex/system/user_module.h>

void RegisterRecompiledModules(rex::system::KernelState*);

static void ReportModulePath(const wchar_t* name, const char* label) {
    HMODULE module = GetModuleHandleW(name);
    if (!module) {
        std::cout << label << ": not found by this module name\n";
        return;
    }
    wchar_t path[32768] = {};
    const DWORD length = GetModuleFileNameW(module, path, 32768);
    if (length == 0 || length >= 32768) {
        std::cout << label << ": loaded, but path lookup failed or was truncated\n";
        return;
    }
    std::cout << label << ": " << std::filesystem::path(path) << '\n';
}

// All addresses below are GUEST addresses except the explicit host pointer.
// Checks are snapshots, not a guarantee against concurrent mapping changes.
static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor, std::uint32_t slot) {
    // Guest address supplied by the bounded caller below.
    const std::uint64_t end = std::uint64_t(slot) + 4; // exclusive
    auto* memory = runtime.memory();
    if (!processor || !memory) {
        std::cerr << "Slot skipped: processor or memory is null.\n";
        return false;
    }
    const std::uint64_t base = processor->base_address();
    const std::uint64_t imageSize = processor->image_size();
    const std::uint64_t imageEnd = base + imageSize;
    std::cout << "Processor image: base=0x" << std::hex << base
              << " size=0x" << imageSize << " end(exclusive)=0x" << imageEnd
              << "; candidate=0x" << slot << std::dec << '\n';
    if (!imageSize || imageEnd > 0x100000000ULL || std::uint64_t(slot) < base || end > imageEnd) {
        std::cerr << "Slot skipped: four-byte range is outside processor image.\n";
        return false;
    }

    std::uintptr_t firstHost = 0;
    for (std::uint32_t i = 0; i < 4; ++i) {
        const std::uint32_t guest = slot + i;
        auto* heap = memory->LookupHeap(guest);
        if (!heap || guest < heap->heap_base() ||
            std::uint64_t(guest) - heap->heap_base() >= heap->heap_size()) {
            std::cerr << "Slot skipped: guest byte lacks a valid heap.\n";
            return false;
        }
        rex::memory::HeapAllocationInfo info{};
        if (!heap->QueryRegionInfo(guest, &info)) {
            std::cerr << "Slot skipped: guest region query failed.\n";
            return false;
        }
        std::cout << "Guest 0x" << std::hex << guest << " state=0x" << info.state
                  << " protect=0x" << info.protect << std::dec << '\n';
        if (!(info.state & rex::memory::kMemoryAllocationCommit) ||
            !(info.protect & rex::memory::kMemoryProtectRead)) {
            std::cerr << "Slot skipped: guest byte not committed and readable.\n";
            return false;
        }
        // Translate each byte independently; do not assume a region-size query
        // proves that an unaligned four-byte span is fully committed.
        const auto host = reinterpret_cast<std::uintptr_t>(memory->TranslateVirtual(guest));
        if (!host || (i && (firstHost > UINTPTR_MAX - i || host != firstHost + i))) {
            std::cerr << "Slot skipped: host translation null, overflowed, or noncontiguous.\n";
            return false;
        }
        if (!i) firstHost = host;
        MEMORY_BASIC_INFORMATION mbi{};
        if (VirtualQuery(reinterpret_cast<const void*>(host), &mbi, sizeof(mbi)) != sizeof(mbi)) {
            std::cerr << "Slot skipped: VirtualQuery failed, error=" << GetLastError() << '\n';
            return false;
        }
        const auto regionBase = reinterpret_cast<std::uintptr_t>(mbi.BaseAddress);
        const DWORD p = mbi.Protect;
        const DWORD kind = p & 0xFFu;
        const bool readable = kind == PAGE_READONLY || kind == PAGE_READWRITE ||
            kind == PAGE_WRITECOPY || kind == PAGE_EXECUTE_READ ||
            kind == PAGE_EXECUTE_READWRITE || kind == PAGE_EXECUTE_WRITECOPY;
        std::cout << "Host byte " << i << ": state=0x" << std::hex << mbi.State
                  << " protect=0x" << p << std::dec << '\n';
        if (host < regionBase || host - regionBase >= mbi.RegionSize ||
            mbi.State != MEM_COMMIT || (p & PAGE_GUARD) || !readable) {
            std::cerr << "Slot skipped: host mapping not committed and readable.\n";
            return false;
        }
    }

    unsigned char bytes[4]{};
    SIZE_T read = 0;
    if (!ReadProcessMemory(GetCurrentProcess(), reinterpret_cast<const void*>(firstHost),
                           bytes, sizeof(bytes), &read) || read != sizeof(bytes)) {
        std::cerr << "Slot read failed or was partial; bytes=" << read
                  << " error=" << GetLastError() << '\n';
        return false;
    }
    const std::uint32_t value = (std::uint32_t(bytes[0]) << 24) |
        (std::uint32_t(bytes[1]) << 16) | (std::uint32_t(bytes[2]) << 8) |
        std::uint32_t(bytes[3]);
    std::cout << "Slot raw bytes:" << std::hex << std::uppercase << std::setfill('0');
    for (const auto byte : bytes) std::cout << ' ' << std::setw(2) << unsigned(byte);
    std::cout << "; big-endian u32=0x" << std::setw(8) << value
              << std::dec << std::setfill(' ') << '\n';
    std::cout << "Value is an unverified guest word, not a proven call target.\n";
    return true;
}

int wmain() {
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto cache = sandbox / "cache";
        const auto player = game / "data" / "player_dll";
        std::string marker;
        std::ifstream markerFile(sandbox / "probe-sandbox.marker");
        std::getline(markerFile, marker);
        if (marker != "rex-index10-name-probe" ||
            !std::filesystem::is_directory(user) || !std::filesystem::is_directory(cache) ||
            !std::filesystem::is_regular_file(game / "default.xex") ||
            !std::filesystem::is_regular_file(game / "default.xexp") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dll") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dllp")) {
            std::cerr << "Run only from the prepared main-Soma sandbox with all required files.\n";
            return 10;
        }
        if (_putenv_s("REX_XEX_APPLY_PATCHES", "1") != 0) {
            std::cerr << "Could not set the process-local patch variable.\n";
            return 11;
        }
        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced tool mode; no PPCImageInfo or game function mappings.\n";
        std::cout << "Patching requested; application is unverified.\n";
        ReportModulePath(L"rexruntime.dll", "Loaded rexruntime.dll");
        ReportModulePath(L"harmonyrecomp_dllSoma.dll", "Native Soma before load");

        // Both game and update roots refer to the isolated copied assets.
        // The file is confined to the selected sandbox working directory.
        // Header declarations do not guarantee that every loader error is logged.
        const auto logPath = (sandbox / "rex-runtime-debug.log").string();
        std::cout << "Requesting debug log: " << logPath << '\n';
        rex::InitLogging(logPath.c_str(), spdlog::level::debug);
        struct LoggingGuard {
            ~LoggingGuard() noexcept {
                try { rex::ShutdownLogging(); } catch (...) {}
            }
        } loggingGuard;
        std::cout << "InitLogging returned.\n";
        rex::Runtime runtime(game, user, game, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto setupStatus = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(setupStatus) << std::dec << '\n';
        if (setupStatus != 0) return 12;
        auto* kernel = runtime.kernel_state();
        if (!kernel) {
            std::cerr << "Kernel state is null.\n";
            runtime.Shutdown();
            return 13;
        }
        RegisterRecompiledModules(kernel);
        const auto registry = kernel->FindRecompiledModule("data/player_dll/dllsoma.dll");
        std::cout << "Exact Soma registry entry: " << (registry ? "present" : "absent") << '\n';
        if (!registry) {
            runtime.Shutdown();
            return 14;
        }
        {
            auto executable = kernel->GetExecutableModule();
            std::cout << "Executable before main load: " << (executable ? "present" : "absent") << '\n';
        }
        std::cout << "Requesting LoadXexImage(game:\\default.xex)...\n";
        const auto mainStatus = runtime.LoadXexImage("game:\\default.xex");
        std::cout << "LoadXexImage status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(mainStatus) << std::dec << '\n';
        bool hasExecutable = false;
        {
            auto executable = kernel->GetExecutableModule();
            hasExecutable = static_cast<bool>(executable);
            std::cout << "Executable after main load: " << (hasExecutable ? "present" : "absent") << '\n';
        }
        if (mainStatus != 0 || !hasExecutable) {
            std::cerr << "Main load failed or executable reference absent; skipping Soma.\n";
            runtime.Shutdown();
            return 15;
        }

        // Candidate path as in the earlier probe. false does not guarantee
        // absence of other guest/native/runtime code execution or side effects.
        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";
        constexpr auto loadCandidate = "game:\\data\\player_dll\\dllSoma.dll";
        // Measure VFS state after the main XEX load; do not explicitly open it.
        auto* vfs = runtime.file_system();
        std::cout << "Post-main VFS: " << (vfs ? "present" : "null") << '\n';
        auto* entry = vfs ? vfs->ResolvePath(candidate) : nullptr;
        std::cout << "Post-main Soma resolution: " << (entry ? "entry" : "null") << '\n';
        if (entry) {
            std::cout << "Post-main entry name: " << entry->name() << '\n'
                      << "Post-main entry path: " << entry->path() << '\n'
                      << "Post-main entry size: " << entry->size() << '\n';
        }
        std::cout << "Requesting LoadUserModule(call_entry=false): " << loadCandidate << '\n';
        bool loaded = false;
        bool inspected = false;
        {
            auto module = kernel->LoadUserModule(loadCandidate, false);
            std::cout << "LoadUserModule returned: " << (module ? "non-null" : "null") << '\n';
            ReportModulePath(L"harmonyrecomp_dllSoma.dll", "Native Soma after load");
            if (module) {
                loaded = true;
                std::cout << "Module name: " << module->name() << '\n';
                std::cout << "Module path: " << module->path() << '\n';
                std::cout << "Processor-module pointer: "
                          << (module->processor_module() ? "non-null" : "null") << '\n';
                // The addresses below are in the main executable, not Soma.
                // Retain the reference until the bounded reads are complete.
                auto mainImage = kernel->GetExecutableModule();
                if (!mainImage || !mainImage->processor_module()) {
                    std::cerr << "Main executable or processor module unavailable; no read.\n";
                    inspected = false;
                } else {
                    auto* mainProcessor = mainImage->processor_module();
                    inspected = true;
                    constexpr std::uint32_t table = 0x821E9960;
                    for (std::uint32_t i = 0; i < 16; ++i) {
                        std::cout << "Name-region word index " << i << '\n';
                        if (!InspectCandidate(runtime, mainProcessor, table + 4 * i)) {
                            inspected = false;
                            break;
                        }
                    }
                    const std::uint32_t constants[] = {0x821CA130, 0x821CA134, 0x821CA138, 0x821CA13C};
                    for (const auto address : constants) {
                        if (!inspected) break;
                        std::cout << "Auxiliary word guest address: 0x"
                                  << std::hex << address << std::dec << '\n';
                        if (!InspectCandidate(runtime, mainProcessor, address)) inspected = false;
                    }
                }
            }
            // Release our reference before runtime shutdown; no explicit unload.
        }
        std::cout << "No explicit launch or unload requested. Calling Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return !loaded ? 16 : (inspected ? 0 : 17);
    } catch (const std::exception& e) {
        std::cerr << "C++ exception: " << e.what() << '\n';
        return 20;
    } catch (...) {
        std::cerr << "Unknown C++ exception.\n";
        return 21;
    }
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII
$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$registryObject" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host "Sandbox folder: $sandbox"
Write-Host '=== Compile and link output ==='
Push-Location -LiteralPath $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was NOT run. Do not run it yet.'
if ($buildExitCode -ne 0) { throw "Main-Soma probe build failed with exit code $buildExitCode." }

````

## harmonyrecomp/lucky-set/probe-rex-main-soma-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. This script copies assets and builds only.
# It does not run the executable or initialize the runtime.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$runtimeDll = Join-Path $root 'rexruntime.dll'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $registryObject, $vsDevCmd, $runtimeDll)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}
$runtimeHash = (Get-FileHash -LiteralPath $runtimeDll -Algorithm SHA256).Hash
if ($runtimeHash -ne '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD') {
    throw "Unexpected game-root rexruntime.dll SHA-256: $runtimeHash"
}
Write-Host "Game-root runtime SHA-256: $runtimeHash (actual loaded path must be checked at run time)"

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-main-soma-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$game = Join-Path $sandbox 'game'
$guestDir = Join-Path $game 'data\player_dll'
foreach ($dir in @($guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}
Set-Content -LiteralPath (Join-Path $sandbox 'probe-sandbox.marker') -Value 'rex-main-soma-probe' -Encoding ASCII

$copies = @(
    @{ Source = (Join-Path $root 'assets\default.xex'); Target = (Join-Path $game 'default.xex'); Hash = '0D625B8143E6F25ACA7FA483FBD4B649CD01BCD446BB26B78A0EE25B46E66DD8' },
    @{ Source = (Join-Path $root 'assets\default.xexp'); Target = (Join-Path $game 'default.xexp'); Hash = '4228A979F7FF7542F56B337E6606E7B4D2FF6BD228CE480034A54CF7DBD0BD27' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dll'); Target = (Join-Path $guestDir 'dllSoma.dll'); Hash = '2C552BA776432DFB2D23A8A2E0ADD9792D9F62F4093257235153669D895D9AF0' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dllp'); Target = (Join-Path $guestDir 'dllSoma.dllp'); Hash = '01179CC9DDF658FF1EC818554EC62A108537F946B015C79AB368CA072481DD56' },
    @{ Source = (Join-Path $root 'harmonyrecomp_dllSoma.dll'); Target = (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll'); Hash = '379F787D4C9570A2D4B2DF65F2239FE1CFE75EBAC1D2F76D6BA721A967B275C0' }
)
foreach ($copy in $copies) {
    if (-not (Test-Path -LiteralPath $copy.Source -PathType Leaf)) {
        throw "Required source file not found: $($copy.Source)"
    }
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    if ($sourceHash -ne $copy.Hash) {
        throw "Unexpected SHA-256 for $($copy.Source): $sourceHash"
    }
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Target
    $targetHash = (Get-FileHash -LiteralPath $copy.Target -Algorithm SHA256).Hash
    if ($targetHash -ne $copy.Hash) { throw "Copy hash mismatch: $($copy.Target)" }
    Write-Host "Verified SHA-256 $targetHash : $($copy.Target)"
}

$source = @'
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <cstdint>
#include <cstdlib>
#include <exception>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/kernel_state.h>
#include <rex/system/user_module.h>

void RegisterRecompiledModules(rex::system::KernelState*);

static void ReportModulePath(const wchar_t* name, const char* label) {
    HMODULE module = GetModuleHandleW(name);
    if (!module) {
        std::cout << label << ": not found by this module name\n";
        return;
    }
    wchar_t path[32768] = {};
    const DWORD length = GetModuleFileNameW(module, path, 32768);
    if (length == 0 || length >= 32768) {
        std::cout << label << ": loaded, but path lookup failed or was truncated\n";
        return;
    }
    std::cout << label << ": " << std::filesystem::path(path) << '\n';
}

int main() {
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto cache = sandbox / "cache";
        const auto player = game / "data" / "player_dll";
        std::string marker;
        std::ifstream markerFile(sandbox / "probe-sandbox.marker");
        std::getline(markerFile, marker);
        if (marker != "rex-main-soma-probe" ||
            !std::filesystem::is_directory(user) || !std::filesystem::is_directory(cache) ||
            !std::filesystem::is_regular_file(game / "default.xex") ||
            !std::filesystem::is_regular_file(game / "default.xexp") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dll") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dllp")) {
            std::cerr << "Run only from the prepared main-Soma sandbox with all required files.\n";
            return 10;
        }
        if (_putenv_s("REX_XEX_APPLY_PATCHES", "1") != 0) {
            std::cerr << "Could not set the process-local patch variable.\n";
            return 11;
        }
        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced tool mode; no PPCImageInfo or game function mappings.\n";
        std::cout << "Patching requested; application is unverified.\n";
        ReportModulePath(L"rexruntime.dll", "Loaded rexruntime.dll");
        ReportModulePath(L"harmonyrecomp_dllSoma.dll", "Native Soma before load");

        // Both game and update roots refer to the isolated copied assets.
        rex::Runtime runtime(game, user, game, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto setupStatus = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(setupStatus) << std::dec << '\n';
        if (setupStatus != 0) return 12;
        auto* kernel = runtime.kernel_state();
        if (!kernel) {
            std::cerr << "Kernel state is null.\n";
            runtime.Shutdown();
            return 13;
        }
        RegisterRecompiledModules(kernel);
        const auto registry = kernel->FindRecompiledModule("data/player_dll/dllsoma.dll");
        std::cout << "Exact Soma registry entry: " << (registry ? "present" : "absent") << '\n';
        if (!registry) {
            runtime.Shutdown();
            return 14;
        }
        {
            auto executable = kernel->GetExecutableModule();
            std::cout << "Executable before main load: " << (executable ? "present" : "absent") << '\n';
        }
        std::cout << "Requesting LoadXexImage(game:\\default.xex)...\n";
        const auto mainStatus = runtime.LoadXexImage("game:\\default.xex");
        std::cout << "LoadXexImage status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(mainStatus) << std::dec << '\n';
        bool hasExecutable = false;
        {
            auto executable = kernel->GetExecutableModule();
            hasExecutable = static_cast<bool>(executable);
            std::cout << "Executable after main load: " << (hasExecutable ? "present" : "absent") << '\n';
        }
        if (mainStatus != 0 || !hasExecutable) {
            std::cerr << "Main load failed or executable reference absent; skipping Soma.\n";
            runtime.Shutdown();
            return 15;
        }

        // Candidate path as in the earlier probe. false does not guarantee
        // absence of other guest/native/runtime code execution or side effects.
        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";
        std::cout << "Requesting LoadUserModule(call_entry=false): " << candidate << '\n';
        bool loaded = false;
        {
            auto module = kernel->LoadUserModule(candidate, false);
            std::cout << "LoadUserModule returned: " << (module ? "non-null" : "null") << '\n';
            ReportModulePath(L"harmonyrecomp_dllSoma.dll", "Native Soma after load");
            if (module) {
                loaded = true;
                std::cout << "Module name: " << module->name() << '\n';
                std::cout << "Module path: " << module->path() << '\n';
                std::cout << "Processor-module pointer: "
                          << (module->processor_module() ? "non-null" : "null") << '\n';
            }
            // Release our reference before runtime shutdown; no explicit unload.
        }
        std::cout << "No explicit launch or unload requested. Calling Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return loaded ? 0 : 16;
    } catch (const std::exception& e) {
        std::cerr << "C++ exception: " << e.what() << '\n';
        return 20;
    } catch (...) {
        std::cerr << "Unknown C++ exception.\n";
        return 21;
    }
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII
$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$registryObject" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host "Sandbox folder: $sandbox"
Write-Host '=== Compile and link output ==='
Push-Location -LiteralPath $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was NOT run. Do not run it yet.'
if ($buildExitCode -ne 0) { throw "Main-Soma probe build failed with exit code $buildExitCode." }

````

## harmonyrecomp/lucky-set/probe-rex-main-soma-logging-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. The original builder must be saved under Research.
# This writes a new derived builder and runs it to BUILD ONLY. It does not
# initialize Rex or execute the resulting probe.
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
$original = Join-Path $research 'probe-rex-main-soma-build.ps1'
if (-not (Test-Path -LiteralPath $original -PathType Leaf)) {
    throw "Original builder not found: $original"
}

function Replace-Once([string]$text, [string]$old, [string]$new, [string]$label) {
    $count = [regex]::Matches($text, [regex]::Escape($old)).Count
    if ($count -ne 1) { throw "Expected exactly one $label anchor; found $count. No builder was written." }
    return $text.Replace($old, $new)
}

$text = [System.IO.File]::ReadAllText($original)
$hash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash
Write-Host "Original builder SHA-256: $hash"
$text = Replace-Once $text "'rex-main-soma-'" "'rex-main-soma-logging-'" 'folder name'
$text = Replace-Once $text "-Value 'rex-main-soma-probe'" "-Value 'rex-main-soma-logging-probe'" 'marker creation'
$text = Replace-Once $text 'marker != "rex-main-soma-probe"' 'marker != "rex-main-soma-logging-probe"' 'marker validation'
$text = Replace-Once $text '#include <rex/runtime.h>' "#include <rex/runtime.h>`r`n#include <rex/logging.h>" 'logging header'

$init = @'
        // The file is confined to the selected sandbox working directory.
        // Header declarations do not guarantee that every loader error is logged.
        const auto logPath = (sandbox / "rex-runtime-debug.log").string();
        std::cout << "Requesting debug log: " << logPath << '\n';
        rex::InitLogging(logPath.c_str(), spdlog::level::debug);
        struct LoggingGuard {
            ~LoggingGuard() noexcept {
                try { rex::ShutdownLogging(); } catch (...) {}
            }
        } loggingGuard;
        std::cout << "InitLogging returned.\n";
        rex::Runtime runtime(game, user, game, cache);
'@
$text = Replace-Once $text '        rex::Runtime runtime(game, user, game, cache);' $init 'runtime initialization'

$vfsCheck = @'
        // Measure VFS state after the main XEX load; do not explicitly open it.
        auto* vfs = runtime.file_system();
        std::cout << "Post-main VFS: " << (vfs ? "present" : "null") << '\n';
        auto* entry = vfs ? vfs->ResolvePath(candidate) : nullptr;
        std::cout << "Post-main Soma resolution: " << (entry ? "entry" : "null") << '\n';
        if (entry) {
            std::cout << "Post-main entry name: " << entry->name() << '\n'
                      << "Post-main entry path: " << entry->path() << '\n'
                      << "Post-main entry size: " << entry->size() << '\n';
        }
        std::cout << "Requesting LoadUserModule(call_entry=false): " << candidate << '\n';
'@
$loadAnchor = @'
        std::cout << "Requesting LoadUserModule(call_entry=false): " << candidate << '\n';
'@
$text = Replace-Once $text $loadAnchor $vfsCheck 'Soma load output'

$derived = Join-Path $research ('probe-rex-main-soma-logging-derived-' + [guid]::NewGuid().ToString('N') + '.ps1')
[System.IO.File]::WriteAllText($derived, $text, [System.Text.UTF8Encoding]::new($false))
Write-Host "Derived build-only script: $derived"
Write-Host '=== Building the logging variant; the probe will NOT be run ==='
& $derived

````

## harmonyrecomp/lucky-set/probe-rex-main-xex-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. This script only copies assets and builds the probe.
# It does NOT execute the probe, initialize the runtime, or load an XEX.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$mainXex = Join-Path $root 'assets\default.xex'
$mainPatch = Join-Path $root 'assets\default.xexp'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $registryObject, $vsDevCmd, $mainXex, $mainPatch)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}

$research = Join-Path $root 'Research'
$probeDir = Join-Path $research ('rex-main-xex-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$game = Join-Path $sandbox 'game'
foreach ($dir in @($game, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}
Set-Content -LiteralPath (Join-Path $sandbox 'probe-sandbox.marker') -Value 'rex-main-xex-probe' -Encoding ASCII

foreach ($copy in @(
    @{ Source = $mainXex; Target = (Join-Path $game 'default.xex') },
    @{ Source = $mainPatch; Target = (Join-Path $game 'default.xexp') }
)) {
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Target
    $targetHash = (Get-FileHash -LiteralPath $copy.Target -Algorithm SHA256).Hash
    if ($sourceHash -ne $targetHash) { throw "Copy hash mismatch: $($copy.Target)" }
    Write-Host "Verified SHA-256 $targetHash : $($copy.Target)"
}

$source = @'
#include <cstdint>
#include <cstdlib>
#include <exception>
#include <filesystem>
#include <iomanip>
#include <iostream>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/kernel_state.h>
#include <rex/system/user_module.h>

void RegisterRecompiledModules(rex::system::KernelState*);

int main() {
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto cache = sandbox / "cache";
        if (!std::filesystem::is_regular_file(sandbox / "probe-sandbox.marker") ||
            !std::filesystem::is_directory(game) ||
            !std::filesystem::is_directory(user) ||
            !std::filesystem::is_directory(cache) ||
            !std::filesystem::is_regular_file(game / "default.xex") ||
            !std::filesystem::is_regular_file(game / "default.xexp")) {
            std::cerr << "Run only from the prepared sandbox with both XEX files present.\n";
            return 10;
        }

        // This is local to this process. Requesting patching is not proof it occurred.
        if (_putenv_s("REX_XEX_APPLY_PATCHES", "1") != 0) {
            std::cerr << "Could not set process-local patch environment variable.\n";
            return 11;
        }
        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced tool-mode setup; no PPCImageInfo or game function mappings.\n";
        std::cout << "Patch requested: REX_XEX_APPLY_PATCHES=1; application unverified.\n";
        // Match the observed installation's same game/update root, using a copy.
        rex::Runtime runtime(game, user, game, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto setupStatus = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(setupStatus) << std::dec << '\n';
        if (setupStatus != 0) return 12;

        auto* kernel = runtime.kernel_state();
        if (!kernel) {
            std::cerr << "Kernel state is null.\n";
            runtime.Shutdown();
            return 13;
        }
        RegisterRecompiledModules(kernel);
        const auto registry = kernel->FindRecompiledModule("data/player_dll/dllsoma.dll");
        std::cout << "Exact Soma registry entry: " << (registry ? "present" : "absent") << '\n';
        if (!registry) {
            runtime.Shutdown();
            return 14;
        }

        {
            auto executable = kernel->GetExecutableModule();
            std::cout << "Executable before load: " << (executable ? "present" : "absent") << '\n';
        }
        std::cout << "Requesting LoadXexImage(game:\\default.xex)...\n";
        const auto loadStatus = runtime.LoadXexImage("game:\\default.xex");
        std::cout << "LoadXexImage status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(loadStatus) << std::dec << '\n';
        bool hasExecutable = false;
        {
            auto executable = kernel->GetExecutableModule();
            hasExecutable = static_cast<bool>(executable);
            std::cout << "Executable after load: " << (hasExecutable ? "present" : "absent") << '\n';
        }
        std::cout << "No explicit launch or Soma load requested. Calling Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return (loadStatus == 0 && hasExecutable) ? 0 : 15;
    } catch (const std::exception& e) {
        std::cerr << "C++ exception: " << e.what() << '\n';
        return 20;
    } catch (...) {
        std::cerr << "Unknown C++ exception.\n";
        return 21;
    }
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII
$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$registryObject" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host "Sandbox folder: $sandbox"
Write-Host '=== Compile and link output ==='
Push-Location -LiteralPath $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was NOT run. Do not run it yet.'
if ($buildExitCode -ne 0) { throw "Main-XEX probe build failed with exit code $buildExitCode." }

````

## harmonyrecomp/lucky-set/probe-rex-menu-slot-map-reconstructed.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. This script copies assets and builds only.
# It does not run the executable or initialize the runtime.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$runtimeDll = Join-Path $root 'rexruntime.dll'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $registryObject, $vsDevCmd, $runtimeDll)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}
$runtimeHash = (Get-FileHash -LiteralPath $runtimeDll -Algorithm SHA256).Hash
if ($runtimeHash -ne '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD') {
    throw "Unexpected game-root rexruntime.dll SHA-256: $runtimeHash"
}
Write-Host "Game-root runtime SHA-256: $runtimeHash (actual loaded path must be checked at run time)"

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-menu-slot-map-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$game = Join-Path $sandbox 'game'
$guestDir = Join-Path $game 'data\player_dll'
foreach ($dir in @($guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}
Set-Content -LiteralPath (Join-Path $sandbox 'probe-sandbox.marker') -Value 'rex-menu-slot-map-probe' -Encoding ASCII

$copies = @(
    @{ Source = (Join-Path $root 'assets\default.xex'); Target = (Join-Path $game 'default.xex'); Hash = '0D625B8143E6F25ACA7FA483FBD4B649CD01BCD446BB26B78A0EE25B46E66DD8' },
    @{ Source = (Join-Path $root 'assets\default.xexp'); Target = (Join-Path $game 'default.xexp'); Hash = '4228A979F7FF7542F56B337E6606E7B4D2FF6BD228CE480034A54CF7DBD0BD27' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dll'); Target = (Join-Path $guestDir 'dllSoma.dll'); Hash = '2C552BA776432DFB2D23A8A2E0ADD9792D9F62F4093257235153669D895D9AF0' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dllp'); Target = (Join-Path $guestDir 'dllSoma.dllp'); Hash = '01179CC9DDF658FF1EC818554EC62A108537F946B015C79AB368CA072481DD56' },
    @{ Source = (Join-Path $root 'harmonyrecomp_dllSoma.dll'); Target = (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll'); Hash = '379F787D4C9570A2D4B2DF65F2239FE1CFE75EBAC1D2F76D6BA721A967B275C0' }
)
foreach ($copy in $copies) {
    if (-not (Test-Path -LiteralPath $copy.Source -PathType Leaf)) {
        throw "Required source file not found: $($copy.Source)"
    }
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    if ($sourceHash -ne $copy.Hash) {
        throw "Unexpected SHA-256 for $($copy.Source): $sourceHash"
    }
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Target
    $targetHash = (Get-FileHash -LiteralPath $copy.Target -Algorithm SHA256).Hash
    if ($targetHash -ne $copy.Hash) { throw "Copy hash mismatch: $($copy.Target)" }
    Write-Host "Verified SHA-256 $targetHash : $($copy.Target)"
}

$source = @'
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <cstdint>
#include <cstdlib>
#include <exception>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/module.h>
#include <rex/system/xmemory.h>
#include <iomanip>
#include <rex/logging.h>
#include <rex/system/kernel_state.h>
#include <rex/system/user_module.h>

void RegisterRecompiledModules(rex::system::KernelState*);

static void ReportModulePath(const wchar_t* name, const char* label) {
    HMODULE module = GetModuleHandleW(name);
    if (!module) {
        std::cout << label << ": not found by this module name\n";
        return;
    }
    wchar_t path[32768] = {};
    const DWORD length = GetModuleFileNameW(module, path, 32768);
    if (length == 0 || length >= 32768) {
        std::cout << label << ": loaded, but path lookup failed or was truncated\n";
        return;
    }
    std::cout << label << ": " << std::filesystem::path(path) << '\n';
}

// All addresses below are GUEST addresses except the explicit host pointer.
// Checks are snapshots, not a guarantee against concurrent mapping changes.
static bool InspectCandidate(rex::Runtime& runtime, rex::runtime::Module* processor, std::uint32_t slot) {
    // Guest address supplied by the bounded caller below.
    const std::uint64_t end = std::uint64_t(slot) + 4; // exclusive
    auto* memory = runtime.memory();
    if (!processor || !memory) {
        std::cerr << "Slot skipped: processor or memory is null.\n";
        return false;
    }
    const std::uint64_t base = processor->base_address();
    const std::uint64_t imageSize = processor->image_size();
    const std::uint64_t imageEnd = base + imageSize;
    std::cout << "Processor image: base=0x" << std::hex << base
              << " size=0x" << imageSize << " end(exclusive)=0x" << imageEnd
              << "; candidate=0x" << slot << std::dec << '\n';
    if (!imageSize || imageEnd > 0x100000000ULL || std::uint64_t(slot) < base || end > imageEnd) {
        std::cerr << "Slot skipped: four-byte range is outside processor image.\n";
        return false;
    }

    std::uintptr_t firstHost = 0;
    for (std::uint32_t i = 0; i < 4; ++i) {
        const std::uint32_t guest = slot + i;
        auto* heap = memory->LookupHeap(guest);
        if (!heap || guest < heap->heap_base() ||
            std::uint64_t(guest) - heap->heap_base() >= heap->heap_size()) {
            std::cerr << "Slot skipped: guest byte lacks a valid heap.\n";
            return false;
        }
        rex::memory::HeapAllocationInfo info{};
        if (!heap->QueryRegionInfo(guest, &info)) {
            std::cerr << "Slot skipped: guest region query failed.\n";
            return false;
        }
        std::cout << "Guest 0x" << std::hex << guest << " state=0x" << info.state
                  << " protect=0x" << info.protect << std::dec << '\n';
        if (!(info.state & rex::memory::kMemoryAllocationCommit) ||
            !(info.protect & rex::memory::kMemoryProtectRead)) {
            std::cerr << "Slot skipped: guest byte not committed and readable.\n";
            return false;
        }
        // Translate each byte independently; do not assume a region-size query
        // proves that an unaligned four-byte span is fully committed.
        const auto host = reinterpret_cast<std::uintptr_t>(memory->TranslateVirtual(guest));
        if (!host || (i && (firstHost > UINTPTR_MAX - i || host != firstHost + i))) {
            std::cerr << "Slot skipped: host translation null, overflowed, or noncontiguous.\n";
            return false;
        }
        if (!i) firstHost = host;
        MEMORY_BASIC_INFORMATION mbi{};
        if (VirtualQuery(reinterpret_cast<const void*>(host), &mbi, sizeof(mbi)) != sizeof(mbi)) {
            std::cerr << "Slot skipped: VirtualQuery failed, error=" << GetLastError() << '\n';
            return false;
        }
        const auto regionBase = reinterpret_cast<std::uintptr_t>(mbi.BaseAddress);
        const DWORD p = mbi.Protect;
        const DWORD kind = p & 0xFFu;
        const bool readable = kind == PAGE_READONLY || kind == PAGE_READWRITE ||
            kind == PAGE_WRITECOPY || kind == PAGE_EXECUTE_READ ||
            kind == PAGE_EXECUTE_READWRITE || kind == PAGE_EXECUTE_WRITECOPY;
        std::cout << "Host byte " << i << ": state=0x" << std::hex << mbi.State
                  << " protect=0x" << p << std::dec << '\n';
        if (host < regionBase || host - regionBase >= mbi.RegionSize ||
            mbi.State != MEM_COMMIT || (p & PAGE_GUARD) || !readable) {
            std::cerr << "Slot skipped: host mapping not committed and readable.\n";
            return false;
        }
    }

    unsigned char bytes[4]{};
    SIZE_T read = 0;
    if (!ReadProcessMemory(GetCurrentProcess(), reinterpret_cast<const void*>(firstHost),
                           bytes, sizeof(bytes), &read) || read != sizeof(bytes)) {
        std::cerr << "Slot read failed or was partial; bytes=" << read
                  << " error=" << GetLastError() << '\n';
        return false;
    }
    const std::uint32_t value = (std::uint32_t(bytes[0]) << 24) |
        (std::uint32_t(bytes[1]) << 16) | (std::uint32_t(bytes[2]) << 8) |
        std::uint32_t(bytes[3]);
    std::cout << "Slot raw bytes:" << std::hex << std::uppercase << std::setfill('0');
    for (const auto byte : bytes) std::cout << ' ' << std::setw(2) << unsigned(byte);
    std::cout << "; big-endian u32=0x" << std::setw(8) << value
              << std::dec << std::setfill(' ') << '\n';
    std::cout << "Value is an unverified guest word, not a proven call target.\n";
    return true;
}

int wmain() {
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto cache = sandbox / "cache";
        const auto player = game / "data" / "player_dll";
        std::string marker;
        std::ifstream markerFile(sandbox / "probe-sandbox.marker");
        std::getline(markerFile, marker);
        if (marker != "rex-menu-slot-map-probe" ||
            !std::filesystem::is_directory(user) || !std::filesystem::is_directory(cache) ||
            !std::filesystem::is_regular_file(game / "default.xex") ||
            !std::filesystem::is_regular_file(game / "default.xexp") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dll") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dllp")) {
            std::cerr << "Run only from the prepared main-Soma sandbox with all required files.\n";
            return 10;
        }
        if (_putenv_s("REX_XEX_APPLY_PATCHES", "1") != 0) {
            std::cerr << "Could not set the process-local patch variable.\n";
            return 11;
        }
        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced tool mode; no PPCImageInfo or game function mappings.\n";
        std::cout << "Patching requested; application is unverified.\n";
        ReportModulePath(L"rexruntime.dll", "Loaded rexruntime.dll");
        ReportModulePath(L"harmonyrecomp_dllSoma.dll", "Native Soma before load");

        // Both game and update roots refer to the isolated copied assets.
        // The file is confined to the selected sandbox working directory.
        // Header declarations do not guarantee that every loader error is logged.
        const auto logPath = (sandbox / "rex-runtime-debug.log").string();
        std::cout << "Requesting debug log: " << logPath << '\n';
        rex::InitLogging(logPath.c_str(), spdlog::level::debug);
        struct LoggingGuard {
            ~LoggingGuard() noexcept {
                try { rex::ShutdownLogging(); } catch (...) {}
            }
        } loggingGuard;
        std::cout << "InitLogging returned.\n";
        rex::Runtime runtime(game, user, game, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto setupStatus = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(setupStatus) << std::dec << '\n';
        if (setupStatus != 0) return 12;
        auto* kernel = runtime.kernel_state();
        if (!kernel) {
            std::cerr << "Kernel state is null.\n";
            runtime.Shutdown();
            return 13;
        }
        RegisterRecompiledModules(kernel);
        const auto registry = kernel->FindRecompiledModule("data/player_dll/dllsoma.dll");
        std::cout << "Exact Soma registry entry: " << (registry ? "present" : "absent") << '\n';
        if (!registry) {
            runtime.Shutdown();
            return 14;
        }
        {
            auto executable = kernel->GetExecutableModule();
            std::cout << "Executable before main load: " << (executable ? "present" : "absent") << '\n';
        }
        std::cout << "Requesting LoadXexImage(game:\\default.xex)...\n";
        const auto mainStatus = runtime.LoadXexImage("game:\\default.xex");
        std::cout << "LoadXexImage status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(mainStatus) << std::dec << '\n';
        bool hasExecutable = false;
        {
            auto executable = kernel->GetExecutableModule();
            hasExecutable = static_cast<bool>(executable);
            std::cout << "Executable after main load: " << (hasExecutable ? "present" : "absent") << '\n';
        }
        if (mainStatus != 0 || !hasExecutable) {
            std::cerr << "Main load failed or executable reference absent; skipping Soma.\n";
            runtime.Shutdown();
            return 15;
        }

        // Candidate path as in the earlier probe. false does not guarantee
        // absence of other guest/native/runtime code execution or side effects.
        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";
        constexpr auto loadCandidate = "game:\\data\\player_dll\\dllSoma.dll";
        // Measure VFS state after the main XEX load; do not explicitly open it.
        auto* vfs = runtime.file_system();
        std::cout << "Post-main VFS: " << (vfs ? "present" : "null") << '\n';
        auto* entry = vfs ? vfs->ResolvePath(candidate) : nullptr;
        std::cout << "Post-main Soma resolution: " << (entry ? "entry" : "null") << '\n';
        if (entry) {
            std::cout << "Post-main entry name: " << entry->name() << '\n'
                      << "Post-main entry path: " << entry->path() << '\n'
                      << "Post-main entry size: " << entry->size() << '\n';
        }
        std::cout << "Requesting LoadUserModule(call_entry=false): " << loadCandidate << '\n';
        bool loaded = false;
        bool inspected = false;
        {
            auto module = kernel->LoadUserModule(loadCandidate, false);
            std::cout << "LoadUserModule returned: " << (module ? "non-null" : "null") << '\n';
            ReportModulePath(L"harmonyrecomp_dllSoma.dll", "Native Soma after load");
            if (module) {
                loaded = true;
                std::cout << "Module name: " << module->name() << '\n';
                std::cout << "Module path: " << module->path() << '\n';
                std::cout << "Processor-module pointer: "
                          << (module->processor_module() ? "non-null" : "null") << '\n';
                // The addresses below are in the main executable, not Soma.
                // Retain the reference until the bounded reads are complete.
                auto mainImage = kernel->GetExecutableModule();
                if (!mainImage || !mainImage->processor_module()) {
                    std::cerr << "Main executable or processor module unavailable; no read.\n";
                    inspected = false;
                } else {
                    auto* mainProcessor = mainImage->processor_module();
                    inspected = true;
                    constexpr std::uint32_t table = 0x821D3C80;
                    for (std::uint32_t i = 0; i < 15; ++i) {
                        std::cout << "Candidate menu-slot-map word index " << i << '\n';
                        if (!InspectCandidate(runtime, mainProcessor, table + 4 * i)) {
                            inspected = false;
                            break;
                        }
                    }
                }
            }
            // Release our reference before runtime shutdown; no explicit unload.
        }
        std::cout << "No explicit launch or unload requested. Calling Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return !loaded ? 16 : (inspected ? 0 : 17);
    } catch (const std::exception& e) {
        std::cerr << "C++ exception: " << e.what() << '\n';
        return 20;
    } catch (...) {
        std::cerr << "Unknown C++ exception.\n";
        return 21;
    }
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII
$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$registryObject" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host "Sandbox folder: $sandbox"
Write-Host '=== Compile and link output ==='
Push-Location -LiteralPath $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was NOT run. Do not run it yet.'
if ($buildExitCode -ne 0) { throw "Main-Soma probe build failed with exit code $buildExitCode." }

````

## harmonyrecomp/lucky-set/probe-rex-registry-link.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

$root = (Get-Location).Path
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'

foreach ($path in @($include, $library, $clang, $registryObject, $vsDevCmd)) {
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Required path not found: $path"
    }
}

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-registry-link-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $probeDir -Force | Out-Null

$source = @'
#include <iostream>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/kernel_state.h>

void RegisterRecompiledModules(rex::system::KernelState*);

// This function exists to force references into the link. main() does not call it.
int RegistryLinkCheck(rex::Runtime& runtime) {
    rex::RuntimeConfig config;
    config.tool_mode = true;
    auto status = runtime.Setup(std::move(config));
    if (status != 0) return 1;
    auto* kernel = runtime.kernel_state();
    if (!kernel) return 2;
    RegisterRecompiledModules(kernel);
    const auto result = kernel->FindRecompiledModule("data/player_dll/dllsoma.dll");
    runtime.Shutdown();
    return result ? 0 : 3;
}

int main() {
    // The volatile pointer keeps RegistryLinkCheck referenced without calling it.
    auto* volatile link_reference = &RegistryLinkCheck;
    (void)link_reference;
    std::cout << "Build-only link check; runtime was not initialized.\n";
    return 0;
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII

$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$registryObject" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host '=== Compile and link output ==='
Push-Location $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was not run.'
if ($buildExitCode -ne 0) { throw "Registry link check failed with exit code $buildExitCode." }

````

## harmonyrecomp/lucky-set/probe-rex-registry-setup.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. This script BUILDS the diagnostic but never runs it.
$root = (Get-Location).Path
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'

foreach ($path in @($include, $library, $clang, $registryObject, $vsDevCmd)) {
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Required path not found: $path"
    }
}

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-registry-setup-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
foreach ($dir in @($probeDir, $sandbox, (Join-Path $sandbox 'game'), (Join-Path $sandbox 'user'), (Join-Path $sandbox 'update'), (Join-Path $sandbox 'cache'))) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
}

$source = @'
#include <cstdint>
#include <exception>
#include <filesystem>
#include <iomanip>
#include <iostream>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/kernel_state.h>

void RegisterRecompiledModules(rex::system::KernelState*);

int main() {
    // Flush progress messages immediately, even if initialization fails.
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        // The working directory must be the empty, per-probe sandbox.
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto update = sandbox / "update";
        const auto cache = sandbox / "cache";
        for (const auto& dir : {game, user, update, cache}) {
            if (!std::filesystem::is_directory(dir)) {
                std::cerr << "Missing sandbox directory: " << dir << '\n';
                return 10;
            }
        }

        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Constructing standalone runtime; no XEX or DLL module will be loaded.\n";
        rex::Runtime runtime(game, user, update, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        std::cout << "Calling Runtime::Setup in tool mode...\n";
        const auto status = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(status) << std::dec << '\n';
        // Treat any nonzero status conservatively as an inconclusive setup.
        if (status != 0) return 11;

        auto* kernel = runtime.kernel_state();
        if (!kernel) {
            std::cerr << "Setup returned zero, but kernel_state is null.\n";
            runtime.Shutdown();
            return 12;
        }
        constexpr auto path = "data/player_dll/dllsoma.dll";
        const auto before = kernel->FindRecompiledModule(path);
        std::cout << "Soma registry entry before explicit registration: "
                  << (before ? "present" : "absent") << '\n';
        std::cout << "Calling RegisterRecompiledModules...\n";
        RegisterRecompiledModules(kernel);
        const auto after = kernel->FindRecompiledModule(path);
        std::cout << "Soma registry entry after explicit registration: "
                  << (after ? "present" : "absent") << '\n';
        if (after) {
            std::cout << "pe_name: " << after->pe_name << '\n';
            std::cout << "guest_path: " << after->guest_path << '\n';
            std::cout << "shared_lib_name: " << after->shared_lib_name << '\n';
        }
        std::cout << "Calling Runtime::Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return after ? 0 : 13;
    } catch (const std::exception& e) {
        std::cerr << "C++ exception: " << e.what() << '\n';
        return 20;
    } catch (...) {
        std::cerr << "Unknown C++ exception.\n";
        return 21;
    }
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII

$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$registryObject" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host "Sandbox folder: $sandbox"
Write-Host '=== Compile and link output ==='
Push-Location $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was not run.'
if ($buildExitCode -ne 0) { throw "Registry setup diagnostic build failed with exit code $buildExitCode." }

````

## harmonyrecomp/lucky-set/probe-rex-soma-load-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. This script builds the probe but DOES NOT run it.
# The executable, if run later, attempts module loading and may have side effects.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$registryObject = Join-Path $root '.setup\package\src\out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\module_registry.cpp.obj'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$guestDll = Join-Path $root 'assets\data\player_dll\dllSoma.dll'
$guestPatch = Join-Path $root 'assets\data\player_dll\dllSoma.dllp'
$nativeDll = Join-Path $root 'harmonyrecomp_dllSoma.dll'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $registryObject, $vsDevCmd, $guestDll, $guestPatch, $nativeDll)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-soma-load-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$guestDir = Join-Path $sandbox 'game\data\player_dll'
foreach ($dir in @($probeDir, $guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'update'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}

# Preserve the exact on-disk names; Windows existence checks do not establish Linux behavior.
Copy-Item -LiteralPath $guestDll -Destination (Join-Path $guestDir 'dllSoma.dll')
Copy-Item -LiteralPath $guestPatch -Destination (Join-Path $guestDir 'dllSoma.dllp')
Copy-Item -LiteralPath $nativeDll -Destination (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll')

# Verify each copied file matches its source at the time of this check.
foreach ($pair in @(
    @($guestDll, (Join-Path $guestDir 'dllSoma.dll')),
    @($guestPatch, (Join-Path $guestDir 'dllSoma.dllp')),
    @($nativeDll, (Join-Path $probeDir 'harmonyrecomp_dllSoma.dll'))
)) {
    $originalHash = (Get-FileHash -LiteralPath $pair[0] -Algorithm SHA256).Hash
    $copyHash = (Get-FileHash -LiteralPath $pair[1] -Algorithm SHA256).Hash
    if ($originalHash -ne $copyHash) { throw "Copy hash mismatch: $($pair[1])" }
    Write-Host "Verified SHA-256 $copyHash : $($pair[1])"
}

$source = @'
#include <cstdint>
#include <exception>
#include <filesystem>
#include <iomanip>
#include <iostream>
#include <utility>
#include <rex/runtime.h>
#include <rex/system/kernel_state.h>
#include <rex/system/user_module.h>

void RegisterRecompiledModules(rex::system::KernelState*);

int main() {
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        // Run only from the dedicated sandbox, never from the game root.
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto update = sandbox / "update";
        const auto cache = sandbox / "cache";
        for (const auto& dir : {game, user, update, cache}) {
            if (!std::filesystem::is_directory(dir)) {
                std::cerr << "Missing sandbox directory: " << dir << '\n';
                return 10;
            }
        }
        if (!std::filesystem::is_regular_file(game / "data" / "player_dll" / "dllSoma.dll")) {
            std::cerr << "Sandbox Soma guest DLL is missing.\n";
            return 11;
        }

        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced diagnostic: tool mode, no main PPCImageConfig or default.xex.\n";
        rex::Runtime runtime(game, user, update, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto status = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(status) << std::dec << '\n';
        if (status != 0) return 12;

        auto* kernel = runtime.kernel_state();
        if (!kernel) {
            std::cerr << "Kernel state is null.\n";
            runtime.Shutdown();
            return 13;
        }
        RegisterRecompiledModules(kernel);
        const auto registry = kernel->FindRecompiledModule("data/player_dll/dllsoma.dll");
        std::cout << "Exact Soma registry entry: " << (registry ? "present" : "absent") << '\n';
        if (!registry) {
            runtime.Shutdown();
            return 14;
        }

        // This is a candidate VFS path, not yet a verified loader convention.
        // false avoids requesting the guest DLL entry point, but does not rule
        // out other guest, native-library, runtime, or process side effects.
        constexpr auto candidate = "game:/data/player_dll/dllSoma.dll";
        std::cout << "Attempting LoadUserModule with call_entry=false: " << candidate << '\n';
        bool loaded = false;
        {
            auto module = kernel->LoadUserModule(candidate, false);
            if (!module) {
                std::cerr << "LoadUserModule returned null.\n";
            } else {
                loaded = true;
                std::cout << "Module name: " << module->name() << '\n';
                std::cout << "Module path: " << module->path() << '\n';
                std::cout << "Processor-module pointer: "
                          << (module->processor_module() ? "non-null" : "null") << '\n';
                std::cout << "Requesting unload with call_entry=false...\n";
                kernel->UnloadUserModule(module, false);
                std::cout << "UnloadUserModule returned.\n";
            }
        }
        std::cout << "Calling Runtime::Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        return loaded ? 0 : 15;
    } catch (const std::exception& e) {
        std::cerr << "C++ exception: " << e.what() << '\n';
        return 20;
    } catch (...) {
        std::cerr << "Unknown C++ exception.\n";
        return 21;
    }
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII
$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$registryObject" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host "Sandbox folder: $sandbox"
Write-Host '=== Compile and link output ==='
Push-Location $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was NOT run. Do not run it yet.'
if ($buildExitCode -ne 0) { throw "Soma load probe build failed with exit code $buildExitCode." }

````

## harmonyrecomp/lucky-set/probe-rex-vfs-path-build.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'

# Run from the game root. Copies hash-checked guest assets and builds only.
# It does not run the executable or initialize the runtime.
$root = (Get-Location).ProviderPath
$sdk = Join-Path $root '.setup\package\sdk'
$include = Join-Path $sdk 'include'
$library = Join-Path $sdk 'lib\rexruntime.lib'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$vsDevCmd = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat'
$runtimeDll = Join-Path $root 'rexruntime.dll'

if (-not (Test-Path -LiteralPath $include -PathType Container)) {
    throw "SDK include directory not found: $include"
}
foreach ($path in @($library, $clang, $vsDevCmd, $runtimeDll)) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Required file not found: $path"
    }
}
$runtimeHash = (Get-FileHash -LiteralPath $runtimeDll -Algorithm SHA256).Hash
if ($runtimeHash -ne '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD') {
    throw "Unexpected game-root rexruntime.dll SHA-256: $runtimeHash"
}
Write-Host "Game-root runtime SHA-256: $runtimeHash (actual loaded path must be checked at run time)"

$probeDir = Join-Path (Join-Path $root 'Research') ('rex-vfs-path-' + [guid]::NewGuid().ToString('N'))
$sandbox = Join-Path $probeDir 'sandbox'
$game = Join-Path $sandbox 'game'
$guestDir = Join-Path $game 'data\player_dll'
foreach ($dir in @($guestDir, (Join-Path $sandbox 'user'), (Join-Path $sandbox 'cache'))) {
    [void](New-Item -ItemType Directory -Path $dir -Force)
}
Set-Content -LiteralPath (Join-Path $sandbox 'probe-sandbox.marker') -Value 'rex-vfs-path-probe' -Encoding ASCII

$copies = @(
    @{ Source = (Join-Path $root 'assets\default.xex'); Target = (Join-Path $game 'default.xex'); Hash = '0D625B8143E6F25ACA7FA483FBD4B649CD01BCD446BB26B78A0EE25B46E66DD8' },
    @{ Source = (Join-Path $root 'assets\default.xexp'); Target = (Join-Path $game 'default.xexp'); Hash = '4228A979F7FF7542F56B337E6606E7B4D2FF6BD228CE480034A54CF7DBD0BD27' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dll'); Target = (Join-Path $guestDir 'dllSoma.dll'); Hash = '2C552BA776432DFB2D23A8A2E0ADD9792D9F62F4093257235153669D895D9AF0' },
    @{ Source = (Join-Path $root 'assets\data\player_dll\dllSoma.dllp'); Target = (Join-Path $guestDir 'dllSoma.dllp'); Hash = '01179CC9DDF658FF1EC818554EC62A108537F946B015C79AB368CA072481DD56' }
)
foreach ($copy in $copies) {
    if (-not (Test-Path -LiteralPath $copy.Source -PathType Leaf)) {
        throw "Required source file not found: $($copy.Source)"
    }
    $sourceHash = (Get-FileHash -LiteralPath $copy.Source -Algorithm SHA256).Hash
    if ($sourceHash -ne $copy.Hash) { throw "Unexpected SHA-256 for $($copy.Source): $sourceHash" }
    Copy-Item -LiteralPath $copy.Source -Destination $copy.Target
    $targetHash = (Get-FileHash -LiteralPath $copy.Target -Algorithm SHA256).Hash
    if ($targetHash -ne $copy.Hash) { throw "Copy hash mismatch: $($copy.Target)" }
    Write-Host "Verified SHA-256 $targetHash : $($copy.Target)"
}

$source = @'
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <cstdint>
#include <cstdlib>
#include <exception>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <utility>
#include <rex/runtime.h>
#include <rex/filesystem/vfs.h>

static void ReportRuntimePath() {
    HMODULE module = GetModuleHandleW(L"rexruntime.dll");
    if (!module) {
        std::cout << "rexruntime.dll: not found by tested module name\n";
        return;
    }
    wchar_t path[32768] = {};
    const DWORD length = GetModuleFileNameW(module, path, 32768);
    if (length == 0 || length >= 32768) {
        std::cout << "rexruntime.dll: loaded; path lookup failed or truncated\n";
        return;
    }
    std::cout << "Loaded rexruntime.dll: " << std::filesystem::path(path) << '\n';
}

static void CheckPath(rex::filesystem::VirtualFileSystem* vfs, const char* path) {
    std::cout << "Resolving: " << path << '\n';
    auto* entry = vfs->ResolvePath(path);
    if (!entry) {
        std::cout << "  Result: null\n";
        return;
    }
    std::cout << "  Result: entry\n"
              << "  Entry name: " << entry->name() << '\n'
              << "  Entry path: " << entry->path() << '\n'
              << "  Entry absolute_path: " << entry->absolute_path() << '\n'
              << "  Entry size: " << entry->size() << '\n'
              << "  Entry attributes: 0x" << std::hex << std::uppercase
              << entry->attributes() << std::dec << '\n';
}

int main() {
    std::cout << std::unitbuf;
    std::cerr << std::unitbuf;
    try {
        const auto sandbox = std::filesystem::current_path();
        const auto game = sandbox / "game";
        const auto user = sandbox / "user";
        const auto cache = sandbox / "cache";
        const auto player = game / "data" / "player_dll";
        std::string marker;
        std::ifstream markerFile(sandbox / "probe-sandbox.marker");
        std::getline(markerFile, marker);
        if (marker != "rex-vfs-path-probe" ||
            !std::filesystem::is_directory(user) || !std::filesystem::is_directory(cache) ||
            !std::filesystem::is_regular_file(game / "default.xex") ||
            !std::filesystem::is_regular_file(game / "default.xexp") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dll") ||
            !std::filesystem::is_regular_file(player / "dllSoma.dllp")) {
            std::cerr << "Run only from the prepared VFS sandbox with all required files.\n";
            return 10;
        }
        if (_putenv_s("REX_XEX_APPLY_PATCHES", "1") != 0) {
            std::cerr << "Could not set the process-local patch variable.\n";
            return 11;
        }
        std::cout << "Sandbox: " << sandbox << '\n';
        std::cout << "Reduced tool-mode setup; game and update roots use sandbox/game.\n";
        std::cout << "No module registration, XEX load, Soma load, open, or explicit launch requested.\n";
        ReportRuntimePath();
        rex::Runtime runtime(game, user, game, cache);
        rex::RuntimeConfig config;
        config.tool_mode = true;
        const auto status = runtime.Setup(std::move(config));
        std::cout << "Setup status: 0x" << std::hex << std::uppercase
                  << static_cast<std::uint32_t>(status) << std::dec << '\n';
        if (status != 0) return 12;
        auto* vfs = runtime.file_system();
        if (!vfs) {
            std::cerr << "Runtime VFS pointer is null.\n";
            runtime.Shutdown();
            return 13;
        }
        // Controls and variants only. Entry paths are VFS-reported values,
        // not necessarily native Windows host paths. Never open or mutate entries.
        CheckPath(vfs, "game:\\default.xex");
        CheckPath(vfs, "game:/data/player_dll/dllSoma.dll");
        CheckPath(vfs, "game:\\data\\player_dll\\dllSoma.dll");
        CheckPath(vfs, "d:\\data\\player_dll\\dllSoma.dll");
        CheckPath(vfs, "game:/data/player_dll/__rex_vfs_absent_control__.dll");
        std::cout << "Calling Shutdown...\n";
        runtime.Shutdown();
        std::cout << "Shutdown returned.\n";
        // Resolution outcomes are measurements, not pass/fail assertions.
        return 0;
    } catch (const std::exception& e) {
        std::cerr << "C++ exception: " << e.what() << '\n';
        return 20;
    } catch (...) {
        std::cerr << "Unknown C++ exception.\n";
        return 21;
    }
}
'@

$sourcePath = Join-Path $probeDir 'probe.cpp'
$batchPath = Join-Path $probeDir 'build-probe.cmd'
Set-Content -LiteralPath $sourcePath -Value $source -Encoding ASCII
$batch = @"
@echo off
call "$vsDevCmd" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%
"$clang" --version
"$clang" -std=gnu++23 -O0 -DNDEBUG -fms-runtime-lib=dll -msse4.1 -DREX_FUNC_TABLE_BASE=0x8C000000ull -DREX_HAS_D3D12=1 -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DTRACY_DELAYED_INIT -DTRACY_ENABLE -DTRACY_FIBERS -DTRACY_IMPORTS -DTRACY_MANUAL_LIFETIME -DTRACY_ON_DEMAND -isystem "$include" -isystem "$include\tracy" -isystem "$include\dxc" "probe.cpp" "$library" -Wl,/nodefaultlib:libcmt.lib -o "probe.exe"
exit /b %errorlevel%
"@
Set-Content -LiteralPath $batchPath -Value $batch -Encoding ASCII

Write-Host "Probe folder: $probeDir"
Write-Host "Sandbox folder: $sandbox"
Write-Host '=== Compile and link output ==='
Push-Location -LiteralPath $probeDir
try {
    & cmd.exe /d /c $batchPath
    $buildExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
Write-Host "`nBuild exit code: $buildExitCode"
Write-Host 'The probe executable was NOT run. Do not run it yet.'
if ($buildExitCode -ne 0) { throw "VFS path probe build failed with exit code $buildExitCode." }

````

## harmonyrecomp/lucky-set/scan-guard-candidates.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [Parameter(Mandatory = $true)]
    [string]$GuardFile
)

$ErrorActionPreference = 'Stop'
$inputPath = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
[byte[]]$data = [System.IO.File]::ReadAllBytes($inputPath)

function Read-U32BE([byte[]]$bytes, [int]$offset) {
    return [uint32](([uint64]$bytes[$offset] * 16777216) +
        ([uint64]$bytes[$offset + 1] * 65536) +
        ([uint64]$bytes[$offset + 2] * 256) + $bytes[$offset + 3])
}

if ($data.Length -lt 20 -or [System.Text.Encoding]::ASCII.GetString($data, 0, 4) -ne 'GURD') {
    throw 'The input is not a valid-looking GURD file.'
}
$version = Read-U32BE $data 4
$count = Read-U32BE $data 8
$first = Read-U32BE $data 12
$recordSize = 78
if ($count -gt 10000 -or (16 + [long]$count * $recordSize + 4) -ne $data.Length) {
    throw "Unexpected table length/count: $($data.Length) bytes, $count rows. No report written."
}

$patterns = @(
    @{ Name = 'Three 7s'; Need = @{ 7 = 4 }; Evidence = 'DEF/HP/MP/LCK: four +7 values' },
    @{ Name = 'Sonic Boots'; Need = @{ 5 = 3; 1 = 2 }; Evidence = 'DEF/HP/MP +5; STR/INT +1' },
    @{ Name = 'Ebisu Raiment'; Need = @{ 10 = 3; 5 = 1; 1 = 1 }; Evidence = 'three resistances +10; LCK +5; DEF +1' },
    @{ Name = 'Thief Ring'; Need = @{ 10 = 1 }; Evidence = 'LCK +10 (broad filter)' }
)
$rows = @()
for ($ordinal = 0; $ordinal -lt $count; $ordinal++) {
    $start = 16 + $ordinal * $recordSize
    $values = @{}
    $parts = for ($offset = 0; $offset -lt $recordSize; $offset += 2) {
        $value = ([int]$data[$start + $offset] * 256) + $data[$start + $offset + 1]
        if (-not $values.ContainsKey($value)) { $values[$value] = 0 }
        $values[$value]++
        '{0:X2}:{1:X4}' -f $offset, $value
    }
    $rows += [pscustomobject]@{
        Ordinal = $ordinal
        FileOffset = $start
        WordAt4 = Read-U32BE $data ($start + 4)
        Values = $values
        Words = $parts -join ' '
    }
}

$report = [System.Collections.Generic.List[string]]::new()
$report.Add('READ-ONLY GUARDSET CANDIDATE SCAN')
$report.Add("Input: $inputPath")
$report.Add("SHA-256: $((Get-FileHash -LiteralPath $inputPath -Algorithm SHA256).Hash)")
$report.Add(('Version: {0}; count: {1}; header first: {2}; record size: {3}' -f $version, $count, $first, $recordSize))
$report.Add('All offsets are hexadecimal. Words are aligned big-endian 16-bit values.')
$report.Add('Matches are hypotheses only: unrelated fields can produce false positives.')
$report.Add('A missing match does not disprove an item: field encoding may differ.')
$report.Add('Ordinal, header first + ordinal, and the word at +04 are not verified item IDs.')
$report.Add('')
foreach ($pattern in $patterns) {
    $matches = @($rows | Where-Object {
        $row = $_
        $ok = $true
        foreach ($entry in $pattern.Need.GetEnumerator()) {
            if (-not $row.Values.ContainsKey([int]$entry.Key) -or $row.Values[[int]$entry.Key] -lt $entry.Value) {
                $ok = $false
                break
            }
        }
        $ok
    })
    $report.Add(('=== {0}: {1} candidates ===' -f $pattern.Name, $matches.Count))
    $report.Add(('Pattern: {0}' -f $pattern.Evidence))
    foreach ($row in $matches) {
        $report.Add(('Ordinal {0}; file offset 0x{1:X}; word +04 = 0x{2:X8}' -f $row.Ordinal, $row.FileOffset, $row.WordAt4))
        $report.Add(('  {0}' -f $row.Words))
    }
    $report.Add('')
}

$outputPath = Join-Path (Get-Location).ProviderPath 'guard-candidates.txt'
if (Test-Path -LiteralPath $outputPath) {
    throw "Output already exists: $outputPath. Move or rename it before running again."
}
$stream = [System.IO.File]::Open($outputPath, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write)
try {
    $writer = [System.IO.StreamWriter]::new($stream, [System.Text.UTF8Encoding]::new($false))
    try { foreach ($line in $report) { $writer.WriteLine($line) } }
    finally { $writer.Dispose() }
}
finally { $stream.Dispose() }
Write-Host "Report saved to: $outputPath"

````

## harmonyrecomp/lucky-set/scan-price-code.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$researchDir = Join-Path $root 'Research'

if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source directory not found: $sourceDir"
}

$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in: $sourceDir" }
New-Item -ItemType Directory -Path $researchDir -Force | Out-Null
$reportPath = Join-Path $researchDir ('price-code-candidates-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))

# The price test changed the word at +0x48. +0x46 is included because
# the field width and how the game addresses the record are not verified.
# An offset in code is not proof that it refers to a guard record.
$interesting = @(20, 58, 60, 62, 64, 68, 70, 72, 76)
$candidates = [System.Collections.Generic.List[object]]::new()
$totalFunctions = 0

function Save-Candidate {
    param($current, $result)
    if ($null -eq $current -or $current.Loads.Count -eq 0) { return }
    $priceLoads = @($current.Loads | Where-Object { $_.Offset -eq 70 -or $_.Offset -eq 72 })
    if ($priceLoads.Count -eq 0) { return }

    $bestScore = 0
    foreach ($base in @($priceLoads | ForEach-Object { $_.Base } | Sort-Object -Unique)) {
        $sameBase = @($current.Loads | Where-Object { $_.Base -eq $base })
        $offsets = @($sameBase | ForEach-Object { $_.Offset } | Sort-Object -Unique)
        $score = 0
        if ($offsets -contains 72) { $score += 2 }
        if ($offsets -contains 70) { $score += 1 }
        if ($offsets -contains 76) { $score += 3 }
        foreach ($statOffset in @(58, 60, 62, 64)) {
            if ($offsets -contains $statOffset) { $score += 1 }
        }
        if ($current.HasStride78) { $score += 2 }
        if ($score -gt $bestScore) { $bestScore = $score }
    }
    $result.Add([pscustomobject]@{
        File = $current.File; Function = $current.Function; Line = $current.Line
        Score = $bestScore; HasStride78 = $current.HasStride78
        Loads = @($current.Loads)
    })
}

foreach ($file in $files) {
    Write-Host "Scanning $($file.Name)..."
    $reader = [System.IO.StreamReader]::new($file.FullName)
    $lineNumber = 0
    $current = $null
    try {
        while ($null -ne ($line = $reader.ReadLine())) {
            $lineNumber++
            if ($line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)') {
                Save-Candidate $current $candidates
                $totalFunctions++
                $current = [pscustomobject]@{
                    File = $file.Name; Function = $Matches[1]; Line = $lineNumber
                    HasStride78 = $false
                    Loads = [System.Collections.Generic.List[object]]::new()
                }
                continue
            }
            if ($null -eq $current) { continue }
            if ($line -match '^\s*//\s*mulli\s+r\d+,\s*r\d+,\s*(?:78|0x4[eE])\b') {
                $current.HasStride78 = $true
            }
            if ($line -match '^\s*//\s*(?:lhz|lha|lwz|lbz)\s+r\d+,\s*(-?\d+)\(r(\d+)\)') {
                $offset = [int]$Matches[1]
                $base = [int]$Matches[2]
                if ($offset -in $interesting) {
                    $current.Loads.Add([pscustomobject]@{
                        Offset = $offset; Base = $base; Line = $lineNumber; Text = $line.Trim()
                    })
                }
            }
        }
        Save-Candidate $current $candidates
    }
    finally { $reader.Dispose() }
}

$sorted = @($candidates | Sort-Object @{Expression='Score';Descending=$true}, File, Line)
$report = [System.Collections.Generic.List[string]]::new()
$report.Add('Read-only generated code heuristic search')
$report.Add('A price-offset load is only a lead, not proof of armor or shop code.')
$report.Add('Search covers immediate decimal load offsets in original PPC comments only.')
$report.Add('Register reuse can produce false positives; adjusted addresses, different offsets,')
$report.Add('registers and separate functions can produce false negatives.')
$report.Add("Source directory: $sourceDir")
$report.Add("Files: $($files.Count); functions: $totalFunctions; candidates: $($sorted.Count)")
$report.Add('Showing at most 100 candidates ranked by a simple same-base-offset heuristic.')
$report.Add('')
foreach ($candidate in ($sorted | Select-Object -First 100)) {
    $report.Add(('{0} {1}:{2} score={3} stride78={4}' -f $candidate.Function, $candidate.File, $candidate.Line, $candidate.Score, $candidate.HasStride78))
    foreach ($load in ($candidate.Loads | Select-Object -First 30)) {
        $report.Add(('  line {0}: {1}' -f $load.Line, $load.Text))
    }
    if ($candidate.Loads.Count -gt 30) { $report.Add('  ... additional loads omitted') }
    $report.Add('')
}
[System.IO.File]::WriteAllLines($reportPath, $report, [System.Text.Encoding]::UTF8)
Write-Host "Saved report: $reportPath"
Write-Host "Total candidate functions: $($sorted.Count)"

````

## harmonyrecomp/lucky-set/trace-armor-descriptor-and-eligibility.ps1

Preserved source: `historical`.

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir. Run from the game directory."
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated C++ source files found in $sourceDir" }
$targets = @('sub_8246D4A8', 'sub_823C98B0', 'sub_8246E588')
$counts = @{}
foreach ($name in $targets) { $counts[$name] = 0 }
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('armor-descriptor-eligibility-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Read-only static trace: descriptor construction and item eligibility helpers')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Definitions only; runtime registration, character eligibility, text resolution and save safety are not observed.')
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $active = $false
        $current = ''
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $name = $Matches[1]
                if ($targets -contains $name) {
                    $active = $true
                    $current = $name
                    $counts[$name]++
                    $writer.WriteLine("`n=== Definition $name : $($file.Name):$($i + 1) ===")
                }
            }
            if ($active) {
                $writer.WriteLine("$($i + 1): $line")
                if ($line -match '^\}') { $active = $false }
            }
        }
        if ($active) { $writer.WriteLine("WARNING: $current did not end before EOF") }
    }
    $writer.WriteLine("`nFiles scanned: $($files.Count)")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host 'Upload the report. This reads generated code only and does not require starting the game.'

````

## harmonyrecomp/lucky-set/trace-armor-enumeration-filters.ps1

Preserved source: `historical`.

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir. Run from the game directory."
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated C++ source files found in $sourceDir" }
$targets = @('sub_8246D6A8', 'sub_823C8BE8', 'sub_823C96C8', 'sub_823CA840')
$counts = @{}
foreach ($name in $targets) { $counts[$name] = 0 }
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('armor-enumeration-filters-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Read-only static trace: armor shop enumeration and filter helpers')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Definitions only; runtime state, package loading, text resolution and save safety are not observed.')
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $active = $false
        $current = ''
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $name = $Matches[1]
                if ($targets -contains $name) {
                    $active = $true
                    $current = $name
                    $counts[$name]++
                    $writer.WriteLine("`n=== Definition $name : $($file.Name):$($i + 1) ===")
                }
            }
            if ($active) {
                $writer.WriteLine("$($i + 1): $line")
                if ($line -match '^\}') { $active = $false }
            }
        }
        if ($active) { $writer.WriteLine("WARNING: $current did not end before EOF") }
    }
    $writer.WriteLine("`nFiles scanned: $($files.Count)")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host 'Upload the report. This reads generated code only and does not require starting the game.'

````

## harmonyrecomp/lucky-set/trace-armor-text-lookup.ps1

Preserved source: `historical`.

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir. Run from the game directory."
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourceDir" }
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('armor-text-lookup-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$targets = @('sub_8246D740', 'sub_8246D4A8')
$counts = @{}; foreach ($name in $targets) { $counts[$name] = 0 }
$targetDefs = New-Object 'System.Collections.Generic.List[object]'
$candidates = New-Object 'System.Collections.Generic.List[object]'
$maxFunctionLines = 10000
$incomplete = 0
foreach ($file in $files) {
    $lines = [IO.File]::ReadAllLines($file.FullName)
    for ($i = 0; $i -lt $lines.Length; $i++) {
        if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') { continue }
        $name = $Matches[1]
        $start = $i
        $end = $i + 1
        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end - $start) -lt $maxFunctionLines) { $end++ }
        if ($end -ge $lines.Length -or ($end - $start) -ge $maxFunctionLines) {
            $incomplete++
            continue
        }
        $body = $lines[$start..$end] -join "`n"
        $entry = [pscustomobject]@{ Name = $name; File = $file.Name; Start = $start + 1; Lines = $lines[$start..$end]; Score = 0; Reasons = '' }
        if ($targets -contains $name) {
            $counts[$name]++
            $targetDefs.Add($entry)
        } elseif ($body -match '\bsub_8246D8E8\s*\(\s*ctx\s*,\s*base\s*\)\s*;' -and
                  $body -match '//\s*li\s+r6\s*,\s*78\b') {
            $score = 0; $reasons = New-Object 'System.Collections.Generic.List[string]'
            if ($body -match '//\s*oris\s+r\d+\s*,\s*r\d+\s*,\s*3\b') { $score += 4; $reasons.Add('oris-immediate-3') }
            if ($body -match '//\s*lwz\s+r\d+\s*,\s*4\(r3\)') { $score += 2; $reasons.Add('word-at-return-pointer-plus-4') }
            if ($body -match '//\s*oris\s+r\d+\s*,\s*r\d+\s*,\s*2\b') { $score += 1; $reasons.Add('oris-immediate-2') }
            $entry.Score = $score; $entry.Reasons = ($reasons -join ', ')
            $candidates.Add($entry)
        }
        $i = $end
    }
}
$writer = [IO.StreamWriter]::new($output, $false, [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Read-only armor text and package lookup trace')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Heuristic search: direct sub_8246D8E8 calls and an immediate stride 78 in the same function.')
    $writer.WriteLine('Ranked hints are not proof of armor description, text groups, or runtime behavior. Indirect calls and other coding patterns are missed.')
    $writer.WriteLine("Files scanned: $($files.Count); incomplete or oversized function definitions: $incomplete")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
    $writer.WriteLine("Stride-78 candidate functions: $($candidates.Count); up to 12 included below")
    foreach ($entry in $targetDefs) {
        $writer.WriteLine("`n=== Target $($entry.Name) : $($entry.File):$($entry.Start) ===")
        for ($j = 0; $j -lt $entry.Lines.Count; $j++) { $writer.WriteLine(('{0}: {1}' -f ($entry.Start + $j), $entry.Lines[$j])) }
    }
    foreach ($entry in @($candidates | Sort-Object -Property @{Expression='Score';Descending=$true}, @{Expression='Name';Descending=$false} | Select-Object -First 12)) {
        $writer.WriteLine("`n=== Candidate $($entry.Name) : $($entry.File):$($entry.Start); score=$($entry.Score); hints=$($entry.Reasons) ===")
        for ($j = 0; $j -lt $entry.Lines.Count; $j++) { $writer.WriteLine(('{0}: {1}' -f ($entry.Start + $j), $entry.Lines[$j])) }
    }
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Files scanned: $($files.Count); stride-78 candidates: $($candidates.Count); incomplete definitions: $incomplete"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host 'Read-only source scan. No game or content files were modified.'

````

## harmonyrecomp/lucky-set/trace-boot-accumulator-readers.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory not found: $SourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-accumulator-readers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))

# Caps bound report size, not scan coverage. Earlier source files can fill a cap.
$limits = @{ Definition = 1; Caller = 80; Direct = 180; Alias = 120 }
$counts = @{ Definition = 0; Caller = 0; Direct = 0; Alias = 0 }
$printed = @{ Definition = 0; Caller = 0; Direct = 0; Alias = 0 }
$functionName = '<outside detected function>'
$inFunction = $false
$unclosed = 0

function Write-Context {
    param([string]$Title, [string[]]$Lines, [int]$At, [int]$Radius, [string]$FileName)
    $lo = [Math]::Max(0, $At - $Radius)
    $hi = [Math]::Min($Lines.Length - 1, $At + $Radius)
    $writer.WriteLine("`n=== $Title $FileName`:$($At + 1) (lines $($lo + 1)-$($hi + 1)) ===")
    for ($k = $lo; $k -le $hi; $k++) {
        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $Lines[$k]))
    }
}

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT ACCUMULATOR READER TRACE')
    $writer.WriteLine('Only this new timestamped report is written. Game files, saves, packages, archives and settings are not modified.')
    $writer.WriteLine('Paths can reveal your Windows username. Generated code is static evidence, not a runtime measurement.')
    $writer.WriteLine('Prior selector-1 branch: argument 5 of sub_8245E2B0 is copied to r28; r11=r28+96; selector branch accesses r11+28 (total +124).')
    $writer.WriteLine('Searches direct PPC comment loads at displacement 124 and nearby +96 alias / +28 load patterns, plus callers of sub_8245DF78.')
    $writer.WriteLine('Same displacement does NOT prove object identity; aliases may be stale or unrelated. Other offsets, indirect/indexed accesses, long-distance aliases, nonstandard comments and dynamic calls can be missed.')
    $writer.WriteLine('Contexts may cross function boundaries. Results are capped per section and ordered by source file; all matching lines are counted.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $functionName = '<outside detected function>'
        $inFunction = $false
        # For an alias, only a matching addi within the current detected function
        # and previous 160 source lines is considered. No register liveness is inferred.
        $aliasAt = @{}
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($inFunction) { $unclosed++ }
                $functionName = $Matches[1]
                $inFunction = $true
                $aliasAt = @{}
                if ($functionName -ieq 'sub_8245DF78') {
                    $counts.Definition++
                    if ($printed.Definition -lt $limits.Definition) {
                        $printed.Definition++
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}') { $end++ }
                        if ($end -ge $lines.Length) { $end = $lines.Length - 1 }
                        $writer.WriteLine("`n=== DISPATCHER DEFINITION $functionName $($file.Name):$($i + 1)-$($end + 1) ===")
                        for ($k = $i; $k -le $end; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
                    }
                }
            }
            if ($line -match '\bsub_8245DF78\s*\(\s*ctx\s*,\s*base\s*\)') {
                $counts.Caller++
                if ($printed.Caller -lt $limits.Caller) {
                    $printed.Caller++
                    Write-Context "DISPATCHER CALL in $functionName" $lines $i 60 $file.Name
                }
            }
            if ($line -match '^\s*//\s+addi\s+(r\d+)\s*,\s*r\d+\s*,\s*(?:96|0x60)\s*$') {
                $aliasAt[$Matches[1].ToLowerInvariant()] = $i
            }
            # PPC comments are matched, not their companion C++ load lines, to avoid duplicates.
            if ($line -match '^\s*//\s+(?:lfs|lfsu|lfd|lfdu|lwz|lwzu|lhz|lha|lbz)\s+[^,]+,\s*(?:124|0x7c)\s*\(\s*r\d+\s*\)') {
                $counts.Direct++
                if ($printed.Direct -lt $limits.Direct) {
                    $printed.Direct++
                    Write-Context "DIRECT +124 LOAD CANDIDATE in $functionName" $lines $i 22 $file.Name
                }
            }
            if ($line -match '^\s*//\s+(?:lfs|lfsu|lfd|lfdu|lwz|lwzu|lhz|lha|lbz)\s+[^,]+,\s*(?:28|0x1c)\s*\(\s*(r\d+)\s*\)') {
                $baseReg = $Matches[1].ToLowerInvariant()
                if ($aliasAt.ContainsKey($baseReg) -and ($i - $aliasAt[$baseReg]) -le 160) {
                    $counts.Alias++
                    if ($printed.Alias -lt $limits.Alias) {
                        $printed.Alias++
                        $radius = [Math]::Max(22, $i - $aliasAt[$baseReg] + 4)
                        Write-Context "POSSIBLE +96/+28 ALIAS in $functionName; addi line $($aliasAt[$baseReg] + 1)" $lines $i $radius $file.Name
                    }
                }
            }
            if ($inFunction -and $line -match '^\}\s*$') {
                $inFunction = $false
                $functionName = '<outside detected function>'
                $aliasAt = @{}
            }
        }
        if ($inFunction) { $unclosed++ }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($kind in @('Definition', 'Caller', 'Direct', 'Alias')) {
        $writer.WriteLine("$kind matches: $($counts[$kind]); printed: $($printed[$kind]); cap: $($limits[$kind])")
        if ($counts[$kind] -gt $limits[$kind]) {
            $writer.WriteLine("WARNING: $kind output capped; later matches were counted but their contexts were not printed.")
        }
    }
    $writer.WriteLine("Possibly incomplete/unclosed detected functions: $unclosed")
    if ($counts.Definition -eq 0) { $writer.WriteLine('WARNING: dispatcher definition not found; verify generated source build and directory.') }
    if ($counts.Caller -eq 0) { $writer.WriteLine('WARNING: no direct dispatcher calls found; indirect calls are not covered.') }
    $writer.WriteLine('Negative results do not rule out consumers. Verify pointer provenance, call arguments and any scaling before drawing conclusions.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Dispatcher definitions: $($counts.Definition); callers: $($counts.Caller); direct +124 loads: $($counts.Direct); possible aliases: $($counts.Alias)"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/trace-boot-alternate-buffer.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)
$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) { throw "Not a directory: $sourcePath" }
$files = @(Get-ChildItem -LiteralPath $sourcePath -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources in $sourcePath" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-alternate-buffer-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$definitions = 0; $calls = 0; $printed = 0; $cap = 30; $radius = 35; $maxLines = 12000
try {
    $writer.WriteLine('READ-ONLY ALTERNATE BOOT EFFECT BUFFER TRACE')
    $writer.WriteLine('Writes only this new report. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Paths may reveal your Windows username. Static code is not runtime evidence.')
    $writer.WriteLine('Extracts sub_8245F690, another caller of sub_8245B008, plus bounded direct caller contexts.')
    $writer.WriteLine('Investigate buffer construction and +28 provenance; similarity of offsets does not prove the same values or behavior.')
    $writer.WriteLine('Caller contexts can cross function boundaries; indirect calls and nonstandard definitions are missed.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($current -ieq 'sub_8245F690') {
                    $definitions++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) { $writer.WriteLine('WARNING: Definition not closed in file.'); $end = $lines.Length - 1 }
                    $last = [Math]::Min($end, $i + $maxLines - 1)
                    $writer.WriteLine("`n=== DEFINITION $current $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($k = $i; $k -le $last; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: Definition capped at $maxLines lines.") }
                }
            }
            if ($line -match '\bsub_8245F690\s*\(\s*ctx\s*,\s*base\s*\)') {
                $calls++
                if ($printed -lt $cap) {
                    $printed++
                    $lo = [Math]::Max(0, $i - $radius); $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                    $writer.WriteLine("`n=== DIRECT CALL in $current $($file.Name):$($i + 1) ===")
                    for ($k = $lo; $k -le $hi; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Definitions: $definitions; direct calls: $calls; contexts printed: $printed; cap: $cap")
    if ($definitions -ne 1) { $writer.WriteLine('WARNING: Expected exactly one definition; verify build and scope.') }
    if ($calls -gt $cap) { $writer.WriteLine('WARNING: Direct-call contexts capped.') }
    $writer.WriteLine('Trace branches and registers manually; buffer identity, virtual target and speed formula remain unproven.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"

````

## harmonyrecomp/lucky-set/trace-boot-buffer-consumer.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-buffer-consumer-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))

# Limit report growth while clearly reporting skipped lines and caller sites.
$targets = @('sub_8245ABE8', 'sub_8245AD10', 'sub_8245D9A0')
$definitionCounts = @{}
$callCounts = @{}
$callPrinted = @{}
foreach ($target in $targets) {
    $definitionCounts[$target] = 0
    $callCounts[$target] = 0
    $callPrinted[$target] = 0
}
$maxDefinitionLines = 16000
$maxCallsPerTarget = 60
$contextRadius = 45
$incomplete = 0

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT BUFFER CONSUMER TRACE')
    $writer.WriteLine('Only this new timestamped report is written. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Paths can reveal the Windows username. Generated code is static evidence, not runtime measurements.')
    $writer.WriteLine('In sub_8245ABE8, dispatcher argument r9 is stack+80 and the same buffer is passed as r4 to sub_8245AD10.')
    $writer.WriteLine('If the selector-1 path executes, its candidate buffer field is +124 (caller stack+204). Object and movement semantics remain unverified.')
    $writer.WriteLine('Full bounded definitions plus direct caller contexts are included; contexts can cross function boundaries.')
    $writer.WriteLine('Direct calls can miss indirect calls; no pointer liveness, dataflow or runtime behavior is automatically proved.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        $inFunction = $false
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($inFunction) { $incomplete++ }
                $current = $Matches[1]
                $inFunction = $true
                foreach ($target in $targets) {
                    if ($current -ieq $target) {
                        $definitionCounts[$target]++
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                        if ($end -ge $lines.Length) {
                            $writer.WriteLine("WARNING: definition $target in $($file.Name) does not close within this file.")
                            $end = $lines.Length - 1
                        }
                        $lastPrinted = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                        $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                        for ($k = $i; $k -le $lastPrinted; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
                        if ($lastPrinted -lt $end) {
                            $writer.WriteLine("WARNING: Definition truncated after $maxDefinitionLines lines; remaining lines not printed.")
                        }
                    }
                }
            }
            foreach ($target in $targets) {
                $pattern = '\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)'
                if ($line -match $pattern) {
                    $callCounts[$target]++
                    if ($callPrinted[$target] -lt $maxCallsPerTarget) {
                        $callPrinted[$target]++
                        $lo = [Math]::Max(0, $i - $contextRadius)
                        $hi = [Math]::Min($lines.Length - 1, $i + $contextRadius)
                        $writer.WriteLine("`n=== DIRECT CALL to $target in $current $($file.Name):$($i + 1) (lines $($lo + 1)-$($hi + 1)) ===")
                        for ($k = $lo; $k -le $hi; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
                    }
                }
            }
            if ($inFunction -and $line -match '^\}\s*$') {
                $current = '<outside detected function>'
                $inFunction = $false
            }
        }
        if ($inFunction) { $incomplete++ }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitionCounts[$target]); direct calls: $($callCounts[$target]); caller contexts printed: $($callPrinted[$target])")
        if ($definitionCounts[$target] -ne 1) { $writer.WriteLine("WARNING: Expected one definition for $target; verify source layout/build.") }
        if ($callCounts[$target] -gt $maxCallsPerTarget) { $writer.WriteLine("WARNING: Caller contexts capped for $target.") }
    }
    $writer.WriteLine("Possibly incomplete/unclosed detected functions: $incomplete")
    $writer.WriteLine('Follow buffer provenance and arithmetic manually; matches and negative results do not establish movement semantics.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/trace-boot-dll-readers.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) {
    throw "Generated source directory is not a folder: $root"
}
$modules = @(Get-ChildItem -LiteralPath $root -Directory | Where-Object { $_.Name -like 'dll_*' } | Sort-Object Name)
if ($modules.Count -eq 0) { throw "No dll_* module directories found in: $root" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-dll-readers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)

try {
    $writer.WriteLine('READ-ONLY GENERATED DLL MODULE BOOT READER SEARCH')
    $writer.WriteLine('Writes only this timestamped Research report. No game files, saves, mods, packages or settings are modified.')
    $writer.WriteLine('Paths may reveal the Windows username. Static heuristic only; no runtime observation or vtable identity is established.')
    $writer.WriteLine('Search scope: numbered harmonyrecomp_recomp.N.cpp files directly within generated/dll_* folders, not default or arbitrary nested files.')
    $writer.WriteLine('Finds PPC lfs/lfsu loads at +28 from r4 or registers copied from r4 at any point in the function.')
    $writer.WriteLine('Aliases are never invalidated: register reuse, branches and calls can make them stale. Indexed, interprocedural, integer, and other float access forms are missed.')
    $writer.WriteLine('Earlier virtual calls might modify the buffer. The actual module, virtual target, candidate row and speed formula remain unverified.')
    $writer.WriteLine("Generated root: $root")
    $writer.WriteLine("DLL module directories: $($modules.Count)")
    $writer.WriteLine("`n=== MODULE INVENTORY ===")
    foreach ($module in $modules) { $writer.WriteLine($module.Name) }

    $results = [Collections.Generic.List[object]]::new()
    $fileCount = 0
    $functionCount = 0
    $perModule = @{}
    foreach ($module in $modules) {
        $files = @(Get-ChildItem -LiteralPath $module.FullName -File -Filter 'harmonyrecomp_recomp.*.cpp' |
            Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
        foreach ($file in $files) {
            $fileCount++
            $lines = [IO.File]::ReadAllLines($file.FullName)
            $function = $null
            $aliases = @{}
            $functionStart = 0
            for ($i = 0; $i -lt $lines.Length; $i++) {
                $line = $lines[$i]
                if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                    $function = $Matches[1]
                    $functionStart = $i
                    $functionCount++
                    $aliases = @{ r4 = $true }
                }
                if ($null -ne $function) {
                    if ($line -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') {
                        $aliases[$Matches[1]] = $true
                    }
                    if ($line -match '^\s*//\s*lfsu?\s+f\d+,\s*28\((r\d+)\)\s*$') {
                        $reg = $Matches[1]
                        if ($aliases.ContainsKey($reg)) {
                            if (-not $perModule.ContainsKey($module.Name)) { $perModule[$module.Name] = 0 }
                            $perModule[$module.Name]++
                            $results.Add([pscustomobject]@{
                                Module = $module.Name; File = $file.FullName; Name = $file.Name
                                Function = $function; Start = $functionStart; Index = $i; Register = $reg
                                Instruction = $line.Trim()
                            })
                        }
                    }
                    if ($line -match '^\}\s*$') { $function = $null }
                }
            }
        }
    }
    $writer.WriteLine("`n=== TOTALS BY MATCHING MODULE ===")
    $writer.WriteLine("Numbered files: $fileCount; detected functions: $functionCount; matching load instructions: $($results.Count)")
    foreach ($key in @($perModule.Keys | Sort-Object)) { $writer.WriteLine(('{0}: {1}' -f $key, $perModule[$key])) }
    if ($results.Count -eq 0) { $writer.WriteLine('No matches with this narrow heuristic; this is not proof that DLL modules do not read the field.') }

    $cap = 150
    $shown = 0
    $writer.WriteLine("`n=== CANDIDATE LOAD CONTEXTS (first $cap in module/file order; not ranked) ===")
    $cachedFile = ''
    $cachedLines = @()
    foreach ($result in $results) {
        if ($shown -ge $cap) { break }
        if ($cachedFile -ne $result.File) {
            $cachedFile = $result.File
            $cachedLines = [IO.File]::ReadAllLines($cachedFile)
        }
        $shown++
        $writer.WriteLine("`n--- $($result.Module)/$($result.Name):$($result.Index + 1) function=$($result.Function) entry=$($result.Start + 1) alias=$($result.Register) ---")
        $lo = [Math]::Max($result.Start, $result.Index - 12)
        $hi = [Math]::Min($cachedLines.Length - 1, $result.Index + 16)
        for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $cachedLines[$j])) }
    }
    $writer.WriteLine("`nContexts printed: $shown of $($results.Count).")
    if ($results.Count -gt $cap) { $writer.WriteLine('WARNING: Candidate contexts were capped; earlier file order does not imply higher confidence.') }

    $writer.WriteLine("`n=== REGISTRY / EXPORT CLUES ===")
    $registry = Join-Path $root 'default\module_registry.cpp'
    if (Test-Path -LiteralPath $registry -PathType Leaf) {
        $lines = [IO.File]::ReadAllLines($registry)
        $writer.WriteLine("default/module_registry.cpp: $($lines.Length) lines; first 180 lines follow")
        $end = [Math]::Min($lines.Length, 180)
        for ($i = 0; $i -lt $end; $i++) { $writer.WriteLine(('{0}: {1}' -f ($i + 1), $lines[$i])) }
        if ($lines.Length -gt $end) { $writer.WriteLine('WARNING: Registry listing capped at 180 lines.') }
    } else { $writer.WriteLine('default/module_registry.cpp not found.') }
    $writer.WriteLine('Module-specific export/ordinal text matches in init and register files, first 100 lines total:')
    $clueCount = 0
    $clueShown = 0
    foreach ($module in $modules) {
        foreach ($name in @('harmonyrecomp_init.cpp', 'harmonyrecomp_register.cpp')) {
            $path = Join-Path $module.FullName $name
            if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { continue }
            $lines = [IO.File]::ReadAllLines($path)
            for ($i = 0; $i -lt $lines.Length; $i++) {
                if ($lines[$i] -match '(?i)export|ordinal|XexGetProcedureAddress') {
                    $clueCount++
                    if ($clueShown -lt 100) {
                        $writer.WriteLine(('{0}/{1}:{2}: {3}' -f $module.Name, $name, ($i + 1), $lines[$i]))
                        $clueShown++
                    }
                }
            }
        }
    }
    $writer.WriteLine("Registration clue lines: $clueCount; printed: $clueShown; cap: 100.")
    if ($clueCount -gt $clueShown) { $writer.WriteLine('WARNING: Registration clue lines capped.') }
    $writer.WriteLine('Absence of matching text does not prove export data is absent. Inspect implementations and module mapping separately.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/trace-boot-effect-selector.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)
$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory not found: $SourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourcePath" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-effect-selector-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$definitions = 0
$callSites = 0
$printedSites = 0
$siteLimit = 100
$oversized = 0
try {
    $writer.WriteLine('READ-ONLY ARMOR EFFECT SELECTOR AND CALLER TRACE')
    $writer.WriteLine('Only this report is written. Game files, saves, archives, packages and settings are not modified.')
    $writer.WriteLine('Source paths can reveal your Windows username. This is static analysis, not runtime evidence.')
    $writer.WriteLine('Extracts selector helper sub_8246E5F0 and +/-30 lines around direct calls to sub_8245E2B0.')
    $writer.WriteLine('The 78-byte lookup, effect selector, accumulator field and movement semantics still require verification.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') { continue }
            $name = $Matches[1]
            $start = $i
            $end = $i + 1
            while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end - $start) -lt 20000) { $end++ }
            if ($end -ge $lines.Length -or ($end - $start) -ge 20000) {
                $oversized++
                continue
            }
            if ($name -ieq 'sub_8246E5F0') {
                $definitions++
                $writer.WriteLine("`n=== SELECTOR DEFINITION $name $($file.Name):$($start + 1)-$($end + 1) ===")
                for ($j = $start; $j -le $end; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
            }
            for ($j = $start; $j -le $end; $j++) {
                if ($lines[$j] -notmatch '\bsub_8245E2B0\s*\(\s*ctx\s*,\s*base\s*\)') { continue }
                $callSites++
                if ($printedSites -ge $siteLimit) { continue }
                $printedSites++
                $lo = [Math]::Max($start, $j - 30)
                $hi = [Math]::Min($end, $j + 30)
                $writer.WriteLine("`n=== ACCUMULATOR CALL $name $($file.Name):$($j + 1) (context $($lo + 1)-$($hi + 1)) ===")
                for ($k = $lo; $k -le $hi; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
            }
            $i = $end
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Selector definitions found: $definitions")
    $writer.WriteLine("Direct accumulator call sites: $callSites; printed: $printedSites; cap: $siteLimit")
    $writer.WriteLine("Incomplete or oversized function scans: $oversized")
    if ($definitions -eq 0) { $writer.WriteLine('WARNING: selector definition not found; check the source build and directory.') }
    if ($callSites -eq 0) { $writer.WriteLine('WARNING: no direct callers found; indirect calls or other forms are not covered.') }
    if ($callSites -gt $siteLimit) { $writer.WriteLine('WARNING: caller output capped; not all caller contexts are included.') }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Selector definitions: $definitions; caller sites: $callSites; printed: $printedSites; incomplete/oversized: $oversized"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/trace-boot-effect-subbuffer.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-effect-subbuffer-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$target = 'sub_8245B008'
$definitionCount = 0
$callCount = 0
$printed = 0
$incomplete = 0
$maxDefinitionLines = 16000
$maxCallContexts = 40
$radius = 35

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT SUB-BUFFER CONSUMER TRACE')
    $writer.WriteLine('Only this new timestamped report is written. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Source paths can reveal your Windows username. This is static analysis, not runtime evidence.')
    $writer.WriteLine('In sub_8245AD10, r31 is the input buffer and r4=r31+96 when calling sub_8245B008.')
    $writer.WriteLine('If prior buffer provenance and selector-1 path hold, the candidate field is input r4+28 to sub_8245B008.')
    $writer.WriteLine('Extracts a bounded full definition and bounded direct caller contexts; contexts can cross function boundaries.')
    $writer.WriteLine('Direct calls may miss indirect calls. No automatic alias, branch reachability, movement or runtime verification is performed.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        $inFunction = $false
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($inFunction) { $incomplete++ }
                $current = $Matches[1]
                $inFunction = $true
                if ($current -ieq $target) {
                    $definitionCount++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $writer.WriteLine("WARNING: Definition in $($file.Name) did not close in this file.")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($k = $i; $k -le $last; $k++) {
                        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                    }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: Definition truncated after $maxDefinitionLines lines.") }
                }
            }
            if ($line -match '\bsub_8245B008\s*\(\s*ctx\s*,\s*base\s*\)') {
                $callCount++
                if ($printed -lt $maxCallContexts) {
                    $printed++
                    $lo = [Math]::Max(0, $i - $radius)
                    $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                    $writer.WriteLine("`n=== DIRECT CALL in $current $($file.Name):$($i + 1) (lines $($lo + 1)-$($hi + 1)) ===")
                    for ($k = $lo; $k -le $hi; $k++) {
                        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                    }
                }
            }
            if ($inFunction -and $line -match '^\}\s*$') {
                $current = '<outside detected function>'
                $inFunction = $false
            }
        }
        if ($inFunction) { $incomplete++ }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Definitions: $definitionCount; direct calls: $callCount; contexts printed: $printed; cap: $maxCallContexts")
    if ($definitionCount -ne 1) { $writer.WriteLine('WARNING: Expected one definition; verify source layout/build.') }
    if ($callCount -gt $maxCallContexts) { $writer.WriteLine('WARNING: Caller contexts were capped.') }
    $writer.WriteLine("Possibly incomplete/unclosed detected functions: $incomplete")
    $writer.WriteLine('Trace all registers and branches manually; this report does not establish speed or a multiplier.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/trace-boot-object-factory.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-object-factory-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$targets = @('sub_824457B8', 'sub_82656568')
$definitions = @{}
$calls = @{}
$shown = @{}
foreach ($target in $targets) { $definitions[$target] = 0; $calls[$target] = 0; $shown[$target] = 0 }
$maxDefinitionLines = 8000
$maxContextsPerTarget = 12
$radius = 30

try {
    $writer.WriteLine('READ-ONLY BOOT OBJECT FACTORY TRACE')
    $writer.WriteLine('Only this timestamped Research report is written. Game files, saves, packages, archives and settings are not modified.')
    $writer.WriteLine('Source paths can reveal your Windows username. Generated code is static evidence, not runtime observation.')
    $writer.WriteLine('Prior scan: sub_824457B8 stores an indirect-call result at r31+2340 after calling sub_82656568.')
    $writer.WriteLine('Same field offset does not prove object identity. The factory result, vtable slot +332 and movement behavior remain unresolved.')
    $writer.WriteLine('Full definitions are bounded; direct caller contexts may cross function boundaries. Indirect calls and nonstandard source forms may be missed.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                foreach ($target in $targets) {
                    if ($current -ieq $target) {
                        $definitions[$target]++
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                        if ($end -ge $lines.Length) {
                            $writer.WriteLine("WARNING: $target definition does not close in $($file.Name).")
                            $end = $lines.Length - 1
                        }
                        $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                        $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                        for ($j = $i; $j -le $last; $j++) {
                            $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                        }
                        if ($last -lt $end) { $writer.WriteLine("WARNING: Definition capped at $maxDefinitionLines lines.") }
                    }
                }
            }
            foreach ($target in $targets) {
                if ($line -match ('\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)')) {
                    $calls[$target]++
                    if ($shown[$target] -lt $maxContextsPerTarget) {
                        $shown[$target]++
                        $lo = [Math]::Max(0, $i - $radius)
                        $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                        $writer.WriteLine("`n=== DIRECT CALL $target in $current $($file.Name):$($i + 1) ===")
                        for ($j = $lo; $j -le $hi; $j++) {
                            $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                        }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("${target}: definitions=$($definitions[$target]); direct calls=$($calls[$target]); contexts printed=$($shown[$target]); cap=$maxContextsPerTarget")
        if ($definitions[$target] -ne 1) { $writer.WriteLine('WARNING: Expected one definition; verify source layout and build.') }
        if ($calls[$target] -gt $maxContextsPerTarget) { $writer.WriteLine('WARNING: Direct caller contexts were capped.') }
    }
    $writer.WriteLine('Trace registers and branches manually. This report alone does not prove the vtable target or any speed formula.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/trace-boot-player-readers.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Not a directory: $root" }
$names = @('dllalucard', 'dllaxearmor', 'dllcharlotte', 'dlljonathan', 'dllshanoa', 'dllsoma', 'dllsimon', 'dllfuma', 'dlljulius', 'dllrichter', 'dllmaria', 'dllyoko', 'dllnathan')
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-player-readers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read), [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY PLAYER MODULE BOOT READER SEARCH')
    $writer.WriteLine('Writes only this new Research report; no game files, saves, mods, packages, archives or settings are modified.')
    $writer.WriteLine('Paths may reveal a Windows username. This is static heuristic evidence, not runtime verification.')
    $writer.WriteLine('Scope: explicitly named player directories directly under generated; numbered harmonyrecomp_recomp.N.cpp files only.')
    $writer.WriteLine('Searches PPC lfs, lfsu and lwz at +28 from r4 or a register previously copied from r4 via mr in the same function.')
    $writer.WriteLine('Aliases are not invalidated: register reuse, calls and branches can produce false positives. Indexed access, other instructions and interprocedural aliases can be missed.')
    $writer.WriteLine('A +28 read, even a float read, does not establish object type, vtable target, pointer identity, movement or speed formula. Earlier virtual calls might modify the buffer.')
    $writer.WriteLine("Generated root: $root")
    $writer.WriteLine('Requested modules: ' + ($names -join ', '))
    $totalFiles = 0
    $totalFunctions = 0
    $totalHits = 0
    $totalPrinted = 0
    $modulesFound = 0
    foreach ($name in $names) {
        $dir = Join-Path $root $name
        $writer.WriteLine("`n=== MODULE $name ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) {
            $writer.WriteLine('Directory missing; not scanned. Dynamic mod modules may not be represented here.')
            continue
        }
        $modulesFound++
        $files = @(Get-ChildItem -LiteralPath $dir -File -Filter 'harmonyrecomp_recomp.*.cpp' | Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
        $hits = [Collections.Generic.List[object]]::new()
        $functions = 0
        foreach ($file in $files) {
            $totalFiles++
            $lines = [IO.File]::ReadAllLines($file.FullName)
            $function = $null
            $aliases = @{}
            $start = 0
            for ($i = 0; $i -lt $lines.Length; $i++) {
                $line = $lines[$i]
                if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                    $function = $Matches[1]
                    $start = $i
                    $aliases = @{ r4 = $true }
                    $functions++
                }
                if ($null -eq $function) { continue }
                if ($line -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') { $aliases[$Matches[1]] = $true }
                if ($line -match '^\s*//\s*(lfsu?|lwz)\s+(?:f|r)\d+,\s*28\((r\d+)\)\s*$') {
                    $op = $Matches[1]
                    $reg = $Matches[2]
                    if ($aliases.ContainsKey($reg)) {
                        $hits.Add([pscustomobject]@{ File = $file.FullName; FileName = $file.Name; Function = $function; Start = $start; Index = $i; Register = $reg; Op = $op; Instruction = $line.Trim() })
                    }
                }
                if ($line -match '^\}\s*$') { $function = $null }
            }
        }
        $totalFunctions += $functions
        $totalHits += $hits.Count
        $writer.WriteLine("Numbered files: $($files.Count); detected functions: $functions; candidate load instructions: $($hits.Count)")
        $writer.WriteLine('All candidate summaries, in file order (up to 500):')
        $summaryCount = 0
        foreach ($hit in $hits) {
            if ($summaryCount -ge 500) { break }
            $writer.WriteLine(('{0}:{1} {2} entry={3} alias={4} {5}' -f $hit.FileName, ($hit.Index + 1), $hit.Function, ($hit.Start + 1), $hit.Register, $hit.Instruction))
            $summaryCount++
        }
        if ($hits.Count -gt $summaryCount) { $writer.WriteLine("WARNING: Summary capped at $summaryCount of $($hits.Count) hits.") }
        $writer.WriteLine('Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):')
        $selected = @(@($hits | Where-Object { $_.Op -ne 'lwz' } | Select-Object -First 30) + @($hits | Where-Object { $_.Op -eq 'lwz' } | Select-Object -First 10))
        $cache = ''
        $contextLines = @()
        foreach ($hit in $selected) {
            if ($cache -ne $hit.File) { $cache = $hit.File; $contextLines = [IO.File]::ReadAllLines($cache) }
            $writer.WriteLine("`n--- $name/$($hit.FileName):$($hit.Index + 1) $($hit.Function) ---")
            $lo = [Math]::Max($hit.Start, $hit.Index - 20)
            $hi = [Math]::Min($contextLines.Length - 1, $hit.Index + 25)
            for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $contextLines[$j])) }
            $totalPrinted++
        }
        if ($hits.Count -gt $selected.Count) { $writer.WriteLine("WARNING: Contexts limited: $($selected.Count) of $($hits.Count) hits shown in this module.") }
    }
    $writer.WriteLine("`n=== TOTALS ===")
    $writer.WriteLine("Modules present: $modulesFound of $($names.Count); numbered files: $totalFiles; detected functions: $totalFunctions; candidate instructions: $totalHits; contexts printed: $totalPrinted")
    if ($totalFiles -eq 0) { $writer.WriteLine('WARNING: No numbered source files scanned; negative results are not meaningful.') }
    $writer.WriteLine('No automatic vtable or module-to-object mapping performed. Missing or patched modules remain unverified.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/trace-boot-record-110.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) { throw "Not a directory: $sourcePath" }
$files = @(Get-ChildItem -LiteralPath $sourcePath -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources in $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-record-110-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$targets = @('sub_82479998', 'sub_8245CD58')
$definitionCounts = @{}; $callCounts = @{}; $printedCounts = @{}
foreach ($target in $targets) { $definitionCounts[$target] = 0; $callCounts[$target] = 0; $printedCounts[$target] = 0 }
$definitionCap = 15000; $callerCap = 12; $radius = 30
try {
    $writer.WriteLine('READ-ONLY ALTERNATE BUFFER RECORD-110 TRACE')
    $writer.WriteLine('Writes only this report. No game files, saves, packages or settings are modified.')
    $writer.WriteLine('Paths may reveal your Windows username. Static generated code is not runtime evidence.')
    $writer.WriteLine('Extracts the direct caller of sub_8245F690 and the object lookup helper used at its record-110 call site.')
    $writer.WriteLine('Also prints bounded direct-caller contexts for both functions; indirect calls are not detected.')
    $writer.WriteLine('Record type 110, pointer identity, virtual targets and speed semantics are not established.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($current -in $targets) {
                    $target = $current
                    $definitionCounts[$target]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $writer.WriteLine("WARNING: $target definition not closed in $($file.Name).")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $definitionCap - 1)
                    $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($k = $i; $k -le $last; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: Definition capped at $definitionCap lines.") }
                }
            }
            foreach ($target in $targets) {
                $pattern = '\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)'
                if ($line -match $pattern) {
                    $callCounts[$target]++
                    if ($printedCounts[$target] -lt $callerCap) {
                        $printedCounts[$target]++
                        $lo = [Math]::Max(0, $i - $radius); $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                        $writer.WriteLine("`n=== DIRECT CALL $target in $current $($file.Name):$($i + 1) ===")
                        for ($k = $lo; $k -le $hi; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine(('{0}: definitions={1}; direct calls={2}; contexts printed={3}; cap={4}' -f $target, $definitionCounts[$target], $callCounts[$target], $printedCounts[$target], $callerCap))
        if ($definitionCounts[$target] -ne 1) { $writer.WriteLine('WARNING: Expected exactly one definition; verify source scope and build.') }
        if ($callCounts[$target] -gt $callerCap) { $writer.WriteLine('WARNING: Direct-call contexts capped.') }
    }
    $writer.WriteLine('Caller contexts can cross function boundaries. Indirect calls and nonstandard definitions are missed.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Please upload the report. No game files or saves were modified.'

````

## harmonyrecomp/lucky-set/trace-boot-speed-word.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$GuardFile = '.\assets\data\player\guardset.dat',
    [string]$DlcRoot = '.\.setup\package\src\assets\dlc',
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$outDir = Join-Path $root 'Research'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
function U16([byte[]]$b, [int]$p) { return ([int]$b[$p] * 256 + [int]$b[$p + 1]) }
function U32([byte[]]$b, [int]$p) {
    return [uint32](([uint64]$b[$p] * 16777216) + ([uint64]$b[$p + 1] * 65536) + ([uint64]$b[$p + 2] * 256) + $b[$p + 3])
}
$base = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
if (-not (Test-Path -LiteralPath $base -PathType Leaf)) { throw 'Base guard file not found.' }
$hash = (Get-FileHash -LiteralPath $base -Algorithm SHA256).Hash
$inputs = [System.Collections.Generic.List[object]]::new()
$inputs.Add([pscustomobject]@{ Kind='BASE'; Path=$base })
$enumErrors = @()
if (Test-Path -LiteralPath $DlcRoot -PathType Container) {
    $dlc = @(Get-ChildItem -LiteralPath $DlcRoot -Filter 'guardset_dlc*.dat' -File -Recurse -ErrorAction SilentlyContinue -ErrorVariable +enumErrors | Sort-Object FullName)
    foreach ($f in $dlc) { $inputs.Add([pscustomobject]@{ Kind='DLC'; Path=$f.FullName }) }
} else { $dlc = @() }
$rows = [System.Collections.Generic.List[object]]::new()
$diagnostics = [System.Collections.Generic.List[string]]::new()
foreach ($inputFile in $inputs) {
    try {
        $f = Get-Item -LiteralPath $inputFile.Path
        if ($f.Length -lt 20 -or $f.Length -gt 1048576) { throw 'Unexpected file size' }
        [byte[]]$b = [IO.File]::ReadAllBytes($inputFile.Path)
        if ([Text.Encoding]::ASCII.GetString($b,0,4) -ne 'GURD') { throw 'Not a GURD file' }
        $version = U32 $b 4; $count = U32 $b 8; $first = U32 $b 12
        if ($version -ne 1 -or $count -gt 10000 -or (20 + [uint64]$count * 78) -ne $b.Length) { throw 'Unexpected layout' }
        $diagnostics.Add(('{0}: {1} first={2} count={3} SHA256={4}' -f $inputFile.Kind,$inputFile.Path,$first,$count,(Get-FileHash -LiteralPath $inputFile.Path -Algorithm SHA256).Hash))
        for ($i=0; $i -lt $count; $i++) {
            $p = 20 + $i * 78
            $v = U16 $b ($p + 44)
            if ($v -in @(20,40,50,60,100)) {
                $rows.Add([pscustomobject]@{ Source=$inputFile.Kind; Path=$inputFile.Path; Index=([uint64]$first+$i); Ordinal=$i; Offset=$p; Category=(U16 $b ($p+12)); Value=$v; Word46=(U16 $b ($p+46)); Word48=(U16 $b ($p+48)); Word50=(U16 $b ($p+50)); Word52=(U16 $b ($p+52)); Word54=(U16 $b ($p+54)); Word56=(U16 $b ($p+56)); Word58=(U16 $b ($p+58)); Word60=(U16 $b ($p+60)); Hex=(($b[$p..($p+77)] | ForEach-Object { $_.ToString('X2') }) -join ' ') })
            }
        }
    } catch {
        $diagnostics.Add(('ERROR {0}: {1}' -f $inputFile.Path,$_.Exception.Message))
        if ($inputFile.Kind -eq 'BASE') { throw }
    }
}
$srcFiles = @()
if (Test-Path -LiteralPath $SourceDir -PathType Container) {
    $srcFiles = @(Get-ChildItem -LiteralPath $SourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File | Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
}
$candidates = [System.Collections.Generic.List[object]]::new()
$incomplete = 0; $totalFunctions = 0
foreach ($file in $srcFiles) {
    $lines = [IO.File]::ReadAllLines($file.FullName)
    for ($i=0; $i -lt $lines.Length; $i++) {
        if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') { continue }
        $name = $Matches[1]; $start = $i; $end = $i+1; $totalFunctions++
        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end-$start) -lt 10000) { $end++ }
        if ($end -ge $lines.Length -or ($end-$start) -ge 10000) { $incomplete++; continue }
        $body = $lines[$start..$end] -join "`n"
        # Heuristic only: absolute loads and different pointer representations can be unrelated or missed.
        $load = [regex]::Matches($body, '(?im)^\s*//\s*(?:lhz|lha|lwz)\s+r\d+\s*,\s*(?:44|0x2c)\s*\(r\d+\)')
        if ($load.Count -gt 0) {
            $helper = $body -match '\bsub_8246D8E8\s*\(\s*ctx\s*,\s*base\s*\)'
            $stride = $body -match '(?im)//\s*li\s+r\d+\s*,\s*78\b'
            if ($helper -or $stride) {
                $score = 0; if ($helper) { $score += 2 }; if ($stride) { $score++ }
                $candidates.Add([pscustomobject]@{ Name=$name; File=$file.Name; Start=($start+1); End=($end+1); Score=$score; Helper=$helper; Stride=$stride; Lines=$lines[$start..$end] })
            }
        }
        $i=$end
    }
}
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-speed-word-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream,[Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY BOOT SPEED-WORD HYPOTHESIS REPORT')
    $writer.WriteLine('No game files, saves, archives, packages or mod settings are modified. Paths may reveal the Windows username.')
    $writer.WriteLine(('Base matches recorded clean SHA256: {0}' -f ($hash -eq $expectedHash)))
    $writer.WriteLine('Candidate +44 is a 16-bit big-endian word under the 20-byte runtime-row interpretation. It is NOT a proven speed field.')
    $writer.WriteLine('Values 20,40,50,60,100 are hypotheses from reported percentage increases, not verified multipliers. Names, IDs, stat labels and meaning of category are not established by this scan.')
    $writer.WriteLine('Nonmatching items, other encodings, mod packages and archives are not covered. Correlation is not proof; other effects may share values.')
    $writer.WriteLine("`n=== INPUTS ===")
    foreach ($line in $diagnostics) { $writer.WriteLine($line) }
    foreach ($err in $enumErrors) { $writer.WriteLine(('DLC enumeration error: {0}' -f $err)) }
    if ($dlc.Count -eq 0) { $writer.WriteLine('WARNING: no DLC tables found') }
    $writer.WriteLine("`n=== ROWS WITH CANDIDATE WORD 20/40/50/60/100 ===")
    foreach ($r in ($rows | Sort-Object Value,Index,Path)) {
        $writer.WriteLine(('+44={0} {1} index?={2} ordinal={3} file+0x{4:X} category=0x{5:X4} source={6}' -f $r.Value,$r.Source,$r.Index,$r.Ordinal,$r.Offset,$r.Category,$r.Path))
        $writer.WriteLine(('  raw words +46..+60: {0},{1},{2},{3},{4},{5},{6},{7}' -f $r.Word46,$r.Word48,$r.Word50,$r.Word52,$r.Word54,$r.Word56,$r.Word58,$r.Word60))
        $writer.WriteLine(('  {0}' -f $r.Hex))
    }
    $writer.WriteLine("`n=== GENERATED CODE HEURISTIC ===")
    $writer.WriteLine(('Source files: {0}; functions seen: {1}; incomplete or oversized: {2}; candidate functions: {3}' -f $srcFiles.Count,$totalFunctions,$incomplete,$candidates.Count))
    $writer.WriteLine('Search: a PPC lhz/lha/lwz at decimal displacement 44 (or 0x2c), plus direct armor lookup helper OR immediate stride 78 in same function. Includes false positives and misses indirect, indexed and differently expressed accesses. Row offset and pointer origin may differ.')
    if ($srcFiles.Count -eq 0) { $writer.WriteLine('WARNING: No numbered generated source files found; code search not performed.') }
    foreach ($c in ($candidates | Sort-Object -Property @{Expression='Score';Descending=$true},Name | Select-Object -First 30)) {
        $writer.WriteLine(('=== {0} {1}:{2}-{3} score={4} helper={5} stride={6} ===' -f $c.Name,$c.File,$c.Start,$c.End,$c.Score,$c.Helper,$c.Stride))
        for ($j=0; $j -lt $c.Lines.Count; $j++) { $writer.WriteLine(('{0}: {1}' -f ($c.Start+$j),$c.Lines[$j])) }
    }
    if ($candidates.Count -gt 30) { $writer.WriteLine('WARNING: candidate output capped at 30; count above includes all matches.') }
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Matching rows: $($rows.Count); generated source files: $($srcFiles.Count); code candidates: $($candidates.Count)"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/trace-boot-vtable-candidates.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-vtable-candidates-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$candidates = [System.Collections.Generic.List[object]]::new()
$stores = [System.Collections.Generic.List[object]]::new()
$slotCalls = [System.Collections.Generic.List[object]]::new()
$functionCount = 0
$unclosed = 0
$maxRanked = 300
$maxDefinitions = 15
$maxDefinitionLines = 1800
$maxContexts = 20
$radius = 18

function Add-Context {
    param($List, [string[]]$Lines, [int]$Index, [string]$FileName, [string]$FunctionName)
    $lo = [Math]::Max(0, $Index - $radius)
    $hi = [Math]::Min($Lines.Length - 1, $Index + $radius)
    $context = [System.Collections.Generic.List[string]]::new()
    for ($j = $lo; $j -le $hi; $j++) {
        $context.Add(('{0}: {1}' -f ($j + 1), $Lines[$j]))
    }
    $List.Add([pscustomobject]@{
        File = $FileName; Function = $FunctionName; Line = $Index + 1
        Text = ($context -join "`n")
    })
}

function Inspect-Function {
    param([string[]]$Lines, [int]$Start, [int]$End, [string]$Name, [string]$FileName)
    # Heuristic only: aliases can be overwritten or created late. No liveness analysis.
    $aliases = @{'r4' = $true}
    for ($j = $Start; $j -le $End; $j++) {
        if ($Lines[$j] -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') {
            $aliases[$Matches[1].ToLowerInvariant()] = $true
        }
    }
    $loads = [System.Collections.Generic.List[string]]::new()
    $offsets = @{}
    $direct = $false
    for ($j = $Start; $j -le $End; $j++) {
        if ($Lines[$j] -match '^\s*//\s*(lfs|lfd|lwz|lha|lhz|lbz)\s+[^,]+,\s*(0|4|8|12|16|20|24|28)\((r\d+)\)') {
            $displacement = [int]$Matches[2]
            $base = $Matches[3].ToLowerInvariant()
            if ($aliases.ContainsKey($base)) {
                $offsets[$displacement] = $true
                $loads.Add(('{0}: {1}' -f ($j + 1), $Lines[$j].Trim()))
                if ($displacement -eq 28 -and $base -eq 'r4') { $direct = $true }
            }
        }
    }
    if (-not $offsets.ContainsKey(28)) { return }
    # More neighboring offsets are useful for ranking, but do not prove type identity.
    $score = $offsets.Count * 10
    if ($direct) { $score += 5 }
    $last = [Math]::Min($End, $Start + $maxDefinitionLines - 1)
    $body = [System.Collections.Generic.List[string]]::new()
    for ($j = $Start; $j -le $last; $j++) {
        $body.Add(('{0}: {1}' -f ($j + 1), $Lines[$j]))
    }
    $candidates.Add([pscustomobject]@{
        Score = $score; Name = $Name; File = $FileName; Start = $Start + 1; End = $End + 1
        Offsets = (($offsets.Keys | Sort-Object) -join ',')
        Aliases = (($aliases.Keys | Sort-Object) -join ',')
        Loads = ($loads -join '; ')
        Definition = ($body -join "`n")
        Truncated = ($last -lt $End)
    })
}

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT VIRTUAL TARGET CANDIDATE SEARCH')
    $writer.WriteLine('Only this new report is written; game files, saves, settings and mod packages are not changed.')
    $writer.WriteLine('Static heuristic only: no virtual table target, pointer identity, register liveness, control flow or runtime behavior is proven.')
    $writer.WriteLine('In sub_8245B008, object = *(input r3+2340); vtable slot +332 is invoked with r4 = sub-buffer.')
    $writer.WriteLine('The candidate effect is at sub-buffer +28 if the prior selector-1 pointer chain executes.')
    $writer.WriteLine('Searches for +28 loads from r4 or a register ever copied from r4 within a function; neighboring reads increase rank.')
    $writer.WriteLine('Aliases may be stale, and dynamic/indexed accesses, interprocedural aliases and nonstandard code may be missed.')
    $writer.WriteLine('Separately searches PPC comment stores at +2340 and indirect-call-like loads from +332; identical offsets can be unrelated.')
    $writer.WriteLine('Source paths can reveal your Windows username. Functions/contexts are capped; totals are reported.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $start = -1
        $name = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($start -ge 0) { $unclosed++ }
                $start = $i
                $name = $Matches[1]
                $functionCount++
            }
            if ($line -match '^\s*//\s*(stw|stwu|std|sth|stb)\s+[^,]+,\s*2340\(r\d+\)') {
                if ($stores.Count -lt $maxContexts) { Add-Context $stores $lines $i $file.Name $name }
                $storeCount++
            }
            if ($line -match '^\s*//\s*lwz\s+r\d+,\s*332\(r\d+\)') {
                if ($slotCalls.Count -lt $maxContexts) { Add-Context $slotCalls $lines $i $file.Name $name }
                $slotCount++
            }
            if ($start -ge 0 -and $line -match '^\}\s*$') {
                Inspect-Function $lines $start $i $name $file.Name
                $start = -1
                $name = '<outside detected function>'
            }
        }
        if ($start -ge 0) { $unclosed++ }
    }

    $ranked = @($candidates | Sort-Object -Property @{Expression='Score'; Descending=$true}, @{Expression='Name'; Descending=$false})
    $writer.WriteLine("`n=== RANKED +28 READER CANDIDATES ===")
    $writer.WriteLine("Candidate functions: $($ranked.Count); listing cap: $maxRanked. Scores are heuristics, NOT confidence or proof.")
    $listed = 0
    foreach ($candidate in $ranked) {
        if ($listed -ge $maxRanked) { break }
        $listed++
        $writer.WriteLine(('{0}. score={1} {2} {3}:{4}-{5} offsets=[{6}] potential-aliases=[{7}]' -f $listed, $candidate.Score, $candidate.Name, $candidate.File, $candidate.Start, $candidate.End, $candidate.Offsets, $candidate.Aliases))
        $writer.WriteLine('    ' + $candidate.Loads)
    }
    $writer.WriteLine("`n=== TOP CANDIDATE DEFINITIONS ===")
    $shown = 0
    foreach ($candidate in $ranked) {
        if ($shown -ge $maxDefinitions) { break }
        $shown++
        $writer.WriteLine("`n--- $($candidate.Name) $($candidate.File):$($candidate.Start)-$($candidate.End), heuristic score $($candidate.Score) ---")
        $writer.WriteLine($candidate.Definition)
        if ($candidate.Truncated) { $writer.WriteLine("WARNING: Definition capped at $maxDefinitionLines lines.") }
    }
    $writer.WriteLine("`n=== STORES AT +2340: first $maxContexts contexts ===")
    foreach ($entry in $stores) {
        $writer.WriteLine("`n--- $($entry.Function) $($entry.File):$($entry.Line) ---")
        $writer.WriteLine($entry.Text)
    }
    $writer.WriteLine("`n=== LOADS AT +332: first $maxContexts contexts ===")
    foreach ($entry in $slotCalls) {
        $writer.WriteLine("`n--- $($entry.Function) $($entry.File):$($entry.Line) ---")
        $writer.WriteLine($entry.Text)
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Functions: $functionCount; potentially unclosed functions: $unclosed; +28 candidate functions: $($ranked.Count)")
    $writer.WriteLine("+2340 store matches: $storeCount; contexts printed: $($stores.Count); +332 load matches: $slotCount; contexts printed: $($slotCalls.Count)")
    $writer.WriteLine("Ranked entries printed: $listed; full/partial definitions printed: $shown")
    if ($ranked.Count -gt $maxRanked -or $storeCount -gt $maxContexts -or $slotCount -gt $maxContexts) {
        $writer.WriteLine('WARNING: Some output sections were capped; counts include all matching lines/functions.')
    }
    $writer.WriteLine('A matching field layout does not prove a virtual method target. Trace object construction and vtable or observe runtime dispatch.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/trace-buy-filter-and-table.ps1

Preserved source: `historical`.

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourceDir" }
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
$output = Join-Path $outputDir ('buy-filter-table-trace-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$targets = @('sub_82435418', 'sub_8246D8E8', 'sub_823C98B0', 'sub_823C8C40')
$counts = @{}; foreach ($name in $targets) { $counts[$name] = 0 }
$callerCount = 0; $storeCount = 0; $limit = 30
$writer = [IO.StreamWriter]::new($output, $false, [Text.UTF8Encoding]::new($true))
try {
    $writer.WriteLine('Read-only candidate buy filter and table pointer trace')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Direct calls and exact displacement stores only; indirect and alternate addressing may be missed.')
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '(unknown)'; $active = $false
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $current = $Matches[1]
                if ($targets -contains $current) {
                    $active = $true; $counts[$current]++
                    $writer.WriteLine("`n=== Definition $current : $($file.Name):$($i + 1) ===")
                }
            }
            if ($active) {
                $writer.WriteLine("$($i + 1): $line")
                if ($line -match '^}') { $active = $false }
                continue
            }
            $kind = $null
            if ($line -match '\bsub_82435418\s*\(\s*ctx\s*,\s*base\s*\)\s*;') {
                $callerCount++; if ($callerCount -le $limit) { $kind = 'Buy-filter direct call' }
            } elseif ($line -match '//\s*stw\s+r\d+,\s*-9852\(r\d+\)') {
                $storeCount++; if ($storeCount -le $limit) { $kind = 'Candidate global store (base unverified)' }
            }
            if ($null -ne $kind) {
                $writer.WriteLine("`n=== $kind in $current : $($file.Name):$($i + 1) ===")
                $start = [Math]::Max(0, $i - 35); $end = [Math]::Min($lines.Length - 1, $i + 35)
                for ($j = $start; $j -le $end; $j++) { $writer.WriteLine("$($j + 1): $($lines[$j])") }
            }
        }
        if ($active) { $writer.WriteLine("WARNING: definition $current did not end before EOF") }
    }
    $writer.WriteLine("`nFiles scanned: $($files.Count)")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
    $writer.WriteLine("Buy-filter direct calls: $callerCount; included up to $limit")
    $writer.WriteLine("Candidate displacement stores: $storeCount; included up to $limit")
} finally { $writer.Dispose() }
Write-Host "Report saved to: $output"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host "Direct calls: $callerCount; candidate stores: $storeCount"

````

## harmonyrecomp/lucky-set/trace-composite-equipment-effects.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory not found: $SourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('composite-equipment-effects-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$definitionCount = 0
$callCount = 0
$printedCalls = 0
$callLimit = 100
$incomplete = 0
try {
    $writer.WriteLine('READ-ONLY COMPOSITE EQUIPMENT EFFECT TRACE')
    $writer.WriteLine('Only this report is written. No game files, saves, packages or settings are changed.')
    $writer.WriteLine('Paths may reveal your Windows username. Static code does not establish runtime behavior.')
    $writer.WriteLine('Target: sub_8245ECE8 definition and bounded direct-call contexts in numbered default sources.')
    $writer.WriteLine('Selector 24/25 and arguments 6/18 are leads, not proof of two effects or rare-drop behavior.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(sub_8245ECE8\)\s*\{') {
                $definitionCount++
                $end = $i + 1
                while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end - $i) -lt 20000) { $end++ }
                if ($end -ge $lines.Length -or ($end - $i) -ge 20000) {
                    $incomplete++
                    $writer.WriteLine("`nWARNING: incomplete or oversized helper definition in $($file.Name):$($i + 1)")
                } else {
                    $writer.WriteLine("`n=== HELPER sub_8245ECE8 $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($j = $i; $j -le $end; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '\bsub_8245ECE8\s*\(\s*ctx\s*,\s*base\s*\)') {
                $callCount++
                if ($printedCalls -ge $callLimit) { continue }
                $printedCalls++
                $lo = [Math]::Max(0, $i - 65)
                $hi = [Math]::Min($lines.Length - 1, $i + 20)
                $writer.WriteLine("`n=== DIRECT CALL $($file.Name):$($i + 1) context $($lo + 1)-$($hi + 1) ===")
                for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
            }
        }
    }
    $writer.WriteLine("`n=== SUMMARY AND LIMITATIONS ===")
    $writer.WriteLine("Helper definitions: $definitionCount; incomplete/oversized: $incomplete")
    $writer.WriteLine("Direct calls: $callCount; printed: $printedCalls; cap: $callLimit")
    $writer.WriteLine('Only numbered default sources and this exact direct-call spelling were scanned. Indirect calls, other modules, data-driven dispatch and runtime state are not covered.')
    if ($definitionCount -ne 1) { $writer.WriteLine('WARNING: expected exactly one helper definition; check source build and directory.') }
    if ($callCount -eq 0) { $writer.WriteLine('WARNING: no direct calls found; check source build and directory.') }
    if ($callCount -gt $callLimit) { $writer.WriteLine('WARNING: direct-call output capped.') }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Helper definitions: $definitionCount; direct calls: $callCount; printed: $printedCalls; incomplete: $incomplete"
Write-Host 'Upload the report. Only the Research report was written.'

````

## harmonyrecomp/lucky-set/trace-drop-identifiers.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required default source directory is missing: $defaultDir"
}
$expected = @{
    'harmonyrecomp_recomp.1.cpp' = 'C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $expected[$name]) {
        throw "Source hash differs from the prior report: $name; no report created."
    }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$definitions = @{ 'sub_82247990' = 0; 'sub_8246EA48' = 0 }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('drop-identifiers-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$maxDefinitionLines = 12000
$maxContexts = 100
$hits = 0
$printed = 0
$warnings = 0
try {
    $writer.WriteLine('READ-ONLY TRACE: THRESHOLD CALLER AND CANDIDATE RESULT IDENTIFIERS')
    $writer.WriteLine('Writes only this report under Research; no game, save, package, source, SDK, or settings files are modified.')
    $writer.WriteLine('Static generated source only. Local paths may reveal personal information. No live execution or source/native equivalence is established.')
    $writer.WriteLine('Scope: numbered default harmonyrecomp_recomp.N.cpp files, not other modules or unnumbered files.')
    $writer.WriteLine('Extracts sub_82247990 and sub_8246EA48. Finds PPC comments containing selected literal 62360/62364 or signed -3176/-3172 offsets, also hexadecimal F398/F39C.')
    $writer.WriteLine('Heuristic literal hits can be unrelated to these objects; contexts may cross branches or function boundaries. Computed offsets and other encodings can be missed.')
    $writer.WriteLine('Neither item nor soul identity, field ownership, control flow, result semantics, patch location or runtime behavior is proved by a match.')
    $writer.WriteLine("Root: $root; files: $($files.Count); definition cap: $maxDefinitionLines; context cap: $maxContexts")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source hash changed during scan or since preflight; after=$after. Provenance uncertain.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($definitions.ContainsKey($current)) {
                    $definitions[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("--- DEFINITION $current lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*//\s+\w+\s+[^\r\n]*(?<![\w-])(?:62360|62364|-3176|-3172|0xF398|0xF39C)(?![\w])') {
                $hits++
                $writer.WriteLine("CANDIDATE default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($printed -lt $maxContexts) {
                    $printed++
                    $lo = [Math]::Max($functionStart, $i - 35)
                    $hi = [Math]::Min($lines.Length - 1, $i + 35)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($name in @('sub_82247990', 'sub_8246EA48')) {
        $writer.WriteLine("$name definitions: $($definitions[$name])")
        if ($definitions[$name] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $name in scanned files.")
        }
    }
    $writer.WriteLine("Literal candidates: $hits; contexts printed: $printed")
    if ($hits -gt $printed) {
        $warnings++
        $writer.WriteLine('WARNING: context cap reached; all candidate summaries are listed.')
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Literal candidates: $hits; contexts printed: $printed; warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-drop-object-initializer.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required source directory is missing: $defaultDir"
}
$source13 = Join-Path $defaultDir 'harmonyrecomp_recomp.13.cpp'
$expected13 = 'E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC'
if (-not (Test-Path -LiteralPath $source13 -PathType Leaf)) { throw "Missing source: $source13" }
if ((Get-FileHash -LiteralPath $source13 -Algorithm SHA256).Hash -ne $expected13) {
    throw 'Handler source hash differs from the prior report; no report created.'
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$targets = @('sub_82373940', 'sub_825BEAE8', 'sub_823781F8')
$counts = @{}
foreach ($target in $targets) { $counts[$target] = 0 }
$hits = @{'82373940' = 0; '825beae8' = 0; '823781f8' = 0}
$printed = @{'82373940' = 0; '825beae8' = 0; '823781f8' = 0}
$maxDefinitionLines = 12000
$maxContextsPerTarget = 12
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('drop-object-initializer-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY TRACE: CANDIDATE RESULT OBJECT INITIALIZER AND HANDLE HELPERS')
    $writer.WriteLine('Writes only this new report under Research; no game, save, mod, source, SDK or settings files are modified.')
    $writer.WriteLine('Static generated source only. Local paths may reveal personal information. No runtime behavior, binary equivalence, item/soul identity or patch safety is proven.')
    $writer.WriteLine('Scope: numbered default generated C++ files only. Indirect calls, other modules and unnumbered files are omitted.')
    $writer.WriteLine('Definitions: ' + ($targets -join ', '))
    $writer.WriteLine('Direct caller scan uses PPC comment bl/b; contexts are capped and can cross branches or function boundaries.')
    $writer.WriteLine("Root: $root; files: $($files.Count); definition cap: $maxDefinitionLines; contexts per target: $maxContextsPerTarget")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($file.Name -eq 'harmonyrecomp_recomp.13.cpp' -and $after -ne $expected13)) {
            $warnings++
            $writer.WriteLine("WARNING: source hash changed during scan or after preflight; after=$after. Provenance uncertain.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($counts.ContainsKey($current)) {
                    $counts[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("--- DEFINITION $current lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*//\s+b(?:l)?\s+0x(82373940|825beae8|823781f8)\s*$') {
                $address = $Matches[1].ToLowerInvariant()
                $hits[$address]++
                $writer.WriteLine("CALL default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($printed[$address] -lt $maxContextsPerTarget) {
                    $printed[$address]++
                    $lo = [Math]::Max($functionStart, $i - 24)
                    $hi = [Math]::Min($lines.Length - 1, $i + 24)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($counts[$target])")
        if ($counts[$target] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $target in the scanned files.")
        }
    }
    foreach ($address in @('82373940', '825beae8', '823781f8')) {
        $writer.WriteLine("0x${address}: direct caller hits $($hits[$address]); contexts printed $($printed[$address])")
        if ($hits[$address] -gt $printed[$address]) {
            $warnings++
            $writer.WriteLine("WARNING: caller context cap reached for 0x$address; all hit summaries are listed.")
        }
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-drop-result-handler.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required source directory is missing: $defaultDir"
}
$expected = @{
    'harmonyrecomp_recomp.0.cpp'  = '910818BD8C821B00A80C30D36A684DDE793D3B2A70052F1D71AEBF1B1C7A0DC5'
    'harmonyrecomp_recomp.1.cpp'  = 'C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128'
    'harmonyrecomp_recomp.13.cpp' = 'E7E2716671AD0FBD348B2A249FB27204A874ED4827C8B84C38AEDB7638F091BC'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $expected[$name]) {
        throw "Source hash differs from the prior report: $name; no report created."
    }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$targets = @('sub_82240CB0', 'sub_82377E78', 'sub_82223348', 'sub_8246D8E8')
$counts = @{}
foreach ($target in $targets) { $counts[$target] = 0 }
$maxDefinitionLines = 12000
$maxCallerContexts = 25
$callHits = 0
$printed = 0
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('drop-result-handler-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY TRACE: CANDIDATE RESULT HANDLER AND LOOKUPS')
    $writer.WriteLine('Only this new report is written under Research. Game, saves, mods, source, SDK and settings are not modified.')
    $writer.WriteLine('Static generated source only. Local paths may reveal personal information. No live behavior, binary equivalence, identity, or patch safety is proven.')
    $writer.WriteLine('Scope: numbered default generated C++ files; indirect calls, unnumbered sources and other modules are omitted.')
    $writer.WriteLine('Definitions: ' + ($targets -join ', '))
    $writer.WriteLine('Caller scan: PPC comment direct bl/b to 0x82377e78; context may cross function boundaries and is capped.')
    $writer.WriteLine("Root: $root; files: $($files.Count); definition cap: $maxDefinitionLines; caller context cap: $maxCallerContexts")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: hash changed during scan or after preflight; after=$after. Provenance uncertain.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($counts.ContainsKey($current)) {
                    $counts[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("--- DEFINITION $current lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*//\s+b(?:l)?\s+0x82377e78\s*$') {
                $callHits++
                $writer.WriteLine("CALL default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($printed -lt $maxCallerContexts) {
                    $printed++
                    $lo = [Math]::Max($functionStart, $i - 20)
                    $hi = [Math]::Min($lines.Length - 1, $i + 20)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($counts[$target])")
        if ($counts[$target] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $target in the scanned files.")
        }
    }
    $writer.WriteLine("Direct caller hits: $callHits; contexts printed: $printed")
    if ($callHits -gt $printed) {
        $warnings++
        $writer.WriteLine('WARNING: caller context cap reached; all hit summaries are listed.')
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Direct caller hits: $callHits; contexts printed: $printed; warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-drop-threshold-context.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required default source directory is missing: $defaultDir"
}
$reference = Join-Path $defaultDir 'harmonyrecomp_recomp.1.cpp'
$expected = 'C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128'
if ((Get-FileHash -LiteralPath $reference -Algorithm SHA256).Hash -ne $expected) {
    throw 'Index-10/14 source hash differs from the prior report; no report created.'
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$helpers = @('sub_822300F0', 'sub_82239560', 'sub_823C98B0', 'sub_8246EC70')
$definitions = @{}
foreach ($name in $helpers) { $definitions[$name] = 0 }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('drop-threshold-context-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$maxDefinitionLines = 6000
$maxContexts = 60
$hits = 0
$printed = 0
$warnings = 0
try {
    $writer.WriteLine('READ-ONLY TRACE: INDEX-10/14 THRESHOLD CONTEXT')
    $writer.WriteLine('Writes only this new report under Research. No game, save, source, package, SDK or settings files are modified.')
    $writer.WriteLine('Static generated source only: no runtime behavior, receiver type, formula, or source/binary equivalence is proven.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Local paths may reveal personal information.')
    $writer.WriteLine('Extracts four helper definitions and searches PPC comment bl/b instructions for calls to the two threshold consumers.')
    $writer.WriteLine('Indirect calls, alternate branches, unnumbered files and other modules are missed. Contexts can cross branches or function boundaries.')
    $writer.WriteLine("Root: $root; files: $($files.Count); definition cap: $maxDefinitionLines; caller context cap: $maxContexts")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($file.Name -eq 'harmonyrecomp_recomp.1.cpp' -and $after -ne $expected)) {
            $warnings++
            $writer.WriteLine("WARNING: source hash changed during scan or since preflight; after=$after. Context provenance uncertain.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($helpers -contains $current) {
                    $definitions[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("--- DEFINITION $current lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*//\s*(bl|b)\s+0x(82242f18|82243248)(?:\s|$)') {
                $opcode = $Matches[1]
                $target = $Matches[2].ToUpperInvariant()
                $hits++
                $writer.WriteLine("CANDIDATE default/$($file.Name):$($i + 1) function=$current opcode=$opcode target=0x$target")
                if ($printed -lt $maxContexts) {
                    $printed++
                    $lo = [Math]::Max($functionStart, $i - 50)
                    $hi = [Math]::Min($lines.Length - 1, $i + 50)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($name in $helpers) {
        $writer.WriteLine("$name definitions: $($definitions[$name])")
        if ($definitions[$name] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $name in scanned files.")
        }
    }
    $writer.WriteLine("Direct-branch candidates: $hits; contexts printed: $printed")
    if ($hits -gt $printed) {
        $warnings++
        $writer.WriteLine('WARNING: context cap reached; all candidate summaries are listed.')
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Direct-branch candidates: $hits; contexts printed: $printed; warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-index10-descriptor-global.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required default source directory is missing: $defaultDir"
}
# These identify the files used by the recent initializer and classifier reports.
# They do not prove that the source corresponds to the running native binaries.
$expected = @{
    'harmonyrecomp_recomp.16.cpp' = '54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Source hash differs from prior trace: $name ($hash); no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('index10-descriptor-global-' + [guid]::NewGuid().ToString('N') + '.txt')
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$hits = 0
$printed = 0
$warnings = 0
$limit = 80
try {
    $writer.WriteLine('READ-ONLY TRACE: CANDIDATE INDEX-10 DESCRIPTOR GLOBAL INITIALIZATION')
    $writer.WriteLine('Only a new report under Research is written. No game, source, SDK, save, mod or settings files are modified.')
    $writer.WriteLine('Scope: numbered default generated C++ files only. Paths may expose personal information.')
    $writer.WriteLine('Candidate global: guest 0x8291D994 (lis -32110 plus signed displacement -9836).')
    $writer.WriteLine('Finds PPC-comment stw/stwu at -9836, addi with -9836, ori with 55700/0xD994, and literal 0x8291D994.')
    $writer.WriteLine('All are heuristic: register provenance and actual global identity are unverified. Computed aliases, different encodings, other modules and unnumbered files can be missed.')
    $writer.WriteLine('Contexts can cross branches or function boundaries and may not identify an asset. No soul/item identity, runtime behavior or patch safety is proven.')
    $writer.WriteLine("Root: $root; numbered default files: $($files.Count); context cap: $limit")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source hash changed during scan or since preflight; after=$after.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
            }
            if ($null -ne $current -and (
                $line -match '^\s*//\s*(?:stw|stwu)\s+r\d+,\s*-9836\(r\d+\)' -or
                $line -match '^\s*//\s*addi\s+r\d+,\s*r\d+,\s*-9836\b' -or
                $line -match '^\s*//\s*ori\s+r\d+,\s*r\d+,\s*(?:55700|0xD994)\b' -or
                $line -match '^\s*//.*\b0x8291D994\b'
            )) {
                $hits++
                $writer.WriteLine("CANDIDATE default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($printed -lt $limit) {
                    $printed++
                    $lo = [Math]::Max($functionStart, $i - 45)
                    $hi = [Math]::Min($lines.Length - 1, $i + 90)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) {
                        $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    if ($hits -gt $printed) {
        $warnings++
        $writer.WriteLine('WARNING: context cap reached; candidate summaries remain listed.')
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Candidate instructions: $hits; contexts printed: $printed; warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Candidate instructions: $hits; contexts printed: $printed; warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-index10-descriptor-users.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Required default source directory is missing: $defaultDir"
}
$expected = @{
    'harmonyrecomp_recomp.16.cpp' = '54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Source hash differs from prior trace: $name ($hash); no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }
$targets = @('sub_8246BB68', 'sub_8246CF38', 'sub_8246CDB8', 'sub_8246ECD8')
$definitions = @{}
foreach ($target in $targets) { $definitions[$target] = 0 }
$maxDefinitionLines = 8000
$maxContexts = 120
$hits = 0
$printed = 0
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('index10-descriptor-users-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY TRACE: CANDIDATE INDEX-10 DESCRIPTOR USERS AND HELPERS')
    $writer.WriteLine('Only this new report is written under Research. Game, saves, mods, SDK, and source files are not modified.')
    $writer.WriteLine('Scope: numbered default generated C++ only. Paths may expose personal information.')
    $writer.WriteLine('Full definitions, subject to line cap: ' + ($targets -join ', '))
    $writer.WriteLine('Heuristic contexts: PPC-comment lwz/lwzu -9836(base), and addi -26208 or ori 39328/0x99A0 (candidate vtable-address formation).')
    $writer.WriteLine('Displacement matches do NOT prove the base register or pointer identity. Computed aliases, other encodings, indirect calls and other modules can be missed.')
    $writer.WriteLine('Contexts can cross branches or function boundaries. No asset identity, runtime dispatch, gameplay effect or safe patch is proven.')
    $writer.WriteLine("Root: $root; files: $($files.Count); context cap: $maxContexts; definition cap: $maxDefinitionLines")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source hash changed during scan or since preflight; after=$after.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($definitions.ContainsKey($current)) {
                    $definitions[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("--- DEFINITION $current lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and (
                $line -match '^\s*//\s*lwzu?\s+r\d+,\s*-9836\(r\d+\)' -or
                $line -match '^\s*//\s*addi\s+r\d+,\s*r\d+,\s*-26208\b' -or
                $line -match '^\s*//\s*ori\s+r\d+,\s*r\d+,\s*(?:39328|0x99A0)\b'
            )) {
                $hits++
                $writer.WriteLine("CANDIDATE default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($printed -lt $maxContexts) {
                    $printed++
                    $lo = [Math]::Max($functionStart, $i - 28)
                    $hi = [Math]::Min($lines.Length - 1, $i + 50)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitions[$target])")
        if ($definitions[$target] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $target in scanned files.")
        }
    }
    if ($hits -gt $printed) {
        $warnings++
        $writer.WriteLine('WARNING: context cap reached; all candidate summaries are listed.')
    }
    $writer.WriteLine("Candidate instructions: $hits; contexts printed: $printed; warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Candidate instructions: $hits; contexts printed: $printed; warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-index10-manager-loading.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Missing default generated source directory: $defaultDir"
}
$expected = @{
    'harmonyrecomp_recomp.16.cpp' = '54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Hash mismatch for ${name}: $hash; no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }
$targets = @('sub_823C85A0', 'sub_8246CFB8', 'sub_8246D160', 'sub_8246D8E8', 'sub_8259C750')
$counts = @{}
foreach ($target in $targets) { $counts[$target] = 0 }
$maxDefinitionLines = 8000
$maxCallerContexts = 16
$callerHits = 0
$callerContexts = 0
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('index10-manager-loading-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY TRACE: CANDIDATE INDEX-10 MANAGER LOADING')
    $writer.WriteLine('Only this new report is written under Research. No game, save, mod, source, SDK, or settings files are modified.')
    $writer.WriteLine('Static source only: numbered default generated C++ files. Local paths may expose personal information.')
    $writer.WriteLine('Definitions, subject to line cap: ' + ($targets -join ', '))
    $writer.WriteLine('Caller search is limited to PPC comment bl/b 0x823C85A0; indirect calls, other encodings, modules and unnumbered files may be missed.')
    $writer.WriteLine('Contexts may cross branches or function boundaries. Guest addresses are not file offsets. No file name, item/soul identity, runtime behavior or patch safety is proven.')
    $writer.WriteLine("Root: $root; files: $($files.Count); definition cap: $maxDefinitionLines; caller context cap: $maxCallerContexts")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or since preflight; after=$after. Provenance uncertain.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($counts.ContainsKey($current)) {
                    $counts[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("--- DEFINITION $current lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*//\s+b(?:l)?\s+0x823c85a0\s*$') {
                $callerHits++
                $writer.WriteLine("CALL default/$($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($callerContexts -lt $maxCallerContexts) {
                    $callerContexts++
                    $lo = [Math]::Max($functionStart, $i - 35)
                    $hi = [Math]::Min($lines.Length - 1, $i + 25)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($counts[$target])")
        if ($counts[$target] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $target in scanned files.")
        }
    }
    $writer.WriteLine("0x823C85A0 direct calls: $callerHits; contexts printed: $callerContexts")
    if ($callerHits -gt $callerContexts) {
        $warnings++
        $writer.WriteLine('WARNING: caller context cap reached; all hit summaries are listed.')
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-menu-factory-callers.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$default = Join-Path (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath 'default'
if (-not (Test-Path -LiteralPath $default -PathType Container)) { throw "Missing default generated-source directory: $default" }
$source18 = Join-Path $default 'harmonyrecomp_recomp.18.cpp'
$expected18 = '6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6'
if (-not (Test-Path -LiteralPath $source18 -PathType Leaf)) { throw "Missing required source: $source18" }
if ((Get-FileHash -LiteralPath $source18 -Algorithm SHA256).Hash -ne $expected18) {
    throw 'Source 18 fingerprint differs from the previously inspected file; no report created.'
}
$files = @(Get-ChildItem -LiteralPath $default -File | Where-Object {
    $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$'
} | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources found in $default" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('menu-factory-callers-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$definitions = 0
$calls = 0
$other = 0
$printedCalls = 0
$printedOther = 0
$warnings = 0
$contextCap = 25
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE MENU FACTORY AND CALLERS')
    $writer.WriteLine('Reads numbered default generated C++ files and writes only this report; no process memory, injection, build, launch, game, assets or saves are touched.')
    $writer.WriteLine('Paths may contain personal information. Static matches do not prove live execution, object identity or slot behavior.')
    $writer.WriteLine('Does not resolve indirect dispatch, split numeric addresses, other modules or runtime state. Contexts can cross function boundaries.')
    $writer.WriteLine("Source directory: $default; numbered source count: $($files.Count); target: sub_82417E48")
    $writer.WriteLine("Full call and other-reference contexts capped at $contextCap each; all matching lines are listed.")
    if ($files.Count -ne 66) {
        $warnings++
        $writer.WriteLine('WARNING: source count differs from the prior 66-file scan; coverage may differ.')
    }
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        if ($file.Name -ieq 'harmonyrecomp_recomp.18.cpp' -and $before -ne $expected18) {
            throw 'Source 18 changed since the precheck; this report is incomplete.'
        }
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        if ($before -ne $after) { throw "Source changed during reading: $($file.FullName); this report is incomplete." }
        $writer.WriteLine("`n=== SOURCE $($file.Name); SHA-256 before/after: $before ===")
        $current = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') { $current = $Matches[1] }
            if ($line -match '(?i)\bsub_82417E48\b') {
                if ($line -match '^\s*DEFINE_REX_FUNC\(sub_82417E48\)\s*\{') {
                    $definitions++
                    $writer.WriteLine("Definition $($file.Name):$($i + 1) function=$current : $($line.Trim())")
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) { throw "Unterminated target definition in $($file.FullName); report incomplete." }
                    $writer.WriteLine("--- COMPLETE DEFINITION lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $end; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                } else {
                    if ($line -match '^\s*sub_82417E48\s*\(ctx,\s*base\);') {
                        $kind = 'Call'
                        $calls++
                        $include = $printedCalls -lt $contextCap
                        if ($include) { $printedCalls++ }
                    } else {
                        $kind = 'Other'
                        $other++
                        $include = $printedOther -lt $contextCap
                        if ($include) { $printedOther++ }
                    }
                    $writer.WriteLine("$kind $($file.Name):$($i + 1) function=$current : $($line.Trim())")
                    if ($include) {
                        $lo = [Math]::Max(0, $i - 60)
                        $hi = [Math]::Min($lines.Length - 1, $i + 40)
                        $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                        for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    if ($definitions -ne 1) {
        $warnings++
        $writer.WriteLine("WARNING: expected one target definition; found $definitions.")
    }
    if ($calls -gt $printedCalls -or $other -gt $printedOther) {
        $warnings++
        $writer.WriteLine('WARNING: some contexts were capped; all matching lines are still listed.')
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Definitions: $definitions; direct calls: $calls (contexts $printedCalls); other references: $other (contexts $printedOther); warnings: $warnings")
    $writer.WriteLine('END OF COMPLETE SCAN. An interrupted or failed report without this marker is incomplete.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Share the complete report and console output. Source paths in the report may contain personal information.'

````

## harmonyrecomp/lucky-set/trace-menu-manager-provenance.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$default = Join-Path (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath 'default'
if (-not (Test-Path -LiteralPath $default -PathType Container)) {
    throw "Missing default generated-source directory: $default"
}
$source18 = Join-Path $default 'harmonyrecomp_recomp.18.cpp'
$expected18 = '6BE995E99DF1A0B7753220113ADDEADAE871F1EFE741F384CF3C4A7CA6BBA6D6'
if (-not (Test-Path -LiteralPath $source18 -PathType Leaf)) { throw "Missing required source: $source18" }
if ((Get-FileHash -LiteralPath $source18 -Algorithm SHA256).Hash -ne $expected18) {
    throw 'Source 18 fingerprint differs from the previously inspected file; no report created.'
}
$files = @(Get-ChildItem -LiteralPath $default -File | Where-Object {
    $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$'
} | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources found in $default" }

$targets = @('sub_82416FC8', 'sub_82417900', 'sub_82417A60')
$targetPattern = '(?i)\b(sub_(?:82416FC8|82417900|82417A60))\b'
$stats = @{}
foreach ($target in $targets) {
    $stats[$target] = @{ Definitions = 0; Calls = 0; Other = 0; PrintedCalls = 0; PrintedOther = 0 }
}
$contextCap = 12
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('menu-manager-provenance-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE MENU MANAGER PROVENANCE')
    $writer.WriteLine('Reads numbered default generated C++ files and writes only this report; no process memory, injection, build, launch, game, assets or saves are touched.')
    $writer.WriteLine('Paths may contain personal information. Matches and source control flow do not prove live execution, object identity, manager reachability or equipment-slot behavior.')
    $writer.WriteLine('The scan does not resolve indirect dispatch, split numeric addresses, other modules or runtime state. Contexts may cross function boundaries.')
    $writer.WriteLine("Source directory: $default; numbered source count: $($files.Count)")
    $writer.WriteLine("Targets: $($targets -join ', '); complete definitions plus direct-call and other-reference contexts capped at $contextCap per target per category. All matching lines are listed.")
    if ($files.Count -ne 66) {
        $warnings++
        $writer.WriteLine('WARNING: source count differs from the prior 66-file scan; coverage may differ.')
    }
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        if ($file.Name -ieq 'harmonyrecomp_recomp.18.cpp' -and $before -ne $expected18) {
            throw 'Source 18 changed since the precheck; this report is incomplete.'
        }
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        if ($before -ne $after) { throw "Source changed during reading: $($file.FullName); this report is incomplete." }
        $writer.WriteLine("`n=== SOURCE $($file.Name); SHA-256 before/after: $before ===")
        $current = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') { $current = $Matches[1] }
            if ($line -match $targetPattern) {
                $target = $Matches[1]
                $entry = $stats[$target]
                if ($line -match '^\s*DEFINE_REX_FUNC\((sub_(?:82416FC8|82417900|82417A60))\)\s*\{') {
                    $entry.Definitions++
                    $writer.WriteLine("Definition $target $($file.Name):$($i + 1) function=$current : $($line.Trim())")
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) { throw "Unterminated $target definition in $($file.FullName); report incomplete." }
                    $writer.WriteLine("--- COMPLETE DEFINITION lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $end; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                } else {
                    if ($line -match '^\s*sub_(?:82416FC8|82417900|82417A60)\s*\(ctx,\s*base\);') {
                        $kind = 'Direct call or tail-call'
                        $entry.Calls++
                        $include = $entry.PrintedCalls -lt $contextCap
                        if ($include) { $entry.PrintedCalls++ }
                    } else {
                        $kind = 'Other textual reference'
                        $entry.Other++
                        $include = $entry.PrintedOther -lt $contextCap
                        if ($include) { $entry.PrintedOther++ }
                    }
                    $writer.WriteLine("$kind $target $($file.Name):$($i + 1) function=$current : $($line.Trim())")
                    if ($include) {
                        $lo = [Math]::Max(0, $i - 60)
                        $hi = [Math]::Min($lines.Length - 1, $i + 40)
                        $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                        for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $entry = $stats[$target]
        if ($entry.Definitions -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected one definition of $target; found $($entry.Definitions).")
        }
        if ($entry.Calls -gt $entry.PrintedCalls -or $entry.Other -gt $entry.PrintedOther) {
            $warnings++
            $writer.WriteLine("WARNING: some $target contexts were capped; all matching lines are still listed.")
        }
        $writer.WriteLine("$target : definitions=$($entry.Definitions); direct calls or tail-calls=$($entry.Calls) (contexts=$($entry.PrintedCalls)); other references=$($entry.Other) (contexts=$($entry.PrintedOther))")
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('END OF COMPLETE SCAN. An interrupted or failed report without this marker is incomplete.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Share the complete report and console output. Source paths in the report may contain personal information.'

````

## harmonyrecomp/lucky-set/trace-menu-object-callers.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$default = Join-Path (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath 'default'
if (-not (Test-Path -LiteralPath $default -PathType Container)) { throw "Missing default generated-source directory: $default" }
$source17 = Join-Path $default 'harmonyrecomp_recomp.17.cpp'
$expected17 = '8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD'
if (-not (Test-Path -LiteralPath $source17 -PathType Leaf)) { throw "Missing required source: $source17" }
if ((Get-FileHash -LiteralPath $source17 -Algorithm SHA256).Hash -ne $expected17) {
    throw 'Source 17 fingerprint differs from the previously inspected file; no report created.'
}
$files = @(Get-ChildItem -LiteralPath $default -File | Where-Object {
    $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$'
} | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources found in $default" }

$targets = @('sub_823E7FC8', 'sub_823E8100', 'sub_823E8500', 'sub_823EBCC8')
$pattern = '(?i)\b(sub_823E7FC8|sub_823E8100|sub_823E8500|sub_823EBCC8)\b'
$direct = '(?i)^\s*(sub_823E7FC8|sub_823E8100|sub_823E8500|sub_823EBCC8)\s*\(ctx,\s*base\);'
$counts = @{}
$printed = @{}
foreach ($t in $targets) {
    $counts[$t] = @{ Call = 0; Other = 0; Definition = 0 }
    $printed[$t] = @{ Call = 0; Other = 0 }
}
$contextCap = 20
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('menu-object-callers-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE EQUIPMENT-MENU OBJECT CALLERS')
    $writer.WriteLine('Reads numbered default generated C++ files only and writes this report only; no process memory, injection, build, launch, game, assets or saves are touched.')
    $writer.WriteLine('Paths may contain personal information. Direct calls, textual references, matching offsets and source code do not prove live execution or object identity.')
    $writer.WriteLine('Does not resolve indirect dispatch, split numeric addresses, other modules or runtime equipment state. Printed contexts can cross function boundaries.')
    $writer.WriteLine("Source directory: $default")
    $writer.WriteLine("Numbered source count: $($files.Count); targets: $($targets -join ', ')")
    $writer.WriteLine("Full contexts capped at $contextCap per target and reference category; all matching lines are listed.")
    if ($files.Count -ne 66) {
        $warnings++
        $writer.WriteLine('WARNING: source count differs from the earlier 66-file scan; coverage may differ.')
    }
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        if ($file.Name -ieq 'harmonyrecomp_recomp.17.cpp' -and $before -ne $expected17) {
            throw 'Source 17 changed since the precheck; this report is incomplete.'
        }
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        if ($before -ne $after) { throw "Source changed during reading: $($file.FullName); this report is incomplete." }
        $writer.WriteLine("`n=== SOURCE $($file.Name); SHA-256 before/after: $before ===")
        $current = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') { $current = $Matches[1] }
            if ($line -match $pattern) {
                $target = $Matches[1].ToUpperInvariant().Replace('SUB_', 'sub_')
                if ($line -match '^\s*DEFINE_REX_FUNC\(') {
                    $kind = 'Definition'
                } elseif ($line -match $direct) {
                    $kind = 'Call'
                } else {
                    $kind = 'Other'
                }
                $counts[$target][$kind]++
                $writer.WriteLine("$kind $target $($file.Name):$($i + 1) function=$current : $($line.Trim())")
                if ($kind -ne 'Definition' -and $printed[$target][$kind] -lt $contextCap) {
                    $printed[$target][$kind]++
                    $lo = [Math]::Max(0, $i - 50)
                    $hi = [Math]::Min($lines.Length - 1, $i + 25)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($t in $targets) {
        $writer.WriteLine("$t : definitions=$($counts[$t].Definition), direct calls=$($counts[$t].Call), other text references=$($counts[$t].Other); contexts printed: calls=$($printed[$t].Call), other=$($printed[$t].Other)")
        foreach ($kind in @('Call', 'Other')) {
            if ($counts[$t][$kind] -gt $printed[$t][$kind]) {
                $warnings++
                $writer.WriteLine("WARNING: $t $kind contexts capped; match lines are still listed.")
            }
        }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('END OF COMPLETE SCAN. An interrupted or failed report without this marker is incomplete.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Share the complete report and console output. Source paths in the report may contain personal information.'

````

## harmonyrecomp/lucky-set/trace-price-accessor.ps1

Preserved source: `historical`.

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$researchDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source directory not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' | Sort-Object Name)
if ($files.Count -eq 0) { throw "No generated source files found: $sourceDir" }
New-Item -ItemType Directory -Path $researchDir -Force | Out-Null
$reportPath = Join-Path $researchDir ('price-accessor-trace-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$report = [System.Collections.Generic.List[string]]::new()
$report.Add('Read-only trace: suspected price accessor and helper')
$report.Add('Direct calls only. Indirect calls and runtime paths are not established.')
$report.Add("Source: $sourceDir")
$report.Add("Files scanned: $($files.Count)")
$report.Add('')
$definitionHits = 0
$callHits = 0
$maxCalls = 40
foreach ($file in $files) {
    Write-Host "Scanning $($file.Name)..."
    $lines = [System.IO.File]::ReadAllLines($file.FullName)
    $currentFunction = '(unknown)'
    for ($i = 0; $i -lt $lines.Length; $i++) {
        $line = $lines[$i]
        if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)') {
            $currentFunction = $Matches[1]
            if ($currentFunction -in @('sub_823C9ED8', 'sub_8246D8E8')) {
                $definitionHits++
                $report.Add("=== Definition $currentFunction $($file.Name):$($i + 1) ===")
                $j = $i
                $limit = [Math]::Min($lines.Length, $i + 5000)
                while ($j -lt $limit) {
                    $report.Add(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    if ($j -gt $i -and $lines[$j] -match '^}\s*$') { break }
                    $j++
                }
                if ($j -ge $limit) { $report.Add('[Definition truncated at 5000 lines or end of file.]') }
                $report.Add('')
            }
        }
        # Match generated direct C++ calls, not the definition or PPC comments.
        if ($line -match '^\s*sub_823C9ED8\s*\(\s*ctx\s*,\s*base\s*\)\s*;') {
            $callHits++
            if ($callHits -le $maxCalls) {
                $report.Add("=== Direct call $callHits in $currentFunction $($file.Name):$($i + 1) ===")
                $first = [Math]::Max(0, $i - 20)
                $last = [Math]::Min($lines.Length - 1, $i + 25)
                for ($k = $first; $k -le $last; $k++) {
                    $report.Add(('{0}: {1}' -f ($k + 1), $lines[$k]))
                }
                $report.Add('')
            }
        }
    }
}
$report.Add("Definitions found: $definitionHits (expected 2 if both exist in numbered sources).")
$report.Add("Direct call sites found: $callHits; contexts included: $([Math]::Min($callHits, $maxCalls)).")
if ($callHits -gt $maxCalls) { $report.Add('Call contexts truncated; additional call sites were counted but not shown.') }
[System.IO.File]::WriteAllLines($reportPath, $report, [System.Text.Encoding]::UTF8)
Write-Host "Saved report: $reportPath"
Write-Host "Definitions: $definitionHits; direct calls: $callHits"

````

## harmonyrecomp/lucky-set/trace-shop-side-helpers.ps1

Preserved source: `historical`.

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
$definitions = @('sub_8246E588', 'sub_8243CA28', 'sub_82459238', 'sub_82225108')
$calls = @('sub_823CA840', 'sub_824380B8', 'sub_8243B5A0')

if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated source files found in: $sourceDir" }
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
$output = Join-Path $outputDir ('shop-side-trace-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$seen = @{}
$callCount = @{}
$shown = @{}
$maxPerTarget = 30
$writer = [System.IO.StreamWriter]::new($output, $false, [System.Text.Encoding]::UTF8)
try {
    $writer.WriteLine('Read-only shop-side helper definitions and direct caller contexts')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Call sites are heuristic; indirect calls are not included.')
    $writer.WriteLine('')
    foreach ($file in $files) {
        $lines = [System.IO.File]::ReadAllLines($file.FullName)
        $currentFunction = '(unknown)'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $currentFunction = $Matches[1]
                if ($definitions -contains $currentFunction) {
                    if (-not $seen.ContainsKey($currentFunction)) { $seen[$currentFunction] = 0 }
                    $seen[$currentFunction]++
                    $writer.WriteLine("=== Definition $currentFunction : $($file.Name):$($i + 1) ===")
                    $end = [Math]::Min($lines.Length, $i + 6000)
                    $closed = $false
                    for ($j = $i; $j -lt $end; $j++) {
                        $writer.WriteLine("$($j + 1): $($lines[$j])")
                        if ($j -gt $i -and $lines[$j] -match '^\}') { $closed = $true; break }
                    }
                    if (-not $closed) { $writer.WriteLine('[Definition truncated at 6000 lines or EOF.]') }
                    $writer.WriteLine('')
                }
            }
            foreach ($target in $calls) {
                $pattern = '\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)\s*;'
                if ($lines[$i] -notmatch $pattern) { continue }
                if (-not $callCount.ContainsKey($target)) { $callCount[$target] = 0; $shown[$target] = 0 }
                $callCount[$target]++
                if ($shown[$target] -ge $maxPerTarget) { continue }
                $shown[$target]++
                $writer.WriteLine("=== Call $target in $currentFunction : $($file.Name):$($i + 1) ===")
                $first = [Math]::Max(0, $i - 25)
                $last = [Math]::Min($lines.Length - 1, $i + 45)
                for ($j = $first; $j -le $last; $j++) {
                    $writer.WriteLine("$($j + 1): $($lines[$j])")
                }
                $writer.WriteLine('')
            }
        }
    }
    $writer.WriteLine("Files scanned: $($files.Count)")
    foreach ($name in $definitions) {
        $count = if ($seen.ContainsKey($name)) { $seen[$name] } else { 0 }
        $writer.WriteLine("$name definitions found: $count")
    }
    foreach ($name in $calls) {
        $count = if ($callCount.ContainsKey($name)) { $callCount[$name] } else { 0 }
        $n = if ($shown.ContainsKey($name)) { $shown[$name] } else { 0 }
        $writer.WriteLine("$name direct calls found: $count; contexts included: $n")
    }
}
finally { $writer.Dispose() }
Write-Host "Report saved to: $output"
foreach ($name in $definitions) {
    $count = if ($seen.ContainsKey($name)) { $seen[$name] } else { 0 }
    Write-Host "${name}: $count definition(s)"
}
foreach ($name in $calls) {
    $count = if ($callCount.ContainsKey($name)) { $callCount[$name] } else { 0 }
    Write-Host "${name}: $count direct call(s)"
}

````

## harmonyrecomp/lucky-set/trace-soma-index-10-14-functions.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$specs = @(
    @{
        RelativePath = 'default\harmonyrecomp_recomp.1.cpp'
        ExpectedHash = 'C4AC19EE7D8D87D02B78DDF5EC375E3C25B047CF9C9044F9E7263743A9BD5128'
        Targets = @('sub_82242F18', 'sub_82243248')
    },
    @{
        RelativePath = 'default\harmonyrecomp_recomp.20.cpp'
        ExpectedHash = 'C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81'
        Targets = @('sub_82452ED0')
    }
)

# Fail before creating a report if either source no longer matches the earlier trace.
foreach ($spec in $specs) {
    $path = Join-Path $root $spec.RelativePath
    $actual = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    Write-Host "Source SHA-256 $actual : $path"
    if ($actual -ne $spec.ExpectedHash) {
        throw "Source hash changed; no report created: $path"
    }
}

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soma-index-10-14-functions-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$counts = @{}
foreach ($spec in $specs) { foreach ($target in $spec.Targets) { $counts[$target] = 0 } }
$warnings = 0
$maxLines = 12000
try {
    $writer.WriteLine('READ-ONLY TRACE: COMPLETE INDEX-10 AND INDEX-14 CALLERS AND WRAPPER')
    $writer.WriteLine('Writes only this new report under Research. No game, save, mod, source or SDK files are modified.')
    $writer.WriteLine('Local paths may reveal personal information. This is static source, not observed execution.')
    $writer.WriteLine('The wrapper may return a constant instead of dispatching +340. Receiver identity and live dispatch remain unproven.')
    $writer.WriteLine('No item identity, drop formula, patch safety, or source-to-native-binary equivalence is established.')
    $writer.WriteLine("Generated root: $root; maximum lines per definition: $maxLines")

    foreach ($spec in $specs) {
        $path = Join-Path $root $spec.RelativePath
        $before = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($path)
        $after = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE $($spec.RelativePath) ===")
        $writer.WriteLine("Expected SHA-256: $($spec.ExpectedHash)")
        $writer.WriteLine("Before read: $before; after read: $after")
        if ($before -ne $spec.ExpectedHash -or $after -ne $spec.ExpectedHash) {
            $warnings++
            $writer.WriteLine('WARNING: source changed since preflight or during read; contexts are not verified.')
        }
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') { continue }
            $name = $Matches[1]
            if ($spec.Targets -notcontains $name) { continue }
            $counts[$name]++
            $end = $i + 1
            while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
            if ($end -ge $lines.Length) {
                $warnings++
                $writer.WriteLine("WARNING: no function-closing line found for $name")
                $end = $lines.Length - 1
            }
            $last = [Math]::Min($end, $i + $maxLines - 1)
            $writer.WriteLine("`n=== DEFINITION $name lines $($i + 1)-$($end + 1) ===")
            for ($j = $i; $j -le $last; $j++) {
                $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
            }
            if ($last -lt $end) {
                $warnings++
                $writer.WriteLine("WARNING: definition truncated at $maxLines lines.")
            }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($name in @('sub_82242F18', 'sub_82243248', 'sub_82452ED0')) {
        $writer.WriteLine("$name definitions: $($counts[$name])")
        if ($counts[$name] -ne 1) {
            $warnings++
            $writer.WriteLine("WARNING: expected exactly one definition of $name in the specified file.")
        }
    }
    $writer.WriteLine("Warnings: $warnings")
} finally {
    $writer.Dispose()
}
$reportHash = (Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $reportHash"
Write-Host "Warnings: $warnings"
Write-Host 'Static source extraction only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-soma-index-wrapper-callers.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) {
    throw "Generated source root is not a directory: $root"
}

$modules = @('default', 'dllsoma')
$files = [Collections.Generic.List[object]]::new()
foreach ($module in $modules) {
    $directory = Join-Path $root $module
    if (-not (Test-Path -LiteralPath $directory -PathType Container)) {
        throw "Required module directory is missing: $directory"
    }
    $found = @(Get-ChildItem -LiteralPath $directory -File -Filter 'harmonyrecomp_recomp.*.cpp' |
        Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
        Sort-Object Name)
    if ($found.Count -eq 0) { throw "No numbered generated sources in: $directory" }
    foreach ($file in $found) {
        $files.Add([pscustomobject]@{ Module = $module; File = $file })
    }
}

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soma-index-wrapper-callers-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$maxContexts = 200
$totalHits = 0
$printed = 0
$changedFiles = 0

try {
    $writer.WriteLine('READ-ONLY TRACE: DIRECT PPC CALLS OR TAIL BRANCHES TO sub_82452ED0')
    $writer.WriteLine('Writes only this new report under Research; no game, save, source, package, SDK, or settings files are modified.')
    $writer.WriteLine('Source paths can reveal personal information. Generated source is static evidence, not observed execution.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default and generated/dllsoma.')
    $writer.WriteLine('Matches PPC comment instructions bl or b to 0x82452ED0 inside DEFINE_REX_FUNC bodies; case-insensitive.')
    $writer.WriteLine('Does not find indirect calls, other branch forms, other modules or unnumbered files. Contexts may cross branches and function boundaries.')
    $writer.WriteLine('A preceding r4 assignment may be clobbered or not reach the call. Manually trace control flow, register values and receiver identity.')
    $writer.WriteLine('An index, matching vtable offset, or source hash alone does not prove dispatch to Soma, game execution or a drop formula.')
    $writer.WriteLine("Generated root: $root; numbered files: $($files.Count); context cap: $maxContexts")

    foreach ($entry in $files) {
        $file = $entry.File
        $beforeHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $afterHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE $($entry.Module)/$($file.Name) SHA-256 $beforeHash ===")
        if ($beforeHash -ne $afterHash) {
            $changedFiles++
            $writer.WriteLine("WARNING: file hash changed while scanning: after=$afterHash; context provenance uncertain.")
        }
        $function = $null
        $start = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $function = $Matches[1]
                $start = $i
            }
            if ($null -ne $function -and $line -match '^\s*//\s*(bl|b)\s+0x82452ed0(?:\s|$)') {
                $opcode = $Matches[1]
                $totalHits++
                $writer.WriteLine("CANDIDATE $($entry.Module)/$($file.Name):$($i + 1) function=$function opcode=$opcode")
                if ($printed -lt $maxContexts) {
                    $printed++
                    $lo = [Math]::Max($start, $i - 100)
                    $hi = [Math]::Min($lines.Length - 1, $i + 80)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1); inspect branches and function boundaries ---")
                    for ($k = $lo; $k -le $hi; $k++) {
                        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                    }
                }
            }
            if ($line -match '^\}\s*$') { $function = $null }
        }
    }
    $writer.WriteLine("`n=== TOTALS ===")
    $writer.WriteLine("Numbered files=$($files.Count); direct-branch candidates=$totalHits; contexts printed=$printed; changed source files=$changedFiles")
    if ($totalHits -gt $printed) { $writer.WriteLine('WARNING: context cap reached; all candidate summaries are listed.') }
    if ($totalHits -eq 0) { $writer.WriteLine('No matches for this limited pattern; this does not prove the wrapper has no callers.') }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Direct-branch candidates: $totalHits; contexts printed: $printed; source files changed during read: $changedFiles"
Write-Host 'Static source trace only; upload the report for manual analysis.'

````

## harmonyrecomp/lucky-set/trace-soma-vtable-340-callers.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) {
    throw "Generated source root is not a directory: $root"
}

$modules = @('default', 'dllsoma')
$files = [Collections.Generic.List[object]]::new()
foreach ($module in $modules) {
    $directory = Join-Path $root $module
    if (-not (Test-Path -LiteralPath $directory -PathType Container)) {
        throw "Required module source directory is missing: $directory"
    }
    $found = @(Get-ChildItem -LiteralPath $directory -File -Filter 'harmonyrecomp_recomp.*.cpp' |
        Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
        Sort-Object Name)
    if ($found.Count -eq 0) { throw "No numbered generated sources in: $directory" }
    foreach ($file in $found) {
        $files.Add([pscustomobject]@{ Module = $module; File = $file })
    }
}

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soma-vtable-340-callers-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$maxContexts = 200
$loads = 0
$candidates = 0
$printed = 0
$perModule = @{}

try {
    $writer.WriteLine('READ-ONLY HEURISTIC SEARCH: CANDIDATE VTABLE +340 CALLS')
    $writer.WriteLine('Writes only this new report under Research. No game, save, mod, SDK, or source files are modified.')
    $writer.WriteLine('Local paths may reveal personal information. Generated C++ is static evidence, not observed execution.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly in default and dllsoma only.')
    $writer.WriteLine('Pattern: PPC comment lwz rD,340(rB), followed within 16 PPC-comment instructions by mtctr rD then bctrl or bctr, before function end.')
    $writer.WriteLine('Matching register names are not dataflow proof: clobbers, branches, other objects and unrelated +340 fields can produce false positives.')
    $writer.WriteLine('Other instruction shapes, larger separations, register transfers, unscanned modules or generated files can be missed.')
    $writer.WriteLine('No receiver type, table identity, index, execution, drop formula or binary/source equivalence is proven. Inspect context manually.')
    $writer.WriteLine("Generated root: $root; numbered files: $($files.Count); context cap: $maxContexts")

    foreach ($entry in $files) {
        $file = $entry.File
        $module = $entry.Module
        if (-not $perModule.ContainsKey($module)) { $perModule[$module] = @{ Files = 0; Loads = 0; Candidates = 0 } }
        $perModule[$module].Files++
        $hash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE $module/$($file.Name) SHA-256 $hash ===")
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $function = $null
        $start = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $function = $Matches[1]
                $start = $i
            }
            if ($null -ne $function -and $line -match '^\s*//\s*lwz\s+(r\d+),\s*340\((r\d+)\)\s*$') {
                $dest = $Matches[1]
                $base = $Matches[2]
                $loads++
                $perModule[$module].Loads++
                $mtctr = $false
                $isCandidate = $false
                $ppcCount = 0
                for ($j = $i + 1; $j -lt $lines.Length; $j++) {
                    if ($lines[$j] -match '^\}\s*$' -or $lines[$j] -match '^\s*DEFINE_REX_FUNC\(') { break }
                    if ($lines[$j] -match '^\s*//\s*(.*)$') {
                        $instruction = $Matches[1].Trim()
                        $ppcCount++
                        if ($ppcCount -gt 16) { break }
                        if ($instruction -match ('^mtctr\s+' + [regex]::Escape($dest) + '\s*$')) { $mtctr = $true; continue }
                        if ($mtctr -and $instruction -match '^bctrl?\s*$') { $isCandidate = $true; break }
                    }
                }
                if ($isCandidate) {
                    $candidates++
                    $perModule[$module].Candidates++
                    $writer.WriteLine("CANDIDATE $module/$($file.Name):$($i + 1) function=$function dest=$dest base=$base")
                    if ($printed -lt $maxContexts) {
                        $printed++
                        $lo = [Math]::Max($start, $i - 80)
                        $hi = [Math]::Min($lines.Length - 1, $i + 65)
                        $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1); may cross branches/function end ---")
                        for ($k = $lo; $k -le $hi; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $function = $null }
        }
    }
    $writer.WriteLine("`n=== TOTALS ===")
    foreach ($module in $modules) {
        $stats = $perModule[$module]
        $writer.WriteLine("${module}: files=$($stats.Files) +340-loads=$($stats.Loads) candidate-dispatches=$($stats.Candidates)")
    }
    $writer.WriteLine("Total +340 loads=$loads; candidate dispatches=$candidates; contexts printed=$printed; context cap=$maxContexts")
    if ($candidates -gt $printed) { $writer.WriteLine('WARNING: Some candidate contexts were omitted due to the cap; all candidate summaries are listed.') }
    if ($candidates -eq 0) { $writer.WriteLine('No matches for this narrow pattern; this does not prove absence of callers.') }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Candidate dispatches: $candidates; contexts printed: $printed of $candidates"
Write-Host 'Static heuristic only; upload the report for manual analysis.'

````

## harmonyrecomp/lucky-set/trace-soul-332-owner-registration.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Missing default generated source directory: $defaultDir"
}

$expected = @{
    'harmonyrecomp_recomp.20.cpp' = 'C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Hash mismatch for ${name}: $hash; no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$targets = @('sub_825BEAE8', 'sub_825BD588', 'sub_8245DF78')
$counts = @{}
foreach ($target in $targets) { $counts[$target] = 0 }
$maxDefinitionLines = 8000
$maxStoreDefinitions = 40
$storeDefinitions = 0
$storeCount = 0
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-332-owner-registration-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE +332 OWNER REGISTRATION')
    $writer.WriteLine('Only this unique report is written under Research. No game, save, mod, source, SDK or settings files are modified; no process is launched.')
    $writer.WriteLine('Local paths can reveal personal information. Static source is not proof of runtime identity, dispatch, module selection, binary correspondence or soul behavior.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Other modules and file formats are not scanned.')
    $writer.WriteLine('Prints selected helper definitions and definitions containing PPC-comment stw/stwu at displacement +2504. Such stores may concern unrelated objects; indexed/computed writes and other forms are missed.')
    $writer.WriteLine("Definitions capped at $maxDefinitionLines lines; at most $maxStoreDefinitions store-bearing definitions are printed. Every matching store is summarized even after the cap.")
    $writer.WriteLine("Source directory: $defaultDir; numbered files: $($files.Count)")
    $writer.WriteLine("Selected definitions: $($targets -join ', ')")

    foreach ($file in $files) {
        $beforeHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $afterHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $beforeHash ===")
        if ($beforeHash -ne $afterHash -or ($expected.ContainsKey($file.Name) -and $afterHash -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or after preflight; after=$afterHash; provenance uncertain.")
        }
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') { continue }
            $function = $Matches[1]
            $end = $i + 1
            while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
            if ($end -ge $lines.Length) {
                $warnings++
                $writer.WriteLine("WARNING: missing function closing line in $($file.Name) for $function; remaining file skipped.")
                break
            }
            $selected = $counts.ContainsKey($function)
            if ($selected) { $counts[$function]++ }
            $storeLines = @()
            for ($j = $i; $j -le $end; $j++) {
                if ($lines[$j] -match '^\s*//\s+stw(?:u)?\s+r\d+\s*,\s*2504\s*\(\s*r\d+\s*\)') {
                    $storeCount++
                    $storeLines += $j
                    $writer.WriteLine(('STORE +2504 default/{0}:{1} function={2} {3}' -f $file.Name, ($j + 1), $function, $lines[$j].Trim()))
                }
            }
            $printStore = $false
            if ($storeLines.Count -gt 0) {
                $storeDefinitions++
                $printStore = $storeDefinitions -le $maxStoreDefinitions
            }
            if ($selected -or $printStore) {
                $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                $writer.WriteLine("--- DEFINITION $function default/$($file.Name):$($i + 1)-$($end + 1) ---")
                for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at line cap.') }
            }
            $i = $end
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($counts[$target])")
        if ($counts[$target] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $target in scan scope.") }
    }
    $writer.WriteLine("PPC-comment +2504 stores: $storeCount; store-bearing definitions: $storeDefinitions; definition cap: $maxStoreDefinitions")
    if ($storeDefinitions -gt $maxStoreDefinitions) { $warnings++; $writer.WriteLine('WARNING: store-bearing definition cap reached; store summaries remain listed.') }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Matching displacements and apparent handle relationships require manual provenance and control-flow analysis; no live receiver or vtable was observed.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-soul-332-receiver-provenance.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) {
    throw "Missing default generated source directory: $defaultDir"
}

# Guard the two previously identified source files before creating a report.
$expected = @{
    'harmonyrecomp_recomp.20.cpp' = 'C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Hash mismatch for ${name}: $hash; no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$definitions = @('sub_824457B8', 'sub_8245C990', 'sub_8245CD58', 'sub_8245ABE8', 'sub_8245AD10', 'sub_8245B008')
$callTargets = @('sub_8245C990', 'sub_8245CD58', 'sub_8245ABE8', 'sub_8245AD10', 'sub_8245B008')
$defCounts = @{}; $callCounts = @{}; $contextCounts = @{}
foreach ($name in $definitions) { $defCounts[$name] = 0 }
foreach ($name in $callTargets) { $callCounts[$name] = 0; $contextCounts[$name] = 0 }
$maxDefinitionLines = 8000
$maxContextsPerTarget = 20
$beforeLines = 65
$afterLines = 35
$warnings = 0

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-332-receiver-provenance-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE +332 RECEIVER PROVENANCE')
    $writer.WriteLine('Only this new report is written under Research. No game, save, mod, source, SDK, or settings files are modified; no process is launched.')
    $writer.WriteLine('Paths may reveal personal information. Source code is static evidence; it does not prove execution or match to a native binary.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp files directly under generated/default. Other modules and source formats are not scanned.')
    $writer.WriteLine('Includes bounded definitions and generated C++ direct-call statements for selected functions; indirect calls and other call forms may be missed.')
    $writer.WriteLine('Caller contexts can cross branches or function boundaries. Register values, object identity, aliases, reachability and runtime dispatch require manual analysis.')
    $writer.WriteLine('Factory return stored at +2340 and dispatcher receiver at +2340 may be different objects. Matching displacements are not proof of identity.')
    $writer.WriteLine('A reduced probe observed a candidate Soma table word; this trace does not verify the live receiver, vtable, module or soul-drop formula.')
    $writer.WriteLine("Source directory: $defaultDir; numbered files: $($files.Count)")
    $writer.WriteLine("Definitions: $($definitions -join ', '); maximum lines per definition: $maxDefinitionLines")
    $writer.WriteLine("Call targets: $($callTargets -join ', '); context cap per target: $maxContextsPerTarget")

    foreach ($file in $files) {
        $beforeHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $afterHash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $beforeHash ===")
        if ($beforeHash -ne $afterHash -or ($expected.ContainsKey($file.Name) -and $afterHash -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed while scanning or since preflight; after=$afterHash; provenance uncertain.")
        }
        $current = $null
        $functionStart = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                $functionStart = $i
                if ($defCounts.ContainsKey($current)) {
                    $defCounts[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current in $($file.Name).")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("`n--- DEFINITION $current default/$($file.Name):$($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($last -lt $end) {
                        $warnings++
                        $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.")
                    }
                }
            }
            if ($null -ne $current -and $line -match '^\s*(sub_8245(?:C990|CD58|ABE8|AD10|B008))\s*\(\s*ctx\s*,\s*base\s*\)\s*;') {
                $target = $Matches[1].ToUpperInvariant().Replace('SUB_', 'sub_')
                $callCounts[$target]++
                $writer.WriteLine("CALL $target default/$($file.Name):$($i + 1) function=$current")
                if ($contextCounts[$target] -lt $maxContextsPerTarget) {
                    $contextCounts[$target]++
                    $lo = [Math]::Max($functionStart, $i - $beforeLines)
                    $hi = [Math]::Min($lines.Length - 1, $i + $afterLines)
                    $writer.WriteLine("--- CONTEXT $($lo + 1)-$($hi + 1); inspect control flow and function boundaries ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = $null }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($name in $definitions) {
        $writer.WriteLine("$name definitions: $($defCounts[$name])")
        if ($defCounts[$name] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $name in scanned files.") }
    }
    foreach ($name in $callTargets) {
        $writer.WriteLine("$name direct-call statements: $($callCounts[$name]); contexts printed: $($contextCounts[$name])")
        if ($callCounts[$name] -gt $contextCounts[$name]) { $warnings++; $writer.WriteLine('WARNING: context cap reached; all call summaries are listed.') }
        if ($callCounts[$name] -eq 0) { $writer.WriteLine('NOTE: no matching direct-call statements; other call forms or modules may exist.') }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('No runtime object identity, target resolution or soul behavior is established by this report alone.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-soul-all-module-readers.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Not a directory: $root" }
$files = @(Get-ChildItem -LiteralPath $root -Recurse -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object FullName)
if ($files.Count -eq 0) { throw "No numbered generated sources found under: $root" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-all-module-readers-{0}.txt' -f [guid]::NewGuid().ToString('N'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write), [Text.UTF8Encoding]::new($false))
$counts = @{}
$hits = 0
$printed = 0
$maxContexts = 150
$functions = 0
try {
    $writer.WriteLine('READ-ONLY ALL-MODULE CANDIDATE SOUL SUB-BUFFER READER SCAN')
    $writer.WriteLine('Writes only this report. No game files, saves, packages, archives or settings are changed.')
    $writer.WriteLine('Paths may reveal your Windows username. Static matches are not runtime proof.')
    $writer.WriteLine('Candidate: if earlier pointer provenance holds, virtual slot +332 receives sub-buffer in r4 with selector-10 field at +84.')
    $writer.WriteLine('Scans all numbered harmonyrecomp_recomp.N.cpp files recursively. Finds PPC lfs/lfsu/lwz at +84 from entry r4 or simple mr copies.')
    $writer.WriteLine('Aliases are NOT invalidated: unrelated pointers, register reuse and calls can produce false positives. Computed/indexed offsets, other aliases and non-numbered files can be missed.')
    $writer.WriteLine('Matches do not identify the virtual target, buffer identity, reachability or soul-drop behavior.')
    $writer.WriteLine("Generated root: $root")
    $writer.WriteLine("Numbered files: $($files.Count)")
    foreach ($file in $files) {
        $module = $file.DirectoryName.Substring($root.Length).TrimStart([char[]]@('\','/'))
        if (-not $counts.ContainsKey($module)) { $counts[$module] = [pscustomobject]@{ Files=0; Hits=0 } }
        $counts[$module].Files++
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $function = $null
        $aliases = @{}
        $start = 0
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $function = $Matches[1]
                $start = $i
                $aliases = @{ r4 = $true }
                $functions++
            }
            if ($null -eq $function) { continue }
            if ($line -match '^\s*//\s*mr\s+(r\d+),\s*(r\d+)\s*$') {
                $dest = $Matches[1]; $source = $Matches[2]
                if ($aliases.ContainsKey($source)) { $aliases[$dest] = $true }
            }
            if ($line -match '^\s*//\s*(lfsu?|lwz)\s+(?:f|r)\d+,\s*84\((r\d+)\)\s*$') {
                $op = $Matches[1]; $reg = $Matches[2]
                if ($aliases.ContainsKey($reg)) {
                    $hits++; $counts[$module].Hits++
                    $writer.WriteLine(("HIT {0}: {1}\{2}:{3} {4} entry={5} base={6} {7}" -f $hits, $module, $file.Name, ($i+1), $function, ($start+1), $reg, $line.Trim()))
                    if ($printed -lt $maxContexts) {
                        $printed++
                        $lo = [Math]::Max($start, $i - 20)
                        $hi = [Math]::Min($lines.Length - 1, $i + 30)
                        for ($j = $lo; $j -le $hi; $j++) {
                            if ($j -gt $i -and $lines[$j] -match '^\}\s*$') { break }
                            $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                        }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $function = $null }
        }
    }
    $writer.WriteLine("`n=== MODULE COUNTS ===")
    foreach ($name in @($counts.Keys | Sort-Object)) {
        $writer.WriteLine(('{0}: files={1}; hits={2}' -f $name, $counts[$name].Files, $counts[$name].Hits))
    }
    $writer.WriteLine("`nTOTAL files=$($files.Count); functions=$functions; hits=$hits; contexts=$printed; context cap=$maxContexts")
    if ($hits -gt $printed) { $writer.WriteLine('WARNING: contexts capped; all hit summaries still listed.') }
    $writer.WriteLine('No negative inference for unscanned files or unrecognized access patterns; virtual target unresolved.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Numbered files: $($files.Count); candidate hits: $hits; contexts: $printed"
Write-Host 'Only the new Research report was written.'

````

## harmonyrecomp/lucky-set/trace-soul-effect-readers.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Not a directory: $root" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-effect-readers-{0}.txt' -f [guid]::NewGuid().ToString('N'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write), [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY SELECTOR-10 CANDIDATE SUB-BUFFER READER SEARCH')
    $writer.WriteLine('Only this report is written. No game files, saves, packages, archives or settings are changed.')
    $writer.WriteLine('Source paths may expose your Windows username. This is static heuristic evidence, not runtime verification.')
    $writer.WriteLine('Selector 10 candidate: accumulator +180, potentially sub-buffer +84. A virtual call receives that sub-buffer in r4 if the prior pointer provenance holds.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp files in generated/default and generated/dllsoma only.')
    $writer.WriteLine('Finds PPC lfs, lfsu or lwz at +84 from r4 or a register previously copied from r4 in the same function.')
    $writer.WriteLine('Aliases are not invalidated; register reuse, calls, and unrelated objects produce false positives. Indexed loads, indirect aliases and other modules can be missed.')
    $writer.WriteLine('A match does not prove pointer identity, virtual target, soul-drop behavior, or runtime reachability.')
    $writer.WriteLine("Generated root: $root")
    $totalFiles = 0
    $totalHits = 0
    foreach ($name in @('default', 'dllsoma')) {
        $dir = Join-Path $root $name
        $writer.WriteLine("`n=== MODULE $name ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) {
            $writer.WriteLine('WARNING: module directory missing; not scanned.')
            continue
        }
        $files = @(Get-ChildItem -LiteralPath $dir -File -Filter 'harmonyrecomp_recomp.*.cpp' | Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
        $totalFiles += $files.Count
        $hits = [Collections.Generic.List[object]]::new()
        $functionCount = 0
        foreach ($file in $files) {
            $lines = [IO.File]::ReadAllLines($file.FullName)
            $function = $null
            $aliases = @{}
            $start = 0
            for ($i = 0; $i -lt $lines.Length; $i++) {
                $line = $lines[$i]
                if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                    $function = $Matches[1]
                    $start = $i
                    $aliases = @{ r4 = $true }
                    $functionCount++
                }
                if ($null -eq $function) { continue }
                if ($line -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') { $aliases[$Matches[1]] = $true }
                if ($line -match '^\s*//\s*(lfsu?|lwz)\s+(?:f|r)\d+,\s*84\((r\d+)\)\s*$') {
                    $op = $Matches[1]
                    $reg = $Matches[2]
                    if ($aliases.ContainsKey($reg)) {
                        $hits.Add([pscustomobject]@{ File = $file.FullName; FileName = $file.Name; Function = $function; Start = $start; Index = $i; Register = $reg; Op = $op; Instruction = $line.Trim() })
                    }
                }
                if ($line -match '^\}\s*$') { $function = $null }
            }
        }
        $totalHits += $hits.Count
        $writer.WriteLine("Numbered files: $($files.Count); detected functions: $functionCount; candidate load instructions: $($hits.Count)")
        if ($files.Count -eq 0) { $writer.WriteLine('WARNING: no numbered files scanned in this module.') }
        $writer.WriteLine('Candidate summaries, first 500 in file order:')
        $summaries = @($hits | Select-Object -First 500)
        foreach ($hit in $summaries) {
            $writer.WriteLine(('{0}:{1} {2} entry={3} alias={4} {5}' -f $hit.FileName, ($hit.Index + 1), $hit.Function, ($hit.Start + 1), $hit.Register, $hit.Instruction))
        }
        if ($hits.Count -gt $summaries.Count) { $writer.WriteLine("WARNING: summaries capped at $($summaries.Count) of $($hits.Count).") }
        $writer.WriteLine('Contexts: first 30 float loads and first 10 word loads, in file order; not ranked.')
        $selected = @(@($hits | Where-Object { $_.Op -ne 'lwz' } | Select-Object -First 30) + @($hits | Where-Object { $_.Op -eq 'lwz' } | Select-Object -First 10))
        $cachedPath = ''
        $context = @()
        foreach ($hit in $selected) {
            if ($cachedPath -ne $hit.File) { $cachedPath = $hit.File; $context = [IO.File]::ReadAllLines($cachedPath) }
            $writer.WriteLine("`n--- $name/$($hit.FileName):$($hit.Index + 1) $($hit.Function) ---")
            $lo = [Math]::Max($hit.Start, $hit.Index - 25)
            $hi = [Math]::Min($context.Length - 1, $hit.Index + 30)
            for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $context[$j])) }
        }
        if ($hits.Count -gt $selected.Count) { $writer.WriteLine("WARNING: contexts limited to $($selected.Count) of $($hits.Count) hits.") }
    }
    $writer.WriteLine("`n=== TOTALS ===")
    $writer.WriteLine("Numbered files scanned: $totalFiles; candidate instructions: $totalHits")
    if ($totalFiles -eq 0) { $writer.WriteLine('WARNING: no numbered sources scanned; no negative inference is possible.') }
    $writer.WriteLine('Virtual dispatch target, source/build equivalence and object identity are not established.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Numbered files scanned: $totalFiles; candidate instructions: $totalHits"
Write-Host 'Upload the report. Only the new Research report was written.'

````

## harmonyrecomp/lucky-set/trace-soul-equipment-id-provenance.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$sourceDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Missing generated source directory: $sourceDir"
}

# Hashes identify source versions from the user's previous reports; they do not
# establish that the installed executable was built from these sources.
$expected = @{
    'harmonyrecomp_recomp.16.cpp' = '54E8B2C3EB7459DA43FED484ED1C90FEA4F63D87B249D2B51ECB1C9B494587B8'
    'harmonyrecomp_recomp.17.cpp' = '8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
    'harmonyrecomp_recomp.22.cpp' = 'BF929E4D7848CDF5709B08E0E335E1630AC0ED26527138AF07E323BDE8B43A47'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $sourceDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Hash mismatch for ${name}: $hash; no report created." }
}

$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$targets = @('sub_823EBCC8', 'sub_82476DE0', 'sub_823C8BE8', 'sub_823C9448')
$callerTargets = @('sub_823EBCC8', 'sub_82476DE0')
$definitions = @{}
$calls = @{}
$contexts = @{}
foreach ($target in $targets) { $definitions[$target] = 0 }
foreach ($target in $callerTargets) { $calls[$target] = 0; $contexts[$target] = 0 }
$definitionCap = 8000
$contextCap = 25
$warnings = 0

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-equipment-id-provenance-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: EQUIPMENT ITEM AND SLOT PROVENANCE')
    $writer.WriteLine('Only this unique report is written under Research. No process is launched; no game, save, mod, source, SDK or settings files are modified.')
    $writer.WriteLine('Local paths may reveal personal information. Generated source is not proof of live execution, source-to-binary correspondence, item identity or virtual dispatch.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Indirect calls, transitive callees, other modules and non-numbered files are not scanned.')
    $writer.WriteLine('Definitions are capped; direct-call contexts can cross function boundaries and require manual control-flow and register analysis. Contexts are capped per caller target.')
    $writer.WriteLine('These are candidate equipment assignment paths; the trace does not identify the Soul Eater Ring runtime ID or prove +104 preservation.')
    $writer.WriteLine("Source directory: $sourceDir; numbered files: $($files.Count)")
    $writer.WriteLine("Definitions: $($targets -join ', '); definition cap: $definitionCap lines")
    $writer.WriteLine("Direct caller targets: $($callerTargets -join ', '); context cap: $contextCap each")

    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or after preflight; after=$after; provenance uncertain.")
        }
        $current = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($definitions.ContainsKey($current)) {
                    $definitions[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current in $($file.Name).")
                    } else {
                        $last = [Math]::Min($end, $i + $definitionCap - 1)
                        $writer.WriteLine("--- DEFINITION $current default/$($file.Name):$($i + 1)-$($end + 1) ---")
                        for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at line cap.') }
                    }
                }
            }
            if ($lines[$i] -match '^\s*(sub_823EBCC8|sub_82476DE0)\(ctx,\s*base\);') {
                $target = $Matches[1]
                $calls[$target]++
                $writer.WriteLine("CALL $target default/$($file.Name):$($i + 1) function=$current")
                if ($contexts[$target] -lt $contextCap) {
                    $contexts[$target]++
                    $lo = [Math]::Max(0, $i - 60)
                    $hi = [Math]::Min($lines.Length - 1, $i + 20)
                    $writer.WriteLine("--- CALL CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitions[$target])")
        if ($definitions[$target] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $target in scan scope.") }
    }
    foreach ($target in $callerTargets) {
        $writer.WriteLine("$target direct calls: $($calls[$target]); contexts printed: $($contexts[$target])")
        if ($calls[$target] -gt $contexts[$target]) { $warnings++; $writer.WriteLine("WARNING: context cap reached for $target; all matching call locations listed.") }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Static evidence only; indirect calls and runtime data require separate investigation.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Read-only static source trace. Share the complete report for analysis.'

````

## harmonyrecomp/lucky-set/trace-soul-handle-registry-setup.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) { throw "Missing directory: $defaultDir" }
$expected = @{
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
    'harmonyrecomp_recomp.34.cpp' = 'DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F'
    'harmonyrecomp_recomp.35.cpp' = '264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $actual = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($actual -ne $expected[$name]) { throw "Hash mismatch for ${name}: $actual; no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }
$targets = @('sub_8245A400', 'sub_825BB4B8', 'sub_825BDFE0')
$definitions = @{}
$calls = @{}
foreach ($name in $targets) { $definitions[$name] = 0; $calls[$name] = 0 }
$definitionCap = 8000
$contextCap = 10
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-handle-registry-setup-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE REGISTRY SETUP AND EQUIPMENT HELPER')
    $writer.WriteLine('Only this unique report is written under Research. No game, save, mod, source, SDK or settings files are modified; no process is launched.')
    $writer.WriteLine('Source paths may reveal personal information. Static code does not prove runtime identity, factory selection, vtable dispatch or source-to-binary correspondence.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Other modules and file formats are not scanned.')
    $writer.WriteLine('Extracts selected full definitions and direct generated-C++ call statements with bounded contexts. Indirect calls, other forms and transitive callees are not followed.')
    $writer.WriteLine('The two registry setup functions are candidates from +172 store matches; matching offsets alone do not identify the registry.')
    $writer.WriteLine("Source directory: $defaultDir; numbered files: $($files.Count)")
    $writer.WriteLine("Targets: $($targets -join ', '); definition cap: $definitionCap lines; direct-call contexts per target: $contextCap")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or after preflight; after=$after; provenance uncertain.")
        }
        $currentFunction = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $currentFunction = $Matches[1]
                if ($definitions.ContainsKey($currentFunction)) {
                    $definitions[$currentFunction]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $currentFunction in $($file.Name).")
                    } else {
                        $last = [Math]::Min($end, $i + $definitionCap - 1)
                        $writer.WriteLine("--- DEFINITION $currentFunction default/$($file.Name):$($i + 1)-$($end + 1) ---")
                        for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at line cap.') }
                    }
                }
            }
            if ($lines[$i] -match '^\s*(sub_8245A400|sub_825BB4B8|sub_825BDFE0)\(ctx,\s*base\);') {
                $target = $Matches[1]
                $calls[$target]++
                $writer.WriteLine("CALL $target default/$($file.Name):$($i + 1) function=$currentFunction")
                if ($calls[$target] -le $contextCap) {
                    $first = [Math]::Max(0, $i - 35)
                    $last = [Math]::Min($lines.Length - 1, $i + 15)
                    $writer.WriteLine("--- CALL CONTEXT $($first + 1)-$($last + 1) ---")
                    for ($j = $first; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '^\}\s*$') { $currentFunction = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($name in $targets) {
        $writer.WriteLine("$name definitions: $($definitions[$name]); direct calls: $($calls[$name])")
        if ($definitions[$name] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $name in scan scope.") }
        if ($calls[$name] -gt $contextCap) { $warnings++; $writer.WriteLine("WARNING: call contexts capped for $name; all detected calls are listed.") }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Contexts can cross function boundaries. No conclusion about live handle lifetimes or dispatch follows from this scan alone.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-soul-menu-index-provenance.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$sourceDir = Join-Path (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath 'default'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) { throw "Missing source directory: $sourceDir" }
$anchor = Join-Path $sourceDir 'harmonyrecomp_recomp.17.cpp'
$expected = '8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD'
if (-not (Test-Path -LiteralPath $anchor -PathType Leaf)) { throw "Missing anchor: $anchor" }
$anchorHash = (Get-FileHash -LiteralPath $anchor -Algorithm SHA256).Hash
if ($anchorHash -ne $expected) { throw "Anchor hash mismatch: $anchorHash; no report created." }
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-menu-index-provenance-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$warnings = 0
$definitionCount = 0
$definitionCap = 12000
$hits = 0
$contextCount = 0
$contextCap = 60
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE MENU +348 INDEX PROVENANCE')
    $writer.WriteLine('Writes only this uniquely named report under Research; no game process, Rex, build, mods, saves or assets are launched or changed.')
    $writer.WriteLine('Local paths may contain personal information. Static source does not establish live execution, item identity, object identity, or source-to-binary correspondence.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default; other modules, non-numbered sources and indirect calls are excluded.')
    $writer.WriteLine('Lists direct PPC-comment stores at displacement 348 and addi address formations with immediate 348. Matches can be unrelated objects or arithmetic.')
    $writer.WriteLine('Indexed stores, aliases, bulk initialization, split arithmetic, non-PPC-code accesses and transitive calls can be missed. No result proves preservation or initialization.')
    $writer.WriteLine('Prints the complete known caller definition subject to a cap; match contexts are capped and may cross function boundaries.')
    $writer.WriteLine("Source directory: $sourceDir; numbered source files: $($files.Count); context cap: $contextCap; definition cap: $definitionCap")

    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($file.Name -eq 'harmonyrecomp_recomp.17.cpp' -and $after -ne $expected)) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or after preflight; after=$after")
        }
        $current = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($current -eq 'sub_823E8500') {
                    $definitionCount++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: no closing line for $current in $($file.Name).")
                    } else {
                        $last = [Math]::Min($end, $i + $definitionCap - 1)
                        $writer.WriteLine("--- DEFINITION $current default/$($file.Name):$($i + 1)-$($end + 1) ---")
                        for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at cap.') }
                    }
                }
            }
            $isStore = $lines[$i] -match '^\s*//\s*(stw|stwu|std|stdu|sth|sthu|stb|stbu|stfs|stfsu|stfd|stfdu)\s+[rf]\d+,\s*348\(r\d+\)'
            $isAddress = $lines[$i] -match '^\s*//\s*addi\s+r\d+,\s*r\d+,\s*348\s*$'
            if ($isStore -or $isAddress) {
                $hits++
                $kind = if ($isStore) { 'STORE' } else { 'ADDI' }
                $writer.WriteLine("MATCH $kind default/$($file.Name):$($i + 1) function=$current : $($lines[$i].Trim())")
                if ($contextCount -lt $contextCap) {
                    $contextCount++
                    $lo = [Math]::Max(0, $i - 35)
                    $hi = [Math]::Min($lines.Length - 1, $i + 20)
                    $writer.WriteLine("--- MATCH CONTEXT $($lo + 1)-$($hi + 1) ---")
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("sub_823E8500 definitions: $definitionCount; candidate matches: $hits; contexts printed: $contextCount")
    if ($definitionCount -ne 1) { $warnings++; $writer.WriteLine('WARNING: expected exactly one known caller definition in scan scope.') }
    if ($hits -gt $contextCount) { $warnings++; $writer.WriteLine('WARNING: context cap reached; all matching locations are listed.') }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Candidate matches require manual object-provenance analysis; no live slot identity is established.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Read-only static source trace. Share the complete report for analysis.'

````

## harmonyrecomp/lucky-set/trace-soul-menu-index-targets.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$source = Join-Path (Join-Path (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath 'default') 'harmonyrecomp_recomp.17.cpp'
$expected = '8F4AA1711F58A898A31AC9ED01AB634107C17D58738F8BFB17AD1EEB9072D1AD'
if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw "Missing source file: $source" }
$before = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($before -ne $expected) { throw "Source hash mismatch: $before; no report created." }
$lines = [IO.File]::ReadAllLines($source)
$after = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
if ($after -ne $expected) { throw "Source changed during read: $after; no report created." }

$targets = @('sub_823E7FC8', 'sub_823E8100', 'sub_823EBDE0')
$definitions = @{}
$calls = @{}
$contexts = @{}
foreach ($target in $targets) { $definitions[$target] = 0; $calls[$target] = 0; $contexts[$target] = 0 }
$definitionCap = 12000
$contextCap = 25
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-menu-index-targets-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: TARGETED CANDIDATE MENU +348 WRITERS')
    $writer.WriteLine('Only this uniquely named report is written under Research. No process, build, game, mod, save or asset is launched or changed.')
    $writer.WriteLine('Source paths may reveal personal information. Matching displacement, nearby addresses or direct calls do not prove object identity or live execution.')
    $writer.WriteLine('Scope: only generated/default/harmonyrecomp_recomp.17.cpp. Other files and modules, indirect calls, aliases and transitive callees are excluded.')
    $writer.WriteLine('Definitions and direct-call contexts are capped; contexts may cross function boundaries and require control-flow and register analysis.')
    $writer.WriteLine('This report cannot establish live slot identity, Soul Eater runtime ID, +104 preservation, +332 dispatch or drop behavior.')
    $writer.WriteLine("Source: $source; SHA-256 before and after read: $before")
    $writer.WriteLine("Definition and direct-call targets: $($targets -join ', '); definition cap: $definitionCap; call context cap per target: $contextCap")
    $current = '<outside recognized definition>'
    for ($i = 0; $i -lt $lines.Length; $i++) {
        if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
            $current = $Matches[1]
            if ($definitions.ContainsKey($current)) {
                $definitions[$current]++
                $end = $i + 1
                while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                if ($end -ge $lines.Length) {
                    $warnings++
                    $writer.WriteLine("WARNING: no closing line found for $current.")
                } else {
                    $last = [Math]::Min($end, $i + $definitionCap - 1)
                    $writer.WriteLine("`n--- DEFINITION $current lines $($i + 1)-$($end + 1) ---")
                    for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at cap.') }
                }
            }
        }
        if ($lines[$i] -match '^\s*(sub_823E7FC8|sub_823E8100|sub_823EBDE0)\(ctx,\s*base\);') {
            $target = $Matches[1]
            $calls[$target]++
            $writer.WriteLine("CALL $target source line $($i + 1) function=$current")
            if ($contexts[$target] -lt $contextCap) {
                $contexts[$target]++
                $lo = [Math]::Max(0, $i - 60)
                $hi = [Math]::Min($lines.Length - 1, $i + 20)
                $writer.WriteLine("--- CALL CONTEXT $($lo + 1)-$($hi + 1) ---")
                for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
            }
        }
        if ($lines[$i] -match '^\}\s*$') { $current = '<outside recognized definition>' }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitions[$target]); direct calls in file 17: $($calls[$target]); contexts printed: $($contexts[$target])")
        if ($definitions[$target] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $target in this file.") }
        if ($calls[$target] -gt $contexts[$target]) { $warnings++; $writer.WriteLine("WARNING: context cap reached for $target; all matching calls in this file are listed.") }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Static candidates only. No conclusions about live execution or object identity follow from the scan alone.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Read-only static source trace. Share the complete report for analysis.'

````

## harmonyrecomp/lucky-set/trace-soul-object-field.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Not a directory: $root" }
$files = @(Get-ChildItem -LiteralPath $root -Recurse -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object FullName)
if ($files.Count -eq 0) { throw "No numbered generated source files found under $root" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-object-field-{0}.txt' -f [guid]::NewGuid().ToString('N'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read), [Text.UTF8Encoding]::new($false))
$targets = @('sub_8245ABE8', 'sub_8245AD10', 'sub_824626F0')
$definitionCounts = @{}
foreach ($target in $targets) { $definitionCounts[$target] = 0 }
$hitCount = 0
$contextCount = 0
$maxContexts = 120
$maxDefinitionLines = 7000
try {
    $writer.WriteLine('READ-ONLY CANDIDATE SOUL OBJECT FIELD TRACE')
    $writer.WriteLine('Only this new Research report is written. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Paths may disclose your Windows username. Static candidates are not runtime proof.')
    $writer.WriteLine('Prior report: sub_824626F0 loads float +84 from r30 then stores it to +2652 from r31. Pointer identity, dispatch target and soul relevance remain unproven.')
    $writer.WriteLine('Definitions of sub_8245ABE8, sub_8245AD10 and sub_824626F0 are included to inspect provenance and indirect dispatch.')
    $writer.WriteLine('Search: PPC comment instructions with displacement 2652 and any base register; numbered generated C++ files under all existing modules.')
    $writer.WriteLine('This misses indexed loads, computed bases, other displacements and other source file types. Matches may concern unrelated object types.')
    $writer.WriteLine("Generated root: $root")
    $writer.WriteLine("Numbered files found: $($files.Count)")
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $function = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $function = $Matches[1]
                if ($targets -contains $function) {
                    $definitionCounts[$function]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $writer.WriteLine("WARNING: unclosed definition $function in $($file.FullName)")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("`n=== DEFINITION $function $($file.FullName):$($i + 1)-$($end + 1) ===")
                    for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: definition truncated at $maxDefinitionLines lines.") }
                }
            }
            if ($line -match '^\s*//\s*[a-zA-Z0-9_.]+\s+[^\r\n]*\b2652\(r\d+\)') {
                $hitCount++
                $writer.WriteLine("`nHIT $hitCount $($file.FullName):$($i + 1) $function $($line.Trim())")
                if ($contextCount -lt $maxContexts) {
                    $contextCount++
                    $lo = [Math]::Max(0, $i - 30)
                    $hi = [Math]::Min($lines.Length - 1, $i + 30)
                    for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($line -match '^\}\s*$') { $function = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitionCounts[$target])")
        if ($definitionCounts[$target] -ne 1) { $writer.WriteLine("WARNING: expected one definition of $target; check module/source layout.") }
    }
    $writer.WriteLine("Numbered files scanned: $($files.Count); +2652 instruction hits: $hitCount; contexts printed: $contextCount")
    if ($hitCount -gt $contextCount) { $writer.WriteLine("WARNING: contexts capped at $maxContexts; all matching instruction summaries are printed.") }
    $writer.WriteLine('A matching displacement does not prove object identity, virtual dispatch, soul-drop behavior, or runtime reachability.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Numbered files scanned: $($files.Count); +2652 instruction hits: $hitCount; contexts printed: $contextCount"
Write-Host 'Upload the report. Only the new Research report was written.'

````

## harmonyrecomp/lucky-set/trace-soul-owner-handle-initialization.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$defaultDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $defaultDir -PathType Container)) { throw "Missing directory: $defaultDir" }
$expected = @{
    'harmonyrecomp_recomp.20.cpp' = 'C0826999A428A05B2063D12DB9B0DA864EBA6C0BC5FF07A1F49D528259981D81'
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
    'harmonyrecomp_recomp.34.cpp' = 'DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F'
    'harmonyrecomp_recomp.35.cpp' = '264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $defaultDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Hash mismatch for ${name}: $hash; no report created." }
}
$files = @(Get-ChildItem -LiteralPath $defaultDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }
$targets = @('sub_82459E30', 'sub_825BEAE8')
$definitions = @{}
$calls = @{}
foreach ($name in $targets) { $definitions[$name] = 0; $calls[$name] = 0 }
$maxDefinitionLines = 8000
$maxContextsPerTarget = 25
$maxStoreContexts = 40
$storeCount = 0
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-owner-handle-init-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: CANDIDATE OWNER HANDLE INITIALIZATION')
    $writer.WriteLine('Only this report is written under Research. No game, save, mod, source, SDK or settings files are modified; no process is launched.')
    $writer.WriteLine('Source paths may reveal personal information. Static code does not establish execution, runtime identity, dispatch or source-to-binary correspondence.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default; other modules and source formats are not scanned.')
    $writer.WriteLine('Extracts selected definitions, direct generated-C++ call statements and heuristic PPC-comment stw/stwu +172 stores. Other call/store forms and indexed or computed writes may be missed.')
    $writer.WriteLine('Store displacement +172 is not unique to the registry; contexts can cross branches or functions. Analyze register and object provenance before drawing conclusions.')
    $writer.WriteLine("Source directory: $defaultDir; numbered files: $($files.Count)")
    $writer.WriteLine("Caps: $maxDefinitionLines lines per definition, $maxContextsPerTarget call contexts per target, $maxStoreContexts store contexts. All matching calls and stores are listed.")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or after preflight; after=$after; provenance uncertain.")
        }
        $currentFunction = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $currentFunction = $Matches[1]
                if ($definitions.ContainsKey($currentFunction)) {
                    $definitions[$currentFunction]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $currentFunction in $($file.Name).")
                    } else {
                        $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                        $writer.WriteLine("--- DEFINITION $currentFunction default/$($file.Name):$($i + 1)-$($end + 1) ---")
                        for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at line cap.') }
                    }
                }
            }
            if ($lines[$i] -match '^\s*(sub_82459E30|sub_825BEAE8)\(ctx,\s*base\);') {
                $target = $Matches[1]
                $calls[$target]++
                $writer.WriteLine("CALL $target default/$($file.Name):$($i + 1) function=$currentFunction")
                if ($calls[$target] -le $maxContextsPerTarget) {
                    $first = [Math]::Max(0, $i - 35); $last = [Math]::Min($lines.Length - 1, $i + 15)
                    $writer.WriteLine("--- CALL CONTEXT $($first + 1)-$($last + 1) ---")
                    for ($j = $first; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '^\s*//\s+stw(?:u)?\s+r\d+\s*,\s*172\s*\(\s*r\d+\s*\)') {
                $storeCount++
                $writer.WriteLine(('STORE +172 default/{0}:{1} function={2} {3}' -f $file.Name, ($i + 1), $currentFunction, $lines[$i].Trim()))
                if ($storeCount -le $maxStoreContexts) {
                    $first = [Math]::Max(0, $i - 30); $last = [Math]::Min($lines.Length - 1, $i + 15)
                    $writer.WriteLine("--- STORE CONTEXT $($first + 1)-$($last + 1) ---")
                    for ($j = $first; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                }
            }
            if ($lines[$i] -match '^\}\s*$') { $currentFunction = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($name in $targets) {
        $writer.WriteLine("$name definitions: $($definitions[$name]); direct calls: $($calls[$name])")
        if ($definitions[$name] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $name in scan scope.") }
        if ($calls[$name] -gt $maxContextsPerTarget) { $warnings++; $writer.WriteLine("WARNING: call contexts capped for $name; all calls are listed.") }
    }
    $writer.WriteLine("PPC-comment +172 stores: $storeCount")
    if ($storeCount -gt $maxStoreContexts) { $warnings++; $writer.WriteLine('WARNING: +172 store contexts capped; all stores are listed.') }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('Matching offsets or apparent handle relationships do not establish the live registry, receiver, vtable, or soul-drop behavior.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-soul-registry-init-and-equip-helper.ps1

Preserved source: `standalone-2026-11-29`.

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
$sourceDir = Join-Path $root 'default'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) { throw "Missing directory: $sourceDir" }
$expected = @{
    'harmonyrecomp_recomp.21.cpp' = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
    'harmonyrecomp_recomp.34.cpp' = 'DB4032E1803C7C26B172DB41C89366BDAE6C54C9CA7A82C7A273F25283FB9A9F'
    'harmonyrecomp_recomp.35.cpp' = '264C4C8316EE3F3D1F346A0C3E1F9A8545706611C4EBBF0032DECFC11F237B64'
}
foreach ($name in $expected.Keys) {
    $path = Join-Path $sourceDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing source: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "Hash mismatch for ${name}: $hash; no report created." }
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw 'No numbered default generated sources found.' }
$targets = @('sub_825BE978', 'sub_8245A7D0')
$definitions = @{}
$calls = @{}
foreach ($target in $targets) { $definitions[$target] = 0; $calls[$target] = 0 }
$cap = 8000
$warnings = 0
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('soul-registry-init-equip-helper-' + [guid]::NewGuid().ToString('N') + '.txt')
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
try {
    $writer.WriteLine('READ-ONLY STATIC TRACE: REGISTRY INIT AND EQUIPMENT SUB-HELPER')
    $writer.WriteLine('Only this unique report is written under Research. No game, save, mod, source, SDK or settings files are modified; no process is launched.')
    $writer.WriteLine('Source paths may reveal personal information. Static source does not prove live execution, handle lifetime, dispatch or correspondence to the running binary.')
    $writer.WriteLine('Scope: numbered harmonyrecomp_recomp.N.cpp directly under generated/default. Other modules and file formats are not scanned.')
    $writer.WriteLine('Full target definitions and matching direct generated-C++ call statements are printed. Calls have no surrounding context. Indirect calls and transitive callees are not followed.')
    $writer.WriteLine('Inspect indexed stores, aliases, pointer provenance and callee behavior manually; the script does not prove preservation of equipment +104.')
    $writer.WriteLine("Source directory: $sourceDir; numbered files: $($files.Count)")
    $writer.WriteLine("Targets: $($targets -join ', '); definition cap: $cap lines")
    foreach ($file in $files) {
        $before = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $after = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
        $writer.WriteLine("`n=== SOURCE default/$($file.Name) SHA-256 $before ===")
        if ($before -ne $after -or ($expected.ContainsKey($file.Name) -and $after -ne $expected[$file.Name])) {
            $warnings++
            $writer.WriteLine("WARNING: source changed during scan or after preflight; after=$after; provenance uncertain.")
        }
        $current = '<outside recognized definition>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($definitions.ContainsKey($current)) {
                    $definitions[$current]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $warnings++
                        $writer.WriteLine("WARNING: missing closing line for $current in $($file.Name).")
                    } else {
                        $last = [Math]::Min($end, $i + $cap - 1)
                        $writer.WriteLine("--- DEFINITION $current default/$($file.Name):$($i + 1)-$($end + 1) ---")
                        for ($j = $i; $j -le $last; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                        if ($last -lt $end) { $warnings++; $writer.WriteLine('WARNING: definition truncated at line cap.') }
                    }
                }
            }
            if ($lines[$i] -match '^\s*(sub_825BE978|sub_8245A7D0)\(ctx,\s*base\);') {
                $target = $Matches[1]
                $calls[$target]++
                $writer.WriteLine("CALL $target default/$($file.Name):$($i + 1) function=$current")
            }
            if ($lines[$i] -match '^\}\s*$') { $current = '<outside recognized definition>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitions[$target]); direct calls: $($calls[$target])")
        if ($definitions[$target] -ne 1) { $warnings++; $writer.WriteLine("WARNING: expected one definition of $target in scan scope.") }
    }
    $writer.WriteLine("Warnings: $warnings")
    $writer.WriteLine('No conclusion about runtime identity, table values, aliases or indirect/transitive behavior follows from this report alone.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host "Warnings: $warnings"
Write-Host 'Static source trace only. Share the report for analysis.'

````

## harmonyrecomp/lucky-set/trace-text-id-callers.ps1

Preserved source: `historical`.

````powershell
param(
    [string]$Source = (Join-Path (Get-Location).ProviderPath '.setup\package\src\generated\default'),
    [int]$MaxCallersPerTarget = 20
)
$ErrorActionPreference = 'Stop'
if ($MaxCallersPerTarget -lt 1 -or $MaxCallersPerTarget -gt 100) { throw 'MaxCallersPerTarget must be 1..100.' }
if (-not (Test-Path -LiteralPath $Source -PathType Container)) { throw "Generated source directory not found: $Source" }
$files = @(Get-ChildItem -LiteralPath $Source -File -Filter 'harmonyrecomp_recomp.*.cpp' | Sort-Object Name)
if ($files.Count -eq 0) { throw "No generated C++ source files found in: $Source" }
$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$report = Join-Path $research ('armor-text-id-callers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$out = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $out.WriteLine('Read-only armor text-ID investigation; static code is not proof of runtime behavior.')
    $out.WriteLine("Source: $Source")
    $out.WriteLine(('Files: {0}; maximum displayed caller contexts per target: {1}' -f $files.Count, $MaxCallersPerTarget))
    $out.WriteLine('Call-site contexts may omit surrounding control flow. Indirect calls are not included.')
    $defs = @('sub_823C8C40', 'sub_8246D8E8', 'sub_8246D740')
    $targets = @('sub_823C8D50', 'sub_823C90C0')
    $defCounts = @{}; $callCounts = @{}
    foreach ($name in $defs) { $defCounts[$name] = 0 }
    foreach ($name in $targets) { $callCounts[$name] = 0 }
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        for ($i = 0; $i -lt $lines.Length; $i++) {
            foreach ($name in $defs) {
                if ($lines[$i] -match ('^\s*DEFINE_REX_FUNC\(' + [regex]::Escape($name) + '\)\s*\{')) {
                    $defCounts[$name]++
                    $out.WriteLine("`n=== Definition $name : $($file.Name):$($i + 1) ===")
                    $end = $i; $cap = [Math]::Min($lines.Length - 1, $i + 4000)
                    while ($end -lt $cap -and ($end -eq $i -or $lines[$end] -notmatch '^\}')) { $end++ }
                    for ($j = $i; $j -le $end; $j++) { $out.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($lines[$end] -notmatch '^\}') { $out.WriteLine('WARNING: definition incomplete or exceeded 4000 lines.') }
                }
            }
            foreach ($name in $targets) {
                if ($lines[$i] -match ('\b' + [regex]::Escape($name) + '\s*\(ctx,\s*base\)\s*;')) {
                    $callCounts[$name]++
                    if ($callCounts[$name] -le $MaxCallersPerTarget) {
                        $out.WriteLine("`n=== Direct caller $name : $($file.Name):$($i + 1) ===")
                        $start = [Math]::Max(0, $i - 20); $end = [Math]::Min($lines.Length - 1, $i + 24)
                        for ($j = $start; $j -le $end; $j++) { $out.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    }
                }
            }
        }
    }
    $out.WriteLine("`n=== Counts ===")
    foreach ($name in $defs) { $out.WriteLine(('Definitions {0}: {1}' -f $name, $defCounts[$name])) }
    foreach ($name in $targets) { $out.WriteLine(('Direct calls {0}: {1}; contexts shown: {2}' -f $name, $callCounts[$name], [Math]::Min($callCounts[$name], $MaxCallersPerTarget))) }
} finally { $out.Dispose() }
Write-Host "Report saved: $report"
Write-Host 'No game files or saves were modified. Review the report for local paths before sharing.'

````

## harmonyrecomp/HISTORICAL_TRACE_SCRIPTS.md

Preserved source: `previous-consolidated-document`.

`````markdown
# Historical armor, boot and shop trace scripts

19 separate project scripts are preserved exactly below; paths refer to the original project locations. Their static scan results have limitations, and historical scripts may be version-specific. The code is inert until extracted and run. Keep this document byte-identical: line-ending conversion or editing breaks its offsets.

## Recovery

The following PowerShell is intended to restore the scripts into `./Research/` beneath the current working directory. It verifies every SHA-256 before creating any script, refuses existing filenames, and does not execute the scripts. Its logic has not been tested in PowerShell. Put this document in that Research directory first. Restore to the original project path manually if needed.

```powershell
$ErrorActionPreference = 'Stop'
$dir = Join-Path (Get-Location).ProviderPath 'Research'
$source = Join-Path $dir 'HISTORICAL_TRACE_SCRIPTS.md'
[byte[]]$all = [IO.File]::ReadAllBytes($source)
$text = [Text.Encoding]::UTF8.GetString($all)
$match = [regex]::Match($text, '(?s)<!-- MANIFEST\n(.*?)\n-->')
if (-not $match.Success) { throw 'Manifest missing' }
$items = @($match.Groups[1].Value | ConvertFrom-Json)
$marker = "`n<!-- PAYLOAD -->`n"
$at = $text.IndexOf($marker, [StringComparison]::Ordinal)
if ($at -lt 0 -or $text.IndexOf($marker, $at + $marker.Length, [StringComparison]::Ordinal) -ge 0) { throw 'Payload marker missing or ambiguous' }
$base = [Text.Encoding]::UTF8.GetByteCount($text.Substring(0, $at + $marker.Length))
$pending = @()
foreach ($item in $items) {
    $name = [IO.Path]::GetFileName([string]$item.path)
    if ($name -notmatch '^[A-Za-z0-9-]+\.ps1$') { throw "Invalid name: $name" }
    $target = Join-Path $dir $name
    if (Test-Path -LiteralPath $target) { throw "Already exists: $target" }
    $start = [long]$base + [long]$item.offset
    $length = [int]$item.length
    if ($start -lt 0 -or $length -lt 0 -or $start + $length -gt $all.Length) { throw "Invalid bounds: $name" }
    [byte[]]$bytes = New-Object byte[] $length
    [Array]::Copy($all, $start, $bytes, 0, $length)
    $sha = [Security.Cryptography.SHA256]::Create()
    try { $hash = [BitConverter]::ToString($sha.ComputeHash($bytes)).Replace('-', '') } finally { $sha.Dispose() }
    if ($hash -cne [string]$item.sha256) { throw "Hash mismatch: $name" }
    $pending += [pscustomobject]@{ Target = $target; Bytes = $bytes }
}
foreach ($file in $pending) {
    $stream = [IO.File]::Open($file.Target, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
    try { $stream.Write($file.Bytes, 0, $file.Bytes.Length) } finally { $stream.Dispose() }
    Write-Host "Restored: $($file.Target)"
}
```

Offsets in this manifest are relative to the first byte after the payload marker.

<!-- MANIFEST
[
  {
    "path": "harmonyrecomp/lucky-set/trace-armor-descriptor-and-eligibility.ps1",
    "offset": 63,
    "length": 2641,
    "sha256": "A110AA4072A26DD0AF3977CC7E2075C9FDF5DFBAEAD8E3B68AA7536F95AC71C5"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-armor-enumeration-filters.ps1",
    "offset": 2766,
    "length": 2630,
    "sha256": "1DD151EA31DB5DFD5C561EE26082B26E3C526AF44E7F10994BDA2F6D0769AE8C"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-armor-text-lookup.ps1",
    "offset": 5450,
    "length": 4538,
    "sha256": "BD226C89D017AA8B97616FF0510B9B88BB909DB9F86B123701D75175B023BC87"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-accumulator-readers.ps1",
    "offset": 10049,
    "length": 7536,
    "sha256": "DDE6FD1A35A6700E6C3E448D6D9CFED64649ACEFDD596BFC0631706C81671D3B"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-alternate-buffer.ps1",
    "offset": 17643,
    "length": 4120,
    "sha256": "03FF1E21F0E74C23C4BCB8F6216D6707C30B23DAB7A787248A6468DF4225549D"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-buffer-consumer.ps1",
    "offset": 21820,
    "length": 6048,
    "sha256": "8272B8C7376BE7EA3F3F455963792F0E3C5F6A510B4C33DE273B042B9F08D5C2"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-dll-readers.ps1",
    "offset": 27921,
    "length": 7684,
    "sha256": "102AC14366A77DDE711D3A641719D31CB517FABE5D8ACB282C0A98840D7C491E"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-effect-selector.ps1",
    "offset": 35662,
    "length": 4245,
    "sha256": "41B26B9A4D9153D9072B3BF8A171323B3120C32959E0FE2EBB365AF7007759F6"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-effect-subbuffer.ps1",
    "offset": 39965,
    "length": 5121,
    "sha256": "900EA34D9F0D35C89EEF52458560A3A892D4150C0A4B3009B953D48EB63B775D"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-object-factory.ps1",
    "offset": 45142,
    "length": 5181,
    "sha256": "A62ED777DACD9C5473102A2C4324F3EB2E240922FC8C04083703570FDF0D97CF"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-player-readers.ps1",
    "offset": 50379,
    "length": 6379,
    "sha256": "2DA63976DCA9D28798FA02BD0DC050F61A9827CB9A1D691EC819F989E3B8FEF4"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-record-110.ps1",
    "offset": 56810,
    "length": 4889,
    "sha256": "EF830CC28EA7DF580C804907B67B706D0C3CDA4259D6A10F3E901DBB30FA7ACD"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-speed-word.ps1",
    "offset": 61751,
    "length": 8052,
    "sha256": "D2BE7AF173F8C001476C7CEF54A50048DD61A38A03BAFACA4C3D467FD7AF436D"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-boot-vtable-candidates.ps1",
    "offset": 69862,
    "length": 8865,
    "sha256": "C905DD18B7C0836D7FBA6962CA140EF8E2370C12EB49C2803B862BF3D78E2FAD"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-buy-filter-and-table.ps1",
    "offset": 78784,
    "length": 3435,
    "sha256": "2F4297D7C6BD371ADA30660C7D7F9EBCD86318276BD6211C407E3D724C56BABC"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-price-accessor.ps1",
    "offset": 82270,
    "length": 3230,
    "sha256": "AE68FFB3B7C9C1A4CE31A2C8512861C365D92B80978FB7233505AE47B1BAE613"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-shop-side-helpers.ps1",
    "offset": 85554,
    "length": 4193,
    "sha256": "3752DE746FBE68FCCBE8747232D0B367701138EF7E9D8A349C42055F40839E0D"
  },
  {
    "path": "harmonyrecomp/lucky-set/trace-text-id-callers.ps1",
    "offset": 89799,
    "length": 3643,
    "sha256": "25B62A43E35A9C735C6B9694CC2BB2FC3582C0A655D66A4AF0E766FFAFBABD81"
  },
  {
    "path": "harmonyrecomp/lucky-set/extract-shop-filter-functions.ps1",
    "offset": 93502,
    "length": 2758,
    "sha256": "229C35D7A48725E763472ADB81B2AAC4079F871A848489BE3CC3855EB5AFB8CD"
  }
]
-->

<!-- PAYLOAD -->

## trace-armor-descriptor-and-eligibility.ps1

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir. Run from the game directory."
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated C++ source files found in $sourceDir" }
$targets = @('sub_8246D4A8', 'sub_823C98B0', 'sub_8246E588')
$counts = @{}
foreach ($name in $targets) { $counts[$name] = 0 }
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('armor-descriptor-eligibility-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Read-only static trace: descriptor construction and item eligibility helpers')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Definitions only; runtime registration, character eligibility, text resolution and save safety are not observed.')
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $active = $false
        $current = ''
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $name = $Matches[1]
                if ($targets -contains $name) {
                    $active = $true
                    $current = $name
                    $counts[$name]++
                    $writer.WriteLine("`n=== Definition $name : $($file.Name):$($i + 1) ===")
                }
            }
            if ($active) {
                $writer.WriteLine("$($i + 1): $line")
                if ($line -match '^\}') { $active = $false }
            }
        }
        if ($active) { $writer.WriteLine("WARNING: $current did not end before EOF") }
    }
    $writer.WriteLine("`nFiles scanned: $($files.Count)")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host 'Upload the report. This reads generated code only and does not require starting the game.'

````

## trace-armor-enumeration-filters.ps1

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir. Run from the game directory."
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated C++ source files found in $sourceDir" }
$targets = @('sub_8246D6A8', 'sub_823C8BE8', 'sub_823C96C8', 'sub_823CA840')
$counts = @{}
foreach ($name in $targets) { $counts[$name] = 0 }
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('armor-enumeration-filters-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Read-only static trace: armor shop enumeration and filter helpers')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Definitions only; runtime state, package loading, text resolution and save safety are not observed.')
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $active = $false
        $current = ''
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $name = $Matches[1]
                if ($targets -contains $name) {
                    $active = $true
                    $current = $name
                    $counts[$name]++
                    $writer.WriteLine("`n=== Definition $name : $($file.Name):$($i + 1) ===")
                }
            }
            if ($active) {
                $writer.WriteLine("$($i + 1): $line")
                if ($line -match '^\}') { $active = $false }
            }
        }
        if ($active) { $writer.WriteLine("WARNING: $current did not end before EOF") }
    }
    $writer.WriteLine("`nFiles scanned: $($files.Count)")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host 'Upload the report. This reads generated code only and does not require starting the game.'

````

## trace-armor-text-lookup.ps1

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir. Run from the game directory."
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourceDir" }
[void](New-Item -ItemType Directory -Path $outputDir -Force)
$output = Join-Path $outputDir ('armor-text-lookup-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$targets = @('sub_8246D740', 'sub_8246D4A8')
$counts = @{}; foreach ($name in $targets) { $counts[$name] = 0 }
$targetDefs = New-Object 'System.Collections.Generic.List[object]'
$candidates = New-Object 'System.Collections.Generic.List[object]'
$maxFunctionLines = 10000
$incomplete = 0
foreach ($file in $files) {
    $lines = [IO.File]::ReadAllLines($file.FullName)
    for ($i = 0; $i -lt $lines.Length; $i++) {
        if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') { continue }
        $name = $Matches[1]
        $start = $i
        $end = $i + 1
        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end - $start) -lt $maxFunctionLines) { $end++ }
        if ($end -ge $lines.Length -or ($end - $start) -ge $maxFunctionLines) {
            $incomplete++
            continue
        }
        $body = $lines[$start..$end] -join "`n"
        $entry = [pscustomobject]@{ Name = $name; File = $file.Name; Start = $start + 1; Lines = $lines[$start..$end]; Score = 0; Reasons = '' }
        if ($targets -contains $name) {
            $counts[$name]++
            $targetDefs.Add($entry)
        } elseif ($body -match '\bsub_8246D8E8\s*\(\s*ctx\s*,\s*base\s*\)\s*;' -and
                  $body -match '//\s*li\s+r6\s*,\s*78\b') {
            $score = 0; $reasons = New-Object 'System.Collections.Generic.List[string]'
            if ($body -match '//\s*oris\s+r\d+\s*,\s*r\d+\s*,\s*3\b') { $score += 4; $reasons.Add('oris-immediate-3') }
            if ($body -match '//\s*lwz\s+r\d+\s*,\s*4\(r3\)') { $score += 2; $reasons.Add('word-at-return-pointer-plus-4') }
            if ($body -match '//\s*oris\s+r\d+\s*,\s*r\d+\s*,\s*2\b') { $score += 1; $reasons.Add('oris-immediate-2') }
            $entry.Score = $score; $entry.Reasons = ($reasons -join ', ')
            $candidates.Add($entry)
        }
        $i = $end
    }
}
$writer = [IO.StreamWriter]::new($output, $false, [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('Read-only armor text and package lookup trace')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Heuristic search: direct sub_8246D8E8 calls and an immediate stride 78 in the same function.')
    $writer.WriteLine('Ranked hints are not proof of armor description, text groups, or runtime behavior. Indirect calls and other coding patterns are missed.')
    $writer.WriteLine("Files scanned: $($files.Count); incomplete or oversized function definitions: $incomplete")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
    $writer.WriteLine("Stride-78 candidate functions: $($candidates.Count); up to 12 included below")
    foreach ($entry in $targetDefs) {
        $writer.WriteLine("`n=== Target $($entry.Name) : $($entry.File):$($entry.Start) ===")
        for ($j = 0; $j -lt $entry.Lines.Count; $j++) { $writer.WriteLine(('{0}: {1}' -f ($entry.Start + $j), $entry.Lines[$j])) }
    }
    foreach ($entry in @($candidates | Sort-Object -Property @{Expression='Score';Descending=$true}, @{Expression='Name';Descending=$false} | Select-Object -First 12)) {
        $writer.WriteLine("`n=== Candidate $($entry.Name) : $($entry.File):$($entry.Start); score=$($entry.Score); hints=$($entry.Reasons) ===")
        for ($j = 0; $j -lt $entry.Lines.Count; $j++) { $writer.WriteLine(('{0}: {1}' -f ($entry.Start + $j), $entry.Lines[$j])) }
    }
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Files scanned: $($files.Count); stride-78 candidates: $($candidates.Count); incomplete definitions: $incomplete"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host 'Read-only source scan. No game or content files were modified.'

````

## trace-boot-accumulator-readers.ps1

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory not found: $SourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-accumulator-readers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))

# Caps bound report size, not scan coverage. Earlier source files can fill a cap.
$limits = @{ Definition = 1; Caller = 80; Direct = 180; Alias = 120 }
$counts = @{ Definition = 0; Caller = 0; Direct = 0; Alias = 0 }
$printed = @{ Definition = 0; Caller = 0; Direct = 0; Alias = 0 }
$functionName = '<outside detected function>'
$inFunction = $false
$unclosed = 0

function Write-Context {
    param([string]$Title, [string[]]$Lines, [int]$At, [int]$Radius, [string]$FileName)
    $lo = [Math]::Max(0, $At - $Radius)
    $hi = [Math]::Min($Lines.Length - 1, $At + $Radius)
    $writer.WriteLine("`n=== $Title $FileName`:$($At + 1) (lines $($lo + 1)-$($hi + 1)) ===")
    for ($k = $lo; $k -le $hi; $k++) {
        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $Lines[$k]))
    }
}

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT ACCUMULATOR READER TRACE')
    $writer.WriteLine('Only this new timestamped report is written. Game files, saves, packages, archives and settings are not modified.')
    $writer.WriteLine('Paths can reveal your Windows username. Generated code is static evidence, not a runtime measurement.')
    $writer.WriteLine('Prior selector-1 branch: argument 5 of sub_8245E2B0 is copied to r28; r11=r28+96; selector branch accesses r11+28 (total +124).')
    $writer.WriteLine('Searches direct PPC comment loads at displacement 124 and nearby +96 alias / +28 load patterns, plus callers of sub_8245DF78.')
    $writer.WriteLine('Same displacement does NOT prove object identity; aliases may be stale or unrelated. Other offsets, indirect/indexed accesses, long-distance aliases, nonstandard comments and dynamic calls can be missed.')
    $writer.WriteLine('Contexts may cross function boundaries. Results are capped per section and ordered by source file; all matching lines are counted.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $functionName = '<outside detected function>'
        $inFunction = $false
        # For an alias, only a matching addi within the current detected function
        # and previous 160 source lines is considered. No register liveness is inferred.
        $aliasAt = @{}
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($inFunction) { $unclosed++ }
                $functionName = $Matches[1]
                $inFunction = $true
                $aliasAt = @{}
                if ($functionName -ieq 'sub_8245DF78') {
                    $counts.Definition++
                    if ($printed.Definition -lt $limits.Definition) {
                        $printed.Definition++
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}') { $end++ }
                        if ($end -ge $lines.Length) { $end = $lines.Length - 1 }
                        $writer.WriteLine("`n=== DISPATCHER DEFINITION $functionName $($file.Name):$($i + 1)-$($end + 1) ===")
                        for ($k = $i; $k -le $end; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
                    }
                }
            }
            if ($line -match '\bsub_8245DF78\s*\(\s*ctx\s*,\s*base\s*\)') {
                $counts.Caller++
                if ($printed.Caller -lt $limits.Caller) {
                    $printed.Caller++
                    Write-Context "DISPATCHER CALL in $functionName" $lines $i 60 $file.Name
                }
            }
            if ($line -match '^\s*//\s+addi\s+(r\d+)\s*,\s*r\d+\s*,\s*(?:96|0x60)\s*$') {
                $aliasAt[$Matches[1].ToLowerInvariant()] = $i
            }
            # PPC comments are matched, not their companion C++ load lines, to avoid duplicates.
            if ($line -match '^\s*//\s+(?:lfs|lfsu|lfd|lfdu|lwz|lwzu|lhz|lha|lbz)\s+[^,]+,\s*(?:124|0x7c)\s*\(\s*r\d+\s*\)') {
                $counts.Direct++
                if ($printed.Direct -lt $limits.Direct) {
                    $printed.Direct++
                    Write-Context "DIRECT +124 LOAD CANDIDATE in $functionName" $lines $i 22 $file.Name
                }
            }
            if ($line -match '^\s*//\s+(?:lfs|lfsu|lfd|lfdu|lwz|lwzu|lhz|lha|lbz)\s+[^,]+,\s*(?:28|0x1c)\s*\(\s*(r\d+)\s*\)') {
                $baseReg = $Matches[1].ToLowerInvariant()
                if ($aliasAt.ContainsKey($baseReg) -and ($i - $aliasAt[$baseReg]) -le 160) {
                    $counts.Alias++
                    if ($printed.Alias -lt $limits.Alias) {
                        $printed.Alias++
                        $radius = [Math]::Max(22, $i - $aliasAt[$baseReg] + 4)
                        Write-Context "POSSIBLE +96/+28 ALIAS in $functionName; addi line $($aliasAt[$baseReg] + 1)" $lines $i $radius $file.Name
                    }
                }
            }
            if ($inFunction -and $line -match '^\}\s*$') {
                $inFunction = $false
                $functionName = '<outside detected function>'
                $aliasAt = @{}
            }
        }
        if ($inFunction) { $unclosed++ }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($kind in @('Definition', 'Caller', 'Direct', 'Alias')) {
        $writer.WriteLine("$kind matches: $($counts[$kind]); printed: $($printed[$kind]); cap: $($limits[$kind])")
        if ($counts[$kind] -gt $limits[$kind]) {
            $writer.WriteLine("WARNING: $kind output capped; later matches were counted but their contexts were not printed.")
        }
    }
    $writer.WriteLine("Possibly incomplete/unclosed detected functions: $unclosed")
    if ($counts.Definition -eq 0) { $writer.WriteLine('WARNING: dispatcher definition not found; verify generated source build and directory.') }
    if ($counts.Caller -eq 0) { $writer.WriteLine('WARNING: no direct dispatcher calls found; indirect calls are not covered.') }
    $writer.WriteLine('Negative results do not rule out consumers. Verify pointer provenance, call arguments and any scaling before drawing conclusions.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Dispatcher definitions: $($counts.Definition); callers: $($counts.Caller); direct +124 loads: $($counts.Direct); possible aliases: $($counts.Alias)"
Write-Host 'Upload the report. Only the Research report was written.'

````

## trace-boot-alternate-buffer.ps1

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)
$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) { throw "Not a directory: $sourcePath" }
$files = @(Get-ChildItem -LiteralPath $sourcePath -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources in $sourcePath" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-alternate-buffer-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$definitions = 0; $calls = 0; $printed = 0; $cap = 30; $radius = 35; $maxLines = 12000
try {
    $writer.WriteLine('READ-ONLY ALTERNATE BOOT EFFECT BUFFER TRACE')
    $writer.WriteLine('Writes only this new report. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Paths may reveal your Windows username. Static code is not runtime evidence.')
    $writer.WriteLine('Extracts sub_8245F690, another caller of sub_8245B008, plus bounded direct caller contexts.')
    $writer.WriteLine('Investigate buffer construction and +28 provenance; similarity of offsets does not prove the same values or behavior.')
    $writer.WriteLine('Caller contexts can cross function boundaries; indirect calls and nonstandard definitions are missed.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($current -ieq 'sub_8245F690') {
                    $definitions++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) { $writer.WriteLine('WARNING: Definition not closed in file.'); $end = $lines.Length - 1 }
                    $last = [Math]::Min($end, $i + $maxLines - 1)
                    $writer.WriteLine("`n=== DEFINITION $current $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($k = $i; $k -le $last; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: Definition capped at $maxLines lines.") }
                }
            }
            if ($line -match '\bsub_8245F690\s*\(\s*ctx\s*,\s*base\s*\)') {
                $calls++
                if ($printed -lt $cap) {
                    $printed++
                    $lo = [Math]::Max(0, $i - $radius); $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                    $writer.WriteLine("`n=== DIRECT CALL in $current $($file.Name):$($i + 1) ===")
                    for ($k = $lo; $k -le $hi; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Definitions: $definitions; direct calls: $calls; contexts printed: $printed; cap: $cap")
    if ($definitions -ne 1) { $writer.WriteLine('WARNING: Expected exactly one definition; verify build and scope.') }
    if ($calls -gt $cap) { $writer.WriteLine('WARNING: Direct-call contexts capped.') }
    $writer.WriteLine('Trace branches and registers manually; buffer identity, virtual target and speed formula remain unproven.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"

````

## trace-boot-buffer-consumer.ps1

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-buffer-consumer-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))

# Limit report growth while clearly reporting skipped lines and caller sites.
$targets = @('sub_8245ABE8', 'sub_8245AD10', 'sub_8245D9A0')
$definitionCounts = @{}
$callCounts = @{}
$callPrinted = @{}
foreach ($target in $targets) {
    $definitionCounts[$target] = 0
    $callCounts[$target] = 0
    $callPrinted[$target] = 0
}
$maxDefinitionLines = 16000
$maxCallsPerTarget = 60
$contextRadius = 45
$incomplete = 0

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT BUFFER CONSUMER TRACE')
    $writer.WriteLine('Only this new timestamped report is written. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Paths can reveal the Windows username. Generated code is static evidence, not runtime measurements.')
    $writer.WriteLine('In sub_8245ABE8, dispatcher argument r9 is stack+80 and the same buffer is passed as r4 to sub_8245AD10.')
    $writer.WriteLine('If the selector-1 path executes, its candidate buffer field is +124 (caller stack+204). Object and movement semantics remain unverified.')
    $writer.WriteLine('Full bounded definitions plus direct caller contexts are included; contexts can cross function boundaries.')
    $writer.WriteLine('Direct calls can miss indirect calls; no pointer liveness, dataflow or runtime behavior is automatically proved.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        $inFunction = $false
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($inFunction) { $incomplete++ }
                $current = $Matches[1]
                $inFunction = $true
                foreach ($target in $targets) {
                    if ($current -ieq $target) {
                        $definitionCounts[$target]++
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                        if ($end -ge $lines.Length) {
                            $writer.WriteLine("WARNING: definition $target in $($file.Name) does not close within this file.")
                            $end = $lines.Length - 1
                        }
                        $lastPrinted = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                        $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                        for ($k = $i; $k -le $lastPrinted; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
                        if ($lastPrinted -lt $end) {
                            $writer.WriteLine("WARNING: Definition truncated after $maxDefinitionLines lines; remaining lines not printed.")
                        }
                    }
                }
            }
            foreach ($target in $targets) {
                $pattern = '\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)'
                if ($line -match $pattern) {
                    $callCounts[$target]++
                    if ($callPrinted[$target] -lt $maxCallsPerTarget) {
                        $callPrinted[$target]++
                        $lo = [Math]::Max(0, $i - $contextRadius)
                        $hi = [Math]::Min($lines.Length - 1, $i + $contextRadius)
                        $writer.WriteLine("`n=== DIRECT CALL to $target in $current $($file.Name):$($i + 1) (lines $($lo + 1)-$($hi + 1)) ===")
                        for ($k = $lo; $k -le $hi; $k++) {
                            $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                        }
                    }
                }
            }
            if ($inFunction -and $line -match '^\}\s*$') {
                $current = '<outside detected function>'
                $inFunction = $false
            }
        }
        if ($inFunction) { $incomplete++ }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("$target definitions: $($definitionCounts[$target]); direct calls: $($callCounts[$target]); caller contexts printed: $($callPrinted[$target])")
        if ($definitionCounts[$target] -ne 1) { $writer.WriteLine("WARNING: Expected one definition for $target; verify source layout/build.") }
        if ($callCounts[$target] -gt $maxCallsPerTarget) { $writer.WriteLine("WARNING: Caller contexts capped for $target.") }
    }
    $writer.WriteLine("Possibly incomplete/unclosed detected functions: $incomplete")
    $writer.WriteLine('Follow buffer provenance and arithmetic manually; matches and negative results do not establish movement semantics.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## trace-boot-dll-readers.ps1

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) {
    throw "Generated source directory is not a folder: $root"
}
$modules = @(Get-ChildItem -LiteralPath $root -Directory | Where-Object { $_.Name -like 'dll_*' } | Sort-Object Name)
if ($modules.Count -eq 0) { throw "No dll_* module directories found in: $root" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-dll-readers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)

try {
    $writer.WriteLine('READ-ONLY GENERATED DLL MODULE BOOT READER SEARCH')
    $writer.WriteLine('Writes only this timestamped Research report. No game files, saves, mods, packages or settings are modified.')
    $writer.WriteLine('Paths may reveal the Windows username. Static heuristic only; no runtime observation or vtable identity is established.')
    $writer.WriteLine('Search scope: numbered harmonyrecomp_recomp.N.cpp files directly within generated/dll_* folders, not default or arbitrary nested files.')
    $writer.WriteLine('Finds PPC lfs/lfsu loads at +28 from r4 or registers copied from r4 at any point in the function.')
    $writer.WriteLine('Aliases are never invalidated: register reuse, branches and calls can make them stale. Indexed, interprocedural, integer, and other float access forms are missed.')
    $writer.WriteLine('Earlier virtual calls might modify the buffer. The actual module, virtual target, candidate row and speed formula remain unverified.')
    $writer.WriteLine("Generated root: $root")
    $writer.WriteLine("DLL module directories: $($modules.Count)")
    $writer.WriteLine("`n=== MODULE INVENTORY ===")
    foreach ($module in $modules) { $writer.WriteLine($module.Name) }

    $results = [Collections.Generic.List[object]]::new()
    $fileCount = 0
    $functionCount = 0
    $perModule = @{}
    foreach ($module in $modules) {
        $files = @(Get-ChildItem -LiteralPath $module.FullName -File -Filter 'harmonyrecomp_recomp.*.cpp' |
            Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
        foreach ($file in $files) {
            $fileCount++
            $lines = [IO.File]::ReadAllLines($file.FullName)
            $function = $null
            $aliases = @{}
            $functionStart = 0
            for ($i = 0; $i -lt $lines.Length; $i++) {
                $line = $lines[$i]
                if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                    $function = $Matches[1]
                    $functionStart = $i
                    $functionCount++
                    $aliases = @{ r4 = $true }
                }
                if ($null -ne $function) {
                    if ($line -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') {
                        $aliases[$Matches[1]] = $true
                    }
                    if ($line -match '^\s*//\s*lfsu?\s+f\d+,\s*28\((r\d+)\)\s*$') {
                        $reg = $Matches[1]
                        if ($aliases.ContainsKey($reg)) {
                            if (-not $perModule.ContainsKey($module.Name)) { $perModule[$module.Name] = 0 }
                            $perModule[$module.Name]++
                            $results.Add([pscustomobject]@{
                                Module = $module.Name; File = $file.FullName; Name = $file.Name
                                Function = $function; Start = $functionStart; Index = $i; Register = $reg
                                Instruction = $line.Trim()
                            })
                        }
                    }
                    if ($line -match '^\}\s*$') { $function = $null }
                }
            }
        }
    }
    $writer.WriteLine("`n=== TOTALS BY MATCHING MODULE ===")
    $writer.WriteLine("Numbered files: $fileCount; detected functions: $functionCount; matching load instructions: $($results.Count)")
    foreach ($key in @($perModule.Keys | Sort-Object)) { $writer.WriteLine(('{0}: {1}' -f $key, $perModule[$key])) }
    if ($results.Count -eq 0) { $writer.WriteLine('No matches with this narrow heuristic; this is not proof that DLL modules do not read the field.') }

    $cap = 150
    $shown = 0
    $writer.WriteLine("`n=== CANDIDATE LOAD CONTEXTS (first $cap in module/file order; not ranked) ===")
    $cachedFile = ''
    $cachedLines = @()
    foreach ($result in $results) {
        if ($shown -ge $cap) { break }
        if ($cachedFile -ne $result.File) {
            $cachedFile = $result.File
            $cachedLines = [IO.File]::ReadAllLines($cachedFile)
        }
        $shown++
        $writer.WriteLine("`n--- $($result.Module)/$($result.Name):$($result.Index + 1) function=$($result.Function) entry=$($result.Start + 1) alias=$($result.Register) ---")
        $lo = [Math]::Max($result.Start, $result.Index - 12)
        $hi = [Math]::Min($cachedLines.Length - 1, $result.Index + 16)
        for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $cachedLines[$j])) }
    }
    $writer.WriteLine("`nContexts printed: $shown of $($results.Count).")
    if ($results.Count -gt $cap) { $writer.WriteLine('WARNING: Candidate contexts were capped; earlier file order does not imply higher confidence.') }

    $writer.WriteLine("`n=== REGISTRY / EXPORT CLUES ===")
    $registry = Join-Path $root 'default\module_registry.cpp'
    if (Test-Path -LiteralPath $registry -PathType Leaf) {
        $lines = [IO.File]::ReadAllLines($registry)
        $writer.WriteLine("default/module_registry.cpp: $($lines.Length) lines; first 180 lines follow")
        $end = [Math]::Min($lines.Length, 180)
        for ($i = 0; $i -lt $end; $i++) { $writer.WriteLine(('{0}: {1}' -f ($i + 1), $lines[$i])) }
        if ($lines.Length -gt $end) { $writer.WriteLine('WARNING: Registry listing capped at 180 lines.') }
    } else { $writer.WriteLine('default/module_registry.cpp not found.') }
    $writer.WriteLine('Module-specific export/ordinal text matches in init and register files, first 100 lines total:')
    $clueCount = 0
    $clueShown = 0
    foreach ($module in $modules) {
        foreach ($name in @('harmonyrecomp_init.cpp', 'harmonyrecomp_register.cpp')) {
            $path = Join-Path $module.FullName $name
            if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { continue }
            $lines = [IO.File]::ReadAllLines($path)
            for ($i = 0; $i -lt $lines.Length; $i++) {
                if ($lines[$i] -match '(?i)export|ordinal|XexGetProcedureAddress') {
                    $clueCount++
                    if ($clueShown -lt 100) {
                        $writer.WriteLine(('{0}/{1}:{2}: {3}' -f $module.Name, $name, ($i + 1), $lines[$i]))
                        $clueShown++
                    }
                }
            }
        }
    }
    $writer.WriteLine("Registration clue lines: $clueCount; printed: $clueShown; cap: 100.")
    if ($clueCount -gt $clueShown) { $writer.WriteLine('WARNING: Registration clue lines capped.') }
    $writer.WriteLine('Absence of matching text does not prove export data is absent. Inspect implementations and module mapping separately.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## trace-boot-effect-selector.ps1

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)
$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory not found: $SourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourcePath" }
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-effect-selector-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$definitions = 0
$callSites = 0
$printedSites = 0
$siteLimit = 100
$oversized = 0
try {
    $writer.WriteLine('READ-ONLY ARMOR EFFECT SELECTOR AND CALLER TRACE')
    $writer.WriteLine('Only this report is written. Game files, saves, archives, packages and settings are not modified.')
    $writer.WriteLine('Source paths can reveal your Windows username. This is static analysis, not runtime evidence.')
    $writer.WriteLine('Extracts selector helper sub_8246E5F0 and +/-30 lines around direct calls to sub_8245E2B0.')
    $writer.WriteLine('The 78-byte lookup, effect selector, accumulator field and movement semantics still require verification.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') { continue }
            $name = $Matches[1]
            $start = $i
            $end = $i + 1
            while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end - $start) -lt 20000) { $end++ }
            if ($end -ge $lines.Length -or ($end - $start) -ge 20000) {
                $oversized++
                continue
            }
            if ($name -ieq 'sub_8246E5F0') {
                $definitions++
                $writer.WriteLine("`n=== SELECTOR DEFINITION $name $($file.Name):$($start + 1)-$($end + 1) ===")
                for ($j = $start; $j -le $end; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
            }
            for ($j = $start; $j -le $end; $j++) {
                if ($lines[$j] -notmatch '\bsub_8245E2B0\s*\(\s*ctx\s*,\s*base\s*\)') { continue }
                $callSites++
                if ($printedSites -ge $siteLimit) { continue }
                $printedSites++
                $lo = [Math]::Max($start, $j - 30)
                $hi = [Math]::Min($end, $j + 30)
                $writer.WriteLine("`n=== ACCUMULATOR CALL $name $($file.Name):$($j + 1) (context $($lo + 1)-$($hi + 1)) ===")
                for ($k = $lo; $k -le $hi; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
            }
            $i = $end
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Selector definitions found: $definitions")
    $writer.WriteLine("Direct accumulator call sites: $callSites; printed: $printedSites; cap: $siteLimit")
    $writer.WriteLine("Incomplete or oversized function scans: $oversized")
    if ($definitions -eq 0) { $writer.WriteLine('WARNING: selector definition not found; check the source build and directory.') }
    if ($callSites -eq 0) { $writer.WriteLine('WARNING: no direct callers found; indirect calls or other forms are not covered.') }
    if ($callSites -gt $siteLimit) { $writer.WriteLine('WARNING: caller output capped; not all caller contexts are included.') }
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host "Selector definitions: $definitions; caller sites: $callSites; printed: $printedSites; incomplete/oversized: $oversized"
Write-Host 'Upload the report. Only the Research report was written.'

````

## trace-boot-effect-subbuffer.ps1

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-effect-subbuffer-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$target = 'sub_8245B008'
$definitionCount = 0
$callCount = 0
$printed = 0
$incomplete = 0
$maxDefinitionLines = 16000
$maxCallContexts = 40
$radius = 35

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT SUB-BUFFER CONSUMER TRACE')
    $writer.WriteLine('Only this new timestamped report is written. No game files, saves, packages, archives or settings are modified.')
    $writer.WriteLine('Source paths can reveal your Windows username. This is static analysis, not runtime evidence.')
    $writer.WriteLine('In sub_8245AD10, r31 is the input buffer and r4=r31+96 when calling sub_8245B008.')
    $writer.WriteLine('If prior buffer provenance and selector-1 path hold, the candidate field is input r4+28 to sub_8245B008.')
    $writer.WriteLine('Extracts a bounded full definition and bounded direct caller contexts; contexts can cross function boundaries.')
    $writer.WriteLine('Direct calls may miss indirect calls. No automatic alias, branch reachability, movement or runtime verification is performed.')
    $writer.WriteLine("Source directory: $sourcePath")
    $writer.WriteLine("Numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        $inFunction = $false
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($inFunction) { $incomplete++ }
                $current = $Matches[1]
                $inFunction = $true
                if ($current -ieq $target) {
                    $definitionCount++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $writer.WriteLine("WARNING: Definition in $($file.Name) did not close in this file.")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                    $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($k = $i; $k -le $last; $k++) {
                        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                    }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: Definition truncated after $maxDefinitionLines lines.") }
                }
            }
            if ($line -match '\bsub_8245B008\s*\(\s*ctx\s*,\s*base\s*\)') {
                $callCount++
                if ($printed -lt $maxCallContexts) {
                    $printed++
                    $lo = [Math]::Max(0, $i - $radius)
                    $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                    $writer.WriteLine("`n=== DIRECT CALL in $current $($file.Name):$($i + 1) (lines $($lo + 1)-$($hi + 1)) ===")
                    for ($k = $lo; $k -le $hi; $k++) {
                        $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k]))
                    }
                }
            }
            if ($inFunction -and $line -match '^\}\s*$') {
                $current = '<outside detected function>'
                $inFunction = $false
            }
        }
        if ($inFunction) { $incomplete++ }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Definitions: $definitionCount; direct calls: $callCount; contexts printed: $printed; cap: $maxCallContexts")
    if ($definitionCount -ne 1) { $writer.WriteLine('WARNING: Expected one definition; verify source layout/build.') }
    if ($callCount -gt $maxCallContexts) { $writer.WriteLine('WARNING: Caller contexts were capped.') }
    $writer.WriteLine("Possibly incomplete/unclosed detected functions: $incomplete")
    $writer.WriteLine('Trace all registers and branches manually; this report does not establish speed or a multiplier.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## trace-boot-object-factory.ps1

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-object-factory-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new(
    [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read),
    [Text.UTF8Encoding]::new($false)
)
$targets = @('sub_824457B8', 'sub_82656568')
$definitions = @{}
$calls = @{}
$shown = @{}
foreach ($target in $targets) { $definitions[$target] = 0; $calls[$target] = 0; $shown[$target] = 0 }
$maxDefinitionLines = 8000
$maxContextsPerTarget = 12
$radius = 30

try {
    $writer.WriteLine('READ-ONLY BOOT OBJECT FACTORY TRACE')
    $writer.WriteLine('Only this timestamped Research report is written. Game files, saves, packages, archives and settings are not modified.')
    $writer.WriteLine('Source paths can reveal your Windows username. Generated code is static evidence, not runtime observation.')
    $writer.WriteLine('Prior scan: sub_824457B8 stores an indirect-call result at r31+2340 after calling sub_82656568.')
    $writer.WriteLine('Same field offset does not prove object identity. The factory result, vtable slot +332 and movement behavior remain unresolved.')
    $writer.WriteLine('Full definitions are bounded; direct caller contexts may cross function boundaries. Indirect calls and nonstandard source forms may be missed.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                foreach ($target in $targets) {
                    if ($current -ieq $target) {
                        $definitions[$target]++
                        $end = $i + 1
                        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                        if ($end -ge $lines.Length) {
                            $writer.WriteLine("WARNING: $target definition does not close in $($file.Name).")
                            $end = $lines.Length - 1
                        }
                        $last = [Math]::Min($end, $i + $maxDefinitionLines - 1)
                        $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                        for ($j = $i; $j -le $last; $j++) {
                            $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                        }
                        if ($last -lt $end) { $writer.WriteLine("WARNING: Definition capped at $maxDefinitionLines lines.") }
                    }
                }
            }
            foreach ($target in $targets) {
                if ($line -match ('\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)')) {
                    $calls[$target]++
                    if ($shown[$target] -lt $maxContextsPerTarget) {
                        $shown[$target]++
                        $lo = [Math]::Max(0, $i - $radius)
                        $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                        $writer.WriteLine("`n=== DIRECT CALL $target in $current $($file.Name):$($i + 1) ===")
                        for ($j = $lo; $j -le $hi; $j++) {
                            $writer.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j]))
                        }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine("${target}: definitions=$($definitions[$target]); direct calls=$($calls[$target]); contexts printed=$($shown[$target]); cap=$maxContextsPerTarget")
        if ($definitions[$target] -ne 1) { $writer.WriteLine('WARNING: Expected one definition; verify source layout and build.') }
        if ($calls[$target] -gt $maxContextsPerTarget) { $writer.WriteLine('WARNING: Direct caller contexts were capped.') }
    }
    $writer.WriteLine('Trace registers and branches manually. This report alone does not prove the vtable target or any speed formula.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## trace-boot-player-readers.ps1

````powershell
param(
    [string]$GeneratedDir = '.\.setup\package\src\generated'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $GeneratedDir).ProviderPath
if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Not a directory: $root" }
$names = @('dllalucard', 'dllaxearmor', 'dllcharlotte', 'dlljonathan', 'dllshanoa', 'dllsoma', 'dllsimon', 'dllfuma', 'dlljulius', 'dllrichter', 'dllmaria', 'dllyoko', 'dllnathan')
$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-player-readers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$writer = [IO.StreamWriter]::new([IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read), [Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY PLAYER MODULE BOOT READER SEARCH')
    $writer.WriteLine('Writes only this new Research report; no game files, saves, mods, packages, archives or settings are modified.')
    $writer.WriteLine('Paths may reveal a Windows username. This is static heuristic evidence, not runtime verification.')
    $writer.WriteLine('Scope: explicitly named player directories directly under generated; numbered harmonyrecomp_recomp.N.cpp files only.')
    $writer.WriteLine('Searches PPC lfs, lfsu and lwz at +28 from r4 or a register previously copied from r4 via mr in the same function.')
    $writer.WriteLine('Aliases are not invalidated: register reuse, calls and branches can produce false positives. Indexed access, other instructions and interprocedural aliases can be missed.')
    $writer.WriteLine('A +28 read, even a float read, does not establish object type, vtable target, pointer identity, movement or speed formula. Earlier virtual calls might modify the buffer.')
    $writer.WriteLine("Generated root: $root")
    $writer.WriteLine('Requested modules: ' + ($names -join ', '))
    $totalFiles = 0
    $totalFunctions = 0
    $totalHits = 0
    $totalPrinted = 0
    $modulesFound = 0
    foreach ($name in $names) {
        $dir = Join-Path $root $name
        $writer.WriteLine("`n=== MODULE $name ===")
        if (-not (Test-Path -LiteralPath $dir -PathType Container)) {
            $writer.WriteLine('Directory missing; not scanned. Dynamic mod modules may not be represented here.')
            continue
        }
        $modulesFound++
        $files = @(Get-ChildItem -LiteralPath $dir -File -Filter 'harmonyrecomp_recomp.*.cpp' | Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
        $hits = [Collections.Generic.List[object]]::new()
        $functions = 0
        foreach ($file in $files) {
            $totalFiles++
            $lines = [IO.File]::ReadAllLines($file.FullName)
            $function = $null
            $aliases = @{}
            $start = 0
            for ($i = 0; $i -lt $lines.Length; $i++) {
                $line = $lines[$i]
                if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                    $function = $Matches[1]
                    $start = $i
                    $aliases = @{ r4 = $true }
                    $functions++
                }
                if ($null -eq $function) { continue }
                if ($line -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') { $aliases[$Matches[1]] = $true }
                if ($line -match '^\s*//\s*(lfsu?|lwz)\s+(?:f|r)\d+,\s*28\((r\d+)\)\s*$') {
                    $op = $Matches[1]
                    $reg = $Matches[2]
                    if ($aliases.ContainsKey($reg)) {
                        $hits.Add([pscustomobject]@{ File = $file.FullName; FileName = $file.Name; Function = $function; Start = $start; Index = $i; Register = $reg; Op = $op; Instruction = $line.Trim() })
                    }
                }
                if ($line -match '^\}\s*$') { $function = $null }
            }
        }
        $totalFunctions += $functions
        $totalHits += $hits.Count
        $writer.WriteLine("Numbered files: $($files.Count); detected functions: $functions; candidate load instructions: $($hits.Count)")
        $writer.WriteLine('All candidate summaries, in file order (up to 500):')
        $summaryCount = 0
        foreach ($hit in $hits) {
            if ($summaryCount -ge 500) { break }
            $writer.WriteLine(('{0}:{1} {2} entry={3} alias={4} {5}' -f $hit.FileName, ($hit.Index + 1), $hit.Function, ($hit.Start + 1), $hit.Register, $hit.Instruction))
            $summaryCount++
        }
        if ($hits.Count -gt $summaryCount) { $writer.WriteLine("WARNING: Summary capped at $summaryCount of $($hits.Count) hits.") }
        $writer.WriteLine('Candidate contexts, first 30 float loads per module followed by first 10 word loads (file order, not ranked):')
        $selected = @(@($hits | Where-Object { $_.Op -ne 'lwz' } | Select-Object -First 30) + @($hits | Where-Object { $_.Op -eq 'lwz' } | Select-Object -First 10))
        $cache = ''
        $contextLines = @()
        foreach ($hit in $selected) {
            if ($cache -ne $hit.File) { $cache = $hit.File; $contextLines = [IO.File]::ReadAllLines($cache) }
            $writer.WriteLine("`n--- $name/$($hit.FileName):$($hit.Index + 1) $($hit.Function) ---")
            $lo = [Math]::Max($hit.Start, $hit.Index - 20)
            $hi = [Math]::Min($contextLines.Length - 1, $hit.Index + 25)
            for ($j = $lo; $j -le $hi; $j++) { $writer.WriteLine(('{0}: {1}' -f ($j + 1), $contextLines[$j])) }
            $totalPrinted++
        }
        if ($hits.Count -gt $selected.Count) { $writer.WriteLine("WARNING: Contexts limited: $($selected.Count) of $($hits.Count) hits shown in this module.") }
    }
    $writer.WriteLine("`n=== TOTALS ===")
    $writer.WriteLine("Modules present: $modulesFound of $($names.Count); numbered files: $totalFiles; detected functions: $totalFunctions; candidate instructions: $totalHits; contexts printed: $totalPrinted")
    if ($totalFiles -eq 0) { $writer.WriteLine('WARNING: No numbered source files scanned; negative results are not meaningful.') }
    $writer.WriteLine('No automatic vtable or module-to-object mapping performed. Missing or patched modules remain unverified.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## trace-boot-record-110.ps1

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) { throw "Not a directory: $sourcePath" }
$files = @(Get-ChildItem -LiteralPath $sourcePath -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated sources in $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-record-110-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$targets = @('sub_82479998', 'sub_8245CD58')
$definitionCounts = @{}; $callCounts = @{}; $printedCounts = @{}
foreach ($target in $targets) { $definitionCounts[$target] = 0; $callCounts[$target] = 0; $printedCounts[$target] = 0 }
$definitionCap = 15000; $callerCap = 12; $radius = 30
try {
    $writer.WriteLine('READ-ONLY ALTERNATE BUFFER RECORD-110 TRACE')
    $writer.WriteLine('Writes only this report. No game files, saves, packages or settings are modified.')
    $writer.WriteLine('Paths may reveal your Windows username. Static generated code is not runtime evidence.')
    $writer.WriteLine('Extracts the direct caller of sub_8245F690 and the object lookup helper used at its record-110 call site.')
    $writer.WriteLine('Also prints bounded direct-caller contexts for both functions; indirect calls are not detected.')
    $writer.WriteLine('Record type 110, pointer identity, virtual targets and speed semantics are not established.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                $current = $Matches[1]
                if ($current -in $targets) {
                    $target = $current
                    $definitionCounts[$target]++
                    $end = $i + 1
                    while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}\s*$') { $end++ }
                    if ($end -ge $lines.Length) {
                        $writer.WriteLine("WARNING: $target definition not closed in $($file.Name).")
                        $end = $lines.Length - 1
                    }
                    $last = [Math]::Min($end, $i + $definitionCap - 1)
                    $writer.WriteLine("`n=== DEFINITION $target $($file.Name):$($i + 1)-$($end + 1) ===")
                    for ($k = $i; $k -le $last; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                    if ($last -lt $end) { $writer.WriteLine("WARNING: Definition capped at $definitionCap lines.") }
                }
            }
            foreach ($target in $targets) {
                $pattern = '\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)'
                if ($line -match $pattern) {
                    $callCounts[$target]++
                    if ($printedCounts[$target] -lt $callerCap) {
                        $printedCounts[$target]++
                        $lo = [Math]::Max(0, $i - $radius); $hi = [Math]::Min($lines.Length - 1, $i + $radius)
                        $writer.WriteLine("`n=== DIRECT CALL $target in $current $($file.Name):$($i + 1) ===")
                        for ($k = $lo; $k -le $hi; $k++) { $writer.WriteLine(('{0}: {1}' -f ($k + 1), $lines[$k])) }
                    }
                }
            }
            if ($line -match '^\}\s*$') { $current = '<outside detected function>' }
        }
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    foreach ($target in $targets) {
        $writer.WriteLine(('{0}: definitions={1}; direct calls={2}; contexts printed={3}; cap={4}' -f $target, $definitionCounts[$target], $callCounts[$target], $printedCounts[$target], $callerCap))
        if ($definitionCounts[$target] -ne 1) { $writer.WriteLine('WARNING: Expected exactly one definition; verify source scope and build.') }
        if ($callCounts[$target] -gt $callerCap) { $writer.WriteLine('WARNING: Direct-call contexts capped.') }
    }
    $writer.WriteLine('Caller contexts can cross function boundaries. Indirect calls and nonstandard definitions are missed.')
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host 'Please upload the report. No game files or saves were modified.'

````

## trace-boot-speed-word.ps1

````powershell
param(
    [string]$GuardFile = '.\assets\data\player\guardset.dat',
    [string]$DlcRoot = '.\.setup\package\src\assets\dlc',
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$outDir = Join-Path $root 'Research'
$expectedHash = 'E00BA6C3EC5CAA1380858296BE9E2BAA33A43014D3D1D1A98611DF8D6C6A9050'
function U16([byte[]]$b, [int]$p) { return ([int]$b[$p] * 256 + [int]$b[$p + 1]) }
function U32([byte[]]$b, [int]$p) {
    return [uint32](([uint64]$b[$p] * 16777216) + ([uint64]$b[$p + 1] * 65536) + ([uint64]$b[$p + 2] * 256) + $b[$p + 3])
}
$base = (Resolve-Path -LiteralPath $GuardFile).ProviderPath
if (-not (Test-Path -LiteralPath $base -PathType Leaf)) { throw 'Base guard file not found.' }
$hash = (Get-FileHash -LiteralPath $base -Algorithm SHA256).Hash
$inputs = [System.Collections.Generic.List[object]]::new()
$inputs.Add([pscustomobject]@{ Kind='BASE'; Path=$base })
$enumErrors = @()
if (Test-Path -LiteralPath $DlcRoot -PathType Container) {
    $dlc = @(Get-ChildItem -LiteralPath $DlcRoot -Filter 'guardset_dlc*.dat' -File -Recurse -ErrorAction SilentlyContinue -ErrorVariable +enumErrors | Sort-Object FullName)
    foreach ($f in $dlc) { $inputs.Add([pscustomobject]@{ Kind='DLC'; Path=$f.FullName }) }
} else { $dlc = @() }
$rows = [System.Collections.Generic.List[object]]::new()
$diagnostics = [System.Collections.Generic.List[string]]::new()
foreach ($inputFile in $inputs) {
    try {
        $f = Get-Item -LiteralPath $inputFile.Path
        if ($f.Length -lt 20 -or $f.Length -gt 1048576) { throw 'Unexpected file size' }
        [byte[]]$b = [IO.File]::ReadAllBytes($inputFile.Path)
        if ([Text.Encoding]::ASCII.GetString($b,0,4) -ne 'GURD') { throw 'Not a GURD file' }
        $version = U32 $b 4; $count = U32 $b 8; $first = U32 $b 12
        if ($version -ne 1 -or $count -gt 10000 -or (20 + [uint64]$count * 78) -ne $b.Length) { throw 'Unexpected layout' }
        $diagnostics.Add(('{0}: {1} first={2} count={3} SHA256={4}' -f $inputFile.Kind,$inputFile.Path,$first,$count,(Get-FileHash -LiteralPath $inputFile.Path -Algorithm SHA256).Hash))
        for ($i=0; $i -lt $count; $i++) {
            $p = 20 + $i * 78
            $v = U16 $b ($p + 44)
            if ($v -in @(20,40,50,60,100)) {
                $rows.Add([pscustomobject]@{ Source=$inputFile.Kind; Path=$inputFile.Path; Index=([uint64]$first+$i); Ordinal=$i; Offset=$p; Category=(U16 $b ($p+12)); Value=$v; Word46=(U16 $b ($p+46)); Word48=(U16 $b ($p+48)); Word50=(U16 $b ($p+50)); Word52=(U16 $b ($p+52)); Word54=(U16 $b ($p+54)); Word56=(U16 $b ($p+56)); Word58=(U16 $b ($p+58)); Word60=(U16 $b ($p+60)); Hex=(($b[$p..($p+77)] | ForEach-Object { $_.ToString('X2') }) -join ' ') })
            }
        }
    } catch {
        $diagnostics.Add(('ERROR {0}: {1}' -f $inputFile.Path,$_.Exception.Message))
        if ($inputFile.Kind -eq 'BASE') { throw }
    }
}
$srcFiles = @()
if (Test-Path -LiteralPath $SourceDir -PathType Container) {
    $srcFiles = @(Get-ChildItem -LiteralPath $SourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File | Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } | Sort-Object Name)
}
$candidates = [System.Collections.Generic.List[object]]::new()
$incomplete = 0; $totalFunctions = 0
foreach ($file in $srcFiles) {
    $lines = [IO.File]::ReadAllLines($file.FullName)
    for ($i=0; $i -lt $lines.Length; $i++) {
        if ($lines[$i] -notmatch '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') { continue }
        $name = $Matches[1]; $start = $i; $end = $i+1; $totalFunctions++
        while ($end -lt $lines.Length -and $lines[$end] -notmatch '^\}' -and ($end-$start) -lt 10000) { $end++ }
        if ($end -ge $lines.Length -or ($end-$start) -ge 10000) { $incomplete++; continue }
        $body = $lines[$start..$end] -join "`n"
        # Heuristic only: absolute loads and different pointer representations can be unrelated or missed.
        $load = [regex]::Matches($body, '(?im)^\s*//\s*(?:lhz|lha|lwz)\s+r\d+\s*,\s*(?:44|0x2c)\s*\(r\d+\)')
        if ($load.Count -gt 0) {
            $helper = $body -match '\bsub_8246D8E8\s*\(\s*ctx\s*,\s*base\s*\)'
            $stride = $body -match '(?im)//\s*li\s+r\d+\s*,\s*78\b'
            if ($helper -or $stride) {
                $score = 0; if ($helper) { $score += 2 }; if ($stride) { $score++ }
                $candidates.Add([pscustomobject]@{ Name=$name; File=$file.Name; Start=($start+1); End=($end+1); Score=$score; Helper=$helper; Stride=$stride; Lines=$lines[$start..$end] })
            }
        }
        $i=$end
    }
}
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-speed-word-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write)
$writer = [IO.StreamWriter]::new($stream,[Text.UTF8Encoding]::new($false))
try {
    $writer.WriteLine('READ-ONLY BOOT SPEED-WORD HYPOTHESIS REPORT')
    $writer.WriteLine('No game files, saves, archives, packages or mod settings are modified. Paths may reveal the Windows username.')
    $writer.WriteLine(('Base matches recorded clean SHA256: {0}' -f ($hash -eq $expectedHash)))
    $writer.WriteLine('Candidate +44 is a 16-bit big-endian word under the 20-byte runtime-row interpretation. It is NOT a proven speed field.')
    $writer.WriteLine('Values 20,40,50,60,100 are hypotheses from reported percentage increases, not verified multipliers. Names, IDs, stat labels and meaning of category are not established by this scan.')
    $writer.WriteLine('Nonmatching items, other encodings, mod packages and archives are not covered. Correlation is not proof; other effects may share values.')
    $writer.WriteLine("`n=== INPUTS ===")
    foreach ($line in $diagnostics) { $writer.WriteLine($line) }
    foreach ($err in $enumErrors) { $writer.WriteLine(('DLC enumeration error: {0}' -f $err)) }
    if ($dlc.Count -eq 0) { $writer.WriteLine('WARNING: no DLC tables found') }
    $writer.WriteLine("`n=== ROWS WITH CANDIDATE WORD 20/40/50/60/100 ===")
    foreach ($r in ($rows | Sort-Object Value,Index,Path)) {
        $writer.WriteLine(('+44={0} {1} index?={2} ordinal={3} file+0x{4:X} category=0x{5:X4} source={6}' -f $r.Value,$r.Source,$r.Index,$r.Ordinal,$r.Offset,$r.Category,$r.Path))
        $writer.WriteLine(('  raw words +46..+60: {0},{1},{2},{3},{4},{5},{6},{7}' -f $r.Word46,$r.Word48,$r.Word50,$r.Word52,$r.Word54,$r.Word56,$r.Word58,$r.Word60))
        $writer.WriteLine(('  {0}' -f $r.Hex))
    }
    $writer.WriteLine("`n=== GENERATED CODE HEURISTIC ===")
    $writer.WriteLine(('Source files: {0}; functions seen: {1}; incomplete or oversized: {2}; candidate functions: {3}' -f $srcFiles.Count,$totalFunctions,$incomplete,$candidates.Count))
    $writer.WriteLine('Search: a PPC lhz/lha/lwz at decimal displacement 44 (or 0x2c), plus direct armor lookup helper OR immediate stride 78 in same function. Includes false positives and misses indirect, indexed and differently expressed accesses. Row offset and pointer origin may differ.')
    if ($srcFiles.Count -eq 0) { $writer.WriteLine('WARNING: No numbered generated source files found; code search not performed.') }
    foreach ($c in ($candidates | Sort-Object -Property @{Expression='Score';Descending=$true},Name | Select-Object -First 30)) {
        $writer.WriteLine(('=== {0} {1}:{2}-{3} score={4} helper={5} stride={6} ===' -f $c.Name,$c.File,$c.Start,$c.End,$c.Score,$c.Helper,$c.Stride))
        for ($j=0; $j -lt $c.Lines.Count; $j++) { $writer.WriteLine(('{0}: {1}' -f ($c.Start+$j),$c.Lines[$j])) }
    }
    if ($candidates.Count -gt 30) { $writer.WriteLine('WARNING: candidate output capped at 30; count above includes all matches.') }
} finally { $writer.Dispose() }
Write-Host "Report saved: $output"
Write-Host "Matching rows: $($rows.Count); generated source files: $($srcFiles.Count); code candidates: $($candidates.Count)"
Write-Host 'Upload the report. Only the Research report was written.'

````

## trace-boot-vtable-candidates.ps1

````powershell
param(
    [string]$SourceDir = '.\.setup\package\src\generated\default'
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceDir).ProviderPath
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Generated source directory is not a folder: $sourcePath"
}
$files = @(Get-ChildItem -LiteralPath $sourcePath -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' } |
    Sort-Object Name)
if ($files.Count -eq 0) { throw "No numbered generated source files found: $sourcePath" }

$outDir = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('boot-vtable-candidates-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
$writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
$candidates = [System.Collections.Generic.List[object]]::new()
$stores = [System.Collections.Generic.List[object]]::new()
$slotCalls = [System.Collections.Generic.List[object]]::new()
$functionCount = 0
$unclosed = 0
$maxRanked = 300
$maxDefinitions = 15
$maxDefinitionLines = 1800
$maxContexts = 20
$radius = 18

function Add-Context {
    param($List, [string[]]$Lines, [int]$Index, [string]$FileName, [string]$FunctionName)
    $lo = [Math]::Max(0, $Index - $radius)
    $hi = [Math]::Min($Lines.Length - 1, $Index + $radius)
    $context = [System.Collections.Generic.List[string]]::new()
    for ($j = $lo; $j -le $hi; $j++) {
        $context.Add(('{0}: {1}' -f ($j + 1), $Lines[$j]))
    }
    $List.Add([pscustomobject]@{
        File = $FileName; Function = $FunctionName; Line = $Index + 1
        Text = ($context -join "`n")
    })
}

function Inspect-Function {
    param([string[]]$Lines, [int]$Start, [int]$End, [string]$Name, [string]$FileName)
    # Heuristic only: aliases can be overwritten or created late. No liveness analysis.
    $aliases = @{'r4' = $true}
    for ($j = $Start; $j -le $End; $j++) {
        if ($Lines[$j] -match '^\s*//\s*mr\s+(r\d+),\s*r4\s*$') {
            $aliases[$Matches[1].ToLowerInvariant()] = $true
        }
    }
    $loads = [System.Collections.Generic.List[string]]::new()
    $offsets = @{}
    $direct = $false
    for ($j = $Start; $j -le $End; $j++) {
        if ($Lines[$j] -match '^\s*//\s*(lfs|lfd|lwz|lha|lhz|lbz)\s+[^,]+,\s*(0|4|8|12|16|20|24|28)\((r\d+)\)') {
            $displacement = [int]$Matches[2]
            $base = $Matches[3].ToLowerInvariant()
            if ($aliases.ContainsKey($base)) {
                $offsets[$displacement] = $true
                $loads.Add(('{0}: {1}' -f ($j + 1), $Lines[$j].Trim()))
                if ($displacement -eq 28 -and $base -eq 'r4') { $direct = $true }
            }
        }
    }
    if (-not $offsets.ContainsKey(28)) { return }
    # More neighboring offsets are useful for ranking, but do not prove type identity.
    $score = $offsets.Count * 10
    if ($direct) { $score += 5 }
    $last = [Math]::Min($End, $Start + $maxDefinitionLines - 1)
    $body = [System.Collections.Generic.List[string]]::new()
    for ($j = $Start; $j -le $last; $j++) {
        $body.Add(('{0}: {1}' -f ($j + 1), $Lines[$j]))
    }
    $candidates.Add([pscustomobject]@{
        Score = $score; Name = $Name; File = $FileName; Start = $Start + 1; End = $End + 1
        Offsets = (($offsets.Keys | Sort-Object) -join ',')
        Aliases = (($aliases.Keys | Sort-Object) -join ',')
        Loads = ($loads -join '; ')
        Definition = ($body -join "`n")
        Truncated = ($last -lt $End)
    })
}

try {
    $writer.WriteLine('READ-ONLY BOOT EFFECT VIRTUAL TARGET CANDIDATE SEARCH')
    $writer.WriteLine('Only this new report is written; game files, saves, settings and mod packages are not changed.')
    $writer.WriteLine('Static heuristic only: no virtual table target, pointer identity, register liveness, control flow or runtime behavior is proven.')
    $writer.WriteLine('In sub_8245B008, object = *(input r3+2340); vtable slot +332 is invoked with r4 = sub-buffer.')
    $writer.WriteLine('The candidate effect is at sub-buffer +28 if the prior selector-1 pointer chain executes.')
    $writer.WriteLine('Searches for +28 loads from r4 or a register ever copied from r4 within a function; neighboring reads increase rank.')
    $writer.WriteLine('Aliases may be stale, and dynamic/indexed accesses, interprocedural aliases and nonstandard code may be missed.')
    $writer.WriteLine('Separately searches PPC comment stores at +2340 and indirect-call-like loads from +332; identical offsets can be unrelated.')
    $writer.WriteLine('Source paths can reveal your Windows username. Functions/contexts are capped; totals are reported.')
    $writer.WriteLine("Source directory: $sourcePath; numbered files: $($files.Count)")

    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $start = -1
        $name = '<outside detected function>'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)\s*\{') {
                if ($start -ge 0) { $unclosed++ }
                $start = $i
                $name = $Matches[1]
                $functionCount++
            }
            if ($line -match '^\s*//\s*(stw|stwu|std|sth|stb)\s+[^,]+,\s*2340\(r\d+\)') {
                if ($stores.Count -lt $maxContexts) { Add-Context $stores $lines $i $file.Name $name }
                $storeCount++
            }
            if ($line -match '^\s*//\s*lwz\s+r\d+,\s*332\(r\d+\)') {
                if ($slotCalls.Count -lt $maxContexts) { Add-Context $slotCalls $lines $i $file.Name $name }
                $slotCount++
            }
            if ($start -ge 0 -and $line -match '^\}\s*$') {
                Inspect-Function $lines $start $i $name $file.Name
                $start = -1
                $name = '<outside detected function>'
            }
        }
        if ($start -ge 0) { $unclosed++ }
    }

    $ranked = @($candidates | Sort-Object -Property @{Expression='Score'; Descending=$true}, @{Expression='Name'; Descending=$false})
    $writer.WriteLine("`n=== RANKED +28 READER CANDIDATES ===")
    $writer.WriteLine("Candidate functions: $($ranked.Count); listing cap: $maxRanked. Scores are heuristics, NOT confidence or proof.")
    $listed = 0
    foreach ($candidate in $ranked) {
        if ($listed -ge $maxRanked) { break }
        $listed++
        $writer.WriteLine(('{0}. score={1} {2} {3}:{4}-{5} offsets=[{6}] potential-aliases=[{7}]' -f $listed, $candidate.Score, $candidate.Name, $candidate.File, $candidate.Start, $candidate.End, $candidate.Offsets, $candidate.Aliases))
        $writer.WriteLine('    ' + $candidate.Loads)
    }
    $writer.WriteLine("`n=== TOP CANDIDATE DEFINITIONS ===")
    $shown = 0
    foreach ($candidate in $ranked) {
        if ($shown -ge $maxDefinitions) { break }
        $shown++
        $writer.WriteLine("`n--- $($candidate.Name) $($candidate.File):$($candidate.Start)-$($candidate.End), heuristic score $($candidate.Score) ---")
        $writer.WriteLine($candidate.Definition)
        if ($candidate.Truncated) { $writer.WriteLine("WARNING: Definition capped at $maxDefinitionLines lines.") }
    }
    $writer.WriteLine("`n=== STORES AT +2340: first $maxContexts contexts ===")
    foreach ($entry in $stores) {
        $writer.WriteLine("`n--- $($entry.Function) $($entry.File):$($entry.Line) ---")
        $writer.WriteLine($entry.Text)
    }
    $writer.WriteLine("`n=== LOADS AT +332: first $maxContexts contexts ===")
    foreach ($entry in $slotCalls) {
        $writer.WriteLine("`n--- $($entry.Function) $($entry.File):$($entry.Line) ---")
        $writer.WriteLine($entry.Text)
    }
    $writer.WriteLine("`n=== SUMMARY ===")
    $writer.WriteLine("Functions: $functionCount; potentially unclosed functions: $unclosed; +28 candidate functions: $($ranked.Count)")
    $writer.WriteLine("+2340 store matches: $storeCount; contexts printed: $($stores.Count); +332 load matches: $slotCount; contexts printed: $($slotCalls.Count)")
    $writer.WriteLine("Ranked entries printed: $listed; full/partial definitions printed: $shown")
    if ($ranked.Count -gt $maxRanked -or $storeCount -gt $maxContexts -or $slotCount -gt $maxContexts) {
        $writer.WriteLine('WARNING: Some output sections were capped; counts include all matching lines/functions.')
    }
    $writer.WriteLine('A matching field layout does not prove a virtual method target. Trace object construction and vtable or observe runtime dispatch.')
} finally {
    $writer.Dispose()
}
Write-Host "Report saved: $output"
Write-Host 'Upload the report. Only the Research report was written.'

````

## trace-buy-filter-and-table.ps1

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -Filter 'harmonyrecomp_recomp.*.cpp' -File |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated source files found in $sourceDir" }
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
$output = Join-Path $outputDir ('buy-filter-table-trace-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$targets = @('sub_82435418', 'sub_8246D8E8', 'sub_823C98B0', 'sub_823C8C40')
$counts = @{}; foreach ($name in $targets) { $counts[$name] = 0 }
$callerCount = 0; $storeCount = 0; $limit = 30
$writer = [IO.StreamWriter]::new($output, $false, [Text.UTF8Encoding]::new($true))
try {
    $writer.WriteLine('Read-only candidate buy filter and table pointer trace')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Direct calls and exact displacement stores only; indirect and alternate addressing may be missed.')
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        $current = '(unknown)'; $active = $false
        for ($i = 0; $i -lt $lines.Length; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $current = $Matches[1]
                if ($targets -contains $current) {
                    $active = $true; $counts[$current]++
                    $writer.WriteLine("`n=== Definition $current : $($file.Name):$($i + 1) ===")
                }
            }
            if ($active) {
                $writer.WriteLine("$($i + 1): $line")
                if ($line -match '^}') { $active = $false }
                continue
            }
            $kind = $null
            if ($line -match '\bsub_82435418\s*\(\s*ctx\s*,\s*base\s*\)\s*;') {
                $callerCount++; if ($callerCount -le $limit) { $kind = 'Buy-filter direct call' }
            } elseif ($line -match '//\s*stw\s+r\d+,\s*-9852\(r\d+\)') {
                $storeCount++; if ($storeCount -le $limit) { $kind = 'Candidate global store (base unverified)' }
            }
            if ($null -ne $kind) {
                $writer.WriteLine("`n=== $kind in $current : $($file.Name):$($i + 1) ===")
                $start = [Math]::Max(0, $i - 35); $end = [Math]::Min($lines.Length - 1, $i + 35)
                for ($j = $start; $j -le $end; $j++) { $writer.WriteLine("$($j + 1): $($lines[$j])") }
            }
        }
        if ($active) { $writer.WriteLine("WARNING: definition $current did not end before EOF") }
    }
    $writer.WriteLine("`nFiles scanned: $($files.Count)")
    foreach ($name in $targets) { $writer.WriteLine("$name definitions found: $($counts[$name])") }
    $writer.WriteLine("Buy-filter direct calls: $callerCount; included up to $limit")
    $writer.WriteLine("Candidate displacement stores: $storeCount; included up to $limit")
} finally { $writer.Dispose() }
Write-Host "Report saved to: $output"
foreach ($name in $targets) { Write-Host "${name}: $($counts[$name]) definition(s)" }
Write-Host "Direct calls: $callerCount; candidate stores: $storeCount"

````

## trace-price-accessor.ps1

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$researchDir = Join-Path $root 'Research'
if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source directory not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' | Sort-Object Name)
if ($files.Count -eq 0) { throw "No generated source files found: $sourceDir" }
New-Item -ItemType Directory -Path $researchDir -Force | Out-Null
$reportPath = Join-Path $researchDir ('price-accessor-trace-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$report = [System.Collections.Generic.List[string]]::new()
$report.Add('Read-only trace: suspected price accessor and helper')
$report.Add('Direct calls only. Indirect calls and runtime paths are not established.')
$report.Add("Source: $sourceDir")
$report.Add("Files scanned: $($files.Count)")
$report.Add('')
$definitionHits = 0
$callHits = 0
$maxCalls = 40
foreach ($file in $files) {
    Write-Host "Scanning $($file.Name)..."
    $lines = [System.IO.File]::ReadAllLines($file.FullName)
    $currentFunction = '(unknown)'
    for ($i = 0; $i -lt $lines.Length; $i++) {
        $line = $lines[$i]
        if ($line -match '^\s*DEFINE_REX_FUNC\(([^)]+)\)') {
            $currentFunction = $Matches[1]
            if ($currentFunction -in @('sub_823C9ED8', 'sub_8246D8E8')) {
                $definitionHits++
                $report.Add("=== Definition $currentFunction $($file.Name):$($i + 1) ===")
                $j = $i
                $limit = [Math]::Min($lines.Length, $i + 5000)
                while ($j -lt $limit) {
                    $report.Add(('{0}: {1}' -f ($j + 1), $lines[$j]))
                    if ($j -gt $i -and $lines[$j] -match '^}\s*$') { break }
                    $j++
                }
                if ($j -ge $limit) { $report.Add('[Definition truncated at 5000 lines or end of file.]') }
                $report.Add('')
            }
        }
        # Match generated direct C++ calls, not the definition or PPC comments.
        if ($line -match '^\s*sub_823C9ED8\s*\(\s*ctx\s*,\s*base\s*\)\s*;') {
            $callHits++
            if ($callHits -le $maxCalls) {
                $report.Add("=== Direct call $callHits in $currentFunction $($file.Name):$($i + 1) ===")
                $first = [Math]::Max(0, $i - 20)
                $last = [Math]::Min($lines.Length - 1, $i + 25)
                for ($k = $first; $k -le $last; $k++) {
                    $report.Add(('{0}: {1}' -f ($k + 1), $lines[$k]))
                }
                $report.Add('')
            }
        }
    }
}
$report.Add("Definitions found: $definitionHits (expected 2 if both exist in numbered sources).")
$report.Add("Direct call sites found: $callHits; contexts included: $([Math]::Min($callHits, $maxCalls)).")
if ($callHits -gt $maxCalls) { $report.Add('Call contexts truncated; additional call sites were counted but not shown.') }
[System.IO.File]::WriteAllLines($reportPath, $report, [System.Text.Encoding]::UTF8)
Write-Host "Saved report: $reportPath"
Write-Host "Definitions: $definitionHits; direct calls: $callHits"

````

## trace-shop-side-helpers.ps1

````powershell
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
$definitions = @('sub_8246E588', 'sub_8243CA28', 'sub_82459238', 'sub_82225108')
$calls = @('sub_823CA840', 'sub_824380B8', 'sub_8243B5A0')

if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated source files found in: $sourceDir" }
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
$output = Join-Path $outputDir ('shop-side-trace-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$seen = @{}
$callCount = @{}
$shown = @{}
$maxPerTarget = 30
$writer = [System.IO.StreamWriter]::new($output, $false, [System.Text.Encoding]::UTF8)
try {
    $writer.WriteLine('Read-only shop-side helper definitions and direct caller contexts')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Call sites are heuristic; indirect calls are not included.')
    $writer.WriteLine('')
    foreach ($file in $files) {
        $lines = [System.IO.File]::ReadAllLines($file.FullName)
        $currentFunction = '(unknown)'
        for ($i = 0; $i -lt $lines.Length; $i++) {
            if ($lines[$i] -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $currentFunction = $Matches[1]
                if ($definitions -contains $currentFunction) {
                    if (-not $seen.ContainsKey($currentFunction)) { $seen[$currentFunction] = 0 }
                    $seen[$currentFunction]++
                    $writer.WriteLine("=== Definition $currentFunction : $($file.Name):$($i + 1) ===")
                    $end = [Math]::Min($lines.Length, $i + 6000)
                    $closed = $false
                    for ($j = $i; $j -lt $end; $j++) {
                        $writer.WriteLine("$($j + 1): $($lines[$j])")
                        if ($j -gt $i -and $lines[$j] -match '^\}') { $closed = $true; break }
                    }
                    if (-not $closed) { $writer.WriteLine('[Definition truncated at 6000 lines or EOF.]') }
                    $writer.WriteLine('')
                }
            }
            foreach ($target in $calls) {
                $pattern = '\b' + [regex]::Escape($target) + '\s*\(\s*ctx\s*,\s*base\s*\)\s*;'
                if ($lines[$i] -notmatch $pattern) { continue }
                if (-not $callCount.ContainsKey($target)) { $callCount[$target] = 0; $shown[$target] = 0 }
                $callCount[$target]++
                if ($shown[$target] -ge $maxPerTarget) { continue }
                $shown[$target]++
                $writer.WriteLine("=== Call $target in $currentFunction : $($file.Name):$($i + 1) ===")
                $first = [Math]::Max(0, $i - 25)
                $last = [Math]::Min($lines.Length - 1, $i + 45)
                for ($j = $first; $j -le $last; $j++) {
                    $writer.WriteLine("$($j + 1): $($lines[$j])")
                }
                $writer.WriteLine('')
            }
        }
    }
    $writer.WriteLine("Files scanned: $($files.Count)")
    foreach ($name in $definitions) {
        $count = if ($seen.ContainsKey($name)) { $seen[$name] } else { 0 }
        $writer.WriteLine("$name definitions found: $count")
    }
    foreach ($name in $calls) {
        $count = if ($callCount.ContainsKey($name)) { $callCount[$name] } else { 0 }
        $n = if ($shown.ContainsKey($name)) { $shown[$name] } else { 0 }
        $writer.WriteLine("$name direct calls found: $count; contexts included: $n")
    }
}
finally { $writer.Dispose() }
Write-Host "Report saved to: $output"
foreach ($name in $definitions) {
    $count = if ($seen.ContainsKey($name)) { $seen[$name] } else { 0 }
    Write-Host "${name}: $count definition(s)"
}
foreach ($name in $calls) {
    $count = if ($callCount.ContainsKey($name)) { $callCount[$name] } else { 0 }
    Write-Host "${name}: $count direct call(s)"
}

````

## trace-text-id-callers.ps1

````powershell
param(
    [string]$Source = (Join-Path (Get-Location).ProviderPath '.setup\package\src\generated\default'),
    [int]$MaxCallersPerTarget = 20
)
$ErrorActionPreference = 'Stop'
if ($MaxCallersPerTarget -lt 1 -or $MaxCallersPerTarget -gt 100) { throw 'MaxCallersPerTarget must be 1..100.' }
if (-not (Test-Path -LiteralPath $Source -PathType Container)) { throw "Generated source directory not found: $Source" }
$files = @(Get-ChildItem -LiteralPath $Source -File -Filter 'harmonyrecomp_recomp.*.cpp' | Sort-Object Name)
if ($files.Count -eq 0) { throw "No generated C++ source files found in: $Source" }
$research = Join-Path (Get-Location).ProviderPath 'Research'
[void](New-Item -ItemType Directory -Path $research -Force)
$report = Join-Path $research ('armor-text-id-callers-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$stream = [IO.File]::Open($report, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
$out = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
try {
    $out.WriteLine('Read-only armor text-ID investigation; static code is not proof of runtime behavior.')
    $out.WriteLine("Source: $Source")
    $out.WriteLine(('Files: {0}; maximum displayed caller contexts per target: {1}' -f $files.Count, $MaxCallersPerTarget))
    $out.WriteLine('Call-site contexts may omit surrounding control flow. Indirect calls are not included.')
    $defs = @('sub_823C8C40', 'sub_8246D8E8', 'sub_8246D740')
    $targets = @('sub_823C8D50', 'sub_823C90C0')
    $defCounts = @{}; $callCounts = @{}
    foreach ($name in $defs) { $defCounts[$name] = 0 }
    foreach ($name in $targets) { $callCounts[$name] = 0 }
    foreach ($file in $files) {
        $lines = [IO.File]::ReadAllLines($file.FullName)
        for ($i = 0; $i -lt $lines.Length; $i++) {
            foreach ($name in $defs) {
                if ($lines[$i] -match ('^\s*DEFINE_REX_FUNC\(' + [regex]::Escape($name) + '\)\s*\{')) {
                    $defCounts[$name]++
                    $out.WriteLine("`n=== Definition $name : $($file.Name):$($i + 1) ===")
                    $end = $i; $cap = [Math]::Min($lines.Length - 1, $i + 4000)
                    while ($end -lt $cap -and ($end -eq $i -or $lines[$end] -notmatch '^\}')) { $end++ }
                    for ($j = $i; $j -le $end; $j++) { $out.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    if ($lines[$end] -notmatch '^\}') { $out.WriteLine('WARNING: definition incomplete or exceeded 4000 lines.') }
                }
            }
            foreach ($name in $targets) {
                if ($lines[$i] -match ('\b' + [regex]::Escape($name) + '\s*\(ctx,\s*base\)\s*;')) {
                    $callCounts[$name]++
                    if ($callCounts[$name] -le $MaxCallersPerTarget) {
                        $out.WriteLine("`n=== Direct caller $name : $($file.Name):$($i + 1) ===")
                        $start = [Math]::Max(0, $i - 20); $end = [Math]::Min($lines.Length - 1, $i + 24)
                        for ($j = $start; $j -le $end; $j++) { $out.WriteLine(('{0}: {1}' -f ($j + 1), $lines[$j])) }
                    }
                }
            }
        }
    }
    $out.WriteLine("`n=== Counts ===")
    foreach ($name in $defs) { $out.WriteLine(('Definitions {0}: {1}' -f $name, $defCounts[$name])) }
    foreach ($name in $targets) { $out.WriteLine(('Direct calls {0}: {1}; contexts shown: {2}' -f $name, $callCounts[$name], [Math]::Min($callCounts[$name], $MaxCallersPerTarget))) }
} finally { $out.Dispose() }
Write-Host "Report saved: $report"
Write-Host 'No game files or saves were modified. Review the report for local paths before sharing.'

````

## extract-shop-filter-functions.ps1

````powershell
$ErrorActionPreference = 'Stop'

$root = (Get-Location).ProviderPath
$sourceDir = Join-Path $root '.setup\package\src\generated\default'
$outputDir = Join-Path $root 'Research'
$targets = @(
    'sub_823CA840'
    'sub_823C96C8'
    'sub_823C8D50'
    'sub_824380B8'
    'sub_8243B540'
    'sub_8243B5A0'
)

if (-not (Test-Path -LiteralPath $sourceDir -PathType Container)) {
    throw "Generated source folder not found: $sourceDir"
}
$files = @(Get-ChildItem -LiteralPath $sourceDir -File -Filter 'harmonyrecomp_recomp.*.cpp' |
    Where-Object { $_.Name -match '^harmonyrecomp_recomp\.\d+\.cpp$' })
if ($files.Count -eq 0) { throw "No numbered generated source files found in: $sourceDir" }
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
$output = Join-Path $outputDir ('shop-filter-functions-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
$found = @{}
$writer = [System.IO.StreamWriter]::new($output, $false, [System.Text.Encoding]::UTF8)
try {
    $writer.WriteLine('Read-only candidate shop-filter function definitions')
    $writer.WriteLine("Source: $sourceDir")
    $writer.WriteLine('Function purpose and runtime paths are not yet confirmed.')
    $writer.WriteLine('')

    foreach ($file in $files) {
        $lineNumber = 0
        $active = $false
        $activeName = $null
        foreach ($line in [System.IO.File]::ReadLines($file.FullName)) {
            $lineNumber++
            if (-not $active -and $line -match '^\s*DEFINE_REX_FUNC\((sub_[0-9A-Fa-f]+)\)\s*\{') {
                $name = $Matches[1]
                if ($targets -contains $name) {
                    $active = $true
                    $activeName = $name
                    if (-not $found.ContainsKey($name)) { $found[$name] = 0 }
                    $found[$name]++
                    $writer.WriteLine("=== $name : $($file.Name):$lineNumber ===")
                }
            }
            if ($active) {
                $writer.WriteLine("${lineNumber}: $line")
                if ($line -match '^\}') {
                    $writer.WriteLine('')
                    $active = $false
                    $activeName = $null
                }
            }
        }
        if ($active) { $writer.WriteLine("[WARNING: $activeName did not end before EOF in $($file.Name).]") }
    }
    $writer.WriteLine("Files scanned: $($files.Count)")
    foreach ($name in $targets) {
        $count = if ($found.ContainsKey($name)) { $found[$name] } else { 0 }
        $writer.WriteLine("$name definitions found: $count")
    }
}
finally { $writer.Dispose() }

Write-Host "Report saved to: $output"
foreach ($name in $targets) {
    $count = if ($found.ContainsKey($name)) { $found[$name] } else { 0 }
    Write-Host "${name}: $count definition(s)"
}

````

`````
