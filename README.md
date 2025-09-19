# T3

- Nom du groupe : 
- Membres du groupe :

  - Arthur ALEXANDRE
  - Andy PHAN
  - Ilian AKGUL
  - Omar Farouk LASFAR


## Présentation du projet

## Captures d'écran

## Procédures d'installation et d'exécution

## Cahier des charges

# Cahier des charges - Simulateur d'Audit (Version 2)

> Ce cahier des charges n'est pas rigide.  
> Laissez parler votre créativité et ajustez/ajoutez des éléments si vous le souhaitez.

---

## 🎯 Objectifs pédagogiques

- **Planification d’un audit** : apprendre à organiser méthodiquement l’ordre de passage dans les différents pôles de l’entreprise, afin de garantir l’exhaustivité et la qualité du rapport final.

### Objectifs pédagogiques avancés
- **Importance de l’image de l’auditeur** : un auditeur débutant ne peut pas solliciter des informations de manière désordonnée ou auprès d’interlocuteurs inadéquats.  
- L’image professionnelle (confiance et compétence) facilite les échanges et améliore la qualité des informations collectées.  
- Favoriser un **climat de coopération** pour produire un rapport d’audit de qualité.

---

## 📚 Références
- **Romain Boully**, responsable du service audit interne de l’Unistra

---

## 🕹️ Description des fonctionnalités

### Concept du jeu
Le joueur incarne un **auditeur débutant** dans une grande organisation.  
Son objectif : réaliser un **audit complet** de l’entreprise tout en gérant sa progression personnelle.

### Indicateurs de progression
- **Points de compétence** : expertise technique de l’auditeur  
- **Points de crédibilité** : confiance accordée par l’organisation  
- **Points de confiance** : augmentent avec les réussites, bonus au maximum  
- **Points de vie** : système de santé, épuisement = défaite  
- **Route du succès** : barre de progression globale vers la victoire (100%)  

### Système de profils
- **Sociable et aimable** : progression de la confiance plus rapide  
- **Expert technique** : bonus initial en compétences  
- **Analyste de génie** : voit la santé des pôles voisins  
- **Résistant** : plus de points de vie  

### Objectifs de victoire et défaite
- **Victoire** : atteindre 100% sur la route du succès  
- **Défaite** : points de vie épuisés  

---

## 🎮 Déroulement du jeu

1. **Choix de la difficulté** : Facile / Moyen / Difficile (universités)  
2. **Tutoriel** : introduction aux mécaniques  
3. **Phase principale** : audit des pôles de l’entreprise  

### Réussir un audit
- **Prérequis de compétence** : un niveau minimum est requis pour auditer un pôle  
- **Processus** :
  1. **Ordre de mission** : document avec contexte + indices  
  2. **QCM de décisions** : choix durant l’audit  
- **Résultat** : réussite = progression + récompense (plus la santé du pôle est basse, plus la récompense est élevée)  

⚠️ La santé des pôles **n’est pas visible** directement : le joueur doit déduire via les indices.

### Échouer un audit
- **Niveau insuffisant** : perte d’un point de vie (mode difficile)  
- **Échec au QCM** : audit raté, perte de vie et impact sur les statistiques  

---

## 🗺️ Mécanique d’exploration stratégique
- Auditer un pôle révèle parfois l’état des pôles adjacents.  
- Nécessite une progression (points & compétences) pour accéder aux zones critiques.  
- Fonctionne comme une mécanique de type **"boss fight"**.  

---

## 🖥️ Interface

- Écran d’accueil (choix profil + difficulté)  
- Tutoriel interactif  
- Interface principale avec :
  - Jauges visuelles (compétence, crédibilité, confiance, vie)  
  - Barre de progression "Route du succès"  
  - Carte des pôles de l’entreprise  
- Écran de fin de partie  

---

## 📑 Scénarios de gameplay

### Organisation saine
- Bonne santé des pôles, progression lente  
- Récompenses faibles → auditeur peu performant en fin de partie  

### Organisation en crise
- Santé faible partout  
- Risques élevés → perte de points et danger d’épuisement  
- Auditeur sous pression constante  

➡️ D’autres scénarios originaux peuvent être imaginés pour enrichir l’expérience.

---

## 🧑‍💻 Actions du joueur
À définir librement par l’équipe de développement.  
Quelques idées :
- Déplacement (2D/3D)  
- Interaction avec PNJ/objets  
- Utilisation de compétences spéciales  

---

## ⚙️ Contraintes de développement
- Liberté totale pour l’équipe  
- Base actuelle : **Web, React, TypeScript**  

---

## 🚀 Fonctionnalités et scénarios avancés

### Fonctionnalités prévues
- Système de confiance (bonus au maximum)  
- Compétence spéciale **Pré-audit** (connaître la difficulté à l’avance)  
- Système de difficulté (Facile / Moyen / Difficile)  
- Interface de statistiques (jauges visuelles)  
- Choix du nombre de services dans l’entreprise générée  
- Profils spécifiques avec avantages  
- Tutoriel intégré  

### Mécaniques avancées potentielles
- Événements aléatoires affectant les statistiques  
- Réputation persistante entre les parties  
- Mini-jeux spécifiques  
- Mode multijoueur (coopératif ou compétitif)  

---
