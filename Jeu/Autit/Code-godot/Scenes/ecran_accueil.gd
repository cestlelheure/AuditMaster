extends Control
@onready var ChoixPersonnage = preload("res://Scenes/Choix_Personnage.tscn")
@onready var Accueil = preload("res://Scenes/EcranAccueil.tscn")
@onready var panel_quitter: Panel = $PanelQuitter
@onready var main_btns: VBoxContainer = $btnsAcc

func _ready() -> void:
	print(panel_quitter) 
	print(main_btns)
	panel_quitter.visible = false
	main_btns.visible = true
	

################ Start #####################
func _on_btn_start_button_down() -> void:
	print("son ou animation")
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_packed(ChoixPersonnage)



################# Quitter ###################
func _on_btn_quitter_pressed() -> void:
	panel_quitter.visible = true
	main_btns.visible = false

func _on_btn_quitter_oui_pressed() -> void:
	get_tree().quit()

func _on_btn_quitter_non_pressed() -> void:
	_ready()
