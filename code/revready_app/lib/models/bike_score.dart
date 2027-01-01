import 'package:dto/dto.dart';
import 'package:revready_app/models/maintenance_task.dart';

const int kMaxScore = 100;
const int kHalfScore = 50;
const int kGoodScore = 80;

const double kMaintenanceWeight = 0.5;
const double kHistoryWeight = 0.3;
const double kMileageWeight = 0.2;

const int kRecentDays = 31;
const int kOldDays = 92;

class BikeScore {
  const BikeScore({
    required this.maintenance,
    required this.history,
    required this.mileage,
  });

  // Each part goes from 0 to 100
  final int maintenance;
  final int history;
  final int mileage;

  int get total {
    final score =
        maintenance * kMaintenanceWeight +
        history * kHistoryWeight +
        mileage * kMileageWeight;
    return score.round();
  }
}

// Late = 0, soon = 50, up to date = 100
int _maintenanceScore(List<MaintenanceTask> tasks) {
  int points = 0;
  for (final task in tasks) {
    if (task.isSoon) {
      points += kHalfScore;
    } else if (!task.isToDo) {
      points += kMaxScore;
    }
  }
  return points ~/ tasks.length;
}

// Percentage of maintenance types done at least once
int _historyScore(List<MaintenanceTask> tasks) {
  final known = tasks.where((task) => task.last != null).length;
  return known * kMaxScore ~/ tasks.length;
}

int _mileageScore(DateTime? updatedAt) {
  if (updatedAt == null) return 0;
  final days = DateTime.now().difference(updatedAt).inDays;
  if (days <= kRecentDays) return kMaxScore;
  return days <= kOldDays ? kHalfScore : 0;
}

BikeScore buildScore(UserBike userBike, List<MaintenanceTask> tasks) {
  return BikeScore(
    maintenance: _maintenanceScore(tasks),
    history: _historyScore(tasks),
    mileage: _mileageScore(userBike.mileageUpdatedAt),
  );
}

// Points won if this task is done today
int pointsToWin(
  UserBike userBike,
  List<Maintenance> maintenances,
  MaintenanceTask task,
) {
  final done = Maintenance(
    id: '',
    type: task.type,
    date: DateTime.now(),
    mileageKm: userBike.mileageKm,
  );
  final before = buildScore(userBike, buildTasks(userBike, maintenances));
  final after = buildScore(
    userBike,
    buildTasks(userBike, [done, ...maintenances]),
  );
  return after.total - before.total;
}
