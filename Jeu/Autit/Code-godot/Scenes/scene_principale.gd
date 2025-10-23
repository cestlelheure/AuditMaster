extends Control

@onready var main_btns: HBoxContainer = $TextureRect/MainBtns
@onready var panel_aide: Panel = $PanelAide
@onready var panel_options: Panel = $PanelOptions
@onready var panel_quitter: Panel = $PanelQuitter

func _ready():
	panel_aide.visible = false
	panel_options.visible = false
	panel_quitter.visible = false

######################### HELP ##############################
func _on_btn_help_pressed() -> void:
	panel_aide.visible = true

func _on_btn_retour_help_pressed() -> void:
	_ready()


######################## Options #############################
func _on_btn_options_pressed() -> void:
	panel_options.visible = true

func _on_btn_retour_options_pressed() -> void:
	_ready()


######################### ToMenu ##############################
func _on_btn_quitter_pressed() -> void:
	panel_quitter.visible = true


func _on_btn_quitter_oui_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")


func _on_btn_quitter_non_pressed() -> void:
	_ready()
