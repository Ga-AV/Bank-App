import 'package:bank_app/features/movements/data/datasources/transactions_remote_datasource.dart';

abstract class TransactionsRepository {
  Future<TransactionsPage> getTransactions({
    Object? lastDocument,
    required TransactionPeriod period,
    int limit = 10,
  });
}
