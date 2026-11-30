# Historical mod and editor metadata exports

Four project exports retained verbatim as distinct captures. These are historical evidence, not a live inventory or proof of mod activation, load order, installed payloads, compatibility, or runtime behavior. The standalone Nathan manifest is included separately even though its bytes occur in the combined report. The editor index and Circle of the Moon items are data exports, not manifests.

## Byte-preserving extraction

Each section records its original project path, byte length and SHA-256. The source bytes begin immediately after the unique `BEGIN` marker's LF and are followed by an extra separator LF and the `END` marker; that separator is not part of the source. Extract exactly the recorded byte length, then verify the SHA-256. Encoding and line endings inside each section are preserved; do not rely on copy/paste to preserve bytes. Extracted JSON can then be saved with its original filename. A Markdown renderer may not show BOMs or line-ending differences.

## Export 1: `research/installed-mod-manifests-20261128-171241.txt`

- Historical project path: `harmonyrecomp/research/installed-mod-manifests-20261128-171241.txt`
- Size: 249648 bytes
- SHA-256: `4c720d79b38ba4d3940d617e460e8accc56e72cf25c957c41fc3c046a89505c6`

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
<!-- METADATA-EXPORT-01-BEGIN -->
Mod folder: D:\Games\Retro\Recompiles\harmonyrecomp\HoD Editor\HoD Editor Files\tools\modloader\mods
Archives found: 9

========== charlotte-jump-kick.hodmod ==========
{
 "format": "hodmod",
 "format_version": 1,
 "id": "charlotte-jump-kick",
 "version": 3,
 "title": "Charlotte: Jonathan's leftover jump kick",
 "summary": "Charlotte's character code was made from Jonathan's and still holds his jump kick, switched off, with his animation numbers left in her action table. This switches it on and gives it frames of her own (her knocked-back pose with a kick hitbox), in whatever costume she wears. In the air after a double jump, hold Down and press Jump: she dives diagonally, or straight down with no direction held; bouncing off an enemy gives her double jump back. Mods above this one that change her sprite are built on. Everyone playing online together needs this mod, set the same way.",
 "author": "HoD Map Editor",
 "made_with": {
  "tool": "make_hodmods.py",
  "version": "0.0.4-ALPHA"
 },
 "online": "same-set",
 "needs": [
  "memory-patch",
  "file-overlay",
  "sprite-edit"
 ],
 "touches": [
  "dllCharlotte.vt+0x258",
  "dllCharlotte.actions[45]",
  "dllCharlotte.actions[46]"
 ],
 "options": [
  {
   "id": "frames",
   "label": "Kick frames",
   "default": "new",
   "choices": [
    {
     "value": "new",
     "label": "Her own kick frames (an extended copy of her sprite file, made from yours)"
    },
    {
     "value": "slide",
     "label": "Her slide frames (a test: no game file changed)"
    }
   ]
  }
 ],
 "builds": [
  {
   "name": "dojutsu-release-v2026.10.18",
   "family": "dojutsu",
   "tested": true
  },
  {
   "name": "wrexxial-v0.5.1-f966936",
   "family": "wrexxial",
   "tested": true
  },
  {
   "name": "wrexxial-v0.5.1",
   "family": "wrexxial",
   "tested": true
  },
  {
   "name": "wrexxial-v0.6.0-2d977c2",
   "family": "wrexxial",
   "tested": true
  },
  {
   "name": "wrexxial-v0.6.0",
   "family": "wrexxial",
   "tested": true
  }
 ],
 "overlays": [
  {
   "id": "frames",
   "build": {
    "kind": "opd-append",
    "frames": [
     {
      "copy": 139,
      "boxes": [
       [
        -10,
        -42,
        16,
        20
       ],
       [
        -7,
        -18,
        14,
        26
       ]
      ]
     },
     {
      "copy": 140,
      "boxes": [
       [
        -12,
        -38,
        16,
        18
       ],
       [
        -5,
        -16,
        18,
        22
       ]
      ]
     },
     {
      "copy": 141,
      "boxes": [
       [
        -12,
        -38,
        16,
        18
       ],
       [
        -5,
        -16,
        18,
        22
       ]
      ]
     }
    ],
    "anims": [
     {
      "like": 25,
      "keys": [
       [
        "new:0",
        12
       ]
      ]
     },
     {
      "like": 25,
      "frames": [
       "new:1",
       "new:2"
      ],
      "timing_from": {
       "file": "data/opd/player/soma/p_soma.opd",
       "anim": 40
      }
     }
    ]
   },
   "target": "data/opd/player/tpf/p_tpf.opd",
   "enabled_if": "frames=new",
   "expect_sha256": "c48c650497d1692e20e2dc1dbe216a0b51f5d26303f4850b485ac80aff1301b6",
   "sha256": "2dc614956f9c617823b8a417fd0f343be66a015c86d5e1bdff4db09e2a60d0f5"
  }
 ],
 "groups": [
  {
   "id": "kick",
   "when": "module:dllCharlotte.dll",
   "families": [
    "dojutsu",
    "wrexxial"
   ],
   "writes": [
    {
     "id": "can-kick",
     "target": {
      "kind": "guest-module",
      "module": "dllCharlotte.dll",
      "rva": "0x30F8"
     },
     "value_kind": "u32be",
     "expect": "0x831C5560",
     "write": "0x831C5118",
     "what": "ctrl vt+0x258 (may this character kick, Jonathan's switch left in her code): her shared 'return 0' -> her shared 'return 1'"
    },
    {
     "id": "act45",
     "target": {
      "kind": "guest-module",
      "module": "dllCharlotte.dll",
      "rva": "0x24F8"
     },
     "value_kind": "u32be",
     "expect": 30,
     "write": {
      "frames=new": {
       "overlay": "frames",
       "new_anim": 0
      },
      "frames=slide": 16
     },
     "what": "action 45 (straight-down kick): Jonathan's animation 30, left in her table (a landing in her sprite) -> the recipe's first (53 on the game's own file)"
    },
    {
     "id": "act46",
     "target": {
      "kind": "guest-module",
      "module": "dllCharlotte.dll",
      "rva": "0x2500"
     },
     "value_kind": "u32be",
     "expect": 29,
     "write": {
      "frames=new": {
       "overlay": "frames",
       "new_anim": 1
      },
      "frames=slide": 16
     },
     "what": "action 46 (diagonal kick): Jonathan's animation 29, left in her table (her air book attack in her sprite) -> the recipe's second (54 on the game's own file)"
    }
   ]
  }
 ]
}

========== charlotte-triple-jump.hodmod ==========
{
 "format": "hodmod",
 "format_version": 1,
 "id": "charlotte-triple-jump",
 "version": 3,
 "title": "Charlotte: triple jump",
 "summary": "Idea: Dana (Discord: danacrysalis) from the HarmonyRecomp Discord. Charlotte can jump twice in the air instead of once: a jump and two more. Landing, a new jump, the jump kick's bounce and a swim stroke in water give both back (with the jump kick mod, the kick still needs an air jump first). Her air jump is a yes/no flag in her code, so this rewrites a short run of her program code (about 60 bytes) while the game runs (Wrexxial's builds; nothing on disk). Everyone playing online together needs this mod, set the same way.",
 "author": "Dana (danacrysalis) for the idea, made by HoD Map Editor",
 "made_with": {
  "tool": "make_hodmods.py",
  "version": "0.4.1-ALPHA"
 },
 "online": "same-set",
 "needs": [
  "code-patch"
 ],
 "touches": [
  "dllCharlotte.TryDoubleJump",
  "dllCharlotte.doubleJumpEnter"
 ],
 "builds": [
  {
   "name": "wrexxial-v0.6.0-2d977c2",
   "family": "wrexxial",
   "tested": true
  },
  {
   "name": "wrexxial-v0.6.0",
   "family": "wrexxial",
   "tested": true
  },
  {
   "name": "wrexxial-v0.5.1-f966936",
   "family": "wrexxial",
   "tested": false
  },
  {
   "name": "wrexxial-v0.5.1",
   "family": "wrexxial",
   "tested": false
  }
 ],
 "groups": [
  {
   "id": "triple-jump",
   "when": "early",
   "families": [
    "wrexxial"
   ],
   "writes": [
    {
     "id": "count",
     "what": "double-jump enter: store 1 (0 in water) in ctrl+598 -> add 1 out of water, still 0 in water",
     "expect": "7506488b4158eb0231c049f7d84c8941404889415841b856020000440341484e8d0c024531d24181f8000000e0410f93c241c1e20c4388040a",
     "write": "49f7d84c8941404c2141584489c041b856020000440341484e8d0c024531d24181f8000000e0410f93c241c1e20c43fe040a4320040a0f1f00",
     "target": {
      "kind": "host-module-func",
      "module": "dllCharlotte.dll",
      "guest_func": "0x831CCE90",
      "aob": "7506488b4158eb0231c049f7d84c8941404889415841b856020000440341484e8d0c024531d24181f8000000e0410f93c241c1e20c4388040a8b0183c024",
      "occurrence": 1,
      "of": 1,
      "offset": 0,
      "rva": {
       "wrexxial-v0.6.0-2d977c2": "0x5859F",
       "wrexxial-v0.6.0": "0x5859F"
      }
     }
    },
    {
     "id": "check",
     "what": "TryDoubleJump: test al,al (the double-jump byte is 0) -> cmp al,2",
     "expect": "84c0",
     "write": "3c02",
     "target": {
      "kind": "host-module-func",
      "module": "dllCharlotte.dll",
      "guest_func": "0x831CB278",
      "aob": "48894650c686240100000084c0",
      "occurrence": 1,
      "of": 1,
      "offset": 11,
      "rva": {
       "wrexxial-v0.6.0-2d977c2": "0x4CA8F",
       "wrexxial-v0.6.0": "0x4CA8F"
      }
     }
    },
    {
     "id": "allow",
     "what": "TryDoubleJump: je (jump allowed when it is 0) -> jb (allowed while it is below 2)",
     "expect": "74",
     "write": "72",
     "target": {
      "kind": "host-module-func",
      "module": "dllCharlotte.dll",
      "guest_func": "0x831CB278",
      "aob": "88862701000074??",
      "occurrence": 1,
      "of": 1,
      "offset": 6,
      "rva": {
       "wrexxial-v0.6.0-2d977c2": "0x4CAAC",
       "wrexxial-v0.6.0": "0x4CAAC"
      }
     }
    }
   ]
  }
 ]
}

========== collision-shapes.hodmod ==========
{
 "format": "hodmod",
 "format_version": 1,
 "id": "collision-shapes",
 "version": 1,
 "title": "Extended collision (half and quarter blocks)",
 "summary": "Half blocks (the left or right half of a cell) and quarter blocks (8 by 8 px) for levels made with the level editor's Extended collision. The HoD proxy next to the game runs them with its own floor, wall and ceiling checks, which work like the game's for every other cell (it compares them when the game starts and stays off if they differ). On only in games started from the Mod Loader or Play; the base game's and DLC stages don't change. Everyone playing such a level online needs it (Wrexxial v0.6.0). Idea suggested by \u5c3a\ud83d\udf57\u15ea\u5c3a\u3129\u722a (Discord: redrum0127) from the HarmonyDecomp Discord server.",
 "author": "HoD Map Editor",
 "made_with": {
  "tool": "make_hodmods.py",
  "version": "0.4.0-ALPHA"
 },
 "online": "same-set",
 "needs": [
  "collision-shapes"
 ],
 "touches": [
  "collision-checks"
 ],
 "builds": [
  {
   "name": "wrexxial-v0.6.0-2d977c2",
   "family": "wrexxial",
   "tested": true
  },
  {
   "name": "wrexxial-v0.6.0",
   "family": "wrexxial",
   "tested": false
  }
 ],
 "features": [
  {
   "id": "collision-shapes",
   "families": [
    "wrexxial"
   ]
  }
 ],
 "groups": []
}

========== cotm-enemies.hodmod ==========
{
 "format": "hodmod",
 "format_version": 1,
 "id": "cotm-enemies",
 "version": 2,
 "title": "CotM enemies (Circle of the Moon)",
 "summary": "By Dana (Discord: danacrysalis), CVHDmods, ported with permission. Circle of the Moon's Poison Worm, Cerberus (a boss) and Skeleton Bomber as enemies a level can place, their Soma souls and Charlotte's Lightning Orb. Their sprites, sounds and code modules are made on your machine from your own CotM USA ROM and the official DLC 02 and 04; their code is compiled on your PC (clone building); the HoD proxy registers the shot modules. Needs the official DLC 02 and 04.",
 "author": "Dana (danacrysalis), ported by HoD Map Editor",
 "made_with": {
  "tool": "make_hodmods.py",
  "version": "0.4.1-ALPHA"
 },
 "online": "safe",
 "backup": [
  "saves"
 ],
 "warning": "Saves that hold its souls or the Lightning Orb may not load right once this mod is off. Your saves are backed up each time you turn it on.",
 "needs": [
  "packages",
  "resources",
  "cotm-convert"
 ],
 "touches": [
  "soul-index-116-118",
  "spell-index-26",
  "shot-id-0x4050",
  "shot-id-0x4068",
  "shot-id-0x4007"
 ],
 "builds": [
  {
   "name": "wrexxial-v0.6.0-2d977c2",
   "family": "wrexxial",
   "tested": false
  },
  {
   "name": "wrexxial-v0.6.0",
   "family": "wrexxial",
   "tested": false
  }
 ],
 "resources": {
  "sources": [
   {
    "id": "cotm",
    "label": "Castlevania: Circle of the Moon (USA) ROM",
    "kind": "gba-rom",
    "required": true,
    "hint": "Your own USA ROM (.gba, or a .zip holding it). Other regions are not supported.",
    "accept": [
     {
      "id": "usa",
      "label": "USA (AAME)",
      "game_code": "AAME",
      "sha256": "ad9fabaf4398e0f4a2a095bacddc6c0dc7e139903b41e088ca3590c44b684da0"
     }
    ]
   }
  ],
  "files": [
   {
    "name": "raw/cotm/rom.gba",
    "from": "cotm",
    "get": {
     "offset": 0,
     "size": 8388608
    },
    "sha256": "ad9fabaf4398e0f4a2a095bacddc6c0dc7e139903b41e088ca3590c44b684da0",
    "size": 8388608
   }
  ]
 },
 "packages": [
  {
   "id": "cotm-kit",
   "title": "CotM enemies",
   "built_package": 10,
   "max_package": 63,
   "make": {
    "data/item/soulset_dlc10.dat": {
     "kind": "table-row",
     "params": {
      "from": "dlc:04/data/item/soulset_dlc04.dat",
      "from_sha256": "c51ef05a264bc4544d230cfe6c6b3a2d4174758691e4d4ff6c6d664aa56bd740",
      "magic": "SOUL",
      "version": 1,
      "size": 60,
      "first": 116,
      "last": 3,
      "rows": [
       {
        "row": 13,
        "check": [
         [
          4,
          "u32",
          13
         ],
         [
          8,
          "u32",
          13
         ],
         [
          16,
          "u16",
          1
         ],
         [
          18,
          "u16",
          26
         ],
         [
          20,
          "u16",
          100
         ]
        ],
        "set": [
         [
          0,
          "u32",
          0
         ],
         [
          4,
          "u32",
          0
         ],
         [
          8,
          "u32",
          0
         ],
         [
          12,
          "u32",
          1
         ],
         [
          16,
          "u16",
          1
         ],
         [
          18,
          "u16",
          26
         ],
         [
          20,
          "u16",
          100
         ],
         [
          46,
          "u16",
          8
         ],
         [
          52,
          "u16",
          21
         ],
         [
          58,
          "u16",
          0
         ]
        ]
       },
       {
        "row": 13,
        "check": [
         [
          4,
          "u32",
          13
         ],
         [
          8,
          "u32",
          13
         ],
         [
          16,
          "u16",
          1
         ],
         [
          18,
          "u16",
          26
         ],
         [
          20,
          "u16",
          100
         ]
        ],
        "set": [
         [
          0,
          "u32",
          3
         ],
         [
          4,
          "u32",
          1
         ],
         [
          8,
          "u32",
          1
         ],
         [
          12,
          "u32",
          1
         ],
         [
          16,
          "u16",
          1
         ],
         [
          18,
          "u16",
          26
         ],
         [
          20,
          "u16",
          40
         ],
         [
          46,
          "u16",
          24
         ],
         [
          52,
          "u16",
          21
         ],
         [
          22,
          "u16",
          32
         ]
        ]
       },
       {
        "row": 13,
        "check": [
         [
          4,
          "u32",
          13
         ],
         [
          8,
          "u32",
          13
         ],
         [
          16,
          "u16",
          1
         ],
         [
          18,
          "u16",
          26
         ],
         [
          20,
          "u16",
          100
         ]
        ],
        "set": [
         [
          0,
          "u32",
          3
         ],
         [
          4,
          "u32",
          3
         ],
         [
          8,
          "u32",
          3
         ],
         [
          12,
          "u32",
          1
         ],
         [
          16,
          "u16",
          1
         ],
         [
          18,
          "u16",
          26
         ],
         [
          20,
          "u16",
          90
         ],
         [
          46,
          "u16",
          12
         ],
         [
          52,
          "u16",
          21
         ],
         [
          22,
          "u16",
          8
         ]
        ]
       }
      ]
     }
    },
    "data/item/learningset_dlc10.dat": {
     "kind": "table-row",
     "params": {
      "from": "dlc:04/data/item/learningset_dlc04.dat",
      "from_sha256": "85299b338553a1b3991d649787b235aa66ce223d408a04d922aa5b57087e4441",
      "magic": "LERN",
      "version": 1,
      "size": 58,
      "first": 26,
      "last": 2,
      "rows": [
       {
        "row": 2,
        "check": [
         [
          46,
          "u32",
          64
         ],
         [
          4,
          "u32",
          26
         ]
        ],
        "set": [
         [
          0,
          "u32",
          0
         ],
         [
          4,
          "u32",
          2
         ],
         [
          8,
          "u32",
          2
         ],
         [
          16,
          "u16",
          32
         ],
         [
          32,
          "u16",
          8
         ],
         [
          34,
          "u16",
          40
         ],
         [
          40,
          "u16",
          24
         ]
        ]
       }
      ]
     }
    },
    "data/text/textres10_de.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "de",
      "groups": 17,
      "strings": [
       [
        13,
        {
         "text": "Poison Worm"
        }
       ],
       [
        13,
        {
         "text": "Zerberus"
        }
       ],
       [
        13,
        {
         "text": "Blitzkugel"
        }
       ],
       [
        13,
        {
         "text": "Skelettbomber"
        }
       ],
       [
        14,
        {
         "text": "Throws small poison worms that\ncrawl along the floor."
        }
       ],
       [
        14,
        {
         "text": "Ruft eine Blitzkugel, die von oben\ndurchdringende Blitze regnen l\u00e4sst."
        }
       ],
       [
        14,
        {
         "text": "Ruft eine Blitzkugel, die von oben\ndurchdringende Blitze regnen l\u00e4sst."
        }
       ],
       [
        14,
        {
         "text": "Wirft eine Bombe, die beim\nAufprall explodiert."
        }
       ]
      ]
     }
    },
    "data/text/textres10_en.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "en",
      "groups": 17,
      "strings": [
       [
        13,
        {
         "text": "Poison Worm"
        }
       ],
       [
        13,
        {
         "text": "Cerberus"
        }
       ],
       [
        13,
        {
         "text": "Lightning Orb"
        }
       ],
       [
        13,
        {
         "text": "Skeleton Bomber"
        }
       ],
       [
        14,
        {
         "text": "Throws small poison worms that\ncrawl along the floor."
        }
       ],
       [
        14,
        {
         "text": "Calls a lightning orb that rains\npiercing bolts from above."
        }
       ],
       [
        14,
        {
         "text": "Calls a lightning orb that rains\npiercing bolts from above."
        }
       ],
       [
        14,
        {
         "text": "Throws a bomb that explodes\non impact."
        }
       ]
      ]
     }
    },
    "data/text/textres10_es.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "es",
      "groups": 17,
      "strings": [
       [
        13,
        {
         "text": "Poison Worm"
        }
       ],
       [
        13,
        {
         "text": "Cerbero"
        }
       ],
       [
        13,
        {
         "text": "Orbe de rayos"
        }
       ],
       [
        13,
        {
         "text": "Esqueleto bombardero"
        }
       ],
       [
        14,
        {
         "text": "Throws small poison worms that\ncrawl along the floor."
        }
       ],
       [
        14,
        {
         "text": "Invoca un orbe que hace llover\nrayos perforantes desde arriba."
        }
       ],
       [
        14,
        {
         "text": "Invoca un orbe que hace llover\nrayos perforantes desde arriba."
        }
       ],
       [
        14,
        {
         "text": "Lanza una bomba que estalla\nal impactar."
        }
       ]
      ]
     }
    },
    "data/text/textres10_fr.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "fr",
      "groups": 17,
      "strings": [
       [
        13,
        {
         "text": "Poison Worm"
        }
       ],
       [
        13,
        {
         "text": "Cerb\u00e8re"
        }
       ],
       [
        13,
        {
         "text": "Orbe de foudre"
        }
       ],
       [
        13,
        {
         "text": "Squelette bombardier"
        }
       ],
       [
        14,
        {
         "text": "Throws small poison worms that\ncrawl along the floor."
        }
       ],
       [
        14,
        {
         "text": "Invoque un orbe qui fait pleuvoir\ndes \u00e9clairs per\u00e7ants."
        }
       ],
       [
        14,
        {
         "text": "Invoque un orbe qui fait pleuvoir\ndes \u00e9clairs per\u00e7ants."
        }
       ],
       [
        14,
        {
         "text": "Lance une bombe qui explose\n\u00e0 l'impact."
        }
       ]
      ]
     }
    },
    "data/text/textres10_it.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "it",
      "groups": 17,
      "strings": [
       [
        13,
        {
         "text": "Poison Worm"
        }
       ],
       [
        13,
        {
         "text": "Cerbero"
        }
       ],
       [
        13,
        {
         "text": "Sfera fulminante"
        }
       ],
       [
        13,
        {
         "text": "Scheletro bombarolo"
        }
       ],
       [
        14,
        {
         "text": "Throws small poison worms that\ncrawl along the floor."
        }
       ],
       [
        14,
        {
         "text": "Evoca una sfera che fa piovere\nfulmini perforanti dall'alto."
        }
       ],
       [
        14,
        {
         "text": "Evoca una sfera che fa piovere\nfulmini perforanti dall'alto."
        }
       ],
       [
        14,
        {
         "text": "Lancia una bomba che esplode\nall'impatto."
        }
       ]
      ]
     }
    },
    "data/text/textres10_ja.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "ja",
      "groups": 17,
      "strings": [
       [
        13,
        {
         "text": "Poison Worm"
        }
       ],
       [
        13,
        {
         "text": "\u30b1\u30eb\u30d9\u30ed\u30b9"
        }
       ],
       [
        13,
        {
         "text": "\u30e9\u30a4\u30c8\u30cb\u30f3\u30b0\u30aa\u30fc\u30d6"
        }
       ],
       [
        13,
        {
         "text": "\u30b9\u30b1\u30eb\u30c8\u30f3\u30dc\u30de\u30fc"
        }
       ],
       [
        14,
        {
         "text": "Throws small poison worms that\ncrawl along the floor."
        }
       ],
       [
        14,
        {
         "text": "\u30ab\u30df\u30ca\u30ea\u306e\u305f\u307e\u3092 \u3088\u3073\u3060\u3057\n\u3046\u3048\u304b\u3089 \u3044\u306a\u305a\u307e\u3092 \u3075\u3089\u305b\u308b"
        }
       ],
       [
        14,
        {
         "text": "\u30ab\u30df\u30ca\u30ea\u306e\u305f\u307e\u3092 \u3088\u3073\u3060\u3057\n\u3046\u3048\u304b\u3089 \u3044\u306a\u305a\u307e\u3092 \u3075\u3089\u305b\u308b"
        }
       ],
       [
        14,
        {
         "text": "\u3076\u3064\u304b\u308b\u3068 \u3070\u304f\u306f\u3064\u3059\u308b\n\u3070\u304f\u3060\u3093\u3092 \u306a\u3052\u308b"
        }
       ]
      ]
     }
    },
    "data/enemy/DLL_PWorm/": {
     "kind": "cotm-worm-art",
     "params": {}
    },
    "data/enemy/DLL_Cerbs/": {
     "kind": "cotm-cerberus-art",
     "params": {}
    },
    "data/enemy/DLL_SBomb/": {
     "kind": "cotm-bomber-art",
     "params": {}
    },
    "dll/shot/": {
     "kind": "cotm-kit-modules",
     "params": {}
    }
   }
  }
 ],
 "items": [
  {
   "type": 6,
   "index": 116,
   "name": {
    "de": "Poison Worm",
    "en": "Poison Worm",
    "es": "Poison Worm",
    "fr": "Poison Worm",
    "it": "Poison Worm",
    "ja": "Poison Worm"
   }
  },
  {
   "type": 6,
   "index": 117,
   "name": {
    "de": "Zerberus",
    "en": "Cerberus",
    "es": "Cerbero",
    "fr": "Cerb\u00e8re",
    "it": "Cerbero",
    "ja": "\u30b1\u30eb\u30d9\u30ed\u30b9"
   }
  },
  {
   "type": 6,
   "index": 118,
   "name": {
    "de": "Skelettbomber",
    "en": "Skeleton Bomber",
    "es": "Esqueleto bombardero",
    "fr": "Squelette bombardier",
    "it": "Scheletro bombarolo",
    "ja": "\u30b9\u30b1\u30eb\u30c8\u30f3\u30dc\u30de\u30fc"
   }
  },
  {
   "type": 8,
   "index": 26,
   "name": {
    "de": "Blitzkugel",
    "en": "Lightning Orb",
    "es": "Orbe de rayos",
    "fr": "Orbe de foudre",
    "it": "Sfera fulminante",
    "ja": "\u30e9\u30a4\u30c8\u30cb\u30f3\u30b0\u30aa\u30fc\u30d6"
   }
  }
 ],
 "groups": []
}

