import 'package:finance_tracker/domain/models/transaction.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Transaction', () {
    late Transaction transaction;
    late DateTime testDate;

    setUp(() {
      testDate = DateTime(2024, 1, 15);
      transaction = Transaction(
        id: 'test-id-123',
        title: 'Test Transaction',
        amount: 100.50,
        type: TransactionType.income,
        date: testDate,
      );
    });

    group('Constructor', () {
      test('should create transaction with all required fields', () {
        expect(transaction.id, equals('test-id-123'));
        expect(transaction.title, equals('Test Transaction'));
        expect(transaction.amount, equals(100.50));
        expect(transaction.type, equals(TransactionType.income));
        expect(transaction.date, equals(testDate));
      });
    });

    group('fromMap', () {
      test('should create transaction from map', () {
        final map = {
          'id': 'test-id-123',
          'title': 'Test Transaction',
          'amount': 100.50,
          'type': 'income',
          'date': '2024-01-15T00:00:00.000',
        };

        final result = Transaction.fromMap(map);

        expect(result.id, equals('test-id-123'));
        expect(result.title, equals('Test Transaction'));
        expect(result.amount, equals(100.50));
        expect(result.type, equals(TransactionType.income));
        expect(result.date, equals(testDate));
      });

      test('should handle integer amount', () {
        final map = {
          'id': 'test-id-123',
          'title': 'Test Transaction',
          'amount': 100,
          'type': 'expense',
          'date': '2024-01-15T00:00:00.000',
        };

        final result = Transaction.fromMap(map);

        expect(result.amount, equals(100.0));
        expect(result.type, equals(TransactionType.expense));
      });
    });

    group('toMap', () {
      test('should convert transaction to map', () {
        final result = transaction.toMap();

        expect(result['id'], equals('test-id-123'));
        expect(result['title'], equals('Test Transaction'));
        expect(result['amount'], equals(100.50));
        expect(result['type'], equals('income'));
        expect(result['date'], equals('2024-01-15T00:00:00.000'));
      });
    });

    group('copyWith', () {
      test('should create copy with updated fields', () {
        final updatedTransaction = transaction.copyWith(
          title: 'Updated Title',
          amount: 200.75,
          type: TransactionType.expense,
        );

        expect(updatedTransaction.id, equals(transaction.id));
        expect(updatedTransaction.title, equals('Updated Title'));
        expect(updatedTransaction.amount, equals(200.75));
        expect(updatedTransaction.type, equals(TransactionType.expense));
        expect(updatedTransaction.date, equals(transaction.date));
      });

      test('should create copy with unchanged fields when not specified', () {
        final updatedTransaction = transaction.copyWith(title: 'Updated Title');

        expect(updatedTransaction.id, equals(transaction.id));
        expect(updatedTransaction.title, equals('Updated Title'));
        expect(updatedTransaction.amount, equals(transaction.amount));
        expect(updatedTransaction.type, equals(transaction.type));
        expect(updatedTransaction.date, equals(transaction.date));
      });
    });

    group('generateId', () {
      test('should generate unique IDs', () {
        final id1 = Transaction.generateId();
        final id2 = Transaction.generateId();

        expect(id1, isNotEmpty);
        expect(id2, isNotEmpty);
        expect(id1, isNot(equals(id2)));
      });

      test('should generate valid UUID format', () {
        final id = Transaction.generateId();
        // UUID v4 format: xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx
        final uuidRegex = RegExp(
          r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
          caseSensitive: false,
        );

        expect(uuidRegex.hasMatch(id), isTrue);
      });
    });

    group('Equality', () {
      test('should be equal to identical transaction', () {
        final identicalTransaction = Transaction(
          id: 'test-id-123',
          title: 'Test Transaction',
          amount: 100.50,
          type: TransactionType.income,
          date: testDate,
        );

        expect(transaction, equals(identicalTransaction));
        expect(transaction.hashCode, equals(identicalTransaction.hashCode));
      });

      test('should not be equal to different transaction', () {
        final differentTransaction = Transaction(
          id: 'different-id',
          title: 'Different Transaction',
          amount: 200.75,
          type: TransactionType.expense,
          date: testDate,
        );

        expect(transaction, isNot(equals(differentTransaction)));
      });

      test('should not be equal to null', () {
        expect(transaction, isNot(equals(null)));
      });

      test('should not be equal to different type', () {
        expect(transaction, isNot(equals('string')));
      });
    });

    group('toString', () {
      test('should return meaningful string representation', () {
        final result = transaction.toString();

        expect(result, contains('test-id-123'));
        expect(result, contains('Test Transaction'));
        expect(result, contains('100.5'));
        expect(result, contains('TransactionType.income'));
        expect(result, contains('2024-01-15'));
      });
    });

    group('TransactionType', () {
      test('should have correct enum values', () {
        expect(TransactionType.values, hasLength(2));
        expect(TransactionType.values, contains(TransactionType.income));
        expect(TransactionType.values, contains(TransactionType.expense));
      });
    });
  });
}
