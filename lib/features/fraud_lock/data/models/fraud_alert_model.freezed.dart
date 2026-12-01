// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fraud_alert_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FraudAlertModel {

 String get id; String get cardId; String get transactionId; String get merchantName; double get amount; DateTime get occurredAt; FraudAlertStatus get status;
/// Create a copy of FraudAlertModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FraudAlertModelCopyWith<FraudAlertModel> get copyWith => _$FraudAlertModelCopyWithImpl<FraudAlertModel>(this as FraudAlertModel, _$identity);

  /// Serializes this FraudAlertModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FraudAlertModel&&(identical(other.id, id) || other.id == id)&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.merchantName, merchantName) || other.merchantName == merchantName)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,cardId,transactionId,merchantName,amount,occurredAt,status);

@override
String toString() {
  return 'FraudAlertModel(id: $id, cardId: $cardId, transactionId: $transactionId, merchantName: $merchantName, amount: $amount, occurredAt: $occurredAt, status: $status)';
}


}

/// @nodoc
abstract mixin class $FraudAlertModelCopyWith<$Res>  {
  factory $FraudAlertModelCopyWith(FraudAlertModel value, $Res Function(FraudAlertModel) _then) = _$FraudAlertModelCopyWithImpl;
@useResult
$Res call({
 String id, String cardId, String transactionId, String merchantName, double amount, DateTime occurredAt, FraudAlertStatus status
});




}
/// @nodoc
class _$FraudAlertModelCopyWithImpl<$Res>
    implements $FraudAlertModelCopyWith<$Res> {
  _$FraudAlertModelCopyWithImpl(this._self, this._then);

  final FraudAlertModel _self;
  final $Res Function(FraudAlertModel) _then;

/// Create a copy of FraudAlertModel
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


/// Adds pattern-matching-related methods to [FraudAlertModel].
extension FraudAlertModelPatterns on FraudAlertModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FraudAlertModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FraudAlertModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FraudAlertModel value)  $default,){
final _that = this;
switch (_that) {
case _FraudAlertModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FraudAlertModel value)?  $default,){
final _that = this;
switch (_that) {
case _FraudAlertModel() when $default != null:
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
case _FraudAlertModel() when $default != null:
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
case _FraudAlertModel():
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
case _FraudAlertModel() when $default != null:
return $default(_that.id,_that.cardId,_that.transactionId,_that.merchantName,_that.amount,_that.occurredAt,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FraudAlertModel extends FraudAlertModel {
  const _FraudAlertModel({required this.id, required this.cardId, required this.transactionId, required this.merchantName, required this.amount, required this.occurredAt, this.status = FraudAlertStatus.pending}): super._();
  factory _FraudAlertModel.fromJson(Map<String, dynamic> json) => _$FraudAlertModelFromJson(json);

@override final  String id;
@override final  String cardId;
@override final  String transactionId;
@override final  String merchantName;
@override final  double amount;
@override final  DateTime occurredAt;
@override@JsonKey() final  FraudAlertStatus status;

/// Create a copy of FraudAlertModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FraudAlertModelCopyWith<_FraudAlertModel> get copyWith => __$FraudAlertModelCopyWithImpl<_FraudAlertModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FraudAlertModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FraudAlertModel&&(identical(other.id, id) || other.id == id)&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.merchantName, merchantName) || other.merchantName == merchantName)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,cardId,transactionId,merchantName,amount,occurredAt,status);

@override
String toString() {
  return 'FraudAlertModel(id: $id, cardId: $cardId, transactionId: $transactionId, merchantName: $merchantName, amount: $amount, occurredAt: $occurredAt, status: $status)';
}


}

/// @nodoc
abstract mixin class _$FraudAlertModelCopyWith<$Res> implements $FraudAlertModelCopyWith<$Res> {
  factory _$FraudAlertModelCopyWith(_FraudAlertModel value, $Res Function(_FraudAlertModel) _then) = __$FraudAlertModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String cardId, String transactionId, String merchantName, double amount, DateTime occurredAt, FraudAlertStatus status
});




}
/// @nodoc
class __$FraudAlertModelCopyWithImpl<$Res>
    implements _$FraudAlertModelCopyWith<$Res> {
  __$FraudAlertModelCopyWithImpl(this._self, this._then);

  final _FraudAlertModel _self;
  final $Res Function(_FraudAlertModel) _then;

/// Create a copy of FraudAlertModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cardId = null,Object? transactionId = null,Object? merchantName = null,Object? amount = null,Object? occurredAt = null,Object? status = null,}) {
  return _then(_FraudAlertModel(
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
