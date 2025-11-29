// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instant_statitics_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$instantStatiticsHash() => r'a240c60fde3f83c5d3fe5717a278029b56fc91f7';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [instantStatitics].
@ProviderFor(instantStatitics)
const instantStatiticsProvider = InstantStatiticsFamily();

/// See also [instantStatitics].
class InstantStatiticsFamily extends Family<AsyncValue<OrderSummary>> {
  /// See also [instantStatitics].
  const InstantStatiticsFamily();

  /// See also [instantStatitics].
  InstantStatiticsProvider call(
    DateTime fromDate,
    DateTime toDate,
  ) {
    return InstantStatiticsProvider(
      fromDate,
      toDate,
    );
  }

  @override
  InstantStatiticsProvider getProviderOverride(
    covariant InstantStatiticsProvider provider,
  ) {
    return call(
      provider.fromDate,
      provider.toDate,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'instantStatiticsProvider';
}

/// See also [instantStatitics].
class InstantStatiticsProvider extends AutoDisposeFutureProvider<OrderSummary> {
  /// See also [instantStatitics].
  InstantStatiticsProvider(
    DateTime fromDate,
    DateTime toDate,
  ) : this._internal(
          (ref) => instantStatitics(
            ref as InstantStatiticsRef,
            fromDate,
            toDate,
          ),
          from: instantStatiticsProvider,
          name: r'instantStatiticsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$instantStatiticsHash,
          dependencies: InstantStatiticsFamily._dependencies,
          allTransitiveDependencies:
              InstantStatiticsFamily._allTransitiveDependencies,
          fromDate: fromDate,
          toDate: toDate,
        );

  InstantStatiticsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.fromDate,
    required this.toDate,
  }) : super.internal();

  final DateTime fromDate;
  final DateTime toDate;

  @override
  Override overrideWith(
    FutureOr<OrderSummary> Function(InstantStatiticsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: InstantStatiticsProvider._internal(
        (ref) => create(ref as InstantStatiticsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        fromDate: fromDate,
        toDate: toDate,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<OrderSummary> createElement() {
    return _InstantStatiticsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is InstantStatiticsProvider &&
        other.fromDate == fromDate &&
        other.toDate == toDate;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, fromDate.hashCode);
    hash = _SystemHash.combine(hash, toDate.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin InstantStatiticsRef on AutoDisposeFutureProviderRef<OrderSummary> {
  /// The parameter `fromDate` of this provider.
  DateTime get fromDate;

  /// The parameter `toDate` of this provider.
  DateTime get toDate;
}

class _InstantStatiticsProviderElement
    extends AutoDisposeFutureProviderElement<OrderSummary>
    with InstantStatiticsRef {
  _InstantStatiticsProviderElement(super.provider);

  @override
  DateTime get fromDate => (origin as InstantStatiticsProvider).fromDate;
  @override
  DateTime get toDate => (origin as InstantStatiticsProvider).toDate;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
