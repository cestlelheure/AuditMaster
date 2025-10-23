extends Node

signal stats_updated(competence, credibilite)

var competence_initiale = 10
var credibilite_initiale = 10

var competence = competence_initiale
var credibilite = credibilite_initiale

func modifier_stats(comp, cred):
	competence += comp
	credibilite += cred
	
	if competence < competence_initiale: competence = competence_initiale
	if credibilite < credibilite_initiale: credibilite = credibilite_initiale
	
	emit_signal("stats_updated", competence, credibilite)

func reset_stats():
	competence = competence_initiale
	credibilite = credibilite_initiale
	emit_signal("stats_updated", competence, credibilite)
