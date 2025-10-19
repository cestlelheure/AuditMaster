# qcm_popup.gd (version simple, sans feedback)
extends PanelContainer

signal reponse_choisie(reponse_texte)

var selected_answer = null

@onready var question_label = $VBoxContainer/QuestionLabel
@onready var answer_buttons = [
	$VBoxContainer/ReponseButton1,
	$VBoxContainer/ReponseButton2,
	$VBoxContainer/ReponseButton3,
	$VBoxContainer/ReponseButton4
]
@onready var confirm_button = $VBoxContainer/ConfirmButton

func _ready():
	for button in answer_buttons:
		button.pressed.connect(_on_reponse_pressed.bind(button))
	
	confirm_button.pressed.connect(_on_confirm_pressed)
	hide()

func afficher_question(question_texte: String, reponses_array: Array):
	question_label.text = question_texte
	
	for i in answer_buttons.size():
		if i < reponses_array.size():
			answer_buttons[i].visible = true
			answer_buttons[i].text = reponses_array[i]
		else:
			answer_buttons[i].visible = false
	
	selected_answer = null
	confirm_button.disabled = true
	show()

func _on_reponse_pressed(bouton_presse):
	selected_answer = bouton_presse.text
	confirm_button.disabled = false

func _on_confirm_pressed():
	if selected_answer != null:
		emit_signal("reponse_choisie", selected_answer)
		# On ferme la fenêtre immédiatement
		hide()
