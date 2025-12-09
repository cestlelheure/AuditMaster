extends Control

#region --- 1. VARIABLES & RÉFÉRENCES ---
# Optimisation : Cache pour accès direct aux boutons (O(1))
var boutons_cache = {}

# --- UI PRINCIPALE ---
@onready var conteneur_boutons: Control = $FondSceneP/Control_boutons_audit
@onready var progress_bar: ProgressBar = $FondSceneP/ProgressBar
@onready var lbl_stat_comp: Label = $FondSceneP/LblCompetence
@onready var lbl_stat_cred: Label = $FondSceneP/LblCredibilite
@onready var lbl_vie: Label = $FondSceneP/LblPointDeVie
@onready var panel_tuto: Panel = $PanelTuto
@onready var lbl_tuto: Label = $PanelTuto/LblExplication
@onready var btn_tuto: Button = $PanelTuto/BtnSuivant

# --- POPUPS & PANELS ---
@onready var panel_aide: Panel = $FondSceneP/MainBtns/btnHelp/PanelAide
@onready var panel_options: Panel = $FondSceneP/MainBtns/btnOptions/PanelOptions
@onready var panel_quitter: Panel = $FondSceneP/MainBtns/btnToMenu/PanelQuitter
@onready var pnl_realisation_audit: Panel = $PnlRealisationAudit
@onready var echec_popup = $EchecPopup

# --- DESCRIPTION AUDIT ---
@onready var desc_audit: TextureRect = $DescAudit
@onready var btn_go_qcm: Button = $DescAudit/HBoxBtnsDescriptionAudit/BtnGoQCM
@onready var btn_retour_desc: Button = $DescAudit/HBoxBtnsDescriptionAudit/btnRetourEcranP
@onready var lbl_desc_titre: Label = $DescAudit/lbl_title_audit
@onready var lbl_desc_texte: Label = $DescAudit/lbl_desc_audit

#@onready var le_texte: Label = $EchecPopup/LblEchec
#@onready var le_bouton: Button = $EchecPopup/BtnEchec
@onready var qcm: TextureRect = $QCM
@onready var lbl_title_audit: Label = $QCM/lbl_title_audit
@onready var lbl_question: Label = $QCM/lblQuestionQcm

@onready var qcm_btns = [
	$QCM/VBoxRepQCM/btnRep1,
	$QCM/VBoxRepQCM/btnRep2,
	$QCM/VBoxRepQCM/btnRep3,
	$QCM/VBoxRepQCM/btnRep4
]

@onready var qcm_labels = [
	$QCM/VBoxRepQCM/btnRep1/lblRep1,
	$QCM/VBoxRepQCM/btnRep2/lblRep2,
	$QCM/VBoxRepQCM/btnRep3/lblRep3,
	$QCM/VBoxRepQCM/btnRep4/lblRep4
]


var current_qcm_data = null
var nom_audit: String = ""
var action_done: bool = false
var reponse_selectionnee: String = ""
var active_tweens = {} 

var building_map = {
	"Audit CROUS": "logement_crous",
	"Audit BU": "bibliotheque",
	"Audit Materiel info": "batiment_informatique",
	"Audit RU": "resto_u",
	"Audit orientation-i": "orientation",
	"Audit santé": "infirmerie",
	"Audit services ad": "service_admin",
	"Audit SUAPS": "salle_de_sport"
}
#endregion

