// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get myBikeTitle => 'My bike';

  @override
  String get catalogTitle => 'Catalog';

  @override
  String get catalogEmpty => 'No bikes yet.';

  @override
  String get catalogError => 'Couldn\'t load the bikes.';

  @override
  String get loginTitle => 'Sign in to access your garage';

  @override
  String get loginGoogle => 'Continue with Google';

  @override
  String get loginError => 'Sign-in failed. Please try again.';

  @override
  String get logout => 'Sign out';

  @override
  String get nicknameLabel => 'Nickname';

  @override
  String get nicknameRequired => 'Choose a nickname.';

  @override
  String get emailLabel => 'Email address';

  @override
  String get passwordLabel => 'Password';

  @override
  String get signInButton => 'Sign in';

  @override
  String get registerButton => 'Create an account';

  @override
  String get emailInvalid => 'Enter a valid email address.';

  @override
  String get passwordTooShort => 'Use at least 8 characters.';

  @override
  String get addBikeTitle => 'Add my bike';

  @override
  String get yearLabel => 'Year';

  @override
  String get mileageLabel => 'Mileage (km)';

  @override
  String get addBikeButton => 'Add to garage';

  @override
  String get yearInvalid => 'Enter a valid year.';

  @override
  String get mileageInvalid => 'Enter a valid mileage.';

  @override
  String get addBikeError => 'Couldn\'t add the bike.';

  @override
  String get garageTitle => 'My garage';

  @override
  String get garageEmpty => 'Your garage is empty. Add your first bike!';

  @override
  String get garageError => 'Couldn\'t load your garage.';

  @override
  String get loginSubtitle => 'Look after your bike, find the next one.';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get orLabel => 'or';

  @override
  String get goToRegister => 'No account yet? Create one';

  @override
  String get goToLogin => 'Already have an account? Sign in';

  @override
  String get registerError =>
      'Couldn\'t create the account. This address may already be in use.';
}
