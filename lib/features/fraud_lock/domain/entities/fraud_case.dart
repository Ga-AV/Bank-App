import 'package:freezed_annotation/freezed_annotation.dart';

part 'fraud_case.freezed.dart';

enum FraudCaseStatus { open, inReview, resolved }

@freezed
abstract class FraudCase with _$FraudCase {
  const factory FraudCase({
    required String id,
    required String alertId,
    required String cardId,
    required FraudCaseStatus status,
    required DateTime createdAt,
  }) = _FraudCase;
}
