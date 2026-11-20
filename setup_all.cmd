@echo off
setlocal
title Whizpoints Full Environment & Codes Setup
echo =================================================================
echo         WHIZPOINTS COMPLETE WORKSPACE SETUP SUITE
echo =================================================================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup_all.ps1"

echo.
exit /b %ERRORLEVEL%
