import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/compare_row.dart';

class CompareCard extends StatelessWidget {
  const CompareCard({super.key, required this.left, required this.right});

  final Bike left;
  final Bike right;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Column(
      children: [
        AppCard(
          child: Column(
            children: [
              CompareRow(
                label: texts.newPriceLabel,
                left: left.priceEur,
                right: right.priceEur,
                format: (value) => formatEuros(value, texts),
              ),
              CompareRow(
                label: texts.usedPriceLabel,
                left: left.usedPriceEur,
                right: right.usedPriceEur,
                format: (value) => '~${formatEuros(value, texts)}',
              ),
              CompareRow(
                label: texts.seatLabel,
                left: left.seatHeightMm,
                right: right.seatHeightMm,
                format: (value) => '$value mm',
              ),
              CompareRow(
                label: texts.weightLabel,
                left: left.weightKg,
                right: right.weightKg,
                format: (value) => '$value kg',
              ),
              CompareRow(
                label: texts.powerLabel,
                left: left.powerKw,
                right: right.powerKw,
                format: formatPower,
                isLowBest: false,
              ),
              CompareRow(
                label: texts.engineLabel,
                left: left.engineCc,
                right: right.engineCc,
                format: (value) => '$value cm³',
                isLowBest: false,
              ),
            ],
          ),
        ),
        const SizedBox(height: kPaddingS),
        Text(texts.compareHint, style: kTileHint, textAlign: TextAlign.center),
      ],
    );
  }
}
