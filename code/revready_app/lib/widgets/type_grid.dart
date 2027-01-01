import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';

const int kTypeColumns = 3;

class TypeGrid extends StatelessWidget {
  const TypeGrid({super.key, required this.selected, required this.onSelected});

  final MaintenanceType selected;
  final ValueChanged<MaintenanceType> onSelected;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return GridView.count(
      crossAxisCount: kTypeColumns,
      mainAxisSpacing: kPaddingS,
      crossAxisSpacing: kPaddingS,
      // The whole page scrolls, not the grid
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        for (final type in MaintenanceType.values)
          AppCard(
            isSelected: type == selected,
            padding: const EdgeInsets.all(kPaddingS),
            onTap: () => onSelected(type),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Shrinks on small screens
                Flexible(
                  child: FittedBox(
                    child: Icon(
                      maintenanceIcon(type),
                      color: type == selected ? kAccent : kText,
                      size: kTypeIconSize,
                    ),
                  ),
                ),
                const SizedBox(height: kPaddingS),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    maintenanceShortName(type, texts),
                    style: kCardTitle,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
