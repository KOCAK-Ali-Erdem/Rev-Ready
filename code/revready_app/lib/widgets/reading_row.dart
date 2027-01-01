import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class ReadingRow extends StatelessWidget {
  const ReadingRow({super.key, required this.reading, this.onDelete});

  final MileageReading reading;
  final VoidCallback? onDelete; // null if it can't be deleted

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return SizedBox(
      height: kMinInteractiveDimension,
      child: Row(
        children: [
          Text(formatKm(reading.mileageKm, texts), style: kTileUnit),
          const SizedBox(width: kPaddingS),
          Expanded(
            child: Text(
              formatDate(reading.date, texts),
              style: kTileHint,
              textAlign: TextAlign.end,
            ),
          ),
          if (onDelete != null)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: kTextLight),
              tooltip: texts.deleteLabel,
              onPressed: onDelete,
            ),
        ],
      ),
    );
  }
}
