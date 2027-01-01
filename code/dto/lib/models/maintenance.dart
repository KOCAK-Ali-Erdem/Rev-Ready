import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'maintenance.freezed.dart';
part 'maintenance.g.dart';

enum MaintenanceType {
  oil,
  tires,
  brakeFluid,
  chain,
  coolant,
  airFilter,
  sparkPlugs,
  valves,
  other,
}

@freezed
@firestoreOdm
abstract class Maintenance with _$Maintenance {
  const factory Maintenance({
    @DocumentIdField() required String id,
    required MaintenanceType type,
    required DateTime date,
    required int mileageKm,
    int? costEur,
    String? description, // what was done if the type is other
  }) = _Maintenance;

  factory Maintenance.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceFromJson(json);
}
