import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/maintenance_task.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/formats.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';

class TaskRing extends StatelessWidget {
  const TaskRing({super.key, required this.task});

  final MaintenanceTask task;

  Color get _color {
    if (task.isToDo) return kDanger;
    return task.isSoon ? kWarning : kSuccess;
  }

  String _unit(AppLocalizations texts) {
    if (task.isToDo) return task.isKmFirst ? texts.kmOver : texts.daysLate;
    return task.isKmFirst ? texts.kmLeft : texts.daysLeft;
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final remaining = task.isKmFirst ? task.remainingKm : task.remainingDays;

    return SizedBox.square(
      dimension: kRingSize,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: task.progress.clamp(0, 1),
            color: _color,
            backgroundColor: kCardBorder,
            strokeWidth: kRingStroke,
            strokeAlign: CircularProgressIndicator.strokeAlignInside,
            strokeCap: StrokeCap.round,
          ),
          Padding(
            padding: const EdgeInsets.all(kPaddingXL),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                children: [
                  Text(
                    formatNumber(remaining.abs(), texts.localeName),
                    style: kHugeNumber,
                  ),
                  Text(_unit(texts), style: kBodyText),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
