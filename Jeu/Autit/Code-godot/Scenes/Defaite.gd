extends Control

func _on_button_pressed() -> void:
	PlayerStats.reset_stats()
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
	
