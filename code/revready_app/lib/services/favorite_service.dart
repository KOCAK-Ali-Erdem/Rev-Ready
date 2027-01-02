import 'package:dto/dto.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavoriteService {
  // Best score first
  Stream<List<Favorite>> get favorites {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    return FirestoreODM(appSchema)
        .usersFavorites(userId)
        .orderBy(($) => ($.score(descending: true),))
        .stream;
  }

  Future<void> addFavorite(Bike bike, int score) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    await FirestoreODM(appSchema)
        .usersFavorites(userId)
        .set(Favorite(id: bike.id, score: score));
  }

  Future<void> deleteFavorite(String bikeId) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    await FirestoreODM(appSchema).usersFavorites(userId)(bikeId).delete();
  }
}
