import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_score.dart';
import 'package:revready_app/models/maintenance_task.dart';
import 'package:revready_app/screens/bike_detail_screen.dart';
import 'package:revready_app/screens/maintenance_screen.dart';
import 'package:revready_app/screens/score_screen.dart';
import 'package:revready_app/services/maintenance_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/widgets/bike_area.dart';
import 'package:revready_app/widgets/bike_menu.dart';
import 'package:revready_app/widgets/mileage_tile.dart';
import 'package:revready_app/widgets/number_tile.dart';
import 'package:revready_app/widgets/relief_button.dart';
import 'package:revready_app/widgets/score_tile.dart';

class BikeOverview extends StatefulWidget {
  const BikeOverview({super.key, required this.userBike});

  final UserBike userBike;

  @override
  State<BikeOverview> createState() => _BikeOverviewState();
}

class _BikeOverviewState extends State<BikeOverview> {
  late final Stream<List<Maintenance>> _maintenancesStream;

  @override
  void initState() {
    super.initState();
    _maintenancesStream = MaintenanceService(widget.userBike.id).maintenances;
  }

  void _open(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => screen),
    );
  }

  void _openMaintenance(int tab) {
    _open(MaintenanceScreen(userBike: widget.userBike, initialTab: tab));
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Maintenance>>(
      stream: _maintenancesStream,
      builder: (context, snapshot) {
        final maintenances = snapshot.data;
        return _buildPage(
          maintenances == null
              ? null
              : buildTasks(widget.userBike, maintenances),
        );
      },
    );
  }

  // tasks is null while loading
  Widget _buildPage(List<MaintenanceTask>? tasks) {
    final texts = AppLocalizations.of(context)!;
    final userBike = widget.userBike;
    final toDo = tasks?.where((task) => task.isToDo).length;
    final upcoming = tasks?.where((task) => !task.isToDo).length;
    final score = tasks == null ? null : buildScore(userBike, tasks).total;
    final hasSoon = tasks?.any((task) => task.isSoon) ?? false;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const BikeArea(),
          Row(
            children: [
              const SizedBox(width: kPaddingM),
              Expanded(
                child: Text(
                  '${userBike.brand} ${userBike.model}',
                  style: kScreenTitle,
                ),
              ),
              BikeMenu(userBike: userBike),
            ],
          ),
          const SizedBox(height: kPaddingM),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: ScoreTile(
                  score: score,
                  onTap: () => _open(ScoreScreen(userBike: userBike)),
                ),
              ),
              const SizedBox(width: kPaddingS),
              Expanded(
                child: NumberTile(
                  number: toDo,
                  label: texts.toDoLabel,
                  dotColor: (toDo ?? 0) > 0 ? kDanger : kSuccess,
                  onTap: () => _openMaintenance(kToDoTab),
                ),
              ),
            ],
          ),
          const SizedBox(height: kPaddingXS),
          Row(
            children: [
              Expanded(
                child: NumberTile(
                  number: upcoming,
                  label: texts.upcomingLabel,
                  dotColor: hasSoon ? kWarning : kSuccess,
                  onTap: () => _openMaintenance(kUpcomingTab),
                ),
              ),
              const SizedBox(width: kPaddingS),
              Expanded(flex: 2, child: MileageTile(userBike: userBike)),
            ],
          ),
          const SizedBox(height: kPaddingXS),
          ReliefButton(
            label: texts.seeDetails,
            hasArrow: true,
            onPressed: () => _open(BikeDetailScreen(userBike: userBike)),
          ),
        ],
      ),
    );
  }
}
