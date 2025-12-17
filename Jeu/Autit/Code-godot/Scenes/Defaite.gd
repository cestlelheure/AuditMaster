extends Control
class_name EcranDefaite

## Écran de Défaite (Game Over).
##
## Ce script gère l'affichage de l'écran de fin lorsque le joueur a perdu.
## Il a deux rôles principaux :
## 1. Afficher la [b]cause spécifique[/b] de la défaite (stockée dans PlayerStats).
## 2. Permettre au joueur de réinitialiser la partie et de retourner au menu.

#region --- RÉFÉRENCES UI ---

## Label qui affiche le message contextuel de défaite.
## Exemple : "Vos PV sont à 0" ou "Plus d'actions possibles".
@onready var lbl_message = $VBoxContainer/LblMessage

## Bouton pour retourner à l'écran d'accueil.
@onready var mon_bouton = $VBoxContainer/BtnRetourAcceuil
#endregion

#region --- INITIALISATION ---

## Initialisation de la scène.
## Connecte le bouton et récupère le message de défaite depuis le Singleton.
func _ready():
	# Connexion manuelle du signal (sécurité si ce n'est pas fait dans l'éditeur)
	if not mon_bouton.pressed.is_connected(_on_button_pressed):
		mon_bouton.pressed.connect(_on_button_pressed)

	# Mise à jour de l'affichage
	if lbl_message:
		# On récupère le texte "Cause de la mort" stocké dans PlayerStats avant le changement de scène
		lbl_message.text = PlayerStats.message_defaite
#endregion

#region --- NAVIGATION & RESET ---

## Fonction appelée lors du clic sur le bouton "Retour Accueil".
## Nettoie les données de la partie précédente et charge le menu principal.
func _on_button_pressed() -> void:
	# Réinitialisation complète des stats (Vie, Compétence, Crédibilité)
	PlayerStats.reset_stats()
	
	# Optionnel : On vide le message pour faire propre pour la prochaine fois
	PlayerStats.message_defaite = ""
	
	# Retour au menu principal
	get_tree().change_scene_to_file("res://Scenes/EcranAccueil.tscn")
#endregion
