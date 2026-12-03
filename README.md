# LLVM docs offline mirror

Offline copy of lldb.llvm.org, clang.llvm.org and clangd.llvm.org (mirrored 2026-12-03).
The pages are in `offline-docs.tar.gz`; Doxygen API references are not included.

## Run

```
./run.sh                  # http://localhost:8080/  (reachable from other machines too)
./run.sh 9000             # another port
./run.sh 8080 127.0.0.1   # localhost only
```

The first run extracts the archive into `offline-docs/`. Needs python3.
