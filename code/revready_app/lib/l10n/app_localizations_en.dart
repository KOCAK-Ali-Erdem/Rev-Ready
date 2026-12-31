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
  String get catalogEmpty => 'No bikes for the moment';

  @override
  String get catalogError => 'Unable to load bikes';
}
