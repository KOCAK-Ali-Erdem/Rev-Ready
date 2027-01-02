// Each licence has its maximum power in kW
enum Licence {
  a1(11),
  a2(35),
  a(160); // the most powerful bike of the catalog

  const Licence(this.maxPowerKw);

  final int maxPowerKw;
}

enum Experience { beginner, advanced, any }

enum BikeCondition { newBike, used, both }

enum RidingUse { daily, rides, travel, twisty, trails, passenger }

enum Priority { power, lightness, comfort, lowSeat, maintenanceCost }

// Each style has its name in the catalog and the uses it suits
enum BikeStyle {
  roadster('Roadster', [RidingUse.daily, RidingUse.rides, RidingUse.twisty]),
  sport('Sportive', [RidingUse.rides, RidingUse.twisty]),
  trail('Trail', [
    RidingUse.daily,
    RidingUse.rides,
    RidingUse.travel,
    RidingUse.trails,
    RidingUse.passenger,
  ]),
  custom('Custom', [RidingUse.daily, RidingUse.rides]),
  neoRetro('Néo-rétro', [RidingUse.daily, RidingUse.rides]),
  tourer('Sport-tourer', [
    RidingUse.rides,
    RidingUse.travel,
    RidingUse.passenger,
  ]);

  const BikeStyle(this.type, this.uses);

  final String type;
  final List<RidingUse> uses;
}

// null if the type is unknown
BikeStyle? styleOfType(String type) {
  return BikeStyle.values.where((style) => style.type == type).firstOrNull;
}

class FinderAnswers {
  const FinderAnswers({
    required this.licence,
    required this.minPowerKw,
    required this.maxPowerKw,
    required this.experience,
    required this.heightCm,
    required this.inseamCm,
    required this.uses,
    required this.styles,
    required this.budgetEur,
    required this.condition,
    required this.priorities,
  });

  final Licence licence;
  final int minPowerKw;
  final int maxPowerKw;
  final Experience experience;
  final int heightCm;
  final int? inseamCm; // null if not given
  final List<RidingUse> uses;
  final List<BikeStyle> styles;
  final int budgetEur;
  final BikeCondition condition;
  final List<Priority> priorities; // most important first
}
