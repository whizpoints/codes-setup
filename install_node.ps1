# ==============================================================================
# Whizpoints - Automated Node.js LTS Installer & Environment Configurator
# ==============================================================================
# Ensures a stable Node.js LTS release and npm are installed, configured,
# and permanently registered in the Windows system and user PATH.
# ==============================================================================

[CmdletBinding()]
param(
    [string]$TargetVersion = "22.11.0", # Stable LTS release
    [switch]$ForceReinstall
)

$ErrorActionPreference = "Continue"

Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "     Whizpoints Node.js LTS Setup & Verification" -ForegroundColor Cyan
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host ""

# Helper function to refresh PATH in the active PowerShell session
function Refresh-ActiveSessionPath {
    $machinePath = [System.Environment]::GetEnvironmentVariable("Path", "Machine")
    $userPath = [System.Environment]::GetEnvironmentVariable("Path", "User")
    $combined = "$machinePath;$userPath"
    $env:PATH = $combined
}

# Helper function to permanently register a path in user environment
function Register-PathPermanently {
    param([string]$FolderToAdd)
    if (-not (Test-Path $FolderToAdd)) { return }

    $currentUserPath = [System.Environment]::GetEnvironmentVariable("Path", "User")
    $paths = ($currentUserPath -split ';') | Where-Object { $_ -ne "" }

    if ($paths -notcontains $FolderToAdd) {
        Write-Host "  -> Registering '$FolderToAdd' in User PATH permanently..." -ForegroundColor Gray
        $newPath = ($paths + $FolderToAdd) -join ';'
        [System.Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    }

    # Also update current session immediately
    if (($env:PATH -split ';') -notcontains $FolderToAdd) {
        $env:PATH = "$FolderToAdd;$env:PATH"
    }
}

# Step 1: Check if node is already functional
Refresh-ActiveSessionPath
$existingNode = Get-Command node -ErrorAction SilentlyContinue

if ($existingNode -and -not $ForceReinstall) {
    $ver = & node -v 2>$null
    $npmVer = & npm -v 2>$null
    Write-Host "[OK] Node.js is already installed and in PATH!" -ForegroundColor Green
    Write-Host "     Node Version : $ver" -ForegroundColor Green
    Write-Host "     npm Version  : $npmVer" -ForegroundColor Green
    Write-Host "     Binary Path  : $($existingNode.Source)" -ForegroundColor Gray
    Write-Host ""
    return
}

# Step 2: Check standard installation locations if node was installed but omitted from PATH
$commonPaths = @(
    "C:\Program Files\nodejs",
    "C:\Program Files (x86)\nodejs",
    (Join-Path $env:LOCALAPPDATA "Programs\nodejs")
)

$foundExisting = $null
foreach ($path in $commonPaths) {
    $exe = Join-Path $path "node.exe"
    if (Test-Path $exe) {
        $foundExisting = $path
        break
    }
}

if ($foundExisting -and -not $ForceReinstall) {
    Write-Host "[FOUND] Node.js binary found at: $foundExisting" -ForegroundColor Yellow
    Write-Host "Configuring system PATH environment variables..." -ForegroundColor Yellow
    Register-PathPermanently -FolderToAdd $foundExisting
    Refresh-ActiveSessionPath

    $ver = & node -v 2>$null
    $npmVer = & npm -v 2>$null
    Write-Host "[SUCCESS] Node.js is now active in PATH!" -ForegroundColor Green
    Write-Host "     Node Version : $ver" -ForegroundColor Green
    Write-Host "     npm Version  : $npmVer" -ForegroundColor Green
    Write-Host ""
    return
}

# Step 3: Automated Installation of Node.js LTS
Write-Host "[*] Node.js LTS is not present. Initiating automated setup..." -ForegroundColor Yellow

$installedViaWinget = $false
if (Get-Command winget -ErrorAction SilentlyContinue) {
    Write-Host "  -> Attempting silent install via Windows Package Manager (winget)..." -ForegroundColor Cyan
    try {
        $wingetProc = Start-Process -FilePath "winget" -ArgumentList "install OpenJS.NodeJS.LTS -e --silent --accept-package-agreements --accept-source-agreements" -NoNewWindow -PassThru -Wait
        if ($wingetProc.ExitCode -eq 0) {
            $installedViaWinget = $true
            Write-Host "  -> winget package installed successfully." -ForegroundColor Green
        }
    } catch {
        Write-Host "  -> winget installation encountered an issue, falling back to direct MSI download." -ForegroundColor Gray
    }
}

# Fallback: Direct MSI Download & Silent Installation
if (-not $installedViaWinget) {
    Write-Host "  -> Downloading official Node.js v$TargetVersion LTS 64-bit installer..." -ForegroundColor Cyan
    $msiUrl = "https://nodejs.org/dist/v$TargetVersion/node-v$TargetVersion-x64.msi"
    $tempMsi = Join-Path $env:TEMP "node-v$TargetVersion-x64.msi"

    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor [Net.SecurityProtocolType]::Tls13
        Invoke-WebRequest -Uri $msiUrl -OutFile $tempMsi -UseBasicParsing
        Write-Host "  -> Download complete: $tempMsi" -ForegroundColor Green

        Write-Host "  -> Running silent MSI installation (this may take 30-60 seconds)..." -ForegroundColor Cyan
        $msiProc = Start-Process -FilePath "msiexec.exe" -ArgumentList "/i `"$tempMsi`" /qn /norestart" -PassThru -Wait

        if ($msiProc.ExitCode -eq 0 -or $msiProc.ExitCode -eq 3010) {
            Write-Host "  -> MSI installer completed successfully." -ForegroundColor Green
        } else {
            Write-Host "[WARNING] msiexec finished with exit code: $($msiProc.ExitCode)" -ForegroundColor Yellow
        }

        # Cleanup installer
        Remove-Item -Path $tempMsi -Force -ErrorAction SilentlyContinue
    } catch {
        Write-Host "[ERROR] Failed to download or install Node.js: $_" -ForegroundColor Red
        Write-Host "Please download Node.js LTS manually from: https://nodejs.org/" -ForegroundColor Yellow
        return
    }
}

# Step 4: Final Environment Registration & Verification
$standardNodeDir = "C:\Program Files\nodejs"
if (Test-Path $standardNodeDir) {
    Register-PathPermanently -FolderToAdd $standardNodeDir
}

Refresh-ActiveSessionPath

$finalNode = Get-Command node -ErrorAction SilentlyContinue
if ($finalNode) {
    $finalVer = & node -v 2>$null
    $finalNpm = & npm -v 2>$null
    Write-Host ""
    Write-Host "=======================================================" -ForegroundColor Green
    Write-Host " [SUCCESS] Node.js LTS installed and ready to use!" -ForegroundColor Green
    Write-Host "   Node Version : $finalVer" -ForegroundColor Green
    Write-Host "   npm Version  : $finalNpm" -ForegroundColor Green
    Write-Host "   Location     : $($finalNode.Source)" -ForegroundColor Green
    Write-Host "=======================================================" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "[NOTE] Installation completed. If 'node' is not recognized immediately," -ForegroundColor Yellow
    Write-Host "       please close and reopen your PowerShell or Command Prompt terminal." -ForegroundColor Yellow
}
