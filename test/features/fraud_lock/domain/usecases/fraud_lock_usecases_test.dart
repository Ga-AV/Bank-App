import 'package:bank_app/features/fraud_lock/domain/entities/card_security_status.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/domain_result.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_lock_failure.dart';
import 'package:bank_app/features/fraud_lock/domain/repositories/fraud_lock_repository.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/confirm_fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/deny_alert_and_lock_card.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/get_card_security_status.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/get_fraud_alerts.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/get_fraud_case_status.dart';
import '../../support/fraud_lock_fixtures.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late _FakeFraudLockRepository repository;

  late GetFraudAlerts getFraudAlerts;
  late ConfirmFraudAlert confirmFraudAlert;
  late DenyAlertAndLockCard denyAlertAndLockCard;
  late GetFraudCaseStatus getFraudCaseStatus;
  late GetCardSecurityStatus getCardSecurityStatus;

  setUp(() {
    repository = _FakeFraudLockRepository();
    getFraudAlerts = GetFraudAlerts(repository);
    confirmFraudAlert = ConfirmFraudAlert(repository);
    denyAlertAndLockCard = DenyAlertAndLockCard(repository);
    getFraudCaseStatus = GetFraudCaseStatus(repository);
    getCardSecurityStatus = GetCardSecurityStatus(repository);
  });

  test('GetFraudAlerts returns pending alerts on success', () async {
    final result = await getFraudAlerts();

    expect(result.isSuccess, isTrue);
    expect(result.dataOrNull, isNotNull);
    expect(result.dataOrNull!.length, 1);
    expect(result.dataOrNull!.first.id, 'alert-1');
  });

  test('ConfirmFraudAlert forwards failure from repository', () async {
    repository.confirmShouldFail = true;

    final result = await confirmFraudAlert(alertId: 'alert-1');

    expect(result.isFailure, isTrue);
    expect(result.errorOrNull, isA<FraudLockFailure>());
  });

  test(
    'DenyAlertAndLockCard creates an open case and stores input ids',
    () async {
      final result = await denyAlertAndLockCard(
        alertId: 'alert-1',
        cardId: 'card-1',
      );

      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull, isNotNull);
      expect(result.dataOrNull!.alertId, 'alert-1');
      expect(result.dataOrNull!.cardId, 'card-1');
      expect(result.dataOrNull!.status, FraudCaseStatus.open);
    },
  );

  test('GetFraudCaseStatus returns failure when case does not exist', () async {
    final result = await getFraudCaseStatus(caseId: 'missing-case');

    expect(result.isFailure, isTrue);
    final error = result.errorOrNull!;
    expect(error.type, FraudLockFailureType.notFound);
  });

  test('GetCardSecurityStatus returns locked status for known card', () async {
    final result = await getCardSecurityStatus(cardId: 'card-1');

    expect(result.isSuccess, isTrue);
    expect(result.dataOrNull!.status, CardLockStatus.locked);
  });
}

class _FakeFraudLockRepository implements FraudLockRepository {
  bool confirmShouldFail = false;

  final _cases = <String, FraudCase>{
    'case-1': FraudLockFixtures.fraudCase(
      id: 'case-1',
      status: FraudCaseStatus.inReview,
    ),
  };

  @override
  Future<DomainResult<void>> confirmAlert({required String alertId}) async {
    if (confirmShouldFail) {
      return const DomainResult.failure(
        FraudLockFailure(
          type: FraudLockFailureType.network,
          message: 'Network issue while confirming alert',
        ),
      );
    }

    return const DomainResult.success(null);
  }

  @override
  Future<DomainResult<FraudCase>> denyAlertAndLockCard({
    required String alertId,
    required String cardId,
  }) async {
    final created = FraudCase(
      id: 'case-created',
      alertId: alertId,
      cardId: cardId,
      status: FraudCaseStatus.open,
      createdAt: FraudLockFixtures.date(),
    );
    _cases[created.id] = created;
    return DomainResult.success(created);
  }

  @override
  Future<DomainResult<CardSecurityStatus>> getCardSecurityStatus({
    required String cardId,
  }) async {
    return DomainResult.success(
      FraudLockFixtures.cardStatus(
        cardId: cardId,
        status: CardLockStatus.locked,
        updatedAt: FraudLockFixtures.date(),
      ),
    );
  }

  @override
  Future<DomainResult<FraudCase>> getFraudCaseStatus({
    required String caseId,
  }) async {
    final found = _cases[caseId];
    if (found == null) {
      return const DomainResult.failure(
        FraudLockFailure(
          type: FraudLockFailureType.notFound,
          message: 'Fraud case not found',
        ),
      );
    }

    return DomainResult.success(found);
  }

  @override
  Future<DomainResult<List<FraudAlert>>> getPendingAlerts() async {
    return DomainResult.success([
      FraudAlert(
        id: 'alert-1',
        cardId: 'card-1',
        transactionId: 'txn-1',
        merchantName: 'Unknown Merchant',
        amount: 499.99,
        occurredAt: FraudLockFixtures.date(),
        status: FraudAlertStatus.pending,
      ),
    ]);
  }
}
