extends Control

# --- RÉFÉRENCES ---
@onready var btn_valider: Button = $HBoxBtnsValidations/BtnValider
@onready var btn_retour: Button = $HBoxBtnsValidations/BtnRetour
@onready var container_boutons: Control = $ContainerPrincipale/HBoxBouton
# @onready var fond: TextureRect = $Fond  <-- Plus besoin de référencer le fond si on ne le touche pas

# --- PANEL UNIQUE ---
@onready var panel_desc: Panel = $PanelDescription
@onready var lbl_titre: Label = $PanelDescription/LblTitre
@onready var lbl_texte: Label = $PanelDescription/LblDescription

# --- DONNÉES (Textes) ---
var textes_villes = {
	"bordeaux": {
		"titre": "BORDEAUX - Le Berceau",
		"desc": "[b]Difficulté : Facile[/b]\n\nBienvenue en terre girondine ! Le campus est réputé pour sa douceur de vivre et ses pauses gastronomiques. C'est le terrain idéal pour vos premiers pas d'auditeur. Mais méfiez-vous de l'eau qui dort : sous ses airs détendus, l'administration locale a la fâcheuse tendance à laisser traîner les dossiers..."
	},
	"rennes": {
		"titre": "RENNES - La Bretonne",
		"desc": "[b]Difficulté : Facile[/b]\n\nPréparez votre ciré ! Ici, la vie étudiante est bouillonnante et les associations ne dorment jamais. Votre défi sera de maintenir l'ordre dans ce joyeux tumulte. Le campus est un véritable labyrinthe historique où il est facile de se perdre, surtout les soirs de fête. Restez concentré !"
	},
	"strasbourg": {
		"titre": "STRASBOURG - L'Européenne",
		"desc": "[b]Difficulté : Moyenne[/b]\n\nAu carrefour de l'Europe, on ne rigole pas avec le règlement. Ce campus exige une rigueur militaire. Les budgets sont serrés et les procédures doivent être respectées à la lettre. C'est un test majeur pour votre crédibilité : ici, la moindre erreur de virgule dans un rapport peut vous coûter cher."
	},
	"paris": {
		"titre": "PARIS - La Capitale",
		"desc": "[b]Difficulté : Moyenne[/b]\n\nLa jungle urbaine par excellence. Entre les bâtiments classés monuments historiques qui tombent en ruine et une surpopulation constante, l'audit s'annonce sportif. Les enjeux sont colossaux et la pression hiérarchique est permanente. Ne vous laissez pas distraire par les lumières de la ville."
	},
	"marseille": {
		"titre": "MARSEILLE - Le Boss Final",
		"desc": "[b]Difficulté : Difficile[/b]\n\nSous le soleil de la Canebière, c'est le chaos total. Ici, la tchatche est reine et les règles sont souvent... flexibles. Vous allez affronter une bureaucratie tentaculaire et des interlocuteurs hauts en couleur. Il faudra une autorité naturelle et des nerfs d'acier pour remettre de l'ordre dans ce dossier brûlant."
	}
}

var choix_temporaire: String = ""
var tween_desc: Tween

func _ready() -> void:
	# Configuration initiale
	btn_valider.visible = false
	btn_valider.modulate.a = 0
	panel_desc.visible = false
	panel_desc.scale = Vector2.ZERO 
	
	_setup_boutons_villes()
	
	btn_valider.pressed.connect(_on_btn_valider_pressed)
	btn_retour.pressed.connect(_on_btn_retour_pressed)

func _setup_boutons_villes() -> void:
	for bouton in container_boutons.get_children():
		if bouton is BaseButton:
			bouton.pivot_offset = bouton.size / 2
			bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			
			var id_ville = bouton.name.replace("Btn", "").to_lower()
			
			if not bouton.pressed.is_connected(_on_ville_click):
				bouton.pressed.connect(_on_ville_click.bind(id_ville))
			
			bouton.mouse_entered.connect(_animer_bouton.bind(bouton, 1.2))
			bouton.mouse_exited.connect(_animer_bouton.bind(bouton, 1.0))

func _on_ville_click(ville_id: String) -> void:
	choix_temporaire = ville_id
	
	# Mise à jour des textes
	if textes_villes.has(ville_id):
		lbl_titre.text = textes_villes[ville_id]["titre"]
		lbl_texte.text = textes_villes[ville_id]["desc"]
	
	# J'ai supprimé ici le bloc qui changeait "fond.texture"
	
	_afficher_description()
	
	if not btn_valider.visible:
		btn_valider.visible = true
		var t = create_tween()
		t.tween_property(btn_valider, "modulate:a", 1.0, 0.3)

func _afficher_description() -> void:
	if tween_desc: tween_desc.kill()
	
	panel_desc.visible = true
	panel_desc.pivot_offset = panel_desc.size / 2
	
	tween_desc = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	panel_desc.scale = Vector2(0.8, 0.8)
	tween_desc.tween_property(panel_desc, "scale", Vector2(1.0, 1.0), 0.4)

func _animer_bouton(btn: Control, echelle_cible: float) -> void:
	var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	t.tween_property(btn, "scale", Vector2(echelle_cible, echelle_cible), 0.3)

func _on_btn_valider_pressed() -> void:
	if choix_temporaire != "":
		var t = create_tween()
		t.tween_property(container_boutons, "modulate:a", 0.0, 0.2)
		await t.finished
		
		QuestionManager.charger_ville(choix_temporaire)
		print("Ville chargée : ", choix_temporaire)
		get_tree().change_scene_to_file("res://Scenes/Choix_Personnage.tscn")

func _on_btn_retour_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
