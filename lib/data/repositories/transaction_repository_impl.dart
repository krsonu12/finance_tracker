import '../../domain/models/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final List<Transaction> _transactions = [];
  double _balance = 0.0;

  @override
  Future<List<Transaction>> fetchTransactions() async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 800));

    // Simulate potential network error (1% chance) - disabled for testing
    // if (DateTime.now().millisecond % 100 == 0) {
    //   throw Exception('Network error occurred');
    // }

    return List.from(_transactions);
  }

  @override
  Future<Transaction> addTransaction(Transaction transaction) async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Simulate potential server error (0.5% chance) - disabled for testing
    // if (DateTime.now().millisecond % 200 == 0) {
    //   throw Exception('Server error occurred');
    // }

    _transactions.add(transaction);

    // Update balance
    if (transaction.type == TransactionType.income) {
      _balance += transaction.amount;
    } else {
      _balance -= transaction.amount;
    }

    return transaction;
  }

  @override
  Future<double> fetchCurrentBalance() async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 300));

    // Simulate potential network error (0.5% chance) - disabled for testing
    // if (DateTime.now().millisecond % 200 == 0) {
    //   throw Exception('Failed to fetch balance');
    // }

    return _balance;
  }

  @override
  Future<void> updateBalance(double newBalance) async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 200));

    _balance = newBalance;
  }

  // Helper method to get transactions sorted by date (most recent first)
  List<Transaction> getTransactionsSortedByDate() {
    final sortedTransactions = List<Transaction>.from(_transactions);
    sortedTransactions.sort((a, b) => b.date.compareTo(a.date));
    return sortedTransactions;
  }

  // Helper method to calculate balance from transactions
  double calculateBalanceFromTransactions() {
    return _transactions.fold(0.0, (balance, transaction) {
      if (transaction.type == TransactionType.income) {
        return balance + transaction.amount;
      } else {
        return balance - transaction.amount;
      }
    });
  }

  // Helper method to clear all data (for testing)
  void clearData() {
    _transactions.clear();
    _balance = 0.0;
  }
}
