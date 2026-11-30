# .hodmod reference (for an AI writing or fixing a mod)

This is the complete syntax of a `.hodmod`, the mod format of the Harmony of Despair tools' Mod Loader, written so an
AI can make a valid mod, or fix one the loader refuses, without reading the loader's code. Every rule here is the
loader's own (`tools/hodlib/hodmod.py` `parse_manifest`, `Patch`, `check`; `recipes.py`, `resources.py`,
`modpackage.py`, `resrecipes.py`; `tools/modloader/hodmods.py`), checked against the code on 2026-11-25 for
0.5.0-SUPERALPHA. Both examples in section 13 parse with the loader's own parser.

The longer guide with background, how to find patch sites and how to test safely is `docs/MARKUP_AND_BUILD.md`. Where
the two differ, the code wins: the error message the loader gives is always the exact rule that failed. What we
fixed or changed in DanaCrysalis's CVHDmods while porting them (with commits) is `docs/research/DANA_HANDBACK.md`.

Contents: 1 the file · 2 top level · 3 options and conditions · 4 builds · 5 groups (memory and code writes) ·
6 overlays (game files) · 7 recipes · 8 resources · 9 packages · 10 features and the HoD proxy · 11 how the loader
checks, hashes and stacks a mod · 12 what a mod made outside the tools can and can't do · 13 examples ·
14 quirks · 15 errors and what they mean.

---

## 1. The file

A `.hodmod` is a **zip** holding:

| Entry | Rule |
| --- | --- |
| `hodmod.json` | required, UTF-8 JSON: the manifest (sections 2-10) |
| `files/...` | optional: files the mod carries. Nothing may sit outside `files/`; no `..`, no leading `/` |

Limits: the zip at most 64 MB, 128 MB unpacked, 64 entries (counting `hodmod.json` and folder entries). `files/` entries are read into memory; a carried
overlay file must match its `sha256` (section 6) or the mod is refused.

`hodmod.build_patch(manifest, {"files/...": bytes})` makes the zip and parses it the way the loader will (it raises
`PatchError` with the loader's message if anything is off). That is the quickest way to check a mod.

## 2. Top level

| Key | Type | Required | Default | Rule |
| --- | --- | --- | --- | --- |
| `format` | string | yes | | exactly `"hodmod"` |
| `format_version` | int | yes | | exactly `1` (higher: "made for a newer Mod Loader") |
| `id` | string | yes | | `^[a-z0-9][a-z0-9-]{0,39}$`. A mod added with the id of a built-in one is refused |
| `version` | int or `"0x.."` | no | 1 | 1 to 1,000,000 |
| `needs` | list of strings | yes | | 1 or more capabilities (2.1), each one the mod uses; duplicates dropped |
| `title` | string | no | the id | at most 80 characters, no control characters (an empty title shows the id) |
| `summary` | string | no | `""` | at most 600 characters |
| `author` | string | no | `""` | at most 80 |
| `made_with` | object | no | | `{tool, version, level_format}`, written by the tools that made it; informational (anything else is ignored) |
| `online` | string | no | `"same-set"` | `same-set`, `local-only` or `safe` (2.2) |
| `backup` | list | no | `[]` | only `"saves"`: the loader backs up the saves each time the mod is turned on |
| `warning` | string | no | `""` | at most 600; shown before the mod is turned on |
| `touches` | list of strings | no | `[]` | up to 32 tags of at most 80 each. **Enforced**: two mods that are on sharing a tag can't be on together ("changes X, as Y does"). The built-in mods use tags like `weapon-index-N` and `soul-index-N` for table rows they add: use your own tags, never copy theirs |
| `requires` | list of strings | no | `[]` | up to 32 mod ids that must be on too, else Install and Start refuse ("needs the patch X on too") |
| `conflicts` | list of strings | no | `[]` | up to 32 mod ids that must not be on together with it ("can't be on together with X") |
| `loader` | object | no | `{}` | `max_stages` 32-99, `max_packages` 31-99, `shared_chapters` true/false: parsed and checked, but nothing uses it yet |
| `options` | list | no | `[]` | section 3 |
| `builds` | list | no | `[]` | section 4 |
| `groups` | list | see 5 | `[]` | section 5 |
| `overlays` | list | no | `[]` | section 6 |
| `resources` | object | when `needs` has `resources` | | section 8 |
| `packages` | list | when `needs` has `packages` | | section 9 |
| `features` | list | no | `[]` | section 10 (built-in mods only) |

**Text fields** (title, summary, author, warning, labels, a write's `what`, the strings of `touches`, `requires`,
`conflicts`) may hold no control characters at all: **no newlines** anywhere, not even in `summary` or `warning`.

Any other key is ignored. Numbers in the manifest may be JSON integers or `"0x..."` strings (1-8 hex digits); the
table-edit recipes take `"0x..."` of any length too. Plain JSON integers only: a package's
`built_package`/`max_package`, resource recipe params, feature settings.

### 2.1 Capabilities (`needs`)

A mod must name every capability it uses, and must not name one it doesn't have a block for (`resources`,
`packages`).

