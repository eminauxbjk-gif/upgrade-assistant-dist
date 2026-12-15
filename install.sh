#!/usr/bin/env bash
# Script d'installation de Upgrade (distribution binaire .deb + vérification SHA-256)
# Copyright (c) 2026 eminaux // 2026
set -euo pipefail

REPO="eminauxbjk-gif/upgrade-assistant-public"
DEB_NAME="upgrade-assistant_0.1.1-beta_amd64.deb"
BASE_URL="https://github.com/${REPO}/releases/latest/download"
DEB_URL="${BASE_URL}/${DEB_NAME}"
SUMS_URL="${BASE_URL}/SHA256SUMS.txt"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "=== Upgrade v0.1.1-beta — Installation binaire (eminaux // 2026) ==="

download_file() {
  local url="$1"
  local dest="$2"
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$url" -o "$dest"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$dest" "$url"
  else
    echo "Erreur : curl ou wget est requis." >&2
    return 1
  fi
}

DEB_PATH="${TMP_DIR}/${DEB_NAME}"
SUMS_PATH="${TMP_DIR}/SHA256SUMS.txt"

echo "Téléchargement de ${DEB_NAME} et SHA256SUMS.txt..."
download_file "$DEB_URL" "$DEB_PATH"
download_file "$SUMS_URL" "$SUMS_PATH"

echo "Vérification de l'intégrité SHA-256..."
(
  cd "$TMP_DIR"
  sha256sum -c SHA256SUMS.txt
)

echo "Installation via apt/dpkg..."
if command -v apt >/dev/null 2>&1; then
  sudo apt update
  sudo apt install -y "$DEB_PATH"
else
  sudo dpkg -i "$DEB_PATH" || sudo apt-get install -f -y
fi

# Démarrage automatique de session utilisateur (~/.config/autostart)
AUTOSTART_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/autostart"
mkdir -p "$AUTOSTART_DIR"
cat <<'EOF' > "${AUTOSTART_DIR}/upgrade-assistant.desktop"
[Desktop Entry]
Type=Application
Name=Upgrade
Comment=Assistant de bureau Upgrade
Exec=/usr/local/bin/upgrade-assistant
Terminal=false
X-GNOME-Autostart-enabled=true
EOF

# Lancement détaché en arrière-plan si une session graphique est active
if [[ -n "${DISPLAY:-}" || -n "${WAYLAND_DISPLAY:-}" ]]; then
  echo "Lancement d'Upgrade en arrière-plan..."
  /usr/local/bin/upgrade-assistant || true
fi

echo "Installation terminée ! Upgrade démarrera automatiquement à chaque session graphique."
