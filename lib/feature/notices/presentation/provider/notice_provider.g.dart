// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$noticesHash() => r'2bcc3a8e663e3d0e97c3d33678f641b67618fa4b';

/// The single notices provider, generated as `noticesProvider`.
///
/// The repository is a constructor dependency so presentation never imports
/// the data layer. The default constructor exists because the generator builds
/// the notifier with `Notices.new`; the composition root and tests
/// always override it with `Notices(repository)`.
///
/// Copied from [Notices].
@ProviderFor(Notices)
final noticesProvider = AsyncNotifierProvider<Notices, NoticesState>.internal(
  Notices.new,
  name: r'noticesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$noticesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Notices = AsyncNotifier<NoticesState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
