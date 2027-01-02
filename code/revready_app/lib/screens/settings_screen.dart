import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/language_screen.dart';
import 'package:revready_app/services/auth_service.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/flag_icon.dart';
import 'package:revready_app/widgets/relief_button.dart';
import 'package:revready_app/widgets/settings_row.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _openLanguages(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => const LanguageScreen()),
    );
  }

  void _signOut(BuildContext context) {
    Navigator.pop(context);
    AuthService().signOut();
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return AppScreen(
      child: Column(
        children: [
          BackHeader(title: texts.settingsTitle),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(kPaddingL),
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: kPaddingM,
                    bottom: kPaddingS,
                  ),
                  child: Text(texts.preferencesLabel, style: kCardSubtitle),
                ),
                SettingsRow(
                  label: texts.languageLabel,
                  value: texts.languageName,
                  icon: FlagIcon(
                    languageCode: texts.localeName,
                    size: kFlagSize,
                  ),
                  onTap: () => _openLanguages(context),
                ),
                const SizedBox(height: kPaddingL),
                ReliefButton(
                  label: texts.logout,
                  isPrimary: false,
                  onPressed: () => _signOut(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
