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

  FirestoreCollection<
    AppSchema,
    Maintenance,
    MaintenancePatchBuilder,
    MaintenanceFilterBuilder,
    MaintenanceOrderByBuilder,
    MaintenanceAggregateBuilder
  >
  usersBikesMaintenances(String p1, String p2) => FirestoreCollection(
    ref: firestore.collection("users/${p1}/bikes/${p2}/maintenances"),
    toJson: (Maintenance value) {
      return MaintenanceToJson(value) ?? const <String, dynamic>{};
    },
    fromJson: MaintenanceFromJson,
    documentIdField: 'id',
    patchBuilderFactory: () => MaintenancePatchBuilder(),
    filterBuilder: MaintenanceFilterBuilder(),
    orderByBuilderFunc: (context) =>
        MaintenanceOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        MaintenanceAggregateBuilder(context: context),
  );

  FirestoreCollection<
    AppSchema,
    MileageReading,
    MileageReadingPatchBuilder,
    MileageReadingFilterBuilder,
    MileageReadingOrderByBuilder,
    MileageReadingAggregateBuilder
  >
  usersBikesReadings(String p1, String p2) => FirestoreCollection(
    ref: firestore.collection("users/${p1}/bikes/${p2}/readings"),
    toJson: (MileageReading value) {
      return MileageReadingToJson(value) ?? const <String, dynamic>{};
    },
    fromJson: MileageReadingFromJson,
    documentIdField: 'id',
    patchBuilderFactory: () => MileageReadingPatchBuilder(),
    filterBuilder: MileageReadingFilterBuilder(),
    orderByBuilderFunc: (context) =>
        MileageReadingOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        MileageReadingAggregateBuilder(context: context),
  );

  FirestoreCollection<
    AppSchema,
    Favorite,
    FavoritePatchBuilder,
    FavoriteFilterBuilder,
    FavoriteOrderByBuilder,
    FavoriteAggregateBuilder
  >
  usersFavorites(String p1) => FirestoreCollection(
    ref: firestore.collection("users/${p1}/favorites"),
    toJson: (Favorite value) {
      return FavoriteToJson(value) ?? const <String, dynamic>{};
    },
    fromJson: FavoriteFromJson,
    documentIdField: 'id',
    patchBuilderFactory: () => FavoritePatchBuilder(),
    filterBuilder: FavoriteFilterBuilder(),
    orderByBuilderFunc: (context) => FavoriteOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        FavoriteAggregateBuilder(context: context),
  );
}
