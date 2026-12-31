import 'package:intl/intl.dart';

// 12 500 in French, 12,500 in English
String formatNumber(num value, String language) {
  final text = NumberFormat.decimalPattern(language).format(value);
  // The font has no thin space
  return text.replaceAll('\u202F', '\u00A0');
}
