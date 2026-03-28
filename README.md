# Terminal Config Setup

Config files for WSL Ubuntu + Windows Terminal setup with **fastfetch**, **starship**, and custom dotfiles.

## Structure

```
config/
├── windowsTerminalConfig/
│   └── settings.json          # Windows Terminal settings
└── wslHomeConfig/
    ├── .bashrc                # Bash additions (fastfetch + starship init)
    └── .config/
        ├── starship.toml      # Starship prompt theme (Tokyo Night)
        └── fastfetch/
            └── config.jsonc   # Fastfetch layout & modules
```

---

## Prerequisites (Windows)

### 1. WSL with Ubuntu

WSL must be enabled and an **Ubuntu 22.04** distribution installed. This is the version the config targets for plug-and-play use - adapting to another Ubuntu version only requires changing `22.04` references in profile GUIDs and distribution names inside `settings.json`.

Install from PowerShell (admin) if not already set up:

```powershell
wsl --install -d Ubuntu-22.04
```

### 2. Windows Terminal

Install [Windows Terminal](https://github.com/microsoft/terminal) via winget:

```powershell
winget install --id Microsoft.WindowsTerminal -e
```

### 3. Install JetBrainsMono Nerd Font

The Windows Terminal profile uses **JetBrainsMono Nerd Font Mono**. Install it before applying the terminal settings.

1. Download from [nerdfonts.com](https://www.nerdfonts.com/font-downloads) - search for **JetBrainsMono**.
2. Extract the zip and select all `.ttf` files → right-click → **Install for all users**.

---

## Windows Terminal Settings

**1. Back up your existing settings first:**

```powershell
Copy-Item "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json" `
  "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json.bak"
```

**2. Copy the new settings:**

```powershell
Copy-Item "windowsTerminalConfig\settings.json" `
  "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
```

The settings configure:
- Default profile: **Ubuntu 22.04.5 LTS**
- Font: JetBrainsMono Nerd Font Mono 12pt medium
- Acrylic (translucent) background at 95% opacity
- `Ctrl+C` / `Ctrl+V` for copy/paste
- `Alt+Shift+D` to duplicate pane

---

## WSL Setup

Run all of the following inside your WSL Ubuntu shell.

### 1. Install Fastfetch

See the [fastfetch GitHub releases](https://github.com/fastfetch-cli/fastfetch/releases) page if the PPA commands below change.

```bash
sudo add-apt-repository ppa:zhangsongcui3371/fastfetch
sudo apt update
sudo apt install -y fastfetch
```

### 2. Install Starship

See the [Starship installation guide](https://starship.rs/guide/) if the command below changes.

```bash
curl -sS https://starship.rs/install.sh | sh
```

Answer `y` when prompted to confirm the installation path (`/usr/local/bin/starship`).

### 3. Copy Config Files

```bash
# Create config directories if they don't exist
mkdir -p ~/.config/fastfetch

# Copy starship config
cp wslHomeConfig/.config/starship.toml ~/.config/starship.toml

# Copy fastfetch config
cp wslHomeConfig/.config/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
```

### 4. Append .bashrc

```bash
cat wslHomeConfig/.bashrc >> ~/.bashrc
```

Then reload your shell:

```bash
source ~/.bashrc
```

---

## What the .bashrc Adds

| Feature | Detail |
|---|---|
| **Fastfetch on launch** | Runs fastfetch every time a terminal opens (configurable to once-per-day) |
| **Once-per-day mode** | Set `FASTFETCH_DAILY_ENABLED="true"` in `.bashrc` to only show fastfetch once daily |
| **History timestamps** | `HISTTIMEFORMAT` set to `YYYY-MM-DD HH:MM:SS` |
| **Starship prompt** | Initialized via `eval "$(starship init bash)"` |

---

## Starship Theme

The `starship.toml` uses the **Tokyo Night** palette:

| Color | Hex |
|---|---|
| Blue | `#7aa2f7` |
| Green | `#9ece6a` |
| Purple | `#bb9af7` |

Directory names are shown in **bold blue**.

---

## Fastfetch Layout

The `config.jsonc` displays a compact system info card with:
- Username @ hostname header
- OS, Kernel, Uptime, Packages
- CPU, GPU, Memory, Disk (/)
- Terminal color palette preview
