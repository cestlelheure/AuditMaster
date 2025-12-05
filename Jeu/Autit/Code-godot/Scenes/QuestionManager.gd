# QuestionManager.gd
extends Node

#region --- 1. VARIABLES & CONFIGURATION ---
# Variable pour stocker le script de données actif
var current_data_source = null
var ville_choisie = ""

# Dictionnaire des chemins vers les fichiers de données
var chemins_villes = {
	"toulouse": "res://Scenes/Questions_Villes/DataToulouse.gd",
	"bordeaux": "res://Scenes/Questions_Villes/DataBordeaux.gd",
	"strasbourg": "res://Scenes/Questions_Villes/DataStrasbourg.gd",
	"paris": "res://Scenes/Questions_Villes/DataParis.gd",
	"marseille": "res://Scenes/Questions_Villes/DataMarseille.gd"
}
#endregion

#region --- 2. CHARGEMENT DES VILLES ---
# Fonction appelée par l'écran de sélection pour initialiser la ville
func charger_ville(nom_ville: String):
	ville_choisie = nom_ville
	if chemins_villes.has(nom_ville):
		var DataScript = load(chemins_villes[nom_ville])
		if current_data_source:
			current_data_source.queue_free()
		current_data_source = DataScript.new()
		add_child(current_data_source)
		print("Données chargées avec succès pour : ", nom_ville)
	else:
		print("ERREUR CRITIQUE : Fichier introuvable pour la ville : ", nom_ville)
#endregion

#region --- 3. ACCESSEURS DE DONNÉES (GETTERS) ---
# Récupère la structure globale de la ville
func get_city_data():
	# SÉCURITÉ 1 : Est-ce qu'un fichier est chargé ?
	if current_data_source == null:
		print("ERREUR : Aucune ville n'a été chargée !")
		return null
	# SÉCURITÉ 2 : Est-ce que le fichier a bien une variable 'data' ?
	if not "data" in current_data_source:
		print("ERREUR : Le fichier de ville n'a pas de variable 'data'.")
		return null
		
	return current_data_source.data

# Récupère les données spécifiques d'un bâtiment
func get_building_data(building_id: String):
	var city_data = get_city_data()
	
	# SÉCURITÉ 3 : Si pas de données ville, on arrête tout de suite
	if city_data == null:
		return null

	# SÉCURITÉ 4 : Vérifier si la clé "batiments" existe
	if not city_data.has("batiments"):
		print("ERREUR : Les données de la ville n'ont pas de section 'batiments'.")
		return null
		
	# SÉCURITÉ 5 : Vérifier si le bâtiment demandé existe
	if not city_data["batiments"].has(building_id):
		print("ERREUR : Bâtiment introuvable : ", building_id)
		return null

	return city_data["batiments"][building_id]
#endregion

#region --- 4. LOGIQUE QCM ---
# Pioche une question aléatoire et mélange les réponses
func get_random_question(building_id: String):
	var b_data = get_building_data(building_id)
	
	# SÉCURITÉ 6 : Vérifier qu'on a bien récupéré les données du bâtiment
	if b_data == null:
		return null
		
	# SÉCURITÉ 7 : Vérifier qu'il y a des questions dedans
	if not b_data.has("questions") or b_data["questions"].is_empty():
		print("ERREUR : Pas de questions pour ce bâtiment.")
		return null
		
	# On pioche une question au hasard
	var q = b_data["questions"].pick_random()
	
	# SÉCURITÉ 8 : Vérifier la structure de la question avant de mélanger
	if q.has("reponses") and q["reponses"] is Array:
		q["reponses"].shuffle()
	else:
		print("ERREUR : La question est mal formée (pas de réponses).")
			
	return q
#endregion
