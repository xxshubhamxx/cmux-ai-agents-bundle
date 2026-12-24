#!/bin/bash
# Flash each workspace whose linked PR has comments.
# Link a PR first: run `cmux pr <number|url>` in that workspace.
set -euo pipefail
cmux workspace list --json | jq -r '.workspaces[].ref' | while read -r REF; do
  # sidebar-state prints plain text: "pr=#123 open https://github.com/..." or "pr=none".
  PR=$(cmux sidebar-state --workspace "$REF" | awk '/^pr=#/ {print $3}')
  [ -z "$PR" ] && continue
  COMMENTS=$(gh pr view "$PR" --json comments -q '.comments | length' 2>/dev/null || echo 0)
  if [ "$COMMENTS" -gt 0 ]; then
    cmux trigger-flash --workspace "$REF"
    # The flash shows only in the visible workspace, so also leave a pill in the sidebar.
    cmux set-status pr-comments "$COMMENTS comments" --workspace "$REF" --color "#f59e0b"
  fi
done
