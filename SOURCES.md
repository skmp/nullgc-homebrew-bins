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

## Built 3D demos: how

All of `grrlib/` and `opengx/` come out of one script, `build/build.sh <workdir>`. It clones the two upstream repos at the commits below and builds them in

- docker image `devkitpro/devkitppc@sha256:04bab308c032848c1ca5a09c02b4aaa4d505efd7996aab05b9a4eb15231b2868` (pulled as `devkitpro/devkitppc:latest` on 2026-12-15): devkitPPC r51-1 (gcc 16.2.0, binutils 2.47, newlib 4.6.0.20260123), libogc 3.2.1-1, libfat-ogc 2.1.0-4, gamecube-sdl2 2.28.5-17, gamecube-glu 9.0.3-1, gamecube-opengx 0.17.0-2, ppc-glm 1.0.2-1, ppc-libpng 1.6.55-1, ppc-zlib 1.3.1-1, ppc-freetype 2.14.1-1, ppc-libjpeg-turbo 3.1.4.1-1, ppc-bzip2 1.0.8-2, ppc-brotli 1.2.0-1

The build is reproducible: two clean runs gave the same sha256 for every DOL. The DOLs are not modified after the build. Each program's `LICENSE` says what it is built from and has the license texts of everything linked into it (taken from the libraries' repos at the used version or from the image's `licenses/` dirs).

## devkitPro gamecube-examples (not shipped)

