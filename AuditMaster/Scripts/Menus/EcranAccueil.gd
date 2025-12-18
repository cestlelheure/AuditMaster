extends Control
class_name EcranAccueil

## Écran d'Accueil (Menu Principal).
##
## Point d'entrée du jeu. Ce script gère :
## 1. L'animation d'introduction (avec possibilité de la passer).
## 2. Les effets visuels "Juice" sur les boutons (agrandissement élastique).
## 3. La navigation vers le jeu (Sélection Université), les Crédits ou la sortie.

#region --- 1. RÉFÉRENCES & CONFIG ---

## La scène à charger quand on clique sur "Jouer" (Sélection de l'université).
@onready var selection_scene: PackedScene = preload("res://Scenes/Menus/SelectionUniversite.tscn")

## Le panneau de confirmation pour quitter le jeu.
@onready var panel_quitter: Panel = $PanelQuitter

## Le conteneur des boutons principaux (Jouer, Crédits, Quitter).
@onready var main_btns: Control = $btnsAcc

# Nouveaux nœuds pour l'animation et le son
@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var sfx_ui: AudioStreamPlayer = $SfxUI # Optionnel (pour le son)

# --- ÉTAT ---

## Indique si l'animation d'intro est finie.
## Utilisé pour empêcher de relancer l'intro ou pour permettre de la passer (Skip).
var intro_terminee: bool = false
#endregion

#region --- 2. INITIALISATION ---

## Initialisation de la scène.
## Cache les popups, configure les boutons et lance l'animation d'intro.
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
#endregion

#region --- 3. GESTION DU SKIP (PASSER L'INTRO) ---

## Détecte les clics ou touches pour passer l'intro.
## [param event] : L'événement d'entrée (clavier/souris).
func _unhandled_input(event: InputEvent) -> void:
	# Si l'intro tourne encore et que le joueur clique ou appuie sur une touche
	if not intro_terminee and (event is InputEventKey or event is InputEventMouseButton):
		if event.is_pressed():
			_forcer_fin_intro()

## Force la fin immédiate de l'animation d'intro.
## Appelé si le joueur est impatient et clique pendant l'intro.
func _forcer_fin_intro() -> void:
	print("Intro passée par le joueur")
	intro_terminee = true
	
	# On force l'animation à aller directement à la fin
	if anim_player.is_playing():
		anim_player.seek(anim_player.current_animation_length, true)
		anim_player.stop()
	
	# On s'assure que le menu est bien visible
	main_btns.modulate.a = 1.0

## Callback appelé automatiquement à la fin de l'animation (via l'éditeur).
func _on_intro_finished() -> void:
	intro_terminee = true
#endregion

#region --- 4. EFFETS VISUELS (JUICE) ---

## Parcourt tous les boutons de la scène pour leur ajouter des effets.
func _setup_boutons() -> void:
	# Menu Principal
	for bouton in main_btns.get_children():
		if bouton is BaseButton:
			_connecter_effets_bouton(bouton)
	
	# Panneau Quitter
	var boutons_quitter = panel_quitter.find_children("", "BaseButton", true)
	for bouton in boutons_quitter:
		_connecter_effets_bouton(bouton)

## Ajoute dynamiquement des Tweens (animations) aux boutons.
## Fait grossir le bouton quand la souris passe dessus et joue un son au clic.
func _connecter_effets_bouton(bouton: BaseButton) -> void:
	# IMPORTANT : Pivot au centre pour un agrandissement propre
	bouton.pivot_offset = bouton.size / 2
	bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	
	# Animation Survol (Entre) -> Grossissement élastique
	bouton.mouse_entered.connect(func():
		var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
		t.tween_property(bouton, "scale", Vector2(1.1, 1.1), 0.3)
	)
	
	# Animation Survol (Sort) -> Retour à la normale
	bouton.mouse_exited.connect(func():
		var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
		t.tween_property(bouton, "scale", Vector2.ONE, 0.3)
	)
	
	# Son au clic (si le noeud existe)
	if sfx_ui:
		bouton.pressed.connect(sfx_ui.play)
#endregion

#region --- 5. NAVIGATION & BOUTONS ---

## Lance le jeu (Scène de sélection).
func _on_btn_start_button_down() -> void:
	# Petit délai pour laisser le temps au son du clic de se jouer
	$SongClick.play()
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_packed(selection_scene)

## Ouvre la scène des Crédits.
func _on_btn_credits_pressed() -> void:
	$SongClick.play()
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://Scenes/Menus/Credits.tscn")

## Affiche le panneau de confirmation "Quitter".
func _on_btn_quitter_pressed() -> void:
	# Apparition fluide du panneau Quitter
	panel_quitter.visible = true
	main_btns.visible = false
	
	var t = create_tween()
	t.tween_property(panel_quitter, "modulate:a", 1.0, 0.2)

## Confirme la fermeture du jeu.
func _on_btn_quitter_oui_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Menus/Quitter.tscn")

## Annule la fermeture et revient au menu.
func _on_btn_quitter_non_pressed() -> void:
	# Disparition fluide du panneau Quitter
	var t = create_tween()
	t.tween_property(panel_quitter, "modulate:a", 0.0, 0.2)
	await t.finished
	
	panel_quitter.visible = false
	main_btns.visible = true
#endregion
