import 'package:bank_app/features/dashboard/presentation/views/widgets/bottomBar/widget/bottomBar.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/presentation/provider/fraud_lock_provider.dart';
import 'package:bank_app/features/fraud_lock/presentation/state/fraud_lock_state.dart';
import 'package:bank_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FraudLockSecurityCenterView extends ConsumerStatefulWidget {
  const FraudLockSecurityCenterView({super.key});

  @override
  ConsumerState<FraudLockSecurityCenterView> createState() =>
      _FraudLockSecurityCenterViewState();
}

class _FraudLockSecurityCenterViewState
    extends ConsumerState<FraudLockSecurityCenterView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(fraudLockProvider.notifier).loadAlerts());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(fraudLockProvider);
    final notifier = ref.read(fraudLockProvider.notifier);
    final isWide = MediaQuery.sizeOf(context).width > 700;

    ref.listen(fraudLockProvider, (previous, next) {
      if (!mounted) {
        return;
      }

      if (next.error != null && next.error != previous?.error) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(next.error!)));
      }

      if (next.infoMessage != null &&
          next.infoMessage != previous?.infoMessage) {
        final localizedMessage = _mapInfoMessage(next.infoMessage!, l10n);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(localizedMessage)));
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.security_center_title),
        actions: [
          IconButton(
            onPressed: state.isLoading ? null : notifier.refresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(page: 1),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isWide ? 720 : double.infinity),
          child: RefreshIndicator(
            onRefresh: notifier.refresh,
            child: _Body(state: state, l10n: l10n),
          ),
        ),
      ),
    );
  }

  String _mapInfoMessage(String token, AppLocalizations l10n) {
    if (token == 'confirmed') {
      return l10n.security_center_confirmed_message;
    }

    if (token.startsWith('locked:')) {
      final caseId = token.replaceFirst('locked:', '');
      return l10n.security_center_locked_message(caseId);
    }

    return token;
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.state, required this.l10n});

  final FraudLockState state;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (state.isLoading && state.alerts.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.alerts.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 140),
          const Icon(Icons.verified_user_outlined, size: 64),
          const SizedBox(height: 12),
          Center(
            child: Text(
              l10n.security_center_empty,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      );
    }

    final alerts = state.alerts;

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemBuilder: (_, index) {
        final alert = alerts[index];
        final processing = state.processingAlertIds.contains(alert.id);
        return _AlertCard(alert: alert, processing: processing, l10n: l10n);
      },
      separatorBuilder: (_, index) => const SizedBox(height: 12),
      itemCount: alerts.length,
    );
  }
}

class _AlertCard extends ConsumerWidget {
  const _AlertCard({
    required this.alert,
    required this.processing,
    required this.l10n,
  });

  final FraudAlert alert;
  final bool processing;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(fraudLockProvider.notifier);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              alert.merchantName,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              '${l10n.security_center_amount}: \$${alert.amount.toStringAsFixed(2)}',
            ),
            Text('${l10n.security_center_transaction}: ${alert.transactionId}'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: processing
                        ? null
                        : () => notifier.confirm(alert.id),
                    child: processing
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.security_center_confirm_action),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: processing ? null : () => notifier.deny(alert),
                    child: Text(l10n.security_center_deny_action),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
