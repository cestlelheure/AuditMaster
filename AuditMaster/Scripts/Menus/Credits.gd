extends Control
class_name EcranFinPartie

## @class EcranFinPartie
## @brief Contrôleur générique pour les écrans de fin.
## @details Ce script est utilisé par les scènes de Victoire et de Défaite (si elles n'ont pas de logique complexe).
## Il sert uniquement à gérer la navigation de retour vers le menu principal.

#region --- NAVIGATION ---

## @brief Callback : Retour au menu principal.
## @details Fonction connectée au signal 'pressed' du bouton de l'interface.
## Joue le son de validation et recharge la scène d'accueil.
## @return void
func _on_btn_retour_menu_pressed() -> void:
	$Clic.play()
	get_tree().change_scene_to_file("res://Scenes/Menus/EcranAccueil.tscn")
#endregion
