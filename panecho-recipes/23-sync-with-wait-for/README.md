# Gate one surface on another with wait-for

Cross-process sync via a named token: a consumer in one surface blocks on
`cmux wait-for <name>` until a producer in another surface fires
`cmux wait-for -S <name>`. Lets an agent hold an integration step until a
sibling agent finishes its build, without a polling loop in your script.
Signals do not add up, so if several consumers wait, give each one its own token
name. A signal sent before the wait is kept and releases the next wait, so use a
new token name for each run.

## Run

```bash
# in the consumer surface (blocks):
chmod +x recipe.sh
./recipe.sh wait build-done 120

# in the producer surface, once the build is green:
./recipe.sh signal build-done
```

See [`recipe.sh`](./recipe.sh) for the full script.

Run both sides in Panecho terminals. Panecho must be running, because the CLI
connects to its socket before it waits or signals.

`wait-for` defaults to a 30-second timeout; pass a longer one to the consumer for
slow steps. The token name is arbitrary — both sides just have to agree on it.
