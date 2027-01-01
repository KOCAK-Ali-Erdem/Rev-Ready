// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mileage_reading.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MileageReading {

@DocumentIdField() String get id; DateTime get date; int get mileageKm;
/// Create a copy of MileageReading
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MileageReadingCopyWith<MileageReading> get copyWith => _$MileageReadingCopyWithImpl<MileageReading>(this as MileageReading, _$identity);

  /// Serializes this MileageReading to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MileageReading;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MileageReading&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.mileageKm, _this.mileageKm) || other.mileageKm == _this.mileageKm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MileageReading;
  return Object.hash(runtimeType,_this.id,_this.date,_this.mileageKm);
}

@override
String toString() {
  final _this = this as MileageReading;
  return 'MileageReading(id: ${_this.id}, date: ${_this.date}, mileageKm: ${_this.mileageKm})';
}


}

/// @nodoc
abstract mixin class $MileageReadingCopyWith<$Res>  {
  factory $MileageReadingCopyWith(MileageReading value, $Res Function(MileageReading) _then) = _$MileageReadingCopyWithImpl;
@useResult
$Res call({
@DocumentIdField() String id, DateTime date, int mileageKm
});




}
/// @nodoc
class _$MileageReadingCopyWithImpl<$Res>
    implements $MileageReadingCopyWith<$Res> {
  _$MileageReadingCopyWithImpl(this._self, this._then);

  final MileageReading _self;
  final $Res Function(MileageReading) _then;

/// Create a copy of MileageReading
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? mileageKm = null,}) {
  return _then(MileageReading(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,mileageKm: null == mileageKm ? _self.mileageKm : mileageKm // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MileageReading].
extension MileageReadingPatterns on MileageReading {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MileageReading value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MileageReading() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MileageReading value)  $default,){
final _that = this;
switch (_that) {
case _MileageReading():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MileageReading value)?  $default,){
final _that = this;
switch (_that) {
case _MileageReading() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  DateTime date,  int mileageKm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MileageReading() when $default != null:
return $default(_that.id,_that.date,_that.mileageKm);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  DateTime date,  int mileageKm)  $default,) {final _that = this;
switch (_that) {
case _MileageReading():
return $default(_that.id,_that.date,_that.mileageKm);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DocumentIdField()  String id,  DateTime date,  int mileageKm)?  $default,) {final _that = this;
switch (_that) {
case _MileageReading() when $default != null:
return $default(_that.id,_that.date,_that.mileageKm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MileageReading implements MileageReading {
  const _MileageReading({@DocumentIdField() required this.id, required this.date, required this.mileageKm});
  factory _MileageReading.fromJson(Map<String, dynamic> json) => _$MileageReadingFromJson(json);

@override@DocumentIdField() final  String id;
@override final  DateTime date;
@override final  int mileageKm;

/// Create a copy of MileageReading
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MileageReadingCopyWith<_MileageReading> get copyWith => __$MileageReadingCopyWithImpl<_MileageReading>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MileageReadingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MileageReading&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.mileageKm, mileageKm) || other.mileageKm == mileageKm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,mileageKm);
}

@override
String toString() {
    return 'MileageReading(id: $id, date: $date, mileageKm: $mileageKm)';
}


}

/// @nodoc
abstract mixin class _$MileageReadingCopyWith<$Res> implements $MileageReadingCopyWith<$Res> {
  factory _$MileageReadingCopyWith(_MileageReading value, $Res Function(_MileageReading) _then) = __$MileageReadingCopyWithImpl;
@override @useResult
$Res call({
@DocumentIdField() String id, DateTime date, int mileageKm
});




}
/// @nodoc
class __$MileageReadingCopyWithImpl<$Res>
    implements _$MileageReadingCopyWith<$Res> {
  __$MileageReadingCopyWithImpl(this._self, this._then);

  final _MileageReading _self;
  final $Res Function(_MileageReading) _then;

/// Create a copy of MileageReading
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? mileageKm = null,}) {
  return _then(_MileageReading(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,mileageKm: null == mileageKm ? _self.mileageKm : mileageKm // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
