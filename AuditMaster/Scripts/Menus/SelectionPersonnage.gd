extends Control
class_name EcranChoixPersonnage

## @class EcranChoixPersonnage
## @brief Interface de sélection de la classe du joueur.
## @details Permet de choisir parmi 4 archétypes. Affiche les descriptions dynamiques
## et transmet le choix final au Singleton PlayerStats pour initialiser la partie.

#region --- 1. RÉFÉRENCES UI ---

# --- NAVIGATION ---
@onready var btn_retour: Button = $HBoxBoutonsValidations/btnRetour
@onready var btn_valider: Button = $HBoxBoutonsValidations/btnValider

# --- PERSONNAGES (Boutons individuels) ---
@onready var btn_expert: Button = $VBoxExpert/BtnExpert
@onready var btn_genie: Button = $VBoxGenie/BtnGenie
@onready var btn_veteran: Button = $VBoxVeteran/BtnVeteran
@onready var btn_sociable: Button = $VBoxSociable/BtnSociable

# --- PANEL DESCRIPTION ---
@onready var panel_desc: Panel = $PanelDescription
@onready var lbl_titre: Label = $PanelDescription/LblTitre
@onready var lbl_texte: Label = $PanelDescription/LblDescription
#endregion

#region --- 2. DONNÉES & ÉTAT ---

## @var profils_persos
## @brief Base de données locale des archétypes.
## @details Les clés (Expert, Genie...) doivent correspondre aux IDs attendus par [PlayerStats].
var profils_persos = {
	"Expert": {
		"titre": "L'ANALYSTE RIGOUREUX",
		"desc": "Devise : \"La confiance n'exclut pas le contrôle.\"\n\nObsédé par la conformité. Il manque de souplesse, mais sa maîtrise des règlements est une arme absolue pour réussir les audits complexes.\n\nBonus : +5 Compétence, 3 Vies."
	},
	"Genie": {
		"titre": "L'INNOVATEUR VISIONNAIRE",
		"desc": "Devise : \"J'ai déjà une longueur d'avance.\"\n\nIl déteste la paperasse, mais possède un don unique : **il repère immédiatement le 'bon' pôle à auditer.** Il sait toujours où aller pour optimiser le parcours.\n\nBonus : +8 Compétence. (Fragile : 2 Vies)"
	},
	"Social": {
		"titre": "LE MÉDIATEUR",
		"desc": "Devise : \"L'humain avant la procédure.\"\n\nSon intelligence émotionnelle lui ouvre toutes les portes. Il sait obtenir la coopération des services sans jamais braquer le personnel.\n\nBonus : +5 Crédibilité, 3 Vies."
	},
	"Veteran": {
		"titre": "L'AUDITEUR SENIOR",
		"desc": "Devise : \"L'expérience est la seule certitude.\"\n\nIl a connu toutes les crises. Sa résilience légendaire lui permet d'encaisser une charge de travail énorme sans céder au stress.\n\nBonus : +3 partout et 5 Vies (Résistant)."
	}
}

## @var choix_temporaire
## @brief Mémoire tampon de l'ID sélectionné (avant validation).
var choix_temporaire: String = ""

## @var tween_desc
## @brief Référence au Tween d'animation pour pouvoir l'interrompre si besoin.
var tween_desc: Tween
#endregion

#region --- 3. INITIALISATION ---

## @brief Initialise l'écran de sélection.
## @details Reset des stats, configuration des boutons et masquage des éléments de validation.
## @return void
func _ready() -> void:
	# Etat initial : On cache les éléments de validation
	btn_valider.visible = false
	btn_valider.modulate.a = 0
	panel_desc.visible = false
	panel_desc.scale = Vector2.ZERO
	
	# Remise à 0 des stats des personnages pour partir propre
	PlayerStats.reset_stats()
	
	# Liste manuelle des boutons pour itérer dessus proprement
	var liste_boutons = [btn_expert, btn_genie, btn_sociable, btn_veteran]
	
	for btn in liste_boutons:
		_setup_bouton(btn)
	
	# Connexions Navigation
	btn_valider.pressed.connect(_on_btn_valider_pressed)
	btn_retour.pressed.connect(_on_btn_retour_pressed)

