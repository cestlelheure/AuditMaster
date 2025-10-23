# main.gd (Version finale complète)
extends Node2D

@onready var qcm_popup = $QCM_Popup
@onready var aide_popup = $AidePopup
@onready var competence_label = $CompetenceLabel
@onready var credibilite_label = $CredibiliteLabel
@onready var echec_popup = $EchecPopup

var current_building_id = ""
var current_qcm_data = null

func _ready():
	# Connexion des boutons d'interface
	$HelpButton.pressed.connect(aide_popup.afficher)
	$QuitButton.pressed.connect(_on_quit_button_pressed) 

	# Connexions des boutons de bâtiment
	$Button1.pressed.connect(_on_bouton_graphe_pressed.bind(1))
	$Button2.pressed.connect(_on_bouton_graphe_pressed.bind(2))
	$Button3.pressed.connect(_on_bouton_graphe_pressed.bind(3))
	$Button4.pressed.connect(_on_bouton_graphe_pressed.bind(4))
	$Button5.pressed.connect(_on_bouton_graphe_pressed.bind(5))
	$Button6.pressed.connect(_on_bouton_graphe_pressed.bind(6))

	# Connexions des systèmes
	qcm_popup.reponse_choisie.connect(_on_qcm_reponse_choisie)
	PlayerStats.stats_updated.connect(_on_stats_updated)
	_on_stats_updated(PlayerStats.competence, PlayerStats.credibilite)
	_colorier_les_batiments()


func _on_bouton_graphe_pressed(numero_bouton):
	var building_id = ""
	match numero_bouton:
		1: building_id = "salle_de_sport"
		2: building_id = "logement_crous"
		3: building_id = "resto_u"
		4: building_id = "batiment_informatique"
		5: building_id = "bibliotheque"
		6: building_id = "infirmerie"
	
	var building_data = QuestionManager.get_building_data(building_id)
	if building_data == null: return

	# On vérifie si l'audit est possible
	if PlayerStats.competence >= building_data.requis_competence and PlayerStats.credibilite >= building_data.requis_credibilite:
		# AUDIT RÉUSSI : On lance le QCM (cette partie ne change pas)
		current_building_id = building_id
		current_qcm_data = QuestionManager.get_random_question(building_id)
		if current_qcm_data != null:
			qcm_popup.afficher_question(current_qcm_data.question, current_qcm_data.reponses)
	else:
		# AUDIT ÉCHOUÉ : On affiche le message SANS pénalité

		# La ligne qui enlevait les points a été supprimée.
		# var penalite = building_data.penalite
		# PlayerStats.modifier_stats(penalite.competence, penalite.credibilite)
		
		# On affiche le pop-up d'échec pour expliquer
		var message_echec = "Stats insuffisantes pour cet audit.\n\nRequis : %d Compétence, %d Crédibilité." % [building_data.requis_competence, building_data.requis_credibilite]
		echec_popup.afficher(message_echec)
		
		# On désactive le bouton et on le réactive après 5 secondes (on garde ça pour éviter le spam)
		var bouton_presse = get_node("Button" + str(numero_bouton))
		bouton_presse.disabled = true
		await get_tree().create_timer(5.0).timeout
		bouton_presse.disabled = false
		
##############################################
func _on_qcm_reponse_choisie(reponse):
	# On récupère les données du bâtiment actuel
	var building_data = QuestionManager.get_building_data(current_building_id)
	
	if current_qcm_data and reponse == current_qcm_data.correcte:
		# Si la réponse est bonne, on applique la récompense
		print("Bonne réponse ! Récompense obtenue.")
		var recompense = building_data.recompense
		PlayerStats.modifier_stats(recompense.competence, recompense.credibilite)
	else:
		# Si la réponse est fausse, on applique la pénalité du QCM
		print("Mauvaise réponse ! Pénalité appliquée.")
		
		# --- LIGNES AJOUTÉES ---
		var penalite_qcm = building_data.penalite_qcm
		PlayerStats.modifier_stats(penalite_qcm.competence, penalite_qcm.credibilite)
		
		# Et on affiche toujours l'explication
		var explication = current_qcm_data.explication
		var message_feedback = "Réponse incorrecte.\n\nExplication : %s" % explication
		echec_popup.afficher(message_feedback)


func _on_stats_updated(competence, credibilite):
	competence_label.text = "Compétence : " + str(competence)
	credibilite_label.text = "Crédibilité : " + str(credibilite)



func _on_quit_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/EcranAcceuil.tscn")


func _colorier_les_batiments():
	for i in range(1, 7):
		var bouton = get_node_or_null("Button" + str(i))
		if not bouton: continue

		var building_id = ""
		match i:
			1: building_id = "salle_de_sport"
			2: building_id = "logement_crous"
			3: building_id = "resto_u"
			4: building_id = "batiment_informatique"
			5: building_id = "bibliotheque"
			6: building_id = "infirmerie"
		
		var building_data = QuestionManager.get_building_data(building_id)
		if building_data:
			var difficulte = building_data.requis_competence + building_data.requis_credibilite
			
			var style_box = StyleBoxFlat.new()
			style_box.bg_color = Color(0, 0, 0, 0) # Fond transparent
			
			var epaisseur_bordure = 5 # On met l'épaisseur dans une variable
			
			# On définit l'épaisseur de la bordure
			style_box.border_width_left = epaisseur_bordure
			style_box.border_width_right = epaisseur_bordure
			style_box.border_width_top = epaisseur_bordure
			style_box.border_width_bottom = epaisseur_bordure
			
			# --- LES LIGNES MAGIQUES AJOUTÉES ---
			# On crée une marge intérieure de la même taille que la bordure
			style_box.content_margin_left = epaisseur_bordure
			style_box.content_margin_right = epaisseur_bordure
			style_box.content_margin_top = epaisseur_bordure
			style_box.content_margin_bottom = epaisseur_bordure
			
			# On choisit la couleur de la bordure
			if difficulte <= 10: # Facile
				style_box.border_color = Color.GREEN
			elif difficulte <= 25: # Moyen
				style_box.border_color = Color.ORANGE
			else: # Difficile
				style_box.border_color = Color.RED
			
			bouton.add_theme_stylebox_override("normal", style_box)
