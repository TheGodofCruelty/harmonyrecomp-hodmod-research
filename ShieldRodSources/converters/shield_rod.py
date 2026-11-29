import argparse, hashlib, json, os, shutil, struct, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
import sotn_disc, txrc
from hodsprite import read_opd, write_opd, read_csr, write_csr, Frame, Part, Anim, Texture, clone
ROOT = Path(os.environ.get('SHIELD_ROD_BUILD_ROOT', HERE.parents[1]))
BUILD = ROOT / 'modding/build/shield_rod'
MANIFEST = ROOT / 'modding/build/sotn/manifest.json'
ASSETS = ROOT / '.setup/package/src/assets/data'
AR = ASSETS / 'opd/weapon/ar'
CONFIG = json.loads((ROOT / 'modding/shield_rod.json').read_text(encoding='utf-8'))
PACKAGE = CONFIG['package']
CONTENT_ID = '0' * 30 + '535200' + f'{PACKAGE:04X}' + '58'
WEAPON_INDEX = CONFIG['weapon_index']
ITEM_ID = WEAPON_INDEX + 51
SPRITE_ID = CONFIG['sprite_id']
ALUCARD = 2
LANGS = ('de', 'en', 'es', 'fr', 'it', 'ja')
BASE_TEXT_INDEX = 68
TEXT_GROUPS = 17
MACE_ROW = 65
MACE_SPRITE, CLUB_PALETTE = ('P_ARSW04.OPD', 'C_ARSW03.COL')
TEXTURE_HEADER_FROM = 'T_ARSW03.CSR'
DISC_SHA1 = {'BIN/WEAPON0.BIN': 'b8dcd64f95d197d3f59ab3e46f67897ecdc477cb', 'DRA.BIN': '2eac5f7162e77416166c2511c787995488f01c37'}
V = 2149031936
SLOT, GFX, CODE = (28672, 16384, 12288)
SHIELD_ROD = {'slot': 7, 'animations': 2149035048, 'count': 1}
NATIVE = {'P_ARSW04.OPD': {'slot': 2, 'animations': 2149034948, 'count': 1}, 'P_ARSW03.OPD': {'slot': 4, 'animations': 2149036788, 'count': 2}, 'P_ARSW07.OPD': {'slot': 6, 'animations': 2149034948, 'count': 1}}

def disc_path(arg=None):
    if arg:
        return Path(arg)
    env = os.environ.get('SHIELD_ROD_SOTN_DISC')
    if env:
        return Path(env)
    assert MANIFEST.is_file(), 'No SotN disc recorded. Run: python modding/tools/shield_rod.py --disc <your SotN .cue>'
    return Path(json.loads(MANIFEST.read_text(encoding='utf-8'))['disc_path'])

def open_disc(arg=None):
    path = disc_path(arg)
    assert path.is_file(), f'SotN disc not found: {path}'
    disc = sotn_disc.Disc(path)
    for name, digest in DISC_SHA1.items():
        assert hashlib.sha1(disc.get(name)).hexdigest() == digest, f'{name} differs from the USA release this tool reads'
    return (path, disc)

class WeaponSlot:

    def __init__(self, weapon0, n):
        self.gfx = weapon0[n * SLOT:n * SLOT + GFX]
        self.code = weapon0[n * SLOT + GFX:(n + 1) * SLOT]

    def u16(self, a):
        return struct.unpack_from('<H', self.code, a - V)[0]

    def u32(self, a):
        return struct.unpack_from('<I', self.code, a - V)[0]

    def frames(self, table=2149032000):
        """Sprite bank: pointer list (entry 0 empty) to (count, 11 x s16 per part)."""
        ptrs, a, first = ([], table, None)
        while first is None or a < first:
            p = self.u32(a)
            a += 4
            ptrs.append(p)
            if p:
                first = p if first is None else min(first, p)
        out = []
        for p in ptrs[1:]:
            n = self.u16(p)
            out.append([struct.unpack_from('<11h', self.code, p + 2 + 22 * k - V) for k in range(n)])
        return out

    def animations(self, at, count):
        """[(palette, [pose list, ...], hitbox table)] from WeaponAnimation records."""
        out = []
        for k in range(count):
            rec = at + 16 * k
            lists_at, props, palette = (self.u32(rec), self.u32(rec + 4), self.u16(rec + 8))
            lists, i = ([], 0)
            while i < 7 and V < self.u32(lists_at + 4 * i) < V + CODE:
                q, seq = (self.u32(lists_at + 4 * i), [])
                while self.u16(q) != 65535:
                    v = self.u16(q)
                    seq.append((v & 511, v >> 9 & 127))
                    q += 2
                lists.append(seq)
                i += 1
            out.append((palette, lists, props))
        return out

    def hitbox(self, props, index):
        return struct.unpack_from('<4b', self.code, props + 4 * index - V)

    def page(self, half):
        """128x128 4-bit page (left or right half of the 256x128 sheet), HoD nibble order."""
        px = []
        for y in range(128):
            row = self.gfx[y * 128 + half * 64:y * 128 + half * 64 + 64]
            for b in row:
                px += (b & 15, b >> 4)
        return px

