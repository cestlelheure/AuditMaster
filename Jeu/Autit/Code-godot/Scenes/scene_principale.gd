extends Control

#region --- 1. VARIABLES & RÉFÉRENCES ---
var boutons_cache = {}

# --- UI PRINCIPALE ---
@onready var conteneur_boutons: Control = $FondSceneP/Control_boutons_audit
@onready var progress_bar: ProgressBar = $FondSceneP/ProgressBar
@onready var lbl_stat_comp: Label = $FondSceneP/LblCompetence
@onready var lbl_stat_cred: Label = $FondSceneP/LblCredibilite
@onready var lbl_ville = $FondSceneP/LblVille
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
	# On applique les bonus de stats selon le personnage choisi
	PlayerStats.appliquer_bonus_demarrage()
	# Connexion des signaux : permet à l'interface de se mettre à jour toute seule 
	# dès que les stats changent dans le script global (PlayerStats)
	PlayerStats.audit_reussi.connect(_update_progress_logic)
	PlayerStats.stats_updated.connect(_update_visuel_boutons)
	PlayerStats.stats_updated.connect(_update_labels_stats)
	# Initialisation de tous les boutons du jeu (batiments, qcm, menu...)
	connecter_boutons_audit()
	connecter_boutons_reponse()
	connecter_boutons_menu()
	# On remet l'affichage à zéro et on force une première mise à jour visuelle
	# pour être sûr que les barres et textes correspondent aux stats actuelles
	reset_affichage()
	_update_progress_logic()
	_update_visuel_boutons(PlayerStats.competence, PlayerStats.credibilite, PlayerStats.points_de_vie)
	_update_labels_stats(PlayerStats.competence, PlayerStats.credibilite, PlayerStats.points_de_vie)
	# Gestion du bouton "Suivant" du tutoriel
	if has_node("PanelTuto/BtnSuivant"):
		btn_tuto.pressed.connect(_on_tuto_suivant_pressed)
	# On lance le tuto uniquement si le joueur ne l'a jamais vu dans cette session
	if not PlayerStats.tuto_deja_vu:
		demarrer_tutoriel()
	else:
		panel_tuto.visible = false
		
	configurer_ville_actuelle()

func configurer_ville_actuelle() -> void:
	var ville = QuestionManager.ville_choisie
	
	# On accède à la constante CONFIG de notre nouveau fichier CityData
	if not CityData.CONFIG.has(ville):
		print("Attention : Aucune configuration (fond/positions) pour ", ville)
		return

	var config = CityData.CONFIG[ville]

	# 1. Changer le fond
	if config.has("fond"):
		$FondSceneP.texture = load(config["fond"])

	# 2. Changer les positions des boutons
	if config.has("positions"):
		var positions = config["positions"]
		for nom_bouton in positions.keys():
			# On cherche le bouton dans la scène
			var bouton = conteneur_boutons.get_node_or_null(nom_bouton)
			if bouton:
				bouton.position = positions[nom_bouton]

func connecter_boutons_audit() -> void:
	boutons_cache.clear()
	for enfant in conteneur_boutons.get_children():
		if enfant is BaseButton:
			
			# --- AJOUT : PRÉPARATION ANIMATION ---
			# On met le point de pivot au centre du bouton
			# Sinon, quand on grossit, ça se décale vers le bas-droite
			enfant.pivot_offset = enfant.size / 2
			
			# Connexion du survol (Hover) avec .bind(enfant) pour savoir QUI est survolé
			if not enfant.mouse_entered.is_connected(_on_bouton_hover):
				enfant.mouse_entered.connect(_on_bouton_hover.bind(enfant))
			
			# Connexion de la sortie de souris (Exit)
			if not enfant.mouse_exited.is_connected(_on_bouton_exit):
				enfant.mouse_exited.connect(_on_bouton_exit.bind(enfant))

			if not enfant.pressed.is_connected(_on_batiment_click):
				enfant.pressed.connect(_on_batiment_click.bind(enfant.name))
				enfant.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			
			for nom_batiment_cle in CityData.CONFIG[QuestionManager.ville_choisie]["positions"].keys():
				if enfant.name.begins_with(nom_batiment_cle):
					boutons_cache[nom_batiment_cle] = enfant
					break

