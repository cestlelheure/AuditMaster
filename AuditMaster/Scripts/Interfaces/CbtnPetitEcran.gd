extends CheckButton
class_name BoutonModeFenetre

## @class BoutonModeFenetre
## @brief Contrôleur du mode d'affichage (Plein écran / Fenêtré).
## @details Ce script est attaché à un CheckButton dans les options. 
## Il agit comme une interface entre l'UI et le DisplayServer de l'OS.

#region --- LOGIQUE D'AFFICHAGE ---

## @brief Bascule le mode d'affichage de la fenêtre.
## @details Fonction de callback déclenchée par le signal 'toggled'.
## Utilise l'API DisplayServer pour une compatibilité cross-platform.
##
## @param toggled_on (bool) L'état du bouton :
## - false : Passe en mode FENÊTRÉ (Windowed).
## - true : Passe en mode PLEIN ÉCRAN (Fullscreen).
## @return void
func _on_toggled(toggled_on: bool) -> void:
	if toggled_on == false:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
#endregion
