import 'package:finance_tracker/domain/validators/transaction_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TransactionValidator', () {
    group('validateTitle', () {
      test('should return null for valid title', () {
        expect(TransactionValidator.validateTitle('Groceries'), isNull);
        expect(TransactionValidator.validateTitle('Salary Payment'), isNull);
        expect(
          TransactionValidator.validateTitle('AB'),
          isNull,
        ); // 2 characters is valid
      });

      test('should return error for null title', () {
        expect(
          TransactionValidator.validateTitle(null),
          equals('Title is required'),
        );
      });

      test('should return error for empty title', () {
        expect(
          TransactionValidator.validateTitle(''),
          equals('Title is required'),
        );
        expect(
          TransactionValidator.validateTitle('   '),
          equals('Title is required'),
        );
      });

      test('should return error for title too short', () {
        expect(
          TransactionValidator.validateTitle('A'),
          equals('Title must be at least 2 characters long'),
        );
      });

      test('should return error for title too long', () {
        final longTitle = 'A' * 101;
        expect(
          TransactionValidator.validateTitle(longTitle),
          equals('Title must be less than 100 characters'),
        );
      });
    });

    group('validateAmount', () {
      test('should return null for valid amounts', () {
        expect(TransactionValidator.validateAmount('100'), isNull);
        expect(TransactionValidator.validateAmount('100.50'), isNull);
        expect(TransactionValidator.validateAmount('0.01'), isNull);
        expect(TransactionValidator.validateAmount('999999.99'), isNull);
      });

      test('should return error for null amount', () {
        expect(
          TransactionValidator.validateAmount(null),
          equals('Amount is required'),
        );
      });

      test('should return error for empty amount', () {
        expect(
          TransactionValidator.validateAmount(''),
          equals('Amount is required'),
        );
        expect(
          TransactionValidator.validateAmount('   '),
          equals('Amount is required'),
        );
      });

      test('should return error for invalid number format', () {
        expect(
          TransactionValidator.validateAmount('abc'),
          equals('Amount must be a valid number'),
        );
        expect(
          TransactionValidator.validateAmount('100abc'),
          equals('Amount must be a valid number'),
        );
        expect(
          TransactionValidator.validateAmount('100.50.25'),
          equals('Amount must be a valid number'),
        );
      });

      test('should return error for zero amount', () {
        expect(
          TransactionValidator.validateAmount('0'),
          equals('Amount must be greater than 0'),
        );
        expect(
          TransactionValidator.validateAmount('0.00'),
          equals('Amount must be greater than 0'),
        );
      });

      test('should return error for negative amount', () {
        expect(
          TransactionValidator.validateAmount('-100'),
          equals('Amount must be greater than 0'),
        );
        expect(
          TransactionValidator.validateAmount('-50.25'),
          equals('Amount must be greater than 0'),
        );
      });

      test('should return error for amount exceeding maximum', () {
        expect(
          TransactionValidator.validateAmount('1000000'),
          equals('Amount cannot exceed 999,999.99'),
        );
        expect(
          TransactionValidator.validateAmount('9999999.99'),
          equals('Amount cannot exceed 999,999.99'),
        );
      });
    });

    group('validateDate', () {
      test('should return null for valid dates', () {
        final today = DateTime.now();
        final yesterday = today.subtract(const Duration(days: 1));
        final tenYearsAgo = DateTime(today.year - 10, today.month, today.day);

        expect(TransactionValidator.validateDate(today), isNull);
        expect(TransactionValidator.validateDate(yesterday), isNull);
        expect(TransactionValidator.validateDate(tenYearsAgo), isNull);
      });

      test('should return error for null date', () {
        expect(
          TransactionValidator.validateDate(null),
          equals('Date is required'),
        );
      });

      test('should return error for future date', () {
        final tomorrow = DateTime.now().add(const Duration(days: 1));
        expect(
          TransactionValidator.validateDate(tomorrow),
          equals('Date cannot be in the future'),
        );
      });

      test('should return error for date too far in the past', () {
        final elevenYearsAgo = DateTime(DateTime.now().year - 11, 1, 1);
        expect(
          TransactionValidator.validateDate(elevenYearsAgo),
          equals('Date cannot be more than 10 years in the past'),
        );
      });
    });

    group('validateTransaction', () {
      test('should return all null errors for valid transaction', () {
        final today = DateTime.now();
        final errors = TransactionValidator.validateTransaction(
          title: 'Groceries',
          amount: '100.50',
          date: today,
        );

        expect(errors['title'], isNull);
        expect(errors['amount'], isNull);
        expect(errors['date'], isNull);
      });

      test('should return errors for invalid transaction', () {
        final errors = TransactionValidator.validateTransaction(
          title: '',
          amount: '-50',
          date: null,
        );

        expect(errors['title'], equals('Title is required'));
        expect(errors['amount'], equals('Amount must be greater than 0'));
        expect(errors['date'], equals('Date is required'));
      });
    });

    group('isTransactionValid', () {
      test('should return true when all errors are null', () {
        final errors = {'title': null, 'amount': null, 'date': null};

        expect(TransactionValidator.isTransactionValid(errors), isTrue);
      });

      test('should return false when any error is not null', () {
        final errors = {
          'title': null,
          'amount': 'Amount must be greater than 0',
          'date': null,
        };

        expect(TransactionValidator.isTransactionValid(errors), isFalse);
      });

      test('should return false when all errors are not null', () {
        final errors = {
          'title': 'Title is required',
          'amount': 'Amount must be greater than 0',
          'date': 'Date is required',
        };

        expect(TransactionValidator.isTransactionValid(errors), isFalse);
      });
    });
  });
}
