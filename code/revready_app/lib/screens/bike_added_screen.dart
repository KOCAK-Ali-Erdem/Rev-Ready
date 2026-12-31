import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/bike_area.dart';
import 'package:revready_app/widgets/relief_button.dart';

class BikeAddedScreen extends StatelessWidget {
  const BikeAddedScreen({
    super.key,
    required this.name,
    required this.year,
    required this.mileageKm,
  });

  final String name;
  final int year;
  final int mileageKm;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final mileage = formatNumber(mileageKm, texts.localeName);

    return AppScreen(
      child: Padding(
        padding: const EdgeInsets.all(kPaddingL),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const BikeArea(),
                    const SizedBox(height: kPaddingM),
                    Text(
                      texts.bikeAddedTitle,
                      style: kScreenTitle,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: kPaddingS),
                    Text(
                      '$name, $year, $mileage km',
                      style: kBodyText,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            ReliefButton(
              label: texts.seeMyBike,
              hasArrow: true,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
