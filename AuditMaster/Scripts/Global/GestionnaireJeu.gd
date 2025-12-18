extends Node
class_name ControleurVille

# --- CONTROLEUR DE LA VILLE (BUSINESS LOGIC) ---
# Ce script agit comme le "Cerveau" de la phase d'exploration.
# ARCHITECTURE : Il fait le pont entre la Vue (l'interface graphique) et le Modèle (PlayerStats/QuestionManager).
#
# RESPONSABILITÉS :
# 1. Mapping : Relie les boutons physiques aux IDs logiques des données JSON.
# 2. Gatekeeper : Vérifie si le joueur a les stats pour entrer (Compétence/Crédibilité).
# 3. Game Flow : Gère l'apparition du QCM et la validation de la réponse.
# 4. Feedback : Met à jour l'UI via le pattern Observer.

#region --- RÉFÉRENCES INTERFACE (DEPENDENCY INJECTION) ---
# On utilise des @export pour lier les nœuds directement dans l'éditeur.
# C'est plus robuste que de faire des get_node("Chemin/Vers/Truc") qui cassent si on déplace un objet.

@export_group("Interface Globale")
@export var scene_ui: Control # Référence vers la racine pour gérer les popups
@export var lbl_competence: Label
@export var lbl_credibilite: Label
@export var progress_bar: ProgressBar
@export var conteneur_boutons_ville: Control
@export var echec_popup: PanelContainer # Feedback visuel en cas d'erreur

@export_group("Interface QCM")
@export var lbl_titre_audit: Label
@export var lbl_question: Label
@export var boutons_reponse: Array[Button] 
#endregion

#region --- DONNÉES & OPTIMISATION ---

# MAPPING UI <-> DATA
# Dictionnaire de correspondance statique.
# Clé : Le nom du bouton dans la scène (Vue).
# Valeur : L'ID unique du bâtiment dans les données (Modèle).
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

# Variable d'état pour savoir quel audit est en cours de traitement.
var nom_audit_en_cours: String = ""

# Stockage temporaire de la question piochée (Question + Réponses + Solution).
var current_qcm_data = null

# OPTIMISATION (CACHE) :
# Dictionnaire "Lookup Table" pour stocker les références directes aux boutons.
# AVANTAGE : Permet d'accéder à un bouton en complexité O(1) (instantané)
# au lieu de parcourir tout l'arbre de scène à chaque fois.
var boutons_cache = {}
#endregion

#region --- INITIALISATION (LIFECYCLE) ---

func _ready() -> void:
	# 1. Setup du joueur
	# On applique les bonus passifs du personnage choisi (Strategy Pattern via le Singleton).
	PlayerStats.appliquer_bonus_demarrage()
	
	# 2. PATTERN OBSERVER (Signaux)
	# On s'abonne aux signaux du Singleton PlayerStats.
	# Dès que les données changent (PV, XP...), l'interface se met à jour automatiquement.
	# Cela découple totalement la logique de jeu de l'affichage.
	PlayerStats.stats_updated.connect(_update_labels)
	PlayerStats.audit_reussi.connect(_update_barre)
	
	# 3. Initialisation et Mise en Cache
	boutons_cache.clear()
	for bouton in conteneur_boutons_ville.get_children():
		if bouton is BaseButton:
			# Connexion dynamique des signaux (évite de le faire à la main dans l'éditeur)
			if not bouton.pressed.is_connected(_on_batiment_click):
				bouton.pressed.connect(_on_batiment_click.bind(bouton))
			
			# Remplissage du cache d'optimisation
			var nom_btn = bouton.name
			if building_map.has(nom_btn):
				var id_batiment = building_map[nom_btn]
				boutons_cache[id_batiment] = bouton
	
	# 4. Setup des boutons de réponse QCM
	for btn in boutons_reponse:
		if not btn.pressed.is_connected(_on_reponse_click):
			btn.pressed.connect(_on_reponse_click.bind(btn))
	
	# 5. Premier rendu (Force update)
	_update_labels(PlayerStats.competence, PlayerStats.credibilite)
	_update_barre()
	
	# 6. Gestion de la persistance (State Management)
	# Si on recharge la scène, on doit griser les bâtiments déjà complétés.
	for id_batiment in building_map.values():
		if PlayerStats.a_deja_reussi(id_batiment):
			_griser_bouton(id_batiment)
#endregion

#region --- LOGIQUE MÉTIER (CORE GAMEPLAY) ---

