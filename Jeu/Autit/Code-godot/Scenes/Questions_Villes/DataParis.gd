# DataParis.gd
extends Node

# Données pour le niveau MOYEN (Paris)
# Particularité : Pénalité QCM = -1 point.

var data = {
	"difficulte": "moyen",
	"penalite_qcm": -1, 
	"batiments": {
		# 1. Resto U
		"resto_u": {
			"requis": {"competence": 15, "credibilite": 10},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit du Restaurant Universitaire. Votre mission est de vérifier le respect des normes d'hygiène (HACCP), la bonne application de la tarification sociale et le fonctionnement des moyens de paiement.",
			"questions": [
				{
					"question": "Que signifie l'acronyme CROUS ?",
					"reponses": ["Centre Régional des Œuvres Universitaires et Scolaires", "Comité Restauration Ouverte Universitaire", "Centre de Recherche Organisationnelle", "Cantine Rapide Ouest Université"],
					"correcte": "Centre Régional des Œuvres Universitaires et Scolaires",
					"explication": "C'est l'établissement public qui gère la vie étudiante (bourses, logement, resto)."
				},
				{
					"question": "Quel est le plafond de paiement journalier standard avec Izly ?",
					"reponses": ["30€", "10€", "100€", "Pas de limite"],
					"correcte": "30€",
					"explication": "Un plafond de sécurité est fixé pour limiter les pertes en cas de vol."
				},
				{
					"question": "La formule 'Repas à points', c'est quoi ?",
					"reponses": ["On compose son plateau (entrée+plat...)", "On gagne des cadeaux", "C'est un concours de cuisine", "On note le chef"],
					"correcte": "On compose son plateau (entrée+plat...)",
					"explication": "Chaque élément (entrée, dessert) vaut des points pour atteindre le tarif du repas complet."
				},
				{
					"question": "Les étudiants d'autres universités peuvent-ils manger au RU ?",
					"reponses": ["Oui, avec leur carte étudiante", "Non, jamais", "Seulement les parisiens", "Il faut un passeport"],
					"correcte": "Oui, avec leur carte étudiante",
					"explication": "L'accès aux RU est national pour tous les étudiants inscrits dans le supérieur."
				}
			]
		},
		# 2. Bibliothèque
		"bibliotheque": {
			"requis": {"competence": 10, "credibilite": 10},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de la Bibliothèque Universitaire. Contrôlez les règles d'emprunt des ouvrages, le respect du silence dans les salles de lecture et l'accès aux ressources numériques.",
			"questions": [
				{
					"question": "Qu'est-ce que le SUDOC ?",
					"reponses": ["Le catalogue national des BU", "Un vent du sud", "Un logiciel de maths", "Le nom du directeur"],
					"correcte": "Le catalogue national des BU",
					"explication": "Le Système Universitaire de Documentation recense tous les ouvrages des universités françaises."
				},
				{
					"question": "Peut-on emprunter un livre d'une autre université ?",
					"reponses": ["Oui, via le PEB (Prêt Entre Biblio)", "Non, impossible", "Il faut aller le chercher soi-même", "Seulement s'il est numérisé"],
					"correcte": "Oui, via le PEB (Prêt Entre Biblio)",
					"explication": "Le PEB permet de faire venir un livre d'une autre ville (service parfois payant)."
				},
				{
					"question": "Combien de temps peut-on réserver une salle de travail ?",
					"reponses": ["Généralement 2h à 4h max", "Toute la journée", "10 minutes", "Une semaine"],
					"correcte": "Généralement 2h à 4h max",
					"explication": "Pour permettre à tous d'en profiter, la durée de réservation est limitée."
				},
				{
					"question": "A-t-on le droit de surligner dans les livres ?",
					"reponses": ["Non, jamais", "Oui, au crayon gris", "Oui, si c'est propre", "Seulement les pages importantes"],
					"correcte": "Non, jamais",
					"explication": "Les ouvrages doivent rester intacts pour les futurs lecteurs."
				}
			]
		},
		# 3. Salle de sport
		"salle_de_sport": {
			"requis": {"competence": 10, "credibilite": 5},
			"recompense": {"competence": 8, "credibilite": 5},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des installations sportives (SUAPS). Inspectez la sécurité des équipements, les conditions d'accès pour les étudiants et la couverture des risques en pratique libre.",
			"questions": [
				{
					"question": "Qu'est-ce que le statut SHN ?",
					"reponses": ["Sportif de Haut Niveau", "Sport Hors Norme", "Sans Heure Nocturne", "Section Handball Nationale"],
					"correcte": "Sportif de Haut Niveau",
					"explication": "Ce statut permet des aménagements d'emploi du temps pour les compétitions."
				},
				{
					"question": "Comment valider une UE Sport ?",
					"reponses": ["Assiduité et note pratique/théorie", "Juste en venant", "En gagnant un match", "En payant"],
					"correcte": "Assiduité et note pratique/théorie",
					"explication": "Comme toute matière, le sport noté demande présence et évaluation."
				},
				{
					"question": "L'assurance universitaire couvre-t-elle les blessures ?",
					"reponses": ["Oui, durant les cours encadrés", "Non, jamais", "Seulement si c'est grave", "Seulement le prof"],
					"correcte": "Oui, durant les cours encadrés",
					"explication": "La pratique libre demande souvent une assurance responsabilité civile personnelle."
				},
				{
					"question": "Peut-on faire du sport si on est dispensé ?",
					"reponses": ["Non, contre-indication médicale", "Oui, doucement", "Oui, en tant qu'arbitre", "Seulement du yoga"],
					"correcte": "Non, contre-indication médicale",
					"explication": "Une dispense médicale interdit la pratique pour protéger la santé de l'étudiant."
				}
			]
		},
		# 4. Service Administratif
		"service_admin": {
			"requis": {"competence": 20, "credibilite": 10},
			"recompense": {"competence": 10, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Services Administratifs. Vérifiez l'efficacité des procédures d'inscription, la gestion des bourses et la transparence des instances décisionnelles (CA, CFVU).",
			"questions": [
				{
					"question": "Qu'est-ce que les MCC ?",
					"reponses": ["Modalités de Contrôle des Connaissances", "Menu Cantine Chaud", "Master Court Cursus", "Mon Compte Caf"],
					"correcte": "Modalités de Contrôle des Connaissances",
					"explication": "Ce document officiel définit comment vous serez noté (partiels, contrôle continu...)."
				},
				{
					"question": "La présence aux TD (Travaux Dirigés) est-elle obligatoire ?",
					"reponses": ["Oui, sauf dispense", "Non, jamais", "Seulement la première fois", "Ça dépend de l'humeur"],
					"correcte": "Oui, sauf dispense",
					"explication": "Au-delà de 3 absences injustifiées, on peut être déclaré défaillant."
				},
				{
					"question": "Comment transférer son dossier vers une autre fac ?",
					"reponses": ["Demande de transfert départ/accueil", "Juste s'inscrire ailleurs", "Prendre ses papiers", "Ce n'est pas possible"],
					"correcte": "Demande de transfert départ/accueil",
					"explication": "Il faut l'accord des deux universités pour transférer le dossier administratif."
				},
				{
					"question": "Qui vote les règles de l'université ?",
					"reponses": ["Le Conseil d'Administration (CA)", "Le concierge", "Les étudiants seuls", "Le maire de la ville"],
					"correcte": "Le Conseil d'Administration (CA)",
					"explication": "Le CA, composé de profs, personnels et étudiants élus, vote le budget et les règles."
				}
			]
		},
		# 5. Infirmerie
		"infirmerie": {
			"requis": {"competence": 10, "credibilite": 15},
			"recompense": {"competence": 8, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit du Service de Santé (SSU). Assurez-vous du strict respect du secret médical, de la gestion sécurisée des déchets de soins (DASRI) et de l'accès gratuit aux soins.",
			"questions": [
				{
					"question": "Qu'est-ce que le Tiers Payant ?",
					"reponses": ["Ne pas avancer les frais médicaux", "Payer 1/3 du prix", "Payer pour 3 personnes", "Une aide au logement"],
					"correcte": "Ne pas avancer les frais médicaux",
					"explication": "Cela permet à l'assurance maladie et la mutuelle de payer directement le médecin."
				},
				{
					"question": "Peut-on voir une assistante sociale au SSU ?",
					"reponses": ["Oui, sur rendez-vous", "Non, c'est au CROUS", "Seulement pour les boursiers", "Jamais"],
					"correcte": "Oui, sur rendez-vous",
					"explication": "Les services de santé travaillent avec des assistantes sociales pour les difficultés de vie."
				},
				{
					"question": "L'infirmerie gère-t-elle les aménagements handicap ?",
					"reponses": ["Oui, avec le médecin", "Non, c'est la scolarité", "C'est le prof", "Il n'y en a pas"],
					"correcte": "Oui, avec le médecin",
					"explication": "Le médecin universitaire valide les besoins d'aménagement (tiers temps, secrétaire...)"
				},
				{
					"question": "Peut-on se faire dépister (IST) gratuitement ?",
					"reponses": ["Oui, c'est confidentiel", "Non, c'est payant", "Seulement le SIDA", "Il faut aller à l'hôpital"],
					"correcte": "Oui, c'est confidentiel",
					"explication": "Les CeGIDD et SSU proposent des dépistages gratuits et anonymes."
				}
			]
		},
		# 6. Matériel Informatique
		"batiment_informatique": {
			"requis": {"competence": 20, "credibilite": 5},
			"recompense": {"competence": 12, "credibilite": 5},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit du Parc Informatique. Vérifiez la sécurité du réseau (Wifi), la protection des données personnelles (RGPD) et le respect de la charte informatique par les usagers.",
			"questions": [
				{
					"question": "Qu'est-ce que le 'Phishing' ?",
					"reponses": ["Une arnaque par email (hameçonnage)", "Un logiciel de pêche", "Un virus qui efface tout", "Une mise à jour"],
					"correcte": "Une arnaque par email (hameçonnage)",
					"explication": "C'est une technique pour voler vos identifiants en se faisant passer pour un service officiel."
				},
				{
					"question": "Puis-je brancher mon PC perso sur le réseau filaire ?",
					"reponses": ["Souvent interdit (sécurité)", "Oui, aucun problème", "Seulement s'il est neuf", "Oui, avec un câble bleu"],
					"correcte": "Souvent interdit (sécurité)",
					"explication": "Pour protéger le réseau des virus externes, les ports Ethernet sont souvent restreints."
				},
				{
					"question": "À quoi sert l'ENT (Espace Numérique de Travail) ?",
					"reponses": ["Accéder aux notes, mails, cours", "Jouer en ligne", "Commander des pizzas", "Discuter avec le recteur"],
					"correcte": "Accéder aux notes, mails, cours",
					"explication": "C'est le portail unique pour tous les services numériques de l'étudiant."
				},
				{
					"question": "Un mot de passe sécurisé contient...",
					"reponses": ["Majuscules, chiffres, symboles", "Sa date de naissance", "123456", "Le nom de son chien"],
					"correcte": "Majuscules, chiffres, symboles",
					"explication": "La complexité du mot de passe retarde le piratage par force brute."
				}
			]
		},
		# 7. Chambre Étudiante
		"logement_crous": {
			"requis": {"competence": 15, "credibilite": 15},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Résidences Universitaires. Contrôlez la conformité des normes incendie, les règles de vie commune et les procédures légales d'entrée et de sortie des lieux.",
			"questions": [
				{
					"question": "Qu'est-ce que l'APL ?",
					"reponses": ["Aide Personnalisée au Logement", "Association Pour le Logement", "Assurance Privée Locative", "Avance Pour Loyer"],
					"correcte": "Aide Personnalisée au Logement",
					"explication": "C'est une aide financière de la CAF pour payer le loyer."
				},
				{
					"question": "L'assurance habitation est-elle obligatoire ?",
					"reponses": ["Oui, dès l'entrée", "Non, facultative", "Seulement pour le vol", "C'est le Crous qui l'a"],
					"correcte": "Oui, dès l'entrée",
					"explication": "Le locataire doit obligatoirement s'assurer contre les risques locatifs (incendie, dégât des eaux)."
				},
				{
					"question": "Peut-on modifier les meubles ?",
					"reponses": ["Non, on ne peut rien jeter", "Oui, tout changer", "Oui, peindre en rose", "On peut les vendre"],
					"correcte": "Non, on ne peut rien jeter",
					"explication": "Le mobilier appartient au CROUS et doit être présent et en bon état à la sortie."
				},
				{
					"question": "La taxe d'habitation est-elle due en Cité U ?",
					"reponses": ["Non, exonéré", "Oui, toujours", "Ça dépend de la ville", "Seulement si TV"],
					"correcte": "Non, exonéré",
					"explication": "Les résidences gérées par le CROUS (résidences universitaires) sont exonérées."
				}
			]
		},
		# 8. Orientation
		"orientation": {
			"requis": {"competence": 10, "credibilite": 10},
			"recompense": {"competence": 10, "credibilite": 5},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit du Service d'Orientation et Insertion. Évaluez la qualité de l'accompagnement des étudiants, la gestion administrative des stages et l'aide à la poursuite d'études.",
			"questions": [
				{
					"question": "Quelle est la différence entre Licence et Bachelor ?",
					"reponses": ["Licence = Diplôme d'État", "C'est pareil", "Bachelor est mieux", "Licence c'est en 2 ans"],
					"correcte": "Licence = Diplôme d'État",
					"explication": "La Licence est un diplôme national universitaire, le Bachelor est souvent un diplôme d'école privée."
				},
				{
					"question": "Qu'est-ce qu'une UE 'libre' ou 'ouverture' ?",
					"reponses": ["Une option hors filière", "Un cours gratuit", "Une pause", "Un examen facultatif"],
					"correcte": "Une option hors filière",
					"explication": "Elle permet de découvrir une autre discipline (langue, sport, culture) et rapporte des crédits."
				},
				{
					"question": "Le stage est-il rémunéré ?",
					"reponses": ["Oui, si > 2 mois", "Toujours", "Jamais", "Seulement en Master"],
					"correcte": "Oui, si > 2 mois",
					"explication": "La gratification est obligatoire pour tout stage supérieur à 2 mois (ou 44 jours)."
				},
				{
					"question": "Peut-on faire une année de césure ?",
					"reponses": ["Oui, pour projet pro ou personnel", "Non, interdit", "Seulement si malade", "C'est payer pour rien"],
					"correcte": "Oui, pour projet pro ou personnel",
					"explication": "La césure permet de suspendre ses études temporairement tout en gardant le statut étudiant."
				}
			]
		}
	}
}
