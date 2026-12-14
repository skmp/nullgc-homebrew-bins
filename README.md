# nullgc-homebrew-bins

GameCube homebrew DOLs that [nullGC](https://github.com/skmp/nullGC) uses as test inputs. nullGC has this repo as a submodule at `hw-tests/homebrew/bins` and runs each DOL in ctest (`hb_*`).

Both programs are GPLv2. Each directory has the DOL as released upstream (unmodified), the license text and the corresponding source. See [SOURCES.md](SOURCES.md) for where every file comes from and its sha256.

| Dir | Program | Version | License |
|---|---|---|---|
| `240p/` | 240p Test Suite (GameCube), Artemio Urbina | GC GX 1.10b | GPLv2 or later |
| `swiss/` | Swiss, emukidid and contributors | v0.7.0 (r2174) | GPLv2 |

Layout per directory:
- `*.dol`: the binary, byte for byte as upstream released it
- `COPYING`: the GPLv2 text from the upstream repo
- `source/`: source archives for that exact version
- `swiss/Licenses/`: the licenses of the libraries Swiss links, copied from its release tarball
