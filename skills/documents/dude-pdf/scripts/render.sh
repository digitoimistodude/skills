#!/usr/bin/env bash
# Print a Dude HTML document to PDF with headless Chrome.
set -euo pipefail

HTML="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
PDF="${2:-${HTML%.html}.pdf}"

for c in "${CHROME:-}" \
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  "/Applications/Chromium.app/Contents/MacOS/Chromium" \
  google-chrome google-chrome-stable chromium chromium-browser; do
  if [ -n "$c" ] && command -v "$c" >/dev/null 2>&1; then
    CHROME="$c"
    break
  fi
done

if [ -z "${CHROME:-}" ]; then
  echo "Chrome or Chromium not found. Set CHROME=/path/to/chrome." >&2
  exit 1
fi

"$CHROME" --headless --disable-gpu --no-sandbox --no-pdf-header-footer \
  --print-to-pdf="$PDF" "file://$HTML" 2>/dev/null

SECTIONS=$(grep -c '<section class="page' "$HTML" || true)
echo "Wrote $PDF ($SECTIONS sections)"
if command -v pdfinfo >/dev/null 2>&1; then
  PAGES=$(pdfinfo "$PDF" | awk '/^Pages:/ {print $2}')
  echo "PDF pages: $PAGES"
  if [ "$PAGES" != "$SECTIONS" ]; then
    echo "Page count differs from section count: a page has spilled over." >&2
  fi
fi
