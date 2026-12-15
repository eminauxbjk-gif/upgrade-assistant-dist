# Upgrade v0.1.0-beta — Assistant de bureau incarné (Distribution binaire)

Application Linux native compilée (Nuitka C) incarnant le Mécamorphe Galvanique **Upgrade** :
- Moteur physique 2D 60 FPS, rig vectoriel et calques SVG Ben 10 Classic.
- Contrôle PC sécurisé par Vision (`mss` + Gemini Flash + `xdotool`) avec KillSwitch global `Échap` et détection `polkit`/`sudo`.
- Écoute vocale locale française (`Hey Upgrade` via Vosk) et synthèse modulée (`edge-tts` + `ffmpeg`).
- Pont vocal Discord réversible (`pactl`), radar système & réseau, coffre à fichiers et routines `/go`.

> **Distribution binaire propriétaire (code source fermé)** — aucun code source `.py` n'est inclus.

## Installation

### Option 1 — Via le paquet `.deb` (Ubuntu / Linux Mint / Debian amd64)

```bash
sudo apt install ./upgrade-assistant_0.1.0-beta_amd64.deb
upgrade-assistant
```

### Option 2 — Via le script `install.sh` (depuis les Releases)

```bash
chmod +x install.sh && ./install.sh
```

## Configuration utilisateur

Les données utilisateur restent stockées en local dans `~/.local/share/upgrade-assistant/` (ou `$UPGRADE_DATA_DIR`) :
- `.env` : renseigner `GEMINI_API_KEY=...` (optionnel si Ollama local est actif).
- `models/vosk-model-small-fr-0.22/` : modèle vocal français Vosk (optionnel).

---

    // eminaux // 2026
