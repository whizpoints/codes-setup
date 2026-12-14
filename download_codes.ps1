# ==============================================================================
# Whizpoints Codes Downloader & Synchronization Script (22 Repositories)
# ==============================================================================
# Clones and synchronizes all official Whizpoints workspaces and tools.
# Automatically validates Git and Node.js LTS environments before syncing.
# ==============================================================================

[CmdletBinding()]
param(
    [switch]$SkipNodeCheck
)

$ErrorActionPreference = "Continue"

Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "     Whizpoints Codes Downloader / Setup Script" -ForegroundColor Cyan
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host ""

# ------------------------------------------------------------------------------
# 1. Environment Verification: Git
# ------------------------------------------------------------------------------
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "[ERROR] Git is not installed or not in PATH!" -ForegroundColor Red
    Write-Host "Please install Git for Windows: https://git-scm.com/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit..."
    exit 1
}

# ------------------------------------------------------------------------------
# 2. Environment Verification: Node.js LTS
# ------------------------------------------------------------------------------
if (-not $SkipNodeCheck) {
    $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    $nodeScript = Join-Path $scriptDir "install_node.ps1"
    if (Test-Path $nodeScript) {
        & $nodeScript
    } else {
        $nodeCmd = Get-Command node -ErrorAction SilentlyContinue
        if ($nodeCmd) {
            Write-Host "[OK] Node.js is ready: $(& node -v 2>$null)" -ForegroundColor Green
        } else {
            Write-Host "[WARNING] Node.js is not detected in PATH. Web projects will need Node.js LTS." -ForegroundColor Yellow
        }
    }
    Write-Host ""
}

# ------------------------------------------------------------------------------
# 3. Determine Target Directory: Documents\codes
# ------------------------------------------------------------------------------
$currentDir = (Get-Location).Path
$codesDir = Join-Path $HOME "Documents\codes"

# If this script is executed from inside Documents\codes or codes-setup inside codes
if ((Split-Path -Leaf $currentDir) -ieq "codes") {
    $codesDir = $currentDir
} elseif ((Split-Path -Leaf (Split-Path -Parent $currentDir)) -ieq "codes") {
    $codesDir = Split-Path -Parent $currentDir
}

Write-Host "Target Directory: $codesDir" -ForegroundColor Cyan
if (-not (Test-Path $codesDir)) {
    New-Item -ItemType Directory -Path $codesDir -Force | Out-Null
}

Set-Location $codesDir

