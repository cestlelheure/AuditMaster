extends Control

@onready var main_btns: HBoxContainer = $TextureRect/MainBtns
@onready var panel_aide: Panel = $PanelAide
@onready var panel_options: Panel = $PanelOptions
@onready var panel_quitter: Panel = $PanelQuitter
@onready var panel_test_audit: Panel = $btnTestAudit/PanelTestAudit
@onready var progress_bar: ProgressBar = $TextureRect/ProgressBar
@onready var panel_victoire: Panel = $PanelVictoire
@onready var victoire: Control = $"."


var action_done: bool = false

func _ready() -> void:
	reset_panels()

func reset_panels() -> void:
	panel_aide.visible = false
	panel_options.visible = false
	panel_quitter.visible = false
	panel_test_audit.visible = false
	panel_victoire.visible = false

######################### HELP ##############################
func _on_btn_help_pressed() -> void:
	if panel_options.visible or panel_quitter.visible:
		reset_panels()
	panel_aide.visible = true

func _on_btn_retour_help_pressed() -> void:
	reset_panels()

######################## Options #############################
func _on_btn_options_pressed() -> void:
	if panel_aide.visible or panel_quitter.visible:
		reset_panels()
	panel_options.visible = true

func _on_btn_retour_options_pressed() -> void:
	reset_panels()

######################### ToMenu ##############################
func _on_btn_quitter_pressed() -> void:
	if panel_options.visible or panel_aide.visible:
		reset_panels()
	panel_quitter.visible = true

func _on_btn_quitter_oui_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")

func _on_btn_quitter_non_pressed() -> void:
	reset_panels()

###################### Bouton Audit ############################
func _on_btnTestAudit_pressed() -> void:
	panel_test_audit.visible = true

func _on_btn_valider_qcm_pressed() -> void:
	var increment: float = 25.0
	progress_bar.value = min(progress_bar.max_value, progress_bar.value + increment)
	panel_test_audit.visible = false

######################## Progression ###########################
func _on_progress_bar_value_changed(value: float) -> void:
	if not action_done and value >= progress_bar.max_value:
		action_done = true
		_on_progress_full()

func _on_progress_full() -> void:
	reset_panels()
	get_tree().change_scene_to_file("res://Scenes/Victoire.tscn")
