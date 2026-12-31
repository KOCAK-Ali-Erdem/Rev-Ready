import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/number_pad.dart';

class MileageStep extends StatelessWidget {
  const MileageStep({
    super.key,
    required this.mileage,
    required this.onChanged,
  });

  final int mileage;
  final ValueChanged<int> onChanged;

  void _addDigit(String digit) {
    final text = '$mileage$digit';
    if (text.length <= kMaxMileageDigits) {
      onChanged(int.parse(text));
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Column(
      children: [
        Expanded(
          // Shrinks on small screens
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: kMileageWidth,
              child: Column(
                children: [
                  const SizedBox(height: kPaddingM),
                  Text(
                    texts.mileageStepTitle,
                    style: kScreenTitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: kPaddingM),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          formatNumber(mileage, texts.localeName),
                          style: kHugeNumber,
                        ),
                        const SizedBox(width: kPaddingS),
                        const Text('km', style: kHugeUnit),
                      ],
                    ),
                  ),
                  Text(
                    texts.mileageStepText,
                    style: kCardSubtitle,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
        NumberPad(
          onDigit: _addDigit,
          // 33217 ~/ 10 = 3321
          onDelete: () => onChanged(mileage ~/ 10),
        ),
      ],
    );
  }
}
