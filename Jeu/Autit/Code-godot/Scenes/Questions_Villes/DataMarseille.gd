# DataMarseille.gd
extends Node

# Données pour le niveau DIFFICILE (Marseille)
# Particularité : Pénalité QCM = -2 points.

var data = {
	"difficulte": "difficile",
	"penalite_qcm": -2, 
	"batiments": {
		
		# --- BÂTIMENTS DE DÉPART (FACILITÉS POUR POUVOIR COMMENCER) ---
		
		# 3. Salle de sport (Accessible : demande peu de Crédibilité)
		"salle_de_sport": {
			"requis": {"competence": 10, "credibilite": 5}, # <-- C'EST ICI QUE J'AI BAISSÉ
			"recompense": {"competence": 12, "credibilite": 10},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit des installations sportives (SUAPS). Inspectez la sécurité des équipements, les conditions d'accès pour les étudiants et la couverture des risques en pratique libre.",			"questions": [
				{
					"question": "En pratique libre, qui est responsable en cas de blessure ?",
					"reponses": ["L'étudiant (Responsabilité Civile)", "L'université", "Le concierge", "La sécu"],
					"correcte": "L'étudiant (Responsabilité Civile)",
					"explication": "Hors cours encadré par un prof, vous pratiquez sous votre propre responsabilité."
				},
				{
					"question": "Combien de crédits ECTS rapporte le sport noté ?",
					"reponses": ["Variable (souvent 1.5 à 3)", "10 ECTS", "0 ECTS", "50 ECTS"],
					"correcte": "Variable (souvent 1.5 à 3)",
					"explication": "Cela dépend des maquettes pédagogiques de chaque filière."
				},
				{
					"question": "L'accès aux salles de musculation nécessite...",
					"reponses": ["Une serviette et une carte", "Un certificat de bodybuilder", "De payer à l'entrée", "Rien"],
					"correcte": "Une serviette et une carte",
					"explication": "La serviette est obligatoire pour l'hygiène sur les machines."
				},
				{
					"question": "Peut-on valider deux sports différents en UE ?",
					"reponses": ["Rarement, souvent 1 par semestre", "Oui, autant qu'on veut", "Non, aucun", "Seulement en L3"],
					"correcte": "Rarement, souvent 1 par semestre",
					"explication": "Généralement, une seule note de sport est prise en compte par semestre."
				}
			]
		},
		
		# 8. Orientation (Accessible : demande peu de Compétence)
		"orientation": {
			"requis": {"competence": 5, "credibilite": 10}, # <-- C'EST ICI QUE J'AI BAISSÉ
			"recompense": {"competence": 15, "credibilite": 10},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit du Service d'Orientation et Insertion. Évaluez la qualité de l'accompagnement des étudiants, la gestion administrative des stages et l'aide à la poursuite d'études.",
			"questions": [
				{
					"question": "Combien d'ECTS pour valider une Licence complète ?",
					"reponses": ["180 ECTS", "60 ECTS", "100 ECTS", "300 ECTS"],
					"correcte": "180 ECTS",
					"explication": "3 années x 60 crédits par an = 180 crédits européens."
				},
				{
					"question": "Qu'est-ce que la sélection en Master ?",
					"reponses": ["Entrée sur dossier/concours", "Automatique pour tous", "Tirage au sort", "Premier arrivé premier servi"],
					"correcte": "Entrée sur dossier/concours",
					"explication": "L'entrée en Master 1 n'est plus de droit, elle est sélective selon les capacités d'accueil."
				},
				{
					"question": "La gratification de stage est obligatoire à partir de...",
					"reponses": ["2 mois (44 jours) de présence", "1 semaine", "6 mois", "Dès le 1er jour"],
					"correcte": "2 mois (44 jours) de présence",
					"explication": "En dessous de ce seuil, la rémunération est facultative pour l'employeur."
				},
				{
					"question": "Qu'est-ce qu'un RNCP ?",
					"reponses": ["Répertoire National des Certifications", "Règlement National des Cours", "Registre des Nouveaux Chefs", "Relevé de Notes"],
					"correcte": "Répertoire National des Certifications",
					"explication": "C'est le registre qui prouve qu'un diplôme est reconnu par l'État et le marché du travail."
				}
			]
		},

		# --- BÂTIMENTS DIFFICILES (On garde la difficulté élevée pour la suite) ---

		# 1. Resto U
		"resto_u": {
			"requis": {"competence": 25, "credibilite": 20},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit du Restaurant Universitaire. Votre mission est de vérifier le respect des normes d'hygiène (HACCP), la bonne application de la tarification sociale et le fonctionnement des moyens de paiement.",
			"questions": [
				{
					"question": "Quelle est la température réglementaire de maintien au chaud des plats ?",
					"reponses": ["+63°C minimum", "+50°C", "+100°C", "+40°C"],
					"correcte": "+63°C minimum",
					"explication": "En dessous de 63°C, le développement bactérien reprend rapidement."
				},
				{
					"question": "La désinfection des mains est-elle obligatoire à l'entrée ?",
					"reponses": ["Recommandée (règles d'hygiène)", "Non, interdit", "Seulement pour le personnel", "Seulement si on est malade"],
					"correcte": "Recommandée (règles d'hygiène)",
					"explication": "L'hygiène des mains est la première barrière contre les contaminations collectives."
				},
				{
					"question": "Combien de temps l'argent reste-t-il sur Izly sans utilisation ?",
					"reponses": ["Pas de limite", "1 an", "1 mois", "Il disparaît à Noël"],
					"correcte": "Pas de limite",
					"explication": "Le solde reste disponible tant que le compte est actif."
				},
				{
					"question": "Quels couverts doit-on trier spécifiquement ?",
					"reponses": ["Souvent aucun (lavage)", "Le plastique", "Le métal", "Les serviettes"],
					"correcte": "Souvent aucun (lavage)",
					"explication": "Dans la plupart des RU, les couverts en métal sont lavés, seuls les déchets alimentaires sont triés."
				}
			]
		},
		# 2. Bibliothèque
		"bibliotheque": {
			"requis": {"competence": 20, "credibilite": 15},
			"recompense": {"competence": 12, "credibilite": 12},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit de la Bibliothèque Universitaire. Contrôlez les règles d'emprunt des ouvrages, le respect du silence dans les salles de lecture et l'accès aux ressources numériques.",
			"questions": [
				{
					"question": "Qu'est-ce que le plagiat universitaire ?",
					"reponses": ["Copier sans citer la source", "Lire un livre", "Citer un auteur", "Écrire un poème"],
					"correcte": "Copier sans citer la source",
					"explication": "Le plagiat est une fraude grave passible de section disciplinaire."
				},
				{
					"question": "Que signifie PEB ?",
					"reponses": ["Prêt Entre Bibliothèques", "Projet d'Étude Bibliographique", "Prêt Étudiant Bancaire", "Petit Espace Bureau"],
					"correcte": "Prêt Entre Bibliothèques",
					"explication": "Ce service permet de faire venir un ouvrage situé dans une autre ville."
				},
				{
					"question": "Peut-on numériser un livre entier au scanner ?",
					"reponses": ["Non, respect du droit d'auteur", "Oui, tout le temps", "Seulement s'il est vieux", "Oui en payant"],
					"correcte": "Non, respect du droit d'auteur",
					"explication": "La copie intégrale est interdite, on ne peut copier qu'une courte partie (10%)."
				},
				{
					"question": "Comment réserver un livre déjà emprunté ?",
					"reponses": ["Via le catalogue en ligne", "En laissant un mot", "En attendant devant", "Impossible"],
					"correcte": "Via le catalogue en ligne",
					"explication": "Vous serez prévenu par mail dès que le document sera retourné."
				}
			]
		},
		# 4. Service Administratif
		"service_admin": {
			"requis": {"competence": 30, "credibilite": 25},
			"recompense": {"competence": 20, "credibilite": 20},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit des Services Administratifs. Vérifiez l'efficacité des procédures d'inscription, la gestion des bourses et la transparence des instances décisionnelles (CA, CFVU).",
			"questions": [
				{
					"question": "Quelle commission gère la vie étudiante (bourses, social...) ?",
					"reponses": ["La CFVU", "Le CA", "Le CROUS", "Le BDE"],
					"correcte": "La CFVU",
					"explication": "La Commission de la Formation et de la Vie Universitaire décide des mesures sociales."
				},
				{
					"question": "Le vote du budget de l'université est fait par...",
					"reponses": ["Le Conseil d'Administration (CA)", "Les étudiants", "Le ministre", "Le comptable"],
					"correcte": "Le Conseil d'Administration (CA)",
					"explication": "C'est l'organe politique principal qui décide de la stratégie et des finances."
				},
				{
					"question": "En cas de fraude à un examen, qui statue ?",
					"reponses": ["La section disciplinaire", "Le prof", "La police", "Le délégué"],
					"correcte": "La section disciplinaire",
					"explication": "C'est un tribunal interne qui peut prononcer des sanctions allant jusqu'à l'exclusion définitive."
				},
				{
					"question": "Peut-on contester une note ?",
					"reponses": ["Oui, demande de consultation de copie", "Non, c'est définitif", "Oui, en payant", "Seulement si on a < 5"],
					"correcte": "Oui, demande de consultation de copie",
					"explication": "L'étudiant a le droit de voir sa copie et de demander une explication au correcteur."
				}
			]
		},
		# 5. Infirmerie
		"infirmerie": {
			"requis": {"competence": 25, "credibilite": 30},
			"recompense": {"competence": 15, "credibilite": 25},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit du Service de Santé (SSU). Assurez-vous du strict respect du secret médical, de la gestion sécurisée des déchets de soins (DASRI) et de l'accès gratuit aux soins.",
			"questions": [
				{
					"question": "Comment éliminer les DASRI (déchets infectieux) ?",
					"reponses": ["Conteneurs jaunes spécifiques", "Poubelle noire", "Dans l'évier", "Poubelle papier"],
					"correcte": "Conteneurs jaunes spécifiques",
					"explication": "Ils suivent une filière d'incinération sécurisée stricte."
				},
				{
					"question": "Le médecin du SSU peut-il être votre médecin traitant ?",
					"reponses": ["Rarement (sauf exception)", "Oui, toujours", "C'est obligatoire", "Non, jamais"],
					"correcte": "Rarement (sauf exception)",
					"explication": "Le SSU fait de la prévention et des soins ponctuels, mais ne remplace pas la médecine de ville."
				},
				{
					"question": "Quel est le numéro d'urgence européen ?",
					"reponses": ["112", "15", "18", "911"],
					"correcte": "112",
					"explication": "Le 112 fonctionne dans toute l'Europe, même sans réseau ou crédit."
				},
				{
					"question": "Peut-on obtenir un aménagement d'examens pour handicap ?",
					"reponses": ["Oui, avis médical SSU obligatoire", "Non", "Il suffit de demander au prof", "C'est automatique"],
					"correcte": "Oui, avis médical SSU obligatoire",
					"explication": "Seul le médecin agréé du SSU peut recommander officiellement un tiers-temps."
				}
			]
		},
		# 6. Matériel Informatique
		"batiment_informatique": {
			"requis": {"competence": 30, "credibilite": 10},
			"recompense": {"competence": 20, "credibilite": 10},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit du Parc Informatique. Vérifiez la sécurité du réseau (Wifi), la protection des données personnelles (RGPD) et le respect de la charte informatique par les usagers.",
			"questions": [
				{
					"question": "Quelle donnée est une 'donnée personnelle' (RGPD) ?",
					"reponses": ["Une adresse IP", "La météo", "Un code postal seul", "Une date"],
					"correcte": "Une adresse IP",
					"explication": "Une adresse IP permet d'identifier indirectement une personne, elle est donc protégée."
				},
				{
					"question": "Le chiffrement 'WPA2/WPA3' concerne...",
					"reponses": ["La sécurité du Wifi", "La vitesse du processeur", "La taille de l'écran", "Le son"],
					"correcte": "La sécurité du Wifi",
					"explication": "C'est le protocole qui empêche les autres de lire vos données sur le réseau sans fil."
				},
				{
					"question": "Que faire si je reçois un mail suspect d'un prof ?",
					"reponses": ["Vérifier l'adresse expéditeur", "Cliquer sur le lien", "Répondre", "L'ouvrir sur mon téléphone"],
					"correcte": "Vérifier l'adresse expéditeur",
					"explication": "Les pirates usurpent souvent des noms connus (Spoofing). L'adresse réelle les trahit souvent."
				},
				{
					"question": "Combien de temps l'université garde-t-elle vos logs de connexion ?",
					"reponses": ["Légalement 1 an", "1 jour", "Jamais", "10 ans"],
					"correcte": "Légalement 1 an",
					"explication": "La loi antiterroriste impose aux fournisseurs d'accès de conserver les traces pendant un an."
				}
			]
		},
		# 7. Chambre Étudiante
		"logement_crous": {
			"requis": {"competence": 20, "credibilite": 20},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -3, "credibilite": -3},
			"description": "Audit des Résidences Universitaires. Contrôlez la conformité des normes incendie, les règles de vie commune et les procédures légales d'entrée et de sortie des lieux.",
			"questions": [
				{
					"question": "Quel est le délai légal de restitution de caution ?",
					"reponses": ["1 mois (si conforme) à 2 mois", "6 mois", "Immédiat", "1 semaine"],
					"correcte": "1 mois (si conforme) à 2 mois",
					"explication": "Le bailleur a 1 mois si l'état des lieux est conforme, 2 mois s'il y a des dégradations."
				},
				{
					"question": "En résidence, qui paie la Taxe d'Habitation ?",
					"reponses": ["Personne (exonéré)", "L'étudiant", "Les parents", "Le maire"],
					"correcte": "Personne (exonéré)",
					"explication": "Les logements gérés par le CROUS (résidences universitaires) sont exonérés."
				},
				{
					"question": "L'accès au logement CROUS est-il garanti 3 ans ?",
					"reponses": ["Non, renouvellement annuel", "Oui, garanti", "Seulement en Master", "C'est à vie"],
					"correcte": "Non, renouvellement annuel",
					"explication": "Le droit d'occupation est précaire et révocable, il faut refaire un dossier chaque année."
				},
				{
					"question": "Peut-on changer de chambre en cours d'année ?",
					"reponses": ["Possible sur demande justifiée", "Non, interdit", "Oui, on échange les clés", "Seulement la nuit"],
					"correcte": "Possible sur demande justifiée",
					"explication": "C'est possible (bruit, problème technique) selon les disponibilités et l'accord de la direction."
				}
			]
		}
	}
}
