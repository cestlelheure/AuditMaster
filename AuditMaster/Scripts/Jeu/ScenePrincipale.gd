extends Control
class_name ScenePrincipale

## @class ScenePrincipale
## @brief Contrôleur principal de la phase d'exploration (Main Scene).
## @details Gère la boucle de jeu principale : la navigation sur la carte,
## l'interaction avec les bâtiments, l'affichage du HUD et la gestion des états (Victoire/Défaite).
## Cette classe agit comme le "Chef d'orchestre" de la scène.

#region --- 1. CONFIGURATION & DONNÉES ---

## @var building_map
## @brief Dictionnaire de mappage UI <-> Data.
## @details Permet de lier le nom des boutons de l'interface (ex: "Audit CROUS") 
## aux ID logiques des fichiers de données (ex: "logement_crous").
var building_map: Dictionary = {
	"Audit CROUS": "logement_crous",
	"Audit BU": "bibliotheque",
	"Audit Materiel informatique": "batiment_informatique",
	"Audit RU": "resto_u",
	"Audit orientation-insertion pro": "orientation",
	"Audit santé": "infirmerie",
	"Audit services admins": "service_admin",
	"Audit SUAPS": "salle_de_sport"
}

## @var boutons_cache
## @brief Cache d'optimisation pour les nœuds boutons.
## @details Stocke les références directes pour un accès en O(1) sans utiliser get_node().
## Structure : { "nom_batiment_cle": ButtonNode }
var boutons_cache: Dictionary = {}

## @var active_tweens
## @brief Registre des animations en cours.
## @details Permet d'annuler proprement les tweens (ex: clignotement) lors d'un changement d'état.
var active_tweens: Dictionary = {}
#endregion

#region --- 2. RÉFÉRENCES (NODES) ---

# --- UI Globale ---
@onready var conteneur_boutons: Control = $FondSceneP/Control_boutons_audit
@onready var progress_bar: ProgressBar = $FondSceneP/ProgressBar
@onready var lbl_ville: Label = $FondSceneP/LblVille
@onready var echec_popup: Control = $EchecPopup

# --- HUD (Stats & Vies) ---
#@onready var lbl_vie: Label = $FondSceneP/LblPointDeVie
@onready var lbl_stat_cred: Label = $FondSceneP/HUD/ContainerInfos/HBoxContainer/ContainerCred/LblCred
@onready var lbl_stat_comp: Label = $FondSceneP/HUD/ContainerInfos/HBoxContainer/ContainerComp/LblComp
@onready var container_vies: HBoxContainer = $FondSceneP/HUD/ContainerInfos/HBoxContainer/HBCVies

# --- Audio ---
@onready var sfx_ui: AudioStreamPlayer = $SfxUI
@onready var sfx_echec = $SfxEchec

# --- Menus & Panneaux ---
@onready var panel_aide: Panel = $FondSceneP/MainBtns/btnHelp/PanelAide
@onready var panel_options: Panel = $FondSceneP/MainBtns/btnOptions/PanelOptions
@onready var panel_quitter: Panel = $FondSceneP/MainBtns/btnToMenu/PanelQuitter
#@onready var pnl_realisation_audit: Panel = $PnlRealisationAudit

# --- Description Audit (Popup) ---
@onready var desc_audit: TextureRect = $DescAudit
@onready var btn_go_qcm: Button = $DescAudit/HBoxBtnsDescriptionAudit/btnGoQCM
@onready var btn_retour_desc: Button = $DescAudit/HBoxBtnsDescriptionAudit/btnRetourEcranP
@onready var lbl_desc_titre: Label = $DescAudit/lbl_title_audit
@onready var lbl_desc_texte: Label = $DescAudit/lbl_desc_audit

# --- Système QCM ---
@onready var qcm: TextureRect = $QCM
@onready var lbl_title_audit: Label = $QCM/lbl_title_audit
@onready var lbl_question: Label = $QCM/lblQuestionQcm

