extends Control

var chemin_choix_personnage = "res://Scenes/Choix_Personnage.tscn"

var choix_temporaire: String = ""

func _ready():
<<<<<<< HEAD
	# Assure-toi que les noms ici ("toulouse", "marseille") correspondent aux clés dans QuestionManager
	$Universite/Facile.pressed.connect(on_difficulte_choisie.bind("toulouse")) # Ou bordeaux
	$Universite/Moyen.pressed.connect(on_difficulte_choisie.bind("strasbourg")) # Ou paris
	$Universite/Difficile.pressed.connect(on_difficulte_choisie.bind("marseille"))

func on_difficulte_choisie(choix_ville: String):
	# C'EST ICI QUE LA MAGIE OPÈRE
	# On demande au Manager de charger le bon fichier de données
	QuestionManager.charger_ville(choix_ville)
	
	get_tree().change_scene_to_file(chemin_choix_personnage)
=======
	reset_affichages()
	$BtnValider.visible = false
	
	$ContainerPrincipale/HBoxBouton/BtnStrasbourg.pressed.connect(on_ville_choisie.bind("Strasbourg"))
	$ContainerPrincipale/HBoxBouton/BtnParis.pressed.connect(on_ville_choisie.bind("Paris"))
	$ContainerPrincipale/HBoxBouton/BtnMarseille.pressed.connect(on_ville_choisie.bind("Marseille"))
	$ContainerPrincipale/HBoxBouton/BtnBordeaux.pressed.connect(on_ville_choisie.bind("Bordeaux"))
	$ContainerPrincipale/HBoxBouton/BtnRennes.pressed.connect(on_ville_choisie.bind("Rennes"))
	$BtnValider.pressed.connect(_on_btn_valider_pressed)
	$BtnRetour.pressed.connect(_on_btn_retour_pressed)

func reset_affichages():
	$DescStrasbourg.visible = false
	$DescParis.visible = false
	$DescMarseille.visible = false
	$DescBordeaux.visible = false
	$DescRennes.visible = false

func on_ville_choisie(ville: String):
	reset_affichages()
	
	$BtnValider.visible = true

	choix_temporaire = ville
	
	match ville:
		"Strasbourg":
			$DescStrasbourg.visible = true
		"Paris":
			$DescParis.visible = true
		"Marseille":
			$DescMarseille.visible = true
		"Bordeaux":
			$DescBordeaux.visible = true
		"Rennes":
			$DescRennes.visible = true


func _on_btn_valider_pressed():
	if choix_temporaire != "":
		Global.difficulte_choisie = choix_temporaire
		print("Université choisie : ", Global.difficulte_choisie)
		get_tree().change_scene_to_packed(choix_personnage)


func _on_btn_retour_pressed():
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
>>>>>>> 4fccef3 (Refonte de l'écran de sélection de la difficulté (Universités) en ajoutant les 5 université et description)
