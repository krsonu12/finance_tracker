// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$transactionRepositoryHash() =>
    r'87da8f5f09fc18e6f9d482dee108896ba85b790f';

/// See also [transactionRepository].
@ProviderFor(transactionRepository)
final transactionRepositoryProvider =
    AutoDisposeProvider<TransactionRepository>.internal(
      transactionRepository,
      name: r'transactionRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$transactionRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TransactionRepositoryRef =
    AutoDisposeProviderRef<TransactionRepository>;
String _$sortedTransactionsHash() =>
    r'f51e73506e332425edc2602d99df5f8836444869';

/// See also [sortedTransactions].
@ProviderFor(sortedTransactions)
final sortedTransactionsProvider =
    AutoDisposeProvider<List<Transaction>>.internal(
      sortedTransactions,
      name: r'sortedTransactionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$sortedTransactionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SortedTransactionsRef = AutoDisposeProviderRef<List<Transaction>>;
String _$transactionStatsHash() => r'd316457328a0860e5401d4db562bb960b5491240';

/// See also [transactionStats].
@ProviderFor(transactionStats)
final transactionStatsProvider =
    AutoDisposeProvider<Map<String, double>>.internal(
      transactionStats,
      name: r'transactionStatsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$transactionStatsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TransactionStatsRef = AutoDisposeProviderRef<Map<String, double>>;
String _$transactionsNotifierHash() =>
    r'981a6facaff63517e04832ab83d44bc0e0f53b41';

/// See also [TransactionsNotifier].
@ProviderFor(TransactionsNotifier)
final transactionsNotifierProvider =
    AutoDisposeAsyncNotifierProvider<
      TransactionsNotifier,
      List<Transaction>
    >.internal(
      TransactionsNotifier.new,
      name: r'transactionsNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$transactionsNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$TransactionsNotifier = AutoDisposeAsyncNotifier<List<Transaction>>;
String _$balanceNotifierHash() => r'cd2c04f0037d0dd8e315c99f4b026dcf975ec2ff';

/// See also [BalanceNotifier].
@ProviderFor(BalanceNotifier)
final balanceNotifierProvider =
    AutoDisposeAsyncNotifierProvider<BalanceNotifier, double>.internal(
      BalanceNotifier.new,
      name: r'balanceNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$balanceNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$BalanceNotifier = AutoDisposeAsyncNotifier<double>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
