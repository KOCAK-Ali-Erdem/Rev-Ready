// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bike.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Bike {

@DocumentIdField() String get id; String get brand; String get model; String get type; List<String> get licences; int get seatHeightMm; double get powerKw; double get weightKg; int get engineCc; bool get hasA2Version; int? get priceEur; int? get usedPriceEur;
/// Create a copy of Bike
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BikeCopyWith<Bike> get copyWith => _$BikeCopyWithImpl<Bike>(this as Bike, _$identity);

  /// Serializes this Bike to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Bike;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bike&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.licences, _this.licences)&&(identical(other.seatHeightMm, _this.seatHeightMm) || other.seatHeightMm == _this.seatHeightMm)&&(identical(other.powerKw, _this.powerKw) || other.powerKw == _this.powerKw)&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&(identical(other.engineCc, _this.engineCc) || other.engineCc == _this.engineCc)&&(identical(other.hasA2Version, _this.hasA2Version) || other.hasA2Version == _this.hasA2Version)&&(identical(other.priceEur, _this.priceEur) || other.priceEur == _this.priceEur)&&(identical(other.usedPriceEur, _this.usedPriceEur) || other.usedPriceEur == _this.usedPriceEur));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Bike;
  return Object.hash(runtimeType,_this.id,_this.brand,_this.model,_this.type,const DeepCollectionEquality().hash(_this.licences),_this.seatHeightMm,_this.powerKw,_this.weightKg,_this.engineCc,_this.hasA2Version,_this.priceEur,_this.usedPriceEur);
}

@override
String toString() {
  final _this = this as Bike;
  return 'Bike(id: ${_this.id}, brand: ${_this.brand}, model: ${_this.model}, type: ${_this.type}, licences: ${_this.licences}, seatHeightMm: ${_this.seatHeightMm}, powerKw: ${_this.powerKw}, weightKg: ${_this.weightKg}, engineCc: ${_this.engineCc}, hasA2Version: ${_this.hasA2Version}, priceEur: ${_this.priceEur}, usedPriceEur: ${_this.usedPriceEur})';
}


}

/// @nodoc
abstract mixin class $BikeCopyWith<$Res>  {
  factory $BikeCopyWith(Bike value, $Res Function(Bike) _then) = _$BikeCopyWithImpl;
@useResult
$Res call({
@DocumentIdField() String id, String brand, String model, String type, List<String> licences, int seatHeightMm, double powerKw, double weightKg, int engineCc, bool hasA2Version, int? priceEur, int? usedPriceEur
});




}
/// @nodoc
class _$BikeCopyWithImpl<$Res>
    implements $BikeCopyWith<$Res> {
  _$BikeCopyWithImpl(this._self, this._then);

  final Bike _self;
  final $Res Function(Bike) _then;

/// Create a copy of Bike
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? brand = null,Object? model = null,Object? type = null,Object? licences = null,Object? seatHeightMm = null,Object? powerKw = null,Object? weightKg = null,Object? engineCc = null,Object? hasA2Version = null,Object? priceEur = freezed,Object? usedPriceEur = freezed,}) {
  return _then(Bike(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,licences: null == licences ? _self.licences : licences // ignore: cast_nullable_to_non_nullable
as List<String>,seatHeightMm: null == seatHeightMm ? _self.seatHeightMm : seatHeightMm // ignore: cast_nullable_to_non_nullable
as int,powerKw: null == powerKw ? _self.powerKw : powerKw // ignore: cast_nullable_to_non_nullable
as double,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,engineCc: null == engineCc ? _self.engineCc : engineCc // ignore: cast_nullable_to_non_nullable
as int,hasA2Version: null == hasA2Version ? _self.hasA2Version : hasA2Version // ignore: cast_nullable_to_non_nullable
as bool,priceEur: freezed == priceEur ? _self.priceEur : priceEur // ignore: cast_nullable_to_non_nullable
as int?,usedPriceEur: freezed == usedPriceEur ? _self.usedPriceEur : usedPriceEur // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Bike].
extension BikePatterns on Bike {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Bike value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Bike() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Bike value)  $default,){
final _that = this;
switch (_that) {
case _Bike():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Bike value)?  $default,){
final _that = this;
switch (_that) {
case _Bike() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String brand,  String model,  String type,  List<String> licences,  int seatHeightMm,  double powerKw,  double weightKg,  int engineCc,  bool hasA2Version,  int? priceEur,  int? usedPriceEur)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bike() when $default != null:
return $default(_that.id,_that.brand,_that.model,_that.type,_that.licences,_that.seatHeightMm,_that.powerKw,_that.weightKg,_that.engineCc,_that.hasA2Version,_that.priceEur,_that.usedPriceEur);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DocumentIdField()  String id,  String brand,  String model,  String type,  List<String> licences,  int seatHeightMm,  double powerKw,  double weightKg,  int engineCc,  bool hasA2Version,  int? priceEur,  int? usedPriceEur)  $default,) {final _that = this;
switch (_that) {
case _Bike():
return $default(_that.id,_that.brand,_that.model,_that.type,_that.licences,_that.seatHeightMm,_that.powerKw,_that.weightKg,_that.engineCc,_that.hasA2Version,_that.priceEur,_that.usedPriceEur);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DocumentIdField()  String id,  String brand,  String model,  String type,  List<String> licences,  int seatHeightMm,  double powerKw,  double weightKg,  int engineCc,  bool hasA2Version,  int? priceEur,  int? usedPriceEur)?  $default,) {final _that = this;
switch (_that) {
case _Bike() when $default != null:
return $default(_that.id,_that.brand,_that.model,_that.type,_that.licences,_that.seatHeightMm,_that.powerKw,_that.weightKg,_that.engineCc,_that.hasA2Version,_that.priceEur,_that.usedPriceEur);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Bike implements Bike {
  const _Bike({@DocumentIdField() required this.id, required this.brand, required this.model, required this.type, required  List<String> licences, required this.seatHeightMm, required this.powerKw, required this.weightKg, required this.engineCc, required this.hasA2Version, this.priceEur, this.usedPriceEur}): _licences = licences;
  factory _Bike.fromJson(Map<String, dynamic> json) => _$BikeFromJson(json);

@override@DocumentIdField() final  String id;
@override final  String brand;
@override final  String model;
@override final  String type;
 final  List<String> _licences;
@override List<String> get licences {
  if (_licences is EqualUnmodifiableListView) return _licences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_licences);
}

@override final  int seatHeightMm;
@override final  double powerKw;
@override final  double weightKg;
@override final  int engineCc;
@override final  bool hasA2Version;
@override final  int? priceEur;
@override final  int? usedPriceEur;

/// Create a copy of Bike
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BikeCopyWith<_Bike> get copyWith => __$BikeCopyWithImpl<_Bike>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BikeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Bike&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.licences, _licences)&&(identical(other.seatHeightMm, seatHeightMm) || other.seatHeightMm == seatHeightMm)&&(identical(other.powerKw, powerKw) || other.powerKw == powerKw)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.engineCc, engineCc) || other.engineCc == engineCc)&&(identical(other.hasA2Version, hasA2Version) || other.hasA2Version == hasA2Version)&&(identical(other.priceEur, priceEur) || other.priceEur == priceEur)&&(identical(other.usedPriceEur, usedPriceEur) || other.usedPriceEur == usedPriceEur));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,brand,model,type,const DeepCollectionEquality().hash(_licences),seatHeightMm,powerKw,weightKg,engineCc,hasA2Version,priceEur,usedPriceEur);
}

