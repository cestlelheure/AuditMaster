extends Control

#region --- RÉFÉRENCES UI ---
# Conteneurs principaux
@onready var main_btns: HBoxContainer = $TextureRect/MainBtns
@onready var conteneur_boutons: Control = $TextureRect/Control_boutons_audit
@onready var progress_bar: ProgressBar = $TextureRect/ProgressBar

# Panels (Popups)
@onready var panel_aide: Panel = $TextureRect/MainBtns/btnHelp/PanelAide
@onready var panel_options: Panel = $TextureRect/MainBtns/btnOptions/PanelOptions
@onready var panel_quitter: Panel = $TextureRect/MainBtns/btnToMenu/PanelQuitter
@onready var pnl_realisation_audit: Panel = $PnlRealisationAudit

# QCM
@onready var qcm: TextureRect = $QCM
@onready var lbl_title_audit: Label = $QCM/lbl_title_audit
#endregion

#region --- VARIABLES LOGIQUES ---
var nom_audit: String = ""
var action_done: bool = false
#endregion

#region --- INITIALISATION ---
func _ready() -> void:
	# Cette fonction ne s'exécute qu'une seule fois au lancement du jeu
	connecter_boutons_audit()
	reset_affichage()

func connecter_boutons_audit() -> void:
	# On parcourt tous les enfants du conteneur
	for enfant in conteneur_boutons.get_children():
		# On vérifie si c'est un bouton (BaseButton couvre Button et TextureButton)
		if enfant is BaseButton:
			if not enfant.pressed.is_connected(_on_audit_btn_pressed):
				# On connecte et on passe le nom
				enfant.pressed.connect(_on_audit_btn_pressed.bind(enfant.name))
#endregion

#region --- GESTION AFFICHAGE (Reset & Open) ---
func reset_affichage() -> void:
	"""Cache tous les popups et le QCM pour revenir à l'état neutre."""
	var overlays = [
		panel_aide, 
		panel_options, 
		panel_quitter, 
		pnl_realisation_audit,
		qcm
	]
	
	for item in overlays:
		if item:
			item.visible = false

func open_panel(target_panel: Panel) -> void:
	# Si le panel est déjà ouvert, on ne fait rien
	if target_panel.visible:
		return
		
	# On ferme tout le reste avant d'ouvrir le panel ciblé
	reset_affichage()
	target_panel.visible = true

func open_qcm(titre: String) -> void:
	reset_affichage()
	
	# Mise à jour du titre
	if lbl_title_audit:
		lbl_title_audit.text = titre
		
	qcm.visible = true
#endregion

#region --- SIGNAUX : MENUS PRINCIPAUX ---
func _on_btn_help_pressed() -> void:
	open_panel(panel_aide)

func _on_btn_retour_help_pressed() -> void:
	reset_affichage()

func _on_btn_options_pressed() -> void:
	open_panel(panel_options)

func _on_btn_retour_options_pressed() -> void:
	reset_affichage()

func _on_btn_quitter_pressed() -> void:
	open_panel(panel_quitter)

func _on_btn_quitter_oui_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")

func _on_btn_quitter_non_pressed() -> void:
	reset_affichage()
#endregion

#region --- SIGNAUX : AUDIT & QCM ---
# C'est ici qu'on reçoit le clic des boutons du Control
func _on_audit_btn_pressed(nom_du_bouton: String) -> void:
	nom_audit = nom_du_bouton
	open_qcm(nom_audit)

func _on_btn_valider_qcm_pressed() -> void:
	# Gestion de la progression
	var increment: float = 25.0
	progress_bar.value = min(progress_bar.max_value, progress_bar.value + increment)
	
	# Une fois validé, on ferme tout
	reset_affichage()

func _on_btn_retour_qcm_pressed() -> void:
	# Bouton annuler/retour du QCM
	reset_affichage()
#endregion

#region --- LOGIQUE DE JEU (Progression) ---
func _on_progress_bar_value_changed(value: float) -> void:
	if not action_done and value >= progress_bar.max_value:
		action_done = true
		call_deferred("_on_progress_full") # call_deferred est plus sûr pour changer de scène

func _on_progress_full() -> void:
	reset_affichage()
	get_tree().change_scene_to_file("res://Scenes/Victoire.tscn")
#endregion
