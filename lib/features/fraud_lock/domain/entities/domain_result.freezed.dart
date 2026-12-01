// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'domain_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DomainResult<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DomainResult<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DomainResult<$T>()';
}


}

/// @nodoc
class $DomainResultCopyWith<T,$Res>  {
$DomainResultCopyWith(DomainResult<T> _, $Res Function(DomainResult<T>) __);
}


/// Adds pattern-matching-related methods to [DomainResult].
extension DomainResultPatterns<T> on DomainResult<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DomainSuccess<T> value)?  success,TResult Function( DomainFailure<T> value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DomainSuccess() when success != null:
return success(_that);case DomainFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DomainSuccess<T> value)  success,required TResult Function( DomainFailure<T> value)  failure,}){
final _that = this;
switch (_that) {
case DomainSuccess():
return success(_that);case DomainFailure():
return failure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DomainSuccess<T> value)?  success,TResult? Function( DomainFailure<T> value)?  failure,}){
final _that = this;
switch (_that) {
case DomainSuccess() when success != null:
return success(_that);case DomainFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( T data)?  success,TResult Function( FraudLockFailure error)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DomainSuccess() when success != null:
return success(_that.data);case DomainFailure() when failure != null:
return failure(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( T data)  success,required TResult Function( FraudLockFailure error)  failure,}) {final _that = this;
switch (_that) {
case DomainSuccess():
return success(_that.data);case DomainFailure():
return failure(_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( T data)?  success,TResult? Function( FraudLockFailure error)?  failure,}) {final _that = this;
switch (_that) {
case DomainSuccess() when success != null:
return success(_that.data);case DomainFailure() when failure != null:
return failure(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class DomainSuccess<T> extends DomainResult<T> {
  const DomainSuccess(this.data): super._();
  

 final  T data;

/// Create a copy of DomainResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DomainSuccessCopyWith<T, DomainSuccess<T>> get copyWith => _$DomainSuccessCopyWithImpl<T, DomainSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DomainSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'DomainResult<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $DomainSuccessCopyWith<T,$Res> implements $DomainResultCopyWith<T, $Res> {
  factory $DomainSuccessCopyWith(DomainSuccess<T> value, $Res Function(DomainSuccess<T>) _then) = _$DomainSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$DomainSuccessCopyWithImpl<T,$Res>
    implements $DomainSuccessCopyWith<T, $Res> {
  _$DomainSuccessCopyWithImpl(this._self, this._then);

  final DomainSuccess<T> _self;
  final $Res Function(DomainSuccess<T>) _then;

/// Create a copy of DomainResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(DomainSuccess<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class DomainFailure<T> extends DomainResult<T> {
  const DomainFailure(this.error): super._();
  

 final  FraudLockFailure error;

/// Create a copy of DomainResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DomainFailureCopyWith<T, DomainFailure<T>> get copyWith => _$DomainFailureCopyWithImpl<T, DomainFailure<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DomainFailure<T>&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'DomainResult<$T>.failure(error: $error)';
}


}

/// @nodoc
abstract mixin class $DomainFailureCopyWith<T,$Res> implements $DomainResultCopyWith<T, $Res> {
  factory $DomainFailureCopyWith(DomainFailure<T> value, $Res Function(DomainFailure<T>) _then) = _$DomainFailureCopyWithImpl;
@useResult
$Res call({
 FraudLockFailure error
});


$FraudLockFailureCopyWith<$Res> get error;

}
/// @nodoc
class _$DomainFailureCopyWithImpl<T,$Res>
    implements $DomainFailureCopyWith<T, $Res> {
  _$DomainFailureCopyWithImpl(this._self, this._then);

  final DomainFailure<T> _self;
  final $Res Function(DomainFailure<T>) _then;

/// Create a copy of DomainResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(DomainFailure<T>(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as FraudLockFailure,
  ));
}

/// Create a copy of DomainResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FraudLockFailureCopyWith<$Res> get error {
  
  return $FraudLockFailureCopyWith<$Res>(_self.error, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}

// dart format on
