import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'fraud_case_model.freezed.dart';
part 'fraud_case_model.g.dart';

@freezed
abstract class FraudCaseModel with _$FraudCaseModel {
  const FraudCaseModel._();

  const factory FraudCaseModel({
    required String id,
    required String alertId,
    required String cardId,
    required FraudCaseStatus status,
    required DateTime createdAt,
  }) = _FraudCaseModel;

  factory FraudCaseModel.fromJson(Map<String, dynamic> json) =>
      _$FraudCaseModelFromJson(json);

  FraudCase toEntity() {
    return FraudCase(
      id: id,
      alertId: alertId,
      cardId: cardId,
      status: status,
      createdAt: createdAt,
    );
  }

  factory FraudCaseModel.fromEntity(FraudCase entity) {
    return FraudCaseModel(
      id: entity.id,
      alertId: entity.alertId,
      cardId: entity.cardId,
      status: entity.status,
      createdAt: entity.createdAt,
    );
  }
}