========== familiars.hodmod ==========
{
 "format": "hodmod",
 "format_version": 1,
 "id": "familiars",
 "version": 5,
 "title": "Familiars (Alucard)",
 "summary": "By Dana (Discord: danacrysalis), CVHDmods, ported with permission. Five Symphony of the Night familiar cards for Alucard's Enchanted row: the equipped card's familiar (Bat, Ghost, Faerie, Demon or Sword) follows him and fights or heals; more copies make it stronger. The Bat, Ghost and Imp drop cards; Faerie and Sword are in Chapter 7 and 8 Hard's purple chests. Art and sounds are made from your own SotN USA disc and game files; the HoD proxy runs the familiars and shows the card icon on the Enchanted row. Needs the Pyramid Map Pack and One Who is Many DLC.",
 "author": "Dana (danacrysalis), ported by HoD Map Editor",
 "made_with": {
  "tool": "make_hodmods.py",
  "version": "0.5.1-SUPERALPHA"
 },
 "online": "safe",
 "backup": [
  "saves"
 ],
 "warning": "Saves that hold a familiar card (or one in Alucard's Enchanted slot) may not load right once this mod is off. Your saves are backed up each time you turn it on.",
 "needs": [
  "file-overlay",
  "table-edit",
  "resources",
  "sotn-convert",
  "familiars",
  "sprite-edit",
  "card-icon"
 ],
 "touches": [
  "soul-index-111",
  "soul-index-112",
  "soul-index-113",
  "soul-index-114",
  "soul-index-115",
  "alucard-equip-row-13",
  "alucard-familiar-art"
 ],
 "builds": [
  {
   "name": "wrexxial-v0.6.0-2d977c2",
   "family": "wrexxial",
   "tested": false
  },
  {
   "name": "wrexxial-v0.6.0",
   "family": "wrexxial",
   "tested": false
  }
 ],
 "resources": {
  "sources": [
   {
    "id": "sotn",
    "label": "Castlevania: Symphony of the Night (USA) disc",
    "kind": "ps1-disc",
    "required": true,
    "hint": "Your own USA disc image (.cue + .bin, .iso or .chd). Other regions are not supported.",
    "accept": [
     {
      "id": "usa",
      "label": "USA (SLUS-00067)",
      "volume_id": "SLUS_00067",
      "files": {
       "SLUS_000.67": "8f3e09b5b607a49aab94a5516ca742a3a1ca93b086d0e91a8067c79faeaeab08"
      }
     }
    ]
   }
  ],
  "files": [
   {
    "name": "raw/sotn/SLUS_000.67",
    "from": "sotn",
    "get": {
     "path": "SLUS_000.67"
    },
    "size": 563200,
    "sha256": "8f3e09b5b607a49aab94a5516ca742a3a1ca93b086d0e91a8067c79faeaeab08"
   },
   {
    "name": "raw/sotn/BIN/F_GAME.BIN",
    "from": "sotn",
    "get": {
     "path": "BIN/F_GAME.BIN"
    },
    "size": 270336,
    "sha256": "0984439a9e480017eb5e3bbad421aaa86e976d65dfb31b68c201cc80ed6fc0ce"
   },
   {
    "name": "raw/sotn/SERVANT/TT_000.BIN",
    "from": "sotn",
    "get": {
     "path": "SERVANT/TT_000.BIN"
    },
    "size": 40960,
    "sha256": "60594ae52709763aac0a0c4c758b997b7fe8a96cdedfd54a9f3464acca8de185"
   },
   {
    "name": "raw/sotn/SERVANT/FT_000.BIN",
    "from": "sotn",
    "get": {
     "path": "SERVANT/FT_000.BIN"
    },
    "size": 24576,
    "sha256": "fa7fccca5feb89e7eeb8e5655d594b0f0ae57c459ee95b178948d95e6bd42151"
   },
   {
    "name": "raw/sotn/SERVANT/TT_001.BIN",
    "from": "sotn",
    "get": {
     "path": "SERVANT/TT_001.BIN"
    },
    "size": 40960,
    "sha256": "d6ad7579f908f175827f9f909f03dbb129ca5724ce2e05d20b75b09f87c49a4d"
   },
   {
    "name": "raw/sotn/SERVANT/FT_001.BIN",
    "from": "sotn",
    "get": {
     "path": "SERVANT/FT_001.BIN"
    },
    "size": 24576,
    "sha256": "fa7fccca5feb89e7eeb8e5655d594b0f0ae57c459ee95b178948d95e6bd42151"
   },
   {
    "name": "raw/sotn/SERVANT/TT_002.BIN",
    "from": "sotn",
    "get": {
     "path": "SERVANT/TT_002.BIN"
    },
    "size": 40960,
    "sha256": "d8152e162b79eb77941ac6d49b9415fec092a482bf45266661cefcc83faea661"
   },
   {
    "name": "raw/sotn/SERVANT/FT_002.BIN",
    "from": "sotn",
    "get": {
     "path": "SERVANT/FT_002.BIN"
    },
    "size": 24576,
    "sha256": "eb569d5c232df883a81de75655110b747bd787d32181b1653e0be9eb7496ac2a"
   },
   {
    "name": "raw/sotn/SERVANT/TT_003.BIN",
    "from": "sotn",
    "get": {
     "path": "SERVANT/TT_003.BIN"
    },
    "size": 40960,
    "sha256": "4f4dd92fbfa19f6f2cabf8fb3375dc80cf35f0c7ce89b279e1f05c6b5fba1da7"
   },
   {
    "name": "raw/sotn/SERVANT/FT_003.BIN",
    "from": "sotn",
    "get": {
     "path": "SERVANT/FT_003.BIN"
    },
    "size": 24576,
    "sha256": "d00dea11cfb15024dce54cd1e6960e69c6e2cf54d60b47e2f21fbeed4e2b1518"
   },
   {
    "name": "raw/sotn/SERVANT/TT_004.BIN",
    "from": "sotn",
    "get": {
     "path": "SERVANT/TT_004.BIN"
    },
    "size": 40960,
    "sha256": "a09cd2f2cc5e4cf4c41bcc1d94f444768f1ce5e1eeece711b203796ca4d59963"
   },
   {
    "name": "raw/sotn/SERVANT/FT_004.BIN",
    "from": "sotn",
    "get": {
     "path": "SERVANT/FT_004.BIN"
    },
    "size": 24576,
    "sha256": "9b4bc118c3b5b2b55e4bcd237de182ddfd451ccf9a6c4c2e132870624019827a"
   },
   {
    "name": "raw/sotn/DRA.BIN",
    "from": "sotn",
    "get": {
     "path": "DRA.BIN"
    },
    "size": 1153136,
    "sha256": "6cb1383b5b94e0bcad041af9856853907226091c184071917a739b91734af66b"
   },
   {
    "name": "raw/sotn/SERVANT/SD_FAIRY.VH",
    "from": "sotn",
    "get": {
     "path": "SERVANT/SD_FAIRY.VH"
    },
    "size": 4128,
    "sha256": "d1c205c59563d9b5063333edb56037736f140bcdbbd060461171d8366745b4ef"
   },
   {
    "name": "raw/sotn/SERVANT/SD_FAIRY.VB",
    "from": "sotn",
    "get": {
     "path": "SERVANT/SD_FAIRY.VB"
    },
    "size": 63552,
    "sha256": "ad8a703c2ace9d8f65f09dc64d06a522d21fdb9665eff6fedbef0b40b47d8355"
   },
   {
    "name": "raw/sotn/SERVANT/SD_DEVIL.VH",
    "from": "sotn",
    "get": {
     "path": "SERVANT/SD_DEVIL.VH"
    },
    "size": 3616,
    "sha256": "141de6a1224c0344187967ee9e47c779fa6adfe908c59b7c6ea8003082d89599"
   },
   {
    "name": "raw/sotn/SERVANT/SD_DEVIL.VB",
    "from": "sotn",
    "get": {
     "path": "SERVANT/SD_DEVIL.VB"
    },
    "size": 59392,
    "sha256": "f9dd35a82d594d8c7893de8cf01ffbe42c70afb7c526e2d9c4a4f08737b8d86b"
   },
   {
    "name": "raw/sotn/SERVANT/SD_SWORD.VH",
    "from": "sotn",
    "get": {
     "path": "SERVANT/SD_SWORD.VH"
    },
    "size": 3104,
    "sha256": "fee1c5572b97ef24af7b1e108755435bd6e6907bf114e8c9ebad535f0b7f41cc"
   },
   {
    "name": "raw/sotn/SERVANT/SD_SWORD.VB",
    "from": "sotn",
    "get": {
     "path": "SERVANT/SD_SWORD.VB"
    },
    "size": 64496,
    "sha256": "c6aa64d4fd7f15abcbbf95f815d463fa132d4cebb477cc5217ad5af355a5b338"
   }
  ]
 },
 "overlays": [
  {
   "id": "soul-table",
   "target": "dlc:01/data/item/soulset_dlc01.dat",
   "build": {
    "kind": "table-row",
    "params": {
     "from": "data/player/soulset.dat",
     "from_sha256": "3ac8e7704a1262e2e7dd9b5cbacb535d24ea5de2c2a296b227e7c6195def2335",
     "magic": "SOUL",
     "version": 1,
     "size": 60,
     "first": 111,
     "rows": [
      {
       "row": 10,
       "check": [
        [
         16,
         "u16",
         3
        ],
        [
         52,
         "u16",
         22
        ]
       ],
       "fill": [
        [
         0,
         60,
         0
        ]
       ],
       "set": [
        [
         2,
         "u16",
         0
        ],
        [
         4,
         "u32",
         2
        ],
        [
         8,
         "u32",
         2
        ],
        [
         12,
         "u32",
         2
        ],
        [
         16,
         "u16",
         3
        ],
        [
         48,
         "u16",
         1
        ],
        [
         52,
         "u16",
         81
        ],
        [
         56,
         "u16",
         9
        ]
       ]
      },
      {
       "row": 10,
       "check": [
        [
         16,
         "u16",
         3
        ],
        [
         52,
         "u16",
         22
        ]
       ],
       "fill": [
        [
         0,
         60,
         0
        ]
       ],
       "set": [
        [
         2,
         "u16",
         1
        ],
        [
         4,
         "u32",
         3
        ],
        [
         8,
         "u32",
         3
        ],
        [
         12,
         "u32",
         2
        ],
        [
         16,
         "u16",
         3
        ],
        [
         48,
         "u16",
         1
        ],
        [
         52,
         "u16",
         81
        ],
        [
         56,
         "u16",
         9
        ]
       ]
      },
      {
       "row": 10,
       "check": [
        [
         16,
         "u16",
         3
        ],
        [
         52,
         "u16",
         22
        ]
       ],
       "fill": [
        [
         0,
         60,
         0
        ]
       ],
       "set": [
        [
         2,
         "u16",
         1
        ],
        [
         4,
         "u32",
         4
        ],
        [
         8,
         "u32",
         4
        ],
        [
         12,
         "u32",
         2
        ],
        [
         16,
         "u16",
         3
        ],
        [
         48,
         "u16",
         1
        ],
        [
         52,
         "u16",
         81
        ],
        [
         56,
         "u16",
         9
        ]
       ]
      },
      {
       "row": 10,
       "check": [
        [
         16,
         "u16",
         3
        ],
        [
         52,
         "u16",
         22
        ]
       ],
       "fill": [
        [
         0,
         60,
         0
        ]
       ],
       "set": [
        [
         2,
         "u16",
         0
        ],
        [
         4,
         "u32",
         5
        ],
        [
         8,
         "u32",
         5
        ],
        [
         12,
         "u32",
         2
        ],
        [
         16,
         "u16",
         3
        ],
        [
         48,
         "u16",
         1
        ],
        [
         52,
         "u16",
         81
        ],
        [
         56,
         "u16",
         9
        ]
       ]
      },
      {
       "row": 10,
       "check": [
        [
         16,
         "u16",
         3
        ],
        [
         52,
         "u16",
         22
        ]
       ],
       "fill": [
        [
         0,
         60,
         0
        ]
       ],
       "set": [
        [
         2,
         "u16",
         0
        ],
        [
         4,
         "u32",
         6
        ],
        [
         8,
         "u32",
         6
        ],
        [
         12,
         "u32",
         2
        ],
        [
         16,
         "u16",
         3
        ],
        [
         48,
         "u16",
         1
        ],
        [
         52,
         "u16",
         81
        ],
        [
         56,
         "u16",
         9
        ]
       ]
      }
     ]
    }
   },
   "sha256": "ed8fabb661eb7d90fd98afe9ca0f899d060127c13357395c923b7c9fae3e9c7c",
   "new": true
  },
  {
   "id": "text-de",
   "target": "dlc:01/data/text/textres01_de.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "Refectio"
      ],
      [
       14,
       0,
       "Regeneriert 20 Sekunden lang\nnach und nach HP."
      ],
      [
       13,
       1,
       "Arma Custos"
      ],
      [
       14,
       1,
       "Der dritte Kopf des Zerberus erh\u00f6ht\n60 Sek. lang STR, mehr bei wenig HP."
      ],
      [
       13,
       2,
       "Fledermauskarte"
      ],
      [
       14,
       2,
       "Ruft eine Fledermaus als\nVertraute. Greift Gegner an."
      ],
      [
       13,
       3,
       "Geisterkarte"
      ],
      [
       14,
       3,
       "Ruft einen Geist als Vertrauten.\nEntzieht Gegnern HP."
      ],
      [
       13,
       4,
       "Feenkarte"
      ],
      [
       14,
       4,
       "Ruft eine Fee als Vertraute.\nHeilt Zust\u00e4nde und HP."
      ],
      [
       13,
       5,
       "D\u00e4monenkarte"
      ],
      [
       14,
       5,
       "Ruft einen D\u00e4mon als Vertrauten.\nWirkt Elementzauber."
      ],
      [
       13,
       6,
       "Schwertkarte"
      ],
      [
       14,
       6,
       "Ruft ein Schwert als Vertrauten.\nSchwertbr\u00fcder: \u2193\u2198\u2192\u2197\u2191\u2193+X/Y\n                                  MP 30"
      ]
     ]
    }
   },
   "sha256": "3a62785d383439dc6eda16a903519c2f395ae9b98166681014d666d0bc7ae18b",
   "expect_sha256": "ee416fb02825d02660227170483c6c6e1b1c06f8124092e8dd9d1dd68558416c"
  },
  {
   "id": "text-en",
   "target": "dlc:01/data/text/textres01_en.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "Refectio"
      ],
      [
       14,
       0,
       "Slowly restores HP over\n20 seconds."
      ],
      [
       13,
       1,
       "Arma Custos"
      ],
      [
       14,
       1,
       "The third head of Cerberus raises\nSTR for 60 s, more at low HP."
      ],
      [
       13,
       2,
       "Bat Card"
      ],
      [
       14,
       2,
       "Summon a Bat as a familiar.\nIt attacks nearby enemies."
      ],
      [
       13,
       3,
       "Ghost Card"
      ],
      [
       14,
       3,
       "Summon a Ghost as a familiar.\nIt drains HP from enemies."
      ],
      [
       13,
       4,
       "Faerie Card"
      ],
      [
       14,
       4,
       "Summon a Faerie as a familiar.\nShe cures ailments and heals."
      ],
      [
       13,
       5,
       "Demon Card"
      ],
      [
       14,
       5,
       "Summon a Demon as a familiar.\nIt casts elemental spells."
      ],
      [
       13,
       6,
       "Sword Card"
      ],
      [
       14,
       6,
       "Summon a Sword as a familiar.\nSword Brothers: \u2193\u2198\u2192\u2197\u2191\u2193+X/Y\n                                  MP 30"
      ]
     ]
    }
   },
   "sha256": "972d9647b50eec51cd5206076eed30d16f7edcf8b14665a6c54c4e529b1ebd0a",
   "expect_sha256": "0b25da5cd218c1a1a7390421af68fb4c5f8836829774da901b7b7168540dd37b"
  },
  {
   "id": "text-es",
   "target": "dlc:01/data/text/textres01_es.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "Refectio"
      ],
      [
       14,
       0,
       "Restablece poco a poco el\nPoder Sanador durante 20 s."
      ],
      [
       13,
       1,
       "Arma Custos"
      ],
      [
       14,
       1,
       "La tercera cabeza de Cerbero\naumenta la FZA 60 s, m\u00e1s si\nqueda poco Poder Sanador."
      ],
      [
       13,
       2,
       "Carta Murci\u00e9lago"
      ],
      [
       14,
       2,
       "Invoca un murci\u00e9lago como\nfamiliar. Ataca a enemigos."
      ],
      [
       13,
       3,
       "Carta Fantasma"
      ],
      [
       14,
       3,
       "Invoca un fantasma como\nfamiliar. Absorbe PS."
      ],
      [
       13,
       4,
       "Carta Hada"
      ],
      [
       14,
       4,
       "Invoca un hada como familiar.\nCura estados y PS."
      ],
      [
       13,
       5,
       "Carta Demonio"
      ],
      [
       14,
       5,
       "Invoca un demonio como\nfamiliar. Lanza hechizos."
      ],
      [
       13,
       6,
       "Carta Espada"
      ],
      [
       14,
       6,
       "Invoca una espada como familiar.\nHermanos Espada: \u2193\u2198\u2192\u2197\u2191\u2193+X/Y\n                                  MP 30"
      ]
     ]
    }
   },
   "sha256": "965d4f8667e3e89f3aa775ffcc42a5c9ffc332d971ad1a418064cd05d8050b4b",
   "expect_sha256": "c77e20e128f2ddbf2ab9cb7367e8427477790a9bd7881e170d7275293911ffe5"
  },
  {
   "id": "text-fr",
   "target": "dlc:01/data/text/textres01_fr.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "Refectio"
      ],
      [
       14,
       0,
       "Restaure peu \u00e0 peu les PV\npendant 20 secondes."
      ],
      [
       13,
       1,
       "Arma Custos"
      ],
      [
       14,
       1,
       "La troisi\u00e8me t\u00eate de Cerb\u00e8re\naugmente FOR 60 s, plus si\nles PV sont bas."
      ],
      [
       13,
       2,
       "Carte Chauve-souris"
      ],
      [
       14,
       2,
       "Invoque une chauve-souris\nfamili\u00e8re qui attaque."
      ],
      [
       13,
       3,
       "Carte Fant\u00f4me"
      ],
      [
       14,
       3,
       "Invoque un fant\u00f4me familier\nqui absorbe des PV."
      ],
      [
       13,
       4,
       "Carte F\u00e9e"
      ],
      [
       14,
       4,
       "Invoque une f\u00e9e famili\u00e8re qui\nsoigne \u00e9tats et PV."
      ],
      [
       13,
       5,
       "Carte D\u00e9mon"
      ],
      [
       14,
       5,
       "Invoque un d\u00e9mon familier qui\nlance des sorts."
      ],
      [
       13,
       6,
       "Carte \u00c9p\u00e9e"
      ],
      [
       14,
       6,
       "Invoque une \u00e9p\u00e9e famili\u00e8re.\nFr\u00e8res d'\u00e9p\u00e9e : \u2193\u2198\u2192\u2197\u2191\u2193+X/Y\n                                  MP 30"
      ]
     ]
    }
   },
   "sha256": "ce3da96aa282e634708480044c5216face94b720e5ba44df0ad3d7cff5b7d20a",
   "expect_sha256": "b853db6a69292bcf6756241b2348b02e48017a2bfcb155fcc593f0981adf95c4"
  },
  {
   "id": "text-it",
   "target": "dlc:01/data/text/textres01_it.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "Refectio"
      ],
      [
       14,
       0,
       "Ripristina gradualmente i PS\nper 20 secondi."
      ],
      [
       13,
       1,
       "Arma Custos"
      ],
      [
       14,
       1,
       "La terza testa di Cerbero aumenta\nFOR per 60 s, di pi\u00f9 con pochi PS."
      ],
      [
       13,
       2,
       "Carta Pipistrello"
      ],
      [
       14,
       2,
       "Evoca un pipistrello famiglio.\nAttacca i nemici vicini."
      ],
      [
       13,
       3,
       "Carta Fantasma"
      ],
      [
       14,
       3,
       "Evoca un fantasma famiglio.\nAssorbe PS dai nemici."
      ],
      [
       13,
       4,
       "Carta Fata"
      ],
      [
       14,
       4,
       "Evoca una fata famiglio.\nCura stati alterati e PS."
      ],
      [
       13,
       5,
       "Carta Demone"
      ],
      [
       14,
       5,
       "Evoca un demone famiglio.\nLancia incantesimi elementali."
      ],
      [
       13,
       6,
       "Carta Spada"
      ],
      [
       14,
       6,
       "Evoca una spada famiglio.\nFratelli Spada: \u2193\u2198\u2192\u2197\u2191\u2193+X/Y\n                                  MP 30"
      ]
     ]
    }
   },
   "sha256": "9a013accc69797646c733276ddc780fdbbe624c41f57705071d80bcbcec9549c",
   "expect_sha256": "0b96916ea55957533f3dab8e8a1da5b637bed9728723da593c1391e638dd5b98"
  },
  {
   "id": "text-ja",
   "target": "dlc:01/data/text/textres01_ja.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "\u30ec\u30d5\u30a7\u30af\u30c6\u30a3\u30aa"
      ],
      [
       14,
       0,
       "20\u79d2\u304b\u3051\u3066\u5c11\u3057\u305a\u3064\n\u30c0\u30e1\u30fc\u30b8\u3092\u56de\u5fa9\u3059\u308b\u5370\u8853"
      ],
      [
       13,
       1,
       "\u30a2\u30eb\u30de\u30fb\u30af\u30b9\u30c8\u30b9"
      ],
      [
       14,
       1,
       "\uff16\uff10\u79d2\u9593\uff33\uff34\uff32\u30a2\u30c3\u30d7\n\uff28\uff30\u304c\u5c11\u306a\u3044\u307b\u3069\u52b9\u679c\u5927"
      ],
      [
       13,
       2,
       "\u30b3\u30a6\u30e2\u30ea\u306e\u30ab\u30fc\u30c9"
      ],
      [
       14,
       2,
       "\u4f7f\u3044\u9b54\u300c\u30b3\u30a6\u30e2\u30ea\u300d\u3092\u547c\u3076\n\u8fd1\u304f\u306e\u6575\u3092\u653b\u6483\u3059\u308b"
      ],
      [
       13,
       3,
       "\u30b4\u30fc\u30b9\u30c8\u306e\u30ab\u30fc\u30c9"
      ],
      [
       14,
       3,
       "\u4f7f\u3044\u9b54\u300c\u30b4\u30fc\u30b9\u30c8\u300d\u3092\u547c\u3076\n\u6575\u306eHP\u3092\u5438\u53ce\u3059\u308b"
      ],
      [
       13,
       4,
       "\u30d5\u30a7\u30a2\u30ea\u30fc\u306e\u30ab\u30fc\u30c9"
      ],
      [
       14,
       4,
       "\u4f7f\u3044\u9b54\u300c\u30d5\u30a7\u30a2\u30ea\u30fc\u300d\u3092\u547c\u3076\n\u72b6\u614b\u7570\u5e38\u3068HP\u3092\u56de\u5fa9\u3059\u308b"
      ],
      [
       13,
       5,
       "\u30c7\u30fc\u30e2\u30f3\u306e\u30ab\u30fc\u30c9"
      ],
      [
       14,
       5,
       "\u4f7f\u3044\u9b54\u300c\u30c7\u30fc\u30e2\u30f3\u300d\u3092\u547c\u3076\n\u5c5e\u6027\u9b54\u6cd5\u3067\u653b\u6483\u3059\u308b"
      ],
      [
       13,
       6,
       "\u30bd\u30fc\u30c9\u306e\u30ab\u30fc\u30c9"
      ],
      [
       14,
       6,
       "\u4f7f\u3044\u9b54\u300c\u30bd\u30fc\u30c9\u300d\u3092\u547c\u3076\n\u30bd\u30fc\u30c9\u30d6\u30e9\u30b6\u30fc\u30ba\uff1a\u2193\uff3c\u2192\uff0f\u2191\u2193\uff0b\uff38\u304b\uff39\n\u3000\u3000\u3000\u3000\u3000\u3000\u3000\u3000\u3000\u3000\uff2d\uff30\uff13\uff10"
      ]
     ]
    }
   },
   "sha256": "ada02a8f4331acfed87eec04700997912e3e4cd4c1a7b972981ab333eb3c7b1c",
   "expect_sha256": "f3c1d8235ead6406270f1c4f4b9cd01f4cf4dfbc40a18ad6595ec4e29d47f5bc"
  },
  {
   "id": "chests-faerie",
   "target": "dlc:01/data/stage/stage00_04_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 5,
     "expect_chests": 5,
     "add": [
      [
       6,
       113,
       30
      ]
     ]
    }
   },
   "sha256": "67a9d61ebf8a20424123e1bf6e226bd581854f4b610377362e49fcb76d8aede5",
   "expect_sha256": "33eea4cfde4a12fc610f8e8aafd297c2c81298b762a2042bad9efb3f4726f9c6"
  },
  {
   "id": "chests-sword",
   "target": "dlc:02/data/stage/stage00_03_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 5,
     "expect_chests": 4,
     "add": [
      [
       6,
       115,
       30
      ]
     ]
    }
   },
   "sha256": "b8a886b663c443d536b5384554cf0f655c3c131efb39008634eeb980f10f3981",
   "expect_sha256": "1c84428256f8628d3d4c019980bc5252f72147de714bc5c241481d00d079c628"
  },
  {
   "id": "enemy-drops",
   "target": "data/enemy/enemyparam.dat",
   "build": {
    "kind": "enemy-drops",
    "params": {
     "drops": [
      [
       "armc02",
       393327,
       10
      ],
      [
       "sf_bor",
       393328,
       10
      ],
      [
       "imp",
       393330,
       25
      ]
     ]
    }
   },
   "sha256": "5a0e248501c1bce5da4f0e9a8f2b5655383069261d5d1924ead01612e6b6221e",
   "expect_sha256": "24a8657f0f5e30aa34b3cac95ad3fa18f2134d575386e84271c7f57f7dd3c951"
  },
  {
   "id": "enchanted-row",
   "target": "data/player/player_default.def",
   "build": {
    "kind": "def-field",
    "params": {
     "record": 0,
     "size": 48,
     "header": 340,
     "offset": 44,
     "type": "u16",
     "expect": 20479,
     "value": 28671
    }
   },
   "sha256": "72cf2a7a9cd3fc25a5c5b5c9ba15ace28c12e69e7e0c4f47dd21abdbb080168c",
   "expect_sha256": "ca8970c0031f63a5b5e06dfe67795e0f7c7f99f5480cbef320e4f37f4f22fb2a"
  },
  {
   "id": "font-arrows",
   "target": "data/arc/font.arc",
   "build": {
    "kind": "font-glyphs",
    "params": {
     "set": "arrows"
    }
   },
   "sha256": "9a60ec8788a1d912d98e141e5ef7a37b17344261d94045ba13bfc54feb96cd23",
   "expect_sha256": "3c7cf304eb33e7ffec7e9c2a3f7515a2000d47a93e081798bb14ff2543121019"
  },
  {
   "id": "familiar-art-c_arfm.col",
   "target": "data/opd/player/aru/c_arfm.col",
   "build": {
    "kind": "sotn-familiar-art",
    "params": {},
    "output": "C_ARFM.COL"
   },
   "sha256": "efc83d0cb7b8a1c034afe2faefb2a5353cb24cced116155a292505e31c5a7ac4",
   "new": true
  },
  {
   "id": "familiar-art-p_aru_00.opd",
   "target": "data/opd/player/aru/p_aru_00.opd",
   "build": {
    "kind": "sotn-familiar-art",
    "params": {},
    "output": "P_ARU_00.OPD"
   },
   "sha256": "d56c4f1f293121e59fd576c48a4c0b2a1ed615107cd39de8f978c4487653f4a0",
   "expect_sha256": "15603f34e72657ba57bb39788c4999332ad0948d1f5aaf42ac6f6728bcad0115"
  },
  {
   "id": "familiar-art-t_arfm01.csr",
   "target": "data/opd/player/aru/t_arfm01.csr",
   "build": {
    "kind": "sotn-familiar-art",
    "params": {},
    "output": "T_ARFM01.CSR"
   },
   "sha256": "e386196fb993b34df2d6d7c5e3fbc1edf5a7dded15f55fb7abd85a4d9590d26b",
   "new": true
  },
  {
   "id": "familiar-art-t_arfm02.csr",
   "target": "data/opd/player/aru/t_arfm02.csr",
   "build": {
    "kind": "sotn-familiar-art",
    "params": {},
    "output": "T_ARFM02.CSR"
   },
   "sha256": "990c6ac9b90b7cae0480371f1a27b9bdfb1f97fe8260dc5c91db0199fd6f31bc",
   "new": true
  },
  {
   "id": "familiar-art-t_arfm03.csr",
   "target": "data/opd/player/aru/t_arfm03.csr",
   "build": {
    "kind": "sotn-familiar-art",
    "params": {},
    "output": "T_ARFM03.CSR"
   },
   "sha256": "62bd3981aaa0fb766e96aeac02ea3c3ced6b5a5b69b73ce652266aac8ab1b4c9",
   "new": true
  },
  {
   "id": "familiar-art-t_arfm04.csr",
   "target": "data/opd/player/aru/t_arfm04.csr",
   "build": {
    "kind": "sotn-familiar-art",
    "params": {},
    "output": "T_ARFM04.CSR"
   },
   "sha256": "63585a816dd0ac4771ca42417c9102d0bd02cd051de21762bc24e3ecb7ae1281",
   "new": true
  },
  {
   "id": "familiar-bank-se_familiar.xsb",
   "target": "data/sound/se_familiar.xsb",
   "build": {
    "kind": "sotn-familiar-bank",
    "params": {},
    "output": "SE_FAMILIAR.xsb"
   },
   "sha256": "34d52ac48bee9158300b4a81af83950e5d10442138c5551b0e62d03adebbc34b",
   "new": true
  },
  {
   "id": "familiar-bank-se_familiar.xwb",
   "target": "data/sound/se_familiar.xwb",
   "build": {
    "kind": "sotn-familiar-bank",
    "params": {},
    "output": "SE_FAMILIAR.xwb"
   },
   "sha256": "7534909a5227e444991753fbdeed4c7e40bf533eff9a3ad20e2c250d60d1936f",
   "new": true
  },
  {
   "id": "card-icon-icon00_sub.dds",
   "target": "data/gimmick/icon/icon00_sub.dds",
   "build": {
    "kind": "sotn-card-icon",
    "params": {},
    "output": "icon00_sub.dds"
   },
   "sha256": "2ebe8e56a025f5e0c66585d02cfc148343bd273d034eea38e20702466d4c8ba4",
   "expect_sha256": "6ff8a31bec04bee0b9a616c7552efe7cc4c418eaf26093e513e48dba68407750"
  },
  {
   "id": "card-icon-f-ui-equip1a",
   "target": "data/opd/menu/f_ui_equip1a.csr",
   "build": {
    "kind": "card-icon-art",
    "params": {
     "files": {
      "card_slot_icon_source.png": "files/card/card_slot_icon_source.png"
     }
    },
    "output": "f_ui_equip1a.csr"
   },
   "expect_sha256": "a8ea2ffab3ff0b3dff7c756f0aa174d6249203878b5f9b7de55975c2d931f695",
   "sha256": "e203611d8f55c255d6397c8b33247d32107db89f0647ce6e36de2b00409a7acd"
  },
  {
   "id": "card-icon-p-ui-equip0",
   "target": "data/opd/menu/p_ui_equip0.opd",
   "build": {
    "kind": "card-icon-art",
    "params": {
     "files": {
      "card_slot_icon_source.png": "files/card/card_slot_icon_source.png"
     }
    },
    "output": "p_ui_equip0.opd"
   },
   "expect_sha256": "f9b12f1042daf064255b9421629000cabb231a639dc3011deec85fd4b5dec014",
   "sha256": "acb7939cb82fdebe0cec79977a5fc55cefc5caa4246367392033669b41f9ff92"
  }
 ],
 "features": [
  {
   "id": "familiars",
   "families": [
    "wrexxial"
   ],
   "settings": {
    "ghost_item": 1763,
    "bat_item": 1762,
    "faerie_item": 1764,
    "demon_item": 1765,
    "sword_item": 1766,
    "max_copies": 9,
    "search_x": 240,
    "search_y": 144,
    "ghost_power_l1": 10,
    "ghost_power_max": 40,
    "ghost_steal_from": 7,
    "ghost_steal_max": 8,
    "ghost_delay_scale": 0.5,
    "ghost_min_delay": 42,
    "ghost_approach_divisor": 24,
    "ghost_approach_max": 2.5,
    "ghost_cling_share": 0.12,
    "ghost_cling_catch_up": 3.5,
    "ghost_cling_hold": 16,
    "ghost_cling_release": 64,
    "ghost_lost_grace": 60,
    "ghost_face_dead_zone": 6,
    "bat_power_l1": 8,
    "bat_power_max": 30,
    "bat_cooldown": 50,
    "demon_power_l1": 14,
    "demon_power_max": 48,
    "demon_cooldown": 86,
    "sword_power_l1": 12,
    "sword_power_max": 44,
    "sword_cooldown": 66,
    "brothers_mp": 30,
    "brothers_power_l1": 20,
    "brothers_power_max": 60,
    "brothers_radius": 800,
    "faerie_cure_cooldown_1": 12,
    "faerie_cure_cooldown_max": 4,
    "faerie_heal_cooldown_1": 45,
    "faerie_heal_cooldown_max": 20,
    "faerie_heal_below": 0.33,
    "faerie_heal_kind": 8,
    "faerie_heal_index": 2,
    "faerie_cure_sound": 2181,
    "faerie_heal_sound": 2183
   },
   "data": [
    {
     "file": "familiars.dat",
     "build": {
      "kind": "sotn-familiar-art",
      "params": {},
      "output": "familiars.dat"
     },
     "sha256": "ab00955628cbd0954b0bbb67f3a1e7e94e43c195e155cf8f7ba515019c812fd8"
    }
   ]
  },
  {
   "id": "card-icon",
   "families": [
    "wrexxial"
   ],
   "settings": {
    "character": 2
   }
  }
 ],
 "groups": []
}

