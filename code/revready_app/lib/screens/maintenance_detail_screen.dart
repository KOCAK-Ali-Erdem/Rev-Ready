import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/maintenance_task.dart';
import 'package:revready_app/screens/maintenance_form_screen.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/info_row.dart';
import 'package:revready_app/widgets/relief_button.dart';
import 'package:revready_app/widgets/task_ring.dart';

class MaintenanceDetailScreen extends StatelessWidget {
  const MaintenanceDetailScreen({
    super.key,
    required this.userBike,
    required this.task,
  });

  final UserBike userBike;
  final MaintenanceTask task;

  // "À faire à 34 000 km ou le 12 avril 2027"
  String _dueText(AppLocalizations texts) {
    final dueKm = task.dueKm;
    final dueDate = task.dueDate;
    final due = [
      if (dueKm != null) texts.atKm(formatKm(dueKm, texts)),
      if (dueDate != null) texts.onDate(formatDate(dueDate, texts)),
    ].join(' ${texts.orLabel} ');
    return texts.toDoAt(due);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final last = task.last;
    final lastCost = last?.costEur;

    return AppScreen(
      child: Column(
        children: [
          const BackHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
              child: Column(
                children: [
                  Text(
                    maintenanceName(task.type, texts),
                    style: kScreenTitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: kPaddingM),
                  TaskRing(task: task),
                  const SizedBox(height: kPaddingM),
                  Text(
                    _dueText(texts),
                    style: kCardTitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: kPaddingM),
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: kPaddingL,
                      vertical: kPaddingS,
                    ),
                    child: Column(
                      children: [
                        InfoRow(
                          label: texts.lastTimeLabel,
                          value: last == null
                              ? texts.neverLabel
                              : formatKm(last.mileageKm, texts),
                        ),
                        InfoRow(
                          label: texts.frequencyLabel,
                          value: intervalText(task.interval, texts),
                        ),
                        InfoRow(
                          label: texts.lastCostLabel,
                          value: lastCost == null
                              ? '–'
                              : '${formatNumber(lastCost, texts.localeName)} €',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(kPaddingL),
            child: ReliefButton(
              label: texts.doneButton,
              // Going back from the form opens the list
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => MaintenanceFormScreen(
                    userBike: userBike,
                    type: task.type,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