# Utilisation de tableaux typés pour faciliter l'itération et l'autocomplétion
@onready var qcm_btns: Array[Button] = [
	$QCM/VBoxRepQCM/btnRep1,
	$QCM/VBoxRepQCM/btnRep2,
	$QCM/VBoxRepQCM/btnRep3,
	$QCM/VBoxRepQCM/btnRep4
]
@onready var qcm_labels: Array[Label] = [
	$QCM/VBoxRepQCM/btnRep1/lblRep1,
	$QCM/VBoxRepQCM/btnRep2/lblRep2,
	$QCM/VBoxRepQCM/btnRep3/lblRep3,
	$QCM/VBoxRepQCM/btnRep4/lblRep4
]

# --- Tutoriel ---
@onready var panel_tuto: Panel = $PanelTuto
@onready var lbl_tuto: Label = $PanelTuto/LblExplication
@onready var btn_tuto: Button = $PanelTuto/BtnSuivant
#endregion

#region --- 3. ÉTAT DU JEU ---
## @brief Données de la question actuelle (Dictionary).
var current_qcm_data: Dictionary

## @brief ID du bâtiment en cours d'audit.
var nom_audit: String = ""

## @brief Tampon de la réponse sélectionnée par le joueur.
var reponse_selectionnee: String = ""

## @brief Flag anti-doublon pour la victoire.
var action_done: bool = false

# Mémoire pour détecter les changements de stats et lancer les animations
var old_comp: int = 0
var old_cred: int = 0

#endregion

#region --- 4. INITIALISATION (LIFECYCLE) ---

## @brief Initialisation de la scène.
## @details Applique les bonus, connecte les signaux (Pattern Observer) et lance le tutoriel.
## @return void
func _ready() -> void:	
	# Connexion des signaux du Singleton PlayerStats
	PlayerStats.audit_reussi.connect(_update_progress_logic)
	PlayerStats.stats_updated.connect(_update_visuel_boutons)
	PlayerStats.stats_updated.connect(_update_labels_stats)
	
	# On arrete le son ambiant pour le son de la sceneP
	SonAmbiant.stop()
	
	# Configuration initiale de l'interface
	connecter_boutons_audit()
	connecter_boutons_reponse()
	connecter_boutons_menu()
	configurer_ville_actuelle()
	
	# Force une mise à jour visuelle immédiate (Barres, Textes, États des boutons)
	reset_affichage()
	_update_progress_logic()
	_update_visuel_boutons(PlayerStats.competence, PlayerStats.credibilite, PlayerStats.points_de_vie)
	_update_labels_stats(PlayerStats.competence, PlayerStats.credibilite, PlayerStats.points_de_vie)
	lbl_ville.text = QuestionManager.ville_choisie.to_upper()
	# Gestion du tutoriel (Première fois uniquement)
	if has_node("PanelTuto/BtnSuivant"):
		if not btn_tuto.pressed.is_connected(_on_tuto_suivant_pressed):
			btn_tuto.pressed.connect(_on_tuto_suivant_pressed)
		
	if not PlayerStats.tuto_deja_vu:
		demarrer_tutoriel()
	else:
		panel_tuto.visible = false

## @brief Configure les assets graphiques selon la ville choisie.
## @details Charge l'arrière-plan et positionne les boutons via [CityData].
## @return void
func configurer_ville_actuelle() -> void:
	var ville: String = QuestionManager.ville_choisie
	
	if not CityData.CONFIG.has(ville):
		push_warning("Config manquante pour la ville : " + ville)
		return

	var config: Dictionary = CityData.CONFIG[ville]

	if config.has("fond"):
		$FondSceneP.texture = load(config["fond"])

	if config.has("positions"):
		var positions: Dictionary = config["positions"]
		for nom_bouton in positions.keys():
			var bouton = conteneur_boutons.get_node_or_null(nom_bouton)
			if bouton:
				bouton.position = positions[nom_bouton]
#endregion

