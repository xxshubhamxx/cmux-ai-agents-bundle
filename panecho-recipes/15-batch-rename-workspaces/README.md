# Batch-rename workspaces by cwd

Name each unnamed workspace in this window after its current directory. Workspaces that already have a custom name are skipped. A rename counts as your own name: a second run skips it, and workspace auto-naming stops for it.

## Run

```bash
chmod +x recipe.sh
./recipe.sh
```

See [`recipe.sh`](./recipe.sh) for the full script.

Run this in a Panecho terminal. In the default socket mode any other shell gets
`Access denied - only processes started inside cmux can connect`, even with a password.
To allow external shells, change **Settings > Automation > Socket Control Mode**.

`workspace rename` (canonical) replaces the legacy `rename-workspace`, which still
works but prints a deprecation hint on each call.