========== glyphs.hodmod ==========
{
 "format": "hodmod",
 "format_version": 1,
 "id": "glyphs",
 "version": 4,
 "title": "Glyphs: Refectio and Arma Custos (Shanoa)",
 "summary": "By Dana (Discord: danacrysalis), CVHDmods, ported with permission. Two Order of Ecclesia glyphs for Shanoa: Refectio heals her over 20 s; Arma Custos raises her STR for 60 s (more at low HP, more with Dextro and Sinestro Custos). Both drop from Chapter 7's chests, Normal and Hard (Refectio: purple and boss chests; Arma Custos: boss chest). Made from your own Luminatio glyph and Chapter 7 files; the HoD proxy runs what a cast does. Optional: your OoE (USA) ROM for OoE's cast art. Needs the Pyramid Map Pack and Legend of Fuma DLC.",
 "author": "Dana (danacrysalis), ported by HoD Map Editor",
 "made_with": {
  "tool": "make_hodmods.py",
  "version": "0.5.1-SUPERALPHA"
 },
 "online": "safe",
 "backup": [
  "saves"
 ],
 "warning": "Saves that hold Refectio or Arma Custos may not load right once this mod is off. Your saves are backed up each time you turn it on.",
 "needs": [
  "file-overlay",
  "table-edit",
  "resources",
  "ooe-convert",
  "refectio",
  "arma-custos"
 ],
 "touches": [
  "glyph-index-8",
  "glyph-index-9"
 ],
 "builds": [
  {
   "name": "wrexxial-v0.6.0-2d977c2",
   "family": "wrexxial",
   "tested": false
  },
  {
   "name": "wrexxial-v0.6.0",
   "family": "wrexxial",
   "tested": false
  }
 ],
 "resources": {
  "sources": [
   {
    "id": "ooe",
    "label": "Castlevania: Order of Ecclesia (USA) ROM",
    "kind": "nds-rom",
    "required": false,
    "hint": "Optional: your own USA ROM (.nds, or a .zip holding it) gives both glyphs Order of Ecclesia's own art. Without it Refectio gets Dana's drawn art and Arma Custos none.",
    "accept": [
     {
      "id": "usa",
      "label": "USA (YR9E)",
      "game_code": "YR9E",
      "files": {
       "so/p_rbc05.dat": "92f89e6e3386fd119ca3fa602f9aa098fb295f69e476b796bb2259030464c185",
       "sc2/f_rbc05.dat": "4af4d65eee9d4f8de3d11bf83753076975c0d54a50a916d570e7cce7723db895",
       "so/p_rbc09.dat": "16112135ad11243860e51b72b426494e15aadbfe8cd4e44053c2e6ddab976a57",
       "sc2/f_rbc09.dat": "f2795a5365563228d65c96f9df1c6ae61ea05b903bcdd53e2ffad74046111672"
      }
     }
    ]
   }
  ],
  "files": [
   {
    "name": "raw/ooe/so/p_rbc05.dat",
    "from": "ooe",
    "get": {
     "path": "so/p_rbc05.dat"
    },
    "sha256": "92f89e6e3386fd119ca3fa602f9aa098fb295f69e476b796bb2259030464c185"
   },
   {
    "name": "raw/ooe/sc2/f_rbc05.dat",
    "from": "ooe",
    "get": {
     "path": "sc2/f_rbc05.dat"
    },
    "sha256": "4af4d65eee9d4f8de3d11bf83753076975c0d54a50a916d570e7cce7723db895"
   },
   {
    "name": "raw/ooe/so/p_rbc09.dat",
    "from": "ooe",
    "get": {
     "path": "so/p_rbc09.dat"
    },
    "sha256": "16112135ad11243860e51b72b426494e15aadbfe8cd4e44053c2e6ddab976a57"
   },
   {
    "name": "raw/ooe/sc2/f_rbc09.dat",
    "from": "ooe",
    "get": {
     "path": "sc2/f_rbc09.dat"
    },
    "sha256": "f2795a5365563228d65c96f9df1c6ae61ea05b903bcdd53e2ffad74046111672"
   },
   {
    "name": "raw/ooe/palette_DA01C.bin",
    "from": "ooe",
    "get": {
     "offset": "0xDA01C",
     "size": 68
    },
    "size": 68,
    "sha256": "c330017470b65d370753acb9cff6b22b020b8928844b0786c748c9af0aecf6ca"
   },
   {
    "name": "raw/ooe/palette_DA14C.bin",
    "from": "ooe",
    "get": {
     "offset": "0xDA14C",
     "size": 68
    },
    "size": 68,
    "sha256": "36ae7fbd9a3f2d76cc90acb9759b1634f1b817a300a624983784de0e93b98038"
   }
  ]
 },
 "overlays": [
  {
   "id": "glyph-table",
   "target": "dlc:01/data/item/glyphset_dlc01.dat",
   "build": {
    "kind": "table-row",
    "params": {
     "from": "dlc:07/data/item/glyphset_dlc07.dat",
     "from_sha256": "87b2afc710b7d977493ed16b2fbe682ac1391fbfe22c87441f622d910eb7a1e9",
     "magic": "GLYP",
     "version": 1,
     "size": 62,
     "first": 8,
     "rows": [
      {
       "row": 0,
       "check": [
        [
         0,
         "u32",
         0
        ],
        [
         4,
         "u32",
         0
        ],
        [
         8,
         "u32",
         0
        ],
        [
         46,
         "u32",
         32
        ],
        [
         50,
         "u16",
         26
        ],
        [
         56,
         "u16",
         111
        ]
       ],
       "set": [
        [
         4,
         "u32",
         0
        ],
        [
         8,
         "u32",
         0
        ],
        [
         16,
         "u16",
         0
        ],
        [
         32,
         "u16",
         65476
        ],
        [
         34,
         "u16",
         65386
        ],
        [
         40,
         "u16",
         40
        ],
        [
         60,
         "u16",
         4
        ]
       ]
      },
      {
       "row": 0,
       "check": [
        [
         0,
         "u32",
         0
        ],
        [
         4,
         "u32",
         0
        ],
        [
         8,
         "u32",
         0
        ],
        [
         46,
         "u32",
         32
        ],
        [
         50,
         "u16",
         26
        ],
        [
         56,
         "u16",
         111
        ]
       ],
       "set": [
        [
         4,
         "u32",
         1
        ],
        [
         8,
         "u32",
         1
        ],
        [
         16,
         "u16",
         0
        ],
        [
         32,
         "u16",
         0
        ],
        [
         34,
         "u16",
         0
        ],
        [
         40,
         "u16",
         80
        ],
        [
         60,
         "u16",
         4
        ]
       ]
      }
     ]
    }
   },
   "sha256": "f7d19d1f485f7a1f4e3f1cfd89d290e5d94419e9d2be0041b6ddc76d2d1ad6c6",
   "new": true
  },
  {
   "id": "text-de",
   "target": "dlc:01/data/text/textres01_de.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "Refectio"
      ],
      [
       14,
       0,
       "Regeneriert 20 Sekunden lang\nnach und nach HP."
      ],
      [
       13,
       1,
       "Arma Custos"
      ],
      [
       14,
       1,
       "Der dritte Kopf des Zerberus erh\u00f6ht\n60 Sek. lang STR, mehr bei wenig HP."
      ]
     ]
    }
   },
   "sha256": "206efcc505c38e988d391aa6b12d2f8131872aca63cc37dea1a7d44e5970cbb1",
   "expect_sha256": "ee416fb02825d02660227170483c6c6e1b1c06f8124092e8dd9d1dd68558416c"
  },
  {
   "id": "text-en",
   "target": "dlc:01/data/text/textres01_en.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "Refectio"
      ],
      [
       14,
       0,
       "Slowly restores HP over\n20 seconds."
      ],
      [
       13,
       1,
       "Arma Custos"
      ],
      [
       14,
       1,
       "The third head of Cerberus raises\nSTR for 60 s, more at low HP."
      ]
     ]
    }
   },
   "sha256": "52bbe7aa2b34d60e56ed84ec63d7c2a3ac2c45c09d655f6bee264a366d37a3d6",
   "expect_sha256": "0b25da5cd218c1a1a7390421af68fb4c5f8836829774da901b7b7168540dd37b"
  },
  {
   "id": "text-es",
   "target": "dlc:01/data/text/textres01_es.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "Refectio"
      ],
      [
       14,
       0,
       "Restablece poco a poco el\nPoder Sanador durante 20 s."
      ],
      [
       13,
       1,
       "Arma Custos"
      ],
      [
       14,
       1,
       "La tercera cabeza de Cerbero\naumenta la FZA 60 s, m\u00e1s si\nqueda poco Poder Sanador."
      ]
     ]
    }
   },
   "sha256": "1595d22530964df5229b699b1f40bef0b4219faec7a693b17bed86a06d06fcf2",
   "expect_sha256": "c77e20e128f2ddbf2ab9cb7367e8427477790a9bd7881e170d7275293911ffe5"
  },
  {
   "id": "text-fr",
   "target": "dlc:01/data/text/textres01_fr.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "Refectio"
      ],
      [
       14,
       0,
       "Restaure peu \u00e0 peu les PV\npendant 20 secondes."
      ],
      [
       13,
       1,
       "Arma Custos"
      ],
      [
       14,
       1,
       "La troisi\u00e8me t\u00eate de Cerb\u00e8re\naugmente FOR 60 s, plus si\nles PV sont bas."
      ]
     ]
    }
   },
   "sha256": "28447a1f5c0b76a5df420c47dd1f31ff781b0638e9742e71c7d54eaf86f8afe3",
   "expect_sha256": "b853db6a69292bcf6756241b2348b02e48017a2bfcb155fcc593f0981adf95c4"
  },
  {
   "id": "text-it",
   "target": "dlc:01/data/text/textres01_it.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "Refectio"
      ],
      [
       14,
       0,
       "Ripristina gradualmente i PS\nper 20 secondi."
      ],
      [
       13,
       1,
       "Arma Custos"
      ],
      [
       14,
       1,
       "La terza testa di Cerbero aumenta\nFOR per 60 s, di pi\u00f9 con pochi PS."
      ]
     ]
    }
   },
   "sha256": "1de0aa375ca35327f29e2a5d8dab77ca7e802288f6cbd9c234983f106e33804d",
   "expect_sha256": "0b96916ea55957533f3dab8e8a1da5b637bed9728723da593c1391e638dd5b98"
  },
  {
   "id": "text-ja",
   "target": "dlc:01/data/text/textres01_ja.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "strings": [
      [
       13,
       0,
       "\u30ec\u30d5\u30a7\u30af\u30c6\u30a3\u30aa"
      ],
      [
       14,
       0,
       "20\u79d2\u304b\u3051\u3066\u5c11\u3057\u305a\u3064\n\u30c0\u30e1\u30fc\u30b8\u3092\u56de\u5fa9\u3059\u308b\u5370\u8853"
      ],
      [
       13,
       1,
       "\u30a2\u30eb\u30de\u30fb\u30af\u30b9\u30c8\u30b9"
      ],
      [
       14,
       1,
       "\uff16\uff10\u79d2\u9593\uff33\uff34\uff32\u30a2\u30c3\u30d7\n\uff28\uff30\u304c\u5c11\u306a\u3044\u307b\u3069\u52b9\u679c\u5927"
      ]
     ]
    }
   },
   "sha256": "7fcc6264828f888fabdf119abd1d0efbb4c630abad6c3653d5b22ffc943fe2af",
   "expect_sha256": "f3c1d8235ead6406270f1c4f4b9cd01f4cf4dfbc40a18ad6595ec4e29d47f5bc"
  },
  {
   "id": "chests-normal-purple",
   "target": "dlc:01/data/stage/stage00_04_set.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 5,
     "expect_chests": 5,
     "add": [
      [
       9,
       8,
       30
      ]
     ]
    }
   },
   "sha256": "f512497ce636853da9772d1fa5222eccebf0754387266c984e7eb8715aacbb17",
   "expect_sha256": "449012134dfa4c9c35663fa6e34b6aecfefe1235fe748c234afbcee310e72ef6"
  },
  {
   "id": "chests-normal-boss",
   "target": "dlc:01/data/stage/stage00_04_set.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "expect_chests": 1,
     "add": [
      [
       9,
       8,
       100
      ],
      [
       9,
       9,
       50
      ]
     ]
    }
   },
   "sha256": "28eee10fdc07c12ca84a96774f04c24507b975b7daec66d29d694a3d2b4983a6",
   "expect_sha256": "f512497ce636853da9772d1fa5222eccebf0754387266c984e7eb8715aacbb17"
  },
  {
   "id": "chests-hard-purple",
   "target": "dlc:01/data/stage/stage00_04_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 5,
     "expect_chests": 5,
     "add": [
      [
       9,
       8,
       30
      ]
     ]
    }
   },
   "sha256": "66cf7e80701795513a2ccc2529fad909f0a81bfd532727d5471f416e52f0c565",
   "expect_sha256": "33eea4cfde4a12fc610f8e8aafd297c2c81298b762a2042bad9efb3f4726f9c6"
  },
  {
   "id": "chests-hard-boss",
   "target": "dlc:01/data/stage/stage00_04_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "expect_chests": 1,
     "add": [
      [
       9,
       8,
       100
      ],
      [
       9,
       9,
       50
      ]
     ]
    }
   },
   "sha256": "d9c017d0a0e0b8bac18d220865e6860c4aba2acb8b631c3cd864a91f2a91a3b3",
   "expect_sha256": "66cf7e80701795513a2ccc2529fad909f0a81bfd532727d5471f416e52f0c565"
  },
  {
   "id": "art-own-c_rfx00.col",
   "target": "data/opd/skill/rfx/c_rfx00.col",
   "new": true,
   "build": {
    "kind": "ooe-refectio-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "wisp_frames": 8,
     "fleck0": 20,
     "fleck_frames": 6,
     "smoke_band0": 26,
     "smoke_bands": 10
    },
    "output": "c_rfx00.col"
   },
   "sha256": "6e23eba5912bf977b0013624d72f37f24f552c03326d5db1913c4705c2aa8e1a",
   "enabled_if": "res.ooe=absent"
  },
  {
   "id": "art-own-f_rfx00.csr",
   "target": "data/opd/skill/rfx/f_rfx00.csr",
   "new": true,
   "build": {
    "kind": "ooe-refectio-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "wisp_frames": 8,
     "fleck0": 20,
     "fleck_frames": 6,
     "smoke_band0": 26,
     "smoke_bands": 10
    },
    "output": "f_rfx00.csr"
   },
   "sha256": "4ca3f53dbe542bc709a2defb92c88792744b8ebfba132689d8c8aeafce44a04b",
   "enabled_if": "res.ooe=absent"
  },
  {
   "id": "art-own-f_rfx00_1.csr",
   "target": "data/opd/skill/rfx/f_rfx00_1.csr",
   "new": true,
   "build": {
    "kind": "ooe-refectio-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "wisp_frames": 8,
     "fleck0": 20,
     "fleck_frames": 6,
     "smoke_band0": 26,
     "smoke_bands": 10
    },
    "output": "f_rfx00_1.csr"
   },
   "sha256": "3602f5ff17ec32ab9ec63aa357855b4348f39c26008dd7904bfd8c9ae0a1efbd",
   "enabled_if": "res.ooe=absent"
  },
  {
   "id": "art-own-f_rfx00_2.csr",
   "target": "data/opd/skill/rfx/f_rfx00_2.csr",
   "new": true,
   "build": {
    "kind": "ooe-refectio-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "wisp_frames": 8,
     "fleck0": 20,
     "fleck_frames": 6,
     "smoke_band0": 26,
     "smoke_bands": 10
    },
    "output": "f_rfx00_2.csr"
   },
   "sha256": "31bf9504d8e266b3a41434270a95126f484dbd8c4e5685985fe8cfde3a0d99fe",
   "enabled_if": "res.ooe=absent"
  },
  {
   "id": "art-own-f_rfx00_3.csr",
   "target": "data/opd/skill/rfx/f_rfx00_3.csr",
   "new": true,
   "build": {
    "kind": "ooe-refectio-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "wisp_frames": 8,
     "fleck0": 20,
     "fleck_frames": 6,
     "smoke_band0": 26,
     "smoke_bands": 10
    },
    "output": "f_rfx00_3.csr"
   },
   "sha256": "5e7f5974870921849727fd9f8f583f265f4564a17e4f69ad85ba5b4facd2d827",
   "enabled_if": "res.ooe=absent"
  },
  {
   "id": "art-own-p_rfx00.opd",
   "target": "data/opd/skill/rfx/p_rfx00.opd",
   "new": true,
   "build": {
    "kind": "ooe-refectio-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "wisp_frames": 8,
     "fleck0": 20,
     "fleck_frames": 6,
     "smoke_band0": 26,
     "smoke_bands": 10
    },
    "output": "p_rfx00.opd"
   },
   "sha256": "0d917f9f94b599ce0239c47c4768e7f492c04e79181644b9d7cef9e667b18620",
   "enabled_if": "res.ooe=absent"
  },
  {
   "id": "art-ooe-c_rfx00.col",
   "target": "data/opd/skill/rfx/c_rfx00.col",
   "new": true,
   "build": {
    "kind": "ooe-refectio-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "wisp_frames": 8,
     "fleck0": 20,
     "fleck_frames": 6,
     "smoke_band0": 26,
     "smoke_bands": 10
    },
    "output": "c_rfx00.col"
   },
   "sha256": "c3502931d9db1ff67d5e114a27df734155ac68750fc49f8b4f9018695bab295e",
   "enabled_if": "res.ooe=ready"
  },
  {
   "id": "art-ooe-f_rfx00.csr",
   "target": "data/opd/skill/rfx/f_rfx00.csr",
   "new": true,
   "build": {
    "kind": "ooe-refectio-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "wisp_frames": 8,
     "fleck0": 20,
     "fleck_frames": 6,
     "smoke_band0": 26,
     "smoke_bands": 10
    },
    "output": "f_rfx00.csr"
   },
   "sha256": "3b2bed0257e59588b286252c92a32a56bd2b0f1d462a65cfad83de270f8c2841",
   "enabled_if": "res.ooe=ready"
  },
  {
   "id": "art-ooe-f_rfx00_1.csr",
   "target": "data/opd/skill/rfx/f_rfx00_1.csr",
   "new": true,
   "build": {
    "kind": "ooe-refectio-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "wisp_frames": 8,
     "fleck0": 20,
     "fleck_frames": 6,
     "smoke_band0": 26,
     "smoke_bands": 10
    },
    "output": "f_rfx00_1.csr"
   },
   "sha256": "4f05acf03ce521dcc29ca42d6e4a7f8fd013e1b0c4f78f3291ecaf92a4695344",
   "enabled_if": "res.ooe=ready"
  },
  {
   "id": "art-ooe-p_rfx00.opd",
   "target": "data/opd/skill/rfx/p_rfx00.opd",
   "new": true,
   "build": {
    "kind": "ooe-refectio-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "wisp_frames": 8,
     "fleck0": 20,
     "fleck_frames": 6,
     "smoke_band0": 26,
     "smoke_bands": 10
    },
    "output": "p_rfx00.opd"
   },
   "sha256": "52c0d34997f0d7b571cb21802c5a54b06128f6bae5739d3af8eac0ed0126b521",
   "enabled_if": "res.ooe=ready"
  },
  {
   "id": "art-ooe-c_acx00.col",
   "target": "data/opd/skill/acx/c_acx00.col",
   "new": true,
   "build": {
    "kind": "ooe-arma-custos-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "head0": 12
    },
    "output": "c_acx00.col"
   },
   "sha256": "4a35752dde5dac026be8ae3384601d0087b5756e73d9a90b3c767e1cb0a953de",
   "enabled_if": "res.ooe=ready"
  },
  {
   "id": "art-ooe-f_acx00.csr",
   "target": "data/opd/skill/acx/f_acx00.csr",
   "new": true,
   "build": {
    "kind": "ooe-arma-custos-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "head0": 12
    },
    "output": "f_acx00.csr"
   },
   "sha256": "bbee3a28ba1ffc34375869dbda5735302be22c195cec954aa041dd62caa67ecc",
   "enabled_if": "res.ooe=ready"
  },
  {
   "id": "art-ooe-f_acx00_1.csr",
   "target": "data/opd/skill/acx/f_acx00_1.csr",
   "new": true,
   "build": {
    "kind": "ooe-arma-custos-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "head0": 12
    },
    "output": "f_acx00_1.csr"
   },
   "sha256": "7609139414934f19db9192e06ea6faf1bd40a26efd9b5a8737cd77b5af93d920",
   "enabled_if": "res.ooe=ready"
  },
  {
   "id": "art-ooe-f_acx00_2.csr",
   "target": "data/opd/skill/acx/f_acx00_2.csr",
   "new": true,
   "build": {
    "kind": "ooe-arma-custos-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "head0": 12
    },
    "output": "f_acx00_2.csr"
   },
   "sha256": "0f0e0bdbbe902ab1caef6db21385e1a639098d7a1161b2780a6607d72e8da1de",
   "enabled_if": "res.ooe=ready"
  },
  {
   "id": "art-ooe-p_acx00.opd",
   "target": "data/opd/skill/acx/p_acx00.opd",
   "new": true,
   "build": {
    "kind": "ooe-arma-custos-art",
    "params": {
     "ring_frames": 6,
     "ring_a0": 0,
     "ring_b0": 6,
     "head0": 12
    },
    "output": "p_acx00.opd"
   },
   "sha256": "6edb97fd24b2371afad85cf45a8652cd945672920693f01d22884290d393a88a",
   "enabled_if": "res.ooe=ready"
  }
 ],
 "features": [
  {
   "id": "refectio",
   "families": [
    "wrexxial"
   ],
   "settings": {
    "glyph_index": 8,
    "ticks": 20,
    "tick_seconds": 1.0,
    "ring_frames": 6,
    "ring_a0": 0,
    "ring_b0": 6,
    "wisp_frames": 8,
    "fleck0": 20,
    "fleck_frames": 6,
    "smoke_band0": 26,
    "smoke_bands": 10,
    "ring_step_frames": 2,
    "wisp_step_frames": 3,
    "ring_b_delay_frames": 2,
    "wisp_every_frames": 4,
    "ring_offset_y": -6,
    "wisp_offset_y": 4,
    "wisp_spread_x": 8,
    "wisp_spread_y": 4,
    "wisp_rise_min": 2,
    "wisp_rise_max": 3,
    "wisp_drift": 0.5
   }
  },
  {
   "id": "arma-custos",
   "families": [
    "wrexxial"
   ],
   "settings": {
    "glyph_index": 9,
    "seconds": 60,
    "str_level1": 10,
    "str_max": 25,
    "missing_hp_bonus": 1.5,
    "custos_pair_multiplier": 1.5,
    "custos_item_a": 188,
    "custos_item_b": 189,
    "mastery_every_seconds": 1.5,
    "ring_frames": 6,
    "ring_a0": 0,
    "ring_b0": 6,
    "head0": 12,
    "ring_step": 2,
    "ring_b_delay": 4,
    "head_step": 3,
    "head_offset_x": -20,
    "head_offset_y": -42,
    "head_opacity": 0.75,
    "head_loop_0": 0,
    "head_loop_1": 1,
    "head_loop_2": 0,
    "head_loop_3": 1,
    "head_loop_4": 0,
    "head_loop_5": 1,
    "head_loop_6": 2,
    "head_loop_7": 1,
    "head_loop_8": 0,
    "head_loop_9": 1,
    "head_loop_10": 0,
    "head_loop_11": 1
   }
  }
 ],
 "groups": []
}

