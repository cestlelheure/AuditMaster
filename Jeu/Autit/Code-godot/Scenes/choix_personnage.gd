extends Control


var perso_temp = ""

# On stocke les labels dans une liste pour les gérer facilement (Optimisation)
@onready var labels_description = [
	$lblExpert, $lblGenie, $lblVeteran, $lblSocial
]

func _ready() -> void:
	for lbl in labels_description:
		lbl.visible = false
	$btnAnnuler.visible = true
	$btnValider.visible = false # on le cache tant qu'on n'a pas choisi
	
	var tous_les_boutons = [
		$btnExpert, $btnGenie, $btnVeteran, $btnSocial,
		$btnAnnuler, $btnValider
	]
	#boucle pour les curseur
	for b in tous_les_boutons:
		if b: b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

# Fonction utilitaire pour nettoyer l'affichage avant de montrer le nouveau choix
func _afficher_selection(label_a_afficher: Control, nom_perso: String) -> void:
	# On cache tous les textes
	for lbl in labels_description:
		lbl.visible = false
	# On affiche celui qu'on veut
	label_a_afficher.visible = true
	# On affiche le bouton valider
	$btnValider.visible = true
	# On sauvegarde le choix temporaire
	perso_temp = nom_perso


func _on_btn_expert_pressed() -> void:
	_afficher_selection($lblExpert, "Expert")

func _on_btn_genie_pressed() -> void:
	_afficher_selection($lblGenie, "Genie")

func _on_btn_veteran_pressed() -> void:
	_afficher_selection($lblVeteran, "Veteran")

func _on_btn_social_pressed() -> void:
	_afficher_selection($lblSocial, "Social")

func _on_btn_annuler_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/selection_universite.tscn")

func _on_btn_valider_pressed() -> void:
	if perso_temp != "":
		# VALIDATION MVC : On met à jour le Modèle (Singleton)
		PlayerStats.personnage_choisi = perso_temp
		print("Personnage choisi : ", PlayerStats.personnage_choisi)
		# On lance le jeu : scene principale
		get_tree().change_scene_to_file("res://Scenes/ScenePrincipale.tscn")
