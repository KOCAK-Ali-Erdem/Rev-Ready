// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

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
  String get mileageLabel => 'Mileage (km)';

  @override
  String get addBikeButton => 'Add to garage';

  @override
  String get addBikeError => 'Couldn\'t add the bike.';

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

  @override
  String get navSearch => 'Search';

  @override
  String get navGarage => 'Garage';

  @override
  String get navProfile => 'Profile';

  @override
  String get garageEmptyTitle => 'Your garage is empty';

  @override
  String get garageEmptyText =>
      'Add your bike to track its maintenance, mileage and score.';

  @override
  String get scoreLabel => 'Rev\'Ready\nScore';

  @override
  String get scoreMissing => 'Not calculated yet';

  @override
  String get toDoLabel => 'Services\nto do';

  @override
  String get upcomingLabel => 'Upcoming\nservices';

  @override
  String yearValue(String year) {
    return 'Year $year';
  }

  @override
  String get finderTitle => 'Find the right bike for you';

  @override
  String get finderText =>
      'Browse the catalog and add your bike to your garage.';

  @override
  String get finderButton => 'See the catalog';

  @override
  String get updatedLabel => 'Updated on';

  @override
  String monthCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String get seeDetails => 'See details';

  @override
  String get anotherBikeTitle => 'Another bike?';

  @override
  String get anotherBikeText => 'Keep all your bikes in one place.';

  @override
  String get addAnotherBike => 'Add a bike';

  @override
  String get findBikeButton => 'Find a bike to buy';

  @override
  String get noBikeTitle => 'No bike yet?';

  @override
  String get noBikeText => 'Find the one to buy';

  @override
  String get optionsLabel => 'Options';

  @override
  String get deleteBike => 'Delete the bike';

  @override
  String get deleteBikeQuestion => 'Delete this bike?';

  @override
  String get deleteBikeText => 'It will be removed from your garage.';

  @override
  String get deleteLabel => 'Delete';

  @override
  String get deleteBikeError => 'Couldn\'t delete the bike.';

  @override
  String get cancel => 'Cancel';

  @override
  String get backLabel => 'Back';

  @override
  String get maintenanceLabel => 'Maintenance';

  @override
  String get maintenanceEmpty => 'No service recorded';

  @override
  String get bikeStepTitle => 'Which bike do you have?';

  @override
  String get bikeStepText => 'Type the brand or the model.';

  @override
  String get searchHint => 'Brand or model';

  @override
  String get searchEmpty => 'No bike matches.';

  @override
  String get yearStepTitle => 'What year is your bike from?';

  @override
  String get yearStepText => 'The year is on your registration document.';

  @override
  String get mileageStepTitle => 'What is its mileage?';

  @override
  String get mileageStepText =>
      'An estimate is fine, you can correct it later.';

  @override
  String get continueButton => 'Continue';

  @override
  String get bikeAddedTitle => 'Welcome to the garage';

  @override
  String get seeMyBike => 'See my bike';

  @override
  String get versionTitle => 'Which version?';

  @override
  String get fullPower => 'Full power';

  @override
  String get a2Version => 'A2 version';
}
