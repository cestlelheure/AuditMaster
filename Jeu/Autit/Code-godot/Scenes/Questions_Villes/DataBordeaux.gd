# DataBordeaux.gd
extends Node

# Données pour le niveau FACILE (Bordeaux)
# Même difficulté que Toulouse : Pénalité QCM = 0.

var data = {
	"difficulte": "facile",
	"penalite_qcm": 0, 
	"batiments": {
		# 1. Resto U
		"resto_u": {
			"requis": {"competence": 5, "credibilite": 0},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit du Restaurant Universitaire. Votre mission est de vérifier le respect des normes d'hygiène (HACCP), la bonne application de la tarification sociale et le fonctionnement des moyens de paiement.",
			"questions": [
				{
					"question": "Doit-on débarrasser son plateau ?",
					"reponses": ["Oui, sur les chariots", "Non, il y a du personnel", "Seulement les couverts", "On le laisse sur la table"],
					"correcte": "Oui, sur les chariots",
					"explication": "Le débarrassage et le tri des déchets sont à la charge de l'étudiant."
				},
				{
					"question": "Combien de points (plats) compose un repas standard ?",
					"reponses": ["6 points", "3 points", "10 points", "À volonté"],
					"correcte": "6 points",
					"explication": "Généralement : 1 plat principal (4 ou 5 pts) + 1 ou 2 périphériques (entrée/dessert)."
				},
				{
					"question": "Peut-on inviter une personne extérieure ?",
					"reponses": ["Oui, tarif passager", "Non, interdit", "Seulement la famille", "Oui, c'est gratuit"],
					"correcte": "Oui, tarif passager",
					"explication": "Les extérieurs peuvent manger mais paient un tarif plus élevé."
				},
				{
					"question": "Y a-t-il de l'eau potable gratuite ?",
					"reponses": ["Oui, aux fontaines", "Non, payante", "Seulement en bouteille", "Juste l'eau de pluie"],
					"correcte": "Oui, aux fontaines",
					"explication": "L'eau est gratuite et en libre-service dans tous les RU."
				}
			]
		},
		# 2. Bibliothèque
		"bibliotheque": {
			"requis": {"competence": 5, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit de la Bibliothèque Universitaire. Contrôlez les règles d'emprunt des ouvrages, le respect du silence dans les salles de lecture et l'accès aux ressources numériques.",
			"questions": [
				{
					"question": "Si j'oublie ma carte étudiante, puis-je emprunter ?",
					"reponses": ["Non", "Oui, avec une CNI", "Oui, en donnant mon nom", "Seulement un magazine"],
					"correcte": "Non",
					"explication": "La carte étudiante (ou appli) est indispensable pour biper les livres."
				},
				{
					"question": "Peut-on travailler en groupe ?",
					"reponses": ["Oui, dans les salles dédiées", "Non, silence absolu", "Oui, partout", "Seulement dans le couloir"],
					"correcte": "Oui, dans les salles dédiées",
					"explication": "Les BU modernes disposent de 'box' ou salles de travail en groupe insonorisées."
				},
				{
					"question": "Comment se connecter au Wifi ?",
					"reponses": ["Réseau Eduroam", "Réseau FreeWifi", "Réseau Profs", "Pas de wifi"],
					"correcte": "Réseau Eduroam",
					"explication": "Eduroam est le réseau sécurisé pour les étudiants."
				},
				{
					"question": "Que se passe-t-il en cas de retard de rendu ?",
					"reponses": ["Suspension de prêt", "Amende de 100€", "Exclusion de la fac", "Rien"],
					"correcte": "Suspension de prêt",
					"explication": "Une pénalité de temps (jours de suspension) est appliquée en cas de retard."
				}
			]
		},
		# 3. Salle de sport
		"salle_de_sport": {
			"requis": {"competence": 5, "credibilite": 0},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit des installations sportives (SUAPS). Inspectez la sécurité des équipements, les conditions d'accès pour les étudiants et la couverture des risques en pratique libre.",
			"questions": [
				{
					"question": "L'accès à la piscine universitaire est-il possible ?",
					"reponses": ["Souvent oui (créneaux)", "Non, jamais", "C'est réservé aux nageurs pro", "Seulement l'été"],
					"correcte": "Souvent oui (créneaux)",
					"explication": "Le SUAPS propose souvent des créneaux piscine inclus ou à tarif réduit."
				},
				{
					"question": "Le sport rapporte-t-il des points bonus ?",
					"reponses": ["Oui, selon les facs", "Non, jamais", "Seulement si on gagne", "C'est une légende"],
					"correcte": "Oui, selon les facs",
					"explication": "La plupart des universités offrent une option 'Bonus Sport' dans la moyenne."
				},
				{
					"question": "Peut-on emprunter du matériel (raquettes...) ?",
					"reponses": ["Oui, contre carte étudiant", "Non, il faut le sien", "Seulement les balles", "C'est payant"],
					"correcte": "Oui, contre carte étudiant",
					"explication": "Le matériel est prêté en échange de la carte étudiante laissée en caution."
				},
				{
					"question": "Y a-t-il des douches ?",
					"reponses": ["Oui", "Non", "Seulement pour les profs", "Seulement de l'eau froide"],
					"correcte": "Oui",
					"explication": "Des vestiaires et douches sont disponibles dans les installations du SUAPS."
				}
			]
		},
		# 4. Service Administratif
		"service_admin": {
			"requis": {"competence": 10, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit des Services Administratifs. Vérifiez l'efficacité des procédures d'inscription, la gestion des bourses et la transparence des instances décisionnelles (CA, CFVU).",
			"questions": [
				{
					"question": "J'ai perdu ma carte étudiante (Izly), que faire ?",
					"reponses": ["Faire opposition sur le web", "Appeler la police", "Racheter un repas", "Attendre"],
					"correcte": "Faire opposition sur le web",
					"explication": "Il faut bloquer le compte Izly immédiatement en ligne pour protéger son argent."
				},
				{
					"question": "La bourse est versée :",
					"reponses": ["Tous les mois", "Une fois par an", "Tous les trimestres", "À la fin de l'année"],
					"correcte": "Tous les mois",
					"explication": "Le versement est mensuel, généralement sur 10 mois."
				},
				{
					"question": "Quel papier faut-il pour un examen ?",
					"reponses": ["Carte étudiant + CNI", "Juste un stylo", "Le carnet de santé", "Une lettre de motivation"],
					"correcte": "Carte étudiant + CNI",
					"explication": "L'identité doit être prouvée pour passer l'épreuve."
				},
				{
					"question": "Qui décide des notes finales ?",
					"reponses": ["Le jury souverain", "Le prof seul", "L'ordinateur", "Le délégué"],
					"correcte": "Le jury souverain",
					"explication": "Le jury d'examen valide les notes et la délivrance du diplôme."
				}
			]
		},
		# 5. Infirmerie
		"infirmerie": {
			"requis": {"competence": 5, "credibilite": 10},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit du Service de Santé (SSU). Assurez-vous du strict respect du secret médical, de la gestion sécurisée des déchets de soins (DASRI) et de l'accès gratuit aux soins.",
			"questions": [
				{
					"question": "Peut-on obtenir une contraception gratuite ?",
					"reponses": ["Oui (préservatifs, pilule...)", "Non, c'est payant", "Seulement les mineurs", "Non, aller en pharmacie"],
					"correcte": "Oui (préservatifs, pilule...)",
					"explication": "Les SSU distribuent gratuitement des moyens de contraception et dépistage."
				},
				{
					"question": "Les vaccins sont-ils possibles sur place ?",
					"reponses": ["Oui", "Non", "Seulement la grippe", "C'est interdit"],
					"correcte": "Oui",
					"explication": "Le service de santé peut mettre à jour vos vaccinations."
				},
				{
					"question": "Je suis malade pour un partiel, qui me justifie ?",
					"reponses": ["Médecin traitant ou SSU", "Mes parents", "Je m'auto-justifie", "L'infirmière scolaire"],
					"correcte": "Médecin traitant ou SSU",
					"explication": "Seul un certificat médical officiel peut justifier une absence à un examen."
				},
				{
					"question": "Y a-t-il des dentistes au SSU ?",
					"reponses": ["Rarement, mais orientation possible", "Oui, toujours", "C'est obligatoire", "Non, jamais"],
					"correcte": "Rarement, mais orientation possible",
					"explication": "Certains centres ont des dentistes, sinon ils orientent vers des partenaires."
				}
			]
		},
		# 6. Matériel Informatique
		"batiment_informatique": {
			"requis": {"competence": 10, "credibilite": 0},
			"recompense": {"competence": 10, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit du Parc Informatique. Vérifiez la sécurité du réseau (Wifi), la protection des données personnelles (RGPD) et le respect de la charte informatique par les usagers.",
			"questions": [
				{
					"question": "J'ai trouvé une clé USB par terre, je fais quoi ?",
					"reponses": ["Je ne la branche surtout pas", "Je regarde ce qu'il y a dessus", "Je la garde", "Je la formate"],
					"correcte": "Je ne la branche surtout pas",
					"explication": "Brancher une clé inconnue est un risque majeur de virus pour le réseau."
				},
				{
					"question": "Y a-t-il un quota d'impression ?",
					"reponses": ["Souvent oui (ex: Corep)", "Non, illimité", "On n'imprime plus", "C'est 1000 pages/jour"],
					"correcte": "Souvent oui (ex: Corep)",
					"explication": "L'impression est souvent payante ou limitée par un quota annuel."
				},
				{
					"question": "C'est quoi Moodle ?",
					"reponses": ["Plateforme de cours en ligne", "Une marque de nouilles", "Le nom du Wifi", "Un logiciel de dessin"],
					"correcte": "Plateforme de cours en ligne",
					"explication": "Moodle est l'outil standard pour récupérer les cours et rendre les devoirs."
				},
				{
					"question": "À quoi sert le VPN de la fac ?",
					"reponses": ["Accéder aux ressources depuis chez soi", "Pirater des films", "Aller sur le Darknet", "Jouer en ligne"],
					"correcte": "Accéder aux ressources depuis chez soi",
					"explication": "Le VPN permet d'accéder aux revues scientifiques et serveurs comme si on était sur le campus."
				}
			]
		},
		# 7. Chambre Étudiante
		"logement_crous": {
			"requis": {"competence": 5, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit des Résidences Universitaires. Contrôlez la conformité des normes incendie, les règles de vie commune et les procédures légales d'entrée et de sortie des lieux.",
			"questions": [
				{
					"question": "Puis-je avoir un animal de compagnie ?",
					"reponses": ["Généralement interdit", "Oui, un chien", "Oui, un chat", "Oui, un poney"],
					"correcte": "Généralement interdit",
					"explication": "Pour des raisons d'hygiène et de bruit, les animaux sont souvent interdits en Cité U."
				},
				{
					"question": "Ai-je le droit de repeindre les murs ?",
					"reponses": ["Non", "Oui en blanc", "Oui en rouge", "Si je remets comme avant"],
					"correcte": "Non",
					"explication": "Il est interdit de modifier la structure ou la peinture du logement."
				},
				{
					"question": "Puis-je inviter un ami à dormir ?",
					"reponses": ["Oui, temporairement", "Non, jamais", "Oui, il peut emménager", "Seulement s'il paie"],
					"correcte": "Oui, temporairement",
					"explication": "L'hébergement temporaire est toléré, mais pas l'installation durable d'un tiers."
				},
				{
					"question": "Où jeter mes poubelles ?",
					"reponses": ["Locaux poubelles (tri sélectif)", "Par la fenêtre", "Dans le couloir", "Dans la cuisine commune"],
					"correcte": "Locaux poubelles (tri sélectif)",
					"explication": "Le respect du tri et la propreté des parties communes sont obligatoires."
				}
			]
		},
		# 8. Orientation
		"orientation": {
			"requis": {"competence": 0, "credibilite": 5},
			"recompense": {"competence": 10, "credibilite": 0},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Audit du Service d'Orientation et Insertion. Évaluez la qualité de l'accompagnement des étudiants, la gestion administrative des stages et l'aide à la poursuite d'études.",
			"questions": [
				{
					"question": "La convention de stage est-elle obligatoire ?",
					"reponses": ["Oui, toujours", "Non, si c'est l'été", "Non, si c'est court", "Seulement si payé"],
					"correcte": "Oui, toujours",
					"explication": "C'est le document légal obligatoire qui couvre l'étudiant (assurance) en entreprise."
				},
				{
					"question": "C'est quoi une année de césure ?",
					"reponses": ["Une pause d'un an approuvée", "Un redoublement", "Un arrêt définitif", "Des vacances"],
					"correcte": "Une pause d'un an approuvée",
					"explication": "L'étudiant peut suspendre ses études pendant un an pour un projet personnel ou pro."
				},
				{
					"question": "Qui sont les Alumni ?",
					"reponses": ["Les anciens élèves", "Les profs", "Les nouveaux", "Les étrangers"],
					"correcte": "Les anciens élèves",
					"explication": "Le réseau des anciens est crucial pour trouver des opportunités professionnelles."
				},
				{
					"question": "C'est quoi un Job Dating ?",
					"reponses": ["Rencontre express recruteurs", "Site de rencontre", "Travail de nuit", "Stage d'été"],
					"correcte": "Rencontre express recruteurs",
					"explication": "Des événements organisés par la fac pour rencontrer des entreprises rapidement."
				}
			]
		}
	}
}
