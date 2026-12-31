import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/relief_button.dart';

// Returns true if confirmed
class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    super.key,
    required this.title,
    required this.text,
    required this.confirmLabel,
  });

  final String title;
  final String text;
  final String confirmLabel;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Dialog(
      backgroundColor: kCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kCardRadius),
        side: const BorderSide(color: kCardBorder, width: kCardBorderWidth),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(kPaddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: kScreenTitle, textAlign: TextAlign.center),
            const SizedBox(height: kPaddingS),
            Text(text, style: kBodyText, textAlign: TextAlign.center),
            const SizedBox(height: kPaddingL),
            ReliefButton(
              label: confirmLabel,
              onPressed: () => Navigator.pop(context, true),
            ),
            const SizedBox(height: kPaddingS),
            ReliefButton(
              label: texts.cancel,
              isPrimary: false,
              onPressed: () => Navigator.pop(context, false),
            ),
          ],
        ),
      ),
    );
  }
}
