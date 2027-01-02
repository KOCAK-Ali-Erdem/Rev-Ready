import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/bike_match.dart';
import 'package:revready_app/models/finder_answers.dart';
import 'package:revready_app/styles/formats.dart';

const double kHorsepowerPerKw = 1.36;

String licenceName(Licence value, AppLocalizations texts) {
  return switch (value) {
    Licence.a1 => texts.licenceA1,
    Licence.a2 => texts.licenceA2,
    Licence.a => texts.licenceA,
  };
}

String licenceText(Licence value, AppLocalizations texts) {
  return switch (value) {
    Licence.a1 => texts.licenceA1Text,
    Licence.a2 => texts.licenceA2Text,
    Licence.a => texts.licenceAText,
  };
}

String licenceBadge(Licence value) {
  return switch (value) {
    Licence.a1 => 'A1',
    Licence.a2 => 'A2',
    Licence.a => 'A',
  };
}

String licenceHint(Licence value, AppLocalizations texts) {
  return switch (value) {
    Licence.a1 => texts.licenceA1Hint,
    Licence.a2 => texts.licenceA2Hint,
    Licence.a => texts.licenceAHint,
  };
}

String experienceName(Experience value, AppLocalizations texts) {
  return switch (value) {
    Experience.beginner => texts.beginnerName,
    Experience.advanced => texts.advancedName,
    Experience.any => texts.anyExperience,
  };
}

String experienceBadge(Experience value) {
  return switch (value) {
    Experience.beginner => '+',
    Experience.advanced => '++',
    Experience.any => '?',
  };
}

String useName(RidingUse value, AppLocalizations texts) {
  return switch (value) {
    RidingUse.daily => texts.dailyUse,
    RidingUse.rides => texts.ridesUse,
    RidingUse.travel => texts.travelUse,
    RidingUse.twisty => texts.twistyUse,
    RidingUse.trails => texts.trailsUse,
    RidingUse.passenger => texts.passengerUse,
  };
}

IconData useIcon(RidingUse value) {
  return switch (value) {
    RidingUse.daily => Icons.work,
    RidingUse.rides => Icons.map,
    RidingUse.travel => Icons.luggage,
    RidingUse.twisty => Icons.speed,
    RidingUse.trails => Icons.terrain,
    RidingUse.passenger => Icons.people,
  };
}

String styleName(BikeStyle value, AppLocalizations texts) {
  return switch (value) {
    BikeStyle.roadster => texts.roadsterStyle,
    BikeStyle.sport => texts.sportStyle,
    BikeStyle.trail => texts.trailStyle,
    BikeStyle.custom => texts.customStyle,
    BikeStyle.neoRetro => texts.neoRetroStyle,
    BikeStyle.tourer => texts.tourerStyle,
  };
}

String styleImage(BikeStyle value) {
  return switch (value) {
    BikeStyle.roadster => 'assets/images/type_roadster.png',
    BikeStyle.sport => 'assets/images/type_sport.png',
    BikeStyle.trail => 'assets/images/type_trail.png',
    BikeStyle.custom => 'assets/images/type_custom.png',
    BikeStyle.neoRetro => 'assets/images/type_neo_retro.png',
    BikeStyle.tourer => 'assets/images/type_tourer.png',
  };
}

String priorityName(Priority value, AppLocalizations texts) {
  return switch (value) {
    Priority.power => texts.powerPriority,
    Priority.lightness => texts.lightnessPriority,
    Priority.comfort => texts.comfortPriority,
    Priority.lowSeat => texts.lowSeatPriority,
    Priority.maintenanceCost => texts.maintenanceCostPriority,
  };
}

IconData priorityIcon(Priority value) {
  return switch (value) {
    Priority.power => Icons.bolt,
    Priority.lightness => Icons.air,
    Priority.comfort => Icons.weekend,
    Priority.lowSeat => Icons.height,
    Priority.maintenanceCost => Icons.build,
  };
}

// The catalog names are in French
String bikeTypeName(String type, AppLocalizations texts) {
  final style = styleOfType(type);
  return style == null ? type : styleName(style, texts);
}

// "Roadster, 689 cm³"
String bikeTypeText(Bike bike, AppLocalizations texts) {
  final engine = formatNumber(bike.engineCc, texts.localeName);
  return '${bikeTypeName(bike.type, texts)}, $engine cm³';
}

// \u00A0 is a space that never breaks the line
String formatEuros(int euros, AppLocalizations texts) {
  return '${formatNumber(euros, texts.localeName)}\u00A0€';
}

String formatPower(int powerKw) => '$powerKw\u00A0kW';

// "35–75 kW"
String formatPowerRange(int min, int max) => '$min–${formatPower(max)}';

int toHorsepower(num powerKw) => (powerKw * kHorsepowerPerKw).round();

// "35 kW · 810 mm · 206 kg"
String matchSpecs(BikeMatch match) {
  final power = formatPower(match.powerKw.round());
  final bike = match.bike;
  return '$power · ${bike.seatHeightMm}\u00A0mm · ${bike.weightKg.round()}\u00A0kg';
}

String conditionName(BikeCondition condition, AppLocalizations texts) {
  return switch (condition) {
    BikeCondition.newBike => texts.newPrice,
    BikeCondition.used => texts.usedCondition,
    BikeCondition.both => texts.bothConditions,
  };
}

String licenceReason(BikeMatch match, AppLocalizations texts) {
  return match.needsA2Version ? texts.licenceA2Version : texts.licenceOk;
}

String powerReason(BikeMatch match, AppLocalizations texts) {
  return texts.powerOk(
    formatPower(match.powerKw.round()),
    toHorsepower(match.powerKw),
  );
}

String styleReason(BikeMatch match, AppLocalizations texts) {
  final name = bikeTypeName(match.bike.type, texts);
  return match.hasStyle ? texts.styleOk(name) : texts.styleOther(name);
}

String budgetReason(BikeMatch match, AppLocalizations texts) {
  return match.isNewInBudget ? texts.newInBudget : texts.usedInBudget;
}

String seatReason(BikeMatch match, AppLocalizations texts) {
  final seat = '${match.bike.seatHeightMm} mm';
  if (match.isSeatOk) return texts.seatOk(seat);
  return match.isSeatClose ? texts.seatClose(seat) : texts.seatHigh(seat);
}

String weightReason(BikeMatch match, AppLocalizations texts) {
  final weight = '${match.bike.weightKg.round()} kg';
  if (match.answers.experience == Experience.any) return weight;
  return match.isWeightOk ? texts.weightOk(weight) : texts.weightHigh(weight);
}
