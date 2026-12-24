#!/bin/bash
# Usage:
#   ./recipe.sh wait   <name> [timeout-seconds]   # block until the token fires
#   ./recipe.sh signal <name>                     # release the waiter on <name>
set -euo pipefail
MODE="${1:?missing mode: wait|signal}"
NAME="${2:?missing token name}"
TIMEOUT="${3:-30}"

# Run both sides in Panecho terminals. Panecho must be running, because the CLI
# connects to its socket before it waits or signals.

case "$MODE" in
  wait)
    # Blocks until another process signals NAME, or TIMEOUT seconds elapse.
    if cmux wait-for "$NAME" --timeout "$TIMEOUT"; then
      echo "token '$NAME' fired — proceeding"
    else
      echo "no signal received on '$NAME' (limit ${TIMEOUT}s); see the cmux error above" >&2
      exit 1
    fi
    ;;
  signal)
    # Signals on one name do not add up. Give each waiter its own name.
    # A signal sent before the wait is kept and releases the next wait on NAME.
    cmux wait-for -S "$NAME"
    echo "signaled '$NAME'"
    ;;
  *)
    echo "unknown mode: $MODE (use wait|signal)" >&2
    exit 2
    ;;
esac
