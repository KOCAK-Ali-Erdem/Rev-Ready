import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/screens/maintenance_screen.dart';
import 'package:revready_app/screens/mileage_screen.dart';
import 'package:revready_app/services/garage_service.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/bike_area.dart';
import 'package:revready_app/widgets/detail_row.dart';

class BikeDetailScreen extends StatefulWidget {
  const BikeDetailScreen({super.key, required this.userBike});

  final UserBike userBike;

  @override
  State<BikeDetailScreen> createState() => _BikeDetailScreenState();
}

class _BikeDetailScreenState extends State<BikeDetailScreen> {
  late final Stream<UserBike?> _userBikeStream;

  @override
  void initState() {
    super.initState();
    _userBikeStream = GarageService().watchBike(widget.userBike.id);
  }

  void _open(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<UserBike?>(
      stream: _userBikeStream,
      builder: (context, snapshot) {
        // The given bike is used while loading
        return _buildPage(snapshot.data ?? widget.userBike);
      },
    );
  }

  Widget _buildPage(UserBike userBike) {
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
                    onTap: () => _open(MaintenanceScreen(userBike: userBike)),
                  ),
                  const SizedBox(height: kPaddingS),
                  DetailRow(
                    icon: Icons.speed,
                    title: texts.mileageTitle,
                    text: '$mileage km',
                    onTap: () => _open(MileageScreen(userBike: userBike)),
                  ),
                  const SizedBox(height: kPaddingS),
                  DetailRow(
                    icon: Icons.description,
                    title: texts.logbookLabel,
                    text: texts.logbookHint,
                    onTap: () => _open(
                      MaintenanceScreen(
                        userBike: userBike,
                        initialTab: kDoneTab,
                      ),
                    ),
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
