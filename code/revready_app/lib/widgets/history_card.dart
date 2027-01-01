import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/round_icon.dart';

class HistoryCard extends StatelessWidget {
  const HistoryCard({
    super.key,
    required this.maintenance,
    required this.onTap,
  });

  final Maintenance maintenance;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final cost = maintenance.costEur;
    final description = maintenance.description;
    final isOther = maintenance.type == MaintenanceType.other;
    final date = formatDate(maintenance.date, texts);
    final mileage = formatKm(maintenance.mileageKm, texts);

    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          RoundIcon(icon: maintenanceIcon(maintenance.type), color: kSuccess),
          const SizedBox(width: kPaddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(maintenanceTitle(maintenance, texts), style: kCardTitle),
                Text('$date, $mileage', style: kTileHint),
                if (description != null && !isOther)
                  Text(description, style: kTileLabel),
              ],
            ),
          ),
          if (cost != null)
            Text(
              '${formatNumber(cost, texts.localeName)} €',
              style: kTileTitle,
            ),
        ],
      ),
    );
  }
}
