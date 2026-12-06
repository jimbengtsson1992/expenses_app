# Project Overview

## ⚡️ Summary
Personal expense tracker for 1 user. Imports CSVs (Nordea, SAS Mastercard), auto-categorizes, and visualizes expenses.
**Codebase**: Pure Flutter, clear clean architecture (`features/expenses`), Riverpod state.

## 🏗 Architecture
**Feature-first**: `lib/src/features/expenses/`
- **Domain**: `Expense` (Freezed), `Category` (Enum).
- **Data**: `ExpensesRepository` (CSV parsing, filtering).
- **Logic**: `CategorizationService` (Regex/Keyword matching).
- **UI**: `ExpensesListScreen`, `DashboardScreen`.

**Projects**: `lib/src/features/projects/` — `domain/project.dart` (`Project`, `allProjects`, `knownProjectTransactions`, `matchKnownProject`, `matchProjectByCategory`, `isIncludedInTotals`), `application/project_providers.dart` (`groupByProject`, `ExcludedProjects`), `presentation/project_card.dart` (pure widget, optional include switch), `presentation/projects_screen.dart` (Projekt tab, `/projects`). Dashboard aggregation: `dashboard/application/dashboard_totals.dart` (`computeDashboardTotals`). Rows reuse `transactions/presentation/transaction_list_tile.dart` (shared with the transactions list).

## 💾 Data & parsing
**Files**: `assets/data/*.csv`. Detected via filename keywords.
- **Nordea**: (`Personkonto`, `Sparkonto`) -> `Date;Amount;Sender;Receiver;Name;Title;Balance;Currency`. `yyyy/MM/dd`.
- **Mastercard**: (`SAS Mastercard`) -> `Date;Booked;Spec;Loc;Curr;ForeignAmt;Amount`. `yyyy-MM-dd`. *Requires section parsing*.

## 🔑 Key Logic
- **Categorization**: Keyword matching in `CategorizationService`.
- **Transfer Filter**: Excludes internal transfers between hardcoded accounts (`1127 25 18949`, etc).
- **Deduplication**: Filters "Bill Payments" in Mastercard to avoid double counting from Nordea.
- **Date Filter**: Hardcoded start date (`2024-12-01`).
- **Estimation**: Predicts month-end totals via `EstimationService`. See `.agent/estimation_rules.md`.
- **Projects** (special costs: trips, Köksrenovering, loans, big purchases): `Transaction.projectId` (nullable). Parser: `projectId` = prefs tag ?? `matchKnownProject(desc, amount, date)` ?? `matchProjectByCategory(resolvedCategory)`; category is resolved first and independently (`override ?? rule ?? categorize`), so a trip restaurant bill stays Food/Restaurant. Dashboard "Projekt" section: a `ProjectCard` per project with transactions in the selected period, each with an include switch (`ExcludedProjects`: starts from `Project.includedByDefault`, only deviations from the default stored in SharedPreferences `project_inclusion_overrides`). Excluded projects are dropped from dashboard totals via `isIncludedInTotals`, card stays visible dimmed. Projekt tab (`/projects`) lists every project across all months with the same toggles. Tagging: transaction detail → `UserRulesRepository.assignProject` (key `project_assignments`; legacy `trip_assignments` migrated on load). "Inget projekt" stores `noProjectId` (''), which opts the row out even of matcher/known projects; tags naming a removed project fall through to the code rules. Cards skip `excludeFromOverview` rows and show net-income projects (loans) as +amount. Always excluded from estimates and regular chat analytics via the shared `isSpecialCost` predicate (`shared/domain/excluded_from_estimates.dart`). Parser routing by filename: `TransactionCsvParser.parseByFilename` (used by `ExpensesRepository` and the golden-test loader). Persist tags via export prompt → `knownProjectTransactions`. `clearAll()` wipes project assignments.
- **Loans**: one project per loan (`includedByDefault: false` → hidden from totals until switched on), added via `knownProjectTransactions`. Currently `lan-kok-2025` (400 000 kr, 2025-02-03).
