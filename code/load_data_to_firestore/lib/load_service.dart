import 'package:dto/dto.dart';
import 'package:load_data_to_firestore/data/bikes.dart';

class LoadService {
  Future<void> loadBikes() async {
    final odm = FirestoreODM(appSchema);

    // Send each bike of kBikes to Firestore
    for (final bike in kBikes) {
      await odm.bikes.set(bike);
    }
  }
}
