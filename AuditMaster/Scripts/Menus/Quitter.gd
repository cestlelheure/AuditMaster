extends Control

@onready var animation_player: AnimationPlayer = $FondNoir/AnimationPlayer 

func _ready() -> void:
	await animation_player.animation_finished
	print("Fermeture")
	get_tree().quit()
