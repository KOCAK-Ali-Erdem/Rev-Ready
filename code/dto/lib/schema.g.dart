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
}
