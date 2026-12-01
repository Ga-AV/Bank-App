import 'package:bank_app/features/fraud_lock/domain/entities/card_security_status.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/domain_result.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_lock_failure.dart';
import 'package:bank_app/features/fraud_lock/domain/repositories/fraud_lock_repository.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/confirm_fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/deny_alert_and_lock_card.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/get_fraud_alerts.dart';
import 'package:bank_app/features/fraud_lock/presentation/state/fraud_lock_notifier.dart';
import '../../support/fraud_lock_fixtures.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late _FakeFraudLockRepository repository;
  late FraudLockNotifier notifier;

  setUp(() {
    repository = _FakeFraudLockRepository();
    notifier = FraudLockNotifier(
      getFraudAlerts: GetFraudAlerts(repository),
      confirmFraudAlert: ConfirmFraudAlert(repository),
      denyAlertAndLockCard: DenyAlertAndLockCard(repository),
    );
  });

  test('loadAlerts stores pending alerts when use case succeeds', () async {
    await notifier.loadAlerts();

    expect(notifier.state.alerts.length, 2);
    expect(notifier.state.error, isNull);
  });

  test('confirm removes alert from list and sets info message', () async {
    await notifier.loadAlerts();

    await notifier.confirm('a-1');

    expect(notifier.state.alerts.any((item) => item.id == 'a-1'), isFalse);
    expect(notifier.state.infoMessage, isNotNull);
  });

  test('deny removes alert and reports created case', () async {
    await notifier.loadAlerts();
    final alert = notifier.state.alerts.first;

    await notifier.deny(alert);

    expect(notifier.state.alerts.length, 1);
    expect(notifier.state.infoMessage, contains('case-'));
  });

  test('loadAlerts sets error when repository fails', () async {
    repository.failGetAlerts = true;

    await notifier.loadAlerts();

    expect(notifier.state.error, isNotNull);
    expect(notifier.state.alerts, isEmpty);
  });
}

class _FakeFraudLockRepository implements FraudLockRepository {
  bool failGetAlerts = false;

  final List<FraudAlert> _alerts = FraudLockFixtures.defaultAlerts();

  @override
  Future<DomainResult<void>> confirmAlert({required String alertId}) async {
    _alerts.removeWhere((item) => item.id == alertId);
    return const DomainResult.success(null);
  }

  @override
  Future<DomainResult<FraudCase>> denyAlertAndLockCard({
    required String alertId,
    required String cardId,
  }) async {
    _alerts.removeWhere((item) => item.id == alertId);

    return DomainResult.success(
      FraudLockFixtures.fraudCase(
        id: 'case-${DateTime.now().millisecondsSinceEpoch}',
        alertId: alertId,
        cardId: cardId,
        status: FraudCaseStatus.open,
        createdAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<DomainResult<CardSecurityStatus>> getCardSecurityStatus({
    required String cardId,
  }) async {
    return DomainResult.success(
      FraudLockFixtures.cardStatus(
        cardId: cardId,
        status: CardLockStatus.active,
        updatedAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<DomainResult<FraudCase>> getFraudCaseStatus({
    required String caseId,
  }) async {
    return DomainResult.success(
      FraudLockFixtures.fraudCase(
        id: caseId,
        alertId: 'a-1',
        cardId: 'c-1',
        status: FraudCaseStatus.inReview,
        createdAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<DomainResult<List<FraudAlert>>> getPendingAlerts() async {
    if (failGetAlerts) {
      return const DomainResult.failure(
        FraudLockFailure(
          type: FraudLockFailureType.network,
          message: 'Network error while loading alerts',
        ),
      );
    }

    return DomainResult.success(List<FraudAlert>.from(_alerts));
  }
}
