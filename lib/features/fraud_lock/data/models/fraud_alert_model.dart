import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'fraud_alert_model.freezed.dart';
part 'fraud_alert_model.g.dart';

@freezed
abstract class FraudAlertModel with _$FraudAlertModel {
  const FraudAlertModel._();

  const factory FraudAlertModel({
    required String id,
    required String cardId,
    required String transactionId,
    required String merchantName,
    required double amount,
    required DateTime occurredAt,
    @Default(FraudAlertStatus.pending) FraudAlertStatus status,
  }) = _FraudAlertModel;

  factory FraudAlertModel.fromJson(Map<String, dynamic> json) =>
      _$FraudAlertModelFromJson(json);

  FraudAlert toEntity() {
    return FraudAlert(
      id: id,
      cardId: cardId,
      transactionId: transactionId,
      merchantName: merchantName,
      amount: amount,
      occurredAt: occurredAt,
      status: status,
    );
  }

  factory FraudAlertModel.fromEntity(FraudAlert entity) {
    return FraudAlertModel(
      id: entity.id,
      cardId: entity.cardId,
      transactionId: entity.transactionId,
      merchantName: entity.merchantName,
      amount: entity.amount,
      occurredAt: entity.occurredAt,
      status: entity.status,
    );
  }
}
