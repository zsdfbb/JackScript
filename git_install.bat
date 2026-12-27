@echo off
chcp 65001 >nul
title Git Config Installer
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0git_install.ps1"
set RC=%ERRORLEVEL%
echo.
if "%RC%"=="0" (
    echo [OK] Git configuration installed.
) else (
    echo [FAILED] Git configuration install failed. Code: %RC%
)
echo.
pause
