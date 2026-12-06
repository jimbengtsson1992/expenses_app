import 'dart:convert';
import 'dart:io';

import 'package:expenses/src/features/transactions/application/categorization_service.dart';
import 'package:expenses/src/features/transactions/data/transaction_csv_parser.dart';
import 'package:expenses/src/features/transactions/data/user_rules_repository.dart';
import 'package:expenses/src/features/transactions/domain/transaction.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Fixed cutoff for golden snapshots, so importing newer CSVs doesn't
/// change them. Only rows dated on or before this day are snapshotted.
final goldenCutoff = DateTime(2026, 12, 6);

/// Loads every CSV in `assets/data/` the same way `ExpensesRepository`
/// does, with empty user rules (no overrides, tags or exclusions), so the
/// result only reflects hardcoded logic. Files are parsed in sorted order to
/// keep collision-suffixed IDs stable.
Future<List<Transaction>> loadRealTransactions() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final rules = UserRulesRepository(prefs)..load();
  final parser = TransactionCsvParser(CategorizationService(), rules);

  final files =
      Directory('assets/data')
          .listSync()
          .whereType<File>()
          .where((f) => f.path.toLowerCase().endsWith('.csv'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));

  final idRegistry = <String, int>{};
  final all = <Transaction>[];
  for (final file in files) {
    final content = file.readAsStringSync();
    final filename = file.uri.pathSegments.last;
    final upper = filename.toUpperCase();
    if (upper.contains('PERSONKONTO') ||
        upper.contains('SPARKONTO') ||
        upper.contains('VARDAGSKONTO')) {
      all.addAll(parser.parseNordeaCsv(content, filename, idRegistry));
    } else if (upper.contains('CARPAY')) {
      all.addAll(parser.parseCarPayCsv(content, filename, idRegistry));
    } else {
      all.addAll(parser.parseSasMastercardCsv(content, filename, idRegistry));
    }
  }
  all.sort((a, b) => b.date.compareTo(a.date));
  return all;
}

bool get updateGoldens => Platform.environment['UPDATE_GOLDENS'] == '1';

/// Compares [actual] (JSON-encodable) with the golden file at [path].
/// Run with `UPDATE_GOLDENS=1 fvm flutter test <file>` to (re)write it.
void expectMatchesJsonGolden(Object actual, String path) {
  final file = File(path);
  const encoder = JsonEncoder.withIndent('  ');
  if (updateGoldens) {
    file.parent.createSync(recursive: true);
    file.writeAsStringSync('${encoder.convert(actual)}\n');
    return;
  }
  if (!file.existsSync()) {
    fail('Golden $path missing. Run with UPDATE_GOLDENS=1 to create it.');
  }
  // Round-trip actual through JSON so number/map types compare equal.
  final normalizedActual = jsonDecode(jsonEncode(actual));
  expect(normalizedActual, jsonDecode(file.readAsStringSync()));
}

String monthKey(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}';

String dayKey(DateTime d) =>
    '${monthKey(d)}-${d.day.toString().padLeft(2, '0')}';

/// Rounds to öre so float summation order can't flip a golden.
double round2(double v) => (v * 100).roundToDouble() / 100;
