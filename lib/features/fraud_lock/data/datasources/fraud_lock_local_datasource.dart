import 'dart:convert';

import 'package:bank_app/features/fraud_lock/data/models/card_security_status_model.dart';
import 'package:bank_app/features/fraud_lock/data/models/fraud_alert_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class FraudLockLocalDatasource {
  Future<void> cachePendingAlerts(List<FraudAlertModel> alerts);

  Future<List<FraudAlertModel>> getCachedPendingAlerts();

  Future<void> cacheCardSecurityStatus(CardSecurityStatusModel status);

  Future<CardSecurityStatusModel?> getCachedCardSecurityStatus(String cardId);
}

class FraudLockLocalDatasourceImpl implements FraudLockLocalDatasource {
  FraudLockLocalDatasourceImpl(this.preferences);

  final SharedPreferences preferences;

  static const _alertsKey = 'fraud_lock_pending_alerts';
  static const _cardStatusPrefix = 'fraud_lock_card_status_';

  @override
  Future<void> cachePendingAlerts(List<FraudAlertModel> alerts) async {
    final encoded = jsonEncode(alerts.map((item) => item.toJson()).toList());
    await preferences.setString(_alertsKey, encoded);
  }

  @override
  Future<List<FraudAlertModel>> getCachedPendingAlerts() async {
    final raw = preferences.getString(_alertsKey);
    if (raw == null) {
      return [];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => FraudAlertModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> cacheCardSecurityStatus(CardSecurityStatusModel status) async {
    final key = '$_cardStatusPrefix${status.cardId}';
    await preferences.setString(key, jsonEncode(status.toJson()));
  }

  @override
  Future<CardSecurityStatusModel?> getCachedCardSecurityStatus(
    String cardId,
  ) async {
    final key = '$_cardStatusPrefix$cardId';
    final raw = preferences.getString(key);
    if (raw == null) {
      return null;
    }

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return CardSecurityStatusModel.fromJson(decoded);
  }
}
