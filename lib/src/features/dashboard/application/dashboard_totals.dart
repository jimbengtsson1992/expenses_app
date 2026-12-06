import '../../transactions/domain/category.dart';
import '../../transactions/domain/subcategory.dart';
import '../../transactions/domain/transaction.dart';
import '../../transactions/domain/transaction_type.dart';

/// Aggregated actuals shown on the dashboard for one period.
class DashboardTotals {
  double totalIncome = 0;
  double totalExpenses = 0;

  final categoryTotals = <Category, double>{};
  final incomeCategoryTotals = <Category, double>{};

  final categoryCounts = <Category, int>{};
  final incomeCategoryCounts = <Category, int>{};

  final expenseSubcategoryTotals = <Category, Map<Subcategory, double>>{};
  final incomeSubcategoryTotals = <Category, Map<Subcategory, double>>{};

  final expenseSubcategoryCounts = <Category, Map<Subcategory, int>>{};
  final incomeSubcategoryCounts = <Category, Map<Subcategory, int>>{};

  double get netResult => totalIncome - totalExpenses;
}

/// Sums [transactions] for the dashboard. Rows with `excludeFromOverview` are
/// always skipped; [isIncluded] decides about the rest.
DashboardTotals computeDashboardTotals(
  Iterable<Transaction> transactions, {
  required bool Function(Transaction) isIncluded,
}) {
  final totals = DashboardTotals();

  for (final e in transactions) {
    if (e.excludeFromOverview) continue;
    if (!isIncluded(e)) continue;

    final amount = e.amount.abs();
    final isIncome = e.type == TransactionType.income;

    if (isIncome) {
      totals.totalIncome += amount;
    } else {
      totals.totalExpenses += amount;
    }

    final catTotals = isIncome
        ? totals.incomeCategoryTotals
        : totals.categoryTotals;
    final catCounts = isIncome
        ? totals.incomeCategoryCounts
        : totals.categoryCounts;
    final subTotals = isIncome
        ? totals.incomeSubcategoryTotals
        : totals.expenseSubcategoryTotals;
    final subCounts = isIncome
        ? totals.incomeSubcategoryCounts
        : totals.expenseSubcategoryCounts;

    catTotals.update(e.category, (v) => v + amount, ifAbsent: () => amount);
    catCounts.update(e.category, (v) => v + 1, ifAbsent: () => 1);
    subTotals
        .putIfAbsent(e.category, () => {})
        .update(e.subcategory, (v) => v + amount, ifAbsent: () => amount);
    subCounts
        .putIfAbsent(e.category, () => {})
        .update(e.subcategory, (v) => v + 1, ifAbsent: () => 1);
  }

  return totals;
}
