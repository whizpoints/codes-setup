# Whizpoints Codes Setup & Environment Manager

Automated setup suite to provision, configure, and synchronize the entire **Whizpoints** developer environment and all **22 repositories** into your `Documents\codes` directory on any Windows PC.

---

## ⚡ Quick Start on a New Machine

Clone this setup repository on your new computer and run the installer:

```bash
git clone https://github.com/whizpoints/codes-setup.git
cd codes-setup
```

### Option 1: 1-Click Complete Environment Setup (Recommended)
Installs **Node.js LTS**, configures **Git**, sets up system **PATH** variables, and synchronizes all **22 repositories**:

- **Command Prompt (CMD):** Double-click `setup_all.cmd` or run:
  ```cmd
  setup_all.cmd
  ```
- **PowerShell:**
  ```powershell
  powershell -ExecutionPolicy Bypass -File setup_all.ps1
  ```

---

### Option 2: Standalone Stable Node.js LTS Setup
If you only need to install or repair Node.js LTS and fix missing system PATH variables:

- **Command Prompt (CMD):** Double-click `install_node.cmd` or run:
  ```cmd
  install_node.cmd
  ```
- **PowerShell:**
  ```powershell
  powershell -ExecutionPolicy Bypass -File install_node.ps1
  ```

**What it does:**
1. Checks if Node.js is already installed and in `PATH`.
2. Searches standard Windows installation directories (`C:\Program Files\nodejs`, etc.) and permanently registers them in the User & Machine `PATH` if missing.
3. If Node.js is missing, automatically downloads and silently installs the official **Node.js LTS 64-bit MSI** (or via `winget`).
4. Refreshes the environment so `node` and `npm` are immediately accessible without rebooting.

---

### Option 3: Synchronize Repositories Only
If Node.js and Git are already configured and you only want to download or update all repositories:

- **Command Prompt (CMD):**
  ```cmd
  download_codes.cmd
  ```
- **PowerShell:**
  ```powershell
  powershell -ExecutionPolicy Bypass -File download_codes.ps1
  ```

---

## 📦 Synchronized Repositories (22 Workspaces)

All repositories are cloned or pulled directly into `%USERPROFILE%\Documents\codes`:

| # | Folder Name | Branch | Remote Repository URL | Description |
|---|---|---|---|---|
| 1 | `flash-pass` | `main` | `https://github.com/whizpoints/tickets.git` | Ticket and digital event pass management platform |
| 2 | `flipbook` | `main` | `https://github.com/whizpoints/re.git` | Digital Flipbook Studio, A3/A4 imposition engine & A4 standee studio |
| 3 | `idmaker` | `main` | `https://github.com/whizpoints/idmaker.git` | High-resolution employee & membership ID card designer |
| 4 | `ludo` | `main` | `https://github.com/whizpoints/multi-game-hub.git` | Multiplayer online gaming hub and board engine |
| 5 | `mpesa-main` | `main` | `https://github.com/whizpoints/mpesa.git` | M-Pesa Daraja payment integration and webhook handlers |
| 6 | `my-website` | `main` | `https://github.com/whizpoints/my-website.git` | Whizpoint corporate website and showcase |
| 7 | `ollama-chat` | `main` | `https://github.com/whizpoints/ollama-chat.git` | Local AI chat interface and LLM runner |
| 8 | `platform-tools` | `main` | `https://github.com/whizpoints/platform-tools.git` | Android ADB platform tools and Scrcpy screen mirroring |
| 9 | `static no chnage folder` | `main` | `https://github.com/whizpoints/static-no-change.git` | Static branding assets and immutable templates |
| 10 | `whatsapp-telegram-bridge` | `main` | `https://github.com/whizpoints/kezzy.git` | Multi-platform messaging bridge for WhatsApp & Telegram |
| 11 | `Whiz-ID` | `branding-and-canvas-fixes-17658962454335772333` | `https://github.com/whizpoints/Whiz-ID.git` | Whiz-ID canvas renderer and card layout system |
| 12 | `whiz-id-data-collection` | `main` | `https://github.com/whizpoints/whiz-id-data-collection.git` | Identity intake forms and client document collection |
| 13 | `whizplay-arena` | `main` | `https://github.com/whizpoints/whizplay-arena.git` | WhizPlay interactive gaming arena and leaderboards |
| 14 | `WhizPoint` | `main` | `https://github.com/whizpoints/whizpoint_solution.git` | WhizPoint Solutions corporate services portal |
| 15 | `whizpoint-email-worker` | `main` | `https://github.com/whizpoints/whizpoint-email-worker.git` | Brevo SMTP transactional email delivery worker |
| 16 | `whizpoint-main` | `main` | `https://github.com/whizpoints/whizpoint.git` | Core Whizpoint production application hub |
| 17 | `Whiz_POS-master` | `main` | `https://github.com/whizpoints/Whiz.POS.m.git` | Enterprise Point of Sale (POS) retail & inventory suite |
| 18 | `fix\Whiz_POS-master` | `master` | `https://github.com/whizpoints/Whiz_POS.git` | POS hotfix and maintenance workspace |
| 19 | `checkout` | `main` | `https://github.com/whizpoints/checkout.git` | Whizpoint Checkout payment links, M-Pesa and PayPal checkout platform |
| 20 | `infra-ledger` | `main` | `https://github.com/whizpoints/infra-ledger.git` | Infrastructure ledger records and reporting service |
| 21 | `whizpoint-api` | `main` | `https://github.com/whizpoints/whizpoint-api.git` | Whizpoint WhatsApp Messaging API - sessions, API keys and webhooks (private repo) |
| 22 | `public` | `main` | `https://github.com/whizpoints/public-assets.git` | Stock/catalog images cloned into the `public` folder (private repo) |

---

## 🛠️ Requirements & System Compatibility

- **Operating System:** Windows 10 / Windows 11 (64-bit)
- **Permissions:** Standard user (administrator rights only requested if silently running an MSI installer)
- **PowerShell:** Version 5.1 or later (pre-installed on Windows 10/11)
- **Node.js:** Stable LTS (v20+ / v22+)
- **Git:** Git for Windows (2.x+)

---

© 2026 Whizpoint Solutions. All rights reserved.
