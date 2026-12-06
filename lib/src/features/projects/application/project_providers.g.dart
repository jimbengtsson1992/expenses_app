// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// All transactions tagged to [projectId], across all periods.

@ProviderFor(projectTransactions)
final projectTransactionsProvider = ProjectTransactionsFamily._();

/// All transactions tagged to [projectId], across all periods.

final class ProjectTransactionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Transaction>>,
          List<Transaction>,
          FutureOr<List<Transaction>>
        >
    with
        $FutureModifier<List<Transaction>>,
        $FutureProvider<List<Transaction>> {
  /// All transactions tagged to [projectId], across all periods.
  ProjectTransactionsProvider._({
    required ProjectTransactionsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'projectTransactionsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$projectTransactionsHash();

  @override
  String toString() {
    return r'projectTransactionsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Transaction>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Transaction>> create(Ref ref) {
    final argument = this.argument as String;
    return projectTransactions(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProjectTransactionsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$projectTransactionsHash() =>
    r'0db1f846a810f2a573837ba38f5ba4c368244df9';

/// All transactions tagged to [projectId], across all periods.

final class ProjectTransactionsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Transaction>>, String> {
  ProjectTransactionsFamily._()
    : super(
        retry: null,
        name: r'projectTransactionsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// All transactions tagged to [projectId], across all periods.

  ProjectTransactionsProvider call(String projectId) =>
      ProjectTransactionsProvider._(argument: projectId, from: this);

  @override
  String toString() => r'projectTransactionsProvider';
}

/// Ids of projects currently left out of the dashboard totals.
///
/// Each project starts from its [Project.includedByDefault] (true for most,
/// false for loans); the user's toggles are stored as explicit overrides in
/// both directions, so new projects follow their default automatically.

@ProviderFor(ExcludedProjects)
final excludedProjectsProvider = ExcludedProjectsProvider._();

/// Ids of projects currently left out of the dashboard totals.
///
/// Each project starts from its [Project.includedByDefault] (true for most,
/// false for loans); the user's toggles are stored as explicit overrides in
/// both directions, so new projects follow their default automatically.
final class ExcludedProjectsProvider
    extends $NotifierProvider<ExcludedProjects, Set<String>> {
  /// Ids of projects currently left out of the dashboard totals.
  ///
  /// Each project starts from its [Project.includedByDefault] (true for most,
  /// false for loans); the user's toggles are stored as explicit overrides in
  /// both directions, so new projects follow their default automatically.
  ExcludedProjectsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'excludedProjectsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$excludedProjectsHash();

  @$internal
  @override
  ExcludedProjects create() => ExcludedProjects();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$excludedProjectsHash() => r'3e1b32ed92d2d3be8b6955ed7d0657348395d1d8';

/// Ids of projects currently left out of the dashboard totals.
///
/// Each project starts from its [Project.includedByDefault] (true for most,
/// false for loans); the user's toggles are stored as explicit overrides in
/// both directions, so new projects follow their default automatically.

abstract class _$ExcludedProjects extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
