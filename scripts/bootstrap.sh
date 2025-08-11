#!/usr/bin/env bash
set -euo pipefail

# Bootstrap tmux config on Ubuntu 24.04.
# - Installs required packages
# - Optional: installs HackGen NF (Nerd Font)
# - Clones TPM to XDG config path
# - Starts a temporary tmux server and installs plugins

CONF_PATH="${XDG_CONFIG_HOME:-$HOME/.config}/tmux/tmux.conf"
PLUGIN_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/tmux/plugins"
TPM_DIR="$PLUGIN_DIR/tpm"

INSTALL_HACKGEN=false
HACKGEN_VARIANT="HackGen_NF"   # or HackGen35_NF
HACKGEN_VERSION=""             # empty uses latest release

for arg in "$@"; do
  case "$arg" in
    --install-hackgen|--install-nerd-font)
      INSTALL_HACKGEN=true
      ;;
    --hackgen-variant=*)
      HACKGEN_VARIANT="${arg#*=}"
      ;;
    --hackgen-version=*)
      HACKGEN_VERSION="${arg#*=}"
      ;;
  esac
done

echo "[bootstrap] Updating apt and installing prerequisites (sudo required)..."
sudo apt-get update -y
sudo apt-get install -y tmux git xsel build-essential cmake

if $INSTALL_HACKGEN; then
  echo "[bootstrap] Installing HackGen NF (variant: ${HACKGEN_VARIANT}) ..."
  sudo apt-get install -y unzip fontconfig curl
  FONT_DIR="$HOME/.local/share/fonts/HackGen-NF/${HACKGEN_VARIANT}"
  mkdir -p "$FONT_DIR"
  if [ -n "$HACKGEN_VERSION" ]; then
    ZIP_URL="https://github.com/yuru7/HackGen/releases/download/${HACKGEN_VERSION}/${HACKGEN_VARIANT}.zip"
  else
    ZIP_URL="https://github.com/yuru7/HackGen/releases/latest/download/${HACKGEN_VARIANT}.zip"
  fi
  TMP_ZIP="$(mktemp /tmp/hackgen.XXXXXX.zip)"
  if curl -fL "$ZIP_URL" -o "$TMP_ZIP"; then
    unzip -o "$TMP_ZIP" -d "$FONT_DIR" >/dev/null
    rm -f "$TMP_ZIP"
    fc-cache -f >/dev/null || true
    echo "[bootstrap] HackGen NF installed to $FONT_DIR"
    echo "[bootstrap] Set your terminal font to: HackGen NF (${HACKGEN_VARIANT})"
  else
    echo "[bootstrap] Failed to download HackGen NF from $ZIP_URL" >&2
  fi
fi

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
