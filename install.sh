#!/usr/bin/env bash
# install.sh — Télécharge et installe la dernière release .deb d'Upgrade Assistant (Linux Mint / Ubuntu / Debian)
set -euo pipefail

REPO="eminauxbjk-gif/upgrade-assistant-dist"
API_URL="https://api.github.com/repos/${REPO}/releases/latest"
FALLBACK_URL="https://github.com/${REPO}/releases/download/v0.2.0/upgrade-assistant_0.2.0_amd64.deb"

TMP_DIR=""
cleanup() {
    if [ -n "$TMP_DIR" ] && [ -d "$TMP_DIR" ]; then
        rm -rf "$TMP_DIR"
    fi
}
trap cleanup EXIT

info() { printf '\033[1;32m[Upgrade]\033[0m %s\n' "$1"; }
warn() { printf '\033[1;33m[Attention]\033[0m %s\n' "$1"; }
err()  { printf '\033[1;31m[Erreur]\033[0m %s\n' "$1" >&2; }

if [ "$(uname -s)" != "Linux" ]; then
    err "Cet installateur fonctionne uniquement sous Linux."
    exit 1
fi

if ! command -v apt-get >/dev/null 2>&1 || ! command -v dpkg >/dev/null 2>&1; then
    err "apt-get et dpkg sont requis (Linux Mint, Ubuntu ou Debian)."
    exit 1
fi

ARCH="$(dpkg --print-architecture)"
if [ "$ARCH" != "amd64" ]; then
    err "Architecture non supportée : $ARCH (seul amd64 est pris en charge)."
    exit 1
fi

TMP_DIR="$(mktemp -d)"
DEB_PATH="$TMP_DIR/upgrade-assistant.deb"

info "Recherche de la dernière version sur GitHub ($REPO)..."
DEB_URL=""
if command -v curl >/dev/null 2>&1; then
    DEB_URL="$(curl -fsSL "$API_URL" 2>/dev/null | grep -Eo 'https://[^"]+_amd64\.deb' | head -n 1 || true)"
elif command -v wget >/dev/null 2>&1; then
    DEB_URL="$(wget -qO- "$API_URL" 2>/dev/null | grep -Eo 'https://[^"]+_amd64\.deb' | head -n 1 || true)"
else
    err "curl ou wget est requis pour télécharger le paquet."
    exit 1
fi

if [ -z "$DEB_URL" ]; then
    warn "Impossible de lire la dernière release via l'API GitHub, utilisation de l'URL directe v0.2.0."
    DEB_URL="$FALLBACK_URL"
fi

info "Téléchargement de $DEB_URL ..."
if command -v curl >/dev/null 2>&1; then
    curl -fL --progress-bar "$DEB_URL" -o "$DEB_PATH"
else
    wget --show-progress -O "$DEB_PATH" "$DEB_URL"
fi

info "Installation du paquet .deb (mot de passe administrateur requis)..."
sudo apt-get update
if ! sudo apt install -y "$DEB_PATH"; then
    warn "Repli sur dpkg + résolution automatique des dépendances..."
    sudo dpkg -i "$DEB_PATH" || true
    sudo apt-get install -f -y
fi

echo ""
info "Upgrade Assistant est installé !"
info "Lancez-le depuis le menu Applications ou avec : upgrade-assistant"
info "Configuration optionnelle (.env / clé Gemini) : ~/.local/share/upgrade-assistant/.env"
