#!/usr/bin/env sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
DIST="$ROOT/dist"
OUT="$DIST/32k_sword_16392_infinite_durability.mcaddon"

mkdir -p "$DIST"
rm -f "$OUT"

cd "$ROOT"

if command -v zip >/dev/null 2>&1; then
  zip -r "$OUT" TwoPower256Sword_BP TwoPower256Sword_RP README.txt BUILD_AND_INSTALL.md >/dev/null
else
  echo "Error: zip command not found. Install zip, then rerun ./build.sh" >&2
  exit 1
fi

echo "Built: $OUT"
