// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_analytics_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(expenseAnalytics)
final expenseAnalyticsProvider = ExpenseAnalyticsProvider._();

final class ExpenseAnalyticsProvider
    extends
        $FunctionalProvider<
          AsyncValue<ExpenseAnalytics>,
          ExpenseAnalytics,
          FutureOr<ExpenseAnalytics>
        >
    with $FutureModifier<ExpenseAnalytics>, $FutureProvider<ExpenseAnalytics> {
  ExpenseAnalyticsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expenseAnalyticsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expenseAnalyticsHash();

  @$internal
  @override
  $FutureProviderElement<ExpenseAnalytics> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ExpenseAnalytics> create(Ref ref) {
    return expenseAnalytics(ref);
  }
}

String _$expenseAnalyticsHash() => r'56bff14b59a949490d3deb1ac5fea1d784c353d5';

/// Analytics for special costs excluded from regular estimates
/// (project transactions such as trips and renovations, plus any
/// category in `excludedFromEstimates`)

@ProviderFor(excludedExpenseAnalytics)
final excludedExpenseAnalyticsProvider = ExcludedExpenseAnalyticsProvider._();

/// Analytics for special costs excluded from regular estimates
/// (project transactions such as trips and renovations, plus any
/// category in `excludedFromEstimates`)

final class ExcludedExpenseAnalyticsProvider
    extends
        $FunctionalProvider<
          AsyncValue<ExpenseAnalytics>,
          ExpenseAnalytics,
          FutureOr<ExpenseAnalytics>
        >
    with $FutureModifier<ExpenseAnalytics>, $FutureProvider<ExpenseAnalytics> {
  /// Analytics for special costs excluded from regular estimates
  /// (project transactions such as trips and renovations, plus any
  /// category in `excludedFromEstimates`)
  ExcludedExpenseAnalyticsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'excludedExpenseAnalyticsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$excludedExpenseAnalyticsHash();

  @$internal
  @override
  $FutureProviderElement<ExpenseAnalytics> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ExpenseAnalytics> create(Ref ref) {
    return excludedExpenseAnalytics(ref);
  }
}

String _$excludedExpenseAnalyticsHash() =>
    r'ae858278263c69a5826bf53ef9cfc0c735a1ca88';
