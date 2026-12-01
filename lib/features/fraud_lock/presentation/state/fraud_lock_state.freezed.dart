// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fraud_lock_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FraudLockState {

 bool get isLoading; List<FraudAlert> get alerts; Set<String> get processingAlertIds; String? get error; String? get infoMessage;
/// Create a copy of FraudLockState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FraudLockStateCopyWith<FraudLockState> get copyWith => _$FraudLockStateCopyWithImpl<FraudLockState>(this as FraudLockState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FraudLockState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.alerts, alerts)&&const DeepCollectionEquality().equals(other.processingAlertIds, processingAlertIds)&&(identical(other.error, error) || other.error == error)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(alerts),const DeepCollectionEquality().hash(processingAlertIds),error,infoMessage);

@override
String toString() {
  return 'FraudLockState(isLoading: $isLoading, alerts: $alerts, processingAlertIds: $processingAlertIds, error: $error, infoMessage: $infoMessage)';
}


}

/// @nodoc
abstract mixin class $FraudLockStateCopyWith<$Res>  {
  factory $FraudLockStateCopyWith(FraudLockState value, $Res Function(FraudLockState) _then) = _$FraudLockStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<FraudAlert> alerts, Set<String> processingAlertIds, String? error, String? infoMessage
});




}
/// @nodoc
class _$FraudLockStateCopyWithImpl<$Res>
    implements $FraudLockStateCopyWith<$Res> {
  _$FraudLockStateCopyWithImpl(this._self, this._then);

  final FraudLockState _self;
  final $Res Function(FraudLockState) _then;

/// Create a copy of FraudLockState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? alerts = null,Object? processingAlertIds = null,Object? error = freezed,Object? infoMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,alerts: null == alerts ? _self.alerts : alerts // ignore: cast_nullable_to_non_nullable
as List<FraudAlert>,processingAlertIds: null == processingAlertIds ? _self.processingAlertIds : processingAlertIds // ignore: cast_nullable_to_non_nullable
as Set<String>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FraudLockState].
extension FraudLockStatePatterns on FraudLockState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FraudLockState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FraudLockState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FraudLockState value)  $default,){
final _that = this;
switch (_that) {
case _FraudLockState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FraudLockState value)?  $default,){
final _that = this;
switch (_that) {
case _FraudLockState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<FraudAlert> alerts,  Set<String> processingAlertIds,  String? error,  String? infoMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FraudLockState() when $default != null:
return $default(_that.isLoading,_that.alerts,_that.processingAlertIds,_that.error,_that.infoMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<FraudAlert> alerts,  Set<String> processingAlertIds,  String? error,  String? infoMessage)  $default,) {final _that = this;
switch (_that) {
case _FraudLockState():
return $default(_that.isLoading,_that.alerts,_that.processingAlertIds,_that.error,_that.infoMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<FraudAlert> alerts,  Set<String> processingAlertIds,  String? error,  String? infoMessage)?  $default,) {final _that = this;
switch (_that) {
case _FraudLockState() when $default != null:
return $default(_that.isLoading,_that.alerts,_that.processingAlertIds,_that.error,_that.infoMessage);case _:
  return null;

}
}

}

/// @nodoc


class _FraudLockState implements FraudLockState {
  const _FraudLockState({this.isLoading = false, final  List<FraudAlert> alerts = const <FraudAlert>[], final  Set<String> processingAlertIds = const <String>{}, this.error, this.infoMessage}): _alerts = alerts,_processingAlertIds = processingAlertIds;
  

@override@JsonKey() final  bool isLoading;
 final  List<FraudAlert> _alerts;
@override@JsonKey() List<FraudAlert> get alerts {
  if (_alerts is EqualUnmodifiableListView) return _alerts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alerts);
}

 final  Set<String> _processingAlertIds;
@override@JsonKey() Set<String> get processingAlertIds {
  if (_processingAlertIds is EqualUnmodifiableSetView) return _processingAlertIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_processingAlertIds);
}

@override final  String? error;
@override final  String? infoMessage;

/// Create a copy of FraudLockState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FraudLockStateCopyWith<_FraudLockState> get copyWith => __$FraudLockStateCopyWithImpl<_FraudLockState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FraudLockState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._alerts, _alerts)&&const DeepCollectionEquality().equals(other._processingAlertIds, _processingAlertIds)&&(identical(other.error, error) || other.error == error)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_alerts),const DeepCollectionEquality().hash(_processingAlertIds),error,infoMessage);

@override
String toString() {
  return 'FraudLockState(isLoading: $isLoading, alerts: $alerts, processingAlertIds: $processingAlertIds, error: $error, infoMessage: $infoMessage)';
}


}

/// @nodoc
abstract mixin class _$FraudLockStateCopyWith<$Res> implements $FraudLockStateCopyWith<$Res> {
  factory _$FraudLockStateCopyWith(_FraudLockState value, $Res Function(_FraudLockState) _then) = __$FraudLockStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<FraudAlert> alerts, Set<String> processingAlertIds, String? error, String? infoMessage
});




}
/// @nodoc
class __$FraudLockStateCopyWithImpl<$Res>
    implements _$FraudLockStateCopyWith<$Res> {
  __$FraudLockStateCopyWithImpl(this._self, this._then);

  final _FraudLockState _self;
  final $Res Function(_FraudLockState) _then;

/// Create a copy of FraudLockState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? alerts = null,Object? processingAlertIds = null,Object? error = freezed,Object? infoMessage = freezed,}) {
  return _then(_FraudLockState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,alerts: null == alerts ? _self._alerts : alerts // ignore: cast_nullable_to_non_nullable
as List<FraudAlert>,processingAlertIds: null == processingAlertIds ? _self._processingAlertIds : processingAlertIds // ignore: cast_nullable_to_non_nullable
as Set<String>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
