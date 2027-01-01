import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @catalogError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les motos.'**
  String get catalogError;

  /// No description provided for @loginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connecte-toi pour retrouver ton garage'**
  String get loginTitle;

  /// No description provided for @loginGoogle.
  ///
  /// In fr, this message translates to:
  /// **'Continuer avec Google'**
  String get loginGoogle;

  /// No description provided for @loginError.
  ///
  /// In fr, this message translates to:
  /// **'La connexion n\'a pas abouti.'**
  String get loginError;

  /// No description provided for @logout.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get logout;

  /// No description provided for @nicknameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Pseudo'**
  String get nicknameLabel;

  /// No description provided for @nicknameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Choisis un pseudo.'**
  String get nicknameRequired;

  /// No description provided for @emailLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get passwordLabel;

  /// No description provided for @signInButton.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get signInButton;

  /// No description provided for @registerButton.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get registerButton;

  /// No description provided for @emailInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Entre une adresse e-mail valide.'**
  String get emailInvalid;

  /// No description provided for @passwordTooShort.
  ///
  /// In fr, this message translates to:
  /// **'Il faut au moins 8 caractères.'**
  String get passwordTooShort;

  /// No description provided for @addBikeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter ma moto'**
  String get addBikeTitle;

  /// No description provided for @mileageLabel.
  ///
  /// In fr, this message translates to:
  /// **'Kilométrage'**
  String get mileageLabel;

  /// No description provided for @addBikeButton.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter au garage'**
  String get addBikeButton;

  /// No description provided for @addBikeError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ajouter la moto.'**
  String get addBikeError;

  /// No description provided for @garageError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger ton garage.'**
  String get garageError;

  /// No description provided for @loginSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Suis ta moto, trouve la prochaine.'**
  String get loginSubtitle;

  /// No description provided for @registerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Crée ton compte'**
  String get registerTitle;

  /// No description provided for @orLabel.
  ///
  /// In fr, this message translates to:
  /// **'ou'**
  String get orLabel;

  /// No description provided for @goToRegister.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ? Créer un compte'**
  String get goToRegister;

  /// No description provided for @goToLogin.
  ///
  /// In fr, this message translates to:
  /// **'Déjà un compte ? Se connecter'**
  String get goToLogin;

  /// No description provided for @registerError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de créer le compte. Cette adresse est peut-être déjà utilisée.'**
  String get registerError;

  /// No description provided for @navSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get navSearch;

  /// No description provided for @navGarage.
  ///
  /// In fr, this message translates to:
  /// **'Garage'**
  String get navGarage;

  /// No description provided for @navProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @garageEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton garage est vide'**
  String get garageEmptyTitle;

  /// No description provided for @garageEmptyText.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute ta moto pour suivre son entretien, son kilométrage et son score.'**
  String get garageEmptyText;

  /// No description provided for @scoreLabel.
  ///
  /// In fr, this message translates to:
  /// **'Rev\'Ready\nScore'**
  String get scoreLabel;

  /// No description provided for @toDoLabel.
  ///
  /// In fr, this message translates to:
  /// **'Entretiens\nà réaliser'**
  String get toDoLabel;

  /// No description provided for @upcomingLabel.
  ///
  /// In fr, this message translates to:
  /// **'Entretiens\nà prévoir'**
  String get upcomingLabel;

  /// No description provided for @yearValue.
  ///
  /// In fr, this message translates to:
  /// **'Année {year}'**
  String yearValue(String year);

  /// No description provided for @finderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Trouve la moto faite pour toi'**
  String get finderTitle;

  /// No description provided for @finderText.
  ///
  /// In fr, this message translates to:
  /// **'Parcours le catalogue et ajoute ta moto à ton garage.'**
  String get finderText;

  /// No description provided for @finderButton.
  ///
  /// In fr, this message translates to:
  /// **'Voir le catalogue'**
  String get finderButton;

  /// No description provided for @updatedLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour le'**
  String get updatedLabel;

  /// No description provided for @monthCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} mois'**
  String monthCount(int count);

  /// No description provided for @seeDetails.
  ///
  /// In fr, this message translates to:
  /// **'Voir la fiche'**
  String get seeDetails;

  /// No description provided for @anotherBikeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Une autre moto ?'**
  String get anotherBikeTitle;

  /// No description provided for @anotherBikeText.
  ///
  /// In fr, this message translates to:
  /// **'Garde toutes tes motos au même endroit.'**
  String get anotherBikeText;

  /// No description provided for @addAnotherBike.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une moto'**
  String get addAnotherBike;

  /// No description provided for @findBikeButton.
  ///
  /// In fr, this message translates to:
  /// **'Trouver une moto à acheter'**
  String get findBikeButton;

  /// No description provided for @noBikeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de moto ?'**
  String get noBikeTitle;

  /// No description provided for @noBikeText.
  ///
  /// In fr, this message translates to:
  /// **'Trouve celle à acheter'**
  String get noBikeText;

  /// No description provided for @optionsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Options'**
  String get optionsLabel;

  /// No description provided for @deleteBike.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la moto'**
  String get deleteBike;

  /// No description provided for @deleteBikeQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette moto ?'**
  String get deleteBikeQuestion;

  /// No description provided for @deleteBikeText.
  ///
  /// In fr, this message translates to:
  /// **'Elle disparaîtra de ton garage.'**
  String get deleteBikeText;

  /// No description provided for @deleteLabel.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get deleteLabel;

  /// No description provided for @deleteBikeError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de supprimer la moto.'**
  String get deleteBikeError;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @backLabel.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get backLabel;

  /// No description provided for @maintenanceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Entretiens'**
  String get maintenanceLabel;

  /// No description provided for @maintenanceEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun entretien enregistré'**
  String get maintenanceEmpty;

  /// No description provided for @bikeStepTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quelle est ta moto ?'**
  String get bikeStepTitle;

  /// No description provided for @bikeStepText.
  ///
  /// In fr, this message translates to:
  /// **'Tape la marque ou le modèle.'**
  String get bikeStepText;

  /// No description provided for @searchHint.
  ///
  /// In fr, this message translates to:
  /// **'Marque ou modèle'**
  String get searchHint;

  /// No description provided for @searchEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune moto ne correspond.'**
  String get searchEmpty;

  /// No description provided for @yearStepTitle.
  ///
  /// In fr, this message translates to:
  /// **'Elle date de quand ?'**
  String get yearStepTitle;

  /// No description provided for @yearStepText.
  ///
  /// In fr, this message translates to:
  /// **'L\'année est écrite sur ta carte grise.'**
  String get yearStepText;

  /// No description provided for @mileageStepTitle.
  ///
  /// In fr, this message translates to:
  /// **'Elle a combien de kilomètres ?'**
  String get mileageStepTitle;

  /// No description provided for @mileageStepText.
  ///
  /// In fr, this message translates to:
  /// **'Une estimation suffit, tu pourras corriger.'**
  String get mileageStepText;

  /// No description provided for @continueButton.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get continueButton;

  /// No description provided for @bikeAddedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue au garage'**
  String get bikeAddedTitle;

  /// No description provided for @seeMyBike.
  ///
  /// In fr, this message translates to:
  /// **'Voir ma moto'**
  String get seeMyBike;

  /// No description provided for @versionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quelle version ?'**
  String get versionTitle;

  /// No description provided for @fullPower.
  ///
  /// In fr, this message translates to:
  /// **'Pleine puissance'**
  String get fullPower;

  /// No description provided for @a2Version.
  ///
  /// In fr, this message translates to:
  /// **'Version A2'**
  String get a2Version;

  /// No description provided for @oilName.
  ///
  /// In fr, this message translates to:
  /// **'Huile et filtre à huile'**
  String get oilName;

  /// No description provided for @tiresName.
  ///
  /// In fr, this message translates to:
  /// **'Pneus'**
  String get tiresName;

  /// No description provided for @brakeFluidName.
  ///
  /// In fr, this message translates to:
  /// **'Liquide de frein'**
  String get brakeFluidName;

  /// No description provided for @chainName.
  ///
  /// In fr, this message translates to:
  /// **'Chaîne'**
  String get chainName;

  /// No description provided for @coolantName.
  ///
  /// In fr, this message translates to:
  /// **'Liquide de refroidissement'**
  String get coolantName;

  /// No description provided for @airFilterName.
  ///
  /// In fr, this message translates to:
  /// **'Filtre à air'**
  String get airFilterName;

  /// No description provided for @sparkPlugsName.
  ///
  /// In fr, this message translates to:
  /// **'Bougies'**
  String get sparkPlugsName;

  /// No description provided for @valvesName.
  ///
  /// In fr, this message translates to:
  /// **'Jeu aux soupapes'**
  String get valvesName;

  /// No description provided for @otherName.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get otherName;

  /// No description provided for @oilShort.
  ///
  /// In fr, this message translates to:
  /// **'Vidange'**
  String get oilShort;

  /// No description provided for @brakeFluidShort.
  ///
  /// In fr, this message translates to:
  /// **'Freins'**
  String get brakeFluidShort;

  /// No description provided for @coolantShort.
  ///
  /// In fr, this message translates to:
  /// **'Refroidissement'**
  String get coolantShort;

  /// No description provided for @valvesShort.
  ///
  /// In fr, this message translates to:
  /// **'Soupapes'**
  String get valvesShort;

  /// No description provided for @toDoTab.
  ///
  /// In fr, this message translates to:
  /// **'À faire'**
  String get toDoTab;

  /// No description provided for @upcomingTab.
  ///
  /// In fr, this message translates to:
  /// **'À prévoir'**
  String get upcomingTab;

  /// No description provided for @doneTab.
  ///
  /// In fr, this message translates to:
  /// **'Faits'**
  String get doneTab;

  /// No description provided for @soonTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt'**
  String get soonTitle;

  /// No description provided for @laterTitle.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get laterTitle;

  /// No description provided for @nothingToDo.
  ///
  /// In fr, this message translates to:
  /// **'Rien à faire pour l\'instant.'**
  String get nothingToDo;

  /// No description provided for @nothingUpcoming.
  ///
  /// In fr, this message translates to:
  /// **'Rien à prévoir.'**
  String get nothingUpcoming;

  /// No description provided for @maintenanceError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les entretiens.'**
  String get maintenanceError;

  /// No description provided for @logbookLabel.
  ///
  /// In fr, this message translates to:
  /// **'Carnet'**
  String get logbookLabel;

  /// No description provided for @addMaintenance.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un entretien'**
  String get addMaintenance;

  /// No description provided for @toDoEvery.
  ///
  /// In fr, this message translates to:
  /// **'À faire tous les {interval}.'**
  String toDoEvery(String interval);

  /// No description provided for @neverDone.
  ///
  /// In fr, this message translates to:
  /// **'Jamais noté.'**
  String get neverDone;

  /// No description provided for @lastTime.
  ///
  /// In fr, this message translates to:
  /// **'Dernière fois : {date}.'**
  String lastTime(String date);

  /// No description provided for @lateKm.
  ///
  /// In fr, this message translates to:
  /// **'{km} de dépassement'**
  String lateKm(String km);

  /// No description provided for @lateDays.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{À faire aujourd\'\'hui} =1{1 jour de retard} other{{count} jours de retard}}'**
  String lateDays(int count);

  /// No description provided for @inKm.
  ///
  /// In fr, this message translates to:
  /// **'Dans {km}'**
  String inKm(String km);

  /// No description provided for @doneButton.
  ///
  /// In fr, this message translates to:
  /// **'C\'est fait'**
  String get doneButton;

  /// No description provided for @detailsButton.
  ///
  /// In fr, this message translates to:
  /// **'Voir le détail'**
  String get detailsButton;

  /// No description provided for @kmLeft.
  ///
  /// In fr, this message translates to:
  /// **'km restants'**
  String get kmLeft;

  /// No description provided for @daysLeft.
  ///
  /// In fr, this message translates to:
  /// **'jours restants'**
  String get daysLeft;

  /// No description provided for @kmOver.
  ///
  /// In fr, this message translates to:
  /// **'km de trop'**
  String get kmOver;

  /// No description provided for @daysLate.
  ///
  /// In fr, this message translates to:
  /// **'jours de retard'**
  String get daysLate;

  /// No description provided for @toDoAt.
  ///
  /// In fr, this message translates to:
  /// **'À faire {due}'**
  String toDoAt(String due);

  /// No description provided for @atKm.
  ///
  /// In fr, this message translates to:
  /// **'à {km}'**
  String atKm(String km);

  /// No description provided for @onDate.
  ///
  /// In fr, this message translates to:
  /// **'le {date}'**
  String onDate(String date);

  /// No description provided for @lastTimeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Dernière fois'**
  String get lastTimeLabel;

  /// No description provided for @neverLabel.
  ///
  /// In fr, this message translates to:
  /// **'Jamais noté'**
  String get neverLabel;

  /// No description provided for @frequencyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Fréquence'**
  String get frequencyLabel;

  /// No description provided for @lastCostLabel.
  ///
  /// In fr, this message translates to:
  /// **'Dernier coût'**
  String get lastCostLabel;

  /// No description provided for @spentIn.
  ///
  /// In fr, this message translates to:
  /// **'dépensés en {year}'**
  String spentIn(String year);

  /// No description provided for @doneIn.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{entretien} other{entretiens}} en {year}'**
  String doneIn(int count, String year);

  /// No description provided for @whatDone.
  ///
  /// In fr, this message translates to:
  /// **'Qu\'est-ce que tu as fait ?'**
  String get whatDone;

  /// No description provided for @dateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @costLabel.
  ///
  /// In fr, this message translates to:
  /// **'Coût (facultatif)'**
  String get costLabel;

  /// No description provided for @saveButton.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get saveButton;

  /// No description provided for @saveError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'enregistrer.'**
  String get saveError;

  /// No description provided for @mileageRequired.
  ///
  /// In fr, this message translates to:
  /// **'Indique le kilométrage.'**
  String get mileageRequired;

  /// No description provided for @mileageTooHigh.
  ///
  /// In fr, this message translates to:
  /// **'Plus élevé que ton compteur.'**
  String get mileageTooHigh;

  /// No description provided for @deleteMaintenanceQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cet entretien ?'**
  String get deleteMaintenanceQuestion;

  /// No description provided for @deleteMaintenanceText.
  ///
  /// In fr, this message translates to:
  /// **'Il disparaîtra de ton carnet.'**
  String get deleteMaintenanceText;

  /// No description provided for @descriptionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Description (facultatif)'**
  String get descriptionLabel;

  /// No description provided for @otherDescriptionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Décris ce que tu as fait'**
  String get otherDescriptionLabel;

  /// No description provided for @descriptionRequired.
  ///
  /// In fr, this message translates to:
  /// **'Écris ce que tu as fait.'**
  String get descriptionRequired;

  /// No description provided for @mileageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Kilométrage'**
  String get mileageTitle;

  /// No description provided for @mileageError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger le kilométrage.'**
  String get mileageError;

  /// No description provided for @mileageEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun relevé. Mets ton kilométrage à jour pour commencer l\'historique.'**
  String get mileageEmpty;

  /// No description provided for @updatedOn.
  ///
  /// In fr, this message translates to:
  /// **'Mis à jour le {date}'**
  String updatedOn(String date);

  /// No description provided for @sixMonths.
  ///
  /// In fr, this message translates to:
  /// **'6 mois'**
  String get sixMonths;

  /// No description provided for @oneYear.
  ///
  /// In fr, this message translates to:
  /// **'1 an'**
  String get oneYear;

  /// No description provided for @allPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Tout'**
  String get allPeriod;

  /// No description provided for @kmPerMonth.
  ///
  /// In fr, this message translates to:
  /// **'Kilomètres par mois'**
  String get kmPerMonth;

  /// No description provided for @kmPerYear.
  ///
  /// In fr, this message translates to:
  /// **'Kilomètres par an'**
  String get kmPerYear;

  /// No description provided for @inYear.
  ///
  /// In fr, this message translates to:
  /// **'en {year}'**
  String inYear(String year);

  /// No description provided for @averagePerMonth.
  ///
  /// In fr, this message translates to:
  /// **'par mois en moyenne'**
  String get averagePerMonth;

  /// No description provided for @updateButton.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour'**
  String get updateButton;

  /// No description provided for @updateMileageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton compteur affiche combien ?'**
  String get updateMileageTitle;

  /// No description provided for @addedSinceLast.
  ///
  /// In fr, this message translates to:
  /// **'+{km} depuis le dernier relevé'**
  String addedSinceLast(String km);

  /// No description provided for @mileageTooLow.
  ///
  /// In fr, this message translates to:
  /// **'Moins que ton dernier relevé ({km})'**
  String mileageTooLow(String km);

  /// No description provided for @deleteReadingQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce relevé ?'**
  String get deleteReadingQuestion;

  /// No description provided for @deleteReadingText.
  ///
  /// In fr, this message translates to:
  /// **'Ta moto reprendra le kilométrage précédent.'**
  String get deleteReadingText;

  /// No description provided for @totalMileage.
  ///
  /// In fr, this message translates to:
  /// **'Kilométrage total'**
  String get totalMileage;

  /// No description provided for @scoreTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rev\'Ready Score'**
  String get scoreTitle;

  /// No description provided for @outOfHundred.
  ///
  /// In fr, this message translates to:
  /// **'sur 100'**
  String get outOfHundred;

  /// No description provided for @scoreGood.
  ///
  /// In fr, this message translates to:
  /// **'Bien suivie'**
  String get scoreGood;

  /// No description provided for @scoreMedium.
  ///
  /// In fr, this message translates to:
  /// **'À surveiller'**
  String get scoreMedium;

  /// No description provided for @scoreLow.
  ///
  /// In fr, this message translates to:
  /// **'Suivi à compléter'**
  String get scoreLow;

  /// No description provided for @historyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get historyLabel;

  /// No description provided for @winPoints.
  ///
  /// In fr, this message translates to:
  /// **'Gagne {count, plural, =1{1 point} other{{count} points}}'**
  String winPoints(int count);

  /// No description provided for @scoreWarning.
  ///
  /// In fr, this message translates to:
  /// **'Ce score dépend des infos que tu as saisies. Il ne remplace pas l\'avis d\'un mécanicien.'**
  String get scoreWarning;

  /// No description provided for @taskCounts.
  ///
  /// In fr, this message translates to:
  /// **'{toDo} à réaliser, {upcoming} à prévoir'**
  String taskCounts(int toDo, int upcoming);

  /// No description provided for @doneCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun entretien fait} =1{1 entretien fait} other{{count} entretiens faits}}'**
  String doneCount(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
