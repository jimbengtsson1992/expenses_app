import 'package:expenses/src/features/chat/domain/expense_analytics.dart';
import 'package:expenses/src/features/chat/application/expense_analytics_service.dart';
import 'package:expenses/src/features/transactions/domain/category.dart';
import 'package:expenses/src/features/transactions/domain/subcategory.dart';
import 'package:expenses/src/features/transactions/domain/transaction.dart';
import 'package:expenses/src/features/transactions/domain/account.dart';
import 'package:expenses/src/features/transactions/data/expenses_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ExpenseAnalytics Domain', () {
    test('toMarkdownPrompt includes subcategories and transaction CSV', () {
      const analytics = ExpenseAnalytics(
        monthSummaries: [
          MonthSummary(
            year: 2024,
            month: 1,
            income: 25000,
            expenses: 1000,
            categoryBreakdown: {Category.food: 500, Category.transport: 500},
            subcategoryBreakdown: {
              Subcategory.coffee: 500,
              Subcategory.taxi: 500,
            },
          ),
        ],
        categoryTotals: {},
        totalIncome: 25000,
        totalExpenses: 1000,
        compactTransactions: [
          '2024-01-15;500;Mat & Dryck;Kaffe & Fika;Espresso House',
          '2024-01-16;500;Transport;Taxi & Voi;Uber',
        ],
      );

      final prompt = analytics.toMarkdownPrompt();

      // Verify Subcategories (indented with *)
      expect(prompt, contains('* Kaffe & Fika: 500 kr'));
      expect(prompt, contains('* Taxi & Voi: 500 kr'));

      // Verify CSV Header
      expect(
        prompt,
        contains('Datum;Belopp;Kategori;Underkategori;Beskrivning'),
      );

      // Verify CSV Content
      expect(
        prompt,
        contains('2024-01-15;500;Mat & Dryck;Kaffe & Fika;Espresso House'),
      );
      expect(prompt, contains('2024-01-16;500;Transport;Taxi & Voi;Uber'));
    });
  });

  group('ExpenseAnalyticsService', () {
    test('analyze() populates subcategories and compactTransactions', () {
      final service = ExpenseAnalyticsService();
      final transactions = [
        Transaction(
          id: '1',
          date: DateTime(2024, 1, 15),
          amount: -500,
          description: 'Espresso House',
          category: Category.food,
          subcategory: Subcategory.coffee,
          sourceAccount: Account.gemensamt,
          sourceFilename: 'file',
        ),
        Transaction(
          id: '2',
          date: DateTime(2024, 1, 16),
          amount: -500,
          description: 'Uber',
          category: Category.transport,
          subcategory: Subcategory.taxi,
          sourceAccount: Account.gemensamt,
          sourceFilename: 'file',
        ),
      ];

      final analytics = service.analyze(transactions);

      // Verify Subcategory Breakdown in Month Summary
      expect(analytics.monthSummaries, isNotEmpty);
      final summary = analytics.monthSummaries.first;
      expect(summary.subcategoryBreakdown[Subcategory.coffee], 500);
      expect(summary.subcategoryBreakdown[Subcategory.taxi], 500);

      // Verify Compact Transactions
      expect(analytics.compactTransactions.length, 2);
      // Format: YYYY-MM-DD;Amount;Category;Subcategory;Description
      // Note: Amount is absolute value or signed?
      // In service: amount = t.amount.round().
      // Since amount is -500, round() is -500.
      expect(
        analytics.compactTransactions[0],
        '2024-1-15;-500;Mat & Dryck;Kaffe & Fika;Espresso House',
      );
      expect(
        analytics.compactTransactions[1],
        '2024-1-16;-500;Transport;Taxi & Voi;Uber',
      );
    });
  });

  group('Regular vs excluded analytics split', () {
    Transaction tx(
      String id,
      double amount,
      Category category,
      Subcategory subcategory, {
      bool excludeFromOverview = false,
    }) => Transaction(
      id: id,
      date: DateTime(2025, 4, 10),
      amount: amount,
      description: id,
      category: category,
      subcategory: subcategory,
      sourceAccount: Account.gemensamt,
      sourceFilename: 'file',
      excludeFromOverview: excludeFromOverview,
    );

    final transactions = [
      tx('kitchen', -90000, Category.housing, Subcategory.kitchenRenovation),
      tx('kitchenIn', 15000, Category.income, Subcategory.kitchenRenovation),
      tx('reno', -1907, Category.housing, Subcategory.renovation),
      tx('loan', 400000, Category.income, Subcategory.loan),
      tx('food', -500, Category.food, Subcategory.groceries),
      tx('salary', 30000, Category.income, Subcategory.salary),
      tx(
        'hidden',
        -7000,
        Category.housing,
        Subcategory.kitchenRenovation,
        excludeFromOverview: true,
      ),
    ];

    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer(
        overrides: [
          expensesListProvider.overrideWith((ref) async => transactions),
        ],
      );
    });

    tearDown(() => container.dispose());

    test(
      'kitchen renovation and loan stay out of regular analytics; '
      'ordinary renovation counts',
      () async {
        final regular = await container.read(expenseAnalyticsProvider.future);

        expect(regular.totalExpenses, 500 + 1907);
        expect(regular.totalIncome, 30000);
        expect(
          regular.compactTransactions
              .where(
                (l) =>
                    l.endsWith(';food') ||
                    l.endsWith(';salary') ||
                    l.endsWith(';reno'),
              )
              .length,
          3,
        );
        expect(regular.compactTransactions.length, 3);
      },
    );

    test(
      'excluded analytics contain exactly the kitchen renovation/loan rows',
      () async {
        final excluded = await container.read(
          excludedExpenseAnalyticsProvider.future,
        );

        expect(excluded.totalExpenses, 90000);
        expect(excluded.totalIncome, 15000 + 400000);
        expect(excluded.compactTransactions.length, 3);
        final summary = excluded.monthSummaries.single;
        expect(
          summary.subcategoryBreakdown[Subcategory.kitchenRenovation],
          90000,
        );
        expect(summary.subcategoryBreakdown[Subcategory.renovation], isNull);
      },
    );
  });
}
