extends Control
#@onready var ChoixPersonnage = preload("res://Scenes/Choix_Personnage.tscn")
@onready var SelectionUniversite = preload("res://Scenes/selection_universite.tscn")
@onready var panel_quitter: Panel = $PanelQuitter
@onready var main_btns: VBoxContainer = $btnsAcc

func _ready() -> void:
	panel_quitter.visible = false
	main_btns.visible = true
	

################ Start #####################
func _on_btn_start_button_down() -> void:
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_packed(SelectionUniversite)

############### Credits ####################
func _on_btn_credits_pressed() -> void:
	_ready()
	get_tree().change_scene_to_file("res://Scenes/Credits.tscn")

################# Quitter ###################
func _on_btn_quitter_pressed() -> void:
	panel_quitter.visible = true
	main_btns.visible = false

func _on_btn_quitter_oui_pressed() -> void:
	get_tree().quit()

func _on_btn_quitter_non_pressed() -> void:
	_ready()
	
	
################# Liens #####################
