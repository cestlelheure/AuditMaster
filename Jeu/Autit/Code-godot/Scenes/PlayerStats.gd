# PlayerStats.gd
extends Node

# --- CORRECTION 1 : On déclare que le signal transporte 3 valeurs ---
signal stats_updated(competence, credibilite, points_de_vie)
signal audit_reussi

# --- DONNÉES DU JOUEUR ---
var points_de_vie: int = 3
var personnage_choisi = ""

# --- CONFIGURATION INITIALE ---
var competence_initiale = 10
var credibilite_initiale = 10

# --- STATS COURANTES ---
var competence = competence_initiale
var credibilite = credibilite_initiale

# --- MÉMOIRE DU JEU ---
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
			credibilite -= 2 # J'ai remis le malus que tu avais oublié ici
			print("Bonus Génie appliqué")
			
	competence_initiale = competence
	credibilite_initiale = credibilite
	
	# Envoi correct avec 3 arguments
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

func modifier_stats(comp_diff: int, cred_diff: int) -> void:
	competence += comp_diff
	credibilite += cred_diff
	if competence < competence_initiale: competence = competence_initiale
	if credibilite < credibilite_initiale: credibilite = credibilite_initiale
	
	# --- CORRECTION 2 : On ajoute points_de_vie ici aussi ---
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

# --- NOUVEAU : Fonction utilitaire pour perdre des PV proprement ---
func perdre_vie(montant: int) -> void:
	points_de_vie -= montant
	if points_de_vie < 0: points_de_vie = 0
	# On notifie l'interface que la vie a changé (et on redonne les autres stats au passage)
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

func completer_audit(building_id: String) -> void:
	if not building_id in audits_reussis:
		audits_reussis.append(building_id)
		emit_signal("audit_reussi")

func a_deja_reussi(building_id: String) -> bool:
	return building_id in audits_reussis

func reset_stats() -> void:
	competence = competence_initiale
	credibilite = credibilite_initiale
	points_de_vie = 3 # On remet la vie par défaut (ou à gérer selon besoin)
	audits_reussis.clear()
	personnage_choisi = ""
	
	# --- CORRECTION 3 : On ajoute points_de_vie ici aussi ---
	emit_signal("stats_updated", competence, credibilite, points_de_vie)
	emit_signal("audit_reussi")
