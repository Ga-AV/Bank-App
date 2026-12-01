import 'package:bank_app/features/fraud_lock/data/datasources/fraud_lock_local_datasource.dart';
import 'package:bank_app/features/fraud_lock/data/datasources/fraud_lock_remote_datasource.dart';
import 'package:bank_app/features/fraud_lock/data/models/card_security_status_model.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/card_security_status.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/domain_result.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_lock_failure.dart';
import 'package:bank_app/features/fraud_lock/domain/repositories/fraud_lock_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FraudLockRepositoryImpl implements FraudLockRepository {
  FraudLockRepositoryImpl({required this.remote, required this.local});

  final FraudLockRemoteDatasource remote;
  final FraudLockLocalDatasource local;

  @override
  Future<DomainResult<void>> confirmAlert({required String alertId}) async {
    try {
      await remote.confirmAlert(alertId: alertId);
      return const DomainResult.success(null);
    } catch (error) {
      return DomainResult.failure(
        _mapError(error, fallback: 'Unable to confirm alert'),
      );
    }
  }

  @override
  Future<DomainResult<FraudCase>> denyAlertAndLockCard({
    required String alertId,
    required String cardId,
  }) async {
    try {
      final created = await remote.denyAlertAndLockCard(
        alertId: alertId,
        cardId: cardId,
      );

      await local.cacheCardSecurityStatus(
        CardSecurityStatusModel(
          cardId: cardId,
          status: CardLockStatus.locked,
          updatedAt: created.createdAt,
        ),
      );

      return DomainResult.success(created.toEntity());
    } catch (error) {
      return DomainResult.failure(
        _mapError(error, fallback: 'Unable to lock card and create fraud case'),
      );
    }
  }

  @override
  Future<DomainResult<CardSecurityStatus>> getCardSecurityStatus({
    required String cardId,
  }) async {
    try {
      final remoteStatus = await remote.getCardSecurityStatus(cardId: cardId);
      await local.cacheCardSecurityStatus(remoteStatus);
      return DomainResult.success(remoteStatus.toEntity());
    } catch (error) {
      final cached = await local.getCachedCardSecurityStatus(cardId);
      if (cached != null) {
        return DomainResult.success(cached.toEntity());
      }

      return DomainResult.failure(
        _mapError(error, fallback: 'Unable to fetch card security status'),
      );
    }
  }

  @override
  Future<DomainResult<FraudCase>> getFraudCaseStatus({
    required String caseId,
  }) async {
    try {
      final remoteCase = await remote.getFraudCaseStatus(caseId: caseId);
      return DomainResult.success(remoteCase.toEntity());
    } catch (error) {
      return DomainResult.failure(
        _mapError(error, fallback: 'Unable to fetch fraud case status'),
      );
    }
  }

  @override
  Future<DomainResult<List<FraudAlert>>> getPendingAlerts() async {
    try {
      final remoteAlerts = await remote.getPendingAlerts();
      await local.cachePendingAlerts(remoteAlerts);
      return DomainResult.success(
        remoteAlerts.map((item) => item.toEntity()).toList(),
      );
    } catch (error) {
      final cachedAlerts = await local.getCachedPendingAlerts();
      if (cachedAlerts.isNotEmpty) {
        return DomainResult.success(
          cachedAlerts.map((item) => item.toEntity()).toList(),
        );
      }

      return DomainResult.failure(
        _mapError(error, fallback: 'Unable to fetch pending alerts'),
      );
    }
  }

  FraudLockFailure _mapError(Object error, {required String fallback}) {
    if (error is FirebaseException) {
      return FraudLockFailure(
        type: FraudLockFailureType.network,
        message: error.message ?? fallback,
      );
    }

    if (error is StateError) {
      return FraudLockFailure(
        type: FraudLockFailureType.notFound,
        message: error.message,
      );
    }

    return FraudLockFailure(
      type: FraudLockFailureType.unknown,
      message: fallback,
    );
  }
}
