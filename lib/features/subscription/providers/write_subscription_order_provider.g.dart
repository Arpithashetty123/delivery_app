// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'write_subscription_order_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$writeSubscriptionOrderProviderHash() =>
    r'7828c611592f3ded1b82c57200bf6be6ef35e66d';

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

abstract class _$WriteSubscriptionOrderProvider
    extends BuildlessAutoDisposeNotifier<WriteSubscriptionOrderState> {
  late final SubscriptionOrderData? subscriptionOrderData;

  WriteSubscriptionOrderState build([
    SubscriptionOrderData? subscriptionOrderData,
  ]);
}

/// See also [WriteSubscriptionOrderProvider].
@ProviderFor(WriteSubscriptionOrderProvider)
const writeSubscriptionOrderProviderProvider =
    WriteSubscriptionOrderProviderFamily();

/// See also [WriteSubscriptionOrderProvider].
class WriteSubscriptionOrderProviderFamily
    extends Family<WriteSubscriptionOrderState> {
  /// See also [WriteSubscriptionOrderProvider].
  const WriteSubscriptionOrderProviderFamily();

  /// See also [WriteSubscriptionOrderProvider].
  WriteSubscriptionOrderProviderProvider call([
    SubscriptionOrderData? subscriptionOrderData,
  ]) {
    return WriteSubscriptionOrderProviderProvider(
      subscriptionOrderData,
    );
  }

  @override
  WriteSubscriptionOrderProviderProvider getProviderOverride(
    covariant WriteSubscriptionOrderProviderProvider provider,
  ) {
    return call(
      provider.subscriptionOrderData,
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
  String? get name => r'writeSubscriptionOrderProviderProvider';
}

/// See also [WriteSubscriptionOrderProvider].
class WriteSubscriptionOrderProviderProvider
    extends AutoDisposeNotifierProviderImpl<WriteSubscriptionOrderProvider,
        WriteSubscriptionOrderState> {
  /// See also [WriteSubscriptionOrderProvider].
  WriteSubscriptionOrderProviderProvider([
    SubscriptionOrderData? subscriptionOrderData,
  ]) : this._internal(
          () => WriteSubscriptionOrderProvider()
            ..subscriptionOrderData = subscriptionOrderData,
          from: writeSubscriptionOrderProviderProvider,
          name: r'writeSubscriptionOrderProviderProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$writeSubscriptionOrderProviderHash,
          dependencies: WriteSubscriptionOrderProviderFamily._dependencies,
          allTransitiveDependencies:
              WriteSubscriptionOrderProviderFamily._allTransitiveDependencies,
          subscriptionOrderData: subscriptionOrderData,
        );

  WriteSubscriptionOrderProviderProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.subscriptionOrderData,
  }) : super.internal();

  final SubscriptionOrderData? subscriptionOrderData;

  @override
  WriteSubscriptionOrderState runNotifierBuild(
    covariant WriteSubscriptionOrderProvider notifier,
  ) {
    return notifier.build(
      subscriptionOrderData,
    );
  }

  @override
  Override overrideWith(WriteSubscriptionOrderProvider Function() create) {
    return ProviderOverride(
      origin: this,
      override: WriteSubscriptionOrderProviderProvider._internal(
        () => create()..subscriptionOrderData = subscriptionOrderData,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        subscriptionOrderData: subscriptionOrderData,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<WriteSubscriptionOrderProvider,
      WriteSubscriptionOrderState> createElement() {
    return _WriteSubscriptionOrderProviderProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is WriteSubscriptionOrderProviderProvider &&
        other.subscriptionOrderData == subscriptionOrderData;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, subscriptionOrderData.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin WriteSubscriptionOrderProviderRef
    on AutoDisposeNotifierProviderRef<WriteSubscriptionOrderState> {
  /// The parameter `subscriptionOrderData` of this provider.
  SubscriptionOrderData? get subscriptionOrderData;
}

class _WriteSubscriptionOrderProviderProviderElement
    extends AutoDisposeNotifierProviderElement<WriteSubscriptionOrderProvider,
        WriteSubscriptionOrderState> with WriteSubscriptionOrderProviderRef {
  _WriteSubscriptionOrderProviderProviderElement(super.provider);

  @override
  SubscriptionOrderData? get subscriptionOrderData =>
      (origin as WriteSubscriptionOrderProviderProvider).subscriptionOrderData;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
