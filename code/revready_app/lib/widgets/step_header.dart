import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

// Progress bar of a multi-step screen
class StepHeader extends StatelessWidget {
  const StepHeader({
    super.key,
    required this.step,
    required this.stepCount,
    required this.onBack,
  });

  final int step; // starts at 0
  final int stepCount;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Container(
      height: kHeaderHeight,
      padding: const EdgeInsets.only(left: kPaddingM, right: kPaddingL),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              step == 0 ? Icons.close : Icons.arrow_back,
              color: kText,
            ),
            tooltip: texts.backLabel,
            onPressed: onBack,
          ),
          const SizedBox(width: kPaddingM),
          for (int i = 0; i < stepCount; i++)
            Expanded(
              child: Container(
                height: kProgressHeight,
                margin: const EdgeInsets.only(right: kPaddingS),
                transform: Matrix4.skewX(kProgressSkew),
                color: i <= step ? kPrimary : kCardBorder,
              ),
            ),
          const SizedBox(width: kPaddingS),
          Text('${step + 1}/$stepCount', style: kCardSubtitle),
        ],
      ),
    );
  }
}
