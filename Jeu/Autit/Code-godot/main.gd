# Ce script est attaché au nœud racine de la scène principale.
extends Node2D

# Cette ligne est une variable pour "attraper" ton nœud QCM_Popup.
# C'est comme prendre un raccourci vers lui pour pouvoir lui parler facilement.
# ATTENTION : Le nom "$QCM_Popup" doit être EXACTEMENT le même que le nom
# du nœud que tu as glissé dans ta scène. Si tu l'as renommé, change-le ici.
@onready var qcm_popup = $QCM_Popup


# La fonction _ready() est appelée une seule fois, au tout début du jeu.
# C'est le moment idéal pour faire toutes les préparations et connexions.
# Remplace ton ancienne func _ready() par celle-ci
func _ready():
	print("--- DÉBUT DU DIAGNOSTIC DÉTAILLÉ ---")
	
	# On vérifie chaque bouton
	if get_node_or_null("Button1"):
		print("INFO: Button1 TROUVÉ.")
		$Button1.pressed.connect(_on_bouton_graphe_pressed.bind(1))
	else:
		print("ERREUR: Button1 INTROUVABLE !")

	if get_node_or_null("Button2"):
		print("INFO: Button2 TROUVÉ.")
		$Button2.pressed.connect(_on_bouton_graphe_pressed.bind(2))
	else:
		print("ERREUR: Button2 INTROUVABLE !")

	if get_node_or_null("Button3"):
		print("INFO: Button3 TROUVÉ.")
		$Button3.pressed.connect(_on_bouton_graphe_pressed.bind(3))
	else:
		print("ERREUR: Button3 INTROUVABLE !")

	if get_node_or_null("Button4"):
		print("INFO: Button4 TROUVÉ.")
		$Button4.pressed.connect(_on_bouton_graphe_pressed.bind(4))
	else:
		print("ERREUR: Button4 INTROUVABLE !")

	if get_node_or_null("Button5"):
		print("INFO: Button5 TROUVÉ.")
		$Button5.pressed.connect(_on_bouton_graphe_pressed.bind(5))
	else:
		print("ERREUR: Button5 INTROUVABLE !")

	if get_node_or_null("Button6"):
		print("INFO: Button6 TROUVÉ.")
		$Button6.pressed.connect(_on_bouton_graphe_pressed.bind(6))
	else:
		print("ERREUR: Button6 INTROUVABLE !")
	
	# On vérifie le pop-up aussi
	if get_node_or_null("QCM_Popup"):
		print("INFO: QCM_Popup TROUVÉ.")
		$QCM_Popup.reponse_choisie.connect(_on_qcm_reponse_choisie)
	else:
		print("ERREUR: QCM_Popup INTROUVABLE !")

	print("--- FIN DU DIAGNOSTIC ---")


# Cette fonction s'active quand on clique sur N'IMPORTE QUEL bouton du graphe.
# Elle reçoit en paramètre le numéro du bouton qu'on a "bind" juste au-dessus.
func _on_bouton_graphe_pressed(numero_bouton):
	print("Clic détecté sur le bouton numéro :", numero_bouton) # <-- ESPION 2
	# ... (le reste de ta fonction) ...
	var question = ""
	var reponses = []

	# Le "match" est une façon propre de faire un "si/sinon" pour plusieurs cas.
	# En fonction du numéro du bouton, on prépare une question et des réponses différentes.
	match numero_bouton:
		1:
			question = "Quelle est la capitale de la France ?"
			reponses = ["Berlin", "Paris", "Rome"]
		2:
			question = "Quel est le framework de cet éditeur ?"
			reponses = ["Unity", "Unreal Engine", "Godot"]
		3:
			question = "Combien de côtés a un triangle ?"
			reponses = ["3", "4", "5"]
		# Tu peux ajouter les autres cas pour tes boutons 4, 5, 6 ici.
		# case 4:
		#	  question = "Ta question pour le bouton 4"
		#	  reponses = ["Réponse A", "Réponse B", "Réponse C"]
	
	# Une fois la question et les réponses prêtes, on donne l'ordre au pop-up de s'afficher.
	# On appelle sa fonction "afficher_question" et on lui passe nos variables.
	if not question.is_empty():
		qcm_popup.afficher_question(question, reponses)


# Cette fonction s'active UNIQUEMENT quand le pop-up a envoyé le signal "reponse_choisie".
# Elle reçoit en paramètre la réponse que le joueur a cliquée.
func _on_qcm_reponse_choisie(reponse):
	# On affiche la réponse dans la console pour vérifier que ça marche.
	print("Le joueur a choisi la réponse : ", reponse)
	
	# C'est ICI que tu mets la logique de ton jeu.
	# Par exemple, vérifier si la réponse est correcte, augmenter un score, etc.
	if reponse == "Paris" or reponse == "Godot" or reponse == "3":
		print("Bonne réponse !")
	else:
		print("Mauvaise réponse !")


func _on_button_1_button_down() -> void:
	get_tree().change_scene_to_file("res://qcm_popup.tscn") 
