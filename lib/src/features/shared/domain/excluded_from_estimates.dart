import '../../transactions/domain/category.dart';
import '../../transactions/domain/subcategory.dart';

/// Category/Subcategory combinations that are always excluded from
/// estimates and kept apart in chat analytics. One-time or unusual items
/// that skew averages. Overlaps with project matchers (Köksrenovering,
/// Renovering) and the loan `excludeFromOverview` rule as a safety guard;
/// dashboard inclusion is controlled by project toggles, not this list.
const excludedFromEstimates = [
  (category: Category.housing, subcategory: Subcategory.kitchenRenovation),
  (category: Category.housing, subcategory: Subcategory.renovation),
  (category: Category.income, subcategory: Subcategory.loan),
  (category: Category.income, subcategory: Subcategory.kitchenRenovation),
];

/// Check if a category/subcategory combination should be excluded from estimates
bool isExcludedFromEstimates(Category category, Subcategory subcategory) {
  return excludedFromEstimates.any(
    (e) => e.category == category && e.subcategory == subcategory,
  );
}