func connecter_boutons_reponse() -> void:
	# On parcourt la liste des boutons de réponse qu'on a définie au début
	for btn in qcm_btns:
		# On vérifie qu'ils ne sont pas déjà connectés pour éviter les bugs
		if not btn.pressed.is_connected(_on_reponse_click):
			# On relie le clic à la fonction et on envoie le bouton en paramètre pour savoir lequel a été cliqué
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
	# Je regroupe toutes les fenêtres superposées (popups, menus...) dans une liste temporaire
	var overlays = [panel_aide, panel_options, panel_quitter, pnl_realisation_audit, qcm, desc_audit]
	for item in overlays:
		# On boucle dessus pour tout cacher d'un coup, ça permet de "nettoyer" l'écran avant d'afficher autre chose
		if item: item.visible = false

func open_panel(target_panel: Panel) -> void:
	# Si le panneau est déjà ouvert, on ne fait rien (évite les bugs d'affichage)
	if target_panel.visible: return
	# On ferme toutes les autres fenêtres pour être sûr d'en avoir qu'une seule active
	reset_affichage()
	target_panel.visible = true

func _update_labels_stats(comp: int, cred: int, vie: int) -> void:
	# On met à jour les textes à l'écran. Les 'if' servent de sécurité pour ne pas faire planter le jeu si un label est manquant.
	if lbl_stat_comp: lbl_stat_comp.text = "Compétence : " + str(comp)
	if lbl_stat_cred: lbl_stat_cred.text = "Crédibilité : " + str(cred)
	if lbl_ville:
		lbl_ville.text = "Ville : " + QuestionManager.ville_choisie.capitalize()
	if lbl_vie:
		# Version ultra-courte : on répète l'emoji autant de fois que nécessaire
		lbl_vie.text = "❤️ ".repeat(vie)

func afficher_description(id_batiment: String, data: Dictionary) -> void:
	# On ferme les autres fenêtres pour avoir un affichage propre
	reset_affichage()
	var popup_desc = $DescAudit
	var lbl_titre = $DescAudit/lbl_title_audit
	var lbl_desc = $DescAudit/lbl_desc_audit
	# Petite sécurité pour être sûr que le popup existe bien dans la scène
	if popup_desc:
		popup_desc.visible = true
		# On rend le titre plus lisible pour le joueur (ex: "resto_u" devient "Resto U")
		lbl_titre.text = "Audit : " + id_batiment.capitalize().replace("_", " ")
		# On vérifie si la donnée existe dans le fichier JSON/Dictionnaire avant de l'afficher
		if data.has("description"):
			lbl_desc.text = data["description"]
		else:
			lbl_desc.text = "Aucune description disponible."

func open_desc_audit(id_batiment: String) -> void:
	# On nettoie l'écran des autres popups pour se focaliser sur celui-ci
	reset_affichage()
	desc_audit.visible = true
	# MVC : On récupère les infos du bâtiment via le Manager (centralisation des données)
	var data = QuestionManager.get_building_data(id_batiment)
	if data:
		# Sécurité : get_node_or_null empêche le crash si le noeud a été renommé ou déplacé dans l'éditeur
		if get_node_or_null("DescAudit/LblTitre"):
			$DescAudit/LblTitre.text = "Audit : " + id_batiment.capitalize()

func open_qcm(id_batiment: String) -> void:
	# On nettoie tout avant d'afficher le QCM pour être sûr que c'est propre
	reset_affichage()
	qcm.visible = true
	# On réinitialise la réponse stockée pour éviter de valider un vieux choix par erreur
	reponse_selectionnee = ""
	# Appel au Manager : C'est ici que l'algo 'Shuffle Bag' tourne pour piocher une question unique
	current_qcm_data = QuestionManager.get_random_question(id_batiment)
	if current_qcm_data:
		lbl_title_audit.text = "Audit : " + id_batiment.capitalize()
		lbl_question.text = current_qcm_data.question
		var reponses = current_qcm_data.reponses
		
		# On boucle sur nos 4 boutons physiques pour les remplir dynamiquement
		for i in range(qcm_btns.size()):
			# On remet la couleur blanche par défaut (au cas où il était grisé ou coloré avant)
			qcm_btns[i].modulate = Color(1, 1, 1)
			
			# Si on a une réponse pour ce bouton, on l'affiche, sinon on le cache
			if i < reponses.size():
				qcm_labels[i].text = reponses[i]
				qcm_btns[i].visible = true
			else:
				# Utile pour les questions Vrai/Faux où on n'a que 2 choix, on cache les boutons en trop
				qcm_btns[i].visible = false
				
