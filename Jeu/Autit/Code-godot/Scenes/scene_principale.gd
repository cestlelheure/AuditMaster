extends Control

@onready var main_btns: HBoxContainer = $TextureRect/MainBtns
@onready var panel_aide: Panel = $TextureRect/MainBtns/btnHelp/PanelAide
@onready var panel_options: Panel = $TextureRect/MainBtns/btnOptions/PanelOptions
@onready var panel_quitter: Panel = $TextureRect/MainBtns/btnToMenu/PanelQuitter
@onready var progress_bar: ProgressBar = $TextureRect/ProgressBar
########### Panels Audit #########
@onready var pnl_audit_ru: Panel = $btnAuditRU/PnlAuditRU
@onready var pnl_audit_crous: Panel = $btnAuditCROUS/PnlAuditCROUS
@onready var pnl_audit_bu: Panel = $btnAuditBU/PnlAuditBU
@onready var pnl_audit_matos_info: Panel = $btnAuditMATOS_INFO/PnlAuditMATOS_INFO
@onready var pnl_audit_or_insert_pro: Panel = $btnAuditOR_INSERT_PRO/PnlAuditOR_INSERT_PRO
@onready var pnl_audit_sante: Panel = $btnAuditSANTE/PnlAuditSANTE
@onready var pnl_audit_serv_admin: Panel = $btnAuditSERV_ADMIN/PnlSERV_ADMIN
@onready var pnl_audit_suaps: Panel = $btnAuditSUAPS/PnlAuditSUAPS

var action_done: bool = false

func _ready() -> void:
	reset_panels()

func reset_panels() -> void:
	# Liste de tous les panels déclarés
	var panels := [
		panel_aide, panel_options, panel_quitter,
		pnl_audit_ru, pnl_audit_crous, pnl_audit_bu,
		pnl_audit_matos_info, pnl_audit_or_insert_pro,
		pnl_audit_sante, pnl_audit_serv_admin, pnl_audit_suaps
	]
	for p in panels:
		if p:              # sécurité si un node manque
			p.visible = false   # ou p.hide()

func open_panel(target_panel: Panel) -> void:
	if not target_panel:
		return
		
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

#################### Ouverture des panels #######################
func _on_btn_audit_ru_pressed() -> void:
	open_panel(pnl_audit_ru)

func _on_btn_audit_crous_pressed() -> void:
	open_panel(pnl_audit_crous)

func _on_btn_audit_bu_pressed() -> void:
	open_panel(pnl_audit_bu)

func _on_btn_audit_matos_info_pressed() -> void:
	open_panel(pnl_audit_matos_info)

func _on_btn_audit_or_insert_pro_pressed() -> void:
	open_panel(pnl_audit_or_insert_pro)

func _on_btn_audit_sante_pressed() -> void:
	open_panel(pnl_audit_sante)

func _on_btn_audit_serv_admin_pressed() -> void:
	open_panel(pnl_audit_serv_admin)

func _on_btn_audit_suaps_pressed() -> void:
	open_panel(pnl_audit_suaps)
