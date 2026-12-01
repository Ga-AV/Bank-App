import 'package:bank_app/features/fraud_lock/domain/entities/card_security_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_security_status_model.freezed.dart';
part 'card_security_status_model.g.dart';

@freezed
abstract class CardSecurityStatusModel with _$CardSecurityStatusModel {
  const CardSecurityStatusModel._();

  const factory CardSecurityStatusModel({
    required String cardId,
    required CardLockStatus status,
    required DateTime updatedAt,
  }) = _CardSecurityStatusModel;

  factory CardSecurityStatusModel.fromJson(Map<String, dynamic> json) =>
      _$CardSecurityStatusModelFromJson(json);

  CardSecurityStatus toEntity() {
    return CardSecurityStatus(
      cardId: cardId,
      status: status,
      updatedAt: updatedAt,
    );
  }

  factory CardSecurityStatusModel.fromEntity(CardSecurityStatus entity) {
    return CardSecurityStatusModel(
      cardId: entity.cardId,
      status: entity.status,
      updatedAt: entity.updatedAt,
    );
  }
}
