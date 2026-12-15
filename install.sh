#!/usr/bin/env bash
# Script d'installation de Upgrade (distribution binaire .deb)
# Copyright (c) 2026 eminaux // 2026
set -euo pipefail

REPO="eminauxbjk-gif/upgrade-assistant-dist"
DIRECT_URL="https://github.com/${REPO}/releases/latest/download/upgrade-assistant_0.1.0-beta_amd64.deb"
API_URL="https://api.github.com/repos/${REPO}/releases/latest"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "=== Upgrade — Installation binaire (eminaux // 2026) ==="

resolve_url() {
  if command -v curl >/dev/null 2>&1; then
    if curl -fsIL "$DIRECT_URL" >/dev/null 2>&1; then
      echo "$DIRECT_URL"
      return 0
    fi
    curl -fsSL "$API_URL" | grep -oE 'https://[^"]+\.deb' | head -n 1 || true
  elif command -v wget >/dev/null 2>&1; then
    if wget -q --spider "$DIRECT_URL" >/dev/null 2>&1; then
      echo "$DIRECT_URL"
      return 0
    fi
    wget -qO- "$API_URL" | grep -oE 'https://[^"]+\.deb' | head -n 1 || true
  else
    echo "Erreur : curl ou wget est requis." >&2
    return 1
  fi
}

DL_URL="$(resolve_url)"
if [[ -z "${DL_URL:-}" ]]; then
  echo "Aucun paquet .deb publié trouvé dans les Releases de ${REPO}." >&2
  exit 1
fi

DEB_PATH="${TMP_DIR}/$(basename "$DL_URL")"
echo "Téléchargement de ${DL_URL}..."
if command -v curl >/dev/null 2>&1; then
  curl -fL "$DL_URL" -o "$DEB_PATH"
else
  wget -O "$DEB_PATH" "$DL_URL"
fi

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
