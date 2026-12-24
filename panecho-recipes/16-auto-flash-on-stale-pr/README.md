# Flash a workspace when its PR has comments

For each workspace in this window whose linked PR has at least one comment, flash it and set a `pr-comments` pill in the sidebar. Panecho does not detect PRs by itself in privacy mode, so link one first: run `cmux pr <number|url>` in that workspace. Needs `gh` and `jq`.

## Run

```bash
chmod +x recipe.sh
./recipe.sh
```

See [`recipe.sh`](./recipe.sh) for the full script.

To repeat it, run a loop in a Panecho terminal:

```bash
while sleep 600; do ./recipe.sh; done
```

cron runs outside Panecho, so the default socket mode refuses it with
`Access denied - only processes started inside cmux can connect`. To use cron, first change
**Settings > Automation > Socket Control Mode** to `Automation mode` or `Password mode`.
