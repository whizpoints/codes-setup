# PowerShell Script to download/clone all 17 codes repositories
$ErrorActionPreference = "Continue"

Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "     Whizpoints Codes Downloader / Setup Script" -ForegroundColor Cyan
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host ""

# Verify git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "[ERROR] Git is not installed or not in PATH!" -ForegroundColor Red
    Write-Host "Please install Git for Windows: https://git-scm.com/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit..."
    exit 1
}

$codesDir = Join-Path $HOME "Documents\codes"

if ((Split-Path -Leaf (Get-Location)) -ieq "codes") {
    $codesDir = (Get-Location).Path
}

Write-Host "Target directory: $codesDir" -ForegroundColor Gray
if (-not (Test-Path $codesDir)) {
    New-Item -ItemType Directory -Path $codesDir -Force | Out-Null
}

Set-Location $codesDir

$repos = @(
    @{ Folder = "flash-pass"; Branch = "main"; Url = "https://github.com/whizpoints/tickets.git" },
    @{ Folder = "flipbook"; Branch = "main"; Url = "https://github.com/whizpoints/re.git" },
    @{ Folder = "idmaker"; Branch = "main"; Url = "https://github.com/whizpoints/idmaker.git" },
    @{ Folder = "ludo"; Branch = "main"; Url = "https://github.com/whizpoints/multi-game-hub.git" },
    @{ Folder = "mpesa-main"; Branch = "main"; Url = "https://github.com/whizpoints/mpesa.git" },
    @{ Folder = "my-website"; Branch = "main"; Url = "https://github.com/whizpoints/my-website.git" },
    @{ Folder = "ollama-chat"; Branch = "main"; Url = "https://github.com/whizpoints/ollama-chat.git" },
    @{ Folder = "platform-tools"; Branch = "main"; Url = "https://github.com/whizpoints/platform-tools.git" },
    @{ Folder = "static no chnage folder"; Branch = "main"; Url = "https://github.com/whizpoints/static-no-change.git" },
    @{ Folder = "Whiz-ID"; Branch = "branding-and-canvas-fixes-17658962454335772333"; Url = "https://github.com/whizpoints/Whiz-ID.git" },
    @{ Folder = "whiz-id-data-collection"; Branch = "main"; Url = "https://github.com/whizpoints/whiz-id-data-collection.git" },
    @{ Folder = "whizplay-arena"; Branch = "main"; Url = "https://github.com/whizpoints/whizplay-arena.git" },
    @{ Folder = "WhizPoint"; Branch = "main"; Url = "https://github.com/whizpoints/whizpoint_solution.git" },
    @{ Folder = "whizpoint-email-worker"; Branch = "main"; Url = "https://github.com/whizpoints/whizpoint-email-worker.git" },
    @{ Folder = "whizpoint-main"; Branch = "main"; Url = "https://github.com/whizpoints/whizpoint.git" },
    @{ Folder = "Whiz_POS-master"; Branch = "main"; Url = "https://github.com/whizpoints/Whiz.POS.m.git" },
    @{ Folder = "fix\Whiz_POS-master"; Branch = "master"; Url = "https://github.com/whizpoints/Whiz_POS.git" }
)

$i = 1
foreach ($r in $repos) {
    Write-Host "[$i/$($repos.Count)] Processing $($r.Folder)..." -ForegroundColor Yellow
    $dest = Join-Path $codesDir $r.Folder
    $gitDir = Join-Path $dest ".git"

    if (Test-Path $gitDir) {
        Write-Host "  -> Already exists. Pulling latest ($($r.Branch))..." -ForegroundColor DarkCyan
        git -C $dest pull origin $($r.Branch)
    } else {
        $parent = Split-Path $dest -Parent
        if (-not (Test-Path $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        Write-Host "  -> Cloning ($($r.Branch))..." -ForegroundColor Green
        git clone -b $($r.Branch) $($r.Url) $dest
    }
    Write-Host ""
    $i++
}

Write-Host "=======================================================" -ForegroundColor Green
Write-Host "   All 17 repositories are synchronized!" -ForegroundColor Green
Write-Host "   Saved in: $codesDir" -ForegroundColor Green
Write-Host "=======================================================" -ForegroundColor Green
Read-Host "Press Enter to finish..."
