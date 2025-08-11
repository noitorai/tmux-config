#!/usr/bin/env bash
set -euo pipefail

# Bootstrap tmux config on Ubuntu 24.04.
# - Installs required packages
# - Clones TPM to XDG config path
# - Starts a temporary tmux server and installs plugins

CONF_PATH="${XDG_CONFIG_HOME:-$HOME/.config}/tmux/tmux.conf"
PLUGIN_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/tmux/plugins"
TPM_DIR="$PLUGIN_DIR/tpm"

echo "[bootstrap] Updating apt and installing prerequisites (sudo required)..."
sudo apt-get update -y
sudo apt-get install -y tmux git xsel build-essential cmake

mkdir -p "$PLUGIN_DIR"
if [ ! -d "$TPM_DIR" ]; then
  echo "[bootstrap] Cloning TPM to $TPM_DIR ..."
  git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
else
  echo "[bootstrap] TPM already present at $TPM_DIR"
fi

echo "[bootstrap] Spawning temporary tmux server and installing plugins..."
tmux -L bootstrap -f "$CONF_PATH" new -d -s bootstrap || true
"$TPM_DIR/bin/install_plugins" || true
"$TPM_DIR/bin/update_plugins" || true
tmux -L bootstrap kill-server || true

echo "[bootstrap] Done. Start tmux normally and enjoy the config!"

