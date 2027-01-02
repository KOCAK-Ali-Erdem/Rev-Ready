import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_match.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/bike_header.dart';
import 'package:revready_app/widgets/favorite_toggle.dart';
import 'package:revready_app/widgets/favorites_button.dart';
import 'package:revready_app/widgets/reason_row.dart';

class MatchScreen extends StatelessWidget {
  const MatchScreen({super.key, required this.match});

  final BikeMatch match;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final bike = match.bike;

    return AppScreen(
      child: Column(
        children: [
          BackHeader(
            action: FavoritesButton(
              onRestart: () => Navigator.pop(context, true),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
              children: [
                BikeHeader(
                  bike: bike,
                  score: match.score,
                  newPrice: match.newPrice,
                  usedPrice: match.usedPrice,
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
          Padding(
            padding: const EdgeInsets.all(kPaddingL),
            child: FavoriteToggle(bike: bike, score: match.score),
          ),
        ],
      ),
    );
  }
}
