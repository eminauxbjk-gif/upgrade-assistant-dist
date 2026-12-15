# Upgrade v0.1.0-beta — Assistant de bureau incarné (Linux)

> **Version binaire gratuite à l'usage personnel, code source fermé et propriétaire.**

Upgrade est un assistant de bureau Linux (X11 / Linux Mint / Ubuntu / Debian) incarnant le Mécamorphe Galvanique :
- Moteur physique 2D 60 FPS et calques SVG Ben 10 Classic.
- Contrôle PC sécurisé par Vision (`mss` + Gemini + `xdotool`) avec KillSwitch global `Échap` et détection `polkit`/`sudo`.
- Écoute vocale locale française (`Hey Upgrade` via Vosk) et synthèse modulée (`edge-tts` + `ffmpeg`).
- Pont vocal Discord réversible (`pactl`), radar système & réseau, coffre à fichiers et routines `/go`.
- Démarrage automatique en session graphique et exécution permanente en arrière-plan.

## Installation

Page des Releases : <https://github.com/eminauxbjk-gif/upgrade-assistant-dist/releases>

### Option 1 — En une commande via `install.sh` (Ubuntu / Linux Mint / Debian `amd64`)

```bash
curl -fsSL https://raw.githubusercontent.com/eminauxbjk-gif/upgrade-assistant-dist/main/install.sh | bash
```

Ou depuis un clone / téléchargement du script :

```bash
chmod +x install.sh && ./install.sh
```

### Option 2 — Téléchargement direct du paquet `.deb`

Téléchargez `upgrade-assistant_0.1.0-beta_amd64.deb` depuis la [dernière Release](https://github.com/eminauxbjk-gif/upgrade-assistant-dist/releases/latest), puis installez-le :

```bash
sudo apt install ./upgrade-assistant_0.1.0-beta_amd64.deb
upgrade-assistant
```

## Configuration utilisateur

Les données locales sont stockées dans `~/.local/share/upgrade-assistant/` (ou `$UPGRADE_DATA_DIR`) :
- `.env` : renseigner `GEMINI_API_KEY=...` (optionnel si Ollama local est actif).
- `models/vosk-model-small-fr-0.22/` : modèle vocal français Vosk (optionnel).

## Licence & Mentions légales

Distribué sous licence propriétaire stricte — voir [LICENSE](LICENSE) et [NOTICE.txt](NOTICE.txt).
Usage personnel uniquement. Copie, modification, décompilation, rétro-ingénierie, redistribution, revente et entraînement d'IA interdits.

> **Avertissement (Projet fan)** : Projet fan non officiel, non affilié à Cartoon Network, Warner Bros. Discovery ou Man of Action. "Ben 10" et "Upgrade" sont des marques de leurs propriétaires respectifs. Ce projet est une création personnelle à but non lucratif, distribué sans garantie.

---

    eminaux // 2026
