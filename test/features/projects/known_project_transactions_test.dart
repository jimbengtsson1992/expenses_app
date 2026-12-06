import 'package:expenses/src/features/projects/domain/project.dart';
import 'package:expenses/src/features/transactions/domain/category.dart';
import 'package:expenses/src/features/transactions/domain/subcategory.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const known = [
    KnownProjectTransaction(
      projectId: 'florence-2026',
      descriptionContains: 'RYANAIR',
      amount: -2450.0,
      year: 2026,
      month: 6,
      day: 12,
    ),
  ];

  group('matchKnownProject', () {
    test('matches on description substring, amount and date', () {
      expect(
        matchKnownProject(
          'RYANAIR DUBLIN',
          -2450.0,
          DateTime(2026, 6, 12),
          known: known,
        ),
        'florence-2026',
      );
    });

    test('tolerates amount within 0.01', () {
      expect(
        matchKnownProject(
          'RYANAIR',
          -2450.005,
          DateTime(2026, 6, 12),
          known: known,
        ),
        'florence-2026',
      );
    });

    test('returns null on wrong date, amount or description', () {
      expect(
        matchKnownProject(
          'RYANAIR',
          -2450.0,
          DateTime(2026, 6, 13),
          known: known,
        ),
        isNull,
      );
      expect(
        matchKnownProject(
          'RYANAIR',
          -2451.0,
          DateTime(2026, 6, 12),
          known: known,
        ),
        isNull,
      );
      expect(
        matchKnownProject('SAS', -2450.0, DateTime(2026, 6, 12), known: known),
        isNull,
      );
    });

    test('DISCOVERCARS 2026-07-27 is tagged florence-2026', () {
      expect(
        matchKnownProject('DISCOVERCARS.COM', -6337.72, DateTime(2026, 7, 27)),
        'florence-2026',
      );
      expect(
        matchKnownProject('DISCOVERCARS.COM', -6337.72, DateTime(2026, 7, 26)),
        isNull,
      );
    });

    test('SAS 1172548653233/32 2026-07-05 are tagged florence-2026', () {
      expect(
        matchKnownProject('SAS  1172548653233', -655.0, DateTime(2026, 7, 5)),
        'florence-2026',
      );
      expect(
        matchKnownProject('SAS  1172548653232', -655.0, DateTime(2026, 7, 5)),
        'florence-2026',
      );
      // Wrong date / amount must not match.
      expect(
        matchKnownProject('SAS  1172548653233', -655.0, DateTime(2026, 7, 6)),
        isNull,
      );
      expect(
        matchKnownProject('SAS  1172548653232', -656.0, DateTime(2026, 7, 5)),
        isNull,
      );
    });

    test('CPH.DK 2026-08-06 is tagged florence-2026', () {
      expect(
        matchKnownProject('CPH.DK', -2065.54, DateTime(2026, 8, 6)),
        'florence-2026',
      );
      expect(
        matchKnownProject('CPH.DK', -2065.54, DateTime(2026, 8, 7)),
        isNull,
      );
      expect(
        matchKnownProject('CPH.DK', -2000.0, DateTime(2026, 8, 6)),
        isNull,
      );
    });

    test('AIRPORTS TAXITRANSFERS 2026-09-06 is tagged florence-2026', () {
      expect(
        matchKnownProject(
          'AIRPORTS TAXITRANSFERS',
          -924.59,
          DateTime(2026, 9, 6),
        ),
        'florence-2026',
      );
      expect(
        matchKnownProject(
          'AIRPORTS TAXITRANSFERS',
          -924.59,
          DateTime(2026, 9, 7),
        ),
        isNull,
      );
      expect(
        matchKnownProject(
          'AIRPORTS TAXITRANSFERS',
          -900.0,
          DateTime(2026, 9, 6),
        ),
        isNull,
      );
    });

    test(
      'every entry in knownProjectTransactions references a registered project',
      () {
        for (final k in knownProjectTransactions) {
          expect(
            projectById(k.projectId),
            isNotNull,
            reason: 'Unknown projectId ${k.projectId}',
          );
        }
      },
    );
  });

  group('matchProjectByCategory', () {
    test('kitchen renovation (expense and income) belongs to kok', () {
      expect(
        matchProjectByCategory(Category.housing, Subcategory.kitchenRenovation),
        'kok',
      );
      expect(
        matchProjectByCategory(Category.income, Subcategory.kitchenRenovation),
        'kok',
      );
    });

    test('ordinary housing renovation is not a project', () {
      expect(
        matchProjectByCategory(Category.housing, Subcategory.renovation),
        isNull,
      );
    });

    test('loan and ordinary categories match no project', () {
      expect(matchProjectByCategory(Category.income, Subcategory.loan), isNull);
      expect(
        matchProjectByCategory(Category.food, Subcategory.groceries),
        isNull,
      );
    });

    test(
      'the 2025-02-03 400k payout is its own loan project, off by default',
      () {
        expect(
          matchKnownProject('Insättning', 400000.0, DateTime(2025, 2, 3)),
          'lan-kok-2025',
        );
        expect(
          matchKnownProject('Insättning', 400000.0, DateTime(2025, 2, 4)),
          isNull,
        );
        expect(projectById('lan-kok-2025')!.includedByDefault, isFalse);
      },
    );

    test('no real project uses the "no project" id', () {
      expect(projectById(noProjectId), isNull);
    });

    test('project ids are unique', () {
      final ids = allProjects.map((p) => p.id).toList();
      expect(ids.toSet().length, ids.length);
    });
  });
}
