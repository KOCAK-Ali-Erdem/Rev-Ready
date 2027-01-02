import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite.freezed.dart';
part 'favorite.g.dart';

@freezed
@firestoreOdm
abstract class Favorite with _$Favorite {
  const factory Favorite({
    @DocumentIdField() required String id, // same id as the bike
    required int score, // in Moto Finder, when it was added
  }) = _Favorite;

  factory Favorite.fromJson(Map<String, dynamic> json) =>
      _$FavoriteFromJson(json);
}
