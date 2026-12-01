import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'fraud_lock_state.freezed.dart';

@freezed
abstract class FraudLockState with _$FraudLockState {
  const factory FraudLockState({
    @Default(false) bool isLoading,
    @Default(<FraudAlert>[]) List<FraudAlert> alerts,
    @Default(<String>{}) Set<String> processingAlertIds,
    String? error,
    String? infoMessage,
  }) = _FraudLockState;
}
