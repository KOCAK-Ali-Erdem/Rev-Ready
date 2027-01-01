import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

// The lines 0, half and top, behind a chart
class ChartGrid extends StatelessWidget {
  const ChartGrid({super.key, required this.top, required this.child});

  final int top;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return SizedBox(
      height: kChartHeight,
      child: Stack(
        children: [
          for (final value in [0, top ~/ 2, top])
            _buildLine(value / top, formatNumber(value, texts.localeName)),
          Padding(
            padding: const EdgeInsets.only(left: kAxisWidth),
            child: child,
          ),
        ],
      ),
    );
  }

  // ratio goes from 0 (bottom) to 1 (top)
  Widget _buildLine(double ratio, String label) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: kBarLabelHeight / 2 + ratio * kBarMaxHeight,
      height: kBarLabelHeight,
      child: Row(
        children: [
          SizedBox(
            width: kAxisWidth,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(label, style: kTileHint),
            ),
          ),
          const Expanded(child: Divider(color: kCardBorder)),
        ],
      ),
    );
  }
}
