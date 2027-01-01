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
  String get scoreMissing => 'Pas encore calculé';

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
}
