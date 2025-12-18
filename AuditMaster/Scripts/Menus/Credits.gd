extends Control
class_name EcranFinPartie

## Contrôleur de l'écran de fin (Victoire ou Défaite).
##
## Ce script est très simple : il sert uniquement à gérer le bouton
## qui permet au joueur de revenir à l'écran d'accueil pour recommencer une partie.

#region --- NAVIGATION ---

## Fonction appelée quand on clique sur le bouton "Retour au menu".
## Change la scène actuelle pour recharger l'écran d'accueil.
func _on_btn_retour_menu_pressed() -> void:
	$Clic.play()
	get_tree().change_scene_to_file("res://Scenes/Menus/EcranAccueil.tscn")
#endregion
