# DataMarseille.gd
extends Node

# Données pour le niveau DIFFICILE (Marseille)
# Pénalité QCM = -2.
# Pénalités internes aux bâtiments = -3 (Très punitif)

var data = {
	"difficulte": "difficile",
	"penalite_qcm": -2, 
	"batiments": {
		
		# --- TIER 1 : LE SEUL ACCÈS (Début de partie) ---
		# Requis : Comp 10 / Cred 8. C'est la seule porte d'entrée pour les profils faibles.
		
		"salle_de_sport": {
			"requis": {"competence": 10, "credibilite": 8}, # Accessible au Génie (Cred 8) de justesse
			"recompense": {"competence": 8, "credibilite": 5},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Inspection du Sport. [Niveau : Facile] Règles de sécurité pointues. Commencez ici.",
			"questions": [
				{
					"question": "Vous jouez au basket hors cours et vous vous cassez la jambe. Qui est responsable ?",
					"reponses": ["Vous (Votre assurance)", "L'université", "Le gardien", "La sécu"],
					"correcte": "Vous (Votre assurance)",
					"explication": "En 'pratique libre' (sans prof), vous jouez sous votre propre responsabilité civile."
				},
				{
					"question": "Combien de crédits (ECTS) rapporte le sport ?",
					"reponses": ["Ça dépend de la filière", "10 ECTS", "0 ECTS", "50 ECTS"],
					"correcte": "Ça dépend de la filière",
					"explication": "Chaque diplôme a ses propres règles. Vérifiez bien votre contrat pédagogique."
				},
				{
					"question": "Pour entrer en salle de muscu, il faut absolument...",
					"reponses": ["Une serviette", "De gros muscles", "Payer l'entrée", "Un coach"],
					"correcte": "Une serviette",
					"explication": "Question d'hygiène : on ne met pas sa transpiration sur les machines."
				},
				{
					"question": "Peut-on cumuler 3 sports notés pour gonfler sa moyenne ?",
					"reponses": ["Non, souvent limité à 1", "Oui, tant qu'on veut", "Non, aucun", "Seulement en L3"],
					"correcte": "Non, souvent limité à 1",
					"explication": "Généralement, une seule note de sport compte par semestre pour l'équité."
				}
			]
		},
		"orientation": {
			"requis": {"competence": 10, "credibilite": 12}, # Demande un peu plus de crédibilité que le sport
			"recompense": {"competence": 10, "credibilite": 5},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit des Cursus. [Niveau : Facile] Règles techniques sur les diplômes.",
			"questions": [
				{
					"question": "Combien de crédits ECTS faut-il pour avoir sa Licence ?",
					"reponses": ["180 ECTS", "60 ECTS", "100 ECTS", "300 ECTS"],
					"correcte": "180 ECTS",
					"explication": "C'est la norme européenne : 3 ans x 60 crédits = 180 crédits."
				},
				{
					"question": "L'entrée en Master 1 est-elle automatique ?",
					"reponses": ["Non, sélection sur dossier", "Oui, c'est de droit", "Tirage au sort", "Premier arrivé"],
					"correcte": "Non, sélection sur dossier",
					"explication": "Attention, la Licence ne garantit pas une place en Master. Il faut avoir un bon dossier."
				},
				{
					"question": "À partir de quand un stage doit-il être payé ?",
					"reponses": ["Après 2 mois (44 jours)", "1 semaine", "6 mois", "Dès le début"],
					"correcte": "Après 2 mois (44 jours)",
					"explication": "C'est la loi. En dessous de 2 mois, l'employeur n'est pas obligé de vous payer."
				},
				{
					"question": "C'est quoi le RNCP ?",
					"reponses": ["La liste des diplômes reconnus", "Une radio", "Un syndicat", "Un examen"],
					"correcte": "La liste des diplômes reconnus",
					"explication": "Le Répertoire National des Certifications Professionnelles garantit la valeur de votre diplôme."
				}
			]
		},

		# --- TIER 2 : LE MILIEU DE PARTIE (Requis 20+) ---
		
		"bibliotheque": {
			"requis": {"competence": 20, "credibilite": 15},
			"recompense": {"competence": 10, "credibilite": 10},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit Droits d'Auteur. [Niveau : Ardu] Ne trichez pas !",
			"questions": [
				{
					"question": "Copier un texte d'internet sans citer l'auteur, c'est...",
					"reponses": ["Du Plagiat (Grave)", "Pas grave", "Intelligent", "Un hommage"],
					"correcte": "Du Plagiat (Grave)",
					"explication": "C'est du vol de propriété intellectuelle. Cela peut mener à l'exclusion définitive."
				},
				{
					"question": "Que veut dire 'PEB' ?",
					"reponses": ["Prêt Entre Bibliothèques", "Petit Ecolier Bleu", "Prêt Bancaire", "Plan B"],
					"correcte": "Prêt Entre Bibliothèques",
					"explication": "Le service qui permet de faire venir un livre d'une autre ville."
				},
				{
					"question": "Peut-on scanner un livre entier à la photocopieuse ?",
					"reponses": ["Non, c'est illégal", "Oui, pratique", "Seulement s'il est vieux", "Oui si on paie"],
					"correcte": "Non, c'est illégal",
					"explication": "Droit d'auteur oblige : on ne peut copier qu'une petite partie (10% max)."
				},
				{
					"question": "Le livre que je veux est emprunté. Que faire ?",
					"reponses": ["Le réserver en ligne", "Attendre devant le rayon", "Laisser un mot", "Abandonner"],
					"correcte": "Le réserver en ligne",
					"explication": "Dès qu'il rentrera, il sera mis de côté pour vous et vous recevrez un mail."
				}
			]
		},
		"logement_crous": {
			"requis": {"competence": 20, "credibilite": 20},
			"recompense": {"competence": 10, "credibilite": 10},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit Juridique Logement. [Niveau : Ardu] Connaissez vos droits.",
			"questions": [
				{
					"question": "Quand récupère-t-on sa caution après le départ ?",
					"reponses": ["Sous 1 à 2 mois max", "6 mois", "Tout de suite", "Jamais"],
					"correcte": "Sous 1 à 2 mois max",
					"explication": "La loi laisse 1 mois au Crous (2 mois si dégradations) pour vous rendre l'argent."
				},
				{
					"question": "Qui paie la Taxe d'Habitation en résidence Crous ?",
					"reponses": ["Personne (Exonéré)", "L'étudiant", "Les parents", "Le maire"],
					"correcte": "Personne (Exonéré)",
					"explication": "Privilège des résidences universitaires : pas de taxe d'habitation !"
				},
				{
					"question": "Le logement est-il garanti pour toute la durée des études ?",
					"reponses": ["Non, faut refaire le dossier chaque année", "Oui, garanti", "Seulement en Master", "C'est à vie"],
					"correcte": "Non, faut refaire le dossier chaque année",
					"explication": "Attention ! Il faut refaire sa demande DSE tous les ans, sinon vous perdez votre chambre."
				},
				{
					"question": "Peut-on changer de chambre si le voisin est bruyant ?",
					"reponses": ["Oui, sur demande justifiée", "Non, interdit", "On échange les clés nous-mêmes", "Seulement la nuit"],
					"correcte": "Oui, sur demande justifiée",
					"explication": "C'est possible administrativement, mais cela dépend des places disponibles."
				}
			]
		},

		# --- TIER 3 : LE MUR (Requis 30-40) ---
		
		"resto_u": {
			"requis": {"competence": 30, "credibilite": 30},
			"recompense": {"competence": 10, "credibilite": 10},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Inspection Hygiène Stricte. [Niveau : Critique] Températures et règles.",
			"questions": [
				{
					"question": "À quelle température minimum doit être le plat chaud ?",
					"reponses": ["+63°C", "+50°C", "+100°C", "+20°C"],
					"correcte": "+63°C",
					"explication": "C'est la norme HACCP. En dessous, les bactéries se développent : on jette le plat."
				},
				{
					"question": "Faut-il se laver les mains avant de manger au RU ?",
					"reponses": ["Oui, c'est la base de l'hygiène", "Non, interdit", "Seulement le personnel", "Si on est malade"],
					"correcte": "Oui, c'est la base de l'hygiène",
					"explication": "Dans une collectivité, le lavage des mains est la meilleure barrière contre les virus."
				},
				{
					"question": "Si je n'utilise pas mon argent Izly pendant 1 an, il disparaît ?",
					"reponses": ["Non, il reste disponible", "Oui, perdu", "Il va au resto", "Il est donné aux pauvres"],
					"correcte": "Non, il reste disponible",
					"explication": "Votre argent vous appartient. Le solde reste sur votre compte tant qu'il est actif."
				},
				{
					"question": "Faut-il jeter les fourchettes à la poubelle ?",
					"reponses": ["Non ! On les lave", "Oui, c'est du plastique", "Seulement les couteaux", "Peu importe"],
					"correcte": "Non ! On les lave",
					"explication": "Attention à la plonge magnétique ! Les couverts en métal sont lavés et réutilisés."
				}
			]
		},
		"batiment_informatique": {
			"requis": {"competence": 40, "credibilite": 30},
			"recompense": {"competence": 10, "credibilite": 5},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit RGPD. [Niveau : Critique] Vos données personnelles.",
			"questions": [
				{
					"question": "Une adresse IP, est-ce une donnée personnelle ?",
					"reponses": ["Oui", "Non", "Juste des chiffres", "Ça dépend de la météo"],
					"correcte": "Oui",
					"explication": "Oui ! Car elle permet de vous identifier indirectement. Elle est protégée par la loi (RGPD)."
				},
				{
					"question": "WPA2 / WPA3, ça veut dire quoi ?",
					"reponses": ["Sécurité du Wifi", "Vitesse du PC", "Taille de l'écran", "Marque du clavier"],
					"correcte": "Sécurité du Wifi",
					"explication": "C'est le protocole qui crypte votre connexion sans fil pour que personne ne vous espionne."
				},
				{
					"question": "Vous recevez un mail du 'Président' qui demande votre mot de passe...",
					"reponses": ["Arnaque ! Je regarde l'adresse mail", "Je lui donne", "Je réponds vite", "J'ouvre la pièce jointe"],
					"correcte": "Arnaque ! Je regarde l'adresse mail",
					"explication": "C'est du 'Spoofing'. Les pirates se font passer pour des chefs. Regardez toujours l'expéditeur réel."
				},
				{
					"question": "Combien de temps la fac garde-t-elle l'historique de vos connexions ?",
					"reponses": ["1 an (Loi)", "1 jour", "Jamais", "10 ans"],
					"correcte": "1 an (Loi)",
					"explication": "C'est une obligation légale (antiterrorisme). Les fournisseurs d'accès doivent garder les traces 1 an."
				}
			]
		},

		# --- TIER 4 : LE FINAL (Requis 50+) ---
		# Très difficile à atteindre sans avoir tout réussi avant
		
		"infirmerie": {
			"requis": {"competence": 50, "credibilite": 40},
			"recompense": {"competence": 10, "credibilite": 15},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit Urgences Vitales. [Niveau : Infernal] Situations graves.",
			"questions": [
				{
					"question": "Où jeter une aiguille usagée (DASRI) ?",
					"reponses": ["Dans la boîte jaune spéciale", "Poubelle noire", "Dans l'évier", "Par terre"],
					"correcte": "Dans la boîte jaune spéciale",
					"explication": "Déchets d'Activités de Soins à Risques Infectieux. Ils doivent être incinérés spécifiquement."
				},
				{
					"question": "Le médecin de la fac peut-il devenir mon médecin traitant ?",
					"reponses": ["Non, c'est rare", "Oui, toujours", "Obligatoire", "Jamais"],
					"correcte": "Non, c'est rare",
					"explication": "Le SSU fait de la prévention et du dépannage, il ne remplace pas votre médecin de famille."
				},
				{
					"question": "Quel est le numéro d'urgence européen (gratuit) ?",
					"reponses": ["112", "15", "18", "911"],
					"correcte": "112",
					"explication": "À connaître par cœur ! Il marche partout en Europe, même sans crédit ou sans réseau."
				},
				{
					"question": "Je veux un tiers-temps pour les partiels. Qui aller voir ?",
					"reponses": ["Le médecin du SSU", "Le prof", "La scolarité", "Personne"],
					"correcte": "Le médecin du SSU",
					"explication": "C'est une procédure médicale stricte. Il faut un avis officiel du médecin agréé."
				}
			]
		},
		"service_admin": {
			"requis": {"competence": 55, "credibilite": 55},
			"recompense": {"competence": 20, "credibilite": 20},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Le Conseil d'Administration. [Niveau : Infernal] Le sommet du pouvoir.",
			"questions": [
				{
					"question": "Quelle commission s'occupe de la vie étudiante et sociale ?",
					"reponses": ["La CFVU", "Le CA", "Le CROUS", "Le BDE"],
					"correcte": "La CFVU",
					"explication": "Commission de la Formation et de la Vie Universitaire. C'est là que se décident les aides sociales."
				},
				{
					"question": "Qui vote le budget de toute l'université ?",
					"reponses": ["Le CA (Conseil d'Administration)", "Les étudiants", "Le ministre", "Le comptable"],
					"correcte": "Le CA (Conseil d'Administration)",
					"explication": "C'est l'instance suprême qui décide de la stratégie politique et financière."
				},
				{
					"question": "Qui juge les fraudes aux examens ?",
					"reponses": ["La section disciplinaire", "Le prof", "La police", "Le délégué"],
					"correcte": "La section disciplinaire",
					"explication": "C'est un véritable tribunal interne. Attention, ils peuvent vous interdire de passer tout examen pendant 5 ans."
				},
				{
					"question": "J'ai eu 8/20. Puis-je voir ma copie ?",
					"reponses": ["Oui, c'est un droit", "Non, c'est définitif", "En payant", "Seulement si < 5"],
					"correcte": "Oui, c'est un droit",
					"explication": "Vous avez le droit de consulter votre copie pour comprendre vos erreurs et vérifier le comptage des points."
				}
			]
		}
	}
}
