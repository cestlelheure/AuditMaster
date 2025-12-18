extends Control

## ÉCRAN DE DÉFAITE
## Affiche la cause, le score final, le rang et permet de retenter.

#region --- 1. RÉFÉRENCES ---

@onready var panel_info: Panel = $Fond/PanelDefaite
@onready var lbl_cause: Label = $Fond/PanelDefaite/LblDescription
# Nouveaux labels pour afficher le score même en cas de défaite
@onready var lbl_score: Label = $Fond/PanelDefaite/LblScore
@onready var lbl_rang: Label = $Fond/PanelDefaite/LblRang

@onready var main_btns: Control = $Fond/PanelDefaite/HBoxBoutons
@onready var panel_quitter: Panel = $Fond/PanelQuitter
@onready var sfx_ui: AudioStreamPlayer = $SfxUI

#endregion

#region --- 2. INITIALISATION ---

func _ready() -> void:
	# 1. État initial
	panel_info.scale = Vector2.ZERO
	panel_info.pivot_offset = panel_info.size / 2
	
	panel_quitter.visible = false
	panel_quitter.modulate.a = 0
	
	# 2. Affichage des infos (Cause + Score + Rang)
	_afficher_infos()
	
	# 3. Setup Boutons
	_setup_boutons()
	
	# 4. Animation
	_anim_entree()

func _afficher_infos() -> void:
	# --- CAUSE DE L'ÉCHEC ---
	if PlayerStats.message_defaite != "":
		lbl_cause.text = PlayerStats.message_defaite
	else:
		lbl_cause.text = "Votre carrière s'arrête ici."
	lbl_cause.modulate = Color(1, 0.4, 0.4) # Rouge pâle
	
	# --- SCORE & RANG ---
	var comp = PlayerStats.competence
	var cred = PlayerStats.credibilite
	
	var rang_titre = "Stagiaire"
	var couleur = Color.GRAY
	
	# Même logique de rang que la victoire (pour être juste)
	if comp >= 18 and cred >= 18:
		rang_titre = "LÉGENDE DÉCHUE" # Petit easter egg si on perd avec un super score
		couleur = Color.GOLD
	elif comp >= 15:
		rang_titre = "Expert (Licencié)"
		couleur = Color.GREEN_YELLOW
	elif cred >= 15:
		rang_titre = "Diplomate (Banni)"
		couleur = Color.CYAN
	else:
		rang_titre = "Auditeur Junior"
		couleur = Color.LIGHT_GRAY
		
	if lbl_score:
		lbl_score.text = "Compétence : %d  |  Crédibilité : %d" % [comp, cred]
	
	if lbl_rang:
		lbl_rang.text = rang_titre
		lbl_rang.modulate = couleur

func _anim_entree() -> void:
	var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	t.tween_property(panel_info, "scale", Vector2.ONE, 0.6)
	
	# Petit effet de tremblement (Shake)
	var pos_init = panel_info.position
	t.parallel().tween_method(func(val): 
		panel_info.position.x = pos_init.x + sin(val * 20) * 5 * (1-val), 
		0.0, 1.0, 0.5
	)

#endregion

#region --- 3. BOUTONS (JUICE) ---

func _setup_boutons() -> void:
	# Principaux
	var btn_retry = main_btns.get_node_or_null("BtnRetry")
	var btn_menu = main_btns.get_node_or_null("BtnMenu")
	var btn_quit = main_btns.get_node_or_null("BtnQuitter")
	
	if btn_retry: 
		btn_retry.pressed.connect(_on_btn_retry_pressed)
		_connecter_effets(btn_retry)
	if btn_menu: 
		btn_menu.pressed.connect(_on_btn_menu_pressed)
		_connecter_effets(btn_menu)
	if btn_quit: 
		btn_quit.pressed.connect(_on_btn_quitter_pressed)
		_connecter_effets(btn_quit)
		
	# Panel Quitter
	var btn_oui = panel_quitter.find_child("BtnOui", true, false)
	var btn_non = panel_quitter.find_child("BtnNon", true, false)
	
	if btn_oui:
		if not btn_oui.pressed.is_connected(_on_btn_quitter_oui_pressed):
			btn_oui.pressed.connect(_on_btn_quitter_oui_pressed)
		_connecter_effets(btn_oui)
	if btn_non:
		if not btn_non.pressed.is_connected(_on_btn_quitter_non_pressed):
			btn_non.pressed.connect(_on_btn_quitter_non_pressed)
		_connecter_effets(btn_non)

func _connecter_effets(btn: BaseButton) -> void:
	btn.pivot_offset = btn.size / 2
	btn.mouse_entered.connect(func():
		create_tween().set_trans(Tween.TRANS_ELASTIC).tween_property(btn, "scale", Vector2(1.1, 1.1), 0.3)
	)
	btn.mouse_exited.connect(func():
		create_tween().set_trans(Tween.TRANS_ELASTIC).tween_property(btn, "scale", Vector2.ONE, 0.3)
	)
	if sfx_ui: btn.pressed.connect(sfx_ui.play)

#endregion

#region --- 4. NAVIGATION ---

func _on_btn_retry_pressed() -> void:
	$Clic.play()
	PlayerStats.reset_stats()
	get_tree().change_scene_to_file("res://Scenes/Menus/SelectionPersonnage.tscn")

func _on_btn_menu_pressed() -> void:
	$Clic.play()
	PlayerStats.reset_stats()
	get_tree().change_scene_to_file("res://Scenes/Menus/EcranAccueil.tscn")

func _on_btn_quitter_pressed() -> void:
	$Clic.play()
	panel_quitter.visible = true
	panel_info.visible = false
	create_tween().tween_property(panel_quitter, "modulate:a", 1.0, 0.2)

func _on_btn_quitter_oui_pressed() -> void:
	$Clic.play()
	get_tree().change_scene_to_file("res://Scenes/Menus/Quitter.tscn")

func _on_btn_quitter_non_pressed() -> void:
	$Clic.play()
	var t = create_tween()
	t.tween_property(panel_quitter, "modulate:a", 0.0, 0.2)
	await t.finished
	panel_quitter.visible = false
	panel_info.visible = true

#endregion
