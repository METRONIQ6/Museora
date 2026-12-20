@echo off
title Museora - One-Click Launcher (C++ REST API + Mobile Preview)
cd /d "%~dp0"

set "PATH=C:\msys64\ucrt64\bin;%PATH%"
set "MUSEORA_PORT=18080"
set "MUSEORA_DB_PATH=%~dp0database\museora.db"

if not exist "%~dp0backend\build\museora_server.exe" (
    echo [Museora] Building C++ backend first...
    powershell -ExecutionPolicy Bypass -File "%~dp0scripts\setup_and_build.ps1"
)

echo.
echo ============================================================
echo   MUSEORA - Cultural Museum Activity Book (v1.0.0)
echo ============================================================
echo   Starting C++17 REST API + Mobile Frame Preview...
echo   URL: http://127.0.0.1:18080
echo   APK: http://127.0.0.1:18080/download/Museora-v1.0.0.apk
echo ============================================================
echo.

start "" cmd /c "timeout /t 2 /nobreak >nul && start http://127.0.0.1:18080"
"%~dp0backend\build\museora_server.exe"
pause
