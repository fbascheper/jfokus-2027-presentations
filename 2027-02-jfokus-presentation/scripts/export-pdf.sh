#!/bin/sh
set -e

# Exports the deck to PDF, starting the local server if nothing serves port 8000 yet.

URL="http://127.0.0.1:8000"
OUT="drop-the-beat-realtime-graphql-jfokus-2027.pdf"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

SERVER_PID=""
cleanup() {
  [ -n "$SERVER_PID" ] && kill "$SERVER_PID" 2>/dev/null
  return 0
}
trap cleanup EXIT
trap 'exit 1' INT TERM

if curl -fs -o /dev/null "$URL/"; then
  echo "Using the server already running on $URL"
else
  http-server ./reveal -p 8000 -c-1 >/dev/null 2>&1 &
  SERVER_PID=$!

  tries=0
  until curl -fs -o /dev/null "$URL/"; do
    tries=$((tries + 1))
    if [ "$tries" -ge 30 ]; then
      echo "Error: server did not start on $URL" >&2
      exit 1
    fi
    sleep 0.5
  done
fi

decktape reveal "$URL" "$OUT" --size 1920x1080 --chrome-path "$CHROME"
echo "✅ Exported $OUT"
