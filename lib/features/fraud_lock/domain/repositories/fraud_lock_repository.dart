import 'package:bank_app/features/fraud_lock/domain/entities/card_security_status.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/domain_result.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';

abstract class FraudLockRepository {
  Future<DomainResult<List<FraudAlert>>> getPendingAlerts();

  Future<DomainResult<void>> confirmAlert({required String alertId});

  Future<DomainResult<FraudCase>> denyAlertAndLockCard({
    required String alertId,
    required String cardId,
  });

  Future<DomainResult<CardSecurityStatus>> getCardSecurityStatus({
    required String cardId,
  });

  Future<DomainResult<FraudCase>> getFraudCaseStatus({required String caseId});
}
