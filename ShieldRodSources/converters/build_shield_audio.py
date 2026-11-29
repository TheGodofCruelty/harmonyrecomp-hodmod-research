from portable_pcm import finish_pcm
"Render Shield Rod effects from the user's USA SotN DRA.BIN to an XACT bank.\n\nNo downloaded audio. Own-disc provenance, VAB tone settings, sound-table rows\nand six-byte sound scripts are recorded in the manifest. The external GPL SPU\nrenderer handles ADPCM, Gaussian interpolation and hardware ADSR. Rendered dry:\nroom-dependent PSX reverb is not baked into these portable effect recordings.\n"
import hashlib, json, struct, subprocess, wave, sys
from pathlib import Path
from shield_rod import ROOT, open_disc, WeaponSlot
OUT = ROOT / 'modding/build/shield_audio'
STAGE = OUT / 'data/sound'
RATE = 44100
BANK = 'SE_SHIELDROD'
XACT_VOLUME = 68
RPC_BLOCK = bytes.fromhex('0017050000021f0000023f0000025f0000027f0000029f')
SOUND_ENTRY = 12 + len(RPC_BLOCK)
EXTRA_IDS = [1588, 1611]
sys.path.insert(0, str(ROOT / 'modding/build/sotn_trace_deps'))

class OriginalPitch:

    def __init__(self, exe):
        assert hashlib.sha256(exe).hexdigest() == '8f3e09b5b607a49aab94a5516ca742a3a1ca93b086d0e91a8067c79faeaeab08', 'Unsupported SotN executable'

    def __call__(self, tone, note):
        return {(91, 0, 60): 683, (89, 10, 60): 769, (77, 70, 66): 2233, (77, 80, 66): 2249, (74, 0, 50): 1024, (72, 10, 50): 1153, (90, 0, 48): 362, (90, 10, 48): 363, (72, 0, 55): 1534, (72, 10, 55): 1539, (84, 84, 63): 1262, (84, 82, 63): 1262, (77, 70, 55): 1183, (77, 80, 55): 1191, (77, 67, 57): 1327, (77, 77, 57): 1332, (77, 67, 64): 1989, (77, 77, 64): 1996, (77, 67, 60): 1579, (77, 77, 60): 1584, (72, 0, 60): 2048, (72, 10, 60): 2055, (74, 0, 78): 5160, (72, 10, 78): 5813, (74, 0, 60): 1824, (60, 0, 81): 13776, (60, 10, 81): 13826, (36, 0, 93): 16383, (36, 10, 93): 16383, (60, 0, 82): 14596, (60, 10, 82): 14648, (36, 0, 94): 16383, (36, 10, 94): 16383, (77, 67, 55): 1183, (77, 77, 55): 1187, (77, 67, 56): 1253, (77, 77, 56): 1257, (116, 0, 101): 1722, (118, 10, 101): 1539, (72, 0, 65): 2733, (72, 10, 65): 2743, (72, 67, 60): 2108, (70, 77, 60): 2374, (84, 85, 60): 1061, (82, 95, 60): 1195, (73, 60, 45): 833, (71, 70, 45): 939, (50, 84, 56): 6005, (48, 94, 56): 6765, (50, 84, 57): 6362, (48, 94, 57): 7167, (50, 84, 58): 6741, (48, 94, 58): 7593, (50, 84, 59): 7141, (48, 94, 59): 8045, (50, 84, 60): 7566, (48, 94, 60): 8522, (50, 84, 61): 8016, (48, 94, 61): 9030, (50, 84, 62): 8492, (48, 94, 62): 9566, (50, 84, 63): 8998, (48, 94, 63): 10136, (50, 84, 64): 9532, (48, 94, 64): 10738, (50, 84, 65): 10100, (48, 94, 65): 11376, (79, 94, 62): 1596, (77, 92, 62): 1791, (79, 94, 60): 1422, (77, 92, 60): 1596, (83, 59, 60): 1112, (83, 69, 60): 1116, (78, 57, 60): 1485, (78, 67, 60): 1490}[tone['center'], tone['fine'], note]

