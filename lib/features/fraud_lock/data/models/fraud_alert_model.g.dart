// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fraud_alert_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FraudAlertModel _$FraudAlertModelFromJson(Map<String, dynamic> json) =>
    _FraudAlertModel(
      id: json['id'] as String,
      cardId: json['cardId'] as String,
      transactionId: json['transactionId'] as String,
      merchantName: json['merchantName'] as String,
      amount: (json['amount'] as num).toDouble(),
      occurredAt: DateTime.parse(json['occurredAt'] as String),
      status:
          $enumDecodeNullable(_$FraudAlertStatusEnumMap, json['status']) ??
          FraudAlertStatus.pending,
    );

Map<String, dynamic> _$FraudAlertModelToJson(_FraudAlertModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cardId': instance.cardId,
      'transactionId': instance.transactionId,
      'merchantName': instance.merchantName,
      'amount': instance.amount,
      'occurredAt': instance.occurredAt.toIso8601String(),
      'status': _$FraudAlertStatusEnumMap[instance.status]!,
    };

const _$FraudAlertStatusEnumMap = {
  FraudAlertStatus.pending: 'pending',
  FraudAlertStatus.confirmed: 'confirmed',
  FraudAlertStatus.denied: 'denied',
};
