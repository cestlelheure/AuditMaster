extends Control

@onready var choix_personnage = preload("res://Scenes/Choix_Personnage.tscn")

func _ready():
	$Universite/Facile.pressed.connect(on_difficulte_choisie.bind("Facile"))
	$Universite/Moyen.pressed.connect(on_difficulte_choisie.bind("Moyen"))
	$Universite/Difficile.pressed.connect(on_difficulte_choisie.bind("Difficile"))


func on_difficulte_choisie(choix: String):

	Global.difficulte_choisie = choix
	print("Difficulté tamere : ", Global.difficulte_choisie)
	get_tree().change_scene_to_packed(choix_personnage)
