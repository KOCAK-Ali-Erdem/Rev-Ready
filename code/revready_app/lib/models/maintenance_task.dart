import 'dart:math';

import 'package:dto/dto.dart';

const double kSoonProgress = 0.8;

class MaintenanceInterval {
  const MaintenanceInterval({this.km, this.months});

  final int? km;
  final int? months;
}

// Generic values, the owner's manual is more precise
const Map<MaintenanceType, MaintenanceInterval> kIntervals = {
  MaintenanceType.oil: MaintenanceInterval(km: 10000, months: 12),
  MaintenanceType.valves: MaintenanceInterval(km: 24000),
  MaintenanceType.sparkPlugs: MaintenanceInterval(km: 20000),
  MaintenanceType.airFilter: MaintenanceInterval(km: 20000),
  MaintenanceType.chain: MaintenanceInterval(km: 1000),
  MaintenanceType.brakeFluid: MaintenanceInterval(months: 24),
  MaintenanceType.coolant: MaintenanceInterval(months: 36),
};

class MaintenanceTask {
  const MaintenanceTask({
    required this.type,
    required this.interval,
    required this.last,
    required this.dueKm,
    required this.dueDate,
    required this.remainingKm,
    required this.remainingDays,
    required this.kmProgress,
    required this.timeProgress,
  });

  final MaintenanceType type;
  final MaintenanceInterval interval;
  final Maintenance? last; // null if never done
  final int? dueKm;
  final DateTime? dueDate;
  final int remainingKm;
  final int remainingDays;
  final double kmProgress; // 1 = time to do it
  final double timeProgress;

  double get progress => max(kmProgress, timeProgress);
  bool get isKmFirst => kmProgress >= timeProgress;
  bool get isToDo => progress >= 1;
  bool get isSoon => progress >= kSoonProgress && !isToDo;
  // Nothing is suggested before 80% of the distance or time
  bool get isSuggested => isToDo || isSoon;
}

MaintenanceTask buildTask(
  MaintenanceType type,
  MaintenanceInterval interval,
  UserBike userBike,
  Maintenance? last,
) {
  // Never done: count from when the bike was new
  final lastKm = last?.mileageKm ?? 0;
  final lastDate = last?.date ?? DateTime(userBike.year);

  int? dueKm;
  int remainingKm = 0;
  double kmProgress = 0;
  final km = interval.km;
  if (km != null) {
    dueKm = lastKm + km;
    remainingKm = dueKm - userBike.mileageKm;
    kmProgress = (userBike.mileageKm - lastKm) / km;
  }

  DateTime? dueDate;
  int remainingDays = 0;
  double timeProgress = 0;
  final months = interval.months;
  if (months != null) {
    final now = DateTime.now();
    dueDate = DateTime(lastDate.year, lastDate.month + months, lastDate.day);
    remainingDays = dueDate.difference(now).inDays;
    timeProgress =
        now.difference(lastDate).inDays / dueDate.difference(lastDate).inDays;
  }

  return MaintenanceTask(
    type: type,
    interval: interval,
    last: last,
    dueKm: dueKm,
    dueDate: dueDate,
    remainingKm: remainingKm,
    remainingDays: remainingDays,
    kmProgress: kmProgress,
    timeProgress: timeProgress,
  );
}

// Most urgent first. The maintenances must be sorted, latest first.
List<MaintenanceTask> buildTasks(
  UserBike userBike,
  List<Maintenance> maintenances,
) {
  final tasks = <MaintenanceTask>[];

  for (final entry in kIntervals.entries) {
    final done = maintenances.where((item) => item.type == entry.key).toList();
    final last = done.isEmpty ? null : done.first;
    tasks.add(buildTask(entry.key, entry.value, userBike, last));
  }

  tasks.sort((a, b) => b.progress.compareTo(a.progress));
  return tasks;
}
