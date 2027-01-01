import 'dart:math';

import 'package:dto/dto.dart';

// Months from year 0, to compare dates easily
int monthIndex(DateTime date) => date.year * 12 + date.month;

// The readings of these functions must be sorted, latest first.

// Distance added by each reading, counted on its date
int kmBetween(List<MileageReading> readings, bool Function(DateTime) isInside) {
  int total = 0;
  for (int i = 0; i < readings.length - 1; i++) {
    if (isInside(readings[i].date)) {
      total += readings[i].mileageKm - readings[i + 1].mileageKm;
    }
  }
  return total;
}

int kmInMonth(List<MileageReading> readings, DateTime month) {
  return kmBetween(readings, (date) => monthIndex(date) == monthIndex(month));
}

int kmInYear(List<MileageReading> readings, int year) {
  return kmBetween(readings, (date) => date.year == year);
}

int averageKmPerMonth(List<MileageReading> readings) {
  if (readings.length < 2) return 0;
  final first = readings.last;
  final last = readings.first;
  final months = monthIndex(last.date) - monthIndex(first.date) + 1;
  return (last.mileageKm - first.mileageKm) ~/ months;
}

// Months in a row with at least one reading
int monthStreak(List<MileageReading> readings) {
  final months = readings.map((reading) => monthIndex(reading.date)).toSet();
  int month = monthIndex(DateTime.now());
  // The current month isn't over yet
  if (!months.contains(month)) month--;

  int streak = 0;
  while (months.contains(month)) {
    streak++;
    month--;
  }
  return streak;
}

// Next round number: 940 gives 1000
int roundUp(int value) {
  if (value < 10) return 10;
  final step = pow(10, '$value'.length - 1).toInt();
  return (value / step).ceil() * step;
}

class MileagePoint {
  const MileagePoint(this.date, this.km);

  final DateTime date;
  final int km;
}

// Starts at 0 km, the year of the bike
List<MileagePoint> totalPoints(List<MileageReading> readings, int bikeYear) {
  return [
    MileagePoint(DateTime(bikeYear), 0),
    for (final reading in readings.reversed)
      MileagePoint(reading.date, reading.mileageKm),
  ];
}
