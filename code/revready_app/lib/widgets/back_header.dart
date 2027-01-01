import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class BackHeader extends StatelessWidget {
  const BackHeader({super.key, this.title = '', this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(kPaddingS),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: kText, size: kIconSize),
            tooltip: texts.backLabel,
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(title, style: kCardTitle, textAlign: TextAlign.center),
          ),
          // Keeps the title centered
          SizedBox(width: kMinInteractiveDimension, child: action),
        ],
      ),
    );
  }
}
