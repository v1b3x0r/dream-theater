@echo off
chcp 65001 >nul
set PYTHONUTF8=1
set PYTHONIOENCODING=utf-8

echo Awakening DreamOS Backend...
pushd "%~dp0system\backend"

if not exist "venv\Scripts\python.exe" (
  echo Backend virtual environment not found at system\backend\venv.
  echo Please create it and install requirements first.
  popd
  pause
  exit /b 1
)

"venv\Scripts\python.exe" -m app.main
set EXIT_CODE=%ERRORLEVEL%
popd

if not "%EXIT_CODE%"=="0" (
  echo Backend stopped with exit code %EXIT_CODE%.
)
pause
exit /b %EXIT_CODE%
