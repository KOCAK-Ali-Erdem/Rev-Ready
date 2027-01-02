import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String kLanguageKey = 'language';

class LanguageService {
  // null = language of the phone
  static final ValueNotifier<Locale?> locale = ValueNotifier(null);

  static final SharedPreferencesAsync _preferences = SharedPreferencesAsync();

  // Called when the app starts
  static Future<void> load() async {
    final code = await _preferences.getString(kLanguageKey);
    if (code != null) locale.value = Locale(code);
  }

  static Future<void> change(Locale newLocale) async {
    locale.value = newLocale;
    await _preferences.setString(kLanguageKey, newLocale.languageCode);
  }
}
