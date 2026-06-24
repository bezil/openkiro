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

## 🚀 Usage & Commands

### 🔑 Authentication
| Command | Description |
| :--- | :--- |
| `openkiro login --use-device-flow` | Login via browser (recommended for Android). |
| `openkiro logout` | Sign out and clear session tokens. |

### 💬 Chatting with AI
| Command | Description |
| :--- | :--- |
| `openkiro chat` | Start a new AI session. |
| `openkiro chat --legacy-ui` | Start chat using the stable legacy interface (use this if the TUI crashes). |
| `openkiro chat --v3` | Try the next-generation V3 agent. |
| `openkiro chat --effort <level>` | Set thinking effort: `low`, `medium`, `high`, `xhigh`, `max`. |
| `openkiro chat --model <name>` | Specify a specific model to use. |

### ⚙️ Settings & Config
| Command | Description |
| :--- | :--- |
| `openkiro settings list` | List all current settings. |
| `openkiro settings open` | Open the settings file in your default editor. |

### ⌨️ In-Chat Commands
Once inside `openkiro chat`, you can use these commands:
- `/help` $\rightarrow$ Show all available chat commands.
- `/context add <file>` $\rightarrow$ Provide the AI with a specific file to read.
- `/model <name>` $\rightarrow$ Switch the AI model mid-conversation.
- `/usage` $\rightarrow$ Check your remaining credits.
- `/quit` $\rightarrow$ Exit the chat session.

## ⚙️ Customization
If your Ubuntu rootfs is in a different location, simply open `kiro-run.sh` in a text editor and update the `ROOTFS_PATH` variable.
