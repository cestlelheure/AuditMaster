extends Control

# Variable pour retenir le choix temporairement avant de valider
var perso_temp = ""

func _ready() -> void: 
	$lblExpert.visible = false
	$lblGenie.visible = false
	$lblVeteran.visible = false
	$lblSocial.visible = false
	
	# On cache les boutons d'action tant qu'aucun choix n'est fait
	$btnAnnuler.visible = true # Annuler devrait être visible dès le début pour revenir en arrière si on veut
	$btnValider.visible = false
	var tous_les_boutons = [
		$btnExpert, $btnGenie, $btnVeteran, $btnSocial, # Boutons personnages
		$btnAnnuler, $btnValider # Boutons menu
	]
	# On leur donne le curseur
	for b in tous_les_boutons:
		if b: b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

func nvLbl() -> void:
	$lblExpert.visible = false
	$lblGenie.visible = false
	$lblVeteran.visible = false
	$lblSocial.visible = false
	$btnValider.visible = true # On affiche Valider seulement quand un choix est fait

func _on_btn_expert_pressed() -> void:
	nvLbl()
	$lblExpert.visible = true
	perso_temp = "Expert" # On note le choix

func _on_btn_genie_pressed() -> void:
	nvLbl()
	$lblGenie.visible = true
	perso_temp = "Genie"

func _on_btn_veteran_pressed() -> void:
	nvLbl()
	$lblVeteran.visible = true
	perso_temp = "Veteran"

func _on_btn_social_pressed() -> void:
	nvLbl()
	$lblSocial.visible = true
	perso_temp = "Social"

func _on_btn_annuler_pressed() -> void:
	# On retourne à la sélection de la ville
	get_tree().change_scene_to_file("res://Scenes/selection_universite.tscn")

func _on_btn_valider_pressed() -> void:
	if perso_temp != "":
		# C'EST ICI QU'ON SAUVEGARDE LE CHOIX DANS LE FICHIER GLOBAL
		PlayerStats.personnage_choisi = perso_temp
		print("Personnage choisi : ", PlayerStats.personnage_choisi)
		
		# On lance la vraie partie
		get_tree().change_scene_to_file("res://Scenes/ScenePrincipale.tscn")
