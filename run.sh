#!/bin/bash
# Serve the offline LLVM docs mirror (lldb / clang / clangd) over HTTP.
#
#   ./run.sh                 serve on port 8080, reachable from any machine
#   ./run.sh 9000            serve on port 9000
#   ./run.sh 8080 127.0.0.1  serve on localhost only (use an SSH tunnel to reach it)
#
# On first run the docs are extracted from offline-docs.tar.gz next to this script.
set -e
cd "$(dirname "$0")"
PORT="${1:-8080}"
BIND="${2:-0.0.0.0}"
DOCS=offline-docs

if [ ! -f "$DOCS/index.html" ]; then
  echo "Extracting $DOCS.tar.gz ..."
  tar -xzf "$DOCS.tar.gz"
fi

if command -v ss >/dev/null && ss -ltn | grep -q ":$PORT "; then
  echo "Port $PORT is already in use. Pick another: ./run.sh <port>" >&2
  exit 1
fi

if [ "$BIND" = "0.0.0.0" ]; then
  IP=$(hostname -I 2>/dev/null | awk '{print $1}')
  echo "Serving on http://localhost:$PORT/ ${IP:+and http://$IP:$PORT/}"
else
  echo "Serving on http://$BIND:$PORT/"
fi
echo "  LLDB   http://localhost:$PORT/lldb.llvm.org/index.html"
echo "  Clang  http://localhost:$PORT/clang.llvm.org/index.html"
echo "  clangd http://localhost:$PORT/clangd.llvm.org/index.html"
echo "Press Ctrl-C to stop."
cd "$DOCS"
exec python3 -m http.server "$PORT" --bind "$BIND"
