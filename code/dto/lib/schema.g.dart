// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schema.dart';

// **************************************************************************
// Generator: SchemaGenerator2
// **************************************************************************

extension AppSchemaFirestoreODMExtension on FirestoreODM<AppSchema> {
  FirestoreCollection<
    AppSchema,
    Bike,
    BikePatchBuilder,
    BikeFilterBuilder,
    BikeOrderByBuilder,
    BikeAggregateBuilder
  >
  get bikes => FirestoreCollection(
    ref: firestore.collection('bikes'),
    toJson: (Bike value) {
      return BikeToJson(value) ?? const <String, dynamic>{};
    },
    fromJson: BikeFromJson,
    documentIdField: 'id',
    patchBuilderFactory: () => BikePatchBuilder(),
    filterBuilder: BikeFilterBuilder(),
    orderByBuilderFunc: (context) => BikeOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) => BikeAggregateBuilder(context: context),
  );

  FirestoreCollection<
    AppSchema,
    UserBike,
    UserBikePatchBuilder,
    UserBikeFilterBuilder,
    UserBikeOrderByBuilder,
    UserBikeAggregateBuilder
  >
  usersBikes(String p1) => FirestoreCollection(
    ref: firestore.collection("users/${p1}/bikes"),
    toJson: (UserBike value) {
      return UserBikeToJson(value) ?? const <String, dynamic>{};
    },
    fromJson: UserBikeFromJson,
    documentIdField: 'id',
    patchBuilderFactory: () => UserBikePatchBuilder(),
    filterBuilder: UserBikeFilterBuilder(),
    orderByBuilderFunc: (context) => UserBikeOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        UserBikeAggregateBuilder(context: context),
  );
}
