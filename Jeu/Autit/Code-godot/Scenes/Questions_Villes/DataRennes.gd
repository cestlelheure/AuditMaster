# DataRennes.gd
extends Node

var data = {
	"difficulte": "facile",
	"penalite_qcm": 0, 
	"batiments": {
		# Tier 1 (10 pts)
		"resto_u": {
			"requis": {"competence": 10, "credibilite": 10},
			"recompense": {"competence": 12, "credibilite": 12},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Inspection du Resto U. Vérifiez les prix et les paiements. [Niveau : Débutant]",
			"questions": [
				{
					"question": "Vous contrôlez la caisse. Un étudiant boursier passe. Quel prix doit-il payer ?",
					"reponses": ["1 euro", "3,30 euros", "Gratuit", "5 euros"],
					"correcte": "1 euro",
					"explication": "Le tarif social pour les boursiers est fixé à 1€ pour les aider financièrement."
				},
				{
					"question": "Un étudiant veut payer son repas avec des pièces. Vous acceptez ?",
					"reponses": ["Non, carte Izly uniquement", "Oui, bien sûr", "Oui mais pas les centimes", "Seulement les billets"],
					"correcte": "Non, carte Izly uniquement",
					"explication": "Les caisses n'acceptent plus de liquide (trop lent et risqué). Tout se paie par carte."
				}
			]
		},
		"salle_de_sport": {
			"requis": {"competence": 10, "credibilite": 10},
			"recompense": {"competence": 15, "credibilite": 10},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Inspection du Sport. Vérifiez les chaussures des étudiants. [Niveau : Débutant]",
			"questions": [
				{
					"question": "Vous regardez les pieds des étudiants à l'entrée. Que vérifiez-vous ?",
					"reponses": ["Qu'ils ont des baskets propres", "La marque des chaussures", "S'ils ont des chaussettes", "La pointure"],
					"correcte": "Qu'ils ont des baskets propres",
					"explication": "Pour ne pas abîmer le sol du gymnase, il faut des chaussures de salle propres (pas celles de la rue)."
				}
			]
		},
		# Tier 2 (25 pts)
		"bibliotheque": {
			"requis": {"competence": 25, "credibilite": 20},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de la Bibliothèque. Vérifiez que c'est bien gratuit. [Niveau : Intermédiaire]",
			"questions": [
				{
					"question": "Un nouvel étudiant demande combien coûte l'inscription à la BU. Réponse ?",
					"reponses": ["C'est gratuit (inclus)", "10 euros", "50 euros", "C'est très cher"],
					"correcte": "C'est gratuit (inclus)",
					"explication": "L'accès aux bibliothèques est gratuit pour tous les étudiants inscrits à l'université."
				}
			]
		},
		"orientation": {
			"requis": {"competence": 20, "credibilite": 25},
			"recompense": {"competence": 15, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de l'Orientation. Vérifiez si on aide bien les étudiants. [Niveau : Intermédiaire]",
			"questions": [
				{
					"question": "Un étudiant ne sait pas faire son CV. Qui peut l'aider ici ?",
					"reponses": ["Le service insertion (BAIP)", "Le concierge", "La bibliothèque", "Le doyen"],
					"correcte": "Le service insertion (BAIP)",
					"explication": "Il existe un bureau spécialisé (BAIP) pour aider à rédiger CV et lettres de motivation."
				}
			]
		},
		"logement_crous": {
			"requis": {"competence": 25, "credibilite": 25},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Visite des chambres. Cherchez les odeurs suspectes. [Niveau : Intermédiaire]",
			"questions": [
				{
					"question": "Ça sent la cigarette dans le couloir. A-t-on le droit de fumer en chambre ?",
					"reponses": ["Non, c'est strictement interdit", "Oui, fenêtre ouverte", "Oui, c'est chez soi", "Si on a un balcon"],
					"correcte": "Non, c'est strictement interdit",
					"explication": "Les résidences sont des lieux collectifs publics. Fumer y est interdit par la loi."
				}
			]
		},
		# Tier 3 (40 pts)
		"service_admin": {
			"requis": {"competence": 35, "credibilite": 40},
			"recompense": {"competence": 20, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Papiers. Vérifiez comment obtenir les documents. [Niveau : Avancé]",
			"questions": [
				{
					"question": "Un étudiant veut son certificat de scolarité. Où le trouve-t-il ?",
					"reponses": ["Sur l'ENT (Internet)", "À la mairie", "Il doit l'écrire lui-même", "Par la poste"],
					"correcte": "Sur l'ENT (Internet)",
					"explication": "Plus besoin de faire la queue ! Le certificat se télécharge directement sur l'Espace Numérique."
				}
			]
		},
		"infirmerie": {
			"requis": {"competence": 40, "credibilite": 40},
			"recompense": {"competence": 10, "credibilite": 20},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de l'Infirmerie. Que peut donner l'infirmière ? [Niveau : Avancé]",
			"questions": [
				{
					"question": "L'infirmière peut-elle donner des médicaments sans ordonnance ?",
					"reponses": ["Oui, certains médicaments courants", "Non, jamais", "Juste de l'eau", "Tout ce qu'elle veut"],
					"correcte": "Oui, certains médicaments courants",
					"explication": "Elle a le droit de donner des médicaments de base (paracétamol, spasfon...) pour soulager."
				}
			]
		},
		"batiment_informatique": {
			"requis": {"competence": 45, "credibilite": 30},
			"recompense": {"competence": 20, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Ordinateurs. Vérifiez ce que font les étudiants. [Niveau : Avancé]",
			"questions": [
				{
					"question": "Vous voyez un étudiant installer Fortnite sur un PC de la fac. Verdict ?",
					"reponses": ["Interdit, c'est pour travailler", "Autorisé à la pause", "Autorisé s'il gagne", "C'est éducatif"],
					"correcte": "Interdit, c'est pour travailler",
					"explication": "Les PC sont réservés au travail universitaire. Les jeux vidéo sont interdits par la charte."
				}
			]
		}
	}
}
