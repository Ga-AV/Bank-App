import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/confirm_fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/deny_alert_and_lock_card.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/get_fraud_alerts.dart';
import 'package:bank_app/features/fraud_lock/presentation/state/fraud_lock_state.dart';
import 'package:flutter_riverpod/legacy.dart';

class FraudLockNotifier extends StateNotifier<FraudLockState> {
  FraudLockNotifier({
    required this.getFraudAlerts,
    required this.confirmFraudAlert,
    required this.denyAlertAndLockCard,
  }) : super(const FraudLockState());

  final GetFraudAlerts getFraudAlerts;
  final ConfirmFraudAlert confirmFraudAlert;
  final DenyAlertAndLockCard denyAlertAndLockCard;

  Future<void> loadAlerts() async {
    state = state.copyWith(isLoading: true, error: null, infoMessage: null);

    final result = await getFraudAlerts();
    if (result.isFailure) {
      state = state.copyWith(
        isLoading: false,
        error: result.errorOrNull?.message ?? 'Could not load alerts',
      );
      return;
    }

    state = state.copyWith(
      isLoading: false,
      alerts: result.dataOrNull ?? const [],
    );
  }

  Future<void> confirm(String alertId) async {
    _setProcessing(alertId, true);

    final result = await confirmFraudAlert(alertId: alertId);
    if (result.isFailure) {
      _setProcessing(alertId, false);
      state = state.copyWith(
        error: result.errorOrNull?.message ?? 'Could not confirm alert',
      );
      return;
    }

    final updatedAlerts = state.alerts
        .where((item) => item.id != alertId)
        .toList();
    _setProcessing(alertId, false);
    state = state.copyWith(
      alerts: updatedAlerts,
      infoMessage: 'confirmed',
      error: null,
    );
  }

  Future<void> deny(FraudAlert alert) async {
    _setProcessing(alert.id, true);

    final result = await denyAlertAndLockCard(
      alertId: alert.id,
      cardId: alert.cardId,
    );

    if (result.isFailure) {
      _setProcessing(alert.id, false);
      state = state.copyWith(
        error: result.errorOrNull?.message ?? 'Could not deny and lock card',
      );
      return;
    }

    final updatedAlerts = state.alerts
        .where((item) => item.id != alert.id)
        .toList();
    _setProcessing(alert.id, false);
    state = state.copyWith(
      alerts: updatedAlerts,
      infoMessage: 'locked:${result.dataOrNull?.id ?? ''}',
      error: null,
    );
  }

  Future<void> refresh() => loadAlerts();

  void clearMessages() {
    state = state.copyWith(error: null, infoMessage: null);
  }

  void _setProcessing(String alertId, bool processing) {
    final processingIds = <String>{...state.processingAlertIds};

    if (processing) {
      processingIds.add(alertId);
    } else {
      processingIds.remove(alertId);
    }

    state = state.copyWith(processingAlertIds: processingIds);
  }
}