| Capability | Lets the mod | A mod added by a player |
| --- | --- | --- |
| `memory-patch` | groups with `guest-module` writes (data in a character module) | yes |
| `file-overlay` | `overlays` | yes |
| `sprite-edit` | the `opd-append` recipe (and `card-icon-art`, which also needs the built-in-only `card-icon` feature) | yes (`opd-append`) |
| `table-edit` | the table-edit recipes (7.2) | yes |
| `resources` | the `resources` block (files from the player's own copy of another game) | yes |
| `sotn-convert`, `ooe-convert`, `cotm-convert` | resource recipes reading a SotN disc, an OoE ROM, a CotM ROM | yes, but every kind makes only the built-in ports' files (7.3) |
| `packages` | the `packages` block | yes, standalone content only (9) |
| `code-patch` | groups with `host-*` writes (the game's program code) | **no** (built-in only) |
| `collision-shapes`, `refectio`, `arma-custos`, `shield-rod`, `familiars`, `nathan-dss`, `card-icon` | HoD proxy features | **no** (built-in only) |

"Built-in" means a mod shipped in the tools' `tools/modloader/mods/` folder. A mod a player adds that names a
built-in-only capability is listed as **incompatible** (after it parses, before the game is checked).

### 2.2 `online`

HoD's netcode doesn't need players to run the same mods, so **no value blocks online play**. `online` only decides
whether the mod (with its options) goes into a mod list's short *set code* that players compare: only `same-set` mods
do. `safe` and `local-only` differ only in the loader's wording.

## 3. Options and conditions

`options`: up to 8 of

```json
{"id": "speed", "label": "Speed", "choices": [{"value": "fast", "label": "Fast"}, {"value": "slow"}], "default": "fast"}
```

| Key | Rule |
| --- | --- |
| `id` | `^[a-z0-9_-]{1,20}$` |
| `label` | at most 80 (default: the id) |
| `choices` | 1 to 8 `{value, label}`; `value` matches `[A-Za-z0-9_\-. ]{1,40}`; `label` at most 80 (default: the value) |
| `default` | one of the values (required) |

**Conditions** (`enabled_if` on groups and overlays, and the keys of a write's value map) are a string of one or more
`key=value` joined by commas, all of which must hold:

| Form | Where | Holds when |
| --- | --- | --- |
| `<option>=<value>` | groups, writes, overlays | the player chose that value |
| `res.<source>=ready` / `res.<source>=absent` | overlays only | that optional resource source's files are taken (or not) |
| `dlc.<NN>=installed` / `dlc.<NN>=absent` | overlays only | that official DLC package is installed (NN: 01-04, 07, 11-16, 28, 29) |

At most 200 characters. A `res.` key must name an optional source of the mod's own `resources` block. Option
conditions are **not** checked against the declared options and values: a misspelt `power=High` (for the value
`high`) is accepted and silently never holds. In a write's value map the first key that holds wins; when none holds
the write is skipped (there is no default key).

## 4. builds

Which game builds the mod's groups and features were made for. Up to 16 of
`{"name": "...", "family": "wrexxial", "sha256": "<64 hex>", "tested": true}`.

| Key | Rule |
| --- | --- |
| `name` | required, at most 60; the name `host-*` targets key their `rva` by |
| `family` | `wrexxial` or `dojutsu` (Dojutsu is unsupported since 2026-11-22: target Wrexxial) |
| `sha256` | optional, 64 hex: the exe's hash |
| `tested` | true/false; false adds "not yet tested in the game" to a compatible status |

**Which names to list.** Wrexxial's setup compiles the game on each player's PC, so no two players' exes have the
same hash. A player's release build is named from its release tag: **`wrexxial-v0.6.0`**, or
**`wrexxial-v0.6.0-no-title-update`** when the game data has no title update (`default.xexp`). The loader also knows
a few exact exes by hash (`wrexxial-v0.3.1-9255d5a`, `wrexxial-v0.5.1-f966936`, `wrexxial-v0.6.0-2d977c2`, and
Dojutsu's). "compatible" needs the player's build name in `builds`, so list `wrexxial-v0.6.0` (and the
`-no-title-update` name if you tested there), and key `host-rva` offsets by those names; anything else shows
"potential". A mod with only overlays needs no `builds`.

## 5. groups (memory and code writes)

`groups` is a list of 1 to 64 groups, or empty for a mod that only has overlays, features, resources or packages.

| Key | Type | Default | Rule |
| --- | --- | --- | --- |
| `id` | string | | at most 40, unique |
| `when` | string | | `early` (as soon as the game process exists; code writes) or `module:<module>` (each time that character module loads, stage start) |
| `families` | list | both | from `wrexxial`, `dojutsu` |
| `enabled_if` | string | | options only (no `res.`, no `dlc.`) |
| `all_or_nothing` | bool | true | false lets the group's other writes go in when one fails its check |
| `writes` | list | | 1 to 256 writes |
| `late_if_set` | object | | early code groups only (5.3) |

Modules (`module:` and `guest-module`/`host-module-func` targets): `dllalucard.dll`, `dllaxearmor.dll`,
`dllcharlotte.dll`, `dllfuma.dll`, `dlljonathan.dll`, `dlljulius.dll`, `dllmaria.dll`, `dllrichter.dll`,
`dllshanoa.dll`, `dllsimon.dll`, `dllsoma.dll`, `dllyoko.dll` (any case).

### 5.1 A write

| Key | Rule |
| --- | --- |
| `id` | at most 40 (shown as `<group>/<write>`) |
| `target` | 5.2 |
| `expect` | hex bytes the target must hold before writing (1 to 64 bytes; spaces allowed), or a number with `value_kind: "u32be"` |
| `write` | the same length as `expect`: hex bytes, or a number (u32be), or a map `{"<conditions>": value}` of 1 to 8 entries (options only) choosing the value by option, or `{"overlay": "<opd-append overlay id>", "new_anim": n}` (u32be only: the animation number that recipe gave its n-th new animation) |
| `value_kind` | absent or `"u32be"` (4-byte big-endian numbers in `expect`/`write`) |
| `what` | at most 200: what it does (shown to players) |

Each target is checked against `expect` right before it is written, and read back after. With a value map, a write
whose conditions none hold for the chosen options is skipped. With `value_kind: "u32be"`, `expect` and `write` are
numbers (or `"0x.."` strings), never hex byte strings.

### 5.2 Targets

| `kind` | Capability | Fields | Rules |
| --- | --- | --- | --- |
| `guest-module` | memory-patch | `module`, `rva` | data only: `rva` inside the module's image and outside its code; the group's `when` must be `module:<that module>` |
| `host-rva` | code-patch | `rva: {build name: offset}` (0x1000-0x7FFFFFFF, 1-16 builds) | `when: early`; changes 1 to 4 consecutive bytes (one number in an instruction) |
| `host-aob` | code-patch | `aob`, `of`, `occurrence`, `offset`, optional `rva` | as host-rva; found by byte pattern |
| `host-func` | code-patch | `guest_func` (0x82000000-0x8FFFFFFF), `aob`, `of`, `occurrence`, `offset` | the pattern searched inside the recompiled function of that guest address; the write must stay inside that function; up to 64 consecutive bytes |
| `host-module-func` | code-patch | `module`, `guest_func` (inside that module's code), `aob`, ... | goes in when the game loads that module's library; up to 64 bytes |

`aob`: 4 to 64 bytes of hex with `??` for any byte. `of`: how many matches there must be (1-64, default 1);
`occurrence`: which one (1-`of`, default 1); `offset`: bytes from the match to the write (0-63, default 0). Code writes
take plain values (no recipe values).

Module ranges (guest image base, image size, code start, code size), for `guest-module` rva limits:
`dllalucard.dll` 0x83000000 0x90000 0x83010000 0x20244; every other character's image is 0x80000 with its code from
image+0x10000 (sizes: axearmor 0x1BDD4, charlotte 0x1CFD4, fuma 0x1BEC4, jonathan 0x1E0C4, julius 0x1E144, maria
0x1CFC4, richter 0x1E594, shanoa 0x1E0C4, simon 0x1BED4, soma 0x1E044, yoko 0x1BFF4).

### 5.3 `late_if_set` (built-in, early code groups)

`{"guest": "0x8291E35C", "size": 4, "what": "...", "equals": "<write id>", "then_nonzero": "0x...", "fail": "..."}`:
a guest address the game sets from zero once it has run that code. If it is already set at start, the writes would
do nothing, so the mod is not written and says it came too late. `guest` 0x82000000-0x8FFFFFF8, `size` 1-8 (default
4), `equals` one of the group's writes of that size, `then_nonzero` an address set right after (still zero 30 s later:
the code failed, `fail` is the message). Needs at least one `host-rva`/`host-func`/`host-aob` write.

## 6. overlays (game files)

Up to 64 overlays; `needs` must have `file-overlay`.

| Key | Type | Rule |
| --- | --- | --- |
| `id` | string | at most 40 |
| `target` | string | a path under the game's `data/` (`data/[A-Za-z0-9_\-./]{1,200}`, stored lower case; no `.`/`..`/empty parts), or `dlc:NN/data/...` (a file of official DLC NN) |
| `file` | string | `files/...` in the zip: the whole new file (one of `file` or `build`) |
| `build` | object | a recipe (section 7) that makes the file from the player's own copy (one of `file` or `build`) |
| `expect_sha256` | 64 hex | the sha256 of the game's own file it was made from (required unless `new`) |
| `sha256` | 64 hex | the sha256 of the result (a carried `file` must match it) |
| `new` | bool | default false; true for a file the game doesn't have (no `expect_sha256` then) |
| `enabled_if` | string | conditions (section 3) |

Rules:
- **A carried `file` replaces a file the game already has** (its `expect_sha256` is that file's hash). It can't add a
  new file: `new: true` is accepted only for a recipe that makes one (below), and a carried file whose target the game
  lacks makes the mod incompatible ("the game's <target> is missing"). A user mod adds brand-new files only through a
  package (section 9) or a new-file recipe.
- A `dlc:NN/...` target is made only by a table-edit or resource recipe, never a carried file.
- `new: true` must match the recipe: a resource recipe's output says whether it is new; otherwise only `table-row`
  (not in append mode) and `def-clone` make new files, and a new file goes inside an official DLC package
  (`dlc:NN/...`) with its recipe naming the `from_sha256` of what it is made from.
- Two overlays of one mod on the same file apply in order: the second one's `expect_sha256` is the first one's
  result, not the game's file.
- `expect_sha256`/`sha256` are what *you* got on your game files. A player whose game file differs gets
  "potential" (the recipe still runs on their file), not "compatible".

## 7. Recipes (`build`)

### 7.1 `opd-append` (sprite-edit): new frames, hitboxes and animations in an `.opd`

```json
{"kind": "opd-append",
 "frames": [{"copy": 12, "boxes": [[-8, -40, 16, 40]]}],
 "anims": [{"like": 3, "keys": [["new:0", 4], [13, 6]]},
           {"like": 3, "frames": ["new:0", 14], "timing_from": {"file": "data/opd/player/sm/p_sm00.opd", "anim": 7}}]}
```

The target must be a base-game `.opd` (not a `dlc:` file). `frames`: up to 32 `{copy: frame number 0-65535, boxes: up to 8 [x, y, w, h]
(-32768..32767)}` (a copy of an existing frame with new boxes). `anims`: up to 32, each `like` (an existing animation
it copies the settings of) plus either `keys` (1 to 64 `[frame, ticks 0-65535]`) or `frames` (1 to 16) with
`timing_from {file: .opd, anim}`. A frame reference is a number or `"new:<k>"` (the k-th of this recipe's `frames`).
At least one frame or animation. A write may use the number a new animation got (5.1).

### 7.2 Table-edit recipes (table-edit): `{"kind": ..., "params": {...}}` and nothing else

| Kind | Target | Params (short) |
| --- | --- | --- |
| `chest-items` | `data/stage/stageNN_NN_set[_hard].dat` (or `dlc:NN/...`) | `style` (4 = boss chest), `pools` [w2, w3] (optional), `expect_chests` 1-64 (optional; when given it must equal the chests matched), `add` 1-16 `[category, index, chance]`; the chance counts in **thousandths** (the game multiplies it by 10 and rolls out of max(total, 10000), before luck: 30 = 3%) |
| `table-row` | `dlc:NN/data/item/<set>_dlcNN.dat` (new) | `from`, `from_sha256` (`from` may be left out when every row is blank), `magic` (4 ASCII), `version`, `size` 4-4096, `first` (required), `last` (optional: the table's last word), and one row's keys or `rows` (1-32): `row`, `check` (≤64 `[offset, u16/u32, value]`), `set` (≤64 `[offset, u8/u16/u32, value]`), `fill` (≤64 `[offset, length, byte]`), `text_ids` (1-16 offsets of u32 text ids), or `{blank: true, set, fill, text_ids}` |
| `table-row` + `"mode": "append"` | `data/player/<set>.dat` or `dlc:NN/data/item/<set>_dlcNN.dat` | rows added to the target itself: no `from`, no `last`; `first` = the table's next free global index |
| `text-add` | `data/text/textres_<lang>.txrc` (or `dlc:NN/data/text/textresNN_<lang>.txrc`) | `lang` (de, en, es, fr, it, ja; the bank's own; required only with game strings), `strings` 1-64 `[group 0-255, index 0-65535, text or {"game": [group, index]}]`; each index the group's next free one |
| `def-field` | `data/player/<name>.def` | `record` 0-255, `size` 4-4096, `header` 0-4096 (optional, default 0), `offset`, `type` u16/u32, `expect`, `value` |
| `def-clone` | `dlc:NN/data/player/<name>.def` (new) | `from` (a .def), `from_sha256`, `size` (= its length, 8-4096), `check`, `set`, `bits` `[o, type, or, clear]`, `text_ids`, `cut`, `append` (with `cut`); `check`/`set` types u8/u16/u32/`ascii:N`, `bits`/`append` u8/u16/u32 only; it must change something |
| `enemy-drops` | `data/enemy/enemyparam.dat` (or `dlc:NN/data/enemy/enemyparamNN.dat`) | `drops` 1-16 `[enemy resource name (1-15 of A-Za-z0-9_), category<<16|index, rate 1-1000]`, each enemy+item pair once |
| `table-bits` | `data/player/<set>.dat` (or `dlc:NN/data/item/<set>_dlcNN.dat`) | `magic`, `version`, `size`, `offset`, `type`, `test` (≥1), `set` (≥1), `expect_rows` |
| `font-glyphs` | `data/arc/font.arc` | `set`: `"arrows"` (← ↑ → ↓ ↖ ↗ ↘ ↙ added to the three Latin fonts, which text in de/en/es/fr/it draws from; a font that has them is left as it is) |
| `text-bank` | package files only (section 9) | `lang`, `groups` 1-64, `strings` ≤256 `[group, {"game": [g, i]} or {"text": "..."}]` |

Text (text-add, text-bank) is under 1024 UTF-8 bytes per string, with no control characters except a newline.
Item categories (chest-items, drop codes): 3 weapon, 4 armour, 5 sub-weapon, 6 soul, 7 dark magic, 9 glyph,
12 martial art, 13 use item; the index is the global item index. Field types are big-endian. Official index ranges
(base, DLC): weaponset 0-134, 135-144; guardset 0-230, 231-249; soulset 0-52, 53-89; glyphset 0-4, 5-7; new rows go
above them. A DLC table's text indexes count within that package's own text bank. Running `chest-items`,
`text-add`, `enemy-drops`, `table-bits`, `font-glyphs` or a `table-row` append on its own result changes nothing.
Across mods: `chest-items`, `table-bits` and `font-glyphs` stack in any order; `text-add` stacks only when the mods add to **different groups**
(two mods adding strings to one group conflict: each needs that group's next free index; the built-in Glyphs and
Familiars mods add to package 01's groups 13/14 and Nathan to the base banks, so pick other groups); `enemy-drops`
stacks until an enemy's two drop slots are full; two mods appending table rows at the same `first` conflict; `def-field` refuses its own result (the field no longer holds `expect`).

### 7.3 Resource recipes: `{"kind", "params", "output"}` (all three keys)

They make files from the mod's `resources` and the player's own game files. One run makes every output of its kind,
and **every output must be claimed** by an overlay (target = the kind's path for that output), a feature's `data`, or
a package's `make`. The kind decides each output's path and whether it is new. Kinds: `sotn-rod-sprite`
(`{"sprite_id": 1-255, "package": NN}`), `sotn-shield-spells`, `sotn-shield-rod-bank`, `sotn-familiar-art`,
`sotn-familiar-bank`, `sotn-card-icon` (SotN's familiar-card icon into cell 81 of the base item sub sheet
`data/gimmick/icon/icon00_sub.dds`), `ooe-refectio-art`, `ooe-arma-custos-art` (params: the glyph's frame layout, which must equal
the feature's settings), `card-icon-art` (`{"files": {"card_slot_icon_source.png": "files/..."}}`), `cotm-nathan-art`,
`cotm-nathan-bank`, `nathan-module`, `nathan-menu-art`, `cotm-worm-art`, `cotm-cerberus-art`, `cotm-bomber-art`,
`cotm-voice-banks`, `cotm-enemy-modules`, `cotm-kit-modules`. **They only make the built-in ports' files**: there is
no generic converter, so art from another game for a new mod must be made by you and carried in `files/`, or added
to a package from the player's dump (`add`, section 9). Several kinds are built-in only in practice: `card-icon-art`
gives the `card-icon` feature's settings, the `ooe-*` kinds need their glyph feature, and `sotn-shield-spells` /
`sotn-familiar-art` make feature data that must be claimed, and features are built-in only. A kind's disc/ROM inputs must all be in the `resources`
block, from one source (a required ps1-disc source, or a ROM source with the right game code; an optional source
only for a kind that runs without it, and such an overlay must name `res.<source>` in `enabled_if`).

## 8. resources (the player's own copy of another game)

```json
"resources": {
  "sources": [{"id": "sotn", "label": "Castlevania: Symphony of the Night (USA) disc", "kind": "ps1-disc",
               "required": true, "hint": "Your own USA disc image (.cue + .bin, .iso or .chd).",
               "accept": [{"id": "usa", "label": "USA (SLUS-00067)", "volume_id": "SLUS_00067",
                           "files": {"SLUS_000.67": "<sha256>"}}]}],
  "files": [{"name": "raw/sotn/DRA.BIN", "from": "sotn", "get": {"path": "DRA.BIN"}, "size": 1153136,
             "sha256": "<sha256>"}]
}
```

| Item | Rules |
| --- | --- |
| limits | 1 to 4 sources, up to 8 accept entries per source, 1 to 256 files, 8 check files per accept entry, 256 MB in all |
| source `id` | `^[a-z0-9][a-z0-9-]{0,19}$`; `label` ≤80, `hint` ≤300 |
| source `kind` | `ps1-disc` (.iso, .bin, .cue, .chd), `nds-rom` (.nds), `gba-rom` (.gba); a `.zip` holding one is read too |
| `required` | default true; an optional source may be named in overlay conditions |
| `accept` | the dumps you accept: a disc by `volume_id` + its `files` hashes; an NDS ROM by `game_code` + `files` or whole `sha256`; a GBA ROM by `game_code` + whole `sha256`. Every variant has at least one file taken from it |
| file `name` | `raw/<folder>/<path>` (`<folder>` lower case: `[a-z0-9][a-z0-9_.-]{0,40}`), at most 6 more parts (no part starting/ending with a dot, no Windows device names) |
| file `get` | `{"path": ...}` inside the dump, or `{"offset", "size"}` (a ROM range; GBA: ranges only) |
| file `sha256` | one value, or `{variant id: sha256}` |
| file `size` | optional; counts toward the 256 MB limit |
| accept `id` | distinct, `^[a-z0-9][a-z0-9-]{0,19}$` (default `v<k>`) |
| other keys | unknown top-level keys of the block are refused (unknown keys inside sources, accept entries and files are ignored) |
| `make` | absent or `[]` (converters are resource recipes, 7.3) |

The player picks their dump in the mod's settings (the gear); files go to
`<loader data>/hodmods/<mod id>-RESOURCES-<12 hex of the block's hash>/` and are deleted only with the mod. Until then
the mod's status is **needs-files**. Taken files are never part of a mod list's set code, and the mod never carries
them.

## 9. packages (standalone content, installed like chapters)

```json
"packages": [{"id": "my-items", "title": "My items", "built_package": 19, "max_package": 63,
              "add": {"data/opd/weapon/ar/T_ARSW1B.CSR": "res:raw/sotn/T_ARSW1B.CSR"},
              "make": {"data/item/weaponset_dlc19.dat": {"kind": "table-row", "params": {"...": "..."}}}}]
```

| Key | Rule |
| --- | --- |
| (count) | 1 to 4 packages; only the keys `id`, `title`, `built_package`, `max_package`, `add`, `make`, `player_module` |
| `id` | `^[a-z0-9][a-z0-9-]{0,39}$`, unique in the mod |
| `title` | 1 to 60 characters (default: the id) |
| `built_package` | required, 1-63: the number your files are named for (`textres19_en.txrc`, `weaponset_dlc19.dat`) |
| `max_package` | 1-63 (default 63): the highest number the loader may give it |
| own files | `files/packages/<id>/data/...` in the zip (not `000info/`: the loader writes it) |
| `add` | up to 256 `{"path in package": "res:<a resources file name>"}` (needs the resources block, name declared there) |
| `make` | up to 64 `{"path": {"kind", "params"}}`: `table-row` (new, not append), `text-bank`, `def-clone`, or a package resource kind |
| `player_module` | built-in only (Nathan) |

Rules: a numbered file name must carry `built_package`'s number (any other number is refused); the loader picks the
package number and renames numbered files (`package`, `textres`, `*_dlc`, `icon`,
`EnemyParam`, `bgm`, `enemy` names) to it; **contents never carry the number**. No chapter files (`data/stage/`,
`data/arc/stage`, `data/map/`: chapters are `.hodchapter` files) and no `data/enemy/custom_enemies.json`. At least one
`data/` file; two packages of one mod can't carry the same path. A make recipe reading an official DLC file must be
`table-row` or `def-clone` with `from_sha256`, and the mod then needs that DLC installed.

**A mod with packages can't have overlays, groups or features, and can't need memory-patch, code-patch,
file-overlay, sprite-edit, table-edit or any feature.** Packages are for content that works on an unpatched game
(music, items with their text). The one exception is a built-in mod whose package brings a player character
(`player_module`, Nathan): it may also have overlays and features, never groups.

## 10. features and the HoD proxy (built-in mods only)

`features`: up to 7 of `{"id": <capability>, "families": ["wrexxial"], "settings": {...}, "data": [...]}`; each id
also in `needs`, named once; `families` required and not empty. `settings` are numbers checked against the feature's table (key → lowest, highest,
whole only, required; for example `shield-rod` needs `rod_item` and `rod_weapon`, 1-65535). `data` is
`[{"file", "build": {kind, params, output}, "sha256"}]` for the features that read a data file (`shield-rod.dat`,
`familiars.dat`, `nathan-dss.dat`), made by a resource recipe. Some settings are worked out by the loader, never
given: `nathan-dss` `pair_text_first`, `card-icon` `card_frame`/`card_dim_frame`.

**The HoD proxy** is `dxgi.dll` next to `harmonyrecomp.exe` (Wrexxial's HarmonyRecomp v0.6.0), the only native code
the tools ship. It runs features and serves overlay files while the game runs:

| Part | What it does | Builds that have it |
| --- | --- | --- |
| extra modules, base clones, Fast Play, Extended collision | enemies made in the Enemy Maker, collision shapes | every build |
| file redirects (`hodredirects 1`, `new-folders`) | serves overlays' files at run time (needed by `dlc:` targets, `new` files and resource-recipe overlays) | release builds from 0.5.0-SUPERALPHA, and dev builds |
| feature hub | runs `refectio`, `arma-custos`, `shield-rod`, `familiars`, `nathan-dss`, `card-icon` | release builds from 0.5.0-SUPERALPHA, and dev builds |

Each part runs only when the Mod Loader's Start sets its variable for that start (`HOD_FEATURES`, `HOD_FEATURE_DATA`,
`HOD_REDIRECTS`, `HOD_COLLSHAPES`), so a game started without the loader runs stock. Every feature fails closed: on an
unknown build or a failed check it logs `<feature>: off (why)` in `<exe folder>\hodmods\hodproxy.log` and the game runs
unchanged. A mod that needs a part the proxy next to the game lacks is listed **incompatible**, with the reason.

**Plain mods work however the game is started.** A mod is *plain* when every overlay replaces an existing base-game
`data/` file (no `new`, no `dlc:` target, no resource recipe) and it has no features, packages or code, and no group
writes for the chosen options. The
loader writes a plain mod's files into the game (backing up the originals, put back when the mod goes off), and also
serves them through the redirects when it starts the game. Every other mod is served only by the redirects, so it
needs a start from the Mod Loader or the level editor's Play; the Mod Loader page says so next to it. (When a plain
mod and another mod change the same file, the copy written to disk holds only the plain mods' changes. With a proxy
that has no redirects, every mod's files are written to disk instead.)

## 11. How the loader checks, hashes and stacks a mod

1. **Reading** (`Patch`): the zip limits, `hodmod.json`, `parse_manifest` (every rule in sections 2-10), carried files
   against their `sha256`. Any failure is a `PatchError` and the mod is listed as broken with that message.
2. **Hash**: the mod's identity in records is its `id`; the whole zip's sha256 (`Patch.sha256`) tells versions apart.
   Adding a mod with an existing user mod's id replaces it; a built-in id is refused. The resources folder is keyed
   by the hash of the `resources` block, so a changed block takes the files again.
3. **Check** (`check`, each time the list is looked at): the allowed capabilities (2.1), the game build (section 4),
   each overlay made from the player's own file (recipes run and their results hashed), the proxy parts it needs.
   Status:

   | Status | Means |
   | --- | --- |
   | compatible | every file came out as tested (`expect_sha256` in, `sha256` out); for groups/features the build is one named in `builds` |
   | potential | "may not work": an unknown build of a known family, or a file made from another version or on top of another mod's |
   | needs-files | the resource files aren't taken from the player's dump yet |
   | needs-clone-building | the player's PC can't build its native modules yet (Nathan, the Catacombs enemies) |
   | incompatible | the reason says why (a built-in-only capability, a missing proxy part, a missing DLC, ...) |

4. **Stacking**: mods that are on change files in the list's order, top first; each overlay starts from the file as
   the mods above left it. A carried whole file throws earlier changes away, so it must be above any mod that changes
   the same file ("put it above X"). Only one mod may add a given new file. `chest-items`, `card-icon-art`,
   `sotn-card-icon`, `text-add`, `enemy-drops`, `table-bits` and `font-glyphs` are designed to stack (with the limits in 7.2: `text-add` only across
   different groups, `enemy-drops` while drop slots are free).
5. **Turning on**: options chosen, the files written or served, groups written at their time (5); turning off puts
   everything back.

## 12. What a mod made outside the tools can and can't do

A mod a player (or an AI) makes and adds is a *user mod*. It **can**: change data in character modules
(`memory-patch`), change game files (`file-overlay` with carried files, `opd-append`, the table-edit recipes; new
files only through `table-row`/`def-clone` inside an official DLC package `dlc:NN/...`, or a package),
take files from the player's own dumps (`resources`, with the built-in converters' outputs only), and bring
standalone packages. It **can't**: change program code (`code-patch`), use any HoD proxy feature, bring a player
character's module, carry `dll/shot/` modules in a package, or build native code. Those need to ship in the tools as a built-in mod, which is how the
CVHDmods ports run: Shield Rod, Familiars, the Glyphs, Nathan and the Catacombs enemies, by Dana
(Discord: danacrysalis), ported with permission (their manifests open with that credit, in `author` and the first
sentence of `summary`): their native parts are in the
HoD proxy and in modules the player's PC builds.

## 13. Examples

### 13.1 Minimal (a third-party mod: one chest item, made from the player's own file)

```json
{
 "format": "hodmod",
 "format_version": 1,
 "id": "mace-chest",
 "version": 1,
 "title": "A Mace in the first boss chest (Hard)",
 "summary": "Adds a Mace to the boss chest of stage 00_00 on Hard. Made from your own game file.",
 "author": "Example Author",
 "online": "same-set",
 "needs": ["file-overlay", "table-edit"],
 "overlays": [
  {
   "id": "chest",
   "target": "data/stage/stage00_00_set_hard.dat",
   "build": {"kind": "chest-items",
             "params": {"style": 4, "pools": [5, 6], "expect_chests": 1, "add": [[3, 65, 50]]}},
   "expect_sha256": "9b88fd7f68dd96edf226808b02cd7c389696ebee313e31df0d64ba0045578104",
   "sha256": "2d7a125729359e8fb46d7779eef6ca67063efe4017ffed71228201fb6ce8f69f"
  }
 ]
}
```

Zip it alone as `mace-chest.hodmod`. The hashes are Wrexxial v0.6.0's game data on the test machine; on that game the
loader lists it **compatible** (checked with `hodmod.check`).

### 13.2 Full (options, a memory write chosen by option, a carried file, three recipes; `resources` and `packages` are sections 8-9 and can't be combined with groups or overlays in one user mod)

```json
{
 "format": "hodmod",
 "format_version": 1,
 "id": "example-full",
 "version": 3,
 "title": "Example: everything a user mod can do",
 "summary": "A memory write chosen by an option, a carried file, a sprite recipe and two table recipes.",
 "author": "Example Author",
 "online": "same-set",
 "warning": "An example: the bytes below are placeholders.",
 "needs": ["memory-patch", "file-overlay", "sprite-edit", "table-edit"],
 "options": [
  {"id": "power", "label": "Power", "default": "normal",
   "choices": [{"value": "normal", "label": "Normal"}, {"value": "high", "label": "High"}]}
 ],
 "builds": [{"name": "wrexxial-v0.6.0", "family": "wrexxial", "tested": false},
            {"name": "wrexxial-v0.6.0-no-title-update", "family": "wrexxial", "tested": false}],
 "groups": [
  {"id": "alucard-data", "when": "module:dllalucard.dll", "families": ["wrexxial"],
   "writes": [
    {"id": "power", "what": "a value in Alucard's data, chosen by the Power option",
     "target": {"kind": "guest-module", "module": "dllalucard.dll", "rva": "0x40000"},
     "value_kind": "u32be", "expect": 10, "write": {"power=normal": 10, "power=high": 20}},
    {"id": "anim", "what": "points a state at the sprite recipe's first new animation",
     "target": {"kind": "guest-module", "module": "dllalucard.dll", "rva": "0x40004"},
     "value_kind": "u32be", "expect": 7, "write": {"overlay": "sprite", "new_anim": 0}}
   ]}
 ],
 "overlays": [
  {"id": "note", "target": "data/opd/player/aru/c_aru_00.col", "file": "files/readme.txt",
   "expect_sha256": "0000000000000000000000000000000000000000000000000000000000000000",
   "sha256": "33caaee82178130af8f68b7e12b6a977da969d5068115ac64e529e0d6eaa8619"},
  {"id": "sprite", "target": "data/opd/player/aru/p_aru_00.opd",
   "build": {"kind": "opd-append",
             "frames": [{"copy": 12, "boxes": [[-8, -40, 16, 40]]}],
             "anims": [{"like": 3, "keys": [["new:0", 4], [13, 6]]}]},
   "expect_sha256": "1111111111111111111111111111111111111111111111111111111111111111",
   "sha256": "2222222222222222222222222222222222222222222222222222222222222222"},
  {"id": "drops", "target": "data/enemy/enemyparam.dat", "enabled_if": "power=high",
   "build": {"kind": "enemy-drops", "params": {"drops": [["Bat", 393217, 20]]}},
   "expect_sha256": "3333333333333333333333333333333333333333333333333333333333333333",
   "sha256": "4444444444444444444444444444444444444444444444444444444444444444"},
  {"id": "text", "target": "data/text/textres_en.txrc",
   "build": {"kind": "text-add", "params": {"lang": "en", "strings": [[0, 900, "My new line"]]}},
   "expect_sha256": "5555555555555555555555555555555555555555555555555555555555555555",
   "sha256": "6666666666666666666666666666666666666666666666666666666666666666"}
 ]
}
```

The zip also holds `files/readme.txt` containing the one line `hello from a carried file` (with its newline), which is
what its `sha256` is; it stands in for a real replacement of the game's file named in `target` (a carried file always
replaces an existing game file, and its `expect_sha256` must be that file's hash on your game). The other hashes, the rva, the bytes, the enemy name and the text index are placeholders: the
manifest parses, but on a real game the loader would say what does not hold (an rva's `expect` bytes, an
`enemyparam` row, the text group's next free index, each file's real `expect_sha256`). Replace them with what you
find on your own game (section 14 and `MARKUP_AND_BUILD.md` §14-§15).

## 14. Quirks and limitations

- **Hashes are per game copy.** `expect_sha256` is the sha256 of the player's file before the change; a player whose
  copy differs (another version, another mod above yours) gets "potential". Make each hash from a clean copy.
- **Paths are lower case.** Targets are stored lower case (Windows finds files in any case).
- **The stacking recipes are idempotent** (7.2); a carried whole file doesn't stack.
- **Text indexes must be the next free one** in their group, because the records that name them are fixed.
- **New tables go inside an official DLC package** you need (`dlc:NN/...`, `new: true`), above the official ranges,
  and need the proxy's redirects.
- **Package numbers above 63** would show another package's text, so `max_package` stops at 63.
- **The two builds' module addresses are fixed**: a `guest-module` rva is valid on every Wrexxial build; code writes
  are per build (`rva` by build name) or found by pattern.
- **Every resource recipe output must be claimed**; leaving one out is an error even if you don't need that file.
- **Settings of a glyph feature and its art recipe must agree** (the frame layout).
- **A group's `expect` is checked live**: if the game's bytes there differ (another mod, another build), the group is
  not written (`all_or_nothing` defaults to true).
- **Dojutsu is unsupported**: test on Wrexxial.
- **Only plain mods work in a game started another way** (section 10): everything the proxy runs or serves needs a
  start from the Mod Loader or the level editor's Play.
- **No mod restricts online play.**

## 15. Errors and what they mean

Messages come from `parse_manifest` unless noted. `<x>` stands for the item named.

| Message | Fix |
| --- | --- |
| `not a .hodmod (it is a zip holding hodmod.json)` / `no hodmod.json inside` | zip the manifest as `hodmod.json` at the zip's root |
| `patch holds a file outside files/: <name>` | move carried files under `files/` |
| `patch file too large` / `patch holds too much` | 64 MB zip, 128 MB unpacked, 64 entries at most |
| `hodmod.json is damaged (...)` | invalid JSON or not UTF-8 |
| `not a .hodmod manifest` | `format` must be `"hodmod"` and the manifest an object |
| `made for a newer Mod Loader (format N...)` / `not a supported .hodmod (format N)` | `format_version` must be 1 |
| `id: lower-case letters, digits and -` | `^[a-z0-9][a-z0-9-]{0,39}$` |
| `needs: the list of Mod Loader functions...` | `needs` is a non-empty list of capability names |
| `needs <x>, which this Mod Loader does not have: update the tools` | a misspelt or newer capability |
| `<x>: uses <cap> without naming it in needs` | add that capability to `needs` |
| `needs resources, but has no resources block` (or packages) | remove it from `needs`, or add the block |
| `<field>: text of at most N characters` | too long, or a control character (no newlines in any text field) |
| `<field>: not a number from A to B` | out of range, or not an int / `"0x.."` (a lower-case `0x` prefix) |
| `online is same-set, local-only or safe` | the three values |
| `option <id>: choices {value, label} and a default among them` | a choice value with odd characters, or `default` not among them |
| `group <id>: when is early or module:<...>` | a module name from 5 (any case), or `early` |
| `<w>: write and expect must be the same length` | equal byte counts (a recipe value counts 4) |
| `<w>: a code write changes 1 to 4 consecutive bytes` | host-rva/host-aob change one number only |
| `<w>: code writes go in early (when: early)` | host-* writes belong in an `early` group |
| `<w>: a dllX write belongs in a group with when: module:dllX` | the group's module must be the target's |
| `<w>: writes must stay in <module>'s data (not its code, not past its image)` | pick an rva outside the code range (5.2) |
| `groups: a list of 1 to 64 (none for a mod that only changes game files...)` | a mod with nothing else needs at least one group |
| `overlay <id>: either a file it carries or a build recipe, one of the two` | exactly one of `file`/`build` |
| `overlay <id>: its file must be in the patch under files/` | the `file` path must exist in the zip |
| `overlay <id>: its file does not match its sha256` (`Patch`) | recompute `sha256` of the carried bytes |
| `overlay <id>: expect_sha256 and sha256 are 64 hex digits` | 64 hex characters |
| `overlay <id>: ... a new file has no expect_sha256` | drop `expect_sha256` on `new: true` |
| `overlay <id>: an official DLC file is only made by a table-edit or resource recipe` | no carried files for `dlc:` targets |
| `overlay <id>: a new file goes inside an official DLC package (dlc:NN/...)...` | new files: `dlc:NN/` target and `from_sha256` |
| `<o> build: a <kind> recipe is {kind, params} and makes <target>` | the kind can't make that target (7.2 table) |
| `<o> build: frames and anims are lists of up to 32` | opd-append limits |
| `<o> build: a new frame is new:0 to new:N` | `new:k` beyond the recipe's frames |
| `<o>: <kind>'s output <x> is made for <path> only` | the overlay target must be the kind's path for that output |
| `<o>: <kind> reads ... which the resources block doesn't take` | add those files (from one source) to `resources` |
| `overlay <id>: <kind> reads the optional source <s>: its enabled_if names res.<s>=ready or res.<s>=absent` | add the condition |
| `packages are only for content that works on its own in the game...` | split: a packages mod can't also patch |
| `package <id> add <path>: res:<name> is not one of the mod's resources` | declare the file in `resources` |
| `features: {id: one of ...}` / `feature <id>: name it in needs` | built-in only; a user mod is incompatible anyway |
| status **incompatible**: "changes the game's program code" / a feature (`hodmods`) | user mods can't use code-patch or features (12) |
| `changes <tag>, as <mod> does` / `needs the patch <id> on too` / `can't be on together with <id>` (Install, Start) | `touches`, `requires`, `conflicts` (2) |
| status **incompatible**: the HoD proxy lacks redirects/the hub (`hodmods`) | update the tools (the proxy ships with them from 0.5.0) |
| status **potential** (`check`) | your hashes don't match the player's files: expected for other game versions |
| `put it above <mod> in the list` (`check`) | a carried whole file must be applied before mods that edit the same file |
