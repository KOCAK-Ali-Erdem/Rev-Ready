import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/match_ring.dart';
import 'package:revready_app/widgets/style_image.dart';

// The image, name, score and prices of a bike
class BikeHeader extends StatelessWidget {
  const BikeHeader({
    super.key,
    required this.bike,
    required this.score,
    required this.newPrice,
    required this.usedPrice,
  });

  final Bike bike;
  final int score;
  final int? newPrice; // null if hidden or unknown
  final int? usedPrice;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final newPrice = this.newPrice;
    final usedPrice = this.usedPrice;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: StyleImage(type: bike.type, width: kBikeImageWidth),
        ),
        const SizedBox(height: kPaddingL),
        Text('${bike.brand} ${bike.model}', style: kScreenTitle),
        const SizedBox(height: kPaddingXS),
        Text(bikeTypeText(bike, texts), style: kCardSubtitle),
        const SizedBox(height: kPaddingM),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 2,
                child: AppCard(
                  child: Row(
                    children: [
                      MatchRing(score: score, size: kScoreSize),
                      const SizedBox(width: kPaddingM),
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(texts.matchLabel, style: kCardTitle),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: kPaddingS),
              Expanded(
                child: AppCard(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      children: [
                        if (newPrice != null) ...[
                          Text(formatEuros(newPrice, texts), style: kCardTitle),
                          Text(texts.newPrice, style: kTileHint),
                        ],
                        if (usedPrice != null) ...[
                          const SizedBox(height: kPaddingXS),
                          Text(
                            '~${formatEuros(usedPrice, texts)}',
                            style: kCardTitle,
                          ),
                          Text(texts.usedPrice, style: kTileHint),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
