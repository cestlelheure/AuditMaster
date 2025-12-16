extends Control

var chemin_choix_personnage = "res://Scenes/Choix_Personnage.tscn"
var choix_temporaire: String = ""

# Références aux nœuds (Basées sur ton image)
@onready var btn_valider = $BtnValider
@onready var btn_retour = $BtnRetour

# Conteneur des boutons de ville
@onready var container_boutons = $ContainerPrincipale/HBoxBouton

func _ready():
	# On remet l'affichage à zéro et on cache le bouton Valider tant qu'aucune ville n'est choisie
	reset_affichages()
	btn_valider.visible = false
	# Connexion des villes : On utilise .bind() pour envoyer le nom de la ville à une seule fonction générique
	# Bordeaux (Facile)
	$ContainerPrincipale/HBoxBouton/BtnBordeaux.pressed.connect(on_ville_choisie.bind("bordeaux"))
	# Rennes (Le bouton qu'on a corrigé)
	$ContainerPrincipale/HBoxBouton/BtnRennes.pressed.connect(on_ville_choisie.bind("rennes"))
	# Strasbourg (Moyen)
	$ContainerPrincipale/HBoxBouton/BtnStrasbourg.pressed.connect(on_ville_choisie.bind("strasbourg"))
	# Paris (Moyen)
	$ContainerPrincipale/HBoxBouton/BtnParis.pressed.connect(on_ville_choisie.bind("paris"))
	# Marseille (Difficile)
	$ContainerPrincipale/HBoxBouton/BtnMarseille.pressed.connect(on_ville_choisie.bind("marseille"))
	# Connexion des boutons de navigation (Valider et Retour)
	btn_valider.pressed.connect(_on_btn_valider_pressed)
	btn_retour.pressed.connect(_on_btn_retour_pressed)
	# UX : On boucle sur tous les boutons de ville pour mettre le curseur "Main" au survol
	for bouton in $ContainerPrincipale/HBoxBouton.get_children():
		if bouton is Control:
			bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	# On fait pareil pour les boutons du bas manuellement
	btn_valider.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	btn_retour.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

func reset_affichages():
	# On cache manuellement toutes les descriptions de villes pour "nettoyer" l'écran
	# C'est important pour éviter que le texte de Paris se superpose à celui de Marseille si on change d'avis
	$DescStrasbourg.visible = false
	$DescParis.visible = false
	$DescMarseille.visible = false
	$DescBordeaux.visible = false
	$DescRennes.visible = false

func on_ville_choisie(ville_id: String):
	# On nettoie l'écran des sélections précédentes pour éviter les superpositions de textes
	reset_affichages()
	# Le joueur a fait un choix, donc on l'autorise à passer à la suite en affichant le bouton Valider
	btn_valider.visible = true
	# On garde le choix en mémoire temporaire, ça ne sera validé définitivement que s'il clique sur le bouton "Valider" en bas
	choix_temporaire = ville_id
	# On utilise un 'match' (équivalent d'un switch) pour activer uniquement le panneau de description correspondant à la ville cliquée
	match ville_id:
		"strasbourg":
			$DescStrasbourg.visible = true
		"paris":
			$DescParis.visible = true
		"marseille":
			$DescMarseille.visible = true
		"bordeaux":
			$DescBordeaux.visible = true
		"rennes":
			$DescRennes.visible = true

func _on_btn_valider_pressed():
	# Sécurité : On s'assure qu'une ville est bien sélectionnée (variable non vide) avant de valider
	if choix_temporaire != "":
		# ÉTAPE CLÉ : On dit au Manager global de charger les données (questions/bâtiments) spécifiques à cette ville
		QuestionManager.charger_ville(choix_temporaire)
		# Petit log pour vérifier dans la console que tout va bien
		print("Ville chargée : ", choix_temporaire)
		# Les données sont prêtes, on peut changer de scène et aller vers le choix du personnage
		get_tree().change_scene_to_file(chemin_choix_personnage)

func _on_btn_retour_pressed():
	# Simple retour en arrière : on abandonne le choix et on recharge la scène de l'écran d'accueil
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