# FONCTION "GATEKEEPER" (Garde-Barrière)
# C'est ici qu'on filtre les interactions du joueur.
# [param bouton] : Le nœud bouton cliqué.
func _on_batiment_click(bouton: BaseButton) -> void:
	# Récupération de l'ID logique via le mapping
	var id_batiment = building_map.get(bouton.name)
	if id_batiment == null: return # Sécurité
	
	# CHECK 1 : Déjà fait ?
	if PlayerStats.a_deja_reussi(id_batiment):
		if echec_popup: echec_popup.afficher("Déjà audité avec succès !")
		return
	
	# CHECK 2 : Stats suffisantes ?
	# On interroge le Data Manager pour connaître les pré-requis.
	var data = QuestionManager.get_building_data(id_batiment)
	
	if PlayerStats.competence >= data.requis.competence and PlayerStats.credibilite >= data.requis.credibilite:
		# ACCÈS AUTORISÉ -> Transition vers la phase QCM
		nom_audit_en_cours = id_batiment
		_preparer_qcm(id_batiment)
		if scene_ui.has_method("open_qcm"):
			scene_ui.open_qcm("Audit : " + id_batiment.capitalize())
	else:
		# ACCÈS REFUSÉ -> Feedback Utilisateur (UX)
		var msg = "Niveau insuffisant !\nRequis : Comp %d | Créd %d" % [data.requis.competence, data.requis.credibilite]
		if echec_popup: echec_popup.afficher(msg)
		
		# Petit détail UX : On désactive le bouton temporairement pour éviter
		# que le joueur ne clique 50 fois de suite par frustration.
		bouton.disabled = true
		await get_tree().create_timer(2.0).timeout
		bouton.disabled = false

# PRÉPARATION DES DONNÉES
# Fait le lien avec le QuestionManager pour obtenir du contenu.
func _preparer_qcm(id_batiment):
	# Appel au Shuffle Bag du Manager pour avoir une question unique
	current_qcm_data = QuestionManager.get_random_question(id_batiment)
	
	if current_qcm_data:
		# Injection des données dans la Vue
		lbl_question.text = current_qcm_data.question
		
		var reponses = current_qcm_data.reponses
		# Boucle d'affichage dynamique selon le nombre de réponses (3 ou 4)
		for i in range(boutons_reponse.size()):
			if i < reponses.size():
				boutons_reponse[i].text = reponses[i]
				boutons_reponse[i].visible = true
			else:
				boutons_reponse[i].visible = false

# VERIFICATION DE LA RÉPONSE
func _on_reponse_click(bouton: Button) -> void:
	var texte = bouton.text
	var data_batiment = QuestionManager.get_building_data(nom_audit_en_cours)
	
	# Reset de l'interface avant traitement
	if scene_ui.has_method("reset_affichage"):
		scene_ui.reset_affichage()
	
	# Comparaison Logique
	if texte == current_qcm_data.correcte:
		# --- CAS DE VICTOIRE ---
		print("Bonne réponse !")
		var recompense = data_batiment.recompense
		
		# Mise à jour du Modèle (Singleton)
		PlayerStats.modifier_stats(recompense.competence, recompense.credibilite)
		PlayerStats.completer_audit(nom_audit_en_cours)
		
		# Feedback Visuel immédiat
		_griser_bouton(nom_audit_en_cours)
	else:
		# --- CAS D'ÉCHEC ---
		print("Raté !")
		var ville_data = QuestionManager.get_city_data()
		var malus = ville_data.penalite_qcm
		
		# Pénalité et Pédagogie (on explique pourquoi c'est faux)
		PlayerStats.modifier_stats(malus, malus)
		if echec_popup:
			echec_popup.afficher("Fausse Reponse !\n\n" + current_qcm_data.explication)
#endregion

#region --- SYSTÈME DE VISUAL FEEDBACK ---

# Met à jour les labels (Appelé via Signal)
func _update_labels(comp, cred):
	if lbl_competence: lbl_competence.text = "Compétence : " + str(comp)
	if lbl_credibilite: lbl_credibilite.text = "Crédibilité : " + str(cred)

# Gestion de la progression globale
func _update_barre():
	if progress_bar:
		progress_bar.max_value = building_map.size()
		progress_bar.value = PlayerStats.audits_reussis.size()
		
		# Condition de Victoire de la scène
		if progress_bar.value >= progress_bar.max_value:
			# Petite latence (1s) pour laisser le joueur savourer la barre pleine
			await get_tree().create_timer(1.0).timeout
			get_tree().change_scene_to_file("res://Scenes/Victoire.tscn")

# Change l'état visuel d'un bouton terminé
func _griser_bouton(id_batiment):
	# Utilisation du Cache pour l'accès O(1)
	if boutons_cache.has(id_batiment):
		var btn = boutons_cache[id_batiment]
		btn.modulate = Color(0.5, 0.5, 0.5) # Effet "Disabled" visuel
		btn.disabled = true # Blocage physique
	else:
		# Log d'erreur pour le débogage
		print("Erreur : Bouton introuvable dans le cache pour ", id_batiment)

func _colorier_boutons():
	pass
#endregion
