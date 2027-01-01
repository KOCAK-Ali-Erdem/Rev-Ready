import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/maintenance_task.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/relief_button.dart';
import 'package:revready_app/widgets/round_icon.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
    required this.onDone,
    required this.onDetails,
  });

  final MaintenanceTask task;
  final VoidCallback onDone;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final last = task.last;
    final lastText = last == null
        ? texts.neverDone
        : texts.lastTime(formatDate(last.date, texts));

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              RoundIcon(icon: maintenanceIcon(task.type), color: kDanger),
              const SizedBox(width: kPaddingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(maintenanceName(task.type, texts), style: kTileTitle),
                    Text(remainingText(task, texts), style: kTileUnit),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: kPaddingM),
          Container(
            height: kBarHeight,
            decoration: BoxDecoration(
              color: kDanger,
              borderRadius: BorderRadius.circular(kRoundRadius),
            ),
          ),
          const SizedBox(height: kPaddingM),
          Text(
            '${texts.toDoEvery(intervalText(task.interval, texts))} $lastText',
            style: kCardSubtitle,
          ),
          const SizedBox(height: kPaddingS),
          Row(
            children: [
              Expanded(
                child: ReliefButton(label: texts.doneButton, onPressed: onDone),
              ),
              const SizedBox(width: kPaddingS),
              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: kNavBar,
                    minimumSize: const Size.fromHeight(kButtonHeight),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(kCardRadius),
                    ),
                  ),
                  onPressed: onDetails,
                  child: Text(
                    texts.detailsButton,
                    style: kTileUnit,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
