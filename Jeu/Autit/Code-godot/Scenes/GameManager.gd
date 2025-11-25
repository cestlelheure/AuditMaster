extends Node

# --- LIENS VERS L'INTERFACE (À remplir dans l'Inspecteur) ---
@export_group("Interface")
@export var scene_ui: Control # Ton nœud racine (ScenePrincipale)
@export var lbl_competence: Label
@export var lbl_credibilite: Label
@export var progress_bar: ProgressBar
@export var conteneur_boutons_ville: Control
@export var echec_popup: PanelContainer # Ton instance EchecPopup

@export_group("QCM Interface")
@export var lbl_titre_audit: Label
@export var lbl_question: Label
@export var boutons_reponse: Array[Button] # Glisse tes 4 boutons ici

# --- DONNÉES DU JEU ---
var building_map = {
	"Button1": "salle_de_sport",
	"Button2": "logement_crous",
	"Button3": "resto_u",
	"Button4": "batiment_informatique",
	"Button5": "bibliotheque",
	"Button6": "infirmerie",
	"Button7": "service_admin",
	"Button8": "orientation"
}

var nom_audit_en_cours: String = ""
var current_qcm_data = null

# --- INITIALISATION ---
func _ready() -> void:
	# 1. On applique les bonus de départ
	PlayerStats.appliquer_bonus_demarrage()
	
	# 2. On connecte les signaux des stats
	PlayerStats.stats_updated.connect(_update_labels)
	PlayerStats.audit_reussi.connect(_update_barre)
	
	# 3. On connecte les boutons de la ville (Bâtiments)
	for bouton in conteneur_boutons_ville.get_children():
		if bouton is BaseButton:
			bouton.pressed.connect(_on_batiment_click.bind(bouton))
			
	# 4. On connecte les boutons du QCM (Réponses)
	for btn in boutons_reponse:
		btn.pressed.connect(_on_reponse_click.bind(btn))
	
	# 5. Mise à jour initiale
	_update_labels(PlayerStats.competence, PlayerStats.credibilite)
	_update_barre()
	_colorier_boutons() # Ajoute les bordures de difficulté

# --- LOGIQUE : QUAND ON CLIQUE SUR UN BÂTIMENT ---
func _on_batiment_click(bouton: BaseButton) -> void:
	var id_batiment = building_map.get(bouton.name)
	if id_batiment == null: return

	# Vérif 1 : Déjà fait ?
	if PlayerStats.a_deja_reussi(id_batiment):
		# On force l'affichage du popup échec même si l'UI veut ouvrir autre chose
		if echec_popup: echec_popup.afficher("Déjà audité avec succès !")
		return

	# Vérif 2 : Stats suffisantes ?
	var data = QuestionManager.get_building_data(id_batiment)
	if PlayerStats.competence >= data.requis.competence and PlayerStats.credibilite >= data.requis.credibilite:
		# SUCCÈS -> On prépare les données pour l'UI
		nom_audit_en_cours = id_batiment
		_preparer_qcm(id_batiment)
		
		# On demande au script d'affichage d'ouvrir le QCM
		# (Assure-toi que ton script UI a bien la fonction open_qcm)
		if scene_ui.has_method("open_qcm"):
			scene_ui.open_qcm("Audit : " + id_batiment.capitalize())
	else:
		# ÉCHEC -> Message + Blocage
		var msg = "Niveau insuffisant !\nRequis : Comp %d | Créd %d" % [data.requis.competence, data.requis.credibilite]
		if echec_popup: echec_popup.afficher(msg)
		
		bouton.disabled = true
		await get_tree().create_timer(2.0).timeout
		bouton.disabled = false

# --- LOGIQUE : PRÉPARATION DU QCM ---
func _preparer_qcm(id_batiment):
	current_qcm_data = QuestionManager.get_random_question(id_batiment)
	
	if current_qcm_data:
		# On remplit les textes de l'interface
		lbl_question.text = current_qcm_data.question
		
		# On gère les boutons
		var reponses = current_qcm_data.reponses
		for i in range(boutons_reponse.size()):
			if i < reponses.size():
				boutons_reponse[i].text = reponses[i]
				boutons_reponse[i].visible = true
			else:
				boutons_reponse[i].visible = false

# --- LOGIQUE : QUAND ON RÉPOND AU QCM ---
func _on_reponse_click(bouton: Button) -> void:
	var texte = bouton.text
	var data_batiment = QuestionManager.get_building_data(nom_audit_en_cours)
	
	# On ferme le QCM visuellement
	if scene_ui.has_method("reset_affichage"):
		scene_ui.reset_affichage()
	
	if texte == current_qcm_data.correcte:
		# GAGNÉ
		print("Bonne réponse !")
		var recompense = data_batiment.recompense
		PlayerStats.modifier_stats(recompense.competence, recompense.credibilite)
		PlayerStats.completer_audit(nom_audit_en_cours)
		_griser_bouton(nom_audit_en_cours)
	else:
		# PERDU
		print("Raté !")
		var ville_data = QuestionManager.get_city_data()
		var malus = ville_data.penalite_qcm
		PlayerStats.modifier_stats(malus, malus)
		
		if echec_popup: 
			echec_popup.afficher("Faux !\n\n" + current_qcm_data.explication)

# --- MISES À JOUR VISUELLES ---
func _update_labels(comp, cred):
	if lbl_competence: lbl_competence.text = "Compétence : " + str(comp)
	if lbl_credibilite: lbl_credibilite.text = "Crédibilité : " + str(cred)

func _update_barre():
	if progress_bar:
		progress_bar.max_value = building_map.size()
		progress_bar.value = PlayerStats.audits_reussis.size()
		
		if progress_bar.value >= progress_bar.max_value:
			await get_tree().create_timer(1.0).timeout
			get_tree().change_scene_to_file("res://Scenes/Victoire.tscn")

func _griser_bouton(id):
	for nom in building_map:
		if building_map[nom] == id:
			var btn = conteneur_boutons_ville.get_node(nom)
			if btn:
				btn.modulate = Color(0.5, 0.5, 0.5)
				btn.disabled = true

func _colorier_boutons():
	# Copie ici ta fonction de bordures colorées si tu veux
	pass
