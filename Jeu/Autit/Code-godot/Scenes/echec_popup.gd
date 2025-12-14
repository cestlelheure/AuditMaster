extends TextureRect

# Vérifie que les noms correspondent à tes enfants dans la scène
@onready var le_texte: Label = $LblEchec
@onready var le_bouton: Button = $BtnEchec

#signal
signal popup_ferme

func _ready():
	# 1. On se cache au lancement
	visible = false
	
	# 2. On connecte le bouton fermer
	if not le_bouton.pressed.is_connected(_on_fermer_pressed):
		le_bouton.pressed.connect(_on_fermer_pressed)

# C'est cette fonction que ton ScenePrincipale appelle !
func afficher(message_erreur: String):
	# On met à jour le texte
	if le_texte:
		le_texte.text = message_erreur
	
	# On s'affiche
	visible = true
	
	# Astuce : On passe devant tout le monde
	move_to_front()

func _on_fermer_pressed():
	visible = false
	popup_ferme.emit()
