# LLVM docs offline mirror

Offline copy of lldb.llvm.org, clang.llvm.org and clangd.llvm.org (mirrored 2026-12-03).
The pages are in `offline-docs.tar.gz`; Doxygen API references are not included.

Requires Python 3 (https://www.python.org/downloads/ on Windows, tick "Add python to PATH").

## Run on Linux / macOS / Git Bash

```
./run.sh                  # http://localhost:8080/  (reachable from other machines too)
./run.sh 9000             # another port
./run.sh 8080 127.0.0.1   # localhost only
```

## Run on Windows

Double-click `run.bat`, or in a terminal:

```
run.bat          # http://localhost:8080/
run.bat 9000     # another port
```

The first run extracts the archive into `offline-docs/`. Keep the terminal window open while browsing;
press Ctrl-C to stop. If the page does not load, read the error in that window (usually Python missing
or the port already in use).
