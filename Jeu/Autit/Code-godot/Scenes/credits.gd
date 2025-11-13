extends Control


func _on_btn_retour_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
