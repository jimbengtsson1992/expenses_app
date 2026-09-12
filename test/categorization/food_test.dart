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

  group('CategorizationService - Food', () {
    test('General Food/Groceries', () {
      expectCategory(
        service,
        'ICA Maxi',
        -100,
        dummyDate,
        Category.food,
        Subcategory.groceries,
      );
      expectCategory(
        service,
        'Willys',
        -200,
        dummyDate,
        Category.food,
        Subcategory.groceries,
      );
      expectCategory(
        service,
        'Capris',
        -100,
        dummyDate,
        Category.food,
        Subcategory.groceries,
      );
      expectCategory(
        service,
        'NETTO',
        -100,
        dummyDate,
        Category.food,
        Subcategory.groceries,
      );

      // Specific Overrides for Groceries
      expectCategory(
        service,
        'Swish betalning S R Larsson Charkut',
        -89.00,
        DateTime(2025, 3, 28),
        Category.food,
        Subcategory.groceries,
      );
    });

    test('Coffee', () {
      expectCategory(
        service,
        'Espresso House',
        -89,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'Steinbrenner & Nyberg',
        -150,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'BROGYLLEN',
        -89,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );

      // New Rules 2026-01-28
      expectCategory(
        service,
        'LOOMISP*LATERIAN GOTEB',
        -50,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'LOS CHURROS WAFELS',
        -50,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'BAR CENTRO',
        -50,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'LOOMISP*CAFE KVARNPIRE',
        -50,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );

      // New Rules 2026-02-01
      expectCategory(
        service,
        'PINCHOS HEDEN',
        -75.0,
        DateTime(2025, 3, 14),
        Category.food,
        Subcategory.coffee,
      );

      // New Rules 2026-02-03
      expectCategory(
        service,
        'KAMPANILEN BAGERI O',
        -100,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );

      // Specific Overrides for Coffee
      expectCategory(
        service,
        'Swish betalning LUNDBERG, CHARLOTTA',
        -155.00,
        DateTime(2026, 1, 3),
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'ZETTLE_*VR SNABBTAG SV',
        -50.0,
        DateTime(2025, 10, 3),
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'ZETTLE_*VR SNABBTAG SV',
        50.0,
        DateTime(2025, 10, 3),
        Category.food,
        Subcategory.coffee,
      );

      // New Rules 2026-06-08
      expectCategory(
        service,
        'PINCH PANTRY AB',
        -120,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'ZETTLE_*PRALINBODEN',
        -248.0,
        DateTime(2026, 6, 2),
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'MCDMOLNDAL',
        -90.0,
        DateTime(2026, 6, 5),
        Category.food,
        Subcategory.coffee,
      );
    });

    test('Lunch', () {
      expectCategory(
        service,
        'JoeAndTheJuice',
        -85,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'MASAKI HALSOSUSHI AB',
        -150,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'VELIC,AJLA',
        -100,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'DELI AND COFFEE',
        -85,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'Swish inbetalning SEHLIN,MARIANNE',
        -120,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'GOTEBORG CITY MAT &',
        -130.0,
        DateTime(2025, 11, 15),
        Category.food,
        Subcategory.lunch,
      );

      // New Rules 2026-01-20
      expectCategory(
        service,
        'Köp SALUHALLEN WRAPSODY',
        -115,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'MR SHOU',
        -145,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'BUN GBG',
        -130,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'JINX DYNASTY',
        -100,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'HASSELSSONS MACKLUCKA',
        -100,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );

      // New Rules 2026-02-01
      expectCategory(
        service,
        'HASSELBACKEN',
        -100,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'PASTOR - STORA SALUHAL',
        -125,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );

      // New Rules 2026-02-02
      expectCategory(
        service,
        'MU THAI STREET FOOD',
        -125,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );

      // Specific Overrides for Lunch
      expectCategory(
        service,
        'Swish betalning BÄCK, NATALIE',
        -140.00,
        DateTime(2025, 8, 19),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'Q*HTTPS://WWW.DAMMS',
        -148.0,
        DateTime(2025, 4, 27),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'Swish betalning NATALIE THORSSON RO',
        -150.00,
        DateTime(2025, 4, 8),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'ZETTLE_*BLIGHTY FOOD C',
        -124.0,
        DateTime(2025, 4, 5),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'GREEN EGG SP. Z O.O.',
        -178.95,
        DateTime(2025, 3, 30),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'PRIME GRILL GOETEBORG',
        -62.0,
        DateTime(2025, 3, 27),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'Swish betalning GABRIELLA FOSSUM',
        -100.00,
        DateTime(2025, 3, 27),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'Swish betalning Jonna Karlstedt',
        -150.00,
        DateTime(2025, 3, 5),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'Swish betalning IDA BRUSBÄCK',
        -145.00,
        DateTime(2025, 2, 11),
        Category.food,
        Subcategory.lunch,
      );
    });

    test('Restaurant', () {
      expectCategory(
        service,
        'Restaurant',
        -500,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );

      // New Rules 2026-02-02
      expectCategory(
        service,
        'MOONGLOW',
        -400,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'JEPPES FAMILJEKROG AB',
        -400,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'Swish betalning HAPPY ORDER AB',
        -400,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'THE HILLS STOCK',
        -400,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'MA CUISINE',
        -400,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'CASPECO',
        -400,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'MADE IN CHINA',
        -400,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'FISKEKROGEN',
        -1500,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );

      // Swish Overrides
      expectCategory(
        service,
        'Swish betalning PETTER NILSSON',
        -885.72,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'Swish betalning PETTER NILSSON',
        885.72,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'Swish betalning PETTER NILSSON',
        -2550.00,
        DateTime(2025, 11, 22),
        Category.food,
        Subcategory.restaurant,
      );

      // Other Overrides
      expectCategory(
        service,
        'Swish betalning LUCAS MALINA',
        -2716.00,
        DateTime(2025, 11, 30),
        Category.food,
        Subcategory.restaurant,
      );

      // Keywords
      expectCategory(
        service,
        'MCDVARBERGNORD',
        -150,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );

      // New Rules 2026-01-28
      expectCategory(
        service,
        'DUBBEL DUBBEL SURBRUNN',
        -300,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'RESTORIA AB - DINNER',
        -400,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );

      // New Rules 2026-02-01
      expectCategory(
        service,
        'OLIVIA GOTEBORG',
        -100,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'MCD LANDVETTER',
        -100,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'PUTA MADRE/BASQUE',
        -100,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );

      // Specific Overrides for Restaurant
      expectCategory(
        service,
        'Swish betalning DANIEL LENNARTSSON',
        -400.00,
        DateTime(2025, 8, 23),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'Swish betalning LINDSTRÖM,VENDELA',
        -689.50,
        DateTime(2025, 7, 31),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'STORSTUGAN;FJARAS',
        430.0,
        DateTime(2025, 5, 1),
        Category.food,
        Subcategory.restaurant,
      );
    });

    test('Takeaway', () {
      expectCategory(
        service,
        'FOODORA AB',
        -592,
        dummyDate,
        Category.food,
        Subcategory.takeaway,
      );
      expectCategory(
        service,
        'FOODORA AB',
        -100,
        dummyDate,
        Category.food,
        Subcategory.takeaway,
      );
      expectCategory(
        service,
        'THAICORNERILINDOMEAB',
        -615,
        dummyDate,
        Category.food,
        Subcategory.takeaway,
      );
      expectCategory(
        service,
        'THAICORNERILINDOMEAB',
        615,
        dummyDate,
        Category.food,
        Subcategory.takeaway,
      );
      expectCategory(
        service,
        'SULTAN DONER',
        -280.0,
        DateTime(2025, 11, 16),
        Category.food,
        Subcategory.takeaway,
      );
    });

    test('Bar & Club', () {
      expectCategory(
        service,
        'THE MELODY CLUB',
        -200,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'PARK LANE RESTA',
        -200,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );

      // Specific Overrides for Bar
      expectCategory(
        service,
        'EVION HOTELL &',
        -96.0,
        DateTime(2025, 11, 15),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'EVION HOTELL &',
        -42.0,
        DateTime(2025, 11, 15),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'SWAY',
        -150,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );

      // New Rules 2026-02-02
      expectCategory(
        service,
        'KOPPS',
        -150,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'Swish betalning ANDERS GUSTAFSSON',
        -85.00,
        DateTime(2025, 2, 4),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'Swish betalning VIKTORIA THOLANDER',
        -90.00,
        DateTime(2025, 2, 3),
        Category.food,
        Subcategory.restaurant,
      );
    });
    test('New Rules 2026-02-02 (Request)', () {
      expectCategory(
        service,
        'Swish betalning KARLSSON ANDERSSON',
        -100,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'ARKET SE0702',
        -149.0, // Check negative
        DateTime(2026, 1, 16),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'ARKET SE0702',
        -149.0,
        DateTime(2026, 1, 14),
        Category.food,
        Subcategory.lunch,
      );
    });
    test('New Rules 2026-02-03 (Request)', () {
      expectCategory(
        service,
        'Swish betalning TB GÖTEBORG AB',
        -400,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'SORELLINA',
        -500,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'OLHALLEN 7 AN',
        -150,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );

      // Overrides
      expectCategory(
        service,
        'SWEET*JACY Z HOTEL RES',
        -195.0, // Assumption based on prompt logic for 0;195 cost
        DateTime(2025, 1, 26),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'BIKT',
        -310.0, // Assumption based on prompt logic for 0;310 cost
        DateTime(2025, 1, 23),
        Category.food,
        Subcategory.lunch,
      );
    });
    test('New Rules 2026-02-08 (Request)', () {
      // General
      expectCategory(
        service,
        'PASTOR - STORA SALUH',
        -120.0,
        DateTime(2025, 1, 1),
        Category.food,
        Subcategory.lunch,
      );

      // Overrides
      expectCategory(
        service,
        'FOODMARKET I HALMSTAD',
        -165.0,
        DateTime(2024, 12, 29),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'FOODMARKET I HALMSTAD',
        -140.0,
        DateTime(2024, 12, 29),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'ZETTLE_*CHOCOLATERIAN',
        -165.0,
        DateTime(2024, 12, 28),
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'Swish betalning HOFMANN, JOHN',
        -170.0,
        DateTime(2024, 12, 6),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'Swish betalning LISA KRISTENSSON',
        -150.0,
        DateTime(2024, 12, 4),
        Category.food,
        Subcategory.lunch,
      );
      // Request 2026-02-09
      expectCategory(
        service,
        'ARKET SE0702',
        -149.0,
        DateTime(2026, 2, 5),
        Category.food,
        Subcategory.lunch,
      );
    });
    test('New Rules 2026-02-15 (Request)', () {
      // Keywords
      expectCategory(
        service,
        'TRATTORIA FONTANA DI T',
        -100, // Dummy amount
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'GOURMETKORV GRONSAKSTO',
        -100, // Dummy amount
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );

      // Exceptions
      expectCategory(
        service,
        'BLOMSTERLANDET',
        -30.0, // Mastercard inverted assumption: 30.0 -> -30.0
        DateTime(2026, 2, 7),
        Category.food,
        Subcategory.coffee,
      );
    });
    test('New Rules 2026-03-01 (Request)', () {
      expectCategory(
        service,
        'Swish betalning NATALIE THORSSON RO',
        -450.0,
        DateTime(2026, 2, 25),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'Swish betalning Peter Hedström',
        -155.0,
        DateTime(2026, 2, 25),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'ZETTLE_*CHOCOLATERIAN',
        -404.0,
        DateTime(2026, 2, 21),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'Swish betalning RAGNAR, CAMILLA',
        -300.0,
        DateTime(2026, 2, 26),
        Category.food,
        Subcategory.takeaway,
      );
    });
    test('New Rules 2026-03-04 (Request)', () {
      // Override
      expectCategory(
        service,
        'FOODIE',
        -169.0,
        DateTime(2026, 2, 27),
        Category.food,
        Subcategory.lunch,
      );
    });
    test('New Rules (March 2026)', () {
      expectCategory(
        service,
        'THELINS GRAND CAFE',
        -209.0,
        DateTime(2026, 3, 8),
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'OKQ8',
        -42.0,
        DateTime(2026, 3, 8),
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'ZETTLE_*CARPENTER HILL',
        -288.0,
        DateTime(2026, 3, 7),
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'THE FISHERY',
        -150.0,
        DateTime(2026, 3, 7),
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'THE FISHERY',
        -210.0,
        DateTime(2026, 3, 7),
        Category.food,
        Subcategory.restaurant,
      );
    });
    test('New Rules 2026-03-18 (Request)', () {
      expectCategory(
        service,
        'UNDERGROUND GOLF GOTEB',
        -100,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'JACY\'Z HOTEL &',
        -105.0,
        DateTime(2026, 3, 10),
        Category.food,
        Subcategory.restaurant,
      );
    });
    test('New Rules 2026-04-03 (Request)', () {
      expectCategory(
        service,
        'ARKET SE0702',
        -149.0,
        DateTime(2026, 3, 19),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'EGG AND MILK',
        -150.0,
        dummyDate,
        Category.food,
        Subcategory.restaurant,
      );
      expectCategory(
        service,
        'Swish betalning SJÖSTRAND BÄCK, NAT',
        -150.0,
        dummyDate,
        Category.food,
        Subcategory.lunch,
      );
    });
    test('New Rules 2026-05-05 (Request)', () {
      expectCategory(
        service,
        'HASSELSSONS MACKLUCKAN',
        -119.0,
        DateTime(2025, 1, 1),
        Category.food,
        Subcategory.lunch,
      );
      // Override: Circle K Ulricehamn is coffee, not fuel (Mastercard, inverted amount)
      expectCategory(
        service,
        'CIRCLE K ULRICEHAMN',
        -130.0,
        DateTime(2026, 3, 6),
        Category.food,
        Subcategory.coffee,
      );
    });
    test('New Rules 2026-04-14 (Request)', () {
      expectCategory(
        service,
        'VITA DUVAN',
        -660.0,
        DateTime(2026, 4, 3),
        Category.food,
        Subcategory.lunch,
      );
      expectCategory(
        service,
        'YOGIBOOST HALLARNA',
        -39.0,
        DateTime(2026, 4, 4),
        Category.food,
        Subcategory.coffee,
      );
    });
    test('New Rules 2026-06-08 (Request)', () {
      // Keywords: coffee
      expectCategory(
        service,
        'GELATERIAN GOTEBORG',
        -89.0,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );
      expectCategory(
        service,
        'ROOTS CAFE',
        -75.0,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );
      // LOOMISP*SEVEN VENDING → coffee (generic date, not an overridden date)
      expectCategory(
        service,
        'LOOMISP*SEVEN VENDING',
        -45.0,
        DateTime(2026, 5, 10),
        Category.food,
        Subcategory.coffee,
      );
      // Override: PEAKABREW COFFEE AB (Mastercard 2026-05-09, 367.0 inverted) → lunch
      expectCategory(
        service,
        'PEAKABREW COFFEE AB',
        -367.0,
        DateTime(2026, 5, 9),
        Category.food,
        Subcategory.lunch,
      );
      // Override: LOOMISP*SEVEN VENDING (Mastercard 2026-05-25, 32.0 inverted) → coffee
      expectCategory(
        service,
        'LOOMISP*SEVEN VENDING',
        -32.0,
        DateTime(2026, 5, 25),
        Category.food,
        Subcategory.coffee,
      );
      // Override: Swish betalning VÄSTRA GÖTALANDSREG (Nordea 2026-05-24, -90) → takeaway
      expectCategory(
        service,
        'Swish betalning VÄSTRA GÖTALANDSREG',
        -90.0,
        DateTime(2026, 5, 24),
        Category.food,
        Subcategory.takeaway,
      );
      // Override: Swish betalning 24SEVEN VENDING SWE (Nordea 2026-05-25, -210) → takeaway
      expectCategory(
        service,
        'Swish betalning 24SEVEN VENDING SWE',
        -210.0,
        DateTime(2026, 5, 25),
        Category.food,
        Subcategory.takeaway,
      );
      // Override: Swish betalning 24SEVEN VENDING SWE (Nordea 2026-05-25, -170) → takeaway
      expectCategory(
        service,
        'Swish betalning 24SEVEN VENDING SWE',
        -170.0,
        DateTime(2026, 5, 25),
        Category.food,
        Subcategory.takeaway,
      );
      // Override: Swish betalning 24SEVEN VENDING SWE (Nordea 2026-05-27, -190) → takeaway
      expectCategory(
        service,
        'Swish betalning 24SEVEN VENDING SWE',
        -190.0,
        DateTime(2026, 5, 27),
        Category.food,
        Subcategory.takeaway,
      );
      // Override: Swish betalning 24SEVEN VENDING SWE (Nordea 2026-05-26, -85) → takeaway
      expectCategory(
        service,
        'Swish betalning 24SEVEN VENDING SWE',
        -85.0,
        DateTime(2026, 5, 26),
        Category.food,
        Subcategory.takeaway,
      );
    });
    test('New Rules 2026-06-21 (Request)', () {
      // Override: CLARION HOTEL DRAKEN (Mastercard 2026-06-09, 1023.75 inverted) → restaurant
      expectCategory(
        service,
        'CLARION HOTEL DRAKEN',
        -1023.75,
        DateTime(2026, 6, 9),
        Category.food,
        Subcategory.restaurant,
      );
      // Override: ROGER NILSSON STAVERSH (Mastercard 2026-06-13, 70.0 inverted) → groceries
      expectCategory(
        service,
        'ROGER NILSSON STAVERSH',
        -70.0,
        DateTime(2026, 6, 13),
        Category.food,
        Subcategory.groceries,
      );
    });
    test('New Rules 2026-07-03 (Request)', () {
      // Override: FESKEKORKA (Mastercard 2026-06-21, 214.0 inverted) → restaurant
      // (overrides the FESKEKORKA groceries keyword for this date/amount)
      expectCategory(
        service,
        'FESKEKORKA',
        -214.0,
        DateTime(2026, 6, 21),
        Category.food,
        Subcategory.restaurant,
      );
      // Keyword still applies on other dates: FESKEKORKA → groceries
      expectCategory(
        service,
        'FESKEKORKA',
        -214.0,
        DateTime(2025, 1, 1),
        Category.food,
        Subcategory.groceries,
      );
      // Override: MCDGBGFROLUNDAMCDRIVE (Mastercard 2026-06-27, 178.0 inverted) → lunch
      expectCategory(
        service,
        'MCDGBGFROLUNDAMCDRIVE',
        -178.0,
        DateTime(2026, 6, 27),
        Category.food,
        Subcategory.lunch,
      );
    });

    test('New Rules 2026-07-19 (Request)', () {
      // Keyword: AHLSTROMS KONDITORI → coffee
      expectCategory(
        service,
        'AHLSTROMS KONDITORI',
        -85.0,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );
      // Override: Swish betalning Adeline Fredriksson (Nordea 2026-07-02, -300) → takeaway
      expectCategory(
        service,
        'Swish betalning Adeline Fredriksson',
        -300.0,
        DateTime(2026, 7, 2),
        Category.food,
        Subcategory.takeaway,
      );
      // Override: Swish betalning M Magnusson Potatis (Nordea 2026-07-10, -110) → groceries
      expectCategory(
        service,
        'Swish betalning M Magnusson Potatis',
        -110.0,
        DateTime(2026, 7, 10),
        Category.food,
        Subcategory.groceries,
      );
      // Override: HEMMAKVÄLL HALM (Mastercard 2026-07-11, 34.9 inverted) → groceries
      expectCategory(
        service,
        'HEMMAKVÄLL HALM',
        -34.9,
        DateTime(2026, 7, 11),
        Category.food,
        Subcategory.groceries,
      );
      // Override: SODRA LIDEN (Mastercard 2026-07-14, 673.05 inverted) → restaurant
      expectCategory(
        service,
        'SODRA LIDEN',
        -673.05,
        DateTime(2026, 7, 14),
        Category.food,
        Subcategory.restaurant,
      );
      // Override: HUMLEGARDEN (Mastercard 2026-07-17, 757.0 inverted) → restaurant
      expectCategory(
        service,
        'HUMLEGARDEN',
        -757.0,
        DateTime(2026, 7, 17),
        Category.food,
        Subcategory.restaurant,
      );
      // Keyword: CAFE IMPERIET → coffee
      expectCategory(
        service,
        'CAFE IMPERIET',
        -55.0,
        dummyDate,
        Category.food,
        Subcategory.coffee,
      );
      // Override: Swish betalning RAGNAR, CAMILLA (Nordea 2026-07-13, -400) → groceries
      expectCategory(
        service,
        'Swish betalning RAGNAR, CAMILLA',
        -400.0,
        DateTime(2026, 7, 13),
        Category.food,
        Subcategory.groceries,
      );
      // Override: ZETTLE_*CAFEBATARNA AB (Mastercard 2026-07-17, 20.0 inverted) → coffee
      expectCategory(
        service,
        'ZETTLE_*CAFEBATARNA AB',
        -20.0,
        DateTime(2026, 7, 17),
        Category.food,
        Subcategory.coffee,
      );
      // Override: STYRSO BIERGARTEN AB (Mastercard 2026-07-17, 38.0 inverted) → coffee
      expectCategory(
        service,
        'STYRSO BIERGARTEN AB',
        -38.0,
        DateTime(2026, 7, 17),
        Category.food,
        Subcategory.coffee,
      );
    });
    test('New Rules 2026-08-30 (Request)', () {
      // Override: Swish LUCAS MALINA 2026-07-26 -120 → groceries
      expectCategory(
        service,
        'Swish betalning LUCAS MALINA',
        -120.0,
        DateTime(2026, 7, 26),
        Category.food,
        Subcategory.groceries,
      );
      // Override: SARO BLOMSTERMALA REST (Mastercard 2026-07-31, 1148.7 inverted) → restaurant
      expectCategory(
        service,
        'SARO BLOMSTERMALA REST',
        -1148.7,
        DateTime(2026, 7, 31),
        Category.food,
        Subcategory.restaurant,
      );
    });
    test('New Rules 2026-09-05 (Request)', () {
      // Override: BAGERI SAF (Mastercard 2026-08-03, 252 inverted) → coffee
      expectCategory(
        service,
        'BAGERI SAF',
        -252.0,
        DateTime(2026, 8, 3),
        Category.food,
        Subcategory.coffee,
      );
      // Wrong date must not match the override.
      expect(
        service.categorize('BAGERI SAF', -252.0, DateTime(2026, 8, 4)),
        isNot((Category.food, Subcategory.coffee)),
      );
      // Override: Swish betalning GÖRAN BENGTSSON (Nordea 2026-08-06, -616) → takeaway
      expectCategory(
        service,
        'Swish betalning GÖRAN BENGTSSON',
        -616.0,
        DateTime(2026, 8, 6),
        Category.food,
        Subcategory.takeaway,
      );
      // Override: CIRCLE K VARBERG NORD (Mastercard 2026-08-14, 79 inverted) → coffee
      expectCategory(
        service,
        'CIRCLE K VARBERG NORD',
        -79.0,
        DateTime(2026, 8, 14),
        Category.food,
        Subcategory.coffee,
      );
      // Override: Swish betalning LINN HANTOFT (Nordea 2026-08-22, -516) → restaurant
      expectCategory(
        service,
        'Swish betalning LINN HANTOFT',
        -516.0,
        DateTime(2026, 8, 22),
        Category.food,
        Subcategory.restaurant,
      );
      // Override: MCSNACKSCANDINAVIUM (Mastercard 2026-08-23, 35 inverted) → coffee
      expectCategory(
        service,
        'MCSNACKSCANDINAVIUM',
        -35.0,
        DateTime(2026, 8, 23),
        Category.food,
        Subcategory.coffee,
      );
      // Override: LEMON GARDEN GOTEBORG. (Mastercard 2026-08-29, 499 inverted) → restaurant
      expectCategory(
        service,
        'LEMON GARDEN GOTEBORG.',
        -499.0,
        DateTime(2026, 8, 29),
        Category.food,
        Subcategory.restaurant,
      );
      // Wrong date must not match the override.
      expect(
        service.categorize('MCSNACKSCANDINAVIUM', -35.0, DateTime(2026, 8, 24)),
        isNot((Category.food, Subcategory.coffee)),
      );
    });

    test('New Rules 2026-09-05 batch 2 (Request)', () {
      // Override: PIADA MIA (Mastercard 2026-08-10, 95 inverted) → lunch
      expectCategory(
        service,
        'PIADA MIA',
        -95.0,
        DateTime(2026, 8, 10),
        Category.food,
        Subcategory.lunch,
      );
      // Override: Swish betalning Golda Jartun (Nordea 2026-08-13, -220) → lunch
      expectCategory(
        service,
        'Swish betalning Golda Jartun',
        -220.0,
        DateTime(2026, 8, 13),
        Category.food,
        Subcategory.lunch,
      );
      // Override: PUTA MADRE (Mastercard 2026-08-20, 489.5 inverted) → restaurant
      expectCategory(
        service,
        'PUTA MADRE',
        -489.5,
        DateTime(2026, 8, 20),
        Category.food,
        Subcategory.restaurant,
      );
      // Override: WEIQ X CHOCOLATERIAN B (Mastercard 2026-08-22, 359 inverted) → lunch
      expectCategory(
        service,
        'WEIQ X CHOCOLATERIAN B',
        -359.0,
        DateTime(2026, 8, 22),
        Category.food,
        Subcategory.lunch,
      );
      // Wrong date must not match the override.
      expect(
        service.categorize('PIADA MIA', -95.0, DateTime(2026, 8, 11)),
        isNot((Category.food, Subcategory.lunch)),
      );
      // Wrong amount must not match the override.
      expect(
        service.categorize(
          'WEIQ X CHOCOLATERIAN B',
          -100.0,
          DateTime(2026, 8, 22),
        ),
        isNot((Category.food, Subcategory.lunch)),
      );
    });
    test('New Rules 2026-09-12 (Request)', () {
      // Override: Swish betalning Ellen Abenius (Nordea 2026-09-03, -750) → restaurant
      expectCategory(
        service,
        'Swish betalning Ellen Abenius',
        -750.0,
        DateTime(2026, 9, 3),
        Category.food,
        Subcategory.restaurant,
      );
      // Override: TUGG BURGERS GOTEBORG (Mastercard 2026-09-11, 129 inverted) → lunch
      expectCategory(
        service,
        'TUGG BURGERS GOTEBORG',
        -129.0,
        DateTime(2026, 9, 11),
        Category.food,
        Subcategory.lunch,
      );
      // Wrong date must not match the override.
      expect(
        service.categorize(
          'Swish betalning Ellen Abenius',
          -750.0,
          DateTime(2026, 9, 4),
        ),
        isNot((Category.food, Subcategory.restaurant)),
      );
      // Wrong amount must not match the override.
      expect(
        service.categorize(
          'TUGG BURGERS GOTEBORG',
          -300.0,
          DateTime(2026, 9, 11),
        ),
        isNot((Category.food, Subcategory.lunch)),
      );
    });
  });
}
