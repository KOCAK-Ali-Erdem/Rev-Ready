import 'package:dto/dto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:revready_app/services/maintenance_service.dart';

class GarageService {
  Stream<List<Bike>> get catalog => FirestoreODM(appSchema).bikes.stream;

  Stream<List<UserBike>> get myBikes {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    return FirestoreODM(appSchema).usersBikes(userId).stream;
  }

  Future<void> addBike(
    Bike bike, {
    required int year,
    required int mileageKm,
    required bool isA2Version,
  }) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    final userBike = UserBike(
      id: '',
      bikeId: bike.id,
      brand: bike.brand,
      model: bike.model,
      year: year,
      mileageKm: mileageKm,
      mileageUpdatedAt: DateTime.now(),
      isA2Version: isA2Version,
    );

    await FirestoreODM(appSchema).usersBikes(userId).create(userBike);
  }

  Future<void> deleteBike(UserBike userBike) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    // Firestore doesn't delete subcollections
    await MaintenanceService(userBike.id).deleteAll();
    await FirestoreODM(appSchema).usersBikes(userId)(userBike.id).delete();
  }
}