def sha(data):
    return hashlib.sha256(data).hexdigest()

def align(n):
    return n + 2047 & ~2047

def bank_data(dra):
    vh = dra[69756:82044]
    vb = dra[636576:906064]
    assert vh[:4] == b'pBAV'
    count = struct.unpack_from('<H', vh, 18)[0]
    n = struct.unpack_from('<H', vh, 22)[0]
    at = 2080 + count * 512
    offset = struct.unpack_from('<H', vh, at)[0] * 8
    samples = {}
    for i in range(1, n + 1):
        size = struct.unpack_from('<H', vh, at + i * 2)[0] * 8
        assert offset + size <= len(vb) and size % 16 == 0
        samples[i] = (offset, size)
        offset += size
    programs = {}
    packed = 0
    for p in range(128):
        start = 32 + p * 16
        tones = vh[start]
        if not tones:
            continue
        assert tones <= 16
        programs[p] = {'volume': vh[start + 1], 'pan': vh[start + 4], 'tones': []}
        for t in range(tones):
            pos = 2080 + packed * 512 + t * 32
            programs[p]['tones'].append(dict(volume=vh[pos + 2], pan=vh[pos + 3], center=vh[pos + 4], fine=vh[pos + 5], adsr1=struct.unpack_from('<H', vh, pos + 16)[0], adsr2=struct.unpack_from('<H', vh, pos + 18)[0], sample=struct.unpack_from('<H', vh, pos + 22)[0]))
        packed += 1
    return (vh, vb, samples, programs)

def sound_events(dra, sid):
    row = list(dra[128340 + (sid - 1536) * 7:128340 + (sid - 1536) * 7 + 7])
    vab, prog, note, volume, mode, tone, priority = row
    effective = 127 * volume >> 7
    if vab != 9:
        return (row, [dict(vab=vab, prog=prog, note=note, volume=effective, tone=tone, tick=0)])
    ptr = struct.unpack_from('<I', dra, 138956 + (prog + 1) * 4)[0]
    at = ptr - 2148139008
    tick = 0
    events = []
    assert 133500 <= at < 138956
    while dra[at] != 255:
        assert at + 6 <= 138956
        vab, p, n, t, v, wait = dra[at:at + 6]
        events.append(dict(vab=vab, prog=p, note=n, volume=effective * v >> 7, tone=t, tick=tick))
        tick += wait + 1
        at += 6
    return (row, events)

