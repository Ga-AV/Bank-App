import 'package:bank_app/features/dashboard/presentation/views/widgets/bottomBar/widget/bottomBar.dart';
import 'package:bank_app/features/dashboard/presentation/views/widgets/transaction_title_widget.dart';
import 'package:bank_app/features/movements/data/datasources/transactions_remote_datasource.dart';
import 'package:bank_app/features/movements/presentation/providers/transactions_provider.dart';
import 'package:bank_app/features/movements/presentation/state/transactions_state.dart';
import 'package:bank_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Movements extends ConsumerStatefulWidget {
  const Movements({super.key});

  @override
  ConsumerState<Movements> createState() => _MovementsState();
}

class _MovementsState extends ConsumerState<Movements> {
  final ScrollController _scrollController = ScrollController();

  final List<String> filters = ["1W", "1M", "3M", "6M", "1Y", "All"];

  int selectedIndex = 5;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_onScroll);

    Future.microtask(() {
      ref.read(transactionsProvider.notifier).loadInitialTransactions();
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) {
      return;
    }

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 300) {
      ref.read(transactionsProvider.notifier).loadMoreTransactions();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  TransactionPeriod _getPeriod(int index) {
    switch (index) {
      case 0:
        return TransactionPeriod.oneWeek;

      case 1:
        return TransactionPeriod.oneMonth;

      case 2:
        return TransactionPeriod.threeMonths;

      case 3:
        return TransactionPeriod.sixMonths;

      case 4:
        return TransactionPeriod.oneYear;

      case 5:
      default:
        return TransactionPeriod.all;
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final transactionsState = ref.watch(transactionsProvider);

    final totalSpending = transactionsState is TransactionsLoadedState
        ? transactionsState.totalSpending
        : 0.0;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 246, 247, 246),
      bottomNavigationBar: BottomNavBar(page: 3),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F7),
              borderRadius: BorderRadius.circular(35),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 233, 238, 234),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(filters.length, (index) {
                        final isSelected = selectedIndex == index;

                        return GestureDetector(
                          onTap: () async {
                            setState(() {
                              selectedIndex = index;
                            });

                            await ref
                                .read(transactionsProvider.notifier)
                                .changePeriod(_getPeriod(index));
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color.fromRGBO(174, 183, 132, 1)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              filters[index],
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.black87,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(174, 183, 132, 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                loc.total_spendings,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Q${totalSpending.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              loc.from_selection,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color.fromRGBO(171, 179, 139, 1),
                                    Color.fromRGBO(212, 227, 187, 1),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                filters[selectedIndex],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  Text(
                    loc.recent_transactions,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Expanded(child: _buildTransactionsList(transactionsState)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTransactionsList(TransactionsState state) {
    if (state is TransactionsLoadingState) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is TransactionsErrorState) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 40, color: Colors.red),
            const SizedBox(height: 10),
            Text(state.message, textAlign: TextAlign.center),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(transactionsProvider.notifier)
                    .loadInitialTransactions();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state is TransactionsLoadedState) {
      if (state.transactions.isEmpty) {
        return const Center(child: Text('No transactions found.'));
      }

      return ListView.separated(
        controller: _scrollController,
        itemCount: state.transactions.length + (state.loadingMore ? 1 : 0),
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index >= state.transactions.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final transaction = state.transactions[index];

          final isIncome = transaction.type == 'income';

          final amount =
              '${isIncome ? '+' : '-'} Q${transaction.amount.toStringAsFixed(2)}';

          return TransactionTile(
            title: transaction.title,
            date: _formatDate(transaction.createdAt),
            amount: amount,
          );
        },
      );
    }

    return const SizedBox();
  }
}
