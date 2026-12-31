"""Independent checks on a completed default build. No EXEs are executed."""
import hashlib
import json
from pathlib import Path
import subprocess
import unittest
import zipfile

from authoring.tools import omf
from build import ARCHIVES, OUT, PROJECTS, REF, ROOT, WORK, module_source


def checksums(path):
    data = path.read_bytes()
    i = 0
    while i < len(data):
        size = int.from_bytes(data[i+1:i+3], 'little') + 3
        record = data[i:i+size]
        if len(record) != size or sum(record) % 256:
            raise ValueError(f'bad OMF checksum in {path.name}')
        i += size


class Rebuild(unittest.TestCase):
    def test_archive_to_final_output(self):
        names = set()
        for archive in ARCHIVES:
            with zipfile.ZipFile(archive) as source:
                for entry in source.infolist():
                    name = Path(entry.filename).name.upper()
                    if not name.endswith('.EXE'):
                        continue
                    self.assertNotIn(name, names)
                    names.add(name)
                    with self.subTest(exe=name):
                        original = source.read(entry)
                        path = OUT / name
                        self.assertEqual(path.stat().st_size, len(original))
                        self.assertEqual(hashlib.sha256(path.read_bytes()).digest(),
                                         hashlib.sha256(original).digest())
                        self.assertEqual(subprocess.call(['cmp', '-s', path, REF / name]), 0)
                        # Verify that the published file is an unmodified tool output.
                        generated = WORK / path.stem
                        if original[30:36] == b'PKLITE':
                            generated /= 'packed.exe'
                        elif name == 'AB2EDIT.EXE':
                            generated /= name
                        else:
                            generated /= name.lower()
                        self.assertEqual(subprocess.call(['cmp', '-s', path, generated]), 0)
        self.assertEqual(len(names), 8)
        self.assertEqual({f.name for f in OUT.iterdir()}, names)

    def test_source_inputs(self):
        report = json.loads((WORK / 'report.json').read_text())
        self.assertEqual(report['failed'], [])
        self.assertEqual({Path(item['path']) for item in report['outputs']}, set(OUT.iterdir()))
        for item in report['outputs']:
            self.assertEqual(item['cmp_exit'], 0)
            self.assertEqual(item['sha256'], item['reference_sha256'])
            path = Path(item['path'])
            self.assertEqual(item['bytes'], path.stat().st_size)
            self.assertEqual(item['sha256'], hashlib.sha256(path.read_bytes()).hexdigest())
        saved = set()
        for project, (_, modules) in PROJECTS.items():
            for mod in modules.split():
                path = module_source(project, mod)
                compiled = (WORK / project / path.name).read_bytes()
                if compiled.startswith(b'\xfc'):
                    self.assertTrue(path.with_suffix('.TXT').is_file())
                    saved.add(path)
                    if report['from_text']:
                        folder = WORK / 'editor' / path.parent.name / path.stem
                        result, = (p for p in folder.iterdir() if p.name.upper() == 'OUT.BAS')
                        self.assertTrue(result.read_bytes() == compiled)
                    if path.exists():
                        self.assertTrue(path.read_bytes() == compiled)
                else:
                    self.assertTrue(compiled.decode('cp437').replace('\r\n', '\n')
                                    == path.read_text(encoding='utf8'))
        self.assertEqual({p.with_suffix('.TXT') for p in saved}, set((ROOT / 'src').glob('*/*.TXT')))
        self.assertEqual(len(saved), 14)

    def test_alignment_only(self):
        folder = WORK / 'ABRIDGE'
        expected = {'ASTART': 12, 'OCCUR2': 10, 'FIGHT2': 6}
        self.assertEqual({p.stem for p in folder.glob('*.LNK')}, set(expected))
        for name, count in expected.items():
            with self.subTest(module=name):
                inputs = [folder / (name.lower()+'.obj'), folder / (name+'.LNK')]
                for path in inputs:
                    checksums(path)
                a, b = [omf.parse(p.read_bytes()) for p in inputs]
                self.assertEqual(a.segs, b.segs)
                self.assertEqual(a.fix, b.fix)
                cn, = (i for i, seg in enumerate(a.segs) if seg and seg['name'] == 'BC_CN')
                self.assertEqual(a.segs[cn]['cls'], 'BC_SEGS')
                self.assertEqual(len(a.recs), len(b.recs))
                for (tag, old), (other, new) in zip(a.recs, b.recs):
                    self.assertEqual(tag, other)
                    if old != new:
                        self.assertEqual(tag, 0xA0)
                        self.assertEqual(old[:3], new[:3])
                        self.assertEqual(old[0], cn)
                        self.assertEqual(len(old), len(new))
                before, mask = omf.segbytes(a, cn)
                after, _ = omf.segbytes(b, cn)
                changed = {i for i, (x, y) in enumerate(zip(before, after)) if x != y}
                self.assertEqual(len(changed), count)
                allowed = set()
                for f in a.fix:
                    if f['seg'] != cn:
                        continue
                    start = f['disp']
                    self.assertEqual((f['tm'], f['td'], f['off']), (0, cn, start-2))
                    n = int.from_bytes(before[start-4:start-2], 'little')
                    self.assertTrue(before[start-4:start+n] == after[start-4:start+n])
                    if n & 1:
                        self.assertEqual(mask[start+n], 1)
                        allowed.add(start+n)
                self.assertTrue(changed <= allowed)


if __name__ == '__main__':
    unittest.main()
