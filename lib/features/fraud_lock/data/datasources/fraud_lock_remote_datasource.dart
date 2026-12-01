import 'package:bank_app/features/fraud_lock/data/models/card_security_status_model.dart';
import 'package:bank_app/features/fraud_lock/data/models/fraud_alert_model.dart';
import 'package:bank_app/features/fraud_lock/data/models/fraud_case_model.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/card_security_status.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_alert.dart';
import 'package:bank_app/features/fraud_lock/domain/entities/fraud_case.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class FraudLockRemoteDatasource {
  Future<List<FraudAlertModel>> getPendingAlerts();

  Future<void> confirmAlert({required String alertId});

  Future<FraudCaseModel> denyAlertAndLockCard({
    required String alertId,
    required String cardId,
  });

  Future<CardSecurityStatusModel> getCardSecurityStatus({
    required String cardId,
  });

  Future<FraudCaseModel> getFraudCaseStatus({required String caseId});
}

class FraudLockRemoteDatasourceImpl implements FraudLockRemoteDatasource {
  FraudLockRemoteDatasourceImpl(this.firestore);

  final FirebaseFirestore firestore;

  static const _alertsCollection = 'fraud_alerts';
  static const _cardsCollection = 'cards';
  static const _casesCollection = 'fraud_cases';

  @override
  Future<List<FraudAlertModel>> getPendingAlerts() async {
    final snapshot = await firestore
        .collection(_alertsCollection)
        .where('status', isEqualTo: FraudAlertStatus.pending.name)
        .orderBy('occurredAt', descending: true)
        .limit(30)
        .get();

    return snapshot.docs.map(_fraudAlertFromDoc).toList();
  }

  @override
  Future<void> confirmAlert({required String alertId}) async {
    await firestore.collection(_alertsCollection).doc(alertId).update({
      'status': FraudAlertStatus.confirmed.name,
      'respondedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<FraudCaseModel> denyAlertAndLockCard({
    required String alertId,
    required String cardId,
  }) async {
    return firestore.runTransaction((transaction) async {
      final alertRef = firestore.collection(_alertsCollection).doc(alertId);
      final cardRef = firestore.collection(_cardsCollection).doc(cardId);
      final caseRef = firestore.collection(_casesCollection).doc();

      final now = DateTime.now();

      transaction.update(alertRef, {
        'status': FraudAlertStatus.denied.name,
        'respondedAt': FieldValue.serverTimestamp(),
      });

      transaction.set(cardRef, {
        'cardId': cardId,
        'status': CardLockStatus.locked.name,
        'updatedAt': Timestamp.fromDate(now),
      }, SetOptions(merge: true));

      transaction.set(caseRef, {
        'alertId': alertId,
        'cardId': cardId,
        'status': FraudCaseStatus.open.name,
        'createdAt': Timestamp.fromDate(now),
      });

      return FraudCaseModel(
        id: caseRef.id,
        alertId: alertId,
        cardId: cardId,
        status: FraudCaseStatus.open,
        createdAt: now,
      );
    });
  }

  @override
  Future<CardSecurityStatusModel> getCardSecurityStatus({
    required String cardId,
  }) async {
    final doc = await firestore.collection(_cardsCollection).doc(cardId).get();

    if (!doc.exists) {
      throw StateError('Card not found for id: $cardId');
    }

    return _cardSecurityStatusFromDoc(doc);
  }

  @override
  Future<FraudCaseModel> getFraudCaseStatus({required String caseId}) async {
    final doc = await firestore.collection(_casesCollection).doc(caseId).get();

    if (!doc.exists) {
      throw StateError('Fraud case not found for id: $caseId');
    }

    return _fraudCaseFromDoc(doc);
  }

  FraudAlertModel _fraudAlertFromDoc(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    final occurredAt =
        (data['occurredAt'] as Timestamp?)?.toDate() ?? DateTime.now();

    return FraudAlertModel(
      id: doc.id,
      cardId: data['cardId'] as String? ?? '',
      transactionId: data['transactionId'] as String? ?? '',
      merchantName: data['merchantName'] as String? ?? '',
      amount: ((data['amount'] as num?) ?? 0).toDouble(),
      occurredAt: occurredAt,
      status: _parseAlertStatus(data['status'] as String?),
    );
  }

  CardSecurityStatusModel _cardSecurityStatusFromDoc(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? <String, dynamic>{};
    final updatedAt =
        (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now();

    return CardSecurityStatusModel(
      cardId: doc.id,
      status: _parseCardStatus(data['status'] as String?),
      updatedAt: updatedAt,
    );
  }

  FraudCaseModel _fraudCaseFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    final createdAt =
        (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now();

    return FraudCaseModel(
      id: doc.id,
      alertId: data['alertId'] as String? ?? '',
      cardId: data['cardId'] as String? ?? '',
      status: _parseFraudCaseStatus(data['status'] as String?),
      createdAt: createdAt,
    );
  }

  FraudAlertStatus _parseAlertStatus(String? raw) {
    return FraudAlertStatus.values.firstWhere(
      (value) => value.name == raw,
      orElse: () => FraudAlertStatus.pending,
    );
  }

  CardLockStatus _parseCardStatus(String? raw) {
    return CardLockStatus.values.firstWhere(
      (value) => value.name == raw,
      orElse: () => CardLockStatus.active,
    );
  }

  FraudCaseStatus _parseFraudCaseStatus(String? raw) {
    return FraudCaseStatus.values.firstWhere(
      (value) => value.name == raw,
      orElse: () => FraudCaseStatus.open,
    );
  }
}
