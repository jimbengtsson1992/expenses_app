import 'package:expenses/src/features/projects/domain/project.dart';
import 'package:expenses/src/features/transactions/data/user_rules_repository.dart';
import 'package:expenses/src/features/transactions/domain/category.dart';
import 'package:expenses/src/features/transactions/domain/subcategory.dart';

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('UserRulesRepository - Project Assignments', () {
    late UserRulesRepository repo;
    late SharedPreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
      repo = UserRulesRepository(prefs);
      repo.load();
    });

    test('assignProject and getProjectId roundtrip', () async {
      await repo.assignProject('tx1', 'florence-2026');

      expect(repo.getProjectId('tx1'), 'florence-2026');
      expect(repo.getProjectId('tx2'), isNull);
      expect(repo.getAllProjectAssignments(), {'tx1': 'florence-2026'});
    });

    test('clearProject stores an explicit "no project" marker', () async {
      await repo.assignProject('tx1', 'florence-2026');
      await repo.clearProject('tx1');

      expect(repo.getProjectId('tx1'), noProjectId);
      expect(repo.getAllProjectAssignments(), {'tx1': noProjectId});
    });

    test('project assignments persist across a reload', () async {
      await repo.assignProject('tx1', 'florence-2026');

      final repo2 = UserRulesRepository(prefs)..load();
      expect(repo2.getProjectId('tx1'), 'florence-2026');
    });

    test('removeOverride removes a single override', () async {
      await repo.addOverride('tx1', Category.entertainment, Subcategory.travel);
      await repo.addOverride('tx2', Category.food, Subcategory.groceries);

      await repo.removeOverride('tx1');

      expect(repo.getOverride('tx1'), isNull);
      expect(repo.getOverride('tx2'), (Category.food, Subcategory.groceries));
    });

    test(
      'clearAll clears project assignments (they are exported to code)',
      () async {
        await repo.assignProject('tx1', 'florence-2026');
        await repo.addOverride(
          'tx1',
          Category.entertainment,
          Subcategory.travel,
        );

        await repo.clearAll();

        expect(repo.getOverride('tx1'), isNull);
        expect(repo.getProjectId('tx1'), isNull);

        final repo2 = UserRulesRepository(prefs)..load();
        expect(repo2.getProjectId('tx1'), isNull);
      },
    );
  });

  group('UserRulesRepository - legacy trip_assignments migration', () {
    test('reads tags saved under the old trip key and moves them', () async {
      SharedPreferences.setMockInitialValues({
        'trip_assignments': jsonEncode({'tx1': 'florence-2026'}),
      });
      final prefs = await SharedPreferences.getInstance();
      final repo = UserRulesRepository(prefs)..load();

      expect(repo.getProjectId('tx1'), 'florence-2026');
      expect(prefs.containsKey('trip_assignments'), isFalse);
      expect(jsonDecode(prefs.getString('project_assignments')!), {
        'tx1': 'florence-2026',
      });

      // Survives a reload from the new key only.
      final reloaded = UserRulesRepository(prefs)..load();
      expect(reloaded.getProjectId('tx1'), 'florence-2026');
    });

    test('new key wins if both exist', () async {
      SharedPreferences.setMockInitialValues({
        'trip_assignments': jsonEncode({'tx1': 'old'}),
        'project_assignments': jsonEncode({'tx1': 'new'}),
      });
      final prefs = await SharedPreferences.getInstance();
      final repo = UserRulesRepository(prefs)..load();

      expect(repo.getProjectId('tx1'), 'new');
      expect(prefs.containsKey('trip_assignments'), isFalse);
    });
  });
}