#region --- 5. CONNEXIONS SIGNAUX (OPTIMISÉES) ---

## @brief Connecte les signaux de tous les bâtiments dynamiquement.
## @details Lie directement l'ID du bâtiment au signal pressed via bind() pour éviter les boucles ultérieures.
## @return void
func connecter_boutons_audit() -> void:
	boutons_cache.clear()
	var enfants = conteneur_boutons.get_children()
	
	for enfant in enfants:
		if enfant is BaseButton:
			enfant.pivot_offset = enfant.size / 2
			
			# Connexion des effets de survol
			if not enfant.mouse_entered.is_connected(_on_bouton_hover):
				enfant.mouse_entered.connect(_on_bouton_hover.bind(enfant))
			if not enfant.mouse_exited.is_connected(_on_bouton_exit):
				enfant.mouse_exited.connect(_on_bouton_exit.bind(enfant))
			
			enfant.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			
			# Recherche de l'ID correspondant dans le mapping
			for nom_batiment_cle in building_map.keys():
				if enfant.name.begins_with(nom_batiment_cle):
					var id_logique = building_map[nom_batiment_cle]
					boutons_cache[nom_batiment_cle] = enfant
					
					# Connexion optimisée avec bind(id_logique)
					if not enfant.pressed.is_connected(_on_batiment_click):
						enfant.pressed.connect(_on_batiment_click.bind(id_logique))
					break

## @brief Connecte les 4 boutons de réponse du QCM.
## @return void
func connecter_boutons_reponse() -> void:
	for btn in qcm_btns:
		if not btn.pressed.is_connected(_on_reponse_click):
			btn.pressed.connect(_on_reponse_click.bind(btn))
			btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

## @brief Connecte les boutons des menus (Aide, Options, Quitter).
## @details Ajoute également les animations de survol.
## @return void
func connecter_boutons_menu() -> void:
	# Références aux boutons
	var btn_aide = $FondSceneP/MainBtns/btnHelp
	var btn_opt = $FondSceneP/MainBtns/btnOptions
	var btn_quit = $FondSceneP/MainBtns/btnToMenu
	
	# --- 1. AJOUT DES ANIMATIONS (NOUVEAU) ---
	_ajouter_anim_survol(btn_aide)
	_ajouter_anim_survol(btn_opt)
	_ajouter_anim_survol(btn_quit)
	
	# --- 2. CONNEXIONS CLASSIQUES (EXISTANT) ---
	
	# Menu Aide
	btn_aide.pressed.connect(open_panel.bind(panel_aide))
	$FondSceneP/MainBtns/btnHelp/PanelAide/btnRetour.pressed.connect(reset_affichage)
	
	# Menu Options
	btn_opt.pressed.connect(open_panel.bind(panel_options))
	$FondSceneP/MainBtns/btnOptions/PanelOptions/btnRetour.pressed.connect(reset_affichage)
	
	# Menu Quitter
	btn_quit.pressed.connect(open_panel.bind(panel_quitter))
	var pnl_quit = $FondSceneP/MainBtns/btnToMenu/PanelQuitter/HBoxContainer
	pnl_quit.get_node("btnNon").pressed.connect(reset_affichage)
	pnl_quit.get_node("btnOui").pressed.connect(_on_quitter_oui_pressed)
	
	# QCM & Descriptions
	$QCM/HBoxBtnsQCM/btnValiderQCM.pressed.connect(_on_btn_valider_final_pressed)
	$QCM/HBoxBtnsQCM/btnRetourQCM.pressed.connect(reset_affichage)

#endregion

#region --- 6. NAVIGATION & POPUPS ---

