extends Node
class_name ControleurVille

## Contrôleur de la Ville et des Interactions.
##
## Ce script gère la logique "métier" de la phase d'exploration :
## 1. Il relie les boutons de l'interface aux données JSON (via [member building_map]).
## 2. Il vérifie les conditions d'accès (Stats suffisantes ?).
## 3. Il gère le déroulement du QCM (Affichage question -> Validation réponse).
## 4. Il met à jour l'interface via le pattern Observer (Signaux).

#region --- RÉFÉRENCES INTERFACE ---

@export_group("Interface Globale")
## Le nœud racine de l'interface (ScenePrincipale) pour appeler les fonctions d'ouverture/fermeture.
@export var scene_ui: Control
@export var lbl_competence: Label
@export var lbl_credibilite: Label
@export var progress_bar: ProgressBar
@export var conteneur_boutons_ville: Control
## Le popup utilisé pour afficher les erreurs ou les messages "Accès refusé".
@export var echec_popup: PanelContainer

@export_group("Interface QCM")
@export var lbl_titre_audit: Label
@export var lbl_question: Label
## Liste des 4 boutons de réponse.
@export var boutons_reponse: Array[Button] 
#endregion

#region --- DONNÉES & ÉTAT ---

## Table de correspondance (Mapping).
## Associe le [b]Nom du bouton[/b] (Scène) à l'[b]ID du bâtiment[/b] (JSON).
## Exemple : "Button1" -> "salle_de_sport"
var building_map = {
	"Button1": "salle_de_sport",
	"Button2": "logement_crous",
	"Button3": "resto_u",
	"Button4": "batiment_informatique",
	"Button5": "bibliotheque",
	"Button6": "infirmerie",
	"Button7": "service_admin",
	"Button8": "orientation"
}

## Mémoire tampon : ID du bâtiment en cours d'audit.
## Permet de savoir quel bâtiment valider une fois que le joueur a répondu.
var nom_audit_en_cours: String = ""

## Données de la question active (Question, Réponses, Solution).
var current_qcm_data = null

## Cache d'optimisation (Dictionnaire).
## Permet d'accéder aux boutons instantanément (O(1)) sans faire de [method Node.get_node] à chaque clic.
var boutons_cache = {}
#endregion

#region --- INITIALISATION ---

func _ready() -> void:
	# On lance la partie avec les bonus liés au personnage choisi (Singleton)
	PlayerStats.appliquer_bonus_demarrage()
	
	# Observer Pattern : L'interface écoute les changements de stats pour se mettre à jour toute seule
	PlayerStats.stats_updated.connect(_update_labels)
	PlayerStats.audit_reussi.connect(_update_barre)
	
	# Initialisation des bâtiments : On boucle sur les boutons pour les connecter et créer un index rapide
	boutons_cache.clear()
	for bouton in conteneur_boutons_ville.get_children():
		if bouton is BaseButton:
			# On connecte le clic s'il ne l'est pas déjà
			if not bouton.pressed.is_connected(_on_batiment_click):
				bouton.pressed.connect(_on_batiment_click.bind(bouton))
			
			# Optimisation Cache : On associe l'ID du bâtiment au vrai bouton 
			var nom_btn = bouton.name
			if building_map.has(nom_btn):
				var id_batiment = building_map[nom_btn]
				boutons_cache[id_batiment] = bouton
	
	# On connecte les boutons de réponse du QCM à la fonction de vérification
	for btn in boutons_reponse:
		if not btn.pressed.is_connected(_on_reponse_click):
			btn.pressed.connect(_on_reponse_click.bind(btn))
	
	# Premier affichage : on synchronise les textes et la barre avec les valeurs actuelles
	_update_labels(PlayerStats.competence, PlayerStats.credibilite)
	_update_barre()
	_colorier_boutons()
	
	# Persistance : Si le joueur revient sur cette ville, on grise direct ce qu'il a déjà validé
	for id_batiment in building_map.values():
		if PlayerStats.a_deja_reussi(id_batiment):
			_griser_bouton(id_batiment)
#endregion

#region --- LOGIQUE DE JEU (GAMEPLAY) ---

