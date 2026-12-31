// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get myBikeTitle => 'Ma moto';

  @override
  String get catalogTitle => 'Catalogue';

  @override
  String get catalogEmpty => 'Aucune moto pour le moment.';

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
  String get yearLabel => 'Année';

  @override
  String get mileageLabel => 'Kilométrage';

  @override
  String get addBikeButton => 'Ajouter au garage';

  @override
  String get yearInvalid => 'Entre une année valide.';

  @override
  String get mileageInvalid => 'Entre un kilométrage valide.';

  @override
  String get addBikeError => 'Impossible d\'ajouter la moto.';
}
