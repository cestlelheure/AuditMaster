extends Node
#QuestionManager

## GESTIONNAIRE DE DONNÉES (SINGLETON)
##
## C'est le "Cerveau Data" de l'application.
## Rôle : Charger les scripts de villes (.gd) et distribuer les questions.
##
## ARCHITECTURE & OPTIMISATIONS :
## 1. LRU CACHE (Least Recently Used) : On a implémenté un système de cache manuel
##    pour garder en RAM les 3 dernières villes visitées. Cela évite les micro-lags
##    de chargement quand le joueur fait des allers-retours.
## 2. SHUFFLE BAG : Un algorithme de "pioche sans remise" pour l'aléatoire.
##    Garantit qu'une question ne retombe jamais tant que toutes n'ont pas été posées.

#region --- 1. CONFIGURATION & STRUCTURES DE DONNÉES ---

## Instance du script de données actuellement monté dans l'arbre (ex: DataRennes.gd).
var current_data_source = null

## Nom de la ville active (State).
var ville_choisie = ""

# OPTIMISATION : SHUFFLE BAG
# Dictionnaire qui retient l'état de la "pioche" pour chaque bâtiment.
# Structure : { "id_batiment": [Question_A, Question_B, ...] }
var sacs_de_questions = {}

# OPTIMISATION : CACHE LRU
# On définit une limite stricte pour ne pas surcharger la RAM, même si on rajoute 50 villes.
const CACHE_MAX_SIZE = 3

# Dictionnaire de stockage des instances (accès rapide par clé).
var cache_villes_chargees = {}

# Liste pour suivre l'ordre d'utilisation.
# [0] = La plus ancienne (celle qu'on supprimera si besoin).
# [Last] = La plus récente.
var historique_utilisation = []

# Registre des chemins de fichiers (Asset Registry).
var chemins_villes = {
	"rennes": "res://Scripts/Donnees/DonneesRennes.gd",
	"bordeaux": "res://Scripts/Donnees/DonneesBordeaux.gd",
	"strasbourg": "res://Scripts/Donnees/DonneesStrasbourg.gd",
	"paris": "res://Scripts/Donnees/DonneesParis.gd",
	"marseille": "res://Scripts/Donnees/DonneesMarseille.gd"
}
#endregion

#region --- 2. LOGIQUE DE CHARGEMENT (ALGORITHME LRU) ---

## Charge une ville en mémoire en gérant le cache.
## [param nom_ville] : Clé de la ville (ex: "rennes").
func charger_ville(nom_ville: String):
	ville_choisie = nom_ville
	
	# Etape 1 : On détache la ville actuelle (si elle existe) sans la détruire.
	if current_data_source:
		remove_child(current_data_source)
	
	# CAS A : CACHE HIT (La ville est déjà en mémoire)
	if cache_villes_chargees.has(nom_ville):
		# print("Performance : Chargement depuis le cache RAM")
		current_data_source = cache_villes_chargees[nom_ville]
		add_child(current_data_source)
		
		# Mise à jour LRU : On la déplace à la fin de la liste (Most Recently Used)
		historique_utilisation.erase(nom_ville)
		historique_utilisation.append(nom_ville)
	
	# CAS B : CACHE MISS (Il faut charger depuis le disque)
	elif chemins_villes.has(nom_ville):
		# print("Chargement Disque...")
		
		# Gestion de la mémoire : Si le cache est plein, on éjecte la plus vieille (Eviction)
		if cache_villes_chargees.size() >= CACHE_MAX_SIZE:
			var vieille_ville = historique_utilisation.pop_front() # Retire le premier élément
			if cache_villes_chargees.has(vieille_ville):
				# Désallocation mémoire réelle
				cache_villes_chargees[vieille_ville].queue_free()
				cache_villes_chargees.erase(vieille_ville)
				# print("Nettoyage Cache : ", vieille_ville, " supprimée.")
		
		# Instanciation dynamique du script de données
		var DataScript = load(chemins_villes[nom_ville])
		var nouvelle_instance = DataScript.new()
		
		# Ajout au cache et à l'arbre
		cache_villes_chargees[nom_ville] = nouvelle_instance
		historique_utilisation.append(nom_ville)
		current_data_source = nouvelle_instance
		add_child(current_data_source)
		
		# Important : On reset le sac de questions car c'est une nouvelle session pour cette ville
		sacs_de_questions.clear()
	else:
		print("ERREUR CRITIQUE : Ville introuvable dans le registre -> ", nom_ville)
#endregion

#region --- 3. ACCESSEURS (INTERFACE DATA) ---

## Retourne le dictionnaire complet de la ville active.
func get_city_data():
	# Defensive Programming : On vérifie que tout est bien chargé
	if current_data_source == null or not "data" in current_data_source:
		return null
	return current_data_source.data

## Retourne les données d'un bâtiment spécifique.
func get_building_data(building_id: String):
	var city_data = get_city_data()
	
	if city_data == null or not city_data.has("batiments"): return null
	# Lookup Table : Accès direct O(1)
	if not city_data["batiments"].has(building_id): return null
	
	return city_data["batiments"][building_id]
#endregion

#region --- 4. SYSTÈME DE PIOCHE (SHUFFLE BAG) ---

## Pioche une question unique pour un bâtiment donné.
## Algorithme : Shuffle Bag (Sac mélangé).
func get_random_question(building_id: String):
	var b_data = get_building_data(building_id)
	
	if b_data == null: return null
	if not b_data.has("questions") or b_data["questions"].is_empty():
		return null
	
	# ALGORITHME :
	# 1. Si le "sac" est vide (ou n'existe pas), on le remplit avec toutes les questions
	#    et on mélange le tout.
	if not sacs_de_questions.has(building_id) or sacs_de_questions[building_id].is_empty():
		sacs_de_questions[building_id] = b_data["questions"].duplicate()
		sacs_de_questions[building_id].shuffle()
	
	# 2. On retire la dernière question du tableau (pop_back est rapide en perf).
	var q = sacs_de_questions[building_id].pop_back()
	
	# 3. UX : On mélange aussi l'ordre des réponses (A, B, C, D) pour que la bonne réponse
	#    ne soit pas toujours au même endroit visuellement.
	if q.has("reponses") and q["reponses"] is Array:
		q["reponses"].shuffle()
		
	return q
#endregion
