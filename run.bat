@echo off
REM Serve the offline LLVM docs mirror on Windows. Double-click, or: run.bat [port]
REM On first run the docs are extracted from offline-docs.tar.gz next to this file.
setlocal
cd /d "%~dp0"
set "PORT=%~1"
if "%PORT%"=="" set "PORT=8080"

set "PY="
py -3 -c "import sys" >nul 2>&1 && set "PY=py -3"
if not defined PY python -c "import sys; raise SystemExit(0 if sys.version_info[0]==3 else 1)" >nul 2>&1 && set "PY=python"
if not defined PY python3 -c "import sys" >nul 2>&1 && set "PY=python3"
if not defined PY (
  echo Python 3 was not found. Install it from https://www.python.org/downloads/ and tick "Add python to PATH".
  pause
  exit /b 1
)

if not exist "offline-docs\index.html" (
  echo Extracting offline-docs.tar.gz ...
  tar -xzf offline-docs.tar.gz
  if errorlevel 1 (
    echo Extraction failed. Unzip offline-docs.tar.gz manually into a folder named offline-docs next to this file.
    pause
    exit /b 1
  )
)

echo Serving on http://localhost:%PORT%/
echo   LLDB   http://localhost:%PORT%/lldb.llvm.org/index.html
echo   Clang  http://localhost:%PORT%/clang.llvm.org/index.html
echo   clangd http://localhost:%PORT%/clangd.llvm.org/index.html
echo Press Ctrl-C to stop.
cd offline-docs
%PY% -m http.server %PORT% --bind 0.0.0.0
pause