func _on_bouton_hover(btn: BaseButton) -> void:
	# Si le bouton est désactivé (déjà fait), on ne l'anime pas
	if btn.disabled: return
	
	# On crée un Tween pour animer l'échelle (Scale)
	var tween = create_tween()
	# On grossit à 110% (1.1) en 0.1 seconde
	tween.tween_property(btn, "scale", Vector2(1.1, 1.1), 0.1).set_trans(Tween.TRANS_SINE)

func _on_bouton_exit(btn: BaseButton) -> void:
	# On remet à la taille normale (1.0)
	var tween = create_tween()
	tween.tween_property(btn, "scale", Vector2(1.0, 1.0), 0.1).set_trans(Tween.TRANS_SINE)
#endregion

#region --- 4. LOGIQUE DU JEU (ACTIONS) ---
func _on_batiment_click(nom_du_bouton: String) -> void:
	var id_batiment = null
	# On convertit le nom du bouton (Interface) en ID de bâtiment (Logique)
	# grâce à notre dictionnaire de mapping défini plus haut.
	for key in building_map.keys():
		if nom_du_bouton.begins_with(key):
			id_batiment = building_map[key]
			break
	if id_batiment == null: return
	# Sécurité : On vérifie dans le Singleton si le joueur a déjà validé ce bâtiment.
	# Si oui, on bloque l'accès pour éviter qu'il ne "farm" le même endroit indéfiniment.
	if PlayerStats.a_deja_reussi(id_batiment):
		if echec_popup: echec_popup.afficher("Déjà audité avec succès !")
		return
	# On récupère les infos via le Manager (Architecture MVC : la Vue demande les données)
	var data = QuestionManager.get_building_data(id_batiment)
	if data == null: return
	# Tout est bon, on mémorise quel bâtiment est ciblé pour la suite et on affiche sa fiche
	nom_audit = id_batiment
	afficher_description(id_batiment, data)

func _on_btn_go_qcm_pressed() -> void:
	# On ferme le reste pour se concentrer sur l'action en cours
	reset_affichage()
	# On récupère les conditions d'entrée du bâtiment via le Manager
	var data = QuestionManager.get_building_data(nom_audit)
	
	# Le "Gatekeeper" : on vérifie si le joueur a assez de stats pour entrer
	if PlayerStats.competence >= data.requis.competence and PlayerStats.credibilite >= data.requis.credibilite:
		# Tout est bon, on lance le mini-jeu (QCM)
		open_qcm(nom_audit)
	else:
		# CAS D'ÉCHEC : Le joueur a essayé de forcer le passage sans les stats requises
		print("Échec de l'audit : Stats insuffisantes")
		# Punition 1 : Perte de vie immédiate (Game Design : risque vs récompense)
		PlayerStats.perdre_vie(1)
		# Punition 2 : Malus de stats défini dans les données du bâtiment
		var penalite = data.penalite
		PlayerStats.modifier_stats(penalite.competence, penalite.credibilite)
		
		# Feedback visuel pour expliquer pourquoi ça a bloqué
		var msg = "Audit refusé !\nVos compétences sont insuffisantes.\n\nRequis : Comp %d | Créd %d" % [data.requis.competence, data.requis.credibilite]
		if echec_popup: echec_popup.afficher(msg)
		
		# UX : On empêche de recliquer tout de suite pour éviter de perdre 3 vies en 1 seconde par erreur
		_bloquer_bouton_temporaire(nom_audit)
		# On vérifie tout de suite si le joueur est mort suite à cette pénalité
		_verifier_etat_partie()

