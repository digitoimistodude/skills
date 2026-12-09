#!/usr/bin/env bash
# Download Dude's public brand kit into a folder.
set -euo pipefail

BASE="https://docgen.dude.fi/brand"
DIR="${1:-./dude-doc}"
mkdir -p "$DIR/icons"

curl -fsSL "$BASE/manifest.json" -o "$DIR/manifest.json"
for f in $(grep -o '"[^"]*\.[a-z]*"' "$DIR/manifest.json" | tr -d '"'); do
  curl -fsSL "$BASE/$f" -o "$DIR/$f"
done

echo "Brand kit in $DIR"
