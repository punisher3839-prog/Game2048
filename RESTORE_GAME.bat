@echo off
setlocal
cd /d "%~dp0"
if not exist "Game2048.part01" (
  echo Missing file: Game2048.part01
  goto fail
)
if not exist "Game2048.part02" (
  echo Missing file: Game2048.part02
  goto fail
)
if not exist "Game2048.part03" (
  echo Missing file: Game2048.part03
  goto fail
)
if not exist "Game2048.part04" (
  echo Missing file: Game2048.part04
  goto fail
)
copy /b "Game2048.part01"+"Game2048.part02"+"Game2048.part03"+"Game2048.part04" "Game2048.rebuilt.tmp" >nul
if errorlevel 1 goto fail
powershell.exe -NoProfile -Command "if ((Get-FileHash -LiteralPath 'Game2048.rebuilt.tmp' -Algorithm SHA256).Hash -ne '6C18931469B711B5E028DE9A7E01EEAE9FAF197C88446F7FE8958F1949536ADC') { exit 1 }"
if errorlevel 1 goto fail
move /y "Game2048.rebuilt.tmp" "Game2048.exe" >nul
if errorlevel 1 goto fail
echo OK: Game2048.exe restored and SHA256 verified.
pause
exit /b 0
:fail
echo ERROR: Could not restore or verify Game2048.exe.
if exist "Game2048.rebuilt.tmp" del "Game2048.rebuilt.tmp"
pause
exit /b 1
