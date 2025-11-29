// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_customer_data_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getProductHash() => r'db72a1022669bfc0f31a5ef876e7d2a3c3b21c82';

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

/// See also [getProduct].
@ProviderFor(getProduct)
const getProductProvider = GetProductFamily();

/// See also [getProduct].
class GetProductFamily
    extends Family<AsyncValue<List<SubscriptionProductData>>> {
  /// See also [getProduct].
  const GetProductFamily();

  /// See also [getProduct].
  GetProductProvider call({
    required String scheduleId,
    required DateTime date,
  }) {
    return GetProductProvider(
      scheduleId: scheduleId,
      date: date,
    );
  }

  @override
  GetProductProvider getProviderOverride(
    covariant GetProductProvider provider,
  ) {
    return call(
      scheduleId: provider.scheduleId,
      date: provider.date,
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
  String? get name => r'getProductProvider';
}

/// See also [getProduct].
class GetProductProvider
    extends AutoDisposeFutureProvider<List<SubscriptionProductData>> {
  /// See also [getProduct].
  GetProductProvider({
    required String scheduleId,
    required DateTime date,
  }) : this._internal(
          (ref) => getProduct(
            ref as GetProductRef,
            scheduleId: scheduleId,
            date: date,
          ),
          from: getProductProvider,
          name: r'getProductProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getProductHash,
          dependencies: GetProductFamily._dependencies,
          allTransitiveDependencies:
              GetProductFamily._allTransitiveDependencies,
          scheduleId: scheduleId,
          date: date,
        );

  GetProductProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.scheduleId,
    required this.date,
  }) : super.internal();

  final String scheduleId;
  final DateTime date;

  @override
  Override overrideWith(
    FutureOr<List<SubscriptionProductData>> Function(GetProductRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetProductProvider._internal(
        (ref) => create(ref as GetProductRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        scheduleId: scheduleId,
        date: date,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<SubscriptionProductData>>
      createElement() {
    return _GetProductProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetProductProvider &&
        other.scheduleId == scheduleId &&
        other.date == date;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, scheduleId.hashCode);
    hash = _SystemHash.combine(hash, date.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetProductRef
    on AutoDisposeFutureProviderRef<List<SubscriptionProductData>> {
  /// The parameter `scheduleId` of this provider.
  String get scheduleId;

  /// The parameter `date` of this provider.
  DateTime get date;
}

class _GetProductProviderElement
    extends AutoDisposeFutureProviderElement<List<SubscriptionProductData>>
    with GetProductRef {
  _GetProductProviderElement(super.provider);

  @override
  String get scheduleId => (origin as GetProductProvider).scheduleId;
  @override
  DateTime get date => (origin as GetProductProvider).date;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