## @brief Configure un bouton de personnage.
## @details Parse le nom du nœud pour extraire l'ID, connecte les signaux et configure les animations.
## @param bouton (Button) Le bouton à configurer.
## @return void
func _setup_bouton(bouton: Button) -> void:
	if not bouton: return
	
	bouton.pivot_offset = bouton.size / 2
	bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	
	# Parsing : On enlève "Btn" pour récupérer le nom (Ex: "BtnExpert" -> "Expert")
	var id_perso = bouton.name.replace("Btn", "")
	
	# Mapping spécial : Correction de nom pour cohérence avec le Singleton
	if id_perso == "Sociable":
		id_perso = "Social"
	
	# Connexions du signal de sélection avec passage de paramètre (bind)
	if not bouton.pressed.is_connected(_on_perso_click):
		bouton.pressed.connect(_on_perso_click.bind(id_perso))
	
	# Connexions des animations de survol
	bouton.mouse_entered.connect(_animer_bouton.bind(bouton, 1.15))
	bouton.mouse_exited.connect(_animer_bouton.bind(bouton, 1.0))
#endregion

#region --- 4. LOGIQUE DE SÉLECTION ---

## @brief Callback : Clic sur un avatar.
## @details Met à jour le texte descriptif et affiche le bouton de validation.
## @param perso_id (String) L'ID du personnage (ex: "Expert").
## @return void
func _on_perso_click(perso_id: String) -> void:
	$SongClick.play()
	choix_temporaire = perso_id
	
	# Mise à jour du texte depuis le dictionnaire
	if profils_persos.has(perso_id):
		lbl_titre.text = profils_persos[perso_id]["titre"]
		lbl_texte.text = profils_persos[perso_id]["desc"]
	
	_afficher_description()
	
	# Apparition fluide du bouton valider si ce n'est pas déjà fait
	if not btn_valider.visible:
		btn_valider.visible = true
		var t = create_tween()
		t.tween_property(btn_valider, "modulate:a", 1.0, 0.3)

## @brief Affiche le panneau de description avec une animation "Pop".
## @return void
func _afficher_description() -> void:
	if tween_desc: tween_desc.kill()
	panel_desc.visible = true
	panel_desc.pivot_offset = panel_desc.size / 2
	
	tween_desc = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	panel_desc.scale = Vector2(0.8, 0.8)
	tween_desc.tween_property(panel_desc, "scale", Vector2.ONE, 0.4)

## @brief Animation générique de survol pour les avatars.
func _animer_bouton(btn: Control, echelle: float) -> void:
	var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	t.tween_property(btn, "scale", Vector2(echelle, echelle), 0.4)
#endregion

#region --- 5. VALIDATION & NAVIGATION ---

## @brief Valide le choix définitif du personnage.
## @details Enregistre les stats dans PlayerStats, applique les bonus et charge la scène de jeu.
## @return void
func _on_btn_valider_pressed() -> void:
	$SongClick.play()
	await get_tree().create_timer(0.1).timeout
	if choix_temporaire != "":
		if PlayerStats:
			# 1. Enregistrement de l'ID (ex: "Expert")
			PlayerStats.personnage_choisi = choix_temporaire
			# 2. Application des bonus IMMÉDIATE (PV, Compétence, Crédibilité)
			PlayerStats.appliquer_bonus_demarrage()
			print("Personnage validé : ", PlayerStats.personnage_choisi)
		
		# Anim Sortie : On fait disparaître les avatars proprement
		var t = create_tween()
		t.set_parallel(true)
		if btn_expert: t.tween_property(btn_expert, "modulate:a", 0.0, 0.2)
		if btn_genie: t.tween_property(btn_genie, "modulate:a", 0.0, 0.2)
		if btn_sociable: t.tween_property(btn_sociable, "modulate:a", 0.0, 0.2)
		if btn_veteran: t.tween_property(btn_veteran, "modulate:a", 0.0, 0.2)
		
		await t.finished
		get_tree().change_scene_to_file("res://Scenes/Jeu/ScenePrincipale.tscn")

## @brief Callback : Retour à l'écran précédent.
func _on_btn_retour_pressed() -> void:
	$SongClick.play()
	get_tree().change_scene_to_file("res://Scenes/Menus/SelectionUniversite.tscn")
#endregion