#region --- 2. INITIALISATION & CONNEXIONS ---
func _ready() -> void:
	# Configuration initiale
	PlayerStats.appliquer_bonus_demarrage()
	
	# Connexions Observer (Signaux)
	PlayerStats.audit_reussi.connect(_update_progress_logic)
	PlayerStats.stats_updated.connect(_update_visuel_boutons)
	PlayerStats.stats_updated.connect(_update_labels_stats)
	# Connexions Boutons
	connecter_boutons_audit()
	connecter_boutons_reponse()
	connecter_boutons_menu()
	# Premier affichage
	reset_affichage()
	_update_progress_logic()
	_update_visuel_boutons(PlayerStats.competence, PlayerStats.credibilite, PlayerStats.points_de_vie)
	_update_labels_stats(PlayerStats.competence, PlayerStats.credibilite, PlayerStats.points_de_vie)
	# --- AJOUT TUTO ---
	# 1. Connexion du bouton Suivant
	if has_node("PanelTuto/BtnSuivant"):
		btn_tuto.pressed.connect(_on_tuto_suivant_pressed)
	# 2. On lance le tuto SEULEMENT si c'est la première fois
	if not PlayerStats.tuto_deja_vu:
		demarrer_tutoriel()
	else:
		panel_tuto.visible = false

func connecter_boutons_audit() -> void:
	# On vide le cache par sécurité
	boutons_cache.clear() 
	# On parcourt tous les enfants du conteneur UNE SEULE FOIS
	for enfant in conteneur_boutons.get_children():
		if enfant is BaseButton:
			# 1. Connexion du clic (Ton code d'avant)
			if not enfant.pressed.is_connected(_on_batiment_click):
				enfant.pressed.connect(_on_batiment_click.bind(enfant.name))
				enfant.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			# 2. OPTIMISATION : Remplissage du cache (Indexation)
			# On cherche à quel bâtiment ce bouton appartient
			for nom_batiment_cle in building_map.keys():
				if enfant.name.begins_with(nom_batiment_cle):
					# Clé = "Audit BU", Valeur = Le nœud du bouton
					boutons_cache[nom_batiment_cle] = enfant
					break

func connecter_boutons_reponse() -> void:
	for btn in qcm_btns:
		if not btn.pressed.is_connected(_on_reponse_click):
			btn.pressed.connect(_on_reponse_click.bind(btn))
			btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

func connecter_boutons_menu() -> void:
	# Menus
	$FondSceneP/MainBtns/btnHelp.pressed.connect(open_panel.bind(panel_aide))
	$FondSceneP/MainBtns/btnHelp/PanelAide/btnRetour.pressed.connect(reset_affichage)
	$FondSceneP/MainBtns/btnOptions.pressed.connect(open_panel.bind(panel_options))
	$FondSceneP/MainBtns/btnOptions/PanelOptions/btnRetour.pressed.connect(reset_affichage)
	$FondSceneP/MainBtns/btnToMenu.pressed.connect(open_panel.bind(panel_quitter))
	$FondSceneP/MainBtns/btnToMenu/PanelQuitter/HBoxContainer/btnNon.pressed.connect(reset_affichage)
	$FondSceneP/MainBtns/btnToMenu/PanelQuitter/HBoxContainer/btnOui.pressed.connect(_on_quitter_oui_pressed)
	
	# QCM et Description
	if not $QCM/HBoxBtnsQCM/btnValiderQCM.pressed.is_connected(_on_btn_valider_final_pressed):
		$QCM/HBoxBtnsQCM/btnValiderQCM.pressed.connect(_on_btn_valider_final_pressed)
	if not $QCM/HBoxBtnsQCM/btnRetourQCM.pressed.is_connected(reset_affichage):
		$QCM/HBoxBtnsQCM/btnRetourQCM.pressed.connect(reset_affichage)
	if btn_go_qcm and not btn_go_qcm.pressed.is_connected(_on_btn_go_qcm_pressed):
		btn_go_qcm.pressed.connect(_on_btn_go_qcm_pressed)
	if btn_retour_desc and not btn_retour_desc.pressed.is_connected(reset_affichage):
		btn_retour_desc.pressed.connect(reset_affichage)
	
	# Curseurs
	var tous_les_boutons = [
		$FondSceneP/MainBtns/btnHelp,
		$FondSceneP/MainBtns/btnHelp/PanelAide/btnRetour,
		$FondSceneP/MainBtns/btnOptions,
		$FondSceneP/MainBtns/btnOptions/PanelOptions/btnRetour,
		$FondSceneP/MainBtns/btnToMenu,
		$FondSceneP/MainBtns/btnToMenu/PanelQuitter/HBoxContainer/btnNon,
		$FondSceneP/MainBtns/btnToMenu/PanelQuitter/HBoxContainer/btnOui,
		$QCM/HBoxBtnsQCM/btnValiderQCM,
		$QCM/HBoxBtnsQCM/btnRetourQCM,
		btn_go_qcm,
		btn_retour_desc
	]
	for b in tous_les_boutons:
		if b: b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
