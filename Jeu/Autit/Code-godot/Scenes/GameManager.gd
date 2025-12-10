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
var boutons_cache = {}

func _ready() -> void:
	# 1. On applique les bonus de départ
	PlayerStats.appliquer_bonus_demarrage()
	
	# 2. On connecte les signaux des stats (Observer)
	PlayerStats.stats_updated.connect(_update_labels)
	PlayerStats.audit_reussi.connect(_update_barre)
	
	# 3. On connecte les boutons de la ville ET on remplit le Cache
	boutons_cache.clear() # On vide par sécurité
	
	for bouton in conteneur_boutons_ville.get_children():
		if bouton is BaseButton:
			# A. Connexion du signal (Ton code d'origine)
			if not bouton.pressed.is_connected(_on_batiment_click):
				bouton.pressed.connect(_on_batiment_click.bind(bouton))
			
			# B. OPTIMISATION : Indexation (Nom du bouton -> Nœud Réel)
			var nom_btn = bouton.name
			if building_map.has(nom_btn):
				var id_batiment = building_map[nom_btn]
				# On stocke le lien direct pour l'utiliser plus tard en O(1)
				boutons_cache[id_batiment] = bouton

	# 4. On connecte les boutons du QCM (Réponses)
	for btn in boutons_reponse:
		if not btn.pressed.is_connected(_on_reponse_click):
			btn.pressed.connect(_on_reponse_click.bind(btn))
			
	# 5. Mise à jour initiale
	_update_labels(PlayerStats.competence, PlayerStats.credibilite)
	_update_barre()
	_colorier_boutons() 
	
	# 6. (Bonus) On grise immédiatement ceux déjà réussis (Persistance)
	# Grâce au cache qu'on vient de remplir, c'est instantané !
	for id_batiment in building_map.values():
		if PlayerStats.a_deja_reussi(id_batiment):
			_griser_bouton(id_batiment)

#logic quand on click sur un batiment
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
		nom_audit_en_cours = id_batiment
		_preparer_qcm(id_batiment)
		# On demande au script d'affichage d'ouvrir le QCM
		if scene_ui.has_method("open_qcm"):
			scene_ui.open_qcm("Audit : " + id_batiment.capitalize())
	else:
		var msg = "Niveau insuffisant !\nRequis : Comp %d | Créd %d" % [data.requis.competence, data.requis.credibilite]
		if echec_popup: echec_popup.afficher(msg)
		bouton.disabled = true
		await get_tree().create_timer(2.0).timeout
		bouton.disabled = false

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

#logic pour traiter la reponse
func _on_reponse_click(bouton: Button) -> void:
	var texte = bouton.text
	var data_batiment = QuestionManager.get_building_data(nom_audit_en_cours)
	
	# On ferme le QCM visuellement
	if scene_ui.has_method("reset_affichage"):
		scene_ui.reset_affichage()
	
	if texte == current_qcm_data.correcte:
		#il va falloir enleve tous les prints et c est le truc ou le chinois qui vont le faire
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
			echec_popup.afficher("Fausse Reponse !\n\n" + current_qcm_data.explication)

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

func _griser_bouton(id_batiment):
	# OPTIMISATION O(1) : Accès direct sans boucle
	if boutons_cache.has(id_batiment):
		var btn = boutons_cache[id_batiment]
		btn.modulate = Color(0.5, 0.5, 0.5)
		btn.disabled = true
	else:
		# Juste pour le debug, au cas où
		print("Erreur : Bouton introuvable dans le cache pour ", id_batiment)

func _colorier_boutons():
	# Copie ici ta fonction de bordures colorées si tu veux
	pass
