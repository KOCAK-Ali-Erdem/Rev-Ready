import 'package:dto/dto.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MileageService {
  MileageService(this.userBikeId);

  final String userBikeId;

  // Latest first
  Stream<List<MileageReading>> get readings {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    return FirestoreODM(appSchema)
        .usersBikesReadings(userId, userBikeId)
        .orderBy(($) => ($.date(descending: true),))
        .stream;
  }

  Future<void> addReading(int mileageKm) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final reading = MileageReading(
      id: '',
      date: DateTime.now(),
      mileageKm: mileageKm,
    );

    await FirestoreODM(appSchema)
        .usersBikesReadings(userId, userBikeId)
        .create(reading);
    await _updateBike(reading);
  }

  // The bike goes back to the previous reading
  Future<void> deleteReading(
    MileageReading reading,
    MileageReading previous,
  ) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    await FirestoreODM(appSchema)
        .usersBikesReadings(userId, userBikeId)(reading.id)
        .delete();
    await _updateBike(previous);
  }

  Future<void> _updateBike(MileageReading reading) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    await FirestoreODM(appSchema)
        .usersBikes(userId)(userBikeId)
        .patch(
          ($) => [
            $.mileageKm.set(reading.mileageKm),
            $.mileageUpdatedAt.set(reading.date),
          ],
        );
  }

  Future<void> deleteAll() async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final all = await readings.first;
    for (final reading in all) {
      await FirestoreODM(appSchema)
          .usersBikesReadings(userId, userBikeId)(reading.id)
          .delete();
    }
  }
}
