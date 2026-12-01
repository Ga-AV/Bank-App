import 'package:bank_app/features/fraud_lock/domain/entities/card_security_status.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/domain_result.dart';
import 'package:bank_app/features/fraud_lock/domain/repositories/fraud_lock_repository.dart';

class GetCardSecurityStatus {
  final FraudLockRepository repository;

  GetCardSecurityStatus(this.repository);

  Future<DomainResult<CardSecurityStatus>> call({required String cardId}) {
    return repository.getCardSecurityStatus(cardId: cardId);
  }
}
