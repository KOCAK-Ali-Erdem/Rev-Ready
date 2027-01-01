// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mileage_reading.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MileageReading _$MileageReadingFromJson(Map<String, dynamic> json) =>
    _MileageReading(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      mileageKm: (json['mileageKm'] as num).toInt(),
    );

Map<String, dynamic> _$MileageReadingToJson(_MileageReading instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date.toIso8601String(),
      'mileageKm': instance.mileageKm,
    };

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

Map<String, dynamic>? MileageReadingToJson(MileageReading? instance) =>
    instance == null
    ? null
    : {
        'id': instance.id,
        'date': instance.date,
        'mileageKm': instance.mileageKm,
      };
MileageReading MileageReadingFromJson(Map<String, dynamic> json) =>
    MileageReading(
      id: (json['id'] as String),
      date: dateTimeFromJson(json['date']),
      mileageKm: (json['mileageKm'] as int),
    );

class MileageReadingPatchBuilder extends PatchBuilder<MileageReading> {
  /// Creates a patch builder for `MileageReading`.
  MileageReadingPatchBuilder({super.field});

  /// Patch handle for `date` (document field `date`).
  late final DateTimeFieldUpdate date = DateTimeFieldUpdate(
    field: field.append('date'),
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

  /// Replaces the whole `MileageReading` at [field].
  SetOperation set(MileageReading value) =>
      SetOperation(field, MileageReadingToJson(value));

  /// Deletes the field at [field].
  DeleteOperation delete() => DeleteOperation(field);
}

class MileageReadingFilterBuilder extends FilterBuilderRoot {
  MileageReadingFilterBuilder({super.field});

  /// Selector for `id`.
  late final FilterField<String, String> id = FilterField<String, String>(
    field: append('id'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `date`.
  late final FilterField<DateTime, DateTime> date =
      FilterField<DateTime, DateTime>(
        field: append('date'),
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

  /// The document ID pseudo-field.
  late final FilterField<String, String> documentId =
      FilterField<String, String>(
        field: const DocumentIdNode(),
        toJson: (value) {
          return value;
        },
      );
}

class MileageReadingOrderByBuilder extends OrderByBuilderRoot {
  MileageReadingOrderByBuilder({super.field, required OrderByContext context})
    : _context = context;

  final OrderByContext _context;

  /// Selector for `id`.
  late final OrderByField<String> id = OrderByField(
    field: append('id'),
    context: _context,
  );

  /// Selector for `date`.
  late final OrderByField<DateTime> date = OrderByField(
    field: append('date'),
    context: _context,
  );

  /// Selector for `mileageKm`.
  late final OrderByField<int> mileageKm = OrderByField(
    field: append('mileageKm'),
    context: _context,
  );

  /// The document ID pseudo-field.
  late final OrderByField<String> documentId = OrderByField(
    field: const DocumentIdNode(),
    context: _context,
  );
}

class MileageReadingAggregateBuilder extends AggregateBuilderRoot {
  MileageReadingAggregateBuilder({
    super.field,
    required AggregateContext context,
  }) : _context = context;

  final AggregateContext _context;

  /// Selector for `mileageKm`.
  late final AggregateFieldSelector<int> mileageKm = AggregateFieldSelector(
    field: append('mileageKm'),
    context: _context,
  );

  @override
  int count() => _context.resolve(const CountOperation('count'));
}

class MileageReadingPipelineSelector extends PipelineFieldNode {
  MileageReadingPipelineSelector({super.components, super.context});

  /// Selector for `id`.
  late final PipelineField<String> id = PipelineField(
    components: [...components, 'id'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `date`.
  late final PipelineField<DateTime> date = PipelineField(
    components: [...components, 'date'],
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
}

extension MileageReadingPipelineExtension<S extends FirestoreSchema>
    on
        FirestoreCollection<
          S,
          MileageReading,
          MileageReadingPatchBuilder,
          MileageReadingFilterBuilder,
          MileageReadingOrderByBuilder,
          MileageReadingAggregateBuilder
        > {
  TypedPipeline<MileageReading, MileageReadingPipelineSelector> pipeline() =>
      TypedPipeline(
        ref.firestore.pipeline().collection(ref.path),
        MileageReadingFromJson,
        'id',
        (context) => MileageReadingPipelineSelector(context: context),
      );
}
