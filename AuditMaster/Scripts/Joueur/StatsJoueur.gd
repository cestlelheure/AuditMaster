extends Node

## @class PlayerStats
## @brief Singleton gérant les données persistantes du joueur (Global).
## @details Ce script agit comme la "Mémoire persistante" du jeu. Il stocke les données 
## qui doivent survivre aux changements de scènes (Profil, PV, Ressources, Progression).
## Il implémente aussi la logique de sécurité (Anti-Softlock) pour garantir la jouabilité.

#region --- SIGNAUX ---

## @brief Signal émis à chaque modification d'une statistique.
## @details Permet à l'interface (HUD) de se mettre à jour automatiquement (Pattern Observer).
## @param competence (int) Nouvelle valeur de compétence.
## @param credibilite (int) Nouvelle valeur de crédibilité.
## @param points_de_vie (int) Nouvelle valeur des PV.
signal stats_updated(competence, credibilite, points_de_vie)

## @brief Signal émis lorsqu'un bâtiment est validé (Victoire QCM).
## @details Utilisé par la barre de progression pour avancer vers la victoire.
signal audit_reussi
#endregion

#region --- ÉTATS GLOBAUX ---

## @var tuto_deja_vu
## @brief Flag indiquant si le joueur a déjà vu le tutoriel dans cette session.
var tuto_deja_vu: bool = false

## @var message_defaite
## @brief Stocke la raison de la défaite pour l'affichage sur l'écran Game Over.
## @details Exemple : "Vos PV sont à 0" ou "Plus d'actions possibles".
var message_defaite = ""

## @var personnage_choisi
## @brief Identifiant de l'archétype sélectionné (ex: "Expert", "Genie").
var personnage_choisi = ""
#endregion

#region --- STATISTIQUES VITALES ---

## @var points_de_vie
## @brief Compteur vital (Game Over si <= 0).
var points_de_vie: int = 3

# --- CONFIGURATION INITIALE ---
# On garde les valeurs de départ en mémoire pour le calcul du plancher de sécurité.

## @var competence_initiale
## @brief Valeur de base après bonus, sert de plancher de sécurité.
var competence_initiale = 10

## @var credibilite_initiale
## @brief Valeur de base après bonus, sert de plancher de sécurité.
var credibilite_initiale = 10

# --- STATS COURANTES ---

## @var competence
## @brief Statistique dynamique de Compétence Technique.
var competence = competence_initiale

## @var credibilite
## @brief Statistique dynamique de Crédibilité Sociale.
var credibilite = credibilite_initiale

## @var audits_reussis
## @brief Liste des ID (String) des bâtiments validés.
## @details Empêche de farmer le même bâtiment et sert à détecter la victoire (100%).
var audits_reussis = []
#endregion

#region --- LOGIQUE MÉTIER ---

## @brief Applique les modificateurs de stats selon l'archétype choisi.
## @details Appelée au lancement de la scène principale. Définit les valeurs initiales et les planchers de sécurité.
## @return void
func appliquer_bonus_demarrage():
	match personnage_choisi:
		"Expert":
			points_de_vie = 3
			competence += 5
			print("Bonus Expert appliqué")
		"Social":
			points_de_vie = 3
			credibilite += 5
			print("Bonus Social appliqué")
		"Veteran":
			points_de_vie = 5
			competence += 3
			credibilite += 3
			print("Bonus Vétéran appliqué")
		"Genie":
			points_de_vie = 2
			competence += 8
			credibilite -= 2
			print("Bonus Génie appliqué")
			
	# On sauvegarde ces nouvelles valeurs comme étant le "Minimum Garanti"
	competence_initiale = competence
	credibilite_initiale = credibilite
	
	# On notifie l'UI
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

## @brief Modifie les statistiques du joueur (Gain ou Pénalité).
## @details Intègre une Sécurité Anti-Softlock : Les stats ne peuvent jamais descendre
## en dessous de leur valeur initiale pour éviter que le joueur ne soit bloqué mathématiquement.
## @param comp_diff (int) Valeur à ajouter à la compétence (peut être négatif).
## @param cred_diff (int) Valeur à ajouter à la crédibilité (peut être négatif).
## @return void
func modifier_stats(comp_diff: int, cred_diff: int) -> void:
	competence += comp_diff
	credibilite += cred_diff
	
	# CLAMP DE SÉCURITÉ : On empêche de descendre en dessous du score de départ
	if competence < competence_initiale:
		competence = competence_initiale
		
	if credibilite < credibilite_initiale:
		credibilite = credibilite_initiale
	
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

## @brief Retire des points de vie (Pénalité d'échec).
## @details Si PV <= 0, la logique de défaite sera gérée par la scène principale.
## @param montant (int) Nombre de cœurs à retirer.
## @return void
func perdre_vie(montant: int) -> void:
	points_de_vie -= montant
	# On empêche d'avoir des vies négatives pour l'affichage
	if points_de_vie < 0: points_de_vie = 0
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

## @brief Enregistre la réussite d'un audit.
## @details Ajoute le bâtiment à la liste noire et notifie le système de progression.
## @param building_id (String) L'identifiant unique du bâtiment validé.
## @return void
func completer_audit(building_id: String) -> void:
	# On vérifie d'abord si l'ID n'est pas déjà noté pour éviter les doublons
	if not building_id in audits_reussis:
		audits_reussis.append(building_id)
		# On prévient le reste du jeu (notamment la barre de progression) qu'un audit est fini
		emit_signal("audit_reussi")

## @brief Vérifie si un bâtiment a déjà été audité avec succès.
## @param building_id (String) L'identifiant du bâtiment.
## @return bool True si l'audit est déjà validé, False sinon.
func a_deja_reussi(building_id: String) -> bool:
	return building_id in audits_reussis

## @brief Réinitialise totalement les données du joueur (Nouvelle Partie).
## @details Remet les stats par défaut, vide la liste des audits et le choix du perso.
## @return void
func reset_stats() -> void:
	competence = 10
	credibilite = 10
	points_de_vie = 3
	
	# On vide la liste des audits pour que le joueur puisse refaire les bâtiments
	audits_reussis.clear()
	personnage_choisi = ""
	
	# Important : on prévient toute l'interface (UI) que les stats ont changé (Reset visuel)
	emit_signal("stats_updated", competence, credibilite, points_de_vie)
#endregion
