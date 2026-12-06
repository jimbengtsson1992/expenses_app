import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../transactions/data/expenses_providers.dart';
import '../../transactions/domain/transaction.dart';
import '../application/project_providers.dart';
import '../domain/project.dart';
import 'project_card.dart';

/// Lists every project in [allProjects] with its total across all months,
/// most recently active first. The include toggles are shared with the
/// dashboard.
class ProjectsScreen extends ConsumerWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(expensesListProvider);
    final excluded = ref.watch(excludedProjectsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Projekt'), centerTitle: true),
      body: expensesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (all) {
          final groups = groupByProject(all);
          DateTime? latest(Project p) => groups[p.id]?.first.date;
          final projects = [...allProjects]
            ..sort((a, b) {
              final la = latest(a), lb = latest(b);
              if (la == null && lb == null) return 0;
              if (la == null) return 1;
              if (lb == null) return -1;
              return lb.compareTo(la);
            });

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final project in projects)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ProjectCard(
                    project: project,
                    transactions: groups[project.id] ?? const [],
                    subtitle: projectSpanLabel(groups[project.id] ?? const []),
                    included: !excluded.contains(project.id),
                    onIncludedChanged: (included) => ref
                        .read(excludedProjectsProvider.notifier)
                        .setIncluded(project.id, included: included),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// "Totalt, alla månader" or e.g. "Totalt · jan 2025 – okt 2025".
/// [transactions] are date-descending, as delivered by the repository.
String projectSpanLabel(List<Transaction> transactions) {
  if (transactions.isEmpty) return 'Totalt, alla månader';
  final fmt = DateFormat('MMM yyyy', 'sv');
  final from = fmt.format(transactions.last.date);
  final to = fmt.format(transactions.first.date);
  return from == to ? 'Totalt · $from' : 'Totalt · $from – $to';
}
