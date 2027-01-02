import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/language_service.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/choice_card.dart';
import 'package:revready_app/widgets/flag_icon.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return AppScreen(
      child: Column(
        children: [
          BackHeader(title: texts.languageLabel),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(kPaddingL),
              children: [
                // One card for each .arb file
                for (final locale in AppLocalizations.supportedLocales) ...[
                  ChoiceCard(
                    badge: FlagIcon(
                      languageCode: locale.languageCode,
                      size: kBadgeSize,
                    ),
                    title: lookupAppLocalizations(locale).languageName,
                    isSelected: locale.languageCode == texts.localeName,
                    onTap: () => LanguageService.change(locale),
                  ),
                  const SizedBox(height: kPaddingS),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
