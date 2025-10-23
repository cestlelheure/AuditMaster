extends Control
@onready var ChoixPersonnage = preload("res://Scenes/ChoixPersonnage.tscn")
@onready var Accueil = preload("res://Scenes/EcranAccueil.tscn")

func _on_btn_start_button_down() -> void:
	print("son ou animation")
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_packed(ChoixPersonnage)


func _on_btn_quitter_button_down() -> void:
	get_tree().quit()
