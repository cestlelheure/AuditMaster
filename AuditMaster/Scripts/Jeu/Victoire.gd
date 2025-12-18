extends Control

## ÉCRAN DE VICTOIRE
## Affiche le score, le rang, et gère la navigation avec confirmation de sortie.

#region --- 1. RÉFÉRENCES ---
# Le panneau principal avec les scores
@onready var panel_score: Panel = $Fond/PanelVictoire
@onready var lbl_score: Label = $Fond/PanelVictoire/LblScore
@onready var lbl_rang: Label = $Fond/PanelVictoire/LblRang

# Les boutons principaux (Menu, Quitter)
@onready var main_btns: HBoxContainer = $Fond/PanelVictoire/HBoxBoutons

# Le panneau de confirmation "Quitter"
@onready var panel_quitter: Panel = $Fond/PanelQuitter

# Audio (Optionnel)
@onready var sfx_ui: AudioStreamPlayer = $SfxUI 

#endregion

#region --- 2. INITIALISATION ---

func _ready() -> void:
	# 1. État initial (Caché pour l'animation)
	panel_score.scale = Vector2.ZERO
	# On s'assure que le pivot est au centre pour le zoom
	panel_score.pivot_offset = panel_score.size / 2 
	
	panel_quitter.visible = false
	panel_quitter.modulate.a = 0
	
	# 2. Calcul des Scores et du Rang
	_calculer_resultats()
	
	# 3. Setup des Boutons (Juice + Connexions)
	_setup_boutons()
	
	# 4. Lancement de l'animation d'entrée
	_anim_entree()

func _calculer_resultats() -> void:
	var comp = PlayerStats.competence
	var cred = PlayerStats.credibilite
	
	# Détermination du Rang
	var rang_titre = "Stagiaire"
	var couleur = Color.LIGHT_GRAY
	
	if comp >= 18 and cred >= 18:
		rang_titre = "LÉGENDE DE L'AUDIT"
		couleur = Color.GOLD
	elif comp >= 15:
		rang_titre = "Expert Confirmé"
		couleur = Color.GREEN_YELLOW
	elif cred >= 15:
		rang_titre = "Diplomate de Génie"
		couleur = Color.CYAN
	else:
		rang_titre = "Auditeur Junior"
		couleur = Color.WHITE
	
	# Mise à jour des Labels
	lbl_score.text = "Compétence : %d  |  Crédibilité : %d" % [comp, cred]
	lbl_rang.text = rang_titre
	lbl_rang.modulate = couleur

func _anim_entree() -> void:
	# Animation "Pop" élastique du panneau de score
	var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	t.tween_property(panel_score, "scale", Vector2.ONE, 0.6)

#endregion

#region --- 3. GESTION DES BOUTONS (JUICE & CONNEXIONS) ---

func _setup_boutons() -> void:
	# 1. Connexions des boutons principaux
	# (On suppose que HBoxBoutons contient BtnMenu et BtnQuitter)
	var btn_menu = main_btns.get_node_or_null("BtnMenu")
	var btn_quit = main_btns.get_node_or_null("BtnQuitter")
	
	if btn_menu:
		btn_menu.pressed.connect(_on_btn_menu_pressed)
		_connecter_effets_bouton(btn_menu)
		
	if btn_quit:
		btn_quit.pressed.connect(_on_btn_quitter_pressed)
		_connecter_effets_bouton(btn_quit)

	# 2. Connexions des boutons du Panel Quitter (Oui/Non)
	# On utilise find_child pour les trouver même s'ils sont dans des sous-conteneurs
	var btn_oui = panel_quitter.find_child("BtnOui", true, false)
	var btn_non = panel_quitter.find_child("BtnNon", true, false)
	
	if btn_oui:
		if not btn_oui.pressed.is_connected(_on_btn_quitter_oui_pressed):
			btn_oui.pressed.connect(_on_btn_quitter_oui_pressed)
		_connecter_effets_bouton(btn_oui)
		
	if btn_non:
		if not btn_non.pressed.is_connected(_on_btn_quitter_non_pressed):
			btn_non.pressed.connect(_on_btn_quitter_non_pressed)
		_connecter_effets_bouton(btn_non)

## Ajoute l'effet "Juice" (agrandissement) et le son
func _connecter_effets_bouton(bouton: BaseButton) -> void:
	bouton.pivot_offset = bouton.size / 2
	bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	
	# Animation Survol
	bouton.mouse_entered.connect(func():
		var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
		t.tween_property(bouton, "scale", Vector2(1.1, 1.1), 0.3)
	)
	
	bouton.mouse_exited.connect(func():
		var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
		t.tween_property(bouton, "scale", Vector2.ONE, 0.3)
	)
	
	# Son
	if sfx_ui:
		bouton.pressed.connect(sfx_ui.play)

#endregion

#region --- 4. NAVIGATION ---

func _on_btn_menu_pressed() -> void:
	$Clic.play()
	PlayerStats.reset_stats()
	get_tree().change_scene_to_file("res://Scenes/Menus/EcranAccueil.tscn")

func _on_btn_quitter_pressed() -> void:
	$Clic.play()
	# On ouvre le panneau de confirmation
	panel_quitter.visible = true
	# On cache/grise les boutons principaux pour éviter de cliquer deux fois
	panel_score.visible = false
	
	var t = create_tween()
	t.tween_property(panel_quitter, "modulate:a", 1.0, 0.2)

func _on_btn_quitter_oui_pressed() -> void:
	$Clic.play()
	get_tree().change_scene_to_file("res://Scenes/Menus/Quitter.tscn")
	

func _on_btn_quitter_non_pressed() -> void:
	$Clic.play()
	# On ferme le panneau
	var t = create_tween()
	t.tween_property(panel_quitter, "modulate:a", 0.0, 0.2)
	await t.finished
	
	panel_quitter.visible = false
	panel_score.visible = true

#endregion
