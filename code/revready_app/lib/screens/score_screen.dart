import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_score.dart';
import 'package:revready_app/models/maintenance_task.dart';
import 'package:revready_app/screens/maintenance_detail_screen.dart';
import 'package:revready_app/services/maintenance_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/score_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/detail_row.dart';
import 'package:revready_app/widgets/empty_text.dart';
import 'package:revready_app/widgets/score_bar.dart';
import 'package:revready_app/widgets/score_ring.dart';

class ScoreScreen extends StatefulWidget {
  const ScoreScreen({super.key, required this.userBike});

  final UserBike userBike;

  @override
  State<ScoreScreen> createState() => _ScoreScreenState();
}

class _ScoreScreenState extends State<ScoreScreen> {
  late final Stream<List<Maintenance>> _maintenancesStream;

  @override
  void initState() {
    super.initState();
    _maintenancesStream = MaintenanceService(widget.userBike.id).maintenances;
  }

  void _openTask(MaintenanceTask task) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) =>
            MaintenanceDetailScreen(userBike: widget.userBike, task: task),
      ),
    );
  }

  Widget _buildScore(List<Maintenance> maintenances) {
    final texts = AppLocalizations.of(context)!;
    final tasks = buildTasks(widget.userBike, maintenances);
    final score = buildScore(widget.userBike, tasks);
    // The most urgent one
    final nextTask = tasks.first;
    final points = pointsToWin(widget.userBike, maintenances, nextTask);

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
      children: [
        Center(
          child: ScoreRing(
            score: score.total,
            size: kRingSize,
            stroke: kRingStroke,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${score.total}', style: kHugeNumber),
                Text(texts.outOfHundred, style: kCardSubtitle),
              ],
            ),
          ),
        ),
        const SizedBox(height: kPaddingM),
        Text(
          scoreText(score.total, texts),
          style: kCardTitle,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: kPaddingM),
        AppCard(
          child: Column(
            children: [
              ScoreBar(label: texts.maintenanceLabel, score: score.maintenance),
              ScoreBar(label: texts.historyLabel, score: score.history),
              ScoreBar(label: texts.mileageTitle, score: score.mileage),
            ],
          ),
        ),
        const SizedBox(height: kPaddingS),
        if (nextTask.isSuggested && points > 0) ...[
          DetailRow(
            icon: Icons.bolt,
            title: texts.winPoints(points),
            text: maintenanceName(nextTask.type, texts),
            color: kReward,
            isSelected: true,
            onTap: () => _openTask(nextTask),
          ),
          const SizedBox(height: kPaddingM),
        ],
        Text(texts.scoreWarning, style: kTileHint, textAlign: TextAlign.center),
        const SizedBox(height: kPaddingL),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return AppScreen(
      child: Column(
        children: [
          BackHeader(title: texts.scoreTitle),
          Expanded(
            child: StreamBuilder<List<Maintenance>>(
              stream: _maintenancesStream,
              builder: (context, snapshot) {
                final maintenances = snapshot.data;
                if (snapshot.hasError) {
                  return EmptyText(text: texts.maintenanceError);
                }
                if (maintenances == null) {
                  return const Center(child: CircularProgressIndicator());
                }
                return _buildScore(maintenances);
              },
            ),
          ),
        ],
      ),
    );
  }
}
