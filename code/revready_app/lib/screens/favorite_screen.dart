import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_match.dart';
import 'package:revready_app/models/finder_answers.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/bike_header.dart';
import 'package:revready_app/widgets/favorite_toggle.dart';
import 'package:revready_app/widgets/info_row.dart';

// The details of one favorite
class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key, required this.bike, required this.score});

  final Bike bike;
  final int score;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final licences = Licence.values.where((item) => canRide(bike, item));
    final power = bike.powerKw.round();

    return AppScreen(
      child: Column(
        children: [
          const BackHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
              children: [
                BikeHeader(
                  bike: bike,
                  score: score,
                  newPrice: bike.priceEur,
                  usedPrice: bike.usedPriceEur,
                ),
                const SizedBox(height: kPaddingS),
                AppCard(
                  child: Column(
                    children: [
                      InfoRow(
                        label: texts.licenceLabel,
                        value: licences.map(licenceBadge).join(', '),
                      ),
                      InfoRow(
                        label: texts.powerLabel,
                        value: formatPower(power),
                      ),
                      InfoRow(
                        label: texts.seatLabel,
                        value: '${bike.seatHeightMm} mm',
                      ),
                      InfoRow(
                        label: texts.weightLabel,
                        value: '${bike.weightKg.round()} kg',
                      ),
                      InfoRow(
                        label: texts.engineLabel,
                        value: '${bike.engineCc} cm³',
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
            child: FavoriteToggle(bike: bike, score: score),
          ),
        ],
      ),
    );
  }
}
