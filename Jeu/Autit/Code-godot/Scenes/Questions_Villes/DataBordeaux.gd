# DataBordeaux.gd
extends Node

var data = {
	"difficulte": "facile",
	"penalite_qcm": 0, 
	"batiments": {
		
		# --- TIER 1 : LES MISSIONS DE DÉPART (Accessibles à tous) ---
		# Requis très bas (Comp <= 10, Cred <= 8) pour que le Génie puisse entrer.
		
		"salle_de_sport": {
			"requis": {"competence": 8, "credibilite": 5}, # Très facile (Le Génie a 8)
			"recompense": {"competence": 5, "credibilite": 8}, # Boost la crédibilité pour la suite
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Inspection du Sport. [Niveau : Débutant] Idéal pour votre première mission. Risque faible.",
			"questions": [
				{
					"question": "Vous contrôlez l'accès à la piscine. Est-ce ouvert aux étudiants ?",
					"reponses": ["Oui, sur des créneaux réservés", "Non, interdit aux étudiants", "Seulement s'ils savent plonger", "C'est réservé aux profs"],
					"correcte": "Oui, sur des créneaux réservés",
					"explication": "Le sport universitaire (SUAPS) négocie souvent des accès gratuits ou réduits à la piscine."
				},
				{
					"question": "Un étudiant demande si le sport compte dans sa moyenne. Réponse ?",
					"reponses": ["Oui, souvent en 'Bonus'", "Non, ça sert à rien", "Seulement si tu gagnes", "Ça fait baisser la moyenne"],
					"correcte": "Oui, souvent en 'Bonus'",
					"explication": "La pratique notée du sport apporte souvent des points bonus (ou une note d'UE) dans la moyenne."
				},
				{
					"question": "Pour emprunter une raquette de tennis, que doit laisser l'étudiant ?",
					"reponses": ["Sa carte étudiante (Caution)", "Ses chaussures", "50 euros", "Rien du tout"],
					"correcte": "Sa carte étudiante (Caution)",
					"explication": "Laisser sa carte en caution est la procédure standard pour garantir le retour du matériel."
				},
				{
					"question": "Inspection des vestiaires : quel équipement est obligatoire ?",
					"reponses": ["Des douches fonctionnelles", "Un sauna", "Une télé", "Un distributeur de boissons"],
					"correcte": "Des douches fonctionnelles",
					"explication": "L'hygiène est primordiale : les étudiants doivent pouvoir se laver après le cours."
				}
			]
		},
		"orientation": {
			"requis": {"competence": 10, "credibilite": 8}, # Accessible de justesse au début
			"recompense": {"competence": 8, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit du Service Orientation. [Niveau : Facile] Parfait pour gagner de l'expérience rapidement.",
			"questions": [
				{
					"question": "Un étudiant part en stage demain mais n'a pas signé sa convention. Que dites-vous ?",
					"reponses": ["Interdit de partir (Pas d'assurance)", "C'est bon, il la signera après", "Il peut y aller s'il est payé", "Juste un accord oral suffit"],
					"correcte": "Interdit de partir (Pas d'assurance)",
					"explication": "Sans convention signée AVANT le début, l'étudiant n'est pas couvert en cas d'accident."
				},
				{
					"question": "Vous vérifiez les dossiers de Césure. À quoi sert ce statut ?",
					"reponses": ["Faire une pause d'un an utile", "C'est pour redoubler sans payer", "C'est des vacances payées", "Ça sert à arrêter les cours"],
					"correcte": "Faire une pause d'un an utile",
					"explication": "La césure permet de suspendre ses études (projet pro ou personnel) tout en restant étudiant."
				},
				{
					"question": "On vous parle des 'Alumni'. Qui devez-vous contacter ?",
					"reponses": ["Les anciens élèves diplômés", "Les nouveaux inscrits", "Les profs de sport", "Les étudiants étrangers"],
					"correcte": "Les anciens élèves diplômés",
					"explication": "Le réseau des anciens (Alumni) est vital pour aider les étudiants à trouver du travail."
				},
				{
					"question": "Le service organise un 'Job Dating'. Quel est le principe ?",
					"reponses": ["Entretiens d'embauche express", "Rencontres amoureuses", "Cours de cuisine", "Distribution de flyers"],
					"correcte": "Entretiens d'embauche express",
					"explication": "Ce sont des sessions rapides pour rencontrer des recruteurs et trouver un stage ou un emploi."
				}
			]
		},

		# --- TIER 2 : MISSIONS INTERMÉDIAIRES (Requis 15-20) ---
		# Accessibles après avoir réussi le Tier 1

		"resto_u": {
			"requis": {"competence": 15, "credibilite": 15},
			"recompense": {"competence": 10, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Inspection du Resto U. [Niveau : Intermédiaire] Assurez-vous d'avoir fait vos preuves ailleurs avant.",
			"questions": [
				{
					"question": "Vous voyez un étudiant laisser son plateau sur la table. Est-ce conforme ?",
					"reponses": ["Non, il doit débarrasser et trier", "Oui, il y a des serveurs", "Oui, si c'est sale", "Peu importe"],
					"correcte": "Non, il doit débarrasser et trier",
					"explication": "Au RU, chacun est responsable de rapporter son plateau et de trier ses déchets."
				},
				{
					"question": "Vous comptez les points du plateau d'un étudiant. Le repas standard c'est...",
					"reponses": ["6 points (Plat + périphériques)", "10 points", "Tout à volonté", "Juste le plat"],
					"correcte": "6 points (Plat + périphériques)",
					"explication": "La formule sociale correspond généralement à 6 points (ex: Plat = 4pts, Entrée = 1pt, Dessert = 1pt)."
				},
				{
					"question": "Une personne non-étudiante veut manger. Vous l'autorisez ?",
					"reponses": ["Oui, mais elle paie plus cher", "Non, interdit", "Oui, c'est gratuit pour elle", "Seulement si elle est sympa"],
					"correcte": "Oui, mais elle paie plus cher",
					"explication": "Les passagers extérieurs sont acceptés mais paient le tarif réel (non subventionné)."
				},
				{
					"question": "Un étudiant cherche de l'eau. Que lui montrez-vous ?",
					"reponses": ["La fontaine à eau gratuite", "La caisse pour acheter une bouteille", "Les toilettes", "La sortie"],
					"correcte": "La fontaine à eau gratuite",
					"explication": "L'accès à l'eau potable doit être gratuit et libre dans tous les lieux de restauration."
				}
			]
		},
		"bibliotheque": {
			"requis": {"competence": 18, "credibilite": 18},
			"recompense": {"competence": 12, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de la Bibliothèque. [Niveau : Intermédiaire] Demande de la rigueur et une bonne réputation.",
			"questions": [
				{
					"question": "Un étudiant veut emprunter un livre mais a oublié sa carte. Verdict ?",
					"reponses": ["Refusé, carte obligatoire", "Accepté avec sa bonne tête", "Accepté avec son permis", "Il peut prendre le livre"],
					"correcte": "Refusé, carte obligatoire",
					"explication": "La carte étudiante est la seule clé pour valider informatiquement un prêt."
				},
				{
					"question": "Un groupe parle fort dans la salle de lecture. Que faites-vous ?",
					"reponses": ["Direction les salles de groupe (Box)", "Rien", "Vous criez aussi", "Vous les virez dehors"],
					"correcte": "Direction les salles de groupe (Box)",
					"explication": "Les salles de lecture sont silencieuses. Les travaux de groupe se font dans des box fermés."
				},
				{
					"question": "Un étudiant demande quel Wifi utiliser. Lequel est sécurisé ?",
					"reponses": ["Eduroam", "FreeWifi", "Wifi Public", "Le partage de connexion"],
					"correcte": "Eduroam",
					"explication": "Eduroam est le réseau sécurisé officiel des universités (fonctionne partout dans le monde)."
				},
				{
					"question": "Un livre est rendu avec 5 jours de retard. Quelle sanction ?",
					"reponses": ["5 jours sans pouvoir emprunter", "5 euros d'amende", "Exclusion de la fac", "Aucune sanction"],
					"correcte": "5 jours sans pouvoir emprunter",
					"explication": "La règle est simple : jours de retard = jours de suspension de prêt."
				}
			]
		},
		"logement_crous": {
			"requis": {"competence": 22, "credibilite": 25},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Visite des Résidences. [Niveau : Confirmé] Attention, cette zone demande de l'expérience.",
			"questions": [
				{
					"question": "Vous entendez un chien aboyer dans une chambre. Est-ce autorisé ?",
					"reponses": ["Non, animaux interdits", "Oui, si c'est un petit chien", "Oui, tout est autorisé", "Seulement les chats"],
					"correcte": "Non, animaux interdits",
					"explication": "Pour l'hygiène et le bruit, les animaux sont interdits en résidence universitaire (sauf guide)."
				},
				{
					"question": "Un étudiant repeint sa chambre en noir. Vous validez ?",
					"reponses": ["Non, interdiction de modifier les murs", "Oui, c'est joli", "Oui, s'il paie la peinture", "Peu importe"],
					"correcte": "Non, interdiction de modifier les murs",
					"explication": "On ne touche pas aux murs ni aux sols. Le logement doit rester neutre pour le suivant."
				},
				{
					"question": "Un locataire héberge son cousin pour 2 mois. Verdict ?",
					"reponses": ["Interdit (Occupation durable)", "Autorisé", "Autorisé s'il paie", "C'est sympa"],
					"correcte": "Interdit (Occupation durable)",
					"explication": "L'hébergement temporaire (une nuit) est toléré, mais pas l'installation durable d'une autre personne."
				},
				{
					"question": "Inspection des poubelles : tout est mélangé. Que dites-vous ?",
					"reponses": ["Le tri sélectif est obligatoire", "C'est pas grave", "Brûlez tout", "Jetez par la fenêtre"],
					"correcte": "Le tri sélectif est obligatoire",
					"explication": "Les résidences disposent de locaux de tri. Les étudiants doivent respecter l'environnement."
				}
			]
		},

		# --- TIER 3 : LES EXPERTS (Fin de partie) ---
		
		"batiment_informatique": {
			"requis": {"competence": 30, "credibilite": 30},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit Informatique. [Niveau : Expert] Testez si les étudiants protègent bien leurs données.",
			"questions": [
				{
					"question": "Vous trouvez une clé USB par terre. Que faites-vous ?",
					"reponses": ["Ne surtout pas la brancher (Virus)", "Regarder les photos dessus", "La formater", "La garder pour vous"],
					"correcte": "Ne surtout pas la brancher (Virus)",
					"explication": "Une clé inconnue est le meilleur moyen d'infecter tout le réseau de la fac."
				},
				{
					"question": "Un étudiant veut imprimer 500 pages. Est-ce gratuit ?",
					"reponses": ["Non, il y a souvent un quota payant", "Oui, tout est gratuit", "C'est interdit d'imprimer", "Oui si c'est en noir et blanc"],
					"correcte": "Non, il y a souvent un quota payant",
					"explication": "L'impression a un coût. Les facs utilisent des systèmes de quotas (ex: Corep)."
				},
				{
					"question": "Où l'étudiant doit-il aller pour rendre ses devoirs en ligne ?",
					"reponses": ["Sur Moodle (Plateforme cours)", "Par mail perso", "Sur Facebook", "Sur Discord"],
					"correcte": "Sur Moodle (Plateforme cours)",
					"explication": "Moodle est la plateforme officielle pour récupérer les cours et déposer les devoirs."
				},
				{
					"question": "À quoi sert le VPN de l'université ?",
					"reponses": ["Accéder aux ressources depuis chez soi", "Cacher son adresse IP", "Pirater des films", "Jouer en ligne"],
					"correcte": "Accéder aux ressources depuis chez soi",
					"explication": "Le VPN permet d'être reconnu comme 'étudiant' depuis la maison pour accéder aux revues scientifiques."
				}
			]
		},
		"service_admin": {
			"requis": {"competence": 35, "credibilite": 35},
			"recompense": {"competence": 20, "credibilite": 20},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit Administratif. [Niveau : Expert] Vérifiez la gestion financière. Ne vous trompez pas.",
			"questions": [
				{
					"question": "Un étudiant a perdu sa carte Izly. Que doit-il faire tout de suite ?",
					"reponses": ["Faire opposition sur Internet", "Appeler la police", "Rien, tant pis", "Pleurer"],
					"correcte": "Faire opposition sur Internet",
					"explication": "Comme une carte bancaire, il faut bloquer le compte immédiatement pour ne pas se faire voler son solde."
				},
				{
					"question": "À quel rythme la bourse est-elle versée ?",
					"reponses": ["Tous les mois", "Une fois par an", "Tous les 3 mois", "Quand ils ont le temps"],
					"correcte": "Tous les mois",
					"explication": "Le Crous verse la bourse mensuellement (généralement sur 10 mois)."
				},
				{
					"question": "Contrôle à l'entrée d'un examen. Que faut-il présenter ?",
					"reponses": ["Carte étudiant + Carte d'identité", "Juste une convocation", "Sa trousse", "Son carnet de santé"],
					"correcte": "Carte étudiant + Carte d'identité",
					"explication": "On ne rigole pas avec la fraude : il faut prouver son identité pour composer."
				},
				{
					"question": "Qui a le dernier mot sur les notes de l'année ?",
					"reponses": ["Le Jury d'examen", "Le prof tout seul", "L'ordinateur", "Le délégué de classe"],
					"correcte": "Le Jury d'examen",
					"explication": "Les notes ne sont officielles qu'après la délibération du Jury souverain."
				}
			]
		},
		"infirmerie": {
			"requis": {"competence": 40, "credibilite": 40},
			"recompense": {"competence": 10, "credibilite": 10},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit du Service Santé. [Niveau : Ultime] Le bâtiment le plus sensible du campus.",
			"questions": [
				{
					"question": "Une étudiante demande une contraception. Est-ce payant ?",
					"reponses": ["Non, c'est gratuit ici", "Oui, comme à la pharmacie", "Seulement si elle est boursière", "On ne fait pas ça"],
					"correcte": "Non, c'est gratuit ici",
					"explication": "L'infirmerie distribue gratuitement préservatifs, pilules d'urgence et autres contraceptifs."
				},
				{
					"question": "Peut-on se faire vacciner à l'infirmerie de la fac ?",
					"reponses": ["Oui, c'est possible", "Non, interdit", "Seulement contre la grippe", "Il faut aller à l'hôpital"],
					"correcte": "Oui, c'est possible",
					"explication": "Le service de santé peut effectuer les rappels de vaccins obligatoires."
				},
				{
					"question": "Un étudiant a raté un partiel car il était malade. Qui fait le justificatif ?",
					"reponses": ["Le médecin (Certificat)", "L'infirmière", "Ses parents", "Lui-même"],
					"correcte": "Le médecin (Certificat)",
					"explication": "Seul un médecin peut rédiger un certificat médical valable pour l'administration."
				},
				{
					"question": "Un étudiant a mal aux dents. Y a-t-il un dentiste ici ?",
					"reponses": ["Rarement, on vous orientera ailleurs", "Oui, toujours", "C'est obligatoire", "Jamais de la vie"],
					"correcte": "Rarement, on vous orientera ailleurs",
					"explication": "Les SSU ont rarement des dentistes, mais ils ont des adresses de partenaires."
				}
			]
		}
	}
}
