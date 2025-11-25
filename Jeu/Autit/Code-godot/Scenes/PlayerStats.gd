# PlayerStats.gd
extends Node

# Signaux
signal stats_updated(competence, credibilite)
signal audit_reussi

# --- DONNÉES DU JOUEUR ---
var personnage_choisi = "" # <-- NOUVELLE VARIABLE pour stocker le choix (Expert, Social, etc.)

# --- CONFIGURATION INITIALE ---
var competence_initiale = 10
var credibilite_initiale = 10

# --- STATS COURANTES ---
var competence = competence_initiale
var credibilite = credibilite_initiale

# --- MÉMOIRE DU JEU ---
var audits_reussis = []

# Fonction pour appliquer les bonus selon le personnage choisi
# À appeler au tout début de la scène principale (_ready de main.gd)
func appliquer_bonus_demarrage():
	match personnage_choisi:
		"Expert":
			# L'Expert commence avec un gros bonus de compétence
			competence += 5
			print("Bonus Expert appliqué : +5 Compétence")
		"Social":
			# Le Social commence avec un gros bonus de crédibilité
			credibilite += 5
			print("Bonus Social appliqué : +5 Crédibilité")
		"Veteran":
			# Le Vétéran est équilibré
			competence += 3
			credibilite += 3
			print("Bonus Vétéran appliqué : +3 partout")
		"Genie":
			# Le Génie est très fort mais peut-être arrogant (malus crédibilité ?)
			competence += 8
			credibilite -= 2
			print("Bonus Génie appliqué : +8 Comp / -2 Cred")
	competence_initiale = competence
	credibilite_initiale = credibilite
	# On met à jour l'affichage tout de suite
	emit_signal("stats_updated", competence, credibilite)

# Fonction pour modifier les points
func modifier_stats(comp_diff: int, cred_diff: int) -> void:
	competence += comp_diff
	credibilite += cred_diff
	
	# On ne descend jamais en dessous du niveau initial (10)
	if competence < competence_initiale: competence = competence_initiale
	if credibilite < credibilite_initiale: credibilite = credibilite_initiale
	
	emit_signal("stats_updated", competence, credibilite)

# Fonction audit réussi
func completer_audit(building_id: String) -> void:
	if not building_id in audits_reussis:
		audits_reussis.append(building_id)
		emit_signal("audit_reussi")

# Vérification
func a_deja_reussi(building_id: String) -> bool:
	return building_id in audits_reussis

# Reset complet
func reset_stats() -> void:
	competence = competence_initiale
	credibilite = credibilite_initiale
	audits_reussis.clear()
	personnage_choisi = "" # On oublie le personnage
	
	emit_signal("stats_updated", competence, credibilite)
	emit_signal("audit_reussi")
