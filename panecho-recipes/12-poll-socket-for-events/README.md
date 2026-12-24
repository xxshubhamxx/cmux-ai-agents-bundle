# Poll the socket for surface output

Poll the last N lines of a surface buffer over the control socket with `cmux read-screen` — useful for build-watchers and CI integrations.

## Run

```bash
chmod +x recipe.sh
./recipe.sh surface:7 40 2   # surface, lines, seconds between reads
```

See [`recipe.sh`](./recipe.sh) for the full script.

This recipe polls terminal text. For app events such as notifications, use the event stream instead: `cmux events --category notification`. It runs until you stop it; `--limit` and `--timeout` end it on their own.
