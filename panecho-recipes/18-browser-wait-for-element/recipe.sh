#!/bin/bash
# Usage: ./recipe.sh https://example.com "a"
set -euo pipefail
URL="$1"; SEL="$2"
# Read .surface_ref by name. The JSON also contains source_surface_ref, which is
# the surface that had focus, not the new browser.
SURF=$(cmux --json browser open "$URL" | jq -er '.surface_ref')
cmux browser "$SURF" wait --selector "$SEL" --timeout-ms 15000
cmux browser "$SURF" snapshot --interactive
echo "Browser surface: $SURF"
# The element exists now, so you can click it with the same selector:
# cmux browser "$SURF" click "$SEL"
