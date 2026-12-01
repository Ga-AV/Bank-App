import 'package:bank_app/features/fraud_lock/domain/usecases/confirm_fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/deny_alert_and_lock_card.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/get_fraud_alerts.dart';
import 'package:bank_app/features/fraud_lock/presentation/state/fraud_lock_notifier.dart';
import 'package:bank_app/features/fraud_lock/presentation/state/fraud_lock_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final getFraudAlertsProvider = Provider<GetFraudAlerts>((ref) {
  throw UnimplementedError();
});

final confirmFraudAlertProvider = Provider<ConfirmFraudAlert>((ref) {
  throw UnimplementedError();
});

final denyAlertAndLockCardProvider = Provider<DenyAlertAndLockCard>((ref) {
  throw UnimplementedError();
});

final fraudLockProvider =
    StateNotifierProvider<FraudLockNotifier, FraudLockState>((ref) {
      return FraudLockNotifier(
        getFraudAlerts: ref.watch(getFraudAlertsProvider),
        confirmFraudAlert: ref.watch(confirmFraudAlertProvider),
        denyAlertAndLockCard: ref.watch(denyAlertAndLockCardProvider),
      );
    });
