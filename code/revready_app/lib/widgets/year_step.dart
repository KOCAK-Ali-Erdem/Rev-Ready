import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/segmented_choice.dart';
import 'package:revready_app/widgets/step_title.dart';

const int kMinBikeYear = 1950;

class YearStep extends StatefulWidget {
  const YearStep({
    super.key,
    required this.year,
    required this.onChanged,
    required this.hasA2Version,
    required this.isA2Version,
    required this.onVersionChanged,
  });

  final int year;
  final ValueChanged<int> onChanged;
  final bool hasA2Version;
  final bool isA2Version;
  final ValueChanged<bool> onVersionChanged;

  @override
  State<YearStep> createState() => _YearStepState();
}

class _YearStepState extends State<YearStep> {
  late final FixedExtentScrollController _controller;

  @override
  void initState() {
    super.initState();
    _controller = FixedExtentScrollController(
      initialItem: widget.year - kMinBikeYear,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Smaller and darker when far from the selected year
  TextStyle _styleOf(int year) {
    final distance = (year - widget.year).abs();
    if (distance == 0) return kYearSelected;
    if (distance == 1) return kYearNear;
    return kYearFar;
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final yearCount = DateTime.now().year - kMinBikeYear + 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StepTitle(title: texts.yearStepTitle, text: texts.yearStepText),
        Flexible(
          child: SizedBox(
            height: kYearWheelHeight,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const AppCard(
                  height: kYearCardHeight,
                  isSelected: true,
                  child: SizedBox.expand(),
                ),
                ListWheelScrollView(
                  controller: _controller,
                  itemExtent: kYearItemHeight,
                  diameterRatio: kFlatWheel,
                  physics: const FixedExtentScrollPhysics(),
                  onSelectedItemChanged: (index) {
                    widget.onChanged(kMinBikeYear + index);
                  },
                  children: [
                    for (int i = 0; i < yearCount; i++)
                      Center(
                        child: Text(
                          '${kMinBikeYear + i}',
                          style: _styleOf(kMinBikeYear + i),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (widget.hasA2Version) ...[
          Padding(
            padding: const EdgeInsets.all(kPaddingM),
            child: Text(texts.versionTitle, style: kCardTitle),
          ),
          SegmentedChoice(
            labels: [texts.fullPower, texts.a2Version],
            selectedIndex: widget.isA2Version ? 1 : 0,
            onSelected: (index) => widget.onVersionChanged(index == 1),
          ),
        ],
      ],
    );
  }
}
