import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/logo_header.dart';
import 'package:revready_app/widgets/relief_button.dart';

class EmptyGarage extends StatelessWidget {
  const EmptyGarage({
    super.key,
    required this.onAddBike,
    required this.onFindBike,
  });

  final VoidCallback onAddBike;
  final VoidCallback onFindBike;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Column(
      children: [
        const LogoHeader(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(kPaddingL),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/garage_empty.png',
                  height: kGarageImageHeight,
                ),
                const SizedBox(height: kPaddingXL),
                Text(
                  texts.garageEmptyTitle,
                  style: kScreenTitle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: kPaddingS),
                Text(
                  texts.garageEmptyText,
                  style: kBodyText,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
          child: Column(
            children: [
              ReliefButton(
                label: texts.addBikeTitle,
                hasArrow: true,
                radius: kBigRadius,
                onPressed: onAddBike,
              ),
              const SizedBox(height: kPaddingS),
              AppCard(
                radius: kBigRadius,
                onTap: onFindBike,
                child: Row(
                  children: [
                    const SizedBox(width: kPaddingS),
                    Image.asset(
                      'assets/images/bike.png',
                      width: kBikeThumbnailWidth,
                    ),
                    const SizedBox(width: kPaddingM),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(texts.noBikeTitle, style: kCardTitle),
                          const SizedBox(height: kPaddingXS),
                          Text(texts.noBikeText, style: kCardSubtitle),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: kTextLight),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
