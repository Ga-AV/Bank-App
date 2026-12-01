import 'package:bank_app/features/fraud_lock/data/models/card_security_status_model.dart';
import 'package:bank_app/features/fraud_lock/data/models/fraud_alert_model.dart';
import 'package:bank_app/features/fraud_lock/data/models/fraud_case_model.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/card_security_status.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';

class FraudLockFixtures {
  static DateTime date([int day = 30]) => DateTime(2026, 11, day);

  static FraudAlert alert({
    String id = 'alert-1',
    String cardId = 'card-1',
    String transactionId = 'txn-1',
    String merchantName = 'Unknown Merchant',
    double amount = 499.99,
    DateTime? occurredAt,
    FraudAlertStatus status = FraudAlertStatus.pending,
  }) {
    return FraudAlert(
      id: id,
      cardId: cardId,
      transactionId: transactionId,
      merchantName: merchantName,
      amount: amount,
      occurredAt: occurredAt ?? date(),
      status: status,
    );
  }

  static FraudCase fraudCase({
    String id = 'case-1',
    String alertId = 'alert-1',
    String cardId = 'card-1',
    FraudCaseStatus status = FraudCaseStatus.open,
    DateTime? createdAt,
  }) {
    return FraudCase(
      id: id,
      alertId: alertId,
      cardId: cardId,
      status: status,
      createdAt: createdAt ?? date(),
    );
  }

  static CardSecurityStatus cardStatus({
    String cardId = 'card-1',
    CardLockStatus status = CardLockStatus.active,
    DateTime? updatedAt,
  }) {
    return CardSecurityStatus(
      cardId: cardId,
      status: status,
      updatedAt: updatedAt ?? date(),
    );
  }

  static FraudAlertModel alertModel({
    String id = 'alert-1',
    String cardId = 'card-1',
    String transactionId = 'txn-1',
    String merchantName = 'Remote Merchant',
    double amount = 20,
    DateTime? occurredAt,
    FraudAlertStatus status = FraudAlertStatus.pending,
  }) {
    return FraudAlertModel(
      id: id,
      cardId: cardId,
      transactionId: transactionId,
      merchantName: merchantName,
      amount: amount,
      occurredAt: occurredAt ?? date(),
      status: status,
    );
  }

  static FraudCaseModel fraudCaseModel({
    String id = 'case-1',
    String alertId = 'alert-1',
    String cardId = 'card-1',
    FraudCaseStatus status = FraudCaseStatus.open,
    DateTime? createdAt,
  }) {
    return FraudCaseModel(
      id: id,
      alertId: alertId,
      cardId: cardId,
      status: status,
      createdAt: createdAt ?? date(),
    );
  }

  static CardSecurityStatusModel cardStatusModel({
    String cardId = 'card-1',
    CardLockStatus status = CardLockStatus.active,
    DateTime? updatedAt,
  }) {
    return CardSecurityStatusModel(
      cardId: cardId,
      status: status,
      updatedAt: updatedAt ?? date(),
    );
  }

  static List<FraudAlert> defaultAlerts() {
    return [
      alert(
        id: 'a-1',
        cardId: 'c-1',
        transactionId: 't-1',
        merchantName: 'Coffee Shop',
        amount: 25.0,
      ),
      alert(
        id: 'a-2',
        cardId: 'c-2',
        transactionId: 't-2',
        merchantName: 'Online Store',
        amount: 220.0,
      ),
    ];
  }
}
