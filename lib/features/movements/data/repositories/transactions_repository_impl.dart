import 'package:bank_app/features/movements/data/datasources/transactions_remote_datasource.dart';
import 'package:bank_app/features/movements/domain/repositories/transactions_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionsRepositoryImpl implements TransactionsRepository {
  final TransactionsRemoteDatasource datasource;

  TransactionsRepositoryImpl(this.datasource);

  @override
  Future<TransactionsPage> getTransactions({
    Object? lastDocument,
    required TransactionPeriod period,
    int limit = 10,
  }) async {
    return datasource.getTransactions(
      lastDocument: lastDocument as DocumentSnapshot<Map<String, dynamic>>?,
      period: period,
      limit: limit,
    );
  }
}
