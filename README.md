# Codes Setup - Whizpoints

This repository allows you to download and synchronize all **17 repositories** into your Documents\codes directory on any new computer.

## Quick Start on a New PC

### Option 1: Command Prompt / Batch (.cmd)
Open Command Prompt and run:
\\\cmd
git clone https://github.com/whizpoints/codes-setup.git
cd codes-setup
download_codes.cmd
\\\

### Option 2: PowerShell (.ps1)
Open PowerShell and run:
\\\powershell
git clone https://github.com/whizpoints/codes-setup.git
cd codes-setup
powershell -ExecutionPolicy Bypass -File download_codes.ps1
\\\

## What it does
- Automatically ensures the target Documents\codes directory exists.
- Clones all 17 repositories into their exact matching folder names.
- If a repository already exists, it pulls the latest branch commits.