#endregion

#region --- 3. GESTION AFFICHAGE & NAVIGATION ---
func reset_affichage() -> void:
	var overlays = [panel_aide, panel_options, panel_quitter, pnl_realisation_audit, qcm, desc_audit]
	for item in overlays:
		if item: item.visible = false

func open_panel(target_panel: Panel) -> void:
	if target_panel.visible: return
	reset_affichage()
	target_panel.visible = true

func _update_labels_stats(comp: int, cred: int, vie: int) -> void:
	if lbl_stat_comp: lbl_stat_comp.text = "Compétence : " + str(comp)
	if lbl_stat_cred: lbl_stat_cred.text = "Crédibilité : " + str(cred)
	if lbl_vie:       lbl_vie.text = "Vies : " + str(vie) + " ❤️"

func afficher_description(id_batiment: String, data: Dictionary) -> void:
	reset_affichage()
	var popup_desc = $DescAudit
	var lbl_titre = $DescAudit/lbl_title_audit
	var lbl_desc = $DescAudit/lbl_desc_audit
	if popup_desc:
		popup_desc.visible = true
		lbl_titre.text = "Audit : " + id_batiment.capitalize().replace("_", " ")
		if data.has("description"):
			lbl_desc.text = data["description"]
		else:
			lbl_desc.text = "Aucune description disponible."

func open_desc_audit(id_batiment: String) -> void:
	reset_affichage()
	desc_audit.visible = true
	var data = QuestionManager.get_building_data(id_batiment)
	if data:
		if get_node_or_null("DescAudit/LblTitre"):
			$DescAudit/LblTitre.text = "Audit : " + id_batiment.capitalize()

func open_qcm(id_batiment: String) -> void:
	reset_affichage()
	qcm.visible = true
	reponse_selectionnee = ""
	
	current_qcm_data = QuestionManager.get_random_question(id_batiment)
	if current_qcm_data:
		lbl_title_audit.text = "Audit : " + id_batiment.capitalize()
		lbl_question.text = current_qcm_data.question
		var reponses = current_qcm_data.reponses
		for i in range(qcm_btns.size()):
			qcm_btns[i].modulate = Color(1, 1, 1)
			if i < reponses.size():
				qcm_labels[i].text = reponses[i]
				qcm_btns[i].visible = true
			else:
				qcm_btns[i].visible = false
#endregion

#region --- 4. LOGIQUE DU JEU (ACTIONS) ---
func _on_batiment_click(nom_du_bouton: String) -> void:
	var id_batiment = null
	for key in building_map.keys():
		if nom_du_bouton.begins_with(key):
			id_batiment = building_map[key]
			break
	
	if id_batiment == null: return
	
	# Vérification si déjà fait
	if PlayerStats.a_deja_reussi(id_batiment):
		if echec_popup: echec_popup.afficher("Déjà audité avec succès !")
		return

	var data = QuestionManager.get_building_data(id_batiment)
	if data == null: return

	# On ouvre la description
	nom_audit = id_batiment
	afficher_description(id_batiment, data)

func _on_btn_go_qcm_pressed() -> void:
	reset_affichage()
	var data = QuestionManager.get_building_data(nom_audit)
	
	if PlayerStats.competence >= data.requis.competence and PlayerStats.credibilite >= data.requis.credibilite:
		open_qcm(nom_audit)
	else:
		print("Échec de l'audit : Stats insuffisantes")
		PlayerStats.perdre_vie(1)
		var penalite = data.penalite
		PlayerStats.modifier_stats(penalite.competence, penalite.credibilite)
		var msg = "Audit refusé !\nVos compétences sont insuffisantes.\n\nRequis : Comp %d | Créd %d" % [data.requis.competence, data.requis.credibilite]
		if echec_popup: echec_popup.afficher(msg)
		
		_bloquer_bouton_temporaire(nom_audit)
		_verifier_etat_partie()

