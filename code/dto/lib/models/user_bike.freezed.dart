// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_bike.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserBike {

@DocumentIdField() String get id; String get bikeId; String get brand; String get model; int get year; int get mileageKm; DateTime? get mileageUpdatedAt; DateTime? get createdAt; bool get isA2Version;
/// Create a copy of UserBike
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserBikeCopyWith<UserBike> get copyWith => _$UserBikeCopyWithImpl<UserBike>(this as UserBike, _$identity);

  /// Serializes this UserBike to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserBike;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserBike&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.bikeId, _this.bikeId) || other.bikeId == _this.bikeId)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.mileageKm, _this.mileageKm) || other.mileageKm == _this.mileageKm)&&(identical(other.mileageUpdatedAt, _this.mileageUpdatedAt) || other.mileageUpdatedAt == _this.mileageUpdatedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.isA2Version, _this.isA2Version) || other.isA2Version == _this.isA2Version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserBike;
  return Object.hash(runtimeType,_this.id,_this.bikeId,_this.brand,_this.model,_this.year,_this.mileageKm,_this.mileageUpdatedAt,_this.createdAt,_this.isA2Version);
}

@override
String toString() {
  final _this = this as UserBike;
  return 'UserBike(id: ${_this.id}, bikeId: ${_this.bikeId}, brand: ${_this.brand}, model: ${_this.model}, year: ${_this.year}, mileageKm: ${_this.mileageKm}, mileageUpdatedAt: ${_this.mileageUpdatedAt}, createdAt: ${_this.createdAt}, isA2Version: ${_this.isA2Version})';
}


}

/// @nodoc
abstract mixin class $UserBikeCopyWith<$Res>  {
  factory $UserBikeCopyWith(UserBike value, $Res Function(UserBike) _then) = _$UserBikeCopyWithImpl;
@useResult
$Res call({
@DocumentIdField() String id, String bikeId, String brand, String model, int year, int mileageKm, DateTime? mileageUpdatedAt, DateTime? createdAt, bool isA2Version
});




}
/// @nodoc
class _$UserBikeCopyWithImpl<$Res>
    implements $UserBikeCopyWith<$Res> {
  _$UserBikeCopyWithImpl(this._self, this._then);

  final UserBike _self;
  final $Res Function(UserBike) _then;

/// Create a copy of UserBike
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bikeId = null,Object? brand = null,Object? model = null,Object? year = null,Object? mileageKm = null,Object? mileageUpdatedAt = freezed,Object? createdAt = freezed,Object? isA2Version = null,}) {
  return _then(UserBike(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bikeId: null == bikeId ? _self.bikeId : bikeId // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,mileageKm: null == mileageKm ? _self.mileageKm : mileageKm // ignore: cast_nullable_to_non_nullable
as int,mileageUpdatedAt: freezed == mileageUpdatedAt ? _self.mileageUpdatedAt : mileageUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isA2Version: null == isA2Version ? _self.isA2Version : isA2Version // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserBike].
extension UserBikePatterns on UserBike {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserBike value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserBike() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserBike value)  $default,){
final _that = this;
switch (_that) {
case _UserBike():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserBike value)?  $default,){
final _that = this;
switch (_that) {
case _UserBike() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String bikeId,  String brand,  String model,  int year,  int mileageKm,  DateTime? mileageUpdatedAt,  DateTime? createdAt,  bool isA2Version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserBike() when $default != null:
return $default(_that.id,_that.bikeId,_that.brand,_that.model,_that.year,_that.mileageKm,_that.mileageUpdatedAt,_that.createdAt,_that.isA2Version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String bikeId,  String brand,  String model,  int year,  int mileageKm,  DateTime? mileageUpdatedAt,  DateTime? createdAt,  bool isA2Version)  $default,) {final _that = this;
switch (_that) {
case _UserBike():
return $default(_that.id,_that.bikeId,_that.brand,_that.model,_that.year,_that.mileageKm,_that.mileageUpdatedAt,_that.createdAt,_that.isA2Version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DocumentIdField()  String id,  String bikeId,  String brand,  String model,  int year,  int mileageKm,  DateTime? mileageUpdatedAt,  DateTime? createdAt,  bool isA2Version)?  $default,) {final _that = this;
switch (_that) {
case _UserBike() when $default != null:
return $default(_that.id,_that.bikeId,_that.brand,_that.model,_that.year,_that.mileageKm,_that.mileageUpdatedAt,_that.createdAt,_that.isA2Version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserBike implements UserBike {
  const _UserBike({@DocumentIdField() required this.id, required this.bikeId, required this.brand, required this.model, required this.year, required this.mileageKm, this.mileageUpdatedAt, this.createdAt, this.isA2Version = false});
  factory _UserBike.fromJson(Map<String, dynamic> json) => _$UserBikeFromJson(json);

@override@DocumentIdField() final  String id;
@override final  String bikeId;
@override final  String brand;
@override final  String model;
@override final  int year;
@override final  int mileageKm;
@override final  DateTime? mileageUpdatedAt;
@override final  DateTime? createdAt;
@override@JsonKey() final  bool isA2Version;

/// Create a copy of UserBike
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserBikeCopyWith<_UserBike> get copyWith => __$UserBikeCopyWithImpl<_UserBike>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserBikeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserBike&&(identical(other.id, id) || other.id == id)&&(identical(other.bikeId, bikeId) || other.bikeId == bikeId)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.year, year) || other.year == year)&&(identical(other.mileageKm, mileageKm) || other.mileageKm == mileageKm)&&(identical(other.mileageUpdatedAt, mileageUpdatedAt) || other.mileageUpdatedAt == mileageUpdatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isA2Version, isA2Version) || other.isA2Version == isA2Version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,bikeId,brand,model,year,mileageKm,mileageUpdatedAt,createdAt,isA2Version);
}

@override
String toString() {
    return 'UserBike(id: $id, bikeId: $bikeId, brand: $brand, model: $model, year: $year, mileageKm: $mileageKm, mileageUpdatedAt: $mileageUpdatedAt, createdAt: $createdAt, isA2Version: $isA2Version)';
}


}

/// @nodoc
abstract mixin class _$UserBikeCopyWith<$Res> implements $UserBikeCopyWith<$Res> {
  factory _$UserBikeCopyWith(_UserBike value, $Res Function(_UserBike) _then) = __$UserBikeCopyWithImpl;
@override @useResult
$Res call({
@DocumentIdField() String id, String bikeId, String brand, String model, int year, int mileageKm, DateTime? mileageUpdatedAt, DateTime? createdAt, bool isA2Version
});




}
/// @nodoc
class __$UserBikeCopyWithImpl<$Res>
    implements _$UserBikeCopyWith<$Res> {
  __$UserBikeCopyWithImpl(this._self, this._then);

  final _UserBike _self;
  final $Res Function(_UserBike) _then;

/// Create a copy of UserBike
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bikeId = null,Object? brand = null,Object? model = null,Object? year = null,Object? mileageKm = null,Object? mileageUpdatedAt = freezed,Object? createdAt = freezed,Object? isA2Version = null,}) {
  return _then(_UserBike(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bikeId: null == bikeId ? _self.bikeId : bikeId // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,mileageKm: null == mileageKm ? _self.mileageKm : mileageKm // ignore: cast_nullable_to_non_nullable
as int,mileageUpdatedAt: freezed == mileageUpdatedAt ? _self.mileageUpdatedAt : mileageUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isA2Version: null == isA2Version ? _self.isA2Version : isA2Version // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
