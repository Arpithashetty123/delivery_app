// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_product_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionProductData _$SubscriptionProductDataFromJson(
    Map<String, dynamic> json) {
  return _SubscriptionProductData.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionProductData {
  int get totalProductQuantity => throw _privateConstructorUsedError;
  List<SubscriptionUniqueProduct> get uniqueProducts =>
      throw _privateConstructorUsedError;
  SubscriptionPickupPoint get pickupPoints =>
      throw _privateConstructorUsedError;
  SubscriptionDeliveryRoute get deliveryRoutes =>
      throw _privateConstructorUsedError;
  int get uniqueProductCount => throw _privateConstructorUsedError;
  int get uniqueCustomerAddressCount => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionProductData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionProductData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionProductDataCopyWith<SubscriptionProductData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionProductDataCopyWith<$Res> {
  factory $SubscriptionProductDataCopyWith(SubscriptionProductData value,
          $Res Function(SubscriptionProductData) then) =
      _$SubscriptionProductDataCopyWithImpl<$Res, SubscriptionProductData>;
  @useResult
  $Res call(
      {int totalProductQuantity,
      List<SubscriptionUniqueProduct> uniqueProducts,
      SubscriptionPickupPoint pickupPoints,
      SubscriptionDeliveryRoute deliveryRoutes,
      int uniqueProductCount,
      int uniqueCustomerAddressCount});

  $SubscriptionPickupPointCopyWith<$Res> get pickupPoints;
  $SubscriptionDeliveryRouteCopyWith<$Res> get deliveryRoutes;
}

/// @nodoc
class _$SubscriptionProductDataCopyWithImpl<$Res,
        $Val extends SubscriptionProductData>
    implements $SubscriptionProductDataCopyWith<$Res> {
  _$SubscriptionProductDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionProductData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalProductQuantity = null,
    Object? uniqueProducts = null,
    Object? pickupPoints = null,
    Object? deliveryRoutes = null,
    Object? uniqueProductCount = null,
    Object? uniqueCustomerAddressCount = null,
  }) {
    return _then(_value.copyWith(
      totalProductQuantity: null == totalProductQuantity
          ? _value.totalProductQuantity
          : totalProductQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      uniqueProducts: null == uniqueProducts
          ? _value.uniqueProducts
          : uniqueProducts // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionUniqueProduct>,
      pickupPoints: null == pickupPoints
          ? _value.pickupPoints
          : pickupPoints // ignore: cast_nullable_to_non_nullable
              as SubscriptionPickupPoint,
      deliveryRoutes: null == deliveryRoutes
          ? _value.deliveryRoutes
          : deliveryRoutes // ignore: cast_nullable_to_non_nullable
              as SubscriptionDeliveryRoute,
      uniqueProductCount: null == uniqueProductCount
          ? _value.uniqueProductCount
          : uniqueProductCount // ignore: cast_nullable_to_non_nullable
              as int,
      uniqueCustomerAddressCount: null == uniqueCustomerAddressCount
          ? _value.uniqueCustomerAddressCount
          : uniqueCustomerAddressCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  /// Create a copy of SubscriptionProductData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionPickupPointCopyWith<$Res> get pickupPoints {
    return $SubscriptionPickupPointCopyWith<$Res>(_value.pickupPoints, (value) {
      return _then(_value.copyWith(pickupPoints: value) as $Val);
    });
  }

  /// Create a copy of SubscriptionProductData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubscriptionDeliveryRouteCopyWith<$Res> get deliveryRoutes {
    return $SubscriptionDeliveryRouteCopyWith<$Res>(_value.deliveryRoutes,
        (value) {
      return _then(_value.copyWith(deliveryRoutes: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubscriptionProductDataImplCopyWith<$Res>
    implements $SubscriptionProductDataCopyWith<$Res> {
  factory _$$SubscriptionProductDataImplCopyWith(
          _$SubscriptionProductDataImpl value,
          $Res Function(_$SubscriptionProductDataImpl) then) =
      __$$SubscriptionProductDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalProductQuantity,
      List<SubscriptionUniqueProduct> uniqueProducts,
      SubscriptionPickupPoint pickupPoints,
      SubscriptionDeliveryRoute deliveryRoutes,
      int uniqueProductCount,
      int uniqueCustomerAddressCount});

  @override
  $SubscriptionPickupPointCopyWith<$Res> get pickupPoints;
  @override
  $SubscriptionDeliveryRouteCopyWith<$Res> get deliveryRoutes;
}

/// @nodoc
class __$$SubscriptionProductDataImplCopyWithImpl<$Res>
    extends _$SubscriptionProductDataCopyWithImpl<$Res,
        _$SubscriptionProductDataImpl>
    implements _$$SubscriptionProductDataImplCopyWith<$Res> {
  __$$SubscriptionProductDataImplCopyWithImpl(
      _$SubscriptionProductDataImpl _value,
      $Res Function(_$SubscriptionProductDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionProductData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalProductQuantity = null,
    Object? uniqueProducts = null,
    Object? pickupPoints = null,
    Object? deliveryRoutes = null,
    Object? uniqueProductCount = null,
    Object? uniqueCustomerAddressCount = null,
  }) {
    return _then(_$SubscriptionProductDataImpl(
      totalProductQuantity: null == totalProductQuantity
          ? _value.totalProductQuantity
          : totalProductQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      uniqueProducts: null == uniqueProducts
          ? _value._uniqueProducts
          : uniqueProducts // ignore: cast_nullable_to_non_nullable
              as List<SubscriptionUniqueProduct>,
      pickupPoints: null == pickupPoints
          ? _value.pickupPoints
          : pickupPoints // ignore: cast_nullable_to_non_nullable
              as SubscriptionPickupPoint,
      deliveryRoutes: null == deliveryRoutes
          ? _value.deliveryRoutes
          : deliveryRoutes // ignore: cast_nullable_to_non_nullable
              as SubscriptionDeliveryRoute,
      uniqueProductCount: null == uniqueProductCount
          ? _value.uniqueProductCount
          : uniqueProductCount // ignore: cast_nullable_to_non_nullable
              as int,
      uniqueCustomerAddressCount: null == uniqueCustomerAddressCount
          ? _value.uniqueCustomerAddressCount
          : uniqueCustomerAddressCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionProductDataImpl implements _SubscriptionProductData {
  const _$SubscriptionProductDataImpl(
      {required this.totalProductQuantity,
      required final List<SubscriptionUniqueProduct> uniqueProducts,
      required this.pickupPoints,
      required this.deliveryRoutes,
      required this.uniqueProductCount,
      required this.uniqueCustomerAddressCount})
      : _uniqueProducts = uniqueProducts;

  factory _$SubscriptionProductDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionProductDataImplFromJson(json);

  @override
  final int totalProductQuantity;
  final List<SubscriptionUniqueProduct> _uniqueProducts;
  @override
  List<SubscriptionUniqueProduct> get uniqueProducts {
    if (_uniqueProducts is EqualUnmodifiableListView) return _uniqueProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_uniqueProducts);
  }

  @override
  final SubscriptionPickupPoint pickupPoints;
  @override
  final SubscriptionDeliveryRoute deliveryRoutes;
  @override
  final int uniqueProductCount;
  @override
  final int uniqueCustomerAddressCount;

  @override
  String toString() {
    return 'SubscriptionProductData(totalProductQuantity: $totalProductQuantity, uniqueProducts: $uniqueProducts, pickupPoints: $pickupPoints, deliveryRoutes: $deliveryRoutes, uniqueProductCount: $uniqueProductCount, uniqueCustomerAddressCount: $uniqueCustomerAddressCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionProductDataImpl &&
            (identical(other.totalProductQuantity, totalProductQuantity) ||
                other.totalProductQuantity == totalProductQuantity) &&
            const DeepCollectionEquality()
                .equals(other._uniqueProducts, _uniqueProducts) &&
            (identical(other.pickupPoints, pickupPoints) ||
                other.pickupPoints == pickupPoints) &&
            (identical(other.deliveryRoutes, deliveryRoutes) ||
                other.deliveryRoutes == deliveryRoutes) &&
            (identical(other.uniqueProductCount, uniqueProductCount) ||
                other.uniqueProductCount == uniqueProductCount) &&
            (identical(other.uniqueCustomerAddressCount,
                    uniqueCustomerAddressCount) ||
                other.uniqueCustomerAddressCount ==
                    uniqueCustomerAddressCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalProductQuantity,
      const DeepCollectionEquality().hash(_uniqueProducts),
      pickupPoints,
      deliveryRoutes,
      uniqueProductCount,
      uniqueCustomerAddressCount);

  /// Create a copy of SubscriptionProductData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionProductDataImplCopyWith<_$SubscriptionProductDataImpl>
      get copyWith => __$$SubscriptionProductDataImplCopyWithImpl<
          _$SubscriptionProductDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionProductDataImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionProductData implements SubscriptionProductData {
  const factory _SubscriptionProductData(
          {required final int totalProductQuantity,
          required final List<SubscriptionUniqueProduct> uniqueProducts,
          required final SubscriptionPickupPoint pickupPoints,
          required final SubscriptionDeliveryRoute deliveryRoutes,
          required final int uniqueProductCount,
          required final int uniqueCustomerAddressCount}) =
      _$SubscriptionProductDataImpl;

  factory _SubscriptionProductData.fromJson(Map<String, dynamic> json) =
      _$SubscriptionProductDataImpl.fromJson;

  @override
  int get totalProductQuantity;
  @override
  List<SubscriptionUniqueProduct> get uniqueProducts;
  @override
  SubscriptionPickupPoint get pickupPoints;
  @override
  SubscriptionDeliveryRoute get deliveryRoutes;
  @override
  int get uniqueProductCount;
  @override
  int get uniqueCustomerAddressCount;

  /// Create a copy of SubscriptionProductData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionProductDataImplCopyWith<_$SubscriptionProductDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
