[33mcommit a025969653030bda228bd06eece32ea09e6c6891[m[33m ([m[1;36mHEAD[m[33m -> [m[1;32mmain[m[33m, [m[1;31morigin/main[m[33m, [m[1;31morigin/HEAD[m[33m)[m
Merge: 5987d58 ff6ad23
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Wed Dec 17 09:32:42 2025 +0100

    Merge branch 'main' of https://git.unistra.fr/met25b-d/t3

[33mcommit ff6ad236fa4a44644e97dde09a6b4a932fc2d5ff[m
Author: Omar <tonemail@example.com>
Date:   Tue Dec 16 21:37:54 2025 +0300

    ajout du blocage lors du tutoriel

[33mcommit 5987d58c475f9e28a0e05f8aee2c1f029c5a78fa[m
Merge: 7527a12 7e7d377
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Dec 16 14:11:39 2025 +0100

    Merge branch 'main' of https://git.unistra.fr/met25b-d/t3

[33mcommit 7527a1223d9402e9193a53b26e20470d32a77cde[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Dec 16 14:11:31 2025 +0100

    fix mineurs

[33mcommit 5f3b8cfd10cd254f7592505c1d167f69205269dc[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Tue Dec 16 13:55:00 2025 +0100

    Modification du bouton fermer à la fin des qcm

[33mcommit deec0e46802e6c970e43d5dece84eed2650a9342[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Tue Dec 16 13:53:45 2025 +0100

    Rectification des placements de certains objets dans l'écran principal

[33mcommit 6f9967334b7b5f97f021c14b67769f0592239aaf[m
Merge: a02cd69 3bbb26a
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Tue Dec 16 13:44:57 2025 +0100

    Merge branch 'main' of https://git.unistra.fr/met25b-d/t3

[33mcommit a02cd693335f6e3aab5ef46f5776441b304325b5[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Tue Dec 16 13:44:53 2025 +0100

    Petits ajustements esthétiques dans choixPersonnage et scenePrincipale

[33mcommit 3bbb26a4556f52ecbead0f3cecb1a5a3ccc7b672[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Dec 16 13:42:22 2025 +0100

    refactor(scene_principale): refonte globale, optimisations et animations UI
    
    Amélioration majeure de la logique et du visuel de la scène principale.
    
    Refactoring & Optimisation :
    - Organisation du code en #regions pour une meilleure lisibilité.
    - Ajout du typage statique (Static Typing) pour améliorer les performances.
    - Optimisation de la gestion des clics bâtiments (binding direct de l'ID au signal, suppression de la boucle de recherche).
    - Ajout de la documentation au format GDScript.
    
    UI & UX ('Juice') :
    - Ajout d'animations (Tweens) élastiques pour l'ouverture des popups.
    - Ajout d'animations de fermeture (rétrécissement) pour une meilleure fluidité.
    - Intégration des feedbacks sonores (SfxUI) sur les interactions fenêtres.
    
    Correctifs (Fixes) :
    - Correction du crash 'null instance' sur la connexion des signaux (Menu/Tuto).
    - Sécurisation des accès aux nœuds (vérification if node exists).
    - Correction de la logique de mapping entre ScenePrincipale et CityData.

[33mcommit 5dc23afd2f53bb0225ada1921dd592d2d385c829[m
Author: Omar <tonemail@example.com>
Date:   Tue Dec 16 13:22:18 2025 +0300

    ajout du blocage lors du tuto

[33mcommit 9c498dcc3aa20d6c6fbb814b6f2b8d3d158d0473[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Dec 16 11:19:13 2025 +0100

    feat(ui): animation scale tween sur hover boutons
    
    Implémentation de  et  avec Tween.
    Ajustement du  au centre pour un scaling uniforme.

[33mcommit 7e7d37741a0650226f349c4457d6c4c13b7346bc[m
Author: Omar <tonemail@example.com>
Date:   Tue Dec 16 13:10:48 2025 +0300

    ajout du blockage lors de l'ouverture d'un popup

[33mcommit fd42609c823c1df12753ad16a216db778f859212[m
Merge: e2323bc 3949503
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Dec 16 10:55:57 2025 +0100

    Merge branch 'main' of https://git.unistra.fr/met25b-d/t3

[33mcommit e2323bcbdee74315b72e99c156b2632916dd9063[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Dec 16 10:55:42 2025 +0100

    refactor(scene_principale): externalisation de la config ville
    
    Déplacement de la configuration des positions des boutons et des images de fond vers un nouveau fichier dédié .
    La scène principale charge désormais la configuration via  dans le , permettant d'avoir des layouts différents pour Bordeaux, Rennes, etc.

[33mcommit 3949503b032a6e11c7eefd59f6eddd4663832f9d[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Tue Dec 16 09:10:13 2025 +0100

    Alignement des différents pannels affichés dans la scène principale

[33mcommit c3914e649ac89a5916135a66292e823c00260572[m
Merge: 2c13cf8 32ac279
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Dec 16 09:04:21 2025 +0100

    Merge branch 'main' of https://git.unistra.fr/met25b-d/t3

[33mcommit 2c13cf853e76c607cdeed380f6b3fff435123131[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Dec 16 09:04:17 2025 +0100

    Nettoyage de fichiers

[33mcommit 32ac2793d8774448c254de4f191d7b766c5793e1[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Tue Dec 16 09:02:22 2025 +0100

    Ajouts/modifications esthétiques dans tous les écrans

[33mcommit ff92680f37e220ea434693f9af444bb4c5c58f39[m
Author: Omar <tonemail@example.com>
Date:   Sun Dec 14 19:23:25 2025 +0300

    ajout de la verification pour le soft lock

[33mcommit cfedde3ea37cc3fcc1d728785d17dcb2843002b8[m
Author: Omar <tonemail@example.com>
Date:   Sun Dec 14 18:47:48 2025 +0300

    modification des fichiers DataVille

[33mcommit 9dbfcdbac140851d5bfc72c6126810b06401297f[m
Author: Omar <tonemail@example.com>
Date:   Sun Dec 14 17:58:32 2025 +0300

    ajout de l explication de la defaite dans la scene defaite

[33mcommit 89133ede299ebdaa405f36637598c42b79eb839e[m
Author: Omar <tonemail@example.com>
Date:   Sun Dec 14 09:56:52 2025 +0300

    suppression des images inutiles

[33mcommit f9e6a6772dbf4bc771076ad145eccab2a10490c1[m
Author: Omar <tonemail@example.com>
Date:   Sun Dec 14 09:49:42 2025 +0300

    modification de DataParis et ajout de l affichage de la ville

[33mcommit 285fe301e743f8a0a78ab49233e0facc19c5a949[m
Author: Omar <tonemail@example.com>
Date:   Sun Dec 14 09:18:46 2025 +0300

    modification de l affichage des vies et ajout des commentaires

[33mcommit 7a1c91e098a8f395462549aab1f5623315e772b0[m
Author: Omar <tonemail@example.com>
Date:   Sat Dec 13 22:43:08 2025 +0300

    ajout deqs commentaires pour les autres

[33mcommit ae320e1e349fadf6d3847b5277366f5b6c30a8a9[m
Author: Omar <tonemail@example.com>
Date:   Sat Dec 13 22:17:05 2025 +0300

    ajout des commentaires dans scenePrincipale.gd

[33mcommit 6208809f77167ad927e0e51f9df2f21658ee5702[m
Merge: cd695aa 95ee39c
Author: Omar <tonemail@example.com>
Date:   Sat Dec 13 21:44:11 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit cd695aa33cffc7b803cfb839c3e86c58a954fbcf[m
Author: Omar <tonemail@example.com>
Date:   Sat Dec 13 21:44:06 2025 +0300

    probleme de dataRennes regler avec succes

[33mcommit 95ee39ce5b3bd2c432fabf31c0822bdd406b705c[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Sat Dec 13 11:41:37 2025 +0100

    Modifications descriptions des universités + alignement des pannels dans l'écran principal

[33mcommit 6c0d124dcfe8956d9dac6259b12099690bec2c98[m
Merge: 8568174 c327acc
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Dec 12 12:18:43 2025 +0100

    Merge branch 'main' of https://git.unistra.fr/met25b-d/t3

[33mcommit 8568174ed866621cad2968ba7a3117c8f4748ea7[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Dec 12 12:18:38 2025 +0100

    Modifications des questions + ajustement systeme de points + map améliorée

[33mcommit c327accf46ee73eace2f3fd3776a3cb304cc9963[m
Merge: 1be0b4a 017ba69
Author: Omar <tonemail@example.com>
Date:   Fri Dec 12 11:07:39 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 1be0b4ab2c801d4c710bd1c8323ba57e2425ca09[m
Author: Omar <tonemail@example.com>
Date:   Fri Dec 12 11:07:30 2025 +0300

    resolution probleme de victoire et stats

[33mcommit 017ba696805b999f4af5a75c7d568b5e716c30c9[m
Author: PHAN ANDY <andy.phan@etu.unistra.fr>
Date:   Wed Dec 10 16:02:10 2025 +0100

    Changement du theme de EcranAcceuil et Victoire pour correspondre aux autres scenes + Ajout du theme de Defaite + Changement du logo pour correspondre au theme actuel

[33mcommit ba2b232c9dc5c35c2eda94e250873d12e387670a[m
Author: Omar <tonemail@example.com>
Date:   Wed Dec 10 12:11:49 2025 +0300

    optimisation algorithme

[33mcommit b3d94c74f79640dc546e3a70f76898891b132cf4[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Wed Dec 10 10:04:40 2025 +0100

    Modifications style EcranPrincipal

[33mcommit 44e3b456fceba852c4134ab9465c53c204a5b7a2[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Wed Dec 10 08:55:34 2025 +0100

    Modification boutons EcranAccueil + rajout themes

[33mcommit d4098d1c9ecfc9949f511389ba272c3232e724d4[m
Author: Omar <tonemail@example.com>
Date:   Tue Dec 9 22:53:03 2025 +0300

    ajout/suppression commentaire

[33mcommit afdc68af12d12880cecc71ee39dbd44e6395659d[m
Author: Omar <tonemail@example.com>
Date:   Tue Dec 9 21:50:57 2025 +0300

    optimisation des donnees

[33mcommit 94aec092d0048dd8addf4dc548ab0121c6164c9b[m
Author: Omar <tonemail@example.com>
Date:   Mon Dec 8 10:54:13 2025 +0300

    ajout du popup pour l echec au qcm avec explication

[33mcommit 21584886ce4797664f23522e4de767bce4b0fcaf[m
Author: Omar <tonemail@example.com>
Date:   Sun Dec 7 21:56:59 2025 +0300

    index

[33mcommit eebd80df0e0b797476a38ee26c81850bbf5aa362[m
Author: Omar <tonemail@example.com>
Date:   Sat Dec 6 22:13:33 2025 +0300

    configuration de l ecran de defaite

[33mcommit 074872bf069d9d143e0d050e6cd0eefa76717fb9[m
Author: Omar <tonemail@example.com>
Date:   Sat Dec 6 19:29:02 2025 +0300

    ajout du tuto

[33mcommit 1f1db2037c412317d06dad34b09005ac74e1a245[m
Author: Omar <tonemail@example.com>
Date:   Fri Dec 5 21:23:00 2025 +0300

    mvc + singleton + observer

[33mcommit 55c3b049f7f5a70e4c786205e777e2bdcb3ef59f[m
Author: Omar <tonemail@example.com>
Date:   Fri Dec 5 20:31:37 2025 +0300

    l affichage des competence et des credibilites regler

[33mcommit 348dc50d04f791c84999e13443614d2c37c8ec2b[m
Author: Omar <tonemail@example.com>
Date:   Fri Dec 5 18:34:51 2025 +0300

    ajout verification si les PV sont a 0

[33mcommit 623ab470b95180338af7483feffdf10fdfeb0be3[m
Merge: d417a8e 5d03f78
Author: Omar <tonemail@example.com>
Date:   Fri Dec 5 17:46:09 2025 +0300

    fusion regler et jeu mit a jour

[33mcommit 5d03f78533fb4fac1194400027184872756623af[m
Merge: c0e326c 763731b
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Dec 5 16:13:49 2025 +0100

    Merge branch 'main' of https://git.unistra.fr/met25b-d/t3

[33mcommit c0e326c331cc51692adec12a2aaf989a0b5b05d9[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Dec 5 16:13:40 2025 +0100

    Modifications de la direction artistique du jeu, ajouts dans crédits, écran d'accueil et écran principal

[33mcommit 763731b6f80155ce17ecae07f5ddeadd7c5dc927[m
Author: PHAN ANDY <andy.phan@etu.unistra.fr>
Date:   Fri Dec 5 14:43:33 2025 +0000

    Update README.md

[33mcommit e4774d010c18a4b2cce28d7555f5f982ab1d5669[m
Merge: 3eda661 6e630d2
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Dec 5 15:38:32 2025 +0100

    Merge branch 'main' of https://git.unistra.fr/met25b-d/t3

[33mcommit 3eda6616fad6ad2c5192dce294369f0a5945f6ee[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Dec 5 15:38:23 2025 +0100

    Ajouts esthétiques sur toutes les scènes

[33mcommit 6e630d22f524a47212c338c9c1b91292e22b73d9[m
Author: PHAN ANDY <andy.phan@etu.unistra.fr>
Date:   Fri Dec 5 14:33:00 2025 +0100

    Ajout de la scene Defaite

[33mcommit 31690b16730d3b8cce627105cbca8c41389f11ef[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Dec 5 14:30:22 2025 +0100

    Ajout de la police Exo pour les boutons et labels de l'écran choixePersonnage

[33mcommit 6b77fbda029b9452458ce8d460b515b919d661c6[m
Author: PHAN ANDY <andy.phan@etu.unistra.fr>
Date:   Fri Dec 5 13:44:55 2025 +0100

    Reajustation des diffucultés attribué a chaque université

[33mcommit d417a8e195e841f6816b98a3893a76db3cb87e58[m
Author: Omar <tonemail@example.com>
Date:   Fri Dec 5 15:27:55 2025 +0300

    suppression des polices

[33mcommit 9e0334e896ba6a69580062d0c3147c455848a88b[m
Author: Omar <tonemail@example.com>
Date:   Fri Dec 5 15:23:54 2025 +0300

    omar a ajoute les labels pour les informations

[33mcommit 8474917600ab8b7cd8b791c4b3ce4cc2f33a2fe4[m
Merge: e4db92f 6b77fbd
Author: Omar <tonemail@example.com>
Date:   Fri Dec 5 12:55:30 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit e4db92fa4e8dd9bc9e0f5399d564adb241d083b9[m
Author: Omar <tonemail@example.com>
Date:   Fri Dec 5 12:55:23 2025 +0300

    ajout de la verification si il y a blocage

[33mcommit 5c664754e94c8df4fc958378fbdf4e9a4848a4bd[m
Merge: 30870ac 4cb9e4a
Author: Omar <tonemail@example.com>
Date:   Fri Dec 5 12:30:09 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 4cb9e4a2ace1934e72425471b0d1ae73275728a2[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Dec 5 10:48:06 2025 +0100

    Re ajout theme pour les boutons

[33mcommit 30870acfd52d9d15b6e35abe71829f2f62e06bc9[m
Author: Omar <tonemail@example.com>
Date:   Fri Dec 5 12:29:00 2025 +0300

    modification au niveau du curseur sur les bouttons

[33mcommit 0897769ff135f32f1b902eacbac64cbf81832d25[m
Author: PHAN ANDY <andy.phan@etu.unistra.fr>
Date:   Thu Dec 4 15:20:27 2025 +0000

    Update README.md

[33mcommit 213c5490aea0a21718750158863d0218da948a62[m
Author: Omar <tonemail@example.com>
Date:   Tue Dec 2 08:19:50 2025 +0300

    liaison de la scene de choixUniversite avec la logic des jeu

[33mcommit bdb0b1af0c0bc7466a5a3cf0daad2d246fb53342[m
Author: PHAN ANDY <andy.phan@etu.unistra.fr>
Date:   Tue Dec 2 00:02:22 2025 +0100

    Refonte de l'écran de sélection de la difficulté (Universités) en ajoutant les 5 université et description

[33mcommit 3dd61cb276de52ceccc5331133f3260793618bb3[m
Author: Omar <tonemail@example.com>
Date:   Sat Nov 29 19:06:11 2025 +0300

    correction du boutton pour le logement

[33mcommit 05d94f92d7a77f290faedec631c38595c5957a01[m
Author: Omar <tonemail@example.com>
Date:   Tue Nov 25 12:44:50 2025 +0300

    ajout du text dans la description des audit et verification avant lancement du QCM

[33mcommit 919521c67c227414beaf3f3c737f4c61ea7db657[m
Merge: f6c78bb 1e27a35
Author: Omar <tonemail@example.com>
Date:   Tue Nov 25 11:04:48 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 1e27a356fa529b6d1e93cfb6f3f74781e4bd50fe[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Nov 25 12:04:37 2025 +0100

    Ajout ecran intermédiaire avant qcm Déscription audit

[33mcommit 64b781553b35194f1faeaed9b0753fa5578c7859[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Nov 25 10:47:07 2025 +0100

    Lbl centré dans le qcm

[33mcommit 1f400000f433099c7af0af79199ae5c785e55b80[m
Merge: 3decde1 50bee5a
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Nov 25 10:32:07 2025 +0100

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 3decde19c29eb9bf321bece3cc5ff6a67d36bf92[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Tue Nov 25 10:32:02 2025 +0100

    Fonds de la scene principale

[33mcommit f6c78bb192820005ff806ba2e2834f9731528838[m
Author: Omar <tonemail@example.com>
Date:   Tue Nov 25 11:03:47 2025 +0300

    index

[33mcommit b70f6b4494365429fec2b3a93506b146c0711425[m
Merge: d2e8964 64b7815
Author: Omar <tonemail@example.com>
Date:   Tue Nov 25 09:48:22 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit d2e89642c6744bb9f0e8c2ecd905a0406c1ee892[m
Author: Omar <tonemail@example.com>
Date:   Tue Nov 25 09:48:16 2025 +0300

    index

[33mcommit 50bee5aa4971a4570a4fcdd5b5aa613c3ce1a4ae[m
Author: Omar <tonemail@example.com>
Date:   Sat Nov 22 23:27:45 2025 +0300

    premier prototype

[33mcommit 77cc6436d48ddf621074c8fd34e6ef1c9d0e2f12[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Nov 21 16:04:08 2025 +0100

    Debug scene principale

[33mcommit be34e73760536dd8617dcc2ba542a322ca8055ce[m
Merge: 2736d02 cb630a2
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Nov 21 15:59:26 2025 +0100

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 2736d02e721d55ca3b385f842c12b79087fd9725[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Nov 21 15:56:35 2025 +0100

    QCM boutons et labels + changement de fond

[33mcommit e92b192aabc8d83a2a0d1aa0035ad225a64100e4[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Nov 21 15:09:00 2025 +0100

    Debugage ScenePrincipale

[33mcommit 6791bb3ba779a951e71430c0d2d4c5413bc206bc[m
Merge: da6b4ea 2d68a0d
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Nov 21 15:01:05 2025 +0100

    Organisation visibilité + Nom du qcm dynamique selon le bouton cliqué

[33mcommit da6b4ea84850bfbcda07393daedb801889ddb25c[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Nov 21 14:58:55 2025 +0100

    eorganisation visibilité + nom dynamique quand on clique sur un bouton

[33mcommit cb630a206877740c7820628e7d78952c7fddae13[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 21 14:13:08 2025 +0300

    index

[33mcommit 2d68a0d72857936ebe199a2ff4d4646996870a3b[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 21 13:43:04 2025 +0300

    supression d un fichier linux indesirable

[33mcommit fbb694d76861169a0b6471ebf27c475606559e85[m
Merge: 34de980 3b414df
Author: Omar <tonemail@example.com>
Date:   Fri Nov 21 13:41:14 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 3b414df60bebd0a9b292824a4181a90e7f3234e0[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Nov 21 14:30:45 2025 +0100

    Modifications esthétiques

[33mcommit 34de98066df7328fe130d97b2caeed4dd239b352[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 21 13:41:07 2025 +0300

    ajout des fichiers data pour les villes y compris les qcm et leurs reponses avec les penalites

[33mcommit 8c59371e7903272cbbafc4b2c5b45d070ad1d239[m
Author: Omar <tonemail@example.com>
Date:   Thu Nov 20 16:07:03 2025 +0300

    suppression du fichier main inutile

[33mcommit 3a2105d85d0f17969c0e3e1f6f471db311049b90[m
Merge: e26c654 b8c294a
Author: Omar <tonemail@example.com>
Date:   Thu Nov 20 16:05:52 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit b8c294a8c81d95cc590b62f3c5c40fdbaf50ced4[m
Merge: deb372d 0a4e9a4
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Thu Nov 20 17:05:38 2025 +0100

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit deb372d987590f7e6cf433fa5bcaba94bde4e86b[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Thu Nov 20 17:05:26 2025 +0100

    Nettoyage fichiers inutiles

[33mcommit 7dda5f5b3b7d79c319eccdde6d5f08f16bab4062[m
Merge: 2465803 c9cba22
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Thu Nov 20 16:25:21 2025 +0100

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 24658031f2993d341f6c5214b52098ccb740b081[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Thu Nov 20 16:25:11 2025 +0100

    Modifications aportés à ecran p. ajout de pluieurs boutons pour chaque audit

[33mcommit e26c654e5a74eef5d0818d712bc09b95ef7df118[m
Author: Omar <tonemail@example.com>
Date:   Thu Nov 20 16:05:46 2025 +0300

    ajout des fichies playerstats et questionmanager

[33mcommit 0a4e9a4ef387f21215fdf30daff132f02c5ab572[m
Merge: 70e4fb1 7dda5f5
Author: Omar <tonemail@example.com>
Date:   Thu Nov 20 15:27:28 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 70e4fb11a746bbbae0ce7243efa7f3a06dd1acd9[m
Author: Omar <tonemail@example.com>
Date:   Thu Nov 20 15:27:23 2025 +0300

    seance com avec Mr Wessler

[33mcommit c9cba229827368dc6100f14d35eeaf1d99aa97b2[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Nov 14 16:14:24 2025 +0100

    Ajouts esthétiques

[33mcommit 669214693ac20cbf256cd9e500633f6c8fec981c[m
Merge: 873a635 14ab56d
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Nov 14 15:38:04 2025 +0100

    Merge branch 'main' of https://git.unistra.fr/met25b-d/t3

[33mcommit 873a63588328a6ba401f68a2de0bd1319a2b8abb[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Nov 14 15:37:53 2025 +0100

    Ajout boutons retour + valider

[33mcommit 8725dcaa68b4fe5a7eae688835ab511f439810b3[m
Author: PHAN ANDY <andy.phan@etu.unistra.fr>
Date:   Fri Nov 14 14:59:19 2025 +0100

    Ajout de la selection de l'université + Redirection du bouton Commencer vers la selection de l'université

[33mcommit 389b9e9a00919008315fb8150b827c544ddc1e83[m
Author: PHAN ANDY <andy.phan@etu.unistra.fr>
Date:   Fri Nov 14 14:58:15 2025 +0100

    Ajout de la selection de l'université + Redirection du bouton Commencer vers la selection de l'université

[33mcommit 9cc910881f14ba68dcb83383425baad2c8d51ca3[m
Merge: 87b8f60 eaccb90
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Nov 14 14:47:54 2025 +0100

    Merge branch 'main' of https://git.unistra.fr/met25b-d/t3

[33mcommit 87b8f6061e134fe97b6cf560ac1f26765be60ae0[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Nov 14 14:47:22 2025 +0100

    Ajout du bouton valider dans la scène choix personnage

[33mcommit a17e7f9cc296cd2334e4628179b08c3f2533f89f[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Fri Nov 14 14:42:25 2025 +0100

    Ajout de la scène choix personnage

[33mcommit 0bffc852b66fab6d5cc2eb76eff2ed80968b3d34[m
Merge: 6df7090 c9cba22
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 15:18:53 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 6df70903cfb0e0c8d85c9550be62bd993b61b4d9[m
Merge: 4309d2b 6692146
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 15:01:47 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 4309d2b4b4ef93c53f7872571f83d61cc4370820[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 15:01:40 2025 +0300

    modification du background du choix de personnageé

[33mcommit 14ab56d0ac3d9c61f7c549634e054a1e7d63dc2f[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 14:34:40 2025 +0300

    ajout du backgroud de la scene du choix de personnage

[33mcommit eaccb90a9436cd9220877295ca7752b3e656430e[m
Merge: a0edc74 a17e7f9
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 13:47:15 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit a0edc741b6166bae4d6b1a2b06b0d68a192dc4c9[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 13:47:10 2025 +0300

    modification du lancement de la scene principale

[33mcommit 5de004a0cb82fc9e5c6f9e7dad2f178353112097[m
Merge: d772843 7cbdf31
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 13:29:21 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit 7cbdf3187045a17680b6565f0e66cb0304b0a0a6[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Nov 14 14:26:22 2025 +0100

    Reajustage des chemins d'images

[33mcommit d772843d3e2da9e1252f5bd016ea1a5c1acb49b0[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 13:27:23 2025 +0300

    resolution conflit

[33mcommit 3fb796542c4dde071dadf4cb9fd1bcb27e989732[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 13:04:25 2025 +0300

    ajout nom du jeu et du groupe dans le README.md

[33mcommit 18ca7d40b36e37dfda7750a4461a5232b7c6c097[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 12:58:23 2025 +0300

    suppression des fichiers html/css/javascript

[33mcommit 07f2734a6748e83d30e07750cdd3ad834b5ada52[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 12:52:56 2025 +0300

    suppression du background des images des poles

[33mcommit 968be6a209f6ab919ed840d1c3869240e7eaec8e[m
Merge: 7d73950 d737651
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 12:35:11 2025 +0300

    Merge branch 'main' of git.unistra.fr:met25b-d/t3

[33mcommit d737651f4c41b0cc2f82f4a14c90a940c29e38e3[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Nov 14 13:29:06 2025 +0100

    Ajout images poles en.jpg -> à mettre en png. Réorganisation du dossier asset + supression images inutiles

[33mcommit 7d73950a358148d63c71a56fff3baea1dbabeace[m
Author: Omar <tonemail@example.com>
Date:   Fri Nov 14 12:34:52 2025 +0300

    modification du fichier license

[33mcommit a4adc03f2cefce7839f47965c4e080f4bf9f8cf9[m
Merge: 626f48d e7041a8
Author: Omar <tonemail@example.com>
Date:   Thu Nov 13 12:32:59 2025 +0300

    pull de arthure Merge branch 'main' of git.unistra.fr:met23b-d/t3

[33mcommit e7041a86245c91fa12d93980cf9f9ffdefde3518[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Wed Nov 12 19:33:12 2025 +0100

    Ajout de la LICENSE (MIT), Ajout de la scène avec les crédits, petits fix avec les panels dans scène principale

[33mcommit b045f2d2c5bebf0f311ae6dbb3a87994bd3000e1[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Wed Nov 12 08:56:52 2025 +0100

    Barre progression, ecran victoire, amélioration de la scène principale et options

[33mcommit ab138e3fa0088f234ad6862187c82d73aea79552[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Thu Oct 23 13:22:18 2025 +0200

    Ajustements Ecran Accueil + delete celle en double

[33mcommit a5903f1e6349c1ea5f6b10384c80bb110e699a68[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Thu Oct 23 13:12:35 2025 +0200

    Image et logo EcranAcceuil

[33mcommit 626f48d8d9a73232e9d27eb3b2cccb5e52fdf439[m
Author: Omar <tonemail@example.com>
Date:   Thu Oct 23 13:51:11 2025 +0300

    x

[33mcommit df934569418a6094a2ba4485e84d27bf38618147[m
Author: Omar <tonemail@example.com>
Date:   Thu Oct 23 10:52:07 2025 +0300

    reparation de la barre de pourcentage

[33mcommit f5e7670562cc1747a94543b41ca4708851fddf5b[m
Author: Omar <tonemail@example.com>
Date:   Thu Oct 23 10:03:43 2025 +0300

    commit avant pull artthure

[33mcommit 98cfdddecc43619c27d7348291a5448254bf966c[m
Author: Ilian Akgul <ilian.akgul@etu.unistra.fr>
Date:   Thu Oct 23 12:42:10 2025 +0200

    Rectification de ChoixPersonnage dans le main

[33mcommit 4b52ae6526701aaf415f5734ecc395bb25231a2a[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Thu Oct 23 12:01:59 2025 +0200

    Trois boutons HELP, OTPIOSN et QUITTER fonctionels depuis l'écran P + musique ambiante

[33mcommit 26ee67640685afa4bf25ae11883386dbcf0f7876[m
Author: Omar <tonemail@example.com>
Date:   Thu Oct 23 08:27:17 2025 +0300

    ajout du system de competence et du qcm de la reponse fausse

[33mcommit 27ac1b43ba8294df93e9adb9aa55b9765a4549f4[m
Author: Omar <tonemail@example.com>
Date:   Sun Oct 19 10:06:54 2025 +0300

    ajout du boutton quitter l'audit de la scene principale

[33mcommit 2149891c1403ee55854c71fd13563e75bc242637[m
Author: Omar <tonemail@example.com>
Date:   Sun Oct 19 09:44:24 2025 +0300

    ajout de la barre de pourcentage et ajout de tous les bouttons et aussi le qcm

[33mcommit 3f56e5b2701bf6d981536b5404e5e85561a2996f[m
Merge: c77f969 6e5d907
Author: Omar <tonemail@example.com>
Date:   Fri Oct 17 20:00:15 2025 +0300

    3 boutton marche c est deja bien

[33mcommit 6e5d9070fac1c43d0ee1636bcff401a882b3a6df[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Oct 17 14:01:18 2025 +0200

    Scene 2

[33mcommit c77f969c2d32fb0842377644cca9fc9588f6d208[m
Author: Omar <tonemail@example.com>
Date:   Fri Oct 17 12:07:03 2025 +0300

    debut du popup qcm

[33mcommit fea23f9d310d609522f274f9ed8b5273c3fdf100[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Sep 26 15:07:24 2025 +0200

    Debut graphismes et projet godot. Ecran d'acceuil terminé

[33mcommit 22b1d5961d9b05fd87f8c78d2aa0811af271f623[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Sep 26 12:55:40 2025 +0200

    Debut projet avec godot

[33mcommit 1874dd5d60089928125cb2703263371ce3f0028d[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Sep 26 12:51:25 2025 +0200

    Surpession du code des s3 de l'année derniere

[33mcommit 95a260f5d875117ff0bcd6f338ef6cd1aa652d47[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Sep 19 14:33:35 2025 +0200

     Ajout du jeu de base

[33mcommit 159482738bcfcf8b55fe87b636f9d2f0270495ab[m
Author: Arthur ALEXANDRE <arthur.alexandre682006@gmail.com>
Date:   Fri Sep 19 14:29:23 2025 +0200

    Arborescence des dossiers

[33mcommit 5fec9799531ff83b66e6a56f123ab581982c0bc9[m
Author: ALEXANDRE ARTHUR <arthur.alexandre@etu.unistra.fr>
Date:   Fri Sep 19 12:03:02 2025 +0000

    Update cahier des charges.md

[33mcommit cbc6d4c52fb4773c66c1ba022332fc8cadb385b8[m
Author: ALEXANDRE ARTHUR <arthur.alexandre@etu.unistra.fr>
Date:   Fri Sep 19 12:02:36 2025 +0000

    Update cahier des charges.md

[33mcommit 42ab9fe09bd2230b6c58756e21273c2c58769e18[m
Author: ALEXANDRE ARTHUR <arthur.alexandre@etu.unistra.fr>
Date:   Fri Sep 19 12:00:01 2025 +0000

    Update cahier des charges.md

[33mcommit 21694592747df78ca8d772c0bab709d93510982e[m
Author: ALEXANDRE ARTHUR <arthur.alexandre@etu.unistra.fr>
Date:   Fri Sep 19 11:55:49 2025 +0000

    Ajout cahier des charges v1 (reprise de l'année derniere).md

[33mcommit 4aa6aa95976e3057533250b7e8801afef4fdb898[m
Author: ALEXANDRE ARTHUR <arthur.alexandre@etu.unistra.fr>
Date:   Fri Sep 12 13:21:16 2025 +0000

    Squelette du README.md

[33mcommit 9476130ce3f1585beddbab7dd448d043caaeca33[m
Author: ALEXANDRE ARTHUR <arthur.alexandre@etu.unistra.fr>
Date:   Wed Sep 10 11:49:55 2025 +0000

    Initial commit