========== nathan.hodmod ==========
{
 "format": "hodmod",
 "format_version": 1,
 "id": "nathan",
 "version": 3,
 "title": "Nathan Graves (Circle of the Moon)",
 "summary": "By Dana (Discord: danacrysalis), CVHDmods, ported with permission. Nathan Graves as a 12th character: the Hunter Whip, Circle of the Moon's Dual Set-up System (10 Action and 10 Attribute cards, all 100 pairs, Card Swap) and the Tackle. Cards drop from enemies and Hard boss chests. His sprites, sounds and code module are made on your machine from your own CotM USA ROM and Simon Belmont DLC; his module's code is compiled on your PC (clone building); the HoD proxy runs his DSS. Needs the Simon Belmont DLC.",
 "author": "Dana (danacrysalis), ported by HoD Map Editor",
 "made_with": {
  "tool": "make_hodmods.py",
  "version": "0.5.1-SUPERALPHA"
 },
 "online": "safe",
 "backup": [
  "saves"
 ],
 "warning": "Saves that hold Nathan, his cards or the Hunter Whip may not load right once this mod is off. Your saves are backed up each time you turn it on.",
 "needs": [
  "packages",
  "resources",
  "cotm-convert",
  "file-overlay",
  "table-edit",
  "sprite-edit",
  "nathan-dss",
  "card-icon"
 ],
 "touches": [
  "character-12",
  "soul-index-90-110",
  "weapon-index-145",
  "weapon-index-146",
  "martial-art-11",
  "permission-bit-0x800"
 ],
 "builds": [
  {
   "name": "wrexxial-v0.6.0-2d977c2",
   "family": "wrexxial",
   "tested": false
  },
  {
   "name": "wrexxial-v0.6.0",
   "family": "wrexxial",
   "tested": false
  }
 ],
 "resources": {
  "sources": [
   {
    "id": "cotm",
    "label": "Castlevania: Circle of the Moon (USA) ROM",
    "kind": "gba-rom",
    "required": true,
    "hint": "Your own USA ROM (.gba, or a .zip holding it). Other regions are not supported.",
    "accept": [
     {
      "id": "usa",
      "label": "USA (AAME)",
      "game_code": "AAME",
      "sha256": "ad9fabaf4398e0f4a2a095bacddc6c0dc7e139903b41e088ca3590c44b684da0"
     }
    ]
   }
  ],
  "files": [
   {
    "name": "raw/cotm/rom.gba",
    "from": "cotm",
    "get": {
     "offset": 0,
     "size": 8388608
    },
    "sha256": "ad9fabaf4398e0f4a2a095bacddc6c0dc7e139903b41e088ca3590c44b684da0",
    "size": 8388608
   }
  ]
 },
 "packages": [
  {
   "id": "nathan",
   "title": "Nathan Graves",
   "built_package": 17,
   "max_package": 63,
   "make": {
    "data/player/player_test12.def": {
     "kind": "def-clone",
     "params": {
      "from": "dlc:15/data/player/player_simon.def",
      "from_sha256": "f38d8d161cb7bc6e32cca3dd0c8b1c056359f20e4ea723ef36260cc8e38d89cd",
      "size": 164,
      "check": [
       [
        0,
        "u32",
        1
       ],
       [
        4,
        "u32",
        10
       ],
       [
        44,
        "u16",
        20476
       ],
       [
        108,
        "ascii:16",
        "Simon"
       ],
       [
        124,
        "ascii:16",
        "simon/p_simon"
       ],
       [
        139,
        "u8",
        0
       ],
       [
        140,
        "u8",
        2
       ],
       [
        48,
        "u32",
        194
       ]
      ],
      "set": [
       [
        4,
        "u32",
        12
       ],
       [
        108,
        "ascii:16",
        "Test12"
       ],
       [
        124,
        "ascii:16",
        "nathan/p_nathan"
       ],
       [
        96,
        "u32",
        1741
       ],
       [
        100,
        "u32",
        1742
       ],
       [
        52,
        "u32",
        197
       ],
       [
        48,
        "u32",
        196
       ]
      ],
      "bits": [
       [
        44,
        "u16",
        13056,
        3
       ]
      ],
      "text_ids": [
       8,
       12,
       16
      ],
      "cut": 140,
      "append": [
       [
        "u8",
        1
       ],
       [
        "u8",
        20
       ],
       [
        "u16",
        0
       ],
       [
        "u32",
        1741
       ],
       [
        "u32",
        1742
       ],
       [
        "u32",
        1743
       ],
       [
        "u32",
        1744
       ],
       [
        "u32",
        1745
       ],
       [
        "u32",
        1746
       ],
       [
        "u32",
        1747
       ],
       [
        "u32",
        1748
       ],
       [
        "u32",
        1749
       ],
       [
        "u32",
        1750
       ],
       [
        "u32",
        1751
       ],
       [
        "u32",
        1753
       ],
       [
        "u32",
        1754
       ],
       [
        "u32",
        1755
       ],
       [
        "u32",
        1756
       ],
       [
        "u32",
        1757
       ],
       [
        "u32",
        1758
       ],
       [
        "u32",
        1759
       ],
       [
        "u32",
        1760
       ],
       [
        "u32",
        1761
       ]
      ]
     }
    },
    "data/item/weaponset_dlc17.dat": {
     "kind": "table-row",
     "params": {
      "from": "dlc:15/data/item/weaponset_dlc15.dat",
      "from_sha256": "2dd99dd04e998de2251ed52b150ec2310b1385836b1ce3b89a31ef023eed3a26",
      "magic": "WEPN",
      "version": 3,
      "size": 150,
      "first": 145,
      "rows": [
       {
        "row": 0,
        "check": [
         [
          56,
          "u32",
          512
         ],
         [
          120,
          "u32",
          4289506218
         ]
        ],
        "fill": [
         [
          84,
          64,
          255
         ]
        ],
        "set": [
         [
          56,
          "u32",
          2048
         ],
         [
          120,
          "u32",
          4294111728
         ],
         [
          128,
          "u32",
          4294111728
         ]
        ]
       },
       {
        "row": 0,
        "check": [
         [
          56,
          "u32",
          512
         ]
        ],
        "fill": [
         [
          12,
          4,
          0
         ],
         [
          18,
          24,
          0
         ],
         [
          68,
          16,
          0
         ],
         [
          84,
          64,
          255
         ]
        ],
        "set": [
         [
          56,
          "u32",
          2048
         ],
         [
          60,
          "u32",
          1
         ],
         [
          64,
          "u32",
          1
         ]
        ]
       }
      ]
     }
    },
    "data/item/soulset_dlc17.dat": {
     "kind": "table-row",
     "params": {
      "magic": "SOUL",
      "version": 1,
      "size": 60,
      "first": 90,
      "rows": [
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851968
         ],
         [
          8,
          "u32",
          917504
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851969
         ],
         [
          8,
          "u32",
          917505
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851970
         ],
         [
          8,
          "u32",
          917506
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851971
         ],
         [
          8,
          "u32",
          917507
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851972
         ],
         [
          8,
          "u32",
          917508
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851973
         ],
         [
          8,
          "u32",
          917509
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851974
         ],
         [
          8,
          "u32",
          917510
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851975
         ],
         [
          8,
          "u32",
          917511
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851976
         ],
         [
          8,
          "u32",
          917512
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851977
         ],
         [
          8,
          "u32",
          917513
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851978
         ],
         [
          8,
          "u32",
          917514
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851968
         ],
         [
          8,
          "u32",
          917504
         ],
         [
          12,
          "u32",
          0
         ],
         [
          16,
          "u16",
          0
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          0
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851979
         ],
         [
          8,
          "u32",
          917515
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851980
         ],
         [
          8,
          "u32",
          917516
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851981
         ],
         [
          8,
          "u32",
          917517
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851982
         ],
         [
          8,
          "u32",
          917518
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851983
         ],
         [
          8,
          "u32",
          917519
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851984
         ],
         [
          8,
          "u32",
          917520
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851985
         ],
         [
          8,
          "u32",
          917521
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851986
         ],
         [
          8,
          "u32",
          917522
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851987
         ],
         [
          8,
          "u32",
          917523
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       }
      ]
     }
    },
    "data/text/textres17_de.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "de",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "J\u00e4gerpeitsche"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "Eine robuste Lederpeitsche,\ndie Waffe eines ge\u00fcbten\nVampirj\u00e4gers."
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "Nathan Graves"
        }
       ],
       [
        7,
        {
         "text": "Sch\u00fcler von Morris Baldwin,\nein Vampirj\u00e4ger mit\nder J\u00e4gerpeitsche."
        }
       ],
       [
        8,
        {
         "text": "Nathan"
        }
       ],
       [
        13,
        {
         "text": "Merkur"
        }
       ],
       [
        13,
        {
         "text": "Salamander"
        }
       ],
       [
        13,
        {
         "text": "Serpent"
        }
       ],
       [
        13,
        {
         "text": "Mandragora"
        }
       ],
       [
        13,
        {
         "text": "Golem"
        }
       ],
       [
        13,
        {
         "text": "Cockatrice"
        }
       ],
       [
        13,
        {
         "text": "Manticore"
        }
       ],
       [
        13,
        {
         "text": "Griffin"
        }
       ],
       [
        13,
        {
         "text": "Thunderbird"
        }
       ],
       [
        13,
        {
         "text": "Unicorn"
        }
       ],
       [
        13,
        {
         "text": "Black Dog"
        }
       ],
       [
        13,
        {
         "text": "Venus"
        }
       ],
       [
        13,
        {
         "text": "Jupiter"
        }
       ],
       [
        13,
        {
         "text": "Mars"
        }
       ],
       [
        13,
        {
         "text": "Diana"
        }
       ],
       [
        13,
        {
         "text": "Apollo"
        }
       ],
       [
        13,
        {
         "text": "Neptune"
        }
       ],
       [
        13,
        {
         "text": "Saturn"
        }
       ],
       [
        13,
        {
         "text": "Uranus"
        }
       ],
       [
        13,
        {
         "text": "Pluto"
        }
       ],
       [
        13,
        {
         "text": "Rempler"
        }
       ],
       [
        14,
        {
         "text": "Aktionskarte. Mit einer Attribut-\nkarte kombinieren; RB schaltet DSS.\nMP-Verbrauch pro Peitschenhieb."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Verst\u00e4rkungs-Aktionskarte.\nRB schaltet Statusboni um.\nVerbraucht MP, solange aktiv."
        }
       ],
       [
        14,
        {
         "text": "Schild-Aktionskarte.\nRB schaltet den Schild um.\nVerbraucht MP, solange aktiv."
        }
       ],
       [
        14,
        {
         "text": "Waffen-Aktionskarte.\nRB schaltet die Waffe um.\nVerbraucht MP pro Angriff."
        }
       ],
       [
        14,
        {
         "text": "Geschoss-Aktionskarte.\nRB schaltet Peitschengeschosse um.\nVerbraucht MP pro Peitschenhieb."
        }
       ],
       [
        14,
        {
         "text": "Explosions-Aktionskarte.\nRB wirkt den Zauber direkt.\nMP-Verbrauch pro Zauber."
        }
       ],
       [
        14,
        {
         "text": "Resistenz-Aktionskarte.\nRB schaltet eine Resistenz um.\nVerbraucht MP, solange aktiv."
        }
       ],
       [
        14,
        {
         "text": "Vertrauten-Aktionskarte.\nRB schaltet den Vertrauten um.\nMP-Verbrauch pro Angriff."
        }
       ],
       [
        14,
        {
         "text": "Beschw\u00f6rungs-Aktionskarte.\nRB wirkt die Beschw\u00f6rung.\nMP-Verbrauch pro Beschw\u00f6rung."
        }
       ],
       [
        14,
        {
         "text": "Spezial-Aktionskarte.\nSalamander: RB wirkt Item Crash.\nSonst: RB schaltet den Effekt."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "Schulterangriff nach vorn, der\nGegner auf dem Weg trifft."
        }
       ]
      ]
     }
    },
    "data/text/textres17_en.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "en",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "Hunter Whip"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "A sturdy leather whip, the\nweapon of a trained vampire\nhunter."
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "Nathan Graves"
        }
       ],
       [
        7,
        {
         "text": "Morris Baldwin's student,\na vampire hunter armed\nwith the Hunter Whip."
        }
       ],
       [
        8,
        {
         "text": "Nathan"
        }
       ],
       [
        13,
        {
         "text": "Mercury"
        }
       ],
       [
        13,
        {
         "text": "Salamander"
        }
       ],
       [
        13,
        {
         "text": "Serpent"
        }
       ],
       [
        13,
        {
         "text": "Mandragora"
        }
       ],
       [
        13,
        {
         "text": "Golem"
        }
       ],
       [
        13,
        {
         "text": "Cockatrice"
        }
       ],
       [
        13,
        {
         "text": "Manticore"
        }
       ],
       [
        13,
        {
         "text": "Griffin"
        }
       ],
       [
        13,
        {
         "text": "Thunderbird"
        }
       ],
       [
        13,
        {
         "text": "Unicorn"
        }
       ],
       [
        13,
        {
         "text": "Black Dog"
        }
       ],
       [
        13,
        {
         "text": "Venus"
        }
       ],
       [
        13,
        {
         "text": "Jupiter"
        }
       ],
       [
        13,
        {
         "text": "Mars"
        }
       ],
       [
        13,
        {
         "text": "Diana"
        }
       ],
       [
        13,
        {
         "text": "Apollo"
        }
       ],
       [
        13,
        {
         "text": "Neptune"
        }
       ],
       [
        13,
        {
         "text": "Saturn"
        }
       ],
       [
        13,
        {
         "text": "Uranus"
        }
       ],
       [
        13,
        {
         "text": "Pluto"
        }
       ],
       [
        13,
        {
         "text": "Tackle"
        }
       ],
       [
        14,
        {
         "text": "Action Card. Pair with an\nAttribute Card. RB toggles DSS.\nMP is consumed per whip swing."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Enhancement Action Card.\nRB toggles stat boosts.\nConsumes MP while active."
        }
       ],
       [
        14,
        {
         "text": "Shield Action Card.\nRB toggles the equipped shield.\nConsumes MP while active."
        }
       ],
       [
        14,
        {
         "text": "Weapon Action Card.\nRB toggles the equipped weapon.\nConsumes MP per attack."
        }
       ],
       [
        14,
        {
         "text": "Projectile Action Card.\nRB toggles whip projectiles.\nConsumes MP per whip swing."
        }
       ],
       [
        14,
        {
         "text": "Explosive Action Card.\nRB casts the equipped spell directly.\nMP is consumed once per cast."
        }
       ],
       [
        14,
        {
         "text": "Resistance Action Card.\nRB toggles a damage resistance.\nConsumes MP while active."
        }
       ],
       [
        14,
        {
         "text": "Familiar Action Card.\nRB toggles the equipped familiar.\nConsumes MP per familiar attack."
        }
       ],
       [
        14,
        {
         "text": "Summoning Action Card.\nRB casts the equipped summon.\nConsumes MP once per cast."
        }
       ],
       [
        14,
        {
         "text": "Special Action Card.\nSalamander: RB casts Item Crash.\nOther pairs: RB toggles the effect."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "Dash forward with a shoulder\ncharge that strikes foes in your\npath."
        }
       ]
      ]
     }
    },
    "data/text/textres17_es.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "es",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "L\u00e1tigo del cazador"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "Un s\u00f3lido l\u00e1tigo de cuero,\nel arma de un cazador de\nvampiros experto."
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "Nathan Graves"
        }
       ],
       [
        7,
        {
         "text": "Disc\u00edpulo de Morris Baldwin,\ncazavampiros armado con\nel L\u00e1tigo del cazador."
        }
       ],
       [
        8,
        {
         "text": "Nathan"
        }
       ],
       [
        13,
        {
         "text": "Mercurio"
        }
       ],
       [
        13,
        {
         "text": "Salamandra"
        }
       ],
       [
        13,
        {
         "text": "Serpent"
        }
       ],
       [
        13,
        {
         "text": "Mandragora"
        }
       ],
       [
        13,
        {
         "text": "Golem"
        }
       ],
       [
        13,
        {
         "text": "Cockatrice"
        }
       ],
       [
        13,
        {
         "text": "Manticore"
        }
       ],
       [
        13,
        {
         "text": "Griffin"
        }
       ],
       [
        13,
        {
         "text": "Thunderbird"
        }
       ],
       [
        13,
        {
         "text": "Unicorn"
        }
       ],
       [
        13,
        {
         "text": "Black Dog"
        }
       ],
       [
        13,
        {
         "text": "Venus"
        }
       ],
       [
        13,
        {
         "text": "Jupiter"
        }
       ],
       [
        13,
        {
         "text": "Mars"
        }
       ],
       [
        13,
        {
         "text": "Diana"
        }
       ],
       [
        13,
        {
         "text": "Apollo"
        }
       ],
       [
        13,
        {
         "text": "Neptune"
        }
       ],
       [
        13,
        {
         "text": "Saturn"
        }
       ],
       [
        13,
        {
         "text": "Uranus"
        }
       ],
       [
        13,
        {
         "text": "Pluto"
        }
       ],
       [
        13,
        {
         "text": "Placaje"
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n. Comb\u00ednala con\nuna carta de atributo. RB: DSS.\nGasta PM con cada latigazo."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de mejora.\nRB activa mejoras de atributos.\nGasta PM mientras est\u00e1 activa."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de escudo.\nRB activa el escudo equipado.\nGasta PM mientras est\u00e1 activa."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de arma.\nRB activa el arma equipada.\nGasta PM con cada ataque."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de proyectil.\nRB activa los disparos del l\u00e1tigo.\nGasta PM con cada latigazo."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n explosiva.\nRB lanza el hechizo directamente.\nGasta PM con cada hechizo."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de resistencia.\nRB activa una resistencia.\nGasta PM mientras est\u00e1 activa."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de familiar.\nRB activa el familiar equipado.\nGasta PM con cada ataque."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de invocaci\u00f3n.\nRB lanza la invocaci\u00f3n equipada.\nGasta PM con cada invocaci\u00f3n."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n especial.\nSalamandra: RB lanza Item Crash.\nOtras: RB activa el efecto."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "Embiste hacia delante con el\nhombro y golpea a los enemigos."
        }
       ]
      ]
     }
    },
    "data/text/textres17_fr.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "fr",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "Fouet du chasseur"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "Un solide fouet de cuir,\narme d'un chasseur de\nvampires aguerri."
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "Nathan Graves"
        }
       ],
       [
        7,
        {
         "text": "\u00c9l\u00e8ve de Morris Baldwin,\nchasseur de vampires arm\u00e9\ndu Fouet du chasseur."
        }
       ],
       [
        8,
        {
         "text": "Nathan"
        }
       ],
       [
        13,
        {
         "text": "Mercure"
        }
       ],
       [
        13,
        {
         "text": "Salamandre"
        }
       ],
       [
        13,
        {
         "text": "Serpent"
        }
       ],
       [
        13,
        {
         "text": "Mandragora"
        }
       ],
       [
        13,
        {
         "text": "Golem"
        }
       ],
       [
        13,
        {
         "text": "Cockatrice"
        }
       ],
       [
        13,
        {
         "text": "Manticore"
        }
       ],
       [
        13,
        {
         "text": "Griffin"
        }
       ],
       [
        13,
        {
         "text": "Thunderbird"
        }
       ],
       [
        13,
        {
         "text": "Unicorn"
        }
       ],
       [
        13,
        {
         "text": "Black Dog"
        }
       ],
       [
        13,
        {
         "text": "Venus"
        }
       ],
       [
        13,
        {
         "text": "Jupiter"
        }
       ],
       [
        13,
        {
         "text": "Mars"
        }
       ],
       [
        13,
        {
         "text": "Diana"
        }
       ],
       [
        13,
        {
         "text": "Apollo"
        }
       ],
       [
        13,
        {
         "text": "Neptune"
        }
       ],
       [
        13,
        {
         "text": "Saturn"
        }
       ],
       [
        13,
        {
         "text": "Uranus"
        }
       ],
       [
        13,
        {
         "text": "Pluto"
        }
       ],
       [
        13,
        {
         "text": "Charge"
        }
       ],
       [
        14,
        {
         "text": "Carte d'action. \u00c0 combiner avec\nune carte d'attribut. RB : DSS.\nCo\u00fbte des PM \u00e0 chaque coup."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action d'am\u00e9lioration.\nRB active les bonus de stats.\nConsomme des PM tant qu'active."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action de bouclier.\nRB active le bouclier \u00e9quip\u00e9.\nConsomme des PM tant qu'active."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action d'arme.\nRB active l'arme \u00e9quip\u00e9e.\nCo\u00fbte des PM \u00e0 chaque attaque."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action de projectile.\nRB active les tirs du fouet.\nCo\u00fbte des PM \u00e0 chaque coup."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action explosive.\nRB lance le sort directement.\nCo\u00fbte des PM \u00e0 chaque sort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action de r\u00e9sistance.\nRB active une r\u00e9sistance.\nConsomme des PM tant qu'active."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action de familier.\nRB active le familier \u00e9quip\u00e9.\nCo\u00fbte des PM \u00e0 chaque attaque."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action d'invocation.\nRB lance l'invocation \u00e9quip\u00e9e.\nCo\u00fbte des PM par invocation."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action sp\u00e9ciale.\nSalamandre : RB lance Item Crash.\nSinon : RB active l'effet."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "Foncez en avant d'un coup\nd'\u00e9paule qui frappe les ennemis."
        }
       ]
      ]
     }
    },
    "data/text/textres17_it.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "it",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "Frusta del cacciatore"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "Una robusta frusta di cuoio,\narma di un esperto\ncacciatore di vampiri."
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "Nathan Graves"
        }
       ],
       [
        7,
        {
         "text": "Allievo di Morris Baldwin,\ncacciatore di vampiri\ncon la Frusta del cacciatore."
        }
       ],
       [
        8,
        {
         "text": "Nathan"
        }
       ],
       [
        13,
        {
         "text": "Mercurio"
        }
       ],
       [
        13,
        {
         "text": "Salamandra"
        }
       ],
       [
        13,
        {
         "text": "Serpent"
        }
       ],
       [
        13,
        {
         "text": "Mandragora"
        }
       ],
       [
        13,
        {
         "text": "Golem"
        }
       ],
       [
        13,
        {
         "text": "Cockatrice"
        }
       ],
       [
        13,
        {
         "text": "Manticore"
        }
       ],
       [
        13,
        {
         "text": "Griffin"
        }
       ],
       [
        13,
        {
         "text": "Thunderbird"
        }
       ],
       [
        13,
        {
         "text": "Unicorn"
        }
       ],
       [
        13,
        {
         "text": "Black Dog"
        }
       ],
       [
        13,
        {
         "text": "Venus"
        }
       ],
       [
        13,
        {
         "text": "Jupiter"
        }
       ],
       [
        13,
        {
         "text": "Mars"
        }
       ],
       [
        13,
        {
         "text": "Diana"
        }
       ],
       [
        13,
        {
         "text": "Apollo"
        }
       ],
       [
        13,
        {
         "text": "Neptune"
        }
       ],
       [
        13,
        {
         "text": "Saturn"
        }
       ],
       [
        13,
        {
         "text": "Uranus"
        }
       ],
       [
        13,
        {
         "text": "Pluto"
        }
       ],
       [
        13,
        {
         "text": "Carica"
        }
       ],
       [
        14,
        {
         "text": "Carta azione. Da abbinare a una\ncarta attributo. RB: DSS.\nConsuma PM a ogni frustata."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta azione di potenziamento.\nRB attiva i bonus alle statistiche.\nConsuma PM finch\u00e9 \u00e8 attiva."
        }
       ],
       [
        14,
        {
         "text": "Carta azione scudo.\nRB attiva lo scudo equipaggiato.\nConsuma PM finch\u00e9 \u00e8 attiva."
        }
       ],
       [
        14,
        {
         "text": "Carta azione arma.\nRB attiva l'arma equipaggiata.\nConsuma PM a ogni attacco."
        }
       ],
       [
        14,
        {
         "text": "Carta azione proiettile.\nRB attiva i colpi della frusta.\nConsuma PM a ogni frustata."
        }
       ],
       [
        14,
        {
         "text": "Carta azione esplosiva.\nRB lancia l'incantesimo subito.\nConsuma PM a ogni lancio."
        }
       ],
       [
        14,
        {
         "text": "Carta azione resistenza.\nRB attiva una resistenza.\nConsuma PM finch\u00e9 \u00e8 attiva."
        }
       ],
       [
        14,
        {
         "text": "Carta azione famiglio.\nRB attiva il famiglio equipaggiato.\nConsuma PM a ogni attacco."
        }
       ],
       [
        14,
        {
         "text": "Carta azione evocazione.\nRB lancia l'evocazione.\nConsuma PM a ogni evocazione."
        }
       ],
       [
        14,
        {
         "text": "Carta azione speciale.\nSalamandra: RB lancia Item Crash.\nAltre: RB attiva l'effetto."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "Scatta in avanti con una spallata\nche colpisce i nemici sul cammino."
        }
       ]
      ]
     }
    },
    "data/text/textres17_ja.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "ja",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "\u30cf\u30f3\u30bf\u30fc\u30a6\u30a3\u30c3\u30d7"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "\u4e08\u592b\u306a\u9769\u306e\u97ad\u3002\n\u719f\u7df4\u3057\u305f\u30f4\u30a1\u30f3\u30d1\u30a4\u30a2\u30cf\u30f3\u30bf\u30fc\u306e\u6b66\u5668\u3002"
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "\u30cd\u30a4\u30b5\u30f3\u30fb\u30b0\u30ec\u30fc\u30d6\u30b9"
        }
       ],
       [
        7,
        {
         "text": "\u30e2\u30fc\u30ea\u30b9\u30fb\u30dc\u30fc\u30eb\u30c9\u30a6\u30a3\u30f3\u306e\u5f1f\u5b50\u3002\n\u30cf\u30f3\u30bf\u30fc\u30a6\u30a3\u30c3\u30d7\u3092\u64cd\u308b\n\u30f4\u30a1\u30f3\u30d1\u30a4\u30a2\u30cf\u30f3\u30bf\u30fc\u3002"
        }
       ],
       [
        8,
        {
         "text": "\u30cd\u30a4\u30b5\u30f3"
        }
       ],
       [
        13,
        {
         "text": "\u30de\u30fc\u30ad\u30e5\u30ea\u30fc"
        }
       ],
       [
        13,
        {
         "text": "\u30b5\u30e9\u30de\u30f3\u30c0\u30fc"
        }
       ],
       [
        13,
        {
         "text": "\u30b5\u30fc\u30da\u30f3\u30c8"
        }
       ],
       [
        13,
        {
         "text": "\u30de\u30f3\u30c9\u30e9\u30b4\u30e9"
        }
       ],
       [
        13,
        {
         "text": "\u30b4\u30fc\u30ec\u30e0"
        }
       ],
       [
        13,
        {
         "text": "\u30b3\u30ab\u30c8\u30ea\u30b9"
        }
       ],
       [
        13,
        {
         "text": "\u30de\u30f3\u30c6\u30a3\u30b3\u30a2"
        }
       ],
       [
        13,
        {
         "text": "\u30b0\u30ea\u30d5\u30a9\u30f3"
        }
       ],
       [
        13,
        {
         "text": "\u30b5\u30f3\u30c0\u30fc\u30d0\u30fc\u30c9"
        }
       ],
       [
        13,
        {
         "text": "\u30e6\u30cb\u30b3\u30fc\u30f3"
        }
       ],
       [
        13,
        {
         "text": "\u30d6\u30e9\u30c3\u30af\u30c9\u30c3\u30b0"
        }
       ],
       [
        13,
        {
         "text": "\u30f4\u30a3\u30fc\u30ca\u30b9"
        }
       ],
       [
        13,
        {
         "text": "\u30b8\u30e5\u30d4\u30bf\u30fc"
        }
       ],
       [
        13,
        {
         "text": "\u30de\u30fc\u30ba"
        }
       ],
       [
        13,
        {
         "text": "\u30c0\u30a4\u30a2\u30ca"
        }
       ],
       [
        13,
        {
         "text": "\u30a2\u30dd\u30ed"
        }
       ],
       [
        13,
        {
         "text": "\u30cd\u30d7\u30c1\u30e5\u30fc\u30f3"
        }
       ],
       [
        13,
        {
         "text": "\u30b5\u30bf\u30fc\u30f3"
        }
       ],
       [
        13,
        {
         "text": "\u30a6\u30e9\u30cc\u30b9"
        }
       ],
       [
        13,
        {
         "text": "\u30d7\u30eb\u30fc\u30c8"
        }
       ],
       [
        13,
        {
         "text": "\u30bf\u30c3\u30af\u30eb"
        }
       ],
       [
        14,
        {
         "text": "\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\u5c5e\u6027\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3001RB\u3067DSS\u3092\u5207\u66ff\u3002\n\u30e0\u30c1\u653b\u6483\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5f37\u5316\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u80fd\u529b\u5f37\u5316\u3092\u5207\u66ff\u3002\n\u767a\u52d5\u4e2d\u306fMP\u3092\u6d88\u8cbb\u3057\u7d9a\u3051\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u76fe\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u88c5\u5099\u4e2d\u306e\u76fe\u3092\u5207\u66ff\u3002\n\u767a\u52d5\u4e2d\u306fMP\u3092\u6d88\u8cbb\u3057\u7d9a\u3051\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u6b66\u5668\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u88c5\u5099\u4e2d\u306e\u6b66\u5668\u3092\u5207\u66ff\u3002\n\u653b\u6483\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u98db\u3073\u9053\u5177\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u30e0\u30c1\u306e\u98db\u3073\u9053\u5177\u3092\u5207\u66ff\u3002\n\u30e0\u30c1\u653b\u6483\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u7206\u767a\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u9b54\u6cd5\u3092\u76f4\u63a5\u767a\u52d5\u3002\n\u767a\u52d5\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u8010\u6027\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u30c0\u30e1\u30fc\u30b8\u8010\u6027\u3092\u5207\u66ff\u3002\n\u767a\u52d5\u4e2d\u306fMP\u3092\u6d88\u8cbb\u3057\u7d9a\u3051\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u4f7f\u3044\u9b54\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u4f7f\u3044\u9b54\u3092\u5207\u66ff\u3002\n\u4f7f\u3044\u9b54\u306e\u653b\u6483\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u53ec\u559a\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u53ec\u559a\u3092\u767a\u52d5\u3002\n\u767a\u52d5\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u7279\u6b8a\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\n\u30b5\u30e9\u30de\u30f3\u30c0\u30fc\uff1aRB\u3067\u30a2\u30a4\u30c6\u30e0\u30af\u30e9\u30c3\u30b7\u30e5\u3002\n\u4ed6\u306e\u7d44\u307f\u5408\u308f\u305b\uff1aRB\u3067\u52b9\u679c\u3092\u5207\u66ff\u3002"
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "\u80a9\u304b\u3089\u524d\u65b9\u3078\u7a81\u9032\u3057\u3001\n\u9032\u8def\u4e0a\u306e\u6575\u3092\u653b\u6483\u3059\u308b\u3002"
        }
       ]
      ]
     }
    },
    "data/player/dllTest12.dll": {
     "kind": "nathan-module",
     "params": {}
    },
    "data/menu/": {
     "kind": "nathan-menu-art",
     "params": {
      "files": {
       "nathan_menu_art.png": "files/nathan/nathan_menu_art.png"
      }
     }
    },
    "data/opd/player/nathan/": {
     "kind": "cotm-nathan-art",
     "params": {
      "files": {
       "graves_down_spike.png": "files/nathan/graves_down_spike.png",
       "graves_diagonal_spike.png": "files/nathan/graves_diagonal_spike.png"
      }
     }
    },
    "data/opd/weapon/wp/": {
     "kind": "cotm-nathan-art",
     "params": {
      "files": {
       "graves_down_spike.png": "files/nathan/graves_down_spike.png",
       "graves_diagonal_spike.png": "files/nathan/graves_diagonal_spike.png"
      }
     }
    },
    "data/sound/": {
     "kind": "cotm-nathan-bank",
     "params": {}
    }
   },
   "player_module": {
    "dll": "data/player/dllTest12.dll",
    "guest": "data/player/dlltest12.dll",
    "code": "nathan"
   }
  }
 ],
 "overlays": [
  {
   "id": "tackle",
   "target": "data/player/martialartsset.dat",
   "build": {
    "kind": "table-row",
    "params": {
     "mode": "append",
     "magic": "MART",
     "version": 1,
     "size": 60,
     "first": 11,
     "row": 1,
     "check": [
      [
       4,
       "u32",
       154
      ],
      [
       8,
       "u32",
       154
      ],
      [
       44,
       "u32",
       16
      ]
     ],
     "set": [
      [
       4,
       "u32",
       166
      ],
      [
       8,
       "u32",
       166
      ],
      [
       44,
       "u32",
       2048
      ],
      [
       38,
       "u16",
       15
      ]
     ],
     "text_ids": [
      4,
      8
     ]
    }
   },
   "expect_sha256": "ec622c361c3012509c32e899be2dc273c39b9502103024ed3003f0c762fa4cf0",
   "sha256": "a4d2f1b19b9e7664cee4f7bca4c2b15e489e6ebae46c4c27805ff43bf678e710"
  },
  {
   "id": "tackle-text-de",
   "target": "data/text/textres_de.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "de",
     "strings": [
      [
       13,
       166,
       "Rempler"
      ],
      [
       14,
       166,
       "Schulterangriff nach vorn, der\nGegner auf dem Weg trifft."
      ]
     ]
    }
   },
   "expect_sha256": "910b8314b2db4fd48cda6bff27258020892834b1eaa4613960a4158ce60ad1db",
   "sha256": "4e171d003ad1f777d51f136de42237d673469ce954ab4cf30d344ced99d9508e"
  },
  {
   "id": "tackle-text-en",
   "target": "data/text/textres_en.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "en",
     "strings": [
      [
       13,
       166,
       "Tackle"
      ],
      [
       14,
       166,
       "Dash forward with a shoulder\ncharge that strikes foes in your\npath."
      ]
     ]
    }
   },
   "expect_sha256": "472be5b07ba44245ccacc12c66d7ba77fda9267f0ca7717131dd5a0a5aa9f1c0",
   "sha256": "6613105811d3edce03bdc05a839447bc69f24d125ab4f798521c7af15883c5f7"
  },
  {
   "id": "tackle-text-es",
   "target": "data/text/textres_es.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "es",
     "strings": [
      [
       13,
       166,
       "Placaje"
      ],
      [
       14,
       166,
       "Embiste hacia delante con el\nhombro y golpea a los enemigos."
      ]
     ]
    }
   },
   "expect_sha256": "4e37627c4113c4caf25a142bfd5045fcbefbca013a92d8332de5522746885f8e",
   "sha256": "58f0f1c3077d0c604d1f7ac5f94d72cafd9838f40bd278930806ec69b364e10e"
  },
  {
   "id": "tackle-text-fr",
   "target": "data/text/textres_fr.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "fr",
     "strings": [
      [
       13,
       166,
       "Charge"
      ],
      [
       14,
       166,
       "Foncez en avant d'un coup\nd'\u00e9paule qui frappe les ennemis."
      ]
     ]
    }
   },
   "expect_sha256": "c7717348374fdb7a9e1c43d91e03f9a0bd0651f736c20926d90f40bcf17060a2",
   "sha256": "6bc2e46e1074e0abeac4d3fc9f932785dcbab63808078e291e319896fd3f8fda"
  },
  {
   "id": "tackle-text-it",
   "target": "data/text/textres_it.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "it",
     "strings": [
      [
       13,
       166,
       "Carica"
      ],
      [
       14,
       166,
       "Scatta in avanti con una spallata\nche colpisce i nemici sul cammino."
      ]
     ]
    }
   },
   "expect_sha256": "860ba8ca28b1d70c5d649952815fc40a3fbec3de556f3b72cfdb3d64d533839a",
   "sha256": "ed055c25d2138566fd730fb5a9a04db2974edc15c43c9630bc5caaf8690fe421"
  },
  {
   "id": "tackle-text-ja",
   "target": "data/text/textres_ja.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "ja",
     "strings": [
      [
       13,
       166,
       "\u30bf\u30c3\u30af\u30eb"
      ],
      [
       14,
       166,
       "\u80a9\u304b\u3089\u524d\u65b9\u3078\u7a81\u9032\u3057\u3001\n\u9032\u8def\u4e0a\u306e\u6575\u3092\u653b\u6483\u3059\u308b\u3002"
      ]
     ]
    }
   },
   "expect_sha256": "4ebdeb1279eae7c35b7f09c1a34896f3f30a86ebc2fc67de0eebb7d422ae92fa",
   "sha256": "8dd5b94a2144825249228861bd38a131370d57eb2d4ed250124da3db018dfc51"
  },
  {
   "id": "bits-guardset",
   "target": "data/player/guardset.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "GURD",
     "version": 1,
     "size": 78,
     "offset": 20,
     "type": "u32",
     "test": 540,
     "set": 2048
    }
   },
   "expect_sha256": "e00ba6c3ec5caa1380858296be9e2baa33a43014d3d1d1a98611df8d6c6a9050",
   "sha256": "34ba6af99f9fa0d61a822cbfc5fbb0c70cb769e5bc886d95ba9c8a72bdc63c8a"
  },
  {
   "id": "bits-subweaponset",
   "target": "data/player/subweaponset.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "SWPN",
     "version": 3,
     "size": 70,
     "offset": 34,
     "type": "u32",
     "test": 24,
     "set": 2048
    }
   },
   "expect_sha256": "d48798a973eda3a9491e9e5d6f69c735ccaf88b952e7484b658460e6049c6e02",
   "sha256": "9825c1cf359741e302b9c66149af07f99f2836643bf8bc94dc6d52c9841adf67"
  },
  {
   "id": "bits-guardset-dlc02",
   "target": "dlc:02/data/item/guardset_dlc02.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "GURD",
     "version": 1,
     "size": 78,
     "offset": 20,
     "type": "u32",
     "test": 540,
     "set": 2048
    }
   },
   "expect_sha256": "ac17aea3fb0b7c494a7475994d0490d97b359ca18719bfc3f8ebb6077b495ce8",
   "sha256": "cb2207d9d03ddae03e223fb2fd4e281a877d525ceaf389547264b2fd10b155aa",
   "enabled_if": "dlc.02=installed"
  },
  {
   "id": "bits-guardset-dlc03",
   "target": "dlc:03/data/item/guardset_dlc03.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "GURD",
     "version": 1,
     "size": 78,
     "offset": 20,
     "type": "u32",
     "test": 540,
     "set": 2048
    }
   },
   "expect_sha256": "8d2b336d302d6d8ca1dcd7771fbbeba56f417b5d16826523056690c6468b2f7c",
   "sha256": "152d374b2a6e10b2884d36eabcd1abe02b90dbddc73a6cff788ec7d98b20ce70",
   "enabled_if": "dlc.03=installed"
  },
  {
   "id": "bits-guardset-dlc04",
   "target": "dlc:04/data/item/guardset_dlc04.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "GURD",
     "version": 1,
     "size": 78,
     "offset": 20,
     "type": "u32",
     "test": 540,
     "set": 2048
    }
   },
   "expect_sha256": "d5892061df4a6c842443b04ec9dd4a57780e6d1e30eb63070cb9c0b6540aec72",
   "sha256": "c97623c2acecf9b7e5c56f3ae28392f67abe6f5677676ca171e945d202fce9b5",
   "enabled_if": "dlc.04=installed"
  },
  {
   "id": "bits-guardset-dlc07",
   "target": "dlc:07/data/item/guardset_dlc07.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "GURD",
     "version": 1,
     "size": 78,
     "offset": 20,
     "type": "u32",
     "test": 540,
     "set": 2048
    }
   },
   "expect_sha256": "f76b6f71a39c0ded5ae3ddf2f3c7092beda34b7ae69b5f77a61104fc4041cb02",
   "sha256": "353db2fd87cf784786c799c510aff3d5b2fc548e1c063a86df5d7e4c9c5aa2ba",
   "enabled_if": "dlc.07=installed"
  },
  {
   "id": "bits-subweaponset-dlc02",
   "target": "dlc:02/data/item/subweaponset_dlc02.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "SWPN",
     "version": 3,
     "size": 70,
     "offset": 34,
     "type": "u32",
     "test": 24,
     "set": 2048
    }
   },
   "expect_sha256": "d9e27fc7511818d8a4c92ff5eaba899b20338450cab8ac5a8552aeb067dc8020",
   "sha256": "883450efd27cde04c5e8b42d88dfc80c044cc059474ed793fcd5f6d7d9ae5f2a",
   "enabled_if": "dlc.02=installed"
  },
  {
   "id": "bits-subweaponset-dlc04",
   "target": "dlc:04/data/item/subweaponset_dlc04.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "SWPN",
     "version": 3,
     "size": 70,
     "offset": 34,
     "type": "u32",
     "test": 24,
     "set": 2048
    }
   },
   "expect_sha256": "555afb9ed65903cd5315c541a3bbb518f317a014629c9a30129b756f70a4083f",
   "sha256": "9fa3f87b3aacf291d52c1fb9860a6a7f62f27d8587bfc49969491ee7b4cad0a7",
   "enabled_if": "dlc.04=installed"
  },
  {
   "id": "drops",
   "target": "data/enemy/enemyparam.dat",
   "build": {
    "kind": "enemy-drops",
    "params": {
     "drops": [
      [
       "ya_skl",
       393306,
       25
      ],
      [
       "sf_une",
       393318,
       25
      ],
      [
       "disk00",
       393319,
       25
      ],
      [
       "troop",
       393320,
       25
      ],
      [
       "fu_sg",
       393321,
       25
      ],
      [
       "frdm",
       393322,
       25
      ],
      [
       "sedm",
       393323,
       25
      ],
      [
       "honeb",
       393307,
       25
      ],
      [
       "oferia",
       393308,
       25
      ],
      [
       "syoku",
       393309,
       25
      ],
      [
       "ent",
       393310,
       25
      ],
      [
       "medusa",
       393311,
       5
      ],
      [
       "grasha",
       393312,
       25
      ],
      [
       "harpy",
       393313,
       25
      ],
      [
       "thdm",
       393314,
       25
      ]
     ]
    }
   },
   "expect_sha256": "24a8657f0f5e30aa34b3cac95ad3fa18f2134d575386e84271c7f57f7dd3c951",
   "sha256": "c848b53032fbbe037308275e80cb01f91a9b34b50a4f18896314b9591c436ae6"
  },
  {
   "id": "drops-dlc07",
   "target": "dlc:07/data/enemy/enemyparam07.dat",
   "build": {
    "kind": "enemy-drops",
    "params": {
     "drops": [
      [
       "DLL_FuSimon",
       393306,
       25
      ]
     ]
    }
   },
   "expect_sha256": "3fd5a598c7a6cfe96ca1d76a1f36f39025ce6376613d182b86a905a9d42eb804",
   "sha256": "c03ee6a784931e48815183603dadc1e63061583d38b3cfbeb6567932b624f45b",
   "enabled_if": "dlc.07=installed"
  },
  {
   "id": "chest-stage00-01",
   "target": "data/stage/stage00_01_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      4,
      5
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       108,
       10
      ]
     ]
    }
   },
   "expect_sha256": "b8987574dea8f92d776df8cdad87bd578ae6b6382bc7508b6e2db56cf659b20a",
   "sha256": "976d696b7f58f449fe7dfa74d66a29ecb2ee6d95dc8797956722aba315d86b5d"
  },
  {
   "id": "chest-stage00-02",
   "target": "data/stage/stage00_02_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      3,
      4
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       99,
       10
      ]
     ]
    }
   },
   "expect_sha256": "53464aa4fed6b7314efc4ac6accbe635d8e5b37fb84c68071d5a4f3be632af4b",
   "sha256": "a1286cf869eb4b37f42553bd2284932056d2b363a80d45db332531357eabfdc3"
  },
  {
   "id": "chest-stage00-05",
   "target": "data/stage/stage00_05_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      2,
      3
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       109,
       10
      ]
     ]
    }
   },
   "expect_sha256": "cf44be32a970f77e79dad19aff9891ea85d8d76081a46e2be24e883bd2cfd233",
   "sha256": "2d7f51970c171c1f05510c2fedd06f9680c9dcd32cade6403f2c00e5c38ebf41"
  },
  {
   "id": "chest-stage00-07",
   "target": "data/stage/stage00_07_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      1,
      2
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       100,
       10
      ]
     ]
    }
   },
   "expect_sha256": "d4dd9d82cd8b4ece2f1466e571b47f7731e32adc50efab03994fe7343889a882",
   "sha256": "4c78f37752ecd8a9753c8c75f81e7afe7a21a8a00732642aeb9d16b66a922ad2"
  },
  {
   "id": "chest-stage00-08",
   "target": "data/stage/stage00_08_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      1
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       110,
       10
      ]
     ]
    }
   },
   "expect_sha256": "3bf4ff981a321c611b5c33c9bb1a41ff17a00c0d2418c5b834fcde6e9bfcb14a",
   "sha256": "46bfe6c052f4bbe9c89608b3dd7982505431780d01722bf33289af98cd0b2e98"
  },
  {
   "id": "chest-stage00-04",
   "target": "dlc:01/data/stage/stage00_04_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      1
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       99,
       10
      ]
     ]
    }
   },
   "expect_sha256": "33eea4cfde4a12fc610f8e8aafd297c2c81298b762a2042bad9efb3f4726f9c6",
   "sha256": "25d720c9076cfcb61cb517ffaa20b93b8ea6a8204d852ff508b2576b5e8e0cf3",
   "enabled_if": "dlc.01=installed"
  },
  {
   "id": "chest-stage00-03",
   "target": "dlc:02/data/stage/stage00_03_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      208
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       109,
       10
      ]
     ]
    }
   },
   "expect_sha256": "1c84428256f8628d3d4c019980bc5252f72147de714bc5c241481d00d079c628",
   "sha256": "69c8ba203a642c7f3b4795a51bc4f0edfc7e820d94c667e6ac9702816340f585",
   "enabled_if": "dlc.02=installed"
  },
  {
   "id": "chest-stage00-09",
   "target": "dlc:03/data/stage/stage00_09_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      209
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       108,
       10
      ]
     ]
    }
   },
   "expect_sha256": "5c387ae5d3410c7b39dd7b0dcaed0d10c34ef9d2eb938cb2b079c62392ff9aea",
   "sha256": "1de16b2b3af9c42e44960c5c9f537dae20901cdf47ff3ab304e3cd89c532a6de",
   "enabled_if": "dlc.03=installed"
  },
  {
   "id": "chest-stage00-10",
   "target": "dlc:04/data/stage/stage00_10_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      306
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       110,
       10
      ]
     ]
    }
   },
   "expect_sha256": "8c8720430a3acc2c8e0c900e522bb54cd354e3e3e32e1c5273e1c0c7513e80a6",
   "sha256": "ad436db6cf029781590f715336a45c3a9db5f6394b89cd59ce13301e0662ad19",
   "enabled_if": "dlc.04=installed"
  },
  {
   "id": "chest-stage00-11",
   "target": "dlc:07/data/stage/stage00_11_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      403
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       100,
       10
      ]
     ]
    }
   },
   "expect_sha256": "4abf0d5d74f9297e398a4ce8a27b60d3c46db87fc6cf0fa96de9e2943381c623",
   "sha256": "8923f39be9bc9c8be4522b0e437c2a52c4eb6444b680fc40ce422b4d0bc618ac",
   "enabled_if": "dlc.07=installed"
  },
  {
   "id": "card-icon-f-ui-equip1a",
   "target": "data/opd/menu/f_ui_equip1a.csr",
   "build": {
    "kind": "card-icon-art",
    "params": {
     "files": {
      "card_slot_icon_source.png": "files/card/card_slot_icon_source.png"
     }
    },
    "output": "f_ui_equip1a.csr"
   },
   "expect_sha256": "a8ea2ffab3ff0b3dff7c756f0aa174d6249203878b5f9b7de55975c2d931f695",
   "sha256": "e203611d8f55c255d6397c8b33247d32107db89f0647ce6e36de2b00409a7acd"
  },
  {
   "id": "card-icon-p-ui-equip0",
   "target": "data/opd/menu/p_ui_equip0.opd",
   "build": {
    "kind": "card-icon-art",
    "params": {
     "files": {
      "card_slot_icon_source.png": "files/card/card_slot_icon_source.png"
     }
    },
    "output": "p_ui_equip0.opd"
   },
   "expect_sha256": "f9b12f1042daf064255b9421629000cabb231a639dc3011deec85fd4b5dec014",
   "sha256": "acb7939cb82fdebe0cec79977a5fc55cefc5caa4246367392033669b41f9ff92"
  }
 ],
 "features": [
  {
   "id": "nathan-dss",
   "families": [
    "wrexxial"
   ],
   "settings": {
    "player_vtable": 2204903656,
    "character_id": 12,
    "whip_item": 196,
    "whip_weapon": 145,
    "mercury_item": 1741,
    "salamander_item": 1742,
    "venus_item": 1753,
    "martial_art": 11
   },
   "data": [
    {
     "file": "nathan-dss.dat",
     "build": {
      "kind": "cotm-nathan-art",
      "params": {
       "files": {
        "graves_down_spike.png": "files/nathan/graves_down_spike.png",
        "graves_diagonal_spike.png": "files/nathan/graves_diagonal_spike.png"
       }
      },
      "output": "nathan-dss.dat"
     },
     "sha256": "2bdca6f40aa1a37c91c94ba459c453f0f4cdd621a1ff59ea6dbe99daad118f56"
    }
   ]
  },
  {
   "id": "card-icon",
   "families": [
    "wrexxial"
   ],
   "settings": {
    "character": 12
   }
  }
 ],
 "groups": []
}

