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

  group('CategorizationService - Other', () {
    test('Mobile Subscription', () {
      expectCategory(
        service,
        'Telenor',
        -399,
        dummyDate,
        Category.other,
        Subcategory.mobileSubscription,
      );
      expectCategory(
        service,
        'APPLE.COM/BILL',
        -129,
        dummyDate,
        Category.other,
        Subcategory.mobileSubscription,
      );
    });

    test('Godfather', () {
      expectCategory(
        service,
        'Fadder',
        -200,
        dummyDate,
        Category.other,
        Subcategory.godfather,
      );
      expectCategory(
        service,
        'Överföring Gudmor Lollo',
        -200,
        dummyDate,
        Category.other,
        Subcategory.godfather,
      );

      // Specific Overrides for Godfather
      expectCategory(
        service,
        '1år - Lollo 95576770341',
        -300.00,
        DateTime(2025, 4, 7),
        Category.other,
        Subcategory.godfather,
      );
    });

    test('Personal Insurance', () {
      expectCategory(
        service,
        'Trygg-Hansa',
        -500,
        dummyDate,
        Category.other,
        Subcategory.personalInsurance,
      );
    });

    test('Unknown', () {
      expectCategory(
        service,
        'Unknown Blob',
        -50,
        dummyDate,
        Category.other,
        Subcategory.unknown,
      );
    });

    test('Other (General)', () {
      expectCategory(
        service,
        'Avanza',
        -5000,
        dummyDate,
        Category.other,
        Subcategory.other,
      );

      // New Rules 2026-02-01
      expectCategory(
        service,
        'LASTPASS.COM',
        -100,
        dummyDate,
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'WBDSPORTS',
        -260.0,
        DateTime(2025, 3, 22),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'HEMMAKVÄLL HALM',
        -23.9,
        DateTime(2025, 3, 8),
        Category.other,
        Subcategory.other,
      );

      // Specific Overrides for Other
      expectCategory(
        service,
        'Swish betalning LUNDBERG, CHARLOTTA',
        -155.00,
        dummyDate,
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'JINX DYNASTY',
        -1485,
        DateTime(2025, 11, 12),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Swish betalning gdb i centrum ab',
        -174.00,
        DateTime(2025, 11, 7),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Swish betalning LUCAS MALINA',
        -280.0,
        DateTime(2025, 11, 1),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Swish betalning LUCAS MALINA',
        -500.0,
        DateTime(2026, 1, 6),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'SE0234;GOETEBORG',
        552.98,
        DateTime(2025, 11, 15),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'STUDIO;GOTEBORG',
        521.4,
        DateTime(2025, 9, 11),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'LOOMISP*STAURANG VASTE;GOTEBORG',
        178.0,
        DateTime(2025, 9, 6),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Swish betalning GÖRAN BENGTSSON',
        -85.00,
        DateTime(2025, 7, 13),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Kortköp 250425 4051 WHS LS GOT',
        -45.00,
        DateTime(2025, 4, 28),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Swish betalning KARTAL,MIA',
        -180.00,
        DateTime(2025, 4, 21),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Swish betalning RAGNAR, MIRANDA',
        -300.00,
        DateTime(2025, 4, 19),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'UNHCR',
        -10.0,
        DateTime(2025, 4, 5),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'APTEKA AKSAMITNA',
        -101.2,
        DateTime(2025, 3, 29),
        Category.other,
        Subcategory.other,
      );
      // New Rules 2026-02-02
      expectCategory(
        service,
        'Kortköp 250213 KUNGS GOTTER',
        -31.00,
        DateTime(2025, 2, 14),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'POLISEN 1400 GO',
        -500,
        DateTime(2025, 2, 10),
        Category.other,
        Subcategory.other,
      );

      // New Rules 2026-02-03 (Request)
      expectCategory(
        service,
        'Swish betalning ROBIN WITTLOCK',
        -350.00,
        DateTime(2025, 1, 28),
        Category.other,
        Subcategory.other,
      );
    });
    test('New Rules 2026-02-08 (Request)', () {
      expectCategory(
        service,
        'Swish betalning CITYMAIL SWEDEN AB',
        -29.0,
        DateTime(2024, 12, 27),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Kortköp 241222 Gothenburg',
        -2500.0,
        DateTime(2024, 12, 23),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Swish betalning GJÖRLING I SVERIGE',
        -780.0,
        DateTime(2024, 12, 23),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'BOPLATS GÖTEBOR',
        -200.0,
        DateTime(2024, 12, 1),
        Category.other,
        Subcategory.other,
      );
    });
    test('New Rules 2026-04-03 (Request)', () {
      expectCategory(
        service,
        'UNHCR',
        -10.0,
        DateTime(2026, 3, 19),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Autogiro K*Beans Clot',
        -189.0,
        DateTime(2026, 3, 17),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'LOOMISP*SEVEN VENDING',
        -35.0,
        DateTime(2026, 3, 31),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'LOOMISP*SEVEN VENDING',
        -35.0,
        DateTime(2026, 4, 1),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Swish betalning RAGNAR, MIRANDA',
        -2500.0,
        DateTime(2026, 4, 3),
        Category.other,
        Subcategory.other,
      );
      expectCategory(
        service,
        'Swish betalning RAGNAR, MIRANDA',
        -500.0,
        DateTime(2026, 4, 2),
        Category.other,
        Subcategory.other,
      );
    });
    test('New Rules 2026-04-14 (Request)', () {
      expectCategory(
        service,
        'WIKIMEDIA',
        -33.0,
        DateTime(2026, 4, 12),
        Category.other,
        Subcategory.other,
      );
    });
    test('New Rules 2026-06-08 (Request)', () {
      // Override: ZETTLE_*SELECTED BRAND (Mastercard 2026-05-15, 200.0 inverted) → other
      expectCategory(
        service,
        'ZETTLE_*SELECTED BRAND',
        -200.0,
        DateTime(2026, 5, 15),
        Category.other,
        Subcategory.other,
      );
      // Override: FRIENDS DONATION (Mastercard 2026-05-28, 5.0 inverted) → other
      expectCategory(
        service,
        'FRIENDS DONATION',
        -5.0,
        DateTime(2026, 5, 28),
        Category.other,
        Subcategory.other,
      );
    });
    test('New Rules 2026-06-21 (Request)', () {
      // Override: Swish betalning RAGNAR, MIRANDA (Nordea 2026-06-20, -500) → other
      expectCategory(
        service,
        'Swish betalning RAGNAR, MIRANDA',
        -500.0,
        DateTime(2026, 6, 20),
        Category.other,
        Subcategory.other,
      );
    });
    test('New Rules 2026-07-03 (Request)', () {
      // Override: SE0234 (Mastercard 2026-06-25, 331.0 inverted) → other
      expectCategory(
        service,
        'SE0234',
        -331.0,
        DateTime(2026, 6, 25),
        Category.other,
        Subcategory.other,
      );
    });
    test('New Rules 2026-08-30 (Request)', () {
      // Override: POLISEN 1400 GO (Mastercard 2026-07-21, 1000.0 inverted) → other
      expectCategory(
        service,
        'POLISEN 1400 GO',
        -1000.0,
        DateTime(2026, 7, 21),
        Category.other,
        Subcategory.other,
      );
    });
    test('New Rules 2026-09-05 (Request)', () {
      // Override: STAR BOWLING GA.TEBORG (Mastercard 2026-08-31, 440.0 inverted) → other
      expectCategory(
        service,
        'STAR BOWLING GA.TEBORG',
        -440.0,
        DateTime(2026, 8, 31),
        Category.other,
        Subcategory.other,
      );
    });
    test('New Rules 2026-09-12 (Request)', () {
      // Override: APPLE.COM/BILL (Mastercard 2026-09-02, 995 inverted) → other
      expectCategory(
        service,
        'APPLE.COM/BILL',
        -995.0,
        DateTime(2026, 9, 2),
        Category.other,
        Subcategory.other,
      );
      // Other amounts on the same date keep the keyword rule.
      expectCategory(
        service,
        'APPLE.COM/BILL',
        -129.0,
        DateTime(2026, 9, 2),
        Category.other,
        Subcategory.mobileSubscription,
      );
    });
  });
}
