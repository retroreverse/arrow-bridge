"""Reproduce BC 4.5's non-initialized byte after odd-sized BASIC strings.

This is an object-file step before LINK, exclusively for Arrow Bridge I.
BC_CN descriptors have a length word and a relocated pointer to the next
byte. The compiler rounds the following string up to a word and sometimes
copies a byte of compiler workspace into the gap. It is outside the length.
"""
from hashlib import sha256
from struct import unpack_from

from authoring.tools import omf

# Fingerprints are of the compiler's unlinked constant segments. Keys are
# one-based ordinals among odd-sized literals, never EXE or object offsets.
# Values specify the original build's otherwise unspecified alignment fill.
LAYOUT = {
    'ASTART': ('95f1683c731c5183a6cb92d8ece855029d86c2c9ae6e618dfb86fb78b8179cb8',
               {9: 128, 13: 116, 29: 181, 36: 135, 49: 34, 50: 53,
                56: 34, 70: 66, 84: 32, 104: 187, 109: 177, 114: 1}),
    'OCCUR2': ('3cd7b431aaad27faf6b41bbb5381f673bc9539bfe31497196d1eb9627956eb33',
               {17: 196, 28: 123, 34: 31, 64: 210, 77: 81,
                78: 0, 79: 217, 105: 32, 142: 92, 168: 57}),
    'FIGHT2': ('6c9bd16a17a97e627c9d170f440e82158be097fd44d39d48d33921afcde66dbf',
               {21: 58, 35: 0, 40: 34, 67: 0, 68: 172, 103: 139}),
}


def string_gaps(module, segment, data, initialized):
    previous_end = 0
    for fix in module.fix:
        if fix['seg'] != segment:
            continue
        pointer = fix['off']
        start = pointer + 2
        if (fix['loc'] != 1 or fix['tm'] != 0 or fix['td'] != segment
                or fix['disp'] != start or pointer % 2 or pointer - 2 < previous_end):
            raise ValueError('Unexpected BC_CN descriptor or fixup')
        length, = unpack_from('<H', data, pointer - 2)
        end = start + length
        previous_end = end + (length & 1)
        if previous_end > len(data) or not all(initialized[start:previous_end]):
            raise ValueError('String overlaps a fixup or exceeds BC_CN')
        if length & 1:
            yield end


def link_input(name, raw):
    """Create a separate LINK input. Keep BC's original OBJ for auditing."""
    expected, fill = LAYOUT[name]
    module = omf.parse(raw)
    segment, = (i for i, s in enumerate(module.segs)
                if s and s['name'] == 'BC_CN' and s['cls'] == 'BC_SEGS')
    data, initialized = omf.segbytes(module, segment)
    if sha256(data).hexdigest() != expected:
        raise ValueError(f'{name} compiler constant layout changed')
    gaps = list(string_gaps(module, segment, data, initialized))
    pending = {gaps[number - 1]: value for number, value in fill.items()}
    out = bytearray()
    for kind, body in module.recs:
        pos = len(out)
        record = bytearray(raw[pos:pos + 4 + len(body)])
        if sum(record) % 256:
            raise ValueError('Invalid OMF input checksum')
        # Only 16-bit LEDATA records for this one non-code segment qualify.
        if kind == 0xA0 and body[0] == segment:
            base, = unpack_from('<H', body, 1)
            for offset in list(pending):
                if base <= offset < base + len(body) - 3:
                    record[6 + offset - base] = pending.pop(offset)
            record[-1] = -sum(record[:-1]) & 255
        out.extend(record)
    if pending or len(out) != len(raw):
        raise ValueError('Incomplete OMF constant segment')
    return bytes(out)
