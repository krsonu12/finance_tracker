import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/transaction_repository_impl.dart';
import '../../domain/models/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';

part 'transaction_providers.g.dart';

// Repository provider
@riverpod
TransactionRepository transactionRepository(TransactionRepositoryRef ref) {
  return TransactionRepositoryImpl();
}

// Transactions state notifier
@riverpod
class TransactionsNotifier extends _$TransactionsNotifier {
  @override
  Future<List<Transaction>> build() async {
    final repository = ref.read(transactionRepositoryProvider);
    return await repository.fetchTransactions();
  }

  Future<void> addTransaction(Transaction transaction) async {
    state = const AsyncValue.loading();

    try {
      final repository = ref.read(transactionRepositoryProvider);
      await repository.addTransaction(transaction);

      // Refresh the transactions list
      final updatedTransactions = await repository.fetchTransactions();
      state = AsyncValue.data(updatedTransactions);

      // Invalidate balance provider to refresh balance
      ref.invalidate(balanceNotifierProvider);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refreshTransactions() async {
    state = const AsyncValue.loading();

    try {
      final repository = ref.read(transactionRepositoryProvider);
      final transactions = await repository.fetchTransactions();
      state = AsyncValue.data(transactions);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

// Balance state notifier
@riverpod
class BalanceNotifier extends _$BalanceNotifier {
  @override
  Future<double> build() async {
    final repository = ref.read(transactionRepositoryProvider);
    return await repository.fetchCurrentBalance();
  }

  Future<void> refreshBalance() async {
    state = const AsyncValue.loading();

    try {
      final repository = ref.read(transactionRepositoryProvider);
      final balance = await repository.fetchCurrentBalance();
      state = AsyncValue.data(balance);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

// Sorted transactions provider
@riverpod
List<Transaction> sortedTransactions(SortedTransactionsRef ref) {
  final transactionsAsync = ref.watch(transactionsNotifierProvider);

  return transactionsAsync.when(
    data: (transactions) {
      final sortedTransactions = List<Transaction>.from(transactions);
      sortedTransactions.sort((a, b) => b.date.compareTo(a.date));
      return sortedTransactions;
    },
    loading: () => [],
    error: (_, __) => [],
  );
}

// Transaction statistics provider
@riverpod
Map<String, double> transactionStats(TransactionStatsRef ref) {
  final transactionsAsync = ref.watch(transactionsNotifierProvider);

  return transactionsAsync.when(
    data: (transactions) {
      double totalIncome = 0.0;
      double totalExpense = 0.0;

      for (final transaction in transactions) {
        if (transaction.type == TransactionType.income) {
          totalIncome += transaction.amount;
        } else {
          totalExpense += transaction.amount;
        }
      }

      return {
        'totalIncome': totalIncome,
        'totalExpense': totalExpense,
        'netAmount': totalIncome - totalExpense,
      };
    },
    loading: () => {'totalIncome': 0.0, 'totalExpense': 0.0, 'netAmount': 0.0},
    error: (_, __) => {
      'totalIncome': 0.0,
      'totalExpense': 0.0,
      'netAmount': 0.0,
    },
  );
}
