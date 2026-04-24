# PAPYRUS — CLAUDE.MD — Fichier de Suivi Projet

> Jeu Unity 3D d'extraction co-op multijoueur — ambiance Égypte Antique sombre et létale.
> Références : Lethal Company · Forewarned · Dark and Darker · Indiana Jones · Curse of the Dead Gods.
> **Contrainte absolue : 100% gratuit / open source / tier free suffisante.**

---

## 📅 Dernière mise à jour
**2026-04-24** — Étape 1 Phase 0 terminée : bootstrap Git du projet (`.gitignore`, `.gitattributes` avec LFS, `README.md`, script `scripts/init-git.ps1`).

## 📅 Dernière session
Session 0 : init `CLAUDE.md`.
Étape 1 : fichiers de configuration Git posés à la racine, patterns Git LFS définis pour assets binaires (images/audio/vidéo/3D/FMOD banks) en gardant `.asset/.prefab/.unity` hors LFS pour préserver le merge YAML Unity. Script PowerShell idempotent fourni pour `git init` + `git lfs install` + config locale Unity-friendly (`core.autocrlf=false`, `core.longpaths=true`, driver `unityyamlmerge` auto-détecté) + premier commit + remote GitHub optionnel.

---

## ✅ Ce qui est TERMINÉ
- [x] Master prompt v2 validé par l'équipe (vision, stack, phases, règles d'or)
- [x] `CLAUDE.md` créé à la racine du workspace
- [x] `.gitignore` Unity officiel + extensions FMOD / Rider / VS / OS
- [x] `.gitattributes` : LFS configuré pour binaires lourds, YAML Unity mergeable, EOL LF
- [x] `README.md` initial (vision, stack, getting started, workflow Git)
- [x] `scripts/init-git.ps1` : script idempotent `git init` + LFS + config locale + remote GitHub optionnel

## 🔄 En cours
- [ ] Rien en cours d'implémentation — attente exécution locale du script Git et création repo GitHub côté web.

