extends Control

# On utilise get_node_or_null pour ne pas planter si le chemin est faux
@onready var panel_victoire := get_node_or_null("TextureRect/PanelVictoire")
@onready var video_victoire := get_node_or_null("VideoVictoire")
@onready var fond := get_node_or_null("Fond")
@onready var logo := get_node_or_null("Logo")

func _ready() -> void:
	fond.visible = false
	logo.visible = false

func _on_video_stream_player_finished() -> void:
	# sécurité : n'affecte visible que si le nœud existe
	if video_victoire:
		video_victoire.visible = false
	else:
		push_warning("_on_video_stream_player_finished : video_victoire est null")

	if fond:
		fond.visible = true
	else:
		push_warning("_on_video_stream_player_finished : fond est null")
		
	if logo:
		logo.visible = true
	else:
		push_warning("_on_video_stream_player_finished : logo est null")

	if panel_victoire:
		panel_victoire.visible = true
	else:
		push_warning("_on_video_stream_player_finished : panel_victoire est null")

func _on_btn_retour_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
