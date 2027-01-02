import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_match.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/match_ring.dart';
import 'package:revready_app/widgets/pill.dart';
import 'package:revready_app/widgets/price_text.dart';
import 'package:revready_app/widgets/style_image.dart';

class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.match,
    required this.isBest,
    required this.onTap,
  });

  final BikeMatch match;
  final bool isBest;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final bike = match.bike;

    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isBest) ...[
            Pill(text: texts.bestChoice, color: kPrimary),
            Center(
              child: StyleImage(type: bike.type, width: kMatchImageWidth),
            ),
            const SizedBox(height: kPaddingM),
          ],
          Row(
            children: [
              if (!isBest) ...[
                StyleImage(type: bike.type, width: kBikeThumbnailWidth),
                const SizedBox(width: kPaddingM),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${bike.brand} ${bike.model}', style: kCardTitle),
                    const SizedBox(height: kPaddingXS),
                    Text(matchSpecs(match), style: kTileHint),
                    const SizedBox(height: kPaddingXS),
                    PriceText(match: match),
                  ],
                ),
              ),
              const SizedBox(width: kPaddingS),
              MatchRing(score: match.score),
            ],
          ),
        ],
      ),
    );
  }
}
