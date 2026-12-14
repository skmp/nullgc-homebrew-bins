# Sources

## 240p Test Suite, GC GX Ver. 1.10b

| File | Upstream | sha256 |
|---|---|---|
| `240p/240pSuite-1.10b.dol` | `GameCube-240pSuite-1.10b.dol` from [GameCube-240pSuite-1.10b.zip](https://downloads.sourceforge.net/project/testsuite240p/OldFiles/Gamecube/GameCube-240pSuite-1.10b.zip) (SourceForge, testsuite240p) | `727d5b114c97629ec40e0dd957209eab42e183bf17d27e74fc503fcb606b2e93` |
| (the zip) | as above | `ad308ddd7abb57d58d0ebe46b9ad229cae5c238aad858d79bab95b6136a1ddd9` |
| `240p/source/240pTestSuite-574873c-Wii.tar.xz` | `git archive` of [ArtemioUrbina/240pTestSuite](https://github.com/ArtemioUrbina/240pTestSuite) at [574873c](https://github.com/ArtemioUrbina/240pTestSuite/tree/574873c65532552c425bc119b5249e4b433711da/240psuite/Wii), `240psuite/Wii` + `README.md` | `9b0b0235050cfafbcd714c585bcba37205acb23d928feb3e20c6b264810e9d7c` |
| `240p/COPYING` | `LICENSE` of the same repo (master) | |

The upstream repo has no tags. How 574873c was picked:
- The DOL says `GC GX Ver. 1.10b` and `10/06/2016` (`VERSION_NUMBER` / `VERSION_DATE` in `source/menu.h`). The zip entries are dated 2018-11-07.
- `menu.h` got those values in a303e69 (2016-06-10). The next change to anything under `240psuite/Wii` is 1164de6 (2019-10-21), which bumps it to 1.11b.
- Between them the only Wii change is 574873c (2016-06-18), which deletes an unused texture (`textures/color24.png`). So 574873c is the Wii tree that every 1.10b build, including the 2018 one, was built from.

Left out of the archive: `240pSuite/homebrew_disc/` (third-party Windows tools for making the ISO: mkisofs, cygwin1.dll, dollz3 and others, not used for the DOL) and `tools/cfile.exe` (a Windows build of `tools/cfile.c`, which is included).

The source files say GPLv2 or later. At 574873c the repo had no license file; the `README.md` says "This is free software, with full source code available under the GPL". The GPLv2 `LICENSE` was added later; `COPYING` is that file.

It links libogc and zlib (inflate 1.2.5). Their sources are not here; upstream doesn't record which libogc release was used.

## Swiss v0.7.0 (r2174)

| File | Upstream | sha256 |
|---|---|---|
| `swiss/swiss_r2174.dol` | `swiss_r2174/DOL/swiss_r2174.dol` from [swiss_r2174.tar.xz](https://github.com/emukidid/swiss-gc/releases/download/v0.7.0/swiss_r2174.tar.xz) (GitHub release v0.7.0) | `cfcce5983833c0dc0d0a366e396d041170918accf6f22ad3325d40e138b484d8` (also in the release's `swiss_r2174.sha256`) |
| (the release tarball) | as above | `834b72a3cd681d5a68e0363144872ff38b19c3ac9bbbdfddd96966b956eb0a63` |
| `swiss/source/swiss-gc-0.7.0.tar.gz` | [GitHub source archive of tag v0.7.0](https://github.com/emukidid/swiss-gc/archive/refs/tags/v0.7.0.tar.gz) (commit 92e63a8f71fc73c3ace17d020ce2790265129958) | `d7e12f0cf85c72635ff9f3d17787d0cb4e1d50011713b81c1534d6ea19aee02b` |
| `swiss/source/littlefs-6cb4e86540eca0d9ba62500a298385c9d863c8be.tar.gz` | [littlefs-project/littlefs](https://github.com/littlefs-project/littlefs) at 6cb4e86, the `cube/swiss/source/littlefs` submodule at v0.7.0 (GitHub's tag archive leaves submodules out) | `4803faf6db6c60093558a315a10c50926d2cfa5668a3f03fa2523fd09b10b747` |
| `swiss/COPYING` | `LICENSE` in the v0.7.0 source (GPLv2) | |
| `swiss/Licenses/` | `swiss_r2174/Licenses/` from the release tarball | |

Swiss is built in the `ghcr.io/extremscorner/libogc2:latest` container (its `.github/workflows/continuous-integration-workflow.yml`) and links libogc2 and devkitPro/extremscorner portlibs: libdvm, libpsoarchive, libdeflate, libiconv, libmad, libsmb2, uchardet, xxhash, zlib-ng. Their sources are not here. The release pins no versions for them; the licenses are in `swiss/Licenses/`.

## GPL compliance: partial

The DOLs are unmodified upstream builds. This repo has the sources of the programs themselves, but not of every library linked into them, so it does not hold the complete corresponding source of either DOL:

- `swiss_r2174.dol` statically links libmad (GPLv2), libsmb2, libiconv and libpsoarchive (LGPL-2.1), and uchardet (MPL-1.1), along with libogc2 and the other portlibs listed above. None of their sources are here, and upstream does not record which versions went into the build.
- `240pSuite-1.10b.dol` links libogc and zlib. Their sources are not here either, and the libogc release is unknown.

The exact library versions would have to come from the upstream authors (emukidid/extremscorner for Swiss, Artemio Urbina for 240p). Until then, take those sources from the upstream projects.
