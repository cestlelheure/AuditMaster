# PlayerStats.gd
extends Node

# --- CORRECTION 1 : On déclare que le signal transporte 3 valeurs ---
signal stats_updated(competence, credibilite, points_de_vie)
signal audit_reussi
var tuto_deja_vu: bool = false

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
	
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

func modifier_stats(comp_diff: int, cred_diff: int) -> void:
	competence += comp_diff
	credibilite += cred_diff
	if competence < 0: competence = 0
	if credibilite < 0: credibilite = 0
	emit_signal("stats_updated", competence, credibilite, points_de_vie)


func perdre_vie(montant: int) -> void:
	points_de_vie -= montant
	if points_de_vie < 0: points_de_vie = 0
	emit_signal("stats_updated", competence, credibilite, points_de_vie)

func completer_audit(building_id: String) -> void:
	if not building_id in audits_reussis:
		audits_reussis.append(building_id)
		emit_signal("audit_reussi")

func a_deja_reussi(building_id: String) -> bool:
	return building_id in audits_reussis

func reset_stats() -> void:
	# 1. Remettre les stats de base
	competence = 10  # Ou les valeurs par défaut
	credibilite = 10
	
	# 2. TRES IMPORTANT : Remettre la vie !
	points_de_vie = 3 
	
	# 3. Vider la mémoire des audits
	audits_reussis.clear()
	personnage_choisi = "" 
	
	# Note : Ne remets PAS "tuto_deja_vu" à false, 
	# sinon le joueur devra se retaper le tuto à chaque défaite !
	
	# 4. Prévenir tout le monde (pour mettre à jour l'affichage si besoin)
	emit_signal("stats_updated", competence, credibilite, points_de_vie)
