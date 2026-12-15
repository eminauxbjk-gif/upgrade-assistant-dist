# Upgrade — Assistant de bureau Linux (Ben 10)

Un assistant de bureau IA pour Linux Mint / Ubuntu / Debian qui incarne le Mécamorphe Galvanique **Upgrade** :
moteur physique 2D, voix transformée, wake word français local (Vosk), contrôle PC sécurisé par vision et pont vocal Discord.

> **Distribution binaire fermée (Freeware / Propriétaire)** : ce dépôt distribue uniquement l'installateur et les paquets binaires `.deb`. Le code source est fermé et propriétaire. L'utilisation personnelle est gratuite ; toute copie, modification, décompilation ou revente est interdite (voir [LICENSE](LICENSE)).

## Fonctionnalités clés

- Avatar interactif avec moteur physique 2D (états, émotions, interactions tactiles, ancrage automatique sur la barre des tâches)
- Sécurité intégrée : kill switch `Échap`, détection `polkit`/`sudo`, niveaux de confirmation
- Wake word français local (« Hey Upgrade ») via Vosk (optionnel)
- Contrôle PC par Vision et assistance IA (Gemini API ou Ollama local)
- Pont audio Discord (micro virtuel PulseAudio / PipeWire)
- Interface 100 % française

## Installation simple (Linux Mint / Ubuntu / Debian 64 bits)

### Option 1 — En une commande (`install.sh`)

```bash
curl -fsSL https://raw.githubusercontent.com/eminauxbjk-gif/upgrade-assistant-dist/main/install.sh | bash
```

Le script télécharge automatiquement le dernier paquet `.deb` depuis les **Releases** GitHub et l'installe avec ses dépendances système.

### Option 2 — Téléchargement manuel du `.deb`

1. Rendez-vous sur la page **[Releases](https://github.com/eminauxbjk-gif/upgrade-assistant-dist/releases/latest)** et téléchargez `upgrade-assistant_0.2.0_amd64.deb`.
2. Installez le paquet dans un terminal :

```bash
sudo apt install ./upgrade-assistant_0.2.0_amd64.deb
```

## Lancement & Configuration

- Lancez **Upgrade Assistant** depuis le menu Applications ou via un terminal :
  ```bash
  upgrade-assistant
  ```
- **Clé Gemini (optionnelle)** : pour activer l'IA cloud, créez ou éditez `~/.local/share/upgrade-assistant/.env` et ajoutez :
  ```env
  GEMINI_API_KEY=votre_cle_ici
  ```
- **Modèle vocal français Vosk (optionnel)** : placez le dossier `vosk-model-small-fr-0.22` dans `~/.local/share/upgrade-assistant/models/` pour activer « Hey Upgrade ».

## Licence

Logiciel propriétaire gratuit pour un usage personnel (**Tous droits réservés**).
Toute reproduction, distribution non autorisée, modification, décompilation ou revente est strictement interdite. Consultez [LICENSE](LICENSE) pour les conditions complètes.

---

    // eminaux // 2026
