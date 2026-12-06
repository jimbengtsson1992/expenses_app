# Estimation System

## 🚨 MANDATES
1. **New recurring patterns** → Add to `lib/src/features/estimation/domain/known_recurring.dart`
2. **One-time/unusual expenses** → Add to `excludedFromEstimates` in `lib/src/features/shared/domain/excluded_from_estimates.dart`
3. **Test changes** → Run tests in `test/features/estimation/`

## 📊 How Estimation Works
`EstimationService` calculates monthly estimates for incomplete months:
1. **Actuals**: Already-occurred transactions this month
2. **Known Recurring**: From `knownRecurringPatterns` (not yet occurred this month)
3. **Auto-detected Recurring**: Patterns found in history (requires 3+ occurrences spanning multiple months)
4. **Variable Forecast**: Historical averages for remaining categories (excludes internal transfers)

## 🔒 Exclusions

### `excludedFromEstimates` - Fully excluded
Skip from ALL estimate calculations (unusual one-time items):
```dart
const excludedFromEstimates = [
  (category: Category.housing, subcategory: Subcategory.kitchenRenovation),
  (category: Category.income, subcategory: Subcategory.loan),
  (category: Category.income, subcategory: Subcategory.kitchenRenovation),
];
```
These overlap with the Köksrenovering project matcher and the loan `excludeFromOverview` rule; kept as a belt-and-braces guard. It no longer drives the dashboard (project toggles do). `housing/renovation` (small handyman jobs) is ordinary housing spending: counted in estimates and dashboard, no project.

### Project transactions - Per-transaction excluded
`EstimationService` skips any transaction with `projectId != null` (actuals + category/subcategory averages), regardless of its category and regardless of the dashboard include toggle — a trip restaurant bill won't inflate food averages, and regular `(entertainment, travel)` spending stays in forecasts. **Never** add a category to `excludedFromEstimates` for a trip — it would erase all regular spending in that category from estimates. For a subcategory that is *entirely* a special cost, give the project a `matcher` instead.

## 🔄 Recurring Detection Thresholds
- **Min occurrences**: 3 (prevents false positives from 2 similar transactions)
- **Must span**: Multiple months (same month doesn't count as recurring)
- **Excludes**: Internal transfers between own accounts

## 🐛 Debug Tools
- `test/features/estimation/debug_all_estimates.dart` - Full estimate breakdown
- `test/features/estimation/debug_report.txt` - Generated report output