func _on_reponse_click(bouton: BaseButton) -> void:
	# On retrouve l'index du bouton dans la liste pour savoir quel texte correspond
	var index = qcm_btns.find(bouton)
	var texte_choisi = qcm_labels[index].text
	# On garde la réponse en mémoire temporaire (le joueur doit encore cliquer sur Valider)
	reponse_selectionnee = texte_choisi
	# Feedback visuel (UX) : On remet d'abord tous les boutons en blanc (désélection)
	for b in qcm_btns: b.modulate = Color(1, 1, 1)
	# Puis on met en surbrillance (bleu) uniquement celui qu'on vient de cliquer
	bouton.modulate = Color(0.445, 0.585, 0.865, 1.0)

func _on_btn_valider_final_pressed() -> void:
	# Sécurité : on empêche de valider si le joueur n'a rien sélectionné
	if reponse_selectionnee == "": return
	# On récupère les infos pour savoir combien de points donner (MVC)
	var data_batiment = QuestionManager.get_building_data(nom_audit)
	reset_affichage()
	
	if reponse_selectionnee == current_qcm_data.correcte:
		print("Bravo !")
		var recompense = data_batiment.recompense
		# On enregistre la réussite dans le Singleton (Persistance) et on donne les points
		PlayerStats.completer_audit(nom_audit)
		PlayerStats.modifier_stats(recompense.competence, recompense.credibilite)
	else:
		print("Raté !")
		# Punition immédiate : perte de vie
		PlayerStats.points_de_vie -= 1
		# On récupère le malus spécifique à la ville (Centralisation des règles)
		var ville_data = QuestionManager.get_city_data()
		var malus = ville_data.penalite_qcm
		PlayerStats.modifier_stats(malus, malus)
		# Aspect Pédagogique : on affiche l'explication pour que le joueur apprenne de son erreur
		if echec_popup: echec_popup.afficher("Faux !\n\n" + current_qcm_data.explication)
	
	# On vérifie si la partie est finie (Gagnée ou Perdue) après cette action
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
		
		# --- OPTIMISATION 1 : ACCÈS DIRECT PAR CACHE (O(1)) ---HashMap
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
					if active_tweens.has(nom_btn):
						active_tweens[nom_btn].kill()
						active_tweens.erase(nom_btn)
					btn_node.disabled = false
					btn_node.modulate = Color(1, 1, 1, 1)
	if not tout_est_fini and PlayerStats.points_de_vie > 0 and nombre_options_jouables == 0:
		print("SOFT LOCK DÉTECTÉ : Le joueur est bloqué !")
		if echec_popup:
			echec_popup.afficher("BLOCAGE TECHNIQUE !\nVous avez de la vie, mais plus assez de ressources pour entrer nulle part.\n\nGAME OVER.")
			await echec_popup.popup_ferme
		PlayerStats.message_defaite = "Vous avez perdu a cause du Soft Lock, Vous etes bloque"
		_declencher_game_over()
		

func _animer_clignotement(btn, nom_btn):
	# On utilise un Tween : c'est le système d'animation léger de Godot, bien plus performant qu'un AnimationPlayer pour de l'UI simple
	var tween = create_tween()
	# On configure une boucle infinie pour attirer l'attention du joueur en continu
	tween.set_loops()
	# TRANS_SINE + EASE_IN_OUT donne un effet de "respiration" fluide, moins agressif qu'un clignotement linéaire
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	# La séquence : on teinte en vert clair (0.8s) puis on revient au blanc (0.8s)
	tween.tween_property(btn, "modulate", Color(0.6, 1.0, 0.6), 0.8)
	tween.tween_property(btn, "modulate", Color(1, 1, 1), 0.8)
	# IMPORTANT : On stocke la référence du tween dans un dictionnaire.
	# Ça nous permet de le retrouver et de le tuer (.kill()) proprement quand le bouton n'est plus actif.
	active_tweens[nom_btn] = tween

func _bloquer_bouton_temporaire(id_batiment: String):
	# On doit retrouver le bon bouton dans l'interface à partir de son ID logique ("logement_crous" -> Bouton "Audit CROUS...")
	for nom_btn_map in building_map.keys():
		if building_map[nom_btn_map] == id_batiment:
			# Une fois qu'on a le préfixe, on cherche le vrai noeud bouton dans la scène
			for enfant in conteneur_boutons.get_children():
				if enfant.name.begins_with(nom_btn_map):
					# UX : On désactive le clic pour empêcher le "spam" de l'utilisateur après un échec
					enfant.disabled = true
					# Le mot-clé 'await' met cette fonction en pause pendant 2 secondes sans geler le jeu
					await get_tree().create_timer(2.0).timeout
					# On réactive le bouton une fois la pénalité passée
					enfant.disabled = false
					return # Optimisation : on quitte la fonction dès qu'on a trouvé, inutile de parcourir le reste
