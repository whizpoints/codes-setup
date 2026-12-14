# ==============================================================================
# Whizpoints - Complete Environment & Workspace Setup (1-Click)
# ==============================================================================
# 1. Installs/Configures Git for Windows
# 2. Installs/Configures Stable Node.js LTS & npm (with system PATH setup)
# 3. Synchronizes all 22 official Whizpoints repositories
# 4. Performs health check and displays environment diagnostics
# ==============================================================================

[CmdletBinding()]
param()

$ErrorActionPreference = "Continue"

Clear-Host
Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host "         WHIZPOINTS COMPLETE WORKSPACE SETUP SUITE               " -ForegroundColor Cyan
Write-Host "=================================================================" -ForegroundColor Cyan
Write-Host ""

# Helper to refresh session path
function Update-SessionPath {
    $machinePath = [System.Environment]::GetEnvironmentVariable("Path", "Machine")
    $userPath = [System.Environment]::GetEnvironmentVariable("Path", "User")
    $env:PATH = "$machinePath;$userPath"
}

# ------------------------------------------------------------------------------
# STEP 1: Git Environment Setup
# ------------------------------------------------------------------------------
Write-Host "[STEP 1/3] Checking Git for Windows..." -ForegroundColor Yellow
$gitCmd = Get-Command git -ErrorAction SilentlyContinue

if (-not $gitCmd) {
    Write-Host "  -> Git not detected. Installing Git for Windows..." -ForegroundColor Cyan
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        Start-Process winget -ArgumentList "install Git.Git -e --silent --accept-package-agreements --accept-source-agreements" -Wait -NoNewWindow
    }
    Update-SessionPath
    $gitCmd = Get-Command git -ErrorAction SilentlyContinue
}

if ($gitCmd) {
    $gitVer = & git --version 2>$null
    Write-Host "  -> [OK] $gitVer" -ForegroundColor Green
} else {
    Write-Host "  -> [ERROR] Git could not be installed automatically." -ForegroundColor Red
    Write-Host "     Please download Git from: https://git-scm.com/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit..."
    exit 1
}
Write-Host ""

# ------------------------------------------------------------------------------
# STEP 2: Node.js LTS Stable Environment Setup
# ------------------------------------------------------------------------------
Write-Host "[STEP 2/3] Checking Node.js LTS..." -ForegroundColor Yellow
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$installNodeScript = Join-Path $scriptDir "install_node.ps1"

if (Test-Path $installNodeScript) {
    & $installNodeScript
} else {
    Update-SessionPath
    $nodeCmd = Get-Command node -ErrorAction SilentlyContinue
    if ($nodeCmd) {
        Write-Host "  -> [OK] Node.js $(& node -v 2>$null)" -ForegroundColor Green
        Write-Host "  -> [OK] npm $(& npm -v 2>$null)" -ForegroundColor Green
    } else {
        Write-Host "  -> [WARNING] Node.js not detected." -ForegroundColor Yellow
    }
}
Write-Host ""

# ------------------------------------------------------------------------------
# STEP 3: Synchronize All 22 Workspaces
# ------------------------------------------------------------------------------
Write-Host "[STEP 3/3] Synchronizing all 22 Whizpoints Repositories..." -ForegroundColor Yellow
$downloadScript = Join-Path $scriptDir "download_codes.ps1"

if (Test-Path $downloadScript) {
    & $downloadScript -SkipNodeCheck
}

Write-Host ""
Write-Host "=================================================================" -ForegroundColor Green
Write-Host "        ALL SYSTEMS CONFIGURED & READY FOR DEVELOPMENT!          " -ForegroundColor Green
Write-Host "=================================================================" -ForegroundColor Green
Write-Host "  Git    : $(& git --version 2>$null)" -ForegroundColor Green
Write-Host "  Node   : $(& node -v 2>$null)" -ForegroundColor Green
Write-Host "  npm    : $(& npm -v 2>$null)" -ForegroundColor Green
Write-Host "  Codes  : $HOME\Documents\codes" -ForegroundColor Green
Write-Host "=================================================================" -ForegroundColor Green
Write-Host ""
Read-Host "Press Enter to finish..."
