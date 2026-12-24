#!/bin/bash
# Start Panecho. Startup restore then reopens the saved session.
# Do not add this to ~/.zshrc or ~/.bashrc: every shell outside Panecho (SSH,
# Terminal.app, an editor) would start the app again after you quit it.
set -euo pipefail
open -a Panecho
