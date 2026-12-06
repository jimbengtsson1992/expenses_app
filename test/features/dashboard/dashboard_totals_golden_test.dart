import 'package:expenses/src/features/dashboard/application/dashboard_totals.dart';
import 'package:expenses/src/features/projects/application/project_providers.dart';
import 'package:expenses/src/features/shared/domain/excluded_from_estimates.dart';
import 'package:expenses/src/features/transactions/domain/transaction.dart';
import 'package:expenses/src/features/transactions/domain/transaction_type.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/real_data.dart';

/// Per-month dashboard totals from the real CSVs with the old "Renovering &
/// Lån" switch on and off, reproduced via project toggles ("on" = nothing
/// excluded, "off" = Köksrenovering excluded).
///
/// Intended changes vs. the original switch:
/// - the 400 000 kr loan payout (2025-02) is hidden from the overview, so
///   2025-02 "on" income dropped by exactly that amount;
/// - housing/renovation is ordinary spending (no project), so 2026-08 "off"
///   expenses rose by the 1 907 kr handyman payment.
///
/// Regenerate: UPDATE_GOLDENS=1 fvm flutter test test/features/dashboard/
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Map<String, List<Transaction>> byMonth;

  setUpAll(() async {
    byMonth = {};
    for (final t in await loadRealTransactions()) {
      if (t.date.isAfter(goldenCutoff)) continue;
      byMonth.putIfAbsent(monthKey(t.date), () => []).add(t);
    }
  });

  // Old "Renovering & Lån" switch rule, kept as the reference the project
  // toggles must reproduce.
  bool renovationAndLoanFilter(Transaction t) =>
      !isExcludedFromEstimates(t.category, t.subcategory);

  // Projects that replaced the switch. The loan is no project: it is now
  // hidden from the overview entirely (excludeFromOverview).
  const oldSwitchProjects = {'kok'};

  Map<String, Object> summarize(DashboardTotals totals) => {
    'income': round2(totals.totalIncome),
    'expenses': round2(totals.totalExpenses),
    'expenseCategories': {
      for (final e in totals.categoryTotals.entries)
        e.key.name: round2(e.value),
    },
    'incomeCategories': {
      for (final e in totals.incomeCategoryTotals.entries)
        e.key.name: round2(e.value),
    },
  };

  /// Independent re-implementation of the original dashboard loop, used to
  /// prove the extracted [computeDashboardTotals] is behaviour-preserving.
  Map<String, Object> reference(
    List<Transaction> txs,
    bool Function(Transaction) isIncluded,
  ) {
    double income = 0, expenses = 0;
    final exp = <String, double>{}, inc = <String, double>{};
    for (final t in txs) {
      if (t.excludeFromOverview || !isIncluded(t)) continue;
      final a = t.amount.abs();
      if (t.type == TransactionType.income) {
        income += a;
        inc.update(t.category.name, (v) => v + a, ifAbsent: () => a);
      } else {
        expenses += a;
        exp.update(t.category.name, (v) => v + a, ifAbsent: () => a);
      }
    }
    return {
      'income': round2(income),
      'expenses': round2(expenses),
      'expenseCategories': exp.map((k, v) => MapEntry(k, round2(v))),
      'incomeCategories': inc.map((k, v) => MapEntry(k, round2(v))),
    };
  }

  test('monthly dashboard totals match golden (switch on/off)', () {
    final months = byMonth.keys.toList()..sort();
    final result = <String, Object>{};

    for (final month in months) {
      final txs = byMonth[month]!;
      // Project toggles: "on" = nothing excluded, "off" = the projects that
      // replaced the old switch toggled off.
      final on = summarize(
        computeDashboardTotals(
          txs,
          isIncluded: (t) => isIncludedInTotals(t, const {}),
        ),
      );
      final off = summarize(
        computeDashboardTotals(
          txs,
          isIncluded: (t) => isIncludedInTotals(t, oldSwitchProjects),
        ),
      );

      expect(on, reference(txs, (_) => true), reason: '$month on');
      expect(
        off,
        reference(txs, renovationAndLoanFilter),
        reason: '$month off',
      );

      result[month] = {'on': on, 'off': off};
    }

    expectMatchesJsonGolden(
      result,
      'test/features/dashboard/goldens/monthly_totals.json',
    );
  });

  test('computeDashboardTotals tracks subcategory totals and counts', () {
    final txs = byMonth.values.expand((l) => l).toList();
    final totals = computeDashboardTotals(txs, isIncluded: (_) => true);

    final catSum = totals.categoryTotals.values.fold(0.0, (s, v) => s + v);
    final subSum = totals.expenseSubcategoryTotals.values
        .expand((m) => m.values)
        .fold(0.0, (s, v) => s + v);
    expect(round2(subSum), round2(catSum));
    expect(round2(catSum), round2(totals.totalExpenses));

    for (final entry in totals.categoryCounts.entries) {
      final subCount = totals.expenseSubcategoryCounts[entry.key]!.values.fold(
        0,
        (s, v) => s + v,
      );
      expect(subCount, entry.value, reason: entry.key.name);
    }
  });
}
