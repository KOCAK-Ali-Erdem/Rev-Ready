import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bike.freezed.dart';
part 'bike.g.dart';

@freezed
@firestoreOdm
abstract class Bike with _$Bike {
  const factory Bike({
    @DocumentIdField() required String id,
    required String brand,
    required String model,
    required String type,
    required List<String> licences,
    required int seatHeightMm,
    required double powerKw,
    required double weightKg,
    required int engineCc,
    required bool hasA2Version, // also sold for the A2 licence
    int? priceEur, // new, null if unknown or no longer sold
    int? usedPriceEur, // about three years old, null if unknown
  }) = _Bike;

  factory Bike.fromJson(Map<String, dynamic> json) => _$BikeFromJson(json);
}
