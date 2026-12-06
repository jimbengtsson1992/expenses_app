# Development Guide

## 🚀 Setup
```bash
fvm flutter pub get
fvm dart pub run build_runner build --delete-conflicting-outputs
fvm flutter run
```

## 🛠 Common Tasks

### Add New Bank (CSV)
1. Add CSV to `assets/data/`.
2. Add detection logic in `ExpensesRepository.getExpenses()`.
3. Create parser: `List<Expense> _parseNewBank(String content)`.
   - **Check**: Delimiters, Date format, Amount format.
   - **Filter**: Internal transfers.

### Add Category
1. Add enum case to `Category` in `category.dart`.
   - `newCat('Display', 0xFF..., 'emoji')`.
2. Update `CategorizationService` & `test/`. See `.agent/categorization_rules.md`.

### Add Project (trip, renovation, big purchase…)
1. Add one const entry to `allProjects` in `lib/src/features/projects/domain/project.dart`, e.g. `Project(id: 'x-2027', name: 'X', emoji: '🏝')`. No codegen. Projects count in dashboard totals by default; set `includedByDefault: false` to start hidden (used for loans).
   - **Loan**: one project per loan, `includedByDefault: false`, membership via a `KnownProjectTransaction` for the payout (no category matcher, or all loans would merge).
2. Membership: user tags via transaction detail ("Projekt"), hardcoded `knownProjectTransactions`, and/or `matchers: [(category: …, subcategory: …)]` to claim a whole subcategory automatically (e.g. Köksrenovering claims `*/kitchenRenovation`). A subcategory should belong to at most one project.
3. Projekt tab, dashboard card (only when it has transactions in the selected period) with include switch, and tagging UI pick it up automatically.
4. Tests: `test/features/projects/`, `test/parsers/`, `test/features/transactions/data/user_rules_repository_test.dart`. Adding matchers changes `projectId` on real data → update `special_costs_golden_test.dart` expectations.

### Hardcode Project Tags (from export prompt)
Add a `KnownProjectTransaction(projectId:, descriptionContains:, amount:, year:, month:, day:)` to `knownProjectTransactions` in `lib/src/features/projects/domain/project.dart` for each `### Project Assignments` line ("No project" lines use `projectId: noProjectId`, which opts the transaction out of a matcher/known project). The project tag does not affect category; any override/keyword rule the export lists for the same transaction is added as usual. Test: `test/features/projects/known_project_transactions_test.dart`.

### UI Dev
- **Files**: `lib/src/features/.../presentation/`.
- **State**: Use `ConsumerWidget` / `ref.watch(provider)`.
- **Charts**: Use `fl_chart`.

## 🐞 Troubleshooting
- **Missing Transactions**: Check date filter (> 2024-12-01). Check `_isInternalTransfer`.
- **Gen Error**: `fvm flutter pub run build_runner build --delete-conflicting-outputs`.
