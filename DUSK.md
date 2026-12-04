# mbedTLS for Dusk

This branch (`dusk/v4.1.2`, tag `v4.1.2-dusk`) is the official mbedTLS 4.1.2 release, unchanged, plus `build.zig`, `build.zig.zon` and this file, so the Zig build system can fetch and build it as a package. Dusk uses it for TLS.

- Source: https://github.com/Mbed-TLS/mbedtls/releases/download/mbedtls-4.1.2/mbedtls-4.1.2.tar.bz2
- SHA-256 of that tarball: `392215e5e4846df04e2f4c4516079303bd73edde837d8f3e68fb4d4d7ddf0126`

Why not the upstream git tag: mbedTLS 4.x tags don't contain the generated source files, and `tf-psa-crypto` is a git submodule. The release tarball has both, but it's `.tar.bz2`, which Zig's package fetcher can't read. This branch holds the tarball's contents as a normal commit, so a GitHub tag archive (`.tar.gz`) works.

To upgrade:

1. Download the new release tarball and check its SHA-256 against the published `-sha256sum.txt`.
2. Start a new orphan branch `dusk/vX.Y.Z`, unpack the tarball into it, commit every file (`git add -f -A`: the release's `.gitignore` files ignore some of the generated sources).
3. Copy `build.zig`, `build.zig.zon` and this file from the previous branch, update the version, the checksum and the source file lists in `build.zig` (`zig build` for Linux, `-Dtarget=x86_64-windows`, `-Dtarget=aarch64-macos`).
4. Tag `vX.Y.Z-dusk`, push the branch and the tag, then update the URL and hash in Dusk's `build.zig.zon`.
