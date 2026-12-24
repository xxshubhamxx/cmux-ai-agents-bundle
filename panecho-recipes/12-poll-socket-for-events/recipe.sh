#!/bin/bash
# Usage: ./recipe.sh surface:7 [lines] [interval-seconds]
# Polls a surface buffer over the control socket via the cmux CLI.
set -euo pipefail
SURF="${1:?missing surface ref}"
LINES="${2:-40}"
INTERVAL="${3:-2}"

# Run this in a Panecho terminal. In the default socket mode any other shell gets
# "Access denied - only processes started inside cmux can connect".
# The CLI finds the socket itself; set CMUX_SOCKET_PATH only to override it.
while true; do
  cmux read-screen --surface "$SURF" --scrollback --lines "$LINES"
  sleep "$INTERVAL"
done