#endregion

#region --- 6. ÉTAT DU JEU & VICTOIRE/DEFAITE ---
func _update_progress_logic():
	# On calcule l'objectif total (combien de bâtiments existent dans cette ville)
	var total = building_map.size()
	# On regarde l'avancement actuel via le Singleton (combien sont réussis)
	var fait = PlayerStats.audits_reussis.size()
	# Mise à jour visuelle : on adapte la barre de progression en temps réel
	if progress_bar:
		progress_bar.max_value = total
		progress_bar.value = fait
	# Condition de VICTOIRE : Si on a tout fait
	# Le booléen 'action_done' est une sécurité importante pour ne pas déclencher la victoire plusieurs fois si l'update tourne en boucle
	if fait >= total and not action_done:
		action_done = true
		# UX : On attend 1 petite seconde pour que le joueur ait le temps de voir la barre se remplir à fond (satisfaction)
		await get_tree().create_timer(1.0).timeout
		# Transition vers l'écran de fin et nettoyage des stats
		get_tree().change_scene_to_file("res://Scenes/Victoire.tscn")
		PlayerStats.reset_stats()
	# Si la partie n'est pas gagnée, on vérifie si elle est perdue (Game Over ?)
	elif not action_done: 
		_verifier_etat_partie()

func _verifier_etat_partie():
	var est_mort = false
	# Condition de DÉFAITE : Si on n'a plus de vie, on lève le drapeau "mort"
	if PlayerStats.points_de_vie <= 0:
		PlayerStats.message_defaite = "Vos PV sont a 0"
		est_mort = true
	# Si le joueur est mort, on lance la séquence de fin de partie
	if est_mort:
		_declencher_game_over()
	else:
		# Sinon, on vérifie si le joueur a GAGNÉ
		# On compare le nombre total de bâtiments sur la carte avec ceux qu'on a validés dans le Singleton
		var total_batiments = building_map.size()
		var batiments_faits = PlayerStats.audits_reussis.size()
		# Si on a tout fini, c'est la victoire
		if batiments_faits >= total_batiments:
			print("BRAVO : Victoire !")

func _declencher_game_over():
	#On change de scene
	get_tree().change_scene_to_file("res://Scenes/Defaite.tscn")

func _on_quitter_oui_pressed() -> void:
	# Retour à la case départ : on charge la scène du menu principal
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
	# Important : On remet toutes les stats à zéro (Singleton) pour ne pas garder les bonus/malus
	# Si on ne fait pas ça, la prochaine partie commencerait avec les dégâts de l'ancienne !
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
	# On rend le panneau visible pour que le joueur puisse le voir
	panel_tuto.visible = true
	# On initialise le compteur à 0 pour être sûr de commencer au tout début (page 1)
	etape_tuto = 0
	# On appelle la fonction qui va remplir les textes et images correspondants à cette étape
	afficher_etape_tuto()

func afficher_etape_tuto():
	# Sécurité : On vérifie qu'on n'est pas allé plus loin que le nombre de pages prévues dans notre liste
	if etape_tuto < textes_tuto.size():
		# Si c'est bon, on met à jour le texte affiché à l'écran avec celui de l'étape actuelle
		lbl_tuto.text = textes_tuto[etape_tuto]
	else:
		# Si l'index dépasse la taille de la liste, c'est qu'on a tout lu : on ferme le tuto
		fin_tutoriel()

func _on_tuto_suivant_pressed():
	etape_tuto += 1
	afficher_etape_tuto()

func fin_tutoriel():
	panel_tuto.visible = false
	PlayerStats.tuto_deja_vu = true
#endregion

#aggrandi le bouton quand la souris passe dessus
func _on_audit_mouse_entered() -> void:
	pass # Replace with function body.
