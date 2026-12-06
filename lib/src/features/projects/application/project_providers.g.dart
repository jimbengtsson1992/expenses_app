// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Ids of projects currently left out of the dashboard totals.
///
/// Each project starts from its [Project.includedByDefault] (true for most,
/// false for loans). Only the user's deviations from those defaults are
/// stored, so new projects follow their default automatically.

@ProviderFor(ExcludedProjects)
final excludedProjectsProvider = ExcludedProjectsProvider._();

/// Ids of projects currently left out of the dashboard totals.
///
/// Each project starts from its [Project.includedByDefault] (true for most,
/// false for loans). Only the user's deviations from those defaults are
/// stored, so new projects follow their default automatically.
final class ExcludedProjectsProvider
    extends $NotifierProvider<ExcludedProjects, Set<String>> {
  /// Ids of projects currently left out of the dashboard totals.
  ///
  /// Each project starts from its [Project.includedByDefault] (true for most,
  /// false for loans). Only the user's deviations from those defaults are
  /// stored, so new projects follow their default automatically.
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

String _$excludedProjectsHash() => r'3319c3f78825a0fa40852b8c525e3bf4c7baf06a';

/// Ids of projects currently left out of the dashboard totals.
///
/// Each project starts from its [Project.includedByDefault] (true for most,
/// false for loans). Only the user's deviations from those defaults are
/// stored, so new projects follow their default automatically.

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
