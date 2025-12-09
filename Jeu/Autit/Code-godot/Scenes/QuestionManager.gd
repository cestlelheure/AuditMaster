extends Node

#region --- 1. VARIABLES & CONFIGURATION ---
var current_data_source = null
var ville_choisie = ""

# OPTIMISATION 1 : Mémoire des questions (Shuffle Bag)
var sacs_de_questions = {} 

# OPTIMISATION 2 : Cache LRU (Mémoire bornée)
const CACHE_MAX_SIZE = 3 
var cache_villes_chargees = {} 
var historique_utilisation = [] 

var chemins_villes = {
	"toulouse": "res://Scenes/Questions_Villes/DataToulouse.gd",
	"bordeaux": "res://Scenes/Questions_Villes/DataBordeaux.gd",
	"strasbourg": "res://Scenes/Questions_Villes/DataStrasbourg.gd",
	"paris": "res://Scenes/Questions_Villes/DataParis.gd",
	"marseille": "res://Scenes/Questions_Villes/DataMarseille.gd"
}
#endregion

#region --- 2. CHARGEMENT OPTIMISÉ (LRU CACHE) ---
func charger_ville(nom_ville: String):
	ville_choisie = nom_ville
	
	# 1. On détache l'ancienne ville de l'arbre (sans la supprimer)
	if current_data_source:
		remove_child(current_data_source)
	
	# 2. CAS A : La ville est DÉJÀ dans le cache
	if cache_villes_chargees.has(nom_ville):
		print("CACHE HIT (LRU) : ", nom_ville)
		current_data_source = cache_villes_chargees[nom_ville]
		add_child(current_data_source)
		
		# Mise à jour de l'historique : On la met à la fin (C'est la plus récente)
		historique_utilisation.erase(nom_ville)
		historique_utilisation.append(nom_ville)
		
	# 3. CAS B : La ville n'est PAS dans le cache (Chargement Disque)
	elif chemins_villes.has(nom_ville):
		print("CACHE MISS - Chargement Disque : ", nom_ville)
		
		# -- ALGORITHME DE NETTOYAGE LRU --
		# Si le cache est plein, on supprime la plus vieille ville
		if cache_villes_chargees.size() >= CACHE_MAX_SIZE:
			var vieille_ville = historique_utilisation.pop_front() # Retire la plus vieille
			if cache_villes_chargees.has(vieille_ville):
				var instance_a_jeter = cache_villes_chargees[vieille_ville]
				instance_a_jeter.queue_free() # Libération mémoire réelle
				cache_villes_chargees.erase(vieille_ville)
				print("NETTOYAGE RAM : Suppression de ", vieille_ville)
		# ---------------------------------
		
		var DataScript = load(chemins_villes[nom_ville])
		var nouvelle_instance = DataScript.new()
		
		# On stocke
		cache_villes_chargees[nom_ville] = nouvelle_instance
		historique_utilisation.append(nom_ville)
		
		current_data_source = nouvelle_instance
		add_child(current_data_source)
		
		# On réinitialise le sac de questions pour une nouvelle ville
		sacs_de_questions.clear()
		
	else:
		print("ERREUR CRITIQUE : Ville inconnue : ", nom_ville)
#endregion

#region --- 3. ACCESSEURS DE DONNÉES ---
func get_city_data():
	if current_data_source == null or not "data" in current_data_source:
		return null
	return current_data_source.data

func get_building_data(building_id: String):
	var city_data = get_city_data()
	if city_data == null or not city_data.has("batiments"): return null
	if not city_data["batiments"].has(building_id): return null
	return city_data["batiments"][building_id]
#endregion

#region --- 4. LOGIQUE QCM (SHUFFLE BAG) ---
func get_random_question(building_id: String):
	var b_data = get_building_data(building_id)
	
	if b_data == null: return null
	if not b_data.has("questions") or b_data["questions"].is_empty():
		return null
	
	# Gestion du sac de pioche
	if not sacs_de_questions.has(building_id) or sacs_de_questions[building_id].is_empty():
		sacs_de_questions[building_id] = b_data["questions"].duplicate()
		sacs_de_questions[building_id].shuffle()
	
	# Tirage optimisé O(1)
	var q = sacs_de_questions[building_id].pop_back()
	
	if q.has("reponses") and q["reponses"] is Array:
		q["reponses"].shuffle()
			
	return q
#endregion
