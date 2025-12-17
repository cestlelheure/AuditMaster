extends Control

## SÉLECTION DU PERSONNAGE
## Version Finale : IDs avec Majuscules, compatible PlayerStats, Références individuelles.

# --- RÉFÉRENCES NAVIGATION ---
@onready var btn_retour: Button = $HBoxBoutonsValidations/btnRetour
@onready var btn_valider: Button = $HBoxBoutonsValidations/btnValider

# --- RÉFÉRENCES PERSONNAGES (Boutons individuels) ---
@onready var btn_expert: Button = $VBoxExpert/BtnExpert
@onready var btn_genie: Button = $VBoxGenie/BtnGenie
@onready var btn_veteran: Button = $VBoxVeteran/BtnVeteran
@onready var btn_sociable: Button = $VBoxSociable/BtnSociable

# --- PANEL DESCRIPTION ---
@onready var panel_desc: Panel = $PanelDescription
@onready var lbl_titre: Label = $PanelDescription/LblTitre
@onready var lbl_texte: Label = $PanelDescription/LblDescription


# --- DONNÉES ---
# Les clés correspondent aux IDs attendus par PlayerStats
var profils_persos = {
	"Expert": {
		"titre": "L'EXPERT ANALYTIQUE",
		"desc": "Devise : \"Les chiffres ne mentent jamais.\"\n\nMéthodique et pointilleux. Il ne brille pas par son charisme, mais sa rigueur est une arme redoutable.\n\nBonus : +5 Compétence, 3 Vies."
	},
	"Genie": {
		"titre": "LE GÉNIE INFORMATIQUE",
		"desc": "Devise : \"J'ai déjà hacké le système.\"\n\nVisionnaire et ultra-connecté. L'administration l'ennuie, mais sa vitesse d'analyse est inégalée.\n\nBonus : +8 Compétence, mais -2 Crédibilité. (2 Vies)"
	},
	"Social": { # Corrigé directement ici pour correspondre à PlayerStats
		"titre": "LE DIPLOMATE",
		"desc": "Devise : \"On peut s'arranger ?\"\n\nIl obtient des infos confidentielles juste en offrant un café. Il désamorce les conflits.\n\nBonus : +5 Crédibilité, 3 Vies."
	},
	"Veteran": {
		"titre": "LE VÉTÉRAN",
		"desc": "Devise : \"J'en ai vu d'autres.\"\n\nIl connaît toutes les ficelles. Rien ne le surprend, rien ne le stresse.\n\nBonus : +3 partout et 5 Vies (Tank)."
	}
}

var choix_temporaire: String = ""
var tween_desc: Tween

func _ready() -> void:
	# Etat initial
	btn_valider.visible = false
	btn_valider.modulate.a = 0
	panel_desc.visible = false
	panel_desc.scale = Vector2.ZERO 
	
	# Liste manuelle des boutons pour appliquer la logique
	var liste_boutons = [btn_expert, btn_genie, btn_sociable, btn_veteran]
	
	for btn in liste_boutons:
		_setup_bouton(btn)
	
	# Connexions Navigation
	btn_valider.pressed.connect(_on_btn_valider_pressed)
	btn_retour.pressed.connect(_on_btn_retour_pressed)

func _setup_bouton(bouton: Button) -> void:
	if not bouton: return
	
	bouton.pivot_offset = bouton.size / 2
	bouton.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	
	# On enlève "Btn" pour récupérer le nom (Ex: "BtnExpert" -> "Expert")
	var id_perso = bouton.name.replace("Btn", "")
	
	# Mapping spécial : Si le bouton s'appelle "BtnSociable", on force l'ID "Social"
	if id_perso == "Sociable":
		id_perso = "Social"
	
	# Connexions
	if not bouton.pressed.is_connected(_on_perso_click):
		bouton.pressed.connect(_on_perso_click.bind(id_perso))
	
	bouton.mouse_entered.connect(_animer_bouton.bind(bouton, 1.15))
	bouton.mouse_exited.connect(_animer_bouton.bind(bouton, 1.0))

func _on_perso_click(perso_id: String) -> void:
	choix_temporaire = perso_id
	
	# Mise à jour du texte
	if profils_persos.has(perso_id):
		lbl_titre.text = profils_persos[perso_id]["titre"]
		lbl_texte.text = profils_persos[perso_id]["desc"]
	
	_afficher_description()
	
	# Apparition bouton valider
	if not btn_valider.visible:
		btn_valider.visible = true
		var t = create_tween()
		t.tween_property(btn_valider, "modulate:a", 1.0, 0.3)

func _afficher_description() -> void:
	if tween_desc: tween_desc.kill()
	panel_desc.visible = true
	panel_desc.pivot_offset = panel_desc.size / 2
	
	tween_desc = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	panel_desc.scale = Vector2(0.8, 0.8)
	tween_desc.tween_property(panel_desc, "scale", Vector2.ONE, 0.4)

func _animer_bouton(btn: Control, echelle: float) -> void:
	var t = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	t.tween_property(btn, "scale", Vector2(echelle, echelle), 0.4)

func _on_btn_valider_pressed() -> void:
	if choix_temporaire != "":
		if PlayerStats:
			# 1. Enregistrement
			PlayerStats.personnage_choisi = choix_temporaire
			# 2. Application des bonus IMMÉDIATE
			PlayerStats.appliquer_bonus_demarrage()
			print("Personnage validé : ", PlayerStats.personnage_choisi)
		
		# Anim Sortie
		var t = create_tween()
		t.set_parallel(true)
		if btn_expert: t.tween_property(btn_expert, "modulate:a", 0.0, 0.2)
		if btn_genie: t.tween_property(btn_genie, "modulate:a", 0.0, 0.2)
		if btn_sociable: t.tween_property(btn_sociable, "modulate:a", 0.0, 0.2)
		if btn_veteran: t.tween_property(btn_veteran, "modulate:a", 0.0, 0.2)
		
		await t.finished
		get_tree().change_scene_to_file("res://Scenes/ScenePrincipale.tscn")

func _on_btn_retour_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/selection_universite.tscn")
