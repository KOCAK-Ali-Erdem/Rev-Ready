// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bike.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Bike _$BikeFromJson(Map<String, dynamic> json) => _Bike(
  id: json['id'] as String,
  brand: json['brand'] as String,
  model: json['model'] as String,
  type: json['type'] as String,
  licences: (json['licences'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  seatHeightMm: (json['seatHeightMm'] as num).toInt(),
  powerKw: (json['powerKw'] as num).toDouble(),
  weightKg: (json['weightKg'] as num).toDouble(),
  engineCc: (json['engineCc'] as num).toInt(),
  hasA2Version: json['hasA2Version'] as bool,
  priceEur: (json['priceEur'] as num?)?.toInt(),
  usedPriceEur: (json['usedPriceEur'] as num?)?.toInt(),
);

Map<String, dynamic> _$BikeToJson(_Bike instance) => <String, dynamic>{
  'id': instance.id,
  'brand': instance.brand,
  'model': instance.model,
  'type': instance.type,
  'licences': instance.licences,
  'seatHeightMm': instance.seatHeightMm,
  'powerKw': instance.powerKw,
  'weightKg': instance.weightKg,
  'engineCc': instance.engineCc,
  'hasA2Version': instance.hasA2Version,
  'priceEur': instance.priceEur,
  'usedPriceEur': instance.usedPriceEur,
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

Map<String, dynamic>? BikeToJson(Bike? instance) => instance == null
    ? null
    : {
        'id': instance.id,
        'brand': instance.brand,
        'model': instance.model,
        'type': instance.type,
        'licences': instance.licences,
        'seatHeightMm': instance.seatHeightMm,
        'powerKw': instance.powerKw,
        'weightKg': instance.weightKg,
        'engineCc': instance.engineCc,
        'hasA2Version': instance.hasA2Version,
        'priceEur': instance.priceEur,
        'usedPriceEur': instance.usedPriceEur,
      };
Bike BikeFromJson(Map<String, dynamic> json) => Bike(
  id: (json['id'] as String),
  brand: (json['brand'] as String),
  model: (json['model'] as String),
  type: (json['type'] as String),
  licences: (json['licences'] as List<dynamic>).cast<String>(),
  seatHeightMm: (json['seatHeightMm'] as int),
  powerKw: (json['powerKw'] as num).toDouble(),
  weightKg: (json['weightKg'] as num).toDouble(),
  engineCc: (json['engineCc'] as int),
  hasA2Version: (json['hasA2Version'] as bool),
  priceEur: json['priceEur'] == null ? null : (json['priceEur'] as int?),
  usedPriceEur: json['usedPriceEur'] == null
      ? null
      : (json['usedPriceEur'] as int?),
);

class BikePatchBuilder extends PatchBuilder<Bike> {
  /// Creates a patch builder for `Bike`.
  BikePatchBuilder({super.field});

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

  /// Patch handle for `type` (document field `type`).
  late final FieldUpdate<String> type = FieldUpdate(
    field: field.append('type'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `licences` (document field `licences`).
  late final ListFieldUpdate<String> licences = ListFieldUpdate(
    field: field.append('licences'),
    toJson: (value) {
      return value;
    },
    elementToJson: (value) {
      return value;
    },
  );

  /// Patch handle for `seatHeightMm` (document field `seatHeightMm`).
  late final NumericFieldUpdate<int> seatHeightMm = NumericFieldUpdate(
    field: field.append('seatHeightMm'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `powerKw` (document field `powerKw`).
  late final NumericFieldUpdate<double> powerKw = NumericFieldUpdate(
    field: field.append('powerKw'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `weightKg` (document field `weightKg`).
  late final NumericFieldUpdate<double> weightKg = NumericFieldUpdate(
    field: field.append('weightKg'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `engineCc` (document field `engineCc`).
  late final NumericFieldUpdate<int> engineCc = NumericFieldUpdate(
    field: field.append('engineCc'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `hasA2Version` (document field `hasA2Version`).
  late final FieldUpdate<bool> hasA2Version = FieldUpdate(
    field: field.append('hasA2Version'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `priceEur` (document field `priceEur`).
  late final FieldUpdate<int?> priceEur = FieldUpdate(
    field: field.append('priceEur'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `usedPriceEur` (document field `usedPriceEur`).
  late final FieldUpdate<int?> usedPriceEur = FieldUpdate(
    field: field.append('usedPriceEur'),
    toJson: (value) {
      return value;
    },
  );

  /// Replaces the whole `Bike` at [field].
  SetOperation set(Bike value) => SetOperation(field, BikeToJson(value));

  /// Deletes the field at [field].
  DeleteOperation delete() => DeleteOperation(field);
}

class BikeFilterBuilder extends FilterBuilderRoot {
  BikeFilterBuilder({super.field});

  /// Selector for `id`.
  late final FilterField<String, String> id = FilterField<String, String>(
    field: append('id'),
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

  /// Selector for `type`.
  late final FilterField<String, String> type = FilterField<String, String>(
    field: append('type'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `licences`.
  late final FilterField<List<String>, String> licences =
      FilterField<List<String>, String>(
        field: append('licences'),
        toJson: (value) {
          return value;
        },
        elementToJson: (value) {
          return value;
        },
      );

  /// Selector for `seatHeightMm`.
  late final FilterField<int, int> seatHeightMm = FilterField<int, int>(
    field: append('seatHeightMm'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `powerKw`.
  late final FilterField<double, double> powerKw = FilterField<double, double>(
    field: append('powerKw'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `weightKg`.
  late final FilterField<double, double> weightKg = FilterField<double, double>(
    field: append('weightKg'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `engineCc`.
  late final FilterField<int, int> engineCc = FilterField<int, int>(
    field: append('engineCc'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `hasA2Version`.
  late final FilterField<bool, bool> hasA2Version = FilterField<bool, bool>(
    field: append('hasA2Version'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `priceEur`.
  late final FilterField<int?, int?> priceEur = FilterField<int?, int?>(
    field: append('priceEur'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `usedPriceEur`.
  late final FilterField<int?, int?> usedPriceEur = FilterField<int?, int?>(
    field: append('usedPriceEur'),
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

class BikeOrderByBuilder extends OrderByBuilderRoot {
  BikeOrderByBuilder({super.field, required OrderByContext context})
    : _context = context;

  final OrderByContext _context;

  /// Selector for `id`.
  late final OrderByField<String> id = OrderByField(
    field: append('id'),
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

  /// Selector for `type`.
  late final OrderByField<String> type = OrderByField(
    field: append('type'),
    context: _context,
  );

  /// Selector for `licences`.
  late final OrderByField<List<String>> licences = OrderByField(
    field: append('licences'),
    context: _context,
  );

  /// Selector for `seatHeightMm`.
  late final OrderByField<int> seatHeightMm = OrderByField(
    field: append('seatHeightMm'),
    context: _context,
  );

  /// Selector for `powerKw`.
  late final OrderByField<double> powerKw = OrderByField(
    field: append('powerKw'),
    context: _context,
  );

  /// Selector for `weightKg`.
  late final OrderByField<double> weightKg = OrderByField(
    field: append('weightKg'),
    context: _context,
  );

  /// Selector for `engineCc`.
  late final OrderByField<int> engineCc = OrderByField(
    field: append('engineCc'),
    context: _context,
  );

  /// Selector for `hasA2Version`.
  late final OrderByField<bool> hasA2Version = OrderByField(
    field: append('hasA2Version'),
    context: _context,
  );

  /// Selector for `priceEur`.
  late final OrderByField<int?> priceEur = OrderByField(
    field: append('priceEur'),
    context: _context,
  );

  /// Selector for `usedPriceEur`.
  late final OrderByField<int?> usedPriceEur = OrderByField(
    field: append('usedPriceEur'),
    context: _context,
  );

  /// The document ID pseudo-field.
  late final OrderByField<String> documentId = OrderByField(
    field: const DocumentIdNode(),
    context: _context,
  );
}

class BikeAggregateBuilder extends AggregateBuilderRoot {
  BikeAggregateBuilder({super.field, required AggregateContext context})
    : _context = context;

  final AggregateContext _context;

  /// Selector for `seatHeightMm`.
  late final AggregateFieldSelector<int> seatHeightMm = AggregateFieldSelector(
    field: append('seatHeightMm'),
    context: _context,
  );

  /// Selector for `powerKw`.
  late final AggregateFieldSelector<double> powerKw = AggregateFieldSelector(
    field: append('powerKw'),
    context: _context,
  );

  /// Selector for `weightKg`.
  late final AggregateFieldSelector<double> weightKg = AggregateFieldSelector(
    field: append('weightKg'),
    context: _context,
  );

  /// Selector for `engineCc`.
  late final AggregateFieldSelector<int> engineCc = AggregateFieldSelector(
    field: append('engineCc'),
    context: _context,
  );

  /// Selector for `priceEur`.
  late final AggregateFieldSelector<int?> priceEur = AggregateFieldSelector(
    field: append('priceEur'),
    context: _context,
  );

  /// Selector for `usedPriceEur`.
  late final AggregateFieldSelector<int?> usedPriceEur = AggregateFieldSelector(
    field: append('usedPriceEur'),
    context: _context,
  );

  @override
  int count() => _context.resolve(const CountOperation('count'));
}

class BikePipelineSelector extends PipelineFieldNode {
  BikePipelineSelector({super.components, super.context});

  /// Selector for `id`.
  late final PipelineField<String> id = PipelineField(
    components: [...components, 'id'],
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

  /// Selector for `type`.
  late final PipelineField<String> type = PipelineField(
    components: [...components, 'type'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `licences`.
  late final PipelineField<List<String>> licences = PipelineField(
    components: [...components, 'licences'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `seatHeightMm`.
  late final PipelineField<int> seatHeightMm = PipelineField(
    components: [...components, 'seatHeightMm'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `powerKw`.
  late final PipelineField<double> powerKw = PipelineField(
    components: [...components, 'powerKw'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `weightKg`.
  late final PipelineField<double> weightKg = PipelineField(
    components: [...components, 'weightKg'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `engineCc`.
  late final PipelineField<int> engineCc = PipelineField(
    components: [...components, 'engineCc'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `hasA2Version`.
  late final PipelineField<bool> hasA2Version = PipelineField(
    components: [...components, 'hasA2Version'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `priceEur`.
  late final PipelineField<int?> priceEur = PipelineField(
    components: [...components, 'priceEur'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `usedPriceEur`.
  late final PipelineField<int?> usedPriceEur = PipelineField(
    components: [...components, 'usedPriceEur'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );
}

extension BikePipelineExtension<S extends FirestoreSchema>
    on
        FirestoreCollection<
          S,
          Bike,
          BikePatchBuilder,
          BikeFilterBuilder,
          BikeOrderByBuilder,
          BikeAggregateBuilder
        > {
  TypedPipeline<Bike, BikePipelineSelector> pipeline() => TypedPipeline(
    ref.firestore.pipeline().collection(ref.path),
    BikeFromJson,
    'id',
    (context) => BikePipelineSelector(context: context),
  );
}