========== shield-rod.hodmod ==========
{
 "format": "hodmod",
 "format_version": 1,
 "id": "shield-rod",
 "version": 4,
 "title": "Shield Rod (Alucard)",
 "summary": "By Dana (Discord: danacrysalis), CVHDmods, ported with permission. Symphony of the Night's Shield Rod for Alucard: hold a shield in one hand and the rod in the other, guard with the shield and press the rod's button to cast that shield's SotN spell (13 spells). Rarely drops from Chapter 8 Hard's boss chest. Its sprite, spell art and sounds are made on your machine from your own SotN USA disc and game files; the HoD proxy runs the spells. Needs the One Who is Many DLC.",
 "author": "Dana (danacrysalis), ported by HoD Map Editor",
 "made_with": {
  "tool": "make_hodmods.py",
  "version": "0.5.1-SUPERALPHA"
 },
 "online": "safe",
 "backup": [
  "saves"
 ],
 "warning": "Saves that hold the Shield Rod may not load right once this mod is off. Your saves are backed up each time you turn it on.",
 "needs": [
  "file-overlay",
  "table-edit",
  "resources",
  "sotn-convert",
  "shield-rod"
 ],
 "touches": [
  "weapon-index-160",
  "alucard-weapon-sprite-1b",
  "alucard-shield-sprites"
 ],
 "builds": [
  {
   "name": "wrexxial-v0.6.0-2d977c2",
   "family": "wrexxial",
   "tested": false
  },
  {
   "name": "wrexxial-v0.6.0",
   "family": "wrexxial",
   "tested": false
  }
 ],
 "resources": {
  "sources": [
   {
    "id": "sotn",
    "label": "Castlevania: Symphony of the Night (USA) disc",
    "kind": "ps1-disc",
    "required": true,
    "hint": "Your own USA disc image (.cue + .bin, .iso or .chd). Other regions are not supported.",
    "accept": [
     {
      "id": "usa",
      "label": "USA (SLUS-00067)",
      "volume_id": "SLUS_00067",
      "files": {
       "SLUS_000.67": "8f3e09b5b607a49aab94a5516ca742a3a1ca93b086d0e91a8067c79faeaeab08"
      }
     }
    ]
   }
  ],
  "files": [
   {
    "name": "raw/sotn/SLUS_000.67",
    "from": "sotn",
    "get": {
     "path": "SLUS_000.67"
    },
    "size": 563200,
    "sha256": "8f3e09b5b607a49aab94a5516ca742a3a1ca93b086d0e91a8067c79faeaeab08"
   },
   {
    "name": "raw/sotn/DRA.BIN",
    "from": "sotn",
    "get": {
     "path": "DRA.BIN"
    },
    "size": 1153136,
    "sha256": "6cb1383b5b94e0bcad041af9856853907226091c184071917a739b91734af66b"
   },
   {
    "name": "raw/sotn/BIN/WEAPON0.BIN",
    "from": "sotn",
    "get": {
     "path": "BIN/WEAPON0.BIN"
    },
    "size": 1691648,
    "sha256": "073325c7e39c3830237c4fd79f7cfdb28e707b43999c177e7a95683283a0d516"
   },
   {
    "name": "raw/sotn/BIN/F_GAME.BIN",
    "from": "sotn",
    "get": {
     "path": "BIN/F_GAME.BIN"
    },
    "size": 270336,
    "sha256": "0984439a9e480017eb5e3bbad421aaa86e976d65dfb31b68c201cc80ed6fc0ce"
   }
  ]
 },
 "overlays": [
  {
   "id": "weapon-table",
   "target": "dlc:02/data/item/weaponset_dlc02.dat",
   "build": {
    "kind": "table-row",
    "params": {
     "from": "data/player/weaponset.dat",
     "from_sha256": "5e16c45739fee354e9c3e11eae4508a58faf8769da0a84ff1814c8b01a0a2c1b",
     "magic": "WEPN",
     "version": 3,
     "size": 150,
     "first": 160,
     "rows": [
      {
       "row": 65,
       "check": [
        [
         10,
         "u16",
         11
        ],
        [
         60,
         "u32",
         69
        ]
       ],
       "fill": [
        [
         84,
         44,
         255
        ]
       ],
       "set": [
        [
         2,
         "u16",
         0
        ],
        [
         32,
         "u16",
         16
        ],
        [
         34,
         "u16",
         16
        ],
        [
         36,
         "u16",
         2
        ],
        [
         48,
         "u16",
         66
        ],
        [
         52,
         "u32",
         25000
        ],
        [
         56,
         "u32",
         2
        ],
        [
         60,
         "u32",
         0
        ],
        [
         64,
         "u32",
         0
        ],
        [
         91,
         "u8",
         27
        ],
        [
         148,
         "u16",
         4
        ]
       ]
      }
     ]
    }
   },
   "sha256": "3142a0fc17d5cd20888206aa9f2732fff62d98210644d1be1b9c4fb739b07e60",
   "new": true
  },
  {
   "id": "text-de",
   "target": "dlc:02/data/text/textres02_de.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "de",
     "strings": [
      [
       0,
       0,
       {
        "game": [
         0,
         68
        ]
       }
      ],
      [
       1,
       0,
       {
        "game": [
         1,
         68
        ]
       }
      ]
     ]
    }
   },
   "sha256": "f0b2cd550afa91cf9c8d29a108c9c6eff363b07d4c373a9110eab959a246ef10",
   "expect_sha256": "237a67aaa6c694ea5d381dd5b4751c3f5bb0e5514d41c1cbb8e36f3e2ed6bb5e"
  },
  {
   "id": "text-en",
   "target": "dlc:02/data/text/textres02_en.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "en",
     "strings": [
      [
       0,
       0,
       {
        "game": [
         0,
         68
        ]
       }
      ],
      [
       1,
       0,
       {
        "game": [
         1,
         68
        ]
       }
      ]
     ]
    }
   },
   "sha256": "a9ac91d0c556f5ab930c82f03c282cf53550b14acc4b4f6fffa2b641d444aecf",
   "expect_sha256": "00b728b15efa20dccbcab8399cf2fd4e21c855300a57f1b7ca3b4908d46bf324"
  },
  {
   "id": "text-es",
   "target": "dlc:02/data/text/textres02_es.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "es",
     "strings": [
      [
       0,
       0,
       {
        "game": [
         0,
         68
        ]
       }
      ],
      [
       1,
       0,
       {
        "game": [
         1,
         68
        ]
       }
      ]
     ]
    }
   },
   "sha256": "8ee79363ac66fd431ea635b27e4c5cdc5bc210b522ec03f3763e9c82d2eea413",
   "expect_sha256": "a1e768c3ccf9cd8580358874d8c5673fff4602ca501f256c6ce7cab182a64e1d"
  },
  {
   "id": "text-fr",
   "target": "dlc:02/data/text/textres02_fr.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "fr",
     "strings": [
      [
       0,
       0,
       {
        "game": [
         0,
         68
        ]
       }
      ],
      [
       1,
       0,
       {
        "game": [
         1,
         68
        ]
       }
      ]
     ]
    }
   },
   "sha256": "2d2a58fc235d971a0339d141fb0549ffbca8c29767f8abc587b36de5a76a9c5b",
   "expect_sha256": "497e2a5e9c5acfa092505997b035fb2a919e85c6dcd6340849c884d83c8ebfbe"
  },
  {
   "id": "text-it",
   "target": "dlc:02/data/text/textres02_it.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "it",
     "strings": [
      [
       0,
       0,
       {
        "game": [
         0,
         68
        ]
       }
      ],
      [
       1,
       0,
       {
        "game": [
         1,
         68
        ]
       }
      ]
     ]
    }
   },
   "sha256": "48842340f706c52f3336af80685575e3a11cda6997d0295dbff15683bfaa1afa",
   "expect_sha256": "37ae8664fd2483eaf37e1bbf16999fee780a8c54a1dded734b7dbb71a3303c61"
  },
  {
   "id": "text-ja",
   "target": "dlc:02/data/text/textres02_ja.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "ja",
     "strings": [
      [
       0,
       0,
       {
        "game": [
         0,
         68
        ]
       }
      ],
      [
       1,
       0,
       {
        "game": [
         1,
         68
        ]
       }
      ]
     ]
    }
   },
   "sha256": "8e88c3ff489a07deae6c03dd82bd9e41724bb26de4cd8c464478f2f8a29073d0",
   "expect_sha256": "61b414a958e8608bdac513b3620ae66bd9bcca6ec1b9c022083984aa25cd76e2"
  },
  {
   "id": "chest",
   "target": "dlc:02/data/stage/stage00_03_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      208
     ],
     "expect_chests": 1,
     "add": [
      [
       3,
       160,
       5
      ]
     ]
    }
   },
   "sha256": "40de47173245fd93751e89ea42f47c063959f909e995401624bab450e62a97de",
   "expect_sha256": "1c84428256f8628d3d4c019980bc5252f72147de714bc5c241481d00d079c628"
  },
  {
   "id": "rod-sprite-p_arsw1b.opd",
   "target": "dlc:02/data/opd/weapon/ar/p_arsw1b.opd",
   "build": {
    "kind": "sotn-rod-sprite",
    "params": {
     "sprite_id": 27,
     "package": 2
    },
    "output": "P_ARSW1B.OPD"
   },
   "sha256": "99efeedc99ea50bbc8e322c2ff42889597a2ab3963068dced564ae800fefb67d",
   "new": true
  },
  {
   "id": "rod-sprite-t_arsw1b.csr",
   "target": "dlc:02/data/opd/weapon/ar/t_arsw1b.csr",
   "build": {
    "kind": "sotn-rod-sprite",
    "params": {
     "sprite_id": 27,
     "package": 2
    },
    "output": "T_ARSW1B.CSR"
   },
   "sha256": "e538b037923cb798aef8933ce1337156f1dde63d938c39d1c659f6435442aa6e",
   "new": true
  },
  {
   "id": "shield-spells-c_arsh00.col",
   "target": "data/opd/weapon/ar/c_arsh00.col",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "C_ARSH00.COL"
   },
   "sha256": "5e8a0c5135327eedefa4b8130c36b1cab0bed8d02effda791b6c07ce49341372",
   "expect_sha256": "8973cb0e594f0e5565c7c5ac49855fc58506ca60034fb73e4cd2162ee6a678e6"
  },
  {
   "id": "shield-spells-c_arsh01.col",
   "target": "data/opd/weapon/ar/c_arsh01.col",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "C_ARSH01.COL"
   },
   "sha256": "76dc21b9815ad2fe7e1a199a9a4c13f1fd9641ab4b7d7c7f82d2c1dac9f6ffe6",
   "expect_sha256": "282324a955b61cf765a882eee3270a1c14ebc85b90992022445b830499a59787"
  },
  {
   "id": "shield-spells-p_arsh00.opd",
   "target": "data/opd/weapon/ar/p_arsh00.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH00.OPD"
   },
   "sha256": "216ce209bbc61f5d3bf482e59189beebb328c1c4e253f5890e09b01e54bf0baf",
   "expect_sha256": "5d85fdc8b332a066e4f3de09cfa12fab883e1e483f98c0f561317ee83168f5ed"
  },
  {
   "id": "shield-spells-p_arsh01.opd",
   "target": "data/opd/weapon/ar/p_arsh01.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH01.OPD"
   },
   "sha256": "97f8d9dd5077cc5cb458b9f799855fd50e4d172a86a6025524e15a13c772d87e",
   "expect_sha256": "b3f43f2e0ad2a54d9050bbf40628d1cb50e04f0a7454d592885885ddacc32dd2"
  },
  {
   "id": "shield-spells-p_arsh02.opd",
   "target": "data/opd/weapon/ar/p_arsh02.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH02.OPD"
   },
   "sha256": "ddf92656b55a5789ec1061c4cc9fff4d4c9abe4415bd7f87a205e7cdd1adc6fb",
   "expect_sha256": "7584b9974ecbf4f233376d05437ecca39b2d2a839682528cb009b8db481cd056"
  },
  {
   "id": "shield-spells-p_arsh03.opd",
   "target": "data/opd/weapon/ar/p_arsh03.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH03.OPD"
   },
   "sha256": "7682fad89939ef1396dda9618ac560ab89241a84a49a03c24dc9f9d6c35e6d7d",
   "expect_sha256": "0ff2ac7293b27bdfe3ef673dfc70fbbdc6a5274b9067505c47b43268df92eea2"
  },
  {
   "id": "shield-spells-p_arsh04.opd",
   "target": "data/opd/weapon/ar/p_arsh04.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH04.OPD"
   },
   "sha256": "fd2e1adaeb5fa626d362f293dfb0911eb9987750dfd12e98bd105ec9eb4cbb5d",
   "expect_sha256": "36a9eab0ac524ccea38af2bdd6b5b9ceb7687eaef90287871ce61874c4849d74"
  },
  {
   "id": "shield-spells-p_arsh05.opd",
   "target": "data/opd/weapon/ar/p_arsh05.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH05.OPD"
   },
   "sha256": "d296f3587a2047b4f7a085a68693f6d65d4f252837c79eefc803a316acf78ef3",
   "expect_sha256": "a2fdfa7acddb8c9c08367dc48a0cd9e8f50593b63c405fd5a7d7e8015c028723"
  },
  {
   "id": "shield-spells-p_arsh06.opd",
   "target": "data/opd/weapon/ar/p_arsh06.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH06.OPD"
   },
   "sha256": "ed702ddfdb3ffb8f68a90c196c66f3cbc80fd30e3f23a1f89c26b5f1bca9d31c",
   "expect_sha256": "a1d2120167d089e3b674b8a0b3bd2623f16fd99d4ea36b6e385701e9d65964ca"
  },
  {
   "id": "shield-spells-p_arsh07.opd",
   "target": "data/opd/weapon/ar/p_arsh07.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH07.OPD"
   },
   "sha256": "d5bf6da1d4e79235eaad6b290fce50cfa2f77909fafdf82103291e3bb411b42a",
   "expect_sha256": "3665b172878fbc172d2ae7e1fdf325b8dc63a065b203bfce1df47c4d0b4c3ebe"
  },
  {
   "id": "shield-spells-p_arsh08.opd",
   "target": "data/opd/weapon/ar/p_arsh08.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH08.OPD"
   },
   "sha256": "762fdc7ee196e3ffac6e724934cae7ba45b32dab420dfcda3916afe8f9078387",
   "expect_sha256": "6860c07c055b673389d2459f2de8d2d5e32358a1d7b3a19e9a565af2e77a2bc3"
  },
  {
   "id": "shield-spells-p_arsh09.opd",
   "target": "data/opd/weapon/ar/p_arsh09.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH09.OPD"
   },
   "sha256": "5e71572b8d1be6f3f3c49b69cb482dad80342914d30baec3b18014079d776552",
   "expect_sha256": "8c40b77e6119eef1d5d384edb4b5717465e20fdba09931ecbd2c97403cad20ad"
  },
  {
   "id": "shield-spells-p_arsh0a.opd",
   "target": "data/opd/weapon/ar/p_arsh0a.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH0A.OPD"
   },
   "sha256": "89b4fbcde0a3daf0455f13d66baa0d1553f6d6fc3ee85fd7e1e19f1d3694701c",
   "expect_sha256": "74e4dd81d66c50f0480614adaf715897dbc94a884031abb368a16ce425759d7c"
  },
  {
   "id": "shield-spells-p_arsh0b.opd",
   "target": "data/opd/weapon/ar/p_arsh0b.opd",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "P_ARSH0B.OPD"
   },
   "sha256": "80890aa42a1bbf113389468e81d194a90cfbc129df2b010f8aff466b3007df18",
   "expect_sha256": "489cdc2fd3915074e0da83e8233bddf620ea6169ebc0a18393b3d9a2a7c4917c"
  },
  {
   "id": "shield-spells-t_sf080.csr",
   "target": "data/opd/weapon/ar/t_sf080.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF080.CSR"
   },
   "sha256": "19b6156d926ca7f33581d0bb955604b365f29e56151b6560317e925cc5054ba0",
   "new": true
  },
  {
   "id": "shield-spells-t_sf083.csr",
   "target": "data/opd/weapon/ar/t_sf083.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF083.CSR"
   },
   "sha256": "240418cb47281670bc78a20194652f5875fecbfb6d17203aca80b82d0b8084c0",
   "new": true
  },
  {
   "id": "shield-spells-t_sf090.csr",
   "target": "data/opd/weapon/ar/t_sf090.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF090.CSR"
   },
   "sha256": "9ac41053b6c6440ace2e259e7f6c33b0d4bd17bf3eb2586ecb59335267bc5f60",
   "new": true
  },
  {
   "id": "shield-spells-t_sf093.csr",
   "target": "data/opd/weapon/ar/t_sf093.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF093.CSR"
   },
   "sha256": "e3fcc1a960522eea5675c91f033cfac316d9656b24fe3da4381c7ad78b702348",
   "new": true
  },
  {
   "id": "shield-spells-t_sf0a0.csr",
   "target": "data/opd/weapon/ar/t_sf0a0.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF0A0.CSR"
   },
   "sha256": "cb9967376fb2b86096bac3bec883b90975b70cef1445a13e1302f41d567a5216",
   "new": true
  },
  {
   "id": "shield-spells-t_sf0a1.csr",
   "target": "data/opd/weapon/ar/t_sf0a1.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF0A1.CSR"
   },
   "sha256": "05fc3893c3ef90b79b82dc4995e30526ea14d67257fc8a782d6f232e55881b13",
   "new": true
  },
  {
   "id": "shield-spells-t_sf0a3.csr",
   "target": "data/opd/weapon/ar/t_sf0a3.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF0A3.CSR"
   },
   "sha256": "38461d82f0c85110a77450f760045ae383cd6e6429dd68640a407c4c5ae64513",
   "new": true
  },
  {
   "id": "shield-spells-t_sf0b0.csr",
   "target": "data/opd/weapon/ar/t_sf0b0.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF0B0.CSR"
   },
   "sha256": "7121ccf5d9a10193261984dcc9353937adc98bca58ed9284911ec5bea61107d6",
   "new": true
  },
  {
   "id": "shield-spells-t_sf0b3.csr",
   "target": "data/opd/weapon/ar/t_sf0b3.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF0B3.CSR"
   },
   "sha256": "7320cc46de7db008573547dc2a66de744f1f03c9914fa648c0759ec022e0236b",
   "new": true
  },
  {
   "id": "shield-spells-t_sf170.csr",
   "target": "data/opd/weapon/ar/t_sf170.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF170.CSR"
   },
   "sha256": "e8d30eaac49475aae46c469e02e6ba65abca5b2327ac8c91d1446e68332b0e68",
   "new": true
  },
  {
   "id": "shield-spells-t_sf171.csr",
   "target": "data/opd/weapon/ar/t_sf171.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF171.CSR"
   },
   "sha256": "42c81b2f5899c3b6b0f870ff2cd73ab8c411076216b1bd487e131e4697744a19",
   "new": true
  },
  {
   "id": "shield-spells-t_sf173.csr",
   "target": "data/opd/weapon/ar/t_sf173.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF173.CSR"
   },
   "sha256": "a6a66ba28dda3e68d5c34c22c02c2960d99ad7db900338d703aca26ba687d1cf",
   "new": true
  },
  {
   "id": "shield-spells-t_sf180.csr",
   "target": "data/opd/weapon/ar/t_sf180.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF180.CSR"
   },
   "sha256": "d86747a39f086a799b0da21efd3d5497b33c604140e594d1d72ac7dbc1ab52a1",
   "new": true
  },
  {
   "id": "shield-spells-t_sf183.csr",
   "target": "data/opd/weapon/ar/t_sf183.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF183.CSR"
   },
   "sha256": "96019af1520b6538aa6a108d28ba3b35635db88e67f90bf32622dbd05f509849",
   "new": true
  },
  {
   "id": "shield-spells-t_sf190.csr",
   "target": "data/opd/weapon/ar/t_sf190.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF190.CSR"
   },
   "sha256": "ae3e4fe1d87c076e553d30ccc015f0414a986ac4f7907d43f78c2bdfb66cd866",
   "new": true
  },
  {
   "id": "shield-spells-t_sf193.csr",
   "target": "data/opd/weapon/ar/t_sf193.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF193.CSR"
   },
   "sha256": "d589ff481dd2162cacfe985d4073871b673990c2612ddf6b34528b89f7a282b7",
   "new": true
  },
  {
   "id": "shield-spells-t_sf1a0.csr",
   "target": "data/opd/weapon/ar/t_sf1a0.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF1A0.CSR"
   },
   "sha256": "daac5cb43b14cb4791420dff72ea95965453b1f1498d8c8110b2e96f14d1417e",
   "new": true
  },
  {
   "id": "shield-spells-t_sf1a3.csr",
   "target": "data/opd/weapon/ar/t_sf1a3.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF1A3.CSR"
   },
   "sha256": "657ce9b7022d1d1f7d42575e17c0fa0320461299a96954725b8e1782605c2967",
   "new": true
  },
  {
   "id": "shield-spells-t_sf1b0.csr",
   "target": "data/opd/weapon/ar/t_sf1b0.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF1B0.CSR"
   },
   "sha256": "a3dc2b712a292def11e051becc715251c1519410fac040e907a34a85667f3b70",
   "new": true
  },
  {
   "id": "shield-spells-t_sf1b3.csr",
   "target": "data/opd/weapon/ar/t_sf1b3.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF1B3.CSR"
   },
   "sha256": "9edf3cdcc42ae64c65c0d6b0484703a3e7f507a82015b1cb9148e19fb481679c",
   "new": true
  },
  {
   "id": "shield-spells-t_sf1c0.csr",
   "target": "data/opd/weapon/ar/t_sf1c0.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF1C0.CSR"
   },
   "sha256": "7c13c830d7f7fb911954d194eb651d4acc42f9e295e1d0c4d6ef487f89c45f6c",
   "new": true
  },
  {
   "id": "shield-spells-t_sf1c2.csr",
   "target": "data/opd/weapon/ar/t_sf1c2.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF1C2.CSR"
   },
   "sha256": "a3e29aa5a607051b3c1831f905e5a9cb47b7818ae05619eb4459a5d1ad4c5a41",
   "new": true
  },
  {
   "id": "shield-spells-t_sf1c3.csr",
   "target": "data/opd/weapon/ar/t_sf1c3.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF1C3.CSR"
   },
   "sha256": "6171896fb795a6f1fbfb1715efd5f9bd8c2993652600db73743be7e23e824248",
   "new": true
  },
  {
   "id": "shield-spells-t_sf1d0.csr",
   "target": "data/opd/weapon/ar/t_sf1d0.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF1D0.CSR"
   },
   "sha256": "64f718fe64230281b6ca4f83f01be45657ab2cca0436c1a78681f5e6685a3226",
   "new": true
  },
  {
   "id": "shield-spells-t_sf1d3.csr",
   "target": "data/opd/weapon/ar/t_sf1d3.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF1D3.CSR"
   },
   "sha256": "38427f5f6d8ad82d96faee1081efdc67fbb2517b7817eaf64f6d4eb0dc121c50",
   "new": true
  },
  {
   "id": "shield-spells-t_sf340.csr",
   "target": "data/opd/weapon/ar/t_sf340.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF340.CSR"
   },
   "sha256": "3be724ec597110d75371cc51b797e7fda892327601652c8ab397e543247a99e2",
   "new": true
  },
  {
   "id": "shield-spells-t_sf343.csr",
   "target": "data/opd/weapon/ar/t_sf343.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF343.CSR"
   },
   "sha256": "785a9ac78b4fec3dccde370c108947276c8fe97f4c7d814372a49306074facd2",
   "new": true
  },
  {
   "id": "shield-spells-t_sf3a3.csr",
   "target": "data/opd/weapon/ar/t_sf3a3.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SF3A3.CSR"
   },
   "sha256": "785a9ac78b4fec3dccde370c108947276c8fe97f4c7d814372a49306074facd2",
   "new": true
  },
  {
   "id": "shield-spells-t_sfnotice.csr",
   "target": "data/opd/weapon/ar/t_sfnotice.csr",
   "build": {
    "kind": "sotn-shield-spells",
    "params": {},
    "output": "T_SFNOTICE.CSR"
   },
   "sha256": "dbb6decc991eb9288a7f7a9cd8beebd9b5691557aa8f782ea375968fc3c135df",
   "new": true
  },
  {
   "id": "shield-rod-bank-se_shieldrod.xsb",
   "target": "data/sound/se_shieldrod.xsb",
   "build": {
    "kind": "sotn-shield-rod-bank",
    "params": {},
    "output": "SE_SHIELDROD.xsb"
   },
   "sha256": "fb39f6de7efd7fb3f4bd1e20dbbd8531f4ac92b84354d988546e7422c40fcb2e",
   "new": true
  },
  {
   "id": "shield-rod-bank-se_shieldrod.xwb",
   "target": "data/sound/se_shieldrod.xwb",
   "build": {
    "kind": "sotn-shield-rod-bank",
    "params": {},
    "output": "SE_SHIELDROD.xwb"
   },
   "sha256": "d273e79298609ab9f13d1b3f803249c2e29cd4d3eff011f5ee4f8e45d6c8e0a2",
   "new": true
  }
 ],
 "features": [
  {
   "id": "shield-rod",
   "families": [
    "wrexxial"
   ],
   "settings": {
    "rod_item": 211,
    "rod_weapon": 160,
    "rod_attack_with_shield": 5,
    "buff_frames": 4096,
    "buff_amount": 20,
    "share_x": 320,
    "share_y": 240,
    "leech_hp": 8,
    "leech_mp": 1,
    "leech_invulnerable": 96,
    "leech_drain_every": 8,
    "leech_power": 30
   },
   "data": [
    {
     "file": "shield-rod.dat",
     "build": {
      "kind": "sotn-shield-spells",
      "params": {},
      "output": "shield-rod.dat"
     },
     "sha256": "f23258c0024e14d1b4142927f19db7304e36bad680a7c1899f8bc941105082f3"
    }
   ]
  }
 ],
 "groups": []
}

========== sound-heap.hodmod ==========
{
 "format": "hodmod",
 "format_version": 1,
 "id": "sound-heap",
 "version": 2,
 "title": "Bigger sound memory (for longer music)",
 "summary": "All the game's sound (effects, voices, stage music) shares 16 MiB of memory, so imported music had to be short or low quality. This makes it 32 to 192 MiB, all the extra for music. Above 32 MiB is experimental: the game has 512 MiB in all and stages need theirs; the largest sizes were tried in single player only, not boss fights or online, so if a stage crashes, choose a smaller size. It changes two numbers in the game's code as it starts (Wrexxial's builds; nothing on disk): start the game from the Mod Loader. Players without it hear no music where the music needs it.",
 "author": "HoD Map Editor",
 "made_with": {
  "tool": "make_hodmods.py",
  "version": "0.3.1-ALPHA"
 },
 "online": "safe",
 "needs": [
  "code-patch"
 ],
 "touches": [
  "sound-heap-size"
 ],
 "options": [
  {
   "id": "size",
   "label": "Sound memory",
   "default": "32",
   "choices": [
    {
     "value": "32",
     "label": "32 MiB: music up to 22 MB (2.1 min at CD quality)"
    },
    {
     "value": "48",
     "label": "48 MiB: music up to 39 MB (3.7 min at CD quality), experimental"
    },
    {
     "value": "64",
     "label": "64 MiB: music up to 55 MB (5.2 min at CD quality), experimental"
    },
    {
     "value": "96",
     "label": "96 MiB: music up to 89 MB (8.4 min at CD quality), experimental"
    },
    {
     "value": "128",
     "label": "128 MiB: music up to 123 MB (12 min at CD quality), experimental"
    },
    {
     "value": "160",
     "label": "160 MiB: music up to 156 MB (15 min at CD quality), experimental"
    },
    {
     "value": "192",
     "label": "192 MiB: music up to 190 MB (18 min at CD quality), experimental"
    }
   ]
  }
 ],
 "builds": [
  {
   "name": "wrexxial-v0.6.0-2d977c2",
   "family": "wrexxial",
   "tested": true
  },
  {
   "name": "wrexxial-v0.6.0",
   "family": "wrexxial",
   "tested": false
  },
  {
   "name": "wrexxial-v0.5.1-f966936",
   "family": "wrexxial",
   "tested": false
  },
  {
   "name": "wrexxial-v0.5.1",
   "family": "wrexxial",
   "tested": false
  }
 ],
 "groups": [
  {
   "id": "sound-heap",
   "when": "early",
   "families": [
    "wrexxial"
   ],
   "writes": [
    {
     "id": "alloc",
     "what": "XPhysicalAlloc size (guest r3 at 0x822217DC): 0x1000000 -> the chosen size",
     "expect": "00000001",
     "write": {
      "size=32": "00000002",
      "size=48": "00000003",
      "size=64": "00000004",
      "size=96": "00000006",
      "size=128": "00000008",
      "size=160": "0000000a",
      "size=192": "0000000c"
     },
     "target": {
      "kind": "host-func",
      "guest_func": "0x82221030",
      "aob": "48c70700000001b8e4172282",
      "occurrence": 1,
      "of": 1,
      "offset": 3,
      "rva": {
       "wrexxial-v0.6.0-2d977c2": "0x151F04",
       "wrexxial-v0.6.0": "0x151F04",
       "wrexxial-v0.5.1-f966936": "0x13EC04",
       "wrexxial-v0.5.1": "0x13EC04"
      }
     }
    },
    {
     "id": "size",
     "what": "heap size the sound heap is told (guest stw to 0x8291E35C, big-endian): 0x1000000 -> the chosen size",
     "expect": "01000000",
     "write": {
      "size=32": "02000000",
      "size=48": "03000000",
      "size=64": "04000000",
      "size=96": "06000000",
      "size=128": "08000000",
      "size=160": "0a000000",
      "size=192": "0c000000"
     },
     "target": {
      "kind": "host-func",
      "guest_func": "0x82221030",
      "aob": "b85ce39182c7040601000000",
      "occurrence": 1,
      "of": 1,
      "offset": 8,
      "rva": {
       "wrexxial-v0.6.0-2d977c2": "0x151EFD",
       "wrexxial-v0.6.0": "0x151EFD",
       "wrexxial-v0.5.1-f966936": "0x13EBFD",
       "wrexxial-v0.5.1": "0x13EBFD"
      }
     }
    }
   ],
   "late_if_set": {
    "guest": "0x8291E35C",
    "size": 4,
    "what": "its sound memory",
    "equals": "size",
    "then_nonzero": "0x8291E358",
    "fail": "the game could not get that much sound memory, so it has no sound (or hangs while starting): choose a smaller size and start the game again"
   }
  }
 ]
}


<!-- METADATA-EXPORT-01-END -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

## Export 2: `research/nathan-manifest-20261128-170830.json`

