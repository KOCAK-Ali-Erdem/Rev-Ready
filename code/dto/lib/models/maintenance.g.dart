// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Maintenance _$MaintenanceFromJson(Map<String, dynamic> json) => _Maintenance(
  id: json['id'] as String,
  type: $enumDecode(_$MaintenanceTypeEnumMap, json['type']),
  date: DateTime.parse(json['date'] as String),
  mileageKm: (json['mileageKm'] as num).toInt(),
  costEur: (json['costEur'] as num?)?.toInt(),
  description: json['description'] as String?,
);

Map<String, dynamic> _$MaintenanceToJson(_Maintenance instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$MaintenanceTypeEnumMap[instance.type]!,
      'date': instance.date.toIso8601String(),
      'mileageKm': instance.mileageKm,
      'costEur': instance.costEur,
      'description': instance.description,
    };

const _$MaintenanceTypeEnumMap = {
  MaintenanceType.oil: 'oil',
  MaintenanceType.tires: 'tires',
  MaintenanceType.brakeFluid: 'brakeFluid',
  MaintenanceType.chain: 'chain',
  MaintenanceType.coolant: 'coolant',
  MaintenanceType.airFilter: 'airFilter',
  MaintenanceType.sparkPlugs: 'sparkPlugs',
  MaintenanceType.valves: 'valves',
  MaintenanceType.other: 'other',
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

Map<String, dynamic>? MaintenanceToJson(Maintenance? instance) =>
    instance == null
    ? null
    : {
        'id': instance.id,
        'type': _$MaintenanceMaintenanceTypeToJson(instance.type),
        'date': instance.date,
        'mileageKm': instance.mileageKm,
        'costEur': instance.costEur,
        'description': instance.description,
      };
Maintenance MaintenanceFromJson(Map<String, dynamic> json) => Maintenance(
  id: (json['id'] as String),
  type: _$MaintenanceMaintenanceTypeFromJson(json['type']),
  date: dateTimeFromJson(json['date']),
  mileageKm: (json['mileageKm'] as int),
  costEur: json['costEur'] == null ? null : (json['costEur'] as int?),
  description: json['description'] == null
      ? null
      : (json['description'] as String?),
);
Object? _$MaintenanceMaintenanceTypeToJson(MaintenanceType? value) =>
    value == null
    ? null
    : {
        MaintenanceType.oil: 'oil',
        MaintenanceType.tires: 'tires',
        MaintenanceType.brakeFluid: 'brakeFluid',
        MaintenanceType.chain: 'chain',
        MaintenanceType.coolant: 'coolant',
        MaintenanceType.airFilter: 'airFilter',
        MaintenanceType.sparkPlugs: 'sparkPlugs',
        MaintenanceType.valves: 'valves',
        MaintenanceType.other: 'other',
      }[value];
MaintenanceType _$MaintenanceMaintenanceTypeFromJson(Object? value) {
  return switch (value) {
    'oil' => MaintenanceType.oil,
    'tires' => MaintenanceType.tires,
    'brakeFluid' => MaintenanceType.brakeFluid,
    'chain' => MaintenanceType.chain,
    'coolant' => MaintenanceType.coolant,
    'airFilter' => MaintenanceType.airFilter,
    'sparkPlugs' => MaintenanceType.sparkPlugs,
    'valves' => MaintenanceType.valves,
    'other' => MaintenanceType.other,
    _ => throw ArgumentError("Unknown enum value for MaintenanceType"),
  };
}

class MaintenancePatchBuilder extends PatchBuilder<Maintenance> {
  /// Creates a patch builder for `Maintenance`.
  MaintenancePatchBuilder({super.field});

  /// Patch handle for `type` (document field `type`).
  late final FieldUpdate<MaintenanceType> type = FieldUpdate(
    field: field.append('type'),
    toJson: (value) {
      return _$MaintenanceMaintenanceTypeToJson(value);
    },
  );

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

  /// Patch handle for `costEur` (document field `costEur`).
  late final FieldUpdate<int?> costEur = FieldUpdate(
    field: field.append('costEur'),
    toJson: (value) {
      return value;
    },
  );

  /// Patch handle for `description` (document field `description`).
  late final FieldUpdate<String?> description = FieldUpdate(
    field: field.append('description'),
    toJson: (value) {
      return value;
    },
  );

  /// Replaces the whole `Maintenance` at [field].
  SetOperation set(Maintenance value) =>
      SetOperation(field, MaintenanceToJson(value));

  /// Deletes the field at [field].
  DeleteOperation delete() => DeleteOperation(field);
}

class MaintenanceFilterBuilder extends FilterBuilderRoot {
  MaintenanceFilterBuilder({super.field});

  /// Selector for `id`.
  late final FilterField<String, String> id = FilterField<String, String>(
    field: append('id'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `type`.
  late final FilterField<MaintenanceType, MaintenanceType> type =
      FilterField<MaintenanceType, MaintenanceType>(
        field: append('type'),
        toJson: (value) {
          return _$MaintenanceMaintenanceTypeToJson(value);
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

  /// Selector for `costEur`.
  late final FilterField<int?, int?> costEur = FilterField<int?, int?>(
    field: append('costEur'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `description`.
  late final FilterField<String?, String?> description =
      FilterField<String?, String?>(
        field: append('description'),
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

class MaintenanceOrderByBuilder extends OrderByBuilderRoot {
  MaintenanceOrderByBuilder({super.field, required OrderByContext context})
    : _context = context;

  final OrderByContext _context;

  /// Selector for `id`.
  late final OrderByField<String> id = OrderByField(
    field: append('id'),
    context: _context,
  );

  /// Selector for `type`.
  late final OrderByField<MaintenanceType> type = OrderByField(
    field: append('type'),
    context: _context,
    defaultValue: MaintenanceType.values.first,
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

  /// Selector for `costEur`.
  late final OrderByField<int?> costEur = OrderByField(
    field: append('costEur'),
    context: _context,
  );

  /// Selector for `description`.
  late final OrderByField<String?> description = OrderByField(
    field: append('description'),
    context: _context,
  );

  /// The document ID pseudo-field.
  late final OrderByField<String> documentId = OrderByField(
    field: const DocumentIdNode(),
    context: _context,
  );
}

class MaintenanceAggregateBuilder extends AggregateBuilderRoot {
  MaintenanceAggregateBuilder({super.field, required AggregateContext context})
    : _context = context;

  final AggregateContext _context;

  /// Selector for `mileageKm`.
  late final AggregateFieldSelector<int> mileageKm = AggregateFieldSelector(
    field: append('mileageKm'),
    context: _context,
  );

  /// Selector for `costEur`.
  late final AggregateFieldSelector<int?> costEur = AggregateFieldSelector(
    field: append('costEur'),
    context: _context,
  );

  @override
  int count() => _context.resolve(const CountOperation('count'));
}

class MaintenancePipelineSelector extends PipelineFieldNode {
  MaintenancePipelineSelector({super.components, super.context});

  /// Selector for `id`.
  late final PipelineField<String> id = PipelineField(
    components: [...components, 'id'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `type`.
  late final PipelineField<MaintenanceType> type = PipelineField(
    components: [...components, 'type'],
    context: $ctx,
    toJson: (value) {
      return _$MaintenanceMaintenanceTypeToJson(value);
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

  /// Selector for `costEur`.
  late final PipelineField<int?> costEur = PipelineField(
    components: [...components, 'costEur'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `description`.
  late final PipelineField<String?> description = PipelineField(
    components: [...components, 'description'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );
}

extension MaintenancePipelineExtension<S extends FirestoreSchema>
    on
        FirestoreCollection<
          S,
          Maintenance,
          MaintenancePatchBuilder,
          MaintenanceFilterBuilder,
          MaintenanceOrderByBuilder,
          MaintenanceAggregateBuilder
        > {
  TypedPipeline<Maintenance, MaintenancePipelineSelector> pipeline() =>
      TypedPipeline(
        ref.firestore.pipeline().collection(ref.path),
        MaintenanceFromJson,
        'id',
        (context) => MaintenancePipelineSelector(context: context),
      );
}
