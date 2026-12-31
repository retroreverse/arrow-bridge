#!/usr/bin/env python3
"""Rebuild Arrow Bridge DOS in independent, empty DOS working directories."""
import argparse
import hashlib
import json
import shutil
from concurrent.futures import ThreadPoolExecutor
import subprocess
import os
import zipfile
from pathlib import Path

import qb_padding
from authoring.tools import qbsave

ROOT = Path(__file__).resolve().parent
WORK = ROOT / 'build'
OUT = WORK / 'out'
REF = WORK / 'reference'
EMU = ROOT.parents[2] / 'tools/emu2/emu2'
QB = ROOT.parents[1] / 'games/rpg-editors/toolchain/qb45'
TASM = ROOT.parents[1] / 'wg-cs-client/toolchain/bc30/BIN/TASM.EXE'
QBLIB = ROOT.parent / 'vga-planets/dos/toolchain/qb45/QB.LIB'
LOCAL = ROOT / 'toolchain'
ARCHIVES = [
    Path.home().joinpath('Claude/ibw/bbs/doors/arrowbridge1.registered.zip'),
    ROOT.parents[2] / 'research/door-trials/classic-doors/arrowbridge-ii/ab2v218.zip',
]
# Object order is significant. The AB2 programs share four source modules.
PROJECTS = {
    'ABTOOLS': (13000, 'ABTOOLS'),
    'AB2TOOLS': (10000, 'AB2TOOLS ARMY'),
    'AB2': (9500, 'ASTART2 ARROWMF2 UTIL COMMON'),
    'WILD': (9500, 'WILD ARROWMF2 FIGHT2 OUTDOORS UTIL COMMON'),
    'SETTLE': (9500, 'SETTLE ARROWMF2 FIGHT2 TOWNS CASTLES UTIL COMMON'),
    'ABRIDGE': (13000, 'ASTART ARROWMF2 OCCUR2 FIGHT2 UTIL UTIL2'),
    'REGISTER': (8000, 'REGISTER'),
}
SERIAL = {'AB2','WILD','SETTLE'}

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def extract():
    for archive in ARCHIVES:
        with zipfile.ZipFile(archive, 'r') as z:
            for entry in z.infolist():
                name = Path(entry.filename).name.upper()
                if name.endswith('.EXE'):
                    with (REF / name).open('xb') as f:
                        f.write(z.read(entry))

def dos(d, exe, *args, output):
    if not (d / exe.name).exists():
        shutil.copyfile(exe, d / exe.name)
    proc = subprocess.run([EMU, exe.name, *args], cwd=d,
                          env=dict(os.environ, EMU2_DRIVE_C=str(d)),
                          stdin=subprocess.DEVNULL, capture_output=True, timeout=120)
    # Suppress diagnostics containing BASIC source lines.
    result = next((p for p in d.iterdir() if p.name.upper() == output.upper()), None)
    if proc.returncode or not result or not result.stat().st_size:
        raise RuntimeError(f'{exe.name} exit {proc.returncode} producing {output}')
    return result

def source(d, p):
    data = p.read_bytes()
    if not data.startswith(b'\xfc'):  # native QuickBASIC fast-load files are already DOS-ready
        data = p.read_text(encoding='utf8').replace('\n', '\r\n').encode('cp437')
    (d / p.name).write_bytes(data)

def library(d, serial):
    source(d, ROOT / 'src/asm/ABASM.ASM')
    dos(d, TASM, '/mx', 'ABASM', output='ABASM.OBJ')
    objs = ['+ABASM.OBJ']
    if serial:
        shutil.copyfile(LOCAL / 'QBSER.OBJ', d / 'QBSER.OBJ')
        objs.insert(0, '+QBSER.OBJ')
    dos(d, QB / 'LIB.EXE', 'DOOR.LIB', *objs, ',NUL', ';', output='DOOR.LIB')

def editor():
    """Borland C++ uses DPMI. Run it and TLINK under DOSBox Staging."""
    d = WORK / 'AB2EDIT'
    d.mkdir()
    base = ROOT.parents[1] / 'games/return-to-zork-dos/toolchain/BC31'
    source(d, ROOT / 'src/ab2edit/AB2EDIT.CPP')
    commands = [
        '@echo off', f'mount d "{base}"', r'path d:\bin',
        r'bcc -c -ms -G -Id:\include AB2EDIT.CPP >CC.LOG',
        r'tlink /c /s d:\lib\c0s AB2EDIT,AB2EDIT,AB2EDIT,d:\lib\emu d:\lib\maths d:\lib\cs >LK.LOG',
    ]
    (d / 'RUN.BAT').write_bytes(('\r\n'.join(commands)+'\r\n').encode('ascii'))
    (d / 'dosbox.conf').write_text('[cpu]\ncore=dynamic\ncpu_cycles=max\n[mixer]\nnosound=true\n')
    env = dict(os.environ, SDL_VIDEODRIVER='dummy', SDL_AUDIODRIVER='dummy', XDG_CONFIG_HOME=str(d/'xdg'))
    proc = subprocess.run(['dosbox-staging', '--noprimaryconf', '--nolocalconf',
                           '--conf', str(d/'dosbox.conf'), '-c', f'mount c "{d}"',
                           '-c', 'c:', '-c', 'call RUN.BAT', '-c', 'exit'],
                          cwd=d, env=env, capture_output=True, timeout=90)
    if proc.returncode or not (d/'AB2EDIT.EXE').exists():
        raise RuntimeError(f'Borland build failed in {d}')
    shutil.copyfile(d/'AB2EDIT.EXE', OUT/'AB2EDIT.EXE')

