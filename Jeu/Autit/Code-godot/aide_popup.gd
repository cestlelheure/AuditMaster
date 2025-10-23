extends PanelContainer

@onready var fermer_button = $VBoxContainer/FermerButton

func _ready() -> void:
	fermer_button.pressed.connect(hide)
	hide()

func afficher() -> void:
	show()
