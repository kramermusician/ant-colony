#!/bin/bash
# Ant colony sandbox. Opens in the browser; Ctrl-C stops the server. The colony lives in the browser, not here.
cd "$(dirname "$0")" || exit 1
URL="http://127.0.0.1:8784/"
if curl -s "$URL" | grep -q "<title>Ant Colony"; then echo "Already running."; [ -n "$NO_OPEN" ] || open "$URL"; exit 0; fi
[ -n "$NO_OPEN" ] || (sleep 1; open "$URL") &
exec python3 -m http.server 8784 --bind 127.0.0.1
