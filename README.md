# tmux config (XDG)

This repository contains a tmux configuration optimized for the XDG path `~/.config/tmux`. Plugins are not committed; they are installed on demand via TPM (tmux plugin manager). The setup provides sane defaults, vi-style copy-mode, a powerline-style status line with CPU/memory/load, and sensible keybindings (prefix is `C-z`).

## How to Use
- Reload config after edits: `tmux source-file ~/.config/tmux/tmux.conf`
- Install/update plugins in tmux: press `prefix`+`I` to install, `prefix`+`U` to update. Alternatively: `~/.config/tmux/plugins/tpm/bin/install_plugins`.
- Optional overrides: create `~/.config/tmux/local.conf` for machine-specific tweaks; it is auto-sourced if present.

## Initial Setup
1) Ensure tmux is installed and this repo lives at `~/.config/tmux`.
2) Install TPM (plugin manager):
   ```bash
   git clone https://github.com/tmux-plugins/tpm "${XDG_CONFIG_HOME:-$HOME/.config}/tmux/plugins/tpm"
   ```
3) Start tmux (`tmux`) and press `C-z` then `I` (capital i) to install plugins (`tmux-sensible`, `tmux-mem-cpu-load`).
4) If you use the powerline separators in the status line, install a Nerd Font or equivalent so glyphs render correctly.
5) Reload to confirm: `tmux source-file ~/.config/tmux/tmux.conf`. You should see the updated status and keybindings.

## Notes
- The `plugins/` directory is intentionally ignored by git (see `.gitignore`).
- Clipboard integration uses `xsel` on Linux for copy-mode; adjust in `tmux.conf` or `local.conf` if needed.

## Local Overrides
- Copy `local.conf.example` to `~/.config/tmux/local.conf` and edit.
- Common tweaks:
  - Change prefix to `C-a`.
  - Switch clipboard command (`pbcopy`, `wl-copy`, or `clip.exe`).
  - Use a simpler `status-right` if `tmux-mem-cpu-load` isn’t installed.
- Reload after changes: `tmux source-file ~/.config/tmux/tmux.conf`.

## Ubuntu 24.04 Bootstrap
- Requires packages for building `tmux-mem-cpu-load`: `build-essential` (g++/make) and `cmake`. Also installs `tmux`, `git`, and `xsel`.
- One-liner to bootstrap:
  ```bash
  bash "${XDG_CONFIG_HOME:-$HOME/.config}/tmux/scripts/bootstrap.sh"
  ```
- What it does:
  - Runs `sudo apt-get update` and installs: `tmux git xsel build-essential cmake`.
  - Clones TPM to `~/.config/tmux/plugins/tpm` if missing.
  - Starts a temporary tmux server, installs and updates plugins, then shuts down.

### Optional: Install HackGen NF (Nerd Font)
- Install the Nerd Font used by the status line glyphs:
  ```bash
  bash "${XDG_CONFIG_HOME:-$HOME/.config}/tmux/scripts/bootstrap.sh" --install-hackgen
  ```
- Options:
  - `--hackgen-variant=HackGen_NF` (default) or `HackGen35_NF`.
  - `--hackgen-version=vX.Y.Z` to pin a specific release; otherwise the latest is used.
- After install, set your terminal font to “HackGen NF”.
