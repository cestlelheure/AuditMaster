extends PanelContainer

func _ready() -> void:
	# On s'assure qu'il est bien caché au démarrage.
	hide()

# Une fonction simple pour montrer la fenêtre
func afficher() -> void:
	show()

func _on_fermer_button_button_down() -> void:
	# Cache la fenêtre et émet un signal si besoin
	hide()
