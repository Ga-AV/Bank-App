import 'package:bank_app/features/fraud_lock/domain/entities/fraud_lock_failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'domain_result.freezed.dart';

@freezed
abstract class DomainResult<T> with _$DomainResult<T> {
  const DomainResult._();

  const factory DomainResult.success(T data) = DomainSuccess<T>;

  const factory DomainResult.failure(FraudLockFailure error) = DomainFailure<T>;

  bool get isSuccess => maybeWhen(success: (_) => true, orElse: () => false);

  bool get isFailure => !isSuccess;

  T? get dataOrNull => maybeWhen(success: (value) => value, orElse: () => null);

  FraudLockFailure? get errorOrNull =>
      maybeWhen(failure: (failure) => failure, orElse: () => null);
}
