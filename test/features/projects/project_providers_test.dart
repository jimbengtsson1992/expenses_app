import 'package:expenses/src/features/transactions/data/expenses_repository.dart';
import 'package:expenses/src/features/transactions/domain/account.dart';
import 'package:expenses/src/features/transactions/domain/category.dart';
import 'package:expenses/src/features/transactions/domain/subcategory.dart';
import 'package:expenses/src/features/transactions/domain/transaction.dart';
import 'package:expenses/src/features/projects/application/project_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:expenses/src/utils/shared_preferences_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeExpensesRepository implements ExpensesRepository {
  final List<Transaction> _transactions;
  FakeExpensesRepository(this._transactions);

  @override
  Future<List<Transaction>> getExpenses() async {
    return _transactions;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Transaction createTransaction({
  required String id,
  required DateTime date,
  String? projectId,
}) {
  return Transaction(
    id: id,
    date: date,
    amount: -100,
    description: 'Test transaction',
    category: Category.entertainment,
    subcategory: Subcategory.travel,
    sourceAccount: Account.sasMastercard,
    sourceFilename: 'test.csv',
    projectId: projectId,
  );
}

void main() {
  group('groupByProject', () {
    test('groups by projectId, drops untagged, preserves order', () {
      final transactions = [
        createTransaction(id: '1', date: DateTime(2026, 9, 5), projectId: 'a'),
        createTransaction(id: '2', date: DateTime(2026, 9, 4)),
        createTransaction(id: '3', date: DateTime(2026, 9, 3), projectId: 'b'),
        createTransaction(id: '4', date: DateTime(2026, 6, 1), projectId: 'a'),
      ];

      final groups = groupByProject(transactions);

      expect(groups.keys, {'a', 'b'});
      expect(groups['a']!.map((t) => t.id), ['1', '4']);
      expect(groups['b']!.map((t) => t.id), ['3']);
    });

    test('returns empty map when nothing is tagged', () {
      final groups = groupByProject([
        createTransaction(id: '1', date: DateTime(2026, 9, 5)),
      ]);

      expect(groups, isEmpty);
    });

    test('period-filtered input yields only that period (dashboard case)', () {
      final all = [
        createTransaction(
          id: 'june',
          date: DateTime(2026, 6, 10),
          projectId: 'florence-2026',
        ),
        createTransaction(
          id: 'sept',
          date: DateTime(2026, 9, 5),
          projectId: 'florence-2026',
        ),
      ];
      final september = all.where((t) => t.date.month == 9);
      final july = all.where((t) => t.date.month == 7);

      expect(groupByProject(september)['florence-2026']!.map((t) => t.id), [
        'sept',
      ]);
      expect(groupByProject(july), isEmpty);
    });
  });

  test(
    'projectTransactionsProvider returns tagged transactions across months',
    () async {
      final transactions = [
        createTransaction(
          id: '1',
          date: DateTime(2026, 6, 10),
          projectId: 'florence-2026', // Advance booking, earlier month
        ),
        createTransaction(
          id: '2',
          date: DateTime(2026, 9, 5),
          projectId: 'florence-2026', // During project
        ),
        createTransaction(
          id: '3',
          date: DateTime(2026, 9, 6),
          projectId: 'other-project', // Different project
        ),
        createTransaction(
          id: '4',
          date: DateTime(2026, 9, 7), // Untagged
        ),
      ];

      final container = ProviderContainer(
        overrides: [
          expensesRepositoryProvider.overrideWithValue(
            FakeExpensesRepository(transactions),
          ),
        ],
      );

      final result = await container.read(
        projectTransactionsProvider('florence-2026').future,
      );

      expect(result.map((t) => t.id).toSet(), {'1', '2'});
    },
  );

  test(
    'projectTransactionsProvider returns empty list when nothing is tagged',
    () async {
      final container = ProviderContainer(
        overrides: [
          expensesRepositoryProvider.overrideWithValue(
            FakeExpensesRepository([
              createTransaction(id: '1', date: DateTime(2026, 9, 5)),
            ]),
          ),
        ],
      );

      final result = await container.read(
        projectTransactionsProvider('florence-2026').future,
      );

      expect(result, isEmpty);
    },
  );

  group('ExcludedProjects', () {
    Future<(ProviderContainer, SharedPreferences)> makeContainer([
      Map<String, Object> initial = const {},
    ]) async {
      SharedPreferences.setMockInitialValues(initial);
      final prefs = await SharedPreferences.getInstance();
      final container = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(container.dispose);
      return (container, prefs);
    }

    test('projects follow includedByDefault (loans start excluded)', () async {
      final (container, _) = await makeContainer();
      final notifier = container.read(excludedProjectsProvider.notifier);

      expect(container.read(excludedProjectsProvider), {'lan-kok-2025'});
      expect(notifier.isIncluded('kok'), isTrue);
      expect(notifier.isIncluded('florence-2026'), isTrue);
      expect(notifier.isIncluded('lan-kok-2025'), isFalse);
    });

    test('a default-off project can be switched on and back off', () async {
      final (container, prefs) = await makeContainer();
      final notifier = container.read(excludedProjectsProvider.notifier);

      notifier.setIncluded('lan-kok-2025', included: true);
      expect(container.read(excludedProjectsProvider), isEmpty);
      expect(prefs.getStringList('included_projects'), ['lan-kok-2025']);
      expect(prefs.getStringList('excluded_projects'), isEmpty);

      // Survives a restart.
      final restarted = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(restarted.dispose);
      expect(restarted.read(excludedProjectsProvider), isEmpty);

      notifier.setIncluded('lan-kok-2025', included: false);
      expect(container.read(excludedProjectsProvider), {'lan-kok-2025'});
      expect(prefs.getStringList('included_projects'), isEmpty);
    });

    test('toggling persists and can be reverted', () async {
      final (container, prefs) = await makeContainer();
      final notifier = container.read(excludedProjectsProvider.notifier);

      notifier.setIncluded('kok', included: false);
      expect(container.read(excludedProjectsProvider), {'kok', 'lan-kok-2025'});
      expect(prefs.getStringList('excluded_projects'), ['kok']);

      notifier.setIncluded('kok', included: true);
      expect(container.read(excludedProjectsProvider), {'lan-kok-2025'});
      expect(prefs.getStringList('excluded_projects'), isEmpty);
    });

    test('restores saved exclusions', () async {
      final (container, _) = await makeContainer({
        'excluded_projects': ['kok', 'florence-2026'],
      });

      expect(container.read(excludedProjectsProvider), {
        'kok',
        'florence-2026',
        'lan-kok-2025',
      });
    });
  });

  group('isIncludedInTotals', () {
    test('untagged transactions always count', () {
      final t = createTransaction(id: '1', date: DateTime(2026, 9, 5));
      expect(isIncludedInTotals(t, {'kok'}), isTrue);
    });

    test('project transactions count unless their project is excluded', () {
      final t = createTransaction(
        id: '1',
        date: DateTime(2026, 9, 5),
        projectId: 'kok',
      );
      expect(isIncludedInTotals(t, const {}), isTrue);
      expect(isIncludedInTotals(t, {'florence-2026'}), isTrue);
      expect(isIncludedInTotals(t, {'kok'}), isFalse);
    });
  });
}
