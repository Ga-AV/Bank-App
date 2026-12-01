// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fraud_case.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FraudCase {

 String get id; String get alertId; String get cardId; FraudCaseStatus get status; DateTime get createdAt;
/// Create a copy of FraudCase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FraudCaseCopyWith<FraudCase> get copyWith => _$FraudCaseCopyWithImpl<FraudCase>(this as FraudCase, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FraudCase&&(identical(other.id, id) || other.id == id)&&(identical(other.alertId, alertId) || other.alertId == alertId)&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,alertId,cardId,status,createdAt);

@override
String toString() {
  return 'FraudCase(id: $id, alertId: $alertId, cardId: $cardId, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $FraudCaseCopyWith<$Res>  {
  factory $FraudCaseCopyWith(FraudCase value, $Res Function(FraudCase) _then) = _$FraudCaseCopyWithImpl;
@useResult
$Res call({
 String id, String alertId, String cardId, FraudCaseStatus status, DateTime createdAt
});




}
/// @nodoc
class _$FraudCaseCopyWithImpl<$Res>
    implements $FraudCaseCopyWith<$Res> {
  _$FraudCaseCopyWithImpl(this._self, this._then);

  final FraudCase _self;
  final $Res Function(FraudCase) _then;

/// Create a copy of FraudCase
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


/// Adds pattern-matching-related methods to [FraudCase].
extension FraudCasePatterns on FraudCase {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FraudCase value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FraudCase() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FraudCase value)  $default,){
final _that = this;
switch (_that) {
case _FraudCase():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FraudCase value)?  $default,){
final _that = this;
switch (_that) {
case _FraudCase() when $default != null:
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
case _FraudCase() when $default != null:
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
case _FraudCase():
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
case _FraudCase() when $default != null:
return $default(_that.id,_that.alertId,_that.cardId,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _FraudCase implements FraudCase {
  const _FraudCase({required this.id, required this.alertId, required this.cardId, required this.status, required this.createdAt});
  

@override final  String id;
@override final  String alertId;
@override final  String cardId;
@override final  FraudCaseStatus status;
@override final  DateTime createdAt;

/// Create a copy of FraudCase
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FraudCaseCopyWith<_FraudCase> get copyWith => __$FraudCaseCopyWithImpl<_FraudCase>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FraudCase&&(identical(other.id, id) || other.id == id)&&(identical(other.alertId, alertId) || other.alertId == alertId)&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,alertId,cardId,status,createdAt);

@override
String toString() {
  return 'FraudCase(id: $id, alertId: $alertId, cardId: $cardId, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$FraudCaseCopyWith<$Res> implements $FraudCaseCopyWith<$Res> {
  factory _$FraudCaseCopyWith(_FraudCase value, $Res Function(_FraudCase) _then) = __$FraudCaseCopyWithImpl;
@override @useResult
$Res call({
 String id, String alertId, String cardId, FraudCaseStatus status, DateTime createdAt
});




}
/// @nodoc
class __$FraudCaseCopyWithImpl<$Res>
    implements _$FraudCaseCopyWith<$Res> {
  __$FraudCaseCopyWithImpl(this._self, this._then);

  final _FraudCase _self;
  final $Res Function(_FraudCase) _then;

/// Create a copy of FraudCase
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? alertId = null,Object? cardId = null,Object? status = null,Object? createdAt = null,}) {
  return _then(_FraudCase(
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
