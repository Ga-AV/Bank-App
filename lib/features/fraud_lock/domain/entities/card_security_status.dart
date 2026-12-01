import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_security_status.freezed.dart';

enum CardLockStatus { active, locked }

@freezed
abstract class CardSecurityStatus with _$CardSecurityStatus {
  const factory CardSecurityStatus({
    required String cardId,
    required CardLockStatus status,
    required DateTime updatedAt,
  }) = _CardSecurityStatus;
}
