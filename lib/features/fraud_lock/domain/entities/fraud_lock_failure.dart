import 'package:freezed_annotation/freezed_annotation.dart';

part 'fraud_lock_failure.freezed.dart';

enum FraudLockFailureType { network, permission, validation, notFound, unknown }

@freezed
abstract class FraudLockFailure with _$FraudLockFailure {
  const factory FraudLockFailure({
    required FraudLockFailureType type,
    required String message,
  }) = _FraudLockFailure;
}