## @brief Réinitialise l'affichage de l'interface.
## @details Ferme toutes les fenêtres superposées (Popups, Menus) et réactive les boutons du jeu.
## @return void
func reset_affichage() -> void:
	var overlays: Array[Control] = [panel_aide, panel_options, panel_quitter, qcm, desc_audit]
	
	for item in overlays:
		# Si l'élément est visible, on l'anime pour le fermer
		if item and item.visible:
			# Petite sécurité : on vérifie qu'il n'est pas déjà en train de se fermer (scale < 1)
			# pour éviter de relancer l'anim en boucle si on clique vite
			if item.scale.x > 0.1:
				animer_fermeture_popup(item)
			else:
				# Cas rare : s'il est déjà presque invisible, on le cache direct
				item.visible = false
	changer_etat_boutons_jeu(true)


## @brief Ouvre un panneau spécifique avec animation.
## @param target_panel (Panel) Le panneau à afficher.
func open_panel(target_panel: Panel) -> void:
	if target_panel.visible: return
	reset_affichage()
	animer_ouverture_popup(target_panel)
	changer_etat_boutons_jeu(false)

## @brief Active ou désactive l'interactivité des boutons de la carte.
## @param actif (bool) True pour activer, False pour bloquer (pendant un popup).
func changer_etat_boutons_jeu(actif: bool) -> void:
	# C'est pour bloquer tous les bouttons qui sont dans le background
	for bouton in conteneur_boutons.get_children():
		if bouton is BaseButton:
			bouton.disabled = not actif
	$FondSceneP/MainBtns/btnHelp.disabled = not actif
	$FondSceneP/MainBtns/btnOptions.disabled = not actif
	$FondSceneP/MainBtns/btnToMenu.disabled = not actif
	
	
## @brief Affiche la fiche descriptive pré-audit.
## @param id_batiment (String) L'ID unique (ex: "resto_u").
## @param data (Dictionary) Le dictionnaire de données associé.
func afficher_description(id_batiment: String, data: Dictionary) -> void:
	reset_affichage()
	var popup_desc = $DescAudit
	
	if popup_desc:
		animer_ouverture_popup(popup_desc)
		var lbl_titre = popup_desc.get_node("lbl_title_audit")
		var lbl_desc = popup_desc.get_node("lbl_desc_audit")
		
		lbl_titre.text = "Audit : " + id_batiment.capitalize().replace("_", " ")
		lbl_desc.text = data.get("description", "Aucune description disponible.")
	changer_etat_boutons_jeu(false)

## @brief Lance la séquence QCM pour un bâtiment.
## @details Récupère une question via QuestionManager et configure l'UI.
## @param id_batiment (String) L'identifiant du bâtiment.
func open_qcm(id_batiment: String) -> void:
	reset_affichage()
	animer_ouverture_popup(qcm)
	
	reponse_selectionnee = ""
	current_qcm_data = QuestionManager.get_random_question(id_batiment)
	
	if current_qcm_data:
		lbl_title_audit.text = "Audit : " + id_batiment.capitalize()
		lbl_question.text = current_qcm_data.question
		
		# Affichage dynamique des boutons selon le nombre de réponses
		var reponses: Array = current_qcm_data.reponses
		var nb_reponses = reponses.size()
		
		for i in range(qcm_btns.size()):
			var btn = qcm_btns[i]
			btn.modulate = Color.WHITE
			
			if i < nb_reponses:
				qcm_labels[i].text = reponses[i]
				btn.visible = true
			else:
				btn.visible = false
#endregion

#region --- 7. LOGIQUE GAMEPLAY ---

## @brief Callback : Clic sur un bâtiment.
## @details Affiche la description si le bâtiment n'est pas déjà audité.
## @param id_batiment (String) L'ID du bâtiment cliqué.
func _on_batiment_click(id_batiment: String) -> void:
	$Clic.play()
	if PlayerStats.a_deja_reussi(id_batiment):
		if echec_popup: echec_popup.afficher("Déjà audité avec succès !")
		return

	var data = QuestionManager.get_building_data(id_batiment)
	if data == null: return

	nom_audit = id_batiment
	afficher_description(id_batiment, data)

