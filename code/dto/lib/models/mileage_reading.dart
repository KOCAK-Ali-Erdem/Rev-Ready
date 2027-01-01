import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'mileage_reading.freezed.dart';
part 'mileage_reading.g.dart';

@freezed
@firestoreOdm
abstract class MileageReading with _$MileageReading {
  const factory MileageReading({
    @DocumentIdField() required String id,
    required DateTime date,
    required int mileageKm,
  }) = _MileageReading;

  factory MileageReading.fromJson(Map<String, dynamic> json) =>
      _$MileageReadingFromJson(json);
}
