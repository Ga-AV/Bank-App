import 'package:bank_app/features/movements/data/models/transaction_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

enum TransactionPeriod {
  oneWeek,
  oneMonth,
  threeMonths,
  sixMonths,
  oneYear,
  all,
}

class TransactionsPage {
  final List<TransactionModel> transactions;
  final DocumentSnapshot<Map<String, dynamic>>? lastDocument;
  final bool hasMore;

  const TransactionsPage({
    required this.transactions,
    required this.lastDocument,
    required this.hasMore,
  });
}

abstract class TransactionsRemoteDatasource {
  Future<TransactionsPage> getTransactions({
    DocumentSnapshot<Map<String, dynamic>>? lastDocument,
    required TransactionPeriod period,
    int limit = 10,
  });
}

class TransactionsRemoteDatasourceImpl implements TransactionsRemoteDatasource {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;

  TransactionsRemoteDatasourceImpl(this.firestore, this.firebaseAuth);

  DateTime? _getStartDate(TransactionPeriod period) {
    final now = DateTime.now();

    switch (period) {
      case TransactionPeriod.oneWeek:
        return now.subtract(const Duration(days: 7));

      case TransactionPeriod.oneMonth:
        return DateTime(now.year, now.month - 1, now.day);

      case TransactionPeriod.threeMonths:
        return DateTime(now.year, now.month - 3, now.day);

      case TransactionPeriod.sixMonths:
        return DateTime(now.year, now.month - 6, now.day);

      case TransactionPeriod.oneYear:
        return DateTime(now.year - 1, now.month, now.day);

      case TransactionPeriod.all:
        return null;
    }
  }

  @override
  Future<TransactionsPage> getTransactions({
    DocumentSnapshot<Map<String, dynamic>>? lastDocument,
    required TransactionPeriod period,
    int limit = 10,
  }) async {
    final user = firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('Usuario no autenticado.');
    }

    final startDate = _getStartDate(period);

    Query<Map<String, dynamic>> query = firestore
        .collection('transactions')
        .where('userId', isEqualTo: user.uid);

    if (startDate != null) {
      query = query.where(
        'createdAt',
        isGreaterThanOrEqualTo: Timestamp.fromDate(startDate),
      );
    }

    query = query.orderBy('createdAt', descending: true).limit(limit);

    if (lastDocument != null) {
      query = query.startAfterDocument(lastDocument);
    }

    final snapshot = await query.get();

    final transactions = snapshot.docs.map((document) {
      final data = document.data();

      final timestamp = data['createdAt'] as Timestamp;

      return TransactionModel(
        id: document.id,
        userId: data['userId'] as String,
        title: data['title'] as String,
        amount: (data['amount'] as num).toDouble(),
        type: data['type'] as String,
        createdAt: timestamp.toDate(),
      );
    }).toList();

    final lastVisibleDocument = snapshot.docs.isNotEmpty
        ? snapshot.docs.last
        : lastDocument;

    return TransactionsPage(
      transactions: transactions,
      lastDocument: lastVisibleDocument,
      hasMore: snapshot.docs.length == limit,
    );
  }
}