func _on_reponse_click(bouton: BaseButton) -> void:
	var index = qcm_btns.find(bouton)
	var texte_choisi = qcm_labels[index].text
	reponse_selectionnee = texte_choisi
	for b in qcm_btns: b.modulate = Color(1, 1, 1)
	bouton.modulate = Color(0.445, 0.585, 0.865, 1.0)

func _on_btn_valider_final_pressed() -> void:
	if reponse_selectionnee == "": return
	var data_batiment = QuestionManager.get_building_data(nom_audit)
	reset_affichage()
	
	if reponse_selectionnee == current_qcm_data.correcte:
		print("Bravo !")
		var recompense = data_batiment.recompense
		PlayerStats.completer_audit(nom_audit)
		PlayerStats.modifier_stats(recompense.competence, recompense.credibilite)
	else:
		print("Raté !")
		PlayerStats.points_de_vie -= 1
		var ville_data = QuestionManager.get_city_data()
		var malus = ville_data.penalite_qcm
		PlayerStats.modifier_stats(malus, malus)
		if echec_popup: echec_popup.afficher("Faux !\n\n" + current_qcm_data.explication)
	
	_verifier_etat_partie()
	reponse_selectionnee = ""
#endregion

#region --- 5. VISUEL & ANIMATIONS ---
func _update_visuel_boutons(comp, cred, vie):
	# Variables pour l'algo de prédiction (Anti-Softlock)
	var nombre_options_jouables = 0
	var tout_est_fini = true
	
	for nom_btn in building_map.keys():
		var id_batiment = building_map[nom_btn]
		
		# --- OPTIMISATION 1 : ACCÈS DIRECT PAR CACHE (O(1)) ---
		if not boutons_cache.has(nom_btn):
			continue
		var btn_node = boutons_cache[nom_btn]
		if btn_node:
			# Si un seul bâtiment n'est pas fait, le jeu n'est pas fini
			if not PlayerStats.a_deja_reussi(id_batiment):
				tout_est_fini = false
			if PlayerStats.a_deja_reussi(id_batiment):
				if active_tweens.has(nom_btn):
					active_tweens[nom_btn].kill()
					active_tweens.erase(nom_btn)
				btn_node.modulate = Color(0.5, 0.5, 0.5, 1.0)
				btn_node.disabled = true
			else:
				var data = QuestionManager.get_building_data(id_batiment)
				var est_accessible = (data and comp >= data.requis.competence and cred >= data.requis.credibilite)
				
				if est_accessible:
					nombre_options_jouables += 1
					
					btn_node.disabled = false
					if PlayerStats.personnage_choisi == "Genie":
						if not active_tweens.has(nom_btn):
							_animer_clignotement(btn_node, nom_btn)
					else:
						if active_tweens.has(nom_btn):
							active_tweens[nom_btn].kill()
							active_tweens.erase(nom_btn)
						btn_node.modulate = Color(1, 1, 1, 1)
				else:
					# Pas accessible
					if active_tweens.has(nom_btn):
						active_tweens[nom_btn].kill()
						active_tweens.erase(nom_btn)
					btn_node.disabled = false
					btn_node.modulate = Color(1, 1, 1, 1)
	if not tout_est_fini and PlayerStats.points_de_vie > 0 and nombre_options_jouables == 0:
		print("SOFT LOCK DÉTECTÉ : Le joueur est bloqué !")
		if echec_popup:
			echec_popup.afficher("BLOCAGE TECHNIQUE !\nVous avez de la vie, mais plus assez de ressources pour entrer nulle part.\n\nGAME OVER.")
		await get_tree().create_timer(4.0).timeout
		_declencher_game_over()

