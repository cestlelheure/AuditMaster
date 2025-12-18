# 🎮 Audit Master

<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)"
          srcset="Jeu/Autit/Code-godot/Assets/Images/Logo/Logo-blanc.png">
  <source media="(prefers-color-scheme: light)"
          srcset="Jeu/Autit/Code-godot/Assets/Images/Logo/Logo-noir.png">
  <img alt="Audit Master"
       src="Jeu/Autit/Code-godot/Assets/Images/Logo/Logo-noir.png">
</picture>

**Un simulateur d'audit pédagogique développé par Fork Games**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE.txt)
[![Godot Engine](https://img.shields.io/badge/Godot-4.x-blue?logo=godot-engine)](https://godotengine.org/)
[![GDScript](https://img.shields.io/badge/Language-GDScript-green)](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html)

</div>

---

## 📋 Table des matières

- [Présentation du projet](#-présentation-du-projet)
- [Équipe](#-équipe)
- [Captures d'écran](#-captures-décran)
- [Fonctionnalités](#-fonctionnalités)
- [Comment jouer](#-comment-jouer)
- [Installation et exécution](#-installation-et-exécution)
- [Architecture technique](#-architecture-technique)
- [Licence](#-licence)
- [Remerciements](#-remerciements)

---

## 🎯 Présentation du projet

**Audit Master** est un jeu vidéo éducatif qui plonge le joueur dans la peau d'un **auditeur débutant** au sein d'une université. L'objectif ?  Réaliser un audit complet de l'établissement en parcourant ses différents pôles, tout en développant ses compétences professionnelles et en maintenant sa crédibilité. 

### Objectifs pédagogiques

Ce simulateur a été conçu pour enseigner :

- 📊 **La planification d'un audit** : Organiser méthodiquement l'ordre de passage dans les différents services
- 🤝 **L'importance de l'image professionnelle** : Comprendre comment la confiance et la compétence perçues influencent la qualité des échanges
- 🎯 **La gestion des priorités** : Identifier les zones critiques et adapter sa stratégie
- 📝 **La prise de décision** : Faire les bons choix face à des situations d'audit variées

> 📚 **Référence pédagogique** : Ce projet s'appuie sur l'expertise de Romain Boully, responsable du service audit interne de l'Université de Strasbourg (Unistra).

---

## 👥 Équipe

**Fork Games** - Projet T3

| Membre | Rôle |
|--------|------|
| Arthur ALEXANDRE | Développeur |
| Andy PHAN | Développeur |
| Ilian AKGUL | Développeur |
| Omar Farouk LASFAR | Développeur |

---

## 📸 Captures d'écran

<div align="center">

| Écran d'accueil |
|:---------------:|
| ![Menu d'accuiel](Jeu/Autit/Code-godot/Assets/ScreenReadme/EcranAccueil.png) |
| *Menu principal & Navigation* |

| Carte de l'université | Choix du Personnage | 
| :---------------------:| :---------------:|
| ![Interface choix Universite](Jeu/Autit/Code-godot/Assets/ScreenReadme/EcranChoixUniversite.png) | ![Interface Choix Personnage](Jeu/Autit/Code-godot/Assets/ScreenReadme/EcranChoixPersonnage.png) |
| *Exploration des bâtiments* | *Choix d'un personnage* |

| Écran principal | Système de QCM | 
| :---------------:| :---------------:|
| ![Ecran principal](Jeu/Autit/Code-godot/Assets/ScreenReadme/EcranPrincipal.png) | ![Interface QCM](Jeu/Autit/Code-godot/Assets/ScreenReadme/EcranQCM.png) |
| *Exploration de la carte* | *Prise de décision durant l'audit* |



</div>

---

## ✨ Fonctionnalités

### 🎮 Gameplay

- **8 pôles à auditer** : CROUS, Bibliothèque, Informatique, Restaurant Universitaire, Orientation, Infirmerie, Services Administratifs, SUAPS
- **Système de QCM** : Prenez des décisions stratégiques durant chaque audit
- **Exploration stratégique** : Découvrez l'état des pôles adjacents en progressant
- **Difficulté dynamique** : Plus un pôle est en mauvaise santé, plus la récompense est élevée

### 📊 Système de progression

| Statistique | Description |
|-------------|-------------|
| 💪 **Compétence** | Votre expertise technique d'auditeur |
| ⭐ **Crédibilité** | La confiance que l'organisation vous accorde |
| 💚 **Confiance** | Augmente avec vos réussites, débloque des bonus |
| ❤️ **Points de vie** | Votre endurance - épuisement = défaite |
| 🏆 **Route du succès** | Progression globale vers la victoire (100%) |

### 👤 Profils de personnage

Choisissez votre style de jeu parmi 4 profils uniques :

| Profil | Avantage |
|--------|----------|
| 🗣️ **Sociable et aimable** | Progression de la confiance plus rapide |
| 🔧 **Expert technique** | Bonus initial en compétences |
| 🔍 **Analyste de génie** | Visualise la santé des pôles voisins |
| 🛡️ **Résistant** | Plus de points de vie |

### 🎚️ Niveaux de difficulté

- **Facile** : Idéal pour découvrir le jeu
- **Moyen** : Équilibre entre défi et apprentissage
- **Difficile** : Pour les auditeurs aguerris

---

## 🕹️ Comment jouer

### Démarrage rapide

1. **Lancez le jeu** et sélectionnez "Nouvelle partie"
2. **Choisissez votre université** (niveau de difficulté)
3. **Sélectionnez votre profil** d'auditeur
4. **Explorez la carte** et cliquez sur un pôle pour lancer un audit

### Déroulement d'un audit

```
1️⃣ Sélection du pôle → Vérification des prérequis de compétence
                              ↓
2️⃣ Ordre de mission → Lecture du contexte et des indices
                              ↓
3️⃣ QCM de décisions → Répondez aux questions stratégiques
                              ↓
4️⃣ Résultat → ✅ Réussite = Récompenses + Progression
              ❌ Échec = Perte de vie + Impact statistiques
```

### Conditions de victoire et défaite

| 🏆 Victoire | 💀 Défaite |
|-------------|------------|
| Atteindre 100% sur la Route du Succès | Points de vie épuisés |

> 💡 **Conseil** : La santé des pôles n'est pas visible directement.  Analysez les indices pour identifier les zones à risque ! 

---

## 🔧 Installation et exécution

### Prérequis

- [Godot Engine 4.x](https://godotengine.org/download/) installé sur votre machine

### Installation

1. **Clonez le repository**
   ```bash
   git clone https://github. com/cestlelheure/AuditMaster.git
   cd AuditMaster
   ```

2. **Ouvrez le projet dans Godot**
   ```bash
   # Lancez Godot Engine et importez le projet
   # Naviguez vers : Jeu/Autit/Code-godot/
   ```

3. **Lancez le jeu**
   - Appuyez sur `F5` ou cliquez sur le bouton ▶️ Play

### Build (Export)

Pour créer un exécutable :
1. Allez dans `Projet > Exporter... `
2.  Sélectionnez votre plateforme cible (Windows, Linux, macOS, Web)
3.  Cliquez sur `Exporter le projet`

---

## 🏗️ Architecture technique

### Structure du projet

```
AuditMaster/
├── 📄 README.md
├── 📄 LICENSE.txt
├── 📄 e19_License.pdf
├── 🖼️ schema.jpg
│
└── 📁 Jeu/
    └── 📁 Autit/
        └── 📁 Code-godot/
            ├── 📄 project.godot            # Configuration principale du projet
            ├── 📜 Global.gd                # Singleton : variables globales
            ├── 📜 CityData.gd              # Classe : définition des données d'une ville
            │
            ├── 📁 Assets/                  # Ressources artistiques
            │   ├── 📁 Images/              # Fonds (Villes, Pôles), Logos, UI
            │   ├── 📁 Police/              # Polices de caractères (Exo, Ubuntu)
            │   ├── 📁 Sounds/              # Effets sonores (Pop, Ambiance)
            │   └── 📁 Video/               # Cinématiques de victoire/accueil
            │
            └── 📁 Scenes/                  # Scènes (.tscn) et scripts (.gd)
                ├── 📁 Questions_Villes/    # Données spécifiques par université
                │   ├── 📜 DataBordeaux.gd
                │   ├── 📜 DataMarseille.gd
                │   ├── 📜 DataParis.gd
                │   ├── 📜 DataRennes.gd
                │   └── 📜 DataStrasbourg.gd
                │
                ├── 🎬 EcranAccueil.tscn    # Menu principal
                ├── 🎬 ScenePrincipale.tscn # Cœur du jeu (Main Loop)
                ├── 🎬 ChoixPersonnage.tscn # Sélection de l'avatar
                ├── 🎬 selection_universite.tscn # Choix du niveau
                ├── 🎬 Victoire.tscn        # Écran de fin
                ├── 🎬 Defaite.tscn         # Game Over
                │
                ├── 📜 QuestionManager.gd   # Singleton : gestionnaire de QCM
                ├── 📜 PlayerStats.gd       # Singleton : statistiques du joueur
                ├── 📜 GameManager.gd       # Logique de déroulement de partie
                ├── 📜 audio_control.gd     # Gestionnaire audio
                └── 📜 credits.gd           # Logique de l'écran de crédits
```

### Technologies utilisées

| Technologie | Usage |
|-------------|-------|
| **Godot Engine 4.x** | Moteur de jeu |
| **GDScript** | Langage de programmation (100%) |
| **Signaux Godot** | Communication entre composants |

### Patterns de conception

- **Singleton** : `PlayerStats` pour la gestion globale des données joueur
- **Signal Pattern** : Communication événementielle (`stats_updated`, `audit_reussi`)
- **Scene Management** : Navigation fluide entre les écrans

---

## 📜 Licence

Ce projet est distribué sous licence **MIT**. 

```
MIT License - Copyright (c) 2025 Fork Games

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software. 
```

Voir le fichier [LICENSE.txt](LICENSE.txt) pour plus de détails. 

---

## 🙏 Remerciements

- **Romain Boully** - Responsable du service audit interne de l'Unistra, pour son expertise et ses conseils pédagogiques
- **L'équipe Godot** - Pour ce moteur de jeu open source extraordinaire
- **Nos enseignants** - Pour leur accompagnement tout au long du projet

---

<div align="center">

**Développé avec ❤️ par Fork Games**

[🐛 Signaler un bug](https://github.com/cestlelheure/AuditMaster/issues) · [💡 Proposer une fonctionnalité](https://github.com/cestlelheure/AuditMaster/issues)

</div>