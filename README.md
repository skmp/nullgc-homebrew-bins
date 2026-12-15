# nullgc-homebrew-bins

GameCube homebrew DOLs that [nullGC](https://github.com/skmp/nullGC) uses as test inputs. nullGC has this repo as a submodule at `hw-tests/homebrew/bins` and runs each DOL in ctest (`hb_*`).

`240p/` and `swiss/` are GPLv2 upstream release DOLs (unmodified), with the license text and the corresponding source. The 3D demos under `grrlib/` and `opengx/` are built here from pinned upstream source with a pinned devkitPPC docker image (`build/build.sh`); each has its own directory with the DOL and a `LICENSE` holding the program's and every linked library's license text, and the group's `source/` has the source archive. See [SOURCES.md](SOURCES.md) for where every file comes from and its sha256.

| Dir | Program | Version | License |
|---|---|---|---|
| `240p/` | 240p Test Suite (GameCube), Artemio Urbina | GC GX 1.10b | GPLv2 or later |
| `swiss/` | Swiss, emukidid and contributors | v0.7.0 (r2174) | GPLv2 |
| `grrlib/3D_Light1/` | GRRLIB GameCube example: white torus, ambient + two orbiting coloured point lights (hold A/B) | v4.6.1 | MIT |
| `grrlib/3D_Light2/` | GRRLIB GameCube example: 8 spheres + translucent cube under 5 coloured point lights | v4.6.1 | MIT |
| `grrlib/3D_Light3/` | GRRLIB GameCube example: 6 cones around a cube, specular light, A/B change shininess | v4.6.1 | MIT |
| `grrlib/3D_Light4/` | GRRLIB GameCube example: tessellated panel under two moving coloured spot lights | v4.6.1 | MIT |
| `grrlib/3D_sample1/` | GRRLIB GameCube example: rotating vertex-coloured cube | v4.6.1 | MIT |
| `grrlib/3D_sample2/` | GRRLIB GameCube example: rotating textured cube (photo texture) | v4.6.1 | MIT |
| `grrlib/3D_sample3/` | GRRLIB GameCube example: textured cube copied from the EFB to a texture, drawn back as a sine-wave per line | v4.6.1 | MIT |
| `grrlib/3D_sample4/` | GRRLIB GameCube example: rotating mesh of the GRRLIB logo | v4.6.1 | MIT |
| `grrlib/3D_sample5/` | GRRLIB GameCube example: ring of diffuse-lit white cubes | v4.6.1 | MIT |
| `grrlib/3D_CubedTileDemo/` | GRRLIB GameCube example: 2D tile map scene copied from the EFB to a texture and mapped on a spinning cube | v4.6.1 | MIT |
| `grrlib/unlimited3d/` | GRRLIB GameCube example: textured cube trail through EFB-copy feedback, after a 2D intro | v4.6.1 | MIT |
| `opengx/gl2gears/` | opengx example (SDL2 + OpenGL): three lit rotating gears | v0.17.0 | MIT (gears) + BSD-3 (opengx) |
| `opengx/fbo/` | opengx example: triangle rendered to an FBO texture, texture on a rotating quad | v0.17.0 | BSD-3 |
| `opengx/cube_tex/` | opengx example: rotating textured cube | v0.17.0 | BSD-3 |

Layout per directory (`240p/`, `swiss/`):
- `*.dol`: the binary, byte for byte as upstream released it
- `COPYING`: the GPLv2 text from the upstream repo
- `source/`: source archives for that exact version
- `swiss/Licenses/`: the licenses of the libraries Swiss links, copied from its release tarball

Layout of the built ones (`grrlib/`, `opengx/`):
- `<group>/<program>/<program>.dol`: as `build/build.sh` writes it (the build is reproducible: same sha256 on every run)
- `<group>/<program>/LICENSE`: what the DOL is built from and the license texts of the program and every library linked into it
- `<group>/source/`: `git archive` of the upstream source at the pinned commit
