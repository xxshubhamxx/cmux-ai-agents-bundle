# Minimal Python JSON-RPC client

~30 lines of Python — use this from any automation script (no `cmux` CLI spawn).

## Run

```bash
python3 recipe.py
```

See [`recipe.py`](./recipe.py) for the full script. It resolves the socket from
`$CMUX_SOCKET_PATH` (injected in every Panecho surface), falling back to the live
path in `~/.local/state/cmux/last-socket-path`, then the XDG default
`~/.local/state/cmux/cmux.sock`.

Run it in a Panecho terminal. In the default socket mode (`cmux processes only`)
the app accepts only processes started inside Panecho. Any other process gets
`ERROR: Access denied - only processes started inside cmux can connect`, and a
password does not change that. To allow external processes, change **Settings >
Automation > Socket Control Mode**. In `Password mode` a raw client must send
`auth <password>` as its first line; the `cmux` CLI does this for you.

A raw reply looks like `{"id": ..., "ok": true, "result": {...}}`. The CLI's
`--json` output is only the `result` part.
