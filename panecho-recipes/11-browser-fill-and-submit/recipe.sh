#!/bin/bash
# Usage: ./recipe.sh https://example.com/contact "Jane" "jane@example.com"   (use your own form URL)
# Run this in a Panecho terminal. In the default socket mode any other shell gets
# "Access denied - only processes started inside cmux can connect".
set -euo pipefail
URL="$1"; NAME="$2"; EMAIL="$3"
# browser open creates a split in the caller's workspace and prints JSON with --json.
SURF=$(cmux --json browser open "$URL" | jq -er '.surface_ref')
cmux browser "$SURF" wait --load-state complete --timeout-ms 15000
cmux browser "$SURF" snapshot --interactive
# Use CSS selectors here. Refs such as e12 change on every snapshot, so a script cannot save them.
cmux browser "$SURF" fill 'input[name="name"]' "$NAME"
cmux browser "$SURF" fill 'input[name="email"]' "$EMAIL"
cmux browser "$SURF" click 'button[type="submit"]'
cmux browser "$SURF" wait --text "Thanks" --timeout-ms 10000
cmux browser "$SURF" snapshot --interactive
