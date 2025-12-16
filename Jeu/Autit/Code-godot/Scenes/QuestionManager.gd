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
	"rennes": "res://Scenes/Questions_Villes/DataRennes.gd",
	"bordeaux": "res://Scenes/Questions_Villes/DataBordeaux.gd",
	"strasbourg": "res://Scenes/Questions_Villes/DataStrasbourg.gd",
	"paris": "res://Scenes/Questions_Villes/DataParis.gd",
	"marseille": "res://Scenes/Questions_Villes/DataMarseille.gd"
}
#endregion

#region --- 2. CHARGEMENT OPTIMISÉ (LRU CACHE) ---
func charger_ville(nom_ville: String):
	ville_choisie = nom_ville
	# On enlève la ville actuelle de l'affichage sans la supprimer
	if current_data_source:
		remove_child(current_data_source)
	# Si la ville est déjà en mémoire (cache), on la reprend direct, c'est plus rapide
	if cache_villes_chargees.has(nom_ville):
		print("Chargement depuis le cache : ", nom_ville)
		current_data_source = cache_villes_chargees[nom_ville]
		add_child(current_data_source)
		# On la déplace à la fin de la liste pour dire qu'on vient de s'en servir
		historique_utilisation.erase(nom_ville)
		historique_utilisation.append(nom_ville)
	# Sinon, on doit aller chercher le fichier sur le disque
	elif chemins_villes.has(nom_ville):
		print("Chargement disque : ", nom_ville)
		# Si on a atteint la limite de mémoire, on supprime la ville la plus ancienne (la première de la liste)
		if cache_villes_chargees.size() >= CACHE_MAX_SIZE:
			var vieille_ville = historique_utilisation.pop_front() 
			if cache_villes_chargees.has(vieille_ville):
				cache_villes_chargees[vieille_ville].queue_free() # Là on libère vraiment la mémoire
				cache_villes_chargees.erase(vieille_ville)
				print("Suppression du cache : ", vieille_ville)
		# On crée la nouvelle ville
		var DataScript = load(chemins_villes[nom_ville])
		var nouvelle_instance = DataScript.new()
		# On l'ajoute au cache et on note qu'elle est utilisée
		cache_villes_chargees[nom_ville] = nouvelle_instance
		historique_utilisation.append(nom_ville)
		current_data_source = nouvelle_instance
		add_child(current_data_source)
		# On réinitialise le tirage au sort des questions
		sacs_de_questions.clear()
	else:
		print("Erreur : Ville introuvable -> ", nom_ville)
#endregion

#region --- 3. ACCESSEURS DE DONNÉES ---
func get_city_data():
	# Petite sécurité : on vérifie si une ville est bien chargée et si elle contient la variable "data"
	if current_data_source == null or not "data" in current_data_source:
		return null
	# Tout est bon, on renvoie les infos globales de la ville (malus, configuration, etc.)
	return current_data_source.data

func get_building_data(building_id: String):
	# On récupère d'abord les infos globales de la ville courante
	var city_data = get_city_data()
	# Sécurité de base : si pas de ville chargée ou pas de liste de bâtiments, on arrête là
	if city_data == null or not city_data.has("batiments"): return null
	# On vérifie si l'ID demandé existe bien dans la configuration de cette ville
	if not city_data["batiments"].has(building_id): return null
	# C'est bon, on renvoie les stats et questions spécifiques de ce bâtiment
	return city_data["batiments"][building_id]
#endregion

#region --- 4. LOGIQUE QCM (SHUFFLE BAG) ---
func get_random_question(building_id: String):
	# On récupère les données du bâtiment pour avoir la liste des questions possibles
	var b_data = get_building_data(building_id)
	# Si y a pas de données ou pas de questions configurées, on peut rien faire
	if b_data == null: return null
	if not b_data.has("questions") or b_data["questions"].is_empty():
		return null
	# Système de "Shuffle Bag" (pioche sans remise) : Si on n'a jamais pioché ou si le sac est vide...
	if not sacs_de_questions.has(building_id) or sacs_de_questions[building_id].is_empty():
		# ...on remplit le sac avec une copie des questions et on mélange tout
		sacs_de_questions[building_id] = b_data["questions"].duplicate()
		sacs_de_questions[building_id].shuffle()
	# On tire la dernière question de la liste mélangée (pop_back est rapide et efficace)
	var q = sacs_de_questions[building_id].pop_back()
	# On mélange aussi l'ordre des réponses pour que "A" ne soit pas toujours la bonne réponse
	if q.has("reponses") and q["reponses"] is Array:
		q["reponses"].shuffle()
	return q
#endregion
