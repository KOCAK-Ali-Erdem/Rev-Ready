import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/maintenance_screen.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/bike_area.dart';
import 'package:revready_app/widgets/detail_row.dart';

class BikeDetailScreen extends StatelessWidget {
  const BikeDetailScreen({super.key, required this.userBike});

  final UserBike userBike;

  void _openMaintenance(BuildContext context, int tab) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) =>
            MaintenanceScreen(userBike: userBike, initialTab: tab),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final mileage = formatNumber(userBike.mileageKm, texts.localeName);

    return AppScreen(
      child: Column(
        children: [
          const BackHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const BikeArea(),
                  Text(
                    '${userBike.brand} ${userBike.model}',
                    style: kScreenTitle,
                  ),
                  const SizedBox(height: kPaddingXS),
                  Text(
                    texts.yearValue('${userBike.year}'),
                    style: kCardSubtitle,
                  ),
                  const SizedBox(height: kPaddingM),
                  DetailRow(
                    icon: Icons.shield,
                    title: texts.scoreLabel.replaceAll('\n', ' '),
                    text: texts.scoreMissing,
                  ),
                  const SizedBox(height: kPaddingS),
                  DetailRow(
                    icon: Icons.build,
                    title: texts.maintenanceLabel,
                    text: texts.maintenanceHint,
                    onTap: () => _openMaintenance(context, kToDoTab),
                  ),
                  const SizedBox(height: kPaddingS),
                  DetailRow(
                    icon: Icons.speed,
                    title: texts.mileageLabel,
                    text: '$mileage km',
                  ),
                  const SizedBox(height: kPaddingS),
                  DetailRow(
                    icon: Icons.description,
                    title: texts.logbookLabel,
                    text: texts.logbookHint,
                    onTap: () => _openMaintenance(context, kDoneTab),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
