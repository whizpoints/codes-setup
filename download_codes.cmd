@echo off
setlocal enabledelayedexpansion

title Download All Codes Repositories
echo =======================================================
echo     Whizpoints Codes Downloader / Setup Script
echo =======================================================
echo.

REM Verify git is installed
where git >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Git is not installed or not in PATH!
    echo Please install Git for Windows from https://git-scm.com/
    pause
    exit /b 1
)

REM Set target directory to %USERPROFILE%\Documents\codes
set "CODES_DIR=%USERPROFILE%\Documents\codes"

REM If the script is already running inside a 'codes' directory, use current folder
for %%I in ("%~dp0.") do (
    if /i "%%~nxI"=="codes" (
        set "CODES_DIR=%~dp0"
        REM Remove trailing backslash if present
        if "!CODES_DIR:~-1!"=="\" set "CODES_DIR=!CODES_DIR:~0,-1!"
    )
)

echo Target directory: "!CODES_DIR!"
if not exist "!CODES_DIR!" (
    echo Creating directory "!CODES_DIR!"...
    mkdir "!CODES_DIR!"
)

cd /d "!CODES_DIR!"
echo.

REM Clone or pull all 17 folders
call :clone_or_pull "https://github.com/whizpoints/tickets.git" "flash-pass" "main"
call :clone_or_pull "https://github.com/whizpoints/re.git" "flipbook" "main"
call :clone_or_pull "https://github.com/whizpoints/idmaker.git" "idmaker" "main"
call :clone_or_pull "https://github.com/whizpoints/multi-game-hub.git" "ludo" "main"
call :clone_or_pull "https://github.com/whizpoints/mpesa.git" "mpesa-main" "main"
call :clone_or_pull "https://github.com/whizpoints/my-website.git" "my-website" "main"
call :clone_or_pull "https://github.com/whizpoints/ollama-chat.git" "ollama-chat" "main"
call :clone_or_pull "https://github.com/whizpoints/platform-tools.git" "platform-tools" "main"
call :clone_or_pull "https://github.com/whizpoints/static-no-change.git" "static no chnage folder" "main"
call :clone_or_pull "https://github.com/whizpoints/Whiz-ID.git" "Whiz-ID" "branding-and-canvas-fixes-17658962454335772333"
call :clone_or_pull "https://github.com/whizpoints/whiz-id-data-collection.git" "whiz-id-data-collection" "main"
call :clone_or_pull "https://github.com/whizpoints/whizplay-arena.git" "whizplay-arena" "main"
call :clone_or_pull "https://github.com/whizpoints/whizpoint_solution.git" "WhizPoint" "main"
call :clone_or_pull "https://github.com/whizpoints/whizpoint-email-worker.git" "whizpoint-email-worker" "main"
call :clone_or_pull "https://github.com/whizpoints/whizpoint.git" "whizpoint-main" "main"
call :clone_or_pull "https://github.com/whizpoints/Whiz.POS.m.git" "Whiz_POS-master" "main"

REM Nested repo inside fix\Whiz_POS-master
if not exist "!CODES_DIR!\fix" mkdir "!CODES_DIR!\fix"
call :clone_or_pull "https://github.com/whizpoints/Whiz_POS.git" "fix\Whiz_POS-master" "master"

echo.
echo =======================================================
echo     All 17 repositories are downloaded and up to date!
echo     Saved in: "!CODES_DIR!"
echo =======================================================
echo.
pause
exit /b 0

REM Subroutine to clone or pull
:clone_or_pull
set "REPO_URL=%~1"
set "DEST_FOLDER=%~2"
set "BRANCH=%~3"

echo -------------------------------------------------------
echo [*] %DEST_FOLDER%
echo -------------------------------------------------------
if exist "!CODES_DIR!\%DEST_FOLDER%\.git" (
    echo [INFO] Folder exists. Pulling latest changes...
    git -C "!CODES_DIR!\%DEST_FOLDER%" pull origin %BRANCH%
) else (
    echo [INFO] Cloning repository into "%DEST_FOLDER%" (branch: %BRANCH%)...
    git clone -b %BRANCH% %REPO_URL% "!CODES_DIR!\%DEST_FOLDER%"
)
echo.
exit /b 0
