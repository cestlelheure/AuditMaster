# PlayerStats.gd
extends Node

# Signaux pour prévenir les autres scripts des changements
signal stats_updated(competence, credibilite)
signal audit_reussi

# Stats de départ (le joueur ne pourra pas descendre en dessous)
var competence_initiale = 10
var credibilite_initiale = 10

# Stats actuelles
var competence = competence_initiale
var credibilite = credibilite_initiale

# Liste pour mémoriser les bâtiments déjà réussis (ex: ["salle_de_sport", "infirmerie"])
var audits_reussis = []

# Fonction pour modifier les points (en positif ou négatif)
func modifier_stats(comp, cred):
	competence += comp
	credibilite += cred
	
	# On empêche les stats de descendre en dessous du niveau initial
	if competence < competence_initiale: competence = competence_initiale
	if credibilite < credibilite_initiale: credibilite = credibilite_initiale
	
	# On prévient l'interface que les chiffres ont changé
	emit_signal("stats_updated", competence, credibilite)

# Fonction appelée quand un audit est réussi (QCM validé)
func completer_audit(building_id: String):
	# Si ce bâtiment n'est pas déjà dans la liste...
	if not building_id in audits_reussis:
		# ...on l'ajoute
		audits_reussis.append(building_id)
		# ...et on prévient la barre de progression !
		emit_signal("audit_reussi")

# Fonction utilitaire pour savoir si un bâtiment est déjà fini
func a_deja_reussi(building_id: String) -> bool:
	return building_id in audits_reussis

# Fonction pour remettre le jeu à zéro (bouton "Rejouer")
func reset_stats():
	competence = competence_initiale
	credibilite = credibilite_initiale
	audits_reussis.clear()
	
	emit_signal("stats_updated", competence, credibilite)
	emit_signal("audit_reussi") # Réinitialise aussi la barre de progression
