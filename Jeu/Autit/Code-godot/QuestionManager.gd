# QuestionManager.gd
extends Node

var buildings = {
	"salle_de_sport": {
		"requis_competence": 5,
		"requis_credibilite": 0,
		"recompense": {"competence": 5, "credibilite": 2},
		"penalite_qcm": {"competence": -2, "credibilite": 0}, # <-- LIGNE AJOUTÉE
		"questions": [
			{
				"question": "Quel équipement de sécurité est obligatoire près des zones d'escalade ?",
				"reponses": ["Un extincteur", "Un tapis de réception", "Une trousse de secours", "Des gants"],
				"correcte": "Un tapis de réception",
				"explication": "Un tapis de réception est essentiel pour amortir les chutes et prévenir les blessures graves en escalade."
			},
			{
				"question": "La vérification des machines de cardio doit être faite tous les...",
				"reponses": ["Jours", "Semaines", "Mois", "Ans"],
				"correcte": "Semaines",
				"explication": "Une vérification hebdomadaire est recommandée pour garantir la sécurité et le bon fonctionnement des équipements cardiovasculaires."
			}
		]
	},
	"logement_crous": {
		"requis_competence": 10,
		"requis_credibilite": 5,
		"recompense": {"competence": 3, "credibilite": 8},
		"penalite_qcm": {"competence": -1, "credibilite": -2}, # <-- LIGNE AJOUTÉE
		"questions": [
			{
				"question": "Un détecteur de fumée doit être vérifié tous les...",
				"reponses": ["6 mois", "1 an", "2 ans", "5 ans"],
				"correcte": "1 an",
				"explication": "La loi impose une vérification annuelle du bon fonctionnement des détecteurs de fumée pour garantir la sécurité des résidents."
			},
			{
				"question": "Quelle est la procédure en cas de perte de clé d'une chambre ?",
				"reponses": ["Forcer la porte", "Contacter l'accueil", "Appeler un serrurier", "Attendre un colocataire"],
				"correcte": "Contacter l'accueil",
				"explication": "En cas de perte de clé, il faut immédiatement prévenir l'accueil pour sécuriser l'accès et obtenir un remplacement."
			}
		]
	},
	"resto_u": {
		"requis_competence": 15,
		"requis_credibilite": 10,
		"recompense": {"competence": 5, "credibilite": 10},
		"penalite_qcm": {"competence": -3, "credibilite": -3}, # <-- LIGNE AJOUTÉE
		"questions": [
			{
				"question": "À quelle température doivent être conservés les produits laitiers ?",
				"reponses": ["Inférieur à 4°C", "Entre 5 et 10°C", "Température ambiante", "Congelé"],
				"correcte": "Inférieur à 4°C",
				"explication": "La chaîne du froid pour les produits laitiers impose une conservation à 4°C ou moins pour éviter la prolifération bactérienne."
			}
		]
	},
	"batiment_informatique": {
		"requis_competence": 20,
		"requis_credibilite": 5,
		"recompense": {"competence": 15, "credibilite": 3},
		"penalite_qcm": {"competence": -5, "credibilite": -1}, # <-- LIGNE AJOUTÉE
		"questions": [
			{
				"question": "Quel port est généralement bloqué par le firewall pour des raisons de sécurité ?",
				"reponses": ["Port 80 (HTTP)", "Port 443 (HTTPS)", "Port 23 (Telnet)", "Port 22 (SSH)"],
				"correcte": "Port 23 (Telnet)",
				"explication": "Le protocole Telnet n'est pas chiffré, ce qui le rend très vulnérable. Son port (23) est donc presque toujours bloqué par mesure de sécurité."
			}
		]
	},
	"bibliotheque": {
		"requis_competence": 5,
		"requis_credibilite": 5,
		"recompense": {"competence": 4, "credibilite": 4},
		"penalite_qcm": {"competence": -1, "credibilite": -1}, # <-- LIGNE AJOUTÉE
		"questions": [
			{
				"question": "Quelle est la durée maximale d'emprunt pour un livre standard ?",
				"reponses": ["1 semaine", "2 semaines", "3 semaines", "1 mois"],
				"correcte": "3 semaines",
				"explication": "La plupart des bibliothèques universitaires autorisent des prêts de 3 semaines, souvent renouvelables."
			}
		]
	},
	"infirmerie": {
		"requis_competence": 10,
		"requis_credibilite": 20,
		"recompense": {"competence": 5, "credibilite": 15},
		"penalite_qcm": {"competence": -2, "credibilite": -5}, # <-- LIGNE AJOUTÉE
		"questions": [
			{
				"question": "Que signifie l'acronyme RGPD, crucial pour la gestion des dossiers patients ?",
				"reponses": ["Règlement Général pour la Protection des Données", "Rapport Global des Procédures Digitales", "Registre Général des Patients Détaillé", "Règle de Gestion des Dossiers Publics"],
				"correcte": "Règlement Général pour la Protection des Données",
				"explication": "Le RGPD est un règlement européen qui encadre le traitement des données personnelles, ce qui est fondamental pour protéger la confidentialité des dossiers médicaux."
			}
		]
	}
}

# Les fonctions en dessous ne changent pas
func get_building_data(id: String):
	if buildings.has(id):
		return buildings[id]
	return null

func get_random_question(id: String):
	var building_data = get_building_data(id)
	if building_data and not building_data.questions.is_empty():
		var random_question = building_data.questions.pick_random()
		random_question.reponses.shuffle()
		return random_question
	return null
