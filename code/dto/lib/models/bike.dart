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
    required double weightKg
  }) = _Bike;

  factory Bike.fromJson(Map<String, dynamic> json) => _$BikeFromJson(json);
}