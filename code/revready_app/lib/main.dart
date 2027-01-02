import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/auth_gate.dart';
import 'package:revready_app/services/language_service.dart';
import 'package:revready_app/styles/theme.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize();
  await LanguageService.load();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuilds the app when the language changes
    return ValueListenableBuilder<Locale?>(
      valueListenable: LanguageService.locale,
      builder: (context, locale, child) => MaterialApp(
        title: "Rev'Ready",
        theme: kAppTheme,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const AuthGate(),
      ),
    );
  }
}
