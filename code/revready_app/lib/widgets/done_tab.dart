import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/widgets/empty_text.dart';
import 'package:revready_app/widgets/history_card.dart';
import 'package:revready_app/widgets/stat_card.dart';

class DoneTab extends StatelessWidget {
  const DoneTab({
    super.key,
    required this.maintenances,
    required this.onSelected,
  });

  final List<Maintenance> maintenances;
  final ValueChanged<Maintenance> onSelected;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final year = DateTime.now().year;
    final thisYear = maintenances
        .where((maintenance) => maintenance.date.year == year)
        .toList();

    int spent = 0;
    for (final maintenance in maintenances) {
      spent += maintenance.costEur ?? 0;
    }

    if (maintenances.isEmpty) {
      return EmptyText(text: texts.maintenanceEmpty);
    }

    return ListView(
      padding: const EdgeInsets.all(kPaddingL),
      children: [
        Row(
          children: [
            Expanded(
              child: StatCard(
                value: '${formatNumber(spent, texts.localeName)} €',
                label: texts.spentIn('$year'),
              ),
            ),
            const SizedBox(width: kPaddingS),
            Expanded(
              child: StatCard(
                value: '${thisYear.length}',
                label: texts.doneIn(thisYear.length, '$year'),
              ),
            ),
          ],
        ),
        for (final maintenance in maintenances) ...[
          const SizedBox(height: kPaddingS),
          HistoryCard(
            maintenance: maintenance,
            onTap: () => onSelected(maintenance),
          ),
        ],
      ],
    );
  }
}
