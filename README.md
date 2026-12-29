# Rev'Ready - Application Mobile de Gestion et de Recherche de Moto

## 🎇 Introduction :

> Dans le cadre du cours de Développement d'Applications Mobiles (HEPL, B3 informatique, 2026-2027), je conçois une application mobile personnelle avec le framework Flutter. J'ai commencé par choisir un sujet et définir le besoin auquel l'application doit répondre. J'ai ensuite réalisé les maquettes dans Figma pour fixer l'identité visuelle et le parcours de l'utilisateur, puis comparé les applications existantes. La prochaine étape est le développement de l'application.

> L'idée m'est venue de ma propre expérience. J'ai récemment obtenu mon permis A2 et je cherchais une moto qui correspondait à mes critères : taille, style, puissance, etc. J'ai dû interroger un chatbot à de nombreuses reprises avant de trouver des modèles à mon goût et adaptés à ma morphologie.

> Maintenant que j'ai ma moto, je dois l'entretenir correctement pour la garder longtemps et pouvoir la revendre à un bon prix. L'objectif de Rev'Ready est donc double : suivre régulièrement l'entretien de ma moto et, le jour où je voudrai en changer, chercher la prochaine selon mes critères.

## 📁 Présentation des Principaux Dossiers

Structure prévue :

> ```text
> examen-da-2627-kocak-ali-erdem/
> │
> ├── code/
> │   ├── dto/                      -- les modèles de données
> │   ├── revready_app/             -- le projet Flutter
> │   └── load_data_to_firestore/   -- le seeder
> │
> ├── maquettes/                    -- exports Figma
> │
> ├── readme-img/                   -- images de ce README
> │
> ├── ressources/                   -- logo, icônes, documents de conception
> │
> └── README.md
> ```

Le code est séparé en trois projets :

- **`dto`** décrit les données, par exemple une moto ou un entretien, et les collections Firestore. Les classes sont typées, donc le code utilise `bike.mileage` et non `bike['mileage']`.
- **`revready_app`** contient les écrans, les widgets et la navigation. Elle utilise le package `dto`.
- **`load_data_to_firestore`** envoie les données de départ dans Firestore, notamment le catalogue de motos utilisé par Moto Finder. Il utilise le même package `dto`.

Cette séparation évite d'écrire les modèles deux fois : l'application et l'outil de remplissage partagent les mêmes.

Dans le projet Flutter `revready_app`, le code sera organisé ainsi :

1. **lib/routes :**
   - Ce dossier contient la déclaration des routes, c'est-à-dire la navigation entre les écrans.

2. **lib/screens :**
   - Ce dossier contient les écrans, regroupés par thème : garage, entretiens, Moto Finder, profil.

3. **lib/styles :**
   - Ce dossier contient les constantes de style utilisées dans toute l'application : couleurs, tailles, espacements et textes.

4. **lib/validators :**
   - Ce dossier regroupe les fonctions qui vérifient les données saisies dans les formulaires.

5. **lib/widgets :**
   - Ce dossier regroupe les composants réutilisables, comme les boutons, les cartes et les champs de formulaire.

6. **lib/l10n :**
   - Ce dossier contient les textes traduits. Aucun texte affiché n'est écrit directement dans un widget.

**Technologies utilisées :**

