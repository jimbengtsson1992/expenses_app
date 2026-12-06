import '../../transactions/domain/category.dart';
import '../../transactions/domain/subcategory.dart';

/// What sort of special cost a project is. Only used for display/grouping.
enum ProjectKind { trip, renovation, purchase, loan, other }

/// A bigger, special cost (trip, renovation, large purchase…) whose
/// transactions are grouped so the total can be tracked — within a month or
/// across several — and toggled in/out of the dashboard totals.
///
/// Membership never changes a transaction's category. A transaction joins a
/// project via (in priority order): a manual tag in the app, an entry in
/// [knownProjectTransactions], or one of the project's [matchers].
///
/// Add a new const entry to [allProjects] to register a project — no codegen.
class Project {
  const Project({
    required this.id,
    required this.name,
    this.emoji = '✈️',
    this.kind = ProjectKind.other,
    this.matchers = const [],
    this.includedByDefault = true,
  });

  final String id;
  final String name;
  final String emoji;
  final ProjectKind kind;

  /// Category/subcategory pairs whose transactions automatically belong to
  /// this project (lowest priority, after manual tags and known transactions).
  final List<ProjectMatcher> matchers;

  /// Whether the project counts in dashboard totals until the user toggles
  /// it. False for loans: borrowed money isn't earnings, so it's hidden
  /// unless explicitly switched on.
  final bool includedByDefault;

  bool matchesCategory(Category category, Subcategory subcategory) => matchers
      .any((m) => m.category == category && m.subcategory == subcategory);
}

typedef ProjectMatcher = ({Category category, Subcategory subcategory});

const allProjects = [
  Project(
    id: 'kok',
    name: 'Köksrenovering',
    emoji: '🍳',
    kind: ProjectKind.renovation,
    matchers: [
      (category: Category.housing, subcategory: Subcategory.kitchenRenovation),
      (category: Category.income, subcategory: Subcategory.kitchenRenovation),
    ],
  ),
  // One project per loan (never a category matcher, so future loans don't
  // merge into this one). Members via knownProjectTransactions.
  Project(
    id: 'lan-kok-2025',
    name: 'Lån köksrenovering',
    emoji: '🏦',
    kind: ProjectKind.loan,
    includedByDefault: false,
  ),
  Project(
    id: 'florence-2026',
    name: 'Florens',
    emoji: '🇮🇹',
    kind: ProjectKind.trip,
  ),
];

Project? projectById(String? id) {
  if (id == null) return null;
  for (final project in allProjects) {
    if (project.id == id) return project;
  }
  return null;
}

/// First project in [projects] whose matchers cover the given category.
String? matchProjectByCategory(
  Category category,
  Subcategory subcategory, {
  List<Project> projects = allProjects,
}) {
  for (final p in projects) {
    if (p.matchesCategory(category, subcategory)) return p.id;
  }
  return null;
}

/// A transaction hardcoded as belonging to a project. Exported from the app via
/// "Exportera Regler & Overrides" after tagging in the UI, then added here so
/// the assignment survives reinstalls. Matched on description substring,
/// exact amount (±0.01) and date. The parser checks user assignments
/// (SharedPreferences) first, then this list.
class KnownProjectTransaction {
  const KnownProjectTransaction({
    required this.projectId,
    required this.descriptionContains,
    required this.amount,
    required this.year,
    required this.month,
    required this.day,
  });

  final String projectId;
  final String descriptionContains;
  final double amount;
  final int year;
  final int month;
  final int day;

  bool matches(String description, double amount, DateTime date) {
    return date.year == year &&
        date.month == month &&
        date.day == day &&
        (amount - this.amount).abs() < 0.01 &&
        description.contains(descriptionContains);
  }
}

const knownProjectTransactions = <KnownProjectTransaction>[
  // Example:
  // KnownProjectTransaction(
  //   projectId: 'florence-2026',
  //   descriptionContains: 'RYANAIR',
  //   amount: -2450.0,
  //   year: 2026, month: 6, day: 12,
  // ),
  KnownProjectTransaction(
    projectId: 'lan-kok-2025',
    descriptionContains: 'Insättning',
    amount: 400000.0,
    year: 2025,
    month: 2,
    day: 3,
  ),
  KnownProjectTransaction(
    projectId: 'florence-2026',
    descriptionContains: 'DISCOVERCARS',
    amount: -6337.72,
    year: 2026,
    month: 7,
    day: 27,
  ),
  KnownProjectTransaction(
    projectId: 'florence-2026',
    descriptionContains: 'SAS  1172548653233',
    amount: -655.0,
    year: 2026,
    month: 7,
    day: 5,
  ),
  KnownProjectTransaction(
    projectId: 'florence-2026',
    descriptionContains: 'SAS  1172548653232',
    amount: -655.0,
    year: 2026,
    month: 7,
    day: 5,
  ),
  KnownProjectTransaction(
    projectId: 'florence-2026',
    descriptionContains: 'CPH.DK',
    amount: -2065.54,
    year: 2026,
    month: 8,
    day: 6,
  ),
  KnownProjectTransaction(
    projectId: 'florence-2026',
    descriptionContains: 'AIRPORTS TAXITRANSFERS',
    amount: -924.59,
    year: 2026,
    month: 9,
    day: 6,
  ),
];

String? matchKnownProject(
  String description,
  double amount,
  DateTime date, {
  List<KnownProjectTransaction> known = knownProjectTransactions,
}) {
  for (final k in known) {
    if (k.matches(description, amount, date)) return k.projectId;
  }
  return null;
}
