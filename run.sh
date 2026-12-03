#!/bin/bash
# Serve the offline LLVM docs mirror (lldb / clang / clangd) over HTTP.
#
#   ./run.sh                 serve on port 8080, reachable from any machine
#   ./run.sh 9000            serve on port 9000
#   ./run.sh 8080 127.0.0.1  serve on localhost only (use an SSH tunnel to reach it)
#
# On first run the docs are extracted from offline-docs.tar.gz next to this script.
# Works on Linux, macOS and Windows (Git Bash / MSYS). On Windows you can also use run.bat.
set -e
cd "$(dirname "$0")"
PORT="${1:-8080}"
BIND="${2:-0.0.0.0}"
DOCS=offline-docs

# Find a Python 3 interpreter: python3 (Linux/macOS), python (Windows), or the py launcher (Windows).
PY=""
for c in python3 python "py -3"; do
  if $c -c 'import sys; sys.exit(0 if sys.version_info[0] == 3 else 1)' >/dev/null 2>&1; then PY="$c"; break; fi
done
if [ -z "$PY" ]; then
  echo "Python 3 was not found. Install it from https://www.python.org/downloads/ (tick 'Add python to PATH') and run again." >&2
  exit 1
fi

if [ ! -f "$DOCS/index.html" ]; then
  echo "Extracting $DOCS.tar.gz ..."
  tar -xzf "$DOCS.tar.gz"
fi

if command -v ss >/dev/null 2>&1 && ss -ltn | grep -q ":$PORT "; then
  echo "Port $PORT is already in use. Pick another: ./run.sh <port>" >&2
  exit 1
fi

echo "Serving on http://localhost:$PORT/"
if [ "$BIND" = "0.0.0.0" ] && command -v hostname >/dev/null 2>&1; then
  IP=$(hostname -I 2>/dev/null | awk '{print $1}')
  [ -n "$IP" ] && echo "       and http://$IP:$PORT/ from other machines"
fi
echo "  LLDB   http://localhost:$PORT/lldb.llvm.org/index.html"
echo "  Clang  http://localhost:$PORT/clang.llvm.org/index.html"
echo "  clangd http://localhost:$PORT/clangd.llvm.org/index.html"
echo "Press Ctrl-C to stop."
cd "$DOCS"
exec $PY -m http.server "$PORT" --bind "$BIND"
