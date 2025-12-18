extends Control

## @class EcranTransition
## @brief Écran de chargement temporaire (Splash Screen).
## @details Ce script affiche la scène pendant une courte durée (0.5s) 
## avant de rediriger automatiquement vers le menu principal.

#region --- CYCLE DE VIE ---

## @brief Initialisation de la scène.
## @details Lance un timer d'attente puis change de scène.
## @return void
func _ready() -> void:
	# Pause de 0.5 seconde pour laisser le temps à l'écran de s'afficher
	await get_tree().create_timer(0.5).timeout
	
	# Transition vers l'accueil
	get_tree().change_scene_to_file("res://Scenes/Menus/EcranAccueil.tscn")
#endregion
