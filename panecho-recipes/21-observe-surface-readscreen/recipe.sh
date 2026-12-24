#!/bin/bash
# Usage: ./recipe.sh <surface-ref> [pattern] [lines] [interval-seconds]
# Read-only watch of ANOTHER surface; fires when [pattern] appears. The target
# never sees keystrokes or loses focus — read-screen only reads its buffer.
set -euo pipefail
SURF="${1:?missing surface ref, e.g. surface:2}"
PATTERN="${2:-}"
LINES="${3:-200}"
INTERVAL="${4:-2}"

# Run this in a Panecho terminal. In the default socket mode any other shell gets
# "Access denied - only processes started inside cmux can connect".
# The CLI finds the socket itself; set CMUX_SOCKET_PATH only to override it.

# read-screen and the tmux-compat capture-pane are interchangeable here:
#   cmux capture-pane --surface "$SURF" --scrollback --lines "$LINES"
while true; do
  SNAP=$(cmux read-screen --surface "$SURF" --scrollback --lines "$LINES")
  if [ -n "$PATTERN" ]; then
    if echo "$SNAP" | grep -E -- "$PATTERN" >/dev/null 2>&1; then
      HIT=$(echo "$SNAP" | grep -E -- "$PATTERN" | tail -n 1)
      cmux notify --title "Match on $SURF" --body "$HIT"
      exit 0
    fi
  else
    echo "$SNAP"
  fi
  sleep "$INTERVAL"
done
