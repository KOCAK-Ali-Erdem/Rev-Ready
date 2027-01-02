// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_bike.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserBike _$UserBikeFromJson(Map<String, dynamic> json) => _UserBike(
  id: json['id'] as String,
  bikeId: json['bikeId'] as String,
  brand: json['brand'] as String,
  model: json['model'] as String,
  year: (json['year'] as num).toInt(),
  mileageKm: (json['mileageKm'] as num).toInt(),
  mileageUpdatedAt: json['mileageUpdatedAt'] == null
      ? null
      : DateTime.parse(json['mileageUpdatedAt'] as String),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  isA2Version: json['isA2Version'] as bool? ?? false,
);

Map<String, dynamic> _$UserBikeToJson(_UserBike instance) => <String, dynamic>{
  'id': instance.id,
  'bikeId': instance.bikeId,
  'brand': instance.brand,
  'model': instance.model,
  'year': instance.year,
  'mileageKm': instance.mileageKm,
  'mileageUpdatedAt': instance.mileageUpdatedAt?.toIso8601String(),
  'createdAt': instance.createdAt?.toIso8601String(),
  'isA2Version': instance.isA2Version,
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

Map<String, dynamic>? UserBikeToJson(UserBike? instance) => instance == null
    ? null
    : {
        'id': instance.id,
        'bikeId': instance.bikeId,
        'brand': instance.brand,
        'model': instance.model,
        'year': instance.year,
        'mileageKm': instance.mileageKm,
        'mileageUpdatedAt': instance.mileageUpdatedAt,
        'createdAt': instance.createdAt,
        'isA2Version': instance.isA2Version,
      };
UserBike UserBikeFromJson(Map<String, dynamic> json) => UserBike(
  id: (json['id'] as String),
  bikeId: (json['bikeId'] as String),
  brand: (json['brand'] as String),
  model: (json['model'] as String),
  year: (json['year'] as int),
  mileageKm: (json['mileageKm'] as int),
  mileageUpdatedAt: json['mileageUpdatedAt'] == null
      ? null
      : dateTimeFromJson(json['mileageUpdatedAt']),
  createdAt: json['createdAt'] == null
      ? null
      : dateTimeFromJson(json['createdAt']),
  isA2Version: json['isA2Version'] == null
      ? false
      : (json['isA2Version'] as bool),
);

class UserBikePatchBuilder extends PatchBuilder<UserBike> {
  /// Creates a patch builder for `UserBike`.
  UserBikePatchBuilder({super.field});

  /// Patch handle for `bikeId` (document field `bikeId`).
  late final FieldUpdate<String> bikeId = FieldUpdate(
    field: field.append('bikeId'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `brand` (document field `brand`).
  late final FieldUpdate<String> brand = FieldUpdate(
    field: field.append('brand'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `model` (document field `model`).
  late final FieldUpdate<String> model = FieldUpdate(
    field: field.append('model'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `year` (document field `year`).
  late final NumericFieldUpdate<int> year = NumericFieldUpdate(
    field: field.append('year'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `mileageKm` (document field `mileageKm`).
  late final NumericFieldUpdate<int> mileageKm = NumericFieldUpdate(
    field: field.append('mileageKm'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `mileageUpdatedAt` (document field `mileageUpdatedAt`).
  late final DateTimeFieldUpdate mileageUpdatedAt = DateTimeFieldUpdate(
    field: field.append('mileageUpdatedAt'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `createdAt` (document field `createdAt`).
  late final DateTimeFieldUpdate createdAt = DateTimeFieldUpdate(
    field: field.append('createdAt'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `isA2Version` (document field `isA2Version`).
  late final FieldUpdate<bool> isA2Version = FieldUpdate(
    field: field.append('isA2Version'),
    toJson: (value) {
      return value;
    },
  );

  /// Replaces the whole `UserBike` at [field].
  SetOperation set(UserBike value) =>
      SetOperation(field, UserBikeToJson(value));

  /// Deletes the field at [field].
  DeleteOperation delete() => DeleteOperation(field);
}

class UserBikeFilterBuilder extends FilterBuilderRoot {
  UserBikeFilterBuilder({super.field});

  /// Selector for `id`.
  late final FilterField<String, String> id = FilterField<String, String>(
    field: append('id'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `bikeId`.
  late final FilterField<String, String> bikeId = FilterField<String, String>(
    field: append('bikeId'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `brand`.
  late final FilterField<String, String> brand = FilterField<String, String>(
    field: append('brand'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `model`.
  late final FilterField<String, String> model = FilterField<String, String>(
    field: append('model'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `year`.
  late final FilterField<int, int> year = FilterField<int, int>(
    field: append('year'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `mileageKm`.
  late final FilterField<int, int> mileageKm = FilterField<int, int>(
    field: append('mileageKm'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `mileageUpdatedAt`.
  late final FilterField<DateTime?, DateTime?> mileageUpdatedAt =
      FilterField<DateTime?, DateTime?>(
        field: append('mileageUpdatedAt'),
        toJson: (value) {
          return value;
        },
      );

  /// Selector for `createdAt`.
  late final FilterField<DateTime?, DateTime?> createdAt =
      FilterField<DateTime?, DateTime?>(
        field: append('createdAt'),
        toJson: (value) {
          return value;
        },
      );

  /// Selector for `isA2Version`.
  late final FilterField<bool, bool> isA2Version = FilterField<bool, bool>(
    field: append('isA2Version'),
    toJson: (value) {
      return value;
    },
  );

  /// The document ID pseudo-field.
  late final FilterField<String, String> documentId =
      FilterField<String, String>(
        field: const DocumentIdNode(),
        toJson: (value) {
          return value;
        },
      );
}

class UserBikeOrderByBuilder extends OrderByBuilderRoot {
  UserBikeOrderByBuilder({super.field, required OrderByContext context})
    : _context = context;

  final OrderByContext _context;

  /// Selector for `id`.
  late final OrderByField<String> id = OrderByField(
    field: append('id'),
    context: _context,
  );

  /// Selector for `bikeId`.
  late final OrderByField<String> bikeId = OrderByField(
    field: append('bikeId'),
    context: _context,
  );

  /// Selector for `brand`.
  late final OrderByField<String> brand = OrderByField(
    field: append('brand'),
    context: _context,
  );

  /// Selector for `model`.
  late final OrderByField<String> model = OrderByField(
    field: append('model'),
    context: _context,
  );

  /// Selector for `year`.
  late final OrderByField<int> year = OrderByField(
    field: append('year'),
    context: _context,
  );

  /// Selector for `mileageKm`.
  late final OrderByField<int> mileageKm = OrderByField(
    field: append('mileageKm'),
    context: _context,
  );

  /// Selector for `mileageUpdatedAt`.
  late final OrderByField<DateTime?> mileageUpdatedAt = OrderByField(
    field: append('mileageUpdatedAt'),
    context: _context,
  );

  /// Selector for `createdAt`.
  late final OrderByField<DateTime?> createdAt = OrderByField(
    field: append('createdAt'),
    context: _context,
  );

  /// Selector for `isA2Version`.
  late final OrderByField<bool> isA2Version = OrderByField(
    field: append('isA2Version'),
    context: _context,
  );

  /// The document ID pseudo-field.
  late final OrderByField<String> documentId = OrderByField(
    field: const DocumentIdNode(),
    context: _context,
  );
}

class UserBikeAggregateBuilder extends AggregateBuilderRoot {
  UserBikeAggregateBuilder({super.field, required AggregateContext context})
    : _context = context;

  final AggregateContext _context;

  /// Selector for `year`.
  late final AggregateFieldSelector<int> year = AggregateFieldSelector(
    field: append('year'),
    context: _context,
  );

  /// Selector for `mileageKm`.
  late final AggregateFieldSelector<int> mileageKm = AggregateFieldSelector(
    field: append('mileageKm'),
    context: _context,
  );

  @override
  int count() => _context.resolve(const CountOperation('count'));
}

class UserBikePipelineSelector extends PipelineFieldNode {
  UserBikePipelineSelector({super.components, super.context});

  /// Selector for `id`.
  late final PipelineField<String> id = PipelineField(
    components: [...components, 'id'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `bikeId`.
  late final PipelineField<String> bikeId = PipelineField(
    components: [...components, 'bikeId'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `brand`.
  late final PipelineField<String> brand = PipelineField(
    components: [...components, 'brand'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `model`.
  late final PipelineField<String> model = PipelineField(
    components: [...components, 'model'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `year`.
  late final PipelineField<int> year = PipelineField(
    components: [...components, 'year'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `mileageKm`.
  late final PipelineField<int> mileageKm = PipelineField(
    components: [...components, 'mileageKm'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `mileageUpdatedAt`.
  late final PipelineField<DateTime?> mileageUpdatedAt = PipelineField(
    components: [...components, 'mileageUpdatedAt'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `createdAt`.
  late final PipelineField<DateTime?> createdAt = PipelineField(
    components: [...components, 'createdAt'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `isA2Version`.
  late final PipelineField<bool> isA2Version = PipelineField(
    components: [...components, 'isA2Version'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );
}

extension UserBikePipelineExtension<S extends FirestoreSchema>
    on
        FirestoreCollection<
          S,
          UserBike,
          UserBikePatchBuilder,
          UserBikeFilterBuilder,
          UserBikeOrderByBuilder,
          UserBikeAggregateBuilder
        > {
  TypedPipeline<UserBike, UserBikePipelineSelector> pipeline() => TypedPipeline(
    ref.firestore.pipeline().collection(ref.path),
    UserBikeFromJson,
    'id',
    (context) => UserBikePipelineSelector(context: context),
  );
}
