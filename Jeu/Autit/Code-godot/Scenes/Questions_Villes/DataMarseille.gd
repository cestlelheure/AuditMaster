# DataMarseille.gd
extends Node

# Données pour le niveau DIFFICILE (Marseille)
# Particularité : Pénalité QCM = -2 points. Le droit à l'erreur est faible.

var data = {
	"difficulte": "difficile",
	"penalite_qcm": -2, 
	"batiments": {
		# 1. Resto U
		"resto_u": {
			"requis": {"competence": 25, "credibilite": 20},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -3, "credibilite": -3},
			"questions": [
				{"q": "Quelle est la température réglementaire de maintien au chaud des plats ?", "r": ["+63°C minimum", "+50°C", "+100°C", "+40°C"], "ok": "+63°C minimum", "exp": "En dessous de 63°C, le développement bactérien reprend rapidement."},
				{"q": "La désinfection des mains est-elle obligatoire à l'entrée ?", "r": ["Recommandée (règles d'hygiène)", "Non, interdit", "Seulement pour le personnel", "Seulement si on est malade"], "ok": "Recommandée (règles d'hygiène)", "exp": "L'hygiène des mains est la première barrière contre les contaminations collectives."},
				{"q": "Combien de temps l'argent reste-t-il sur Izly sans utilisation ?", "r": ["Pas de limite", "1 an", "1 mois", "Il disparaît à Noël"], "ok": "Pas de limite", "exp": "Le solde reste disponible tant que le compte est actif."},
				{"q": "Quels couverts doit-on trier spécifiquement ?", "r": ["Souvent aucun (lavage)", "Le plastique", "Le métal", "Les serviettes"], "ok": "Souvent aucun (lavage)", "exp": "Dans la plupart des RU, les couverts en métal sont lavés, seuls les déchets alimentaires sont triés."}
			]
		},
		# 2. Bibliothèque
		"bibliotheque": {
			"requis": {"competence": 20, "credibilite": 15},
			"recompense": {"competence": 12, "credibilite": 12},
			"penalite": {"competence": -3, "credibilite": -3},
			"questions": [
				{"q": "Qu'est-ce que le plagiat universitaire ?", "r": ["Copier sans citer la source", "Lire un livre", "Citer un auteur", "Écrire un poème"], "ok": "Copier sans citer la source", "exp": "Le plagiat est une fraude grave passible de section disciplinaire."},
				{"q": "Que signifie PEB ?", "r": ["Prêt Entre Bibliothèques", "Projet d'Étude Bibliographique", "Prêt Étudiant Bancaire", "Petit Espace Bureau"], "ok": "Prêt Entre Bibliothèques", "exp": "Ce service permet de faire venir un ouvrage situé dans une autre ville."},
				{"q": "Peut-on numériser un livre entier au scanner ?", "r": ["Non, respect du droit d'auteur", "Oui, tout le temps", "Seulement s'il est vieux", "Oui en payant"], "ok": "Non, respect du droit d'auteur", "exp": "La copie intégrale est interdite, on ne peut copier qu'une courte partie (10%)."},
				{"q": "Comment réserver un livre déjà emprunté ?", "r": ["Via le catalogue en ligne", "En laissant un mot", "En attendant devant", "Impossible"], "ok": "Via le catalogue en ligne", "exp": "Vous serez prévenu par mail dès que le document sera retourné."}
			]
		},
		# 3. Salle de sport
		"salle_de_sport": {
			"requis": {"competence": 20, "credibilite": 10},
			"recompense": {"competence": 12, "credibilite": 10},
			"penalite": {"competence": -3, "credibilite": -3},
			"questions": [
				{"q": "En pratique libre, qui est responsable en cas de blessure ?", "r": ["L'étudiant (Responsabilité Civile)", "L'université", "Le concierge", "La sécu"], "ok": "L'étudiant (Responsabilité Civile)", "exp": "Hors cours encadré par un prof, vous pratiquez sous votre propre responsabilité."},
				{"q": "Combien de crédits ECTS rapporte le sport noté ?", "r": ["Variable (souvent 1.5 à 3)", "10 ECTS", "0 ECTS", "50 ECTS"], "ok": "Variable (souvent 1.5 à 3)", "exp": "Cela dépend des maquettes pédagogiques de chaque filière."},
				{"q": "L'accès aux salles de musculation nécessite...", "r": ["Une serviette et une carte", "Un certificat de bodybuilder", "De payer à l'entrée", "Rien"], "ok": "Une serviette et une carte", "exp": "La serviette est obligatoire pour l'hygiène sur les machines."},
				{"q": "Peut-on valider deux sports différents en UE ?", "r": ["Rarement, souvent 1 par semestre", "Oui, autant qu'on veut", "Non, aucun", "Seulement en L3"], "ok": "Rarement, souvent 1 par semestre", "exp": "Généralement, une seule note de sport est prise en compte par semestre."}
			]
		},
		# 4. Service Administratif
		"service_admin": {
			"requis": {"competence": 30, "credibilite": 25},
			"recompense": {"competence": 20, "credibilite": 20},
			"penalite": {"competence": -3, "credibilite": -3},
			"questions": [
				{"q": "Quelle commission gère la vie étudiante (bourses, social...) ?", "r": ["La CFVU", "Le CA", "Le CROUS", "Le BDE"], "ok": "La CFVU", "exp": "La Commission de la Formation et de la Vie Universitaire décide des mesures sociales."},
				{"q": "Le vote du budget de l'université est fait par...", "r": ["Le Conseil d'Administration (CA)", "Les étudiants", "Le ministre", "Le comptable"], "ok": "Le Conseil d'Administration (CA)", "exp": "C'est l'organe politique principal qui décide de la stratégie et des finances."},
				{"q": "En cas de fraude à un examen, qui statue ?", "r": ["La section disciplinaire", "Le prof", "La police", "Le délégué"], "ok": "La section disciplinaire", "exp": "C'est un tribunal interne qui peut prononcer des sanctions allant jusqu'à l'exclusion définitive."},
				{"q": "Peut-on contester une note ?", "r": ["Oui, demande de consultation de copie", "Non, c'est définitif", "Oui, en payant", "Seulement si on a < 5"], "ok": "Oui, demande de consultation de copie", "exp": "L'étudiant a le droit de voir sa copie et de demander une explication au correcteur."}
			]
		},
		# 5. Infirmerie
		"infirmerie": {
			"requis": {"competence": 25, "credibilite": 30},
			"recompense": {"competence": 15, "credibilite": 25},
			"penalite": {"competence": -3, "credibilite": -3},
			"questions": [
				{"q": "Comment éliminer les DASRI (déchets infectieux) ?", "r": ["Conteneurs jaunes spécifiques", "Poubelle noire", "Dans l'évier", "Poubelle papier"], "ok": "Conteneurs jaunes spécifiques", "exp": "Ils suivent une filière d'incinération sécurisée stricte."},
				{"q": "Le médecin du SSU peut-il être votre médecin traitant ?", "r": ["Rarement (sauf exception)", "Oui, toujours", "C'est obligatoire", "Non, jamais"], "ok": "Rarement (sauf exception)", "exp": "Le SSU fait de la prévention et des soins ponctuels, mais ne remplace pas la médecine de ville."},
				{"q": "Quel est le numéro d'urgence européen ?", "r": ["112", "15", "18", "911"], "ok": "112", "exp": "Le 112 fonctionne dans toute l'Europe, même sans réseau ou crédit."},
				{"q": "Peut-on obtenir un aménagement d'examens pour handicap ?", "r": ["Oui, avis médical SSU obligatoire", "Non", "Il suffit de demander au prof", "C'est automatique"], "ok": "Oui, avis médical SSU obligatoire", "exp": "Seul le médecin agréé du SSU peut recommander officiellement un tiers-temps."}
			]
		},
		# 6. Matériel Informatique
		"batiment_informatique": {
			"requis": {"competence": 30, "credibilite": 10},
			"recompense": {"competence": 20, "credibilite": 10},
			"penalite": {"competence": -3, "credibilite": -3},
			"questions": [
				{"q": "Quelle donnée est une 'donnée personnelle' (RGPD) ?", "r": ["Une adresse IP", "La météo", "Un code postal seul", "Une date"], "ok": "Une adresse IP", "exp": "Une adresse IP permet d'identifier indirectement une personne, elle est donc protégée."},
				{"q": "Le chiffrement 'WPA2/WPA3' concerne...", "r": ["La sécurité du Wifi", "La vitesse du processeur", "La taille de l'écran", "Le son"], "ok": "La sécurité du Wifi", "exp": "C'est le protocole qui empêche les autres de lire vos données sur le réseau sans fil."},
				{"q": "Que faire si je reçois un mail suspect d'un prof ?", "r": ["Vérifier l'adresse expéditeur", "Cliquer sur le lien", "Répondre", "L'ouvrir sur mon téléphone"], "ok": "Vérifier l'adresse expéditeur", "exp": "Les pirates usurpent souvent des noms connus (Spoofing). L'adresse réelle les trahit souvent."},
				{"q": "Combien de temps l'université garde-t-elle vos logs de connexion ?", "r": ["Légalement 1 an", "1 jour", "Jamais", "10 ans"], "ok": "Légalement 1 an", "exp": "La loi antiterroriste impose aux fournisseurs d'accès de conserver les traces pendant un an."}
			]
		},
		# 7. Chambre Étudiante
		"chambre_etudiante": {
			"requis": {"competence": 20, "credibilite": 20},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -3, "credibilite": -3},
			"questions": [
				{"q": "Quel est le délai légal de restitution de caution ?", "r": ["1 mois (si conforme) à 2 mois", "6 mois", "Immédiat", "1 semaine"], "ok": "1 mois (si conforme) à 2 mois", "exp": "Le bailleur a 1 mois si l'état des lieux est conforme, 2 mois s'il y a des dégradations."},
				{"q": "En résidence, qui paie la Taxe d'Habitation ?", "r": ["Personne (exonéré)", "L'étudiant", "Les parents", "Le maire"], "ok": "Personne (exonéré)", "exp": "Les logements gérés par le CROUS (résidences universitaires) sont exonérés."},
				{"q": "L'accès au logement CROUS est-il garanti 3 ans ?", "r": ["Non, renouvellement annuel", "Oui, garanti", "Seulement en Master", "C'est à vie"], "ok": "Non, renouvellement annuel", "exp": "Le droit d'occupation est précaire et révocable, il faut refaire un dossier chaque année."},
				{"q": "Peut-on changer de chambre en cours d'année ?", "r": ["Possible sur demande justifiée", "Non, interdit", "Oui, on échange les clés", "Seulement la nuit"], "ok": "Possible sur demande justifiée", "exp": "C'est possible (bruit, problème technique) selon les disponibilités et l'accord de la direction."}
			]
		},
		# 8. Orientation
		"orientation": {
			"requis": {"competence": 20, "credibilite": 15},
			"recompense": {"competence": 15, "credibilite": 10},
			"penalite": {"competence": -3, "credibilite": -3},
			"questions": [
				{"q": "Combien d'ECTS pour valider une Licence complète ?", "r": ["180 ECTS", "60 ECTS", "100 ECTS", "300 ECTS"], "ok": "180 ECTS", "exp": "3 années x 60 crédits par an = 180 crédits européens."},
				{"q": "Qu'est-ce que la sélection en Master ?", "r": ["Entrée sur dossier/concours", "Automatique pour tous", "Tirage au sort", "Premier arrivé premier servi"], "ok": "Entrée sur dossier/concours", "exp": "L'entrée en Master 1 n'est plus de droit, elle est sélective selon les capacités d'accueil."},
				{"q": "La gratification de stage est obligatoire à partir de...", "r": ["2 mois (44 jours) de présence", "1 semaine", "6 mois", "Dès le 1er jour"], "ok": "2 mois (44 jours) de présence", "exp": "En dessous de ce seuil, la rémunération est facultative pour l'employeur."},
				{"q": "Qu'est-ce qu'un RNCP ?", "r": ["Répertoire National des Certifications", "Règlement National des Cours", "Registre des Nouveaux Chefs", "Relevé de Notes"], "ok": "Répertoire National des Certifications", "exp": "C'est le registre qui prouve qu'un diplôme est reconnu par l'État et le marché du travail."}
			]
		}
	}
}