## @brief Callback : Validation de l'entrée (Gatekeeper).
## @details Vérifie si le joueur possède les compétences/crédibilité requises.
func _on_btn_go_qcm_pressed() -> void:
	$Clic.play()
	reset_affichage()
	var data = QuestionManager.get_building_data(nom_audit)
	
	# Gatekeeper : Vérification des stats
	if PlayerStats.competence >= data.requis.competence and PlayerStats.credibilite >= data.requis.credibilite:
		open_qcm(nom_audit)
	else:
		# Échec : Pénalité et message d'erreur
		PlayerStats.perdre_vie(1)
		var penalite = data.penalite
		PlayerStats.modifier_stats(penalite.competence, penalite.credibilite)
		if sfx_echec: sfx_echec.play()
		var msg = "Audit refusé !\nVos compétences sont insuffisantes.\n\nRequis : Comp %d | Créd %d" % [data.requis.competence, data.requis.credibilite]
		if echec_popup: echec_popup.afficher(msg)
		
		_bloquer_bouton_temporaire(nom_audit)
		_verifier_etat_partie()

## @brief Callback : Sélection d'une réponse (UI).
func _on_reponse_click(bouton: BaseButton) -> void:
	$Clic.play()
	var index = qcm_btns.find(bouton)
	if index != -1:
		reponse_selectionnee = qcm_labels[index].text
		# Reset visuel puis surbrillance
		for b in qcm_btns: b.modulate = Color.WHITE
		bouton.modulate = Color(0.445, 0.585, 0.865, 1.0)

## @brief Callback : Validation finale du QCM.
## @details Compare la réponse choisie à la solution et applique Gain ou Malus.
func _on_btn_valider_final_pressed() -> void:
	$Clic.play()
	if reponse_selectionnee.is_empty(): return
	
	var data_batiment = QuestionManager.get_building_data(nom_audit)
	reset_affichage()
	
	if reponse_selectionnee == current_qcm_data.correcte:
		# VICTOIRE
		print("Bravo !")
		var recompense = data_batiment.recompense
		PlayerStats.completer_audit(nom_audit)
		PlayerStats.modifier_stats(recompense.competence, recompense.credibilite)
	else:
		# MAUVAISE REPONSE
		print("Raté !")
		if sfx_echec: sfx_echec.play()
		PlayerStats.points_de_vie -= 1
		var ville_data = QuestionManager.get_city_data()
		var malus = ville_data.penalite_qcm
		PlayerStats.modifier_stats(malus, malus)
		
		if echec_popup:
			echec_popup.afficher("Faux !\n\n" + current_qcm_data.explication)
	
	_verifier_etat_partie()
	reponse_selectionnee = ""

## @brief Vérifie les conditions de Victoire ou de Game Over.
func _verifier_etat_partie() -> void:
	# Condition de Défaite
	if PlayerStats.points_de_vie <= 0:
		PlayerStats.message_defaite = "Vos PV sont a 0"
		_declencher_game_over()
		return

	# Condition de Victoire
	var total_batiments = building_map.size()
	var batiments_faits = PlayerStats.audits_reussis.size()
	
	if batiments_faits >= total_batiments:
		print("BRAVO : Victoire !")
		SonAmbiant.play()
		# La transition est gérée par le signal audit_reussi -> _update_progress_logic

## @brief Lance la scène de défaite.
func _declencher_game_over() -> void:
	SonAmbiant.play()
	get_tree().change_scene_to_file("res://Scenes/Jeu/Defaite.tscn")

## @brief Retour au menu principal.
func _on_quitter_oui_pressed() -> void:
	$Clic.play()
	SonAmbiant.play()
	get_tree().change_scene_to_file("res://Scenes/Menus/EcranAccueil.tscn")
#endregion

#region --- 8. SYSTÈME VISUEL & FEEDBACKS ---

