#!/bin/bash
# Usage: ./recipe.sh <pr-url>
set -euo pipefail
WS="${CMUX_WORKSPACE_ID:?inside cmux}"
PR="$1"
gh pr diff "$PR" > /tmp/cmux-pr.diff
# new-pane already contains one terminal, so add only two more tabs.
NEW=$(cmux new-pane --workspace "$WS" --type terminal --direction right --focus false --json)
PANE=$(echo "$NEW" | jq -er '.pane_ref')
CODE=$(echo "$NEW" | jq -er '.surface_ref')
SECURITY=$(cmux new-surface --workspace "$WS" --pane "$PANE" --type terminal --focus false --json | jq -er '.surface_ref')
TESTS=$(cmux new-surface --workspace "$WS" --pane "$PANE" --type terminal --focus false --json | jq -er '.surface_ref')
cmux send --surface "$CODE" "claude 'Review /tmp/cmux-pr.diff for correctness'\n"
cmux send --surface "$SECURITY" "claude 'Audit /tmp/cmux-pr.diff for security'\n"
cmux send --surface "$TESTS" "claude 'Score test coverage of /tmp/cmux-pr.diff'\n"
cmux notify --title "PR Review" --body "3 agents reviewing $PR"
