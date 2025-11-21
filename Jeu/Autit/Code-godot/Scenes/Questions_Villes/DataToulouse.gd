# DataToulouse.gd
extends Node

# Données pour le niveau FACILE (Toulouse)
# Particularité : Pas de pénalité aux QCM (0) et prérequis bas.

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
				{"q": "Combien coûte le repas social au RU pour un boursier ?", "r": ["1€", "3,30€", "Gratuit", "5€"], "ok": "1€", "exp": "Le tarif social à 1€ s'applique aux boursiers et aux étudiants en situation de précarité."},
				{"q": "Peut-on payer en espèces au guichet du RU ?", "r": ["Non, Izly uniquement", "Oui", "Parfois", "Seulement les pièces"], "ok": "Non, Izly uniquement", "exp": "Le paiement est 100% dématérialisé via la carte étudiante ou l'appli Izly."},
				{"q": "Peut-on emporter son repas ?", "r": ["Oui", "Non", "Seulement le dessert", "Seulement le soir"], "ok": "Oui", "exp": "La plupart des RU proposent une vente à emporter."},
				{"q": "Les repas sont-ils équilibrés ?", "r": ["Oui, validés par des nutritionnistes", "Non, c'est que des frites", "Ça dépend du chef", "Seulement le midi"], "ok": "Oui, validés par des nutritionnistes", "exp": "Les menus respectent des règles nutritionnelles strictes."}
			]
		},
		# 2. Bibliothèque
		"bibliotheque": {
			"requis": {"competence": 5, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "L'inscription à la BU est-elle payante ?", "r": ["Non, incluse dans la scolarité", "Oui, 10€", "Oui, 50€", "Seulement pour les externes"], "ok": "Non, incluse dans la scolarité", "exp": "L'accès et le prêt sont gratuits pour tous les étudiants inscrits."},
				{"q": "Faut-il garder le silence en salle de lecture ?", "r": ["Oui", "Non", "On peut chuchoter fort", "Musique autorisée"], "ok": "Oui", "exp": "Le silence est requis pour respecter le travail des autres étudiants."},
				{"q": "Peut-on réserver une salle de travail ?", "r": ["Oui, via Affluences ou l'ENT", "Non, premier arrivé premier servi", "Seulement les profs", "Il faut payer"], "ok": "Oui, via Affluences ou l'ENT", "exp": "Il est possible de réserver des box pour travailler en groupe."},
				{"q": "Que faire si je perds un livre ?", "r": ["Le racheter ou le rembourser", "Rien, tant pis", "Le voler ailleurs", "Dire qu'on ne l'a jamais eu"], "ok": "Le racheter ou le rembourser", "exp": "Tout document perdu ou détérioré doit être remplacé."}
			]
		},
		# 3. Salle de sport
		"salle_de_sport": {
			"requis": {"competence": 5, "credibilite": 0},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "Faut-il des baskets propres pour entrer ?", "r": ["Oui, obligatoires", "Non", "Peu importe", "Seulement s'il pleut"], "ok": "Oui, obligatoires", "exp": "Pour préserver les sols et l'hygiène, des chaussures de salle sont exigées (sac à part)."},
				{"q": "Le sport est-il noté ?", "r": ["Oui, si choisi en UE libre", "Non, jamais", "Seulement pour les STAPS", "C'est automatique"], "ok": "Oui, si choisi en UE libre", "exp": "Le sport peut rapporter des points (bonus ou UE) dans votre moyenne."},
				{"q": "Où s'inscrire aux activités ?", "r": ["Sur le site du SUAPS", "À la mairie", "Au secrétariat admin", "Sur Instagram"], "ok": "Sur le site du SUAPS", "exp": "L'inscription se fait en ligne en début de semestre."},
				{"q": "Peut-on venir s'entraîner sans être inscrit ?", "r": ["Non", "Oui", "Le week-end", "Si le prof est sympa"], "ok": "Non", "exp": "L'accès est réservé aux étudiants inscrits pour des questions d'assurance."}
			]
		},
		# 4. Service Administratif
		"service_admin": {
			"requis": {"competence": 10, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "Où trouve-t-on son certificat de scolarité ?", "r": ["Sur l'ENT", "À la mairie", "Au CROUS", "Par la poste"], "ok": "Sur l'ENT", "exp": "Il est téléchargeable numériquement dans votre Espace Numérique de Travail."},
				{"q": "La carte étudiante sert-elle de moyen de paiement ?", "r": ["Oui, via Izly", "Non", "Seulement à la BU", "C'est une carte bancaire"], "ok": "Oui, via Izly", "exp": "La puce Izly permet de payer au RU et aux photocopieurs."},
				{"q": "Quand se font les inscriptions administratives ?", "r": ["En juillet/août", "En janvier", "À Noël", "En avril"], "ok": "En juillet/août", "exp": "L'inscription se fait l'été avant la rentrée de septembre."},
				{"q": "Que faire en cas de changement d'adresse ?", "r": ["Le signaler à la scolarité", "Rien", "Le dire au prof", "Changer de fac"], "ok": "Le signaler à la scolarité", "exp": "Il faut maintenir ses coordonnées à jour pour recevoir les courriers officiels."}
			]
		},
		# 5. Infirmerie
		"infirmerie": {
			"requis": {"competence": 5, "credibilite": 10},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "L'infirmière peut-elle donner des médicaments ?", "r": ["Oui, certains", "Non, jamais", "Seulement de l'eau", "Seulement sur ordonnance"], "ok": "Oui, certains", "exp": "Elle peut délivrer des médicaments courants ou d'urgence dans le cadre de son rôle propre."},
				{"q": "Les consultations psy sont-elles possibles ?", "r": ["Oui, gratuitement", "Non", "C'est payant", "Seulement à l'hôpital"], "ok": "Oui, gratuitement", "exp": "Les services de santé universitaire (SSU) proposent un soutien psychologique gratuit."},
				{"q": "Le SSU peut-il délivrer un certificat pour le sport ?", "r": ["Oui", "Non", "Seulement pour la piscine", "Jamais"], "ok": "Oui", "exp": "Les médecins du SSU peuvent faire passer la visite médicale obligatoire."},
				{"q": "Est-ce que c'est confidentiel ?", "r": ["Oui, secret médical", "Non, les profs savent", "Non, les parents savent", "Ça dépend"], "ok": "Oui, secret médical", "exp": "Tout ce qui se dit à l'infirmerie est couvert par le secret médical absolu."}
			]
		},
		# 6. Matériel Informatique
		"batiment_informatique": {
			"requis": {"competence": 10, "credibilite": 0},
			"recompense": {"competence": 10, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "Peut-on installer des jeux sur les PC de la fac ?", "r": ["Non", "Oui", "Si c'est éducatif", "Pendant la pause"], "ok": "Non", "exp": "L'usage est strictement réservé aux activités pédagogiques et de recherche."},
				{"q": "Doit-on verrouiller sa session en partant ?", "r": ["Oui, toujours", "Non", "Seulement le soir", "C'est automatique"], "ok": "Oui, toujours", "exp": "Ne jamais laisser une session ouverte pour éviter l'usurpation d'identité."},
				{"q": "A-t-on un quota d'impression ?", "r": ["Souvent oui", "Non, illimité", "On ne peut pas imprimer", "C'est payant en bitcoins"], "ok": "Souvent oui", "exp": "Chaque étudiant dispose d'un quota (gratuit ou payant) pour imprimer."},
				{"q": "Le téléchargement illégal est-il surveillé ?", "r": ["Oui, par la DSI", "Non", "Seulement les films", "C'est autorisé"], "ok": "Oui, par la DSI", "exp": "Le réseau universitaire est surveillé et le téléchargement illégal est sanctionné."}
			]
		},
		# 7. Chambre Étudiante (Logement)
		"logement_crous": {
			"requis": {"competence": 5, "credibilite": 5},
			"recompense": {"competence": 5, "credibilite": 5},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "A-t-on le droit de fumer dans sa chambre ?", "r": ["Non, interdit", "Oui, fenêtre ouverte", "Oui", "Si on a un balcon"], "ok": "Non, interdit", "exp": "Il est interdit de fumer dans les lieux publics et collectifs, y compris les chambres Crous."},
				{"q": "Peut-on héberger quelqu'un durablement ?", "r": ["Non", "Oui", "Si on paie plus", "Si c'est un étudiant"], "ok": "Non", "exp": "L'hébergement tiers permanent est interdit, le logement est nominatif."},
				{"q": "Qui contacter en cas de fuite d'eau ?", "r": ["L'accueil / maintenance", "Les pompiers", "Le recteur", "Personne"], "ok": "L'accueil / maintenance", "exp": "Il faut signaler tout problème technique via le formulaire de maintenance ou l'accueil."},
				{"q": "Le wifi est-il fourni ?", "r": ["Généralement oui (Wifirst...)", "Non, jamais", "Il faut sa propre box", "Seulement en 4G"], "ok": "Généralement oui (Wifirst...)", "exp": "La plupart des résidences sont équipées d'un fournisseur d'accès internet inclus."}
			]
		},
		# 8. Orientation / Insertion
		"orientation": {
			"requis": {"competence": 0, "credibilite": 5},
			"recompense": {"competence": 10, "credibilite": 0},
			"penalite": {"competence": -1, "credibilite": -1},
			"questions": [
				{"q": "Qui aide à faire un CV ?", "r": ["Le service orientation (BAIP)", "Le doyen", "Le concierge", "La BU"], "ok": "Le service orientation (BAIP)", "exp": "Le Bureau d'Aide à l'Insertion Professionnelle aide à rédiger CV et lettres de motivation."},
				{"q": "Peut-on changer de filière en cours d'année ?", "r": ["Oui, sous conditions", "Non, jamais", "C'est automatique", "Seulement en L3"], "ok": "Oui, sous conditions", "exp": "Des passerelles existent souvent à la fin du 1er semestre."},
				{"q": "Où trouver des offres de stage ?", "r": ["Plateforme PStage / Espace Avenir", "Sur TikTok", "Au RU", "Dans la rue"], "ok": "Plateforme PStage / Espace Avenir", "exp": "L'université centralise les offres vérifiées sur sa plateforme carrière."},
				{"q": "Qu'est-ce qu'un 'Alumni' ?", "r": ["Un ancien élève", "Un diplôme", "Une matière", "Un logiciel"], "ok": "Un ancien élève", "exp": "Le réseau Alumni regroupe les anciens diplômés, utile pour trouver du travail."}
			]
		}
	}
}