- Historical project path: `harmonyrecomp/research/nathan-manifest-20261128-170830.json`
- Size: 148855 bytes
- SHA-256: `3a54f9187897c60bbd33cef2955362d8714857c1747a8afcf0cb4fe000ee79bc`

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
<!-- METADATA-EXPORT-02-BEGIN -->
{
 "format": "hodmod",
 "format_version": 1,
 "id": "nathan",
 "version": 3,
 "title": "Nathan Graves (Circle of the Moon)",
 "summary": "By Dana (Discord: danacrysalis), CVHDmods, ported with permission. Nathan Graves as a 12th character: the Hunter Whip, Circle of the Moon's Dual Set-up System (10 Action and 10 Attribute cards, all 100 pairs, Card Swap) and the Tackle. Cards drop from enemies and Hard boss chests. His sprites, sounds and code module are made on your machine from your own CotM USA ROM and Simon Belmont DLC; his module's code is compiled on your PC (clone building); the HoD proxy runs his DSS. Needs the Simon Belmont DLC.",
 "author": "Dana (danacrysalis), ported by HoD Map Editor",
 "made_with": {
  "tool": "make_hodmods.py",
  "version": "0.5.1-SUPERALPHA"
 },
 "online": "safe",
 "backup": [
  "saves"
 ],
 "warning": "Saves that hold Nathan, his cards or the Hunter Whip may not load right once this mod is off. Your saves are backed up each time you turn it on.",
 "needs": [
  "packages",
  "resources",
  "cotm-convert",
  "file-overlay",
  "table-edit",
  "sprite-edit",
  "nathan-dss",
  "card-icon"
 ],
 "touches": [
  "character-12",
  "soul-index-90-110",
  "weapon-index-145",
  "weapon-index-146",
  "martial-art-11",
  "permission-bit-0x800"
 ],
 "builds": [
  {
   "name": "wrexxial-v0.6.0-2d977c2",
   "family": "wrexxial",
   "tested": false
  },
  {
   "name": "wrexxial-v0.6.0",
   "family": "wrexxial",
   "tested": false
  }
 ],
 "resources": {
  "sources": [
   {
    "id": "cotm",
    "label": "Castlevania: Circle of the Moon (USA) ROM",
    "kind": "gba-rom",
    "required": true,
    "hint": "Your own USA ROM (.gba, or a .zip holding it). Other regions are not supported.",
    "accept": [
     {
      "id": "usa",
      "label": "USA (AAME)",
      "game_code": "AAME",
      "sha256": "ad9fabaf4398e0f4a2a095bacddc6c0dc7e139903b41e088ca3590c44b684da0"
     }
    ]
   }
  ],
  "files": [
   {
    "name": "raw/cotm/rom.gba",
    "from": "cotm",
    "get": {
     "offset": 0,
     "size": 8388608
    },
    "sha256": "ad9fabaf4398e0f4a2a095bacddc6c0dc7e139903b41e088ca3590c44b684da0",
    "size": 8388608
   }
  ]
 },
 "packages": [
  {
   "id": "nathan",
   "title": "Nathan Graves",
   "built_package": 17,
   "max_package": 63,
   "make": {
    "data/player/player_test12.def": {
     "kind": "def-clone",
     "params": {
      "from": "dlc:15/data/player/player_simon.def",
      "from_sha256": "f38d8d161cb7bc6e32cca3dd0c8b1c056359f20e4ea723ef36260cc8e38d89cd",
      "size": 164,
      "check": [
       [
        0,
        "u32",
        1
       ],
       [
        4,
        "u32",
        10
       ],
       [
        44,
        "u16",
        20476
       ],
       [
        108,
        "ascii:16",
        "Simon"
       ],
       [
        124,
        "ascii:16",
        "simon/p_simon"
       ],
       [
        139,
        "u8",
        0
       ],
       [
        140,
        "u8",
        2
       ],
       [
        48,
        "u32",
        194
       ]
      ],
      "set": [
       [
        4,
        "u32",
        12
       ],
       [
        108,
        "ascii:16",
        "Test12"
       ],
       [
        124,
        "ascii:16",
        "nathan/p_nathan"
       ],
       [
        96,
        "u32",
        1741
       ],
       [
        100,
        "u32",
        1742
       ],
       [
        52,
        "u32",
        197
       ],
       [
        48,
        "u32",
        196
       ]
      ],
      "bits": [
       [
        44,
        "u16",
        13056,
        3
       ]
      ],
      "text_ids": [
       8,
       12,
       16
      ],
      "cut": 140,
      "append": [
       [
        "u8",
        1
       ],
       [
        "u8",
        20
       ],
       [
        "u16",
        0
       ],
       [
        "u32",
        1741
       ],
       [
        "u32",
        1742
       ],
       [
        "u32",
        1743
       ],
       [
        "u32",
        1744
       ],
       [
        "u32",
        1745
       ],
       [
        "u32",
        1746
       ],
       [
        "u32",
        1747
       ],
       [
        "u32",
        1748
       ],
       [
        "u32",
        1749
       ],
       [
        "u32",
        1750
       ],
       [
        "u32",
        1751
       ],
       [
        "u32",
        1753
       ],
       [
        "u32",
        1754
       ],
       [
        "u32",
        1755
       ],
       [
        "u32",
        1756
       ],
       [
        "u32",
        1757
       ],
       [
        "u32",
        1758
       ],
       [
        "u32",
        1759
       ],
       [
        "u32",
        1760
       ],
       [
        "u32",
        1761
       ]
      ]
     }
    },
    "data/item/weaponset_dlc17.dat": {
     "kind": "table-row",
     "params": {
      "from": "dlc:15/data/item/weaponset_dlc15.dat",
      "from_sha256": "2dd99dd04e998de2251ed52b150ec2310b1385836b1ce3b89a31ef023eed3a26",
      "magic": "WEPN",
      "version": 3,
      "size": 150,
      "first": 145,
      "rows": [
       {
        "row": 0,
        "check": [
         [
          56,
          "u32",
          512
         ],
         [
          120,
          "u32",
          4289506218
         ]
        ],
        "fill": [
         [
          84,
          64,
          255
         ]
        ],
        "set": [
         [
          56,
          "u32",
          2048
         ],
         [
          120,
          "u32",
          4294111728
         ],
         [
          128,
          "u32",
          4294111728
         ]
        ]
       },
       {
        "row": 0,
        "check": [
         [
          56,
          "u32",
          512
         ]
        ],
        "fill": [
         [
          12,
          4,
          0
         ],
         [
          18,
          24,
          0
         ],
         [
          68,
          16,
          0
         ],
         [
          84,
          64,
          255
         ]
        ],
        "set": [
         [
          56,
          "u32",
          2048
         ],
         [
          60,
          "u32",
          1
         ],
         [
          64,
          "u32",
          1
         ]
        ]
       }
      ]
     }
    },
    "data/item/soulset_dlc17.dat": {
     "kind": "table-row",
     "params": {
      "magic": "SOUL",
      "version": 1,
      "size": 60,
      "first": 90,
      "rows": [
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851968
         ],
         [
          8,
          "u32",
          917504
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851969
         ],
         [
          8,
          "u32",
          917505
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851970
         ],
         [
          8,
          "u32",
          917506
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851971
         ],
         [
          8,
          "u32",
          917507
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851972
         ],
         [
          8,
          "u32",
          917508
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851973
         ],
         [
          8,
          "u32",
          917509
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851974
         ],
         [
          8,
          "u32",
          917510
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851975
         ],
         [
          8,
          "u32",
          917511
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851976
         ],
         [
          8,
          "u32",
          917512
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851977
         ],
         [
          8,
          "u32",
          917513
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851978
         ],
         [
          8,
          "u32",
          917514
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          3
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          22
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851968
         ],
         [
          8,
          "u32",
          917504
         ],
         [
          12,
          "u32",
          0
         ],
         [
          16,
          "u16",
          0
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          0
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851979
         ],
         [
          8,
          "u32",
          917515
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851980
         ],
         [
          8,
          "u32",
          917516
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851981
         ],
         [
          8,
          "u32",
          917517
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851982
         ],
         [
          8,
          "u32",
          917518
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851983
         ],
         [
          8,
          "u32",
          917519
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851984
         ],
         [
          8,
          "u32",
          917520
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851985
         ],
         [
          8,
          "u32",
          917521
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851986
         ],
         [
          8,
          "u32",
          917522
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       },
       {
        "blank": true,
        "text_ids": [
         4,
         8
        ],
        "set": [
         [
          0,
          "u32",
          1
         ],
         [
          4,
          "u32",
          851987
         ],
         [
          8,
          "u32",
          917523
         ],
         [
          12,
          "u32",
          2048
         ],
         [
          16,
          "u16",
          14
         ],
         [
          48,
          "u16",
          1
         ],
         [
          52,
          "u16",
          23
         ],
         [
          56,
          "u16",
          1
         ]
        ]
       }
      ]
     }
    },
    "data/text/textres17_de.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "de",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "J\u00e4gerpeitsche"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "Eine robuste Lederpeitsche,\ndie Waffe eines ge\u00fcbten\nVampirj\u00e4gers."
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "Nathan Graves"
        }
       ],
       [
        7,
        {
         "text": "Sch\u00fcler von Morris Baldwin,\nein Vampirj\u00e4ger mit\nder J\u00e4gerpeitsche."
        }
       ],
       [
        8,
        {
         "text": "Nathan"
        }
       ],
       [
        13,
        {
         "text": "Merkur"
        }
       ],
       [
        13,
        {
         "text": "Salamander"
        }
       ],
       [
        13,
        {
         "text": "Serpent"
        }
       ],
       [
        13,
        {
         "text": "Mandragora"
        }
       ],
       [
        13,
        {
         "text": "Golem"
        }
       ],
       [
        13,
        {
         "text": "Cockatrice"
        }
       ],
       [
        13,
        {
         "text": "Manticore"
        }
       ],
       [
        13,
        {
         "text": "Griffin"
        }
       ],
       [
        13,
        {
         "text": "Thunderbird"
        }
       ],
       [
        13,
        {
         "text": "Unicorn"
        }
       ],
       [
        13,
        {
         "text": "Black Dog"
        }
       ],
       [
        13,
        {
         "text": "Venus"
        }
       ],
       [
        13,
        {
         "text": "Jupiter"
        }
       ],
       [
        13,
        {
         "text": "Mars"
        }
       ],
       [
        13,
        {
         "text": "Diana"
        }
       ],
       [
        13,
        {
         "text": "Apollo"
        }
       ],
       [
        13,
        {
         "text": "Neptune"
        }
       ],
       [
        13,
        {
         "text": "Saturn"
        }
       ],
       [
        13,
        {
         "text": "Uranus"
        }
       ],
       [
        13,
        {
         "text": "Pluto"
        }
       ],
       [
        13,
        {
         "text": "Rempler"
        }
       ],
       [
        14,
        {
         "text": "Aktionskarte. Mit einer Attribut-\nkarte kombinieren; RB schaltet DSS.\nMP-Verbrauch pro Peitschenhieb."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Attributkarte. Mit einer Aktions-\nkarte f\u00fcr DSS kombinieren. Mehr\nKopien st\u00e4rken die Kombination."
        }
       ],
       [
        14,
        {
         "text": "Verst\u00e4rkungs-Aktionskarte.\nRB schaltet Statusboni um.\nVerbraucht MP, solange aktiv."
        }
       ],
       [
        14,
        {
         "text": "Schild-Aktionskarte.\nRB schaltet den Schild um.\nVerbraucht MP, solange aktiv."
        }
       ],
       [
        14,
        {
         "text": "Waffen-Aktionskarte.\nRB schaltet die Waffe um.\nVerbraucht MP pro Angriff."
        }
       ],
       [
        14,
        {
         "text": "Geschoss-Aktionskarte.\nRB schaltet Peitschengeschosse um.\nVerbraucht MP pro Peitschenhieb."
        }
       ],
       [
        14,
        {
         "text": "Explosions-Aktionskarte.\nRB wirkt den Zauber direkt.\nMP-Verbrauch pro Zauber."
        }
       ],
       [
        14,
        {
         "text": "Resistenz-Aktionskarte.\nRB schaltet eine Resistenz um.\nVerbraucht MP, solange aktiv."
        }
       ],
       [
        14,
        {
         "text": "Vertrauten-Aktionskarte.\nRB schaltet den Vertrauten um.\nMP-Verbrauch pro Angriff."
        }
       ],
       [
        14,
        {
         "text": "Beschw\u00f6rungs-Aktionskarte.\nRB wirkt die Beschw\u00f6rung.\nMP-Verbrauch pro Beschw\u00f6rung."
        }
       ],
       [
        14,
        {
         "text": "Spezial-Aktionskarte.\nSalamander: RB wirkt Item Crash.\nSonst: RB schaltet den Effekt."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "Schulterangriff nach vorn, der\nGegner auf dem Weg trifft."
        }
       ]
      ]
     }
    },
    "data/text/textres17_en.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "en",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "Hunter Whip"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "A sturdy leather whip, the\nweapon of a trained vampire\nhunter."
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "Nathan Graves"
        }
       ],
       [
        7,
        {
         "text": "Morris Baldwin's student,\na vampire hunter armed\nwith the Hunter Whip."
        }
       ],
       [
        8,
        {
         "text": "Nathan"
        }
       ],
       [
        13,
        {
         "text": "Mercury"
        }
       ],
       [
        13,
        {
         "text": "Salamander"
        }
       ],
       [
        13,
        {
         "text": "Serpent"
        }
       ],
       [
        13,
        {
         "text": "Mandragora"
        }
       ],
       [
        13,
        {
         "text": "Golem"
        }
       ],
       [
        13,
        {
         "text": "Cockatrice"
        }
       ],
       [
        13,
        {
         "text": "Manticore"
        }
       ],
       [
        13,
        {
         "text": "Griffin"
        }
       ],
       [
        13,
        {
         "text": "Thunderbird"
        }
       ],
       [
        13,
        {
         "text": "Unicorn"
        }
       ],
       [
        13,
        {
         "text": "Black Dog"
        }
       ],
       [
        13,
        {
         "text": "Venus"
        }
       ],
       [
        13,
        {
         "text": "Jupiter"
        }
       ],
       [
        13,
        {
         "text": "Mars"
        }
       ],
       [
        13,
        {
         "text": "Diana"
        }
       ],
       [
        13,
        {
         "text": "Apollo"
        }
       ],
       [
        13,
        {
         "text": "Neptune"
        }
       ],
       [
        13,
        {
         "text": "Saturn"
        }
       ],
       [
        13,
        {
         "text": "Uranus"
        }
       ],
       [
        13,
        {
         "text": "Pluto"
        }
       ],
       [
        13,
        {
         "text": "Tackle"
        }
       ],
       [
        14,
        {
         "text": "Action Card. Pair with an\nAttribute Card. RB toggles DSS.\nMP is consumed per whip swing."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Attribute Card. Pair with an\nAction Card to use DSS.\nMore copies make the pair stronger."
        }
       ],
       [
        14,
        {
         "text": "Enhancement Action Card.\nRB toggles stat boosts.\nConsumes MP while active."
        }
       ],
       [
        14,
        {
         "text": "Shield Action Card.\nRB toggles the equipped shield.\nConsumes MP while active."
        }
       ],
       [
        14,
        {
         "text": "Weapon Action Card.\nRB toggles the equipped weapon.\nConsumes MP per attack."
        }
       ],
       [
        14,
        {
         "text": "Projectile Action Card.\nRB toggles whip projectiles.\nConsumes MP per whip swing."
        }
       ],
       [
        14,
        {
         "text": "Explosive Action Card.\nRB casts the equipped spell directly.\nMP is consumed once per cast."
        }
       ],
       [
        14,
        {
         "text": "Resistance Action Card.\nRB toggles a damage resistance.\nConsumes MP while active."
        }
       ],
       [
        14,
        {
         "text": "Familiar Action Card.\nRB toggles the equipped familiar.\nConsumes MP per familiar attack."
        }
       ],
       [
        14,
        {
         "text": "Summoning Action Card.\nRB casts the equipped summon.\nConsumes MP once per cast."
        }
       ],
       [
        14,
        {
         "text": "Special Action Card.\nSalamander: RB casts Item Crash.\nOther pairs: RB toggles the effect."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "Dash forward with a shoulder\ncharge that strikes foes in your\npath."
        }
       ]
      ]
     }
    },
    "data/text/textres17_es.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "es",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "L\u00e1tigo del cazador"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "Un s\u00f3lido l\u00e1tigo de cuero,\nel arma de un cazador de\nvampiros experto."
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "Nathan Graves"
        }
       ],
       [
        7,
        {
         "text": "Disc\u00edpulo de Morris Baldwin,\ncazavampiros armado con\nel L\u00e1tigo del cazador."
        }
       ],
       [
        8,
        {
         "text": "Nathan"
        }
       ],
       [
        13,
        {
         "text": "Mercurio"
        }
       ],
       [
        13,
        {
         "text": "Salamandra"
        }
       ],
       [
        13,
        {
         "text": "Serpent"
        }
       ],
       [
        13,
        {
         "text": "Mandragora"
        }
       ],
       [
        13,
        {
         "text": "Golem"
        }
       ],
       [
        13,
        {
         "text": "Cockatrice"
        }
       ],
       [
        13,
        {
         "text": "Manticore"
        }
       ],
       [
        13,
        {
         "text": "Griffin"
        }
       ],
       [
        13,
        {
         "text": "Thunderbird"
        }
       ],
       [
        13,
        {
         "text": "Unicorn"
        }
       ],
       [
        13,
        {
         "text": "Black Dog"
        }
       ],
       [
        13,
        {
         "text": "Venus"
        }
       ],
       [
        13,
        {
         "text": "Jupiter"
        }
       ],
       [
        13,
        {
         "text": "Mars"
        }
       ],
       [
        13,
        {
         "text": "Diana"
        }
       ],
       [
        13,
        {
         "text": "Apollo"
        }
       ],
       [
        13,
        {
         "text": "Neptune"
        }
       ],
       [
        13,
        {
         "text": "Saturn"
        }
       ],
       [
        13,
        {
         "text": "Uranus"
        }
       ],
       [
        13,
        {
         "text": "Pluto"
        }
       ],
       [
        13,
        {
         "text": "Placaje"
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n. Comb\u00ednala con\nuna carta de atributo. RB: DSS.\nGasta PM con cada latigazo."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de atributo. Comb\u00ednala con\nuna carta de acci\u00f3n para el DSS.\nM\u00e1s copias, combinaci\u00f3n m\u00e1s fuerte."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de mejora.\nRB activa mejoras de atributos.\nGasta PM mientras est\u00e1 activa."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de escudo.\nRB activa el escudo equipado.\nGasta PM mientras est\u00e1 activa."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de arma.\nRB activa el arma equipada.\nGasta PM con cada ataque."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de proyectil.\nRB activa los disparos del l\u00e1tigo.\nGasta PM con cada latigazo."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n explosiva.\nRB lanza el hechizo directamente.\nGasta PM con cada hechizo."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de resistencia.\nRB activa una resistencia.\nGasta PM mientras est\u00e1 activa."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de familiar.\nRB activa el familiar equipado.\nGasta PM con cada ataque."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n de invocaci\u00f3n.\nRB lanza la invocaci\u00f3n equipada.\nGasta PM con cada invocaci\u00f3n."
        }
       ],
       [
        14,
        {
         "text": "Carta de acci\u00f3n especial.\nSalamandra: RB lanza Item Crash.\nOtras: RB activa el efecto."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "Embiste hacia delante con el\nhombro y golpea a los enemigos."
        }
       ]
      ]
     }
    },
    "data/text/textres17_fr.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "fr",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "Fouet du chasseur"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "Un solide fouet de cuir,\narme d'un chasseur de\nvampires aguerri."
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "Nathan Graves"
        }
       ],
       [
        7,
        {
         "text": "\u00c9l\u00e8ve de Morris Baldwin,\nchasseur de vampires arm\u00e9\ndu Fouet du chasseur."
        }
       ],
       [
        8,
        {
         "text": "Nathan"
        }
       ],
       [
        13,
        {
         "text": "Mercure"
        }
       ],
       [
        13,
        {
         "text": "Salamandre"
        }
       ],
       [
        13,
        {
         "text": "Serpent"
        }
       ],
       [
        13,
        {
         "text": "Mandragora"
        }
       ],
       [
        13,
        {
         "text": "Golem"
        }
       ],
       [
        13,
        {
         "text": "Cockatrice"
        }
       ],
       [
        13,
        {
         "text": "Manticore"
        }
       ],
       [
        13,
        {
         "text": "Griffin"
        }
       ],
       [
        13,
        {
         "text": "Thunderbird"
        }
       ],
       [
        13,
        {
         "text": "Unicorn"
        }
       ],
       [
        13,
        {
         "text": "Black Dog"
        }
       ],
       [
        13,
        {
         "text": "Venus"
        }
       ],
       [
        13,
        {
         "text": "Jupiter"
        }
       ],
       [
        13,
        {
         "text": "Mars"
        }
       ],
       [
        13,
        {
         "text": "Diana"
        }
       ],
       [
        13,
        {
         "text": "Apollo"
        }
       ],
       [
        13,
        {
         "text": "Neptune"
        }
       ],
       [
        13,
        {
         "text": "Saturn"
        }
       ],
       [
        13,
        {
         "text": "Uranus"
        }
       ],
       [
        13,
        {
         "text": "Pluto"
        }
       ],
       [
        13,
        {
         "text": "Charge"
        }
       ],
       [
        14,
        {
         "text": "Carte d'action. \u00c0 combiner avec\nune carte d'attribut. RB : DSS.\nCo\u00fbte des PM \u00e0 chaque coup."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'attribut. \u00c0 combiner avec\nune carte d'action pour le DSS.\nPlus d'exemplaires = plus fort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action d'am\u00e9lioration.\nRB active les bonus de stats.\nConsomme des PM tant qu'active."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action de bouclier.\nRB active le bouclier \u00e9quip\u00e9.\nConsomme des PM tant qu'active."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action d'arme.\nRB active l'arme \u00e9quip\u00e9e.\nCo\u00fbte des PM \u00e0 chaque attaque."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action de projectile.\nRB active les tirs du fouet.\nCo\u00fbte des PM \u00e0 chaque coup."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action explosive.\nRB lance le sort directement.\nCo\u00fbte des PM \u00e0 chaque sort."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action de r\u00e9sistance.\nRB active une r\u00e9sistance.\nConsomme des PM tant qu'active."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action de familier.\nRB active le familier \u00e9quip\u00e9.\nCo\u00fbte des PM \u00e0 chaque attaque."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action d'invocation.\nRB lance l'invocation \u00e9quip\u00e9e.\nCo\u00fbte des PM par invocation."
        }
       ],
       [
        14,
        {
         "text": "Carte d'action sp\u00e9ciale.\nSalamandre : RB lance Item Crash.\nSinon : RB active l'effet."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "Foncez en avant d'un coup\nd'\u00e9paule qui frappe les ennemis."
        }
       ]
      ]
     }
    },
    "data/text/textres17_it.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "it",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "Frusta del cacciatore"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "Una robusta frusta di cuoio,\narma di un esperto\ncacciatore di vampiri."
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "Nathan Graves"
        }
       ],
       [
        7,
        {
         "text": "Allievo di Morris Baldwin,\ncacciatore di vampiri\ncon la Frusta del cacciatore."
        }
       ],
       [
        8,
        {
         "text": "Nathan"
        }
       ],
       [
        13,
        {
         "text": "Mercurio"
        }
       ],
       [
        13,
        {
         "text": "Salamandra"
        }
       ],
       [
        13,
        {
         "text": "Serpent"
        }
       ],
       [
        13,
        {
         "text": "Mandragora"
        }
       ],
       [
        13,
        {
         "text": "Golem"
        }
       ],
       [
        13,
        {
         "text": "Cockatrice"
        }
       ],
       [
        13,
        {
         "text": "Manticore"
        }
       ],
       [
        13,
        {
         "text": "Griffin"
        }
       ],
       [
        13,
        {
         "text": "Thunderbird"
        }
       ],
       [
        13,
        {
         "text": "Unicorn"
        }
       ],
       [
        13,
        {
         "text": "Black Dog"
        }
       ],
       [
        13,
        {
         "text": "Venus"
        }
       ],
       [
        13,
        {
         "text": "Jupiter"
        }
       ],
       [
        13,
        {
         "text": "Mars"
        }
       ],
       [
        13,
        {
         "text": "Diana"
        }
       ],
       [
        13,
        {
         "text": "Apollo"
        }
       ],
       [
        13,
        {
         "text": "Neptune"
        }
       ],
       [
        13,
        {
         "text": "Saturn"
        }
       ],
       [
        13,
        {
         "text": "Uranus"
        }
       ],
       [
        13,
        {
         "text": "Pluto"
        }
       ],
       [
        13,
        {
         "text": "Carica"
        }
       ],
       [
        14,
        {
         "text": "Carta azione. Da abbinare a una\ncarta attributo. RB: DSS.\nConsuma PM a ogni frustata."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta attributo. Da abbinare a una\ncarta azione per il DSS. Pi\u00f9\ncopie rendono la coppia pi\u00f9 forte."
        }
       ],
       [
        14,
        {
         "text": "Carta azione di potenziamento.\nRB attiva i bonus alle statistiche.\nConsuma PM finch\u00e9 \u00e8 attiva."
        }
       ],
       [
        14,
        {
         "text": "Carta azione scudo.\nRB attiva lo scudo equipaggiato.\nConsuma PM finch\u00e9 \u00e8 attiva."
        }
       ],
       [
        14,
        {
         "text": "Carta azione arma.\nRB attiva l'arma equipaggiata.\nConsuma PM a ogni attacco."
        }
       ],
       [
        14,
        {
         "text": "Carta azione proiettile.\nRB attiva i colpi della frusta.\nConsuma PM a ogni frustata."
        }
       ],
       [
        14,
        {
         "text": "Carta azione esplosiva.\nRB lancia l'incantesimo subito.\nConsuma PM a ogni lancio."
        }
       ],
       [
        14,
        {
         "text": "Carta azione resistenza.\nRB attiva una resistenza.\nConsuma PM finch\u00e9 \u00e8 attiva."
        }
       ],
       [
        14,
        {
         "text": "Carta azione famiglio.\nRB attiva il famiglio equipaggiato.\nConsuma PM a ogni attacco."
        }
       ],
       [
        14,
        {
         "text": "Carta azione evocazione.\nRB lancia l'evocazione.\nConsuma PM a ogni evocazione."
        }
       ],
       [
        14,
        {
         "text": "Carta azione speciale.\nSalamandra: RB lancia Item Crash.\nAltre: RB attiva l'effetto."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "Scatta in avanti con una spallata\nche colpisce i nemici sul cammino."
        }
       ]
      ]
     }
    },
    "data/text/textres17_ja.txrc": {
     "kind": "text-bank",
     "params": {
      "lang": "ja",
      "groups": 17,
      "strings": [
       [
        0,
        {
         "text": "\u30cf\u30f3\u30bf\u30fc\u30a6\u30a3\u30c3\u30d7"
        }
       ],
       [
        0,
        {
         "text": "Card Swap"
        }
       ],
       [
        1,
        {
         "text": "\u4e08\u592b\u306a\u9769\u306e\u97ad\u3002\n\u719f\u7df4\u3057\u305f\u30f4\u30a1\u30f3\u30d1\u30a4\u30a2\u30cf\u30f3\u30bf\u30fc\u306e\u6b66\u5668\u3002"
        }
       ],
       [
        1,
        {
         "text": "Hold Y to show equipped cards.\nLeft/Right: Action Card.\nUp/Down: Attribute Card."
        }
       ],
       [
        6,
        {
         "text": "\u30cd\u30a4\u30b5\u30f3\u30fb\u30b0\u30ec\u30fc\u30d6\u30b9"
        }
       ],
       [
        7,
        {
         "text": "\u30e2\u30fc\u30ea\u30b9\u30fb\u30dc\u30fc\u30eb\u30c9\u30a6\u30a3\u30f3\u306e\u5f1f\u5b50\u3002\n\u30cf\u30f3\u30bf\u30fc\u30a6\u30a3\u30c3\u30d7\u3092\u64cd\u308b\n\u30f4\u30a1\u30f3\u30d1\u30a4\u30a2\u30cf\u30f3\u30bf\u30fc\u3002"
        }
       ],
       [
        8,
        {
         "text": "\u30cd\u30a4\u30b5\u30f3"
        }
       ],
       [
        13,
        {
         "text": "\u30de\u30fc\u30ad\u30e5\u30ea\u30fc"
        }
       ],
       [
        13,
        {
         "text": "\u30b5\u30e9\u30de\u30f3\u30c0\u30fc"
        }
       ],
       [
        13,
        {
         "text": "\u30b5\u30fc\u30da\u30f3\u30c8"
        }
       ],
       [
        13,
        {
         "text": "\u30de\u30f3\u30c9\u30e9\u30b4\u30e9"
        }
       ],
       [
        13,
        {
         "text": "\u30b4\u30fc\u30ec\u30e0"
        }
       ],
       [
        13,
        {
         "text": "\u30b3\u30ab\u30c8\u30ea\u30b9"
        }
       ],
       [
        13,
        {
         "text": "\u30de\u30f3\u30c6\u30a3\u30b3\u30a2"
        }
       ],
       [
        13,
        {
         "text": "\u30b0\u30ea\u30d5\u30a9\u30f3"
        }
       ],
       [
        13,
        {
         "text": "\u30b5\u30f3\u30c0\u30fc\u30d0\u30fc\u30c9"
        }
       ],
       [
        13,
        {
         "text": "\u30e6\u30cb\u30b3\u30fc\u30f3"
        }
       ],
       [
        13,
        {
         "text": "\u30d6\u30e9\u30c3\u30af\u30c9\u30c3\u30b0"
        }
       ],
       [
        13,
        {
         "text": "\u30f4\u30a3\u30fc\u30ca\u30b9"
        }
       ],
       [
        13,
        {
         "text": "\u30b8\u30e5\u30d4\u30bf\u30fc"
        }
       ],
       [
        13,
        {
         "text": "\u30de\u30fc\u30ba"
        }
       ],
       [
        13,
        {
         "text": "\u30c0\u30a4\u30a2\u30ca"
        }
       ],
       [
        13,
        {
         "text": "\u30a2\u30dd\u30ed"
        }
       ],
       [
        13,
        {
         "text": "\u30cd\u30d7\u30c1\u30e5\u30fc\u30f3"
        }
       ],
       [
        13,
        {
         "text": "\u30b5\u30bf\u30fc\u30f3"
        }
       ],
       [
        13,
        {
         "text": "\u30a6\u30e9\u30cc\u30b9"
        }
       ],
       [
        13,
        {
         "text": "\u30d7\u30eb\u30fc\u30c8"
        }
       ],
       [
        13,
        {
         "text": "\u30bf\u30c3\u30af\u30eb"
        }
       ],
       [
        14,
        {
         "text": "\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\u5c5e\u6027\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3001RB\u3067DSS\u3092\u5207\u66ff\u3002\n\u30e0\u30c1\u653b\u6483\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5c5e\u6027\u30ab\u30fc\u30c9\u3002\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3068\n\u7d44\u307f\u5408\u308f\u305b\u3066DSS\u3092\u4f7f\u3046\u3002\n\u679a\u6570\u304c\u591a\u3044\u307b\u3069\u52b9\u679c\u304c\u5f37\u307e\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u5f37\u5316\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u80fd\u529b\u5f37\u5316\u3092\u5207\u66ff\u3002\n\u767a\u52d5\u4e2d\u306fMP\u3092\u6d88\u8cbb\u3057\u7d9a\u3051\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u76fe\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u88c5\u5099\u4e2d\u306e\u76fe\u3092\u5207\u66ff\u3002\n\u767a\u52d5\u4e2d\u306fMP\u3092\u6d88\u8cbb\u3057\u7d9a\u3051\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u6b66\u5668\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u88c5\u5099\u4e2d\u306e\u6b66\u5668\u3092\u5207\u66ff\u3002\n\u653b\u6483\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u98db\u3073\u9053\u5177\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u30e0\u30c1\u306e\u98db\u3073\u9053\u5177\u3092\u5207\u66ff\u3002\n\u30e0\u30c1\u653b\u6483\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u7206\u767a\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u9b54\u6cd5\u3092\u76f4\u63a5\u767a\u52d5\u3002\n\u767a\u52d5\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u8010\u6027\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u30c0\u30e1\u30fc\u30b8\u8010\u6027\u3092\u5207\u66ff\u3002\n\u767a\u52d5\u4e2d\u306fMP\u3092\u6d88\u8cbb\u3057\u7d9a\u3051\u308b\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u4f7f\u3044\u9b54\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u4f7f\u3044\u9b54\u3092\u5207\u66ff\u3002\n\u4f7f\u3044\u9b54\u306e\u653b\u6483\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u53ec\u559a\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\nRB\u3067\u53ec\u559a\u3092\u767a\u52d5\u3002\n\u767a\u52d5\u3054\u3068\u306bMP\u3092\u6d88\u8cbb\u3002"
        }
       ],
       [
        14,
        {
         "text": "\u7279\u6b8a\u306e\u30a2\u30af\u30b7\u30e7\u30f3\u30ab\u30fc\u30c9\u3002\n\u30b5\u30e9\u30de\u30f3\u30c0\u30fc\uff1aRB\u3067\u30a2\u30a4\u30c6\u30e0\u30af\u30e9\u30c3\u30b7\u30e5\u3002\n\u4ed6\u306e\u7d44\u307f\u5408\u308f\u305b\uff1aRB\u3067\u52b9\u679c\u3092\u5207\u66ff\u3002"
        }
       ],
       [
        14,
        {
         "text": "Mercury + Salamander\nFire Whip; STR 105%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Serpent\nIce Whip; STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Mandragora\nPlant Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Golem\nEarth Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Cockatrice\nStone Whip; STR 110%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Manticore\nPoison Whip; STR 89%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Griffin\nWind Whip; STR 87%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Thunderbird\nLightning Whip; STR 100%."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Unicorn\nHoly Whip; STR 122%. Heals 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Mercury + Black Dog\nDark Whip; STR 141%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Salamander\nSTR 112%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Serpent\nDEF +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Mandragora\nLCK +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Golem\nDEF +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Cockatrice\nWalking: +1 XP/min per equipped skill."
        }
       ],
       [
        14,
        {
         "text": "Venus + Manticore\nHeart MP x2."
        }
       ],
       [
        14,
        {
         "text": "Venus + Griffin\nINT +25%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Thunderbird\nATK +2% per owned card (max 40%)."
        }
       ],
       [
        14,
        {
         "text": "Venus + Unicorn\nDEF x2, STR 71%."
        }
       ],
       [
        14,
        {
         "text": "Venus + Black Dog\nSTR 141%, DEF half."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Salamander\nTwo orbiting flame shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Serpent\nFour fast orbiting ice shields."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Mandragora\nRecover HP while standing still."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Golem\nExtended post-hit invulnerability."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Cockatrice\nStone immunity; movement slowed."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Manticore\nDamaging poison mist."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Griffin\nShields Nathan while moving."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Thunderbird\nIncoming damage is halved."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Unicorn\nHoly barrier blocks enemy shots."
        }
       ],
       [
        14,
        {
         "text": "Jupiter + Black Dog\nDark cloud; poisons Nathan."
        }
       ],
       [
        14,
        {
         "text": "Mars + Salamander\nFire sword; 110% attack power."
        }
       ],
       [
        14,
        {
         "text": "Mars + Serpent\nFast ice sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Mandragora\nLarge plant sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Golem\nHammer plus a ground quake."
        }
       ],
       [
        14,
        {
         "text": "Mars + Cockatrice\nStone blades."
        }
       ],
       [
        14,
        {
         "text": "Mars + Manticore\nPoison claws strike twice."
        }
       ],
       [
        14,
        {
         "text": "Mars + Griffin\nHold X to charge a long slash."
        }
       ],
       [
        14,
        {
         "text": "Mars + Thunderbird\nTap X repeatedly for a combo."
        }
       ],
       [
        14,
        {
         "text": "Mars + Unicorn\nLong holy sword."
        }
       ],
       [
        14,
        {
         "text": "Mars + Black Dog\nSlow, powerful dark gun."
        }
       ],
       [
        14,
        {
         "text": "Diana + Salamander\nWhip launches a fireball."
        }
       ],
       [
        14,
        {
         "text": "Diana + Serpent\nShort-range ice shards pierce enemies."
        }
       ],
       [
        14,
        {
         "text": "Diana + Mandragora\nThree drifting petal plumes."
        }
       ],
       [
        14,
        {
         "text": "Diana + Golem\nPiercing earth wave follows the ground."
        }
       ],
       [
        14,
        {
         "text": "Diana + Cockatrice\nThree arcing petrifying stones."
        }
       ],
       [
        14,
        {
         "text": "Diana + Manticore\nSticky poison blob hits repeatedly."
        }
       ],
       [
        14,
        {
         "text": "Diana + Griffin\nFast piercing wind shot."
        }
       ],
       [
        14,
        {
         "text": "Diana + Thunderbird\nLightning while spinning the whip."
        }
       ],
       [
        14,
        {
         "text": "Diana + Unicorn\nHoming holy orb; repeated hits."
        }
       ],
       [
        14,
        {
         "text": "Diana + Black Dog\nEight piercing dark shots burst outward."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Salamander\nThrow a fire bomb."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Serpent\nIce orb bursts into eight shards."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Mandragora\nFlower leaves a damaging leaf trail."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Golem\nFive spears rise from the ground."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Cockatrice\nSix falling stone meteors."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Manticore\nLingering poison cloud."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Griffin\nTornado fires wind projectiles."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Thunderbird\nLightning orb sticks to its target."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Unicorn\nRain of holy lances."
        }
       ],
       [
        14,
        {
         "text": "Apollo + Black Dog\nLarge homing dark orb."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Salamander\nFire damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Serpent\nIce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Mandragora\nSlash damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Golem\nStrike damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Cockatrice\nStone damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Manticore\nPoison damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Griffin\nPierce damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Thunderbird\nLightning damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Unicorn\nHoly damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Neptune + Black Dog\nDark damage reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Salamander\nBat familiar shoots when you attack."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Serpent\nGhost attacks nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Mandragora\nOwl shoots when Nathan attacks."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Golem\nHawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Cockatrice\nMedusa fires petrifying shots."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Manticore\nMist attacks enemies behind Nathan."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Griffin\nFairy shoots while the whip spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Thunderbird\nElectric hawk dives into enemies."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Unicorn\nAngel throws knives during spins."
        }
       ],
       [
        14,
        {
         "text": "Saturn + Black Dog\nDevil: spin longer for stronger shots."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Salamander\nSummon fire across nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Serpent\nSummon ice; freezes nearby enemies."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Mandragora\nSummon a burst of plant energy."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Golem\nSummon falling rocks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Cockatrice\nSummon petrifying stone attacks."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Manticore\nSummon a cloud of poison."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Griffin\nSummon a sweeping wind attack."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Thunderbird\nSummon nearby lightning strikes."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Unicorn\nHeals you and nearby allies for 16% HP."
        }
       ],
       [
        14,
        {
         "text": "Uranus + Black Dog\nSummon darkness; hits heal 1% HP."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Salamander\nItem Crash from your B subweapon."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Serpent\nExtra subweapon; excludes Cross."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Mandragora\nSubweapon mastery XP +20%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Golem\nA shadow mirrors attacks."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Cockatrice\nDEF +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Manticore\nSubweapon MP costs reduced by 50%."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Griffin\nDouble movement speed."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Thunderbird\nATK +1%/6 min as Nathan (max 20%)."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Unicorn\nInvincible; attacks deal no damage."
        }
       ],
       [
        14,
        {
         "text": "Pluto + Black Dog\nSkeleton: any hit kills; rare big bone."
        }
       ],
       [
        14,
        {
         "text": "\u80a9\u304b\u3089\u524d\u65b9\u3078\u7a81\u9032\u3057\u3001\n\u9032\u8def\u4e0a\u306e\u6575\u3092\u653b\u6483\u3059\u308b\u3002"
        }
       ]
      ]
     }
    },
    "data/player/dllTest12.dll": {
     "kind": "nathan-module",
     "params": {}
    },
    "data/menu/": {
     "kind": "nathan-menu-art",
     "params": {
      "files": {
       "nathan_menu_art.png": "files/nathan/nathan_menu_art.png"
      }
     }
    },
    "data/opd/player/nathan/": {
     "kind": "cotm-nathan-art",
     "params": {
      "files": {
       "graves_down_spike.png": "files/nathan/graves_down_spike.png",
       "graves_diagonal_spike.png": "files/nathan/graves_diagonal_spike.png"
      }
     }
    },
    "data/opd/weapon/wp/": {
     "kind": "cotm-nathan-art",
     "params": {
      "files": {
       "graves_down_spike.png": "files/nathan/graves_down_spike.png",
       "graves_diagonal_spike.png": "files/nathan/graves_diagonal_spike.png"
      }
     }
    },
    "data/sound/": {
     "kind": "cotm-nathan-bank",
     "params": {}
    }
   },
   "player_module": {
    "dll": "data/player/dllTest12.dll",
    "guest": "data/player/dlltest12.dll",
    "code": "nathan"
   }
  }
 ],
 "overlays": [
  {
   "id": "tackle",
   "target": "data/player/martialartsset.dat",
   "build": {
    "kind": "table-row",
    "params": {
     "mode": "append",
     "magic": "MART",
     "version": 1,
     "size": 60,
     "first": 11,
     "row": 1,
     "check": [
      [
       4,
       "u32",
       154
      ],
      [
       8,
       "u32",
       154
      ],
      [
       44,
       "u32",
       16
      ]
     ],
     "set": [
      [
       4,
       "u32",
       166
      ],
      [
       8,
       "u32",
       166
      ],
      [
       44,
       "u32",
       2048
      ],
      [
       38,
       "u16",
       15
      ]
     ],
     "text_ids": [
      4,
      8
     ]
    }
   },
   "expect_sha256": "ec622c361c3012509c32e899be2dc273c39b9502103024ed3003f0c762fa4cf0",
   "sha256": "a4d2f1b19b9e7664cee4f7bca4c2b15e489e6ebae46c4c27805ff43bf678e710"
  },
  {
   "id": "tackle-text-de",
   "target": "data/text/textres_de.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "de",
     "strings": [
      [
       13,
       166,
       "Rempler"
      ],
      [
       14,
       166,
       "Schulterangriff nach vorn, der\nGegner auf dem Weg trifft."
      ]
     ]
    }
   },
   "expect_sha256": "910b8314b2db4fd48cda6bff27258020892834b1eaa4613960a4158ce60ad1db",
   "sha256": "4e171d003ad1f777d51f136de42237d673469ce954ab4cf30d344ced99d9508e"
  },
  {
   "id": "tackle-text-en",
   "target": "data/text/textres_en.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "en",
     "strings": [
      [
       13,
       166,
       "Tackle"
      ],
      [
       14,
       166,
       "Dash forward with a shoulder\ncharge that strikes foes in your\npath."
      ]
     ]
    }
   },
   "expect_sha256": "472be5b07ba44245ccacc12c66d7ba77fda9267f0ca7717131dd5a0a5aa9f1c0",
   "sha256": "6613105811d3edce03bdc05a839447bc69f24d125ab4f798521c7af15883c5f7"
  },
  {
   "id": "tackle-text-es",
   "target": "data/text/textres_es.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "es",
     "strings": [
      [
       13,
       166,
       "Placaje"
      ],
      [
       14,
       166,
       "Embiste hacia delante con el\nhombro y golpea a los enemigos."
      ]
     ]
    }
   },
   "expect_sha256": "4e37627c4113c4caf25a142bfd5045fcbefbca013a92d8332de5522746885f8e",
   "sha256": "58f0f1c3077d0c604d1f7ac5f94d72cafd9838f40bd278930806ec69b364e10e"
  },
  {
   "id": "tackle-text-fr",
   "target": "data/text/textres_fr.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "fr",
     "strings": [
      [
       13,
       166,
       "Charge"
      ],
      [
       14,
       166,
       "Foncez en avant d'un coup\nd'\u00e9paule qui frappe les ennemis."
      ]
     ]
    }
   },
   "expect_sha256": "c7717348374fdb7a9e1c43d91e03f9a0bd0651f736c20926d90f40bcf17060a2",
   "sha256": "6bc2e46e1074e0abeac4d3fc9f932785dcbab63808078e291e319896fd3f8fda"
  },
  {
   "id": "tackle-text-it",
   "target": "data/text/textres_it.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "it",
     "strings": [
      [
       13,
       166,
       "Carica"
      ],
      [
       14,
       166,
       "Scatta in avanti con una spallata\nche colpisce i nemici sul cammino."
      ]
     ]
    }
   },
   "expect_sha256": "860ba8ca28b1d70c5d649952815fc40a3fbec3de556f3b72cfdb3d64d533839a",
   "sha256": "ed055c25d2138566fd730fb5a9a04db2974edc15c43c9630bc5caaf8690fe421"
  },
  {
   "id": "tackle-text-ja",
   "target": "data/text/textres_ja.txrc",
   "build": {
    "kind": "text-add",
    "params": {
     "lang": "ja",
     "strings": [
      [
       13,
       166,
       "\u30bf\u30c3\u30af\u30eb"
      ],
      [
       14,
       166,
       "\u80a9\u304b\u3089\u524d\u65b9\u3078\u7a81\u9032\u3057\u3001\n\u9032\u8def\u4e0a\u306e\u6575\u3092\u653b\u6483\u3059\u308b\u3002"
      ]
     ]
    }
   },
   "expect_sha256": "4ebdeb1279eae7c35b7f09c1a34896f3f30a86ebc2fc67de0eebb7d422ae92fa",
   "sha256": "8dd5b94a2144825249228861bd38a131370d57eb2d4ed250124da3db018dfc51"
  },
  {
   "id": "bits-guardset",
   "target": "data/player/guardset.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "GURD",
     "version": 1,
     "size": 78,
     "offset": 20,
     "type": "u32",
     "test": 540,
     "set": 2048
    }
   },
   "expect_sha256": "e00ba6c3ec5caa1380858296be9e2baa33a43014d3d1d1a98611df8d6c6a9050",
   "sha256": "34ba6af99f9fa0d61a822cbfc5fbb0c70cb769e5bc886d95ba9c8a72bdc63c8a"
  },
  {
   "id": "bits-subweaponset",
   "target": "data/player/subweaponset.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "SWPN",
     "version": 3,
     "size": 70,
     "offset": 34,
     "type": "u32",
     "test": 24,
     "set": 2048
    }
   },
   "expect_sha256": "d48798a973eda3a9491e9e5d6f69c735ccaf88b952e7484b658460e6049c6e02",
   "sha256": "9825c1cf359741e302b9c66149af07f99f2836643bf8bc94dc6d52c9841adf67"
  },
  {
   "id": "bits-guardset-dlc02",
   "target": "dlc:02/data/item/guardset_dlc02.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "GURD",
     "version": 1,
     "size": 78,
     "offset": 20,
     "type": "u32",
     "test": 540,
     "set": 2048
    }
   },
   "expect_sha256": "ac17aea3fb0b7c494a7475994d0490d97b359ca18719bfc3f8ebb6077b495ce8",
   "sha256": "cb2207d9d03ddae03e223fb2fd4e281a877d525ceaf389547264b2fd10b155aa",
   "enabled_if": "dlc.02=installed"
  },
  {
   "id": "bits-guardset-dlc03",
   "target": "dlc:03/data/item/guardset_dlc03.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "GURD",
     "version": 1,
     "size": 78,
     "offset": 20,
     "type": "u32",
     "test": 540,
     "set": 2048
    }
   },
   "expect_sha256": "8d2b336d302d6d8ca1dcd7771fbbeba56f417b5d16826523056690c6468b2f7c",
   "sha256": "152d374b2a6e10b2884d36eabcd1abe02b90dbddc73a6cff788ec7d98b20ce70",
   "enabled_if": "dlc.03=installed"
  },
  {
   "id": "bits-guardset-dlc04",
   "target": "dlc:04/data/item/guardset_dlc04.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "GURD",
     "version": 1,
     "size": 78,
     "offset": 20,
     "type": "u32",
     "test": 540,
     "set": 2048
    }
   },
   "expect_sha256": "d5892061df4a6c842443b04ec9dd4a57780e6d1e30eb63070cb9c0b6540aec72",
   "sha256": "c97623c2acecf9b7e5c56f3ae28392f67abe6f5677676ca171e945d202fce9b5",
   "enabled_if": "dlc.04=installed"
  },
  {
   "id": "bits-guardset-dlc07",
   "target": "dlc:07/data/item/guardset_dlc07.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "GURD",
     "version": 1,
     "size": 78,
     "offset": 20,
     "type": "u32",
     "test": 540,
     "set": 2048
    }
   },
   "expect_sha256": "f76b6f71a39c0ded5ae3ddf2f3c7092beda34b7ae69b5f77a61104fc4041cb02",
   "sha256": "353db2fd87cf784786c799c510aff3d5b2fc548e1c063a86df5d7e4c9c5aa2ba",
   "enabled_if": "dlc.07=installed"
  },
  {
   "id": "bits-subweaponset-dlc02",
   "target": "dlc:02/data/item/subweaponset_dlc02.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "SWPN",
     "version": 3,
     "size": 70,
     "offset": 34,
     "type": "u32",
     "test": 24,
     "set": 2048
    }
   },
   "expect_sha256": "d9e27fc7511818d8a4c92ff5eaba899b20338450cab8ac5a8552aeb067dc8020",
   "sha256": "883450efd27cde04c5e8b42d88dfc80c044cc059474ed793fcd5f6d7d9ae5f2a",
   "enabled_if": "dlc.02=installed"
  },
  {
   "id": "bits-subweaponset-dlc04",
   "target": "dlc:04/data/item/subweaponset_dlc04.dat",
   "build": {
    "kind": "table-bits",
    "params": {
     "magic": "SWPN",
     "version": 3,
     "size": 70,
     "offset": 34,
     "type": "u32",
     "test": 24,
     "set": 2048
    }
   },
   "expect_sha256": "555afb9ed65903cd5315c541a3bbb518f317a014629c9a30129b756f70a4083f",
   "sha256": "9fa3f87b3aacf291d52c1fb9860a6a7f62f27d8587bfc49969491ee7b4cad0a7",
   "enabled_if": "dlc.04=installed"
  },
  {
   "id": "drops",
   "target": "data/enemy/enemyparam.dat",
   "build": {
    "kind": "enemy-drops",
    "params": {
     "drops": [
      [
       "ya_skl",
       393306,
       25
      ],
      [
       "sf_une",
       393318,
       25
      ],
      [
       "disk00",
       393319,
       25
      ],
      [
       "troop",
       393320,
       25
      ],
      [
       "fu_sg",
       393321,
       25
      ],
      [
       "frdm",
       393322,
       25
      ],
      [
       "sedm",
       393323,
       25
      ],
      [
       "honeb",
       393307,
       25
      ],
      [
       "oferia",
       393308,
       25
      ],
      [
       "syoku",
       393309,
       25
      ],
      [
       "ent",
       393310,
       25
      ],
      [
       "medusa",
       393311,
       5
      ],
      [
       "grasha",
       393312,
       25
      ],
      [
       "harpy",
       393313,
       25
      ],
      [
       "thdm",
       393314,
       25
      ]
     ]
    }
   },
   "expect_sha256": "24a8657f0f5e30aa34b3cac95ad3fa18f2134d575386e84271c7f57f7dd3c951",
   "sha256": "c848b53032fbbe037308275e80cb01f91a9b34b50a4f18896314b9591c436ae6"
  },
  {
   "id": "drops-dlc07",
   "target": "dlc:07/data/enemy/enemyparam07.dat",
   "build": {
    "kind": "enemy-drops",
    "params": {
     "drops": [
      [
       "DLL_FuSimon",
       393306,
       25
      ]
     ]
    }
   },
   "expect_sha256": "3fd5a598c7a6cfe96ca1d76a1f36f39025ce6376613d182b86a905a9d42eb804",
   "sha256": "c03ee6a784931e48815183603dadc1e63061583d38b3cfbeb6567932b624f45b",
   "enabled_if": "dlc.07=installed"
  },
  {
   "id": "chest-stage00-01",
   "target": "data/stage/stage00_01_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      4,
      5
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       108,
       10
      ]
     ]
    }
   },
   "expect_sha256": "b8987574dea8f92d776df8cdad87bd578ae6b6382bc7508b6e2db56cf659b20a",
   "sha256": "976d696b7f58f449fe7dfa74d66a29ecb2ee6d95dc8797956722aba315d86b5d"
  },
  {
   "id": "chest-stage00-02",
   "target": "data/stage/stage00_02_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      3,
      4
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       99,
       10
      ]
     ]
    }
   },
   "expect_sha256": "53464aa4fed6b7314efc4ac6accbe635d8e5b37fb84c68071d5a4f3be632af4b",
   "sha256": "a1286cf869eb4b37f42553bd2284932056d2b363a80d45db332531357eabfdc3"
  },
  {
   "id": "chest-stage00-05",
   "target": "data/stage/stage00_05_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      2,
      3
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       109,
       10
      ]
     ]
    }
   },
   "expect_sha256": "cf44be32a970f77e79dad19aff9891ea85d8d76081a46e2be24e883bd2cfd233",
   "sha256": "2d7f51970c171c1f05510c2fedd06f9680c9dcd32cade6403f2c00e5c38ebf41"
  },
  {
   "id": "chest-stage00-07",
   "target": "data/stage/stage00_07_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      1,
      2
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       100,
       10
      ]
     ]
    }
   },
   "expect_sha256": "d4dd9d82cd8b4ece2f1466e571b47f7731e32adc50efab03994fe7343889a882",
   "sha256": "4c78f37752ecd8a9753c8c75f81e7afe7a21a8a00732642aeb9d16b66a922ad2"
  },
  {
   "id": "chest-stage00-08",
   "target": "data/stage/stage00_08_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      1
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       110,
       10
      ]
     ]
    }
   },
   "expect_sha256": "3bf4ff981a321c611b5c33c9bb1a41ff17a00c0d2418c5b834fcde6e9bfcb14a",
   "sha256": "46bfe6c052f4bbe9c89608b3dd7982505431780d01722bf33289af98cd0b2e98"
  },
  {
   "id": "chest-stage00-04",
   "target": "dlc:01/data/stage/stage00_04_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      1
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       99,
       10
      ]
     ]
    }
   },
   "expect_sha256": "33eea4cfde4a12fc610f8e8aafd297c2c81298b762a2042bad9efb3f4726f9c6",
   "sha256": "25d720c9076cfcb61cb517ffaa20b93b8ea6a8204d852ff508b2576b5e8e0cf3",
   "enabled_if": "dlc.01=installed"
  },
  {
   "id": "chest-stage00-03",
   "target": "dlc:02/data/stage/stage00_03_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      208
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       109,
       10
      ]
     ]
    }
   },
   "expect_sha256": "1c84428256f8628d3d4c019980bc5252f72147de714bc5c241481d00d079c628",
   "sha256": "69c8ba203a642c7f3b4795a51bc4f0edfc7e820d94c667e6ac9702816340f585",
   "enabled_if": "dlc.02=installed"
  },
  {
   "id": "chest-stage00-09",
   "target": "dlc:03/data/stage/stage00_09_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      209
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       108,
       10
      ]
     ]
    }
   },
   "expect_sha256": "5c387ae5d3410c7b39dd7b0dcaed0d10c34ef9d2eb938cb2b079c62392ff9aea",
   "sha256": "1de16b2b3af9c42e44960c5c9f537dae20901cdf47ff3ab304e3cd89c532a6de",
   "enabled_if": "dlc.03=installed"
  },
  {
   "id": "chest-stage00-10",
   "target": "dlc:04/data/stage/stage00_10_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      306
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       110,
       10
      ]
     ]
    }
   },
   "expect_sha256": "8c8720430a3acc2c8e0c900e522bb54cd354e3e3e32e1c5273e1c0c7513e80a6",
   "sha256": "ad436db6cf029781590f715336a45c3a9db5f6394b89cd59ce13301e0662ad19",
   "enabled_if": "dlc.04=installed"
  },
  {
   "id": "chest-stage00-11",
   "target": "dlc:07/data/stage/stage00_11_set_hard.dat",
   "build": {
    "kind": "chest-items",
    "params": {
     "style": 4,
     "pools": [
      0,
      403
     ],
     "expect_chests": 1,
     "add": [
      [
       6,
       100,
       10
      ]
     ]
    }
   },
   "expect_sha256": "4abf0d5d74f9297e398a4ce8a27b60d3c46db87fc6cf0fa96de9e2943381c623",
   "sha256": "8923f39be9bc9c8be4522b0e437c2a52c4eb6444b680fc40ce422b4d0bc618ac",
   "enabled_if": "dlc.07=installed"
  },
  {
   "id": "card-icon-f-ui-equip1a",
   "target": "data/opd/menu/f_ui_equip1a.csr",
   "build": {
    "kind": "card-icon-art",
    "params": {
     "files": {
      "card_slot_icon_source.png": "files/card/card_slot_icon_source.png"
     }
    },
    "output": "f_ui_equip1a.csr"
   },
   "expect_sha256": "a8ea2ffab3ff0b3dff7c756f0aa174d6249203878b5f9b7de55975c2d931f695",
   "sha256": "e203611d8f55c255d6397c8b33247d32107db89f0647ce6e36de2b00409a7acd"
  },
  {
   "id": "card-icon-p-ui-equip0",
   "target": "data/opd/menu/p_ui_equip0.opd",
   "build": {
    "kind": "card-icon-art",
    "params": {
     "files": {
      "card_slot_icon_source.png": "files/card/card_slot_icon_source.png"
     }
    },
    "output": "p_ui_equip0.opd"
   },
   "expect_sha256": "f9b12f1042daf064255b9421629000cabb231a639dc3011deec85fd4b5dec014",
   "sha256": "acb7939cb82fdebe0cec79977a5fc55cefc5caa4246367392033669b41f9ff92"
  }
 ],
 "features": [
  {
   "id": "nathan-dss",
   "families": [
    "wrexxial"
   ],
   "settings": {
    "player_vtable": 2204903656,
    "character_id": 12,
    "whip_item": 196,
    "whip_weapon": 145,
    "mercury_item": 1741,
    "salamander_item": 1742,
    "venus_item": 1753,
    "martial_art": 11
   },
   "data": [
    {
     "file": "nathan-dss.dat",
     "build": {
      "kind": "cotm-nathan-art",
      "params": {
       "files": {
        "graves_down_spike.png": "files/nathan/graves_down_spike.png",
        "graves_diagonal_spike.png": "files/nathan/graves_diagonal_spike.png"
       }
      },
      "output": "nathan-dss.dat"
     },
     "sha256": "2bdca6f40aa1a37c91c94ba459c453f0f4cdd621a1ff59ea6dbe99daad118f56"
    }
   ]
  },
  {
   "id": "card-icon",
   "families": [
    "wrexxial"
   ],
   "settings": {
    "character": 12
   }
  }
 ],
 "groups": []
}
<!-- METADATA-EXPORT-02-END -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

