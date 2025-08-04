import '../models/transaction.dart';

abstract class TransactionRepository {
  /// Fetches all transactions from the data source
  Future<List<Transaction>> fetchTransactions();

  /// Adds a new transaction to the data source
  Future<Transaction> addTransaction(Transaction transaction);

  /// Fetches the current account balance
  Future<double> fetchCurrentBalance();

  /// Updates the account balance
  Future<void> updateBalance(double newBalance);
}