def convert(slot, spec, template, texture_names):
    """A HoD weapon sprite (Sprite) from a SotN weapon slot, shaped like `template`."""
    frames, anims = (slot.frames(), slot.animations(spec['animations'], spec['count']))
    hit = {}
    for palette, lists, props in anims:
        for seq in lists:
            for f, h in seq:
                if f and f - 1 not in hit and h:
                    cx, cy, w, hh = slot.hitbox(props, h)
                    if w or hh:
                        hit[f - 1] = (cx + 32 - w, cy + 31 - hh, 2 * w, 2 * hh)
    palette = anims[0][0]
    assert all((a[0] == palette for a in anims)), 'one palette offset per sprite'
    out_frames, pages = ([], set())
    head = template.frames[0].head
    for i, parts in enumerate(frames):
        fr = Frame(head=head, hitboxes=[hit[i]] if i in hit else [], parts=[])
        for flags, x, y, w, h, clut, tileset, left, top, right, bottom in reversed(parts):
            page = left // 128
            pages.add(page)
            fr.parts.append(Part(x + 32, y + 31, page, left - 128 * page, top, w, h, clut + palette << 8 | flags & 2))
        out_frames.append(fr)
    out_anims = []
    hod_lists = [seq for _, lists, _ in anims for seq in lists[1:7]]
    assert len(hod_lists) == 6 * len(anims), 'expected seven pose lists per animation'
    by_len = {len(a.steps): a for a in template.anims}
    for i, seq in enumerate(hod_lists):
        tpl = template.anims[i] if i < len(template.anims) and len(template.anims[i].steps) == len(seq) else by_len.get(len(seq), template.anims[0])
        steps = []
        for k, (f, _) in enumerate(seq):
            src = tpl.steps[min(k, len(tpl.steps) - 1)]
            steps.append([f - 1, src[1], *src[2:]])
        out_anims.append(Anim(head=tpl.head if i < len(template.anims) else template.anims[i % len(template.anims)].head, steps=steps))
    last = max((s[0] for a in out_anims for s in a.steps))
    out_frames = out_frames[:last + 1]
    sp = clone(template)
    sp.frames, sp.anims = (out_frames, out_anims)
    assert max(pages) < len(texture_names), f'parts use pages {sorted(pages)}'
    sp.textures = [Texture(n) for n in texture_names[:max(pages) + 1]]
    return (sp, sorted(pages))

def weapon_row():
    base = (ASSETS / 'player/weaponset.dat').read_bytes()
    assert base[:4] == b'WEPN' and struct.unpack_from('>III', base, 4) == (3, 135, 0)
    row = bytearray(base[16 + 150 * MACE_ROW:16 + 150 * (MACE_ROW + 1)])
    assert struct.unpack_from('>H', row, 10)[0] == 11 and struct.unpack_from('>I', row, 60)[0] == 69, 'base row 65 is not the Mace'
    struct.pack_into('>H', row, 2, 0)
    struct.pack_into('>HHH', row, 32, CONFIG['attack'], CONFIG['attack'], CONFIG['defense'])
    struct.pack_into('>H', row, 48, CONFIG['icon'])
    struct.pack_into('>I', row, 52, CONFIG['price'])
    struct.pack_into('>I', row, 56, 1 << ALUCARD - 1)
    struct.pack_into('>II', row, 60, 0, 0)
    row[84:148] = b'\xff' * 64
    row[84 + 4 * (ALUCARD - 1) + 3] = SPRITE_ID
    struct.pack_into('>H', row, 148, CONFIG['rarity'])
    return b'WEPN' + struct.pack('>III', 3, 1, WEAPON_INDEX) + bytes(row) + b'\x00\x00\x00\x00'

def text_files():
    out = {}
    for lang in LANGS:
        base = txrc.decode((ASSETS / f'text/textres_{lang}.txrc').read_bytes())['sections'][0]
        name, desc = (base[0][BASE_TEXT_INDEX], base[1][BASE_TEXT_INDEX])
        if lang == 'en':
            assert name == 'Shield Rod', name
        groups = [[] for _ in range(TEXT_GROUPS)]
        groups[0], groups[1] = ([name], [desc])
        key = hashlib.sha256(f'shield-rod-{PACKAGE}-{lang}'.encode()).digest()[:4]
        data = txrc.encode({'key': key.hex(), 'sections': [groups]})
        assert txrc.decode(data)['sections'][0][:2] == [[name], [desc]]
        out[f'data/text/textres{PACKAGE:02d}_{lang}.txrc'] = data
    return out

