extends Control

## Écran d'Accueil
## Gère l'animation d'entrée, les effets visuels des boutons et la navigation.

# --- RÉFÉRENCES (NODES) ---
@onready var selection_scene: PackedScene = preload("res://Scenes/selection_universite.tscn")

@onready var panel_quitter: Panel = $PanelQuitter
@onready var main_btns: Control = $btnsAcc # On met Control pour accepter HBox ou VBox
#@onready var fond: TextureRect = $Fond

# Nouveaux nœuds à ajouter dans ta scène si ce n'est pas fait :
@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var sfx_ui: AudioStreamPlayer = $SfxUI # Optionnel (pour le son)

# --- ÉTAT ---
var intro_terminee: bool = false

func _ready() -> void:
	# 1. On cache le panneau quitter au départ
	panel_quitter.visible = false
	panel_quitter.modulate.a = 0
	
	# 2. On connecte les effets "Juice" (agrandissement) sur les boutons
	_setup_boutons()
	
	# 3. Lancement de l'intro
	# Assure-toi d'avoir créé l'animation "apparition_interface" dans l'éditeur !
	if anim_player.has_animation("apparition_interface"):
		anim_player.play("apparition_interface")
	else:
		# Sécurité si l'animation n'existe pas encore
		print("ATTENTION : Animation 'apparition_interface' manquante.")
		main_btns.modulate.a = 1.0
		intro_terminee = true

# --- GESTION DU SKIP (Passer l'intro) ---
func _unhandled_input(event: InputEvent) -> void:
	# Si l'intro tourne encore et que le joueur clique ou appuie sur une touche
	if not intro_terminee and (event is InputEventKey or event is InputEventMouseButton):
		if event.is_pressed():
			_forcer_fin_intro()

func _forcer_fin_intro() -> void:
	print("Intro passée par le joueur")
	intro_terminee = true
	
	# On force l'animation à aller directement à la fin
	if anim_player.is_playing():
		anim_player.seek(anim_player.current_animation_length, true)
		anim_player.stop()
	
	# On s'assure que le menu est bien visible
	main_btns.modulate.a = 1.0

# Cette fonction doit être appelée par l'AnimationPlayer à la fin de l'anim (Clé "Call Method")
# Ou tu peux juste laisser le joueur cliquer.
func _on_intro_finished() -> void:
	intro_terminee = true

# --- EFFETS VISUELS (JUICE) ---
func _setup_boutons() -> void:
	# Menu Principal
	for bouton in main_btns.get_children():
		if bouton is BaseButton:
			_connecter_effets_bouton(bouton)
	
	# Panneau Quitter
	var boutons_quitter = panel_quitter.find_children("", "BaseButton", true)
	for bouton in boutons_quitter:
		_connecter_effets_bouton(bouton)

func _connecter_effets_bouton(bouton: BaseButton) -> void:
	# IMPORTANT : Pivot au centre pour un agrandissement propre
	bouton.pivot_offset = bouton.size / 2
	bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	
	# Animation Survol (Entre)
	bouton.mouse_entered.connect(func():
		var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
		t.tween_property(bouton, "scale", Vector2(1.1, 1.1), 0.3)
	)
	
	# Animation Survol (Sort)
	bouton.mouse_exited.connect(func():
		var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
		t.tween_property(bouton, "scale", Vector2.ONE, 0.3)
	)
	
	# Son au clic (si le noeud existe)
	if sfx_ui:
		bouton.pressed.connect(sfx_ui.play)

# --- NAVIGATION & BOUTONS ---

func _on_btn_start_button_down() -> void:
	# Petit délai pour entendre le clic
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_packed(selection_scene)

func _on_btn_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Credits.tscn")

func _on_btn_quitter_pressed() -> void:
	# Apparition fluide du panneau Quitter
	panel_quitter.visible = true
	main_btns.visible = false
	
	var t = create_tween()
	t.tween_property(panel_quitter, "modulate:a", 1.0, 0.2)

func _on_btn_quitter_oui_pressed() -> void:
	get_tree().quit()

func _on_btn_quitter_non_pressed() -> void:
	# Disparition fluide du panneau Quitter
	var t = create_tween()
	t.tween_property(panel_quitter, "modulate:a", 0.0, 0.2)
	await t.finished
	
	panel_quitter.visible = false
	main_btns.visible = true
