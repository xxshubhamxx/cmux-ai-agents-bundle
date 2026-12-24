#!/bin/bash
# Usage: ./recipe.sh user@host port "Name"
# Plain ssh in a new workspace. `cmux ssh` needs a client that Panecho does not ship.
set -euo pipefail
HOST="$1"; PORT="${2:-22}"; NAME="${3:-remote}"
cmux workspace create --name "$NAME" --command "ssh -p $(printf %q "$PORT") $(printf %q "$HOST")" --focus false
echo "Workspace opened: $NAME ($HOST)"
