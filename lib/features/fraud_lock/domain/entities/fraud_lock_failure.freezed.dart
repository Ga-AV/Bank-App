// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fraud_lock_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FraudLockFailure {

 FraudLockFailureType get type; String get message;
/// Create a copy of FraudLockFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FraudLockFailureCopyWith<FraudLockFailure> get copyWith => _$FraudLockFailureCopyWithImpl<FraudLockFailure>(this as FraudLockFailure, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FraudLockFailure&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,type,message);

@override
String toString() {
  return 'FraudLockFailure(type: $type, message: $message)';
}


}

/// @nodoc
abstract mixin class $FraudLockFailureCopyWith<$Res>  {
  factory $FraudLockFailureCopyWith(FraudLockFailure value, $Res Function(FraudLockFailure) _then) = _$FraudLockFailureCopyWithImpl;
@useResult
$Res call({
 FraudLockFailureType type, String message
});




}
/// @nodoc
class _$FraudLockFailureCopyWithImpl<$Res>
    implements $FraudLockFailureCopyWith<$Res> {
  _$FraudLockFailureCopyWithImpl(this._self, this._then);

  final FraudLockFailure _self;
  final $Res Function(FraudLockFailure) _then;

/// Create a copy of FraudLockFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? message = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as FraudLockFailureType,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FraudLockFailure].
extension FraudLockFailurePatterns on FraudLockFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FraudLockFailure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FraudLockFailure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FraudLockFailure value)  $default,){
final _that = this;
switch (_that) {
case _FraudLockFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FraudLockFailure value)?  $default,){
final _that = this;
switch (_that) {
case _FraudLockFailure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FraudLockFailureType type,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FraudLockFailure() when $default != null:
return $default(_that.type,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FraudLockFailureType type,  String message)  $default,) {final _that = this;
switch (_that) {
case _FraudLockFailure():
return $default(_that.type,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FraudLockFailureType type,  String message)?  $default,) {final _that = this;
switch (_that) {
case _FraudLockFailure() when $default != null:
return $default(_that.type,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _FraudLockFailure implements FraudLockFailure {
  const _FraudLockFailure({required this.type, required this.message});
  

@override final  FraudLockFailureType type;
@override final  String message;

/// Create a copy of FraudLockFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FraudLockFailureCopyWith<_FraudLockFailure> get copyWith => __$FraudLockFailureCopyWithImpl<_FraudLockFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FraudLockFailure&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,type,message);

@override
String toString() {
  return 'FraudLockFailure(type: $type, message: $message)';
}


}

/// @nodoc
abstract mixin class _$FraudLockFailureCopyWith<$Res> implements $FraudLockFailureCopyWith<$Res> {
  factory _$FraudLockFailureCopyWith(_FraudLockFailure value, $Res Function(_FraudLockFailure) _then) = __$FraudLockFailureCopyWithImpl;
@override @useResult
$Res call({
 FraudLockFailureType type, String message
});




}
/// @nodoc
class __$FraudLockFailureCopyWithImpl<$Res>
    implements _$FraudLockFailureCopyWith<$Res> {
  __$FraudLockFailureCopyWithImpl(this._self, this._then);

  final _FraudLockFailure _self;
  final $Res Function(_FraudLockFailure) _then;

/// Create a copy of FraudLockFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? message = null,}) {
  return _then(_FraudLockFailure(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as FraudLockFailureType,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