## ⏳ À faire (prochaine session)
Ordre recommandé pour continuer Phase 0 :
- [ ] **Étape 1 finale** : créer le repo GitHub (privé) depuis le web, lancer `.\scripts\init-git.ps1 -RemoteUrl <url>` pour pousser
- [ ] **Étape 2** : installer Unity Hub + Unity 6 LTS + template URP 3D ; ouvrir le projet à la racine
- [ ] **Étape 2** : créer la structure `Assets/_Project/{Scripts,Prefabs,Art,Audio,Scenes,ScriptableObjects}` + sous-dossiers `Scripts/{Core,Player,Enemies,Temples,Loot,Progression,Network,UI}`
- [ ] **Étape 3** : importer Mirror Networking (Package Manager → Git URL `https://github.com/MirrorNetworking/Mirror.git?path=/Assets/Mirror`)
- [ ] **Étape 3** : importer FMOD Studio + plugin Unity (via .unitypackage officiel)
- [ ] **Étape 3** : setup Unity Gaming Services (Relay + Lobby, tier gratuit)
- [ ] **Étape 4** : prototype mouvement joueur — `CharacterController` + caméra FPS
- [ ] **Étape 4** : prototype `TempleTimerSystem` minimal (compte à rebours + event de fin)
- [ ] **Étape 4** : prototype interaction basique (ramasser un objet → ajouter à l'inventaire stub)
- [ ] **Étape 4** : tester 2 joueurs en réseau local (host + client via Mirror)

## 🐛 Bugs connus / Dettes techniques
- Aucun — codebase encore vide.

---

## 🏗️ Architecture actuelle
Projet non initialisé côté Unity. Stack cible :
- **Moteur** : Unity 6 LTS + URP (Render Graph activé)
- **Netcode** : Mirror Networking + Unity Relay/Lobby (UGS free tier)
- **Audio** : FMOD Studio + plugin Unity
- **Patterns cibles** : EventBus (ScriptableObject Events), State Machine ennemis+joueur, Object Pooling obligatoire pour ennemis/projectiles/VFX, ScriptableObjects pour toutes les datas, Singleton restreint à `GameManager` / `AudioManager` / `NetworkManager`.

## 🔗 Dépendances & Packages actifs
| Package | Version | Usage | Statut |
|---|---|---|---|
| Mirror Networking | À installer | Netcode host/client | ❌ pas encore ajouté |
| FMOD Unity Integration | À installer | Audio middleware | ❌ pas encore ajouté |
| Unity URP | 17.x (Unity 6) | Rendu low poly stylisé | ❌ à activer via template |
| ProBuilder | Inclus Unity | Blockout levels | ❌ pas encore activé |
| ProGrids | Inclus Unity | Alignement blockout | ❌ pas encore activé |
| Cinemachine | Inclus Unity | Caméras gameplay | ❌ pas encore activé |
| Input System | Inclus Unity | Mapping clavier/manette | ❌ pas encore activé |

## 📁 Fichiers clés à connaître
- `CLAUDE.md` (racine) — **source de vérité du projet**, à lire/mettre à jour à chaque session.
- `README.md` — entry point public du repo (vision, stack, getting started).
- `.gitignore` — exclusions Unity + FMOD + IDE + OS.
- `.gitattributes` — LFS + normalisation EOL + merge driver `unityyamlmerge`.
- `scripts/init-git.ps1` — bootstrap Git local + LFS + remote (à exécuter **une fois** le repo GitHub créé côté web).
- Arborescence cible (à créer à l'étape 2) : `Assets/_Project/Scripts/{Core,Player,Enemies,Temples,Loot,Progression,Network,UI}`, `Assets/_Project/{Prefabs,Art,Audio,Scenes,ScriptableObjects}`.

---

## 💬 Décisions de design prises
| Date | Décision | Motif | Alternatives écartées |
|---|---|---|---|
| 2026-04-24 | **Stack netcode : Mirror + Unity Relay/Lobby** | 100% gratuit, open source, host migration, NAT punchthrough inclus, communauté massive | Netcode for GameObjects (moins mature côté host migration), Photon Fusion (payant au-delà du free tier 20 CCU), FishNet (solide mais écosystème plus petit) |
| 2026-04-24 | **Style visuel : Low Poly + URP + Vertex Colors** | Perf constante 60fps, artisanal, rapide à produire, compatible atmosphère dramatique via éclairage et post-process | HDRP (overkill perfs/mobile/lisibilité), PBR classique (coût prod textures) |
| 2026-04-24 | **Audio middleware : FMOD** | Gratuit sous 200k$/an, adaptive music native, intégration Unity officielle, standard industrie | Wwise (free tier plus restrictif), audio natif Unity (pauvre en adaptive) |
| 2026-04-24 | **Level design : ProBuilder d'abord, Blender après** | Itération gameplay ultra-rapide in-editor, pass artistique différé jusqu'à validation | Blender-first (trop lent en prototypage) |
| 2026-04-24 | **Contrainte : aucune dépense sans validation des deux devs** | Projet bootstrap, contrôle strict des coûts | — |
| 2026-04-24 | **`.asset` / `.prefab` / `.unity` restent hors LFS** | YAML texte mergeable par `unityyamlmerge`, essentiel en dev duo | Tout-LFS (casse merge/diff), tout-texte (grossit le pack Git) |
| 2026-04-24 | **`core.autocrlf=false` + `eol=lf` dans `.gitattributes`** | Unity 6 tolère LF ; éviter les diffs fantômes sur merges inter-OS | `core.autocrlf=true` (problèmes avec fichiers meta) |
| 2026-04-24 | **`core.longpaths=true` obligatoire** | Unity génère des chemins > 260 car. sur Windows (Library, Packages) | Laisser par défaut (fail silencieux au checkout) |

---

## ⚠️ Points d'attention pour la prochaine session
- **Ne commencer AUCUN art final** tant que le gameplay du premier temple (Anubis 0⭐) n'est pas validé en playtest.
- **Toujours vérifier la gratuité** d'un outil ou asset avant intégration. Si une alternative libre existe, elle gagne.
- **Ne pas hardcoder** : toute donnée (ennemi, relique, piège, temple) doit passer par un ScriptableObject.
- **Penser réseau dès le début** : aucun système ne doit être conçu sans se demander comment il sera synchronisé via Mirror.
- **Pas de respawn in-wing** : ce choix impacte toutes les décisions de feedback/UX — attention à ne pas le contourner par paresse design.

---

## 📊 Progression globale
```
Phase 0 — Pré-production        ███░░░░░░░  25%
Phase 1 — Core Systems          ░░░░░░░░░░   0%
Phase 2 — Contenu & Polish      ░░░░░░░░░░   0%
Phase 3 — Contenu étendu/Net    ░░░░░░░░░░   0%
Phase 4 — Release               ░░░░░░░░░░   0%
```

**Phase 0 — Pré-production (objectif : 3-4 semaines)**
- [x] Master prompt v2 validé
- [x] `CLAUDE.md` initialisé
- [x] `.gitignore` + `.gitattributes` (Git LFS) + `README.md` + script d'init Git
- [ ] Repo GitHub créé (web) + `init-git.ps1` exécuté localement + push origin
- [ ] Unity 6 LTS + URP installé et configuré
- [ ] Mirror + FMOD installés
- [ ] Prototype mouvement + timer + extraction jouable en réseau local
- [ ] Notion GDD initialisé
- [ ] Trello backlog initialisé
- [ ] Discord server + canaux `#bugs #design #assets #playtest #claude-sessions`
- [ ] Moodboard visuel (Pinterest/Milanote)

---

## 🧭 Protocole de session (rappel permanent)

**DÉBUT DE SESSION**
1. Lire `CLAUDE.md`
2. Résumer l'état du projet en ≤ 5 lignes
3. Proposer les prochaines tâches prioritaires
4. Attendre validation avant de coder

**FIN DE SESSION / TÂCHE SIGNIFICATIVE**
1. Mettre à jour toutes les sections concernées de `CLAUDE.md`
2. Lister les fichiers modifiés/créés
3. Indiquer clairement la prochaine étape recommandée
4. Signaler tout bug introduit ou dette technique créée

---

🏺 *"Le temple ne pardonne pas les imprécisions. Chaque système doit être aussi solide que les pierres de Khéops — et chaque session documentée comme une stèle gravée dans le calcaire."*
