import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../transactions/domain/transaction.dart';
import '../../transactions/presentation/transaction_list_tile.dart';
import '../domain/project.dart';

/// Expandable card showing a project's net spend for the given [transactions].
///
/// Pure widget: the caller decides the scope (selected period on the
/// dashboard, all months on the projects tab) and describes it via [subtitle].
/// When [onIncludedChanged] is given, a switch toggles whether the project
/// counts in the dashboard totals; an excluded card is dimmed but still shows
/// its amount.
class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.transactions,
    required this.subtitle,
    this.included = true,
    this.onIncludedChanged,
  });

  final Project project;
  final List<Transaction> transactions;
  final String subtitle;
  final bool included;
  final ValueChanged<bool>? onIncludedChanged;

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(
      locale: 'sv',
      symbol: 'kr',
      decimalDigits: 0,
    );
    // Net spend (expenses are negative amounts, so refunds subtract). A
    // project that brought money in (e.g. a loan payout) shows as +income.
    final netSpend = transactions.fold<double>(0, (sum, t) => sum - t.amount);
    final isNetIncome = netSpend < 0;

    final card = Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.teal.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(project.emoji, style: const TextStyle(fontSize: 20)),
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  '${project.name} (${transactions.length})',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                isNetIncome
                    ? '+${currency.format(-netSpend)}'
                    : currency.format(netSpend),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isNetIncome ? Colors.greenAccent : null,
                ),
              ),
              if (onIncludedChanged != null) ...[
                const SizedBox(width: 4),
                Tooltip(
                  message: included
                      ? 'Räknas med i totalen'
                      : 'Räknas inte med i totalen',
                  child: Switch(value: included, onChanged: onIncludedChanged),
                ),
              ],
            ],
          ),
          subtitle: Text(
            subtitle,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          children: [
            if (transactions.isEmpty)
              const Padding(
                padding: EdgeInsets.only(left: 16, right: 16, bottom: 16),
                child: Text(
                  'Inga transaktioner taggade ännu. Tagga via en transaktions detaljvy.',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ...transactions.map(
              (t) => TransactionListTile(
                transaction: t,
                showProject: false,
                unsignedAmount: true,
              ),
            ),
          ],
        ),
      ),
    );

    return included ? card : Opacity(opacity: 0.5, child: card);
  }
}
