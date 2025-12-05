extends Control
#@onready var ChoixPersonnage = preload("res://Scenes/Choix_Personnage.tscn")
@onready var SelectionUniversite = preload("res://Scenes/selection_universite.tscn")
@onready var panel_quitter: Panel = $PanelQuitter
@onready var main_btns: VBoxContainer = $btnsAcc

func _ready() -> void:
	panel_quitter.visible = false
	main_btns.visible = true
	# --- AJOUT : CURSEUR MAIN (AUTOMATIQUE) ---
	# 1. On donne la main à tous les boutons du menu principal
	for bouton in main_btns.get_children():
		if bouton is BaseButton:
			bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			
	# 2. On cherche tous les boutons dans le panneau quitter (Oui/Non)
	# (find_children cherche partout à l'intérieur, peu importe leur rangement)
	var boutons_quitter = panel_quitter.find_children("", "BaseButton", true)
	for bouton in boutons_quitter:
		bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	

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
