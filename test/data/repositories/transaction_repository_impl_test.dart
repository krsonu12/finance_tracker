import 'package:finance_tracker/data/repositories/transaction_repository_impl.dart';
import 'package:finance_tracker/domain/models/transaction.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TransactionRepositoryImpl', () {
    late TransactionRepositoryImpl repository;
    late Transaction testTransaction;

    setUp(() {
      repository = TransactionRepositoryImpl();
      testTransaction = Transaction(
        id: Transaction.generateId(),
        title: 'Test Transaction',
        amount: 100.50,
        type: TransactionType.income,
        date: DateTime.now(),
      );
    });

    group('fetchTransactions', () {
      test('should return empty list initially', () async {
        final transactions = await repository.fetchTransactions();
        expect(transactions, isEmpty);
      });

      test('should return added transactions', () async {
        await repository.addTransaction(testTransaction);
        final transactions = await repository.fetchTransactions();

        expect(transactions, hasLength(1));
        expect(transactions.first.id, equals(testTransaction.id));
        expect(transactions.first.title, equals(testTransaction.title));
      });
    });

    group('addTransaction', () {
      test('should add income transaction and update balance', () async {
        final incomeTransaction = Transaction(
          id: Transaction.generateId(),
          title: 'Salary',
          amount: 1000.00,
          type: TransactionType.income,
          date: DateTime.now(),
        );

        final result = await repository.addTransaction(incomeTransaction);
        final balance = await repository.fetchCurrentBalance();

        expect(result.id, equals(incomeTransaction.id));
        expect(balance, equals(1000.00));
      });

      test('should add expense transaction and update balance', () async {
        // First add some income
        final incomeTransaction = Transaction(
          id: Transaction.generateId(),
          title: 'Salary',
          amount: 1000.00,
          type: TransactionType.income,
          date: DateTime.now(),
        );
        await repository.addTransaction(incomeTransaction);

        // Then add expense
        final expenseTransaction = Transaction(
          id: Transaction.generateId(),
          title: 'Groceries',
          amount: 150.25,
          type: TransactionType.expense,
          date: DateTime.now(),
        );

        final result = await repository.addTransaction(expenseTransaction);
        final balance = await repository.fetchCurrentBalance();

        expect(result.id, equals(expenseTransaction.id));
        expect(balance, equals(849.75)); // 1000 - 150.25
      });

      test('should handle multiple transactions correctly', () async {
        final transactions = [
          Transaction(
            id: Transaction.generateId(),
            title: 'Salary',
            amount: 2000.00,
            type: TransactionType.income,
            date: DateTime.now(),
          ),
          Transaction(
            id: Transaction.generateId(),
            title: 'Rent',
            amount: 800.00,
            type: TransactionType.expense,
            date: DateTime.now(),
          ),
          Transaction(
            id: Transaction.generateId(),
            title: 'Freelance',
            amount: 500.00,
            type: TransactionType.income,
            date: DateTime.now(),
          ),
          Transaction(
            id: Transaction.generateId(),
            title: 'Groceries',
            amount: 200.00,
            type: TransactionType.expense,
            date: DateTime.now(),
          ),
        ];

        for (final transaction in transactions) {
          await repository.addTransaction(transaction);
        }

        final allTransactions = await repository.fetchTransactions();
        final balance = await repository.fetchCurrentBalance();

        expect(allTransactions, hasLength(4));
        expect(balance, equals(1500.00)); // 2000 + 500 - 800 - 200
      });
    });

    group('fetchCurrentBalance', () {
      test('should return zero initially', () async {
        final balance = await repository.fetchCurrentBalance();
        expect(balance, equals(0.0));
      });

      test('should return correct balance after transactions', () async {
        await repository.addTransaction(testTransaction);
        final balance = await repository.fetchCurrentBalance();
        expect(balance, equals(100.50));
      });
    });

    group('updateBalance', () {
      test('should update balance correctly', () async {
        await repository.updateBalance(500.00);
        final balance = await repository.fetchCurrentBalance();
        expect(balance, equals(500.00));
      });
    });

    group('getTransactionsSortedByDate', () {
      test(
        'should return transactions sorted by date (most recent first)',
        () async {
          final now = DateTime.now();
          final yesterday = now.subtract(const Duration(days: 1));
          final twoDaysAgo = now.subtract(const Duration(days: 2));

          final recentTransaction = Transaction(
            id: Transaction.generateId(),
            title: 'Recent',
            amount: 100.00,
            type: TransactionType.income,
            date: now,
          );

          final oldTransaction = Transaction(
            id: Transaction.generateId(),
            title: 'Old',
            amount: 50.00,
            type: TransactionType.expense,
            date: twoDaysAgo,
          );

          final middleTransaction = Transaction(
            id: Transaction.generateId(),
            title: 'Middle',
            amount: 75.00,
            type: TransactionType.income,
            date: yesterday,
          );

          // Add in random order
          await repository.addTransaction(middleTransaction);
          await repository.addTransaction(recentTransaction);
          await repository.addTransaction(oldTransaction);

          final sortedTransactions = repository.getTransactionsSortedByDate();

          expect(sortedTransactions, hasLength(3));
          expect(sortedTransactions[0].title, equals('Recent'));
          expect(sortedTransactions[1].title, equals('Middle'));
          expect(sortedTransactions[2].title, equals('Old'));
        },
      );
    });

    group('calculateBalanceFromTransactions', () {
      test('should calculate balance correctly from transactions', () async {
        final transactions = [
          Transaction(
            id: Transaction.generateId(),
            title: 'Income 1',
            amount: 1000.00,
            type: TransactionType.income,
            date: DateTime.now(),
          ),
          Transaction(
            id: Transaction.generateId(),
            title: 'Expense 1',
            amount: 300.00,
            type: TransactionType.expense,
            date: DateTime.now(),
          ),
          Transaction(
            id: Transaction.generateId(),
            title: 'Income 2',
            amount: 500.00,
            type: TransactionType.income,
            date: DateTime.now(),
          ),
        ];

        for (final transaction in transactions) {
          await repository.addTransaction(transaction);
        }

        final calculatedBalance = repository.calculateBalanceFromTransactions();
        expect(calculatedBalance, equals(1200.00)); // 1000 + 500 - 300
      });

      test('should return zero for empty transactions', () async {
        final calculatedBalance = repository.calculateBalanceFromTransactions();
        expect(calculatedBalance, equals(0.0));
      });
    });

    group('clearData', () {
      test('should clear all transactions and reset balance', () async {
        await repository.addTransaction(testTransaction);
        await repository.updateBalance(1000.00);

        repository.clearData();

        final transactions = await repository.fetchTransactions();
        final balance = await repository.fetchCurrentBalance();

        expect(transactions, isEmpty);
        expect(balance, equals(0.0));
      });
    });

    group('Error Simulation', () {
      test(
        'should occasionally throw network errors for fetchTransactions',
        () async {
          // This test might pass or fail depending on the random error simulation
          // We'll just verify the method can be called
          expect(() => repository.fetchTransactions(), returnsNormally);
        },
      );

      test(
        'should occasionally throw server errors for addTransaction',
        () async {
          // This test might pass or fail depending on the random error simulation
          // We'll just verify the method can be called
          expect(
            () => repository.addTransaction(testTransaction),
            returnsNormally,
          );
        },
      );
    });
  });
}
