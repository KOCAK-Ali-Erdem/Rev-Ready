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

  /// No description provided for @myBikeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ma moto'**
  String get myBikeTitle;

  /// No description provided for @catalogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Catalogue'**
  String get catalogTitle;

  /// No description provided for @catalogEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune moto pour le moment.'**
  String get catalogEmpty;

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

  /// No description provided for @yearLabel.
  ///
  /// In fr, this message translates to:
  /// **'Année'**
  String get yearLabel;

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

  /// No description provided for @yearInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Entre une année valide.'**
  String get yearInvalid;

  /// No description provided for @mileageInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Entre un kilométrage valide.'**
  String get mileageInvalid;

  /// No description provided for @addBikeError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ajouter la moto.'**
  String get addBikeError;

  /// No description provided for @garageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon garage'**
  String get garageTitle;

  /// No description provided for @garageEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Ton garage est vide. Ajoute ta première moto !'**
  String get garageEmpty;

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
