import 'package:bank_app/features/movements/data/datasources/transactions_remote_datasource.dart';
import 'package:bank_app/features/movements/domain/repositories/transactions_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GetTransactionsUseCase {
  final TransactionsRepository repository;

  GetTransactionsUseCase(this.repository);

  Future<TransactionsPage> call({
    DocumentSnapshot<Map<String, dynamic>>? lastDocument,
    required TransactionPeriod period,
    int limit = 10,
  }) {
    return repository.getTransactions(
      lastDocument: lastDocument,
      period: period,
      limit: limit,
    );
  }
}
