import 'package:freezed_annotation/freezed_annotation.dart';

part 'fraud_alert.freezed.dart';

enum FraudAlertStatus { pending, confirmed, denied }

@freezed
abstract class FraudAlert with _$FraudAlert {
  const factory FraudAlert({
    required String id,
    required String cardId,
    required String transactionId,
    required String merchantName,
    required double amount,
    required DateTime occurredAt,
    @Default(FraudAlertStatus.pending) FraudAlertStatus status,
  }) = _FraudAlert;
}
