import 'package:bank_app/features/fraud_lock/domain/entities/card_security_status.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/domain_result.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';
import 'package:bank_app/features/fraud_lock/domain/repositories/fraud_lock_repository.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/confirm_fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/deny_alert_and_lock_card.dart';
import 'package:bank_app/features/fraud_lock/domain/usecases/get_fraud_alerts.dart';
import 'package:bank_app/features/fraud_lock/presentation/provider/fraud_lock_provider.dart';
import 'package:bank_app/features/fraud_lock/presentation/views/fraud_lock_security_center_view.dart';
import '../../support/fraud_lock_fixtures.dart';
import 'package:bank_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Security Center confirms and denies alerts until empty', (
    tester,
  ) async {
    final repository = _FakeFraudLockRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          getFraudAlertsProvider.overrideWithValue(GetFraudAlerts(repository)),
          confirmFraudAlertProvider.overrideWithValue(
            ConfirmFraudAlert(repository),
          ),
          denyAlertAndLockCardProvider.overrideWithValue(
            DenyAlertAndLockCard(repository),
          ),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const FraudLockSecurityCenterView(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Coffee Shop'), findsOneWidget);
    expect(find.text('Online Store'), findsOneWidget);

    await tester.tap(find.text('It was me').first);
    await tester.pumpAndSettle();

    expect(find.text('Coffee Shop'), findsNothing);
    expect(find.text('Online Store'), findsOneWidget);

    await tester.tap(find.text("It wasn't me"));
    await tester.pumpAndSettle();

    expect(find.text('No suspicious transactions right now'), findsOneWidget);
  });
}

class _FakeFraudLockRepository implements FraudLockRepository {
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
        id: 'case-001',
        alertId: alertId,
        cardId: cardId,
        status: FraudCaseStatus.open,
        createdAt: FraudLockFixtures.date(),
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
    return DomainResult.success(List<FraudAlert>.from(_alerts));
  }
}
