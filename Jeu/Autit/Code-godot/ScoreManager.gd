# ScoreManager.gd
extends Node

# Un signal pour avertir l'interface que le score a changé
signal score_updated(new_score, max_score)

var current_score = 0
var max_score = 6 # Le nombre total de questions/bâtiments

# Fonction pour ajouter un point
func add_point():
	current_score = min(current_score + 1, max_score) # On s'assure de ne pas dépasser le max
	emit_signal("score_updated", current_score, max_score)

# Fonction pour réinitialiser le score (utile pour un bouton "Recommencer")
func reset_score():
	current_score = 0
	emit_signal("score_updated", current_score, max_score)
