// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_notifier_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$completeOrderNotifierHash() =>
    r'ec02b52aaa5d0d46f35b2223e1bade1c54074ab2';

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

abstract class _$CompleteOrderNotifier
    extends BuildlessAutoDisposeNotifier<CompleteOrderState> {
  late final OrderGroup order;

  CompleteOrderState build(
    OrderGroup order,
  );
}

/// See also [CompleteOrderNotifier].
@ProviderFor(CompleteOrderNotifier)
const completeOrderNotifierProvider = CompleteOrderNotifierFamily();

/// See also [CompleteOrderNotifier].
class CompleteOrderNotifierFamily extends Family<CompleteOrderState> {
  /// See also [CompleteOrderNotifier].
  const CompleteOrderNotifierFamily();

  /// See also [CompleteOrderNotifier].
  CompleteOrderNotifierProvider call(
    OrderGroup order,
  ) {
    return CompleteOrderNotifierProvider(
      order,
    );
  }

  @override
  CompleteOrderNotifierProvider getProviderOverride(
    covariant CompleteOrderNotifierProvider provider,
  ) {
    return call(
      provider.order,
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
  String? get name => r'completeOrderNotifierProvider';
}

/// See also [CompleteOrderNotifier].
class CompleteOrderNotifierProvider extends AutoDisposeNotifierProviderImpl<
    CompleteOrderNotifier, CompleteOrderState> {
  /// See also [CompleteOrderNotifier].
  CompleteOrderNotifierProvider(
    OrderGroup order,
  ) : this._internal(
          () => CompleteOrderNotifier()..order = order,
          from: completeOrderNotifierProvider,
          name: r'completeOrderNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$completeOrderNotifierHash,
          dependencies: CompleteOrderNotifierFamily._dependencies,
          allTransitiveDependencies:
              CompleteOrderNotifierFamily._allTransitiveDependencies,
          order: order,
        );

  CompleteOrderNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.order,
  }) : super.internal();

  final OrderGroup order;

  @override
  CompleteOrderState runNotifierBuild(
    covariant CompleteOrderNotifier notifier,
  ) {
    return notifier.build(
      order,
    );
  }

  @override
  Override overrideWith(CompleteOrderNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: CompleteOrderNotifierProvider._internal(
        () => create()..order = order,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        order: order,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<CompleteOrderNotifier, CompleteOrderState>
      createElement() {
    return _CompleteOrderNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CompleteOrderNotifierProvider && other.order == order;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, order.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CompleteOrderNotifierRef
    on AutoDisposeNotifierProviderRef<CompleteOrderState> {
  /// The parameter `order` of this provider.
  OrderGroup get order;
}

class _CompleteOrderNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<CompleteOrderNotifier,
        CompleteOrderState> with CompleteOrderNotifierRef {
  _CompleteOrderNotifierProviderElement(super.provider);

  @override
  OrderGroup get order => (origin as CompleteOrderNotifierProvider).order;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
