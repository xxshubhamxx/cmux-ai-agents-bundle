# Spawn a focus-neutral helper pane

Re-use another pane in this workspace, or create one on the right if there is none. The script prints the pane ref and its surface ref and does not take focus. Use the surface ref with `cmux read-screen --surface` and `cmux send --surface`. A re-used pane may be a browser or may already be running something, so check it before you send input.

## Run

```bash
chmod +x recipe.sh
./recipe.sh
```

See [`recipe.sh`](./recipe.sh) for the full script.
