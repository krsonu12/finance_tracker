class TransactionValidator {
  /// Validates transaction title
  static String? validateTitle(String? title) {
    if (title == null || title.trim().isEmpty) {
      return 'Title is required';
    }
    if (title.trim().length < 2) {
      return 'Title must be at least 2 characters long';
    }
    if (title.trim().length > 100) {
      return 'Title must be less than 100 characters';
    }
    return null;
  }

  /// Validates transaction amount
  static String? validateAmount(String? amount) {
    if (amount == null || amount.trim().isEmpty) {
      return 'Amount is required';
    }

    final parsedAmount = double.tryParse(amount);
    if (parsedAmount == null) {
      return 'Amount must be a valid number';
    }

    if (parsedAmount <= 0) {
      return 'Amount must be greater than 0';
    }

    if (parsedAmount > 999999.99) {
      return 'Amount cannot exceed 999,999.99';
    }

    return null;
  }

  /// Validates transaction date
  static String? validateDate(DateTime? date) {
    if (date == null) {
      return 'Date is required';
    }

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selectedDate = DateTime(date.year, date.month, date.day);

    if (selectedDate.isAfter(today)) {
      return 'Date cannot be in the future';
    }

    // Allow transactions up to 10 years in the past
    final tenYearsAgo = DateTime(now.year - 10, now.month, now.day);
    if (selectedDate.isBefore(tenYearsAgo)) {
      return 'Date cannot be more than 10 years in the past';
    }

    return null;
  }

  /// Validates a complete transaction
  static Map<String, String?> validateTransaction({
    required String? title,
    required String? amount,
    required DateTime? date,
  }) {
    return {
      'title': validateTitle(title),
      'amount': validateAmount(amount),
      'date': validateDate(date),
    };
  }

  /// Checks if all validation errors are null (transaction is valid)
  static bool isTransactionValid(Map<String, String?> errors) {
    return errors.values.every((error) => error == null);
  }
}
