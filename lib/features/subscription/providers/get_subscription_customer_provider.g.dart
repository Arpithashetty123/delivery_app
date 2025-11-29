// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_subscription_customer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getSubscriptionCustomerDetailsHash() =>
    r'3e1e043265e650bac37efbef2c02982a10a28055';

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

/// See also [getSubscriptionCustomerDetails].
@ProviderFor(getSubscriptionCustomerDetails)
const getSubscriptionCustomerDetailsProvider =
    GetSubscriptionCustomerDetailsFamily();

/// See also [getSubscriptionCustomerDetails].
class GetSubscriptionCustomerDetailsFamily
    extends Family<AsyncValue<List<SubscriptionCustomerData>>> {
  /// See also [getSubscriptionCustomerDetails].
  const GetSubscriptionCustomerDetailsFamily();

  /// See also [getSubscriptionCustomerDetails].
  GetSubscriptionCustomerDetailsProvider call({
    required String deliveryRouteId,
    required String scheduleId,
  }) {
    return GetSubscriptionCustomerDetailsProvider(
      deliveryRouteId: deliveryRouteId,
      scheduleId: scheduleId,
    );
  }

  @override
  GetSubscriptionCustomerDetailsProvider getProviderOverride(
    covariant GetSubscriptionCustomerDetailsProvider provider,
  ) {
    return call(
      deliveryRouteId: provider.deliveryRouteId,
      scheduleId: provider.scheduleId,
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
  String? get name => r'getSubscriptionCustomerDetailsProvider';
}

/// See also [getSubscriptionCustomerDetails].
class GetSubscriptionCustomerDetailsProvider
    extends AutoDisposeFutureProvider<List<SubscriptionCustomerData>> {
  /// See also [getSubscriptionCustomerDetails].
  GetSubscriptionCustomerDetailsProvider({
    required String deliveryRouteId,
    required String scheduleId,
  }) : this._internal(
          (ref) => getSubscriptionCustomerDetails(
            ref as GetSubscriptionCustomerDetailsRef,
            deliveryRouteId: deliveryRouteId,
            scheduleId: scheduleId,
          ),
          from: getSubscriptionCustomerDetailsProvider,
          name: r'getSubscriptionCustomerDetailsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getSubscriptionCustomerDetailsHash,
          dependencies: GetSubscriptionCustomerDetailsFamily._dependencies,
          allTransitiveDependencies:
              GetSubscriptionCustomerDetailsFamily._allTransitiveDependencies,
          deliveryRouteId: deliveryRouteId,
          scheduleId: scheduleId,
        );

  GetSubscriptionCustomerDetailsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.deliveryRouteId,
    required this.scheduleId,
  }) : super.internal();

  final String deliveryRouteId;
  final String scheduleId;

  @override
  Override overrideWith(
    FutureOr<List<SubscriptionCustomerData>> Function(
            GetSubscriptionCustomerDetailsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetSubscriptionCustomerDetailsProvider._internal(
        (ref) => create(ref as GetSubscriptionCustomerDetailsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        deliveryRouteId: deliveryRouteId,
        scheduleId: scheduleId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<SubscriptionCustomerData>>
      createElement() {
    return _GetSubscriptionCustomerDetailsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetSubscriptionCustomerDetailsProvider &&
        other.deliveryRouteId == deliveryRouteId &&
        other.scheduleId == scheduleId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, deliveryRouteId.hashCode);
    hash = _SystemHash.combine(hash, scheduleId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetSubscriptionCustomerDetailsRef
    on AutoDisposeFutureProviderRef<List<SubscriptionCustomerData>> {
  /// The parameter `deliveryRouteId` of this provider.
  String get deliveryRouteId;

  /// The parameter `scheduleId` of this provider.
  String get scheduleId;
}

class _GetSubscriptionCustomerDetailsProviderElement
    extends AutoDisposeFutureProviderElement<List<SubscriptionCustomerData>>
    with GetSubscriptionCustomerDetailsRef {
  _GetSubscriptionCustomerDetailsProviderElement(super.provider);

  @override
  String get deliveryRouteId =>
      (origin as GetSubscriptionCustomerDetailsProvider).deliveryRouteId;
  @override
  String get scheduleId =>
      (origin as GetSubscriptionCustomerDetailsProvider).scheduleId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
