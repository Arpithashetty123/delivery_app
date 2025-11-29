// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_group_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$orderGroupHash() => r'b2c1ed8c4d85ef958049cb3ce1d6f5b938bfcf5e';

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

/// See also [orderGroup].
@ProviderFor(orderGroup)
const orderGroupProvider = OrderGroupFamily();

/// See also [orderGroup].
class OrderGroupFamily extends Family<AsyncValue<OrderGroup>> {
  /// See also [orderGroup].
  const OrderGroupFamily();

  /// See also [orderGroup].
  OrderGroupProvider call(
    OrderGroupParams params,
  ) {
    return OrderGroupProvider(
      params,
    );
  }

  @override
  OrderGroupProvider getProviderOverride(
    covariant OrderGroupProvider provider,
  ) {
    return call(
      provider.params,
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
  String? get name => r'orderGroupProvider';
}

/// See also [orderGroup].
class OrderGroupProvider extends AutoDisposeFutureProvider<OrderGroup> {
  /// See also [orderGroup].
  OrderGroupProvider(
    OrderGroupParams params,
  ) : this._internal(
          (ref) => orderGroup(
            ref as OrderGroupRef,
            params,
          ),
          from: orderGroupProvider,
          name: r'orderGroupProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$orderGroupHash,
          dependencies: OrderGroupFamily._dependencies,
          allTransitiveDependencies:
              OrderGroupFamily._allTransitiveDependencies,
          params: params,
        );

  OrderGroupProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.params,
  }) : super.internal();

  final OrderGroupParams params;

  @override
  Override overrideWith(
    FutureOr<OrderGroup> Function(OrderGroupRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: OrderGroupProvider._internal(
        (ref) => create(ref as OrderGroupRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        params: params,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<OrderGroup> createElement() {
    return _OrderGroupProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is OrderGroupProvider && other.params == params;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, params.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin OrderGroupRef on AutoDisposeFutureProviderRef<OrderGroup> {
  /// The parameter `params` of this provider.
  OrderGroupParams get params;
}

class _OrderGroupProviderElement
    extends AutoDisposeFutureProviderElement<OrderGroup> with OrderGroupRef {
  _OrderGroupProviderElement(super.provider);

  @override
  OrderGroupParams get params => (origin as OrderGroupProvider).params;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
