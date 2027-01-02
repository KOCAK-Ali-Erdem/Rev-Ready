// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Favorite _$FavoriteFromJson(Map<String, dynamic> json) =>
    _Favorite(id: json['id'] as String, score: (json['score'] as num).toInt());

Map<String, dynamic> _$FavoriteToJson(_Favorite instance) => <String, dynamic>{
  'id': instance.id,
  'score': instance.score,
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

Map<String, dynamic>? FavoriteToJson(Favorite? instance) =>
    instance == null ? null : {'id': instance.id, 'score': instance.score};
Favorite FavoriteFromJson(Map<String, dynamic> json) =>
    Favorite(id: (json['id'] as String), score: (json['score'] as int));

class FavoritePatchBuilder extends PatchBuilder<Favorite> {
  /// Creates a patch builder for `Favorite`.
  FavoritePatchBuilder({super.field});

  /// Patch handle for `score` (document field `score`).
  late final NumericFieldUpdate<int> score = NumericFieldUpdate(
    field: field.append('score'),
    toJson: (value) {
      return value;
    },
  );

  /// Replaces the whole `Favorite` at [field].
  SetOperation set(Favorite value) =>
      SetOperation(field, FavoriteToJson(value));

  /// Deletes the field at [field].
  DeleteOperation delete() => DeleteOperation(field);
}

class FavoriteFilterBuilder extends FilterBuilderRoot {
  FavoriteFilterBuilder({super.field});

  /// Selector for `id`.
  late final FilterField<String, String> id = FilterField<String, String>(
    field: append('id'),
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `score`.
  late final FilterField<int, int> score = FilterField<int, int>(
    field: append('score'),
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

class FavoriteOrderByBuilder extends OrderByBuilderRoot {
  FavoriteOrderByBuilder({super.field, required OrderByContext context})
    : _context = context;

  final OrderByContext _context;

  /// Selector for `id`.
  late final OrderByField<String> id = OrderByField(
    field: append('id'),
    context: _context,
  );

  /// Selector for `score`.
  late final OrderByField<int> score = OrderByField(
    field: append('score'),
    context: _context,
  );

  /// The document ID pseudo-field.
  late final OrderByField<String> documentId = OrderByField(
    field: const DocumentIdNode(),
    context: _context,
  );
}

class FavoriteAggregateBuilder extends AggregateBuilderRoot {
  FavoriteAggregateBuilder({super.field, required AggregateContext context})
    : _context = context;

  final AggregateContext _context;

  /// Selector for `score`.
  late final AggregateFieldSelector<int> score = AggregateFieldSelector(
    field: append('score'),
    context: _context,
  );

  @override
  int count() => _context.resolve(const CountOperation('count'));
}

class FavoritePipelineSelector extends PipelineFieldNode {
  FavoritePipelineSelector({super.components, super.context});

  /// Selector for `id`.
  late final PipelineField<String> id = PipelineField(
    components: [...components, 'id'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );

  /// Selector for `score`.
  late final PipelineField<int> score = PipelineField(
    components: [...components, 'score'],
    context: $ctx,
    toJson: (value) {
      return value;
    },
  );
}

extension FavoritePipelineExtension<S extends FirestoreSchema>
    on
        FirestoreCollection<
          S,
          Favorite,
          FavoritePatchBuilder,
          FavoriteFilterBuilder,
          FavoriteOrderByBuilder,
          FavoriteAggregateBuilder
        > {
  TypedPipeline<Favorite, FavoritePipelineSelector> pipeline() => TypedPipeline(
    ref.firestore.pipeline().collection(ref.path),
    FavoriteFromJson,
    'id',
    (context) => FavoritePipelineSelector(context: context),
  );
}
