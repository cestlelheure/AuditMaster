extends Control

@onready var main_btns: HBoxContainer = $TextureRect/MainBtns
@onready var panel_aide: Panel = $TextureRect/MainBtns/btnHelp/PanelAide
@onready var panel_options: Panel = $TextureRect/MainBtns/btnOptions/PanelOptions
@onready var panel_quitter: Panel = $TextureRect/MainBtns/btnToMenu/PanelQuitter
@onready var progress_bar: ProgressBar = $TextureRect/ProgressBar
########### Panels Audit #########
@onready var pnl_realisation_audit: Panel = $PnlRealisationAudit


var action_done: bool = false

func _ready() -> void:
	reset_panels()

func reset_panels() -> void:
	# Liste de tous les panels déclarés
	var panels := [
		panel_aide, panel_options, panel_quitter,
		pnl_realisation_audit
	]
	for p in panels:
		if p:              # sécurité si un node manque
			p.visible = false   # ou p.hide()

func open_panel(target_panel: Panel) -> void:
	if target_panel.is_visible_in_tree():
		reset_panels()
		return

	reset_panels()
	target_panel.visible = true
	target_panel.grab_focus()

######################### HELP ##############################
func _on_btn_help_pressed() -> void:
	open_panel(panel_aide)

func _on_btn_retour_help_pressed() -> void:
	reset_panels()

######################## Options #############################
func _on_btn_options_pressed() -> void:
	open_panel(panel_options)

func _on_btn_retour_options_pressed() -> void:
	reset_panels()

######################### ToMenu ##############################
func _on_btn_quitter_pressed() -> void:
	open_panel(panel_quitter)

func _on_btn_quitter_oui_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")

func _on_btn_quitter_non_pressed() -> void:
	reset_panels()

###################### Bouton Audit ############################
func _on_btn_valider_qcm_pressed() -> void:
	var increment: float = 25.0
	progress_bar.value = min(progress_bar.max_value, progress_bar.value + increment)
	reset_panels()

func _on_btn_retour_qcm_pressed() -> void:
	reset_panels()

######################## Progression ###########################
func _on_progress_bar_value_changed(value: float) -> void:
	if not action_done and value >= progress_bar.max_value:
		action_done = true
		_on_progress_full()

func _on_progress_full() -> void:
	reset_panels()
	get_tree().change_scene_to_file("res://Scenes/Victoire.tscn")

######################## Panel audit ###########################
func _on_btn_audit_pressed() -> void:
	open_panel(pnl_realisation_audit)
