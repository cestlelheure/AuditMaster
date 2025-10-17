extends PanelContainer

signal reponse_choisie(reponse_texte)

# On ajoute une variable pour garder en mémoire la réponse sélectionnée
var selected_answer = null

# On ajoute les raccourcis vers nos nœuds
@onready var question_label = $VBoxContainer/QuestionLabel
@onready var reponse_button_1 = $VBoxContainer/ReponseButton1
@onready var reponse_button_2 = $VBoxContainer/ReponseButton2
@onready var reponse_button_3 = $VBoxContainer/ReponseButton3
@onready var confirm_button = $VBoxContainer/ConfirmButton # <-- Raccourci vers le nouveau bouton


func _ready():
	# On connecte les boutons de réponse à leur fonction
	reponse_button_1.pressed.connect(_on_reponse_pressed.bind(reponse_button_1))
	reponse_button_2.pressed.connect(_on_reponse_pressed.bind(reponse_button_2))
	reponse_button_3.pressed.connect(_on_reponse_pressed.bind(reponse_button_3))
	
	# On connecte le nouveau bouton de confirmation à sa propre fonction
	confirm_button.pressed.connect(_on_confirm_pressed)
	
	hide()


# Quand on affiche la question, on réinitialise tout
func afficher_question(question_texte: String, reponses_array: Array):
	question_label.text = question_texte
	reponse_button_1.text = reponses_array[0]
	reponse_button_2.text = reponses_array[1]
	reponse_button_3.text = reponses_array[2]
	
	# On réinitialise la réponse choisie et on désactive le bouton "Confirmer"
	selected_answer = null
	confirm_button.disabled = true
	
	show()


# MAINTENANT, quand on clique sur une réponse...
func _on_reponse_pressed(bouton_presse):
	# ...on sauvegarde simplement le choix dans notre variable...
	selected_answer = bouton_presse.text
	# ...et on active le bouton "Confirmer".
	confirm_button.disabled = false
	# On pourrait aussi ajouter un effet visuel ici pour montrer quel bouton est sélectionné.


# CETTE NOUVELLE fonction s'active quand on clique sur "Confirmer"
func _on_confirm_pressed():
	# On vérifie qu'une réponse a bien été sélectionnée
	if selected_answer != null:
		# On envoie le signal avec la réponse sauvegardée
		emit_signal("reponse_choisie", selected_answer)
		# Et on cache la fenêtre
		hide()
