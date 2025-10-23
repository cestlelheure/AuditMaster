extends Node2D

@onready var qcm_popup = $QCM_Popup
@onready var aide_popup = $AidePopup
@onready var competence_label = $CompetenceLabel
@onready var credibilite_label = $CredibiliteLabel
@onready var echec_popup = $EchecPopup
@onready var progress_bar = $ProgressBar # <-- Référence à la barre

var current_building_id = ""
var current_qcm_data = null
var building_map = {
	1: "salle_de_sport", 2: "logement_crous", 3: "resto_u",
	4: "batiment_informatique", 5: "bibliotheque", 6: "infirmerie"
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
	
	# --- CONNEXION DE LA BARRE DE PROGRESSION ---
	PlayerStats.audit_reussi.connect(_mettre_a_jour_barre_progression)

	_on_stats_updated(PlayerStats.competence, PlayerStats.credibilite)
	_mettre_a_jour_etat_boutons()
	_mettre_a_jour_barre_progression() # On initialise la barre


func _on_bouton_graphe_pressed(numero_bouton):
	# ... (cette fonction ne change pas) ...
	var building_id = building_map.get(numero_bouton)
	if building_id.is_empty(): return
	
	if PlayerStats.a_deja_reussi(building_id):
		echec_popup.afficher("Cet audit a déjà été complété avec succès.")
		return

	var building_data = QuestionManager.get_building_data(building_id)
	if building_data == null: return

	if PlayerStats.competence >= building_data.requis_competence and PlayerStats.credibilite >= building_data.requis_credibilite:
		current_building_id = building_id
		current_qcm_data = QuestionManager.get_random_question(building_id)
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
	# ... (cette fonction ne change pas, elle appelle déjà PlayerStats.completer_audit) ...
	var building_data = QuestionManager.get_building_data(current_building_id)
	
	if current_qcm_data and reponse == current_qcm_data.correcte:
		var recompense = building_data.recompense
		PlayerStats.modifier_stats(recompense.competence, recompense.credibilite)
		PlayerStats.completer_audit(current_building_id)
		_mettre_a_jour_etat_boutons()
	else:
		var penalite_qcm = building_data.penalite_qcm
		PlayerStats.modifier_stats(penalite_qcm.competence, penalite_qcm.credibilite)
		
		var explication = current_qcm_data.explication
		var message_feedback = "Réponse incorrecte.\n\nExplication : %s" % explication
		echec_popup.afficher(message_feedback)


func _on_stats_updated(competence, credibilite):
	# ... (cette fonction ne change pas) ...
	competence_label.text = "Compétence : " + str(competence)
	credibilite_label.text = "Crédibilité : " + str(credibilite)


func _on_quit_button_pressed():
	# ... (cette fonction ne change pas) ...
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")

func _mettre_a_jour_etat_boutons():
	# ... (cette fonction ne change pas) ...
	for i in range(1, 7):
		var bouton = get_node_or_null("Button" + str(i))
		var building_id = building_map.get(i)
		
		if bouton and not building_id.is_empty():
			if PlayerStats.a_deja_reussi(building_id):
				bouton.modulate = Color(0.5, 0.5, 0.5, 1.0)
			else:
				bouton.disabled = false
				bouton.modulate = Color(1.0, 1.0, 1.0, 1.0)

# --- FONCTION POUR LA BARRE DE PROGRESSION ---
func _mettre_a_jour_barre_progression():
	progress_bar.max_value = building_map.size() # Le max est le nombre de bâtiments (6)
	progress_bar.value = PlayerStats.audits_reussis.size() # La valeur est le nombre d'audits réussis
