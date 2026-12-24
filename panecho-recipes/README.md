# Panecho Recipes

23 copy-paste, self-contained snippets for the Panecho CLI + socket API. Panecho ships the **same `cmux` CLI** as upstream, so each recipe calls `cmux …` directly. Most recipes take arguments; see the example in each README. Recipes 03, 04, 06, 07, 11, 15, 16, 18 and 22 need `jq`; 07 and 16 need `gh`; 07 needs `claude`; 06 needs `vercel`. Each folder is one recipe with a short `README.md` and a runnable script — `recipe.sh` for most, `recipe.py` for the Python client (recipe 14).

Browse the list:

| #  | Recipe                                                      |
|----|-------------------------------------------------------------|
| 01 | [notify-on-build-fail](./01-notify-on-build-fail)           |
| 02 | [flash-on-test-pass](./02-flash-on-test-pass)               |
| 03 | [screenshot-browser-surface](./03-screenshot-browser-surface) |
| 04 | [spawn-helper-pane](./04-spawn-helper-pane)                 |
| 05 | [send-text-to-other-surface](./05-send-text-to-other-surface) |
| 06 | [tail-vercel-deploy](./06-tail-vercel-deploy)               |
| 07 | [three-agents-on-pr](./07-three-agents-on-pr)               |
| 08 | [progress-bar-from-script](./08-progress-bar-from-script)   |
| 09 | [sidebar-status-pill](./09-sidebar-status-pill)             |
| 10 | [open-markdown-with-watch](./10-open-markdown-with-watch)   |
| 11 | [browser-fill-and-submit](./11-browser-fill-and-submit)     |
| 12 | [poll-socket-for-events](./12-poll-socket-for-events)       |
| 13 | [detect-cmux-context](./13-detect-cmux-context)             |
| 14 | [python-rpc-client](./14-python-rpc-client)                 |
| 15 | [batch-rename-workspaces](./15-batch-rename-workspaces)     |
| 16 | [auto-flash-on-stale-pr](./16-auto-flash-on-stale-pr)       |
| 17 | [ssh-remote-workspace](./17-ssh-remote-workspace)           |
| 18 | [browser-wait-for-element](./18-browser-wait-for-element)   |
| 19 | [agent-handoff-notification](./19-agent-handoff-notification) |
| 20 | [restore-session-on-boot](./20-restore-session-on-boot)     |
| 21 | [observe-surface-readscreen](./21-observe-surface-readscreen) |
| 22 | [manage-workspaces](./22-manage-workspaces)                 |
| 23 | [sync-with-wait-for](./23-sync-with-wait-for)               |

## Running a recipe

```bash
cd 01-notify-on-build-fail
chmod +x recipe.sh
./recipe.sh npm run build
```

Run recipes in a Panecho terminal. In the default socket mode any other shell gets
`Access denied - only processes started inside cmux can connect`, even with a password.
To allow external shells, change **Settings > Automation > Socket Control Mode**.

Each recipe is independent and short. Read the recipe script (`recipe.sh`, or `recipe.py` for #14) before running.

> The recipes detect the env via `CMUX_WORKSPACE_ID` / `CMUX_SOCKET_PATH` — these keep the `CMUX_` prefix in Panecho for drop-in compatibility. Recipes that reach the network (e.g. browser, `vercel logs`) run as **user-initiated** actions and are not blocked by Panecho's privacy-mode egress guard. The guard blocks the app's own shared and default `URLSession` requests to hosts other than this Mac. It is a safety net, not a sandbox.

## Reading `--json` output

- `cmux … --json` prints the result object itself. There is no `.result` wrapper. Only raw socket replies have one.
- `workspace list`, `list-panes` and `list-pane-surfaces` items have `ref` and `id`: `.workspaces[].ref`, `.panes[].ref`, `.surfaces[].ref`. Other commands leave out UUIDs unless you add `--id-format both`.
- Commands that create something return the new handle: `new-pane` and `new-surface` give `.pane_ref` and `.surface_ref`, `browser open` gives `.surface_ref`, `workspace create` gives `.workspace_ref`. Use these instead of guessing the last item in a list.
- `CMUX_SURFACE_ID` and `CMUX_WORKSPACE_ID` are UUIDs. Compare them with `id` or `surface_ids`, not with refs such as `surface:7`.
- Use `jq -er` so the script stops when a field is missing.

## License

MIT.
