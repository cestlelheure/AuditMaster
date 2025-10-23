extends Node2D

@onready var qcm_popup = $QCM_Popup
@onready var aide_popup = $AidePopup
@onready var competence_label = $CompetenceLabel
@onready var credibilite_label = $CredibiliteLabel
@onready var echec_popup = $EchecPopup

var current_building_id = ""
var current_qcm_data = null
var building_map = {
	1: "salle_de_sport",
	2: "logement_crous",
	3: "resto_u",
	4: "batiment_informatique",
	5: "bibliotheque",
	6: "infirmerie"
}

func _ready():
	$HelpButton.pressed.connect(aide_popup.afficher)
	$QuitButton.pressed.connect(_on_quit_button_pressed)

	for i in range(1, 7):
		var bouton = get_node_or_null("Button" + str(i))
		if bouton:
			bouton.pressed.connect(_on_bouton_graphe_pressed.bind(i))

	qcm_popup.reponse_choisie.connect(_on_qcm_reponse_choisie)
	PlayerStats.stats_updated.connect(_on_stats_updated)
	_on_stats_updated(PlayerStats.competence, PlayerStats.credibilite)
	_colorier_les_batiments()


func _on_bouton_graphe_pressed(numero_bouton):
	current_building_id = building_map.get(numero_bouton)
	if current_building_id.is_empty(): return
	
	var building_data = QuestionManager.get_building_data(current_building_id)
	if building_data == null: return

	if PlayerStats.competence >= building_data.requis_competence and PlayerStats.credibilite >= building_data.requis_credibilite:
		current_qcm_data = QuestionManager.get_random_question(current_building_id)
		if current_qcm_data != null:
			qcm_popup.afficher_question(current_qcm_data.question, current_qcm_data.reponses)
	else:
		var message_echec = "Stats insuffisantes pour cet audit.\n\nRequis : %d Compétence, %d Crédibilité." % [building_data.requis_competence, building_data.requis_credibilite]
		echec_popup.afficher(message_echec)
		
		var bouton_presse = get_node("Button" + str(numero_bouton))
		bouton_presse.disabled = true
		await get_tree().create_timer(5.0).timeout
		bouton_presse.disabled = false
		
		
func _on_qcm_reponse_choisie(reponse):
	var building_data = QuestionManager.get_building_data(current_building_id)
	
	if current_qcm_data and reponse == current_qcm_data.correcte:
		var recompense = building_data.recompense
		PlayerStats.modifier_stats(recompense.competence, recompense.credibilite)
	else:
		var penalite_qcm = building_data.penalite_qcm
		PlayerStats.modifier_stats(penalite_qcm.competence, penalite_qcm.credibilite)
		
		var explication = current_qcm_data.explication
		var message_feedback = "Réponse incorrecte.\n\nExplication : %s" % explication
		echec_popup.afficher(message_feedback)


func _on_stats_updated(competence, credibilite):
	competence_label.text = "Compétence : " + str(competence)
	credibilite_label.text = "Crédibilité : " + str(credibilite)


func _on_quit_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")


func _colorier_les_batiments():
	for i in range(1, 7):
		var bouton = get_node_or_null("Button" + str(i))
		if not bouton: continue

		var building_id = building_map.get(i, "")
		var building_data = QuestionManager.get_building_data(building_id)
		
		if building_data:
			var difficulte = building_data.requis_competence + building_data.requis_credibilite
			var style_box = StyleBoxFlat.new()
			var epaisseur_bordure = 5

			style_box.bg_color = Color(0, 0, 0, 0)
			style_box.border_width_left = epaisseur_bordure
			style_box.border_width_right = epaisseur_bordure
			style_box.border_width_top = epaisseur_bordure
			style_box.border_width_bottom = epaisseur_bordure
			style_box.content_margin_left = epaisseur_bordure
			style_box.content_margin_right = epaisseur_bordure
			style_box.content_margin_top = epaisseur_bordure
			style_box.content_margin_bottom = epaisseur_bordure
			
			if difficulte <= 10:
				style_box.border_color = Color.GREEN
			elif difficulte <= 25:
				style_box.border_color = Color.ORANGE
			else:
				style_box.border_color = Color.RED
			
			bouton.add_theme_stylebox_override("normal", style_box)
