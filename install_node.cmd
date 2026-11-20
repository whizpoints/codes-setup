@echo off
setlocal
title Install Node.js LTS - Whizpoints
echo =======================================================
echo      Whizpoints Node.js LTS Installer & Verifier
echo =======================================================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install_node.ps1"

echo.
pause
exit /b %ERRORLEVEL%
