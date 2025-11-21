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
			"questions": [
				{"q": "Doit-on débarrasser son plateau ?", "r": ["Oui, sur les chariots", "Non, il y a du personnel", "Seulement les couverts", "On le laisse sur la table"], "ok": "Oui, sur les chariots", "exp": "Le débarrassage et le tri des déchets sont à la charge de l'étudiant."},
				{"q": "Combien de points (plats) compose un repas standard ?", "r": ["6 points", "3 points", "10 points", "À volonté"], "ok": "6 points", "exp": "Généralement : 1 plat principal (4 ou 5 pts) + 1 ou 2 périphériques (entrée/dessert)."},
				{"q": "Peut-on inviter une personne extérieure ?", "r": ["Oui, tarif passager", "Non, interdit", "Seulement la famille", "Oui, c'est gratuit"], "ok": "Oui, tarif passager", "exp": "Les extérieurs peuvent manger mais paient un tarif plus élevé."},
				{"q": "Y a-t-il de l'eau potable gratuite ?", "r": ["Oui, aux fontaines", "Non, payante", "Seulement en bouteille", "Juste l'eau de pluie"], "ok": "Oui, aux fontaines", "exp": "L'eau est gratuite et en libre-service dans tous les RU."}
			]
		},
		# 2. Bibliothèque
		"bibliotheque": {
			"requis": {"competence": 5, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "Si j'oublie ma carte étudiante, puis-je emprunter ?", "r": ["Non", "Oui, avec une CNI", "Oui, en donnant mon nom", "Seulement un magazine"], "ok": "Non", "exp": "La carte étudiante (ou appli) est indispensable pour biper les livres."},
				{"q": "Peut-on travailler en groupe ?", "r": ["Oui, dans les salles dédiées", "Non, silence absolu", "Oui, partout", "Seulement dans le couloir"], "ok": "Oui, dans les salles dédiées", "exp": "Les BU modernes disposent de 'box' ou salles de travail en groupe insonorisées."},
				{"q": "Comment se connecter au Wifi ?", "r": ["Réseau Eduroam", "Réseau FreeWifi", "Réseau Profs", "Pas de wifi"], "ok": "Réseau Eduroam", "exp": "Eduroam est le réseau sécurisé pour les étudiants."},
				{"q": "Que se passe-t-il en cas de retard de rendu ?", "r": ["Suspension de prêt", "Amende de 100€", "Exclusion de la fac", "Rien"], "ok": "Suspension de prêt", "exp": "Une pénalité de temps (jours de suspension) est appliquée en cas de retard."}
			]
		},
		# 3. Salle de sport
		"salle_de_sport": {
			"requis": {"competence": 5, "credibilite": 0},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "L'accès à la piscine universitaire est-il possible ?", "r": ["Souvent oui (créneaux)", "Non, jamais", "C'est réservé aux nageurs pro", "Seulement l'été"], "ok": "Souvent oui (créneaux)", "exp": "Le SUAPS propose souvent des créneaux piscine inclus ou à tarif réduit."},
				{"q": "Le sport rapporte-t-il des points bonus ?", "r": ["Oui, selon les facs", "Non, jamais", "Seulement si on gagne", "C'est une légende"], "ok": "Oui, selon les facs", "exp": "La plupart des universités offrent une option 'Bonus Sport' dans la moyenne."},
				{"q": "Peut-on emprunter du matériel (raquettes...) ?", "r": ["Oui, contre carte étudiant", "Non, il faut le sien", "Seulement les balles", "C'est payant"], "ok": "Oui, contre carte étudiant", "exp": "Le matériel est prêté en échange de la carte étudiante laissée en caution."},
				{"q": "Y a-t-il des douches ?", "r": ["Oui", "Non", "Seulement pour les profs", "Seulement de l'eau froide"], "ok": "Oui", "exp": "Des vestiaires et douches sont disponibles dans les installations du SUAPS."}
			]
		},
		# 4. Service Administratif
		"service_admin": {
			"requis": {"competence": 10, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "J'ai perdu ma carte étudiante (Izly), que faire ?", "r": ["Faire opposition sur le web", "Appeler la police", "Racheter un repas", "Attendre"], "ok": "Faire opposition sur le web", "exp": "Il faut bloquer le compte Izly immédiatement en ligne pour protéger son argent."},
				{"q": "La bourse est versée :", "r": ["Tous les mois", "Une fois par an", "Tous les trimestres", "À la fin de l'année"], "ok": "Tous les mois", "exp": "Le versement est mensuel, généralement sur 10 mois."},
				{"q": "Quel papier faut-il pour un examen ?", "r": ["Carte étudiant + CNI", "Juste un stylo", "Le carnet de santé", "Une lettre de motivation"], "ok": "Carte étudiant + CNI", "exp": "L'identité doit être prouvée pour passer l'épreuve."},
				{"q": "Qui décide des notes finales ?", "r": ["Le jury souverain", "Le prof seul", "L'ordinateur", "Le délégué"], "ok": "Le jury souverain", "exp": "Le jury d'examen valide les notes et la délivrance du diplôme."}
			]
		},
		# 5. Infirmerie
		"infirmerie": {
			"requis": {"competence": 5, "credibilite": 10},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "Peut-on obtenir une contraception gratuite ?", "r": ["Oui (préservatifs, pilule...)", "Non, c'est payant", "Seulement les mineurs", "Non, aller en pharmacie"], "ok": "Oui (préservatifs, pilule...)", "exp": "Les SSU distribuent gratuitement des moyens de contraception et dépistage."},
				{"q": "Les vaccins sont-ils possibles sur place ?", "r": ["Oui", "Non", "Seulement la grippe", "C'est interdit"], "ok": "Oui", "exp": "Le service de santé peut mettre à jour vos vaccinations."},
				{"q": "Je suis malade pour un partiel, qui me justifie ?", "r": ["Médecin traitant ou SSU", "Mes parents", "Je m'auto-justifie", "L'infirmière scolaire"], "ok": "Médecin traitant ou SSU", "exp": "Seul un certificat médical officiel peut justifier une absence à un examen."},
				{"q": "Y a-t-il des dentistes au SSU ?", "r": ["Rarement, mais orientation possible", "Oui, toujours", "C'est obligatoire", "Non, jamais"], "ok": "Rarement, mais orientation possible", "exp": "Certains centres ont des dentistes, sinon ils orientent vers des partenaires."}
			]
		},
		# 6. Matériel Informatique
		"batiment_informatique": {
			"requis": {"competence": 10, "credibilite": 0},
			"recompense": {"competence": 10, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "J'ai trouvé une clé USB par terre, je fais quoi ?", "r": ["Je ne la branche surtout pas", "Je regarde ce qu'il y a dessus", "Je la garde", "Je la formate"], "ok": "Je ne la branche surtout pas", "exp": "Brancher une clé inconnue est un risque majeur de virus pour le réseau."},
				{"q": "Y a-t-il un quota d'impression ?", "r": ["Souvent oui (ex: Corep)", "Non, illimité", "On n'imprime plus", "C'est 1000 pages/jour"], "ok": "Souvent oui (ex: Corep)", "exp": "L'impression est souvent payante ou limitée par un quota annuel."},
				{"q": "C'est quoi Moodle ?", "r": ["Plateforme de cours en ligne", "Une marque de nouilles", "Le nom du Wifi", "Un logiciel de dessin"], "ok": "Plateforme de cours en ligne", "exp": "Moodle est l'outil standard pour récupérer les cours et rendre les devoirs."},
				{"q": "À quoi sert le VPN de la fac ?", "r": ["Accéder aux ressources depuis chez soi", "Pirater des films", "Aller sur le Darknet", "Jouer en ligne"], "ok": "Accéder aux ressources depuis chez soi", "exp": "Le VPN permet d'accéder aux revues scientifiques et serveurs comme si on était sur le campus."}
			]
		},
		# 7. Chambre Étudiante
		"chambre_etudiante": {
			"requis": {"competence": 5, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "Puis-je avoir un animal de compagnie ?", "r": ["Généralement interdit", "Oui, un chien", "Oui, un chat", "Oui, un poney"], "ok": "Généralement interdit", "exp": "Pour des raisons d'hygiène et de bruit, les animaux sont souvent interdits en Cité U."},
				{"q": "Ai-je le droit de repeindre les murs ?", "r": ["Non", "Oui en blanc", "Oui en rouge", "Si je remets comme avant"], "ok": "Non", "exp": "Il est interdit de modifier la structure ou la peinture du logement."},
				{"q": "Puis-je inviter un ami à dormir ?", "r": ["Oui, temporairement", "Non, jamais", "Oui, il peut emménager", "Seulement s'il paie"], "ok": "Oui, temporairement", "exp": "L'hébergement temporaire est toléré, mais pas l'installation durable d'un tiers."},
				{"q": "Où jeter mes poubelles ?", "r": ["Locaux poubelles (tri sélectif)", "Par la fenêtre", "Dans le couloir", "Dans la cuisine commune"], "ok": "Locaux poubelles (tri sélectif)", "exp": "Le respect du tri et la propreté des parties communes sont obligatoires."}
			]
		},
		# 8. Orientation
		"orientation": {
			"requis": {"competence": 0, "credibilite": 5},
			"recompense": {"competence": 10, "credibilite": 0},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "La convention de stage est-elle obligatoire ?", "r": ["Oui, toujours", "Non, si c'est l'été", "Non, si c'est court", "Seulement si payé"], "ok": "Oui, toujours", "exp": "C'est le document légal obligatoire qui couvre l'étudiant (assurance) en entreprise."},
				{"q": "C'est quoi une année de césure ?", "r": ["Une pause d'un an approuvée", "Un redoublement", "Un arrêt définitif", "Des vacances"], "ok": "Une pause d'un an approuvée", "exp": "L'étudiant peut suspendre ses études pendant un an pour un projet personnel ou pro."},
				{"q": "Qui sont les Alumni ?", "r": ["Les anciens élèves", "Les profs", "Les nouveaux", "Les étrangers"], "ok": "Les anciens élèves", "exp": "Le réseau des anciens est crucial pour trouver des opportunités professionnelles."},
				{"q": "C'est quoi un Job Dating ?", "r": ["Rencontre express recruteurs", "Site de rencontre", "Travail de nuit", "Stage d'été"], "ok": "Rencontre express recruteurs", "exp": "Des événements organisés par la fac pour rencontrer des entreprises rapidement."}
			]
		}
	}
}
