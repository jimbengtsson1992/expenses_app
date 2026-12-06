import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../utils/shared_preferences_provider.dart';
import '../../transactions/domain/transaction.dart';
import '../domain/project.dart';

part 'project_providers.g.dart';

/// Groups project-tagged transactions by [Transaction.projectId], dropping
/// untagged ones and rows hidden from the overview (so a card's total equals
/// what its toggle removes from the dashboard). Input order is preserved
/// within each group (date-desc from the repository). Pass a period-filtered
/// list to get per-period groups.
Map<String, List<Transaction>> groupByProject(
  Iterable<Transaction> transactions,
) {
  final groups = <String, List<Transaction>>{};
  for (final t in transactions) {
    final projectId = t.projectId;
    if (projectId == null || t.excludeFromOverview) continue;
    groups.putIfAbsent(projectId, () => []).add(t);
  }
  return groups;
}

/// Ids of projects currently left out of the dashboard totals.
///
/// Each project starts from its [Project.includedByDefault] (true for most,
/// false for loans). Only the user's deviations from those defaults are
/// stored, so new projects follow their default automatically.
@riverpod
class ExcludedProjects extends _$ExcludedProjects {
  static const _overridesKey = 'project_inclusion_overrides';

  @override
  Set<String> build() => _excluded(
    ref.watch(sharedPreferencesProvider).getStringList(_overridesKey),
  );

  void setIncluded(String projectId, {required bool included}) {
    final prefs = ref.read(sharedPreferencesProvider);
    final overrides = {...?prefs.getStringList(_overridesKey)};
    final isDefault =
        included == (projectById(projectId)?.includedByDefault ?? true);
    isDefault ? overrides.remove(projectId) : overrides.add(projectId);
    prefs.setStringList(_overridesKey, overrides.toList());
    state = _excluded(overrides);
  }

  static Set<String> _excluded(Iterable<String>? overrides) {
    final flipped = {...?overrides};
    return {
      for (final p in allProjects)
        if (p.includedByDefault == flipped.contains(p.id)) p.id,
    };
  }
}
