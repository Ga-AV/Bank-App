// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fraud_case_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FraudCaseModel _$FraudCaseModelFromJson(Map<String, dynamic> json) =>
    _FraudCaseModel(
      id: json['id'] as String,
      alertId: json['alertId'] as String,
      cardId: json['cardId'] as String,
      status: $enumDecode(_$FraudCaseStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$FraudCaseModelToJson(_FraudCaseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'alertId': instance.alertId,
      'cardId': instance.cardId,
      'status': _$FraudCaseStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$FraudCaseStatusEnumMap = {
  FraudCaseStatus.open: 'open',
  FraudCaseStatus.inReview: 'inReview',
  FraudCaseStatus.resolved: 'resolved',
};
