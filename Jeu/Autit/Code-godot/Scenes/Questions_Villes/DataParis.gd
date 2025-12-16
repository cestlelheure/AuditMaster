# DataParis.gd
extends Node

# Données pour le niveau MOYEN (Paris)
# Pénalité QCM = -1.

var data = {
	"difficulte": "moyen",
	"penalite_qcm": -1, 
	"batiments": {
		
		# --- TIER 1 : LE DÉMARRAGE (Accessibles à tous) ---
		# Requis : Competence <= 10, Credibilite <= 8 (Pour le Génie)
		
		"salle_de_sport": {
			"requis": {"competence": 10, "credibilite": 7}, # Accessible au Génie (Cred 8)
			"recompense": {"competence": 8, "credibilite": 8}, # Boost pour la suite
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Sportifs. [Niveau : Débutant] Commencez par ici pour obtenir vos premiers points.",
			"questions": [
				{
					"question": "Vous contrôlez le dossier d'un athlète olympique. Quel est son statut ?",
					"reponses": ["SHN (Sportif de Haut Niveau)", "VIP", "Super Étudiant", "Dispensé"],
					"correcte": "SHN (Sportif de Haut Niveau)",
					"explication": "Ce statut spécial permet d'aménager l'emploi du temps pour s'entraîner et étudier."
				},
				{
					"question": "Pour valider le sport et avoir une note, il faut...",
					"reponses": ["Venir aux cours et passer l'éval", "Juste s'inscrire", "Gagner un match", "Payer"],
					"correcte": "Venir aux cours et passer l'éval",
					"explication": "Le sport est une matière comme les autres : la présence et l'évaluation sont obligatoires."
				},
				{
					"question": "Un étudiant se blesse en jouant au foot tout seul le dimanche. Qui paie ?",
					"reponses": ["Lui (Son assurance perso)", "La fac", "Le prof", "Personne"],
					"correcte": "Lui (Son assurance perso)",
					"explication": "Si ce n'est pas un cours officiel avec un prof, l'université n'est pas responsable."
				},
				{
					"question": "Un étudiant dispensé de sport veut arbitrer le match. Vous acceptez ?",
					"reponses": ["Non, dispense = repos complet", "Oui, c'est sympa", "Oui, s'il reste assis", "Seulement s'il a un sifflet"],
					"correcte": "Non, dispense = repos complet",
					"explication": "Juridiquement, un dispensé ne doit pas être sur le terrain, même pour arbitrer."
				}
			]
		},
		
		# --- TIER 2 : INTERMÉDIAIRE (Requis 15-20) ---
		# Accessibles après avoir réussi la Salle de Sport
		
		"orientation": {
			"requis": {"competence": 15, "credibilite": 12},
			"recompense": {"competence": 10, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Diplômes. [Niveau : Intermédiaire] Vérifiez ce que valent les études.",
			"questions": [
				{
					"question": "Quelle est la différence entre une Licence et un Bachelor privé ?",
					"reponses": ["Licence = Diplôme d'État reconnu", "C'est pareil", "Le Bachelor est mieux", "La Licence c'est en 2 ans"],
					"correcte": "Licence = Diplôme d'État reconnu",
					"explication": "Attention aux écoles privées ! Seule la Licence universitaire est un diplôme national garanti par l'État."
				},
				{
					"question": "C'est quoi une UE 'Libre' dans l'emploi du temps ?",
					"reponses": ["Une option découverte (Sport, Langue...)", "Un cours où on fait ce qu'on veut", "Une heure de pause", "Un cours gratuit"],
					"correcte": "Une option découverte (Sport, Langue...)",
					"explication": "C'est une matière obligatoire mais au choix, pour s'ouvrir à d'autres disciplines."
				},
				{
					"question": "Vous contrôlez un stage de 3 mois. L'étudiant doit-il être payé ?",
					"reponses": ["Oui, gratification obligatoire", "Non, pas forcément", "Seulement s'il travaille bien", "Jamais"],
					"correcte": "Oui, gratification obligatoire",
					"explication": "Au-delà de 2 mois de stage, l'entreprise est obligée de verser une gratification mensuelle."
				},
				{
					"question": "Un étudiant veut faire une pause d'un an dans ses études. Possible ?",
					"reponses": ["Oui, ça s'appelle une Césure", "Non, il doit démissionner", "Seulement s'il est malade", "C'est interdit"],
					"correcte": "Oui, ça s'appelle une Césure",
					"explication": "La césure est un droit. On garde sa place et son statut étudiant pendant cette pause."
				}
			]
		},
		"bibliotheque": {
			"requis": {"competence": 20, "credibilite": 20},
			"recompense": {"competence": 12, "credibilite": 12},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit du Réseau BU. [Niveau : Intermédiaire] Testez les services avancés.",
			"questions": [
				{
					"question": "Un étudiant cherche un livre qui est dans une autre ville. Que proposez-vous ?",
					"reponses": ["Le faire venir (PEB)", "D'aller le chercher en train", "D'abandonner", "De le photocopier"],
					"correcte": "Le faire venir (PEB)",
					"explication": "Le Prêt Entre Bibliothèques (PEB) permet de commander un livre n'importe où en France."
				},
				{
					"question": "C'est quoi le SUDOC ?",
					"reponses": ["Le catalogue national des livres", "Un vent du sud", "Un logiciel de maths", "Le nom du directeur"],
					"correcte": "Le catalogue national des livres",
					"explication": "C'est la base de données qui liste tous les livres de toutes les universités françaises."
				},
				{
					"question": "Un étudiant veut réserver une salle de travail pour la journée entière. Verdict ?",
					"reponses": ["Non, limité à quelques heures", "Oui, pas de souci", "Oui, s'il paie", "C'est interdit de réserver"],
					"correcte": "Non, limité à quelques heures",
					"explication": "Pour que tout le monde puisse en profiter, la réservation des box est limitée (ex: 4h max)."
				},
				{
					"question": "Vous voyez quelqu'un surligner au fluo dans un livre. Réaction ?",
					"reponses": ["Interdit ! On ne dégrade pas", "C'est bien, il travaille", "S'il utilise un crayon ça va", "Pas grave"],
					"correcte": "Interdit ! On ne dégrade pas",
					"explication": "Les livres sont pour tout le monde. On ne doit jamais écrire dessus, même au crayon."
				}
			]
		},

		# --- TIER 3 : AVANCÉ (Requis 25-35) ---
		
		"resto_u": {
			"requis": {"competence": 25, "credibilite": 25},
			"recompense": {"competence": 12, "credibilite": 12},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de gestion du CROUS. [Niveau : Confirmé] Qui gère quoi ?",
			"questions": [
				{
					"question": "C'est quoi le CROUS exactement ?",
					"reponses": ["L'organisme qui gère la vie étudiante", "Le nom du resto", "Une marque de nourriture", "Le conseil des profs"],
					"correcte": "L'organisme qui gère la vie étudiante",
					"explication": "C'est l'établissement public qui s'occupe des bourses, des logements et des restos U."
				},
				{
					"question": "Peut-on dépenser 100€ d'un coup avec sa carte Izly ?",
					"reponses": ["Non, il y a un plafond (30€)", "Oui, pas de limite", "Oui, si on a l'argent", "Seulement le soir"],
					"correcte": "Non, il y a un plafond (30€)",
					"explication": "Par sécurité, on ne peut pas dépenser plus d'un certain montant par jour (souvent 30€)."
				},
				{
					"question": "Le système 'Repas à points', comment ça marche ?",
					"reponses": ["Chaque plat vaut des points", "On gagne des cadeaux", "C'est un concours", "On note les plats"],
					"correcte": "Chaque plat vaut des points",
					"explication": "Pour faire un repas complet, on additionne les points des plats (Entrée + Plat + Dessert = 6 pts)."
				},
				{
					"question": "Un étudiant de Lyon veut manger au RU de Paris. Peut-il ?",
					"reponses": ["Oui, sa carte marche partout", "Non, c'est régional", "Il faut refaire une carte", "Seulement s'il paie cash"],
					"correcte": "Oui, sa carte marche partout",
					"explication": "Le système est national. Votre carte étudiante fonctionne dans tous les RU de France."
				}
			]
		},
		"infirmerie": {
			"requis": {"competence": 30, "credibilite": 30},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit Médical. [Niveau : Confirmé] Les aides spéciales.",
			"questions": [
				{
					"question": "C'est quoi le 'Tiers Payant' chez le médecin ?",
					"reponses": ["On n'avance pas l'argent", "On paie 1/3 du prix", "On paie pour 3 personnes", "Une aide au logement"],
					"correcte": "On n'avance pas l'argent",
					"explication": "La Sécu et la mutuelle paient directement le médecin. L'étudiant ne sort pas sa CB."
				},
				{
					"question": "Un étudiant a des gros soucis d'argent. Qui voir à l'infirmerie ?",
					"reponses": ["L'assistante sociale", "Le médecin", "L'agent de sécurité", "Le directeur"],
					"correcte": "L'assistante sociale",
					"explication": "Les assistantes sociales font des permanences pour aider les étudiants en difficulté financière."
				},
				{
					"question": "Un étudiant handicapé a besoin de plus de temps pour les examens. Qui décide ?",
					"reponses": ["Le médecin de la fac", "Le prof", "L'étudiant lui-même", "Le président"],
					"correcte": "Le médecin de la fac",
					"explication": "Seul le médecin universitaire peut valider un 'Tiers Temps' (temps supplémentaire)."
				},
				{
					"question": "Peut-on se faire dépister (IST/SIDA) gratuitement ?",
					"reponses": ["Oui, c'est gratuit et anonyme", "Non, c'est payant", "Il faut aller à l'hôpital", "Seulement si on est malade"],
					"correcte": "Oui, c'est gratuit et anonyme",
					"explication": "La prévention est une priorité. Les tests sont accessibles à tous sans payer."
				}
			]
		},
		"logement_crous": {
			"requis": {"competence": 35, "credibilite": 35},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Contrats. [Niveau : Difficile] Aides et obligations.",
			"questions": [
				{
					"question": "L'aide au logement de la CAF s'appelle...",
					"reponses": ["APL (Aide Personnalisée)", "TVA", "RSA", "Pôle Emploi"],
					"correcte": "APL (Aide Personnalisée)",
					"explication": "C'est l'aide principale pour payer son loyer. Presque tous les étudiants y ont droit."
				},
				{
					"question": "Faut-il une assurance habitation pour une chambre Crous ?",
					"reponses": ["Oui, obligatoire", "Non, c'est inclus", "Seulement si on a une télé", "Pas besoin"],
					"correcte": "Oui, obligatoire",
					"explication": "Comme pour tout appartement, il faut s'assurer contre les incendies et dégâts des eaux."
				},
				{
					"question": "Un étudiant veut jeter la chaise du bureau. Peut-il ?",
					"reponses": ["Non, les meubles appartiennent à l'État", "Oui s'il en rachète une", "Oui c'est moche", "Il fait ce qu'il veut"],
					"correcte": "Non, les meubles appartiennent à l'État",
					"explication": "Le mobilier est fourni et doit rester dans la chambre en bon état."
				},
				{
					"question": "Doit-on payer la Taxe d'Habitation en Cité U ?",
					"reponses": ["Non, exonéré", "Oui, tout le monde paie", "Seulement les riches", "Ça dépend de la ville"],
					"correcte": "Non, exonéré",
					"explication": "Bonne nouvelle : les chambres en résidence universitaire ne sont pas soumises à cet impôt."
				}
			]
		},
		
		# --- TIER 4 : EXPERT (Fin de jeu) ---

		"service_admin": {
			"requis": {"competence": 40, "credibilite": 40},
			"recompense": {"competence": 20, "credibilite": 20},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de la Direction. [Niveau : Expert] Les règles suprêmes.",
			"questions": [
				{
					"question": "C'est quoi les 'MCC' ?",
					"reponses": ["Les règles des examens (Comment on est noté)", "Une marque de café", "Le menu de la cantine", "Mon Compte Caf"],
					"correcte": "Les règles des examens (Comment on est noté)",
					"explication": "C'est le document officiel qui dit si vous êtes en contrôle continu ou en partiel."
				},
				{
					"question": "Est-ce grave de sécher les TD (Travaux Dirigés) ?",
					"reponses": ["Oui, au bout de 3 on est 'Défaillant'", "Non, c'est pas grave", "Seulement si le prof fait l'appel", "On s'en fiche"],
					"correcte": "Oui, au bout de 3 on est 'Défaillant'",
					"explication": "Attention : être défaillant signifie 0/20 et pas de diplôme à la fin de l'année."
				},
				{
					"question": "Un étudiant veut changer de fac. Il suffit de s'inscrire ailleurs ?",
					"reponses": ["Non, il faut demander le transfert de dossier", "Oui, c'est automatique", "Il faut juste déménager", "C'est impossible"],
					"correcte": "Non, il faut demander le transfert de dossier",
					"explication": "L'ancienne fac doit envoyer le dossier officiel à la nouvelle. C'est une procédure obligatoire."
				},
				{
					"question": "Qui vote le budget et les règles de la fac ?",
					"reponses": ["Le Conseil d'Administration (CA)", "Le maire", "Les étudiants", "Le concierge"],
					"correcte": "Le Conseil d'Administration (CA)",
					"explication": "C'est le 'parlement' de l'université, où siègent des profs et des étudiants élus."
				}
			]
		},
		"batiment_informatique": {
			"requis": {"competence": 45, "credibilite": 35},
			"recompense": {"competence": 20, "credibilite": 20},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit Cybersécurité. [Niveau : Expert] Les pièges du net.",
			"questions": [
				{
					"question": "C'est quoi le 'Phishing' (Hameçonnage) ?",
					"reponses": ["Un faux mail pour voler vos mots de passe", "Un logiciel de pêche", "Un virus", "Une mise à jour"],
					"correcte": "Un faux mail pour voler vos mots de passe",
					"explication": "Méfiez-vous des mails qui demandent vos codes, même s'ils ressemblent à ceux de la fac."
				},
				{
					"question": "Peut-on brancher son PC portable sur la prise réseau murale ?",
					"reponses": ["Souvent non, c'est bloqué", "Oui, ça marche direct", "Oui, avec un câble bleu", "Il faut demander la clé"],
					"correcte": "Souvent non, c'est bloqué",
					"explication": "Pour éviter les virus, les prises filaires sont souvent désactivées pour les ordis personnels."
				},
				{
					"question": "L'ENT (Espace Numérique), ça sert à quoi ?",
					"reponses": ["Tout faire (Notes, Mails, Cours)", "Juste voir les notes", "Rien du tout", "Commander des pizzas"],
					"correcte": "Tout faire (Notes, Mails, Cours)",
					"explication": "C'est votre bureau virtuel. Tout passe par là, c'est le site le plus important."
				},
				{
					"question": "Un bon mot de passe, c'est...",
					"reponses": ["Long avec chiffres et symboles", "Sa date de naissance", "123456", "Le prénom du chat"],
					"correcte": "Long avec chiffres et symboles",
					"explication": "Plus c'est complexe, plus c'est dur à pirater. Ne mettez jamais des infos personnelles."
				}
			]
		}
	}
}
