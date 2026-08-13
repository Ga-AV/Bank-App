import 'package:bank_app/features/movements/data/datasources/transactions_remote_datasource.dart';
import 'package:bank_app/features/movements/domain/entities/transaction_entity.dart';

sealed class TransactionsState {
  const TransactionsState();
}

final class TransactionsInitialState extends TransactionsState {
  const TransactionsInitialState();
}

final class TransactionsLoadingState extends TransactionsState {
  const TransactionsLoadingState();
}

final class TransactionsLoadedState extends TransactionsState {
  final List<TransactionEntity> transactions;
  final bool hasMore;
  final bool loadingMore;
  final TransactionPeriod period;

  const TransactionsLoadedState({
    required this.transactions,
    required this.hasMore,
    required this.period,
    this.loadingMore = false,
  });

  double get totalSpending {
    return transactions
        .where((transaction) => transaction.type == 'expense')
        .fold(0.0, (total, transaction) => total + transaction.amount);
  }

  TransactionsLoadedState copyWith({
    List<TransactionEntity>? transactions,
    bool? hasMore,
    bool? loadingMore,
    TransactionPeriod? period,
  }) {
    return TransactionsLoadedState(
      transactions: transactions ?? this.transactions,
      hasMore: hasMore ?? this.hasMore,
      loadingMore: loadingMore ?? this.loadingMore,
      period: period ?? this.period,
    );
  }
}

final class TransactionsErrorState extends TransactionsState {
  final String message;

  const TransactionsErrorState(this.message);
}
