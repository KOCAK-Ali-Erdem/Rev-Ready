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

  @override
  String get oilName => 'Oil and oil filter';

  @override
  String get tiresName => 'Tires';

  @override
  String get brakeFluidName => 'Brake fluid';

  @override
  String get chainName => 'Chain';

  @override
  String get coolantName => 'Coolant';

  @override
  String get airFilterName => 'Air filter';

  @override
  String get sparkPlugsName => 'Spark plugs';

  @override
  String get valvesName => 'Valve clearance';

  @override
  String get otherName => 'Other';

  @override
  String get oilShort => 'Oil';

  @override
  String get brakeFluidShort => 'Brakes';

  @override
  String get coolantShort => 'Coolant';

  @override
  String get valvesShort => 'Valves';

  @override
  String get toDoTab => 'To do';

  @override
  String get upcomingTab => 'Upcoming';

  @override
  String get doneTab => 'Done';

  @override
  String get soonTitle => 'Soon';

  @override
  String get laterTitle => 'Later';

  @override
  String get nothingToDo => 'Nothing to do for now.';

  @override
  String get nothingUpcoming => 'Nothing upcoming.';

  @override
  String get maintenanceError => 'Couldn\'t load the services.';

  @override
  String get logbookLabel => 'Logbook';

  @override
  String get addMaintenance => 'Add a service';

  @override
  String toDoEvery(String interval) {
    return 'Due every $interval.';
  }

  @override
  String get neverDone => 'Never logged.';

  @override
  String lastTime(String date) {
    return 'Last time: $date.';
  }

  @override
  String lateKm(String km) {
    return '$km overdue';
  }

  @override
  String lateDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days late',
      one: '1 day late',
      zero: 'Due today',
    );
    return '$_temp0';
  }

  @override
  String inKm(String km) {
    return 'In $km';
  }

  @override
  String get doneButton => 'Done';

  @override
  String get detailsButton => 'See details';

  @override
  String get kmLeft => 'km left';

  @override
  String get daysLeft => 'days left';

  @override
  String get kmOver => 'km over';

  @override
  String get daysLate => 'days late';

  @override
  String toDoAt(String due) {
    return 'Due $due';
  }

  @override
  String atKm(String km) {
    return 'at $km';
  }

  @override
  String onDate(String date) {
    return 'on $date';
  }

  @override
  String get lastTimeLabel => 'Last time';

  @override
  String get neverLabel => 'Never logged';

  @override
  String get frequencyLabel => 'Frequency';

  @override
  String get lastCostLabel => 'Last cost';

  @override
  String spentIn(String year) {
    return 'spent in $year';
  }

  @override
  String doneIn(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'services',
      one: 'service',
    );
    return '$_temp0 in $year';
  }

  @override
  String get whatDone => 'What did you do?';

  @override
  String get dateLabel => 'Date';

  @override
  String get costLabel => 'Cost (optional)';

  @override
  String get saveButton => 'Save';

  @override
  String get saveError => 'Couldn\'t save.';

  @override
  String get mileageRequired => 'Enter the mileage.';

  @override
  String get mileageTooHigh => 'Higher than your odometer.';

  @override
  String get deleteMaintenanceQuestion => 'Delete this service?';

  @override
  String get deleteMaintenanceText => 'It will be removed from your logbook.';

  @override
  String get descriptionLabel => 'Description (optional)';

  @override
  String get otherDescriptionLabel => 'Describe what you did';

  @override
  String get descriptionRequired => 'Write what you did.';

  @override
  String get mileageTitle => 'Mileage';

  @override
  String get mileageError => 'Couldn\'t load the mileage.';

  @override
  String get mileageEmpty =>
      'No reading yet. Update your mileage to start the history.';

  @override
  String updatedOn(String date) {
    return 'Updated on $date';
  }

  @override
  String get sixMonths => '6 months';

  @override
  String get oneYear => '1 year';

  @override
  String get allPeriod => 'All';

  @override
  String get kmPerMonth => 'Kilometers per month';

  @override
  String get kmPerYear => 'Kilometers per year';

  @override
  String inYear(String year) {
    return 'in $year';
  }

  @override
  String get averagePerMonth => 'per month on average';

  @override
  String get updateButton => 'Update';

  @override
  String get updateMileageTitle => 'What does your odometer show?';

  @override
  String addedSinceLast(String km) {
    return '+$km since the last reading';
  }

  @override
  String mileageTooLow(String km) {
    return 'Lower than your last reading ($km)';
  }

  @override
  String get deleteReadingQuestion => 'Delete this reading?';

  @override
  String get deleteReadingText =>
      'Your bike will go back to the previous mileage.';

  @override
  String get totalMileage => 'Total mileage';

  @override
  String get scoreTitle => 'Rev\'Ready Score';

  @override
  String get outOfHundred => 'out of 100';

  @override
  String get scoreGood => 'Well maintained';

  @override
  String get scoreMedium => 'Needs attention';

  @override
  String get scoreLow => 'Records to complete';

  @override
  String get historyLabel => 'History';

  @override
  String winPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '1 point',
    );
    return 'Earn $_temp0';
  }

  @override
  String get scoreWarning =>
      'This score depends on the information you entered. It doesn\'t replace a mechanic\'s opinion.';

  @override
  String taskCounts(int toDo, int upcoming) {
    return '$toDo to do, $upcoming upcoming';
  }

  @override
  String doneCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count services done',
      one: '1 service done',
      zero: 'No service done',
    );
    return '$_temp0';
  }
}
