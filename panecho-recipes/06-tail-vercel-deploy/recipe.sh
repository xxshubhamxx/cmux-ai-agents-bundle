#!/bin/bash
set -euo pipefail
WS="${CMUX_WORKSPACE_ID:?inside cmux}"
SURF=$(cmux new-pane --workspace "$WS" --type terminal --direction right --focus false --json | jq -er '.surface_ref')
cmux set-status deploy "tailing" --icon "arrow.up.circle" --color "#3b82f6"
cmux send --surface "$SURF" "vercel logs --follow\n"