| Technologie | Utilisation |
|---|---|
| Flutter et Dart | Application mobile |
| Cloud Firestore | Base de données NoSQL, avec mises à jour en temps réel |
| Firebase Authentication | Comptes utilisateurs |
| [firestore_odm](https://sylphxai.github.io/firestore_odm/) | Conversion entre documents Firestore et objets Dart |
| Freezed et json_serializable | Génération du code des modèles |

L'application utilise directement les SDK Firebase, sans API personnalisée.

## 🧾 Table des matières :

1) [Introduction](#-introduction-)
2) [La structure de mon dépôt](#-présentation-des-principaux-dossiers)
3) [Contexte](#-contexte-)
4) [Présentation de l'application](#-présentation-de-lapplication-)
5) [Étude de l'existant](#-étude-de-lexistant-)
6) [Le public cible](#-public-cible-)
7) [Les fonctionnalités de l'application](#-les-fonctionnalités-de-mon-application-)
   1) [Des user stories démontrant les fonctionnalités](#-user-stories-pour-illustrer-mes-propos-)
   2) [Les maquettes](#-les-maquettes-)
   3) [Une vidéo de présentation de l'application](#-une-vidéo-de-présentation-de-lapplication-)
8) [État d'avancement des fonctionnalités](#-état-davancement)
9) [L'installation de ce projet](#-compilation-de-lapplication)
10) [Limites connues](#-limites-connues)
11) [Sources et aides utilisées](#-sources-et-aides-utilisées)

## 📱 Contexte :

> Les informations sur une moto sont souvent dispersées : factures dans les e-mails, dates de vidange oubliées, kilométrage noté de temps en temps. Il devient difficile de savoir quel entretien faire et quand, ou de montrer un historique clair au moment de la revente.

> Choisir une moto pose un autre problème. Il faut tenir compte du permis, de la taille, de l'expérience, de l'usage et du budget, alors que ces informations sont rarement réunies au même endroit.

## 🚀 Présentation de l'application :

> Rev'Ready répond à ces deux besoins dans une seule application. Le motard qui possède une moto l'ajoute à son garage, note son kilométrage et ses entretiens, et voit ce qui est à faire. Celui qui cherche une moto répond à quelques questions et reçoit des propositions adaptées à son profil.

> Cette application offre les avantages suivants :

> 1. **Un suivi au même endroit :** le kilométrage, les entretiens et les échéances de chaque moto sont regroupés.
> 2. **Moins d'oublis :** l'application distingue les entretiens à faire, à prévoir et déjà faits.
> 3. **Une aide au choix :** Moto Finder propose des modèles et explique pourquoi ils correspondent à l'utilisateur.
> 4. **Une continuité :** après l'achat, la moto rejoint le garage et son suivi commence.

## 🌐 Étude de l'existant :

> J'ai cherché des applications qui répondent au moins à une partie du besoin : le suivi de l'entretien. Pour l'aide au choix d'une moto, j'ai trouvé [Moto Compare](https://play.google.com/store/apps/details?id=com.moto.motocompare) qui permet de comparer des modèles, mais sa fiche n'annonce pas de questionnaire selon le permis, la taille ou l'expérience.

### Applications de suivi d'entretien

- **[Motobook](https://play.google.com/store/apps/details?id=app.motobook.twa&hl=fr)** : L'application est disponible en français et est réservé à la moto. Il enregistre les entretiens avec le kilométrage, la date et la facture et envoie des rappels. Elle ne permet pas de trouver une moto selon ces critères.

  **Mon avis :** Malgré le fait qu'elle ait plus de 10 000 téléchargements, cette application vibecodé n'est vraiment pas agréable à l'oeil et ne présente pas assez bien les informations dont on a besoin. Le fait de devoir d'abord cliquer sur la moto, puis scroll dans sa fiche pour pouvoir voir quels entretiens je dois réaliser dessus n'est pas très agréable. Je règle ce problème avec Rev'Ready en proposant directement un résumé de l'état de la moto et aucun menu ne précède les motos, on swipe simplement de gauche à droite pour changer de moto.

  | Accueil                                             | Vue générale sur la moto                                |
    |-----------------------------------------------------|---------------------------------------------------------|
  | ![Accueil de Motobook](./readme-img/motobook-1.jpg) | ![Vue générale de la moto](./readme-img/motobook-2.jpg) |

- **[MotorManage](https://play.google.com/store/apps/details?id=app.motormanage)** : L'application est pensée pour la moto. Elle propose des rappels selon le kilométrage ou le temps, fonctionne hors connexion et contient un grand catalogue de modèles. En revanche, la version gratuite est limitée à deux motos, et l'analyse des coûts et l'export PDF de l'historique sont payants. L'application n'aide pas au choix d'une moto.

  **Mon avis :** Cette application est étonnamment très agréable à l'oeil, et règle le problème que j'ai rencontré sur Motobook concernant le menu de choix de la moto. J'ai découvert cette application après avoir créer le prototype de mon application, la ressemblance avec celle-ci est tout bonnement fortuite. Par contre, elle manque de fonctionnalité, et les seules fonctionnalités accessibles gratuitement sont très limitées et avec une interface peu intuitive pour les entretiens

  | Accueil                                                | Vue générale sur la moto                      |
        |--------------------------------------------------------|-----------------------------------------------|
  | ![Accueil de Motobook](./readme-img/motormanage-1.jpg) | ![Entretiens](./readme-img/motormanage-2.jpg) |

- **[Drivvo](https://play.google.com/store/apps/details?id=br.com.ctncardoso.ctncar)** : L'application est disponible en français, propose des rappels par date ou par kilométrage et suit les dépenses en détail. Elle est toutefois généraliste, car elle vise aussi les voitures et les camions. La version gratuite contient des publicités et se limite à deux véhicules, et les pièces jointes et l'export sont payants. Je ne l'ai pas testé car celle-ci reste très généraliste et ne me donnerait donc pas de nouvelles informations intéressantes.

**Conclusion :** les trois applications aident au suivi après l'achat. Rev'Ready vise à réunir le suivi de l'entretien et l'aide au choix, avec une interface plus propre, intuitive et plus de gamification.

## 🎯 Public cible :

> 1. **Propriétaires d'une ou plusieurs motos :** ils veulent savoir quel entretien faire et quand.
> 2. **Motards qui entretiennent leur moto eux-mêmes :** ils veulent garder une trace de leurs opérations et de leur coût.
> 3. **Personnes qui veulent revendre leur moto :** elles veulent présenter un historique organisé.
> 4. **Jeunes permis et futurs acheteurs :** ils cherchent une moto adaptée à leur permis, leur taille et leur budget.

> En résumé, Rev'Ready s'adresse aux motards qui veulent suivre leur moto simplement, et à ceux qui cherchent la prochaine.

## 📋 Les fonctionnalités de mon application :

1. **Authentification** : L'utilisateur crée un compte et se connecte pour retrouver ses données.
2. **Garage** : L'utilisateur peut ajouter, consulter, modifier et supprimer ses motos. Un garage vide lui propose d'ajouter sa moto ou d'en chercher une.
3. **Kilométrage** : L'utilisateur enregistre les relevés de son compteur et voit leur évolution. L'application l'avertit si la valeur est inférieure à la précédente.
4. **Carnet d'entretien** : L'utilisateur peut ajouter, consulter, modifier et supprimer un entretien, avec son type, sa date, le kilométrage et son coût.
5. **Échéances** : Les entretiens sont classés en trois groupes : à faire, à prévoir et faits.
6. **Rev'Ready Score** : Un score résume le suivi de la moto à partir des informations saisies.
7. **Moto Finder** : L'utilisateur répond à 7 questions, une par écran : permis, expérience, taille, usage, style, budget et priorités. Il reçoit trois propositions expliquées, qu'il peut garder en favoris et comparer.
8. **Langues** : L'application existe en français et en anglais. La langue choisie est conservée.
9. **Missions (pas encore concrétisé)** : De courtes missions utiles, comme vérifier la pression des pneus, aident à prendre de bonnes habitudes.

### 👤 User stories pour illustrer mes propos :

*Ces personnages sont fictifs.*

1. **User Story 1 : Lina, future motarde**
   - **Nom :** Lina
   - **Profil :** 24 ans, permis A2, pas encore de moto
   - **Objectif :** Lina veut trouver une première moto adaptée à son permis, sa taille et son budget.
   - Tâches :
     - Lina crée un compte. Son garage est vide, elle lance donc Moto Finder.
     - Elle répond aux 7 questions.
     - Elle consulte les trois motos proposées et lit pourquoi elles lui correspondent.
     - Elle ajoute deux motos à ses favoris et les compare.
     - Après son achat, elle ajoute sa moto à son garage avec son kilométrage.
2. **User Story 2 : Karim, motard bricoleur**
   - **Nom :** Karim
   - **Profil :** propriétaire de deux motos, qu'il entretient lui-même
   - **Objectif :** Karim veut savoir quoi faire sur chaque moto et garder une trace de son travail.
   - Tâches :
     - Karim ajoute ses deux motos à son garage et passe de l'une à l'autre.
     - Il enregistre le kilométrage affiché au compteur.
     - Il voit qu'une vidange est à faire sur sa première moto.
     - Il réalise la vidange, puis l'ajoute au carnet avec sa date et son coût.
     - Il corrige le coût, car il s'est trompé en le saisissant.
3. **User Story 3 : Sophie, qui veut revendre sa moto**
   - **Nom :** Sophie
   - **Profil :** propriétaire d'une moto depuis cinq ans
   - **Objectif :** Sophie veut montrer à un acheteur que sa moto a été suivie.
   - Tâches :
     - Sophie ouvre la fiche de sa moto et consulte son score.
     - Elle montre à l'acheteur la liste des entretiens et l'évolution du kilométrage.
     - Une fois la moto vendue, elle la supprime de son garage.

### 🎨 Les maquettes :

Les maquettes sont réalisées dans [Figma](https://www.figma.com/design/WJ20XJW8mfabfId4l2Wc6I/Rev-Ready). Les exports sont dans le dossier `maquettes/`.

| Ma moto | Garage vide | Entretiens |
|---|---|---|
| ![Page Ma moto](./readme-img/ma-moto.png) | ![Garage vide](./readme-img/garage-vide.png) | ![Liste des entretiens](./readme-img/entretiens.png) |

| Moto Finder : question | Moto Finder : résultats | Profil |
|---|---|---|
| ![Question du Moto Finder](./readme-img/finder-question.png) | ![Résultats du Moto Finder](./readme-img/finder-resultats.png) | ![Page Profil](./readme-img/profil.png) |

**Choix visuels**

- La principale inspiration pour le style des boutons c'est Duolingo, donc un effet "3D".
- Le compteur du logo représente les "Revs" (régime moteur élevé)
- On garde des couleurs monochromes avec des touches de rouge.
- Je me suis inspiré du questionnaire du choix de langue de Duolingo pour le formulaire du Moto Finder.
- J'ai utilisé une police d'écriture qui fait "Sport" ou "Compteur digital"

### 🎬 Une vidéo de présentation de l'application :

La vidéo sera ajoutée lorsque les fonctionnalités principales seront terminées.

## 📈 État d'Avancement

*Dernière mise à jour : 29 décembre 2026*

**Conception**

- [x] Définir le besoin et le public cible
- [x] Réaliser les maquettes des écrans principaux
- [ ] Définir le modèle de données Firestore

**Développement**

- [ ] Créer les trois projets et les relier
- [ ] Configurer Firebase
- [ ] Navigation entre les écrans
- [ ] Compte utilisateur
- [ ] Garage : ajouter, consulter, modifier et supprimer une moto
- [ ] Relevés de kilométrage
- [ ] Entretiens : ajouter, consulter, modifier et supprimer
- [ ] Échéances et Rev'Ready Score
- [ ] Moto Finder et favoris
- [ ] Français et anglais, avec choix conservé
- [ ] États de chargement, d'erreur et d'absence de données
- [ ] Missions (à l'essai)

Une capture ou un GIF sera ajouté ici pour chaque fonctionnalité terminée.

**Évolutions possibles, hors de cette version :** Bike Passport (historique partageable avec un acheteur), ajout de factures et de photos, notifications.

## 🔧 Compilation de l'Application

> Ces étapes seront vérifiées et complétées dès que le code sera dans le dépôt.

1. **Prérequis** : installer Flutter et disposer d'un émulateur Android ou d'un téléphone en mode développeur. La version de Flutter sera précisée à la création du projet. [Installer Flutter](https://docs.flutter.dev/get-started/install)
2. **Cloner le dépôt** : `git clone https://github.com/info-dam-2026-2027/examen-da-2627-kocak-ali-erdem.git`
3. **Préparer le package dto** : dans le dossier `code/dto`, exécuter `flutter pub get`, puis `dart run build_runner build` pour générer le code des modèles.
4. **Télécharger les dépendances** : dans le dossier `code/revready_app`, exécuter `flutter pub get`.
5. **Exécuter l'application** : dans ce même dossier, exécuter `flutter run`.

**Configuration Firebase :** à documenter lorsque le projet Firebase sera créé. Aucune clé privée ne sera déposée dans ce dépôt.

#### Que faire en cas de soucis ?

- Exécuter `flutter doctor` pour vérifier l'installation de Flutter.
- Les problèmes rencontrés pendant le développement et leurs solutions seront ajoutés ici.

## 🚧 Limites connues

- L'application n'est pas encore développée : ce document décrit ce qui est prévu.
- Moto Finder ne pourra proposer que les motos présentes dans son catalogue.
- Le Rev'Ready Score dépend des informations saisies. Il ne remplace pas l'avis d'un mécanicien et ne garantit pas l'état d'une moto.

## 📚 Sources et aides utilisées

**Cours**

- Dépôts d'exemple fournis par l'enseignant : `readme-example`, `tictic` et `dto`

**Documentation**

- [Flutter](https://docs.flutter.dev/)
- [firestore_odm](https://sylphxai.github.io/firestore_odm/)

**Inspiration**

- Duolingo, pour les questions une par une et le principe des missions
- Caractéristiques des motos sur les maquettes : [Honda](https://moto.honda.fr/motorcycles/range/super-sport/cbr650r/specifications-and-price.html) et Jeune Motard ([RS 457](https://jeunemotard.fr/choisir-sa-moto-articles/test-aprilia-rs-457/), [Ninja 500](https://jeunemotard.fr/choisir-sa-moto-articles/test-kawasaki-ninja-500/))

**Intelligence artificielle**

J'ai utilisé Claude (Anthropic) pour :

- **ce README** : Claude en a rédigé une première version et a cherché les applications comparables. Je l'ai relue, corrigée et complétée avec mes avis et mes screenshots.
- **l'apprentissage de Flutter** : explications et exemples pour démarrer le projet.

------

*Rev'Ready - Suivre sa moto, et trouver la prochaine.*
