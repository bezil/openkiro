# 🚀 OpenKiro: Kiro CLI for Termux/Android

OpenKiro is a lightweight wrapper that allows the **Kiro CLI** to run seamlessly on Android devices via Termux. It uses `proot` to create a compatible Linux environment, solving the common SSL certificate, DNS resolution, and library errors (`invalid ELF header`) that occur when running the CLI directly in Termux.

## 📋 Prerequisites

Before using OpenKiro, ensure you have the following installed:

1. **Termux**
2. **proot**: Install via `pkg install proot`
3. **Kiro CLI Binary**: Installed in `~/.local/bin/kiro-cli`
4. **A Linux RootFS**: This script is pre-configured for Ubuntu installations via `udroid` (located at `/data/data/com.termux/files/usr/var/lib/udroid/installed-filesystems/udroid-jammy-xfce4`). If you use a different path, edit the `ROOTFS_PATH` variable inside `kiro-run.sh`.

## 🛠️ Installation

1. Clone the repository to your Termux home directory:
   ```bash
   git clone https://github.com/bezil/openkiro.git ~/openkiro
   cd ~/openkiro
   ```

2. Run the installation script:
   ```bash
   bash install.sh
   ```

3. Refresh your terminal:
   ```bash
   source ~/.bashrc
   ```

## 🚀 Usage

### 1. Login (First time only)
Since Android browsers cannot always be opened automatically from a proot environment, use the **Device Flow** for a smooth login:
```bash
openkiro login --use-device-flow
```
- Copy the URL provided in the terminal.
- Open it in your browser and enter the 8-character code.
- Once you see "Success", return to Termux.

### 2. Start Chatting
To launch the AI, run:
```bash
openkiro chat
```

**Pro Tip:** If you experience a TUI crash (Permission Denied/EACCES), use the stable legacy interface:
```bash
openkiro chat --legacy-ui
```

## ⚙️ Customization
If your Ubuntu rootfs is in a different location, simply open `kiro-run.sh` in a text editor and update the `ROOTFS_PATH` variable.