## Export 3: `research/cotm-enemies-items.json`

- Historical project path: `harmonyrecomp/research/cotm-enemies-items.json`
- Size: 904 bytes
- SHA-256: `98b562328d74f461aaaa8c414bb112995c9eec59ed3114dcd63da184234a00f3`

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
<!-- METADATA-EXPORT-03-BEGIN -->
{
 "items": [
  {
   "type": 6,
   "index": 116,
   "name": {
    "de": "Poison Worm",
    "en": "Poison Worm",
    "es": "Poison Worm",
    "fr": "Poison Worm",
    "it": "Poison Worm",
    "ja": "Poison Worm"
   }
  },
  {
   "type": 6,
   "index": 117,
   "name": {
    "de": "Zerberus",
    "en": "Cerberus",
    "es": "Cerbero",
    "fr": "Cerbère",
    "it": "Cerbero",
    "ja": "ケルベロス"
   }
  },
  {
   "type": 6,
   "index": 118,
   "name": {
    "de": "Skelettbomber",
    "en": "Skeleton Bomber",
    "es": "Esqueleto bombardero",
    "fr": "Squelette bombardier",
    "it": "Scheletro bombarolo",
    "ja": "スケルトンボマー"
   }
  },
  {
   "type": 8,
   "index": 26,
   "name": {
    "de": "Blitzkugel",
    "en": "Lightning Orb",
    "es": "Orbe de rayos",
    "fr": "Orbe de foudre",
    "it": "Sfera fulminante",
    "ja": "ライトニングオーブ"
   }
  }
 ]
}

<!-- METADATA-EXPORT-03-END -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

## Export 4: `research/library-index.json`

