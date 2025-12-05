extends Control

var chemin_choix_personnage = "res://Scenes/Choix_Personnage.tscn"
var choix_temporaire: String = ""

# Références aux nœuds (Basées sur ton image)
@onready var btn_valider = $BtnValider
@onready var btn_retour = $BtnRetour

# Conteneur des boutons de ville
@onready var container_boutons = $ContainerPrincipale/HBoxBouton

func _ready():
	reset_affichages()
	btn_valider.visible = false
	
	# --- 1. CONNEXION DES BOUTONS DE VILLE ---
	# Attention aux chemins : ContainerPrincipale -> HBoxBouton -> Btn...
	
	# Bordeaux (Facile)
	$ContainerPrincipale/HBoxBouton/BtnBordeaux.pressed.connect(on_ville_choisie.bind("bordeaux"))
	
	# Rennes (On va dire Facile -> Toulouse pour l'instant si tu n'as pas DataRennes)
	# Si tu as créé DataRennes.gd, change "toulouse" par "rennes"
	$ContainerPrincipale/HBoxBouton/BtnRennes.pressed.connect(on_ville_choisie.bind("toulouse"))
	
	# Strasbourg (Moyen)
	$ContainerPrincipale/HBoxBouton/BtnStrasbourg.pressed.connect(on_ville_choisie.bind("strasbourg"))
	
	# Paris (Moyen)
	$ContainerPrincipale/HBoxBouton/BtnParis.pressed.connect(on_ville_choisie.bind("paris"))
	
	# Marseille (Difficile)
	$ContainerPrincipale/HBoxBouton/BtnMarseille.pressed.connect(on_ville_choisie.bind("marseille"))

	# --- 2. CONNEXION DES BOUTONS MENU ---
	btn_valider.pressed.connect(_on_btn_valider_pressed)
	btn_retour.pressed.connect(_on_btn_retour_pressed)
	# A. Pour tous les boutons de villes (automatique)
	for bouton in $ContainerPrincipale/HBoxBouton.get_children():
		if bouton is Control: # Vérifie que c'est un élément d'interface
			bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
			
	# B. Pour les boutons isolés
	btn_valider.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	btn_retour.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

func reset_affichages():
	# On cache toutes les descriptions (Elles sont à la racine selon ton image)
	$DescStrasbourg.visible = false
	$DescParis.visible = false
	$DescMarseille.visible = false
	$DescBordeaux.visible = false
	$DescRennes.visible = false

func on_ville_choisie(ville_id: String):
	reset_affichages()
	
	# On affiche le bouton valider car le joueur a fait un choix
	btn_valider.visible = true
	
	# On mémorise le choix pour plus tard
	choix_temporaire = ville_id
	
	# On affiche la description correspondante
	# (Note: J'utilise "toulouse" pour le bouton Rennes si tu n'as pas fait le fichier Rennes)
	match ville_id:
		"strasbourg":
			$DescStrasbourg.visible = true
		"paris":
			$DescParis.visible = true
		"marseille":
			$DescMarseille.visible = true
		"bordeaux":
			$DescBordeaux.visible = true
		"toulouse": 
			# Si le bouton Rennes envoie "toulouse", on affiche la desc de Rennes (ou Toulouse si tu as renommé)
			$DescRennes.visible = true 
		"rennes":
			$DescRennes.visible = true

func _on_btn_valider_pressed():
	if choix_temporaire != "":
		# C'est ici qu'on charge les données dans le Manager
		QuestionManager.charger_ville(choix_temporaire)
		
		print("Ville chargée : ", choix_temporaire)
		get_tree().change_scene_to_file(chemin_choix_personnage)

func _on_btn_retour_pressed():
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