@override
String toString() {
    return 'Bike(id: $id, brand: $brand, model: $model, type: $type, licences: $licences, seatHeightMm: $seatHeightMm, powerKw: $powerKw, weightKg: $weightKg, engineCc: $engineCc, hasA2Version: $hasA2Version, priceEur: $priceEur, usedPriceEur: $usedPriceEur)';
}


}

/// @nodoc
abstract mixin class _$BikeCopyWith<$Res> implements $BikeCopyWith<$Res> {
  factory _$BikeCopyWith(_Bike value, $Res Function(_Bike) _then) = __$BikeCopyWithImpl;
@override @useResult
$Res call({
@DocumentIdField() String id, String brand, String model, String type, List<String> licences, int seatHeightMm, double powerKw, double weightKg, int engineCc, bool hasA2Version, int? priceEur, int? usedPriceEur
});




}
/// @nodoc
class __$BikeCopyWithImpl<$Res>
    implements _$BikeCopyWith<$Res> {
  __$BikeCopyWithImpl(this._self, this._then);

  final _Bike _self;
  final $Res Function(_Bike) _then;

/// Create a copy of Bike
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? brand = null,Object? model = null,Object? type = null,Object? licences = null,Object? seatHeightMm = null,Object? powerKw = null,Object? weightKg = null,Object? engineCc = null,Object? hasA2Version = null,Object? priceEur = freezed,Object? usedPriceEur = freezed,}) {
  return _then(_Bike(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,licences: null == licences ? _self._licences : licences // ignore: cast_nullable_to_non_nullable
as List<String>,seatHeightMm: null == seatHeightMm ? _self.seatHeightMm : seatHeightMm // ignore: cast_nullable_to_non_nullable
as int,powerKw: null == powerKw ? _self.powerKw : powerKw // ignore: cast_nullable_to_non_nullable
as double,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,engineCc: null == engineCc ? _self.engineCc : engineCc // ignore: cast_nullable_to_non_nullable
as int,hasA2Version: null == hasA2Version ? _self.hasA2Version : hasA2Version // ignore: cast_nullable_to_non_nullable
as bool,priceEur: freezed == priceEur ? _self.priceEur : priceEur // ignore: cast_nullable_to_non_nullable
as int?,usedPriceEur: freezed == usedPriceEur ? _self.usedPriceEur : usedPriceEur // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
