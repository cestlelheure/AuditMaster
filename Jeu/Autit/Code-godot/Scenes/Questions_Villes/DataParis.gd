# DataParis.gd
extends Node

# Données pour le niveau MOYEN (Paris)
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
				{"q": "Que signifie l'acronyme CROUS ?", "r": ["Centre Régional des Œuvres Universitaires et Scolaires", "Comité Restauration Ouverte Universitaire", "Centre de Recherche Organisationnelle", "Cantine Rapide Ouest Université"], "ok": "Centre Régional des Œuvres Universitaires et Scolaires", "exp": "C'est l'établissement public qui gère la vie étudiante (bourses, logement, resto)."},
				{"q": "Quel est le plafond de paiement journalier standard avec Izly ?", "r": ["30€", "10€", "100€", "Pas de limite"], "ok": "30€", "exp": "Un plafond de sécurité est fixé pour limiter les pertes en cas de vol."},
				{"q": "La formule 'Repas à points', c'est quoi ?", "r": ["On compose son plateau (entrée+plat...)", "On gagne des cadeaux", "C'est un concours de cuisine", "On note le chef"], "ok": "On compose son plateau (entrée+plat...)", "exp": "Chaque élément (entrée, dessert) vaut des points pour atteindre le tarif du repas complet."},
				{"q": "Les étudiants d'autres universités peuvent-ils manger au RU ?", "r": ["Oui, avec leur carte étudiante", "Non, jamais", "Seulement les parisiens", "Il faut un passeport"], "ok": "Oui, avec leur carte étudiante", "exp": "L'accès aux RU est national pour tous les étudiants inscrits dans le supérieur."}
			]
		},
		# 2. Bibliothèque
		"bibliotheque": {
			"requis": {"competence": 10, "credibilite": 10},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Qu'est-ce que le SUDOC ?", "r": ["Le catalogue national des BU", "Un vent du sud", "Un logiciel de maths", "Le nom du directeur"], "ok": "Le catalogue national des BU", "exp": "Le Système Universitaire de Documentation recense tous les ouvrages des universités françaises."},
				{"q": "Peut-on emprunter un livre d'une autre université ?", "r": ["Oui, via le PEB (Prêt Entre Biblio)", "Non, impossible", "Il faut aller le chercher soi-même", "Seulement s'il est numérisé"], "ok": "Oui, via le PEB (Prêt Entre Biblio)", "exp": "Le PEB permet de faire venir un livre d'une autre ville (service parfois payant)."},
				{"q": "Combien de temps peut-on réserver une salle de travail ?", "r": ["Généralement 2h à 4h max", "Toute la journée", "10 minutes", "Une semaine"], "ok": "Généralement 2h à 4h max", "exp": "Pour permettre à tous d'en profiter, la durée de réservation est limitée."},
				{"q": "A-t-on le droit de surligner dans les livres ?", "r": ["Non, jamais", "Oui, au crayon gris", "Oui, si c'est propre", "Seulement les pages importantes"], "ok": "Non, jamais", "exp": "Les ouvrages doivent rester intacts pour les futurs lecteurs."}
			]
		},
		# 3. Salle de sport
		"salle_de_sport": {
			"requis": {"competence": 10, "credibilite": 5},
			"recompense": {"competence": 8, "credibilite": 5},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Qu'est-ce que le statut SHN ?", "r": ["Sportif de Haut Niveau", "Sport Hors Norme", "Sans Heure Nocturne", "Section Handball Nationale"], "ok": "Sportif de Haut Niveau", "exp": "Ce statut permet des aménagements d'emploi du temps pour les compétitions."},
				{"q": "Comment valider une UE Sport ?", "r": ["Assiduité et note pratique/théorie", "Juste en venant", "En gagnant un match", "En payant"], "ok": "Assiduité et note pratique/théorie", "exp": "Comme toute matière, le sport noté demande présence et évaluation."},
				{"q": "L'assurance universitaire couvre-t-elle les blessures ?", "r": ["Oui, durant les cours encadrés", "Non, jamais", "Seulement si c'est grave", "Seulement le prof"], "ok": "Oui, durant les cours encadrés", "exp": "La pratique libre demande souvent une assurance responsabilité civile personnelle."},
				{"q": "Peut-on faire du sport si on est dispensé ?", "r": ["Non, contre-indication médicale", "Oui, doucement", "Oui, en tant qu'arbitre", "Seulement du yoga"], "ok": "Non, contre-indication médicale", "exp": "Une dispense médicale interdit la pratique pour protéger la santé de l'étudiant."}
			]
		},
		# 4. Service Administratif
		"service_admin": {
			"requis": {"competence": 20, "credibilite": 10},
			"recompense": {"competence": 10, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Qu'est-ce que les MCC ?", "r": ["Modalités de Contrôle des Connaissances", "Menu Cantine Chaud", "Master Court Cursus", "Mon Compte Caf"], "ok": "Modalités de Contrôle des Connaissances", "exp": "Ce document officiel définit comment vous serez noté (partiels, contrôle continu...)."},
				{"q": "La présence aux TD (Travaux Dirigés) est-elle obligatoire ?", "r": ["Oui, sauf dispense", "Non, jamais", "Seulement la première fois", "Ça dépend de l'humeur"], "ok": "Oui, sauf dispense", "exp": "Au-delà de 3 absences injustifiées, on peut être déclaré défaillant."},
				{"q": "Comment transférer son dossier vers une autre fac ?", "r": ["Demande de transfert départ/accueil", "Juste s'inscrire ailleurs", "Prendre ses papiers", "Ce n'est pas possible"], "ok": "Demande de transfert départ/accueil", "exp": "Il faut l'accord des deux universités pour transférer le dossier administratif."},
				{"q": "Qui vote les règles de l'université ?", "r": ["Le Conseil d'Administration (CA)", "Le concierge", "Les étudiants seuls", "Le maire de la ville"], "ok": "Le Conseil d'Administration (CA)", "exp": "Le CA, composé de profs, personnels et étudiants élus, vote le budget et les règles."}
			]
		},
		# 5. Infirmerie
		"infirmerie": {
			"requis": {"competence": 10, "credibilite": 15},
			"recompense": {"competence": 8, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Qu'est-ce que le Tiers Payant ?", "r": ["Ne pas avancer les frais médicaux", "Payer 1/3 du prix", "Payer pour 3 personnes", "Une aide au logement"], "ok": "Ne pas avancer les frais médicaux", "exp": "Cela permet à l'assurance maladie et la mutuelle de payer directement le médecin."},
				{"q": "Peut-on voir une assistante sociale au SSU ?", "r": ["Oui, sur rendez-vous", "Non, c'est au CROUS", "Seulement pour les boursiers", "Jamais"], "ok": "Oui, sur rendez-vous", "exp": "Les services de santé travaillent avec des assistantes sociales pour les difficultés de vie."},
				{"q": "L'infirmerie gère-t-elle les aménagements handicap ?", "r": ["Oui, avec le médecin", "Non, c'est la scolarité", "C'est le prof", "Il n'y en a pas"], "ok": "Oui, avec le médecin", "exp": "Le médecin universitaire valide les besoins d'aménagement (tiers temps, secrétaire...)"},
				{"q": "Peut-on se faire dépister (IST) gratuitement ?", "r": ["Oui, c'est confidentiel", "Non, c'est payant", "Seulement le SIDA", "Il faut aller à l'hôpital"], "ok": "Oui, c'est confidentiel", "exp": "Les CeGIDD et SSU proposent des dépistages gratuits et anonymes."}
			]
		},
		# 6. Matériel Informatique
		"batiment_informatique": {
			"requis": {"competence": 20, "credibilite": 5},
			"recompense": {"competence": 12, "credibilite": 5},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Qu'est-ce que le 'Phishing' ?", "r": ["Une arnaque par email (hameçonnage)", "Un logiciel de pêche", "Un virus qui efface tout", "Une mise à jour"], "ok": "Une arnaque par email (hameçonnage)", "exp": "C'est une technique pour voler vos identifiants en se faisant passer pour un service officiel."},
				{"q": "Puis-je brancher mon PC perso sur le réseau filaire ?", "r": ["Souvent interdit (sécurité)", "Oui, aucun problème", "Seulement s'il est neuf", "Oui, avec un câble bleu"], "ok": "Souvent interdit (sécurité)", "exp": "Pour protéger le réseau des virus externes, les ports Ethernet sont souvent restreints."},
				{"q": "À quoi sert l'ENT (Espace Numérique de Travail) ?", "r": ["Accéder aux notes, mails, cours", "Jouer en ligne", "Commander des pizzas", "Discuter avec le recteur"], "ok": "Accéder aux ressources", "exp": "C'est le portail unique pour tous les services numériques de l'étudiant."},
				{"q": "Un mot de passe sécurisé contient...", "r": ["Majuscules, chiffres, symboles", "Sa date de naissance", "123456", "Le nom de son chien"], "ok": "Majuscules, chiffres, symboles", "exp": "La complexité du mot de passe retarde le piratage par force brute."}
			]
		},
		# 7. Chambre Étudiante
		"chambre_etudiante": {
			"requis": {"competence": 15, "credibilite": 15},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Qu'est-ce que l'APL ?", "r": ["Aide Personnalisée au Logement", "Association Pour le Logement", "Assurance Privée Locative", "Avance Pour Loyer"], "ok": "Aide Personnalisée au Logement", "exp": "C'est une aide financière de la CAF pour payer le loyer."},
				{"q": "L'assurance habitation est-elle obligatoire ?", "r": ["Oui, dès l'entrée", "Non, facultative", "Seulement pour le vol", "C'est le Crous qui l'a"], "ok": "Oui, dès l'entrée", "exp": "Le locataire doit obligatoirement s'assurer contre les risques locatifs (incendie, dégât des eaux)."},
				{"q": "Peut-on modifier les meubles ?", "r": ["Non, on ne peut rien jeter", "Oui, tout changer", "Oui, peindre en rose", "On peut les vendre"], "ok": "Non, on ne peut rien jeter", "exp": "Le mobilier appartient au CROUS et doit être présent et en bon état à la sortie."},
				{"q": "La taxe d'habitation est-elle due en Cité U ?", "r": ["Non, exonéré", "Oui, toujours", "Ça dépend de la ville", "Seulement si TV"], "ok": "Non, exonéré", "exp": "Les résidences gérées par le CROUS sont exonérées de taxe d'habitation pour les étudiants."}
			]
		},
		# 8. Orientation
		"orientation": {
			"requis": {"competence": 10, "credibilite": 10},
			"recompense": {"competence": 10, "credibilite": 5},
			"penalite": {"competence": -2, "credibilite": -2},
			"questions": [
				{"q": "Quelle est la différence entre Licence et Bachelor ?", "r": ["Licence = Diplôme d'État", "C'est pareil", "Bachelor est mieux", "Licence c'est en 2 ans"], "ok": "Licence = Diplôme d'État", "exp": "La Licence est un diplôme national universitaire, le Bachelor est souvent un diplôme d'école privée."},
				{"q": "Qu'est-ce qu'une UE 'libre' ou 'ouverture' ?", "r": ["Une option hors filière", "Un cours gratuit", "Une pause", "Un examen facultatif"], "ok": "Une option hors filière", "exp": "Elle permet de découvrir une autre discipline (langue, sport, culture) et rapporte des crédits."},
				{"q": "Le stage est-il rémunéré ?", "r": ["Oui, si > 2 mois", "Toujours", "Jamais", "Seulement en Master"], "ok": "Oui, si > 2 mois", "exp": "La gratification est obligatoire pour tout stage supérieur à 2 mois (ou 44 jours)."},
				{"q": "Peut-on faire une année de césure ?", "r": ["Oui, pour projet pro ou personnel", "Non, interdit", "Seulement si malade", "C'est payer pour rien"], "ok": "Oui, pour projet pro ou personnel", "exp": "La césure permet de suspendre ses études temporairement tout en gardant le statut étudiant."}
			]
		}
	}
}
