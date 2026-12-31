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
}
