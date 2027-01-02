import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_match.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/match_ring.dart';
import 'package:revready_app/widgets/reason_row.dart';
import 'package:revready_app/widgets/style_image.dart';

class MatchScreen extends StatelessWidget {
  const MatchScreen({super.key, required this.match});

  final BikeMatch match;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final bike = match.bike;
    final price = match.newPrice;
    final usedPrice = match.usedPrice;

    return AppScreen(
      child: Column(
        children: [
          const BackHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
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
                              MatchRing(score: match.score, size: kScoreSize),
                              const SizedBox(width: kPaddingM),
                              Expanded(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    texts.matchLabel,
                                    style: kCardTitle,
                                  ),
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
                                if (price != null) ...[
                                  Text(
                                    formatEuros(price, texts),
                                    style: kCardTitle,
                                  ),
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
                const SizedBox(height: kPaddingS),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(texts.whyTitle, style: kCardTitle),
                      const SizedBox(height: kPaddingS),
                      ReasonRow(
                        title: texts.licenceLabel,
                        text: licenceReason(match, texts),
                        isGood: true,
                      ),
                      ReasonRow(
                        title: texts.powerLabel,
                        text: powerReason(match, texts),
                        isGood: match.isPowerOk,
                      ),
                      ReasonRow(
                        title: texts.styleLabel,
                        text: styleReason(match, texts),
                        isGood: match.hasStyle,
                      ),
                      ReasonRow(
                        title: texts.budgetLabel,
                        text: budgetReason(match, texts),
                        isGood: match.isInBudget,
                      ),
                      ReasonRow(
                        title: texts.seatLabel,
                        text: seatReason(match, texts),
                        isGood: match.isSeatOk,
                      ),
                      ReasonRow(
                        title: texts.weightLabel,
                        text: weightReason(match, texts),
                        isGood: match.isWeightOk,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: kPaddingL),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
