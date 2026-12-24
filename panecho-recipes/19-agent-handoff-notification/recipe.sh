#!/bin/bash
# Usage: ./recipe.sh <executor-surface>
# The executor must be in this workspace; for another workspace pass its surface UUID.
set -euo pipefail
EXEC="$1"
# Send first: it fails if the executor's prompt holds a draft or an open dialog.
cmux send --surface "$EXEC" "Planner output is in /tmp/plan.md. Begin execution.\n"
cmux trigger-flash --surface "$EXEC"
cmux notify --surface "$EXEC" --title "Handoff" --body "Planner finished. Executor starts now."
