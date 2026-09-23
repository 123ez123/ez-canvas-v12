@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title EZ Canvas V12 - Electron

echo ============================================================
echo   EZ Canvas V12 - Electron desktop launcher
echo ============================================================
echo.

where py >nul 2>nul
if %errorlevel%==0 (
  set "PY=py -3"
) else (
  where python >nul 2>nul
  if %errorlevel%==0 (set "PY=python") else (
    echo [ERROR] Python 3 was not found.
    pause
    exit /b 1
  )
)
%PY% -c "import fastapi,uvicorn,requests,multipart,PIL" >nul 2>nul
if errorlevel 1 (
  echo [V12] Installing Python dependencies...
  %PY% -m pip install -r "%~dp0compat_server_v12\requirements.txt"
  if errorlevel 1 (pause & exit /b 1)
)

where npm >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js/npm was not found.
  echo Install Node.js LTS, then run this file again.
  echo You can use START_SHUO_CANVAS_V12_WINDOWS.cmd without Node.js.
  pause
  exit /b 1
)

set "AIC_CANVAS_RUNTIME=electron"
set "AICANVAS_PORT=8777"
set "SHUO_V12_STATE_DIR=%LOCALAPPDATA%\SHUO Canvas Recovery\data-v12"
if not exist "%SHUO_V12_STATE_DIR%" mkdir "%SHUO_V12_STATE_DIR%" >nul 2>nul

pushd "%~dp0source"
if not exist "node_modules\electron\dist\electron.exe" (
  echo [V12] First Electron launch: installing npm dependencies...
  call npm install
  if errorlevel 1 (
    echo [ERROR] npm install failed. Use the browser launcher instead.
    popd
    pause
    exit /b 1
  )
)

echo [V12] Starting recovered Electron desktop UI...
call npm run start:recovery
set "EC=%errorlevel%"
popd
if not "%EC%"=="0" (
  echo [ERROR] Electron exited with code %EC%.
  pause
)
exit /b %EC%
