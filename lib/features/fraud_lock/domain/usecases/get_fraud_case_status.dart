import 'package:bank_app/features/fraud_lock/domain/entities/domain_result.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';
import 'package:bank_app/features/fraud_lock/domain/repositories/fraud_lock_repository.dart';

class GetFraudCaseStatus {
  final FraudLockRepository repository;

  GetFraudCaseStatus(this.repository);

  Future<DomainResult<FraudCase>> call({required String caseId}) {
    return repository.getFraudCaseStatus(caseId: caseId);
  }
}
