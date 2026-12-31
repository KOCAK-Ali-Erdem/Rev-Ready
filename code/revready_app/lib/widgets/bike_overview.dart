import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/bike_detail_screen.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/bike_area.dart';
import 'package:revready_app/widgets/bike_menu.dart';
import 'package:revready_app/widgets/mileage_tile.dart';
import 'package:revready_app/widgets/number_tile.dart';
import 'package:revready_app/widgets/relief_button.dart';
import 'package:revready_app/widgets/score_tile.dart';

class BikeOverview extends StatelessWidget {
  const BikeOverview({super.key, required this.userBike});

  final UserBike userBike;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const BikeArea(),
          Row(
            children: [
              const SizedBox(width: kPaddingM),
              Expanded(
                child: Text(
                  '${userBike.brand} ${userBike.model}',
                  style: kScreenTitle,
                ),
              ),
              BikeMenu(userBike: userBike),
            ],
          ),
          const SizedBox(height: kPaddingM),
          Row(
            children: [
              const Expanded(flex: 2, child: ScoreTile()),
              const SizedBox(width: kPaddingS),
              Expanded(
                child: NumberTile(
                  number: 0,
                  label: texts.toDoLabel,
                  dotColor: kSuccess,
                ),
              ),
            ],
          ),
          const SizedBox(height: kPaddingXS),
          Row(
            children: [
              Expanded(
                child: NumberTile(
                  number: 0,
                  label: texts.upcomingLabel,
                  dotColor: kSuccess,
                ),
              ),
              const SizedBox(width: kPaddingS),
              Expanded(flex: 2, child: MileageTile(userBike: userBike)),
            ],
          ),
          const SizedBox(height: kPaddingXS),
          ReliefButton(
            label: texts.seeDetails,
            hasArrow: true,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => BikeDetailScreen(userBike: userBike),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
