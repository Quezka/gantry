#!/usr/bin/env bash
# Wraps the Rust Gantry binary (suite-rs crates/gantry) into the `gantry` .deb.
#   scripts/build_deb.sh <gantry binary> <version> <out dir>
# Same layout as the Python builds (/opt/gantry/Gantry + /usr/bin/gantry), so upgrades replace them in place and
# anything pointing at /opt/gantry/Gantry keeps working.
set -euo pipefail
bin=$1 version=$2 out=$3
here=$(cd "$(dirname "$0")/.." && pwd)
id=io.github.quezka.Gantry
arch=$(dpkg --print-architecture)
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
install -Dm755 "$bin" "$stage/opt/gantry/Gantry"
mkdir -p "$stage/usr/bin"
ln -s /opt/gantry/Gantry "$stage/usr/bin/gantry"
install -Dm644 "$here/packaging/$id.desktop" "$stage/usr/share/applications/$id.desktop"
install -Dm644 "$here/packaging/$id.metainfo.xml" "$stage/usr/share/metainfo/$id.metainfo.xml"
install -Dm644 "$here/packaging/$id.xml" "$stage/usr/share/mime/packages/$id.xml"
install -Dm644 "$here/gantry/assets/icon.svg" "$stage/usr/share/icons/hicolor/scalable/apps/$id.svg"
"$bin" --write-icon "$stage/icon.png"
install -Dm644 "$stage/icon.png" "$stage/usr/share/icons/hicolor/256x256/apps/$id.png"
rm "$stage/icon.png"
mkdir -p "$stage/usr/share/doc/gantry"
cat > "$stage/usr/share/doc/gantry/copyright" <<COPY
Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/
Upstream-Name: Gantry
Source: https://github.com/Quezka/gantry

Files: *
Copyright: $(date +%Y) Quezka <arsdom15@gmail.com>
License: GPL-3.0-or-later
 On Debian systems, the full text of the GNU General Public License version 3
 can be found in /usr/share/common-licenses/GPL-3.
COPY
size=$(du -sk "$stage/opt" "$stage/usr" | awk '{s+=$1} END {print s}')
mkdir -p "$stage/DEBIAN"
cat > "$stage/DEBIAN/control" <<CONTROL
Package: gantry
Version: $version
Architecture: $arch
Maintainer: Quezka <arsdom15@gmail.com>
Installed-Size: $size
Depends: libc6, libxkbcommon0, libwayland-client0, libvulkan1 | libegl1, libdbus-1-3
Section: office
Priority: optional
Homepage: https://github.com/Quezka/gantry
Description: Gantt charts that open GanttProject files
 Gantry plans projects as Gantt charts: tasks, dependencies,
 people and calendars. It opens and saves GanttProject (.gan) files.
 Charts export to PNG, SVG and PDF.
CONTROL
mkdir -p "$out"
dpkg-deb --root-owner-group -Zxz --build "$stage" "$out/gantry_${version}_${arch}.deb"
