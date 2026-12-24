# Restore your session at login

Panecho reopens the saved session each time it starts, so you only need to start the app. To do this at login, add Panecho to Login Items in **System Settings > General**. The script does the same by hand.

Do not put this in `~/.zshrc` or `~/.bashrc`. Every shell outside Panecho would start the app again after you quit it.

## Run

```bash
chmod +x recipe.sh
./recipe.sh
```

See [`recipe.sh`](./recipe.sh) for the full script.

If Panecho is already running, run `cmux restore-session` in a Panecho terminal to reopen the last saved session next to your current windows. Run `cmux restore-session --help` for the options.
