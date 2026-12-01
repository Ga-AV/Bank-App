import 'package:bank_app/features/fraud_lock/domain/entities/domain_result.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';
import 'package:bank_app/features/fraud_lock/domain/repositories/fraud_lock_repository.dart';

class DenyAlertAndLockCard {
  final FraudLockRepository repository;

  DenyAlertAndLockCard(this.repository);

  Future<DomainResult<FraudCase>> call({
    required String alertId,
    required String cardId,
  }) {
    return repository.denyAlertAndLockCard(alertId: alertId, cardId: cardId);
  }
}
