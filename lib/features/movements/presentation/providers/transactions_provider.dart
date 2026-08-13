import 'package:bank_app/features/movements/data/datasources/transactions_remote_datasource.dart';
import 'package:bank_app/features/movements/data/repositories/transactions_repository_impl.dart';
import 'package:bank_app/features/movements/domain/repositories/transactions_repository.dart';
import 'package:bank_app/features/movements/domain/usecases/get_transactions_usecase.dart';
import 'package:bank_app/features/movements/presentation/state/transactions_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseFirestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

final transactionsRemoteDatasourceProvider =
    Provider<TransactionsRemoteDatasource>((ref) {
      final firestore = ref.watch(firebaseFirestoreProvider);

      final firebaseAuth = ref.watch(firebaseAuthProvider);

      return TransactionsRemoteDatasourceImpl(firestore, firebaseAuth);
    });

final transactionsRepositoryProvider = Provider<TransactionsRepository>((ref) {
  final datasource = ref.watch(transactionsRemoteDatasourceProvider);

  return TransactionsRepositoryImpl(datasource);
});

final getTransactionsUseCaseProvider = Provider<GetTransactionsUseCase>((ref) {
  final repository = ref.watch(transactionsRepositoryProvider);

  return GetTransactionsUseCase(repository);
});

final transactionsProvider =
    NotifierProvider<TransactionsNotifier, TransactionsState>(
      TransactionsNotifier.new,
    );

class TransactionsNotifier extends Notifier<TransactionsState> {
  static const int pageSize = 10;

  DocumentSnapshot<Map<String, dynamic>>? _lastDocument;

  TransactionPeriod _period = TransactionPeriod.all;

  @override
  TransactionsState build() {
    return const TransactionsInitialState();
  }

  Future<void> loadInitialTransactions() async {
    state = const TransactionsLoadingState();

    _lastDocument = null;

    try {
      final useCase = ref.read(getTransactionsUseCaseProvider);

      final page = await useCase(
        lastDocument: null,
        period: _period,
        limit: pageSize,
      );

      _lastDocument = page.lastDocument;

      state = TransactionsLoadedState(
        transactions: page.transactions,
        hasMore: page.hasMore,
        period: _period,
      );
    } catch (e) {
      state = TransactionsErrorState(e.toString());
    }
  }

  Future<void> changePeriod(TransactionPeriod period) async {
    if (_period == period && state is TransactionsLoadedState) {
      return;
    }

    _period = period;

    await loadInitialTransactions();
  }

  Future<void> loadMoreTransactions() async {
    final currentState = state;

    if (currentState is! TransactionsLoadedState) {
      return;
    }

    if (!currentState.hasMore || currentState.loadingMore) {
      return;
    }

    state = currentState.copyWith(loadingMore: true);

    try {
      final useCase = ref.read(getTransactionsUseCaseProvider);

      final page = await useCase(
        lastDocument: _lastDocument,
        period: _period,
        limit: pageSize,
      );

      _lastDocument = page.lastDocument;

      state = currentState.copyWith(
        transactions: [...currentState.transactions, ...page.transactions],
        hasMore: page.hasMore,
        loadingMore: false,
      );
    } catch (e) {
      state = currentState.copyWith(loadingMore: false);
    }
  }
}
