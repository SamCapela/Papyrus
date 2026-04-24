# 🏺 Papyrus

> Jeu Unity 3D d'extraction co-op multijoueur — ambiance Égypte Antique sombre et létale.

Références : *Lethal Company · Forewarned · Dark and Darker · Indiana Jones · Curse of the Dead Gods*.

---

## Stack

- **Unity 6 LTS** + **URP** (Render Graph activé)
- **Mirror Networking** + **Unity Relay / Lobby** (UGS free tier)
- **FMOD Studio** + plugin Unity
- **ProBuilder / ProGrids** pour le blockout, **Blender** pour le pass artistique

> **Contrainte projet** : 100% gratuit / open source / tier free suffisante. Aucune dépense sans validation des deux développeurs.

---

## Statut

Phase 0 — Pré-production (setup environnement). Aucun build jouable à ce jour.

Consulter [`CLAUDE.md`](./CLAUDE.md) pour l'état détaillé du projet, les décisions de design et les tâches en cours — c'est la **source de vérité unique** du projet, mise à jour à chaque session.

---

## Getting started (développeurs)

1. Installer [Unity Hub](https://unity.com/download) + **Unity 6 LTS** avec module *Windows Build Support*.
2. Installer [Git LFS](https://git-lfs.com) : `git lfs install`.
3. Cloner le repo : `git clone <url>`.
4. Ouvrir le dossier via Unity Hub (*Add project from disk*).
5. À l'ouverture : laisser Unity importer les packages (Mirror, FMOD, URP), relancer si besoin.
6. Lire `CLAUDE.md` avant toute contribution.

---

## Structure (cible)

```
Assets/_Project/
├── Scripts/       { Core, Player, Enemies, Temples, Loot, Progression, Network, UI }
├── Prefabs/       { Enemies, Traps, Props, Relics, FX }
├── Art/           { Models, Textures, Materials, Shaders, VFX }
├── Audio/         { Music, SFX, Ambiance }
├── Scenes/        { MainMenu, WorldMap, Temples }
└── ScriptableObjects/ { EnemyData, RelicData, TrapData, TempleConfig }
```

---

## Workflow Git

- `main` → stable, builds publiables uniquement
- `develop` → intégration continue
- `feature/xxx` → une feature = une branche, PR vers `develop`

## Licence

Propriétaire — tous droits réservés aux deux développeurs du projet.
