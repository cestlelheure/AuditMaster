# PlayerStats.gd
extends Node

signal stats_updated(competence, credibilite)
signal audit_reussi # <-- LIGNE MANQUANTE 1 : La déclaration du signal

var competence_initiale = 10
var credibilite_initiale = 10
var competence = competence_initiale
var credibilite = credibilite_initiale
var audits_reussis = []

func modifier_stats(comp, cred):
	competence += comp
	credibilite += cred
	if competence < competence_initiale: competence = competence_initiale
	if credibilite < credibilite_initiale: credibilite = credibilite_initiale
	emit_signal("stats_updated", competence, credibilite)

func completer_audit(building_id: String):
	if not building_id in audits_reussis:
		audits_reussis.append(building_id)
		emit_signal("audit_reussi") # <-- LIGNE MANQUANTE 2 : On envoie le signal

func a_deja_reussi(building_id: String) -> bool:
	return building_id in audits_reussis

func reset_stats():
	competence = competence_initiale
	credibilite = credibilite_initiale
	audits_reussis.clear()
	emit_signal("stats_updated", competence, credibilite)
	emit_signal("audit_reussi") # <-- LIGNE MANQUANTE 3 : On envoie aussi ici pour réinitialiser la barre
