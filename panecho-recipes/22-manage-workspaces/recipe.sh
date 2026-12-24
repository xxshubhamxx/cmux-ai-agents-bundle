#!/bin/bash
# Usage: ./recipe.sh <name> [cwd]
# Find-or-create a named workspace, then (re)name it. Prints its ref.
# Run this in a Panecho terminal. In the default socket mode any other shell gets
# "Access denied - only processes started inside cmux can connect".
set -euo pipefail
NAME="${1:?missing workspace name}"
CWD="${2:-$PWD}"

# workspace list covers one window (yours); match by title.
REF=$(cmux workspace list --json \
  | jq -r --arg n "$NAME" '[.workspaces[] | select(.title == $n)][0].ref // empty')

if [ -z "$REF" ]; then
  # workspace create == legacy new-workspace
  REF=$(cmux workspace create --name "$NAME" --cwd "$CWD" --json | jq -er '.workspace_ref')
  echo "created $REF ($NAME)"
else
  # workspace rename == legacy rename-workspace
  cmux workspace rename "$REF" --title "$NAME"
  echo "reused $REF, ensured name=$NAME"
fi

echo "$REF"
