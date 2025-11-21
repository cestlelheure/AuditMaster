# PlayerStats.gd
extends Node

# Signaux pour prévenir les autres scripts (Barre de progression, Labels...)
signal stats_updated(competence, credibilite)
signal audit_reussi # Ce signal sera capté pour augmenter la ProgressBar

# --- CONFIGURATION INITIALE ---
var competence_initiale = 10
var credibilite_initiale = 10

# --- STATS COURANTES ---
var competence = competence_initiale
var credibilite = credibilite_initiale

# --- MÉMOIRE DU JEU ---
# Liste pour stocker les ID des bâtiments déjà validés (ex: ["resto_u", "bibliotheque"])
var audits_reussis = []

# Fonction pour modifier les points (en positif ou négatif)
func modifier_stats(comp_diff: int, cred_diff: int) -> void:
	competence += comp_diff
	credibilite += cred_diff
	
	# Règle importante : On ne descend jamais en dessous du niveau initial
	if competence < competence_initiale: competence = competence_initiale
	if credibilite < credibilite_initiale: credibilite = credibilite_initiale
	
	# On prévient l'interface que les chiffres ont changé
	emit_signal("stats_updated", competence, credibilite)

# Fonction appelée quand un audit est réussi (QCM validé)
func completer_audit(building_id: String) -> void:
	# Si ce bâtiment n'est pas déjà dans la liste des succès
	if not building_id in audits_reussis:
		# On l'ajoute à la liste
		audits_reussis.append(building_id)
		# On envoie le signal pour que la barre de progression augmente
		emit_signal("audit_reussi")

# Fonction utilitaire pour savoir si un bâtiment est déjà fini (pour griser le bouton)
func a_deja_reussi(building_id: String) -> bool:
	return building_id in audits_reussis

# Fonction pour remettre le jeu à zéro (bouton "Rejouer" ou retour Accueil)
func reset_stats() -> void:
	competence = competence_initiale
	credibilite = credibilite_initiale
	audits_reussis.clear()
	
	emit_signal("stats_updated", competence, credibilite)
	# Note : La barre de progression devra être remise à 0 manuellement dans la scène principale
	# ou via un signal dédié si besoin.
