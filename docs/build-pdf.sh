#!/bin/bash
# Rebuilds the PDF user guide from user-guide.html with headless Chrome.
# Set CHROME to your Chrome binary if it isn't in the macOS default location.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
"$CHROME" --headless --disable-gpu --no-pdf-header-footer \
    --print-to-pdf="$HERE/Launchkey-Seq-User-Guide.pdf" "file://$HERE/user-guide.html"
