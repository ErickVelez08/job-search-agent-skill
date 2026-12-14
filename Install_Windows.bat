@echo off
setlocal
title Job Search Agent Skill - Setup Wizard
powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0installer\setup_windows.ps1"
if errorlevel 1 (
    echo.
    echo Setup encountered an error. Press any key to close...
    pause >nul
)
