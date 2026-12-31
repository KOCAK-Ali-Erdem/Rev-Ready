import 'package:dto/dto.dart';
import 'package:firebase_auth/firebase_auth.dart';

class GarageService {
  Stream<List<Bike>> get catalog => FirestoreODM(appSchema).bikes.stream;

  Stream<List<UserBike>> get myBikes {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    return FirestoreODM(appSchema).usersBikes(userId).stream;
  }

  Future<void> addBike(Bike bike, int year, int mileageKm) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    final userBike = UserBike(
      id: '',
      bikeId: bike.id,
      brand: bike.brand,
      model: bike.model,
      year: year,
      mileageKm: mileageKm,
      mileageUpdatedAt: DateTime.now(),
    );

    await FirestoreODM(appSchema).usersBikes(userId).create(userBike);
  }

  Future<void> deleteBike(UserBike userBike) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    await FirestoreODM(appSchema).usersBikes(userId)(userBike.id).delete();
  }
}
