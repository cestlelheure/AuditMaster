extends Control

var chemin_choix_personnage = "res://Scenes/Choix_Personnage.tscn"

func _ready():
	# Assure-toi que les noms ici ("toulouse", "marseille") correspondent aux clés dans QuestionManager
	$Universite/Facile.pressed.connect(on_difficulte_choisie.bind("toulouse")) # Ou bordeaux
	$Universite/Moyen.pressed.connect(on_difficulte_choisie.bind("strasbourg")) # Ou paris
	$Universite/Difficile.pressed.connect(on_difficulte_choisie.bind("marseille"))

func on_difficulte_choisie(choix_ville: String):
	# C'EST ICI QUE LA MAGIE OPÈRE
	# On demande au Manager de charger le bon fichier de données
	QuestionManager.charger_ville(choix_ville)
	
	get_tree().change_scene_to_file(chemin_choix_personnage)
