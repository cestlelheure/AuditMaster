# aide_popup.gd
extends PanelContainer

@onready var fermer_button = $VBoxContainer/FermerButton

func _ready():
	# On connecte le bouton "Fermer" à la fonction qui cache la fenêtre.
	fermer_button.pressed.connect(hide)
	
	# On s'assure qu'il est bien caché au démarrage.
	hide()

# Une fonction simple pour montrer la fenêtre
func afficher():
	show()
