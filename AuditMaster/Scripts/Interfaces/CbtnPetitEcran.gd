extends CheckButton
class_name BoutonModeFenetre

## Contrôleur du mode d'affichage (Plein écran / Fenêtré).
##
## Ce script est attaché à un CheckButton (souvent dans les options).
## Il communique directement avec le [DisplayServer] pour modifier la fenêtre du jeu.

#region --- LOGIQUE D'AFFICHAGE ---

## Fonction appelée automatiquement lorsque le joueur clique sur le bouton.
## Bascule le mode d'affichage selon l'état du bouton (Coché/Décoché).
##
## [param toggled_on] : L'état du bouton.
## - [code]true[/code] (Coché) : Passe le jeu en mode **FENÊTRÉ**.
## - [code]false[/code] (Décoché) : Passe le jeu en mode **PLEIN ÉCRAN**.
func _on_toggled(toggled_on: bool) -> void:
	if toggled_on == false:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
#endregion
