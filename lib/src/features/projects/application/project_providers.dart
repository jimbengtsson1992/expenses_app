import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../transactions/data/expenses_providers.dart';
import '../../../utils/shared_preferences_provider.dart';
import '../../transactions/domain/transaction.dart';
import '../domain/project.dart';

part 'project_providers.g.dart';

/// All transactions tagged to [projectId], across all periods.
@riverpod
Future<List<Transaction>> projectTransactions(Ref ref, String projectId) async {
  final all = await ref.watch(expensesListProvider.future);
  return all.where((t) => t.projectId == projectId).toList();
}

/// Groups project-tagged transactions by [Transaction.projectId], dropping untagged
/// ones. Input order is preserved within each group (date-desc from the
/// repository). Pass a period-filtered list to get per-period groups.
Map<String, List<Transaction>> groupByProject(
  Iterable<Transaction> transactions,
) {
  final groups = <String, List<Transaction>>{};
  for (final t in transactions) {
    final projectId = t.projectId;
    if (projectId == null) continue;
    groups.putIfAbsent(projectId, () => []).add(t);
  }
  return groups;
}

/// Ids of projects currently left out of the dashboard totals.
///
/// Each project starts from its [Project.includedByDefault] (true for most,
/// false for loans); the user's toggles are stored as explicit overrides in
/// both directions, so new projects follow their default automatically.
@riverpod
class ExcludedProjects extends _$ExcludedProjects {
  static const _excludedKey = 'excluded_projects';
  static const _includedKey = 'included_projects';

  @override
  Set<String> build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final excluded = (prefs.getStringList(_excludedKey) ?? const []).toSet();
    final included = (prefs.getStringList(_includedKey) ?? const []).toSet();
    return {
      for (final p in allProjects)
        if (!p.includedByDefault && !included.contains(p.id)) p.id,
      ...excluded.difference(included),
    };
  }

  bool isIncluded(String projectId) => !state.contains(projectId);

  void setIncluded(String projectId, {required bool included}) {
    final prefs = ref.read(sharedPreferencesProvider);
    final excluded = (prefs.getStringList(_excludedKey) ?? const []).toSet();
    final explicitlyIncluded = (prefs.getStringList(_includedKey) ?? const [])
        .toSet();
    final defaultIncluded = projectById(projectId)?.includedByDefault ?? true;

    excluded.remove(projectId);
    explicitlyIncluded.remove(projectId);
    if (included && !defaultIncluded) explicitlyIncluded.add(projectId);
    if (!included && defaultIncluded) excluded.add(projectId);

    prefs.setStringList(_excludedKey, excluded.toList());
    prefs.setStringList(_includedKey, explicitlyIncluded.toList());

    final next = {...state};
    included ? next.remove(projectId) : next.add(projectId);
    state = next;
  }
}

/// Whether [t] counts in dashboard totals given the [excluded] project ids.
bool isIncludedInTotals(Transaction t, Set<String> excluded) =>
    t.projectId == null || !excluded.contains(t.projectId);
