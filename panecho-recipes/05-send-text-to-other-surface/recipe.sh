#!/bin/bash
# Usage: ./recipe.sh surface:7 "npm run build"
# cmux send turns \n and \r into Enter and \t into Tab, also inside your command.
# It sends nothing and fails if an agent prompt there holds a draft or an open dialog.
set -euo pipefail
SURFACE="$1"; CMD="$2"
cmux send --surface "$SURFACE" "$CMD\n"