## @brief Met à jour l'affichage des stats (HUD).
## @details Déclenche des animations si les valeurs ont changé.
## @param comp (int) Compétence actuelle.
## @param cred (int) Crédibilité actuelle.
## @param vie (int) Points de vie restants.
func _update_labels_stats(comp: int, cred: int, vie: int) -> void:
	if comp != old_comp:
		lbl_stat_comp.text = "Compétence : %d" % comp
		animer_changement_stat(lbl_stat_comp, comp > old_comp)
		old_comp = comp
	
	if cred != old_cred:
		lbl_stat_cred.text = "Crédibilité : %d" % cred
		animer_changement_stat(lbl_stat_cred, cred > old_cred)
		old_cred = cred

	# Optimisation : On ne recrée les coeurs que si le nombre a changé
	if container_vies.get_child_count() != vie:
		for enfant in container_vies.get_children():
			enfant.queue_free()
		
		for i in range(vie):
			var coeur = Label.new()
			coeur.text = "❤️"
			coeur.add_theme_font_size_override("font_size", 32)
			coeur.modulate.a = 0
			container_vies.add_child(coeur)
			# Animation d'apparition des cœurs
			var tween = create_tween()
			tween.tween_property(coeur, "modulate:a", 1.0, 0.3)

## @brief Met à jour l'état interactif des boutons sur la carte.
## @details Gère les états : Grisé (Fini), Actif (Disponible), Clignotant (Bonus Génie).
## Détecte également le SOFT-LOCK.
func _update_visuel_boutons(comp: int, cred: int, vie: int) -> void:
	var nombre_options_jouables = 0
	var tout_est_fini = true
	var is_genie = (PlayerStats.personnage_choisi == "Genie")
	
	for nom_btn in building_map.keys():
		var id_batiment = building_map[nom_btn]
		
		if not boutons_cache.has(nom_btn): continue
		var btn_node: TextureButton = boutons_cache[nom_btn]
		
		if not is_instance_valid(btn_node): continue

		# Bâtiment déjà réussi -> Grisé et désactivé
		if PlayerStats.a_deja_reussi(id_batiment):
			_stop_clignotement(nom_btn)
			btn_node.modulate = Color(0.5, 0.5, 0.5, 1.0)
			btn_node.disabled = true
		else:
			tout_est_fini = false
			var data = QuestionManager.get_building_data(id_batiment)
			var est_accessible = (data and comp >= data.requis.competence and cred >= data.requis.credibilite)
			
			if est_accessible:
				nombre_options_jouables += 1
				btn_node.disabled = false
				
				# Bonus Génie : Clignotement des bâtiments accessibles
				if is_genie:
					if not active_tweens.has(nom_btn):
						_animer_clignotement(btn_node, nom_btn)
				else:
					_stop_clignotement(nom_btn)
					btn_node.modulate = Color.WHITE
			else:
				# Inaccessible mais visible (pour consulter les pré-requis)
				_stop_clignotement(nom_btn)
				btn_node.disabled = false
				btn_node.modulate = Color.WHITE

	# Détection Soft-Lock : (Vivant mais bloqué)
	if not tout_est_fini and vie > 0 and nombre_options_jouables == 0:
		print("SOFT LOCK DÉTECTÉ")
		if echec_popup:
			echec_popup.afficher("BLOCAGE TECHNIQUE !\nVous n'avez plus assez de ressources.\nGAME OVER.")
			await echec_popup.popup_ferme
		PlayerStats.message_defaite = "Plus d'actions possibles (Soft Lock)"
		_declencher_game_over()

## @brief Met à jour la barre de progression.
func _update_progress_logic() -> void:
	var total = building_map.size()
	var fait = PlayerStats.audits_reussis.size()
	
	if progress_bar:
		progress_bar.max_value = total
		progress_bar.value = fait
	
	if fait >= total and not action_done:
		action_done = true
		# Petit délai pour savourer la barre pleine
		await get_tree().create_timer(1.0).timeout
		get_tree().change_scene_to_file("res://Scenes/Jeu/Victoire.tscn")

# --- ANIMATIONS ---

