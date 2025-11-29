// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_group_metadatas_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$orderGroupMetadatasHash() =>
    r'3447636b88f672564e8a9492abd4c3fb040a6f12';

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

/// See also [orderGroupMetadatas].
@ProviderFor(orderGroupMetadatas)
const orderGroupMetadatasProvider = OrderGroupMetadatasFamily();

/// See also [orderGroupMetadatas].
class OrderGroupMetadatasFamily
    extends Family<AsyncValue<List<OrderGroupMetadata>>> {
  /// See also [orderGroupMetadatas].
  const OrderGroupMetadatasFamily();

  /// See also [orderGroupMetadatas].
  OrderGroupMetadatasProvider call(
    DeliveryStatus status,
    DateTime fromDate,
    DateTime toDate,
  ) {
    return OrderGroupMetadatasProvider(
      status,
      fromDate,
      toDate,
    );
  }

  @override
  OrderGroupMetadatasProvider getProviderOverride(
    covariant OrderGroupMetadatasProvider provider,
  ) {
    return call(
      provider.status,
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
  String? get name => r'orderGroupMetadatasProvider';
}

/// See also [orderGroupMetadatas].
class OrderGroupMetadatasProvider
    extends AutoDisposeFutureProvider<List<OrderGroupMetadata>> {
  /// See also [orderGroupMetadatas].
  OrderGroupMetadatasProvider(
    DeliveryStatus status,
    DateTime fromDate,
    DateTime toDate,
  ) : this._internal(
          (ref) => orderGroupMetadatas(
            ref as OrderGroupMetadatasRef,
            status,
            fromDate,
            toDate,
          ),
          from: orderGroupMetadatasProvider,
          name: r'orderGroupMetadatasProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$orderGroupMetadatasHash,
          dependencies: OrderGroupMetadatasFamily._dependencies,
          allTransitiveDependencies:
              OrderGroupMetadatasFamily._allTransitiveDependencies,
          status: status,
          fromDate: fromDate,
          toDate: toDate,
        );

  OrderGroupMetadatasProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.status,
    required this.fromDate,
    required this.toDate,
  }) : super.internal();

  final DeliveryStatus status;
  final DateTime fromDate;
  final DateTime toDate;

  @override
  Override overrideWith(
    FutureOr<List<OrderGroupMetadata>> Function(OrderGroupMetadatasRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: OrderGroupMetadatasProvider._internal(
        (ref) => create(ref as OrderGroupMetadatasRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        status: status,
        fromDate: fromDate,
        toDate: toDate,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<OrderGroupMetadata>> createElement() {
    return _OrderGroupMetadatasProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is OrderGroupMetadatasProvider &&
        other.status == status &&
        other.fromDate == fromDate &&
        other.toDate == toDate;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, status.hashCode);
    hash = _SystemHash.combine(hash, fromDate.hashCode);
    hash = _SystemHash.combine(hash, toDate.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin OrderGroupMetadatasRef
    on AutoDisposeFutureProviderRef<List<OrderGroupMetadata>> {
  /// The parameter `status` of this provider.
  DeliveryStatus get status;

  /// The parameter `fromDate` of this provider.
  DateTime get fromDate;

  /// The parameter `toDate` of this provider.
  DateTime get toDate;
}

class _OrderGroupMetadatasProviderElement
    extends AutoDisposeFutureProviderElement<List<OrderGroupMetadata>>
    with OrderGroupMetadatasRef {
  _OrderGroupMetadatasProviderElement(super.provider);

  @override
  DeliveryStatus get status => (origin as OrderGroupMetadatasProvider).status;
  @override
  DateTime get fromDate => (origin as OrderGroupMetadatasProvider).fromDate;
  @override
  DateTime get toDate => (origin as OrderGroupMetadatasProvider).toDate;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
