extends Control
class_name EcranQuitter

## @class EcranQuitter
## @brief Gère la séquence de fermeture de l'application.
## @details Joue une dernière animation (souvent un fondu au noir) avant de 
## fermer réellement la fenêtre du jeu via l'OS.

#region --- RÉFÉRENCES ---

## @var animation_player
## @brief Référence au lecteur d'animation pour détecter la fin de la séquence.
@onready var animation_player: AnimationPlayer = $FondNoir/AnimationPlayer

#endregion

#region --- LOGIQUE ---

## @brief Initialise la séquence de sortie.
## @details Attend le signal 'animation_finished' pour garantir que l'écran est noir,
## puis termine le processus du jeu.
## @return void
func _ready() -> void:
	# Attente de la fin de l'animation visuelle
	await animation_player.animation_finished
	
	print("Fermeture de l'application.")
	# Fermeture réelle du processus
	get_tree().quit()
#endregion
