extends Control

func _ready() -> void: 
	$lblExpert.visible = false
	$lblGenie.visible = false
	$lblVeteran.visible = false
	$lblSocial.visible = false
	$btnAnnuler.visible = false
	$btnValider.visible = false

func nvLbl() -> void:
	$lblExpert.visible = false
	$lblGenie.visible = false
	$lblVeteran.visible = false
	$lblSocial.visible = false
	$btnAnnuler.visible = true
	$btnValider.visible = true

func _on_btn_expert_pressed() -> void:
	nvLbl()
	$lblExpert.visible = true


func _on_btn_genie_pressed() -> void:
	nvLbl()
	$lblGenie.visible = true


func _on_btn_veteran_pressed() -> void:
	nvLbl()
	$lblVeteran.visible = true


func _on_btn_social_pressed() -> void:
	nvLbl()
	$lblSocial.visible = true


func _on_btn_annuler_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/selection_universite.tscn")


func _on_btn_valider_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/ScenePrincipale.tscn")
