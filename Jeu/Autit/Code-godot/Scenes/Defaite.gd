extends Control

# 1. On référence le Label (vérifie que le chemin est bon dans ta scène)
@onready var lbl_message = $VBoxContainer/LblMessage
@onready var mon_bouton = $VBoxContainer/BtnRetourAcceuil

func _ready():
	# Connexion du bouton
	if not mon_bouton.pressed.is_connected(_on_button_pressed):
		mon_bouton.pressed.connect(_on_button_pressed)

	# 2. On affiche le message de défaite stocké dans le Singleton
	if lbl_message:
		# On récupère le texte depuis PlayerStats
		lbl_message.text = PlayerStats.message_defaite

func _on_button_pressed() -> void:
	PlayerStats.reset_stats()
	# Optionnel : On vide le message pour faire propre
	PlayerStats.message_defaite = "" 
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
