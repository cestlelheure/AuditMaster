extends TextureRect
class_name PopupEchec

## @class PopupEchec
## @brief Fenêtre modale d'information (Popup).
## @details Ce script gère l'affichage d'un message temporaire (erreur, warning) au premier plan.
## Il sert de bloquant visuel pour forcer la lecture d'une information critique.

#region --- SIGNAUX ---

## @brief Signal émis lorsque le popup est fermé par l'utilisateur.
## @details Permet au script appelant d'attendre la fin de la lecture via 'await'.
signal popup_ferme
#endregion

#region --- RÉFÉRENCES UI ---

## @var le_texte
## @brief Référence au Label contenant le message.
@onready var le_texte: Label = $LblEchec

## @var le_bouton
## @brief Référence au Bouton de validation/fermeture.
@onready var le_bouton: Button = $BtnEchec
#endregion

#region --- INITIALISATION ---

## @brief Initialisation du cycle de vie du composant.
## @details Masque le popup au lancement et sécurise la connexion des signaux.
## @return void
func _ready():
	# 1. État initial : Invisible
	visible = false
	
	# 2. Connexion défensive du callback
	if not le_bouton.pressed.is_connected(_on_fermer_pressed):
		le_bouton.pressed.connect(_on_fermer_pressed)
#endregion

#region --- FONCTIONS PUBLIQUES ---

## @brief Active et affiche la fenêtre modale.
## @details Met à jour le texte et force le rendu au premier plan (Z-Index).
##
## @param message_erreur (String) Le texte descriptif de l'erreur ou de l'info.
## @return void
func afficher(message_erreur: String):
	# Injection du texte
	if le_texte:
		le_texte.text = message_erreur
	
	# Affichage
	visible = true
	
	# Manipulation du Tree Order pour garantir la visibilité par dessus tout le reste
	move_to_front()
#endregion

#region --- ACTIONS ---

## @brief Callback déclenché par le clic sur le bouton de fermeture.
## @details Cache le nœud et notifie les observateurs via le signal.
## @return void
func _on_fermer_pressed():
	visible = false
	popup_ferme.emit()
#endregion
