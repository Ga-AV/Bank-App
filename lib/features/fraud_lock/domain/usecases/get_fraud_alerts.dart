import 'package:bank_app/features/fraud_lock/domain/entities/domain_result.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/repositories/fraud_lock_repository.dart';

class GetFraudAlerts {
  final FraudLockRepository repository;

  GetFraudAlerts(this.repository);

  Future<DomainResult<List<FraudAlert>>> call() {
    return repository.getPendingAlerts();
  }
}
