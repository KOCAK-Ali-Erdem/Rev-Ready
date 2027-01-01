// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get catalogError => 'Impossible de charger les motos.';

  @override
  String get loginTitle => 'Connecte-toi pour retrouver ton garage';

  @override
  String get loginGoogle => 'Continuer avec Google';

  @override
  String get loginError => 'La connexion n\'a pas abouti.';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get nicknameLabel => 'Pseudo';

  @override
  String get nicknameRequired => 'Choisis un pseudo.';

  @override
  String get emailLabel => 'Adresse e-mail';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get signInButton => 'Se connecter';

  @override
  String get registerButton => 'Créer un compte';

  @override
  String get emailInvalid => 'Entre une adresse e-mail valide.';

  @override
  String get passwordTooShort => 'Il faut au moins 8 caractères.';

  @override
  String get addBikeTitle => 'Ajouter ma moto';

  @override
  String get mileageLabel => 'Kilométrage';

  @override
  String get addBikeButton => 'Ajouter au garage';

  @override
  String get addBikeError => 'Impossible d\'ajouter la moto.';

  @override
  String get garageError => 'Impossible de charger ton garage.';

  @override
  String get loginSubtitle => 'Suis ta moto, trouve la prochaine.';

  @override
  String get registerTitle => 'Crée ton compte';

  @override
  String get orLabel => 'ou';

  @override
  String get goToRegister => 'Pas encore de compte ? Créer un compte';

  @override
  String get goToLogin => 'Déjà un compte ? Se connecter';

  @override
  String get registerError =>
      'Impossible de créer le compte. Cette adresse est peut-être déjà utilisée.';

  @override
  String get navSearch => 'Rechercher';

  @override
  String get navGarage => 'Garage';

  @override
  String get navProfile => 'Profil';

  @override
  String get garageEmptyTitle => 'Ton garage est vide';

  @override
  String get garageEmptyText =>
      'Ajoute ta moto pour suivre son entretien, son kilométrage et son score.';

  @override
  String get scoreLabel => 'Rev\'Ready\nScore';

  @override
  String get toDoLabel => 'Entretiens\nà réaliser';

  @override
  String get upcomingLabel => 'Entretiens\nà prévoir';

  @override
  String yearValue(String year) {
    return 'Année $year';
  }

  @override
  String get finderTitle => 'Trouve la moto faite pour toi';

  @override
  String get finderText =>
      'Parcours le catalogue et ajoute ta moto à ton garage.';

  @override
  String get finderButton => 'Voir le catalogue';

  @override
  String get updatedLabel => 'Mise à jour le';

  @override
  String monthCount(int count) {
    return '$count mois';
  }

  @override
  String get seeDetails => 'Voir la fiche';

  @override
  String get anotherBikeTitle => 'Une autre moto ?';

  @override
  String get anotherBikeText => 'Garde toutes tes motos au même endroit.';

  @override
  String get addAnotherBike => 'Ajouter une moto';

  @override
  String get findBikeButton => 'Trouver une moto à acheter';

  @override
  String get noBikeTitle => 'Pas encore de moto ?';

  @override
  String get noBikeText => 'Trouve celle à acheter';

  @override
  String get optionsLabel => 'Options';

  @override
  String get deleteBike => 'Supprimer la moto';

  @override
  String get deleteBikeQuestion => 'Supprimer cette moto ?';

  @override
  String get deleteBikeText => 'Elle disparaîtra de ton garage.';

  @override
  String get deleteLabel => 'Supprimer';

  @override
  String get deleteBikeError => 'Impossible de supprimer la moto.';

  @override
  String get cancel => 'Annuler';

  @override
  String get backLabel => 'Retour';

  @override
  String get maintenanceLabel => 'Entretiens';

  @override
  String get maintenanceEmpty => 'Aucun entretien enregistré';

  @override
  String get bikeStepTitle => 'Quelle est ta moto ?';

  @override
  String get bikeStepText => 'Tape la marque ou le modèle.';

  @override
  String get searchHint => 'Marque ou modèle';

  @override
  String get searchEmpty => 'Aucune moto ne correspond.';

  @override
  String get yearStepTitle => 'Elle date de quand ?';

  @override
  String get yearStepText => 'L\'année est écrite sur ta carte grise.';

  @override
  String get mileageStepTitle => 'Elle a combien de kilomètres ?';

  @override
  String get mileageStepText => 'Une estimation suffit, tu pourras corriger.';

  @override
  String get continueButton => 'Continuer';

  @override
  String get bikeAddedTitle => 'Bienvenue au garage';

  @override
  String get seeMyBike => 'Voir ma moto';

  @override
  String get versionTitle => 'Quelle version ?';

  @override
  String get fullPower => 'Pleine puissance';

  @override
  String get a2Version => 'Version A2';

  @override
  String get oilName => 'Huile et filtre à huile';

  @override
  String get tiresName => 'Pneus';

  @override
  String get brakeFluidName => 'Liquide de frein';

  @override
  String get chainName => 'Chaîne';

  @override
  String get coolantName => 'Liquide de refroidissement';

  @override
  String get airFilterName => 'Filtre à air';

  @override
  String get sparkPlugsName => 'Bougies';

  @override
  String get valvesName => 'Jeu aux soupapes';

  @override
  String get otherName => 'Autre';

  @override
  String get oilShort => 'Vidange';

  @override
  String get brakeFluidShort => 'Freins';

  @override
  String get coolantShort => 'Refroidissement';

  @override
  String get valvesShort => 'Soupapes';

  @override
  String get toDoTab => 'À faire';

  @override
  String get upcomingTab => 'À prévoir';

  @override
  String get doneTab => 'Faits';

  @override
  String get soonTitle => 'Bientôt';

  @override
  String get laterTitle => 'Plus tard';

  @override
  String get nothingToDo => 'Rien à faire pour l\'instant.';

  @override
  String get nothingUpcoming => 'Rien à prévoir.';

  @override
  String get maintenanceError => 'Impossible de charger les entretiens.';

  @override
  String get logbookLabel => 'Carnet';

  @override
  String get addMaintenance => 'Ajouter un entretien';

  @override
  String toDoEvery(String interval) {
    return 'À faire tous les $interval.';
  }

  @override
  String get neverDone => 'Jamais noté.';

  @override
  String lastTime(String date) {
    return 'Dernière fois : $date.';
  }

  @override
  String lateKm(String km) {
    return '$km de dépassement';
  }

  @override
  String lateDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours de retard',
      one: '1 jour de retard',
      zero: 'À faire aujourd\'\'hui',
    );
    return '$_temp0';
  }

  @override
  String inKm(String km) {
    return 'Dans $km';
  }

  @override
  String get doneButton => 'C\'est fait';

  @override
  String get detailsButton => 'Voir le détail';

  @override
  String get kmLeft => 'km restants';

  @override
  String get daysLeft => 'jours restants';

  @override
  String get kmOver => 'km de trop';

  @override
  String get daysLate => 'jours de retard';

  @override
  String toDoAt(String due) {
    return 'À faire $due';
  }

  @override
  String atKm(String km) {
    return 'à $km';
  }

  @override
  String onDate(String date) {
    return 'le $date';
  }

  @override
  String get lastTimeLabel => 'Dernière fois';

  @override
  String get neverLabel => 'Jamais noté';

  @override
  String get frequencyLabel => 'Fréquence';

  @override
  String get lastCostLabel => 'Dernier coût';

  @override
  String spentIn(String year) {
    return 'dépensés en $year';
  }

  @override
  String doneIn(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'entretiens',
      one: 'entretien',
    );
    return '$_temp0 en $year';
  }

  @override
  String get whatDone => 'Qu\'est-ce que tu as fait ?';

  @override
  String get dateLabel => 'Date';

  @override
  String get costLabel => 'Coût (facultatif)';

  @override
  String get saveButton => 'Enregistrer';

  @override
  String get saveError => 'Impossible d\'enregistrer.';

  @override
  String get mileageRequired => 'Indique le kilométrage.';

  @override
  String get mileageTooHigh => 'Plus élevé que ton compteur.';

  @override
  String get deleteMaintenanceQuestion => 'Supprimer cet entretien ?';

  @override
  String get deleteMaintenanceText => 'Il disparaîtra de ton carnet.';

  @override
  String get descriptionLabel => 'Description (facultatif)';

  @override
  String get otherDescriptionLabel => 'Décris ce que tu as fait';

  @override
  String get descriptionRequired => 'Écris ce que tu as fait.';

  @override
  String get mileageTitle => 'Kilométrage';

  @override
  String get mileageError => 'Impossible de charger le kilométrage.';

  @override
  String get mileageEmpty =>
      'Aucun relevé. Mets ton kilométrage à jour pour commencer l\'historique.';

  @override
  String updatedOn(String date) {
    return 'Mis à jour le $date';
  }

  @override
  String get sixMonths => '6 mois';

  @override
  String get oneYear => '1 an';

  @override
  String get allPeriod => 'Tout';

  @override
  String get kmPerMonth => 'Kilomètres par mois';

  @override
  String get kmPerYear => 'Kilomètres par an';

  @override
  String inYear(String year) {
    return 'en $year';
  }

  @override
  String get averagePerMonth => 'par mois en moyenne';

  @override
  String get updateButton => 'Mettre à jour';

  @override
  String get updateMileageTitle => 'Ton compteur affiche combien ?';

  @override
  String addedSinceLast(String km) {
    return '+$km depuis le dernier relevé';
  }

  @override
  String mileageTooLow(String km) {
    return 'Moins que ton dernier relevé ($km)';
  }

  @override
  String get deleteReadingQuestion => 'Supprimer ce relevé ?';

  @override
  String get deleteReadingText => 'Ta moto reprendra le kilométrage précédent.';

  @override
  String get totalMileage => 'Kilométrage total';

  @override
  String get scoreTitle => 'Rev\'Ready Score';

  @override
  String get outOfHundred => 'sur 100';

  @override
  String get scoreGood => 'Bien suivie';

  @override
  String get scoreMedium => 'À surveiller';

  @override
  String get scoreLow => 'Suivi à compléter';

  @override
  String get historyLabel => 'Historique';

  @override
  String winPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '1 point',
    );
    return 'Gagne $_temp0';
  }

  @override
  String get scoreWarning =>
      'Ce score dépend des infos que tu as saisies. Il ne remplace pas l\'avis d\'un mécanicien.';

  @override
  String taskCounts(int toDo, int upcoming) {
    return '$toDo à réaliser, $upcoming à prévoir';
  }

  @override
  String doneCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entretiens faits',
      one: '1 entretien fait',
      zero: 'Aucun entretien fait',
    );
    return '$_temp0';
  }
}
