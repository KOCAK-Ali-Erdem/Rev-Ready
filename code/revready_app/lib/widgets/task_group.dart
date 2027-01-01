import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/maintenance_task.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/round_icon.dart';

// A title and a card with several tasks
class TaskGroup extends StatelessWidget {
  const TaskGroup({
    super.key,
    required this.title,
    required this.tasks,
    required this.onSelected,
    this.color,
  });

  final String title;
  final List<MaintenanceTask> tasks;
  final ValueChanged<MaintenanceTask> onSelected;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(kPaddingM),
          child: Text(title, style: kCardTitle),
        ),
        AppCard(
          padding: const EdgeInsets.symmetric(vertical: kPaddingS),
          // ListTile needs a Material parent
          child: Material(
            type: MaterialType.transparency,
            child: Column(
              children: [
                for (final task in tasks)
                  ListTile(
                    onTap: () => onSelected(task),
                    leading: RoundIcon(
                      icon: maintenanceIcon(task.type),
                      color: color,
                    ),
                    title: Text(
                      maintenanceName(task.type, texts),
                      style: kCardTitle,
                    ),
                    subtitle: Text(
                      remainingText(task, texts),
                      style: kCardSubtitle,
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: kTextLight,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
