import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_bike.freezed.dart';
part 'user_bike.g.dart';

@freezed
@firestoreOdm
abstract class UserBike with _$UserBike {
  const factory UserBike({
    @DocumentIdField() required String id,
    required String bikeId,
    required String brand,
    required String model,
    required int year,
    required int mileageKm,
    DateTime? mileageUpdatedAt,
    DateTime? createdAt, // null for the first bikes
    @Default(false) bool isA2Version, // power depends on the bike and year
  }) = _UserBike;

  factory UserBike.fromJson(Map<String, dynamic> json) =>
      _$UserBikeFromJson(json);
}