- Historical project path: `harmonyrecomp/research/library-index.json`
- Size: 59542 bytes
- SHA-256: `9bfaad478c386833fce1ec290ea10d752ccd156d98712bd7c24d1063f6d2d5a8`

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~text
<!-- METADATA-EXPORT-04-BEGIN -->
{
 "stages": [
  {
   "key": "stage00_00",
   "package": 0,
   "content_id": "",
   "width": 270,
   "height": 152,
   "def": {
    "stage": "stage00_00",
    "map": "map00_00",
    "chapter": 1,
    "stage_id": 786537,
    "u28": 406,
    "u2c": 97,
    "u30": 0,
    "u34": 0,
    "bgm": "BGM_1_1",
    "bgm_boss": "BGM_1_B1",
    "bgm_extra": ""
   },
   "tiles_fg": 5259,
   "tiles_bg": 14997
  },
  {
   "key": "stage00_01",
   "package": 0,
   "content_id": "",
   "width": 270,
   "height": 152,
   "def": {
    "stage": "stage00_01",
    "map": "map00_01",
    "chapter": 2,
    "stage_id": 786538,
    "u28": 274,
    "u2c": 197,
    "u30": 0,
    "u34": 0,
    "bgm": "BGM_1_2",
    "bgm_boss": "BGM_1_B1",
    "bgm_extra": ""
   },
   "tiles_fg": 9957,
   "tiles_bg": 25900
  },
  {
   "key": "stage00_02",
   "package": 0,
   "content_id": "",
   "width": 248,
   "height": 140,
   "def": {
    "stage": "stage00_02",
    "map": "map00_02",
    "chapter": 3,
    "stage_id": 786539,
    "u28": 239,
    "u2c": 251,
    "u30": 0,
    "u34": 0,
    "bgm": "BGM_1_3",
    "bgm_boss": "BGM_1_B2",
    "bgm_extra": ""
   },
   "tiles_fg": 2147,
   "tiles_bg": 22141
  },
  {
   "key": "stage00_05",
   "package": 0,
   "content_id": "",
   "width": 270,
   "height": 152,
   "def": {
    "stage": "stage00_05",
    "map": "map00_05",
    "chapter": 4,
    "stage_id": 786542,
    "u28": 416,
    "u2c": 130,
    "u30": 1,
    "u34": 0,
    "bgm": "BGM_2_3",
    "bgm_boss": "BGM_2_B2",
    "bgm_extra": ""
   },
   "tiles_fg": 6411,
   "tiles_bg": 20521
  },
  {
   "key": "stage00_07",
   "package": 0,
   "content_id": "",
   "width": 248,
   "height": 140,
   "def": {
    "stage": "stage00_07",
    "map": "map00_07",
    "chapter": 5,
    "stage_id": 786544,
    "u28": 273,
    "u2c": 127,
    "u30": 1,
    "u34": 0,
    "bgm": "BGM_3_2",
    "bgm_boss": "BGM_3_B1",
    "bgm_extra": ""
   },
   "tiles_fg": 3883,
   "tiles_bg": 11385
  },
  {
   "key": "stage00_08",
   "package": 0,
   "content_id": "",
   "width": 232,
   "height": 132,
   "def": {
    "stage": "stage00_08",
    "map": "map00_08",
    "chapter": 6,
    "stage_id": 786545,
    "u28": 57,
    "u2c": 116,
    "u30": 2,
    "u34": 0,
    "bgm": "BGM_3_3",
    "bgm_boss": "BGM_3_B2",
    "bgm_extra": "BGM_3_B3"
   },
   "tiles_fg": 5743,
   "tiles_bg": 14112
  },
  {
   "key": "stage00_04",
   "package": 1,
   "content_id": "36DA9EF296B35F21C2470D71D9A21F5F8DFC6DDE58",
   "width": 355,
   "height": 200,
   "def": {
    "stage": "stage00_04",
    "map": "map00_04",
    "chapter": 7,
    "stage_id": 786541,
    "u28": 256,
    "u2c": 48,
    "u30": 4,
    "u34": 1,
    "bgm": "BGM_2_2",
    "bgm_boss": "BGM_2_B1",
    "bgm_extra": ""
   },
   "tiles_fg": 2234,
   "tiles_bg": 3155
  },
  {
   "key": "stage00_09",
   "package": 3,
   "content_id": "8DB70085912C5829AC27A086CB48D8B39E2744FA58",
   "width": 361,
   "height": 203,
   "def": {
    "stage": "stage00_09",
    "map": "map00_09",
    "chapter": 9,
    "stage_id": 202113025,
    "u28": 288,
    "u2c": 129,
    "u30": 3,
    "u34": 0,
    "bgm": "BGM_DLC01_03",
    "bgm_boss": "BGM_DLC01_04",
    "bgm_extra": ""
   },
   "tiles_fg": 2353,
   "tiles_bg": 5428
  },
  {
   "key": "stage00_03",
   "package": 2,
   "content_id": "9CF520072EB8FA1F1BFFAE7F2C4CC375043CDA9658",
   "width": 280,
   "height": 158,
   "def": {
    "stage": "stage00_03",
    "map": "map00_03",
    "chapter": 8,
    "stage_id": 135004162,
    "u28": 96,
    "u2c": 352,
    "u30": 3,
    "u34": 0,
    "bgm": "BGM_DLC01_01",
    "bgm_boss": "BGM_DLC01_02",
    "bgm_extra": ""
   },
   "tiles_fg": 4003,
   "tiles_bg": 4417
  },
  {
   "key": "stage00_10",
   "package": 4,
   "content_id": "B7ED140B15B0633AF9A9CDC03BA3FCDCAE40188D58",
   "width": 394,
   "height": 221,
   "def": {
    "stage": "stage00_10",
    "map": "map00_10",
    "chapter": 10,
    "stage_id": 269221888,
    "u28": 50,
    "u2c": 63,
    "u30": 3,
    "u34": 0,
    "bgm": "BGM_DLC01_10",
    "bgm_boss": "BGM_DLC01_11",
    "bgm_extra": ""
   },
   "tiles_fg": 75,
   "tiles_bg": 2428
  },
  {
   "key": "stage00_11",
   "package": 7,
   "content_id": "E939382FFF0128B6E9FBA68C8F1BDB186EA8ABA758",
   "width": 280,
   "height": 158,
   "def": {
    "stage": "stage00_11",
    "map": "map00_11",
    "chapter": 11,
    "stage_id": 470548480,
    "u28": 457,
    "u2c": 139,
    "u30": 3,
    "u34": 0,
    "bgm": "BGM_DLC04_01",
    "bgm_boss": "BGM_DLC04_02",
    "bgm_extra": ""
   },
   "tiles_fg": 1174,
   "tiles_bg": 1305
  }
 ],
 "enemies": [
  {
   "name": "amala",
   "stages": [
    "stage00_00"
   ],
   "template": {
    "x": 2592,
    "y": 2170,
    "name": "amala",
    "flags": 1,
    "params": "0000000000000000"
   }
  },
  {
   "name": "armc02",
   "stages": [
    "stage00_00",
    "stage00_05",
    "stage00_09",
    "stage00_03"
   ],
   "template": {
    "x": 3744,
    "y": 1200,
    "name": "armc02",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "asyu",
   "stages": [
    "stage00_04"
   ],
   "template": {
    "x": 5649,
    "y": 624,
    "name": "asyu",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "axe_am",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_04"
   ],
   "template": {
    "x": 1081,
    "y": 1944,
    "name": "axe_am",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "boosk",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_09"
   ],
   "template": {
    "x": 5825,
    "y": 1310,
    "name": "boosk",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "brau",
   "stages": [
    "stage00_05"
   ],
   "template": {
    "x": 7392,
    "y": 608,
    "name": "brau",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "buer",
   "stages": [
    "stage00_07",
    "stage00_08",
    "stage00_04"
   ],
   "template": {
    "x": 5152,
    "y": 1160,
    "name": "buer",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "cyupa",
   "stages": [
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_03"
   ],
   "template": {
    "x": 381,
    "y": 1696,
    "name": "cyupa",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "death",
   "stages": [
    "stage00_07"
   ],
   "template": {
    "x": 4216,
    "y": 573,
    "name": "death",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "disk00",
   "stages": [
    "stage00_01",
    "stage00_07",
    "stage00_08",
    "stage00_03"
   ],
   "template": {
    "x": 1145,
    "y": 775,
    "name": "disk00",
    "flags": 1,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCaltair",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 7153,
    "y": 1795,
    "name": "DLL_FCaltair",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCaxe",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 8736,
    "y": 1599,
    "name": "DLL_FCaxe",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCbat",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 6642,
    "y": 3056,
    "name": "DLL_FCbat",
    "flags": 1,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCbigbat",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 8446,
    "y": 3056,
    "name": "DLL_FCbigbat",
    "flags": 1,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCbonep",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 5584,
    "y": 2671,
    "name": "DLL_FCbonep",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCcrow",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 4176,
    "y": 2285,
    "name": "DLL_FCcrow",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCdeath",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 7936,
    "y": 938,
    "name": "DLL_FCdeath",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FcDracula",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 737,
    "y": 560,
    "name": "DLL_FcDracula",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FcDraPet",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 2200,
    "y": 550,
    "name": "DLL_FcDraPet",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCfranc",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 5061,
    "y": 1919,
    "name": "DLL_FCfranc",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FcGuillotine",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 6076,
    "y": 2678,
    "name": "DLL_FcGuillotine",
    "flags": 130,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FClance",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 8416,
    "y": 2863,
    "name": "DLL_FClance",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCmedusa",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 5310,
    "y": 2546,
    "name": "DLL_FCmedusa",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCmummy",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 10434,
    "y": 2242,
    "name": "DLL_FCmummy",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCnomi",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 4495,
    "y": 2543,
    "name": "DLL_FCnomi",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCpanther",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 4440,
    "y": 3133,
    "name": "DLL_FCpanther",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCskl",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 3981,
    "y": 2509,
    "name": "DLL_FCskl",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCwhitedra",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x": 7059,
    "y": 1828,
    "name": "DLL_FCwhitedra",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FuDokugan",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 833,
    "y": 1624,
    "name": "DLL_FuDokugan",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FuFugubara",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 2464,
    "y": 2431,
    "name": "DLL_FuFugubara",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FuHannya",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 2144,
    "y": 2336,
    "name": "DLL_FuHannya",
    "flags": 2,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FuHbsr",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 2560,
    "y": 2143,
    "name": "DLL_FuHbsr",
    "flags": 2,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FuHiguruma",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 2752,
    "y": 1407,
    "name": "DLL_FuHiguruma",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FuHisyouka",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 1953,
    "y": 1455,
    "name": "DLL_FuHisyouka",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FuKetsugan",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 1185,
    "y": 2064,
    "name": "DLL_FuKetsugan",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FuKyokotsu",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 7744,
    "y": 1248,
    "name": "DLL_FuKyokotsu",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FuRyukibi",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 1217,
    "y": 688,
    "name": "DLL_FuRyukibi",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_FuSimon",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 2432,
    "y": 1951,
    "name": "DLL_FuSimon",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_PSanfauglir",
   "stages": [
    "stage00_09"
   ],
   "template": {
    "x": 6080,
    "y": 2863,
    "name": "DLL_PSanfauglir",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_PsBeel",
   "stages": [
    "stage00_09"
   ],
   "template": {
    "x": 6712,
    "y": 810,
    "name": "DLL_PsBeel",
    "flags": 336330756,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_PSberrigan",
   "stages": [
    "stage00_09"
   ],
   "template": {
    "x": 7681,
    "y": 1839,
    "name": "DLL_PSberrigan",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_PSfishh",
   "stages": [
    "stage00_03"
   ],
   "template": {
    "x": 1000,
    "y": 354,
    "name": "DLL_PSfishh",
    "flags": 1,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_PSgaibon",
   "stages": [
    "stage00_09"
   ],
   "template": {
    "x": 5505,
    "y": 2448,
    "name": "DLL_PSgaibon",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_PSkillerf",
   "stages": [
    "stage00_03"
   ],
   "template": {
    "x": 2081,
    "y": 912,
    "name": "DLL_PSkillerf",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_PSukobach",
   "stages": [
    "stage00_03"
   ],
   "template": {
    "x": 2913,
    "y": 2128,
    "name": "DLL_PSukobach",
    "flags": 1,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_Region",
   "stages": [
    "stage00_03"
   ],
   "template": {
    "x": 1664,
    "y": 2248,
    "name": "DLL_Region",
    "flags": 151589,
    "params": "0000000000000000"
   }
  },
  {
   "name": "DLL_Ryukotsu",
   "stages": [
    "stage00_11"
   ],
   "template": {
    "x": 8256,
    "y": 768,
    "name": "DLL_Ryukotsu",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "dula00",
   "stages": [
    "stage00_05",
    "stage00_07",
    "stage00_08",
    "stage00_09"
   ],
   "template": {
    "x": 4577,
    "y": 1952,
    "name": "dula00",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "ent",
   "stages": [
    "stage00_01",
    "stage00_09"
   ],
   "template": {
    "x": 1752,
    "y": 200,
    "name": "ent",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "evil",
   "stages": [
    "stage00_07",
    "stage00_08",
    "stage00_04",
    "stage00_09",
    "stage00_03"
   ],
   "template": {
    "x": 5260,
    "y": 1751,
    "name": "evil",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "eye",
   "stages": [
    "stage00_00",
    "stage00_02",
    "stage00_07"
   ],
   "template": {
    "x": 2236,
    "y": 1862,
    "name": "eye",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "fafni",
   "stages": [
    "stage00_00"
   ],
   "template": {
    "x": 6712,
    "y": 350,
    "name": "fafni",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "final",
   "stages": [
    "stage00_08",
    "stage00_04",
    "stage00_03"
   ],
   "template": {
    "x": 3713,
    "y": 1072,
    "name": "final",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "fm68",
   "stages": [
    "stage00_00",
    "stage00_09"
   ],
   "template": {
    "x": 2680,
    "y": 1904,
    "name": "fm68",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "frank",
   "stages": [
    "stage00_05"
   ],
   "template": {
    "x": 4828,
    "y": 2160,
    "name": "frank",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "frdm",
   "stages": [
    "stage00_02",
    "stage00_05",
    "stage00_04",
    "stage00_03"
   ],
   "template": {
    "x": 901,
    "y": 400,
    "name": "frdm",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "fu_he",
   "stages": [
    "stage00_01",
    "stage00_05",
    "stage00_08",
    "stage00_04",
    "stage00_03"
   ],
   "template": {
    "x": 1856,
    "y": 1456,
    "name": "fu_he",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "fu_sg",
   "stages": [
    "stage00_07"
   ],
   "template": {
    "x": 3201,
    "y": 1340,
    "name": "fu_sg",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "grasha",
   "stages": [
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_04"
   ],
   "template": {
    "x": 4152,
    "y": 983,
    "name": "grasha",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "halfh",
   "stages": [
    "stage00_07",
    "stage00_09"
   ],
   "template": {
    "x": 2689,
    "y": 2135,
    "name": "halfh",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "harpy",
   "stages": [
    "stage00_07",
    "stage00_04"
   ],
   "template": {
    "x": 1377,
    "y": 460,
    "name": "harpy",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "honeb",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_04",
    "stage00_09"
   ],
   "template": {
    "x": 7360,
    "y": 1567,
    "name": "honeb",
    "flags": 1,
    "params": "0000000000000000"
   }
  },
  {
   "name": "imp",
   "stages": [
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_08"
   ],
   "template": {
    "x": 5552,
    "y": 940,
    "name": "imp",
    "flags": 1,
    "params": "0000000000000000"
   }
  },
  {
   "name": "last",
   "stages": [
    "stage00_02"
   ],
   "template": {
    "x": 4800,
    "y": 1880,
    "name": "last",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "majo",
   "stages": [
    "stage00_05",
    "stage00_03"
   ],
   "template": {
    "x": 993,
    "y": 1500,
    "name": "majo",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "matan0",
   "stages": [
    "stage00_01",
    "stage00_04"
   ],
   "template": {
    "x": 5121,
    "y": 399,
    "name": "matan0",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "maze",
   "stages": [
    "stage00_01",
    "stage00_05",
    "stage00_07",
    "stage00_08",
    "stage00_03"
   ],
   "template": {
    "x": 1489,
    "y": 320,
    "name": "maze",
    "flags": 1,
    "params": "0000000000000000"
   }
  },
  {
   "name": "minoHD",
   "stages": [
    "stage00_00",
    "stage00_02",
    "stage00_05",
    "stage00_03"
   ],
   "template": {
    "x": 4840,
    "y": 1944,
    "name": "minoHD",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "mum",
   "stages": [
    "stage00_04"
   ],
   "template": {
    "x": 1856,
    "y": 1791,
    "name": "mum",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "nirus",
   "stages": [
    "stage00_00",
    "stage00_02",
    "stage00_05"
   ],
   "template": {
    "x": 5268,
    "y": 2175,
    "name": "nirus",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "oferia",
   "stages": [
    "stage00_01",
    "stage00_03"
   ],
   "template": {
    "x": 4112,
    "y": 280,
    "name": "oferia",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "pros",
   "stages": [
    "stage00_01",
    "stage00_05"
   ],
   "template": {
    "x": 1000,
    "y": 615,
    "name": "pros",
    "flags": 1,
    "params": "0000000000000000"
   }
  },
  {
   "name": "puppet",
   "stages": [
    "stage00_01"
   ],
   "template": {
    "x": 4576,
    "y": 1116,
    "name": "puppet",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "sakyu",
   "stages": [
    "stage00_01",
    "stage00_08"
   ],
   "template": {
    "x": 4828,
    "y": 2119,
    "name": "sakyu",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "sedm",
   "stages": [
    "stage00_01",
    "stage00_07",
    "stage00_08",
    "stage00_03"
   ],
   "template": {
    "x": 4112,
    "y": 280,
    "name": "sedm",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "sf_une",
   "stages": [
    "stage00_01",
    "stage00_03"
   ],
   "template": {
    "x": 953,
    "y": 200,
    "name": "sf_une",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "snip0",
   "stages": [
    "stage00_05",
    "stage00_07",
    "stage00_08",
    "stage00_09"
   ],
   "template": {
    "x": 2500,
    "y": 1184,
    "name": "snip0",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "spec00",
   "stages": [
    "stage00_08",
    "stage00_03"
   ],
   "template": {
    "x": 3400,
    "y": 1360,
    "name": "spec00",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "succ",
   "stages": [
    "stage00_01",
    "stage00_04"
   ],
   "template": {
    "x": 4315,
    "y": 1911,
    "name": "succ",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "syoku",
   "stages": [
    "stage00_01",
    "stage00_09"
   ],
   "template": {
    "x": 1452,
    "y": 200,
    "name": "syoku",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "thdm",
   "stages": [
    "stage00_08"
   ],
   "template": {
    "x": 1696,
    "y": 1800,
    "name": "thdm",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "troop",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_05",
    "stage00_07",
    "stage00_08",
    "stage00_04",
    "stage00_09",
    "stage00_03"
   ],
   "template": {
    "x": 3881,
    "y": 2136,
    "name": "troop",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "wdrag",
   "stages": [
    "stage00_01",
    "stage00_02",
    "stage00_07",
    "stage00_04"
   ],
   "template": {
    "x": 8064,
    "y": 544,
    "name": "wdrag",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "x1dr00",
   "stages": [
    "stage00_08"
   ],
   "template": {
    "x": 641,
    "y": 400,
    "name": "x1dr00",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "YA_SK7",
   "stages": [
    "stage00_07",
    "stage00_08",
    "stage00_04",
    "stage00_09",
    "stage00_03"
   ],
   "template": {
    "x": 2577,
    "y": 1751,
    "name": "YA_SK7",
    "flags": 0,
    "params": "0000000000000000"
   }
  },
  {
   "name": "ya_skl",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_04",
    "stage00_09"
   ],
   "template": {
    "x": 1381,
    "y": 1944,
    "name": "ya_skl",
    "flags": 0,
    "params": "0000000000000000"
   }
  }
 ],
 "spawners": [
  {
   "name": "DLL_FCfishman",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x1": 3190,
    "y1": 3371,
    "x2": 3555,
    "y2": 3377,
    "name": "DLL_FCfishman",
    "params": "0a03000000000000",
    "tail": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCghost",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x1": 2634,
    "y1": 2619,
    "x2": 3186,
    "y2": 2731,
    "name": "DLL_FCghost",
    "params": "0402000000000000",
    "tail": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCmeduhead",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x1": 3348,
    "y1": 2651,
    "x2": 4044,
    "y2": 2667,
    "name": "DLL_FCmeduhead",
    "params": "1903000000000000",
    "tail": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCredskl",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x1": 3488,
    "y1": 1599,
    "x2": 3488,
    "y2": 1599,
    "name": "DLL_FCredskl",
    "params": "0001010000000000",
    "tail": "0000000000000000"
   }
  },
  {
   "name": "DLL_FCzombi",
   "stages": [
    "stage00_10"
   ],
   "template": {
    "x1": 1682,
    "y1": 3076,
    "x2": 2802,
    "y2": 3184,
    "name": "DLL_FCzombi",
    "params": "140a010000000000",
    "tail": "0000000000000000"
   }
  },
  {
   "name": "imp",
   "stages": [
    "stage00_02"
   ],
   "template": {
    "x1": 1296,
    "y1": 304,
    "x2": 1568,
    "y2": 352,
    "name": "imp",
    "params": "3202000000000000",
    "tail": "0000000000000000"
   }
  },
  {
   "name": "medusa",
   "stages": [
    "stage00_07",
    "stage00_08"
   ],
   "template": {
    "x1": 352,
    "y1": 1648,
    "x2": 800,
    "y2": 1952,
    "name": "medusa",
    "params": "1e06000000000001",
    "tail": "0000000000000000"
   }
  },
  {
   "name": "mum",
   "stages": [
    "stage00_04"
   ],
   "template": {
    "x1": 2848,
    "y1": 3104,
    "x2": 3552,
    "y2": 3119,
    "name": "mum",
    "params": "0d03010000000000",
    "tail": "0000000000000000"
   }
  },
  {
   "name": "sf_bor",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_05",
    "stage00_04",
    "stage00_03"
   ],
   "template": {
    "x1": 2816,
    "y1": 674,
    "x2": 3024,
    "y2": 1150,
    "name": "sf_bor",
    "params": "0903000000000000",
    "tail": "0000000000000000"
   }
  },
  {
   "name": "zombi",
   "stages": [
    "stage00_00",
    "stage00_09"
   ],
   "template": {
    "x1": 592,
    "y1": 2352,
    "x2": 880,
    "y2": 2352,
    "name": "zombi",
    "params": "0903010000000000",
    "tail": "0000000000000000"
   }
  }
 ],
 "gimmicks": [
  {
   "name": "attackBreakWall",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_08",
    "stage00_09",
    "stage00_03",
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "12": {
     "x": 1232,
     "y": 1872,
     "name": "attackBreakWall",
     "params": "0000000000000000000d0035",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "28": {
     "x": 672,
     "y": 512,
     "name": "attackBreakWall",
     "params": "0000000000000008000d003c00000010000000100000002000000020",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_02"
    },
    "36": {
     "x": 2512,
     "y": 3120,
     "name": "attackBreakWall",
     "params": "0000000400000000000100060000001000000010000000200000002000000001469c4000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_10"
    }
   },
   "parents": []
  },
  {
   "name": "attackSwitch",
   "stages": [
    "stage00_02"
   ],
   "templates": {
    "8": {
     "x": 2408,
     "y": 390,
     "name": "++attackSwitch",
     "params": "0000003800000038",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_02"
    }
   },
   "parents": [
    "hammer"
   ]
  },
  {
   "name": "balance",
   "stages": [
    "stage00_00",
    "stage00_01"
   ],
   "templates": {
    "8": {
     "x": 3328,
     "y": 2016,
     "name": "balance",
     "params": "0000006000000088",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "bell",
   "stages": [
    "stage00_00"
   ],
   "templates": {
    "0": {
     "x": 384,
     "y": 1200,
     "name": "bell",
     "params": "",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "bossDoor",
   "stages": [
    "stage00_00",
    "stage00_07",
    "stage00_08",
    "stage00_04",
    "stage00_09",
    "stage00_03",
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "8": {
     "x": 3072,
     "y": 1856,
     "name": "+bossDoor",
     "params": "000000013f4ccccd",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": [
    "footSwitch",
    "enemySwitch"
   ]
  },
  {
   "name": "candle",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_08",
    "stage00_04",
    "stage00_09",
    "stage00_03",
    "stage00_10"
   ],
   "templates": {
    "8": {
     "x": 687,
     "y": 831,
     "name": "candle",
     "params": "000000020000000f",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "candleDlc",
   "stages": [
    "stage00_09",
    "stage00_03",
    "stage00_11"
   ],
   "templates": {
    "40": {
     "x": 4758,
     "y": 484,
     "name": "candleDlc",
     "params": "0000000300000000000000000000000000000003000000000000000200000000469c400000000002",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_09"
    }
   },
   "parents": []
  },
  {
   "name": "ceilingEgypt",
   "stages": [
    "stage00_04"
   ],
   "templates": {
    "4": {
     "x": 1776,
     "y": 2016,
     "name": "+ceilingEgypt",
     "params": "00000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_04"
    }
   },
   "parents": [
    "footSwitch"
   ]
  },
  {
   "name": "ceilingGuillotin",
   "stages": [
    "stage00_04"
   ],
   "templates": {
    "8": {
     "x": 2560,
     "y": 2768,
     "name": "ceilingGuillotin",
     "params": "000000013f19999a",
     "mid": "65000000000000000000",
     "flags": 0,
     "stage": "stage00_04"
    }
   },
   "parents": []
  },
  {
   "name": "ceilingPocky",
   "stages": [
    "stage00_04"
   ],
   "templates": {
    "8": {
     "x": 2888,
     "y": 1664,
     "name": "ceilingPocky",
     "params": "000000013fc00000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_04"
    }
   },
   "parents": []
  },
  {
   "name": "cellController",
   "stages": [
    "stage00_02"
   ],
   "templates": {
    "12": {
     "x": 1112,
     "y": 640,
     "name": "cellController",
     "params": "000000040000000200000001",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_02"
    }
   },
   "parents": []
  },
  {
   "name": "chandelier",
   "stages": [
    "stage00_01"
   ],
   "templates": {
    "4": {
     "x": 624,
     "y": 1440,
     "name": "chandelier",
     "params": "00000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_01"
    }
   },
   "parents": []
  },
  {
   "name": "clockHand",
   "stages": [
    "stage00_07"
   ],
   "templates": {
    "0": {
     "x": 834,
     "y": 464,
     "name": "clockHand",
     "params": "",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_07"
    }
   },
   "parents": []
  },
  {
   "name": "cloud",
   "stages": [
    "stage00_00",
    "stage00_09"
   ],
   "templates": {
    "8": {
     "x": 0,
     "y": 0,
     "name": "cloud",
     "params": "0000000000000032",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "diffusionFloor",
   "stages": [
    "stage00_05",
    "stage00_08"
   ],
   "templates": {
    "260": {
     "x": 0,
     "y": 0,
     "name": "diffusionFloor",
     "params": "0000000300000408000007c1000004390000083a0000000300000467000007c1000004970000081700000002000004fd0000079c0000053f000007b8000000030000050a000007440000053600000797000000020000041a000006bf00000465000006d8000000030000041a0000066200000465000006ba00000002000007100000068c0000074f000006a500000003000007100000062f0000074f00000687000000030000050a000005c20000053500000608000000020000056d0000076e0000057f0000078500000002000007280000071c000007600000073500000002000007a800000720000007e30000073500000002000007a0000005e5000007b500000609",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_05"
    },
    "680": {
     "x": 0,
     "y": 0,
     "name": "diffusionFloor",
     "params": "0000000000000240000007a1000002880000080000000000000003ef000007a100000420000008000000000000000440000007a10000047c000008000000000000000719000007a1000007830000080000000000000008f0000007a100000920000008000000000000000948000007ac000009d00000080000000000000009d0000007de00000a410000080000000000000009c000000784000009e9000007ab0000000000000a2f000007a300000c36000008000000000000000d3a0000076a00000e3f000008000000000000000240000006bd0000028a0000074000000000000003cc000006b5000003f3000006e700000000000003f8000006e80000048e0000074000000000000004f5000006e8000005880000074000000000000006ec000006e800000720000007400000000000000741000006e8000007860000074000000000000008fb000006e8000009a20000075100000000000009ef000006d500000a3f000007010000000000000d7a000006c000000da2000006ea000000000000055a0000064f0000058a0000067c00000000000006f700000626000007300000067c0000000100000cbc0000071c00000cfd000007400000000100000cde000006db00000ced000006f70000000100000cd40000069f00000cee000006b80000000100000d630000071400000dce000007400000000100000c5f0000065800000cd00000067c0000000100000cb0000005dc00000cc3000005fc0000000100000d580000062100000d770000067c0000000100000db10000063e00000e000000067c0000000100000dee000005e800000e460000067c00000001000009600000057f00000b2f000005b80000000100000c540000058f00000c9e000005cb0000000100000ce10000058f00000d9f000005cb0000000100000de10000058f00000e46000005cb",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_08"
    }
   },
   "parents": []
  },
  {
   "name": "drawBridge",
   "stages": [
    "stage00_00"
   ],
   "templates": {
    "0": {
     "x": 0,
     "y": 0,
     "name": "+drawBridge",
     "params": "",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": [
    "switch"
   ]
  },
  {
   "name": "elevator",
   "stages": [
    "stage00_00",
    "stage00_07"
   ],
   "templates": {
    "4": {
     "x": 0,
     "y": 0,
     "name": "+elevator",
     "params": "00000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": [
    "switch"
   ]
  },
  {
   "name": "enemySwitch",
   "stages": [
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "4": {
     "x": 5217,
     "y": 2242,
     "name": "enemySwitch",
     "params": "00000001",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_10"
    }
   },
   "parents": []
  },
  {
   "name": "eraseWall",
   "stages": [
    "stage00_08",
    "stage00_09",
    "stage00_11"
   ],
   "templates": {
    "8": {
     "x": 1824,
     "y": 336,
     "name": "+eraseWall",
     "params": "0000000000000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_08"
    },
    "12": {
     "x": 2144,
     "y": 2832,
     "name": "+eraseWall",
     "params": "000000030000000000000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_09"
    }
   },
   "parents": [
    "attackBreakWall"
   ]
  },
  {
   "name": "fafniFloor",
   "stages": [
    "stage00_00"
   ],
   "templates": {
    "4": {
     "x": 3088,
     "y": 364,
     "name": "fafniFloor",
     "params": "00000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "firePillar",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_07",
    "stage00_04",
    "stage00_09"
   ],
   "templates": {
    "24": {
     "x": 3552,
     "y": 1936,
     "name": "firePillar",
     "params": "0000000000000000000000000000000140a0000040000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": [
    "footSwitch"
   ]
  },
  {
   "name": "footBreakFloor",
   "stages": [
    "stage00_07",
    "stage00_09"
   ],
   "templates": {
    "4": {
     "x": 2448,
     "y": 624,
     "name": "footBreakFloor",
     "params": "00000002",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_07"
    }
   },
   "parents": []
  },
  {
   "name": "footSwitch",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_07",
    "stage00_08",
    "stage00_04",
    "stage00_09",
    "stage00_03",
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "8": {
     "x": 3040,
     "y": 1919,
     "name": "footSwitch",
     "params": "0000000100000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "furiko",
   "stages": [
    "stage00_00",
    "stage00_07"
   ],
   "templates": {
    "20": {
     "x": 2288,
     "y": 256,
     "name": "furiko",
     "params": "000000030000000041c8000040a0000000000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "gear0",
   "stages": [
    "stage00_00",
    "stage00_07"
   ],
   "templates": {
    "8": {
     "x": 2170,
     "y": 1184,
     "name": "gear0",
     "params": "00000000c0c00000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "gearobj",
   "stages": [
    "stage00_00",
    "stage00_07"
   ],
   "templates": {
    "8": {
     "x": 1864,
     "y": 752,
     "name": "gearobj",
     "params": "0000000300000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "guillotine",
   "stages": [
    "stage00_07",
    "stage00_04",
    "stage00_09"
   ],
   "templates": {
    "20": {
     "x": 1344,
     "y": 2020,
     "name": "guillotine",
     "params": "000000000000005e422000003f00000040400000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_07"
    }
   },
   "parents": []
  },
  {
   "name": "hammer",
   "stages": [
    "stage00_02"
   ],
   "templates": {
    "4": {
     "x": 1856,
     "y": 416,
     "name": "+hammer",
     "params": "0000007f",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_02"
    }
   },
   "parents": [
    "switch"
   ]
  },
  {
   "name": "ironMaiden",
   "stages": [
    "stage00_01"
   ],
   "templates": {
    "8": {
     "x": 2188,
     "y": 1175,
     "name": "ironMaiden",
     "params": "0000000000000001",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_01"
    }
   },
   "parents": []
  },
  {
   "name": "light",
   "stages": [
    "stage00_05",
    "stage00_09"
   ],
   "templates": {
    "12": {
     "x": 1647,
     "y": 1968,
     "name": "+light",
     "params": "0000000141f0000000000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_05"
    }
   },
   "parents": [
    "switch"
   ]
  },
  {
   "name": "lightningWeathe",
   "stages": [
    "stage00_08"
   ],
   "templates": {
    "0": {
     "x": 0,
     "y": 0,
     "name": "+lightningWeathe",
     "params": "",
     "mid": "72000000000000000000",
     "flags": 0,
     "stage": "stage00_08"
    }
   },
   "parents": [
    "searchSwitch"
   ]
  },
  {
   "name": "magnetHook",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_04",
    "stage00_09",
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "24": {
     "x": 2926,
     "y": 740,
     "name": "magnetHook",
     "params": "00000b6e0000034800000b6e000003ac00000b6e00000410",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "40": {
     "x": 3696,
     "y": 160,
     "name": "magnetHook",
     "params": "00000e700000010400000e700000016800000e70000001cc00000e700000023000000e7000000294",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "16": {
     "x": 1408,
     "y": 1712,
     "name": "magnetHook",
     "params": "00000580000006b000000650000006b0",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "8": {
     "x": 2192,
     "y": 880,
     "name": "magnetHook",
     "params": "0000089000000370",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "56": {
     "x": 736,
     "y": 1520,
     "name": "magnetHook",
     "params": "000002e0000005f000000360000005f0000003e0000005f0000003e000000690000003e000000730000003e000000550000002d0000004e0",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_02"
    },
    "32": {
     "x": 2440,
     "y": 512,
     "name": "magnetHook",
     "params": "000009880000020000000a080000020000000a880000020000000b0800000200",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_07"
    },
    "88": {
     "x": 944,
     "y": 1664,
     "name": "magnetHook",
     "params": "000003b0000006800000043000000600000004b0000005800000053000000500000005b0000004800000063000000400000006b0000003800000073000000300000007b0000002800000083000000200000008b000000180",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_04"
    },
    "48": {
     "x": 6144,
     "y": 2016,
     "name": "magnetHook",
     "params": "00001800000007e000001800000008b000001800000009800000180000000a500000180000000b200000180000000bf0",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_10"
    }
   },
   "parents": []
  },
  {
   "name": "menuSwitch",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_08",
    "stage00_04",
    "stage00_09",
    "stage00_03",
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "8": {
     "x": 320,
     "y": 2352,
     "name": "menuSwitch",
     "params": "0000000000000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "moveFloor",
   "stages": [
    "stage00_00",
    "stage00_05",
    "stage00_07",
    "stage00_04",
    "stage00_09",
    "stage00_03",
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "44": {
     "x": 0,
     "y": 0,
     "name": "moveFloor",
     "params": "0000000000000000000000010000005a00000000000008b80000052e000008280000052e00000828000004b6",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "36": {
     "x": 0,
     "y": 0,
     "name": "moveFloor",
     "params": "0000000000000000000000010000002800000000000004a000000898000004a000000900",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "20": {
     "x": 1136,
     "y": 1112,
     "name": "moveFloor",
     "params": "0000000300000000000000010000002d00000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "28": {
     "x": 656,
     "y": 2224,
     "name": "moveFloor",
     "params": "000000000000000000000001ffffffe80000000100000290000008b0",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_03"
    },
    "60": {
     "x": 0,
     "y": 0,
     "name": "moveFloor",
     "params": "000000050000000100000001000000780000000000000630000005000000063000000b00000006b000000b00000006b0000005000000063000000500",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_10"
    }
   },
   "parents": [
    "switch"
   ]
  },
  {
   "name": "moveFloor2",
   "stages": [
    "stage00_08"
   ],
   "templates": {
    "36": {
     "x": 0,
     "y": 0,
     "name": "moveFloor2",
     "params": "0000000300000000000000010000003c0000000000000a60000004b000000a6000000420",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_08"
    }
   },
   "parents": []
  },
  {
   "name": "opdObject",
   "stages": [
    "stage00_09",
    "stage00_03",
    "stage00_10"
   ],
   "templates": {
    "36": {
     "x": 3584,
     "y": 2804,
     "name": "opdObject",
     "params": "00000003000000000000000000000001469c400000000000000000003f80000000000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_09"
    }
   },
   "parents": []
  },
  {
   "name": "piano",
   "stages": [
    "stage00_01"
   ],
   "templates": {
    "4": {
     "x": 0,
     "y": 0,
     "name": "piano",
     "params": "000e0001",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_01"
    }
   },
   "parents": []
  },
  {
   "name": "PushBox",
   "stages": [
    "stage00_01"
   ],
   "templates": {
    "0": {
     "x": 3900,
     "y": 991,
     "name": "PushBox",
     "params": "",
     "mid": "00000000000000000000",
     "flags": 16384,
     "stage": "stage00_01"
    }
   },
   "parents": []
  },
  {
   "name": "Rock",
   "stages": [
    "stage00_04"
   ],
   "templates": {
    "12": {
     "x": 1648,
     "y": 2665,
     "name": "Rock",
     "params": "ffffffff0000003200000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_04"
    }
   },
   "parents": []
  },
  {
   "name": "rotateNeedle",
   "stages": [
    "stage00_00",
    "stage00_07"
   ],
   "templates": {
    "24": {
     "x": 1904,
     "y": 1688,
     "name": "rotateNeedle",
     "params": "000000004100000000000000000000010000000200000003",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "16": {
     "x": 2400,
     "y": 1688,
     "name": "rotateNeedle",
     "params": "00000000410000000000000100000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "SearchLight",
   "stages": [
    "stage00_07"
   ],
   "templates": {
    "4": {
     "x": 1344,
     "y": 1952,
     "name": "+SearchLight",
     "params": "ffffffff",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_07"
    }
   },
   "parents": [
    "footSwitch"
   ]
  },
  {
   "name": "searchSwitch",
   "stages": [
    "stage00_00",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_08",
    "stage00_04",
    "stage00_09",
    "stage00_03",
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "28": {
     "x": 480,
     "y": 1312,
     "name": "searchSwitch",
     "params": "00000020000000200000000000000001000e000200000180000004e8",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "16": {
     "x": 1536,
     "y": 724,
     "name": "searchSwitch",
     "params": "0000001e0000005a0000000000000001",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_08"
    }
   },
   "parents": []
  },
  {
   "name": "setItem",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_08",
    "stage00_04",
    "stage00_09",
    "stage00_03",
    "stage00_11"
   ],
   "templates": {
    "60": {
     "x": 0,
     "y": 0,
     "name": "setItem",
     "params": "00000b7000000930000d00370000012600000470000d001500000378000003e0000d00080000078a0000068f000d003700000e2000000560000d001f",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "48": {
     "x": 0,
     "y": 0,
     "name": "setItem",
     "params": "00000634000001a0000d000f0000093000000280000d001d00000dac00000780000d000600000a7000000860000d0010",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_01"
    },
    "84": {
     "x": 0,
     "y": 0,
     "name": "setItem",
     "params": "0000010600000618000d0032000006a800000620000d000d000007d0000004a0000d003c0000076c000004a0000d003100000436000000f0000d000700000a4e00000580000d000400000e18000007c0000d001c",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_05"
    },
    "36": {
     "x": 0,
     "y": 0,
     "name": "setItem",
     "params": "0000076e00000580000d003700000c1000000340000d001f00000820000001e0000d002c",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_08"
    },
    "72": {
     "x": 0,
     "y": 0,
     "name": "setItem",
     "params": "000009d40000026f000d003700000dc4000003ef000d001f00001050000005df000d003700000860000006df000d003c000012cc00000c2f000d0037000009300000076f000d0034",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_04"
    }
   },
   "parents": []
  },
  {
   "name": "shutterH",
   "stages": [
    "stage00_02",
    "stage00_04"
   ],
   "templates": {
    "8": {
     "x": 160,
     "y": 1376,
     "name": "+shutterH",
     "params": "000001403f800000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_02"
    }
   },
   "parents": [
    "switch"
   ]
  },
  {
   "name": "shutterV",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_07",
    "stage00_04",
    "stage00_09",
    "stage00_03",
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "16": {
     "x": 2512,
     "y": 1848,
     "name": "+shutterV",
     "params": "00000001ffffffa03f80000000000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": [
    "switch",
    "footSwitch"
   ]
  },
  {
   "name": "sluice",
   "stages": [
    "stage00_00"
   ],
   "templates": {
    "0": {
     "x": 0,
     "y": 0,
     "name": "+sluice",
     "params": "",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": [
    "switch"
   ]
  },
  {
   "name": "sluiceWater",
   "stages": [
    "stage00_00"
   ],
   "templates": {
    "0": {
     "x": 0,
     "y": 0,
     "name": "++sluiceWater",
     "params": "",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": [
    "sluice"
   ]
  },
  {
   "name": "snow",
   "stages": [
    "stage00_01"
   ],
   "templates": {
    "16": {
     "x": 0,
     "y": 0,
     "name": "snow",
     "params": "00000000000000190000000000000000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_01"
    }
   },
   "parents": []
  },
  {
   "name": "switch",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_04",
    "stage00_09",
    "stage00_03",
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "20": {
     "x": 1120,
     "y": 1312,
     "name": "switch",
     "params": "0000000100000001000000000000003000000040",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  },
  {
   "name": "treasureBox",
   "stages": [
    "stage00_00",
    "stage00_01",
    "stage00_02",
    "stage00_05",
    "stage00_07",
    "stage00_08",
    "stage00_04",
    "stage00_09",
    "stage00_03",
    "stage00_10",
    "stage00_11"
   ],
   "templates": {
    "24": {
     "x": 2158,
     "y": 2272,
     "name": "treasureBox",
     "params": "0000000000000000000000220000000a00010003000000fa",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "16": {
     "x": 3120,
     "y": 2142,
     "name": "treasureBox",
     "params": "00000001000000000000000a00000065",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "56": {
     "x": 3312,
     "y": 1744,
     "name": "treasureBox",
     "params": "0000000400000000000000090000012d000d00000000001e000d00240000001e000700010000006400060001000000500003003900000032",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "88": {
     "x": 3312,
     "y": 1744,
     "name": "treasureBox",
     "params": "00000004000000000000000500000006000d00220000001e000d00250000001e000600010000006400070001000000640004001d00000014000400760000001e000400bc0000001e0003003c0000001e0007000100000064",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    },
    "32": {
     "x": 3984,
     "y": 223,
     "name": "treasureBox",
     "params": "0000000500000000000000090000006600070000000000640005000500000032",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_01"
    },
    "80": {
     "x": 2288,
     "y": 1116,
     "name": "treasureBox",
     "params": "00000004000000000000000400000005000d00220000001e000d00250000001e0006000400000064000700000000006400050005000000640004006800000014000400a6000000140003000600000014",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_01"
    },
    "64": {
     "x": 1920,
     "y": 1152,
     "name": "treasureBox",
     "params": "0000000400000000000000080000012f000d00000000001e000d00240000001e000300850000003200070002000000960005000a000000640003007800000032",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_02"
    },
    "72": {
     "x": 1920,
     "y": 1152,
     "name": "treasureBox",
     "params": "00000004000000000000000300000004000d00220000001e000d00250000001e0007000200000064000400500000000a000300480000001e00030085000000320005000a00000050",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_02"
    },
    "48": {
     "x": 2414,
     "y": 432,
     "name": "treasureBox",
     "params": "0000000500000000000000070000006900070004000000640005000300000032000c000300000032000c000700000032",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_07"
    },
    "112": {
     "x": 2108,
     "y": 444,
     "name": "treasureBox",
     "params": "00000004000000000000000700000131000d00000000001e000d00240000001e000d003d000000320003008500000032000300860000003200070004000000960005000300000064000c000300000064000c000700000064000600020000005000030030000000320003000a00000032",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_07"
    },
    "40": {
     "x": 1888,
     "y": 512,
     "name": "treasureBox",
     "params": "0000000500000000000000060000006a000700040000006400050003000000320005000200000032",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_08"
    },
    "104": {
     "x": 320,
     "y": 320,
     "name": "treasureBox",
     "params": "00000004000000000000000600000132000d00000000001e000d00240000001e000d003c000000320003008500000032000300860000003200070004000000500007000200000050000500030000005000050002000000500006000300000050000c000500000050",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_08"
    },
    "136": {
     "x": 320,
     "y": 320,
     "name": "treasureBox",
     "params": "00000004000000000000000000000001000d002d00000032000d00220000001e0006000300000064000300110000000a0003004e0000000a000400010000000a000400cc00000014000400cb00000014000400a70000001400040086000000140007000400000032000700020000003200050003000000320005000200000032000c000500000032",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_08"
    },
    "96": {
     "x": 2816,
     "y": 504,
     "name": "treasureBox",
     "params": "0000000400000000000000070000006b000d00000000001e000d00240000001e00060000000000640005000300000050000500050000005000070002000000500007000400000050000300850000005000030086000000500004000700000064",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_04"
    }
   },
   "parents": []
  },
  {
   "name": "turnFloor",
   "stages": [
    "stage00_01",
    "stage00_05"
   ],
   "templates": {
    "4": {
     "x": 1376,
     "y": 2256,
     "name": "turnFloor",
     "params": "3e4ccccd",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_01"
    }
   },
   "parents": []
  },
  {
   "name": "viscera",
   "stages": [
    "stage00_02"
   ],
   "templates": {
    "40": {
     "x": 1952,
     "y": 1152,
     "name": "viscera",
     "params": "0000000800000001000004b000000020000000020000000cffffffff333333ff4120000040e00000",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_02"
    }
   },
   "parents": []
  },
  {
   "name": "warpFrame",
   "stages": [
    "stage00_05",
    "stage00_09"
   ],
   "templates": {
    "20": {
     "x": 0,
     "y": 0,
     "name": "++warpFrame",
     "params": "000000000000000000000a6f000005de0000001e",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_05"
    }
   },
   "parents": [
    "light"
   ]
  },
  {
   "name": "warpMirror",
   "stages": [
    "stage00_00",
    "stage00_05",
    "stage00_07",
    "stage00_03"
   ],
   "templates": {
    "12": {
     "x": 2880,
     "y": 2116,
     "name": "warpMirror",
     "params": "00000a980000084400000001",
     "mid": "00000000000000000000",
     "flags": 0,
     "stage": "stage00_00"
    }
   },
   "parents": []
  }
 ]
}
<!-- METADATA-EXPORT-04-END -->
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