## Gestion du clic sur un bâtiment (Gatekeeper).
## Vérifie si le joueur a le droit d'entrer (Stats suffisantes & Pas encore validé).
##
## [param bouton]: Le bouton physique sur lequel le joueur a cliqué.
func _on_batiment_click(bouton: BaseButton) -> void:
	# On récupère l'ID logique du bâtiment grâce au nom du bouton dans la map
	var id_batiment = building_map.get(bouton.name)
	if id_batiment == null: return
	
	# Premier check : si le joueur a déjà réussi cet audit, on l'arrête tout de suite
	if PlayerStats.a_deja_reussi(id_batiment):
		if echec_popup: echec_popup.afficher("Déjà audité avec succès !")
		return
	
	# Deuxième check : on vérifie si le joueur a les stats nécessaires pour tenter l'audit
	var data = QuestionManager.get_building_data(id_batiment)
	
	if PlayerStats.competence >= data.requis.competence and PlayerStats.credibilite >= data.requis.credibilite:
		# SUCCÈS : On stocke l'ID en cours, on prépare la question et on ouvre la fenêtre QCM
		nom_audit_en_cours = id_batiment
		_preparer_qcm(id_batiment)
		if scene_ui.has_method("open_qcm"):
			scene_ui.open_qcm("Audit : " + id_batiment.capitalize())
	else:
		# ÉCHEC : Pas le niveau
		var msg = "Niveau insuffisant !\nRequis : Comp %d | Créd %d" % [data.requis.competence, data.requis.credibilite]
		if echec_popup: echec_popup.afficher(msg)
		
		# UX : On désactive le bouton 2 secondes pour éviter le spam clic de frustration
		bouton.disabled = true
		await get_tree().create_timer(2.0).timeout
		bouton.disabled = false

## Prépare les données et l'affichage du QCM.
## Récupère une question aléatoire via le [QuestionManager].
func _preparer_qcm(id_batiment):
	# On demande au Manager une question aléatoire liée à ce bâtiment spécifique
	current_qcm_data = QuestionManager.get_random_question(id_batiment)
	
	# Si on a bien récupéré une question (pas d'erreur de config), on lance l'affichage
	if current_qcm_data:
		# On met à jour le texte de la question dans l'interface
		lbl_question.text = current_qcm_data.question
		
		# On boucle sur nos boutons physiques pour assigner les réponses
		var reponses = current_qcm_data.reponses
		for i in range(boutons_reponse.size()):
			if i < reponses.size():
				boutons_reponse[i].text = reponses[i]
				boutons_reponse[i].visible = true
			else:
				# Si la question a 3 réponses mais qu'on a 4 boutons, on cache le dernier
				boutons_reponse[i].visible = false

## Traitement de la réponse du joueur.
## Compare la réponse choisie avec la solution et applique les gains/malus.
func _on_reponse_click(bouton: Button) -> void:
	var texte = bouton.text
	var data_batiment = QuestionManager.get_building_data(nom_audit_en_cours)
	
	# On ferme proprement le QCM visuellement avant de traiter le résultat
	if scene_ui.has_method("reset_affichage"):
		scene_ui.reset_affichage()
	
	# Moment de vérité : comparaison de string
	if texte == current_qcm_data.correcte:
		# --- BONNE RÉPONSE ---
		print("Bonne réponse !")
		var recompense = data_batiment.recompense
		
		# On donne les stats, on valide l'audit dans le Singleton et on grise le bouton
		PlayerStats.modifier_stats(recompense.competence, recompense.credibilite)
		PlayerStats.completer_audit(nom_audit_en_cours)
		_griser_bouton(nom_audit_en_cours)
	else:
		# --- MAUVAISE RÉPONSE ---
		print("Raté !")
		var ville_data = QuestionManager.get_city_data()
		var malus = ville_data.penalite_qcm
		
		# On applique le malus et on affiche la popup pédagogique
		PlayerStats.modifier_stats(malus, malus)
		if echec_popup:
			echec_popup.afficher("Fausse Reponse !\n\n" + current_qcm_data.explication)
#endregion

#region --- MISES À JOUR VISUELLES ---

## Met à jour les textes des compteurs de stats.
func _update_labels(comp, cred):
	# Sécurité au cas où les labels ne sont pas prêts
	if lbl_competence: lbl_competence.text = "Compétence : " + str(comp)
	if lbl_credibilite: lbl_credibilite.text = "Crédibilité : " + str(cred)

## Met à jour la barre de progression globale de la ville.
## Déclenche la victoire si la barre atteint 100%.
func _update_barre():
	if progress_bar:
		# On ajuste la barre selon le nombre total de bâtiments de la ville
		progress_bar.max_value = building_map.size()
		progress_bar.value = PlayerStats.audits_reussis.size()
		
		# Si la barre est pleine, petite pause d'une seconde pour le feeling avant la victoire
		if progress_bar.value >= progress_bar.max_value:
			await get_tree().create_timer(1.0).timeout
			get_tree().change_scene_to_file("res://Scenes/Victoire.tscn")

## Désactive visuellement un bouton une fois l'audit réussi.
func _griser_bouton(id_batiment):
	# Optimisation : On chope le bouton direct dans le cache
	if boutons_cache.has(id_batiment):
		var btn = boutons_cache[id_batiment]
		# On l'assombrit pour montrer qu'il est "fini" et on bloque le clic
		btn.modulate = Color(0.5, 0.5, 0.5)
		btn.disabled = true
	else:
		print("Erreur : Bouton introuvable dans le cache pour ", id_batiment)

func _colorier_boutons():
	# Placeholder : à remplir si je veux remettre le système de bordures colorées plus tard
	pass
#endregion
