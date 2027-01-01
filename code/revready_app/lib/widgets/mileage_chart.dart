import 'package:dto/dto.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/mileage_stats.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/widgets/bar_chart.dart';
import 'package:revready_app/widgets/segmented_choice.dart';

const int kHalfYear = 6;
const int kFullYear = 12;

class MileageChart extends StatefulWidget {
  const MileageChart({super.key, required this.readings});

  final List<MileageReading> readings;

  @override
  State<MileageChart> createState() => _MileageChartState();
}

class _MileageChartState extends State<MileageChart> {
  int _period = 1; // 6 months, 1 year, all

  Widget _buildMonths(int count) {
    final texts = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final months = [
      for (int i = count - 1; i >= 0; i--) DateTime(now.year, now.month - i),
    ];

    return BarChart(
      title: texts.kmPerMonth,
      values: [for (final month in months) kmInMonth(widget.readings, month)],
      // First letter of the month
      labels: [
        for (final month in months)
          DateFormat('MMMMM', texts.localeName).format(month),
      ],
    );
  }

  Widget _buildYears() {
    final texts = AppLocalizations.of(context)!;
    final firstYear = widget.readings.last.date.year;
    final years = [
      for (int year = firstYear; year <= DateTime.now().year; year++) year,
    ];

    return BarChart(
      title: texts.kmPerYear,
      values: [for (final year in years) kmInYear(widget.readings, year)],
      labels: [for (final year in years) '$year'],
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Column(
      children: [
        SegmentedChoice(
          labels: [texts.sixMonths, texts.oneYear, texts.allPeriod],
          selectedIndex: _period,
          onSelected: (index) => setState(() => _period = index),
        ),
        const SizedBox(height: kPaddingM),
        switch (_period) {
          0 => _buildMonths(kHalfYear),
          1 => _buildMonths(kFullYear),
          _ => _buildYears(),
        },
      ],
    );
  }
}
