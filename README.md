# Upgrade v0.1.1-beta — Assistant de bureau incarné (Linux)

> **Version binaire gratuite à l'usage personnel, code source fermé et propriétaire (PySide6 / LGPL).**

Upgrade est un assistant de bureau Linux (X11 / Linux Mint / Ubuntu / Debian) incarnant le Mécamorphe Galvanique :
- Moteur physique 2D 60 FPS et calques SVG Ben 10 Classic.
- Contrôle PC sécurisé par Vision (`mss` + Gemini + `xdotool`) avec KillSwitch global `Échap` et détection `polkit`/`sudo`.
- Écoute vocale locale française (`Hey Upgrade` via Vosk) et synthèse modulée (`edge-tts` + `ffmpeg`).
- Pont vocal Discord réversible (`pactl`), radar système & réseau, coffre à fichiers et routines `/go`.
- Démarrage automatique en session graphique et exécution permanente en arrière-plan.

## Installation

Page des Releases : <https://github.com/eminauxbjk-gif/upgrade-assistant-public/releases>

### Option 1 — En une commande via `install.sh` (Ubuntu / Linux Mint / Debian `amd64`)

```bash
curl -fsSL https://raw.githubusercontent.com/eminauxbjk-gif/upgrade-assistant-public/main/install.sh | bash
```

Le script télécharge `upgrade-assistant_0.1.1-beta_amd64.deb` ainsi que `SHA256SUMS.txt`, vérifie l'empreinte SHA-256 avant installation, installe le paquet, configure `~/.config/autostart/upgrade-assistant.desktop` et lance Upgrade en arrière-plan.

### Option 2 — Téléchargement direct du paquet `.deb`

Téléchargez `upgrade-assistant_0.1.1-beta_amd64.deb` et `SHA256SUMS.txt` depuis la [dernière Release](https://github.com/eminauxbjk-gif/upgrade-assistant-public/releases/latest), vérifiez le hash puis installez :

```bash
sha256sum -c SHA256SUMS.txt
sudo apt install ./upgrade-assistant_0.1.1-beta_amd64.deb
upgrade-assistant
```

## Configuration utilisateur

Les données locales sont stockées dans `~/.local/share/upgrade-assistant/` (ou `$UPGRADE_DATA_DIR`) :
- `.env` : renseigner `GEMINI_API_KEY=...` (optionnel si Ollama local est actif).
- `models/vosk-model-small-fr-0.22/` : modèle vocal français Vosk (optionnel).

## Vie privée

**Synthèse vocale :** le texte à prononcer est envoyé, via edge-tts, à un service en ligne de Microsoft.
 et données

- **Agent Vision** : lorsqu'il est déclenché, le module Vision capture l'écran et l'envoie à l'API **Google Gemini** pour analyser l'interface.
- **Clé API personnelle** : l'utilisateur fournit sa propre clé `GEMINI_API_KEY` dans `~/.local/share/upgrade-assistant/.env` (aucune clé n'est fournie ou stockée par l'auteur).
- **Contrôle souris / clavier** : les actions à l'écran passent par `xdotool`, protégées par des niveaux de sécurité et un arrêt d'urgence global sur la touche `Échap`.
- **Recommandation** : par sécurité, n'utilisez pas l'agent Vision sur des écrans contenant des mots de passe, données bancaires ou informations confidentielles sensibles.

## Licence, Contact & Mentions légales

Distribué sous licence propriétaire stricte — voir [LICENSE (texte en anglais)](LICENSE) et [NOTICE.txt](NOTICE.txt).
Usage personnel uniquement. Copie, modification, décompilation, rétro-ingénierie, redistribution, revente et entraînement d'IA interdits.

Pour toute demande de licence commerciale ou signalement : ouvrir une Issue sur <https://github.com/eminauxbjk-gif/upgrade-assistant-public/issues>.

> **Avertissement (Projet fan)** : Projet fan non officiel, non affilié à Cartoon Network, Warner Bros. Discovery ou Man of Action. "Ben 10" et "Upgrade" sont des marques de leurs propriétaires respectifs. Ce projet est une création personnelle à but non lucratif, distribué sans garantie.

---

    eminaux // 2026


**Démarrage automatique :** l'installateur demande confirmation avant d'activer le démarrage automatique. L'option `--no-autostart` permet de l'installer sans démarrage automatique.
