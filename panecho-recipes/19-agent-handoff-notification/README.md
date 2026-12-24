# Notify on agent handoff

Two agents working in two surfaces — when one finishes, notify the other's surface to take over.

## Run

```bash
chmod +x recipe.sh
./recipe.sh surface:7   # the executor's surface
```

See [`recipe.sh`](./recipe.sh) for the full script.

If the executor is a coding agent, you can message it instead of typing into its terminal:

```bash
cmux agent message surface:7 "The plan is in /tmp/plan.md. Begin execution."
```

The agent's hooks deliver the message, so it cannot land in a half-typed prompt. Claude Code and Codex receive messages when they were started in a Panecho terminal. An idle Claude Code session wakes up to read one; an idle Codex sees it at its next prompt.
