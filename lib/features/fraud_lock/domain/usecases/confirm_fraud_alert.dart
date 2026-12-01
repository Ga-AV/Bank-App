import 'package:bank_app/features/fraud_lock/domain/entities/domain_result.dart';
import 'package:bank_app/features/fraud_lock/domain/repositories/fraud_lock_repository.dart';

class ConfirmFraudAlert {
  final FraudLockRepository repository;

  ConfirmFraudAlert(this.repository);

  Future<DomainResult<void>> call({required String alertId}) {
    return repository.confirmAlert(alertId: alertId);
  }
}
