extends TextureRect
class_name PopupEchec

## Fenêtre Modale d'Information (Popup).
##
## Ce script gère l'affichage d'un message temporaire à l'écran (souvent une erreur ou un avertissement).
## Il agit comme une "alerte" qui passe au premier plan pour avertir le joueur.

#region --- SIGNAUX ---

## Signal émis lorsque le joueur clique sur le bouton de fermeture.
## Utile pour que le script principal attende ([code]await[/code]) que le joueur ait lu le message.
signal popup_ferme
#endregion

#region --- RÉFÉRENCES UI ---

## Le label qui contiendra le message textuel.
@onready var le_texte: Label = $LblEchec

## Le bouton pour fermer la fenêtre ("OK" ou "Fermer").
@onready var le_bouton: Button = $BtnEchec
#endregion

#region --- INITIALISATION ---

func _ready():
	# 1. On se cache au lancement pour ne pas gêner la vue
	visible = false
	
	# 2. Connexion de sécurité du bouton fermer
	if not le_bouton.pressed.is_connected(_on_fermer_pressed):
		le_bouton.pressed.connect(_on_fermer_pressed)
#endregion

#region --- FONCTIONS PUBLIQUES ---

## Affiche la fenêtre avec un message personnalisé.
##
## [param message_erreur] : Le texte à afficher au joueur.
func afficher(message_erreur: String):
	# On met à jour le texte
	if le_texte:
		le_texte.text = message_erreur
	
	# On s'affiche
	visible = true
	
	# Astuce : On passe devant tout le monde (Z-Index simulé) pour être sûr d'être vu
	move_to_front()
#endregion

#region --- ACTIONS ---

## Action du bouton de fermeture.
## Cache la fenêtre et prévient le reste du jeu via le signal.
func _on_fermer_pressed():
	visible = false
	popup_ferme.emit()
#endregion