func _animer_clignotement(btn, nom_btn):
	var tween = create_tween()
	tween.set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(btn, "modulate", Color(0.6, 1.0, 0.6), 0.8)
	tween.tween_property(btn, "modulate", Color(1, 1, 1), 0.8)
	active_tweens[nom_btn] = tween

func _bloquer_bouton_temporaire(id_batiment: String):
	for nom_btn_map in building_map.keys():
		if building_map[nom_btn_map] == id_batiment:
			for enfant in conteneur_boutons.get_children():
				if enfant.name.begins_with(nom_btn_map):
					enfant.disabled = true
					await get_tree().create_timer(2.0).timeout
					enfant.disabled = false
					return
#endregion

#region --- 6. ÉTAT DU JEU & VICTOIRE/DEFAITE ---
func _update_progress_logic():
	var total = building_map.size()
	var fait = PlayerStats.audits_reussis.size()
	if progress_bar:
		progress_bar.max_value = total
		progress_bar.value = fait
	if fait >= total and not action_done:
		action_done = true
		await get_tree().create_timer(1.0).timeout
		get_tree().change_scene_to_file("res://Scenes/Victoire.tscn")
	elif not action_done: 
		_verifier_etat_partie()

func _verifier_etat_partie():
	var est_mort = false
	if PlayerStats.points_de_vie <= 0:
		print("GAME OVER : Compétence à 0.")
		est_mort = true
		
	if est_mort:
		_declencher_game_over()
	else:
		var total_batiments = building_map.size()
		var batiments_faits = PlayerStats.audits_reussis.size()
		if batiments_faits >= total_batiments:
			print("BRAVO : Victoire !")

func _declencher_game_over():
	get_tree().change_scene_to_file("res://Scenes/Defaite.tscn")

func _on_quitter_oui_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
	PlayerStats.reset_stats()
#endregion
#region --- 7. SYSTEME DE TUTORIEL ---
var etape_tuto = 0
var textes_tuto = [
	"Bienvenue, Auditeur !\nVotre mission est cruciale : Vous devez valider la conformité de tous les bâtiments de la ville.",
	"ANALYSEZ VOS RESSOURCES (En haut) :\n🔵 Compétence & 🟠 Crédibilité : Ce sont vos 'clés' pour entrer dans les lieux.\n❤️ Vies : Si vous tombez à 0, vous êtes viré (GAME OVER) !",
	"SUR LA CARTE :\nCliquez sur un bâtiment pour voir le COÛT D'ENTRÉE.\nComparez-le avec vos stats actuelles avant de valider.",
	"⚠️ ATTENTION - RÈGLE D'OR ⚠️\nSi vous forcez l'entrée sans avoir les stats requises :\n⛔ L'accès sera refusé.\n📉 Vous perdrez des points ET de la vie.",
	"L'AUDIT (QCM) :\nUne fois à l'intérieur, répondez juste aux questions.\n✅ Juste : Vous gagnez des stats pour la suite.\n❌ Faux : Vous perdez de la vie.",
	"ASTUCE (Pour le Génie) :\nVotre instinct est affûté : les bâtiments qui clignotent en VERT sont ceux où vous pouvez entrer sans danger immédiat.",
	"STRATÉGIE :\nCommencez par les bâtiments faciles pour 'farmer' des stats, puis attaquez les plus durs.\nBonne chance !"
]

func demarrer_tutoriel():
	panel_tuto.visible = true
	etape_tuto = 0
	afficher_etape_tuto()

func afficher_etape_tuto():
	# On vérifie qu'on ne dépasse pas la fin de la liste
	if etape_tuto < textes_tuto.size():
		lbl_tuto.text = textes_tuto[etape_tuto]
	else:
		fin_tutoriel()

func _on_tuto_suivant_pressed():
	etape_tuto += 1
	afficher_etape_tuto()

func fin_tutoriel():
	panel_tuto.visible = false
	PlayerStats.tuto_deja_vu = true
#endregion
