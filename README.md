# Arrow Bridge DOS reconstruction

<!-- RECONSTRUCTION_STATUS -->
## Reconstruction Status

- **Version:** Arrow Bridge I v1.40 / Arrow Bridge II v2.18
- **Platform & Compiler:** DOS 16-bit; Microsoft QuickBASIC 4.5 (`BC`/`LINK` + PKLITE 1.15), Borland C++ 3.1 (`AB2EDIT`), TASM (`ABASM.ASM`)
- **Byte-Exact Status:** Byte-exact (`cmp -s` exit 0 on all 8 EXEs: `ABRIDGE`, `ABTOOLS`, `AB2`, `WILD`, `SETTLE`, `AB2TOOLS`, `REGISTER`, `AB2EDIT`).
- **Humanization Status:** Humanized — all 300 auto-named QuickBASIC `SUB`/`FUNCTION`s across all 20 BASIC modules renamed to idiomatic 1990s names, 516 parameter symbols and 499 plain-text `.BAS` local variables renamed, and 1990s-style file headers and docblocks added (`AB2EDIT.CPP`, `REGISTER.BAS`, `ABTOOLS.TXT`, and the 5 plain-text Arrow Bridge II `.BAS` modules). Remaining `COMMON SHARED`/global/fast-load local symbols (`C0xxx`, `G0xxx`, `Vxx`, >18-char name-table-padded identifiers) and `LET` name-table seeds in the 14 QB 4.5 fast-load `.TXT`/`.BAS` modules are preserved as required for QB 4.5 `BC_CN` alignment and stack-frame byte-exactness.
<!-- /RECONSTRUCTION_STATUS -->

This directory rebuilds every EXE in the supplied Arrow Bridge I 1.40 and
Arrow Bridge II 2.18 archives. It does not run the games or change either ZIP.

## Rebuild and verify

Run these commands from this directory.

```sh
python3 build.py --from-text
python3 -m unittest -v test_build
```

Each build removes the previous `build/` tree, including any partial build.
It extracts the reference EXEs into `build/reference/`, checks their inventory,
and creates a fresh DOS working directory for each program. The references are
used for comparison only. `build/out/` contains the final files and
`build/report.json` records absolute paths, lengths, both SHA-256 hashes and
each `cmp -s` exit code. Any failed build or mismatch makes the command fail.

For a faster build, `python3 build.py` uses the saved native QuickBASIC sources.
Pass one or more EXE stems to limit either build, for example
`python3 build.py AB2EDIT AB2TOOLS`. The tests expect a complete build.

## Sources

The BASIC programs use Microsoft QuickBASIC 4.5. Fourteen modules have both a
readable UTF-8 `.TXT` listing and a QB fast-load `.BAS` source file. The
`--from-text` option opens each listing in the original QB editor, performs
the recorded edits and saves the result before BC compiles it. Temporary
LET statements are deleted in the editor so their names remain in the saved
name table. Each regenerated file must match its saved source if present.
The other six BASIC modules, the C++ editor and the assembly routines use
plain text directly. The build converts text to DOS CP437 with CRLF endings.

| Release | Programs | Tools |
| --- | --- | --- |
| I | ABRIDGE, ABTOOLS | BC, LINK, PKLITE 1.15 |
| II | AB2, WILD, SETTLE, AB2TOOLS | BC, LINK, PKLITE 1.15 |
| II | REGISTER | BC, LINK |
| II | AB2EDIT | Borland C++ 3.1 small model, TLINK |

TASM assembles `src/asm/ABASM.ASM` for each game that uses it. Microsoft LIB
builds the library afresh. AB2, WILD and SETTLE also link the third-party
QBSER 3.20 serial driver. The old OBJ and LIB in the assembly source directory
are unused. No game code is copied from the reference EXEs.

## ABRIDGE alignment

For ABRIDGE alone, passing BC output directly to LINK reproduces the length
but fails the byte comparison. The differences before linking are 28 alignment
bytes following odd-length string literals in the BC_CN constant segments.
The original values are recorded by literal ordinal in `qb_padding.py`.
The script checks the segment digest, descriptors and relocations, then creates
separate LINK inputs with the specified padding and recalculated OMF checksums.
The compiler OBJ files remain available beside the LNK copies. The counts are
12 in ASTART, 10 in OCCUR2 and 6 in FIGHT2.

The tests check that code, relocations and string contents remain unchanged,
and that every final file matches both the archive member and the direct
linker or packer output. No post-link patches are applied.
To reproduce the mismatch with untouched objects, run
`python3 build.py --native ABRIDGE`. This diagnostic replaces the build tree
and is expected to exit 1. Run a full build afterwards.

## Local dependencies

The paths are defined in `build.py`. This workspace supplies Python 3,
GNU cmp and timeout, DOSBox Staging, emu2, the QuickBASIC tools from
`rpg-editors`, QB.LIB from `vga-planets-dos`, TASM from `wg-cs-client` and
Borland C++ 3.1 from `return-to-zork-dos`. The local `toolchain/` holds
PKLITE 1.15 and QBSER.OBJ. Keep the tools, archives and generated files local.

### Plain DOS Build

On MS-DOS / FreeDOS / DOSBox with QuickBASIC 4.5, TASM 3.0, and Borland C++ 3.1 on `PATH`, run [`BUILD.BAT`](BUILD.BAT).

## Preservation & Rights Disclaimer

I claim **no ownership, copyright, or rights of any kind** over this software or this reconstructed source code. All rights remain with the original author(s) and rights holder(s).

This full decompilation is shared solely for historical preservation, education, bug fixing, and keeping decades-old software running on modern systems where the original source code is no longer publicly available. With modern LLMs, anyone can already decompile legacy binaries like this on their own—by sharing the finished reconstruction, I hope to save others from repeating the exact same compute-heavy experiments, wasting time, money, and electricity, and driving up power and GPU prices for everyone else.

- **If you are the original rights holder and lost your source code:** You are completely free to take this reconstruction and make it your own.
- **If you are the original rights holder and do not want this code hosted here:** Please contact me and I will gladly remove the reconstructed source code right away. If removed, I will replace it with a deterministic decompiler and script pipeline so that anyone who already owns an original binary can regenerate the code locally without needing an LLM—avoiding the wasted power, money, time, and hardware/energy cost of repeating the work.
