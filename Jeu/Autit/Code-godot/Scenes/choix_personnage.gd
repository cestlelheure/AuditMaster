extends Control
class_name EcranChoixPersonnage

## Écran de Sélection du Personnage.
##
## Ce script gère l'interface de choix de l'avatar.
## Il utilise une mécanique de "Sélection puis Validation" :
## 1. Le joueur clique sur un archétype (Expert, Génie...) -> Cela stocke le choix en mémoire tampon.
## 2. Le joueur clique sur "Valider" -> Cela envoie le choix au Singleton [PlayerStats].

#region --- VARIABLES ---

## Variable tampon (Buffer).
## Stocke l'identifiant du personnage (ex: "Expert") sélectionné par le joueur
## mais pas encore validé définitivement.
var perso_temp: String = ""

## Liste des labels de description.
## Permet d'itérer dessus pour les cacher/afficher facilement sans répéter de code.
@onready var labels_description = [
	$lblExpert, $lblGenie, $lblVeteran, $lblSocial
]
#endregion

#region --- INITIALISATION ---

## Initialisation de l'interface.
## Cache les descriptions, prépare les boutons et définit les curseurs de souris.
func _ready() -> void:
	# On commence par cacher toutes les descriptions de perso pour avoir un écran propre
	for lbl in labels_description:
		lbl.visible = false
	
	$btnAnnuler.visible = true
	# UX : On cache le bouton Valider tant que le joueur n'a pas sélectionné un profil
	$btnValider.visible = false
	
	# Liste de tous les boutons pour appliquer le curseur "Main"
	var tous_les_boutons = [
		$VboxDesHbox/HboxBoutons/BtnExpert, 
		$VboxDesHbox/HboxBoutons/BtnGenie, 
		$VboxDesHbox/HboxBoutons/BtnVeteran,
		$VboxDesHbox/HboxBoutons/BtnSocial,
		$btnAnnuler, 
		$btnValider
	]
	
	# Boucle UX : On met le curseur "Main" sur tous les boutons interactifs
	for b in tous_les_boutons:
		if b: b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
#endregion

#region --- LOGIQUE UI ---

## Fonction utilitaire pour rafraîchir l'affichage lors d'un choix.
## Gère l'exclusion mutuelle (un seul texte visible à la fois).
##
## [param label_a_afficher] : Le nœud Control contenant le texte du perso choisi.
## [param nom_perso] : L'ID string à stocker (ex: "Social").
func _afficher_selection(label_a_afficher: Control, nom_perso: String) -> void:
	# Reset visuel : on cache toutes les descriptions pour éviter les superpositions
	for lbl in labels_description:
		lbl.visible = false
	
	# On affiche uniquement le texte correspondant au perso cliqué
	label_a_afficher.visible = true
	
	# On fait apparaître le bouton Valider maintenant qu'un choix est fait
	$btnValider.visible = true
	
	# On stocke ce choix temporairement en attendant que le joueur confirme
	perso_temp = nom_perso
#endregion

#region --- SIGNAUX (BOUTONS PERSOS) ---

## Sélectionne le profil "Expert" (+Compétence).
func _on_btn_expert_pressed() -> void:
	_afficher_selection($lblExpert, "Expert")

## Sélectionne le profil "Génie" (Fort mais fragile).
func _on_btn_genie_pressed() -> void:
	_afficher_selection($lblGenie, "Genie")

## Sélectionne le profil "Vétéran" (+Vie).
func _on_btn_veteran_pressed() -> void:
	_afficher_selection($lblVeteran, "Veteran")

## Sélectionne le profil "Social" (+Crédibilité).
func _on_btn_social_pressed() -> void:
	_afficher_selection($lblSocial, "Social")
#endregion

#region --- NAVIGATION & VALIDATION ---

## Annule la sélection et retourne au choix de la ville.
func _on_btn_annuler_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/selection_universite.tscn")

## Valide le choix définitif.
## Enregistre le personnage dans [PlayerStats] et lance la partie.
func _on_btn_valider_pressed() -> void:
	# Sécurité : on vérifie que le joueur a bien cliqué sur un avatar avant de valider
	if perso_temp != "":
		# On sauvegarde le choix dans le Singleton (Stats globales)
		PlayerStats.personnage_choisi = perso_temp
		print("Personnage choisi : ", PlayerStats.personnage_choisi)
		
		# C'est tout bon, on charge la scène de jeu principale (la ville)
		get_tree().change_scene_to_file("res://Scenes/ScenePrincipale.tscn")
#endregion
