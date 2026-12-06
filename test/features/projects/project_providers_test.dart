import 'package:expenses/src/features/transactions/domain/account.dart';
import 'package:expenses/src/features/transactions/domain/category.dart';
import 'package:expenses/src/features/transactions/domain/subcategory.dart';
import 'package:expenses/src/features/transactions/domain/transaction.dart';
import 'package:expenses/src/features/projects/application/project_providers.dart';
import 'package:expenses/src/features/projects/domain/project.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:expenses/src/utils/shared_preferences_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Transaction createTransaction({
  required String id,
  required DateTime date,
  String? projectId,
  bool excludeFromOverview = false,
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
    excludeFromOverview: excludeFromOverview,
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

    test('drops rows hidden from the overview', () {
      final groups = groupByProject([
        createTransaction(id: '1', date: DateTime(2026, 9, 5), projectId: 'a'),
        createTransaction(
          id: '2',
          date: DateTime(2026, 9, 4),
          projectId: 'a',
          excludeFromOverview: true,
        ),
      ]);

      expect(groups['a']!.map((t) => t.id), ['1']);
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

  group('ExcludedProjects', () {
    const overridesKey = 'project_inclusion_overrides';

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

      expect(container.read(excludedProjectsProvider), {'lan-kok-2025'});
    });

    test('a default-off project can be switched on and back off', () async {
      final (container, prefs) = await makeContainer();
      final notifier = container.read(excludedProjectsProvider.notifier);

      notifier.setIncluded('lan-kok-2025', included: true);
      expect(container.read(excludedProjectsProvider), isEmpty);
      expect(prefs.getStringList(overridesKey), ['lan-kok-2025']);

      // Survives a restart.
      final restarted = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(restarted.dispose);
      expect(restarted.read(excludedProjectsProvider), isEmpty);

      notifier.setIncluded('lan-kok-2025', included: false);
      expect(container.read(excludedProjectsProvider), {'lan-kok-2025'});
      expect(prefs.getStringList(overridesKey), isEmpty);
    });

    test('a default-on project can be switched off and back on', () async {
      final (container, prefs) = await makeContainer();
      final notifier = container.read(excludedProjectsProvider.notifier);

      notifier.setIncluded('kok', included: false);
      expect(container.read(excludedProjectsProvider), {'kok', 'lan-kok-2025'});
      expect(prefs.getStringList(overridesKey), ['kok']);

      notifier.setIncluded('kok', included: true);
      expect(container.read(excludedProjectsProvider), {'lan-kok-2025'});
      expect(prefs.getStringList(overridesKey), isEmpty);
    });

    test('restores saved overrides and ignores unknown ids', () async {
      final (container, _) = await makeContainer({
        overridesKey: ['kok', 'lan-kok-2025', 'removed-project'],
      });

      expect(container.read(excludedProjectsProvider), {'kok'});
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
