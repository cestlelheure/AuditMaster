extends Control


# Variable tampon pour stocker le choix du joueur avant qu'il ne clique sur "Valider"
var perso_temp = ""
# On regroupe tous les textes de description dans un tableau pour pouvoir les boucler (cacher/afficher) facilement
@onready var labels_description = [
	$lblExpert, $lblGenie, $lblVeteran, $lblSocial
]

func _ready() -> void:
	# On commence par cacher toutes les descriptions de perso pour avoir un écran propre
	for lbl in labels_description:
		lbl.visible = false
	$btnAnnuler.visible = true
	# UX : On cache le bouton Valider tant que le joueur n'a pas sélectionné un profil
	$btnValider.visible = false 
	var tous_les_boutons = [
		$VboxDesHbox/HboxBoutons/BtnExpert, $VboxDesHbox/HboxBoutons/BtnGenie, $VboxDesHbox/HboxBoutons/BtnVeteran, 
		$VboxDesHbox/HboxBoutons/BtnSocial,
		$btnAnnuler, $btnValider
	]
	# Boucle UX : On met le curseur "Main" sur tous les boutons interactifs pour que ce soit clair
	for b in tous_les_boutons:
		if b: b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

# Fonction utilitaire pour nettoyer l'affichage avant de montrer le nouveau choix
func _afficher_selection(label_a_afficher: Control, nom_perso: String) -> void:
	# Reset visuel : on boucle pour cacher toutes les descriptions existantes pour éviter les superpositions
	for lbl in labels_description:
		lbl.visible = false
	# On affiche uniquement le texte correspondant au perso cliqué
	label_a_afficher.visible = true
	# On fait apparaître le bouton Valider maintenant qu'un choix est fait
	$btnValider.visible = true
	# On stocke ce choix temporairement en attendant que le joueur confirme
	perso_temp = nom_perso


func _on_btn_expert_pressed() -> void:
	# On active le profil "Expert" et on met à jour le visuel via la fonction générique
	_afficher_selection($lblExpert, "Expert")

func _on_btn_genie_pressed() -> void:
	# Idem pour le "Génie", on passe son label et son ID
	_afficher_selection($lblGenie, "Genie")

func _on_btn_veteran_pressed() -> void:
	# Sélection du "Vétéran"
	_afficher_selection($lblVeteran, "Veteran")

func _on_btn_social_pressed() -> void:
	# Sélection du profil "Social"
	_afficher_selection($lblSocial, "Social")

func _on_btn_annuler_pressed() -> void:
	# Retour en arrière : on recharge la scène de sélection de la ville
	get_tree().change_scene_to_file("res://Scenes/selection_universite.tscn")

func _on_btn_valider_pressed() -> void:
	# Sécurité : on vérifie que le joueur a bien cliqué sur un avatar avant de valider
	if perso_temp != "":
		# On sauvegarde le choix dans le Singleton (Stats globales) pour le retrouver en jeu
		PlayerStats.personnage_choisi = perso_temp
		print("Personnage choisi : ", PlayerStats.personnage_choisi)
		# C'est tout bon, on charge la scène de jeu principale (la ville)
		get_tree().change_scene_to_file("res://Scenes/ScenePrincipale.tscn")
