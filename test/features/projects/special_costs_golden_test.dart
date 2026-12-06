import 'package:expenses/src/features/transactions/domain/category.dart';
import 'package:expenses/src/features/transactions/domain/subcategory.dart';
import 'package:expenses/src/features/transactions/domain/transaction.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/real_data.dart';

/// Safety net for the trips → projects migration: the exact set of
/// kitchen renovation / renovation / loan transactions parsed from the real
/// CSVs, and their per-month sums, must not change.
///
/// Regenerate (only when the data or rules intentionally change):
///   UPDATE_GOLDENS=1 fvm flutter test test/features/projects/
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<Transaction> all;

  setUpAll(() async {
    all = (await loadRealTransactions())
        .where((t) => !t.date.isAfter(goldenCutoff))
        .toList();
  });

  /// Expected project per group after the migration (null = no project).
  const expectedProject = {
    'kitchen_renovation': 'kok',
    'renovation': null, // ordinary housing cost, not a project
    'loan': 'lan-kok-2025', // one project per loan, via known transaction
  };

  final groups = <String, bool Function(Transaction)>{
    'kitchen_renovation': (t) => t.subcategory == Subcategory.kitchenRenovation,
    'renovation': (t) =>
        t.category == Category.housing &&
        t.subcategory == Subcategory.renovation,
    'loan': (t) =>
        t.category == Category.income && t.subcategory == Subcategory.loan,
  };

  test('loan payout is a toggleable project, not hidden', () {
    final loans = all.where(groups['loan']!).toList();
    expect(loans, isNotEmpty);
    expect(loans.any((t) => t.excludeFromOverview), isFalse);
  });

  for (final MapEntry(key: name, value: belongs) in groups.entries) {
    test('$name transactions match golden', () {
      final rows = all.where(belongs).toList()
        ..sort((a, b) {
          final byDate = a.date.compareTo(b.date);
          return byDate != 0 ? byDate : a.id.compareTo(b.id);
        });

      expect(rows, isNotEmpty, reason: 'expected $name rows in real data');

      for (final t in rows) {
        expect(
          t.projectId,
          expectedProject[name],
          reason: '${t.id} ${t.description}',
        );
      }

      final monthly = <String, Map<String, num>>{};
      for (final t in rows) {
        final m = monthly.putIfAbsent(
          monthKey(t.date),
          () => {'count': 0, 'expenses': 0.0, 'income': 0.0},
        );
        m['count'] = m['count']! + 1;
        if (t.amount < 0) {
          m['expenses'] = m['expenses']! + t.amount.abs();
        } else {
          m['income'] = m['income']! + t.amount;
        }
      }
      for (final m in monthly.values) {
        m['expenses'] = round2(m['expenses']!.toDouble());
        m['income'] = round2(m['income']!.toDouble());
      }

      expectMatchesJsonGolden({
        'count': rows.length,
        'totalExpenses': round2(
          rows.where((t) => t.amount < 0).fold(0.0, (s, t) => s - t.amount),
        ),
        'totalIncome': round2(
          rows.where((t) => t.amount >= 0).fold(0.0, (s, t) => s + t.amount),
        ),
        'monthly': monthly,
        'rows': [
          for (final t in rows)
            {
              'id': t.id,
              'date': dayKey(t.date),
              'amount': t.amount,
              'description': t.description,
              'category': t.category.name,
              'subcategory': t.subcategory.name,
              'excludeFromOverview': t.excludeFromOverview,
            },
        ],
      }, 'test/features/projects/goldens/$name.json');
    });
  }
}
