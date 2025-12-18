extends Control
class_name Victoire

## @class Victoire
## @brief Écran de fin de partie (Succès).
## @details Affiche le score final, calcule le rang obtenu selon les performances (Compétence/Crédibilité)
## et gère la navigation pour retourner au menu ou quitter.

#region --- 1. RÉFÉRENCES ---

## @var panel_score
## @brief Le panneau principal contenant les résultats.
@onready var panel_score: Panel = $Fond/PanelVictoire

## @var lbl_score
## @brief Affiche les valeurs brutes (Compétence / Crédibilité).
@onready var lbl_score: Label = $Fond/PanelVictoire/LblScore

## @var lbl_rang
## @brief Affiche le titre honorifique obtenu (ex: "Légende de l'Audit").
@onready var lbl_rang: Label = $Fond/PanelVictoire/LblRang

## @var main_btns
## @brief Conteneur horizontal des boutons d'action principaux.
@onready var main_btns: HBoxContainer = $Fond/PanelVictoire/HBoxBoutons

## @var panel_quitter
## @brief Panneau de confirmation de sortie (Modal).
@onready var panel_quitter: Panel = $Fond/PanelQuitter

## @var sfx_ui
## @brief Lecteur audio pour les effets d'interface.
@onready var sfx_ui: AudioStreamPlayer = $SfxUI

#endregion

#region --- 2. INITIALISATION ---

## @brief Initialise la scène de victoire.
## @details Prépare les éléments graphiques (cachés au départ), lance le calcul des scores
## et déclenche l'animation d'entrée.
## @return void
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

## @brief Calcule le rang du joueur basé sur ses statistiques finales.
## @details Récupère les données depuis PlayerStats et attribue un titre et une couleur.
## Algorithme de classement :
## - Stats > 18 : Légende (Or)
## - Comp > 15 : Expert (Vert)
## - Cred > 15 : Diplomate (Cyan)
## - Sinon : Junior (Blanc)
## @return void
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
	lbl_score.text = "Compétence : %d  |  Crédibilité : %d" % [comp, cred]
	lbl_rang.text = rang_titre
	lbl_rang.modulate = couleur

## @brief Anime l'apparition du panneau de score.
## @details Utilise un Tween avec transition ELASTIC pour un effet de "Pop".
## @return void
func _anim_entree() -> void:
	# Animation "Pop" élastique du panneau de score
	var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	t.tween_property(panel_score, "scale", Vector2.ONE, 0.6)

#endregion

#region --- 3. GESTION DES BOUTONS (JUICE & CONNEXIONS) ---

## @brief Configure et connecte tous les boutons de l'interface.
## @details Recherche les boutons dans l'arborescence et leur applique [_connecter_effets_bouton].
## @return void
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

## @brief Ajoute des effets visuels et sonores aux boutons.
## @details Connecte les signaux mouse_entered/exited pour créer un effet de zoom (Juice).
## @param bouton (BaseButton) Le bouton à modifier.
## @return void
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

## @brief Callback : Retour au menu principal.
## @details Réinitialise les stats via PlayerStats avant de changer de scène.
## @return void
func _on_btn_menu_pressed() -> void:
	$Clic.play()
	PlayerStats.reset_stats()
	get_tree().change_scene_to_file("res://Scenes/Menus/EcranAccueil.tscn")

## @brief Callback : Ouvre la demande de confirmation de sortie.
## @details Affiche le panneau 'panel_quitter' et cache le score.
## @return void
func _on_btn_quitter_pressed() -> void:
	$Clic.play()
	# On ouvre le panneau de confirmation
	panel_quitter.visible = true
	# On cache/grise les boutons principaux pour éviter de cliquer deux fois
	panel_score.visible = false
	
	var t = create_tween()
	t.tween_property(panel_quitter, "modulate:a", 1.0, 0.2)

## @brief Callback : Quitte le jeu (Confirmé).
## @return void
func _on_btn_quitter_oui_pressed() -> void:
	$Clic.play()
	get_tree().change_scene_to_file("res://Scenes/Menus/Quitter.tscn")
	
## @brief Callback : Annule la sortie.
## @return void
func _on_btn_quitter_non_pressed() -> void:
	$Clic.play()
	# On ferme le panneau
	var t = create_tween()
	t.tween_property(panel_quitter, "modulate:a", 0.0, 0.2)
	await t.finished
	
	panel_quitter.visible = false
	panel_score.visible = true

#endregion
