import 'package:dto/dto.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/mileage_stats.dart';
import 'package:revready_app/screens/mileage_screen.dart';
import 'package:revready_app/services/mileage_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';

class MileageTile extends StatefulWidget {
  const MileageTile({super.key, required this.userBike});

  final UserBike userBike;

  @override
  State<MileageTile> createState() => _MileageTileState();
}

class _MileageTileState extends State<MileageTile> {
  late final Stream<List<MileageReading>> _readingsStream;

  @override
  void initState() {
    super.initState();
    _readingsStream = MileageService(widget.userBike.id).readings;
  }

  void _openMileage() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => MileageScreen(userBike: widget.userBike),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<MileageReading>>(
      stream: _readingsStream,
      builder: (context, snapshot) {
        return _buildTile(monthStreak(snapshot.data ?? []));
      },
    );
  }

  Widget _buildTile(int streak) {
    final texts = AppLocalizations.of(context)!;
    final userBike = widget.userBike;
    final updatedAt = userBike.mileageUpdatedAt;
    final date = updatedAt == null
        ? '–'
        : DateFormat.yMd(texts.localeName).format(updatedAt);

    return AppCard(
      height: kTileHeight,
      onTap: _openMileage,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(texts.updatedLabel, style: kSmallHint),
                    Text(date, style: kTileHint),
                  ],
                ),
                const SizedBox(width: kPaddingM),
                Icon(
                  Icons.local_fire_department,
                  color: streak > 0 ? kWarning : kTextLight,
                ),
                const SizedBox(width: kPaddingXS),
                Text(texts.monthCount(streak), style: kTileTitle),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        formatNumber(userBike.mileageKm, texts.localeName),
                        style: kBigNumber,
                      ),
                      const SizedBox(width: kPaddingS),
                      const Text('km', style: kTileUnit),
                    ],
                  ),
                ),
              ),
              const Icon(Icons.sync, color: kTextLight, size: kSmallIconSize),
            ],
          ),
        ],
      ),
    );
  }
}
