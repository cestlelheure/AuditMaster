extends Control
class_name EcranSelectionVille

## Écran de Sélection de la Ville (Niveau).
##
## Ce script gère l'interface de choix du campus à auditer.
## Il a un rôle narratif (afficher les descriptions/difficultés) et technique :
## c'est lui qui ordonne au [QuestionManager] de charger les fichiers de données correspondants (JSON/GDScript).

#region --- RÉFÉRENCES UI ---
@onready var btn_valider: Button = $HBoxBtnsValidations/BtnValider
@onready var btn_retour: Button = $HBoxBtnsValidations/BtnRetour
@onready var container_boutons: Control = $ContainerPrincipale/HBoxBouton

# --- PANEL DESCRIPTION ---
@onready var panel_desc: Panel = $PanelDescription
@onready var lbl_titre: Label = $PanelDescription/LblTitre
@onready var lbl_texte: Label = $PanelDescription/LblDescription
#endregion

#region --- DONNÉES NARRATIVES ---

## Base de données textuelle des villes.
## Contient le Titre, la Description et l'indication de Difficulté pour l'interface.
var textes_villes = {
	"strasbourg": {
		"titre": "STRASBOURG - L'Européenne",
		"desc": "Difficulté : Facile\n\nAu carrefour de l'Europe, on ne rigole pas avec le règlement. Ce campus exige une rigueur militaire. Les budgets sont serrés et les procédures doivent être respectées à la lettre. C'est un test majeur pour votre crédibilité : ici, la moindre erreur de virgule dans un rapport peut vous coûter cher."
	},
	"bordeaux": {
		"titre": "BORDEAUX - Le Berceau",
		"desc": "Difficulté : Facile\n\nBienvenue en terre girondine ! Le campus est réputé pour sa douceur de vivre et ses pauses gastronomiques. C'est le terrain idéal pour vos premiers pas d'auditeur. Mais méfiez-vous de l'eau qui dort : sous ses airs détendus, l'administration locale a la fâcheuse tendance à laisser traîner les dossiers..."
	},
	"paris": {
		"titre": "PARIS - La Capitale",
		"desc": "Difficulté : Moyenne\n\nLa jungle urbaine par excellence. Entre les bâtiments classés monuments historiques qui tombent en ruine et une surpopulation constante, l'audit s'annonce sportif. Les enjeux sont colossaux et la pression hiérarchique est permanente. Ne vous laissez pas distraire par les lumières de la ville."
	},
	"rennes": {
		"titre": "RENNES - La Bretonne",
		"desc": "Difficulté : Moyenne\n\nPréparez votre ciré ! Ici, la vie étudiante est bouillonnante et les associations ne dorment jamais. Votre défi sera de maintenir l'ordre dans ce joyeux tumulte. Le campus est un véritable labyrinthe historique où il est facile de se perdre, surtout les soirs de fête. Restez concentré !"
	},
	"marseille": {
		"titre": "MARSEILLE - Le Boss Final",
		"desc": "Difficulté : Difficile\n\nSous le soleil de la Canebière, c'est le chaos total. Ici, la tchatche est reine et les règles sont souvent... flexibles. Vous allez affronter une bureaucratie tentaculaire et des interlocuteurs hauts en couleur. Il faudra une autorité naturelle et des nerfs d'acier pour remettre de l'ordre dans ce dossier brûlant."
	}
}

## Stocke l'ID de la ville sélectionnée (ex: "marseille") avant validation.
var choix_temporaire: String = ""

## Référence au Tween en cours pour l'animation du panneau (évite les conflits).
var tween_desc: Tween
#endregion

#region --- INITIALISATION ---

func _ready() -> void:
	# Configuration initiale : on cache le bouton valider tant qu'aucun choix n'est fait
	btn_valider.visible = false
	btn_valider.modulate.a = 0
	
	panel_desc.visible = false
	panel_desc.scale = Vector2.ZERO
	
	_setup_boutons_villes()
	
	btn_valider.pressed.connect(_on_btn_valider_pressed)
	btn_retour.pressed.connect(_on_btn_retour_pressed)

## Configuration dynamique des boutons de ville.
## Déduit l'ID de la ville à partir du nom du bouton (ex: "BtnParis" -> "paris").
func _setup_boutons_villes() -> void:
	for bouton in container_boutons.get_children():
		if bouton is BaseButton:
			# Centrage du pivot pour que l'agrandissement se fasse depuis le milieu
			bouton.pivot_offset = bouton.size / 2
			bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			
			# Parsing du nom : on enlève "Btn" et on met en minuscule
			var id_ville = bouton.name.replace("Btn", "").to_lower()
			
			# Connexion du clic avec l'ID en argument (bind)
			if not bouton.pressed.is_connected(_on_ville_click):
				bouton.pressed.connect(_on_ville_click.bind(id_ville))
			
			# Connexion des animations de survol
			bouton.mouse_entered.connect(_animer_bouton.bind(bouton, 1.2))
			bouton.mouse_exited.connect(_animer_bouton.bind(bouton, 1.0))
#endregion

#region --- LOGIQUE DE SÉLECTION ---

## Action lors du clic sur une ville.
## Met à jour les textes et affiche le panneau de description.
func _on_ville_click(ville_id: String) -> void:
	choix_temporaire = ville_id
	$SongClick.play()
	# Mise à jour des textes depuis le dictionnaire
	if textes_villes.has(ville_id):
		lbl_titre.text = textes_villes[ville_id]["titre"]
		lbl_texte.text = textes_villes[ville_id]["desc"]
	
	_afficher_description()
	
	# Apparition en fondu du bouton "Valider" si c'est la première sélection
	if not btn_valider.visible:
		btn_valider.visible = true
		var t = create_tween()
		t.tween_property(btn_valider, "modulate:a", 1.0, 0.3)

## Affiche le panneau de description avec une animation "Pop".
func _afficher_description() -> void:
	if tween_desc: tween_desc.kill()
	
	panel_desc.visible = true
	panel_desc.pivot_offset = panel_desc.size / 2
	
	# Effet de rebond (Back/Out)
	tween_desc = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	panel_desc.scale = Vector2(0.8, 0.8)
	tween_desc.tween_property(panel_desc, "scale", Vector2(1.0, 1.0), 0.4)

## Animation générique de survol des boutons (Grossissement).
func _animer_bouton(btn: Control, echelle_cible: float) -> void:
	var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	t.tween_property(btn, "scale", Vector2(echelle_cible, echelle_cible), 0.3)
#endregion

#region --- VALIDATION & NAVIGATION ---

## Valide le choix de la ville et charge les données.
## C'est ici que la connexion avec le [QuestionManager] se fait.
func _on_btn_valider_pressed() -> void:
	$SongClick.play()
	await get_tree().create_timer(0.1).timeout
	if choix_temporaire != "":
		# Petite animation de sortie
		var t = create_tween()
		t.tween_property(container_boutons, "modulate:a", 0.0, 0.2)
		await t.finished
		
		# CHARGEMENT DES DONNÉES DE LA VILLE (Point clé de l'architecture)
		QuestionManager.charger_ville(choix_temporaire)
		print("Ville chargée : ", choix_temporaire)
		
		# Passage à l'écran suivant (Choix du perso)
		get_tree().change_scene_to_file("res://Scenes/Menus/SelectionPersonnage.tscn")

func _on_btn_retour_pressed() -> void:
	$SongClick.play()
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://Scenes/Menus/EcranAccueil.tscn")
#endregion
