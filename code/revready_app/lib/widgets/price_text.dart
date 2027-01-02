import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_match.dart';
import 'package:revready_app/styles/finder_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

// The prices for the chosen condition, on two lines if there is no room
class PriceText extends StatelessWidget {
  const PriceText({super.key, required this.match});

  final BikeMatch match;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final price = match.newPrice;
    final usedPrice = match.usedPrice;

    return Wrap(
      spacing: kPaddingM,
      children: [
        if (price != null)
          Text(
            texts.newPriceValue(formatEuros(price, texts)),
            style: kTileUnit,
          ),
        if (usedPrice != null)
          Text(
            texts.usedPriceValue(formatEuros(usedPrice, texts)),
            style: kTileUnit,
          ),
      ],
    );
  }
}