def build(disc, package_writer=None):
    weapon0 = disc.get('BIN/WEAPON0.BIN')
    slot = WeaponSlot(weapon0, SHIELD_ROD['slot'])
    template = read_opd(AR / MACE_SPRITE)
    assert template.palette == CLUB_PALETTE, template.palette
    pages = [f'T_ARSW{SPRITE_ID:02X}.CSR', f'T_ARSW{SPRITE_ID:02X}B.CSR']
    sp, used = convert(slot, SHIELD_ROD, template, pages)
    if BUILD.exists():
        shutil.rmtree(BUILD)
    pkg = BUILD / 'contents'
    ar = pkg / 'data/opd/weapon/ar'
    ar.mkdir(parents=True)
    (pkg / '000info').mkdir()
    (pkg / 'data/item').mkdir()
    (pkg / 'data/text').mkdir()
    (pkg / '000info' / f'package{PACKAGE:02d}.dat').write_bytes(b'PackageInfo\r\n')
    hdr = read_csr(AR / TEXTURE_HEADER_FROM)[0]
    for page in used:
        write_csr(ar / pages[page], hdr, 128, 128, slot.page(page))
    write_opd(ar / f'P_ARSW{SPRITE_ID:02X}.OPD', sp)
    back = read_opd(ar / f'P_ARSW{SPRITE_ID:02X}.OPD')
    assert len(back.frames) == len(sp.frames) and [len(a.steps) for a in back.anims] == [len(a.steps) for a in sp.anims]
    (pkg / 'data/item' / f'weaponset_dlc{PACKAGE:02d}.dat').write_bytes(weapon_row())
    for rel, data in text_files().items():
        (pkg / rel).write_bytes(data)
    if package_writer is None:
        raise ValueError('A package writer is required')
    mp = package_writer
    package_file = mp.write_stfs(pkg, BUILD / CONTENT_ID, 'Shield Rod DLC', PACKAGE)
    back = mp.read_stfs(package_file)
    assert back == {p.relative_to(pkg).as_posix(): p.read_bytes() for p in pkg.rglob('*') if p.is_file()}
    print(f'Built package {PACKAGE} ({CONTENT_ID}): weapon index {WEAPON_INDEX:#x} (item {ITEM_ID:#x}), sprite ar/P_ARSW{SPRITE_ID:02X}, {len(sp.frames)} frames, {len(sp.anims)} animations, pages {used}')
    for p in sorted(pkg.rglob('*')):
        if p.is_file():
            print(f'  {p.relative_to(pkg).as_posix()} ({p.stat().st_size} bytes)')
    return package_file
WEAPON_CATEGORY = 3
STAGE_COPIES = (ROOT / 'assets/data/stage', ROOT / '.setup/package/src/assets/data/stage')
HEADER = ROOT / '.setup/package/src/src/shield_rod_balance.h'
SPELL_ENUM = {'Leather Shield': 'Leather', 'Knight Shield': 'Knight', 'Iron Shield': 'Iron', 'Axe Knight Shield': 'AxeKnight', 'Herald Shield': 'Herald', 'Dark Shield': 'Dark', 'Goddess Shield': 'Goddess', 'Shaman Shield': 'Shaman', 'Medusa Shield': 'Medusa', 'Skull Shield': 'Skull', 'Fire Shield': 'Fire', 'Alucard Shield': 'Alucard', 'Alucart Shield': 'Alucart'}

def shield_items():
    """(HoD item ID, Alucard sprite ID ar/P_ARSH%02X) of each shield, by its
    English name in the player's base tables."""
    base = (ASSETS / 'player/weaponset.dat').read_bytes()
    names = txrc.decode((ASSETS / 'text/textres_en.txrc').read_bytes())['sections'][0][0]
    out = {}
    for i in range(struct.unpack_from('>I', base, 8)[0]):
        row = base[16 + 150 * i:16 + 150 * (i + 1)]
        if struct.unpack_from('>H', row, 10)[0] == 14:
            out[names[struct.unpack_from('>I', row, 60)[0]]] = (i + 51, row[84 + 4 * (ALUCARD - 1) + 3])
    assert set(out) == set(SPELL_ENUM), sorted(out)
    return out
AXE_KNIGHT_FRAMES = {'shield': 61, 'walk': (62, 63, 64, 65), 'swing': 66, 'after': 67}