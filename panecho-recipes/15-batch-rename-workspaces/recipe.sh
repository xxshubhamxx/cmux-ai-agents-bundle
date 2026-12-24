#!/bin/bash
# Skips workspaces that already have a custom name, so names you chose stay.
set -euo pipefail
cmux workspace list --json | jq -c '.workspaces[] | select(.has_custom_title | not)' | while read -r ws; do
  REF=$(echo "$ws" | jq -r '.ref')
  CWD=$(echo "$ws" | jq -r '.current_directory // ""')
  [ -z "$CWD" ] && continue
  NAME=$(basename "$CWD")
  cmux workspace rename "$REF" --title "$NAME"
  echo "$REF -> $NAME"
done
