// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fraud_case_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FraudCaseModel {

 String get id; String get alertId; String get cardId; FraudCaseStatus get status; DateTime get createdAt;
/// Create a copy of FraudCaseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FraudCaseModelCopyWith<FraudCaseModel> get copyWith => _$FraudCaseModelCopyWithImpl<FraudCaseModel>(this as FraudCaseModel, _$identity);

  /// Serializes this FraudCaseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FraudCaseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.alertId, alertId) || other.alertId == alertId)&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,alertId,cardId,status,createdAt);

@override
String toString() {
  return 'FraudCaseModel(id: $id, alertId: $alertId, cardId: $cardId, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $FraudCaseModelCopyWith<$Res>  {
  factory $FraudCaseModelCopyWith(FraudCaseModel value, $Res Function(FraudCaseModel) _then) = _$FraudCaseModelCopyWithImpl;
@useResult
$Res call({
 String id, String alertId, String cardId, FraudCaseStatus status, DateTime createdAt
});




}
/// @nodoc
class _$FraudCaseModelCopyWithImpl<$Res>
    implements $FraudCaseModelCopyWith<$Res> {
  _$FraudCaseModelCopyWithImpl(this._self, this._then);

  final FraudCaseModel _self;
  final $Res Function(FraudCaseModel) _then;

/// Create a copy of FraudCaseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? alertId = null,Object? cardId = null,Object? status = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,alertId: null == alertId ? _self.alertId : alertId // ignore: cast_nullable_to_non_nullable
as String,cardId: null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FraudCaseStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [FraudCaseModel].
extension FraudCaseModelPatterns on FraudCaseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FraudCaseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FraudCaseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FraudCaseModel value)  $default,){
final _that = this;
switch (_that) {
case _FraudCaseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FraudCaseModel value)?  $default,){
final _that = this;
switch (_that) {
case _FraudCaseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String alertId,  String cardId,  FraudCaseStatus status,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FraudCaseModel() when $default != null:
return $default(_that.id,_that.alertId,_that.cardId,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String alertId,  String cardId,  FraudCaseStatus status,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _FraudCaseModel():
return $default(_that.id,_that.alertId,_that.cardId,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String alertId,  String cardId,  FraudCaseStatus status,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _FraudCaseModel() when $default != null:
return $default(_that.id,_that.alertId,_that.cardId,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FraudCaseModel extends FraudCaseModel {
  const _FraudCaseModel({required this.id, required this.alertId, required this.cardId, required this.status, required this.createdAt}): super._();
  factory _FraudCaseModel.fromJson(Map<String, dynamic> json) => _$FraudCaseModelFromJson(json);

@override final  String id;
@override final  String alertId;
@override final  String cardId;
@override final  FraudCaseStatus status;
@override final  DateTime createdAt;

/// Create a copy of FraudCaseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FraudCaseModelCopyWith<_FraudCaseModel> get copyWith => __$FraudCaseModelCopyWithImpl<_FraudCaseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FraudCaseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FraudCaseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.alertId, alertId) || other.alertId == alertId)&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,alertId,cardId,status,createdAt);

@override
String toString() {
  return 'FraudCaseModel(id: $id, alertId: $alertId, cardId: $cardId, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$FraudCaseModelCopyWith<$Res> implements $FraudCaseModelCopyWith<$Res> {
  factory _$FraudCaseModelCopyWith(_FraudCaseModel value, $Res Function(_FraudCaseModel) _then) = __$FraudCaseModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String alertId, String cardId, FraudCaseStatus status, DateTime createdAt
});




}
/// @nodoc
class __$FraudCaseModelCopyWithImpl<$Res>
    implements _$FraudCaseModelCopyWith<$Res> {
  __$FraudCaseModelCopyWithImpl(this._self, this._then);

  final _FraudCaseModel _self;
  final $Res Function(_FraudCaseModel) _then;

/// Create a copy of FraudCaseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? alertId = null,Object? cardId = null,Object? status = null,Object? createdAt = null,}) {
  return _then(_FraudCaseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,alertId: null == alertId ? _self.alertId : alertId // ignore: cast_nullable_to_non_nullable
as String,cardId: null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FraudCaseStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