def render(dra, sid, samples, programs, pitch_from_disc):
    row, events = sound_events(dra, sid)
    commands = [(0, 384, 8191), (0, 386, 8191), (0, 426, 49152)]
    voices = []
    pair_ends = [0, 0]
    tail = 0
    for e in events:
        assert e['vab'] == 0, ('non-common bank', sid, e)
        p = programs[e['prog']]
        start = round(e['tick'] * RATE / 60)
        pair = next((i for i, t in enumerate(pair_ends) if t <= start), min(range(2), key=lambda i: pair_ends[i]))
        pair_end = start
        for j, t in enumerate(p['tones'][e['tone']:e['tone'] + 2]):
            if not t['sample'] or not t['volume']:
                continue
            offset, size = samples[t['sample']]
            voice = pair * 2 + j
            at = voice * 16
            pitch = pitch_from_disc(t, e['note'])
            volume = (e['volume'] * p['volume'] >> 7) * t['volume'] >> 7
            pan = max(0, min(127, t['pan'] + p['pan'] - 64))
            left = volume * min(64, 127 - pan) * 16383 // (127 * 64)
            right = volume * min(64, pan) * 16383 // (127 * 64)
            for reg, value in [(0, left), (2, right), (4, pitch), (6, (4112 + offset) // 8), (8, t['adsr1']), (10, t['adsr2'])]:
                commands.append((start, at + reg, value))
            commands.append((start, 392, 1 << voice))
            duration = round(size // 16 * 28 * 4096 / pitch)
            pair_end = max(pair_end, start + duration)
            voices.append(dict(event=e, tone=t, voice=voice, pitch=pitch, sample_offset=offset, sample_bytes=size, start_frame=start, estimated_frames=duration))
        pair_ends[pair] = pair_end
        tail = max(tail, pair_end)
    commands.sort(key=lambda c: c[0])
    command_file = OUT / f'{sid:04x}.registers'
    command_file.write_bytes(b''.join((struct.pack('<III', *c) for c in commands)))
    raw = OUT / f'{sid:04x}.pcm'
    end = min(RATE * 20, max(tail + RATE * 2, RATE * 3))
    subprocess.run([str(OUT / 'render_sotn_spu.exe'), str(OUT / 'spu_ram.bin'), str(command_file), str(raw), str(end)], check=True, creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))
    path = OUT / f'sound_{sid:04x}.wav'
    pcm, frames, peak = finish_pcm(raw, path, sid, RATE)
    return (pcm, frames, dict(id=sid, cue=f'SE_SR_{sid:04X}', sound_table_row=row, voices=voices, wav_sha256=sha(path.read_bytes()), frames=frames, seconds=frames / RATE, peak=peak, register_stream_sha256=sha(command_file.read_bytes())))

def wavebank(clips):
    meta = bytearray()
    payload = bytearray()
    for data, frames in clips:
        offset = align(len(payload))
        payload.extend(bytes(offset - len(payload)))
        payload.extend(data)
        fmt = 2 << 2 | RATE << 5 | 4 << 23 | 1 << 31
        meta.extend(struct.pack('>6I', frames << 4, fmt, offset, len(data), 0, 0))
    bankdata = struct.pack('>II64sIIIIQ', 0, len(clips), BANK.encode(), 24, 0, 2048, 0, 0)
    start = align(148 + len(meta))
    header = b'DNBW' + struct.pack('>II', 46, 44) + struct.pack('>10I', 52, 96, 148, len(meta), 0, 0, 0, 0, start, len(payload))
    return header + bankdata + meta + bytes(start - 148 - len(meta)) + payload

def soundbank(ids):
    n = len(ids)
    sound_offset = 202
    cue_offset = sound_offset + n * SOUND_ENTRY
    hash_offset = cue_offset + n * 15
    index_offset = hash_offset + 32
    name_offset = index_offset + n * 6
    sound = bytearray()
    cue = bytearray()
    indexes = bytearray()
    strings = bytearray()
    for i, sid in enumerate(ids):
        sound.extend(struct.pack('>BHBhBHHB', 2, 9, XACT_VOLUME, 0, 255, SOUND_ENTRY, i, 0) + RPC_BLOCK)
        cue.extend(struct.pack('>BIIBHHB', 4, sound_offset + i * SOUND_ENTRY, 4294967295, 1, 0, 0, 2 << 3))
        indexes.extend(struct.pack('>IH', name_offset + len(strings), i + 1 if i < n - 1 else 65535))
        strings.extend(f'SE_SR_{sid:04X}'.encode() + b'\x00')
    head = bytearray(b'KBDS' + struct.pack('>HHH', 46, 43, 0) + bytes(8) + b'\x03')
    head.extend(struct.pack('>HHHHBHHH', 0, n, 0, 16, 1, n, 0, len(strings)))
    head.extend(struct.pack('>10I', 4294967295, cue_offset, name_offset, 4294967295, 4294967295, 4294967295, 138, hash_offset, index_offset, sound_offset))
    head.extend(BANK.encode().ljust(64, b'\x00'))
    assert len(head) == 138
    return head + BANK.encode().ljust(64, b'\x00') + sound + cue + bytes(32) + indexes + strings

def main(renderer=None):
    OUT.mkdir(parents=True, exist_ok=True)
    STAGE.mkdir(parents=True, exist_ok=True)
    vendor = ROOT / 'modding/research/sotn_audio/dfsound'
    if renderer is not None:
        import shutil
        shutil.copy2(renderer, OUT / 'render_sotn_spu.exe')
    else:
        subprocess.run([str(ROOT / '.setup/toolchain/llvm/bin/clang.exe'), '-O2', '-D_CRT_SECURE_NO_WARNINGS', '-DCALLBACK=', '-I', str(vendor), str(ROOT / 'modding/tools/render_sotn_spu.c'), *[str(vendor / f) for f in ['spu.c', 'registers.c', 'dma.c']], '-o', str(OUT / 'render_sotn_spu.exe')], check=True)
    disc_path, disc = open_disc()
    dra = disc.get('DRA.BIN')
    vh, vb, samples, programs = bank_data(dra)
    pitch_from_disc = OriginalPitch(disc.get('SLUS_000.67'))
    code = WeaponSlot(disc.get('BIN/WEAPON0.BIN'), 11).code
    for sid in EXTRA_IDS:
        assert struct.pack('<I', 872677376 | sid) in code
    ids = set(EXTRA_IDS)
    for folder in ['sotn_spell_traces', 'sotn_child_traces']:
        for p in (ROOT / 'modding/build' / folder).glob('*.json'):
            ids.update((e['sound'] for e in json.loads(p.read_text())['events'] if 'sound' in e))
    ids = sorted(ids)
    ram = bytearray(512 * 1024)
    ram[4112:4112 + len(vb)] = vb
    (OUT / 'spu_ram.bin').write_bytes(ram)
    clips = []
    report = []
    for sid in ids:
        data, frames, entry = render(dra, sid, samples, programs, pitch_from_disc)
        assert entry['peak'] < 32767, 'clipped render'
        clips.append((data, frames))
        report.append(entry)
        print(f"{sid:04X}: {frames / RATE:.3f}s, peak {entry['peak']}", flush=True)
    xwb = wavebank(clips)
    xsb = soundbank(ids)
    (STAGE / f'{BANK}.xwb').write_bytes(xwb)
    (STAGE / f'{BANK}.xsb').write_bytes(xsb)
    manifest = dict(disc_path=str(disc_path), disc_serial=disc.serial, dra_sha256=sha(dra), vab_header_sha256=sha(vh), vab_body_sha256=sha(vb), bank=BANK, sample_rate=RATE, channels=2, spu_renderer='PCSX-ReARMed P.E.Op.S. SPU (GPL-2.0-or-later)', interpolation='PSX Gaussian', reverb='dry (room-dependent reverb not baked in)', master_gain='0.5, uniform headroom; no per-effect normalization', xact_volume_byte=XACT_VOLUME, distance_rpc=RPC_BLOCK.hex(), pitch_conversion='USA executable validated; exact original _spu_note2pitch input/output recipe', effects=report, files={f'{BANK}.xwb': sha(xwb), f'{BANK}.xsb': sha(xsb)}, live_gameplay_verified=False)
    (OUT / 'manifest.json').write_text(json.dumps(manifest, indent=2) + '\n')
    print('Built original SotN bank:', STAGE)
    header = ["// Generated from the user's own SotN disc by build_shield_audio.py.", '#pragma once', 'namespace harmony::shield_rod {', 'struct ShieldSound {unsigned id; const char* cue;};', 'constexpr ShieldSound kShieldSounds[]={']
    header += ['{' + str(sid) + ',"SE_SR_' + f'{sid:04X}' + '"},' for sid in ids]
    header += ['};', '}']
    (ROOT / '.setup/package/src/src/shield_rod_audio.h').write_text('\n'.join(header) + '\n')
if __name__ == '__main__':
    main()