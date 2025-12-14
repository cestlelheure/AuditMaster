# PlayerStats.gd
extends Node

signal stats_updated(competence, credibilite, points_de_vie)
signal audit_reussi
var tuto_deja_vu: bool = false
var message_defaite = ""
# --- DONNÉES DU JOUEUR ---
# Le compteur vital : si ça tombe à 0, c'est Game Over direct
var points_de_vie: int = 3
# On stocke l'ID du perso (ex: "expert") pour savoir quel avatar afficher
var personnage_choisi = ""
# --- CONFIGURATION INITIALE ---
# On garde les valeurs de départ en mémoire pour pouvoir faire un reset propre
var competence_initiale = 10
var credibilite_initiale = 10
# --- STATS COURANTES ---
# Ce sont les vraies variables qui vont bouger pendant la partie (bonus/malus)
var competence = competence_initiale
var credibilite = credibilite_initiale
# --- MÉMOIRE DU JEU ---
# Liste des bâtiments validés : essentiel pour bloquer le farm et détecter la victoire
var audits_reussis = []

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
			
	competence_initiale = competence
	credibilite_initiale = credibilite
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

func modifier_stats(comp_diff: int, cred_diff: int) -> void:
	# On applique directement les changements (ça gère aussi bien les bonus + que les malus -)
	competence += comp_diff
	credibilite += cred_diff
	# Petite sécurité : on bloque à 0 pour éviter d'avoir des stats négatives bizarres
	if competence < 0: competence = 0
	if credibilite < 0: credibilite = 0
	# On dit à l'interface de se mettre à jour tout de suite
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

func perdre_vie(montant: int) -> void:
	points_de_vie -= montant
	# Pareil ici, on clamp à 0 pour ne pas afficher "-1 Cœur"
	if points_de_vie < 0: points_de_vie = 0
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

func completer_audit(building_id: String) -> void:
	# On vérifie d'abord si l'ID n'est pas déjà noté pour éviter les doublons
	if not building_id in audits_reussis:
		audits_reussis.append(building_id)
		# On prévient le reste du jeu (notamment la barre de progression) qu'un audit est fini
		emit_signal("audit_reussi")
func a_deja_reussi(building_id: String) -> bool:
	# Petite fonction utilitaire pour savoir rapidement si ce bâtiment est déjà validé ou non
	return building_id in audits_reussis

func reset_stats() -> void:
	# On remet les valeurs par défaut pour commencer une nouvelle partie propre
	competence = 10
	credibilite = 10
	points_de_vie = 3 
	# On vide la liste des audits pour que le joueur puisse refaire les bâtiments
	audits_reussis.clear()
	personnage_choisi = ""
	# Important : on prévient toute l'interface (UI) que les stats ont changé pour qu'elle se mette à jour
	emit_signal("stats_updated", competence, credibilite, points_de_vie)
