import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/step_title.dart';

class PowerStep extends StatelessWidget {
  const PowerStep({
    super.key,
    required this.range,
    required this.maxPower,
    required this.onChanged,
  });

  final RangeValues range; // the lowest and highest power, in kW
  final int maxPower;
  final ValueChanged<RangeValues> onChanged;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final min = range.start.round();
    final max = range.end.round();

    return ListView(
      children: [
        StepTitle(title: texts.powerTitle, text: texts.powerText),
        const SizedBox(height: kPaddingL),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(formatPowerRange(min, max), style: kYearSelected),
        ),
        Text(
          texts.horsepowerRange(toHorsepower(min), toHorsepower(max)),
          style: kCardSubtitle,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: kPaddingL),
        SliderTheme(
          data: const SliderThemeData(
            trackHeight: kProgressHeight,
            activeTrackColor: kPrimary,
            inactiveTrackColor: kCardBorder,
            thumbColor: kAccent,
          ),
          child: RangeSlider(
            values: range,
            max: maxPower.toDouble(),
            onChanged: onChanged,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(formatPower(0), style: kTileHint),
            Text(formatPower(maxPower), style: kTileHint),
          ],
        ),
      ],
    );
  }
}