# ------------------------------------------------------------------------------
# 4. Master Repository Manifest (All 22 Repositories)
# ------------------------------------------------------------------------------
$repos = @(
    @{ Folder = "flash-pass"; Branch = "main"; Url = "https://github.com/whizpoints/tickets.git"; Desc = "Ticket and event pass management system" },
    @{ Folder = "flipbook"; Branch = "main"; Url = "https://github.com/whizpoints/re.git"; Desc = "Digital Flipbook Studio & A3/A4 Imposition Engine" },
    @{ Folder = "idmaker"; Branch = "main"; Url = "https://github.com/whizpoints/idmaker.git"; Desc = "Dynamic ID card and badge creation studio" },
    @{ Folder = "ludo"; Branch = "main"; Url = "https://github.com/whizpoints/multi-game-hub.git"; Desc = "Multiplayer online gaming hub and board engine" },
    @{ Folder = "mpesa-main"; Branch = "main"; Url = "https://github.com/whizpoints/mpesa.git"; Desc = "M-Pesa Daraja payment integration and webhooks" },
    @{ Folder = "my-website"; Branch = "main"; Url = "https://github.com/whizpoints/my-website.git"; Desc = "Official Whizpoint corporate portal and services" },
    @{ Folder = "ollama-chat"; Branch = "main"; Url = "https://github.com/whizpoints/ollama-chat.git"; Desc = "Local AI chat client and model management interface" },
    @{ Folder = "platform-tools"; Branch = "main"; Url = "https://github.com/whizpoints/platform-tools.git"; Desc = "Android debugging ADB tools and scrcpy screen mirror" },
    @{ Folder = "static no chnage folder"; Branch = "main"; Url = "https://github.com/whizpoints/static-no-change.git"; Desc = "Static assets, branding, and immutable resources" },
    @{ Folder = "whatsapp-telegram-bridge"; Branch = "main"; Url = "https://github.com/whizpoints/kezzy.git"; Desc = "Cross-platform WhatsApp and Telegram messaging bridge" },
    @{ Folder = "Whiz-ID"; Branch = "branding-and-canvas-fixes-17658962454335772333"; Url = "https://github.com/whizpoints/Whiz-ID.git"; Desc = "Whiz-ID canvas renderer and card layout system" },
    @{ Folder = "whiz-id-data-collection"; Branch = "main"; Url = "https://github.com/whizpoints/whiz-id-data-collection.git"; Desc = "Identity data collection and credential intake forms" },
    @{ Folder = "whizplay-arena"; Branch = "main"; Url = "https://github.com/whizpoints/whizplay-arena.git"; Desc = "WhizPlay interactive game arena and leaderboards" },
    @{ Folder = "WhizPoint"; Branch = "main"; Url = "https://github.com/whizpoints/whizpoint_solution.git"; Desc = "WhizPoint Solutions core platform & client services" },
    @{ Folder = "whizpoint-email-worker"; Branch = "main"; Url = "https://github.com/whizpoints/whizpoint-email-worker.git"; Desc = "Brevo SMTP transactional email dispatch worker" },
    @{ Folder = "whizpoint-main"; Branch = "main"; Url = "https://github.com/whizpoints/whizpoint.git"; Desc = "Whizpoint primary application and operations hub" },
    @{ Folder = "Whiz_POS-master"; Branch = "main"; Url = "https://github.com/whizpoints/Whiz.POS.m.git"; Desc = "Enterprise Point of Sale (POS) inventory & retail system" },
    @{ Folder = "fix\Whiz_POS-master"; Branch = "master"; Url = "https://github.com/whizpoints/Whiz_POS.git"; Desc = "Whiz POS master patch and maintenance workspace" },
    @{ Folder = "checkout"; Branch = "main"; Url = "https://github.com/whizpoints/checkout.git"; Desc = "Whizpoint Checkout payment links, M-Pesa and PayPal checkout platform" },
    @{ Folder = "infra-ledger"; Branch = "main"; Url = "https://github.com/whizpoints/infra-ledger.git"; Desc = "Infrastructure ledger records and reporting service" },
    @{ Folder = "whizpoint-api"; Branch = "main"; Url = "https://github.com/whizpoints/whizpoint-api.git"; Desc = "Whizpoint WhatsApp Messaging API - sessions, API keys and webhooks (private repo)" },
    @{ Folder = "public"; Branch = "main"; Url = "https://github.com/whizpoints/public-assets.git"; Desc = "Stock and catalog images (assets/img) - cloned into the public folder (private repo)" }
)

# ------------------------------------------------------------------------------
# 5. Clone / Synchronize Repositories
# ------------------------------------------------------------------------------
$i = 1
$successCount = 0

foreach ($r in $repos) {
    Write-Host "[$i/$($repos.Count)] Processing: $($r.Folder)" -ForegroundColor Yellow
    Write-Host "      Purpose: $($r.Desc)" -ForegroundColor Gray
    $dest = Join-Path $codesDir $r.Folder
    $gitDir = Join-Path $dest ".git"

    if (Test-Path $gitDir) {
        Write-Host "      -> Already cloned. Fetching latest branch commits ($($r.Branch))..." -ForegroundColor DarkCyan
        git -C $dest pull origin $($r.Branch)
        $successCount++
    } else {
        $parent = Split-Path $dest -Parent
        if (-not (Test-Path $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        Write-Host "      -> Cloning repository ($($r.Branch))..." -ForegroundColor Green
        git clone -b $($r.Branch) $($r.Url) $dest
        if ($LASTEXITCODE -eq 0) { $successCount++ }
    }
    Write-Host ""
    $i++
}

# ------------------------------------------------------------------------------
# 6. Final Summary
# ------------------------------------------------------------------------------
Write-Host "=======================================================" -ForegroundColor Green
Write-Host "   Synchronization Complete: $successCount of $($repos.Count) repositories ready!" -ForegroundColor Green
Write-Host "   Directory: $codesDir" -ForegroundColor Green
Write-Host "=======================================================" -ForegroundColor Green
Write-Host ""
Read-Host "Press Enter to exit..."
