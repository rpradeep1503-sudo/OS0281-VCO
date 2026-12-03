#!/usr/bin/env bash
# Build the release folder and regenerate checksums.
# Usage: ./scripts/make_release.sh [GDS]

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

GDS="${1:-gds/OS0281_VCO_03122026_v0.gds}"
DRC="${DRC:-reports/OS0281_VCO_03122026_v0_drc.txt}"

[ -f "$GDS" ] || { echo "error: GDS not found: $GDS" >&2; exit 1; }
[ -f "$DRC" ] || { echo "error: DRC report not found: $DRC" >&2; exit 1; }

grep -qiE "0 +violations|PASS" "$DRC" || {
  echo "error: DRC report does not show a clean pass: $DRC" >&2
  exit 1
}

mkdir -p release
md5sum "$GDS" > "$GDS.md5"
cp "$GDS" "$GDS.md5" "$DRC" release/

echo "== release =="
ls -l release
echo
cat "$GDS.md5"
echo
echo "Upload the GDS, DRC report, MD5 and the signed form via echiphub."
