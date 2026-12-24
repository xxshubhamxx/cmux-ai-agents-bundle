#!/bin/bash
set -euo pipefail
: "${1:?usage: ./recipe.sh <command> [args...]}"
if "$@"; then
  cmux trigger-flash
  cmux set-status tests "PASS" --color "#10b981"
else
  cmux set-status tests "FAIL" --color "#ef4444"
  cmux notify --title "Tests failed" --body "Check the surface"
  exit 1
fi