def module_source(name, mod):
    sub = name.lower()
    if name in SERIAL:
        sub = {'ARROWMF2': 'ab2', 'UTIL': 'ab2', 'COMMON': 'ab2', 'FIGHT2': 'wild'}.get(mod, sub)
    return ROOT / 'src' / sub / (mod + '.BAS')


def save_source(path):
    """Run the real QB editor on a text listing in an isolated work directory."""
    work = WORK / 'editor' / path.parent.name / path.stem
    text = path.with_suffix('.TXT').read_text(encoding='utf8')
    saved = qbsave.save(text, timeout=95, keep=str(work), delay=0.04, pause=12)
    if not saved or not saved.startswith(b'\xfc'):
        raise RuntimeError(f'QuickBASIC save failed for {path.name}')
    if path.exists() and saved != path.read_bytes():
        raise RuntimeError(f'QuickBASIC source differs for {path}')
    return path, saved


def basic(name, native, saved):
    stack, modules = PROJECTS[name]
    d = WORK / name
    d.mkdir()
    libs = ['BCOM45.LIB']
    shutil.copyfile(QB / libs[0], d / libs[0])
    if name in SERIAL or name == 'ABRIDGE':
        library(d, name in SERIAL)
        if name == 'ABRIDGE':
            shutil.copyfile(QBLIB, d / 'QB.LIB')
            libs.append('QB.LIB')
        libs.append('DOOR.LIB')
    objs = []
    for mod in modules.split():
        path = module_source(name, mod)
        if path in saved:
            (d / path.name).write_bytes(saved[path])
        else:
            source(d, path)
        flags = ['/O', '/T']
        if name == 'REGISTER':
            flags.append('/C:512')
        if mod not in {'TOWNS','CASTLES','OUTDOORS','OCCUR2','REGISTER'} and not (mod == 'FIGHT2' and name in SERIAL):
            flags.append('/X')
        if name not in {'ABRIDGE', 'REGISTER'}:
            flags.append('/AH')
        obj = mod + '.OBJ'
        compiled = dos(d, QB / 'BC.EXE', mod + '.BAS', *flags, ',' + obj + ',NUL', ';', output=obj)
        if name == 'ABRIDGE' and not native and mod in qb_padding.LAYOUT:
            obj = mod + '.LNK'
            (d / obj).write_bytes(qb_padding.link_input(mod, compiled.read_bytes()))
            print(f'{mod} pre-link string alignment bytes: {len(qb_padding.LAYOUT[mod][1])}')
        objs.append(obj)
    rsp = [f'/EX /ST:{stack} ' + '+\r\n'.join(objs), name+'.EXE', name+'.MAP', '+'.join(libs)+';']
    (d / 'L.RSP').write_bytes(('\r\n'.join(rsp)+'\r\n').encode('ascii'))
    exe = dos(d, QB / 'LINK.EXE', '@L.RSP', output=name+'.EXE')
    if name != 'REGISTER':
        exe = dos(d, LOCAL / 'PKLITE.EXE', exe.name.upper(), 'PACKED.EXE', output='PACKED.EXE')
    shutil.copyfile(exe, OUT / (name+'.EXE'))

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('names', nargs='*', type=str.upper, help='optional EXE stems, default all')
    parser.add_argument('--native', action='store_true',
                        help='pass BC output directly to LINK, including incidental string padding')
    parser.add_argument('--from-text', action='store_true',
                        help='use QB.EXE to recreate native QuickBASIC source from text before compiling')
    args = parser.parse_args()
    names = args.names
    targets = set(PROJECTS) | {'AB2EDIT'}
    if set(names) - targets:
        parser.error('unknown target')
    if WORK.exists():
        shutil.rmtree(WORK)
    OUT.mkdir(parents=True)
    REF.mkdir()
    extract()
    refs = {p.stem:p for p in REF.iterdir()}
    if set(refs) != targets:
        raise RuntimeError('Archive EXE inventory differs from the build targets')
    names = list(dict.fromkeys(names or sorted(refs)))
    saved = {}
    if args.from_text:
        listings = {module_source(name, mod) for name in names if name in PROJECTS
                    for mod in PROJECTS[name][1].split()}
        listings = sorted(p for p in listings if p.with_suffix('.TXT').exists())
        with ThreadPoolExecutor(max_workers=4) as pool:
            saved = dict(pool.map(save_source, listings))
        print(f'Regenerated {len(saved)} native QuickBASIC sources', flush=True)
    failed = []
    report = []
    for name in names:
        ref = refs[name]
        out = OUT / ref.name
        try:
            if name == 'AB2EDIT':
                editor()
            elif name in PROJECTS:
                basic(name, args.native, saved)
            else:
                raise RuntimeError('unknown project')
            rc = subprocess.run(['cmp', '-s', out, ref]).returncode
            h = digest(out)
            print(f'{out} {out.stat().st_size} SHA256={h} cmp -s={rc}', flush=True)
            report.append(dict(path=str(out), bytes=out.stat().st_size, sha256=h,
                               reference=str(ref), reference_sha256=digest(ref), cmp_exit=rc))
            if rc == 0 and h == report[-1]['reference_sha256']:
                continue
        except (RuntimeError, ValueError, OSError, subprocess.TimeoutExpired) as error:
            print(f'{name} NOT BUILT ({error})')
        print(f'reference {ref} {ref.stat().st_size} SHA256={digest(ref)}')
        failed.append(name)
    (WORK / 'report.json').write_text(json.dumps(dict(from_text=args.from_text, native=args.native,
                                                 outputs=report, failed=failed), indent=2) + '\n')
    if failed:
        print('Unverified:', ', '.join(failed))
    return int(bool(failed))

if __name__ == '__main__':
    raise SystemExit(main())
