// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_unique_product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionUniqueProduct _$SubscriptionUniqueProductFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionUniqueProduct.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionUniqueProduct {
  String get productId => throw _privateConstructorUsedError;
  String get batchId => throw _privateConstructorUsedError;
  int get totalQuantity => throw _privateConstructorUsedError;
  SubscriptionItemData get itemData => throw _privateConstructorUsedError;
  List<SubscriptionOrder>? get orders => throw _privateConstructorUsedError;
  VariationMetaData? get variation => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionUniqueProduct to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionUniqueProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionUniqueProductCopyWith<SubscriptionUniqueProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionUniqueProductCopyWith<$Res> {
  factory $SubscriptionUniqueProductCopyWith(SubscriptionUniqueProduct value,
          $Res Function(SubscriptionUniqueProduct) then) =
      _$SubscriptionUniqueProductCopyWithImpl<$Res, SubscriptionUniqueProduct>;
  @useResult
  $Res call(
      {String productId,
      String batchId,
      int totalQuantity,
      SubscriptionItemData itemData,
      List<SubscriptionOrder>? orders,
      VariationMetaData? variation});

  $SubscriptionItemDataCopyWith<$Res> get itemData;
  $VariationMetaDataCopyWith<$Res>? get variation;
}

/// @nodoc
class _$SubscriptionUniqueProductCopyWithImpl<$Res,
        $Val extends SubscriptionUniqueProduct>
    implements $SubscriptionUniqueProductCopyWith<$Res> {
  _$SubscriptionUniqueProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionUniqueProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? batchId = null,
    Object? totalQuantity = null,
    Object? itemData = null,
    Object? orders = freezed,
    Object? variation = freezed,
  }) {
    return _then(_value.copyWith(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      batchId: null == batchId
          ? _value.batchId
          : batchId // ignore: cast_nullable_to_non_nullable
              as String,
      totalQuantity: null == totalQuantity
          ? _value.totalQuantity
          : totalQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      itemData: null == itemData
          ? _value.itemData
          : itemData // ignore: cast_nullable_to_non_nullable
              as SubscriptionItemData,
      orders: freezed == orders
          ? _value.orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionOrder>?,
      variation: freezed == variation
          ? _value.variation
          : variation // ignore: cast_nullable_to_non_nullable
              as VariationMetaData?,
    ) as $Val);
  }

  /// Create a copy of SubscriptionUniqueProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionItemDataCopyWith<$Res> get itemData {
    return $SubscriptionItemDataCopyWith<$Res>(_value.itemData, (value) {
      return _then(_value.copyWith(itemData: value) as $Val);
    });
  }

  /// Create a copy of SubscriptionUniqueProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VariationMetaDataCopyWith<$Res>? get variation {
    if (_value.variation == null) {
      return null;
    }

    return $VariationMetaDataCopyWith<$Res>(_value.variation!, (value) {
      return _then(_value.copyWith(variation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionUniqueProductImplCopyWith<$Res>
    implements $SubscriptionUniqueProductCopyWith<$Res> {
  factory _$$SubscriptionUniqueProductImplCopyWith(
          _$SubscriptionUniqueProductImpl value,
          $Res Function(_$SubscriptionUniqueProductImpl) then) =
      __$$SubscriptionUniqueProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String productId,
      String batchId,
      int totalQuantity,
      SubscriptionItemData itemData,
      List<SubscriptionOrder>? orders,
      VariationMetaData? variation});

  @override
  $SubscriptionItemDataCopyWith<$Res> get itemData;
  @override
  $VariationMetaDataCopyWith<$Res>? get variation;
}

/// @nodoc
class __$$SubscriptionUniqueProductImplCopyWithImpl<$Res>
    extends _$SubscriptionUniqueProductCopyWithImpl<$Res,
        _$SubscriptionUniqueProductImpl>
    implements _$$SubscriptionUniqueProductImplCopyWith<$Res> {
  __$$SubscriptionUniqueProductImplCopyWithImpl(
      _$SubscriptionUniqueProductImpl _value,
      $Res Function(_$SubscriptionUniqueProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionUniqueProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? batchId = null,
    Object? totalQuantity = null,
    Object? itemData = null,
    Object? orders = freezed,
    Object? variation = freezed,
  }) {
    return _then(_$SubscriptionUniqueProductImpl(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      batchId: null == batchId
          ? _value.batchId
          : batchId // ignore: cast_nullable_to_non_nullable
              as String,
      totalQuantity: null == totalQuantity
          ? _value.totalQuantity
          : totalQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      itemData: null == itemData
          ? _value.itemData
          : itemData // ignore: cast_nullable_to_non_nullable
              as SubscriptionItemData,
      orders: freezed == orders
          ? _value._orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionOrder>?,
      variation: freezed == variation
          ? _value.variation
          : variation // ignore: cast_nullable_to_non_nullable
              as VariationMetaData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionUniqueProductImpl implements _SubscriptionUniqueProduct {
  const _$SubscriptionUniqueProductImpl(
      {required this.productId,
      required this.batchId,
      required this.totalQuantity,
      required this.itemData,
      final List<SubscriptionOrder>? orders,
      this.variation})
      : _orders = orders;

  factory _$SubscriptionUniqueProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionUniqueProductImplFromJson(json);

  @override
  final String productId;
  @override
  final String batchId;
  @override
  final int totalQuantity;
  @override
  final SubscriptionItemData itemData;
  final List<SubscriptionOrder>? _orders;
  @override
  List<SubscriptionOrder>? get orders {
    final value = _orders;
    if (value == null) return null;
    if (_orders is EqualUnmodifiableListView) return _orders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final VariationMetaData? variation;

  @override
  String toString() {
    return 'SubscriptionUniqueProduct(productId: $productId, batchId: $batchId, totalQuantity: $totalQuantity, itemData: $itemData, orders: $orders, variation: $variation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionUniqueProductImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.batchId, batchId) || other.batchId == batchId) &&
            (identical(other.totalQuantity, totalQuantity) ||
                other.totalQuantity == totalQuantity) &&
            (identical(other.itemData, itemData) ||
                other.itemData == itemData) &&
            const DeepCollectionEquality().equals(other._orders, _orders) &&
            (identical(other.variation, variation) ||
                other.variation == variation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      productId,
      batchId,
      totalQuantity,
      itemData,
      const DeepCollectionEquality().hash(_orders),
      variation);

  /// Create a copy of SubscriptionUniqueProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionUniqueProductImplCopyWith<_$SubscriptionUniqueProductImpl>
      get copyWith => __$$SubscriptionUniqueProductImplCopyWithImpl<
          _$SubscriptionUniqueProductImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionUniqueProductImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionUniqueProduct implements SubscriptionUniqueProduct {
  const factory _SubscriptionUniqueProduct(
      {required final String productId,
      required final String batchId,
      required final int totalQuantity,
      required final SubscriptionItemData itemData,
      final List<SubscriptionOrder>? orders,
      final VariationMetaData? variation}) = _$SubscriptionUniqueProductImpl;

  factory _SubscriptionUniqueProduct.fromJson(Map<String, dynamic> json) =
      _$SubscriptionUniqueProductImpl.fromJson;

  @override
  String get productId;
  @override
  String get batchId;
  @override
  int get totalQuantity;
  @override
  SubscriptionItemData get itemData;
  @override
  List<SubscriptionOrder>? get orders;
  @override
  VariationMetaData? get variation;

  /// Create a copy of SubscriptionUniqueProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionUniqueProductImplCopyWith<_$SubscriptionUniqueProductImpl>
      get copyWith => throw _privateConstructorUsedError;
}
