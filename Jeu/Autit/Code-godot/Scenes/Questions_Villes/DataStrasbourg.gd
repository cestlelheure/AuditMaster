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
			"questions": [
				{"q": "Peut-on recharger son compte Izly en espèces au guichet ?", "r": ["Non, jamais", "Oui, au guichet central", "Seulement les billets", "Oui, à la borne"], "ok": "Non, jamais", "exp": "Le rechargement se fait par carte bancaire (internet/borne) ou virement, mais plus d'espèces aux caisses."},
				{"q": "Quelle est la règle concernant le tri des déchets ?", "r": ["Obligatoire (tri sélectif)", "Facultatif", "C'est le personnel qui le fait", "Tout dans la même poubelle"], "ok": "Obligatoire (tri sélectif)", "exp": "Les Restos U sont équipés de poubelles de tri que les étudiants doivent utiliser."},
				{"q": "Le tarif 'étudiant' est-il valable le soir ?", "r": ["Oui, dans les RU ouverts", "Non, c'est plus cher", "Seulement le midi", "Le soir c'est gratuit"], "ok": "Oui, dans les RU ouverts", "exp": "Le tarif social subventionné s'applique midi et soir dans les structures ouvertes."},
				{"q": "Peut-on manger son propre repas (lunchbox) au RU ?", "r": ["Souvent toléré si on consomme", "Strictement interdit", "Oui, il y a des micro-ondes partout", "Non, question d'hygiène"], "ok": "Souvent toléré si on consomme", "exp": "C'est généralement toléré si l'étudiant achète un complément ou s'il y a de la place."}
			]
		},
		# 2. Bibliothèque (BNU / BU)
		"bibliotheque": {
			"requis": {"competence": 10, "credibilite": 10},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Si je perds ma carte étudiante, puis-je entrer ?", "r": ["Non, accès contrôlé", "Oui, en souriant", "Oui, je passe sous le portique", "Je donne mon nom"], "ok": "Non, accès contrôlé", "exp": "L'accès aux BU est souvent sécurisé par portique nécessitant la carte (Léocarte)."},
				{"q": "Peut-on emprunter des documents 'exclus du prêt' ?", "r": ["Non, consultation sur place", "Oui pour 1h", "Oui avec caution", "Seulement les profs"], "ok": "Non, consultation sur place", "exp": "Les dictionnaires, encyclopédies ou ouvrages rares sont consultables uniquement sur place."},
				{"q": "Quelle est la sanction pour un retard de 3 jours ?", "r": ["3 jours de suspension de prêt", "3 euros d'amende", "30 euros d'amende", "Rien"], "ok": "3 jours de suspension de prêt", "exp": "La règle est souvent : jours de retard = jours d'interdiction d'emprunt."},
				{"q": "A-t-on le droit de téléphoner dans les couloirs ?", "r": ["Oui, mais pas en salle", "Non, jamais dans le bâtiment", "Oui, partout", "Seulement aux parents"], "ok": "Oui, mais pas en salle", "exp": "Le téléphone est toléré dans les zones de circulation mais interdit dans les zones de travail."}
			]
		},
		# 3. Salle de sport
		"salle_de_sport": {
			"requis": {"competence": 10, "credibilite": 5},
			"recompense": {"competence": 8, "credibilite": 5},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Un étudiant non-inscrit peut-il remplacer un joueur ?", "r": ["Non, question d'assurance", "Oui, s'il est fort", "Oui, si le prof ne voit pas", "Seulement le gardien"], "ok": "Non, question d'assurance", "exp": "Seuls les étudiants inscrits sont couverts par l'assurance de l'université en cas d'accident."},
				{"q": "La notation du sport prend-elle en compte les progrès ?", "r": ["Oui, souvent", "Non, seule la performance compte", "Non, c'est la présence", "C'est aléatoire"], "ok": "Oui, souvent", "exp": "La notation intègre souvent le niveau de départ et la progression, pas juste la performance brute."},
				{"q": "Peut-on garder son casier à l'année ?", "r": ["Non, utilisation séance uniquement", "Oui, en payant", "Oui, avec un cadenas", "C'est réservé aux profs"], "ok": "Non, utilisation séance uniquement", "exp": "Les casiers doivent être libérés après chaque séance pour les utilisateurs suivants."},
				{"q": "Le sport universitaire est-il mixte ?", "r": ["Oui, la plupart du temps", "Non, jamais", "Seulement le tennis", "Seulement la danse"], "ok": "Oui, la plupart du temps", "exp": "Le sport universitaire favorise la mixité dans les entraînements et souvent les compétitions."}
			]
		},
		# 4. Service Administratif
		"service_admin": {
			"requis": {"competence": 20, "credibilite": 10},
			"recompense": {"competence": 10, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "À quoi sert la 'Carte Culture' (fréquente en Alsace) ?", "r": ["Tarifs réduits musées/ciné", "Manger gratuit", "Prendre le bus", "Avoir des bonnes notes"], "ok": "Tarifs réduits musées/ciné", "exp": "Ce dispositif permet aux étudiants d'accéder à la culture à des tarifs très préférentiels."},
				{"q": "La sécurité sociale étudiante existe-t-elle encore ?", "r": ["Non, régime général (CPAM)", "Oui, obligatoire", "Oui, LMDE", "Seulement pour les étrangers"], "ok": "Non, régime général (CPAM)", "exp": "Depuis 2019, les étudiants sont rattachés au régime général de la Sécurité Sociale."},
				{"q": "Qu'est-ce qu'une U.E. obligatoire ?", "r": ["Un cours indispensable au diplôme", "Un cours optionnel", "Un cours de sport", "Une Union Étudiante"], "ok": "Un cours indispensable au diplôme", "exp": "Si une UE obligatoire n'est pas validée (ou compensée), le diplôme ne peut pas être obtenu."},
				{"q": "Le vote aux élections étudiantes est-il obligatoire ?", "r": ["Non, mais conseillé", "Oui, sous peine d'amende", "Oui, pour valider l'année", "Seulement pour les L1"], "ok": "Non, mais conseillé", "exp": "Voter permet d'élire vos représentants aux conseils centraux (CA, CFVU)."}
			]
		},
		# 5. Infirmerie (SSU / CAMUS)
		"infirmerie": {
			"requis": {"competence": 10, "credibilite": 15},
			"recompense": {"competence": 8, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Peut-on consulter un nutritionniste au SSU ?", "r": ["Oui, souvent proposé", "Non, c'est du luxe", "Seulement pour les sportifs", "C'est payant"], "ok": "Oui, souvent proposé", "exp": "Les services de santé proposent souvent des consultations diététiques gratuites."},
				{"q": "Le SSU peut-il délivrer une contraception d'urgence ?", "r": ["Oui, pilule du lendemain", "Non, aller à l'hôpital", "Non, aller en pharmacie", "Seulement sur ordonnance"], "ok": "Oui, pilule du lendemain", "exp": "La contraception d'urgence est disponible gratuitement et anonymement à l'infirmerie."},
				{"q": "Que faire en cas d'accident d'exposition au sang ?", "r": ["Procéder au protocole AES (Urgence)", "Mettre un pansement", "Attendre demain", "Rien"], "ok": "Procéder au protocole AES (Urgence)", "exp": "Il faut se rendre aux urgences ou contacter un médecin référent dans les 4h maximum."},
				{"q": "Les consultations sont-elles ouvertes aux personnels ?", "r": ["Non, réservées aux étudiants", "Oui, tout le monde", "Seulement les profs", "Oui, si urgence"], "ok": "Non, réservées aux étudiants", "exp": "Le Service de Santé Universitaire est financé par la CVEC pour les étudiants uniquement."}
			]
		},
		# 6. Matériel Informatique
		"batiment_informatique": {
			"requis": {"competence": 20, "credibilite": 5},
			"recompense": {"competence": 12, "credibilite": 5},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Est-il prudent d'utiliser le même mot de passe partout ?", "r": ["Non, risque de piratage total", "Oui, pour s'en souvenir", "Oui, si c'est complexe", "Ça dépend du site"], "ok": "Non, risque de piratage total", "exp": "Si un site est piraté, tous vos autres comptes (mail, banque, fac) seront vulnérables."},
				{"q": "Peut-on manger dans les salles informatiques ?", "r": ["Non, risque pour le matériel", "Oui, si c'est sec", "Oui, des boissons", "Oui, tout le temps"], "ok": "Non, risque pour le matériel", "exp": "Miettes et liquides sont les ennemis des claviers et unités centrales."},
				{"q": "L'université sauvegarde-t-elle vos données perso ?", "r": ["Non, c'est votre responsabilité", "Oui, tous les jours", "Oui, sur une clé USB", "Seulement les thèses"], "ok": "Non, c'est votre responsabilité", "exp": "Vous devez faire vos propres copies de vos cours et mémoires sur des supports externes."},
				{"q": "Qu'est-ce qu'un logiciel libre ?", "r": ["Code source ouvert et modifiable", "Un logiciel gratuit (freeware)", "Un logiciel piraté", "Un logiciel sans virus"], "ok": "Code source ouvert et modifiable", "exp": "Libre ne veut pas forcément dire gratuit, mais que la 'recette' du logiciel est publique."}
			]
		},
		# 7. Chambre Étudiante
		"chambre_etudiante": {
			"requis": {"competence": 15, "credibilite": 15},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "A-t-on le droit d'utiliser un réchaud à gaz ?", "r": ["Non, risque incendie", "Oui, pour le café", "Oui, fenêtre ouverte", "Si c'est du camping"], "ok": "Non, risque incendie", "exp": "Les appareils à flamme nue ou résistance apparente sont strictement interdits en chambre."},
				{"q": "Le ménage de la chambre est fait par...", "r": ["L'étudiant lui-même", "Le personnel CROUS", "Une femme de ménage", "C'est automatique"], "ok": "L'étudiant lui-même", "exp": "L'entretien des parties privatives est à la charge exclusive du résident."},
				{"q": "Puis-je changer le barillet de ma porte ?", "r": ["Non, interdit", "Oui, pour la sécurité", "Oui, si je donne le double", "Oui, c'est chez moi"], "ok": "Non, interdit", "exp": "Le personnel doit pouvoir accéder en cas d'urgence technique ou de sécurité."},
				{"q": "L'état des lieux de sortie est-il obligatoire ?", "r": ["Oui, pour récupérer la caution", "Non, je pars juste", "Seulement si c'est sale", "Non, confiance"], "ok": "Oui, pour récupérer la caution", "exp": "Il permet de vérifier qu'aucune dégradation n'a été commise durant l'année."}
			]
		},
		# 8. Orientation
		"orientation": {
			"requis": {"competence": 10, "credibilite": 10},
			"recompense": {"competence": 10, "credibilite": 5},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Qu'est-ce qu'un Master MEEF ?", "r": ["Métiers de l'Enseignement", "Master Économie et Finance", "Mathématiques et Études", "Mécanique des Fluides"], "ok": "Métiers de l'Enseignement", "exp": "C'est le master dédié à la formation des futurs professeurs (concours CAPES/CRPE)."},
				{"q": "Peut-on faire un stage non obligatoire ?", "r": ["Oui, stage facultatif", "Non, interdit", "Oui, sans convention", "Seulement l'été"], "ok": "Oui, stage facultatif", "exp": "Il est possible de faire des stages volontaires, mais une convention reste obligatoire."},
				{"q": "Qu'est-ce que la VAE ?", "r": ["Validation des Acquis de l'Expérience", "Validation Annuelle d'Examen", "Vie Associative Étudiante", "Vacances Aux États-Unis"], "ok": "Validation des Acquis de l'Expérience", "exp": "Cela permet d'obtenir un diplôme grâce à son expérience professionnelle sans suivre les cours."},
				{"q": "Quand préparer son orientation Master ?", "r": ["Dès la L3 (voire L2)", "Après la licence", "En septembre", "La veille"], "ok": "Dès la L3 (voire L2)", "exp": "Les sélections en Master se préparent tôt (dossier, notes, stages) durant la Licence."}
			]
		}
	}
}
