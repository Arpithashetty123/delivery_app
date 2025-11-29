// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_methods_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$paymentMethodsHash() => r'8e9a292dc1c763be9f47c6f3e32aa524f27eba50';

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

/// See also [paymentMethods].
@ProviderFor(paymentMethods)
const paymentMethodsProvider = PaymentMethodsFamily();

/// See also [paymentMethods].
class PaymentMethodsFamily extends Family<AsyncValue<PaymentMethodsResponse>> {
  /// See also [paymentMethods].
  const PaymentMethodsFamily();

  /// See also [paymentMethods].
  PaymentMethodsProvider call({
    required String storeId,
    required String customerId,
    required String orderId,
    bool? retry,
  }) {
    return PaymentMethodsProvider(
      storeId: storeId,
      customerId: customerId,
      orderId: orderId,
      retry: retry,
    );
  }

  @override
  PaymentMethodsProvider getProviderOverride(
    covariant PaymentMethodsProvider provider,
  ) {
    return call(
      storeId: provider.storeId,
      customerId: provider.customerId,
      orderId: provider.orderId,
      retry: provider.retry,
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
  String? get name => r'paymentMethodsProvider';
}

/// See also [paymentMethods].
class PaymentMethodsProvider
    extends AutoDisposeFutureProvider<PaymentMethodsResponse> {
  /// See also [paymentMethods].
  PaymentMethodsProvider({
    required String storeId,
    required String customerId,
    required String orderId,
    bool? retry,
  }) : this._internal(
          (ref) => paymentMethods(
            ref as PaymentMethodsRef,
            storeId: storeId,
            customerId: customerId,
            orderId: orderId,
            retry: retry,
          ),
          from: paymentMethodsProvider,
          name: r'paymentMethodsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$paymentMethodsHash,
          dependencies: PaymentMethodsFamily._dependencies,
          allTransitiveDependencies:
              PaymentMethodsFamily._allTransitiveDependencies,
          storeId: storeId,
          customerId: customerId,
          orderId: orderId,
          retry: retry,
        );

  PaymentMethodsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.storeId,
    required this.customerId,
    required this.orderId,
    required this.retry,
  }) : super.internal();

  final String storeId;
  final String customerId;
  final String orderId;
  final bool? retry;

  @override
  Override overrideWith(
    FutureOr<PaymentMethodsResponse> Function(PaymentMethodsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PaymentMethodsProvider._internal(
        (ref) => create(ref as PaymentMethodsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        storeId: storeId,
        customerId: customerId,
        orderId: orderId,
        retry: retry,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<PaymentMethodsResponse> createElement() {
    return _PaymentMethodsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PaymentMethodsProvider &&
        other.storeId == storeId &&
        other.customerId == customerId &&
        other.orderId == orderId &&
        other.retry == retry;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, storeId.hashCode);
    hash = _SystemHash.combine(hash, customerId.hashCode);
    hash = _SystemHash.combine(hash, orderId.hashCode);
    hash = _SystemHash.combine(hash, retry.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PaymentMethodsRef
    on AutoDisposeFutureProviderRef<PaymentMethodsResponse> {
  /// The parameter `storeId` of this provider.
  String get storeId;

  /// The parameter `customerId` of this provider.
  String get customerId;

  /// The parameter `orderId` of this provider.
  String get orderId;

  /// The parameter `retry` of this provider.
  bool? get retry;
}

class _PaymentMethodsProviderElement
    extends AutoDisposeFutureProviderElement<PaymentMethodsResponse>
    with PaymentMethodsRef {
  _PaymentMethodsProviderElement(super.provider);

  @override
  String get storeId => (origin as PaymentMethodsProvider).storeId;
  @override
  String get customerId => (origin as PaymentMethodsProvider).customerId;
  @override
  String get orderId => (origin as PaymentMethodsProvider).orderId;
  @override
  bool? get retry => (origin as PaymentMethodsProvider).retry;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
