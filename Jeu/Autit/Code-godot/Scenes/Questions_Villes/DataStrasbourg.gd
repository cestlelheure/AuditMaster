# DataStrasbourg.gd
extends Node

# Données pour le niveau MOYEN (Strasbourg)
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
					"question": "Peut-on recharger son compte Izly en espèces au guichet ?",
					"reponses": ["Non, jamais", "Oui, au guichet central", "Seulement les billets", "Oui, à la borne"],
					"correcte": "Non, jamais",
					"explication": "Le rechargement se fait par carte bancaire (internet/borne) ou virement, mais plus d'espèces aux caisses."
				},
				{
					"question": "Quelle est la règle concernant le tri des déchets ?",
					"reponses": ["Obligatoire (tri sélectif)", "Facultatif", "C'est le personnel qui le fait", "Tout dans la même poubelle"],
					"correcte": "Obligatoire (tri sélectif)",
					"explication": "Les Restos U sont équipés de poubelles de tri que les étudiants doivent utiliser."
				},
				{
					"question": "Le tarif 'étudiant' est-il valable le soir ?",
					"reponses": ["Oui, dans les RU ouverts", "Non, c'est plus cher", "Seulement le midi", "Le soir c'est gratuit"],
					"correcte": "Oui, dans les RU ouverts",
					"explication": "Le tarif social subventionné s'applique midi et soir dans les structures ouvertes."
				},
				{
					"question": "Peut-on manger son propre repas (lunchbox) au RU ?",
					"reponses": ["Souvent toléré si on consomme", "Strictement interdit", "Oui, il y a des micro-ondes partout", "Non, question d'hygiène"],
					"correcte": "Souvent toléré si on consomme",
					"explication": "C'est généralement toléré si l'étudiant achète un complément ou s'il y a de la place."
				}
			]
		},
		# 2. Bibliothèque (BNU / BU)
		"bibliotheque": {
			"requis": {"competence": 10, "credibilite": 10},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de la Bibliothèque Universitaire. Contrôlez les règles d'emprunt des ouvrages, le respect du silence dans les salles de lecture et l'accès aux ressources numériques.",
			"questions": [
				{
					"question": "Si je perds ma carte étudiante, puis-je entrer ?",
					"reponses": ["Non, accès contrôlé", "Oui, en souriant", "Oui, je passe sous le portique", "Je donne mon nom"],
					"correcte": "Non, accès contrôlé",
					"explication": "L'accès aux BU est souvent sécurisé par portique nécessitant la carte (Léocarte)."
				},
				{
					"question": "Peut-on emprunter des documents 'exclus du prêt' ?",
					"reponses": ["Non, consultation sur place", "Oui pour 1h", "Oui avec caution", "Seulement les profs"],
					"correcte": "Non, consultation sur place",
					"explication": "Les dictionnaires, encyclopédies ou ouvrages rares sont consultables uniquement sur place."
				},
				{
					"question": "Quelle est la sanction pour un retard de 3 jours ?",
					"reponses": ["3 jours de suspension de prêt", "3 euros d'amende", "30 euros d'amende", "Rien"],
					"correcte": "3 jours de suspension de prêt",
					"explication": "La règle est souvent : jours de retard = jours d'interdiction d'emprunt."
				},
				{
					"question": "A-t-on le droit de téléphoner dans les couloirs ?",
					"reponses": ["Oui, mais pas en salle", "Non, jamais dans le bâtiment", "Oui, partout", "Seulement aux parents"],
					"correcte": "Oui, mais pas en salle",
					"explication": "Le téléphone est toléré dans les zones de circulation mais interdit dans les zones de travail."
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
					"question": "Un étudiant non-inscrit peut-il remplacer un joueur ?",
					"reponses": ["Non, question d'assurance", "Oui, s'il est fort", "Oui, si le prof ne voit pas", "Seulement le gardien"],
					"correcte": "Non, question d'assurance",
					"explication": "Seuls les étudiants inscrits sont couverts par l'assurance de l'université en cas d'accident."
				},
				{
					"question": "La notation du sport prend-elle en compte les progrès ?",
					"reponses": ["Oui, souvent", "Non, seule la performance compte", "Non, c'est la présence", "C'est aléatoire"],
					"correcte": "Oui, souvent",
					"explication": "La notation intègre souvent le niveau de départ et la progression, pas juste la performance brute."
				},
				{
					"question": "Peut-on garder son casier à l'année ?",
					"reponses": ["Non, utilisation séance uniquement", "Oui, en payant", "Oui, avec un cadenas", "C'est réservé aux profs"],
					"correcte": "Non, utilisation séance uniquement",
					"explication": "Les casiers doivent être libérés après chaque séance pour les utilisateurs suivants."
				},
				{
					"question": "Le sport universitaire est-il mixte ?",
					"reponses": ["Oui, la plupart du temps", "Non, jamais", "Seulement le tennis", "Seulement la danse"],
					"correcte": "Oui, la plupart du temps",
					"explication": "Le sport universitaire favorise la mixité dans les entraînements et souvent les compétitions."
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
					"question": "À quoi sert la 'Carte Culture' (fréquente en Alsace) ?",
					"reponses": ["Tarifs réduits musées/ciné", "Manger gratuit", "Prendre le bus", "Avoir des bonnes notes"],
					"correcte": "Tarifs réduits musées/ciné",
					"explication": "Ce dispositif permet aux étudiants d'accéder à la culture à des tarifs très préférentiels."
				},
				{
					"question": "La sécurité sociale étudiante existe-t-elle encore ?",
					"reponses": ["Non, régime général (CPAM)", "Oui, obligatoire", "Oui, LMDE", "Seulement pour les étrangers"],
					"correcte": "Non, régime général (CPAM)",
					"explication": "Depuis 2019, les étudiants sont rattachés au régime général de la Sécurité Sociale."
				},
				{
					"question": "Qu'est-ce qu'une U.E. obligatoire ?",
					"reponses": ["Un cours indispensable au diplôme", "Un cours optionnel", "Un cours de sport", "Une Union Étudiante"],
					"correcte": "Un cours indispensable au diplôme",
					"explication": "Si une UE obligatoire n'est pas validée (ou compensée), le diplôme ne peut pas être obtenu."
				},
				{
					"question": "Le vote aux élections étudiantes est-il obligatoire ?",
					"reponses": ["Non, mais conseillé", "Oui, sous peine d'amende", "Oui, pour valider l'année", "Seulement pour les L1"],
					"correcte": "Non, mais conseillé",
					"explication": "Voter permet d'élire vos représentants aux conseils centraux (CA, CFVU)."
				}
			]
		},
		# 5. Infirmerie (SSU / CAMUS)
		"infirmerie": {
			"requis": {"competence": 10, "credibilite": 15},
			"recompense": {"competence": 8, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit du Service de Santé (SSU). Assurez-vous du strict respect du secret médical, de la gestion sécurisée des déchets de soins (DASRI) et de l'accès gratuit aux soins.",
			"questions": [
				{
					"question": "Peut-on consulter un nutritionniste au SSU ?",
					"reponses": ["Oui, souvent proposé", "Non, c'est du luxe", "Seulement pour les sportifs", "C'est payant"],
					"correcte": "Oui, souvent proposé",
					"explication": "Les services de santé proposent souvent des consultations diététiques gratuites."
				},
				{
					"question": "Le SSU peut-il délivrer une contraception d'urgence ?",
					"reponses": ["Oui, pilule du lendemain", "Non, aller à l'hôpital", "Non, aller en pharmacie", "Seulement sur ordonnance"],
					"correcte": "Oui, pilule du lendemain",
					"explication": "La contraception d'urgence est disponible gratuitement et anonymement à l'infirmerie."
				},
				{
					"question": "Que faire en cas d'accident d'exposition au sang ?",
					"reponses": ["Procéder au protocole AES (Urgence)", "Mettre un pansement", "Attendre demain", "Rien"],
					"correcte": "Procéder au protocole AES (Urgence)",
					"explication": "Il faut se rendre aux urgences ou contacter un médecin référent dans les 4h maximum."
				},
				{
					"question": "Les consultations sont-elles ouvertes aux personnels ?",
					"reponses": ["Non, réservées aux étudiants", "Oui, tout le monde", "Seulement les profs", "Oui, si urgence"],
					"correcte": "Non, réservées aux étudiants",
					"explication": "Le Service de Santé Universitaire est financé par la CVEC pour les étudiants uniquement."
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
					"question": "Est-il prudent d'utiliser le même mot de passe partout ?",
					"reponses": ["Non, risque de piratage total", "Oui, pour s'en souvenir", "Oui, si c'est complexe", "Ça dépend du site"],
					"correcte": "Non, risque de piratage total",
					"explication": "Si un site est piraté, tous vos autres comptes (mail, banque, fac) seront vulnérables."
				},
				{
					"question": "Peut-on manger dans les salles informatiques ?",
					"reponses": ["Non, risque pour le matériel", "Oui, si c'est sec", "Oui, des boissons", "Oui, tout le temps"],
					"correcte": "Non, risque pour le matériel",
					"explication": "Miettes et liquides sont les ennemis des claviers et unités centrales."
				},
				{
					"question": "L'université sauvegarde-t-elle vos données perso ?",
					"reponses": ["Non, c'est votre responsabilité", "Oui, tous les jours", "Oui, sur une clé USB", "Seulement les thèses"],
					"correcte": "Non, c'est votre responsabilité",
					"explication": "Vous devez faire vos propres copies de vos cours et mémoires sur des supports externes."
				},
				{
					"question": "Qu'est-ce qu'un logiciel libre ?",
					"reponses": ["Code source ouvert et modifiable", "Un logiciel gratuit (freeware)", "Un logiciel piraté", "Un logiciel sans virus"],
					"correcte": "Code source ouvert et modifiable",
					"explication": "Libre ne veut pas forcément dire gratuit, mais que la 'recette' du logiciel est publique."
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
					"question": "A-t-on le droit d'utiliser un réchaud à gaz ?",
					"reponses": ["Non, risque incendie", "Oui, pour le café", "Oui, fenêtre ouverte", "Si c'est du camping"],
					"correcte": "Non, risque incendie",
					"explication": "Les appareils à flamme nue ou résistance apparente sont strictement interdits en chambre."
				},
				{
					"question": "Le ménage de la chambre est fait par...",
					"reponses": ["L'étudiant lui-même", "Le personnel CROUS", "Une femme de ménage", "C'est automatique"],
					"correcte": "L'étudiant lui-même",
					"explication": "L'entretien des parties privatives est à la charge exclusive du résident."
				},
				{
					"question": "Puis-je changer le barillet de ma porte ?",
					"reponses": ["Non, interdit", "Oui, pour la sécurité", "Oui, si je donne le double", "Oui, c'est chez moi"],
					"correcte": "Non, interdit",
					"explication": "Le personnel doit pouvoir accéder en cas d'urgence technique ou de sécurité."
				},
				{
					"question": "L'état des lieux de sortie est-il obligatoire ?",
					"reponses": ["Oui, pour récupérer la caution", "Non, je pars juste", "Seulement si c'est sale", "Non, confiance"],
					"correcte": "Oui, pour récupérer la caution",
					"explication": "Il permet de vérifier qu'aucune dégradation n'a été commise durant l'année."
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
					"question": "Qu'est-ce un Master MEEF ?",
					"reponses": ["Métiers de l'Enseignement", "Master Économie et Finance", "Mathématiques et Études", "Mécanique des Fluides"],
					"correcte": "Métiers de l'Enseignement",
					"explication": "C'est le master dédié à la formation des futurs professeurs (concours CAPES/CRPE)."
				},
				{
					"question": "Peut-on faire un stage non obligatoire ?",
					"reponses": ["Oui, stage facultatif", "Non, interdit", "Oui, sans convention", "Seulement l'été"],
					"correcte": "Oui, stage facultatif",
					"explication": "Il est possible de faire des stages volontaires, mais une convention reste obligatoire."
				},
				{
					"question": "Qu'est-ce que la VAE ?",
					"reponses": ["Validation des Acquis de l'Expérience", "Validation Annuelle d'Examen", "Vie Associative Étudiante", "Vacances Aux États-Unis"],
					"correcte": "Validation des Acquis de l'Expérience",
					"explication": "Cela permet d'obtenir un diplôme grâce à son expérience professionnelle sans suivre les cours."
				},
				{
					"question": "Quand préparer son orientation Master ?",
					"reponses": ["Dès la L3 (voire L2)", "Après la licence", "En septembre", "La veille"],
					"correcte": "Dès la L3 (voire L2)",
					"explication": "Les sélections en Master se préparent tôt (dossier, notes, stages) durant la Licence."
				}
			]
		}
	}
}
