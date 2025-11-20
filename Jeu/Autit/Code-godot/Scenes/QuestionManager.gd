extends Node

# Base de données complète avec 4 questions par bâtiment
var buildings = {
	"salle_de_sport": {
		"requis_competence": 5,
		"requis_credibilite": 0,
		"recompense": {"competence": 5, "credibilite": 2},
		"penalite": {"competence": -2, "credibilite": -1}, # Échec audit
		"penalite_qcm": {"competence": -1, "credibilite": 0}, # Échec question
		"questions": [
			{
				"question": "Quel équipement est obligatoire près des zones d'escalade ?",
				"reponses": ["Un extincteur", "Un tapis de réception", "Une trousse de secours", "Des gants"],
				"correcte": "Un tapis de réception",
				"explication": "Le tapis est essentiel pour amortir les chutes et prévenir les blessures graves."
			},
			{
				"question": "Un certificat médical est-il obligatoire pour le sport en compétition ?",
				"reponses": ["Oui, toujours", "Non, jamais", "Seulement pour le yoga", "Seulement les pros"],
				"correcte": "Oui, toujours",
				"explication": "Pour la compétition universitaire, le certificat médical de non-contre-indication est obligatoire."
			},
			{
				"question": "Comment s'inscrit-on généralement aux cours du SUAPS ?",
				"reponses": ["Par téléphone", "Par email", "Via une plateforme en ligne", "En venant au gymnase"],
				"correcte": "Via une plateforme en ligne",
				"explication": "L'inscription se fait majoritairement en ligne sur la plateforme dédiée de l'université."
			},
			{
				"question": "L'accès au sport universitaire est financé en partie par...",
				"reponses": ["Des dons privés", "La CVEC", "Le ministère de la Défense", "Les frais de scolarité"],
				"correcte": "La CVEC",
				"explication": "La Contribution de Vie Étudiante et de Campus (CVEC) sert à financer l'accès au sport et à la santé."
			}
		]
	},
	"logement_crous": {
		"requis_competence": 10,
		"requis_credibilite": 5,
		"recompense": {"competence": 3, "credibilite": 8},
		"penalite": {"competence": -1, "credibilite": -5},
		"penalite_qcm": {"competence": 0, "credibilite": -2},
		"questions": [
			{
				"question": "Un détecteur de fumée doit être vérifié tous les...",
				"reponses": ["6 mois", "1 an", "2 ans", "5 ans"],
				"correcte": "1 an",
				"explication": "La vérification annuelle est une obligation légale pour la sécurité incendie."
			},
			{
				"question": "En cas de perte de clé, que doit faire le résident ?",
				"reponses": ["Forcer la porte", "Contacter l'accueil", "Appeler un serrurier", "Attendre un ami"],
				"correcte": "Contacter l'accueil",
				"explication": "L'accueil dispose de doubles et peut sécuriser l'accès immédiatement."
			},
			{
				"question": "Quelle est la date limite habituelle pour payer le loyer ?",
				"reponses": ["Le 1er du mois", "Le 5 du mois", "Le 10 du mois", "Le 15 du mois"],
				"correcte": "Le 10 du mois",
				"explication": "Le paiement de la redevance est généralement attendu avant le 10 du mois en cours."
			},
			{
				"question": "La sous-location d'une chambre est-elle autorisée ?",
				"reponses": ["Oui, toujours", "Oui, l'été", "Non, strictement interdit", "Oui, à un étudiant"],
				"correcte": "Non, strictement interdit",
				"explication": "Le règlement intérieur du CROUS interdit formellement la sous-location."
			}
		]
	},
	"resto_u": {
		"requis_competence": 15,
		"requis_credibilite": 10,
		"recompense": {"competence": 5, "credibilite": 10},
		"penalite": {"competence": -2, "credibilite": -8},
		"penalite_qcm": {"competence": -3, "credibilite": -3},
		"questions": [
			{
				"question": "Température de conservation des produits laitiers ?",
				"reponses": ["< 4°C", "5-10°C", "Ambiante", "Congelé"],
				"correcte": "< 4°C",
				"explication": "La chaîne du froid impose 4°C maximum pour éviter les bactéries."
			},
			{
				"question": "Que signifie HACCP en restauration ?",
				"reponses": ["Une marque de four", "Analyse des dangers", "Hygiène du personnel", "Horaires d'ouverture"],
				"correcte": "Analyse des dangers",
				"explication": "C'est une méthode normalisée de maîtrise de la sécurité sanitaire des aliments."
			},
			{
				"question": "Où afficher les allergènes ?",
				"reponses": ["Sur internet", "Caché en cuisine", "À proximité des plats", "Pas obligatoire"],
				"correcte": "À proximité des plats",
				"explication": "L'information doit être visible pour le consommateur avant son choix."
			},
			{
				"question": "Quel système de paiement est standard au RU ?",
				"reponses": ["Chèque", "Izly", "Espèces uniquement", "Troc"],
				"correcte": "Izly",
				"explication": "Izly est le moyen de paiement dématérialisé standard du CROUS."
			}
		]
	},
	"batiment_informatique": {
		"requis_competence": 20,
		"requis_credibilite": 5,
		"recompense": {"competence": 15, "credibilite": 3},
		"penalite": {"competence": -10, "credibilite": -2},
		"penalite_qcm": {"competence": -5, "credibilite": -1},
		"questions": [
			{
				"question": "Quel port est souvent bloqué pour la sécurité ?",
				"reponses": ["80 (HTTP)", "443 (HTTPS)", "23 (Telnet)", "22 (SSH)"],
				"correcte": "23 (Telnet)",
				"explication": "Telnet n'est pas chiffré et est très vulnérable, il est donc bloqué."
			},
			{
				"question": "Quel est le réseau Wi-Fi sécurisé étudiant ?",
				"reponses": ["FreeWifi", "Eduroam", "Unistra-Public", "Campus-Web"],
				"correcte": "Eduroam",
				"explication": "Eduroam est le standard mondial sécurisé pour l'enseignement supérieur."
			},
			{
				"question": "Indice classique d'un email de phishing ?",
				"reponses": ["Logo officiel", "Demande de mot de passe", "Adresse @unistra.fr", "Pas de faute"],
				"correcte": "Demande de mot de passe",
				"explication": "L'administration ne vous demandera JAMAIS votre mot de passe par email."
			},
			{
				"question": "Fréquence recommandée de changement de mot de passe ?",
				"reponses": ["Jamais", "Tous les 6 mois", "Tous les jours", "Tous les 5 ans"],
				"correcte": "Tous les 6 mois",
				"explication": "C'est une bonne pratique de cybersécurité pour limiter les risques de piratage."
			}
		]
	},
	"bibliotheque": {
		"requis_competence": 5,
		"requis_credibilite": 5,
		"recompense": {"competence": 4, "credibilite": 4},
		"penalite": {"competence": -1, "credibilite": -2},
		"penalite_qcm": {"competence": -1, "credibilite": -1},
		"questions": [
			{
				"question": "Durée maximale d'emprunt standard ?",
				"reponses": ["1 semaine", "2 semaines", "3 semaines", "1 mois"],
				"correcte": "3 semaines",
				"explication": "C'est la durée standard dans la plupart des BU, souvent renouvelable."
			},
			{
				"question": "Niveau sonore max en zone silence ?",
				"reponses": ["30 dB", "40 dB", "60 dB", "80 dB"],
				"correcte": "40 dB",
				"explication": "40 dB correspond au calme nécessaire pour la concentration et le travail."
			},
			{
				"question": "Où trouver des articles scientifiques en ligne ?",
				"reponses": ["Google Images", "Portail documentaire", "Facebook", "Site de la ville"],
				"correcte": "Portail documentaire",
				"explication": "Le portail donne accès aux abonnements et revues scientifiques de l'université."
			},
			{
				"question": "Peut-on manger dans les salles de lecture ?",
				"reponses": ["Oui, tout", "Non, interdit", "Juste des snacks", "Oui, si c'est discret"],
				"correcte": "Non, interdit",
				"explication": "Pour préserver les documents et la propreté des lieux, manger est interdit."
			}
		]
	},
	"infirmerie": {
		"requis_competence": 10,
		"requis_credibilite": 20,
		"recompense": {"competence": 5, "credibilite": 15},
		"penalite": {"competence": -3, "credibilite": -10},
		"penalite_qcm": {"competence": -2, "credibilite": -5},
		"questions": [
			{
				"question": "Que signifie RGPD pour les dossiers patients ?",
				"reponses": ["Règlement Protection Données", "Registre Général Patients", "Règle de Gestion", "Rapport Global"],
				"correcte": "Règlement Protection Données",
				"explication": "Le RGPD protège la confidentialité stricte des données de santé."
			},
			{
				"question": "Où jeter les seringues usagées ?",
				"reponses": ["Poubelle noire", "Poubelle jaune", "Conteneur DASRI", "Toilettes"],
				"correcte": "Conteneur DASRI",
				"explication": "Les Déchets de Soins à Risques Infectieux (DASRI) ont une filière spécifique."
			},
			{
				"question": "Qui appeler en priorité pour une urgence vitale ?",
				"reponses": ["L'accueil", "Le SAMU (15)", "Un ami", "Le doyen"],
				"correcte": "Le SAMU (15)",
				"explication": "En cas de danger de mort, le SAMU est le seul interlocuteur prioritaire."
			},
			{
				"question": "Les consultations au SSU sont-elles payantes ?",
				"reponses": ["Oui", "Non, incluses dans la CVEC", "Oui, tarif réduit", "Seulement les urgences"],
				"correcte": "Non, incluses dans la CVEC",
				"explication": "La CVEC finance l'accès aux soins de base pour tous les étudiants."
			}
		]
	}
}

# Fonction pour récupérer les infos d'un bâtiment (prérequis, etc.)
func get_building_data(id: String):
	if buildings.has(id):
		return buildings[id]
	return null

# Fonction pour piocher une question au hasard
func get_random_question(id: String):
	var building_data = get_building_data(id)
	if building_data and not building_data.questions.is_empty():
		var random_question = building_data.questions.pick_random()
		random_question.reponses.shuffle() # Mélange les réponses pour que la bonne ne soit pas toujours au même endroit
		return random_question
	return null
