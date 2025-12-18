extends Control
class_name EcranVictoire

## Écran de Victoire (Cinématique & Menu).
##
## Ce script gère la séquence de fin de jeu :
## 1. Joue une vidéo de victoire (Intro).
## 2. Une fois la vidéo finie, affiche le panneau de félicitations et le bouton retour.
##
## Note technique : Utilise une approche défensive ([method get_node_or_null]) 
## pour éviter les crashs si l'architecture de la scène est modifiée.

#region --- 1. RÉFÉRENCES SÉCURISÉES ---

# On utilise get_node_or_null pour ne pas planter si le chemin est faux.
# C'est utile si tu décides de changer le nom des nœuds plus tard.

## Le panneau contenant le texte de félicitations.
@onready var panel_victoire := get_node_or_null("TextureRect/PanelVictoire")

## Le lecteur vidéo (VideoStreamPlayer).
@onready var video_victoire := get_node_or_null("VideoVictoire")

## L'image de fond statique (affichée après la vidéo).
@onready var fond := get_node_or_null("Fond")

## Le logo du jeu.
@onready var logo := get_node_or_null("Logo")
#endregion

#region --- 2. INITIALISATION ---

func _ready() -> void:
	# Au démarrage, on cache les éléments statiques pour laisser place à la vidéo.
	if fond: fond.visible = false
	if logo: logo.visible = false
	# (Note: Assure-toi que la vidéo est en Autoplay dans l'éditeur)
#endregion

#region --- 3. LOGIQUE SÉQUENTIELLE ---

## Fonction appelée automatiquement quand la vidéo se termine (Signal "finished").
## Opère la transition entre "Mode Cinéma" et "Mode Menu".
func _on_video_stream_player_finished() -> void:
	# 1. On cache la vidéo
	if video_victoire:
		video_victoire.visible = false
	else:
		push_warning("EcranVictoire : Le nœud 'video_victoire' est introuvable.")

	# 2. On affiche le fond
	if fond:
		fond.visible = true
	else:
		push_warning("EcranVictoire : Le nœud 'fond' est introuvable.")
		
	# 3. On affiche le logo
	if logo:
		logo.visible = true
	else:
		push_warning("EcranVictoire : Le nœud 'logo' est introuvable.")

	# 4. On affiche le panneau de contrôle (Boutons)
	if panel_victoire:
		panel_victoire.visible = true
	else:
		push_warning("EcranVictoire : Le nœud 'panel_victoire' est introuvable.")
#endregion

#region --- 4. NAVIGATION ---

## Retourne au menu principal pour rejouer.
func _on_btn_retour_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
#endregion
