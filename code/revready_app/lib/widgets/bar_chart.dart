import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/mileage_stats.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/chart_grid.dart';
import 'package:revready_app/widgets/pill.dart';

class BarChart extends StatelessWidget {
  const BarChart({
    super.key,
    required this.title,
    required this.values,
    required this.labels,
  });

  final String title;
  final List<int> values;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final highest = values.reduce(max);
    final top = roundUp(highest);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: kTileUnit),
          const SizedBox(height: kPaddingM),
          ChartGrid(
            top: top,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (int i = 0; i < values.length; i++)
                  Expanded(
                    child: _buildBar(
                      i,
                      top,
                      formatKm(values[i], texts),
                      isHighest: highest > 0 && values[i] == highest,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBar(int index, int top, String km, {required bool isHighest}) {
    final label = labels[index];
    final last = values.length - 1;
    // From -1 (first bar) to 1 (last bar), to keep the bubble in the card
    final side = last == 0 ? 0.0 : index / last * 2 - 1;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (isHighest)
          SizedBox(
            height: kBubbleHeight,
            // The bubble is wider than the bar
            child: OverflowBox(
              maxWidth: kBubbleWidth,
              alignment: Alignment(side, 0),
              child: Pill(text: km, color: kNavBarSelected),
            ),
          ),
        Container(
          height: values[index] / top * kBarMaxHeight,
          width: kBarWidth,
          margin: const EdgeInsets.symmetric(horizontal: kBarMargin),
          decoration: BoxDecoration(
            color: isHighest ? kAccent : kSelectedBorder,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(kPaddingXS),
            ),
          ),
        ),
        SizedBox(
          height: kBarLabelHeight,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(label, style: isHighest ? kTileLabel : kTileHint),
          ),
        ),
      ],
    );
  }
}
