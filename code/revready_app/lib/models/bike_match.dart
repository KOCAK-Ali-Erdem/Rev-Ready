import 'dart:math';

import 'package:dto/dto.dart';
import 'package:revready_app/models/finder_answers.dart';

const int kMinScore = 50; // below, the bike is not shown

// Points of each answer, 100 in total
const int kStylePoints = 35;
const int kUsePoints = 25;
const int kSeatPoints = 20;
const int kWeightPoints = 10;
const List<int> kPriorityPoints = [5, 3, 2];

// Simple limits chosen for the app
const int kMaxBudget = 15000; // means no limit
const double kInseamRatio = 0.46; // of the height
const int kSeatMarginMm = 40; // no need to have both feet flat
const double kHighPowerRatio = 0.18; // kW per kg
const int kLightWeightKg = 180;
const int kLowSeatMm = 790;
const int kSmallEngineCc = 500;

class BikeMatch {
  const BikeMatch(this.bike, this.answers);

  final Bike bike;
  final FinderAnswers answers;

  BikeStyle? get style => styleOfType(bike.type);

  bool get needsA2Version {
    return answers.licence == Licence.a2 && !bike.licences.contains('A2');
  }

  // The A2 version is limited to the power of the licence
  double get powerKw {
    return min(bike.powerKw, answers.licence.maxPowerKw.toDouble());
  }

  bool get isPowerOk {
    final power = powerKw.round();
    return power >= answers.minPowerKw && power <= answers.maxPowerKw;
  }

  bool get hasStyle => answers.styles.contains(style);

  // The inseam is more precise than the height
  int get _maxSeatMm {
    final inseamCm = answers.inseamCm ?? answers.heightCm * kInseamRatio;
    return (inseamCm * 10).round();
  }

  bool get isSeatOk => bike.seatHeightMm <= _maxSeatMm + kSeatMarginMm;
  bool get isSeatClose => bike.seatHeightMm <= _maxSeatMm + 2 * kSeatMarginMm;

  bool get isWeightOk {
    return switch (answers.experience) {
      Experience.beginner => bike.weightKg <= 190,
      Experience.advanced => bike.weightKg <= 215,
      Experience.any => true,
    };
  }

  // Only the prices for the chosen condition
  int? get newPrice {
    return answers.condition == BikeCondition.used ? null : bike.priceEur;
  }

  int? get usedPrice {
    return answers.condition == BikeCondition.newBike
        ? null
        : bike.usedPriceEur;
  }

  bool _isPriceOk(int? price) {
    if (price == null) return false;
    return answers.budgetEur == kMaxBudget || price <= answers.budgetEur;
  }

  bool get isNewInBudget => _isPriceOk(newPrice);
  bool get isUsedInBudget => _isPriceOk(usedPrice);
  bool get isInBudget => isNewInBudget || isUsedInBudget;

  bool _isGoodAt(Priority priority) {
    return switch (priority) {
      Priority.power => powerKw / bike.weightKg >= kHighPowerRatio,
      Priority.lightness => bike.weightKg <= kLightWeightKg,
      Priority.comfort =>
        style == BikeStyle.tourer ||
            style == BikeStyle.trail ||
            style == BikeStyle.custom,
      Priority.lowSeat => bike.seatHeightMm <= kLowSeatMm,
      Priority.maintenanceCost => bike.engineCc <= kSmallEngineCc,
    };
  }

  int get score {
    int points = 0;

    if (hasStyle) points += kStylePoints;

    final goodUses = answers.uses.where(
      (use) => style?.uses.contains(use) ?? false,
    );
    points += kUsePoints * goodUses.length ~/ answers.uses.length;

    if (isSeatOk) {
      points += kSeatPoints;
    } else if (isSeatClose) {
      points += kSeatPoints ~/ 2;
    }

    if (isWeightOk) points += kWeightPoints;

    for (int i = 0; i < answers.priorities.length; i++) {
      if (_isGoodAt(answers.priorities[i])) points += kPriorityPoints[i];
    }

    return points;
  }
}

bool canRide(Bike bike, Licence licence) {
  return switch (licence) {
    Licence.a1 => bike.licences.contains('A1'),
    Licence.a2 => bike.licences.contains('A2') || bike.hasA2Version,
    Licence.a => true,
  };
}

// All the bikes that suit these answers, best first
List<BikeMatch> findBikes(List<Bike> bikes, FinderAnswers answers) {
  final matches = bikes
      .where((bike) => canRide(bike, answers.licence))
      .map((bike) => BikeMatch(bike, answers))
      .where((match) => match.isPowerOk)
      .where((match) => match.isInBudget)
      .where((match) => match.score >= kMinScore)
      .toList();

  matches.sort((a, b) => b.score.compareTo(a.score));
  return matches;
}
