import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/maintenance_task.dart';
import 'package:revready_app/screens/maintenance_detail_screen.dart';
import 'package:revready_app/screens/maintenance_form_screen.dart';
import 'package:revready_app/services/maintenance_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/done_tab.dart';
import 'package:revready_app/widgets/empty_text.dart';
import 'package:revready_app/widgets/segmented_choice.dart';
import 'package:revready_app/widgets/task_card.dart';
import 'package:revready_app/widgets/task_group.dart';

const int kToDoTab = 0;
const int kUpcomingTab = 1;
const int kDoneTab = 2;

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({
    super.key,
    required this.userBike,
    this.initialTab = kToDoTab,
  });

  final UserBike userBike;
  final int initialTab;

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  late final Stream<List<Maintenance>> _maintenancesStream;
  late int _tab;

  @override
  void initState() {
    super.initState();
    _maintenancesStream = MaintenanceService(widget.userBike.id).maintenances;
    _tab = widget.initialTab;
  }

  void _openForm({MaintenanceType? type, Maintenance? maintenance}) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => MaintenanceFormScreen(
          userBike: widget.userBike,
          type: type ?? MaintenanceType.oil,
          maintenance: maintenance,
        ),
      ),
    );
  }

  void _openDetails(MaintenanceTask task) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) =>
            MaintenanceDetailScreen(userBike: widget.userBike, task: task),
      ),
    );
  }

  Widget _buildToDo(List<MaintenanceTask> tasks) {
    final texts = AppLocalizations.of(context)!;
    if (tasks.isEmpty) return EmptyText(text: texts.nothingToDo);

    return ListView.separated(
      padding: const EdgeInsets.all(kPaddingL),
      itemCount: tasks.length,
      separatorBuilder: (context, index) => const SizedBox(height: kPaddingS),
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskCard(
          task: task,
          onDone: () => _openForm(type: task.type),
          onDetails: () => _openDetails(task),
        );
      },
    );
  }

  Widget _buildUpcoming(List<MaintenanceTask> tasks) {
    final texts = AppLocalizations.of(context)!;
    final soon = tasks.where((task) => task.isSoon).toList();
    final later = tasks.where((task) => !task.isSoon).toList();
    if (tasks.isEmpty) return EmptyText(text: texts.nothingUpcoming);

    return ListView(
      padding: const EdgeInsets.fromLTRB(kPaddingL, 0, kPaddingL, kPaddingL),
      children: [
        if (soon.isNotEmpty)
          TaskGroup(
            title: texts.soonTitle,
            tasks: soon,
            color: kWarning,
            onSelected: _openDetails,
          ),
        if (later.isNotEmpty)
          TaskGroup(
            title: texts.laterTitle,
            tasks: later,
            onSelected: _openDetails,
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;

    return AppScreen(
      child: Column(
        children: [
          BackHeader(
            title: texts.maintenanceLabel,
            action: IconButton(
              icon: const Icon(Icons.add, color: kText, size: kIconSize),
              tooltip: texts.addMaintenance,
              onPressed: _openForm,
            ),
          ),
          Expanded(
            child: StreamBuilder<List<Maintenance>>(
              stream: _maintenancesStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return EmptyText(text: texts.maintenanceError);
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final maintenances = snapshot.data!;
                final tasks = buildTasks(widget.userBike, maintenances);
                final toDo = tasks.where((task) => task.isToDo).toList();
                final upcoming = tasks.where((task) => !task.isToDo).toList();
                final soonCount = tasks.where((task) => task.isSoon).length;

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: kPaddingL,
                      ),
                      child: SegmentedChoice(
                        labels: [
                          '${texts.toDoTab} ${toDo.length}',
                          '${texts.upcomingTab} $soonCount',
                          '${texts.doneTab} ${maintenances.length}',
                        ],
                        selectedIndex: _tab,
                        onSelected: (index) => setState(() => _tab = index),
                      ),
                    ),
                    Expanded(
                      child: switch (_tab) {
                        kToDoTab => _buildToDo(toDo),
                        kUpcomingTab => _buildUpcoming(upcoming),
                        _ => DoneTab(
                          maintenances: maintenances,
                          onSelected: (maintenance) {
                            _openForm(maintenance: maintenance);
                          },
                        ),
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
