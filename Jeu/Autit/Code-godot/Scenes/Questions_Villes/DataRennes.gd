# DataRennes.gd
extends Node

var data = {
	"difficulte": "moyen",
	"penalite_qcm": 0, 
	"batiments": {
		
		# --- TIER 1 : LE DÉMARRAGE (Accessibles à tous) ---
		# Requis calibrés pour que le Génie (Cred 8) et le Social (Comp 10) puissent entrer.

		"salle_de_sport": {
			"requis": {"competence": 8, "credibilite": 6},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Inspection du Sport. [Niveau : Débutant] Commencez par ici, c'est l'audit le plus accessible.",
			"questions": [
				{
					"question": "Vous regardez les pieds des étudiants à l'entrée. Que vérifiez-vous ?",
					"reponses": ["Qu'ils ont des baskets propres", "La marque des chaussures", "S'ils ont des chaussettes", "La pointure"],
					"correcte": "Qu'ils ont des baskets propres",
					"explication": "Pour ne pas abîmer le sol du gymnase, il faut des chaussures de salle propres (pas celles de la rue)."
				},
				{
					"question": "Un étudiant a oublié sa serviette pour la musculation. Verdict ?",
					"reponses": ["Interdit d'entrer (Hygiène)", "C'est pas grave", "Il peut utiliser son t-shirt", "Il paie une amende"],
					"correcte": "Interdit d'entrer (Hygiène)",
					"explication": "La serviette est obligatoire pour mettre sur les machines et éviter de laisser sa transpiration aux suivants."
				},
				{
					"question": "Le 'Pack Sport' donne-t-il accès à la salle de musculation à volonté ?",
					"reponses": ["Non, c'est souvent sur créneau", "Oui, 24h/24", "Seulement le week-end", "Oui, avec un code VIP"],
					"correcte": "Non, c'est souvent sur créneau",
					"explication": "Même avec le Pack Sport, l'accès aux salles spécifiques (muscu, cardio) se fait souvent sur réservation ou horaires précis."
				},
				{
					"question": "Peut-on boire des sodas sucrés dans le gymnase ?",
					"reponses": ["Non, eau uniquement", "Oui, pour l'énergie", "Oui, si c'est du bio", "Seulement du café"],
					"correcte": "Non, eau uniquement",
					"explication": "Les boissons sucrées collent au sol en cas de renversement. Seule l'eau est autorisée dans les salles."
				}
			]
		},
		"resto_u": {
			"requis": {"competence": 10, "credibilite": 8},
			"recompense": {"competence": 8, "credibilite": 8},
			"penalite": {"competence": -1, "credibilite": -1},
			"description": "Inspection du Resto U. [Niveau : Débutant] Une mission simple pour monter vos statistiques.",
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
					"explication": "Les caisses n'acceptent plus de liquide (trop lent et risqué). Tout se paie par carte bancaire ou Izly."
				},
				{
					"question": "Il n'y a plus de viande. L'option végétarienne est-elle obligatoire ?",
					"reponses": ["Oui, chaque jour", "Non, c'est du bonus", "Seulement le lundi", "Non, mangez du pain"],
					"correcte": "Oui, chaque jour",
					"explication": "Les Restos U doivent proposer quotidiennement une offre végétarienne complète et équilibrée."
				},
				{
					"question": "Un étudiant prend 3 desserts au lieu de l'entrée. Est-ce le même prix ?",
					"reponses": ["Non, c'est plus cher (Hors menu)", "Oui, 6 points c'est 6 points", "C'est gratuit", "Ça dépend du dessert"],
					"correcte": "Non, c'est plus cher (Hors menu)",
					"explication": "Le menu à 6 points est strict (Plat + 2 périphériques). Sortir de ce cadre entraîne un surcoût."
				}
			]
		},

		# --- TIER 2 : INTERMÉDIAIRE (Requis 15-20) ---

		"bibliotheque": {
			"requis": {"competence": 15, "credibilite": 15},
			"recompense": {"competence": 12, "credibilite": 12},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de la Bibliothèque. [Niveau : Intermédiaire] Vérifiez les accès. Demande un peu de crédibilité.",
			"questions": [
				{
					"question": "Un nouvel étudiant demande combien coûte l'inscription à la BU. Réponse ?",
					"reponses": ["C'est gratuit (inclus)", "10 euros", "50 euros", "C'est très cher"],
					"correcte": "C'est gratuit (inclus)",
					"explication": "L'accès aux bibliothèques est gratuit pour tous les étudiants inscrits à l'université."
				},
				{
					"question": "Peut-on manger un kebab en révisant à la bibliothèque ?",
					"reponses": ["Strictement interdit", "Oui si on ne tache pas", "Oui à la cafétéria seulement", "Oui si on partage"],
					"correcte": "Oui à la cafétéria seulement",
					"explication": "Nourriture et boissons (sauf eau bouchée) sont interdites dans les salles de lecture pour protéger les livres."
				},
				{
					"question": "Je veux travailler en groupe et parler. Où aller ?",
					"reponses": ["Réserver un Box / Carrel", "Dans le couloir", "Chuchoter très fort", "À la cantine"],
					"correcte": "Réserver un Box / Carrel",
					"explication": "Les BU proposent des salles de travail en groupe insonorisées qu'il faut souvent réserver à l'avance."
				},
				{
					"question": "Puis-je rendre un livre dans une autre BU que celle où je l'ai pris ?",
					"reponses": ["Oui, grâce à la navette", "Non, impossible", "Seulement s'il pleut", "Il faut payer"],
					"correcte": "Oui, grâce à la navette",
					"explication": "La plupart des réseaux universitaires permettent de rendre les ouvrages dans n'importe quelle bibliothèque du campus."
				}
			]
		},
		"orientation": {
			"requis": {"competence": 18, "credibilite": 18},
			"recompense": {"competence": 12, "credibilite": 12},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de l'Orientation. [Niveau : Intermédiaire] Un service clé pour l'avenir des étudiants.",
			"questions": [
				{
					"question": "Un étudiant ne sait pas faire son CV. Qui peut l'aider ici ?",
					"reponses": ["Le service insertion (BAIP)", "Le concierge", "La bibliothèque", "Le doyen"],
					"correcte": "Le service insertion (BAIP)",
					"explication": "Il existe un bureau spécialisé (BAIP) pour aider à rédiger CV et lettres de motivation."
				},
				{
					"question": "Je me suis trompé de filière en L1. Est-ce trop tard ?",
					"reponses": ["Non, réorientation possible au S2", "Oui, année perdue", "Faut attendre 3 ans", "Tant pis pour toi"],
					"correcte": "Non, réorientation possible au S2",
					"explication": "La plupart des facs permettent de changer de filière à la fin du 1er semestre (dispositif 'Rebond')."
				},
				{
					"question": "C'est quoi les JPO ?",
					"reponses": ["Journées Portes Ouvertes", "Jeux Pour Olympiades", "Jeunes Pas Organisés", "Journée Pizza Offerte"],
					"correcte": "Journées Portes Ouvertes",
					"explication": "C'est le moment clé (souvent en février/mars) pour visiter les locaux et rencontrer les profs."
				},
				{
					"question": "Un étudiant veut faire un stage. Qui signe la convention ?",
					"reponses": ["L'étudiant, l'entreprise et la Fac", "Juste l'étudiant", "Juste le patron", "Les parents"],
					"correcte": "L'étudiant, l'entreprise et la Fac",
					"explication": "C'est un contrat tripartite obligatoire. Sans les 3 signatures, le stage est illégal."
				}
			]
		},
		"logement_crous": {
			"requis": {"competence": 22, "credibilite": 22},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Visite des chambres. [Niveau : Confirmé] Soyez vigilant, les règles de vie sont strictes.",
			"questions": [
				{
					"question": "Ça sent la cigarette dans le couloir. A-t-on le droit de fumer en chambre ?",
					"reponses": ["Non, c'est strictement interdit", "Oui, fenêtre ouverte", "Oui, c'est chez soi", "Si on a un balcon"],
					"correcte": "Non, c'est strictement interdit",
					"explication": "Les résidences sont des lieux collectifs publics. Fumer y est interdit par la loi et déclenche les alarmes."
				},
				{
					"question": "Il est 23h, un voisin met la musique à fond. A-t-il le droit ?",
					"reponses": ["Non, tapage nocturne", "Oui jusqu'à minuit", "Oui c'est la vie étudiante", "Seulement du jazz"],
					"correcte": "Non, tapage nocturne",
					"explication": "Le respect du sommeil des autres est impératif. Le tapage est motif d'exclusion de la résidence."
				},
				{
					"question": "J'ai perdu mes clés de chambre. Que faire ?",
					"reponses": ["Prévenir l'accueil (payant)", "Défoncer la porte", "Dormir dehors", "Appeler les pompiers"],
					"correcte": "Prévenir l'accueil (payant)",
					"explication": "L'accueil peut vous ouvrir, mais le remplacement du barillet (serrure) sera à vos frais."
				},
				{
					"question": "Je n'aime pas le bureau. Puis-je l'enlever et mettre le mien ?",
					"reponses": ["Non, le mobilier doit rester", "Oui si on le stocke", "Oui en le jetant", "Oui en le vendant"],
					"correcte": "Non, le mobilier doit rester",
					"explication": "Le mobilier fourni fait partie de l'inventaire. Il ne doit pas sortir de la chambre."
				}
			]
		},

		# --- TIER 3 : AVANCÉ (Requis 30+) ---
		# Fin de partie

		"batiment_informatique": {
			"requis": {"competence": 30, "credibilite": 28},
			"recompense": {"competence": 20, "credibilite": 10},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Ordinateurs. [Niveau : Avancé] Vérifiez l'usage du matériel numérique.",
			"questions": [
				{
					"question": "Vous voyez un étudiant installer Fortnite sur un PC de la fac. Verdict ?",
					"reponses": ["Interdit, c'est pour travailler", "Autorisé à la pause", "Autorisé s'il gagne", "C'est éducatif"],
					"correcte": "Interdit, c'est pour travailler",
					"explication": "Les PC sont réservés au travail universitaire. Les jeux vidéo saturent le réseau et sont interdits."
				},
				{
					"question": "J'ai reçu un mail du Président de la fac me demandant mon mot de passe. Je réponds ?",
					"reponses": ["Non, c'est du Phishing", "Oui, c'est le chef", "Oui, par politesse", "J'envoie aussi ma CB"],
					"correcte": "Non, c'est du Phishing",
					"explication": "L'administration ne vous demandera JAMAIS votre mot de passe par mail. C'est une arnaque."
				},
				{
					"question": "Un étudiant a fini mais laisse sa session ouverte. Risque ?",
					"reponses": ["Usurpation d'identité", "Économie d'énergie", "C'est gentil pour le suivant", "Rien"],
					"correcte": "Usurpation d'identité",
					"explication": "Le suivant peut envoyer des mails d'insultes à votre nom ou supprimer vos fichiers. Déconnectez-vous toujours !"
				},
				{
					"question": "Télécharger des films illégalement sur le Wifi de la fac...",
					"reponses": ["Interdit (ARCOM/HADOPI)", "Autorisé car rapide", "Autorisé la nuit", "Personne ne sait"],
					"correcte": "Interdit (ARCOM/HADOPI)",
					"explication": "L'université est responsable de sa connexion. Si vous piratez, c'est elle qui reçoit l'amende (et vous sanctionne)."
				}
			]
		},
		"service_admin": {
			"requis": {"competence": 30, "credibilite": 35},
			"recompense": {"competence": 15, "credibilite": 15},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit des Papiers. [Niveau : Expert] La bureaucratie demande une haute compétence.",
			"questions": [
				{
					"question": "Un étudiant veut son certificat de scolarité. Où le trouve-t-il ?",
					"reponses": ["Sur l'ENT (Internet)", "À la mairie", "Il doit l'écrire lui-même", "Par la poste"],
					"correcte": "Sur l'ENT (Internet)",
					"explication": "Plus besoin de faire la queue ! Le certificat se télécharge directement sur l'Espace Numérique."
				},
				{
					"question": "C'est quoi la CVEC qu'on paie au début ?",
					"reponses": ["Contribution Vie Étudiante", "Club Vacances Et Chaleur", "Cotisation Vieille École", "Un impôt inutile"],
					"correcte": "Contribution Vie Étudiante",
					"explication": "C'est une taxe obligatoire (90-100€) qui finance le sport, la santé et la culture sur le campus."
				},
				{
					"question": "J'ai perdu ma carte étudiante. Le renouvellement est-il gratuit ?",
					"reponses": ["Non, c'est payant (10-15€)", "Oui, toujours", "Oui si je pleure", "C'est impossible à refaire"],
					"correcte": "Non, c'est payant (10-15€)",
					"explication": "La réédition de la carte est payante en cas de perte ou de casse. Prenez-en soin !"
				},
				{
					"question": "Je n'ai pas reçu ma convocation aux partiels. Est-ce normal ?",
					"reponses": ["Oui, tout est en ligne", "Non, la poste a du retard", "Non, je suis viré", "Il faut appeler le ministre"],
					"correcte": "Oui, tout est en ligne",
					"explication": "Il n'y a plus de courrier papier. Les calendriers d'examens et convocations sont affichés sur l'ENT."
				}
			]
		},
		"infirmerie": {
			"requis": {"competence": 35, "credibilite": 35},
			"recompense": {"competence": 10, "credibilite": 20},
			"penalite": {"competence": -2, "credibilite": -2},
			"description": "Audit de l'Infirmerie. [Niveau : Expert] Le domaine de la santé ne tolère aucune erreur.",
			"questions": [
				{
					"question": "L'infirmière peut-elle donner des médicaments sans ordonnance ?",
					"reponses": ["Oui, certains médicaments courants", "Non, jamais", "Juste de l'eau", "Tout ce qu'elle veut"],
					"correcte": "Oui, certains médicaments courants",
					"explication": "Elle a le droit de donner des médicaments de base (paracétamol, spasfon...) pour soulager."
				},
				{
					"question": "Je me sens très stressé et déprimé. Qui voir ici ?",
					"reponses": ["Le psychologue du BAPU", "Le concierge", "Le prof de sport", "Personne"],
					"correcte": "Le psychologue du BAPU",
					"explication": "Les services de santé proposent un soutien psychologique gratuit pour les étudiants en difficulté."
				},
				{
					"question": "Un étudiant fait un malaise grave devant vous. Qui appelez-vous ?",
					"reponses": ["Le 15 (SAMU)", "Sa mère", "L'accueil", "Facebook"],
					"correcte": "Le 15 (SAMU)",
					"explication": "En cas d'urgence vitale, ne perdez pas de temps : appelez le 15 (ou 112) immédiatement."
				},
				{
					"question": "Le test de dépistage IST/SIDA est-il possible ?",
					"reponses": ["Oui, gratuit et confidentiel", "Non, allez en ville", "Oui, mais c'est payant", "Seulement si on est malade"],
					"correcte": "Oui, gratuit et confidentiel",
					"explication": "Les centres de santé universitaires organisent régulièrement des dépistages gratuits et anonymes."
				}
			]
		}
	}
}