## @brief Animation d'ouverture popup (Scale Elastic).
func animer_ouverture_popup(element: Control) -> void:
	if not element: return
	element.visible = true
	element.scale = Vector2.ZERO
	element.pivot_offset = element.size / 2
	
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(element, "scale", Vector2.ONE, 0.4)
	
	if sfx_ui and sfx_ui.stream:
		sfx_ui.play()

## @brief Animation de fermeture popup.
func animer_fermeture_popup(element: Control) -> void:
	if not element: return
	
	# On s'assure que le point de pivot est au centre
	element.pivot_offset = element.size / 2
	
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK) # Effet d'anticipation (recul)
	tween.set_ease(Tween.EASE_IN)
	
	# On réduit l'échelle vers 0 en 0.3 seconde
	tween.tween_property(element, "scale", Vector2.ZERO, 0.3)
	
	# Une fois l'animation finie, on cache réellement l'élément
	tween.tween_callback(element.hide)
	# IMPORTANT : On remet l'échelle à 1 pour la prochaine ouverture
	tween.tween_callback(func(): element.scale = Vector2.ONE)

## @brief Animation Flash sur un label lors d'un changement de valeur.
func animer_changement_stat(label: Label, est_positif: bool) -> void:
	label.pivot_offset = label.size / 2
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_ELASTIC)
	tween.set_ease(Tween.EASE_OUT)
	
	var couleur_flash = Color.GREEN if est_positif else Color.RED
	
	# Séquence : Grossissement -> Pause -> Retour
	tween.parallel().tween_property(label, "modulate", couleur_flash, 0.5)
	tween.parallel().tween_property(label, "scale", Vector2(1.5, 1.5), 0.5)
	tween.tween_interval(0.3)
	tween.parallel().tween_property(label, "modulate", Color.WHITE, 0.7)
	tween.parallel().tween_property(label, "scale", Vector2(1.0, 1.0), 0.7)

## @brief Animation Loop : Clignotement.
func _animer_clignotement(btn: Control, nom_btn: String) -> void:
	var tween = create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(btn, "modulate", Color(0.6, 1.0, 0.6), 0.8)
	tween.tween_property(btn, "modulate", Color.WHITE, 0.8)
	active_tweens[nom_btn] = tween

## @brief Arrêt animation clignotement.
func _stop_clignotement(nom_btn: String) -> void:
	if active_tweens.has(nom_btn):
		var t = active_tweens[nom_btn]
		if t and t.is_valid():
			t.kill()
		active_tweens.erase(nom_btn)

func _on_bouton_hover(btn: BaseButton) -> void:
	if btn.disabled: return
	var tween = create_tween()
	tween.tween_property(btn, "scale", Vector2(1.1, 1.1), 0.1).set_trans(Tween.TRANS_SINE)

func _on_bouton_exit(btn: BaseButton) -> void:
	var tween = create_tween()
	tween.tween_property(btn, "scale", Vector2(1.0, 1.0), 0.1).set_trans(Tween.TRANS_SINE)

## @brief Désactive temporairement un bouton (Cooldown UX).
func _bloquer_bouton_temporaire(id_batiment: String) -> void:
	for nom_btn_map in building_map.keys():
		if building_map[nom_btn_map] == id_batiment:
			if boutons_cache.has(nom_btn_map):
				var btn = boutons_cache[nom_btn_map]
				btn.disabled = true
				await get_tree().create_timer(2.0).timeout
				btn.disabled = false
			return
			
## @brief Ajoute des effets de survol élastiques aux boutons.
func _ajouter_anim_survol(btn: BaseButton) -> void:
	if not btn: return
	
	# Important pour que ça grossisse depuis le centre
	btn.pivot_offset = btn.size / 2
	
	# Animation Entrée (Grossit)
	if not btn.mouse_entered.is_connected(_anim_survol_enter.bind(btn)):
		btn.mouse_entered.connect(_anim_survol_enter.bind(btn))
	
	# Animation Sortie (Revient normal)
	if not btn.mouse_exited.is_connected(_anim_survol_exit.bind(btn)):
		btn.mouse_exited.connect(_anim_survol_exit.bind(btn))

