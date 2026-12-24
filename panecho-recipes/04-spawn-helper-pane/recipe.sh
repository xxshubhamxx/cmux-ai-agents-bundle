#!/bin/bash
set -euo pipefail
WS="${CMUX_WORKSPACE_ID:?run inside cmux}"
# CMUX_SURFACE_ID is a UUID, so compare it with surface_ids, not surface_refs.
# Skip Dock panes (dock_scope).
HELPER=$(cmux list-panes --workspace "$WS" --json \
  | jq -c --arg me "$CMUX_SURFACE_ID" '[.panes[] | select(.dock_scope == null) | select(.surface_ids | index($me) | not)][0] // empty | {pane_ref: .ref, surface_ref: .selected_surface_ref}')
if [ -z "$HELPER" ]; then
  HELPER=$(cmux new-pane --workspace "$WS" --type terminal --direction right --focus false --json)
fi
echo "$HELPER" | jq -er '"Helper pane: \(.pane_ref), surface: \(.surface_ref)"'
