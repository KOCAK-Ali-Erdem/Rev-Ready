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
      '8 questions about your licence, power, height, trips and budget. It takes about 2 minutes.';

  @override
  String get finderButton => 'Start';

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

  @override
  String get licenceTitle => 'Which licence do you have?';

  @override
  String get licenceSubtitle => 'We only show bikes you\'re allowed to ride.';

  @override
  String get licenceA1 => 'A1 licence';

  @override
  String get licenceA1Text => '125 cm³ and 11 kW maximum';

  @override
  String get licenceA2 => 'A2 licence';

  @override
  String get licenceA2Text => '35 kW (47.5 hp) maximum';

  @override
  String get licenceA => 'A licence';

  @override
  String get licenceAText => 'Any power';

  @override
  String get licenceA1Hint => 'With the A1, we only keep 125 cm³ bikes.';

  @override
  String get licenceA2Hint =>
      'With the A2, we also keep more powerful bikes sold in an A2 version.';

  @override
  String get licenceAHint => 'With the A, the whole catalog is possible.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get preferencesLabel => 'Preferences';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageName => 'English';

  @override
  String garageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bikes\nin the garage',
      one: 'bike\nin the garage',
    );
    return '$_temp0';
  }

  @override
  String favoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'favorite\nbikes',
      one: 'favorite\nbike',
    );
    return '$_temp0';
  }

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get noFavorites =>
      'No favorites yet. Open a bike suggested by Moto Finder to add it.';

  @override
  String get addSecondFavorite => 'Add a second bike to compare them.';

  @override
  String get chooseFavorites =>
      'Tap a bike to see it, or check two to compare them.';

  @override
  String get compareTitle => 'Compare';

  @override
  String get compareHint => 'Green shows the advantage on each line.';

  @override
  String get newPriceLabel => 'New price';

  @override
  String get usedPriceLabel => 'Used price';

  @override
  String get engineLabel => 'Engine size';

  @override
  String get restartFinder => 'Restart Moto Finder';

  @override
  String get powerTitle => 'How much power?';

  @override
  String get powerText => 'Slide the two dots: the minimum and the maximum.';

  @override
  String get powerHint =>
      'The more powerful the bike, the more insurance usually costs.';

  @override
  String horsepowerRange(int min, int max) {
    return '$min to $max hp';
  }

  @override
  String get powerLabel => 'Power';

  @override
  String powerOk(String power, int horsepower) {
    return '$power ($horsepower hp), as you wanted';
  }

  @override
  String get experienceTitle => 'What\'s your level?';

  @override
  String get experienceSubtitle => 'The suggested weight depends on it.';

  @override
  String get beginnerName => 'Beginner';

  @override
  String get advancedName => 'Advanced';

  @override
  String get anyExperience => 'Any level';

  @override
  String get experienceHint =>
      'A light bike is easier to handle when you lack practice.';

  @override
  String get heightTitle => 'How tall are you?';

  @override
  String get heightText => 'Slide the ruler to adjust.';

  @override
  String get heightHint =>
      'We compare your inseam with each bike\'s seat height.';

  @override
  String get inseamLabel => 'Your inseam (optional)';

  @override
  String get inseamError => 'Between 50 and 110 cm.';

  @override
  String get usesTitle => 'Where will you ride?';

  @override
  String get usesText => 'Choose all that apply.';

  @override
  String get dailyUse => 'Daily commute';

  @override
  String get ridesUse => 'Weekend rides';

  @override
  String get travelUse => 'Long trips';

  @override
  String get twistyUse => 'Twisty roads';

  @override
  String get trailsUse => 'Dirt tracks';

  @override
  String get passengerUse => 'Two-up';

  @override
  String get stylesTitle => 'Which style do you love?';

  @override
  String get stylesText => 'Choose one or more.';

  @override
  String get roadsterStyle => 'Roadster';

  @override
  String get sportStyle => 'Sport';

  @override
  String get trailStyle => 'Adventure';

  @override
  String get customStyle => 'Cruiser';

  @override
  String get neoRetroStyle => 'Neo-retro';

  @override
  String get tourerStyle => 'Sport tourer';

  @override
  String get budgetTitle => 'What\'s your budget?';

  @override
  String get budgetText => 'For the bike only, without the gear.';

  @override
  String get budgetMaximum => 'maximum';

  @override
  String get budgetNoLimit => 'or more';

  @override
  String get budgetHint =>
      'Keep some money for insurance, a helmet, gloves and a jacket.';

  @override
  String get conditionTitle => 'New or used?';

  @override
  String get usedCondition => 'Used';

  @override
  String get bothConditions => 'Both';

  @override
  String get prioritiesTitle => 'What matters most?';

  @override
  String get prioritiesText => 'Choose three, from most to least important.';

  @override
  String get powerPriority => 'Thrills';

  @override
  String get lightnessPriority => 'Lightness';

  @override
  String get comfortPriority => 'Comfort';

  @override
  String get lowSeatPriority => 'Low seat';

  @override
  String get maintenanceCostPriority => 'Maintenance cost';

  @override
  String get seeResults => 'See my bikes';

  @override
  String resultsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bikes',
      one: '1 bike',
    );
    return '$_temp0 for you';
  }

  @override
  String get noResults =>
      'No bike is a good enough match. Try another style or budget.';

  @override
  String get editAnswers => 'Edit my answers';

  @override
  String get bestChoice => 'Best choice';

  @override
  String get matchLabel => 'Match\nfor you';

  @override
  String get newPrice => 'New';

  @override
  String get usedPrice => 'Used';

  @override
  String newPriceValue(String price) {
    return 'New $price';
  }

  @override
  String usedPriceValue(String price) {
    return 'Used ~$price';
  }

  @override
  String get whyTitle => 'Why it suits you';

  @override
  String get licenceLabel => 'Licence';

  @override
  String get styleLabel => 'Style';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get seatLabel => 'Seat height';

  @override
  String get weightLabel => 'Weight';

  @override
  String get licenceOk => 'Allowed with your licence';

  @override
  String get licenceA2Version => 'Also sold in an A2 version';

  @override
  String styleOk(String style) {
    return '$style, as you wanted';
  }

  @override
  String styleOther(String style) {
    return '$style, not the style you chose';
  }

  @override
  String get newInBudget => 'Within your budget, new';

  @override
  String get usedInBudget => 'Within your budget, used';

  @override
  String seatOk(String seat) {
    return '$seat, suits your height';
  }

  @override
  String seatClose(String seat) {
    return '$seat, try it standing still';
  }

  @override
  String seatHigh(String seat) {
    return '$seat, high for you';
  }

  @override
  String weightOk(String weight) {
    return '$weight, suits your experience';
  }

  @override
  String weightHigh(String weight) {
    return '$weight, heavy for your experience';
  }
}
