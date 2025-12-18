extends Node
#QuestionManager

## Gestionnaire de Données et de Questions (Singleton).
##
## Ce script est le cerveau "Data" du jeu. Il est responsable de charger les fichiers de questions
## et de les distribuer au joueur. Il intègre deux optimisations majeures :
## 1. [b]Cache LRU (Least Recently Used)[/b] : Gestion intelligente de la mémoire RAM.
## 2. [b]Shuffle Bag[/b] : Algorithme de pioche sans remise pour éviter les questions répétitives.

#region --- 1. VARIABLES & CONFIGURATION ---

## Instance du script de données actuellement actif (ex: DataRennes.gd).
var current_data_source = null

## Nom de la ville en cours d'exploration.
var ville_choisie = ""

# OPTIMISATION 1 : Mémoire des questions (Shuffle Bag)
## Dictionnaire stockant les "paquets" de questions restants pour chaque bâtiment.
## Structure : { "id_batiment": [Question1, Question2...] }
var sacs_de_questions = {}

# OPTIMISATION 2 : Cache LRU (Mémoire bornée)
## Nombre maximum de villes gardées en mémoire simultanément.
const CACHE_MAX_SIZE = 3

## Stockage des instances de villes déjà chargées pour un accès rapide.
var cache_villes_chargees = {}

## Historique d'utilisation pour savoir quelle ville supprimer si le cache est plein.
## (La première ville de la liste est la plus ancienne).
var historique_utilisation = []

## Mapping des chemins de fichiers vers les scripts de données.
var chemins_villes = {
	"rennes": "res://Scenes/Questions_Villes/DataRennes.gd",
	"bordeaux": "res://Scenes/Questions_Villes/DataBordeaux.gd",
	"strasbourg": "res://Scenes/Questions_Villes/DataStrasbourg.gd",
	"paris": "res://Scenes/Questions_Villes/DataParis.gd",
	"marseille": "res://Scenes/Questions_Villes/DataMarseille.gd"
}
#endregion

#region --- 2. CHARGEMENT OPTIMISÉ (LRU CACHE) ---

## Charge une ville en mémoire ou la récupère depuis le cache.
##
## [b]Fonctionnement du Cache LRU :[/b]
## 1. Si la ville est dans le cache : On la récupère instantanément (Pas de chargement disque).
## 2. Si le cache est plein (3 villes) : On supprime la plus ancienne pour libérer de la RAM.
## 3. On charge la nouvelle ville et on l'ajoute au cache.
##
## [param nom_ville] : La clé de la ville (ex: "rennes").
func charger_ville(nom_ville: String):
	ville_choisie = nom_ville
	
	# On détache la ville actuelle de l'arbre (sans la supprimer de la mémoire)
	if current_data_source:
		remove_child(current_data_source)
	
	# CAS 1 : La ville est déjà en cache (Cache Hit)
	if cache_villes_chargees.has(nom_ville):
		print("Chargement depuis le cache : ", nom_ville)
		current_data_source = cache_villes_chargees[nom_ville]
		add_child(current_data_source)
		
		# On met à jour l'historique : elle devient la plus récemment utilisée (fin de liste)
		historique_utilisation.erase(nom_ville)
		historique_utilisation.append(nom_ville)
	
	# CAS 2 : Chargement depuis le disque (Cache Miss)
	elif chemins_villes.has(nom_ville):
		print("Chargement disque : ", nom_ville)
		
		# Nettoyage si Cache Plein (LRU Eviction)
		if cache_villes_chargees.size() >= CACHE_MAX_SIZE:
			var vieille_ville = historique_utilisation.pop_front()
			if cache_villes_chargees.has(vieille_ville):
				# On supprime réellement l'objet de la mémoire RAM
				cache_villes_chargees[vieille_ville].queue_free()
				cache_villes_chargees.erase(vieille_ville)
				print("Suppression du cache (Libération RAM) : ", vieille_ville)
		
		# Instanciation
		var DataScript = load(chemins_villes[nom_ville])
		var nouvelle_instance = DataScript.new()
		
		# Mise en cache
		cache_villes_chargees[nom_ville] = nouvelle_instance
		historique_utilisation.append(nom_ville)
		current_data_source = nouvelle_instance
		add_child(current_data_source)
		
		# Reset du mélangeur de questions car c'est une nouvelle session
		sacs_de_questions.clear()
	else:
		print("Erreur critique : Ville introuvable -> ", nom_ville)
#endregion

#region --- 3. ACCESSEURS DE DONNÉES ---

## Récupère l'objet de données global de la ville courante.
func get_city_data():
	# Petite sécurité : on vérifie si une ville est bien chargée
	if current_data_source == null or not "data" in current_data_source:
		return null
	return current_data_source.data

## Récupère les données spécifiques d'un bâtiment (Questions, Pré-requis).
## [param building_id] : L'ID unique du bâtiment (ex: "salle_de_sport").
func get_building_data(building_id: String):
	var city_data = get_city_data()
	
	if city_data == null or not city_data.has("batiments"): return null
	if not city_data["batiments"].has(building_id): return null
	
	return city_data["batiments"][building_id]
#endregion

#region --- 4. LOGIQUE QCM (SHUFFLE BAG) ---

## Pioche une question au hasard avec le système "Shuffle Bag".
##
## Garantit qu'une question ne retombe jamais tant que toutes les autres
## n'ont pas été posées au moins une fois.
##
## [param building_id] : Le bâtiment concerné.
func get_random_question(building_id: String):
	var b_data = get_building_data(building_id)
	
	# Sécurités de base
	if b_data == null: return null
	if not b_data.has("questions") or b_data["questions"].is_empty():
		return null
	
	# Logique Shuffle Bag :
	# Si le sac est vide ou n'existe pas, on le remplit et on mélange.
	if not sacs_de_questions.has(building_id) or sacs_de_questions[building_id].is_empty():
		sacs_de_questions[building_id] = b_data["questions"].duplicate()
		sacs_de_questions[building_id].shuffle()
	
	# On tire la dernière carte du paquet (pop_back est très rapide en mémoire)
	var q = sacs_de_questions[building_id].pop_back()
	
	# On mélange aussi l'ordre des réponses (A, B, C, D) pour éviter les patterns
	if q.has("reponses") and q["reponses"] is Array:
		q["reponses"].shuffle()
		
	return q
#endregion