func _anim_survol_enter(btn: BaseButton) -> void:
	if btn.disabled: return
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_ELASTIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(btn, "scale", Vector2(1.15, 1.15), 0.3)

func _anim_survol_exit(btn: BaseButton) -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_ELASTIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(btn, "scale", Vector2.ONE, 0.3)
#endregion

#region --- 9. SYSTÈME DE TUTORIEL ---
var etape_tuto: int = 0
var tween_tuto: Tween
var steps_tuto: Array = []

## @brief Démarre la séquence de tutoriel.
## @details Initialise les étapes textuelles et les cibles visuelles.
func demarrer_tutoriel() -> void:
	panel_tuto.visible = true
	etape_tuto = 0
	steps_tuto = [
		{
			"text": "Bienvenue, nouvelle recrue !\nJe suis votre superviseur. Votre objectif ? Auditer tout le campus sans vous faire virer.",
			"target": null
		},
		{
			"text": "Voici vos points de Compétence.\n Avec les points de crédibilités, ce sont vos portes d'entrées au audits.",
			"target": lbl_stat_comp
		},
		{
			"text": "Et voici la Crédibilité.\nElle est tout aussi importante pour débloquer certains accès.",
			"target": lbl_stat_cred
		},
		{
			"text": "Surveillez votre SANTÉ.\nUne mauvaise réponse ou un accès refusé, et vous perdez de la vie.",
			"target": container_vies
		},
		{
			"text": "Les BÂTIMENTS sont vos cibles.\nCliquez dessus pour voir les pré-requis.",
			"target": conteneur_boutons
		},
		{
			"text": "RÈGLE D'OR : Ne forcez jamais le passage !\nSi vous n'avez pas les stats requises, revenez plus tard.",
			"target": null
		}
	]
	if btn_tuto:
		if btn_tuto.pressed.is_connected(_on_tuto_suivant_pressed):
			btn_tuto.pressed.disconnect(_on_tuto_suivant_pressed)
		btn_tuto.pressed.connect(_on_tuto_suivant_pressed)
	else:
		print("ERREUR : Le bouton 'BtnSuivant' du tutoriel est introuvable !")
	changer_etat_boutons_jeu(false)
	afficher_etape_tuto()

## @brief Affiche l'étape courante du tuto.
func afficher_etape_tuto() -> void:
	if tween_tuto: tween_tuto.kill()
	reset_couleurs_tuto()

	if etape_tuto < steps_tuto.size():
		var etape = steps_tuto[etape_tuto]
		lbl_tuto.text = etape["text"]
		if etape["target"] != null:
			clignoter_element(etape["target"])
	else:
		fin_tutoriel()

func _on_tuto_suivant_pressed() -> void:
	$Clic.play()
	etape_tuto += 1
	afficher_etape_tuto()

## @brief Aide visuelle : Clignotement de l'élément ciblé.
func clignoter_element(node: Control) -> void:
	if not is_instance_valid(node): return
	tween_tuto = create_tween().set_loops()
	tween_tuto.set_trans(Tween.TRANS_SINE)
	tween_tuto.tween_property(node, "modulate", Color(2, 2, 0), 0.5)
	tween_tuto.tween_property(node, "modulate", Color.WHITE, 0.5)

## @brief Reset des couleurs modifiées par le tuto.
func reset_couleurs_tuto() -> void:
	var elements_a_reset = [lbl_stat_comp, lbl_stat_cred, container_vies, conteneur_boutons]
	for item in elements_a_reset:
		if is_instance_valid(item):
			item.modulate = Color.WHITE

## @brief Fin du tutoriel.
func fin_tutoriel() -> void:
	if tween_tuto: tween_tuto.kill()
	reset_couleurs_tuto()
	panel_tuto.visible = false
	PlayerStats.tuto_deja_vu = true
	reset_affichage()
#endregion
