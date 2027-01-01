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
}
