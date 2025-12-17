# Audit Master - Documentation Pédagogique

## 1. Objectifs Pédagogiques

Ce projet a été conçu comme un **Serious Game** visant à former les étudiants (et potentiellement le personnel) aux mécanismes de l'audit interne tout en leur faisant découvrir le fonctionnement de l'université.

### 🧠 Compétences Transversales (Soft Skills)

- **Planification Stratégique & Gestion des Priorités** : Le joueur ne peut pas auditer n'importe quel service n'importe quand. Il doit analyser ses statistiques actuelles (Compétence et Crédibilité) pour choisir les cibles accessibles. Cela simule la nécessité pour un auditeur de commencer par des tâches à sa portée pour construire sa légitimité.

- **Gestion de l'Image Professionnelle** : Le jeu introduit la notion de "Crédibilité". Une mauvaise réponse ou une tentative d'audit ratée entache la réputation de l'auditeur, rendant l'accès aux services de direction (Tier 4) plus difficile.

- **Prise de Décision** : Face à des situations concrètes (ex: gestion d'une fraude, sécurité informatique, règles d'examen), le joueur doit trancher rapidement en appliquant des règles logiques ou réglementaires.

### 🎓 Connaissances Métier (Hard Skills)

Le jeu transmet des connaissances factuelles sur l'environnement universitaire à travers les scénarios des QCM. Les domaines couverts incluent :

- **Vie Étudiante & Sociale (CROUS)** : Fonctionnement des bourses, règles des logements, tarification des repas.

- **Scolarité & Administration** : Compréhension des MCC (Modalités de Contrôle des Connaissances), règles de présence (TD), césure.

- **Santé & Prévention** : Rôle de la médecine universitaire, tiers-temps, confidentialité.

- **Ressources Documentaires** : Fonctionnement des BU, prêt entre bibliothèques (PEB).

## 2. Description du Jeu

### 🎮 Genre et Type

**Audit Master** est un simulateur de gestion et de stratégie en 2D avec une composante Puzzle/QCM éducative. Il s'apparente au genre du Visual Novel interactif couplé à des mécaniques de RPG léger (gestion de statistiques).

### 🌍 Univers

Le joueur incarne un auditeur junior mandaté pour évaluer la conformité et la performance des services d'une université. Le jeu se déroule sur une interface représentant la carte du campus (inspirée de villes réelles comme Paris, Strasbourg, etc.), où chaque bâtiment représente un pôle d'activité (Sport, Admin, Info, etc.).

### ⚙️ Structure Ludique

Le jeu est structuré en niveaux de difficulté (représentés par des villes) et en Tiers de progression.

- Le joueur doit valider des audits pour gagner en expérience.

- La progression n'est pas linéaire : le joueur est libre de choisir son chemin tant qu'il remplit les prérequis des bâtiments.

## 3. Actions du Joueur

Le gameplay se divise en deux phases principales : la préparation (macro-gestion) et l'exécution (micro-gestion).

### A. Phase de Préparation (Configuration)

Avant de lancer l'audit, le joueur effectue des choix stratégiques qui influencent ses statistiques de départ :

- **Choix de l'Université (Difficulté)** : Détermine le niveau de sévérité des pénalités (ex: Paris = difficulté Moyenne, pénalité -1).

- **Sélection du Profil (Avatar)** : Le joueur choisit un archétype parmi 4 classes, chacune offrant un bonus passif :
  - **Expert Technique** : Bonus initial en Compétence.
  - **Sociable** : Bonus de confiance/crédibilité.
  - **Génie Analytique** : Capacité de voir l'état des pôles voisins (mécanique de prévision).
  - **Vétéran** : Résistance accrue (PV).

### B. Phase d'Exploration (Carte)

Sur l'écran principal, le joueur interagit avec la carte interactive :

- **Analyse des Prérequis** : En cliquant sur un bâtiment, le système vérifie si les stats du joueur (Comp/Cred) sont suffisantes.

- **Sélection de Mission** : Si les prérequis sont validés, le joueur lance la procédure d'audit pour ce bâtiment spécifique.

### C. Phase d'Audit (QCM)

Une fois un bâtiment "ouvert", le cœur du jeu s'active :

- **Lecture de Scénario** : Le joueur prend connaissance d'une situation problématique (ex: "Un étudiant se blesse le dimanche", "Phishing sur la boite mail").

- **Choix de Réponse** : Sélectionner l'une des 4 options proposées pour résoudre le problème.

## 4. Informations Renvoyées au Joueur

Le jeu utilise un système de feedback complet pour guider le joueur et renforcer l'apprentissage.

### 📊 Indicateurs Visuels (HUD)

L'interface utilisateur (GameManager.gd) affiche en permanence l'état de l'auditeur :

- **Jauges de Statistiques** : Labels dynamiques affichant les valeurs actuelles de Compétence et Crédibilité. C'est le tableau de bord principal pour la prise de décision.

- **Barre de Progression** : Une ProgressBar indique le pourcentage d'avancement de l'audit global de l'université (Route du Succès).

- **Carte Dynamique** :
  - Les bâtiments audités avec succès sont grisés et désactivés visuellement pour montrer l'accomplissement.
  - Les bâtiments inaccessibles (prérequis non atteints) renvoient un feedback immédiat.

### 💬 Feedback Narratif et Pédagogique

Le système répond aux actions du joueur via des fenêtres modales (EchecPopup et panneaux QCM) :

- **En cas de Succès** : Le joueur reçoit une notification, ses statistiques augmentent (récompense définie dans les données du bâtiment), et le bâtiment est validé.

- **En cas d'Échec (Mauvaise réponse)** :
  - Application d'un Malus sur les statistiques (ex: -2 en crédibilité).
  - **Correction Pédagogique** : Une fenêtre affiche l'explication détaillée de la règle enfreinte (ex: "Juridiquement, un dispensé ne doit pas être sur le terrain..."). C'est le cœur de la boucle d'apprentissage.

- **En cas de Blocage (Prérequis)** : Une popup informe le joueur des statistiques exactes manquantes (ex: "Niveau insuffisant ! Requis : Comp 15 | Créd 12"), lui permettant d'ajuster sa stratégie pour les prochains tours.