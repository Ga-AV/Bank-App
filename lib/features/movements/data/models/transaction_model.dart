import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/transaction_entity.dart';

part 'transaction_model.freezed.dart';

@freezed
abstract class TransactionModel
    with _$TransactionModel
    implements TransactionEntity {
  const factory TransactionModel({
    required String id,
    required String userId,
    required String title,
    required double amount,
    required String type,
    required DateTime createdAt,
  }) = _TransactionModel;
}
