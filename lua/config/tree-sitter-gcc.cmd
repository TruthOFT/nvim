@echo off
setlocal

if not defined NOTE_MANUAL_MINGW_BIN (
  echo NOTE_MANUAL_MINGW_BIN is not set 1>&2
  exit /b 1
)

set "args=%*"
set "args=%args:\\?\=%"
"%NOTE_MANUAL_MINGW_BIN%\gcc.exe" %args%
exit /b %errorlevel%
