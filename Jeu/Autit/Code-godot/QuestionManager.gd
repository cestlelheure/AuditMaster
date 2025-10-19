# QuestionManager.gd
extends Node

# Notre base de données. La "clé" ("salle_de_sport", etc.) est l'identifiant du bâtiment.
# Chaque question est un dictionnaire avec le texte, les réponses, et la bonne réponse.
var questions = {
	"salle_de_sport": [
		{
			"question": "Quel équipement de sécurité est obligatoire près des zones d'escalade ?",
			"reponses": ["Un extincteur", "Un tapis de réception", "Une trousse de secours", "Des gants"],
			"correcte": "Un tapis de réception"
		},
		{
			"question": "Quelle est la température idéale pour la salle de musculation ?",
			"reponses": ["16-18°C", "19-21°C", "22-24°C", "25-27°C"],
			"correcte": "19-21°C"
		}
	],
	"logement_crous": [
		{
			"question": "Un détecteur de fumée doit être vérifié tous les...",
			"reponses": ["6 mois", "1 an", "2 ans", "5 ans"],
			"correcte": "1 an"
		},
		{
			"question": "Quelle est la capacité maximale de l'ascenseur du bâtiment B ?",
			"reponses": ["4 personnes", "6 personnes", "8 personnes", "10 personnes"],
			"correcte": "8 personnes"
		}
	],
	"resto_u": [
		{
			"question": "À quelle température doivent être conservés les produits laitiers ?",
			"reponses": ["Inférieur à 4°C", "Entre 5 et 10°C", "Température ambiante", "Congelé"],
			"correcte": "Inférieur à 4°C"
		}
	],
	"batiment_informatique": [
		{
			"question": "Quel port est généralement bloqué par le firewall pour des raisons de sécurité ?",
			"reponses": ["Port 80 (HTTP)", "Port 443 (HTTPS)", "Port 23 (Telnet)", "Port 22 (SSH)"],
			"correcte": "Port 23 (Telnet)"
		}
	],
	"bibliotheque": [
		{
			"question": "Quel est le niveau sonore maximal autorisé dans la zone de silence ?",
			"reponses": ["30 dB", "40 dB", "50 dB", "60 dB"],
			"correcte": "40 dB"
		}
	],
	"infirmerie": [
		{
			"question": "Où doivent être jetées les seringues usagées ?",
			"reponses": ["Poubelle normale", "Poubelle de recyclage", "Conteneur à DASRI", "Toilettes"],
			"correcte": "Conteneur à DASRI"
		}
	]
}

# Cette fonction choisit une question au hasard pour un bâtiment donné
func get_random_question(building_id: String):
	if questions.has(building_id) and not questions[building_id].is_empty():
		var question_pool = questions[building_id]
		var random_question = question_pool.pick_random()
		
		# On mélange les réponses pour que la bonne ne soit pas toujours au même endroit
		random_question.reponses.shuffle()
		
		return random_question
	else:
		return null # Pas de question trouvée pour ce bâtiment
