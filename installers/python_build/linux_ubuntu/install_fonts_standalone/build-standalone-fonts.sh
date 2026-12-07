#!/bin/sh
set -eu
PB=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
ROOT=$(CDPATH= cd -- "$PB/../.." && pwd)
VERSION=$(cat "$PB/VERSION")
OUT="$PB/linux_ubuntu/install_fonts_standalone"
PKGROOT=$(mktemp -d)
trap 'rm -rf "$PKGROOT"' EXIT HUP INT TERM
mkdir -p "$PKGROOT/DEBIAN" "$PKGROOT/usr/share/fonts/tardisha"
cp -a "$ROOT"/fonts/runtime/. "$PKGROOT/usr/share/fonts/tardisha/"
chmod 755 "$PKGROOT/usr/share/fonts/tardisha"
find "$PKGROOT/usr/share/fonts/tardisha" -maxdepth 1 -type f -exec chmod 644 {} +
cat > "$PKGROOT/DEBIAN/control" <<CONTROL
Package: grimchain-fonts
Version: ${VERSION}-1
Section: fonts
Priority: optional
Architecture: all
Depends: fontconfig
Maintainer: Magus Jamye Reficul Ahnend <witchofalways@gmail.com>
Description: GrimChain standalone font corpus
  The complete GrimChain runtime font corpus, independently installable from TardiSHA.
CONTROL
cat > "$PKGROOT/DEBIAN/postinst" <<'POST'
#!/bin/sh
set -e
fc-cache -f -v >/dev/null 2>&1 || true
exit 0
POST
chmod 755 "$PKGROOT/DEBIAN/postinst"
cat > "$PKGROOT/DEBIAN/postrm" <<'POST'
#!/bin/sh
set -e
fc-cache -f -v >/dev/null 2>&1 || true
exit 0
POST
chmod 755 "$PKGROOT/DEBIAN/postrm"
OUTFILE="$OUT/grimchain-fonts_${VERSION}-1_all.deb"
rm -f "$OUTFILE"
dpkg-deb --root-owner-group --build "$PKGROOT" "$OUTFILE"
printf '%s
' "$OUTFILE"
