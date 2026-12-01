// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_security_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CardSecurityStatus {

 String get cardId; CardLockStatus get status; DateTime get updatedAt;
/// Create a copy of CardSecurityStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardSecurityStatusCopyWith<CardSecurityStatus> get copyWith => _$CardSecurityStatusCopyWithImpl<CardSecurityStatus>(this as CardSecurityStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardSecurityStatus&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,cardId,status,updatedAt);

@override
String toString() {
  return 'CardSecurityStatus(cardId: $cardId, status: $status, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $CardSecurityStatusCopyWith<$Res>  {
  factory $CardSecurityStatusCopyWith(CardSecurityStatus value, $Res Function(CardSecurityStatus) _then) = _$CardSecurityStatusCopyWithImpl;
@useResult
$Res call({
 String cardId, CardLockStatus status, DateTime updatedAt
});




}
/// @nodoc
class _$CardSecurityStatusCopyWithImpl<$Res>
    implements $CardSecurityStatusCopyWith<$Res> {
  _$CardSecurityStatusCopyWithImpl(this._self, this._then);

  final CardSecurityStatus _self;
  final $Res Function(CardSecurityStatus) _then;

/// Create a copy of CardSecurityStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cardId = null,Object? status = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
cardId: null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CardLockStatus,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CardSecurityStatus].
extension CardSecurityStatusPatterns on CardSecurityStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardSecurityStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardSecurityStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardSecurityStatus value)  $default,){
final _that = this;
switch (_that) {
case _CardSecurityStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardSecurityStatus value)?  $default,){
final _that = this;
switch (_that) {
case _CardSecurityStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String cardId,  CardLockStatus status,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardSecurityStatus() when $default != null:
return $default(_that.cardId,_that.status,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String cardId,  CardLockStatus status,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CardSecurityStatus():
return $default(_that.cardId,_that.status,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String cardId,  CardLockStatus status,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CardSecurityStatus() when $default != null:
return $default(_that.cardId,_that.status,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _CardSecurityStatus implements CardSecurityStatus {
  const _CardSecurityStatus({required this.cardId, required this.status, required this.updatedAt});
  

@override final  String cardId;
@override final  CardLockStatus status;
@override final  DateTime updatedAt;

/// Create a copy of CardSecurityStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardSecurityStatusCopyWith<_CardSecurityStatus> get copyWith => __$CardSecurityStatusCopyWithImpl<_CardSecurityStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardSecurityStatus&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,cardId,status,updatedAt);

@override
String toString() {
  return 'CardSecurityStatus(cardId: $cardId, status: $status, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CardSecurityStatusCopyWith<$Res> implements $CardSecurityStatusCopyWith<$Res> {
  factory _$CardSecurityStatusCopyWith(_CardSecurityStatus value, $Res Function(_CardSecurityStatus) _then) = __$CardSecurityStatusCopyWithImpl;
@override @useResult
$Res call({
 String cardId, CardLockStatus status, DateTime updatedAt
});




}
/// @nodoc
class __$CardSecurityStatusCopyWithImpl<$Res>
    implements _$CardSecurityStatusCopyWith<$Res> {
  __$CardSecurityStatusCopyWithImpl(this._self, this._then);

  final _CardSecurityStatus _self;
  final $Res Function(_CardSecurityStatus) _then;

/// Create a copy of CardSecurityStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cardId = null,Object? status = null,Object? updatedAt = null,}) {
  return _then(_CardSecurityStatus(
cardId: null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CardLockStatus,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
