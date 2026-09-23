@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title EZ Canvas V12

echo ============================================================
echo   EZ Canvas V12 - Windows one-click launcher
echo ============================================================
echo.

where py >nul 2>nul
if %errorlevel%==0 (
  set "PY=py -3"
) else (
  where python >nul 2>nul
  if %errorlevel%==0 (
    set "PY=python"
  ) else (
    echo [ERROR] Python 3 was not found.
    echo Please install Python 3.11+ and check "Add Python to PATH".
    pause
    exit /b 1
  )
)

%PY% -c "import fastapi,uvicorn,requests,multipart,PIL" >nul 2>nul
if errorlevel 1 (
  echo [V12] Installing Python dependencies for first launch...
  %PY% -m pip install -r "%~dp0compat_server_v12\requirements.txt"
  if errorlevel 1 (
    echo [ERROR] Python dependency installation failed.
    pause
    exit /b 1
  )
)

set "SHUO_V12_STATE_DIR=%LOCALAPPDATA%\SHUO Canvas Recovery\data-v12"
if not exist "%SHUO_V12_STATE_DIR%" mkdir "%SHUO_V12_STATE_DIR%" >nul 2>nul

echo [V12] Data directory: %SHUO_V12_STATE_DIR%
echo [V12] Opening original recovered UI at http://127.0.0.1:8777/
echo [V12] Keep this window open while using EZ Canvas.
echo.

start "" cmd /c "timeout /t 2 /nobreak >nul & start \"\" http://127.0.0.1:8777/"
%PY% "%~dp0compat_server_v12\launch_v12.py" --drop-in --state-dir "%SHUO_V12_STATE_DIR%"

echo.
echo [V12] Server stopped.
pause
