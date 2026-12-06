# GEMINI.md - Critical Rules

## 🚨 Commands
- **Run**: `fvm flutter run`
- **Deps**: `fvm flutter pub get`
- **Gen**: `fvm flutter pub run build_runner build --delete-conflicting-outputs`
- **Test**: `fvm flutter test`
- **Format**: `fvm dart format .`

## 🚨 Testing Mandates
**MUST** test changes to:
1. **CSV Parsing**: Any Logic/Regex changes.
2. **Exclusions**: `excludeFromOverview` logic.
3. **Categorization**: `CategorizationService` & rules. See `.agent/categorization_rules.md`.
4. **Projects**: `projectId` parser priority (tag → `matchKnownProject` → category matchers), estimation exclusion, dashboard toggles. Tests in `test/features/projects/`, `test/parsers/`. Golden safety nets (`special_costs_golden_test.dart`, `dashboard/dashboard_totals_golden_test.dart`) must stay green; regenerate only for intended changes with `UPDATE_GOLDENS=1`.

## ⚡️ Quick Context
- **Stack**: Flutter, Riverpod (Generator), GoRouter, Freezed, fl_chart, Intl.
- **Data**: `assets/data/*.csv`. Filtered > `2024-12-01`.
- **Parsing**:
  - **Nordea**: Semicolon, `yyyy/MM/dd`, Filter internal transfers (`_isInternalTransfer`).
  - **Mastercard**: Semicolon, `yyyy-MM-dd`, Section-based ("Köp/uttag"), Inverted amounts.
- **Projects** (trips, kitchen renovation, big purchases): `Transaction.projectId` groups special costs and lets the user toggle them out of dashboard totals; it does **NOT** affect category. Defined in `projects/domain/project.dart` (`allProjects`, `knownProjectTransactions`, category `matchers`); category overrides/rules for project transactions are added normally.
- **Loans**: each loan payout is its **own project** (`kind: ProjectKind.loan`, `includedByDefault: false`), membership via `knownProjectTransactions` — never a category matcher, so loans don't merge.
