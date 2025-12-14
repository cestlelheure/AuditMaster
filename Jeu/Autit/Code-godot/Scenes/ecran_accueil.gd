extends Control

# Préchargement de la scène suivante
@onready var selection_scene = preload("res://Scenes/selection_universite.tscn")

# Références UI
@onready var panel_quitter: Panel = $PanelQuitter
@onready var main_btns: VBoxContainer = $btnsAcc

func _ready() -> void:
	# Initialisation classique : on remet l'interface au propre et on configure les curseurs de souris
	_reset_affichage()
	_setup_curseurs()
func _reset_affichage() -> void:
	# On s'assure que la popup de confirmation est bien cachée et que le menu principal est visible
	panel_quitter.visible = false
	main_btns.visible = true

func _setup_curseurs() -> void:
	# UX : On boucle sur les boutons du menu principal pour afficher le curseur "Main" au survol
	for bouton in main_btns.get_children():
		if bouton is BaseButton:
			bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	# On fait pareil pour ceux de la popup "Quitter", en cherchant récursivement tous les boutons à l'intérieur
	var boutons_quitter = panel_quitter.find_children("", "BaseButton", true)
	for bouton in boutons_quitter:
		bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

#Start
func _on_btn_start_button_down() -> void:
	# Petite pause de 0.5s pour laisser l'animation du bouton se finir (UX) avant de changer d'écran
	await get_tree().create_timer(0.5).timeout
	# On change vers la scène de sélection en utilisant la version préchargée (PackedScene) pour la fluidité
	get_tree().change_scene_to_packed(selection_scene)

#Credits
func _on_btn_credits_pressed() -> void:
	# Navigation simple : on charge directement le fichier de la scène des crédits
	get_tree().change_scene_to_file("res://Scenes/Credits.tscn")

#Quitter
func _on_btn_quitter_pressed() -> void:
	# Le joueur clique sur "Quitter", on affiche la pop-up de confirmation et on cache le reste pour éviter les distractions
	panel_quitter.visible = true
	main_btns.visible = false
func _on_btn_quitter_oui_pressed() -> void:
	# Confirmation validée : on ferme complètement l'application (Retour au bureau Windows/Mac/Linux)
	get_tree().quit()
func _on_btn_quitter_non_pressed() -> void:
	# Le joueur a changé d'avis, on ferme la pop-up et on réaffiche le menu normal
	_reset_affichage()
