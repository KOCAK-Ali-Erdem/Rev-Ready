import 'package:dto/dto.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MaintenanceService {
  MaintenanceService(this.userBikeId);

  final String userBikeId;

  // Latest first
  Stream<List<Maintenance>> get maintenances {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    return FirestoreODM(appSchema)
        .usersBikesMaintenances(userId, userBikeId)
        .orderBy(($) => ($.date(descending: true),))
        .stream;
  }

  Future<void> add(Maintenance maintenance) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    await FirestoreODM(appSchema)
        .usersBikesMaintenances(userId, userBikeId)
        .create(maintenance);
  }

  Future<void> update(Maintenance maintenance) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    await FirestoreODM(appSchema)
        .usersBikesMaintenances(userId, userBikeId)
        .set(maintenance);
  }

  Future<void> delete(Maintenance maintenance) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    await FirestoreODM(appSchema)
        .usersBikesMaintenances(userId, userBikeId)(maintenance.id)
        .delete();
  }

  Future<void> deleteAll() async {
    final all = await maintenances.first;
    for (final maintenance in all) {
      await delete(maintenance);
    }
  }
}
