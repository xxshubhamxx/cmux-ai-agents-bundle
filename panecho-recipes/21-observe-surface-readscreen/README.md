# Observe another surface without disrupting it

Tail a *different* surface's output read-only — no keystrokes, no focus steal, no
attach. An agent can watch a long-running build or sibling agent in another
surface and react when something interesting scrolls past. Uses `read-screen`
(canonical) or its tmux-compatible alias `capture-pane`; both take the same
flags and never touch the target's input.

## Run

```bash
chmod +x recipe.sh
./recipe.sh surface:2 "FAILED|error:" 200 2
```

See [`recipe.sh`](./recipe.sh) for the full script.

Run this in a Panecho terminal. In the default socket mode any other shell gets
`Access denied - only processes started inside cmux can connect`, even with a password.
To allow external shells, change **Settings > Automation > Socket Control Mode**.
The CLI finds the socket itself; set `CMUX_SOCKET_PATH` only to override it.

`read-screen` is a pure read of the target's buffer, so this is safe to point at
a surface another agent is actively driving — `capture-pane` is the drop-in tmux
name for the same call.
