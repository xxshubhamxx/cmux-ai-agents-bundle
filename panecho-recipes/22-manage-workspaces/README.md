# Manage workspaces from a script

List workspaces, create one if a named workspace is missing, and rename it —
the building blocks an agent needs to carve out its own workspace before
spawning work into it. Uses the canonical `cmux workspace` noun:
`workspace list`, `workspace create` (= legacy `new-workspace`), and
`workspace rename <ws> --title <new>`.

## Run

```bash
chmod +x recipe.sh
./recipe.sh "Agent Build" ~/projects/myapp
```

See [`recipe.sh`](./recipe.sh) for the full script.

Run this in a Panecho terminal. In the default socket mode any other shell gets
`Access denied - only processes started inside cmux can connect`, even with a password.
To allow external shells, change **Settings > Automation > Socket Control Mode**.
The CLI finds the socket itself; set `CMUX_SOCKET_PATH` only to override it.
`workspace list` covers one window, so the script does not see workspaces in other windows.

`workspace list` is the canonical form of the legacy `list-workspaces` alias,
and `workspace rename` replaces `rename-workspace` — the legacy verbs keep
working but print a deprecation hint on each call. Set `CMUX_QUIET=1` to silence it.