[devkitPro/gamecube-examples](https://github.com/devkitPro/gamecube-examples) (`graphics/gx`: NeHe lessons, acube, texturetest, triangle) was considered and is not shipped: that repo states no license (no license file, no README, no license headers; devkitPro's package says `custom` with no text). nullGC's own hw-tests cover display lists (`gx_vtx_fmt`) and the opengx demos draw from indexed arrays.

## GRRLIB GameCube examples (`grrlib/`)

[GRRLIB/GRRLIB](https://github.com/GRRLIB/GRRLIB) tag v4.6.1, commit [8feae89](https://github.com/GRRLIB/GRRLIB/tree/8feae891610ccd08ea2d2cb5d987fc74c47ad57c). MIT (`LICENCE.md`). `libpngu` and `libgrrlib` are built from the same tree with `PLATFORM=cube`, then each `examples/gamecube/<name>` with its `Makefile`. The DOLs link libogc, libfat, libpng, zlib, FreeType (under the FTL), libjpeg-turbo, bzip2 and brotli (from the link maps); their license texts and the FTL / IJG credit lines are in each `LICENSE`.

| File | Built from | sha256 |
|---|---|---|
| `grrlib/3D_CubedTileDemo/3D_CubedTileDemo.dol` | `examples/gamecube/3D_CubedTileDemo` | `96eafaed7061d6831f2095eab2a753e5dc6a938c2343f9d826039ff2f75acb99` |
| `grrlib/3D_Light1/3D_Light1.dol` | `examples/gamecube/3D_Light1` | `78c1e4bdc87c6859bc724e0992691f1a56f25e035a73e134edcdf855de9d9945` |
| `grrlib/3D_Light2/3D_Light2.dol` | `examples/gamecube/3D_Light2` | `9ae2a526d67cc6cdfe4c8ae9ab281a61b4b79e1f97c382272d882c0d309e191a` |
| `grrlib/3D_Light3/3D_Light3.dol` | `examples/gamecube/3D_Light3` | `f67b7a5f609d7411f12548e290f63fffeb12ccdb3027b93eb78b6b0346f22d42` |
| `grrlib/3D_Light4/3D_Light4.dol` | `examples/gamecube/3D_Light4` | `d86cca85564be7b7e16a0cca53689dec4113063c97e61f75844f3d20095ef40b` |
| `grrlib/3D_sample1/3D_sample1.dol` | `examples/gamecube/3D_sample1` | `337164db5f98c0c725d58117ba5903135ab906336329dfd37006b3c075f5821d` |
| `grrlib/3D_sample2/3D_sample2.dol` | `examples/gamecube/3D_sample2` | `54ae81f00e679de5ac30d16ff5df64e5ead4e0a0eec9e8cab6c639d47756af51` |
| `grrlib/3D_sample3/3D_sample3.dol` | `examples/gamecube/3D_sample3` | `01e9ce2712fa0693227a44987145df08bbbe160b72078a761cb04e2e9ab35939` |
| `grrlib/3D_sample4/3D_sample4.dol` | `examples/gamecube/3D_sample4` | `264088118fa5f7a5373a63fca2e2380b927d37aa37f3ae44589f960f34d39e54` |
| `grrlib/3D_sample5/3D_sample5.dol` | `examples/gamecube/3D_sample5` | `e800ac6c0e38f17672a8e022d5f30287b761b357ec81de1a7a78641254b85708` |
| `grrlib/unlimited3d/unlimited3d.dol` | `examples/gamecube/unlimited3d` | `4f8dbb2af3d7b02004aad62f20b81cf861fb9d22719c007280d78de34f5d490d` |
| `grrlib/source/GRRLIB-4.6.1-gamecube.tar.gz` | `git archive` of v4.6.1: `GRRLIB/` (library), `examples/gamecube`, `examples/Makefile`, `LICENCE.md`, `README.md`, `CHANGELOG.md` | `43538beb3bd25b5bf28b47a41b6cded4f3efaa0472e6cf4a28c25499e8b5dca7` |

## opengx examples (`opengx/`)

[devkitPro/opengx](https://github.com/devkitPro/opengx) tag v0.17.0, commit [8977b4c](https://github.com/devkitPro/opengx/tree/8977b4c7b848fd3944edfd98cefe9eed8bf9772a) (the version of the image's `gamecube-opengx` package). Configured with the image's GameCube cmake toolchain and `-DBUILD_EXAMPLES=ON`, so libopengx is built from the same tree; ELF to DOL with the image's `elf2dol`. opengx is BSD-3-clause (header of `src/gc_gl.c`; the repo has no license file); `gl2gears.c` is Brian Paul's MIT-licensed gears; `fbo.c`, `cube_tex.cpp` and `examples/common` are BSD-3-clause (Alberto Mardegan). They link SDL2 (zlib), GLU (SGI Free B), libpng, zlib, glm (MIT), libogc and libfat.

| File | Built from | sha256 |
|---|---|---|
| `opengx/gl2gears/gl2gears.dol` | `examples/sdl2/opengl20/gl2gears.c` | `d0c046ad578eb4f54583c2930f529bacbfd514beddee9e44d8d501a53c16174d` |
| `opengx/fbo/fbo.dol` | `examples/sdl2/opengl30/fbo.c` | `0540a56ea8522019fd15659959a9752405d848a4f96bb5c3e01f993d456fb41a` |
| `opengx/cube_tex/cube_tex.dol` | `examples/sdl2/opengl20/cube_tex.cpp + examples/common` | `963432b660014f61a66874c92362eae4f1b7a4cf3393f96809639d9d39481a66` |
| `opengx/source/opengx-0.17.0.tar.gz` | `git archive` of v0.17.0 (whole tree) | `57344c6d2d7bdb448310182dc75d31ec1cf8655fec282166cebe52b083628fc2` |

## GPL compliance: partial

(This is about `240p/` and `swiss/` only; nothing in `grrlib/` or `opengx/` is GPL.)

The DOLs are unmodified upstream builds. This repo has the sources of the programs themselves, but not of every library linked into them, so it does not hold the complete corresponding source of either DOL:

- `swiss_r2174.dol` statically links libmad (GPLv2), libsmb2, libiconv and libpsoarchive (LGPL-2.1), and uchardet (MPL-1.1), along with libogc2 and the other portlibs listed above. None of their sources are here, and upstream does not record which versions went into the build.
- `240pSuite-1.10b.dol` links libogc and zlib. Their sources are not here either, and the libogc release is unknown.

The exact library versions would have to come from the upstream authors (emukidid/extremscorner for Swiss, Artemio Urbina for 240p). Until then, take those sources from the upstream projects.
