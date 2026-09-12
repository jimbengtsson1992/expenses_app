import 'package:expenses/src/features/transactions/application/categorization_service.dart';
import 'package:expenses/src/features/transactions/domain/category.dart';
import 'package:expenses/src/features/transactions/domain/subcategory.dart';
import 'package:flutter_test/flutter_test.dart';

import '../categorization_helpers.dart';

void main() {
  final dummyDate = DateTime(2025, 1, 1);
  late CategorizationService service;

  setUp(() {
    service = CategorizationService();
  });

  group('CategorizationService - Housing', () {
    test('Mortgage', () {
      expectCategory(
        service,
        'Nordea Lån',
        -2000,
        dummyDate,
        Category.housing,
        Subcategory.mortgage,
      );
    });

    test('Broadband', () {
      expectCategory(
        service,
        'Tele2',
        -299,
        dummyDate,
        Category.housing,
        Subcategory.broadband,
      );
    });

    test('Home Insurance', () {
      expectCategory(
        service,
        'Autogiro If Skadeförs',
        -350,
        dummyDate,
        Category.housing,
        Subcategory.homeInsurance,
      );
    });

    test('Security', () {
      expectCategory(
        service,
        'Verisure',
        -499,
        dummyDate,
        Category.housing,
        Subcategory.security,
      );
    });

    test('Cleaning', () {
      expectCategory(
        service,
        'Renahus',
        -2500,
        dummyDate,
        Category.housing,
        Subcategory.cleaning,
      );

      // Specific Overrides
      expectCategory(
        service,
        'Swish betalning FORTNOX FINANS AB',
        -1605.00,
        DateTime(2025, 8, 15),
        Category.housing,
        Subcategory.cleaning,
      );

      // April 2026 Override
      expectCategory(
        service,
        'Open banking 48521300790',
        -1256.00,
        DateTime(2026, 4, 2),
        Category.housing,
        Subcategory.cleaning,
      );

      // June 2026 Override
      expectCategory(
        service,
        'Open banking 99604221700695',
        -628.00,
        DateTime(2026, 6, 4),
        Category.housing,
        Subcategory.cleaning,
      );
    });

    test('Electricity', () {
      expectCategory(
        service,
        'Göteborg Energi',
        -600,
        dummyDate,
        Category.housing,
        Subcategory.electricity,
      );
      // New Rules 2026-02-01
      expectCategory(
        service,
        'Betalning BG 5835-1552 GÖTEBORG ENE',
        -100,
        dummyDate,
        Category.housing,
        Subcategory.electricity,
      );
    });

    test('BRF Fee', () {
      expectCategory(
        service,
        'HSB',
        -4500,
        dummyDate,
        Category.housing,
        Subcategory.brfFee,
      );
    });

    test('Kitchen Renovation', () {
      expectCategory(
        service,
        'Factoringgrup',
        -5000,
        dummyDate,
        Category.housing,
        Subcategory.kitchenRenovation,
      );

      // Explicitly check that it is part of the enum
      expect(
        Category.housing.subcategories,
        contains(Subcategory.kitchenRenovation),
      );

      // New Rules 2026-01-28
      expectCategory(
        service,
        'KLARNA*VITVARUEXPERT',
        -2000,
        dummyDate,
        Category.housing,
        Subcategory.kitchenRenovation,
      );

      // Specific Overrides
      expectCategory(
        service,
        'Kortköp 250625 SVEA BANK AB',
        -1000,
        dummyDate,
        Category.housing,
        Subcategory.kitchenRenovation,
      );
      expectCategory(
        service,
        'BJELIN SWEDEN AB',
        -15124.1,
        DateTime(2025, 4, 18),
        Category.housing,
        Subcategory.kitchenRenovation,
      );

      // Investigation Test Case (SVEA BANK AB)
      expectCategory(
        service,
        '3016 05 24377;;;Kortköp 250625 SVEA BANK AB',
        -1940.00,
        DateTime(2025, 06, 26),
        Category.housing,
        Subcategory.kitchenRenovation,
      );
      // New Rules 2026-02-03 (Request)
      expectCategory(
        service,
        'ELGIGANTEN.SE',
        -21694.00,
        DateTime(2025, 1, 2),
        Category.housing,
        Subcategory.kitchenRenovation,
      );
      expectCategory(
        service,
        'SVEA*GRANSBYGDEN.S',
        -14744.25,
        DateTime(2025, 1, 2),
        Category.housing,
        Subcategory.kitchenRenovation,
      );
    });
    test('New Rules (March 2026)', () {
      expectCategory(
        service,
        'Betalning BG 5020-7042 Fortnox Fina',
        -100,
        dummyDate,
        Category.housing,
        Subcategory.cleaning,
      );
    });
    test('New Rules 2026-05-10 (Request)', () {
      // Keyword: Open banking 48521300790 → cleaning
      expectCategory(
        service,
        'Open banking 48521300790',
        -500.0,
        dummyDate,
        Category.housing,
        Subcategory.cleaning,
      );
    });
    test('New Rules 2026-06-21 (Request)', () {
      // Override: MART MATTSSON OCH CO (Mastercard 2026-06-12, 400.0 inverted) → other
      expectCategory(
        service,
        'MART MATTSSON OCH CO',
        -400.0,
        DateTime(2026, 6, 12),
        Category.housing,
        Subcategory.other,
      );
    });
    test('New Rules 2026-07-03 (Request)', () {
      // Override: Swish betalning FORTNOX FINANS AB (Nordea 2026-06-30, -1256) → cleaning
      expectCategory(
        service,
        'Swish betalning FORTNOX FINANS AB',
        -1256.0,
        DateTime(2026, 6, 30),
        Category.housing,
        Subcategory.cleaning,
      );
    });
    test('New Rules 2026-09-05 (Request)', () {
      // Override: Open banking 99604221700695 (Nordea 2026-08-03, -1256) → cleaning
      expectCategory(
        service,
        'Open banking 99604221700695',
        -1256.0,
        DateTime(2026, 8, 3),
        Category.housing,
        Subcategory.cleaning,
      );
      // Override: Open banking 99604221700695 (Nordea 2026-08-25, -1907) → renovation
      expectCategory(
        service,
        'Open banking 99604221700695',
        -1907.0,
        DateTime(2026, 8, 25),
        Category.housing,
        Subcategory.renovation,
      );
      // Same description with the cleaning amount/date stays cleaning.
      expect(
        service.categorize(
          'Open banking 99604221700695',
          -1907.0,
          DateTime(2026, 8, 3),
        ),
        isNot((Category.housing, Subcategory.renovation)),
      );
    });
    test('New Rules 2026-09-12 (Request)', () {
      // Override: Open banking 99604221700695 (Nordea 2026-09-02, -1256) → cleaning
      expectCategory(
        service,
        'Open banking 99604221700695',
        -1256.0,
        DateTime(2026, 9, 2),
        Category.housing,
        Subcategory.cleaning,
      );
      // Wrong date must not match the override.
      expect(
        service.categorize(
          'Open banking 99604221700695',
          -1256.0,
          DateTime(2026, 9, 1),
        ),
        isNot((Category.housing, Subcategory.cleaning)),
      );
    });
  });
}
