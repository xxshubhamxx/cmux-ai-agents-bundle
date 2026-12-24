# Send a command to another surface

Send a shell command into a different surface in the same workspace without stealing focus.

## Run

```bash
chmod +x recipe.sh
./recipe.sh surface:7 "npm run build"
```

See [`recipe.sh`](./recipe.sh) for the full script.

For text with backslashes or several lines, use `paste`. It does not interpret `\n`, and `--submit` presses the submit key at the end:

```bash
cmux paste --surface surface:7 --submit -- "$TEXT"
```
