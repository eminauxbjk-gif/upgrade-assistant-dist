#!/usr/bin/env bash
# Script d'installation de Upgrade (distribution binaire .deb)
# Copyright (c) 2026 eminaux // 2026
set -euo pipefail

REPO="eminauxbjk-gif/upgrade-assistant-dist"
API_URL="https://api.github.com/repos/${REPO}/releases/latest"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "=== Upgrade — Installation binaire (eminaux // 2026) ==="

if command -v curl >/dev/null 2>&1; then
  DL_URL="$(curl -fsSL "$API_URL" | grep -oE 'https://[^"]+\.deb' | head -n 1 || true)"
elif command -v wget >/dev/null 2>&1; then
  DL_URL="$(wget -qO- "$API_URL" | grep -oE 'https://[^"]+\.deb' | head -n 1 || true)"
else
  echo "Erreur : curl ou wget est requis." >&2
  exit 1
fi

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

echo "Installation terminée ! Lancez 'upgrade-assistant' ou utilisez le menu Applications."
