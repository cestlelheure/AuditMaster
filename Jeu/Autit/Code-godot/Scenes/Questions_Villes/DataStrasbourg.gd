# DataStrasbourg.gd
extends Node

var data = {
	"difficulte": "facile",
	"penalite_qcm": -2, 
	"batiments": {
		
		# --- TIER 1 : ACCESSIBLE À TOUS (Même au Génie avec Cred 8) ---
		"orientation": {
			# J'ai baissé les requis pour que ce soit la première étape facile
			"requis": {"competence": 5, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Études. Vérifiez les parcours. [Niveau : Introduction]",
			"questions": [
				{
					"question": "Vous voulez devenir prof. Quel Master choisir ?",
					"reponses": ["Master MEEF", "Master Finance", "Master Recherche", "Master Droit"],
					"correcte": "Master MEEF",
					"explication": "C'est le master spécialisé pour préparer les concours de l'enseignement (CAPES, Instit...)."
				},
				{
					"question": "Peut-on faire un stage juste pour découvrir, sans obligation ?",
					"reponses": ["Oui, c'est un stage facultatif", "Non, interdit", "Oui, sans papiers", "Seulement l'été"],
					"correcte": "Oui, c'est un stage facultatif",
					"explication": "On peut faire des stages volontaires, mais il faut quand même une convention signée !"
				},
				{
					"question": "J'ai travaillé 3 ans, puis-je avoir un diplôme sans suivre les cours ?",
					"reponses": ["Oui, grâce à la VAE", "Non, impossible", "Il faut payer", "C'est de la triche"],
					"correcte": "Oui, grâce à la VAE",
					"explication": "La Validation des Acquis de l'Expérience (VAE) transforme votre travail en diplôme officiel."
				},
				{
					"question": "Quand faut-il préparer son dossier pour le Master ?",
					"reponses": ["Dès la Licence 3 (L3)", "Après avoir fini", "La veille de la rentrée", "Jamais"],
					"correcte": "Dès la Licence 3 (L3)",
					"explication": "Attention aux dates ! Les sélections se font très tôt dans l'année de L3."
				}
			]
		},
		"salle_de_sport": {
			# Accessible au Génie (Cred 8) de justesse
			"requis": {"competence": 8, "credibilite": 8},
			"recompense": {"competence": 5, "credibilite": 8}, # Donne beaucoup de crédibilité pour la suite
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit du Sport. Vérifiez l'équité. [Niveau : Facile]",
			"questions": [
				{
					"question": "Un ami non inscrit à la fac veut jouer au foot avec vous. Verdict ?",
					"reponses": ["Interdit (Pas assuré)", "D'accord s'il est fort", "Ok si le prof ne voit pas", "Seulement le gardien"],
					"correcte": "Interdit (Pas assuré)",
					"explication": "S'il se blesse, l'université ne le couvrira pas. Seuls les étudiants inscrits ont le droit."
				},
				{
					"question": "Le prof de sport note-t-il seulement la performance ?",
					"reponses": ["Non, aussi les progrès", "Oui, que le chrono", "Non, que la présence", "C'est au hasard"],
					"correcte": "Non, aussi les progrès",
					"explication": "Heureusement, on note aussi votre investissement et votre progression, pas juste si vous êtes un champion."
				},
				{
					"question": "Peut-on privatiser un casier pour toute l'année ?",
					"reponses": ["Non, on le libère après le cours", "Oui en payant", "Oui avec un cadenas", "C'est réservé aux profs"],
					"correcte": "Non, on le libère après le cours",
					"explication": "Il n'y a pas assez de casiers pour tout le monde. Il faut les vider à la fin de la séance."
				},
				{
					"question": "Les équipes de sport U sont-elles mixtes ?",
					"reponses": ["Oui, c'est encouragé", "Non, jamais", "Seulement au tennis", "Seulement à la danse"],
					"correcte": "Oui, c'est encouragé",
					"explication": "Le sport à la fac promeut la mixité garçons/filles dans la plupart des activités."
				}
			]
		},
		
		# --- TIER 2 : INTERMÉDIAIRE (Nécessite d'avoir réussi le Tier 1) ---
		"resto_u": {
			# Devient accessible après avoir fait Sport ou Orientation
			"requis": {"competence": 15, "credibilite": 15},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit du Self. Hygiène et paiements. [Niveau : Moyen]",
			"questions": [
				{
					"question": "Peut-on recharger sa carte Izly avec des pièces au guichet ?",
					"reponses": ["Non, jamais", "Oui, si on insiste", "Seulement les billets", "Oui, à la borne"],
					"correcte": "Non, jamais",
					"explication": "Il n'y a plus de caisse espèces. On recharge par carte bancaire (sur internet ou borne)."
				},
				{
					"question": "Que faire de ses restes de repas ?",
					"reponses": ["Les trier dans les bonnes poubelles", "Tout jeter en vrac", "Laisser sur la table", "Donner aux oiseaux"],
					"correcte": "Les trier dans les bonnes poubelles",
					"explication": "Le tri sélectif est obligatoire : restes alimentaires d'un côté, emballages de l'autre."
				},
				{
					"question": "Manger au Resto U le soir, c'est plus cher ?",
					"reponses": ["Non, c'est le même tarif", "Oui, majoration nuit", "Seulement le midi", "C'est gratuit"],
					"correcte": "Non, c'est le même tarif",
					"explication": "Le tarif étudiant subventionné est valable midi et soir."
				},
				{
					"question": "J'ai ramené ma propre gamelle. Puis-je manger avec mes amis au RU ?",
					"reponses": ["Souvent oui, c'est toléré", "Strictement interdit", "Oui, il y a des micro-ondes", "Non, question d'hygiène"],
					"correcte": "Souvent oui, c'est toléré",
					"explication": "Si vous achetez un petit truc ou s'il y a de la place, c'est généralement accepté."
				}
			]
		},
		"bibliotheque": {
			"requis": {"competence": 18, "credibilite": 18},
			"recompense": {"competence": 10, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de la BNU. Les règles de vie. [Niveau : Moyen]",
			"questions": [
				{
					"question": "Vous avez oublié votre carte étudiante. Pouvez-vous entrer ?",
					"reponses": ["Non, accès contrôlé", "Oui, avec le sourire", "Oui, en forçant le portique", "En donnant votre nom"],
					"correcte": "Non, accès contrôlé",
					"explication": "Sans carte, impossible de passer les portiques de sécurité. Ne l'oubliez jamais !"
				},
				{
					"question": "Peut-on emprunter les gros dictionnaires rouges ?",
					"reponses": ["Non, consultation sur place", "Oui pour 1h", "Oui avec caution", "Seulement les profs"],
					"correcte": "Non, consultation sur place",
					"explication": "Les ouvrages de référence (usuels) doivent rester à la bibliothèque pour que tout le monde puisse les lire."
				},
				{
					"question": "Vous rendez un livre avec 3 jours de retard. Conséquence ?",
					"reponses": ["3 jours interdits d'emprunt", "3 euros d'amende", "30 euros d'amende", "Rien"],
					"correcte": "3 jours interdits d'emprunt",
					"explication": "Pas d'amende en argent, mais une pénalité de temps : vous êtes bloqué pour emprunter."
				},
				{
					"question": "Le téléphone sonne dans la salle de travail. Réaction ?",
					"reponses": ["Interdit ! Sortez pour répondre", "Répondez doucement", "Envoyez un SMS", "Parlez fort"],
					"correcte": "Interdit ! Sortez pour répondre",
					"explication": "Le téléphone est autorisé dans les couloirs, mais interdit dans les salles de lecture."
				}
			]
		},

		# --- TIER 3 : AVANCÉ ---
		"logement_crous": {
			"requis": {"competence": 25, "credibilite": 22},
			"recompense": {"competence": 12, "credibilite": 12},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Chambres. Sécurité et ménage. [Niveau : Avancé]",
			"questions": [
				{
					"question": "J'ai acheté un réchaud à gaz pour faire des pâtes. Verdict ?",
					"reponses": ["Interdit ! Risque d'incendie", "C'est super", "Faut ouvrir la fenêtre", "Seulement le dimanche"],
					"correcte": "Interdit ! Risque d'incendie",
					"explication": "C'est la cause n°1 d'incendie. Les appareils de cuisson sont interdits en chambre."
				},
				{
					"question": "Qui doit faire le ménage dans la chambre ?",
					"reponses": ["L'étudiant lui-même", "Le personnel", "Une femme de ménage", "C'est automatique"],
					"correcte": "L'étudiant lui-même",
					"explication": "Vous êtes chez vous : l'entretien de votre chambre est votre responsabilité."
				},
				{
					"question": "Je veux changer la serrure pour être plus sûr. Possible ?",
					"reponses": ["Non, interdit", "Oui", "Oui si je donne le double", "Oui c'est ma porte"],
					"correcte": "Non, interdit",
					"explication": "Le personnel technique doit pouvoir entrer en cas d'urgence (fuite, feu)."
				},
				{
					"question": "Je pars définitivement. L'état des lieux est-il obligatoire ?",
					"reponses": ["Oui, pour récupérer la caution", "Non, je laisse les clés", "Seulement si c'est sale", "Non"],
					"correcte": "Oui, pour récupérer la caution",
					"explication": "C'est le seul moyen de prouver que vous n'avez rien cassé et de récupérer votre argent."
				}
			]
		},
		"infirmerie": {
			"requis": {"competence": 22, "credibilite": 28},
			"recompense": {"competence": 12, "credibilite": 12},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit Médical. Services spécialisés. [Niveau : Avancé]",
			"questions": [
				{
					"question": "Je veux maigrir ou grossir. Y a-t-il un nutritionniste ?",
					"reponses": ["Oui, souvent gratuitement", "Non, c'est payant", "Seulement pour les sportifs", "C'est du luxe"],
					"correcte": "Oui, souvent gratuitement",
					"explication": "Les services de santé proposent souvent des consultations diététiques pour aider les étudiants."
				},
				{
					"question": "L'infirmerie donne-t-elle la pilule du lendemain ?",
					"reponses": ["Oui, gratuit et anonyme", "Non, allez à l'hôpital", "Non, allez à la pharmacie", "Sur ordonnance"],
					"correcte": "Oui, gratuit et anonyme",
					"explication": "En cas d'accident, vous pouvez l'obtenir immédiatement à l'infirmerie."
				},
				{
					"question": "Je me suis piqué avec une seringue qui traînait. Que faire ?",
					"reponses": ["Urgence absolue (Hôpital < 4h)", "Mettre un pansement", "Attendre demain", "Rien"],
					"correcte": "Urgence absolue (Hôpital < 4h)",
					"explication": "C'est un Accident d'Exposition au Sang (AES). Il faut un traitement préventif immédiat."
				},
				{
					"question": "Les profs peuvent-ils se faire soigner à l'infirmerie ?",
					"reponses": ["Non, réservé aux étudiants", "Oui, tout le monde", "Seulement les profs", "Oui"],
					"correcte": "Non, réservé aux étudiants",
					"explication": "Ce service est payé par votre CVEC, il est donc exclusivement réservé aux étudiants."
				}
			]
		},

		# --- TIER 4 : LES BOSS (Fin de jeu) ---
		"batiment_informatique": {
			"requis": {"competence": 35, "credibilite": 30},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit Informatique. Bonnes pratiques. [Niveau : Expert]",
			"questions": [
				{
					"question": "Est-ce une bonne idée d'avoir le même mot de passe partout ?",
					"reponses": ["Non, c'est très dangereux", "Oui, pour s'en souvenir", "Oui, si c'est compliqué", "Ça dépend"],
					"correcte": "Non, c'est très dangereux",
					"explication": "Si un pirate trouve votre mot de passe, il aura accès à tous vos comptes (mail, banque, fac)."
				},
				{
					"question": "Peut-on manger un sandwich en salle informatique ?",
					"reponses": ["Non, risque pour le matériel", "Oui, si on fait attention", "Oui, des boissons", "Oui"],
					"correcte": "Non, risque pour le matériel",
					"explication": "Les miettes et le soda sont les pires ennemis des claviers."
				},
				{
					"question": "L'université sauvegarde-t-elle mes fichiers personnels ?",
					"reponses": ["Non, c'est votre responsabilité", "Oui, tous les soirs", "Oui, sur une clé", "Seulement les thèses"],
					"correcte": "Non, c'est votre responsabilité",
					"explication": "Si le serveur plante, vous perdez tout. Faites toujours vos propres sauvegardes !"
				},
				{
					"question": "C'est quoi un 'Logiciel Libre' ?",
					"reponses": ["Un logiciel dont on a la recette (code)", "Un logiciel gratuit", "Un logiciel piraté", "Un logiciel sans virus"],
					"correcte": "Un logiciel dont on a la recette (code)",
					"explication": "Cela veut dire que le code de fabrication est ouvert et modifiable par tous."
				}
			]
		},
		"service_admin": {
			"requis": {"competence": 30, "credibilite": 35},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit Administration. Droits et Devoirs. [Niveau : Expert]",
			"questions": [
				{
					"question": "C'est quoi la 'Carte Culture' ?",
					"reponses": ["Des réductions ciné/musée énormes", "Manger gratuit", "Prendre le bus", "Avoir de bonnes notes"],
					"correcte": "Des réductions ciné/musée énormes",
					"explication": "C'est un dispositif génial pour aller au concert ou au musée pour quelques euros seulement."
				},
				{
					"question": "Doit-on encore s'inscrire à la Sécu Étudiante ?",
					"reponses": ["Non, c'est fini (Régime Général)", "Oui, obligatoire", "Oui, la LMDE", "Seulement les étrangers"],
					"correcte": "Non, c'est fini (Régime Général)",
					"explication": "C'est automatique et gratuit, vous restez rattaché au régime de vos parents ou au régime général."
				},
				{
					"question": "C'est quoi une 'U.E. Obligatoire' ?",
					"reponses": ["Un cours qu'il faut absolument valider", "Un cours optionnel", "Du sport", "Une association"],
					"correcte": "Un cours qu'il faut absolument valider",
					"explication": "Si vous ratez cette matière, vous n'aurez pas votre diplôme, même avec une bonne moyenne ailleurs."
				},
				{
					"question": "Voter aux élections étudiantes, c'est obligatoire ?",
					"reponses": ["Non, mais c'est important", "Oui, sinon amende", "Oui, pour valider l'année", "Seulement en L1"],
					"correcte": "Non, mais c'est important",
					"explication": "Ce sont ces élus qui vont défendre vos droits et décider du budget de la fac."
				}
			]
		}
	}
}
