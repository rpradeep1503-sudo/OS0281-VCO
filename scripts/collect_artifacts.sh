#!/usr/bin/env bash
# Copy the working files from the Linux design tree into this repository.
#
# Usage:
#   ./scripts/collect_artifacts.sh [SOURCE_DIR]
#
# Default source: ~/projects/vco
# Existing files are kept unless FORCE=1.

set -euo pipefail

SRC="${1:-$HOME/projects/vco}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FORCE="${FORCE:-0}"

if [ ! -d "$SRC" ]; then
  echo "error: source directory not found: $SRC" >&2
  echo "usage: $0 /path/to/vco" >&2
  exit 1
fi

copy() {
  local src="$1" dest="$2"
  [ -e "$src" ] || return 0
  mkdir -p "$dest"
  local base
  base="$(basename "$src")"
  if [ -e "$dest/$base" ] && [ "$FORCE" != "1" ]; then
    echo "skip (exists): $dest/$base"
    return 0
  fi
  cp -v "$src" "$dest/$base"
}

echo "== schematic / simulation =="
for f in vco.spice vco_core.cdl OS0281.cdl dfcl11.spice opad04.spice \
         vco_chk.spice vco_div.spice; do
  copy "$SRC/$f" "$ROOT/hardware/schematic"
done

for f in "$SRC"/vco*.log "$SRC"/vco*.csv "$SRC"/vco*.raw; do
  [ -e "$f" ] || continue
  copy "$f" "$ROOT/hardware/simulation"
done

echo "== layout =="
for f in "$SRC"/layout/vco_top.gds "$SRC"/layout/OS0281*.gds; do
  [ -e "$f" ] || continue
  copy "$f" "$ROOT/hardware/layout"
done

echo "== final gds =="
for f in "$SRC"/layout/OS0281_VCO_*_v*.gds; do
  [ -e "$f" ] || continue
  copy "$f" "$ROOT/gds"
done

echo "== reports =="
for f in "$SRC"/layout/*_drc.txt "$SRC"/layout/*_lvs.log \
         "$SRC"/layout/*.gds.md5 "$SRC"/layout/*.lyrdb \
         "$SRC"/layout/*_drc.log; do
  [ -e "$f" ] || continue
  copy "$f" "$ROOT/reports"
done

echo "== audit scripts =="
for f in verify.sh package_audit.rb custom_grid_audit.rb logo_overlap_check.rb \
         shift_marking.rb snap_custom_grid.rb pad_check.rb; do
  copy "$SRC/layout/$f" "$ROOT/scripts"
done

echo
echo "Done. Review with: git status"
echo "The final GDS belongs in gds/ and its checksum in reports/."
