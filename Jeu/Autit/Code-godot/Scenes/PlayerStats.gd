extends Node

## Singleton : Gestionnaire des Statistiques Joueur (Global).
##
## Ce script agit comme la "Mémoire persistante" du jeu.
## Il stocke les données qui doivent survivre aux changements de scènes :
## - Le profil choisi (Expert, Social...).
## - Les PV et les ressources (Compétence, Crédibilité).
## - La progression (Quels bâtiments ont été validés).
##
## Il contient aussi la logique de sécurité (Anti-Softlock) pour éviter que le joueur ne soit bloqué.

#region --- SIGNAUX ---

## Émis à chaque changement de valeur (gain/perte).
## Permet à l'interface (HUD) de se mettre à jour automatiquement.
## [param competence] : Nouvelle valeur.
## [param credibilite] : Nouvelle valeur.
## [param points_de_vie] : Nouvelle valeur.
signal stats_updated(competence, credibilite, points_de_vie)

## Émis lorsqu'un bâtiment est validé (Victoire QCM).
## Utilisé par la barre de progression pour avancer.
signal audit_reussi
#endregion

#region --- ÉTATS GLOBAUX ---

## Indique si le joueur a déjà vu le tutoriel dans cette session.
var tuto_deja_vu: bool = false

## Stocke la raison de la défaite pour l'afficher sur l'écran Game Over.
## Exemple : "Vos PV sont à 0" ou "Plus d'actions possibles".
var message_defaite = ""

## Identifiant du personnage sélectionné au début (ex: "Expert", "Genie").
var personnage_choisi = ""
#endregion

#region --- STATISTIQUES VITALES ---

## Le compteur vital : si ça tombe à 0, c'est Game Over direct.
var points_de_vie: int = 3

# --- CONFIGURATION INITIALE ---
# On garde les valeurs de départ en mémoire pour pouvoir faire un reset propre
# et pour le calcul du plancher de sécurité (Anti-Softlock).
var competence_initiale = 10
var credibilite_initiale = 10

# --- STATS COURANTES ---
# Ce sont les vraies variables qui vont bouger pendant la partie (bonus/malus).
var competence = competence_initiale
var credibilite = credibilite_initiale

## Liste des ID des bâtiments déjà validés (String).
## Essentiel pour empêcher de farmer le même bâtiment et pour détecter la victoire (100%).
var audits_reussis = []
#endregion

#region --- LOGIQUE MÉTIER ---

## Applique les modificateurs de stats selon l'archétype choisi.
## Appelée au lancement de la scène principale.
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

## Modifie les statistiques du joueur (Gain ou Pénalité).
##
## Intègre une [b]Sécurité Anti-Softlock[/b] : Les stats ne peuvent jamais descendre
## en dessous de leur valeur initiale pour éviter que le joueur ne soit bloqué mathématiquement.
func modifier_stats(comp_diff: int, cred_diff: int) -> void:
	competence += comp_diff
	credibilite += cred_diff
	
	# CLAMP DE SÉCURITÉ : On empêche de descendre en dessous du score de départ
	if competence < competence_initiale:
		competence = competence_initiale
		
	if credibilite < credibilite_initiale:
		credibilite = credibilite_initiale
	
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

## Retire des points de vie (Pénalité d'échec).
## Si PV <= 0, la scène principale déclenchera le Game Over.
func perdre_vie(montant: int) -> void:
	points_de_vie -= montant
	# On empêche d'avoir des vies négatives pour l'affichage
	if points_de_vie < 0: points_de_vie = 0
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

## Valide un audit réussi.
## Ajoute le bâtiment à la liste noire pour qu'il ne soit plus jouable.
func completer_audit(building_id: String) -> void:
	# On vérifie d'abord si l'ID n'est pas déjà noté pour éviter les doublons
	if not building_id in audits_reussis:
		audits_reussis.append(building_id)
		# On prévient le reste du jeu (notamment la barre de progression) qu'un audit est fini
		emit_signal("audit_reussi")

## Vérifie si un bâtiment a déjà été audité avec succès.
## [return] : [code]true[/code] si l'audit est terminé.
func a_deja_reussi(building_id: String) -> bool:
	return building_id in audits_reussis

## Réinitialise totalement le Singleton (Nouvelle Partie).
## Remet les stats à défaut, vide la liste des audits et le choix du perso.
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
