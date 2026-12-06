import 'package:expenses/src/features/projects/domain/project.dart';
import 'package:expenses/src/features/transactions/application/categorization_service.dart';
import 'package:expenses/src/features/transactions/data/transaction_csv_parser.dart';
import 'package:expenses/src/features/transactions/data/user_rules_repository.dart';
import 'package:expenses/src/features/transactions/domain/account.dart';
import 'package:expenses/src/features/transactions/domain/category.dart';
import 'package:expenses/src/features/transactions/domain/subcategory.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

@GenerateNiceMocks([
  MockSpec<CategorizationService>(),
  MockSpec<UserRulesRepository>(),
])
import 'transaction_csv_parser_test.mocks.dart';

void main() {
  late TransactionCsvParser parser;
  late MockCategorizationService mockCategorizationService;
  late MockUserRulesRepository mockUserRulesRepository;

  setUp(() {
    mockCategorizationService = MockCategorizationService();
    mockUserRulesRepository = MockUserRulesRepository();
    parser = TransactionCsvParser(
      mockCategorizationService,
      mockUserRulesRepository,
    );

    // Default mock behavior for categorization
    when(mockCategorizationService.categorize(any, any, any))
        .thenReturn((Category.other, Subcategory.unknown));
  });

  group('TransactionCsvParser Tests', () {
    test('isInternalTransfer identifies transfers correctly', () {
      expect(parser.isInternalTransfer('Överföring till XXX'), true);
      expect(parser.isInternalTransfer('Överföring från XXX'), true);
      expect(parser.isInternalTransfer('Lån återbetalning'), true);
      expect(parser.isInternalTransfer('Omsättning lån'), false);
      expect(parser.isInternalTransfer('Autogiro AVANZA BANK'), true);
    });

    test('isInternalTransfer identifies internal account numbers', () {
      for (final account in Account.values) {
        if (account.accountNumber != null) {
          expect(
            parser.isInternalTransfer('Transfer to ${account.accountNumber}'),
            true,
            reason: 'Failed for ${account.name}',
          );
          expect(
            parser.isInternalTransfer(
              'Transfer to ${account.accountNumber!.replaceAll(' ', '')}',
            ),
            true,
            reason: 'Failed for ${account.name} (no spaces)',
          );
        }
      }
    });

    test('shouldExcludeFromOverview correctly identifies exclusions', () {
      expect(
        parser.shouldExcludeFromOverview(
          'Swish återbetalning Jollyroom AB',
          1889.00,
          DateTime(2025, 1, 1),
        ),
        true,
      );
      expect(
        parser.shouldExcludeFromOverview(
          'Random Transaction',
          -500.0,
          DateTime(2025, 1, 1),
        ),
        false,
      );
    });

    test('shouldExcludeFromOverview excludes Swish between Jim and Louise', () {
      final date = DateTime(2025, 1, 1);
      final excludedDescriptions = [
        'Swish inbetalning RAGNAR,LOUISE',
        'Swish inbetalning RAGNAR, LOUISE',
        'Swish inbetalning Bengtsson,Jim',
        'Swish inbetalning Bengtsson, Jim',
        'Swish inbetalning ragnar,louise', // lowercase check
        'SWISH INBETALNING BENGTSSON,JIM', // uppercase check
      ];

      for (final desc in excludedDescriptions) {
        expect(
          parser.shouldExcludeFromOverview(desc, 100, date),
          true,
          reason: 'Failed to exclude: $desc',
        );
      }

      final excludedBetalningDescriptions = [
        'SWISH BETALNING RAGNAR,LOUISE',
        'SWISH BETALNING RAGNAR, LOUISE',
        'SWISH BETALNING BENGTSSON,JIM',
        'SWISH BETALNING BENGTSSON, JIM',
        // Mixed case / spacing check if needed, though mostly upper is expected from bank?
        // Let's assume standard variants based on requirements.
      ];

      for (final desc in excludedBetalningDescriptions) {
        expect(
          parser.shouldExcludeFromOverview(desc, 100, date),
          true,
          reason: 'Failed to exclude: $desc',
        );
      }

      final includedDescriptions = [
        'Swish inbetalning ANDERSSON,ERIK', // Only specific date/amount excluded in other rule
        'Swish inbetalning Another,Person',
      ];

      for (final desc in includedDescriptions) {
        // ANDERSSON,ERIK has a specific rule for date/amount, so we use a generic amount/date here to ensure it's NOT excluded by the new logic
        expect(
          parser.shouldExcludeFromOverview(desc, 500, date),
          false,
          reason: 'Incorrectly excluded: $desc',
        );
      }
    });

    test('shouldExcludeFromOverview excludes NK MAN GBG transactions', () {
      // Purchase
      expect(
        parser.shouldExcludeFromOverview(
          'Kortköp 251221 NK MAN GBG',
          -2299.00,
          DateTime(2025, 12, 22),
        ),
        true,
      );
      // Refund
      expect(
        parser.shouldExcludeFromOverview(
          'Insättning kort 260117 NK MAN GBG',
          2299.00,
          DateTime(2026, 1, 18),
        ),
        true,
      );
    });

    test(
      'shouldExcludeFromOverview excludes shared Avanza account transfers',
      () {
        expect(
          parser.shouldExcludeFromOverview(
            'Inbetalning 95580391031',
            -1000.0,
            DateTime(2025, 2, 1),
          ),
          true,
        );
      },
    );

    test(
      'shouldExcludeFromOverview excludes specific 2025-02-21 transactions',
      () {
        // Swish inbetalning JÜRSS, JENNY
        expect(
          parser.shouldExcludeFromOverview(
            'Swish inbetalning JÜRSS, JENNY',
            169.0,
            DateTime(2025, 2, 21),
          ),
          true,
          reason: 'Failed to exclude Swish JÜRSS',
        );

        // FOODIE
        expect(
          parser.shouldExcludeFromOverview(
            'FOODIE',
            -169.0,
            DateTime(2025, 2, 21),
          ),
          true,
          reason: 'Failed to exclude FOODIE',
        );
      },
    );

    test('shouldExcludeFromOverview excludes new shared Avanza account transfers (95580675161)', () {
      expect(
        parser.shouldExcludeFromOverview(
          '95580675161',
          -50000.0,
          DateTime(2025, 2, 27),
        ),
        true,
      );
    });

    test('parseSasMastercardCsv parses transactions and supports multiple sections', () {
      const csvContent = '''
Datum;Bokfört;Specifikation;Ort;Valuta;Utl. belopp;Belopp
2025-07-30;2025-07-31;Some Purchase;;SEK;0;100
;;Summa utgifter/debiteringar;;;;100

Datum;Bokfört;Specifikation;Ort;Valuta;Utl. belopp;Belopp
2025-07-31;2025-08-06;ÅRSAVGIFT;;SEK;0;2335
2025-07-31;2025-08-06;EXTRAKORTSAVGIFT;;SEK;0;295
;;Summa avgifter;;;;2630
''';

      final idRegistry = <String, int>{};
      final transactions = parser.parseSasMastercardCsv(
        csvContent,
        'test.csv',
        idRegistry,
      );

      // We expect 3 transactions: Purchase, Fee 1, Fee 2.
      // If the parser stops at "Summa utgifter", we get 1.
      expect(
        transactions.length,
        3,
        reason:
            'Should parse all sections including fees. Found ${transactions.length}',
      );

      final fee1 = transactions.firstWhere((t) => t.description == 'ÅRSAVGIFT');
      expect(fee1.amount, -2335.0); // Converted to negative

      final fee2 = transactions.firstWhere(
        (t) => t.description == 'EXTRAKORTSAVGIFT',
      );
      expect(fee2.amount, -295.0);
    });
    test('parseSasMastercardCsv parses "Totalt övriga händelser" but excludes payments (negative)', () {
      const csvContent = '''
Transaktionsexport;;;;;;2026-01-25 16:14:59
;;;;;;
Totalt övriga händelser;;;;;;
Datum;Bokfört;Specifikation;Ort;Valuta;Utl. belopp;Belopp
2025-07-31;2025-08-06;ÅRSAVGIFT;;SEK;0;2335
2025-07-31;2025-08-06;EXTRAKORTSAVGIFT;;SEK;0;295
2025-01-13;2025-01-13;BETALT BG DATUM 250113;;SEK;0;-28278.52
;;Summa köp/uttag;;;;2630
Totalt belopp;;;;;;73296.08
;;;;;;
Köp/uttag;;;;;;
Datum;Bokfört;Specifikation;Ort;Valuta;Utl. belopp;Belopp
2026-01-23;2026-01-23;ESPRESSO HOUSE 363;GOETEBORG;SEK;0;58
''';

      final transactions = parser.parseSasMastercardCsv(
        csvContent,
        'mastercard_test.csv',
        {},
      );

      // We expect:
      // 1. ÅRSAVGIFT (2335 -> became -2335)
      // 2. EXTRAKORTSAVGIFT (295 -> became -295)
      // 3. ESPRESSO HOUSE (58 -> became -58)
      // 4. BETALT BG DATUM (negative value) should be EXCLUDED.

      expect(transactions.length, 3);
      expect(transactions.any((t) => t.description == 'ÅRSAVGIFT'), isTrue);
      expect(
        transactions.any((t) => t.description == 'EXTRAKORTSAVGIFT'),
        isTrue,
      );
      expect(
        transactions.any((t) => t.description.contains('BETALT BG DATUM')),
        isFalse,
      );
    });

    test('should filter transactions before 2024-12-01', () {
      const csvContent = '''
Bokföringsdag;Belopp;Avsändare;Mottagare;Namn;Rubrik;Saldo;Valuta;
2024/12/01;100,00;;;Mottagare;December Transaction;0;SEK;
2024/11/30;100,00;;;Mottagare;November Transaction;0;SEK;
''';
      final idRegistry = <String, int>{};
      final transactions = parser.parseNordeaCsv(
        csvContent,
        'PERSONKONTO 1234 56 78901.csv',
        idRegistry,
      );

      expect(transactions.length, 1);
      expect(transactions.first.description, 'December Transaction');
    });

    group('CSV decoding', () {
      test('handles CRLF line endings (last column has no trailing \\r)', () {
        const carPay =
            'Datum;Händelse;Referens;Belopp\r\n'
            '2026-03-21;St1 Sandsjobacka Vast;Lindome;659.71\r\n';
        final carPayTx = parser.parseCarPayCsv(carPay, 'carpay.csv', {});
        expect(carPayTx.single.amount, -659.71);

        const nordea =
            'Bokföringsdag;Belopp;Avsändare;Mottagare;Namn;Rubrik;Saldo;Valuta\r\n'
            '2025/01/02;-150,50;;;Mottagare;ICA Kvantum;0;SEK\r\n';
        final nordeaTx = parser.parseNordeaCsv(
          nordea,
          'PERSONKONTO 1234 56 78901.csv',
          {},
        );
        expect(nordeaTx.single.amount, -150.5);
        expect(nordeaTx.single.rawCsvData, endsWith(';SEK'));
      });

      test('keeps number-like cells as their original text', () {
        const nordea = '''
Bokföringsdag;Belopp;Avsändare;Mottagare;Namn;Rubrik;Saldo;Valuta
2025/01/02;-150;;;Mottagare;0012345;0;SEK
''';
        final nordeaTx = parser.parseNordeaCsv(
          nordea,
          'PERSONKONTO 1234 56 78901.csv',
          {},
        );
        expect(nordeaTx.single.description, '0012345');
        expect(nordeaTx.single.amount, -150.0);

        const mastercard = '''
Datum;Bokfört;Specifikation;Ort;Valuta;Utl. belopp;Belopp
2025-07-30;2025-07-31;Some Purchase;;SEK;0;1234.00
''';
        final mcTx = parser.parseSasMastercardCsv(mastercard, 'mc.csv', {});
        expect(mcTx.single.amount, -1234.0);
        expect(mcTx.single.rawCsvData, endsWith(';1234.00'));
      });

      test('skips blank and delimiter-only lines in Mastercard files', () {
        const mastercard = '''
Datum;Bokfört;Specifikation;Ort;Valuta;Utl. belopp;Belopp

;;;;;;
2025-07-30;2025-07-31;Some Purchase;;SEK;0;100

''';
        final mcTx = parser.parseSasMastercardCsv(mastercard, 'mc.csv', {});
        expect(mcTx.single.description, 'Some Purchase');
      });
    });

    group('parseCarPayCsv', () {
      test('parses valid rows, inverts amounts, sets correct account', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2026-03-21;St1 Sandsjobacka Vast;Lindome;659.71
2026-03-06;Circle K Ulricehamn;Ulricehamn;644.32
''';
        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay-202603.csv',
          {},
        );

        expect(transactions.length, 2);

        final first = transactions.first;
        expect(first.description, 'St1 Sandsjobacka Vast');
        expect(first.amount, -659.71);
        expect(first.sourceAccount, Account.carPay);
        expect(first.date, DateTime(2026, 3, 21));

        final second = transactions[1];
        expect(second.description, 'Circle K Ulricehamn');
        expect(second.amount, -644.32);
      });

      test('skips header row, returns empty for header-only input', () {
        const csvContent = 'Datum;Händelse;Referens;Belopp\n';
        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay.csv',
          {},
        );
        expect(transactions, isEmpty);
      });

      test('filters transactions before 2024-12-01', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2024-12-01;Circle K Goteborg;Goteborg;500.00
2024-11-30;St1 Kungsbacka;Kungsbacka;300.00
''';
        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay.csv',
          {},
        );

        expect(transactions.length, 1);
        expect(transactions.first.date, DateTime(2024, 12, 1));
      });

      test('skips rows with non-date first column (e.g. subtotal lines)', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2026-03-21;St1 Sandsjobacka Vast;Lindome;659.71
Jim Bengtsson delsumma;;;659.71
Summa;;;659.71
''';
        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay.csv',
          {},
        );
        expect(transactions.length, 1);
      });

      test('skips rows with fewer than 4 columns', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2026-03-21;St1 Sandsjobacka Vast
2026-03-06;Circle K Ulricehamn;Ulricehamn;644.32
''';
        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay.csv',
          {},
        );
        expect(transactions.length, 1);
        expect(transactions.first.description, 'Circle K Ulricehamn');
      });

      test('populates projectId from user rules repository', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2026-03-21;St1 Sandsjobacka Vast;Lindome;659.71
''';
        when(mockUserRulesRepository.getProjectId(any))
            .thenReturn('florence-2026');

        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay.csv',
          {},
        );

        expect(transactions.length, 1);
        expect(transactions.first.projectId, 'florence-2026');
      });

      test('project-tagged transaction keeps its normal category', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2026-09-05;Trattoria Firenze;Firenze;450.00
''';
        when(mockUserRulesRepository.getProjectId(any))
            .thenReturn('florence-2026');
        when(mockCategorizationService.categorize(any, any, any))
            .thenReturn((Category.food, Subcategory.restaurant));

        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay.csv',
          {},
        );

        expect(transactions.first.projectId, 'florence-2026');
        expect(transactions.first.category, Category.food);
        expect(transactions.first.subcategory, Subcategory.restaurant);
      });

      test('user keyword rule applies alongside project tag', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2026-09-05;Conad Firenze;Firenze;120.00
''';
        when(mockUserRulesRepository.getProjectId(any))
            .thenReturn('florence-2026');
        when(mockUserRulesRepository.getRule(any))
            .thenReturn((Category.food, Subcategory.groceries));
        when(mockCategorizationService.categorize(any, any, any))
            .thenReturn((Category.other, Subcategory.unknown));

        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay.csv',
          {},
        );

        expect(transactions.first.projectId, 'florence-2026');
        expect(transactions.first.category, Category.food);
        expect(transactions.first.subcategory, Subcategory.groceries);
        verifyNever(mockCategorizationService.categorize(any, any, any));
      });

      test('user override applies alongside project tag', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2026-09-05;Trattoria Firenze;Firenze;450.00
''';
        when(mockUserRulesRepository.getProjectId(any))
            .thenReturn('florence-2026');
        when(mockUserRulesRepository.getOverride(any))
            .thenReturn((Category.food, Subcategory.restaurant));

        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay.csv',
          {},
        );

        expect(transactions.first.projectId, 'florence-2026');
        expect(transactions.first.category, Category.food);
        expect(transactions.first.subcategory, Subcategory.restaurant);
      });

      test('projectId is null when no project assignment exists', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2026-03-21;St1 Sandsjobacka Vast;Lindome;659.71
''';
        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay.csv',
          {},
        );

        expect(transactions.length, 1);
        expect(transactions.first.projectId, isNull);
      });

      group('project match rules (category matchers)', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2025-04-10;Byggmax;Goteborg;5000.00
''';

        test('kitchenRenovation category joins the kok project', () {
          when(mockCategorizationService.categorize(any, any, any))
              .thenReturn((Category.housing, Subcategory.kitchenRenovation));

          final t = parser.parseCarPayCsv(csvContent, 'carpay.csv', {}).first;

          expect(t.projectId, 'kok');
          expect(t.category, Category.housing);
          expect(t.subcategory, Subcategory.kitchenRenovation);
        });

        test('matcher uses the resolved category (user override wins)', () {
          when(mockCategorizationService.categorize(any, any, any))
              .thenReturn((Category.shopping, Subcategory.furniture));
          when(mockUserRulesRepository.getOverride(any))
              .thenReturn((Category.housing, Subcategory.kitchenRenovation));

          final t = parser.parseCarPayCsv(csvContent, 'carpay.csv', {}).first;

          expect(t.projectId, 'kok');
        });

        test('manual tag beats the category matcher', () {
          when(mockCategorizationService.categorize(any, any, any))
              .thenReturn((Category.housing, Subcategory.kitchenRenovation));
          when(mockUserRulesRepository.getProjectId(any))
              .thenReturn('florence-2026');

          final t = parser.parseCarPayCsv(csvContent, 'carpay.csv', {}).first;

          expect(t.projectId, 'florence-2026');
          expect(t.subcategory, Subcategory.kitchenRenovation);
        });

        test('"Inget projekt" (noProjectId) opts out of the matcher', () {
          when(mockCategorizationService.categorize(any, any, any))
              .thenReturn((Category.housing, Subcategory.kitchenRenovation));
          when(mockUserRulesRepository.getProjectId(any))
              .thenReturn(noProjectId);

          final t = parser.parseCarPayCsv(csvContent, 'carpay.csv', {}).first;

          expect(t.projectId, isNull);
          expect(t.subcategory, Subcategory.kitchenRenovation);
        });

        test('a tag to a project that no longer exists falls through', () {
          when(mockCategorizationService.categorize(any, any, any))
              .thenReturn((Category.housing, Subcategory.kitchenRenovation));
          when(mockUserRulesRepository.getProjectId(any))
              .thenReturn('removed-project');

          final t = parser.parseCarPayCsv(csvContent, 'carpay.csv', {}).first;

          expect(t.projectId, 'kok');
        });

        test('unmatched category gets no project', () {
          when(mockCategorizationService.categorize(any, any, any))
              .thenReturn((Category.housing, Subcategory.electricity));

          final t = parser.parseCarPayCsv(csvContent, 'carpay.csv', {}).first;

          expect(t.projectId, isNull);
        });
      });

      test(
        'the 400k loan payout joins its own loan project and is not hidden',
        () {
          when(mockCategorizationService.categorize(any, any, any))
              .thenReturn((Category.income, Subcategory.loan));

          final t = parser
              .parseNordeaCsv(
                'Bokföringsdag;Belopp;Avsändare;Mottagare;Namn;Rubrik;Saldo;Valuta;\n'
                    '2025/02/03;400000,00;;1127 25 18949;;Insättning;400000,00;SEK;\n',
                'PERSONKONTO 1127 25 18949 - test.csv',
                {},
              )
              .single;

          expect(t.excludeFromOverview, isFalse);
          expect(t.projectId, 'lan-kok-2025');
          expect(t.category, Category.income);
          expect(t.subcategory, Subcategory.loan);
        },
      );

      test('another loan payout does not join that loan project', () {
        when(mockCategorizationService.categorize(any, any, any))
            .thenReturn((Category.income, Subcategory.loan));

        final t = parser
            .parseNordeaCsv(
              'Bokföringsdag;Belopp;Avsändare;Mottagare;Namn;Rubrik;Saldo;Valuta;\n'
                  '2026/05/10;100000,00;;1127 25 18949;;Insättning;100000,00;SEK;\n',
              'PERSONKONTO 1127 25 18949 - test.csv',
              {},
            )
            .single;

        expect(t.projectId, isNull);
        expect(t.excludeFromOverview, isFalse);
      });

      test('generates stable unique ids for identical transactions', () {
        const csvContent = '''
Datum;Händelse;Referens;Belopp
2026-03-21;Circle K;Goteborg;100.00
2026-03-21;Circle K;Goteborg;100.00
''';
        final idRegistry = <String, int>{};
        final transactions = parser.parseCarPayCsv(
          csvContent,
          'carpay.csv',
          idRegistry,
        );

        expect(transactions.length, 2);
        expect(transactions[0].id, isNot(equals(transactions[1].id)));
      });
    });
  });
}
