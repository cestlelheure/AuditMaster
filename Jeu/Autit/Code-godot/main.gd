# main.gd (version simple, sans feedback)
extends Node2D

@onready var qcm_popup = $QCM_Popup
@onready var aide_popup = $AidePopup
@onready var progress_bar = $ProgressBar

var current_qcm_data = null

func _ready():
	$HelpButton.pressed.connect(aide_popup.afficher)
	$Button1.pressed.connect(_on_bouton_graphe_pressed.bind(1))
	$Button2.pressed.connect(_on_bouton_graphe_pressed.bind(2))
	$Button3.pressed.connect(_on_bouton_graphe_pressed.bind(3))
	$Button4.pressed.connect(_on_bouton_graphe_pressed.bind(4))
	$Button5.pressed.connect(_on_bouton_graphe_pressed.bind(5))
	$Button6.pressed.connect(_on_bouton_graphe_pressed.bind(6))

	qcm_popup.reponse_choisie.connect(_on_qcm_reponse_choisie)
	ScoreManager.score_updated.connect(_on_score_updated)
	_on_score_updated(ScoreManager.current_score, ScoreManager.max_score)

func _on_bouton_graphe_pressed(numero_bouton):
	var building_id = ""
	match numero_bouton:
		1: building_id = "salle_de_sport"
		2: building_id = "logement_crous"
		3: building_id = "resto_u"
		4: building_id = "batiment_informatique"
		5: building_id = "bibliotheque"
		6: building_id = "infirmerie"
	
	# La ligne corrigée est ici :
	current_qcm_data = QuestionManager.get_random_question(building_id)
	
	if current_qcm_data != null:
		qcm_popup.afficher_question(current_qcm_data.question, current_qcm_data.reponses)
	else:
		print("ERREUR: Aucune question trouvée pour le bâtiment : ", building_id)

func _on_qcm_reponse_choisie(reponse):
	if reponse == current_qcm_data.correcte:
		print("Bonne réponse !")
		ScoreManager.add_point()
	else:
		print("Mauvaise réponse !")

func _on_score_updated(new_score, max_score):
	progress_bar.max_value = max_score
	progress_bar.value = new_score


func _on_quit_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/EcranAcceuil.tscn")
