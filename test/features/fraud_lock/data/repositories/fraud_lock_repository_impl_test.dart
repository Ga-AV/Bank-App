import 'package:bank_app/features/fraud_lock/data/datasources/fraud_lock_local_datasource.dart';
import 'package:bank_app/features/fraud_lock/data/datasources/fraud_lock_remote_datasource.dart';
import 'package:bank_app/features/fraud_lock/data/models/card_security_status_model.dart';
import 'package:bank_app/features/fraud_lock/data/models/fraud_alert_model.dart';
import 'package:bank_app/features/fraud_lock/data/models/fraud_case_model.dart';
import 'package:bank_app/features/fraud_lock/data/repositories/fraud_lock_repository_impl.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/card_security_status.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_lock_failure.dart';
import '../../support/fraud_lock_fixtures.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late _FakeRemoteDatasource remote;
  late _FakeLocalDatasource local;
  late FraudLockRepositoryImpl repository;

  setUp(() {
    remote = _FakeRemoteDatasource();
    local = _FakeLocalDatasource();
    repository = FraudLockRepositoryImpl(remote: remote, local: local);
  });

  test('getPendingAlerts returns remote alerts and caches them', () async {
    final result = await repository.getPendingAlerts();

    expect(result.isSuccess, isTrue);
    expect(result.dataOrNull, isNotNull);
    expect(result.dataOrNull!.length, 1);
    expect(local.cachedAlerts.length, 1);
  });

  test('getPendingAlerts falls back to cache when remote fails', () async {
    remote.getPendingAlertsError = Exception('remote failed');
    local.cachedAlerts = [
      FraudLockFixtures.alertModel(
        id: 'cached-alert',
        cardId: 'card-1',
        transactionId: 'tx-1',
        merchantName: 'Cached Merchant',
        amount: 10,
        occurredAt: FraudLockFixtures.date(),
        status: FraudAlertStatus.pending,
      ),
    ];

    final result = await repository.getPendingAlerts();

    expect(result.isSuccess, isTrue);
    expect(result.dataOrNull!.first.id, 'cached-alert');
  });

  test(
    'denyAlertAndLockCard returns case and writes locked card cache',
    () async {
      final result = await repository.denyAlertAndLockCard(
        alertId: 'alert-1',
        cardId: 'card-1',
      );

      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull!.status, FraudCaseStatus.open);
      expect(local.lastCachedCardStatus, isNotNull);
      expect(local.lastCachedCardStatus!.status, CardLockStatus.locked);
    },
  );

  test(
    'getCardSecurityStatus returns cached value when remote fails',
    () async {
      remote.getCardSecurityStatusError = Exception('offline');
      local.lastCachedCardStatus = FraudLockFixtures.cardStatusModel(
        cardId: 'card-9',
        status: CardLockStatus.locked,
        updatedAt: FraudLockFixtures.date(),
      );

      final result = await repository.getCardSecurityStatus(cardId: 'card-9');

      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull!.status, CardLockStatus.locked);
    },
  );

  test('confirmAlert returns failure when remote throws', () async {
    remote.confirmAlertError = Exception('fail confirm');

    final result = await repository.confirmAlert(alertId: 'alert-1');

    expect(result.isFailure, isTrue);
    expect(result.errorOrNull, isA<FraudLockFailure>());
  });
}

class _FakeRemoteDatasource implements FraudLockRemoteDatasource {
  Object? getPendingAlertsError;
  Object? confirmAlertError;
  Object? getCardSecurityStatusError;

  @override
  Future<void> confirmAlert({required String alertId}) async {
    if (confirmAlertError != null) {
      throw confirmAlertError!;
    }
  }

  @override
  Future<FraudCaseModel> denyAlertAndLockCard({
    required String alertId,
    required String cardId,
  }) async {
    return FraudCaseModel(
      id: 'case-1',
      alertId: alertId,
      cardId: cardId,
      status: FraudCaseStatus.open,
      createdAt: FraudLockFixtures.date(),
    );
  }

  @override
  Future<CardSecurityStatusModel> getCardSecurityStatus({
    required String cardId,
  }) async {
    if (getCardSecurityStatusError != null) {
      throw getCardSecurityStatusError!;
    }

    return CardSecurityStatusModel(
      cardId: cardId,
      status: CardLockStatus.active,
      updatedAt: FraudLockFixtures.date(),
    );
  }

  @override
  Future<FraudCaseModel> getFraudCaseStatus({required String caseId}) async {
    return FraudCaseModel(
      id: caseId,
      alertId: 'alert-1',
      cardId: 'card-1',
      status: FraudCaseStatus.inReview,
      createdAt: FraudLockFixtures.date(),
    );
  }

  @override
  Future<List<FraudAlertModel>> getPendingAlerts() async {
    if (getPendingAlertsError != null) {
      throw getPendingAlertsError!;
    }

    return [FraudLockFixtures.alertModel()];
  }
}

class _FakeLocalDatasource implements FraudLockLocalDatasource {
  List<FraudAlertModel> cachedAlerts = [];
  CardSecurityStatusModel? lastCachedCardStatus;

  @override
  Future<void> cacheCardSecurityStatus(CardSecurityStatusModel status) async {
    lastCachedCardStatus = status;
  }

  @override
  Future<void> cachePendingAlerts(List<FraudAlertModel> alerts) async {
    cachedAlerts = alerts;
  }

  @override
  Future<CardSecurityStatusModel?> getCachedCardSecurityStatus(
    String cardId,
  ) async {
    return lastCachedCardStatus;
  }

  @override
  Future<List<FraudAlertModel>> getCachedPendingAlerts() async {
    return cachedAlerts;
  }
}
