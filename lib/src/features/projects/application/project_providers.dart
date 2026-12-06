import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../transactions/data/expenses_providers.dart';
import '../../../utils/shared_preferences_provider.dart';
import '../../transactions/domain/transaction.dart';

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

/// Projects the user has toggled out of the dashboard totals. Empty by
/// default: every project (including newly added ones) is included.
@riverpod
class ExcludedProjects extends _$ExcludedProjects {
  static const _key = 'excluded_projects';

  @override
  Set<String> build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return (prefs.getStringList(_key) ?? const []).toSet();
  }

  bool isIncluded(String projectId) => !state.contains(projectId);

  void setIncluded(String projectId, {required bool included}) {
    final next = {...state};
    included ? next.remove(projectId) : next.add(projectId);
    state = next;
    ref.read(sharedPreferencesProvider).setStringList(_key, next.toList());
  }
}

/// Whether [t] counts in dashboard totals given the [excluded] project ids.
bool isIncludedInTotals(Transaction t, Set<String> excluded) =>
    t.projectId == null || !excluded.contains(t.projectId);
