#!/bin/bash
# Rebuilds the 3D homebrew DOLs of this repo from source in a pinned devkitPPC image.
# usage: build/build.sh <workdir> [outdir]
# needs git + docker. outdir defaults to <workdir>/out. The DOLs it writes
# should match the ones in this repo byte for byte (sha256 list printed at the end).
set -euo pipefail

IMAGE=devkitpro/devkitppc@sha256:04bab308c032848c1ca5a09c02b4aaa4d505efd7996aab05b9a4eb15231b2868
GRRLIB_URL=https://github.com/GRRLIB/GRRLIB.git
GRRLIB_REV=8feae891610ccd08ea2d2cb5d987fc74c47ad57c # v4.6.1
OPENGX_URL=https://github.com/devkitPro/opengx.git
OPENGX_REV=8977b4c7b848fd3944edfd98cefe9eed8bf9772a # v0.17.0, same as the image's gamecube-opengx 0.17.0-2

W=$(realpath -m "$1")
O=$(realpath -m "${2:-$W/out}")
mkdir -p "$W" "$O"

fetch() { # dir url rev
	if [ ! -d "$W/$1/.git" ]; then git clone -q "$2" "$W/$1"; fi
	git -C "$W/$1" fetch -q origin "$3" 2>/dev/null || git -C "$W/$1" fetch -q origin
	git -C "$W/$1" checkout -q --detach "$3"
	git -C "$W/$1" clean -qfdx
}
fetch GRRLIB $GRRLIB_URL $GRRLIB_REV
fetch opengx $OPENGX_URL $OPENGX_REV

docker run --rm -v "$W:/w" -v "$O:/out" -e HOST_UID=$(id -u) -e HOST_GID=$(id -g) $IMAGE bash -ec '
	trap "chown -R \$HOST_UID:\$HOST_GID /w /out" EXIT
	make -s -C /w/GRRLIB/GRRLIB/lib/pngu PLATFORM=cube clean all install
	make -s -C /w/GRRLIB/GRRLIB/GRRLIB PLATFORM=cube clean all install
	for d in 3D_CubedTileDemo 3D_Light1 3D_Light2 3D_Light3 3D_Light4 \
		3D_sample1 3D_sample2 3D_sample3 3D_sample4 3D_sample5 unlimited3d; do
		make -s -C /w/GRRLIB/examples/gamecube/$d
		cp /w/GRRLIB/examples/gamecube/$d/$d.dol /out/grrlib-$d.dol
	done

	B=/w/opengx-examples-build
	rm -rf $B
	/opt/devkitpro/portlibs/gamecube/bin/powerpc-eabi-cmake -S /w/opengx -B $B -DCMAKE_BUILD_TYPE=Release -DBUILD_EXAMPLES=ON
	cmake --build $B -j8
	for e in gl2gears fbo cube_tex; do
		f=$(find $B -name $e.elf | head -1)
		elf2dol $f /out/opengx-$e.dol
	done
'
cd "$O" && sha256sum *.dol
