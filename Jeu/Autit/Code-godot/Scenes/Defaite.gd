extends Control

@export var accueil_scene_path: String = "res://Jeu/Autit/Scenes/Accueil.tscn"

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file(accueil_scene_path)
