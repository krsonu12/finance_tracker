# Finance Tracker

A comprehensive Flutter application for tracking personal finances with clean architecture, state management, and comprehensive testing.

## Features

- **Dashboard Screen**: Display current account balance and recent transactions
- **Transaction Management**: Add new income and expense transactions
- **Real-time Updates**: Automatic balance calculation and transaction sorting
- **Form Validation**: Comprehensive input validation with user-friendly error messages
- **Error Handling**: Graceful handling of network errors and edge cases
- **Modern UI**: Material 3 design with intuitive user experience
- **Pull-to-Refresh**: Refresh data with pull-to-refresh gesture
- **Responsive Design**: Works across different screen sizes

## Screenshots

### Dashboard Screen
![Dashboard](https://via.placeholder.com/300x600/4CAF50/FFFFFF?text=Dashboard+Screen)

### Add Transaction Screen
![Add Transaction](https://via.placeholder.com/300x600/2196F3/FFFFFF?text=Add+Transaction+Screen)

## Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

### Domain Layer (`lib/domain/`)
- **Models**: Core business entities (`Transaction`, `TransactionType`)
- **Repositories**: Abstract interfaces for data access (`TransactionRepository`)
- **Validators**: Business logic validation (`TransactionValidator`)

### Data Layer (`lib/data/`)
- **Repository Implementation**: Concrete implementation of domain repositories
- **Mock API**: Simulated API calls with realistic delays and error scenarios

### Presentation Layer (`lib/presentation/`)
- **Screens**: UI screens (`DashboardScreen`, `AddTransactionScreen`)
- **Widgets**: Reusable UI components (`TransactionCard`, `BalanceHeader`, `EmptyState`)
- **Providers**: State management using Riverpod

## State Management: Riverpod

**Why Riverpod?**

1. **Type Safety**: Compile-time safety with code generation
2. **Testability**: Easy to mock and test providers
3. **Performance**: Efficient dependency injection and caching
4. **Developer Experience**: Excellent IDE support and debugging tools
5. **Scalability**: Handles complex state management scenarios
6. **Future-Proof**: Active development and community support

### Key Providers:
- `transactionRepositoryProvider`: Dependency injection for repository
- `transactionsNotifierProvider`: Manages transaction list state
- `balanceNotifierProvider`: Manages account balance state
- `sortedTransactionsProvider`: Computed provider for sorted transactions
- `transactionStatsProvider`: Computed provider for transaction statistics

## Setup Instructions

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK (3.8.1 or higher)
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd finance_tracker
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code** (for Riverpod)
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the application**
   ```bash
   flutter run
   ```

### Running Tests

1. **Run all tests**
   ```bash
   flutter test
   ```

2. **Run tests with coverage**
   ```bash
   flutter test --coverage
   ```

3. **Generate coverage report**
   ```bash
   genhtml coverage/lcov.info -o coverage/html
   ```

4. **View coverage report**
   ```bash
   open coverage/html/index.html
   ```

## Project Structure

```
lib/
├── domain/
│   ├── models/
│   │   └── transaction.dart
│   ├── repositories/
│   │   └── transaction_repository.dart
│   └── validators/
│       └── transaction_validator.dart
├── data/
│   └── repositories/
│       └── transaction_repository_impl.dart
├── presentation/
│   ├── providers/
│   │   └── transaction_providers.dart
│   ├── screens/
│   │   ├── dashboard_screen.dart
│   │   └── add_transaction_screen.dart
│   └── widgets/
│       ├── balance_header.dart
│       ├── transaction_card.dart
│       └── empty_state.dart
└── main.dart

test/
├── domain/
│   ├── models/
│   │   └── transaction_test.dart
│   └── validators/
│       └── transaction_validator_test.dart
└── data/
    └── repositories/
        └── transaction_repository_impl_test.dart
```

## Testing Strategy

### Unit Tests (80%+ Coverage)
- **Domain Layer**: Model validation, business logic
- **Data Layer**: Repository implementation, data manipulation
- **Validators**: Input validation logic

### Test Categories
1. **Model Tests**: Serialization, equality, helper methods
2. **Validator Tests**: Input validation, edge cases
3. **Repository Tests**: CRUD operations, balance calculations
4. **Integration Tests**: Provider interactions, state management

### Test Coverage Goals
- Domain Layer: 95%+
- Data Layer: 90%+
- Overall: 80%+

## Dependencies

### Production Dependencies
- `flutter_riverpod`: State management
- `riverpod_annotation`: Code generation for Riverpod
- `uuid`: Unique ID generation
- `intl`: Internationalization and date formatting

### Development Dependencies
- `build_runner`: Code generation
- `riverpod_generator`: Riverpod code generation
- `mockito`: Mocking for tests
- `test`: Testing framework

## Assumptions

1. **Single Account**: The app manages one account balance
2. **In-Memory Storage**: Data is stored in memory (no persistence)
3. **Mock API**: Simulated network calls with realistic delays
4. **USD Currency**: All amounts are in US Dollars
5. **Date Range**: Transactions within 10 years (past and present)
6. **Amount Limits**: Maximum transaction amount of $999,999.99

## Design Decisions

### Architecture Choices
1. **Clean Architecture**: Ensures maintainability and testability
2. **Repository Pattern**: Abstracts data access for easy testing
3. **Dependency Injection**: Using Riverpod for DI and state management
4. **Separation of Concerns**: Clear boundaries between layers

### UI/UX Decisions
1. **Material 3**: Modern design system with consistent theming
2. **Color Coding**: Green for income, red for expenses
3. **Pull-to-Refresh**: Familiar mobile interaction pattern
4. **Form Validation**: Real-time validation with clear error messages
5. **Loading States**: Proper loading indicators for better UX

### State Management Decisions
1. **Riverpod**: Type-safe, testable, and performant
2. **AsyncValue**: Proper handling of loading, error, and success states
3. **Computed Providers**: Derived state for sorted transactions and statistics
4. **Provider Invalidation**: Automatic refresh of dependent providers

## Trade-offs

### Performance vs. Simplicity
- **Chosen**: In-memory storage for simplicity
- **Alternative**: Local database (SQLite/Hive) for persistence
- **Impact**: Data lost on app restart, but faster development

### Real-time vs. Manual Refresh
- **Chosen**: Manual refresh with pull-to-refresh
- **Alternative**: Real-time updates with WebSocket
- **Impact**: Simpler implementation, user controls when to refresh

### Comprehensive vs. Basic Validation
- **Chosen**: Comprehensive validation with detailed error messages
- **Alternative**: Basic validation
- **Impact**: Better user experience, more code to maintain

## Future Enhancements

1. **Data Persistence**: Local database integration
2. **Categories**: Transaction categorization
3. **Charts & Analytics**: Spending patterns and trends
4. **Multiple Accounts**: Support for multiple bank accounts
5. **Export/Import**: CSV/PDF export functionality
6. **Notifications**: Bill reminders and spending alerts
7. **Dark Mode**: Theme switching support
8. **Offline Support**: Offline-first architecture

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Ensure all tests pass
6. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Contact

For questions or support, please open an issue on the repository.
