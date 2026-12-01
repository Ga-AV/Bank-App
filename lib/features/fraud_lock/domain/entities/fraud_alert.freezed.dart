// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fraud_alert.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FraudAlert {

 String get id; String get cardId; String get transactionId; String get merchantName; double get amount; DateTime get occurredAt; FraudAlertStatus get status;
/// Create a copy of FraudAlert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FraudAlertCopyWith<FraudAlert> get copyWith => _$FraudAlertCopyWithImpl<FraudAlert>(this as FraudAlert, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FraudAlert&&(identical(other.id, id) || other.id == id)&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.merchantName, merchantName) || other.merchantName == merchantName)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,id,cardId,transactionId,merchantName,amount,occurredAt,status);

@override
String toString() {
  return 'FraudAlert(id: $id, cardId: $cardId, transactionId: $transactionId, merchantName: $merchantName, amount: $amount, occurredAt: $occurredAt, status: $status)';
}


}

/// @nodoc
abstract mixin class $FraudAlertCopyWith<$Res>  {
  factory $FraudAlertCopyWith(FraudAlert value, $Res Function(FraudAlert) _then) = _$FraudAlertCopyWithImpl;
@useResult
$Res call({
 String id, String cardId, String transactionId, String merchantName, double amount, DateTime occurredAt, FraudAlertStatus status
});




}
/// @nodoc
class _$FraudAlertCopyWithImpl<$Res>
    implements $FraudAlertCopyWith<$Res> {
  _$FraudAlertCopyWithImpl(this._self, this._then);

  final FraudAlert _self;
  final $Res Function(FraudAlert) _then;

/// Create a copy of FraudAlert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? cardId = null,Object? transactionId = null,Object? merchantName = null,Object? amount = null,Object? occurredAt = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,cardId: null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,merchantName: null == merchantName ? _self.merchantName : merchantName // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FraudAlertStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [FraudAlert].
extension FraudAlertPatterns on FraudAlert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FraudAlert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FraudAlert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FraudAlert value)  $default,){
final _that = this;
switch (_that) {
case _FraudAlert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FraudAlert value)?  $default,){
final _that = this;
switch (_that) {
case _FraudAlert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String cardId,  String transactionId,  String merchantName,  double amount,  DateTime occurredAt,  FraudAlertStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FraudAlert() when $default != null:
return $default(_that.id,_that.cardId,_that.transactionId,_that.merchantName,_that.amount,_that.occurredAt,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String cardId,  String transactionId,  String merchantName,  double amount,  DateTime occurredAt,  FraudAlertStatus status)  $default,) {final _that = this;
switch (_that) {
case _FraudAlert():
return $default(_that.id,_that.cardId,_that.transactionId,_that.merchantName,_that.amount,_that.occurredAt,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String cardId,  String transactionId,  String merchantName,  double amount,  DateTime occurredAt,  FraudAlertStatus status)?  $default,) {final _that = this;
switch (_that) {
case _FraudAlert() when $default != null:
return $default(_that.id,_that.cardId,_that.transactionId,_that.merchantName,_that.amount,_that.occurredAt,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _FraudAlert implements FraudAlert {
  const _FraudAlert({required this.id, required this.cardId, required this.transactionId, required this.merchantName, required this.amount, required this.occurredAt, this.status = FraudAlertStatus.pending});
  

@override final  String id;
@override final  String cardId;
@override final  String transactionId;
@override final  String merchantName;
@override final  double amount;
@override final  DateTime occurredAt;
@override@JsonKey() final  FraudAlertStatus status;

/// Create a copy of FraudAlert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FraudAlertCopyWith<_FraudAlert> get copyWith => __$FraudAlertCopyWithImpl<_FraudAlert>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FraudAlert&&(identical(other.id, id) || other.id == id)&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.merchantName, merchantName) || other.merchantName == merchantName)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,id,cardId,transactionId,merchantName,amount,occurredAt,status);

@override
String toString() {
  return 'FraudAlert(id: $id, cardId: $cardId, transactionId: $transactionId, merchantName: $merchantName, amount: $amount, occurredAt: $occurredAt, status: $status)';
}


}

/// @nodoc
abstract mixin class _$FraudAlertCopyWith<$Res> implements $FraudAlertCopyWith<$Res> {
  factory _$FraudAlertCopyWith(_FraudAlert value, $Res Function(_FraudAlert) _then) = __$FraudAlertCopyWithImpl;
@override @useResult
$Res call({
 String id, String cardId, String transactionId, String merchantName, double amount, DateTime occurredAt, FraudAlertStatus status
});




}
/// @nodoc
class __$FraudAlertCopyWithImpl<$Res>
    implements _$FraudAlertCopyWith<$Res> {
  __$FraudAlertCopyWithImpl(this._self, this._then);

  final _FraudAlert _self;
  final $Res Function(_FraudAlert) _then;

/// Create a copy of FraudAlert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cardId = null,Object? transactionId = null,Object? merchantName = null,Object? amount = null,Object? occurredAt = null,Object? status = null,}) {
  return _then(_FraudAlert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,cardId: null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,merchantName: null == merchantName ? _self.merchantName : merchantName // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FraudAlertStatus,
  ));
}


}

// dart format on
