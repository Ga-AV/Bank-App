// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_security_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardSecurityStatusModel _$CardSecurityStatusModelFromJson(
  Map<String, dynamic> json,
) => _CardSecurityStatusModel(
  cardId: json['cardId'] as String,
  status: $enumDecode(_$CardLockStatusEnumMap, json['status']),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$CardSecurityStatusModelToJson(
  _CardSecurityStatusModel instance,
) => <String, dynamic>{
  'cardId': instance.cardId,
  'status': _$CardLockStatusEnumMap[instance.status]!,
  'updatedAt': instance.updatedAt.toIso8601String(),
};

const _$CardLockStatusEnumMap = {
  CardLockStatus.active: 'active',
  CardLockStatus.locked: 'locked',
};
