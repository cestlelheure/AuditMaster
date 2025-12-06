extends Control


@onready var mon_bouton = $VBoxContainer/BtnRetourAcceuil

func _ready():
	if not mon_bouton.pressed.is_connected(_on_button_pressed):
		mon_bouton.pressed.connect(_on_button_pressed)

func _on_button_pressed() -> void:
	PlayerStats.reset_stats()
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
