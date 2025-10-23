# echec_popup.gd
extends PanelContainer

@onready var message_label = $VBoxContainer/MessageLabel

func _ready():
	$VBoxContainer/FermerButton.pressed.connect(hide)
	hide()

func afficher(message):
	message_label.text = message
	show()
