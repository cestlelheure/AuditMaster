# DataToulouse.gd
extends Node

var data = {
	"difficulte": "facile",
	"penalite_qcm": 0, 
	"batiments": {
		"resto_u": {
			"requis": {"competence": 5, "credibilite": 0},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit du Restaurant Universitaire. Votre mission est de vérifier le respect des normes d'hygiène (HACCP), la bonne application de la tarification sociale et le fonctionnement des moyens de paiement.",
			"questions": [
				{
					"question": "Combien coûte le repas social au RU pour un boursier ?",
					"reponses": ["1€", "3,30€", "Gratuit", "5€"],
					"correcte": "1€",
					"explication": "Le tarif social à 1€ s'applique aux boursiers et aux étudiants en situation de précarité."
				},
				{
					"question": "Peut-on payer en espèces au guichet du RU ?",
					"reponses": ["Non, Izly uniquement", "Oui", "Parfois", "Seulement les pièces"],
					"correcte": "Non, Izly uniquement",
					"explication": "Le paiement est 100% dématérialisé via la carte étudiante ou l'appli Izly."
				}
			]
		},
		"bibliotheque": {
			"requis": {"competence": 5, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit de la Bibliothèque Universitaire. Contrôlez les règles d'emprunt des ouvrages, le respect du silence dans les salles de lecture et l'accès aux ressources numériques.",
			"questions": [
				{
					"question": "L'inscription à la BU est-elle payante ?",
					"reponses": ["Non, incluse dans la scolarité", "Oui, 10€", "Oui, 50€", "Seulement pour les externes"],
					"correcte": "Non, incluse dans la scolarité",
					"explication": "L'accès et le prêt sont gratuits pour tous les étudiants inscrits."
				}
			]
		},
		"salle_de_sport": {
			"requis": {"competence": 5, "credibilite": 0},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit des installations sportives (SUAPS). Inspectez la sécurité des équipements, les conditions d'accès pour les étudiants et la couverture des risques en pratique libre.",
			"questions": [
				{
					"question": "Faut-il des baskets propres pour entrer ?",
					"reponses": ["Oui, obligatoires", "Non", "Peu importe", "Seulement s'il pleut"],
					"correcte": "Oui, obligatoires",
					"explication": "Pour préserver les sols et l'hygiène, des chaussures de salle sont exigées."
				}
			]
		},
		"service_admin": {
			"requis": {"competence": 10, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit des Services Administratifs. Vérifiez l'efficacité des procédures d'inscription, la gestion des bourses et la transparence des instances décisionnelles (CA, CFVU).",
			"questions": [
				{
					"question": "Où trouve-t-on son certificat de scolarité ?",
					"reponses": ["Sur l'ENT", "À la mairie", "Au CROUS", "Par la poste"],
					"correcte": "Sur l'ENT",
					"explication": "Il est téléchargeable numériquement dans votre Espace Numérique de Travail."
				}
			]
		},
		"infirmerie": {
			"requis": {"competence": 5, "credibilite": 10},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit du Service de Santé (SSU). Assurez-vous du strict respect du secret médical, de la gestion sécurisée des déchets de soins (DASRI) et de l'accès gratuit aux soins.",
			"questions": [
				{
					"question": "L'infirmière peut-elle donner des médicaments ?",
					"reponses": ["Oui, certains", "Non, jamais", "Seulement de l'eau", "Seulement sur ordonnance"],
					"correcte": "Oui, certains",
					"explication": "Elle peut délivrer des médicaments courants ou d'urgence dans le cadre de son rôle propre."
				}
			]
		},
		"batiment_informatique": {
			"requis": {"competence": 10, "credibilite": 0},
			"recompense": {"competence": 10, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit du Parc Informatique. Vérifiez la sécurité du réseau (Wifi), la protection des données personnelles (RGPD) et le respect de la charte informatique par les usagers.",
			"questions": [
				{
					"question": "Peut-on installer des jeux sur les PC de la fac ?",
					"reponses": ["Non", "Oui", "Si c'est éducatif", "Pendant la pause"],
					"correcte": "Non",
					"explication": "L'usage est strictement réservé aux activités pédagogiques et de recherche."
				}
			]
		},
		"logement_crous": {
			"requis": {"competence": 5, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit des Résidences Universitaires. Contrôlez la conformité des normes incendie, les règles de vie commune et les procédures légales d'entrée et de sortie des lieux.",
			"questions": [
				{
					"question": "A-t-on le droit de fumer dans sa chambre ?",
					"reponses": ["Non, interdit", "Oui, fenêtre ouverte", "Oui", "Si on a un balcon"],
					"correcte": "Non, interdit",
					"explication": "Il est interdit de fumer dans les lieux publics et collectifs, y compris les chambres Crous."
				}
			]
		},
		"orientation": {
			"requis": {"competence": 0, "credibilite": 5},
			"recompense": {"competence": 10, "credibilite": 0},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit du Service d'Orientation et Insertion. Évaluez la qualité de l'accompagnement des étudiants, la gestion administrative des stages et l'aide à la poursuite d'études.",
			"questions": [
				{
					"question": "Qui aide à faire un CV ?",
					"reponses": ["Le service orientation (BAIP)", "Le doyen", "Le concierge", "La BU"],
					"correcte": "Le service orientation (BAIP)",
					"explication": "Le Bureau d'Aide à l'Insertion Professionnelle aide à rédiger CV et lettres de motivation."
				}
			]
		}
	}
}
